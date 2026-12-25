  ;; Function 217
  ;; Public source: sk_sp<SkPathData>::~sk_sp() | src/core/SkDraw.cpp (shared by several files) | match: likely
  ;; Direct callers in the API: pencil_path_dispose, pencil_path_make_as_winding, pencil_path_make_from_op, pencil_path_make_from_svg, pencil_path_simplify
  (func $fn_217 (type 1) (param i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load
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
      call $fn_566
      call $free
    end
    local.get 0)
  ;; Function 218
  ;; Public source: strlen | match: exact
  ;; Initial table slot: 4875
  ;; Direct callers in the API: pencil_make_webgl_gr_context
  (func $fn_218 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.tee 1
        i32.const 3
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load8_u
        i32.eqz
        if  ;; label = @3
          i32.const 0
          return
        end
        loop  ;; label = @3
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          i32.const 3
          i32.and
          i32.eqz
          br_if 1 (;@2;)
          local.get 1
          i32.load8_u
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 1
        local.tee 2
        i32.const 4
        i32.add
        local.set 1
        i32.const 16843008
        local.get 2
        i32.load
        local.tee 3
        i32.sub
        local.get 3
        i32.or
        i32.const -2139062144
        i32.and
        i32.const -2139062144
        i32.eq
        br_if 0 (;@2;)
      end
      loop  ;; label = @2
        local.get 2
        local.tee 1
        i32.const 1
        i32.add
        local.set 2
        local.get 1
        i32.load8_u
        br_if 0 (;@2;)
      end
    end
    local.get 1
    local.get 0
    i32.sub)
  ;; Function 219
  ;; Public source: memcmp | match: exact
  ;; Direct callers in the API: pencil_make_webgl_gr_context
  (func $fn_219 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 4
        i32.ge_u
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.or
          i32.const 3
          i32.and
          br_if 1 (;@2;)
          loop  ;; label = @4
            local.get 0
            i32.load
            local.get 1
            i32.load
            i32.ne
            br_if 2 (;@2;)
            local.get 1
            i32.const 4
            i32.add
            local.set 1
            local.get 0
            i32.const 4
            i32.add
            local.set 0
            local.get 2
            i32.const 4
            i32.sub
            local.tee 2
            i32.const 3
            i32.gt_u
            br_if 0 (;@4;)
          end
        end
        local.get 2
        i32.eqz
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 0
        i32.load8_u
        local.tee 3
        local.get 1
        i32.load8_u
        local.tee 4
        i32.eq
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.add
          local.set 1
          local.get 0
          i32.const 1
          i32.add
          local.set 0
          local.get 2
          i32.const 1
          i32.sub
          local.tee 2
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      local.get 3
      local.get 4
      i32.sub
      return
    end
    i32.const 0)
  ;; Function 220
  ;; Public source: SkContainerAllocator::allocate(int, double) | src/core/SkContainers.cpp | match: close
  ;; Direct callers in the API: pencil_runtime_effect_make_shader, pencil_text_style_set_font_variations
  (func $fn_220 (type 168) (param i32 i32 i32 f64)
    (local i64 i64)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i64.load offset=8
        local.tee 4
        local.get 2
        i64.extend_i32_s
        i64.ge_s
        if  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 3
            f64.const 0x1p+0 (;=1;)
            f64.gt
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            local.get 2
            f64.convert_i32_u
            f64.mul
            i64.trunc_sat_f64_s
            local.tee 5
            i32.wrap_i64
            i32.const 7
            i32.add
            i32.const -8
            i32.and
            local.get 4
            i32.wrap_i64
            local.get 4
            i64.const 8
            i64.sub
            local.get 5
            i64.gt_s
            select
            local.set 2
          end
          block  ;; label = @4
            local.get 1
            i32.load
            local.get 2
            i32.mul
            local.tee 1
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 2
              i32.const 0
              local.set 1
              br 1 (;@4;)
            end
            local.get 1
            i32.const 4095
            i32.const 7
            local.get 1
            i32.const 32768
            i32.gt_u
            select
            local.tee 2
            local.get 1
            i32.add
            local.get 2
            i32.const -1
            i32.xor
            local.tee 2
            i32.and
            local.get 1
            local.get 2
            i32.gt_u
            select
            local.tee 1
            i32.const 2
            call $fn_313
            local.tee 2
            i32.eqz
            br_if 2 (;@2;)
          end
          local.get 0
          local.get 1
          i32.store offset=4
          local.get 0
          local.get 2
          i32.store
          return
        end
        global.get 0
        i32.const 16
        i32.sub
        local.tee 0
        global.set 0
        local.get 0
        i32.const 17
        i32.store offset=4
        local.get 0
        i32.const 24659
        i32.store offset=8
        br 1 (;@1;)
      end
      global.get 0
      i32.const 16
      i32.sub
      local.tee 0
      global.set 0
      local.get 0
      i32.const 63
      i32.store offset=4
      local.get 0
      i32.const 38400
      i32.store offset=8
    end
    local.get 0
    i32.const 43253
    i32.store
    i32.const 125774
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 221
  ;; Public source: hb_bit_set_t::next(unsigned int*) const | third_party/externals/harfbuzz/src/hb-ot-layout.cc (shared by several files) | match: close
  (func $fn_221 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64)
    local.get 1
    i32.load
    local.tee 2
    i32.const -1
    i32.eq
    if  ;; label = @1
      local.get 1
      i32.const 0
      local.set 1
      i32.const -1
      local.set 2
      block  ;; label = @2
        local.get 0
        i32.load offset=28
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=32
        local.set 3
        local.get 0
        i32.load offset=20
        local.set 5
        loop  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 3
                local.get 5
                local.get 1
                i32.const 3
                i32.shl
                i32.add
                local.tee 6
                i32.load offset=4
                i32.const 72
                i32.mul
                i32.add
                local.tee 0
                i32.load
                i32.const 1
                i32.add
                br_table 0 (;@6;) 1 (;@5;) 2 (;@4;)
              end
              local.get 0
              v128.load offset=8 align=8
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              i64x2.ne
              v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
              v128.and
              local.get 0
              v128.load offset=24 align=8
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              i64x2.ne
              v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
              v128.and
              i16x8.narrow_i32x4_u
              local.get 0
              v128.load offset=40 align=8
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              i64x2.ne
              v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
              v128.and
              local.get 0
              v128.load offset=56 align=8
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              i64x2.ne
              v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
              v128.and
              i16x8.narrow_i32x4_u
              i16x8.narrow_i32x4_u
              v128.any_true
              br_if 1 (;@4;)
              local.get 0
              i32.const 0
              i32.store
            end
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            local.get 4
            i32.ne
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
        end
        local.get 6
        i32.load
        i32.const 9
        i32.shl
        local.set 1
        block (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 0
            i64.load offset=8
            local.tee 9
            i64.const 0
            i64.ne
            if  ;; label = @5
              i32.const 0
              local.set 0
              br 1 (;@4;)
            end
            local.get 0
            i64.load offset=16
            local.tee 9
            i64.const 0
            i64.ne
            if  ;; label = @5
              i32.const 64
              local.set 0
              br 1 (;@4;)
            end
            local.get 0
            i64.load offset=24
            local.tee 9
            i64.const 0
            i64.ne
            if  ;; label = @5
              i32.const 128
              local.set 0
              br 1 (;@4;)
            end
            local.get 0
            i64.load offset=32
            local.tee 9
            i64.const 0
            i64.ne
            if  ;; label = @5
              i32.const 192
              local.set 0
              br 1 (;@4;)
            end
            local.get 0
            i64.load offset=40
            local.tee 9
            i64.const 0
            i64.ne
            if  ;; label = @5
              i32.const 256
              local.set 0
              br 1 (;@4;)
            end
            local.get 0
            i64.load offset=48
            local.tee 9
            i64.const 0
            i64.ne
            if  ;; label = @5
              i32.const 320
              local.set 0
              br 1 (;@4;)
            end
            local.get 0
            i64.load offset=56
            local.tee 9
            i64.const 0
            i64.ne
            if  ;; label = @5
              i32.const 384
              local.set 0
              br 1 (;@4;)
            end
            local.get 0
            i64.load offset=64
            local.tee 9
            i64.const 0
            i64.ne
            if  ;; label = @5
              i32.const 448
              local.set 0
              br 1 (;@4;)
            end
            i32.const -1
            br 1 (;@3;)
          end
          local.get 0
          local.get 9
          i64.ctz
          i32.wrap_i64
          i32.or
        end
        local.get 1
        i32.add
        local.set 2
      end
      local.get 2
      i32.store
      local.get 2
      i32.const -1
      i32.ne
      return
    end
    local.get 2
    i32.const 9
    i32.shr_u
    local.set 5
    local.get 0
    i32.load offset=20
    local.set 7
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.atomic.load offset=8
          local.tee 4
          local.get 0
          i32.load offset=16
          local.tee 2
          i32.ge_u
          br_if 0 (;@3;)
          local.get 7
          local.get 4
          i32.const 3
          i32.shl
          i32.add
          i32.load
          local.get 5
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=32
          local.set 6
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 2
          i32.const 0
          i32.le_s
          if  ;; label = @4
            i32.const 0
            local.set 4
            br 1 (;@3;)
          end
          local.get 2
          i32.const 1
          i32.sub
          local.set 6
          i32.const 0
          local.set 4
          loop  ;; label = @4
            block  ;; label = @5
              local.get 7
              local.get 4
              local.get 6
              i32.add
              i32.const 1
              i32.shr_u
              local.tee 3
              i32.const 3
              i32.shl
              i32.add
              i32.load
              local.tee 8
              local.get 5
              i32.gt_s
              if  ;; label = @6
                local.get 3
                i32.const 1
                i32.sub
                local.set 6
                br 1 (;@5;)
              end
              local.get 5
              local.get 8
              i32.eq
              if  ;; label = @6
                local.get 3
                local.set 4
                br 3 (;@3;)
              end
              local.get 3
              i32.const 1
              i32.add
              local.set 4
            end
            local.get 4
            local.get 6
            i32.le_s
            br_if 0 (;@4;)
          end
        end
        local.get 2
        local.get 4
        i32.le_u
        if  ;; label = @3
          local.get 1
          i32.const -1
          i32.store
          i32.const 0
          return
        end
        local.get 0
        local.get 4
        i32.atomic.store offset=8
        local.get 0
        i32.load offset=32
        local.set 6
        local.get 7
        local.get 4
        i32.const 3
        i32.shl
        i32.add
        i32.load
        local.get 5
        i32.ne
        br_if 1 (;@1;)
      end
      block  ;; label = @2
        local.get 1
        i32.load
        local.tee 2
        i32.const 511
        i32.and
        i32.const 511
        i32.eq
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 6
          local.get 7
          local.get 4
          i32.const 3
          i32.shl
          i32.add
          local.tee 8
          i32.load offset=4
          i32.const 72
          i32.mul
          i32.add
          i32.const 8
          i32.add
          local.tee 5
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          i32.const 6
          i32.shr_u
          i32.const 7
          i32.and
          local.tee 3
          i32.const 3
          i32.shl
          i32.add
          i64.load
          i64.const -1
          local.get 2
          i32.const 63
          i32.and
          i64.extend_i32_u
          i64.shl
          i64.and
          local.tee 9
          i64.const 0
          i64.ne
          if  ;; label = @4
            local.get 3
            local.set 2
            br 1 (;@3;)
          end
          local.get 3
          i32.const 1
          i32.add
          local.tee 2
          i32.const 8
          i32.eq
          br_if 1 (;@2;)
          local.get 5
          local.get 2
          i32.const 3
          i32.shl
          i32.add
          i64.load
          local.tee 9
          i64.const 0
          i64.ne
          br_if 0 (;@3;)
          local.get 3
          i32.const 2
          i32.add
          local.tee 2
          i32.const 8
          i32.eq
          br_if 1 (;@2;)
          local.get 5
          local.get 2
          i32.const 3
          i32.shl
          i32.add
          i64.load
          local.tee 9
          i64.const 0
          i64.ne
          br_if 0 (;@3;)
          local.get 3
          i32.const 3
          i32.add
          local.tee 2
          i32.const 8
          i32.eq
          br_if 1 (;@2;)
          local.get 5
          local.get 2
          i32.const 3
          i32.shl
          i32.add
          i64.load
          local.tee 9
          i64.const 0
          i64.ne
          br_if 0 (;@3;)
          local.get 3
          i32.const 4
          i32.add
          local.tee 2
          i32.const 8
          i32.eq
          br_if 1 (;@2;)
          local.get 5
          local.get 2
          i32.const 3
          i32.shl
          i32.add
          i64.load
          local.tee 9
          i64.const 0
          i64.ne
          br_if 0 (;@3;)
          local.get 3
          i32.const 5
          i32.add
          local.tee 2
          i32.const 8
          i32.eq
          br_if 1 (;@2;)
          local.get 5
          local.get 2
          i32.const 3
          i32.shl
          i32.add
          i64.load
          local.tee 9
          i64.const 0
          i64.ne
          br_if 0 (;@3;)
          local.get 3
          i32.const 6
          i32.add
          local.tee 2
          i32.const 8
          i32.eq
          br_if 1 (;@2;)
          local.get 5
          local.get 2
          i32.const 3
          i32.shl
          i32.add
          i64.load
          local.tee 9
          i64.const 0
          i64.ne
          br_if 0 (;@3;)
          local.get 3
          i32.const 7
          i32.add
          local.tee 2
          i32.const 8
          i32.eq
          br_if 1 (;@2;)
          local.get 5
          local.get 2
          i32.const 3
          i32.shl
          i32.add
          i64.load
          local.tee 9
          i64.const 0
          i64.ne
          br_if 0 (;@3;)
          local.get 3
          i32.eqz
          br_if 1 (;@2;)
          local.get 5
          local.get 3
          i32.const 8
          i32.or
          local.tee 2
          i32.const 3
          i32.shl
          i32.add
          i64.load
          local.set 9
        end
        local.get 1
        local.get 9
        i64.ctz
        i32.wrap_i64
        local.get 2
        i32.const 6
        i32.shl
        i32.or
        local.tee 0
        i32.store
        local.get 1
        local.get 8
        i32.load
        i32.const 9
        i32.shl
        local.get 0
        i32.add
        i32.store
        i32.const 1
        return
      end
      local.get 1
      i32.const -1
      i32.store
      local.get 4
      i32.const 1
      i32.add
      local.set 4
      local.get 0
      i32.load offset=16
      local.set 2
    end
    local.get 2
    local.get 4
    i32.gt_u
    if  ;; label = @1
      loop  ;; label = @2
        block  ;; label = @3
          block (result i32)  ;; label = @4
            i32.const 0
            local.get 6
            local.get 7
            local.get 4
            i32.const 3
            i32.shl
            i32.add
            local.tee 5
            i32.load offset=4
            i32.const 72
            i32.mul
            i32.add
            local.tee 3
            i64.load offset=8
            local.tee 9
            i64.const 0
            i64.ne
            br_if 0 (;@4;)
            drop
            i32.const 64
            local.get 3
            i64.load offset=16
            local.tee 9
            i64.const 0
            i64.ne
            br_if 0 (;@4;)
            drop
            i32.const 128
            local.get 3
            i64.load offset=24
            local.tee 9
            i64.const 0
            i64.ne
            br_if 0 (;@4;)
            drop
            i32.const 192
            local.get 3
            i64.load offset=32
            local.tee 9
            i64.const 0
            i64.ne
            br_if 0 (;@4;)
            drop
            i32.const 256
            local.get 3
            i64.load offset=40
            local.tee 9
            i64.const 0
            i64.ne
            br_if 0 (;@4;)
            drop
            i32.const 320
            local.get 3
            i64.load offset=48
            local.tee 9
            i64.const 0
            i64.ne
            br_if 0 (;@4;)
            drop
            i32.const 384
            local.get 3
            i64.load offset=56
            local.tee 9
            i64.const 0
            i64.ne
            br_if 0 (;@4;)
            drop
            local.get 3
            i64.load offset=64
            local.tee 9
            i64.eqz
            br_if 1 (;@3;)
            i32.const 448
          end
          local.set 2
          local.get 1
          local.get 2
          local.get 9
          i64.ctz
          i32.wrap_i64
          i32.or
          local.get 5
          i32.load
          i32.const 9
          i32.shl
          i32.or
          i32.store
          local.get 0
          local.get 4
          i32.atomic.store offset=8
          i32.const 1
          return
        end
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 1
    i32.const -1
    i32.store
    i32.const 0)
  ;; Function 222
  ;; Public source: icu::UMemory::operator delete(void*) | third_party/externals/icu/source/common/uobject.cpp | match: exact
  (func $fn_222 (type 0) (param i32)
    local.get 0
    if  ;; label = @1
      local.get 0
      call $fn_214
    end)
  ;; Function 223
  ;; Public source: hb_vector_t<contour_point_t, false>::alloc(unsigned int, bool) | third_party/externals/harfbuzz/src/OT/Var/VARC/VARC.cc (shared by several files) | match: exact
  (func $fn_223 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load
    local.tee 3
    i32.const 0
    i32.ge_s
    if  ;; label = @1
      block  ;; label = @2
        local.get 2
        if  ;; label = @3
          local.get 1
          local.get 0
          i32.load offset=4
          local.tee 2
          local.get 1
          local.get 2
          i32.gt_u
          select
          local.tee 2
          local.get 3
          i32.gt_u
          br_if 1 (;@2;)
          local.get 2
          local.get 3
          i32.const 2
          i32.shr_u
          i32.lt_u
          br_if 1 (;@2;)
          i32.const 1
          return
        end
        local.get 1
        local.get 3
        i32.le_u
        if  ;; label = @3
          i32.const 1
          return
        end
        local.get 3
        local.set 2
        loop  ;; label = @3
          local.get 1
          local.get 2
          local.get 2
          i32.const 1
          i32.shr_u
          i32.add
          i32.const 8
          i32.add
          local.tee 2
          i32.gt_u
          br_if 0 (;@3;)
        end
      end
      block (result i32)  ;; label = @2
        local.get 2
        i32.const 357913942
        i32.ge_u
        if  ;; label = @3
          local.get 3
          i32.const -1
          i32.xor
          local.set 2
          i32.const 0
          br 1 (;@2;)
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 1
              local.get 3
              i32.const 1
              i32.sub
              i32.const -3
              i32.gt_u
              br_if 1 (;@4;)
              local.get 0
              i32.load offset=8
              call $free
              br 1 (;@4;)
            end
            local.get 0
            i32.load offset=8
            local.set 1
            block  ;; label = @5
              local.get 3
              if (result i32)  ;; label = @6
                local.get 1
              else
                local.get 1
                br_if 1 (;@5;)
                i32.const 0
              end
              local.get 2
              i32.const 12
              i32.mul
              call $fn_229
              local.tee 1
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
            local.get 2
            i32.const 12
            i32.mul
            call $malloc
            local.tee 1
            i32.eqz
            br_if 1 (;@3;)
            local.get 0
            i32.load offset=4
            i32.const 12
            i32.mul
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            local.get 0
            i32.load offset=8
            local.get 3
            memory.copy
          end
          local.get 0
          local.get 1
          i32.store offset=8
          i32.const 1
          br 1 (;@2;)
        end
        local.get 0
        i32.load
        local.tee 1
        local.get 2
        i32.ge_u
        if  ;; label = @3
          i32.const 1
          return
        end
        local.get 1
        i32.const -1
        i32.xor
        local.set 2
        i32.const 0
      end
      local.set 4
      local.get 0
      local.get 2
      i32.store
    end
    local.get 4)
  ;; Function 224
  (func $fn_224 (type 2) (param i32 i32)
    local.get 1
    if  ;; label = @1
      local.get 0
      i32.const -1
      local.get 1
      local.get 1
      call $fn_218
      call $fn_1227
    end)
  ;; Function 225
  ;; Public source: abort | match: exact
  ;; Initial table slot: 4872
  ;; Direct callers in the API: pencil_path_make_as_winding, pencil_text_style_set_font_variations
  (func $fn_225 (type 25)
    call $host_lb
    unreachable)
  ;; Function 226
  ;; Public source: hb_free | third_party/externals/harfbuzz/src/hb-common.cc | match: likely
  ;; Initial table slot: 53, 56, 177, 844, 848, 850, 854, 861, 1053, 1057, 1066, 1068, 1070, 1153, 1213, 1216, 1219, 1255, 1361, 1364, 1367, 1370, 1443, 1448, 1979, 2033, 2037, 2043, 2047, 2049, 2053, 2063, 2132, 2154, 2174, 2203, 2435, 2439, 2442, 2445, 2448, 2450, 2452, 2454, 2458, 2461, 2475, 2507, 2520, 2527, 2635, 2638, 2660, 2665, 2670, 2676, 2679, 2726, 2727, 2768, 2774, 2869, 2942, 2971, 2975, 3047, 3054, 3173, 3176, 3181, 3185, 3190, 3194, 3197, 3200, 3203, 3206, 3209, 3212, 3215, 3218, 3232, 3286, 3351, 3390, 3399, 3416, 3424, 3455, 3696, 3732, 3751, 3755, 4121, 4125, 4399, 4451, 4455, 4457, 4461, 4463, 4467, 4475, 4493, 4643, 4654, 4786, 4824, 4859, 4861, 4887, 5402, 5485, 5851, 5879, 5895, 5938, 5956, 6016, 6040, 6044, 6047, 6051, 6053, 6057, 6059, 6063, 6065, 6069, 6071, 6075, 6077, 6081, 6083, 6087, 6090, 6094, 6096, 6100, 6102, 6106, 6108, 6112, 6114, 6118, 6120, 6124, 6126, 6130, 6132, 6136, 6138, 6142, 6155, 6157, 6161, 6164, 6168, 6171, 6175, 6178, 6182, 6239, 6241, 6245, 6248, 6252, 6254, 6258, 6260, 6264, 6266, 6270, 6272, 6276, 6293, 6319, 6341, 6462, 6466, 6492, 6496, 6500, 6557, 6561, 6563, 6567, 6569, 6573, 6850, 6854, 6857, 6860, 6864, 6946, 6974, 6978, 6982, 6989, 6993, 7006, 7010, 7012, 7016, 7018, 7022, 7025, 7029, 7039, 7050, 7122, 7126, 7137, 7230, 7233, 7328, 7332, 7334, 7338, 7340, 7344, 7346, 7350, 7360, 7604, 7608, 7610, 7614, 7622, 7626, 7632, 7636, 7638, 7651, 7655, 7734, 7748, 7752, 7845, 7901, 7908, 7917, 7921, 7972, 7976, 7978, 7982, 7984, 7988, 8015, 8019, 8091, 8095, 8097, 8101, 8163, 8167, 8189, 8280, 8284, 8338, 8345, 8386, 8402, 8455, 8475, 8498, 8515, 8523, 8527, 8621, 8625, 8687, 8698, 8734, 8738, 8798, 8802, 8804, 8808, 8993, 8997, 9005, 9041, 9136, 9137, 9150, 9158, 9166, 9174, 9182, 9191, 9196, 9200, 9212, 9224, 9233, 9243, 9259, 9280, 9290, 9300, 9310, 9320, 9323, 9326, 9329, 9332, 9336, 9341, 9348, 9352
  (func $fn_226 (type 0) (param i32)
    local.get 0
    call $free)
  ;; Function 227
  ;; Public source: SkRasterPipeline::uncheckedAppend(SkRasterPipelineOp, void*) | src/core/SkRasterPipeline.cpp | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_227 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      block (result i32)  ;; label = @2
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
                                                                                          block  ;; label = @44
                                                                                            local.get 1
                                                                                            i32.const 18
                                                                                            i32.sub
                                                                                            br_table 0 (;@44;) 0 (;@44;) 1 (;@43;) 43 (;@1;) 2 (;@42;) 2 (;@42;) 3 (;@41;) 43 (;@1;) 4 (;@40;) 4 (;@40;) 5 (;@39;) 43 (;@1;) 6 (;@38;) 6 (;@38;) 35 (;@9;) 43 (;@1;) 7 (;@37;) 7 (;@37;) 8 (;@36;) 43 (;@1;) 36 (;@8;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 0 (;@44;) 2 (;@42;) 43 (;@1;) 43 (;@1;) 0 (;@44;) 2 (;@42;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 37 (;@7;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 38 (;@6;) 43 (;@1;) 35 (;@9;) 35 (;@9;) 35 (;@9;) 35 (;@9;) 35 (;@9;) 35 (;@9;) 35 (;@9;) 35 (;@9;) 35 (;@9;) 35 (;@9;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 9 (;@35;) 9 (;@35;) 10 (;@34;) 43 (;@1;) 11 (;@33;) 11 (;@33;) 12 (;@32;) 43 (;@1;) 13 (;@31;) 13 (;@31;) 14 (;@30;) 43 (;@1;) 15 (;@29;) 15 (;@29;) 16 (;@28;) 43 (;@1;) 17 (;@27;) 17 (;@27;) 18 (;@26;) 43 (;@1;) 19 (;@25;) 19 (;@25;) 20 (;@24;) 43 (;@1;) 21 (;@23;) 21 (;@23;) 22 (;@22;) 43 (;@1;) 23 (;@21;) 23 (;@21;) 24 (;@20;) 43 (;@1;) 25 (;@19;) 25 (;@19;) 26 (;@18;) 43 (;@1;) 27 (;@17;) 27 (;@17;) 28 (;@16;) 43 (;@1;) 29 (;@15;) 29 (;@15;) 30 (;@14;) 43 (;@1;) 33 (;@11;) 33 (;@11;) 34 (;@10;) 43 (;@1;) 43 (;@1;) 31 (;@13;) 31 (;@13;) 32 (;@12;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 39 (;@5;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 43 (;@1;) 40 (;@4;) 43 (;@1;)
                                                                                          end
                                                                                          i32.const 1
                                                                                          local.set 3
                                                                                          i32.const 1
                                                                                          local.set 4
                                                                                          br 42 (;@1;)
                                                                                        end
                                                                                        i32.const 1
                                                                                        local.set 3
                                                                                        i32.const 1
                                                                                        br 40 (;@2;)
                                                                                      end
                                                                                      i32.const 1
                                                                                      local.set 4
                                                                                      i32.const 2
                                                                                      local.set 3
                                                                                      br 40 (;@1;)
                                                                                    end
                                                                                    i32.const 2
                                                                                    local.set 3
                                                                                    i32.const 1
                                                                                    br 38 (;@2;)
                                                                                  end
                                                                                  i32.const 1
                                                                                  local.set 4
                                                                                  i32.const 3
                                                                                  local.set 3
                                                                                  br 38 (;@1;)
                                                                                end
                                                                                i32.const 3
                                                                                local.set 3
                                                                                i32.const 1
                                                                                br 36 (;@2;)
                                                                              end
                                                                              i32.const 1
                                                                              local.set 4
                                                                              i32.const 4
                                                                              local.set 3
                                                                              br 36 (;@1;)
                                                                            end
                                                                            i32.const 1
                                                                            local.set 4
                                                                            i32.const 19
                                                                            local.set 3
                                                                            br 35 (;@1;)
                                                                          end
                                                                          i32.const 19
                                                                          local.set 3
                                                                          i32.const 1
                                                                          br 33 (;@2;)
                                                                        end
                                                                        i32.const 1
                                                                        local.set 4
                                                                        i32.const 26
                                                                        local.set 3
                                                                        br 33 (;@1;)
                                                                      end
                                                                      i32.const 26
                                                                      local.set 3
                                                                      i32.const 1
                                                                      br 31 (;@2;)
                                                                    end
                                                                    i32.const 1
                                                                    local.set 4
                                                                    i32.const 23
                                                                    local.set 3
                                                                    br 31 (;@1;)
                                                                  end
                                                                  i32.const 23
                                                                  local.set 3
                                                                  i32.const 1
                                                                  br 29 (;@2;)
                                                                end
                                                                i32.const 1
                                                                local.set 4
                                                                i32.const 24
                                                                local.set 3
                                                                br 29 (;@1;)
                                                              end
                                                              i32.const 24
                                                              local.set 3
                                                              i32.const 1
                                                              br 27 (;@2;)
                                                            end
                                                            i32.const 1
                                                            local.set 4
                                                            i32.const 25
                                                            local.set 3
                                                            br 27 (;@1;)
                                                          end
                                                          i32.const 25
                                                          local.set 3
                                                          i32.const 1
                                                          br 25 (;@2;)
                                                        end
                                                        i32.const 1
                                                        local.set 4
                                                        i32.const 16
                                                        local.set 3
                                                        br 25 (;@1;)
                                                      end
                                                      i32.const 16
                                                      local.set 3
                                                      i32.const 1
                                                      br 23 (;@2;)
                                                    end
                                                    i32.const 1
                                                    local.set 4
                                                    i32.const 20
                                                    local.set 3
                                                    br 23 (;@1;)
                                                  end
                                                  i32.const 20
                                                  local.set 3
                                                  i32.const 1
                                                  br 21 (;@2;)
                                                end
                                                i32.const 1
                                                local.set 4
                                                i32.const 21
                                                local.set 3
                                                br 21 (;@1;)
                                              end
                                              i32.const 21
                                              local.set 3
                                              i32.const 1
                                              br 19 (;@2;)
                                            end
                                            i32.const 1
                                            local.set 4
                                            i32.const 22
                                            local.set 3
                                            br 19 (;@1;)
                                          end
                                          i32.const 22
                                          local.set 3
                                          i32.const 1
                                          br 17 (;@2;)
                                        end
                                        i32.const 1
                                        local.set 4
                                        i32.const 18
                                        local.set 3
                                        br 17 (;@1;)
                                      end
                                      i32.const 18
                                      local.set 3
                                      i32.const 1
                                      br 15 (;@2;)
                                    end
                                    i32.const 1
                                    local.set 4
                                    i32.const 7
                                    local.set 3
                                    br 15 (;@1;)
                                  end
                                  i32.const 7
                                  local.set 3
                                  i32.const 1
                                  br 13 (;@2;)
                                end
                                i32.const 1
                                local.set 4
                                i32.const 11
                                local.set 3
                                br 13 (;@1;)
                              end
                              i32.const 11
                              local.set 3
                              i32.const 1
                              br 11 (;@2;)
                            end
                            i32.const 1
                            local.set 4
                            i32.const 12
                            local.set 3
                            br 11 (;@1;)
                          end
                          i32.const 12
                          local.set 3
                          i32.const 1
                          br 9 (;@2;)
                        end
                        i32.const 1
                        local.set 4
                        i32.const 13
                        local.set 3
                        br 9 (;@1;)
                      end
                      i32.const 13
                      local.set 3
                      i32.const 1
                      br 7 (;@2;)
                    end
                    i32.const 4
                    local.set 3
                    i32.const 1
                    br 6 (;@2;)
                  end
                  i32.const 28
                  local.set 3
                  i32.const 1
                  br 5 (;@2;)
                end
                i32.const 1
                local.set 8
                i32.const 4
                local.set 3
                i32.const 1
                local.set 4
                br 5 (;@1;)
              end
              local.get 0
              local.get 2
              i32.const 8
              i32.add
              i32.const 130000
              i32.load
              call $via_image_encode_to_bytes_5974
              local.get 0
              local.get 2
              i32.const 130000
              i32.load
              call $via_image_encode_to_bytes_5974
              br 2 (;@3;)
            end
            local.get 2
            local.get 0
            call $via_image_encode_to_bytes_5969
            i32.store
            br 1 (;@3;)
          end
          local.get 2
          local.get 0
          call $via_image_encode_to_bytes_5969
          i32.store offset=4
        end
        i32.const 0
      end
      local.set 8
    end
    local.get 0
    i32.load offset=8
    local.set 10
    i32.const 0
    local.get 0
    i32.load
    local.tee 7
    i32.load offset=4
    local.tee 5
    i32.sub
    i32.const 3
    i32.and
    local.tee 9
    i32.const 12
    i32.or
    local.get 7
    i32.load offset=8
    local.get 5
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 7
      i32.const 12
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 7
      i32.load offset=4
      local.tee 5
      i32.sub
      i32.const 3
      i32.and
      local.set 9
    end
    local.get 7
    local.get 5
    local.get 9
    i32.add
    local.tee 5
    i32.const 12
    i32.add
    i32.store offset=4
    local.get 5
    local.get 2
    i32.store offset=8
    local.get 5
    local.get 1
    i32.store offset=4
    local.get 5
    local.get 10
    i32.store
    local.get 0
    local.get 5
    i32.store offset=8
    local.get 0
    local.get 0
    i32.load offset=16
    i32.const 1
    i32.add
    i32.store offset=16
    block  ;; label = @1
      local.get 4
      local.get 8
      i32.or
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const 30
      i32.ge_u
      if  ;; label = @2
        unreachable
      end
      local.get 3
      i32.const 2
      i32.shl
      i32.const 129996
      i32.add
      i32.load
      local.set 3
      local.get 0
      i32.load offset=44
      local.tee 5
      local.get 0
      i32.load offset=48
      local.tee 7
      i32.const 12
      i32.mul
      i32.add
      local.set 1
      block  ;; label = @2
        block  ;; label = @3
          local.get 7
          i32.eqz
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 5
            i32.load
            local.get 2
            i32.eq
            br_if 1 (;@3;)
            local.get 5
            i32.const 12
            i32.add
            local.tee 5
            local.get 1
            i32.ne
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        local.get 1
        local.get 5
        i32.eq
        br_if 0 (;@2;)
        local.get 5
        local.get 4
        local.get 5
        i32.load8_u offset=8
        i32.or
        i32.store8 offset=8
        local.get 5
        local.get 8
        local.get 5
        i32.load8_u offset=9
        i32.or
        i32.store8 offset=9
        br 1 (;@1;)
      end
      local.get 6
      local.get 8
      i32.store8 offset=13
      local.get 6
      local.get 4
      i32.store8 offset=12
      local.get 6
      local.get 3
      i32.store offset=8
      local.get 6
      local.get 2
      i32.store offset=4
      local.get 0
      i32.const 44
      i32.add
      local.get 6
      i32.const 4
      i32.add
      call $via_image_encode_to_bytes_3641
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 228
  ;; Public source: uprv_malloc | third_party/externals/icu/source/common/cmemory.cpp | match: exact
  (func $fn_228 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.eqz
    if  ;; label = @1
      i32.const 363968
      return
    end
    i32.const 1856408
    i32.load
    local.tee 1
    if  ;; label = @1
      i32.const 1856412
      i32.load
      local.get 0
      local.get 1
      call_indirect (type 3)
      return
    end
    local.get 0
    call $malloc)
  ;; Function 229
  ;; Public source: emscripten_builtin_realloc | match: close
  (func $fn_229 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.eqz
    if  ;; label = @1
      local.get 1
      call $malloc
      return
    end
    local.get 1
    i32.const -64
    i32.ge_u
    if  ;; label = @1
      i32.const 1870720
      i32.const 48
      i32.store
      i32.const 0
      return
    end
    block (result i32)  ;; label = @1
      i32.const 16
      local.get 1
      i32.const 11
      i32.add
      i32.const -8
      i32.and
      local.get 1
      i32.const 11
      i32.lt_u
      select
      local.set 6
      local.get 0
      i32.const 8
      i32.sub
      local.tee 4
      i32.load offset=4
      local.tee 9
      i32.const -8
      i32.and
      local.set 8
      block  ;; label = @2
        local.get 9
        i32.const 3
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 6
          i32.const 256
          i32.lt_u
          br_if 1 (;@2;)
          local.get 6
          i32.const 4
          i32.add
          local.get 8
          i32.le_u
          if  ;; label = @4
            local.get 4
            local.set 2
            local.get 8
            local.get 6
            i32.sub
            i32.const 1871204
            i32.load
            i32.const 1
            i32.shl
            i32.le_u
            br_if 2 (;@2;)
          end
          i32.const 0
          br 2 (;@1;)
        end
        local.get 4
        local.get 8
        i32.add
        local.set 7
        block  ;; label = @3
          local.get 6
          local.get 8
          i32.le_u
          if  ;; label = @4
            local.get 8
            local.get 6
            i32.sub
            local.tee 3
            i32.const 16
            i32.lt_u
            br_if 1 (;@3;)
            local.get 4
            local.get 6
            local.get 9
            i32.const 1
            i32.and
            i32.or
            i32.const 2
            i32.or
            i32.store offset=4
            local.get 4
            local.get 6
            i32.add
            local.tee 2
            local.get 3
            i32.const 3
            i32.or
            i32.store offset=4
            local.get 7
            local.get 7
            i32.load offset=4
            i32.const 1
            i32.or
            i32.store offset=4
            local.get 2
            local.get 3
            call $fn_2712
            br 1 (;@3;)
          end
          i32.const 1870748
          i32.load
          local.get 7
          i32.eq
          if  ;; label = @4
            i32.const 1870736
            i32.load
            local.get 8
            i32.add
            local.tee 8
            local.get 6
            i32.le_u
            br_if 2 (;@2;)
            local.get 4
            local.get 6
            local.get 9
            i32.const 1
            i32.and
            i32.or
            i32.const 2
            i32.or
            i32.store offset=4
            local.get 4
            local.get 6
            i32.add
            local.tee 3
            local.get 8
            local.get 6
            i32.sub
            local.tee 2
            i32.const 1
            i32.or
            i32.store offset=4
            i32.const 1870736
            local.get 2
            i32.store
            i32.const 1870748
            local.get 3
            i32.store
            br 1 (;@3;)
          end
          i32.const 1870744
          i32.load
          local.get 7
          i32.eq
          if  ;; label = @4
            i32.const 1870732
            i32.load
            local.get 8
            i32.add
            local.tee 3
            local.get 6
            i32.lt_u
            br_if 2 (;@2;)
            block  ;; label = @5
              local.get 3
              local.get 6
              i32.sub
              local.tee 2
              i32.const 16
              i32.ge_u
              if  ;; label = @6
                local.get 4
                local.get 6
                local.get 9
                i32.const 1
                i32.and
                i32.or
                i32.const 2
                i32.or
                i32.store offset=4
                local.get 4
                local.get 6
                i32.add
                local.tee 8
                local.get 2
                i32.const 1
                i32.or
                i32.store offset=4
                local.get 3
                local.get 4
                i32.add
                local.tee 3
                local.get 2
                i32.store
                local.get 3
                local.get 3
                i32.load offset=4
                i32.const -2
                i32.and
                i32.store offset=4
                br 1 (;@5;)
              end
              local.get 4
              local.get 9
              i32.const 1
              i32.and
              local.get 3
              i32.or
              i32.const 2
              i32.or
              i32.store offset=4
              local.get 3
              local.get 4
              i32.add
              local.tee 2
              local.get 2
              i32.load offset=4
              i32.const 1
              i32.or
              i32.store offset=4
              i32.const 0
              local.set 8
              i32.const 0
              local.set 2
            end
            i32.const 1870744
            local.get 8
            i32.store
            i32.const 1870732
            local.get 2
            i32.store
            br 1 (;@3;)
          end
          local.get 7
          i32.load offset=4
          local.tee 3
          i32.const 2
          i32.and
          br_if 1 (;@2;)
          local.get 3
          i32.const -8
          i32.and
          local.get 8
          i32.add
          local.tee 11
          local.get 6
          i32.lt_u
          br_if 1 (;@2;)
          local.get 11
          local.get 6
          i32.sub
          local.set 12
          local.get 7
          i32.load offset=12
          local.set 5
          block  ;; label = @4
            local.get 3
            i32.const 255
            i32.le_u
            if  ;; label = @5
              local.get 7
              i32.load offset=8
              local.tee 2
              local.get 5
              i32.eq
              if  ;; label = @6
                i32.const 1870724
                i32.const 1870724
                i32.load
                i32.const -2
                local.get 3
                i32.const 3
                i32.shr_u
                i32.rotl
                i32.and
                i32.store
                br 2 (;@4;)
              end
              local.get 2
              local.get 5
              i32.store offset=12
              local.get 5
              local.get 2
              i32.store offset=8
              br 1 (;@4;)
            end
            local.get 7
            i32.load offset=24
            local.set 10
            block  ;; label = @5
              local.get 5
              local.get 7
              i32.ne
              if  ;; label = @6
                local.get 7
                i32.load offset=8
                local.tee 2
                local.get 5
                i32.store offset=12
                local.get 5
                local.get 2
                i32.store offset=8
                br 1 (;@5;)
              end
              block  ;; label = @6
                local.get 7
                i32.load offset=20
                local.tee 2
                if (result i32)  ;; label = @7
                  local.get 7
                  i32.const 20
                  i32.add
                else
                  local.get 7
                  i32.load offset=16
                  local.tee 2
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 7
                  i32.const 16
                  i32.add
                end
                local.set 8
                loop  ;; label = @7
                  local.get 8
                  local.set 3
                  local.get 2
                  local.tee 5
                  i32.const 20
                  i32.add
                  local.set 8
                  local.get 2
                  i32.load offset=20
                  local.tee 2
                  br_if 0 (;@7;)
                  local.get 5
                  i32.const 16
                  i32.add
                  local.set 8
                  local.get 5
                  i32.load offset=16
                  local.tee 2
                  br_if 0 (;@7;)
                end
                local.get 3
                i32.const 0
                i32.store
                br 1 (;@5;)
              end
              i32.const 0
              local.set 5
            end
            local.get 10
            i32.eqz
            br_if 0 (;@4;)
            block  ;; label = @5
              local.get 7
              i32.load offset=28
              local.tee 3
              i32.const 2
              i32.shl
              local.tee 2
              i32.load offset=1871028
              local.get 7
              i32.eq
              if  ;; label = @6
                local.get 2
                i32.const 1871028
                i32.add
                local.get 5
                i32.store
                local.get 5
                br_if 1 (;@5;)
                i32.const 1870728
                i32.const 1870728
                i32.load
                i32.const -2
                local.get 3
                i32.rotl
                i32.and
                i32.store
                br 2 (;@4;)
              end
              block  ;; label = @6
                local.get 7
                local.get 10
                i32.load offset=16
                i32.eq
                if  ;; label = @7
                  local.get 10
                  local.get 5
                  i32.store offset=16
                  br 1 (;@6;)
                end
                local.get 10
                local.get 5
                i32.store offset=20
              end
              local.get 5
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 5
            local.get 10
            i32.store offset=24
            local.get 7
            i32.load offset=16
            local.tee 2
            if  ;; label = @5
              local.get 5
              local.get 2
              i32.store offset=16
              local.get 2
              local.get 5
              i32.store offset=24
            end
            local.get 7
            i32.load offset=20
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            local.get 2
            i32.store offset=20
            local.get 2
            local.get 5
            i32.store offset=24
          end
          local.get 12
          i32.const 15
          i32.le_u
          if  ;; label = @4
            local.get 4
            local.get 9
            i32.const 1
            i32.and
            local.get 11
            i32.or
            i32.const 2
            i32.or
            i32.store offset=4
            local.get 4
            local.get 11
            i32.add
            local.tee 2
            local.get 2
            i32.load offset=4
            i32.const 1
            i32.or
            i32.store offset=4
            br 1 (;@3;)
          end
          local.get 4
          local.get 6
          local.get 9
          i32.const 1
          i32.and
          i32.or
          i32.const 2
          i32.or
          i32.store offset=4
          local.get 4
          local.get 6
          i32.add
          local.tee 3
          local.get 12
          i32.const 3
          i32.or
          i32.store offset=4
          local.get 4
          local.get 11
          i32.add
          local.tee 2
          local.get 2
          i32.load offset=4
          i32.const 1
          i32.or
          i32.store offset=4
          local.get 3
          local.get 12
          call $fn_2712
        end
        local.get 4
        local.set 2
      end
      local.get 2
    end
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.const 8
      i32.add
      return
    end
    local.get 1
    call $malloc
    local.tee 4
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 4
    local.get 0
    i32.const -4
    i32.const -8
    local.get 0
    i32.const 4
    i32.sub
    i32.load
    local.tee 2
    i32.const 3
    i32.and
    select
    local.get 2
    i32.const -8
    i32.and
    i32.add
    local.tee 2
    local.get 1
    local.get 1
    local.get 2
    i32.gt_u
    select
    call $fn_1063
    local.get 0
    call $free
    local.get 4)
  ;; Function 230
  ;; Public source: sk_report_container_overflow_and_die() | src/core/SkContainers.cpp | match: likely
  ;; Direct callers in the API: pencil_runtime_effect_make_shader, pencil_text_style_set_font_variations
  (func $fn_230 (type 25)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 68
    i32.store offset=4
    local.get 0
    i32.const 43253
    i32.store
    i32.const 124899
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 231
  ;; Direct callers in the API: pencil_pdf_make_document, pencil_runtime_effect_make_shader, pencil_text_style_set_font_variations
  (func $fn_231 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 1
    i32.store offset=12
    i32.const 1853296
    i32.atomic.load
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 2
    local.get 1
    i32.store offset=8
    block  ;; label = @1
      local.get 2
      i32.load offset=8
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 2
      i32.load offset=12
      local.tee 1
      i32.store offset=4
      local.get 2
      i32.load offset=8
      local.tee 3
      i32.const 0
      local.get 0
      local.get 1
      local.get 3
      i32.load
      i32.load offset=12
      call_indirect (type 6)
      local.get 2
      i32.load offset=8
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
    local.get 2
    i32.load offset=12
    call $fn_6432
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 232
  ;; Public source: SkArenaAlloc::ensureSpace(unsigned int, unsigned int) | src/core/SkArenaAlloc.cpp | match: close
  (func $fn_232 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.const -14
      i32.ge_u
      br_if 0 (;@1;)
      local.get 1
      i32.const 14
      i32.add
      local.tee 3
      i32.const 0
      local.get 2
      i32.sub
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.tee 1
      i32.const 63
      i32.and
      local.tee 4
      i32.const 2
      i32.shl
      local.tee 5
      i32.const 909588
      i32.add
      i32.load
      local.set 6
      local.get 2
      local.get 3
      i32.add
      i32.const 1
      i32.sub
      local.set 3
      block  ;; label = @2
        local.get 4
        i32.const 46
        i32.ge_u
        if  ;; label = @3
          local.get 1
          i32.const 6
          i32.shr_u
          local.set 2
          br 1 (;@2;)
        end
        local.get 5
        i32.const 909592
        i32.add
        i32.load
        i32.const -1
        local.get 1
        i32.const 6
        i32.shr_u
        local.tee 2
        i32.div_u
        i32.ge_u
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.const 1
        i32.add
        i32.const 63
        i32.and
        local.get 1
        i32.const -64
        i32.and
        i32.or
        i32.store offset=12
      end
      local.get 3
      local.get 2
      local.get 6
      i32.mul
      local.tee 1
      local.get 1
      local.get 3
      i32.lt_u
      select
      local.tee 1
      i32.const 4095
      i32.const 15
      local.get 1
      i32.const 32768
      i32.gt_u
      select
      local.tee 2
      i32.const -1
      i32.xor
      local.tee 3
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      local.get 2
      i32.add
      local.get 3
      i32.and
      local.tee 2
      i32.const 2
      call $fn_313
      local.tee 1
      i32.store offset=4
      local.get 0
      local.get 1
      local.get 2
      i32.add
      i32.store offset=8
      local.get 1
      local.get 0
      i32.load
      i32.store align=1
      local.get 0
      local.get 0
      i32.load offset=4
      local.tee 1
      i32.const 4
      i32.add
      i32.store offset=4
      local.get 1
      i32.const 180
      i32.store offset=4 align=1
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
      return
    end
    call $fn_225
    unreachable)
  ;; Function 233
  ;; Public source: SkSL::ErrorReporter::error(SkSL::Position, std::__2::basic_string_view<char, std::__2::char_traits<char>>) | src/sksl/SkSLErrorReporter.cpp | match: exact
  (func $fn_233 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i64.load align=4
        local.tee 7
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.tee 2
        i32.const 8
        i32.lt_s
        br_if 0 (;@2;)
        local.get 7
        i32.wrap_i64
        local.tee 4
        local.get 2
        i32.add
        local.set 5
        local.get 4
        local.set 6
        loop  ;; label = @3
          local.get 6
          i32.const 60
          local.get 2
          i32.const 7
          i32.sub
          call $fn_471
          local.tee 2
          i32.eqz
          br_if 1 (;@2;)
          local.get 2
          i64.load align=1
          i64.const 4489613097665777724
          i64.ne
          if  ;; label = @4
            local.get 5
            local.get 2
            i32.const 1
            i32.add
            local.tee 6
            i32.sub
            local.tee 2
            i32.const 8
            i32.ge_s
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
        end
        local.get 2
        local.get 5
        i32.eq
        br_if 0 (;@2;)
        local.get 2
        local.get 4
        i32.sub
        i32.const -1
        i32.ne
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 0
      i32.load offset=12
      i32.const 1
      i32.add
      i32.store offset=12
      local.get 3
      local.get 7
      i64.store offset=24
      local.get 3
      local.get 1
      i32.load
      local.tee 1
      i32.store offset=20
      local.get 0
      i32.load
      i32.load offset=8
      local.set 2
      local.get 3
      local.get 7
      i64.store offset=8
      local.get 3
      local.get 1
      i32.store offset=4
      local.get 0
      local.get 3
      i32.const 8
      i32.add
      local.get 3
      i32.const 4
      i32.add
      local.get 2
      call_indirect (type 4)
    end
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 234
  ;; Public source: SkString::SkString(SkString&&) | src/core/SkString.cpp | match: likely
  ;; Direct callers in the API: pencil_make_webgl_gr_context, pencil_pdf_make_document, pencil_text_style_add_font_feature
  (func $fn_234 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 1
    i32.load
    local.set 2
    local.get 1
    i32.const 0
    i32.store
    local.get 0
    local.get 2
    i32.store
    local.get 1
    i32.load
    local.set 2
    local.get 1
    i32.const 1853300
    i32.store
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 1853300
      i32.eq
      br_if 0 (;@1;)
      local.get 2
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      call $free
    end
    local.get 0)
  ;; Function 235
  ;; Public source: strcmp | match: exact
  ;; Direct callers in the API: pencil_make_webgl_gr_context
  (func $fn_235 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 1
    i32.load8_u
    local.set 2
    block  ;; label = @1
      local.get 0
      i32.load8_u
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 3
      i32.ne
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 1
        i32.load8_u offset=1
        local.set 2
        local.get 0
        i32.load8_u offset=1
        local.tee 3
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        i32.const 1
        i32.add
        local.set 1
        local.get 0
        i32.const 1
        i32.add
        local.set 0
        local.get 2
        local.get 3
        i32.eq
        br_if 0 (;@2;)
      end
    end
    local.get 3
    local.get 2
    i32.sub)
  ;; Function 236
  ;; Public source: SkString::SkString(char const*) | src/core/SkString.cpp | match: close
  ;; Direct callers in the API: pencil_font_collection_make, pencil_paragraph_style_make, pencil_pdf_make_document
  (func $fn_236 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 0
    i32.store
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        call $fn_218
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const -10
        i32.le_u
        if  ;; label = @3
          local.get 2
          i32.const 12
          i32.add
          local.tee 3
          local.get 2
          i32.const 9
          i32.add
          i32.ge_u
          br_if 2 (;@1;)
        end
        call $fn_1138
        unreachable
      end
      local.get 0
      i32.const 1853300
      i32.store
      local.get 0
      return
    end
    local.get 3
    i32.const -4
    i32.and
    call $allocate_or_abort_207
    local.tee 3
    i32.const 0
    i32.store8 offset=8
    local.get 3
    i32.const 1
    i32.store offset=4
    local.get 3
    local.get 2
    i32.store
    local.get 3
    i32.const 8
    i32.add
    local.set 4
    local.get 2
    if  ;; label = @1
      local.get 4
      local.get 1
      local.get 2
      memory.copy
    end
    local.get 2
    local.get 4
    i32.add
    i32.const 0
    i32.store8
    local.get 0
    i32.load
    local.set 1
    local.get 0
    local.get 3
    i32.store
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 1853300
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      call $free
    end
    local.get 0)
  ;; Function 237
  ;; Public source: std::__throw_bad_array_new_length[abi:nn190106]() | modules/skparagraph/src/FontCollection.cpp (shared by several files) | match: likely
  ;; Initial table slot: 5119
  ;; Direct callers in the API: pencil_path_make_as_winding
  (func $fn_237 (type 25)
    call $fn_225
    unreachable)
  ;; Function 238
  ;; Public source: SkTDStorage::append() | src/core/SkTDArray.cpp | match: exact
  (func $fn_238 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=12
    local.tee 1
    local.get 0
    i32.load offset=8
    i32.lt_s
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.const 1
      i32.add
      i32.store offset=12
      return
    end
    local.get 0
    local.get 1
    i32.const 1
    i32.const 0
    call $fn_1581
    drop)
  ;; Function 239
  ;; Public source: OT::OpenTypeFontFile* hb_serialize_context_t::push<OT::OpenTypeFontFile>() | third_party/externals/harfbuzz/src/hb-face-builder.cc | match: close
  (func $fn_239 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=24
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load offset=28
        local.tee 1
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 0
          i32.const 32
          i32.add
          local.tee 1
          local.get 0
          i32.load offset=36
          i32.const 1
          i32.add
          i32.const 0
          call $fn_242
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.const 1152
          call $malloc
          local.tee 2
          i32.store offset=12
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.load offset=4
              local.tee 2
              local.get 1
              i32.load
              i32.ge_s
              if  ;; label = @6
                local.get 1
                local.get 2
                i32.const 1
                i32.add
                i32.const 0
                call $fn_242
                i32.eqz
                br_if 1 (;@5;)
                local.get 1
                i32.load offset=4
                local.set 2
              end
              local.get 1
              local.get 2
              i32.const 1
              i32.add
              i32.store offset=4
              local.get 1
              i32.load offset=8
              local.get 2
              i32.const 2
              i32.shl
              i32.add
              local.get 3
              i32.load offset=12
              i32.store
              br 1 (;@4;)
            end
            i32.const 1858944
            i32.const 810032
            i32.load
            i32.store
          end
          local.get 3
          i32.load offset=12
          local.tee 1
          i32.const 0
          i32.store offset=1116
          local.get 1
          local.get 1
          i32.const 1116
          i32.add
          i32.store offset=1080
          local.get 1
          local.get 1
          i32.const 1080
          i32.add
          i32.store offset=1044
          local.get 1
          local.get 1
          i32.const 1044
          i32.add
          i32.store offset=1008
          local.get 1
          local.get 1
          i32.const 1008
          i32.add
          i32.store offset=972
          local.get 1
          local.get 1
          i32.const 972
          i32.add
          i32.store offset=936
          local.get 1
          local.get 1
          i32.const 936
          i32.add
          i32.store offset=900
          local.get 1
          local.get 1
          i32.const 900
          i32.add
          i32.store offset=864
          local.get 1
          local.get 1
          i32.const 864
          i32.add
          i32.store offset=828
          local.get 1
          local.get 1
          i32.const 828
          i32.add
          i32.store offset=792
          local.get 1
          local.get 1
          i32.const 792
          i32.add
          i32.store offset=756
          local.get 1
          local.get 1
          i32.const 756
          i32.add
          i32.store offset=720
          local.get 1
          local.get 1
          i32.const 720
          i32.add
          i32.store offset=684
          local.get 1
          local.get 1
          i32.const 684
          i32.add
          i32.store offset=648
          local.get 1
          local.get 1
          i32.const 648
          i32.add
          i32.store offset=612
          local.get 1
          local.get 1
          i32.const 612
          i32.add
          i32.store offset=576
          local.get 1
          local.get 1
          i32.const 576
          i32.add
          i32.store offset=540
          local.get 1
          local.get 1
          i32.const 540
          i32.add
          i32.store offset=504
          local.get 1
          local.get 1
          i32.const 504
          i32.add
          i32.store offset=468
          local.get 1
          local.get 1
          i32.const 468
          i32.add
          i32.store offset=432
          local.get 1
          local.get 1
          i32.const 432
          i32.add
          i32.store offset=396
          local.get 1
          local.get 1
          i32.const 396
          i32.add
          i32.store offset=360
          local.get 1
          local.get 1
          i32.const 360
          i32.add
          i32.store offset=324
          local.get 1
          local.get 1
          i32.const 324
          i32.add
          i32.store offset=288
          local.get 1
          local.get 1
          i32.const 288
          i32.add
          i32.store offset=252
          local.get 1
          local.get 1
          i32.const 252
          i32.add
          i32.store offset=216
          local.get 1
          local.get 1
          i32.const 216
          i32.add
          i32.store offset=180
          local.get 1
          local.get 1
          i32.const 180
          i32.add
          i32.store offset=144
          local.get 1
          local.get 1
          i32.const 144
          i32.add
          i32.store offset=108
          local.get 1
          local.get 1
          i32.const 108
          i32.add
          i32.store offset=72
          local.get 1
          local.get 1
          i32.const 72
          i32.add
          i32.store offset=36
          local.get 1
          local.get 1
          i32.const 36
          i32.add
          i32.store
          local.get 0
          local.get 1
          i32.store offset=28
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=24
        br_if 1 (;@1;)
        local.get 0
        i32.const 1
        i32.store offset=24
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      i32.load
      i32.store offset=28
      local.get 1
      i32.const 0
      i32.store offset=32 align=1
      local.get 1
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=16 align=1
      local.get 1
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=1
      local.get 1
      local.get 0
      i32.load offset=4
      i32.store
      local.get 1
      local.get 0
      i32.load offset=8
      i32.store offset=4
      local.get 1
      local.get 0
      i32.load offset=44
      i32.store offset=32
      local.get 0
      local.get 1
      i32.store offset=44
    end
    local.get 0
    i32.load offset=4
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 240
  ;; Public source: hb_serialize_context_t::pop_pack(bool) | third_party/externals/harfbuzz/src/hb-face-builder.cc (shared by several files) | match: exact
  (func $fn_240 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get 0
    i32.load offset=44
    local.tee 2
    i32.store offset=4
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=24
      i32.const 31
      i32.rotl
      local.tee 3
      i32.const 8
      i32.gt_u
      br_if 0 (;@1;)
      i32.const 1
      local.get 3
      i32.shl
      i32.const 275
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      i32.load offset=32
      i32.store offset=44
      local.get 0
      i32.load offset=4
      local.set 5
      local.get 2
      i32.const 0
      i32.store offset=32
      local.get 2
      local.get 5
      i32.store offset=4
      local.get 2
      i32.load
      local.set 3
      local.get 0
      i32.load offset=16
      local.set 7
      local.get 0
      i32.const 0
      i32.store offset=16
      local.get 0
      local.get 7
      local.get 3
      local.get 7
      select
      i32.store offset=4
      local.get 3
      local.get 5
      i32.eq
      br_if 0 (;@1;)
      local.get 5
      local.get 3
      i32.sub
      local.set 5
      block  ;; label = @2
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.const 0
        i32.store offset=28
        local.get 4
        local.get 3
        i32.store offset=20
        local.get 4
        i32.const 128
        local.get 5
        local.get 5
        i32.const 128
        i32.ge_s
        select
        i32.store offset=24
        local.get 4
        i32.const 20
        i32.add
        call $fn_1322
        local.set 3
        local.get 2
        i32.load offset=12
        local.set 6
        local.get 2
        i32.load offset=16
        local.set 2
        local.get 4
        i32.const 0
        i32.store offset=16
        local.get 4
        local.get 2
        i32.store offset=8
        local.get 4
        local.get 6
        i32.const 12
        i32.mul
        i32.store offset=12
        local.get 4
        i32.const 8
        i32.add
        call $fn_1322
        local.get 3
        i32.xor
        local.set 8
        local.get 4
        local.get 0
        i32.load offset=92
        if (result i32)  ;; label = @3
          local.get 0
          i32.const 60
          i32.add
          local.get 4
          i32.const 4
          i32.add
          local.get 8
          call $fn_4720
          local.tee 2
          i32.const 8
          i32.add
          i32.const 810032
          local.get 2
          select
        else
          i32.const 810032
        end
        i32.load
        local.tee 6
        i32.store offset=20
        local.get 4
        i32.load offset=4
        local.set 2
        local.get 6
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 0
          i32.load offset=52
          local.get 6
          i32.le_u
          if  ;; label = @4
            i32.const 1858944
            local.tee 1
            i32.const 810032
            i32.load
            i32.store
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=56
          local.get 6
          i32.const 2
          i32.shl
          i32.add
          local.set 1
        end
        local.get 2
        i32.load offset=24
        local.tee 5
        if  ;; label = @3
          local.get 2
          i32.load offset=28
          local.tee 3
          local.get 5
          i32.const 12
          i32.mul
          i32.add
          local.set 5
          local.get 1
          i32.load
          local.tee 2
          i32.const 20
          i32.add
          local.set 7
          loop  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 2
                i32.load offset=24
                local.tee 1
                local.get 2
                i32.load offset=20
                i32.ge_s
                if  ;; label = @7
                  local.get 7
                  local.get 1
                  i32.const 1
                  i32.add
                  i32.const 0
                  call $fn_223
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 2
                  i32.load offset=24
                  local.set 1
                end
                local.get 2
                local.get 1
                i32.const 1
                i32.add
                i32.store offset=24
                local.get 2
                i32.load offset=28
                local.get 1
                i32.const 12
                i32.mul
                i32.add
                local.tee 1
                local.get 3
                i32.load offset=8
                i32.store offset=8
                local.get 1
                local.get 3
                i64.load align=4
                i64.store align=4
                br 1 (;@5;)
              end
              i32.const 1858944
              i32.const 810032
              i64.load
              i64.store
              i32.const 1858952
              i32.const 810040
              i32.load
              i32.store
            end
            local.get 3
            i32.const 12
            i32.add
            local.tee 3
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 4
          i32.load offset=4
          local.set 2
        end
        local.get 2
        i32.load offset=8
        i32.const 1
        i32.sub
        i32.const -3
        i32.le_u
        if  ;; label = @3
          local.get 2
          i32.const 0
          i32.store offset=12
          local.get 2
          i32.load offset=16
          call $free
        end
        local.get 2
        i32.const 0
        i32.store offset=16
        local.get 2
        i64.const 0
        i64.store offset=8 align=4
        local.get 2
        i32.load offset=20
        i32.const 1
        i32.sub
        i32.const -3
        i32.le_u
        if  ;; label = @3
          local.get 2
          i32.const 0
          i32.store offset=24
          local.get 2
          i32.load offset=28
          call $free
        end
        local.get 2
        i32.const 0
        i32.store offset=28
        local.get 2
        i64.const 0
        i64.store offset=20 align=4
        local.get 4
        i32.load offset=4
        local.tee 1
        local.get 0
        i32.load offset=28
        i32.store
        local.get 0
        local.get 1
        i32.store offset=28
        br 1 (;@1;)
      end
      local.get 0
      local.get 0
      i32.load offset=8
      local.get 5
      i32.sub
      local.tee 3
      i32.store offset=8
      local.get 7
      i32.eqz
      if  ;; label = @2
        local.get 5
        if  ;; label = @3
          local.get 3
          local.get 2
          i32.load
          local.get 5
          memory.copy
        end
        local.get 0
        i32.load offset=8
        local.set 3
        local.get 4
        i32.load offset=4
        local.set 2
      end
      local.get 2
      local.get 3
      i32.store
      local.get 2
      local.get 3
      local.get 5
      i32.add
      i32.store offset=4
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=52
          local.tee 3
          local.get 0
          i32.load offset=48
          i32.ge_s
          if  ;; label = @4
            local.get 0
            i32.const 48
            i32.add
            local.get 3
            i32.const 1
            i32.add
            i32.const 0
            call $fn_242
            i32.eqz
            br_if 1 (;@3;)
            local.get 0
            i32.load offset=52
            local.set 3
            local.get 4
            i32.load offset=4
            local.set 2
          end
          local.get 0
          local.get 3
          i32.const 1
          i32.add
          i32.store offset=52
          local.get 0
          i32.load offset=56
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          local.get 2
          i32.store
          br 1 (;@2;)
        end
        i32.const 1858944
        i32.const 810032
        i32.load
        i32.store
      end
      local.get 0
      i32.load offset=24
      local.set 2
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=48
            i32.const 0
            i32.ge_s
            br_if 0 (;@4;)
            local.get 2
            br_if 0 (;@4;)
            local.get 0
            i32.const 1
            i32.store offset=24
            br 1 (;@3;)
          end
          local.get 2
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 4
        i32.load offset=4
        local.tee 0
        i32.load offset=8
        i32.const 1
        i32.sub
        i32.const -3
        i32.le_u
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store offset=12
          local.get 0
          i32.load offset=16
          call $free
        end
        local.get 0
        i32.const 0
        i32.store offset=16
        local.get 0
        i64.const 0
        i64.store offset=8 align=4
        local.get 0
        i32.load offset=20
        i32.const 1
        i32.sub
        i32.const -3
        i32.le_u
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store offset=24
          local.get 0
          i32.load offset=28
          call $free
        end
        local.get 0
        i32.const 0
        i32.store offset=28
        local.get 0
        i64.const 0
        i64.store offset=20 align=4
        i32.const 0
        local.set 6
        br 1 (;@1;)
      end
      local.get 4
      local.get 0
      i32.load offset=52
      i32.const 1
      i32.sub
      i32.store offset=20
      block  ;; label = @2
        local.get 1
        if (result i32)  ;; label = @3
          local.get 0
          i32.const 60
          i32.add
          local.get 4
          i32.const 4
          i32.add
          local.get 8
          local.get 4
          i32.const 20
          i32.add
          call $fn_4719
          local.get 0
          i32.load offset=24
        else
          i32.const 0
        end
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=72
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        local.get 0
        i32.const 1
        i32.store offset=24
      end
      local.get 4
      i32.load offset=20
      local.set 6
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0
    local.get 6)
  ;; Function 241
  ;; Direct callers in the API: pencil_make_onscreen_gl_surface
  (func $fn_241 (type 0) (param i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=112
      local.tee 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.atomic.load offset=8
        br_if 1 (;@1;)
        local.get 0
        i32.atomic.load offset=4
        br_if 1 (;@1;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=16
        call_indirect (type 0)
        return
      end
      local.get 1
      i32.load offset=16
      i32.load offset=64
      local.set 1
      block  ;; label = @2
        local.get 0
        i32.load offset=68
        i32.load16_u offset=4
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=32
        i32.load16_u offset=4
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=120
        br_if 0 (;@2;)
        local.get 0
        i32.atomic.load offset=4
        br_if 0 (;@2;)
        local.get 1
        i32.const 44
        i32.add
        local.get 0
        i32.const 32
        i32.add
        local.get 0
        call $fn_2164
      end
      block  ;; label = @2
        local.get 0
        i32.atomic.load offset=4
        br_if 0 (;@2;)
        local.get 0
        i32.atomic.load offset=8
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        call $fn_3707
        i32.store offset=16
        local.get 0
        call $fn_2733
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=12
            local.tee 2
            i32.const 0
            i32.lt_s
            br_if 0 (;@4;)
            local.get 2
            local.get 1
            i32.load offset=40
            local.tee 3
            i32.ge_s
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=32
            local.tee 4
            local.get 2
            i32.const 2
            i32.shl
            i32.add
            local.get 4
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            i32.const 4
            i32.sub
            i32.load
            local.tee 3
            i32.store
            local.get 3
            local.get 2
            i32.store offset=12
            local.get 1
            local.get 1
            i32.load offset=40
            i32.const 1
            i32.sub
            i32.store offset=40
            local.get 1
            i32.load offset=24
            local.set 3
            local.get 1
            i32.const 12
            i32.add
            local.tee 4
            call $fn_238
            local.get 1
            i32.load offset=16
            local.get 1
            i32.load offset=24
            local.tee 2
            i32.const 2
            i32.shl
            i32.add
            i32.const 4
            i32.sub
            local.get 0
            i32.store
            local.get 2
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 0
            local.get 2
            i32.const 1
            i32.sub
            i32.store offset=12
            local.get 4
            local.get 3
            call $fn_2736
            drop
            local.get 0
            call $fn_1575
            i64.store offset=24
            local.get 0
            i32.load offset=116
            local.tee 2
            i32.const -1
            i32.eq
            if  ;; label = @5
              local.get 0
              local.get 0
              local.get 0
              i32.load
              i32.load offset=36
              call_indirect (type 1)
              local.tee 2
              i32.store offset=116
            end
            local.get 1
            local.get 1
            i32.load offset=88
            local.get 2
            i32.add
            i32.store offset=88
            block  ;; label = @5
              local.get 0
              i32.load8_u offset=121
              br_if 0 (;@5;)
              local.get 0
              local.get 0
              i32.load
              i32.load offset=8
              call_indirect (type 1)
              drop
              local.get 0
              i32.load offset=116
              local.tee 2
              i32.const -1
              i32.ne
              br_if 0 (;@5;)
              local.get 0
              local.get 0
              local.get 0
              i32.load
              i32.load offset=36
              call_indirect (type 1)
              local.tee 2
              i32.store offset=116
            end
            local.get 0
            i32.load offset=68
            i32.load offset=4
            local.set 3
            local.get 0
            i32.load8_u offset=120
            local.tee 4
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.load offset=32
              i32.load16_u offset=4
              local.get 3
              i32.const 65535
              i32.and
              i32.or
              i32.eqz
              br_if 2 (;@3;)
              local.get 1
              i32.load offset=84
              local.get 1
              i32.load offset=72
              i32.le_u
              br_if 3 (;@2;)
              br 2 (;@3;)
            end
            local.get 3
            i32.const 65535
            i32.and
            i32.const 0
            local.get 4
            i32.const 2
            i32.eq
            select
            br_if 2 (;@2;)
            local.get 0
            i32.load8_u offset=121
            br_if 1 (;@3;)
            local.get 0
            i32.load offset=32
            i32.load16_u offset=4
            i32.eqz
            br_if 1 (;@3;)
            local.get 2
            i32.const -1
            i32.eq
            if  ;; label = @5
              local.get 0
              local.get 0
              local.get 0
              i32.load
              i32.load offset=36
              call_indirect (type 1)
              local.tee 2
              i32.store offset=116
            end
            local.get 1
            i32.load offset=72
            local.get 1
            i32.load offset=84
            local.get 2
            i32.add
            i32.lt_u
            br_if 1 (;@3;)
            local.get 0
            call $fn_6101
            br 2 (;@2;)
          end
          unreachable
        end
        local.get 0
        call $fn_1155
        local.get 0
        i32.atomic.load offset=4
        br_if 0 (;@2;)
        local.get 0
        i32.atomic.load offset=8
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=16
        call_indirect (type 0)
      end
    end)
  ;; Function 242
  ;; Public source: hb_vector_t<unsigned int, false>::alloc(unsigned int, bool) | third_party/externals/harfbuzz/src/OT/Var/VARC/VARC.cc (shared by several files) | match: exact
  (func $fn_242 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load
    local.tee 3
    i32.const 0
    i32.ge_s
    if  ;; label = @1
      block  ;; label = @2
        local.get 2
        if  ;; label = @3
          local.get 1
          local.get 0
          i32.load offset=4
          local.tee 2
          local.get 1
          local.get 2
          i32.gt_u
          select
          local.tee 2
          local.get 3
          i32.gt_u
          br_if 1 (;@2;)
          local.get 2
          local.get 3
          i32.const 2
          i32.shr_u
          i32.lt_u
          br_if 1 (;@2;)
          i32.const 1
          return
        end
        local.get 1
        local.get 3
        i32.le_u
        if  ;; label = @3
          i32.const 1
          return
        end
        local.get 3
        local.set 2
        loop  ;; label = @3
          local.get 1
          local.get 2
          local.get 2
          i32.const 1
          i32.shr_u
          i32.add
          i32.const 8
          i32.add
          local.tee 2
          i32.gt_u
          br_if 0 (;@3;)
        end
      end
      block (result i32)  ;; label = @2
        local.get 2
        i32.const 1073741824
        i32.ge_u
        if  ;; label = @3
          local.get 3
          i32.const -1
          i32.xor
          local.set 2
          i32.const 0
          br 1 (;@2;)
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 1
              local.get 3
              i32.const 1
              i32.sub
              i32.const -3
              i32.gt_u
              br_if 1 (;@4;)
              local.get 0
              i32.load offset=8
              call $free
              br 1 (;@4;)
            end
            local.get 0
            i32.load offset=8
            local.set 1
            block  ;; label = @5
              local.get 3
              if (result i32)  ;; label = @6
                local.get 1
              else
                local.get 1
                br_if 1 (;@5;)
                i32.const 0
              end
              local.get 2
              i32.const 2
              i32.shl
              call $fn_229
              local.tee 1
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
            local.get 2
            i32.const 2
            i32.shl
            call $malloc
            local.tee 1
            i32.eqz
            br_if 1 (;@3;)
            local.get 0
            i32.load offset=4
            i32.const 2
            i32.shl
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            local.get 0
            i32.load offset=8
            local.get 3
            memory.copy
          end
          local.get 0
          local.get 1
          i32.store offset=8
          i32.const 1
          br 1 (;@2;)
        end
        local.get 0
        i32.load
        local.tee 1
        local.get 2
        i32.ge_u
        if  ;; label = @3
          i32.const 1
          return
        end
        local.get 1
        i32.const -1
        i32.xor
        local.set 2
        i32.const 0
      end
      local.set 4
      local.get 0
      local.get 2
      i32.store
    end
    local.get 4)
  ;; Function 243
  ;; Public source: hb_bit_set_t::page_for(unsigned int, bool) | third_party/externals/harfbuzz/src/hb-aat-layout.cc (shared by several files) | match: close
  (func $fn_243 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.const 9
    i32.shr_u
    local.set 5
    local.get 0
    i32.load offset=20
    local.set 3
    block  ;; label = @1
      local.get 0
      i32.load offset=16
      local.tee 2
      local.get 0
      i32.atomic.load offset=8
      local.tee 1
      i32.le_u
      br_if 0 (;@1;)
      local.get 3
      local.get 1
      i32.const 3
      i32.shl
      i32.add
      local.tee 1
      i32.load
      local.get 5
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=32
      local.get 1
      i32.load offset=4
      i32.const 72
      i32.mul
      i32.add
      return
    end
    local.get 0
    i32.load offset=28
    local.set 6
    i32.const 0
    local.set 1
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 2
          i32.const 1
          i32.sub
          local.set 4
          loop  ;; label = @4
            block  ;; label = @5
              local.get 3
              local.get 1
              local.get 4
              i32.add
              i32.const 1
              i32.shr_u
              local.tee 2
              i32.const 3
              i32.shl
              i32.add
              i32.load
              local.tee 7
              local.get 5
              i32.gt_s
              if  ;; label = @6
                local.get 2
                i32.const 1
                i32.sub
                local.set 4
                br 1 (;@5;)
              end
              local.get 5
              local.get 7
              i32.eq
              if  ;; label = @6
                local.get 2
                local.set 1
                br 4 (;@2;)
              end
              local.get 2
              i32.const 1
              i32.add
              local.set 1
            end
            local.get 1
            local.get 4
            i32.le_s
            br_if 0 (;@4;)
          end
        end
        local.get 0
        local.get 6
        i32.const 1
        i32.add
        call $fn_473
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=32
        local.get 6
        i32.const 72
        i32.mul
        i32.add
        local.tee 2
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=8 align=8
        local.get 2
        i32.const 0
        i32.store
        local.get 2
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=56 align=8
        local.get 2
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=40 align=8
        local.get 2
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=24 align=8
        local.get 1
        i32.const 3
        i32.shl
        local.set 2
        local.get 0
        i32.load offset=16
        local.get 1
        i32.const -1
        i32.xor
        i32.add
        i32.const 3
        i32.shl
        local.tee 3
        if  ;; label = @3
          local.get 0
          i32.load offset=20
          local.get 2
          i32.add
          local.tee 4
          i32.const 8
          i32.add
          local.get 4
          local.get 3
          memory.copy
        end
        local.get 0
        i32.load offset=20
        local.get 2
        i32.add
        local.get 5
        i64.extend_i32_u
        local.get 6
        i64.extend_i32_u
        i64.const 32
        i64.shl
        i64.or
        i64.store align=4
        local.get 0
        i32.load offset=20
        local.set 3
      end
      local.get 0
      local.get 1
      i32.atomic.store offset=8
      local.get 0
      i32.load offset=32
      local.get 3
      local.get 1
      i32.const 3
      i32.shl
      i32.add
      i32.load offset=4
      i32.const 72
      i32.mul
      i32.add
      local.set 8
    end
    local.get 8)
  ;; Function 244
  ;; Public source: dummy_consume_data | third_party/externals/libjpeg-turbo/src/jdcoefct.c (shared by several files) | match: likely
  ;; Initial table slot: 28, 179, 875, 922, 923, 936, 1069, 1157, 1174, 1179, 1181, 1184, 1185, 1200, 1206, 1264, 1268, 1328, 1348, 1444, 1449, 2029, 2096, 2097, 2109, 2136, 2140, 2145, 2146, 2160, 2187, 2192, 2273, 2277, 2278, 2279, 2280, 2281, 2283, 2284, 2285, 2286, 2287, 2288, 2289, 2290, 2291, 2292, 2293, 2294, 2295, 2296, 2389, 2691, 2693, 2699, 2721, 2723, 2781, 2859, 2860, 2862, 2874, 2949, 2966, 2980, 2981, 2982, 2983, 2984, 2985, 2986, 2987, 2988, 2997, 3048, 3049, 3055, 3056, 3072, 3073, 3074, 3125, 3131, 3132, 3157, 3178, 3248, 3267, 3275, 3282, 3557, 3713, 3724, 3728, 3738, 3739, 3768, 3824, 3854, 3937, 4141, 4200, 4327, 4344, 4838, 5125, 5189, 5431, 5437, 5439, 5517, 5692, 5698, 5704, 5760, 5767, 5899, 5905, 5968, 5982, 6331, 6353, 6827, 6830, 6844, 6845, 6846, 6847, 6868, 6870, 6871, 6873, 6884, 6890, 6894, 6895, 6897, 6906, 6942, 7177, 7187, 7243, 7253, 7282, 7290, 7584, 7585, 7685, 7947, 7970, 8399, 8469, 8535, 8587, 8589, 8600, 8601, 8876, 9062, 9063, 9118, 9162, 9163, 9170, 9171, 9178, 9179, 9186, 9187, 9287, 9297, 9307, 9317
  (func $fn_244 (type 1) (param i32) (result i32)
    i32.const 0)
  ;; Function 245
  ;; Public source: SkSL::Pool::AllocMemory(unsigned long) | src/sksl/SkSLPool.cpp | match: close
  (func $fn_245 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      i32.const 1024
      i32.load
      local.tee 1
      if  ;; label = @2
        i32.const 0
        local.get 1
        i32.load offset=65540
        local.tee 3
        i32.sub
        i32.const 7
        i32.and
        local.tee 2
        local.get 0
        i32.add
        local.tee 4
        local.get 2
        i32.lt_u
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=65544
        local.get 3
        i32.sub
        local.get 4
        i32.lt_u
        if  ;; label = @3
          local.get 1
          i32.const 65536
          i32.add
          local.get 0
          i32.const 8
          call $fn_232
          i32.const 0
          local.get 1
          i32.load offset=65540
          local.tee 3
          i32.sub
          i32.const 7
          i32.and
          local.set 2
        end
        local.get 1
        local.get 0
        local.get 2
        local.get 3
        i32.add
        local.tee 0
        i32.add
        i32.store offset=65540
        local.get 0
        return
      end
      local.get 0
      call $allocate_or_abort_207
      return
    end
    call $fn_225
    unreachable)
  ;; Function 246
  ;; Direct callers in the API: pencil_image_encode_to_bytes
  (func $fn_246 (type 0) (param i32)
    local.get 0
    i32.const 12
    i32.add
    call $fn_211
    drop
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
  ;; Function 247
  ;; Public source: SkWriter32::growToAtLeast(unsigned long) | src/core/SkWriter32.cpp | match: close
  (func $fn_247 (type 2) (param i32 i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 0
    local.get 1
    local.get 0
    i32.load offset=8
    local.tee 3
    i32.const 1
    i32.shr_u
    local.get 3
    i32.add
    local.tee 3
    local.get 1
    local.get 3
    i32.gt_u
    select
    i32.const 4096
    i32.add
    local.tee 1
    i32.store offset=8
    local.get 0
    i32.load offset=16
    local.tee 3
    i32.eq
    local.set 4
    local.get 1
    if  ;; label = @1
      local.get 0
      i32.load
      local.get 0
      i32.const 0
      i32.store
      local.get 1
      call $fn_588
      local.set 2
    end
    local.get 0
    i32.load
    local.set 1
    local.get 0
    local.get 2
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free_if_nonzero_208
      local.get 0
      i32.load
      local.set 2
    end
    local.get 0
    local.get 2
    i32.store offset=4
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.ne
      local.get 4
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.load offset=16
      local.get 1
      memory.copy
    end)
  ;; Function 248
  ;; Public source: SkIRect::intersect(SkIRect const&, SkIRect const&) | src/core/SkRect.cpp | match: exact
  ;; Direct callers in the API: pencil_canvas_write_pixels, pencil_surface_make_image_snapshot
  (func $fn_248 (type 5) (param i32 i32 i32) (result i32)
    (local v128 v128 v128 v128)
    local.get 2
    v128.load64_zero offset=8 align=4
    local.get 1
    v128.load64_zero offset=8 align=4
    i32x4.min_s
    local.tee 4
    i64x2.extend_low_i32x4_s
    local.get 1
    v128.load64_zero align=4
    local.get 2
    v128.load64_zero align=4
    i32x4.max_s
    local.tee 5
    i64x2.extend_low_i32x4_s
    i64x2.sub
    local.tee 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i64x2.gt_s
    local.tee 6
    i64x2.extract_lane 0
    local.get 6
    i64x2.extract_lane 1
    i64.and
    i32.wrap_i64
    local.get 3
    i64x2.extract_lane 1
    local.get 3
    i64x2.extract_lane 0
    i64.or
    i64.const 2147483648
    i64.lt_u
    i32.and
    local.tee 1
    if  ;; label = @1
      local.get 0
      local.get 5
      local.get 4
      i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
      v128.store align=4
    end
    local.get 1)
  ;; Function 249
  ;; Public source: SkPaint::~SkPaint() | src/core/SkPaint.cpp | match: likely
  ;; Direct callers in the API: pencil_canvas_draw_patch, pencil_paint_dispose, pencil_paragraph_builder_push_paint_style, pencil_path_make_stroked, pencil_text_style_set_background_color4f, pencil_text_style_set_foreground_color4f
  (func $fn_249 (type 1) (param i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=20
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
      local.get 0
      i32.load offset=12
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
      i32.load offset=8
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
      i32.load offset=4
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
    local.get 0)
  ;; Function 250
  ;; Public source: SkChecksum::Hash32(void const*, unsigned long, unsigned int) | src/core/SkChecksum.cpp | match: exact
  (func $fn_250 (type 5) (param i32 i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 2
    i64.extend_i32_u
    call $fn_5184
    i32.wrap_i64)
  ;; Function 251
  ;; Public source: GrColorInfo::~GrColorInfo() | src/gpu/ganesh/GrColorInfo.cpp | match: likely
  (func $fn_251 (type 0) (param i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=4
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
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      call $free
    end)
  ;; Function 252
  ;; Public source: SkMatrix::computeTypeMask() const | src/core/SkMatrix.cpp | match: exact
  (func $fn_252 (type 1) (param i32) (result i32)
    (local v128 v128 i32)
    i32.const 15
    local.set 3
    block  ;; label = @1
      local.get 0
      f32.load offset=24
      f32.const 0x0p+0 (;=0;)
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=28
      f32.const 0x0p+0 (;=0;)
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=32
      f32.const 0x1p+0 (;=1;)
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const 16
      i32.add
      local.get 0
      v128.load align=4
      v128.load32_lane 1
      local.tee 1
      f32x4.abs
      i32x4.neg
      local.get 1
      local.get 1
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      i32x4.lt_s
      v128.bitselect
      local.set 1
      local.get 0
      f32.load offset=8
      f32.const 0x0p+0 (;=0;)
      f32.ne
      local.get 0
      f32.load offset=20
      f32.const 0x0p+0 (;=0;)
      f32.ne
      i32.or
      local.set 3
      local.get 0
      i32.const 12
      i32.add
      local.get 0
      v128.load offset=4 align=4
      v128.load32_lane 1
      local.tee 2
      f32x4.abs
      i32x4.neg
      local.get 2
      local.get 2
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      i32x4.lt_s
      v128.bitselect
      local.tee 2
      i32x4.extract_lane 1
      local.get 2
      i32x4.extract_lane 0
      i32.or
      if  ;; label = @2
        i32.const 0
        i32.const 16
        local.get 1
        i32x4.extract_lane 1
        local.get 1
        i32x4.extract_lane 0
        i32.or
        select
        i32.const 0
        local.get 2
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        i32x4.ne
        local.tee 1
        i64x2.extend_low_i32x4_s
        i32x4.extract_lane 2
        i32.const 1
        i32.and
        select
        i32.const 0
        local.get 1
        i32x4.extract_lane 0
        i32.const 1
        i32.and
        select
        local.get 3
        i32.or
        i32.const 6
        i32.or
        return
      end
      local.get 3
      local.get 3
      i32.const 2
      i32.or
      local.tee 0
      local.get 1
      v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
      i32x4.eq
      local.tee 2
      i64x2.extend_low_i32x4_s
      i32x4.extract_lane 2
      i32.const 1
      i32.and
      select
      local.get 0
      local.get 2
      i32x4.extract_lane 0
      i32.const 1
      i32.and
      select
      i32.const 16
      i32.const 0
      local.get 1
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      i32x4.ne
      local.tee 1
      i64x2.extend_low_i32x4_s
      i32x4.extract_lane 2
      i32.const 1
      i32.and
      select
      i32.const 0
      local.get 1
      i32x4.extract_lane 0
      i32.const 1
      i32.and
      select
      i32.or
      local.set 3
    end
    local.get 3)
  ;; Function 253
  ;; Direct callers in the API: pencil_font_collection_clear_caches
  (func $fn_253 (type 0) (param i32)
    (local i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.atomic.load8_u offset=4
          br_table 0 (;@3;) 1 (;@2;) 2 (;@1;) 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.const 1
        i32.atomic.rmw8.cmpxchg_u offset=4
        br_if 0 (;@2;)
        i32.const 16
        call $allocate_or_abort_207
        local.tee 1
        i32.const 0
        i32.store
        local.get 1
        i32.const 0
        i32.store offset=4
        local.get 1
        i32.const 128
        i32.store offset=8
        local.get 0
        local.get 1
        i32.store offset=8
        local.get 0
        i32.const 2
        i32.atomic.store8 offset=4
        br 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 0
        i32.atomic.load8_u offset=4
        i32.const 2
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load offset=8
    drop)
  ;; Function 254
  ;; Public source: hb_serialize_context_t::pop_discard() | third_party/externals/harfbuzz/src/hb-ot-shaper-arabic.cc (shared by several files) | match: exact
  (func $fn_254 (type 0) (param i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=44
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=24
      local.tee 3
      i32.const 31
      i32.rotl
      local.tee 2
      i32.const 8
      i32.gt_u
      br_if 0 (;@1;)
      i32.const 1
      local.get 2
      i32.shl
      i32.const 275
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.load offset=32
      i32.store offset=44
      local.get 0
      i32.load offset=16
      local.tee 2
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.load
        local.set 2
      end
      local.get 3
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.load offset=4
        i32.store offset=8
        local.get 0
        local.get 2
        i32.store offset=4
        local.get 0
        call $fn_381
      end
      local.get 0
      i32.const 0
      i32.store offset=16
      local.get 1
      i32.load offset=8
      i32.const 1
      i32.sub
      i32.const -3
      i32.le_u
      if  ;; label = @2
        local.get 1
        i32.const 0
        i32.store offset=12
        local.get 1
        i32.load offset=16
        call $free
      end
      local.get 1
      i32.const 0
      i32.store offset=16
      local.get 1
      i64.const 0
      i64.store offset=8 align=4
      local.get 1
      i32.load offset=20
      i32.const 1
      i32.sub
      i32.const -3
      i32.le_u
      if  ;; label = @2
        local.get 1
        i32.const 0
        i32.store offset=24
        local.get 1
        i32.load offset=28
        call $free
      end
      local.get 1
      i32.const 0
      i32.store offset=28
      local.get 1
      i64.const 0
      i64.store offset=20 align=4
      local.get 1
      local.get 0
      i32.load offset=28
      i32.store
      local.get 0
      local.get 1
      i32.store offset=28
    end)
  ;; Function 255
  ;; Public source: SkSemaphore::osSignal(int) | src/core/SkSemaphore.cpp | match: likely
  ;; Direct callers in the API: pencil_font_collection_clear_caches
  (func $fn_255 (type 2) (param i32 i32)
    (local i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.atomic.load8_u offset=4
          br_table 0 (;@3;) 1 (;@2;) 2 (;@1;) 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.const 1
        i32.atomic.rmw8.cmpxchg_u offset=4
        br_if 0 (;@2;)
        i32.const 16
        call $allocate_or_abort_207
        local.tee 2
        i32.const 0
        i32.store
        local.get 2
        i32.const 0
        i32.store offset=4
        local.get 2
        i32.const 128
        i32.store offset=8
        local.get 0
        local.get 2
        i32.store offset=8
        local.get 0
        i32.const 2
        i32.atomic.store8 offset=4
        br 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 0
        i32.atomic.load8_u offset=4
        i32.const 2
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 1
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 0
      i32.load offset=8
      drop
      loop  ;; label = @2
        local.get 1
        i32.const 1
        i32.gt_u
        local.get 1
        i32.const 1
        i32.sub
        local.set 1
        br_if 0 (;@2;)
      end
    end)
  ;; Function 256
  ;; Public source: hb_bit_set_t::next_range(unsigned int*, unsigned int*) const | third_party/externals/harfbuzz/src/hb-ot-layout.cc (shared by several files) | match: exact
  (func $fn_256 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 2
    i32.load
    i32.store offset=12
    block  ;; label = @1
      local.get 0
      local.get 3
      i32.const 12
      i32.add
      call $fn_221
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const -1
        i32.store
        local.get 2
        i32.const -1
        i32.store
        br 1 (;@1;)
      end
      local.get 1
      local.get 3
      i32.load offset=12
      local.tee 1
      i32.store
      loop  ;; label = @2
        local.get 2
        local.get 1
        i32.store
        local.get 0
        local.get 3
        i32.const 12
        i32.add
        call $fn_221
        i32.eqz
        br_if 1 (;@1;)
        local.get 3
        i32.load offset=12
        local.tee 1
        local.get 2
        i32.load
        i32.const 1
        i32.add
        i32.eq
        br_if 0 (;@2;)
      end
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 257
  ;; Public source: af_autofitter_done | third_party/externals/freetype/src/autofit/autofit.c | match: likely
  ;; Initial table slot: 50, 847, 853, 1056, 1186, 1289, 1498, 1538, 1584, 1652, 1962, 2036, 2046, 2052, 2067, 2083, 2194, 2664, 2807, 2974, 2989, 3142, 3160, 3576, 3579, 3754, 3803, 4454, 4460, 4466, 4938, 4947, 4957, 4966, 4976, 4985, 5504, 5510, 5522, 5530, 5541, 5548, 5569, 5593, 5617, 6033, 6035, 6038, 6043, 6050, 6056, 6062, 6068, 6074, 6080, 6086, 6093, 6099, 6105, 6111, 6117, 6123, 6129, 6135, 6141, 6146, 6148, 6151, 6160, 6167, 6174, 6181, 6244, 6251, 6257, 6263, 6269, 6275, 6465, 6494, 6499, 6560, 6566, 6572, 6853, 6863, 6876, 6877, 6880, 6898, 6902, 6910, 6913, 6992, 7009, 7015, 7021, 7028, 7125, 7181, 7331, 7337, 7343, 7349, 7607, 7613, 7625, 7635, 7654, 7751, 7920, 7969, 7975, 7981, 7987, 8014, 8018, 8094, 8100, 8166, 8198, 8199, 8283, 8526, 8624, 8696, 8737, 8801, 8807, 8840, 8865, 8872, 8996, 9038, 9044, 9342, 9343
  (func $fn_257 (type 0) (param i32))
  ;; Function 258
  ;; Public source: hb_lockable_set_t<hb_user_data_array_t::hb_user_data_item_t, hb_mutex_t>::fini(hb_mutex_t&) | third_party/externals/harfbuzz/src/graph/gsubgpos-context.cc (shared by several files) | match: exact
  ;; Direct call path from pencil_font_collection_clear_caches
  (func $via_font_collection_clear_caches_258 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 0
    i32.load offset=4
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.load
      i32.const 1
      i32.sub
      i32.const -3
      i32.le_u
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store offset=4
        local.get 0
        i32.load offset=8
        call $free
      end
      local.get 0
      i32.const 0
      i32.store offset=8
      local.get 0
      i64.const 0
      i64.store align=4
      return
    end
    local.get 0
    i32.load offset=4
    local.tee 1
    if  ;; label = @1
      loop  ;; label = @2
        local.get 0
        i32.load offset=8
        local.get 1
        i32.const 12
        i32.mul
        i32.add
        local.tee 2
        i32.const 4
        i32.sub
        i32.load
        local.set 3
        local.get 2
        i32.const 8
        i32.sub
        i32.load
        local.set 2
        local.get 0
        local.get 1
        i32.const 1
        i32.sub
        i32.store offset=4
        local.get 3
        if  ;; label = @3
          local.get 2
          local.get 3
          call_indirect (type 0)
        end
        local.get 0
        i32.load offset=4
        local.tee 1
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=4
      local.get 0
      i32.load offset=8
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=8
    local.get 0
    i64.const 0
    i64.store align=4)
  ;; Function 259
  ;; Public source: SkMatrix::mapRect(SkRect*, SkRect const&) const | src/core/SkMatrix.cpp | match: close
  (func $fn_259 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 i64)
    global.get 0
    i32.const 464
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load offset=36
    local.tee 4
    i32.const 128
    i32.and
    if  ;; label = @1
      local.get 0
      local.get 0
      call $fn_252
      local.tee 4
      i32.store offset=36
    end
    block (result i32)  ;; label = @1
      local.get 4
      i32.const 14
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 2
        f32.load
        local.set 11
        local.get 2
        f32.load offset=8
        local.set 9
        local.get 0
        f32.load offset=8
        local.set 8
        local.get 1
        local.get 0
        f32.load offset=20
        local.tee 10
        local.get 2
        f32.load offset=12
        f32.add
        local.tee 12
        local.get 10
        local.get 2
        f32.load offset=4
        f32.add
        local.tee 10
        local.get 10
        local.get 12
        f32.lt
        local.tee 0
        select
        f32.store offset=12 align=1
        local.get 1
        local.get 8
        local.get 9
        f32.add
        local.tee 9
        local.get 8
        local.get 11
        f32.add
        local.tee 8
        local.get 8
        local.get 9
        f32.lt
        local.tee 2
        select
        f32.store offset=8 align=1
        local.get 1
        local.get 10
        local.get 12
        local.get 0
        select
        f32.store offset=4 align=1
        local.get 1
        local.get 8
        local.get 9
        local.get 2
        select
        f32.store align=1
        i32.const 1
        br 1 (;@1;)
      end
      local.get 4
      i32.const 128
      i32.and
      if  ;; label = @2
        local.get 0
        local.get 0
        call $fn_252
        local.tee 4
        i32.store offset=36
      end
      local.get 4
      i32.const 12
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 2
        f32.load
        local.set 13
        local.get 0
        f32.load offset=8
        local.set 8
        local.get 2
        f32.load offset=8
        local.set 11
        local.get 0
        f32.load
        local.set 12
        local.get 1
        local.get 0
        f32.load offset=20
        local.tee 9
        local.get 0
        f32.load offset=16
        local.tee 14
        local.get 2
        f32.load offset=12
        f32.mul
        f32.add
        local.tee 10
        local.get 9
        local.get 14
        local.get 2
        f32.load offset=4
        f32.mul
        f32.add
        local.tee 9
        local.get 9
        local.get 10
        f32.lt
        local.tee 0
        select
        f32.store offset=12 align=1
        local.get 1
        local.get 8
        local.get 12
        local.get 11
        f32.mul
        f32.add
        local.tee 11
        local.get 8
        local.get 12
        local.get 13
        f32.mul
        f32.add
        local.tee 8
        local.get 8
        local.get 11
        f32.lt
        local.tee 2
        select
        f32.store offset=8 align=1
        local.get 1
        local.get 9
        local.get 10
        local.get 0
        select
        f32.store offset=4 align=1
        local.get 1
        local.get 8
        local.get 11
        local.get 2
        select
        f32.store align=1
        i32.const 1
        br 1 (;@1;)
      end
      local.get 4
      i32.const 192
      i32.and
      i32.const 128
      i32.eq
      if  ;; label = @2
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
        local.tee 4
        i32.store offset=36
      end
      local.get 4
      i32.const 8
      i32.and
      if  ;; label = @2
        local.get 3
        i32.const 36
        i32.add
        call $fn_399
        local.tee 4
        local.get 2
        i32.const 0
        i32.const 0
        call $fn_1045
        drop
        local.get 4
        local.get 0
        call $fn_1542
        drop
        local.get 3
        i32.const 444
        i32.add
        local.get 4
        call $fn_1541
        block  ;; label = @3
          local.get 3
          i32.load8_u offset=460
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 3
            local.get 3
            v128.load offset=444 align=4
            v128.store offset=16 align=8
            br 1 (;@3;)
          end
          local.get 3
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=16 align=8
        end
        local.get 1
        local.get 3
        v128.load offset=16 align=8
        v128.store align=4
        local.get 4
        call $fn_345
        drop
        i32.const 0
        br 1 (;@1;)
      end
      local.get 2
      i32.load
      local.set 5
      local.get 3
      local.get 2
      i32.load offset=4
      local.tee 7
      i32.store offset=40
      local.get 3
      local.get 5
      i32.store offset=36
      local.get 2
      i32.load offset=8
      local.set 6
      local.get 3
      local.get 2
      i32.load offset=12
      local.tee 2
      i32.store offset=56
      local.get 3
      local.get 6
      i32.store offset=52
      local.get 3
      local.get 2
      i32.store offset=64
      local.get 3
      local.get 5
      i32.store offset=60
      local.get 3
      local.get 7
      i32.store offset=48
      local.get 3
      local.get 6
      i32.store offset=44
      local.get 4
      i32.const 128
      i32.and
      if  ;; label = @2
        local.get 0
        local.get 0
        call $fn_252
        local.tee 4
        i32.store offset=36
      end
      local.get 0
      local.get 3
      i32.const 36
      i32.add
      local.tee 2
      local.get 2
      i32.const 4
      local.get 4
      i32.const 15
      i32.and
      i32.const 2
      i32.shl
      i32.const 908560
      i32.add
      i32.load
      call_indirect (type 6)
      local.get 3
      i32.const 4
      i32.store offset=12
      local.get 3
      local.get 2
      i32.store offset=8
      local.get 3
      local.get 3
      i64.load offset=8 align=4
      i64.store
      global.get 0
      i32.const 48
      i32.sub
      local.tee 2
      global.set 0
      local.get 2
      local.get 3
      i64.load align=4
      local.tee 15
      i64.store offset=8
      local.get 2
      local.get 15
      i64.store offset=16
      local.get 2
      i32.const 28
      i32.add
      local.get 2
      i32.const 8
      i32.add
      call $fn_458
      block  ;; label = @2
        local.get 2
        i32.load8_u offset=44
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 1
          local.get 2
          v128.load offset=28 align=4
          v128.store align=4
          br 1 (;@2;)
        end
        local.get 1
        v128.const i32x4 0x7fc00000 0x7fc00000 0x7fc00000 0x7fc00000
        v128.store align=4
      end
      local.get 2
      i32.const 48
      i32.add
      global.set 0
      local.get 0
      i32.load offset=36
      local.tee 4
      i32.const 128
      i32.and
      if  ;; label = @2
        local.get 0
        local.get 0
        call $fn_252
        local.tee 4
        i32.store offset=36
      end
      local.get 4
      i32.const 16
      i32.and
      i32.const 4
      i32.shr_u
    end
    local.get 3
    i32.const 464
    i32.add
    global.set 0)
  ;; Function 260
  (func $fn_260 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.get 0
    i32.load8_s offset=11
    local.tee 3
    local.get 3
    i32.const 0
    i32.lt_s
    local.tee 5
    local.tee 3
    select
    local.set 4
    block  ;; label = @1
      local.get 2
      local.get 0
      i32.load offset=8
      i32.const 2147483647
      i32.and
      i32.const 1
      i32.sub
      i32.const 10
      local.get 3
      select
      local.tee 3
      local.get 4
      i32.sub
      i32.le_u
      if  ;; label = @2
        local.get 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load
        local.get 0
        local.get 5
        select
        local.set 3
        local.get 4
        if  ;; label = @3
          local.get 4
          if  ;; label = @4
            local.get 2
            local.get 3
            i32.add
            local.get 3
            local.get 4
            memory.copy
          end
          local.get 1
          local.get 2
          i32.const 0
          local.get 1
          local.get 3
          local.get 4
          i32.add
          i32.lt_u
          select
          i32.const 0
          local.get 1
          local.get 3
          i32.ge_u
          select
          i32.add
          local.set 1
        end
        local.get 2
        if  ;; label = @3
          local.get 3
          local.get 1
          local.get 2
          memory.copy
        end
        local.get 2
        local.get 4
        i32.add
        local.set 1
        block  ;; label = @3
          local.get 0
          i32.load8_s offset=11
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.store offset=4
            br 1 (;@3;)
          end
          local.get 0
          local.get 1
          i32.const 127
          i32.and
          i32.store8 offset=11
        end
        local.get 1
        local.get 3
        i32.add
        i32.const 0
        i32.store8
        local.get 0
        return
      end
      local.get 0
      local.get 3
      local.get 2
      local.get 4
      i32.add
      local.get 3
      i32.sub
      local.get 4
      i32.const 0
      i32.const 0
      local.get 2
      local.get 1
      call $fn_2133
    end
    local.get 0
    return)
  ;; Function 261
  ;; Public source: SkArenaAlloc::allocObjectWithFooter(unsigned int, unsigned int) | src/core/SkArenaAlloc.cpp | match: close
  ;; Direct callers in the API: pencil_pdf_make_document
  (func $fn_261 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    i32.const 0
    local.get 2
    i32.sub
    local.set 6
    loop  ;; label = @1
      i32.const 0
      i32.const 9
      local.get 0
      i32.load offset=4
      local.tee 3
      local.get 0
      i32.load
      local.tee 7
      i32.eq
      local.tee 8
      select
      local.tee 4
      local.get 1
      i32.add
      local.set 5
      block  ;; label = @2
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        local.get 0
        i32.load offset=8
        local.get 3
        local.get 4
        i32.add
        local.get 2
        i32.add
        i32.const 1
        i32.sub
        local.get 6
        i32.and
        local.tee 4
        i32.sub
        i32.gt_s
        br_if 0 (;@2;)
        local.get 8
        i32.eqz
        if  ;; label = @3
          local.get 3
          local.get 3
          local.get 7
          i32.sub
          i32.store align=1
          local.get 0
          local.get 0
          i32.load offset=4
          local.tee 1
          i32.const 4
          i32.add
          i32.store offset=4
          local.get 1
          i32.const 181
          i32.store offset=4 align=1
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
        local.get 4
        return
      end
      local.get 0
      local.get 5
      local.get 2
      call $fn_232
      br 0 (;@1;)
    end
    unreachable)
  ;; Function 262
  ;; Public source: SkArenaAlloc::installFooter(char* (*)(char*), unsigned int) | src/core/SkArenaAlloc.cpp | match: exact
  ;; Direct callers in the API: pencil_pdf_make_document
  (func $fn_262 (type 4) (param i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.get 1
    i32.store align=1
    local.get 0
    local.get 0
    i32.load offset=4
    local.tee 1
    i32.const 4
    i32.add
    i32.store offset=4
    local.get 1
    local.get 2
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
    i32.store offset=4)
  ;; Function 263
  ;; Public source: SkStrokeRec::getStyle() const | src/core/SkStrokeRec.cpp | match: exact
  (func $fn_263 (type 1) (param i32) (result i32)
    (local f32)
    local.get 0
    f32.load offset=4
    local.tee 1
    f32.const 0x0p+0 (;=0;)
    f32.lt
    if  ;; label = @1
      i32.const 1
      return
    end
    local.get 1
    f32.const 0x0p+0 (;=0;)
    f32.eq
    if  ;; label = @1
      i32.const 0
      return
    end
    i32.const 2
    i32.const 3
    local.get 0
    i32.load offset=12
    i32.const 0
    i32.ge_s
    select)
  ;; Function 264
  ;; Public source: SkTDStorage::~SkTDStorage() | src/core/SkTDArray.cpp | match: exact
  (func $fn_264 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=4
    call $free_if_nonzero_208
    local.get 0)
  ;; Function 265
  ;; Public source: hb_bit_set_t::del(unsigned int) | third_party/externals/harfbuzz/src/hb-face.cc (shared by several files) | match: close
  (func $fn_265 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load8_u
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.const 9
      i32.shr_u
      local.set 4
      local.get 0
      i32.load offset=20
      local.set 5
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=16
          local.tee 2
          local.get 0
          i32.atomic.load offset=8
          local.tee 3
          i32.le_u
          br_if 0 (;@3;)
          local.get 5
          local.get 3
          i32.const 3
          i32.shl
          i32.add
          local.tee 3
          i32.load
          local.get 4
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=32
          local.get 3
          i32.load offset=4
          i32.const 72
          i32.mul
          i32.add
          br 1 (;@2;)
        end
        local.get 2
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 2
        i32.const 1
        i32.sub
        local.set 2
        loop  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 5
              local.get 2
              local.get 6
              i32.add
              i32.const 1
              i32.shr_u
              local.tee 3
              i32.const 3
              i32.shl
              i32.add
              i32.load
              local.tee 7
              local.get 4
              i32.gt_s
              if  ;; label = @6
                local.get 3
                i32.const 1
                i32.sub
                local.set 2
                br 1 (;@5;)
              end
              local.get 4
              local.get 7
              i32.eq
              br_if 1 (;@4;)
              local.get 3
              i32.const 1
              i32.add
              local.set 6
            end
            local.get 2
            local.get 6
            i32.ge_s
            br_if 1 (;@3;)
            br 3 (;@1;)
          end
        end
        local.get 0
        local.get 3
        i32.atomic.store offset=8
        local.get 0
        i32.load offset=32
        local.get 5
        local.get 3
        i32.const 3
        i32.shl
        i32.add
        i32.load offset=4
        i32.const 72
        i32.mul
        i32.add
      end
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const -1
      i32.store offset=4
      local.get 2
      local.get 1
      i32.const 3
      i32.shr_u
      i32.const 56
      i32.and
      i32.add
      local.tee 0
      local.get 0
      i64.load offset=8
      i64.const -2
      local.get 1
      i64.extend_i32_u
      i64.rotl
      i64.and
      i64.store offset=8
      local.get 2
      i32.const -1
      i32.store
    end)
  ;; Function 266
  ;; Public source: SkSL::RP::Generator::pushExpression(SkSL::Expression const&, bool) | src/sksl/codegen/SkSLRasterPipelineCodeGenerator.cpp | match: close
  (func $fn_266 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 8
    global.set 0
    i32.const 1
    local.set 4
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
                                        local.get 1
                                        i32.load offset=8
                                        i32.const 25
                                        i32.sub
                                        br_table 0 (;@18;) 1 (;@17;) 2 (;@16;) 2 (;@16;) 2 (;@16;) 3 (;@15;) 4 (;@14;) 5 (;@13;) 3 (;@15;) 6 (;@12;) 2 (;@16;) 17 (;@1;) 7 (;@11;) 16 (;@2;) 8 (;@10;) 9 (;@9;) 10 (;@8;) 16 (;@2;) 16 (;@2;) 12 (;@6;) 11 (;@7;) 16 (;@2;) 13 (;@5;) 14 (;@4;) 16 (;@2;) 15 (;@3;) 16 (;@2;)
                                      end
                                      local.get 0
                                      local.get 1
                                      i32.load offset=16
                                      local.get 1
                                      i32.load8_u offset=20
                                      local.get 1
                                      i32.load offset=24
                                      call $fn_1517
                                      local.set 4
                                      br 16 (;@1;)
                                    end
                                    block (result i32)  ;; label = @17
                                      global.get 0
                                      i32.const 16
                                      i32.sub
                                      local.tee 4
                                      global.set 0
                                      i32.const 1
                                      local.get 1
                                      i32.load offset=16
                                      local.tee 3
                                      i32.const 16
                                      i32.shr_u
                                      local.get 3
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
                                      local.tee 6
                                      local.get 0
                                      i32.load offset=60
                                      local.tee 7
                                      i32.const 1
                                      i32.sub
                                      i32.and
                                      local.set 2
                                      local.get 0
                                      i32.load offset=64
                                      local.set 9
                                      loop  ;; label = @18
                                        block  ;; label = @19
                                          local.get 9
                                          local.get 2
                                          i32.const 12
                                          i32.mul
                                          i32.add
                                          local.tee 5
                                          i32.load
                                          local.get 6
                                          i32.eq
                                          if  ;; label = @20
                                            local.get 5
                                            i32.load offset=4
                                            local.get 3
                                            i32.eq
                                            br_if 1 (;@19;)
                                          end
                                          local.get 2
                                          local.get 7
                                          i32.const 0
                                          local.get 2
                                          i32.const 0
                                          i32.le_s
                                          select
                                          i32.add
                                          i32.const 1
                                          i32.sub
                                          local.set 2
                                          br 1 (;@18;)
                                        end
                                      end
                                      i32.const 0
                                      local.set 2
                                      block  ;; label = @18
                                        local.get 1
                                        i32.load offset=32
                                        i32.const 0
                                        i32.le_s
                                        br_if 0 (;@18;)
                                        local.get 5
                                        i32.load offset=8
                                        local.set 3
                                        block  ;; label = @19
                                          local.get 0
                                          local.get 1
                                          i32.load offset=28
                                          i32.load
                                          i32.const 1
                                          call $fn_266
                                          i32.eqz
                                          br_if 0 (;@19;)
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                block  ;; label = @23
                                                  local.get 1
                                                  i32.load offset=16
                                                  i32.load offset=20
                                                  i32.load8_u offset=28
                                                  i32.const 13
                                                  i32.sub
                                                  br_table 1 (;@22;) 0 (;@23;) 2 (;@21;) 3 (;@20;)
                                                end
                                                local.get 0
                                                i32.const 24
                                                i32.add
                                                local.tee 2
                                                i32.const 2
                                                call $fn_5333
                                                local.get 2
                                                call $fn_2535
                                                global.get 0
                                                i32.const 32
                                                i32.sub
                                                local.tee 1
                                                global.set 0
                                                local.get 1
                                                i32.const 0
                                                i32.store offset=24
                                                local.get 1
                                                i64.const 0
                                                i64.store offset=16 align=4
                                                local.get 1
                                                local.get 3
                                                i32.store offset=12
                                                local.get 1
                                                i32.const -1
                                                i32.store offset=8
                                                local.get 1
                                                i64.const -4294966767
                                                i64.store align=4
                                                local.get 1
                                                local.get 2
                                                i32.load offset=20
                                                i32.store offset=28
                                                local.get 2
                                                local.get 1
                                                call $fn_337
                                                local.get 1
                                                i32.const 32
                                                i32.add
                                                global.set 0
                                                br 2 (;@20;)
                                              end
                                              local.get 0
                                              i32.const 24
                                              i32.add
                                              local.tee 2
                                              call $fn_2535
                                              global.get 0
                                              i32.const 32
                                              i32.sub
                                              local.tee 1
                                              global.set 0
                                              local.get 1
                                              i32.const 0
                                              i32.store offset=24
                                              local.get 1
                                              i64.const 0
                                              i64.store offset=16 align=4
                                              local.get 1
                                              local.get 3
                                              i32.store offset=12
                                              local.get 1
                                              i32.const -1
                                              i32.store offset=8
                                              local.get 1
                                              i64.const -4294966766
                                              i64.store align=4
                                              local.get 1
                                              local.get 2
                                              i32.load offset=20
                                              i32.store offset=28
                                              local.get 2
                                              local.get 1
                                              call $fn_337
                                              local.get 1
                                              i32.const 32
                                              i32.add
                                              global.set 0
                                              br 1 (;@20;)
                                            end
                                            local.get 1
                                            i32.load offset=32
                                            i32.const 1
                                            i32.le_s
                                            br_if 2 (;@18;)
                                            local.get 0
                                            local.get 1
                                            i32.load offset=28
                                            i32.load offset=4
                                            i32.const 1
                                            call $fn_266
                                            i32.eqz
                                            br_if 1 (;@19;)
                                            local.get 4
                                            i64.const -1
                                            i64.store
                                            local.get 4
                                            i64.const -1
                                            i64.store offset=8 align=4
                                            local.get 0
                                            i32.const 24
                                            i32.add
                                            local.tee 2
                                            i32.const 565
                                            local.get 4
                                            i32.const 0
                                            i32.const 0
                                            call $fn_331
                                            local.get 2
                                            call $fn_2535
                                            global.get 0
                                            i32.const 32
                                            i32.sub
                                            local.tee 1
                                            global.set 0
                                            local.get 1
                                            i32.const 0
                                            i32.store offset=24
                                            local.get 1
                                            i64.const 0
                                            i64.store offset=16 align=4
                                            local.get 1
                                            local.get 3
                                            i32.store offset=12
                                            local.get 1
                                            i32.const -1
                                            i32.store offset=8
                                            local.get 1
                                            i64.const -4294966765
                                            i64.store align=4
                                            local.get 1
                                            local.get 2
                                            i32.load offset=20
                                            i32.store offset=28
                                            local.get 2
                                            local.get 1
                                            call $fn_337
                                            local.get 1
                                            i32.const 32
                                            i32.add
                                            global.set 0
                                          end
                                          local.get 0
                                          i32.const 24
                                          i32.add
                                          call $fn_2535
                                          i32.const 1
                                          local.set 2
                                        end
                                        local.get 4
                                        i32.const 16
                                        i32.add
                                        global.set 0
                                        local.get 2
                                        br 1 (;@17;)
                                      end
                                      unreachable
                                    end
                                    local.set 4
                                    br 15 (;@1;)
                                  end
                                  local.get 1
                                  i32.load offset=12
                                  local.tee 2
                                  local.get 2
                                  i32.load
                                  i32.load offset=64
                                  call_indirect (type 1)
                                  i32.const 2
                                  i32.ge_u
                                  if  ;; label = @16
                                    local.get 0
                                    local.get 1
                                    call $fn_5321
                                    br_if 15 (;@1;)
                                  end
                                  local.get 8
                                  i32.const 40
                                  i32.add
                                  local.get 1
                                  local.get 1
                                  i32.load
                                  i32.load offset=36
                                  call_indirect (type 2)
                                  local.get 8
                                  i32.load offset=44
                                  local.tee 2
                                  i32.eqz
                                  br_if 14 (;@1;)
                                  local.get 8
                                  i32.load offset=40
                                  local.tee 1
                                  local.get 2
                                  i32.const 2
                                  i32.shl
                                  i32.add
                                  local.set 2
                                  loop  ;; label = @16
                                    local.get 0
                                    local.get 1
                                    i32.load
                                    i32.const 1
                                    call $fn_266
                                    local.tee 4
                                    i32.eqz
                                    br_if 15 (;@1;)
                                    local.get 1
                                    i32.const 4
                                    i32.add
                                    local.tee 1
                                    local.get 2
                                    i32.ne
                                    br_if 0 (;@16;)
                                  end
                                  br 14 (;@1;)
                                end
                                block (result i32)  ;; label = @15
                                  global.get 0
                                  i32.const 16
                                  i32.sub
                                  local.tee 4
                                  global.set 0
                                  local.get 4
                                  i32.const 8
                                  i32.add
                                  local.get 1
                                  local.get 1
                                  i32.load
                                  i32.load offset=36
                                  call_indirect (type 2)
                                  local.get 4
                                  i32.load offset=12
                                  if  ;; label = @16
                                    block  ;; label = @17
                                      local.get 0
                                      local.get 4
                                      i32.load offset=8
                                      i32.load
                                      local.tee 3
                                      i32.const 1
                                      call $fn_266
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      local.get 3
                                      i32.load offset=12
                                      local.tee 2
                                      local.get 2
                                      i32.load
                                      i32.load offset=40
                                      call_indirect (type 1)
                                      local.tee 2
                                      local.get 2
                                      i32.load
                                      i32.load offset=32
                                      call_indirect (type 1)
                                      local.tee 6
                                      local.get 1
                                      i32.load offset=12
                                      local.tee 2
                                      local.get 2
                                      i32.load
                                      i32.load offset=40
                                      call_indirect (type 1)
                                      local.tee 2
                                      local.get 2
                                      i32.load
                                      i32.load offset=32
                                      call_indirect (type 1)
                                      local.tee 2
                                      i32.eq
                                      if  ;; label = @18
                                        i32.const 1
                                        local.set 5
                                        br 1 (;@17;)
                                      end
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                block  ;; label = @23
                                                  block  ;; label = @24
                                                    local.get 6
                                                    i32.const 255
                                                    i32.and
                                                    br_table 3 (;@21;) 0 (;@24;) 1 (;@23;) 2 (;@22;) 4 (;@20;)
                                                  end
                                                  i32.const 1
                                                  local.set 5
                                                  block  ;; label = @24
                                                    local.get 2
                                                    i32.const 255
                                                    i32.and
                                                    br_table 0 (;@24;) 6 (;@18;) 7 (;@17;) 5 (;@19;) 6 (;@18;)
                                                  end
                                                  local.get 0
                                                  i32.const 24
                                                  i32.add
                                                  i32.const 278
                                                  local.get 1
                                                  i32.load offset=12
                                                  local.tee 0
                                                  local.get 0
                                                  i32.load
                                                  i32.load offset=64
                                                  call_indirect (type 1)
                                                  call $fn_562
                                                  br 6 (;@17;)
                                                end
                                                i32.const 1
                                                local.set 5
                                                block  ;; label = @23
                                                  local.get 2
                                                  i32.const 255
                                                  i32.and
                                                  br_table 0 (;@23;) 6 (;@17;) 5 (;@18;) 4 (;@19;) 5 (;@18;)
                                                end
                                                local.get 0
                                                i32.const 24
                                                i32.add
                                                i32.const 282
                                                local.get 1
                                                i32.load offset=12
                                                local.tee 0
                                                local.get 0
                                                i32.load
                                                i32.load offset=64
                                                call_indirect (type 1)
                                                call $fn_562
                                                br 5 (;@17;)
                                              end
                                              local.get 2
                                              if (result i32)  ;; label = @22
                                                local.get 2
                                                i32.const 2
                                                i32.gt_u
                                                br_if 5 (;@17;)
                                                i32.const 1
                                              else
                                                i32.const 1065353216
                                              end
                                              local.set 2
                                              i32.const 1
                                              local.set 5
                                              local.get 0
                                              i32.const 24
                                              i32.add
                                              local.tee 0
                                              local.get 2
                                              i32.const 1
                                              call $fn_543
                                              local.get 0
                                              local.get 1
                                              i32.load offset=12
                                              local.tee 2
                                              local.get 2
                                              i32.load
                                              i32.load offset=64
                                              call_indirect (type 1)
                                              i32.const 1
                                              i32.sub
                                              call $fn_530
                                              local.get 0
                                              i32.const 262
                                              local.get 1
                                              i32.load offset=12
                                              local.tee 0
                                              local.get 0
                                              i32.load
                                              i32.load offset=64
                                              call_indirect (type 1)
                                              call $fn_402
                                              br 4 (;@17;)
                                            end
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                local.get 2
                                                i32.const 255
                                                i32.and
                                                i32.const 1
                                                i32.sub
                                                br_table 0 (;@22;) 1 (;@21;) 3 (;@19;) 4 (;@18;)
                                              end
                                              local.get 0
                                              i32.const 24
                                              i32.add
                                              i32.const 286
                                              local.get 1
                                              i32.load offset=12
                                              local.tee 0
                                              local.get 0
                                              i32.load
                                              i32.load offset=64
                                              call_indirect (type 1)
                                              call $fn_562
                                              i32.const 1
                                              local.set 5
                                              br 4 (;@17;)
                                            end
                                            local.get 0
                                            i32.const 24
                                            i32.add
                                            i32.const 290
                                            local.get 1
                                            i32.load offset=12
                                            local.tee 0
                                            local.get 0
                                            i32.load
                                            i32.load offset=64
                                            call_indirect (type 1)
                                            call $fn_562
                                            i32.const 1
                                            local.set 5
                                            br 3 (;@17;)
                                          end
                                          local.get 2
                                          i32.const 3
                                          i32.ne
                                          br_if 1 (;@18;)
                                        end
                                        i32.const 0
                                        local.set 5
                                        local.get 0
                                        i32.const 24
                                        i32.add
                                        local.tee 2
                                        i32.const 0
                                        local.get 1
                                        i32.load offset=12
                                        local.tee 0
                                        local.get 0
                                        i32.load
                                        i32.load offset=64
                                        call_indirect (type 1)
                                        call $fn_543
                                        local.get 3
                                        i32.load offset=12
                                        local.tee 0
                                        local.get 0
                                        i32.load
                                        i32.load offset=40
                                        call_indirect (type 1)
                                        local.tee 1
                                        local.get 1
                                        i32.load
                                        i32.load offset=32
                                        call_indirect (type 1)
                                        local.tee 1
                                        i32.const 3
                                        i32.gt_u
                                        br_if 1 (;@17;)
                                        local.get 1
                                        i32.const 2
                                        i32.shl
                                        i32.const 936412
                                        i32.add
                                        i32.load
                                        i32.load
                                        local.tee 1
                                        i32.const 568
                                        i32.eq
                                        br_if 1 (;@17;)
                                        local.get 2
                                        local.get 1
                                        local.get 0
                                        local.get 0
                                        i32.load
                                        i32.load offset=64
                                        call_indirect (type 1)
                                        call $fn_402
                                        i32.const 1
                                        local.set 5
                                        br 1 (;@17;)
                                      end
                                      i32.const 0
                                      local.set 5
                                    end
                                    local.get 4
                                    i32.const 16
                                    i32.add
                                    global.set 0
                                    local.get 5
                                    br 1 (;@15;)
                                  end
                                  unreachable
                                end
                                local.set 4
                                br 13 (;@1;)
                              end
                              local.get 0
                              local.get 1
                              call $fn_5321
                              br_if 12 (;@1;)
                              i32.const 0
                              local.set 4
                              local.get 0
                              i32.const 24
                              i32.add
                              local.tee 9
                              i32.const 0
                              i32.const 1
                              call $fn_543
                              local.get 0
                              local.get 1
                              i32.load offset=16
                              i32.const 1
                              call $fn_266
                              i32.eqz
                              br_if 12 (;@1;)
                              local.get 1
                              i32.load offset=12
                              local.tee 0
                              local.get 0
                              i32.load
                              i32.load offset=48
                              call_indirect (type 1)
                              local.set 7
                              local.get 1
                              i32.load offset=12
                              local.tee 0
                              local.get 0
                              i32.load
                              i32.load offset=52
                              call_indirect (type 1)
                              local.set 5
                              i32.const 0
                              local.set 1
                              global.get 0
                              i32.const 32
                              i32.sub
                              local.tee 3
                              global.set 0
                              local.get 3
                              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                              v128.store offset=16 align=8
                              block  ;; label = @14
                                local.get 7
                                i32.const 0
                                i32.le_s
                                br_if 0 (;@14;)
                                local.get 5
                                i32.const 0
                                i32.le_s
                                br_if 0 (;@14;)
                                local.get 5
                                i32.const 2147483632
                                i32.and
                                local.set 4
                                local.get 5
                                i32.const 16
                                i32.lt_u
                                local.set 10
                                loop  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      local.get 10
                                      if  ;; label = @18
                                        i32.const 0
                                        local.set 2
                                        local.get 1
                                        local.set 0
                                        br 1 (;@17;)
                                      end
                                      local.get 1
                                      local.get 4
                                      i32.add
                                      local.set 0
                                      local.get 6
                                      i32x4.splat
                                      local.set 18
                                      v128.const i32x4 0x0000000c 0x0000000d 0x0000000e 0x0000000f
                                      local.set 19
                                      v128.const i32x4 0x00000008 0x00000009 0x0000000a 0x0000000b
                                      local.set 20
                                      v128.const i32x4 0x00000004 0x00000005 0x00000006 0x00000007
                                      local.set 21
                                      v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
                                      local.set 22
                                      i32.const 0
                                      local.set 2
                                      loop  ;; label = @18
                                        local.get 3
                                        i32.const 16
                                        i32.add
                                        local.get 1
                                        local.get 2
                                        i32.add
                                        i32.add
                                        local.get 18
                                        local.get 22
                                        i32x4.eq
                                        v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
                                        v128.and
                                        local.get 18
                                        local.get 21
                                        i32x4.eq
                                        v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
                                        v128.and
                                        i16x8.narrow_i32x4_u
                                        local.get 18
                                        local.get 20
                                        i32x4.eq
                                        v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
                                        v128.and
                                        local.get 18
                                        local.get 19
                                        i32x4.eq
                                        v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
                                        v128.and
                                        i16x8.narrow_i32x4_u
                                        i8x16.narrow_i16x8_u
                                        v128.const i32x4 0x01010101 0x01010101 0x01010101 0x01010101
                                        v128.and
                                        v128.store align=1
                                        local.get 22
                                        v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                                        i32x4.add
                                        local.set 22
                                        local.get 21
                                        v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                                        i32x4.add
                                        local.set 21
                                        local.get 20
                                        v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                                        i32x4.add
                                        local.set 20
                                        local.get 19
                                        v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                                        i32x4.add
                                        local.set 19
                                        local.get 2
                                        i32.const 16
                                        i32.add
                                        local.tee 2
                                        local.get 4
                                        i32.ne
                                        br_if 0 (;@18;)
                                      end
                                      local.get 0
                                      local.set 1
                                      local.get 4
                                      local.tee 2
                                      local.get 5
                                      i32.eq
                                      br_if 1 (;@16;)
                                    end
                                    local.get 0
                                    local.set 1
                                    loop  ;; label = @17
                                      local.get 3
                                      i32.const 16
                                      i32.add
                                      local.get 1
                                      i32.add
                                      local.get 2
                                      local.get 6
                                      i32.eq
                                      i32.store8
                                      local.get 1
                                      i32.const 1
                                      i32.add
                                      local.set 1
                                      local.get 2
                                      i32.const 1
                                      i32.add
                                      local.tee 2
                                      local.get 5
                                      i32.ne
                                      br_if 0 (;@17;)
                                    end
                                  end
                                  local.get 6
                                  i32.const 1
                                  i32.add
                                  local.tee 6
                                  local.get 7
                                  i32.ne
                                  br_if 0 (;@15;)
                                end
                                local.get 1
                                i32.const 17
                                i32.lt_u
                                br_if 0 (;@14;)
                                unreachable
                              end
                              local.get 3
                              local.get 1
                              i32.store offset=12
                              local.get 3
                              local.get 3
                              i32.const 16
                              i32.add
                              i32.store offset=8
                              local.get 3
                              local.get 3
                              i64.load offset=8 align=4
                              i64.store
                              local.get 9
                              i32.const 2
                              local.get 3
                              call $fn_863
                              local.get 3
                              i32.const 32
                              i32.add
                              global.set 0
                              i32.const 1
                              local.set 4
                              br 12 (;@1;)
                            end
                            local.get 0
                            local.get 1
                            i32.load offset=16
                            i32.const 1
                            call $fn_266
                            i32.eqz
                            br_if 10 (;@2;)
                            local.get 0
                            i32.const 24
                            i32.add
                            local.set 5
                            local.get 1
                            i32.load offset=16
                            i32.load offset=12
                            local.tee 0
                            local.get 0
                            i32.load
                            i32.load offset=48
                            call_indirect (type 1)
                            local.set 14
                            local.get 1
                            i32.load offset=16
                            i32.load offset=12
                            local.tee 0
                            local.get 0
                            i32.load
                            i32.load offset=52
                            call_indirect (type 1)
                            local.set 13
                            local.get 1
                            i32.load offset=12
                            local.tee 0
                            local.get 0
                            i32.load
                            i32.load offset=48
                            call_indirect (type 1)
                            local.set 15
                            local.get 1
                            i32.load offset=12
                            local.tee 0
                            local.get 0
                            i32.load
                            i32.load offset=52
                            call_indirect (type 1)
                            local.set 16
                            global.get 0
                            i32.const -64
                            i32.add
                            local.tee 6
                            global.set 0
                            local.get 6
                            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                            v128.store offset=24 align=8
                            local.get 13
                            local.get 14
                            i32.mul
                            local.set 3
                            block  ;; label = @13
                              local.get 15
                              i32.const 0
                              i32.le_s
                              br_if 0 (;@13;)
                              local.get 16
                              i32.const 0
                              i32.le_s
                              br_if 0 (;@13;)
                              loop  ;; label = @14
                                local.get 10
                                local.get 13
                                i32.mul
                                local.set 17
                                i32.const 0
                                local.set 9
                                loop  ;; label = @15
                                  local.get 3
                                  local.set 1
                                  block (result i32)  ;; label = @16
                                    block (result i32)  ;; label = @17
                                      local.get 9
                                      local.get 13
                                      i32.lt_s
                                      local.get 10
                                      local.get 14
                                      i32.lt_s
                                      i32.and
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 9
                                        local.get 10
                                        i32.ne
                                        if  ;; label = @19
                                          local.get 7
                                          local.get 7
                                          br_if 2 (;@17;)
                                          drop
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                local.get 5
                                                i32.load offset=4
                                                local.tee 3
                                                i32.const 0
                                                i32.le_s
                                                if  ;; label = @23
                                                  local.get 5
                                                  i32.load offset=20
                                                  local.set 0
                                                  br 1 (;@22;)
                                                end
                                                local.get 5
                                                i32.load
                                                local.get 3
                                                i32.const 5
                                                i32.shl
                                                i32.add
                                                local.tee 7
                                                i32.const 4
                                                i32.sub
                                                i32.load
                                                local.tee 2
                                                local.get 5
                                                i32.load offset=20
                                                local.tee 0
                                                i32.ne
                                                br_if 0 (;@22;)
                                                local.get 7
                                                i32.const 32
                                                i32.sub
                                                i32.load
                                                i32.const 537
                                                i32.ne
                                                if  ;; label = @23
                                                  local.get 2
                                                  local.set 0
                                                  br 1 (;@22;)
                                                end
                                                local.get 7
                                                i32.const 16
                                                i32.sub
                                                i32.load
                                                if  ;; label = @23
                                                  local.get 2
                                                  local.set 0
                                                  br 1 (;@22;)
                                                end
                                                local.get 2
                                                local.set 0
                                                local.get 7
                                                i32.const 20
                                                i32.sub
                                                local.tee 2
                                                i32.load
                                                local.tee 7
                                                i64.extend_i32_s
                                                i64.const 2147483649
                                                i64.add
                                                i64.const 4294967296
                                                i64.lt_u
                                                br_if 1 (;@21;)
                                              end
                                              block  ;; label = @22
                                                local.get 3
                                                local.get 5
                                                i32.load offset=8
                                                i32.const 1
                                                i32.shr_u
                                                i32.ge_s
                                                if  ;; label = @23
                                                  local.get 3
                                                  i32.const 134217727
                                                  i32.ge_u
                                                  if  ;; label = @24
                                                    call $fn_230
                                                    local.get 5
                                                    i32.load offset=4
                                                    local.set 3
                                                  end
                                                  local.get 6
                                                  i64.const 134217727
                                                  i64.store offset=56
                                                  local.get 6
                                                  i32.const 32
                                                  i32.store offset=48
                                                  local.get 6
                                                  i32.const 40
                                                  i32.add
                                                  local.get 6
                                                  i32.const 48
                                                  i32.add
                                                  local.get 3
                                                  i32.const 1
                                                  i32.add
                                                  f64.const 0x1.8p+0 (;=1.5;)
                                                  call $fn_220
                                                  local.get 6
                                                  i32.load offset=40
                                                  local.get 5
                                                  i32.load offset=4
                                                  i32.const 5
                                                  i32.shl
                                                  i32.add
                                                  local.tee 2
                                                  local.get 0
                                                  i32.store offset=28
                                                  local.get 2
                                                  i32.const 0
                                                  i32.store offset=24
                                                  local.get 2
                                                  i64.const 0
                                                  i64.store offset=16 align=4
                                                  local.get 2
                                                  v128.const i32x4 0x00000219 0xffffffff 0xffffffff 0x00000001
                                                  v128.store align=4
                                                  local.get 6
                                                  i64.load offset=40
                                                  local.set 24
                                                  block  ;; label = @24
                                                    local.get 5
                                                    i32.load offset=4
                                                    i32.const 5
                                                    i32.shl
                                                    local.tee 0
                                                    i32.eqz
                                                    br_if 0 (;@24;)
                                                    local.get 0
                                                    i32.eqz
                                                    br_if 0 (;@24;)
                                                    local.get 24
                                                    i32.wrap_i64
                                                    local.get 5
                                                    i32.load
                                                    local.get 0
                                                    memory.copy
                                                  end
                                                  local.get 5
                                                  i32.load8_u offset=8
                                                  i32.const 1
                                                  i32.and
                                                  if  ;; label = @24
                                                    local.get 5
                                                    i32.load
                                                    call $free_if_nonzero_208
                                                  end
                                                  local.get 5
                                                  local.get 24
                                                  i64.store32
                                                  local.get 5
                                                  local.get 24
                                                  i64.const 36
                                                  i64.shr_u
                                                  i32.wrap_i64
                                                  i32.const 1
                                                  i32.or
                                                  i32.store offset=8
                                                  br 1 (;@22;)
                                                end
                                                local.get 5
                                                i32.load
                                                local.get 3
                                                i32.const 5
                                                i32.shl
                                                i32.add
                                                local.tee 2
                                                local.get 0
                                                i32.store offset=28
                                                local.get 2
                                                i32.const 0
                                                i32.store offset=24
                                                local.get 2
                                                i64.const 0
                                                i64.store offset=16 align=4
                                                local.get 2
                                                v128.const i32x4 0x00000219 0xffffffff 0xffffffff 0x00000001
                                                v128.store align=4
                                              end
                                              local.get 5
                                              local.get 5
                                              i32.load offset=4
                                              i32.const 1
                                              i32.add
                                              i32.store offset=4
                                              br 1 (;@20;)
                                            end
                                            local.get 2
                                            local.get 7
                                            i32.const 1
                                            i32.add
                                            i32.store
                                          end
                                          local.get 1
                                          local.tee 0
                                          local.set 7
                                          local.get 0
                                          i32.const 1
                                          i32.add
                                          br 3 (;@16;)
                                        end
                                        local.get 11
                                        local.get 11
                                        br_if 1 (;@17;)
                                        drop
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              local.get 5
                                              i32.load offset=4
                                              local.tee 3
                                              i32.const 0
                                              i32.le_s
                                              if  ;; label = @22
                                                local.get 5
                                                i32.load offset=20
                                                local.set 0
                                                br 1 (;@21;)
                                              end
                                              local.get 5
                                              i32.load
                                              local.get 3
                                              i32.const 5
                                              i32.shl
                                              i32.add
                                              local.tee 11
                                              i32.const 4
                                              i32.sub
                                              i32.load
                                              local.tee 2
                                              local.get 5
                                              i32.load offset=20
                                              local.tee 0
                                              i32.ne
                                              br_if 0 (;@21;)
                                              local.get 11
                                              i32.const 32
                                              i32.sub
                                              i32.load
                                              i32.const 537
                                              i32.ne
                                              if  ;; label = @22
                                                local.get 2
                                                local.set 0
                                                br 1 (;@21;)
                                              end
                                              local.get 11
                                              i32.const 16
                                              i32.sub
                                              i32.load
                                              i32.const 1065353216
                                              i32.ne
                                              if  ;; label = @22
                                                local.get 2
                                                local.set 0
                                                br 1 (;@21;)
                                              end
                                              local.get 2
                                              local.set 0
                                              local.get 11
                                              i32.const 20
                                              i32.sub
                                              local.tee 2
                                              i32.load
                                              local.tee 11
                                              i64.extend_i32_s
                                              i64.const 2147483649
                                              i64.add
                                              i64.const 4294967296
                                              i64.lt_u
                                              br_if 1 (;@20;)
                                            end
                                            block  ;; label = @21
                                              local.get 3
                                              local.get 5
                                              i32.load offset=8
                                              i32.const 1
                                              i32.shr_u
                                              i32.ge_s
                                              if  ;; label = @22
                                                local.get 3
                                                i32.const 134217727
                                                i32.ge_u
                                                if  ;; label = @23
                                                  call $fn_230
                                                  local.get 5
                                                  i32.load offset=4
                                                  local.set 3
                                                end
                                                local.get 6
                                                i64.const 134217727
                                                i64.store offset=56
                                                local.get 6
                                                i32.const 32
                                                i32.store offset=48
                                                local.get 6
                                                i32.const 40
                                                i32.add
                                                local.get 6
                                                i32.const 48
                                                i32.add
                                                local.get 3
                                                i32.const 1
                                                i32.add
                                                f64.const 0x1.8p+0 (;=1.5;)
                                                call $fn_220
                                                local.get 6
                                                i32.load offset=40
                                                local.get 5
                                                i32.load offset=4
                                                i32.const 5
                                                i32.shl
                                                i32.add
                                                local.tee 2
                                                local.get 0
                                                i32.store offset=28
                                                local.get 2
                                                i32.const 0
                                                i32.store offset=24
                                                local.get 2
                                                i64.const 1065353216
                                                i64.store offset=16 align=4
                                                local.get 2
                                                v128.const i32x4 0x00000219 0xffffffff 0xffffffff 0x00000001
                                                v128.store align=4
                                                local.get 6
                                                i64.load offset=40
                                                local.set 24
                                                block  ;; label = @23
                                                  local.get 5
                                                  i32.load offset=4
                                                  i32.const 5
                                                  i32.shl
                                                  local.tee 0
                                                  i32.eqz
                                                  br_if 0 (;@23;)
                                                  local.get 0
                                                  i32.eqz
                                                  br_if 0 (;@23;)
                                                  local.get 24
                                                  i32.wrap_i64
                                                  local.get 5
                                                  i32.load
                                                  local.get 0
                                                  memory.copy
                                                end
                                                local.get 5
                                                i32.load8_u offset=8
                                                i32.const 1
                                                i32.and
                                                if  ;; label = @23
                                                  local.get 5
                                                  i32.load
                                                  call $free_if_nonzero_208
                                                end
                                                local.get 5
                                                local.get 24
                                                i64.store32
                                                local.get 5
                                                local.get 24
                                                i64.const 36
                                                i64.shr_u
                                                i32.wrap_i64
                                                i32.const 1
                                                i32.or
                                                i32.store offset=8
                                                br 1 (;@21;)
                                              end
                                              local.get 5
                                              i32.load
                                              local.get 3
                                              i32.const 5
                                              i32.shl
                                              i32.add
                                              local.tee 2
                                              local.get 0
                                              i32.store offset=28
                                              local.get 2
                                              i32.const 0
                                              i32.store offset=24
                                              local.get 2
                                              i64.const 1065353216
                                              i64.store offset=16 align=4
                                              local.get 2
                                              v128.const i32x4 0x00000219 0xffffffff 0xffffffff 0x00000001
                                              v128.store align=4
                                            end
                                            local.get 5
                                            local.get 5
                                            i32.load offset=4
                                            i32.const 1
                                            i32.add
                                            i32.store offset=4
                                            br 1 (;@19;)
                                          end
                                          local.get 2
                                          local.get 11
                                          i32.const 1
                                          i32.add
                                          i32.store
                                        end
                                        local.get 1
                                        local.tee 0
                                        local.set 11
                                        local.get 0
                                        i32.const 1
                                        i32.add
                                        br 2 (;@16;)
                                      end
                                      local.get 9
                                      local.get 17
                                      i32.add
                                    end
                                    local.set 0
                                    local.get 1
                                  end
                                  local.set 3
                                  local.get 6
                                  i32.const 24
                                  i32.add
                                  local.get 12
                                  i32.add
                                  local.get 0
                                  i32.store8
                                  local.get 12
                                  i32.const 1
                                  i32.add
                                  local.set 12
                                  local.get 9
                                  i32.const 1
                                  i32.add
                                  local.tee 9
                                  local.get 16
                                  i32.ne
                                  br_if 0 (;@15;)
                                end
                                local.get 10
                                i32.const 1
                                i32.add
                                local.tee 10
                                local.get 15
                                i32.ne
                                br_if 0 (;@14;)
                              end
                              local.get 12
                              i32.const 17
                              i32.lt_u
                              br_if 0 (;@13;)
                              unreachable
                            end
                            local.get 6
                            local.get 12
                            i32.store offset=20
                            local.get 6
                            local.get 6
                            i32.const 24
                            i32.add
                            i32.store offset=16
                            local.get 6
                            local.get 6
                            i64.load offset=16 align=4
                            i64.store offset=8
                            local.get 5
                            local.get 3
                            local.get 6
                            i32.const 8
                            i32.add
                            call $fn_863
                            local.get 6
                            i32.const -64
                            i32.sub
                            global.set 0
                            br 11 (;@1;)
                          end
                          local.get 0
                          local.get 1
                          i32.load offset=16
                          i32.const 1
                          call $fn_266
                          i32.eqz
                          br_if 9 (;@2;)
                          local.get 0
                          i32.const 24
                          i32.add
                          local.get 1
                          i32.load offset=12
                          local.tee 0
                          local.get 0
                          i32.load
                          i32.load offset=64
                          call_indirect (type 1)
                          i32.const 1
                          i32.sub
                          call $fn_530
                          br 10 (;@1;)
                        end
                        local.get 0
                        local.get 1
                        i32.const 1
                        call $fn_1034
                        local.tee 1
                        i32.eqz
                        br_if 8 (;@2;)
                        local.get 8
                        i32.const 40
                        i32.add
                        local.get 1
                        local.get 0
                        local.get 1
                        i32.load
                        i32.load offset=12
                        call_indirect (type 4)
                        local.get 1
                        local.get 1
                        i32.load
                        i32.load offset=16
                        call_indirect (type 1)
                        local.set 2
                        local.get 8
                        i64.const 0
                        i64.store offset=32 align=4
                        local.get 1
                        i32.load
                        i32.load offset=24
                        local.set 4
                        local.get 8
                        local.get 8
                        i64.load offset=40 align=4
                        i64.store offset=8
                        local.get 8
                        i64.const 0
                        i64.store
                        local.get 1
                        local.get 0
                        local.get 8
                        i32.const 8
                        i32.add
                        local.get 2
                        local.get 8
                        local.get 4
                        call_indirect (type 10)
                        local.set 4
                        local.get 1
                        local.get 1
                        i32.load
                        i32.load offset=4
                        call_indirect (type 0)
                        br 9 (;@1;)
                      end
                      global.get 0
                      i32.const 48
                      i32.sub
                      local.tee 6
                      global.set 0
                      block  ;; label = @10
                        local.get 1
                        i32.load offset=16
                        local.tee 2
                        i32.load8_s offset=52
                        local.tee 4
                        i32.const -1
                        i32.ne
                        if  ;; label = @11
                          i32.const 0
                          local.set 2
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 1
                                i32.load offset=32
                                i32.const 1
                                i32.sub
                                br_table 0 (;@14;) 1 (;@13;) 2 (;@12;) 4 (;@10;)
                              end
                              local.get 1
                              i32.load offset=28
                              i32.load
                              local.set 3
                              global.get 0
                              i32.const 48
                              i32.sub
                              local.tee 5
                              global.set 0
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
                                                                              block  ;; label = @38
                                                                                block  ;; label = @39
                                                                                  block  ;; label = @40
                                                                                    block  ;; label = @41
                                                                                      block  ;; label = @42
                                                                                        block  ;; label = @43
                                                                                          block  ;; label = @44
                                                                                            block  ;; label = @45
                                                                                              local.get 4
                                                                                              br_table 0 (;@45;) 31 (;@14;) 3 (;@42;) 2 (;@43;) 1 (;@44;) 31 (;@14;) 4 (;@41;) 31 (;@14;) 5 (;@40;) 31 (;@14;) 31 (;@14;) 31 (;@14;) 31 (;@14;) 31 (;@14;) 31 (;@14;) 6 (;@39;) 31 (;@14;) 31 (;@14;) 7 (;@38;) 31 (;@14;) 8 (;@37;) 31 (;@14;) 31 (;@14;) 31 (;@14;) 31 (;@14;) 31 (;@14;) 31 (;@14;) 31 (;@14;) 11 (;@34;) 10 (;@35;) 31 (;@14;) 31 (;@14;) 31 (;@14;) 9 (;@36;) 9 (;@36;) 12 (;@33;) 31 (;@14;) 13 (;@32;) 31 (;@14;) 29 (;@16;) 31 (;@14;) 31 (;@14;) 31 (;@14;) 9 (;@36;) 15 (;@30;) 14 (;@31;) 31 (;@14;) 31 (;@14;) 31 (;@14;) 16 (;@29;) 31 (;@14;) 31 (;@14;) 18 (;@27;) 17 (;@28;) 31 (;@14;) 31 (;@14;) 31 (;@14;) 31 (;@14;) 31 (;@14;) 31 (;@14;) 31 (;@14;) 19 (;@26;) 31 (;@14;) 20 (;@25;) 31 (;@14;) 31 (;@14;) 31 (;@14;) 31 (;@14;) 31 (;@14;) 31 (;@14;) 31 (;@14;) 21 (;@24;) 31 (;@14;) 31 (;@14;) 31 (;@14;) 31 (;@14;) 31 (;@14;) 31 (;@14;) 31 (;@14;) 22 (;@23;) 23 (;@22;) 31 (;@14;) 24 (;@21;) 31 (;@14;) 25 (;@20;) 31 (;@14;) 31 (;@14;) 31 (;@14;) 31 (;@14;) 31 (;@14;) 31 (;@14;) 31 (;@14;) 31 (;@14;) 31 (;@14;) 31 (;@14;) 31 (;@14;) 31 (;@14;) 31 (;@14;) 31 (;@14;) 31 (;@14;) 26 (;@19;) 31 (;@14;) 31 (;@14;) 31 (;@14;) 31 (;@14;) 31 (;@14;) 29 (;@16;) 27 (;@18;) 28 (;@17;) 9 (;@36;) 31 (;@14;)
                                                                                            end
                                                                                            local.get 3
                                                                                            i32.load offset=12
                                                                                            local.tee 1
                                                                                            local.get 1
                                                                                            i32.load
                                                                                            i32.load offset=40
                                                                                            call_indirect (type 1)
                                                                                            local.tee 1
                                                                                            local.get 1
                                                                                            i32.load
                                                                                            i32.load offset=32
                                                                                            call_indirect (type 1)
                                                                                            i32.eqz
                                                                                            if  ;; label = @45
                                                                                              local.get 0
                                                                                              local.get 3
                                                                                              i32.const 1
                                                                                              call $fn_266
                                                                                              i32.eqz
                                                                                              br_if 31 (;@14;)
                                                                                              local.get 0
                                                                                              local.get 3
                                                                                              i32.load offset=12
                                                                                              local.tee 0
                                                                                              local.get 0
                                                                                              i32.load
                                                                                              i32.load offset=64
                                                                                              call_indirect (type 1)
                                                                                              call $fn_5311
                                                                                              br 30 (;@15;)
                                                                                            end
                                                                                            local.get 0
                                                                                            local.get 3
                                                                                            i32.const 1
                                                                                            call $fn_266
                                                                                            local.tee 2
                                                                                            if  ;; label = @45
                                                                                              local.get 0
                                                                                              i32.const 24
                                                                                              i32.add
                                                                                              i32.const 294
                                                                                              local.get 3
                                                                                              i32.load offset=12
                                                                                              local.tee 0
                                                                                              local.get 0
                                                                                              i32.load
                                                                                              i32.load offset=64
                                                                                              call_indirect (type 1)
                                                                                              call $fn_562
                                                                                            end
                                                                                            br 30 (;@14;)
                                                                                          end
                                                                                          local.get 0
                                                                                          local.get 3
                                                                                          i32.const 1
                                                                                          call $fn_266
                                                                                          i32.eqz
                                                                                          br_if 29 (;@14;)
                                                                                          local.get 0
                                                                                          i32.const 267
                                                                                          local.get 3
                                                                                          i32.load offset=12
                                                                                          local.tee 0
                                                                                          local.get 0
                                                                                          i32.load
                                                                                          i32.load offset=64
                                                                                          call_indirect (type 1)
                                                                                          call $fn_5313
                                                                                          br 28 (;@15;)
                                                                                        end
                                                                                        local.get 0
                                                                                        local.get 3
                                                                                        i32.const 1
                                                                                        call $fn_266
                                                                                        i32.eqz
                                                                                        br_if 28 (;@14;)
                                                                                        local.get 0
                                                                                        i32.const 262
                                                                                        local.get 3
                                                                                        i32.load offset=12
                                                                                        local.tee 0
                                                                                        local.get 0
                                                                                        i32.load
                                                                                        i32.load offset=64
                                                                                        call_indirect (type 1)
                                                                                        call $fn_5313
                                                                                        br 27 (;@15;)
                                                                                      end
                                                                                      local.get 0
                                                                                      local.get 3
                                                                                      i32.const 1
                                                                                      call $fn_266
                                                                                      i32.eqz
                                                                                      br_if 27 (;@14;)
                                                                                      local.get 0
                                                                                      i32.const 24
                                                                                      i32.add
                                                                                      i32.const 317
                                                                                      local.get 3
                                                                                      i32.load offset=12
                                                                                      local.tee 0
                                                                                      local.get 0
                                                                                      i32.load
                                                                                      i32.load offset=64
                                                                                      call_indirect (type 1)
                                                                                      call $fn_562
                                                                                      br 26 (;@15;)
                                                                                    end
                                                                                    local.get 0
                                                                                    local.get 3
                                                                                    i32.const 1
                                                                                    call $fn_266
                                                                                    i32.eqz
                                                                                    br_if 26 (;@14;)
                                                                                    local.get 0
                                                                                    i32.const 24
                                                                                    i32.add
                                                                                    i32.const 316
                                                                                    local.get 3
                                                                                    i32.load offset=12
                                                                                    local.tee 0
                                                                                    local.get 0
                                                                                    i32.load
                                                                                    i32.load offset=64
                                                                                    call_indirect (type 1)
                                                                                    call $fn_562
                                                                                    br 25 (;@15;)
                                                                                  end
                                                                                  local.get 0
                                                                                  local.get 3
                                                                                  i32.const 1
                                                                                  call $fn_266
                                                                                  i32.eqz
                                                                                  br_if 25 (;@14;)
                                                                                  local.get 0
                                                                                  i32.const 24
                                                                                  i32.add
                                                                                  i32.const 318
                                                                                  local.get 3
                                                                                  i32.load offset=12
                                                                                  local.tee 0
                                                                                  local.get 0
                                                                                  i32.load
                                                                                  i32.load offset=64
                                                                                  call_indirect (type 1)
                                                                                  call $fn_562
                                                                                  br 24 (;@15;)
                                                                                end
                                                                                local.get 0
                                                                                local.get 3
                                                                                i32.const 1
                                                                                call $fn_266
                                                                                i32.eqz
                                                                                br_if 24 (;@14;)
                                                                                local.get 0
                                                                                i32.const 24
                                                                                i32.add
                                                                                i32.const 302
                                                                                local.get 3
                                                                                i32.load offset=12
                                                                                local.tee 0
                                                                                local.get 0
                                                                                i32.load
                                                                                i32.load offset=64
                                                                                call_indirect (type 1)
                                                                                call $fn_562
                                                                                br 23 (;@15;)
                                                                              end
                                                                              local.get 0
                                                                              local.get 3
                                                                              i32.const 1
                                                                              call $fn_266
                                                                              i32.eqz
                                                                              br_if 23 (;@14;)
                                                                              local.get 0
                                                                              i32.const 24
                                                                              i32.add
                                                                              i32.const 314
                                                                              local.get 3
                                                                              i32.load offset=12
                                                                              local.tee 0
                                                                              local.get 0
                                                                              i32.load
                                                                              i32.load offset=64
                                                                              call_indirect (type 1)
                                                                              call $fn_562
                                                                              br 22 (;@15;)
                                                                            end
                                                                            local.get 5
                                                                            local.get 3
                                                                            i32.load offset=12
                                                                            local.tee 1
                                                                            local.get 1
                                                                            i32.load
                                                                            i32.load offset=40
                                                                            call_indirect (type 1)
                                                                            i32.store offset=36
                                                                            local.get 5
                                                                            i64.const 176110436351
                                                                            i64.store offset=28 align=4
                                                                            local.get 5
                                                                            i64.const 4633260481505656832
                                                                            i64.store offset=40
                                                                            local.get 5
                                                                            i32.const 929048
                                                                            i32.store offset=24
                                                                            local.get 0
                                                                            local.get 3
                                                                            i32.const 2
                                                                            local.get 5
                                                                            i32.const 24
                                                                            i32.add
                                                                            call $fn_1517
                                                                            local.set 2
                                                                            br 22 (;@14;)
                                                                          end
                                                                          local.get 0
                                                                          local.get 3
                                                                          i32.const 1
                                                                          call $fn_266
                                                                          local.set 2
                                                                          br 21 (;@14;)
                                                                        end
                                                                        local.get 0
                                                                        local.get 3
                                                                        i32.const 1
                                                                        call $fn_266
                                                                        i32.eqz
                                                                        br_if 20 (;@14;)
                                                                        local.get 0
                                                                        i32.const 24
                                                                        i32.add
                                                                        i32.const 322
                                                                        local.get 3
                                                                        i32.load offset=12
                                                                        local.tee 0
                                                                        local.get 0
                                                                        i32.load
                                                                        i32.load offset=64
                                                                        call_indirect (type 1)
                                                                        call $fn_562
                                                                        br 19 (;@15;)
                                                                      end
                                                                      local.get 0
                                                                      local.get 3
                                                                      i32.const 1
                                                                      call $fn_266
                                                                      i32.eqz
                                                                      br_if 19 (;@14;)
                                                                      local.get 0
                                                                      i32.const 24
                                                                      i32.add
                                                                      i32.const 323
                                                                      local.get 3
                                                                      i32.load offset=12
                                                                      local.tee 0
                                                                      local.get 0
                                                                      i32.load
                                                                      i32.load offset=64
                                                                      call_indirect (type 1)
                                                                      call $fn_562
                                                                      br 18 (;@15;)
                                                                    end
                                                                    local.get 0
                                                                    local.get 3
                                                                    i32.const 1
                                                                    call $fn_266
                                                                    i32.eqz
                                                                    br_if 18 (;@14;)
                                                                    local.get 0
                                                                    i32.const 24
                                                                    i32.add
                                                                    i32.const 298
                                                                    local.get 3
                                                                    i32.load offset=12
                                                                    local.tee 0
                                                                    local.get 0
                                                                    i32.load
                                                                    i32.load offset=64
                                                                    call_indirect (type 1)
                                                                    call $fn_562
                                                                    br 17 (;@15;)
                                                                  end
                                                                  local.get 0
                                                                  local.get 3
                                                                  i32.const 1
                                                                  call $fn_266
                                                                  i32.eqz
                                                                  br_if 17 (;@14;)
                                                                  local.get 0
                                                                  i32.const 24
                                                                  i32.add
                                                                  local.tee 1
                                                                  local.get 3
                                                                  i32.load offset=12
                                                                  local.tee 2
                                                                  local.get 2
                                                                  i32.load
                                                                  i32.load offset=64
                                                                  call_indirect (type 1)
                                                                  call $fn_1518
                                                                  local.get 1
                                                                  i32.const 298
                                                                  local.get 3
                                                                  i32.load offset=12
                                                                  local.tee 1
                                                                  local.get 1
                                                                  i32.load
                                                                  i32.load offset=64
                                                                  call_indirect (type 1)
                                                                  call $fn_562
                                                                  local.get 0
                                                                  local.get 3
                                                                  i32.load offset=12
                                                                  i32.const 358832
                                                                  call $fn_548
                                                                  local.set 2
                                                                  br 17 (;@14;)
                                                                end
                                                                local.get 0
                                                                local.get 3
                                                                i32.const 1
                                                                call $fn_266
                                                                i32.eqz
                                                                br_if 16 (;@14;)
                                                                local.get 0
                                                                i32.const 24
                                                                i32.add
                                                                local.set 1
                                                                local.get 3
                                                                i32.load offset=12
                                                                local.tee 0
                                                                local.get 0
                                                                i32.load
                                                                i32.load offset=52
                                                                call_indirect (type 1)
                                                                local.set 2
                                                                global.get 0
                                                                i32.const 32
                                                                i32.sub
                                                                local.tee 0
                                                                global.set 0
                                                                block  ;; label = @31
                                                                  block  ;; label = @32
                                                                    block  ;; label = @33
                                                                      block  ;; label = @34
                                                                        block  ;; label = @35
                                                                          local.get 2
                                                                          i32.const 2
                                                                          i32.sub
                                                                          br_table 3 (;@32;) 0 (;@35;) 1 (;@34;) 2 (;@33;)
                                                                        end
                                                                        local.get 0
                                                                        i32.const 0
                                                                        i32.store offset=24
                                                                        local.get 0
                                                                        i64.const 0
                                                                        i64.store offset=16
                                                                        local.get 0
                                                                        v128.const i32x4 0x00000137 0xffffffff 0xffffffff 0x00000009
                                                                        v128.store
                                                                        br 3 (;@31;)
                                                                      end
                                                                      local.get 0
                                                                      i32.const 0
                                                                      i32.store offset=24
                                                                      local.get 0
                                                                      i64.const 0
                                                                      i64.store offset=16
                                                                      local.get 0
                                                                      v128.const i32x4 0x00000138 0xffffffff 0xffffffff 0x00000010
                                                                      v128.store
                                                                      br 2 (;@31;)
                                                                    end
                                                                    unreachable
                                                                  end
                                                                  local.get 0
                                                                  i32.const 0
                                                                  i32.store offset=24
                                                                  local.get 0
                                                                  i64.const 0
                                                                  i64.store offset=16
                                                                  local.get 0
                                                                  v128.const i32x4 0x00000136 0xffffffff 0xffffffff 0x00000004
                                                                  v128.store
                                                                end
                                                                local.get 0
                                                                local.get 1
                                                                i32.load offset=20
                                                                i32.store offset=28
                                                                local.get 1
                                                                local.get 0
                                                                call $fn_337
                                                                local.get 0
                                                                i32.const 32
                                                                i32.add
                                                                global.set 0
                                                                br 15 (;@15;)
                                                              end
                                                              local.get 0
                                                              local.get 3
                                                              i32.const 1
                                                              call $fn_266
                                                              i32.eqz
                                                              br_if 15 (;@14;)
                                                              i32.const 358912
                                                              local.set 1
                                                              block  ;; label = @30
                                                                block  ;; label = @31
                                                                  block  ;; label = @32
                                                                    block  ;; label = @33
                                                                      block  ;; label = @34
                                                                        local.get 3
                                                                        i32.load offset=12
                                                                        local.tee 4
                                                                        local.get 4
                                                                        i32.load
                                                                        i32.load offset=40
                                                                        call_indirect (type 1)
                                                                        local.tee 3
                                                                        local.get 3
                                                                        i32.load
                                                                        i32.load offset=32
                                                                        call_indirect (type 1)
                                                                        i32.const 255
                                                                        i32.and
                                                                        br_table 3 (;@31;) 0 (;@34;) 1 (;@33;) 2 (;@32;) 4 (;@30;)
                                                                      end
                                                                      i32.const 358916
                                                                      local.set 1
                                                                      br 2 (;@31;)
                                                                    end
                                                                    i32.const 358920
                                                                    local.set 1
                                                                    br 1 (;@31;)
                                                                  end
                                                                  i32.const 358924
                                                                  local.set 1
                                                                end
                                                                local.get 1
                                                                i32.load
                                                                local.tee 1
                                                                i32.const 568
                                                                i32.eq
                                                                br_if 0 (;@30;)
                                                                local.get 0
                                                                i32.const 24
                                                                i32.add
                                                                local.get 1
                                                                local.get 4
                                                                local.get 4
                                                                i32.load
                                                                i32.load offset=64
                                                                call_indirect (type 1)
                                                                call $fn_562
                                                                i32.const 1
                                                                local.set 2
                                                              end
                                                              br 15 (;@14;)
                                                            end
                                                            local.get 0
                                                            local.get 3
                                                            i32.const 1
                                                            call $fn_266
                                                            i32.eqz
                                                            br_if 14 (;@14;)
                                                            local.get 0
                                                            i32.const 24
                                                            i32.add
                                                            local.set 0
                                                            block  ;; label = @29
                                                              local.get 3
                                                              i32.load offset=12
                                                              local.tee 1
                                                              local.get 1
                                                              i32.load
                                                              i32.load offset=64
                                                              call_indirect (type 1)
                                                              local.tee 1
                                                              i32.const 1
                                                              i32.eq
                                                              if  ;; label = @30
                                                                local.get 0
                                                                i32.const 2147483647
                                                                i32.const 1
                                                                call $fn_543
                                                                local.get 0
                                                                i32.const 262
                                                                i32.const 1
                                                                call $fn_402
                                                                br 1 (;@29;)
                                                              end
                                                              local.get 0
                                                              local.get 1
                                                              call $fn_1518
                                                              local.get 0
                                                              local.get 1
                                                              call $fn_1753
                                                              local.get 0
                                                              i32.const 320
                                                              i32.const 1
                                                              call $fn_562
                                                            end
                                                            br 13 (;@15;)
                                                          end
                                                          local.get 0
                                                          local.get 3
                                                          i32.const 1
                                                          call $fn_266
                                                          i32.eqz
                                                          br_if 13 (;@14;)
                                                          local.get 0
                                                          i32.const 24
                                                          i32.add
                                                          i32.const 324
                                                          local.get 3
                                                          i32.load offset=12
                                                          local.tee 0
                                                          local.get 0
                                                          i32.load
                                                          i32.load offset=64
                                                          call_indirect (type 1)
                                                          call $fn_562
                                                          br 12 (;@15;)
                                                        end
                                                        local.get 0
                                                        local.get 3
                                                        i32.const 1
                                                        call $fn_266
                                                        i32.eqz
                                                        br_if 12 (;@14;)
                                                        local.get 0
                                                        i32.const 24
                                                        i32.add
                                                        i32.const 325
                                                        local.get 3
                                                        i32.load offset=12
                                                        local.tee 0
                                                        local.get 0
                                                        i32.load
                                                        i32.load offset=64
                                                        call_indirect (type 1)
                                                        call $fn_562
                                                        br 11 (;@15;)
                                                      end
                                                      local.get 0
                                                      local.get 3
                                                      i32.const 1
                                                      call $fn_266
                                                      i32.eqz
                                                      br_if 11 (;@14;)
                                                      local.get 0
                                                      i32.const 24
                                                      i32.add
                                                      local.tee 1
                                                      local.get 3
                                                      i32.load offset=12
                                                      local.tee 2
                                                      local.get 2
                                                      i32.load
                                                      i32.load offset=64
                                                      call_indirect (type 1)
                                                      local.tee 2
                                                      call $fn_1518
                                                      local.get 2
                                                      i32.const 2
                                                      i32.ge_s
                                                      if  ;; label = @26
                                                        local.get 1
                                                        local.get 2
                                                        call $fn_1518
                                                        local.get 1
                                                        local.get 2
                                                        call $fn_1753
                                                        local.get 1
                                                        i32.const 320
                                                        i32.const 1
                                                        call $fn_562
                                                        local.get 1
                                                        local.get 2
                                                        i32.const 1
                                                        i32.sub
                                                        call $fn_530
                                                        local.get 0
                                                        local.get 3
                                                        i32.load offset=12
                                                        i32.const 358864
                                                        call $fn_548
                                                        local.set 2
                                                        br 12 (;@14;)
                                                      end
                                                      local.get 0
                                                      i32.const 1
                                                      call $fn_5311
                                                      local.get 0
                                                      local.get 3
                                                      i32.load offset=12
                                                      i32.const 358864
                                                      call $fn_548
                                                      local.set 2
                                                      br 11 (;@14;)
                                                    end
                                                    local.get 0
                                                    local.get 3
                                                    i32.const 1
                                                    call $fn_266
                                                    i32.eqz
                                                    br_if 10 (;@14;)
                                                    local.get 0
                                                    i32.const 24
                                                    i32.add
                                                    local.tee 0
                                                    i32.const -1
                                                    local.get 3
                                                    i32.load offset=12
                                                    local.tee 1
                                                    local.get 1
                                                    i32.load
                                                    i32.load offset=64
                                                    call_indirect (type 1)
                                                    call $fn_543
                                                    local.get 0
                                                    i32.const 273
                                                    local.get 3
                                                    i32.load offset=12
                                                    local.tee 0
                                                    local.get 0
                                                    i32.load
                                                    i32.load offset=64
                                                    call_indirect (type 1)
                                                    call $fn_402
                                                    br 9 (;@15;)
                                                  end
                                                  local.get 5
                                                  local.get 3
                                                  i32.load offset=12
                                                  local.tee 1
                                                  local.get 1
                                                  i32.load
                                                  i32.load offset=40
                                                  call_indirect (type 1)
                                                  i32.store offset=36
                                                  local.get 5
                                                  i64.const 176110436351
                                                  i64.store offset=28 align=4
                                                  local.get 5
                                                  i64.const 4580687790437564416
                                                  i64.store offset=40
                                                  local.get 5
                                                  i32.const 929048
                                                  i32.store offset=24
                                                  local.get 0
                                                  local.get 3
                                                  i32.const 2
                                                  local.get 5
                                                  i32.const 24
                                                  i32.add
                                                  call $fn_1517
                                                  local.set 2
                                                  br 9 (;@14;)
                                                end
                                                local.get 5
                                                local.get 3
                                                i32.load offset=12
                                                local.tee 1
                                                local.get 1
                                                i32.load
                                                i32.load offset=40
                                                call_indirect (type 1)
                                                i32.store offset=36
                                                local.get 5
                                                i64.const 176110436351
                                                i64.store offset=28 align=4
                                                local.get 5
                                                i64.const 0
                                                i64.store offset=40
                                                local.get 5
                                                i32.const 929048
                                                i32.store offset=24
                                                local.get 5
                                                local.get 3
                                                i32.load offset=12
                                                local.tee 1
                                                local.get 1
                                                i32.load
                                                i32.load offset=40
                                                call_indirect (type 1)
                                                i32.store offset=12
                                                local.get 5
                                                i64.const 176110436351
                                                i64.store offset=4 align=4
                                                local.get 5
                                                i64.const 4607182418800017408
                                                i64.store offset=16
                                                local.get 5
                                                i32.const 929048
                                                i32.store
                                                local.get 0
                                                i32.const 16
                                                local.get 3
                                                local.get 5
                                                i32.const 24
                                                i32.add
                                                local.get 5
                                                call $fn_5315
                                                local.set 2
                                                br 8 (;@14;)
                                              end
                                              local.get 0
                                              local.get 3
                                              i32.const 1
                                              call $fn_266
                                              i32.eqz
                                              br_if 7 (;@14;)
                                              local.get 3
                                              i32.load offset=12
                                              local.tee 1
                                              local.get 1
                                              i32.load
                                              i32.load offset=40
                                              call_indirect (type 1)
                                              local.tee 1
                                              local.get 1
                                              i32.load
                                              i32.load offset=32
                                              call_indirect (type 1)
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 5
                                                local.get 3
                                                i32.load offset=12
                                                local.tee 1
                                                local.get 1
                                                i32.load
                                                i32.load offset=40
                                                call_indirect (type 1)
                                                i32.store offset=36
                                                local.get 5
                                                i64.const 176110436351
                                                i64.store offset=28 align=4
                                                local.get 5
                                                i64.const 5183643170566569984
                                                i64.store offset=40
                                                local.get 5
                                                i32.const 929048
                                                i32.store offset=24
                                                local.get 0
                                                local.get 5
                                                i32.const 24
                                                i32.add
                                                local.get 3
                                                i32.load offset=12
                                                call $fn_2532
                                                i32.eqz
                                                br_if 8 (;@14;)
                                                local.get 0
                                                local.get 3
                                                i32.load offset=12
                                                i32.const 358848
                                                call $fn_548
                                                i32.eqz
                                                br_if 8 (;@14;)
                                              end
                                              local.get 5
                                              local.get 3
                                              i32.load offset=12
                                              local.tee 1
                                              local.get 1
                                              i32.load
                                              i32.load offset=40
                                              call_indirect (type 1)
                                              i32.store offset=36
                                              local.get 5
                                              i64.const 176110436351
                                              i64.store offset=28 align=4
                                              local.get 5
                                              i64.const -4616189618054758400
                                              i64.store offset=40
                                              local.get 5
                                              i32.const 929048
                                              i32.store offset=24
                                              local.get 0
                                              local.get 5
                                              i32.const 24
                                              i32.add
                                              local.get 3
                                              i32.load offset=12
                                              call $fn_2532
                                              i32.eqz
                                              br_if 7 (;@14;)
                                              local.get 0
                                              local.get 3
                                              i32.load offset=12
                                              i32.const 358928
                                              call $fn_548
                                              i32.eqz
                                              br_if 7 (;@14;)
                                              local.get 5
                                              local.get 3
                                              i32.load offset=12
                                              local.tee 1
                                              local.get 1
                                              i32.load
                                              i32.load offset=40
                                              call_indirect (type 1)
                                              i32.store offset=12
                                              local.get 5
                                              i64.const 176110436351
                                              i64.store offset=4 align=4
                                              local.get 5
                                              i64.const 4607182418800017408
                                              i64.store offset=16
                                              local.get 5
                                              i32.const 929048
                                              i32.store
                                              local.get 0
                                              local.get 5
                                              local.get 3
                                              i32.load offset=12
                                              call $fn_2532
                                              i32.eqz
                                              br_if 7 (;@14;)
                                              local.get 0
                                              local.get 3
                                              i32.load offset=12
                                              i32.const 358944
                                              call $fn_548
                                              local.set 2
                                              br 7 (;@14;)
                                            end
                                            local.get 0
                                            local.get 3
                                            i32.const 1
                                            call $fn_266
                                            i32.eqz
                                            br_if 6 (;@14;)
                                            local.get 0
                                            i32.const 24
                                            i32.add
                                            i32.const 313
                                            local.get 3
                                            i32.load offset=12
                                            local.tee 0
                                            local.get 0
                                            i32.load
                                            i32.load offset=64
                                            call_indirect (type 1)
                                            call $fn_562
                                            br 5 (;@15;)
                                          end
                                          local.get 0
                                          local.get 3
                                          i32.const 1
                                          call $fn_266
                                          i32.eqz
                                          br_if 5 (;@14;)
                                          local.get 0
                                          i32.const 24
                                          i32.add
                                          i32.const 320
                                          local.get 3
                                          i32.load offset=12
                                          local.tee 0
                                          local.get 0
                                          i32.load
                                          i32.load offset=64
                                          call_indirect (type 1)
                                          call $fn_562
                                          br 4 (;@15;)
                                        end
                                        local.get 0
                                        local.get 3
                                        i32.const 1
                                        call $fn_266
                                        i32.eqz
                                        br_if 4 (;@14;)
                                        local.get 0
                                        i32.const 24
                                        i32.add
                                        i32.const 315
                                        local.get 3
                                        i32.load offset=12
                                        local.tee 0
                                        local.get 0
                                        i32.load
                                        i32.load offset=64
                                        call_indirect (type 1)
                                        call $fn_562
                                        br 3 (;@15;)
                                      end
                                      local.get 0
                                      local.get 3
                                      i32.const 1
                                      call $fn_266
                                      i32.eqz
                                      br_if 3 (;@14;)
                                      local.get 0
                                      i32.const 24
                                      i32.add
                                      local.get 3
                                      i32.load offset=12
                                      local.tee 0
                                      local.get 0
                                      i32.load
                                      i32.load offset=48
                                      call_indirect (type 1)
                                      local.set 7
                                      local.get 3
                                      i32.load offset=12
                                      local.tee 0
                                      local.get 0
                                      i32.load
                                      i32.load offset=52
                                      call_indirect (type 1)
                                      local.set 9
                                      i32.const 0
                                      local.set 0
                                      global.get 0
                                      i32.const 32
                                      i32.sub
                                      local.tee 3
                                      global.set 0
                                      local.get 3
                                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                      v128.store offset=16 align=8
                                      block  ;; label = @18
                                        local.get 9
                                        i32.const 0
                                        i32.le_s
                                        br_if 0 (;@18;)
                                        local.get 7
                                        i32.const 0
                                        i32.le_s
                                        br_if 0 (;@18;)
                                        local.get 7
                                        i32.const 2147483632
                                        i32.and
                                        local.set 4
                                        local.get 9
                                        i32x4.splat
                                        local.set 18
                                        local.get 7
                                        i32.const 16
                                        i32.lt_u
                                        local.set 13
                                        loop  ;; label = @19
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              local.get 13
                                              if  ;; label = @22
                                                i32.const 0
                                                local.set 2
                                                local.get 0
                                                local.set 1
                                                br 1 (;@21;)
                                              end
                                              local.get 0
                                              local.get 4
                                              i32.add
                                              local.set 1
                                              local.get 10
                                              i32x4.splat
                                              local.set 19
                                              v128.const i32x4 0x0000000c 0x0000000d 0x0000000e 0x0000000f
                                              local.set 20
                                              v128.const i32x4 0x00000008 0x00000009 0x0000000a 0x0000000b
                                              local.set 21
                                              v128.const i32x4 0x00000004 0x00000005 0x00000006 0x00000007
                                              local.set 22
                                              v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
                                              local.set 23
                                              i32.const 0
                                              local.set 2
                                              loop  ;; label = @22
                                                local.get 3
                                                i32.const 16
                                                i32.add
                                                local.get 0
                                                local.get 2
                                                i32.add
                                                i32.add
                                                local.get 23
                                                local.get 18
                                                i32x4.mul
                                                local.get 19
                                                i32x4.add
                                                v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
                                                v128.and
                                                local.get 22
                                                local.get 18
                                                i32x4.mul
                                                local.get 19
                                                i32x4.add
                                                v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
                                                v128.and
                                                i16x8.narrow_i32x4_u
                                                local.get 21
                                                local.get 18
                                                i32x4.mul
                                                local.get 19
                                                i32x4.add
                                                v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
                                                v128.and
                                                local.get 20
                                                local.get 18
                                                i32x4.mul
                                                local.get 19
                                                i32x4.add
                                                v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
                                                v128.and
                                                i16x8.narrow_i32x4_u
                                                i8x16.narrow_i16x8_u
                                                v128.store align=1
                                                local.get 23
                                                v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                                                i32x4.add
                                                local.set 23
                                                local.get 22
                                                v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                                                i32x4.add
                                                local.set 22
                                                local.get 21
                                                v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                                                i32x4.add
                                                local.set 21
                                                local.get 20
                                                v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                                                i32x4.add
                                                local.set 20
                                                local.get 2
                                                i32.const 16
                                                i32.add
                                                local.tee 2
                                                local.get 4
                                                i32.ne
                                                br_if 0 (;@22;)
                                              end
                                              local.get 1
                                              local.set 0
                                              local.get 4
                                              local.tee 2
                                              local.get 7
                                              i32.eq
                                              br_if 1 (;@20;)
                                            end
                                            local.get 1
                                            local.set 0
                                            loop  ;; label = @21
                                              local.get 3
                                              i32.const 16
                                              i32.add
                                              local.get 0
                                              i32.add
                                              local.get 2
                                              local.get 9
                                              i32.mul
                                              local.get 10
                                              i32.add
                                              i32.store8
                                              local.get 0
                                              i32.const 1
                                              i32.add
                                              local.set 0
                                              local.get 2
                                              i32.const 1
                                              i32.add
                                              local.tee 2
                                              local.get 7
                                              i32.ne
                                              br_if 0 (;@21;)
                                            end
                                          end
                                          local.get 10
                                          i32.const 1
                                          i32.add
                                          local.tee 10
                                          local.get 9
                                          i32.ne
                                          br_if 0 (;@19;)
                                        end
                                        local.get 0
                                        i32.const 17
                                        i32.lt_u
                                        br_if 0 (;@18;)
                                        unreachable
                                      end
                                      local.get 3
                                      local.get 0
                                      i32.store offset=12
                                      local.get 3
                                      local.get 3
                                      i32.const 16
                                      i32.add
                                      i32.store offset=8
                                      local.get 3
                                      local.get 3
                                      i64.load offset=8 align=4
                                      i64.store
                                      local.get 7
                                      local.get 9
                                      i32.mul
                                      local.get 3
                                      call $fn_863
                                      local.get 3
                                      i32.const 32
                                      i32.add
                                      global.set 0
                                      br 2 (;@15;)
                                    end
                                    local.get 0
                                    local.get 3
                                    i32.const 1
                                    call $fn_266
                                    i32.eqz
                                    br_if 2 (;@14;)
                                    local.get 0
                                    i32.const 24
                                    i32.add
                                    local.tee 0
                                    i32.const 286
                                    local.get 3
                                    i32.load offset=12
                                    local.tee 1
                                    local.get 1
                                    i32.load
                                    i32.load offset=64
                                    call_indirect (type 1)
                                    call $fn_562
                                    local.get 0
                                    i32.const 278
                                    local.get 3
                                    i32.load offset=12
                                    local.tee 0
                                    local.get 0
                                    i32.load
                                    i32.load offset=64
                                    call_indirect (type 1)
                                    call $fn_562
                                    br 1 (;@15;)
                                  end
                                  local.get 0
                                  local.get 3
                                  i32.const 1
                                  call $fn_266
                                  i32.eqz
                                  br_if 1 (;@14;)
                                  local.get 0
                                  i32.const 24
                                  i32.add
                                  local.set 0
                                  local.get 4
                                  i32.const 39
                                  i32.eq
                                  if  ;; label = @16
                                    global.get 0
                                    i32.const 32
                                    i32.sub
                                    local.tee 1
                                    global.set 0
                                    local.get 1
                                    i32.const 0
                                    i32.store offset=24
                                    local.get 1
                                    i64.const 0
                                    i64.store offset=16
                                    local.get 1
                                    v128.const i32x4 0x00000228 0xffffffff 0xffffffff 0x00000001
                                    v128.store
                                    local.get 1
                                    local.get 0
                                    i32.load offset=20
                                    i32.store offset=28
                                    local.get 0
                                    local.get 1
                                    call $fn_337
                                    local.get 1
                                    i32.const -1
                                    i32.store offset=8
                                    local.get 1
                                    i64.const -4294966763
                                    i64.store align=4
                                    local.get 1
                                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                    v128.store offset=12 align=4
                                    local.get 1
                                    local.get 0
                                    i32.load offset=20
                                    i32.store offset=28
                                    local.get 0
                                    local.get 1
                                    call $fn_337
                                    local.get 0
                                    i32.const 1
                                    local.get 0
                                    i32.load offset=20
                                    call $fn_441
                                    local.get 1
                                    i32.const 32
                                    i32.add
                                    global.set 0
                                    br 1 (;@15;)
                                  end
                                  global.get 0
                                  i32.const 32
                                  i32.sub
                                  local.tee 1
                                  global.set 0
                                  local.get 1
                                  i32.const 0
                                  i32.store offset=24
                                  local.get 1
                                  i64.const 0
                                  i64.store offset=16
                                  local.get 1
                                  v128.const i32x4 0x00000228 0xffffffff 0xffffffff 0x00000001
                                  v128.store
                                  local.get 1
                                  local.get 0
                                  i32.load offset=20
                                  i32.store offset=28
                                  local.get 0
                                  local.get 1
                                  call $fn_337
                                  local.get 1
                                  i32.const -1
                                  i32.store offset=8
                                  local.get 1
                                  i64.const -4294966764
                                  i64.store align=4
                                  local.get 1
                                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                  v128.store offset=12 align=4
                                  local.get 1
                                  local.get 0
                                  i32.load offset=20
                                  i32.store offset=28
                                  local.get 0
                                  local.get 1
                                  call $fn_337
                                  local.get 0
                                  i32.const 1
                                  local.get 0
                                  i32.load offset=20
                                  call $fn_441
                                  local.get 1
                                  i32.const 32
                                  i32.add
                                  global.set 0
                                end
                                i32.const 1
                                local.set 2
                              end
                              local.get 5
                              i32.const 48
                              i32.add
                              global.set 0
                              br 3 (;@10;)
                            end
                            local.get 1
                            i32.load offset=28
                            local.tee 1
                            i32.load
                            local.set 2
                            local.get 1
                            i32.load offset=4
                            local.set 3
                            global.get 0
                            i32.const 112
                            i32.sub
                            local.tee 1
                            global.set 0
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
                                                                local.get 4
                                                                i32.const 8
                                                                i32.sub
                                                                br_table 0 (;@30;) 17 (;@13;) 17 (;@13;) 17 (;@13;) 17 (;@13;) 17 (;@13;) 17 (;@13;) 17 (;@13;) 17 (;@13;) 17 (;@13;) 17 (;@13;) 1 (;@29;) 17 (;@13;) 17 (;@13;) 17 (;@13;) 17 (;@13;) 2 (;@28;) 3 (;@27;) 4 (;@26;) 17 (;@13;) 17 (;@13;) 17 (;@13;) 17 (;@13;) 17 (;@13;) 17 (;@13;) 17 (;@13;) 17 (;@13;) 17 (;@13;) 17 (;@13;) 17 (;@13;) 17 (;@13;) 17 (;@13;) 17 (;@13;) 9 (;@21;) 7 (;@23;) 17 (;@13;) 17 (;@13;) 17 (;@13;) 17 (;@13;) 17 (;@13;) 17 (;@13;) 17 (;@13;) 8 (;@22;) 6 (;@24;) 17 (;@13;) 17 (;@13;) 11 (;@19;) 17 (;@13;) 12 (;@18;) 10 (;@20;) 17 (;@13;) 17 (;@13;) 13 (;@17;) 17 (;@13;) 5 (;@25;) 17 (;@13;) 17 (;@13;) 17 (;@13;) 17 (;@13;) 17 (;@13;) 17 (;@13;) 17 (;@13;) 14 (;@16;) 17 (;@13;) 15 (;@15;) 17 (;@13;) 17 (;@13;) 17 (;@13;) 17 (;@13;) 17 (;@13;) 17 (;@13;) 17 (;@13;) 17 (;@13;) 17 (;@13;) 17 (;@13;) 17 (;@13;) 17 (;@13;) 16 (;@14;) 17 (;@13;)
                                                              end
                                                              local.get 0
                                                              local.get 2
                                                              i32.const 1
                                                              call $fn_266
                                                              i32.eqz
                                                              br_if 16 (;@13;)
                                                              local.get 2
                                                              i32.load offset=12
                                                              local.set 4
                                                              local.get 0
                                                              local.get 3
                                                              i32.const 1
                                                              call $fn_266
                                                              i32.eqz
                                                              br_if 16 (;@13;)
                                                              local.get 4
                                                              local.get 4
                                                              i32.load
                                                              i32.load offset=64
                                                              call_indirect (type 1)
                                                              local.get 3
                                                              i32.load offset=12
                                                              local.tee 5
                                                              local.get 5
                                                              i32.load
                                                              i32.load offset=64
                                                              call_indirect (type 1)
                                                              i32.gt_u
                                                              if  ;; label = @30
                                                                local.get 0
                                                                i32.const 24
                                                                i32.add
                                                                local.get 4
                                                                local.get 4
                                                                i32.load
                                                                i32.load offset=64
                                                                call_indirect (type 1)
                                                                local.get 3
                                                                i32.load offset=12
                                                                local.tee 4
                                                                local.get 4
                                                                i32.load
                                                                i32.load offset=64
                                                                call_indirect (type 1)
                                                                i32.sub
                                                                call $fn_530
                                                              end
                                                              local.get 0
                                                              i32.const 24
                                                              i32.add
                                                              i32.const 319
                                                              local.get 2
                                                              i32.load offset=12
                                                              local.tee 0
                                                              local.get 0
                                                              i32.load
                                                              i32.load offset=64
                                                              call_indirect (type 1)
                                                              call $fn_402
                                                              i32.const 1
                                                              local.set 5
                                                              br 16 (;@13;)
                                                            end
                                                            block  ;; label = @29
                                                              local.get 0
                                                              i32.load offset=188
                                                              local.tee 5
                                                              if  ;; label = @30
                                                                local.get 0
                                                                i32.load offset=184
                                                                local.get 5
                                                                i32.const 2
                                                                i32.shl
                                                                i32.add
                                                                i32.const 4
                                                                i32.sub
                                                                i32.load
                                                                local.set 4
                                                                local.get 0
                                                                local.get 5
                                                                i32.const 1
                                                                i32.sub
                                                                i32.store offset=188
                                                                br 1 (;@29;)
                                                              end
                                                              local.get 0
                                                              local.get 0
                                                              i32.load offset=180
                                                              i32.const 1
                                                              i32.add
                                                              local.tee 4
                                                              i32.store offset=180
                                                            end
                                                            local.get 4
                                                            local.get 0
                                                            i32.load offset=176
                                                            local.tee 5
                                                            i32.ne
                                                            if  ;; label = @29
                                                              local.get 0
                                                              local.get 4
                                                              i32.store offset=44
                                                              local.get 0
                                                              local.get 4
                                                              i32.store offset=176
                                                            end
                                                            block  ;; label = @29
                                                              local.get 0
                                                              local.get 2
                                                              i32.const 1
                                                              call $fn_266
                                                              i32.eqz
                                                              if  ;; label = @30
                                                                i32.const 0
                                                                local.set 5
                                                                br 1 (;@29;)
                                                              end
                                                              local.get 5
                                                              local.get 0
                                                              i32.load offset=176
                                                              i32.ne
                                                              if  ;; label = @30
                                                                local.get 0
                                                                local.get 5
                                                                i32.store offset=44
                                                                local.get 0
                                                                local.get 5
                                                                i32.store offset=176
                                                              end
                                                              local.get 1
                                                              i64.const 12884901888
                                                              i64.store offset=48
                                                              local.get 1
                                                              i64.const 12884901888
                                                              i64.store offset=56
                                                              local.get 0
                                                              i32.const 24
                                                              i32.add
                                                              local.tee 2
                                                              local.get 1
                                                              i32.const 48
                                                              i32.add
                                                              local.get 4
                                                              i32.const 3
                                                              call $fn_1356
                                                              local.get 1
                                                              i32.const 3
                                                              i32.store offset=108
                                                              local.get 1
                                                              i32.const 0
                                                              i32.store8 offset=58
                                                              local.get 1
                                                              i32.const 513
                                                              i32.store16 offset=56 align=1
                                                              local.get 1
                                                              local.get 1
                                                              i32.const 56
                                                              i32.add
                                                              i32.store offset=104
                                                              local.get 1
                                                              local.get 1
                                                              i64.load offset=104 align=4
                                                              i64.store offset=40
                                                              local.get 2
                                                              i32.const 3
                                                              local.get 1
                                                              i32.const 40
                                                              i32.add
                                                              call $fn_863
                                                              local.get 0
                                                              i32.load offset=176
                                                              local.tee 5
                                                              local.get 4
                                                              i32.eq
                                                              local.tee 7
                                                              i32.eqz
                                                              if  ;; label = @30
                                                                local.get 0
                                                                local.get 4
                                                                i32.store offset=44
                                                                local.get 0
                                                                local.get 4
                                                                i32.store offset=176
                                                              end
                                                              local.get 1
                                                              i32.const 3
                                                              i32.store offset=100
                                                              local.get 1
                                                              i32.const 1
                                                              i32.store8 offset=58
                                                              local.get 1
                                                              i32.const 2
                                                              i32.store16 offset=56 align=1
                                                              local.get 1
                                                              local.get 1
                                                              i32.const 56
                                                              i32.add
                                                              i32.store offset=96
                                                              local.get 1
                                                              local.get 1
                                                              i64.load offset=96 align=4
                                                              i64.store offset=32
                                                              local.get 2
                                                              i32.const 3
                                                              local.get 1
                                                              i32.const 32
                                                              i32.add
                                                              call $fn_863
                                                              local.get 5
                                                              local.get 0
                                                              i32.load offset=176
                                                              i32.ne
                                                              if  ;; label = @30
                                                                local.get 0
                                                                local.get 5
                                                                i32.store offset=44
                                                                local.get 0
                                                                local.get 5
                                                                i32.store offset=176
                                                              end
                                                              local.get 7
                                                              i32.eqz
                                                              if  ;; label = @30
                                                                local.get 0
                                                                local.get 4
                                                                i32.store offset=44
                                                                local.get 0
                                                                local.get 4
                                                                i32.store offset=176
                                                              end
                                                              local.get 0
                                                              local.get 3
                                                              i32.const 1
                                                              call $fn_266
                                                              i32.eqz
                                                              if  ;; label = @30
                                                                i32.const 0
                                                                local.set 5
                                                                br 1 (;@29;)
                                                              end
                                                              local.get 5
                                                              local.get 0
                                                              i32.load offset=176
                                                              i32.ne
                                                              if  ;; label = @30
                                                                local.get 0
                                                                local.get 5
                                                                i32.store offset=44
                                                                local.get 0
                                                                local.get 5
                                                                i32.store offset=176
                                                              end
                                                              local.get 1
                                                              i64.const 12884901888
                                                              i64.store offset=24
                                                              local.get 1
                                                              i64.const 12884901888
                                                              i64.store offset=56
                                                              local.get 2
                                                              local.get 1
                                                              i32.const 24
                                                              i32.add
                                                              local.get 4
                                                              i32.const 3
                                                              call $fn_1356
                                                              local.get 1
                                                              i32.const 3
                                                              i32.store offset=92
                                                              local.get 1
                                                              i32.const 1
                                                              i32.store8 offset=58
                                                              local.get 1
                                                              i32.const 2
                                                              i32.store16 offset=56 align=1
                                                              local.get 1
                                                              local.get 1
                                                              i32.const 56
                                                              i32.add
                                                              i32.store offset=88
                                                              local.get 1
                                                              local.get 1
                                                              i64.load offset=88 align=4
                                                              i64.store offset=16
                                                              local.get 2
                                                              i32.const 3
                                                              local.get 1
                                                              i32.const 16
                                                              i32.add
                                                              call $fn_863
                                                              local.get 2
                                                              i32.const 390
                                                              i32.const 3
                                                              call $fn_402
                                                              local.get 4
                                                              local.get 0
                                                              i32.load offset=176
                                                              local.tee 3
                                                              i32.ne
                                                              if  ;; label = @30
                                                                local.get 0
                                                                local.get 4
                                                                i32.store offset=44
                                                                local.get 0
                                                                local.get 4
                                                                i32.store offset=176
                                                              end
                                                              local.get 1
                                                              i32.const 3
                                                              i32.store offset=84
                                                              local.get 1
                                                              i32.const 0
                                                              i32.store8 offset=58
                                                              local.get 1
                                                              i32.const 513
                                                              i32.store16 offset=56 align=1
                                                              local.get 1
                                                              local.get 1
                                                              i32.const 56
                                                              i32.add
                                                              i32.store offset=80
                                                              local.get 1
                                                              local.get 1
                                                              i64.load offset=80 align=4
                                                              i64.store offset=8
                                                              local.get 2
                                                              i32.const 3
                                                              local.get 1
                                                              i32.const 8
                                                              i32.add
                                                              call $fn_863
                                                              local.get 2
                                                              i32.const 390
                                                              i32.const 3
                                                              call $fn_402
                                                              local.get 3
                                                              local.get 0
                                                              i32.load offset=176
                                                              i32.ne
                                                              if  ;; label = @30
                                                                local.get 0
                                                                local.get 3
                                                                i32.store offset=44
                                                                local.get 0
                                                                local.get 3
                                                                i32.store offset=176
                                                              end
                                                              local.get 1
                                                              i64.const 12884901888
                                                              i64.store
                                                              local.get 1
                                                              i64.const 12884901888
                                                              i64.store offset=56
                                                              local.get 2
                                                              local.get 1
                                                              local.get 4
                                                              i32.const 3
                                                              call $fn_1356
                                                              local.get 2
                                                              i32.const 379
                                                              i32.const 3
                                                              call $fn_402
                                                              local.get 2
                                                              i32.const 3
                                                              block (result i32)  ;; label = @30
                                                                local.get 4
                                                                local.get 0
                                                                i32.load offset=176
                                                                local.tee 2
                                                                i32.eq
                                                                if  ;; label = @31
                                                                  local.get 0
                                                                  i32.load offset=44
                                                                  br 1 (;@30;)
                                                                end
                                                                local.get 0
                                                                local.get 4
                                                                i32.store offset=44
                                                                local.get 0
                                                                local.get 4
                                                                i32.store offset=176
                                                                local.get 4
                                                              end
                                                              call $fn_441
                                                              i32.const 1
                                                              local.set 5
                                                              local.get 0
                                                              i32.load offset=176
                                                              local.get 2
                                                              i32.eq
                                                              br_if 0 (;@29;)
                                                              local.get 0
                                                              local.get 2
                                                              i32.store offset=44
                                                              local.get 0
                                                              local.get 2
                                                              i32.store offset=176
                                                            end
                                                            local.get 1
                                                            local.get 4
                                                            i32.store offset=56
                                                            local.get 0
                                                            i32.const 184
                                                            i32.add
                                                            local.get 1
                                                            i32.const 56
                                                            i32.add
                                                            call $fn_645
                                                            br 15 (;@13;)
                                                          end
                                                          local.get 0
                                                          local.get 2
                                                          i32.const 1
                                                          local.get 3
                                                          call $fn_1517
                                                          i32.eqz
                                                          br_if 14 (;@13;)
                                                          local.get 0
                                                          i32.const 24
                                                          i32.add
                                                          local.set 0
                                                          local.get 2
                                                          i32.load offset=12
                                                          local.tee 2
                                                          local.get 2
                                                          i32.load
                                                          i32.load offset=64
                                                          call_indirect (type 1)
                                                          local.tee 2
                                                          i32.const 1
                                                          i32.eq
                                                          if  ;; label = @28
                                                            i32.const 1
                                                            local.set 5
                                                            local.get 0
                                                            i32.const 2147483647
                                                            i32.const 1
                                                            call $fn_543
                                                            local.get 0
                                                            i32.const 262
                                                            i32.const 1
                                                            call $fn_402
                                                            br 15 (;@13;)
                                                          end
                                                          local.get 0
                                                          local.get 2
                                                          call $fn_1518
                                                          local.get 0
                                                          local.get 2
                                                          call $fn_1753
                                                          i32.const 1
                                                          local.set 5
                                                          local.get 0
                                                          i32.const 320
                                                          i32.const 1
                                                          call $fn_562
                                                          br 14 (;@13;)
                                                        end
                                                        local.get 0
                                                        local.get 2
                                                        i32.const 1
                                                        call $fn_266
                                                        i32.eqz
                                                        br_if 13 (;@13;)
                                                        local.get 0
                                                        local.get 3
                                                        i32.const 1
                                                        call $fn_266
                                                        i32.eqz
                                                        br_if 13 (;@13;)
                                                        local.get 0
                                                        i32.const 24
                                                        i32.add
                                                        local.get 2
                                                        i32.load offset=12
                                                        local.tee 0
                                                        local.get 0
                                                        i32.load
                                                        i32.load offset=64
                                                        call_indirect (type 1)
                                                        call $fn_1753
                                                        i32.const 1
                                                        local.set 5
                                                        br 13 (;@13;)
                                                      end
                                                      local.get 0
                                                      local.get 2
                                                      i32.const 1
                                                      call $fn_266
                                                      i32.eqz
                                                      br_if 12 (;@13;)
                                                      local.get 2
                                                      i32.load offset=12
                                                      local.set 4
                                                      local.get 0
                                                      local.get 3
                                                      i32.const 1
                                                      call $fn_266
                                                      i32.eqz
                                                      br_if 12 (;@13;)
                                                      local.get 4
                                                      local.get 4
                                                      i32.load
                                                      i32.load offset=64
                                                      call_indirect (type 1)
                                                      local.get 3
                                                      i32.load offset=12
                                                      local.tee 5
                                                      local.get 5
                                                      i32.load
                                                      i32.load offset=64
                                                      call_indirect (type 1)
                                                      i32.gt_u
                                                      if  ;; label = @26
                                                        local.get 0
                                                        i32.const 24
                                                        i32.add
                                                        local.get 4
                                                        local.get 4
                                                        i32.load
                                                        i32.load offset=64
                                                        call_indirect (type 1)
                                                        local.get 3
                                                        i32.load offset=12
                                                        local.tee 4
                                                        local.get 4
                                                        i32.load
                                                        i32.load offset=64
                                                        call_indirect (type 1)
                                                        i32.sub
                                                        call $fn_530
                                                      end
                                                      local.get 0
                                                      local.get 2
                                                      i32.load offset=12
                                                      i32.const 358784
                                                      call $fn_548
                                                      local.set 5
                                                      br 12 (;@13;)
                                                    end
                                                    local.get 0
                                                    local.get 2
                                                    i32.const 1
                                                    call $fn_266
                                                    i32.eqz
                                                    br_if 11 (;@13;)
                                                    local.get 2
                                                    i32.load offset=12
                                                    local.set 4
                                                    local.get 0
                                                    local.get 3
                                                    i32.const 1
                                                    call $fn_266
                                                    i32.eqz
                                                    br_if 11 (;@13;)
                                                    local.get 4
                                                    local.get 4
                                                    i32.load
                                                    i32.load offset=64
                                                    call_indirect (type 1)
                                                    local.get 3
                                                    i32.load offset=12
                                                    local.tee 5
                                                    local.get 5
                                                    i32.load
                                                    i32.load offset=64
                                                    call_indirect (type 1)
                                                    i32.gt_u
                                                    if  ;; label = @25
                                                      local.get 0
                                                      i32.const 24
                                                      i32.add
                                                      local.get 4
                                                      local.get 4
                                                      i32.load
                                                      i32.load offset=64
                                                      call_indirect (type 1)
                                                      local.get 3
                                                      i32.load offset=12
                                                      local.tee 4
                                                      local.get 4
                                                      i32.load
                                                      i32.load offset=64
                                                      call_indirect (type 1)
                                                      i32.sub
                                                      call $fn_530
                                                    end
                                                    local.get 0
                                                    local.get 2
                                                    i32.load offset=12
                                                    i32.const 358800
                                                    call $fn_548
                                                    local.set 5
                                                    br 11 (;@13;)
                                                  end
                                                  local.get 0
                                                  local.get 2
                                                  i32.const 1
                                                  call $fn_266
                                                  i32.eqz
                                                  br_if 10 (;@13;)
                                                  local.get 2
                                                  i32.load offset=12
                                                  local.set 4
                                                  local.get 0
                                                  local.get 3
                                                  i32.const 1
                                                  call $fn_266
                                                  i32.eqz
                                                  br_if 10 (;@13;)
                                                  local.get 4
                                                  local.get 4
                                                  i32.load
                                                  i32.load offset=64
                                                  call_indirect (type 1)
                                                  local.get 3
                                                  i32.load offset=12
                                                  local.tee 5
                                                  local.get 5
                                                  i32.load
                                                  i32.load offset=64
                                                  call_indirect (type 1)
                                                  i32.gt_u
                                                  if  ;; label = @24
                                                    local.get 0
                                                    i32.const 24
                                                    i32.add
                                                    local.get 4
                                                    local.get 4
                                                    i32.load
                                                    i32.load offset=64
                                                    call_indirect (type 1)
                                                    local.get 3
                                                    i32.load offset=12
                                                    local.tee 4
                                                    local.get 4
                                                    i32.load
                                                    i32.load offset=64
                                                    call_indirect (type 1)
                                                    i32.sub
                                                    call $fn_530
                                                  end
                                                  local.get 0
                                                  local.get 2
                                                  i32.load offset=12
                                                  i32.const 358880
                                                  call $fn_548
                                                  local.set 5
                                                  br 10 (;@13;)
                                                end
                                                local.get 0
                                                local.get 3
                                                i32.const 1
                                                call $fn_266
                                                i32.eqz
                                                br_if 9 (;@13;)
                                                local.get 3
                                                i32.load offset=12
                                                local.set 4
                                                local.get 0
                                                local.get 2
                                                i32.const 1
                                                call $fn_266
                                                i32.eqz
                                                br_if 9 (;@13;)
                                                local.get 4
                                                local.get 4
                                                i32.load
                                                i32.load offset=64
                                                call_indirect (type 1)
                                                local.get 2
                                                i32.load offset=12
                                                local.tee 5
                                                local.get 5
                                                i32.load
                                                i32.load offset=64
                                                call_indirect (type 1)
                                                i32.gt_u
                                                if  ;; label = @23
                                                  local.get 0
                                                  i32.const 24
                                                  i32.add
                                                  local.get 4
                                                  local.get 4
                                                  i32.load
                                                  i32.load offset=64
                                                  call_indirect (type 1)
                                                  local.get 2
                                                  i32.load offset=12
                                                  local.tee 2
                                                  local.get 2
                                                  i32.load
                                                  i32.load offset=64
                                                  call_indirect (type 1)
                                                  i32.sub
                                                  call $fn_530
                                                end
                                                local.get 0
                                                local.get 3
                                                i32.load offset=12
                                                i32.const 358880
                                                call $fn_548
                                                local.set 5
                                                br 9 (;@13;)
                                              end
                                              local.get 0
                                              local.get 2
                                              i32.const 1
                                              call $fn_266
                                              i32.eqz
                                              br_if 8 (;@13;)
                                              local.get 2
                                              i32.load offset=12
                                              local.set 4
                                              local.get 0
                                              local.get 3
                                              i32.const 1
                                              call $fn_266
                                              i32.eqz
                                              br_if 8 (;@13;)
                                              local.get 4
                                              local.get 4
                                              i32.load
                                              i32.load offset=64
                                              call_indirect (type 1)
                                              local.get 3
                                              i32.load offset=12
                                              local.tee 5
                                              local.get 5
                                              i32.load
                                              i32.load offset=64
                                              call_indirect (type 1)
                                              i32.gt_u
                                              if  ;; label = @22
                                                local.get 0
                                                i32.const 24
                                                i32.add
                                                local.get 4
                                                local.get 4
                                                i32.load
                                                i32.load offset=64
                                                call_indirect (type 1)
                                                local.get 3
                                                i32.load offset=12
                                                local.tee 4
                                                local.get 4
                                                i32.load
                                                i32.load offset=64
                                                call_indirect (type 1)
                                                i32.sub
                                                call $fn_530
                                              end
                                              local.get 0
                                              local.get 2
                                              i32.load offset=12
                                              i32.const 358896
                                              call $fn_548
                                              local.set 5
                                              br 8 (;@13;)
                                            end
                                            local.get 0
                                            local.get 3
                                            i32.const 1
                                            call $fn_266
                                            i32.eqz
                                            br_if 7 (;@13;)
                                            local.get 3
                                            i32.load offset=12
                                            local.set 4
                                            local.get 0
                                            local.get 2
                                            i32.const 1
                                            call $fn_266
                                            i32.eqz
                                            br_if 7 (;@13;)
                                            local.get 4
                                            local.get 4
                                            i32.load
                                            i32.load offset=64
                                            call_indirect (type 1)
                                            local.get 2
                                            i32.load offset=12
                                            local.tee 5
                                            local.get 5
                                            i32.load
                                            i32.load offset=64
                                            call_indirect (type 1)
                                            i32.gt_u
                                            if  ;; label = @21
                                              local.get 0
                                              i32.const 24
                                              i32.add
                                              local.get 4
                                              local.get 4
                                              i32.load
                                              i32.load offset=64
                                              call_indirect (type 1)
                                              local.get 2
                                              i32.load offset=12
                                              local.tee 2
                                              local.get 2
                                              i32.load
                                              i32.load offset=64
                                              call_indirect (type 1)
                                              i32.sub
                                              call $fn_530
                                            end
                                            local.get 0
                                            local.get 3
                                            i32.load offset=12
                                            i32.const 358896
                                            call $fn_548
                                            local.set 5
                                            br 7 (;@13;)
                                          end
                                          local.get 0
                                          local.get 2
                                          i32.const 1
                                          call $fn_266
                                          i32.eqz
                                          br_if 6 (;@13;)
                                          local.get 2
                                          i32.load offset=12
                                          local.set 4
                                          local.get 0
                                          local.get 3
                                          i32.const 1
                                          call $fn_266
                                          i32.eqz
                                          br_if 6 (;@13;)
                                          local.get 4
                                          local.get 4
                                          i32.load
                                          i32.load offset=64
                                          call_indirect (type 1)
                                          local.get 3
                                          i32.load offset=12
                                          local.tee 5
                                          local.get 5
                                          i32.load
                                          i32.load offset=64
                                          call_indirect (type 1)
                                          i32.gt_u
                                          if  ;; label = @20
                                            local.get 0
                                            i32.const 24
                                            i32.add
                                            local.get 4
                                            local.get 4
                                            i32.load
                                            i32.load offset=64
                                            call_indirect (type 1)
                                            local.get 3
                                            i32.load offset=12
                                            local.tee 4
                                            local.get 4
                                            i32.load
                                            i32.load offset=64
                                            call_indirect (type 1)
                                            i32.sub
                                            call $fn_530
                                          end
                                          local.get 0
                                          local.get 2
                                          i32.load offset=12
                                          i32.const 358944
                                          call $fn_548
                                          local.set 5
                                          br 6 (;@13;)
                                        end
                                        local.get 0
                                        local.get 2
                                        i32.const 1
                                        call $fn_266
                                        i32.eqz
                                        br_if 5 (;@13;)
                                        local.get 2
                                        i32.load offset=12
                                        local.set 4
                                        local.get 0
                                        local.get 3
                                        i32.const 1
                                        call $fn_266
                                        i32.eqz
                                        br_if 5 (;@13;)
                                        local.get 4
                                        local.get 4
                                        i32.load
                                        i32.load offset=64
                                        call_indirect (type 1)
                                        local.get 3
                                        i32.load offset=12
                                        local.tee 5
                                        local.get 5
                                        i32.load
                                        i32.load offset=64
                                        call_indirect (type 1)
                                        i32.gt_u
                                        if  ;; label = @19
                                          local.get 0
                                          i32.const 24
                                          i32.add
                                          local.get 4
                                          local.get 4
                                          i32.load
                                          i32.load offset=64
                                          call_indirect (type 1)
                                          local.get 3
                                          i32.load offset=12
                                          local.tee 4
                                          local.get 4
                                          i32.load
                                          i32.load offset=64
                                          call_indirect (type 1)
                                          i32.sub
                                          call $fn_530
                                        end
                                        local.get 0
                                        local.get 2
                                        i32.load offset=12
                                        i32.const 358848
                                        call $fn_548
                                        local.set 5
                                        br 5 (;@13;)
                                      end
                                      local.get 0
                                      local.get 2
                                      i32.const 1
                                      call $fn_266
                                      i32.eqz
                                      br_if 4 (;@13;)
                                      local.get 2
                                      i32.load offset=12
                                      local.set 4
                                      local.get 0
                                      local.get 3
                                      i32.const 1
                                      call $fn_266
                                      i32.eqz
                                      br_if 4 (;@13;)
                                      local.get 4
                                      local.get 4
                                      i32.load
                                      i32.load offset=64
                                      call_indirect (type 1)
                                      local.get 3
                                      i32.load offset=12
                                      local.tee 5
                                      local.get 5
                                      i32.load
                                      i32.load offset=64
                                      call_indirect (type 1)
                                      i32.gt_u
                                      if  ;; label = @18
                                        local.get 0
                                        i32.const 24
                                        i32.add
                                        local.get 4
                                        local.get 4
                                        i32.load
                                        i32.load offset=64
                                        call_indirect (type 1)
                                        local.get 3
                                        i32.load offset=12
                                        local.tee 4
                                        local.get 4
                                        i32.load
                                        i32.load offset=64
                                        call_indirect (type 1)
                                        i32.sub
                                        call $fn_530
                                      end
                                      local.get 0
                                      local.get 2
                                      i32.load offset=12
                                      i32.const 358928
                                      call $fn_548
                                      local.set 5
                                      br 4 (;@13;)
                                    end
                                    local.get 0
                                    local.get 2
                                    i32.const 1
                                    call $fn_266
                                    i32.eqz
                                    br_if 3 (;@13;)
                                    local.get 2
                                    i32.load offset=12
                                    local.set 4
                                    local.get 0
                                    local.get 3
                                    i32.const 1
                                    call $fn_266
                                    i32.eqz
                                    br_if 3 (;@13;)
                                    local.get 4
                                    local.get 4
                                    i32.load
                                    i32.load offset=64
                                    call_indirect (type 1)
                                    local.get 3
                                    i32.load offset=12
                                    local.tee 5
                                    local.get 5
                                    i32.load
                                    i32.load offset=64
                                    call_indirect (type 1)
                                    i32.gt_u
                                    if  ;; label = @17
                                      local.get 0
                                      i32.const 24
                                      i32.add
                                      local.get 4
                                      local.get 4
                                      i32.load
                                      i32.load offset=64
                                      call_indirect (type 1)
                                      local.get 3
                                      i32.load offset=12
                                      local.tee 4
                                      local.get 4
                                      i32.load
                                      i32.load offset=64
                                      call_indirect (type 1)
                                      i32.sub
                                      call $fn_530
                                    end
                                    local.get 0
                                    local.get 2
                                    i32.load offset=12
                                    i32.const 358960
                                    call $fn_548
                                    local.set 5
                                    br 3 (;@13;)
                                  end
                                  local.get 0
                                  local.get 2
                                  i32.const 1
                                  call $fn_266
                                  i32.eqz
                                  br_if 2 (;@13;)
                                  local.get 2
                                  i32.load offset=12
                                  local.set 4
                                  local.get 0
                                  local.get 3
                                  i32.const 1
                                  call $fn_266
                                  i32.eqz
                                  br_if 2 (;@13;)
                                  local.get 4
                                  local.get 4
                                  i32.load
                                  i32.load offset=64
                                  call_indirect (type 1)
                                  local.get 3
                                  i32.load offset=12
                                  local.tee 5
                                  local.get 5
                                  i32.load
                                  i32.load offset=64
                                  call_indirect (type 1)
                                  i32.gt_u
                                  if  ;; label = @16
                                    local.get 0
                                    i32.const 24
                                    i32.add
                                    local.get 4
                                    local.get 4
                                    i32.load
                                    i32.load offset=64
                                    call_indirect (type 1)
                                    local.get 3
                                    i32.load offset=12
                                    local.tee 4
                                    local.get 4
                                    i32.load
                                    i32.load offset=64
                                    call_indirect (type 1)
                                    i32.sub
                                    call $fn_530
                                  end
                                  local.get 0
                                  i32.const 24
                                  i32.add
                                  i32.const 321
                                  local.get 2
                                  i32.load offset=12
                                  local.tee 0
                                  local.get 0
                                  i32.load
                                  i32.load offset=64
                                  call_indirect (type 1)
                                  call $fn_402
                                  i32.const 1
                                  local.set 5
                                  br 2 (;@13;)
                                end
                                local.get 2
                                i32.load offset=12
                                local.tee 4
                                local.get 4
                                i32.load
                                i32.load offset=64
                                call_indirect (type 1)
                                local.set 4
                                local.get 0
                                local.get 2
                                i32.const 1
                                call $fn_266
                                i32.eqz
                                br_if 1 (;@13;)
                                local.get 0
                                local.get 3
                                i32.const 1
                                call $fn_266
                                i32.eqz
                                br_if 1 (;@13;)
                                i32.const 1
                                local.set 5
                                local.get 0
                                i32.const 24
                                i32.add
                                local.tee 0
                                local.get 4
                                i32.const 1
                                i32.shl
                                call $fn_1518
                                local.get 0
                                local.get 4
                                call $fn_1753
                                local.get 0
                                i32.const 1073741824
                                i32.const 1
                                call $fn_543
                                local.get 0
                                i32.const 390
                                i32.const 1
                                call $fn_402
                                local.get 0
                                local.get 4
                                i32.const 1
                                i32.sub
                                call $fn_530
                                local.get 0
                                i32.const 390
                                local.get 4
                                call $fn_402
                                local.get 0
                                i32.const 379
                                local.get 4
                                call $fn_402
                                br 1 (;@13;)
                              end
                              local.get 3
                              i32.load offset=12
                              local.set 4
                              local.get 0
                              local.get 2
                              i32.const 1
                              call $fn_266
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 4
                              local.get 4
                              i32.load
                              i32.load offset=64
                              call_indirect (type 1)
                              local.get 2
                              i32.load offset=12
                              local.tee 7
                              local.get 7
                              i32.load
                              i32.load offset=64
                              call_indirect (type 1)
                              i32.gt_u
                              if  ;; label = @14
                                local.get 0
                                i32.const 24
                                i32.add
                                local.get 4
                                local.get 4
                                i32.load
                                i32.load offset=64
                                call_indirect (type 1)
                                local.get 2
                                i32.load offset=12
                                local.tee 2
                                local.get 2
                                i32.load
                                i32.load offset=64
                                call_indirect (type 1)
                                i32.sub
                                call $fn_530
                              end
                              local.get 0
                              local.get 3
                              i32.const 1
                              call $fn_266
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 0
                              local.get 3
                              i32.load offset=12
                              i32.const 358896
                              call $fn_548
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 1
                              local.get 3
                              i32.load offset=12
                              local.tee 2
                              local.get 2
                              i32.load
                              i32.load offset=40
                              call_indirect (type 1)
                              i32.store offset=68
                              local.get 1
                              i64.const 176110436351
                              i64.store offset=60 align=4
                              local.get 1
                              i64.const 4607182418800017408
                              i64.store offset=72
                              local.get 1
                              i32.const 929048
                              i32.store offset=56
                              local.get 0
                              local.get 1
                              i32.const 56
                              i32.add
                              local.get 3
                              i32.load offset=12
                              call $fn_2532
                              local.tee 5
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 0
                              i32.const 24
                              i32.add
                              i32.const 262
                              local.get 3
                              i32.load offset=12
                              local.tee 0
                              local.get 0
                              i32.load
                              i32.load offset=64
                              call_indirect (type 1)
                              call $fn_402
                            end
                            local.get 1
                            i32.const 112
                            i32.add
                            global.set 0
                            local.get 5
                            local.set 2
                            br 2 (;@10;)
                          end
                          local.get 0
                          local.get 4
                          local.get 1
                          i32.load offset=28
                          local.tee 0
                          i32.load
                          local.get 0
                          i32.load offset=4
                          local.get 0
                          i32.load offset=8
                          call $fn_5315
                          local.set 2
                          br 1 (;@10;)
                        end
                        local.get 0
                        i32.load offset=156
                        local.set 5
                        local.get 0
                        local.get 2
                        i32.load offset=24
                        i32.store offset=156
                        local.get 0
                        local.get 0
                        i32.load offset=36
                        local.tee 4
                        i32.const 1
                        i32.add
                        i32.store offset=36
                        local.get 0
                        i32.const 24
                        i32.add
                        local.tee 3
                        local.get 4
                        call $fn_2047
                        local.get 0
                        i32.load offset=156
                        local.set 2
                        local.get 6
                        local.get 1
                        i64.load offset=28 align=4
                        i64.store offset=16 align=4
                        local.get 6
                        local.get 6
                        i64.load offset=16 align=4
                        i64.store offset=8
                        local.get 6
                        i32.const 24
                        i32.add
                        local.get 0
                        local.get 1
                        local.get 2
                        local.get 6
                        i32.const 8
                        i32.add
                        call $fn_5323
                        local.get 6
                        i32.load8_u offset=32
                        local.tee 2
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 0
                            i32.load offset=48
                            if  ;; label = @13
                              local.get 0
                              i32.load8_u offset=52
                              i32.const 1
                              i32.and
                              br_if 1 (;@12;)
                            end
                            local.get 0
                            local.get 0
                            i32.load offset=156
                            call $fn_1752
                            i32.const 0
                            i32.le_s
                            br_if 1 (;@11;)
                          end
                          local.get 6
                          local.get 6
                          i64.load offset=24
                          local.tee 24
                          i64.store
                          local.get 6
                          local.get 24
                          i64.store offset=40
                          local.get 3
                          local.get 6
                          i32.const 540
                          call $fn_1357
                        end
                        local.get 0
                        local.get 5
                        i32.store offset=156
                        local.get 3
                        local.get 4
                        call $fn_826
                      end
                      local.get 6
                      i32.const 48
                      i32.add
                      global.set 0
                      local.get 2
                      local.set 4
                      br 8 (;@1;)
                    end
                    local.get 0
                    local.get 1
                    i32.const 1
                    call $fn_1034
                    local.tee 1
                    i32.eqz
                    br_if 6 (;@2;)
                    local.get 8
                    i32.const 40
                    i32.add
                    local.get 1
                    local.get 0
                    local.get 1
                    i32.load
                    i32.load offset=12
                    call_indirect (type 4)
                    local.get 1
                    local.get 1
                    i32.load
                    i32.load offset=16
                    call_indirect (type 1)
                    local.set 2
                    local.get 8
                    i64.const 0
                    i64.store offset=32 align=4
                    local.get 1
                    i32.load
                    i32.load offset=24
                    local.set 4
                    local.get 8
                    local.get 8
                    i64.load offset=40 align=4
                    i64.store offset=24
                    local.get 8
                    i64.const 0
                    i64.store offset=16
                    local.get 1
                    local.get 0
                    local.get 8
                    i32.const 24
                    i32.add
                    local.get 2
                    local.get 8
                    i32.const 16
                    i32.add
                    local.get 4
                    call_indirect (type 10)
                    local.set 4
                    local.get 1
                    local.get 1
                    i32.load
                    i32.load offset=4
                    call_indirect (type 0)
                    br 7 (;@1;)
                  end
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 1
                            i32.load offset=12
                            local.tee 2
                            local.get 2
                            i32.load
                            i32.load offset=32
                            call_indirect (type 1)
                            i32.const 255
                            i32.and
                            br_table 2 (;@10;) 3 (;@9;) 3 (;@9;) 0 (;@12;) 1 (;@11;)
                          end
                          local.get 0
                          i32.const 24
                          i32.add
                          i32.const -1
                          i32.const 0
                          local.get 1
                          f64.load offset=16
                          f64.const 0x0p+0 (;=0;)
                          f64.ne
                          select
                          i32.const 1
                          call $fn_543
                          br 3 (;@8;)
                        end
                        unreachable
                      end
                      local.get 0
                      i32.const 24
                      i32.add
                      local.get 1
                      f64.load offset=16
                      f32.demote_f64
                      i32.reinterpret_f32
                      i32.const 1
                      call $fn_543
                      br 1 (;@8;)
                    end
                    local.get 0
                    i32.const 24
                    i32.add
                    local.get 1
                    f64.load offset=16
                    i64.trunc_sat_f64_s
                    i32.wrap_i64
                    i32.const 1
                    call $fn_543
                  end
                  br 6 (;@1;)
                end
                local.get 0
                local.get 1
                i32.load8_u offset=16
                local.get 1
                i32.load offset=20
                call $fn_5320
                local.set 4
                br 5 (;@1;)
              end
              block (result i32)  ;; label = @6
                global.get 0
                i32.const 80
                i32.sub
                local.tee 4
                global.set 0
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      local.get 1
                      i32.load8_u offset=20
                      local.get 1
                      i32.load offset=16
                      call $fn_5320
                      local.set 5
                      br 1 (;@8;)
                    end
                    local.get 0
                    local.get 1
                    i32.load offset=16
                    i32.const 0
                    call $fn_1034
                    local.tee 6
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 4
                    i32.const 40
                    i32.add
                    local.tee 3
                    local.get 6
                    local.get 0
                    local.get 6
                    i32.load
                    i32.load offset=12
                    call_indirect (type 4)
                    local.get 6
                    local.get 6
                    i32.load
                    i32.load offset=16
                    call_indirect (type 1)
                    local.set 2
                    local.get 4
                    i64.const 0
                    i64.store offset=72 align=4
                    local.get 6
                    i32.load
                    i32.load offset=24
                    local.set 7
                    local.get 4
                    local.get 4
                    i64.load offset=40 align=4
                    i64.store offset=32
                    local.get 4
                    i64.const 0
                    i64.store offset=24
                    block  ;; label = @9
                      local.get 6
                      local.get 0
                      local.get 4
                      i32.const 32
                      i32.add
                      local.get 2
                      local.get 4
                      i32.const 24
                      i32.add
                      local.get 7
                      call_indirect (type 10)
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.const 24
                      i32.add
                      local.tee 7
                      local.get 1
                      i32.load offset=12
                      local.tee 2
                      local.get 2
                      i32.load
                      i32.load offset=64
                      call_indirect (type 1)
                      call $fn_1518
                      local.get 4
                      local.get 1
                      i32.load offset=12
                      local.tee 2
                      local.get 2
                      i32.load
                      i32.load offset=40
                      call_indirect (type 1)
                      i32.store offset=52
                      local.get 4
                      i64.const 176110436351
                      i64.store offset=44 align=4
                      local.get 4
                      i64.const 4607182418800017408
                      i64.store offset=56
                      local.get 4
                      i32.const 929048
                      i32.store offset=40
                      local.get 1
                      i32.load offset=12
                      local.set 2
                      local.get 0
                      local.get 3
                      i32.const 1
                      call $fn_266
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 2
                      local.get 2
                      i32.load
                      i32.load offset=64
                      call_indirect (type 1)
                      local.get 4
                      i32.load offset=52
                      local.tee 3
                      local.get 3
                      i32.load
                      i32.load offset=64
                      call_indirect (type 1)
                      i32.gt_u
                      if  ;; label = @10
                        local.get 7
                        local.get 2
                        local.get 2
                        i32.load
                        i32.load offset=64
                        call_indirect (type 1)
                        local.get 4
                        i32.load offset=52
                        local.tee 2
                        local.get 2
                        i32.load
                        i32.load offset=64
                        call_indirect (type 1)
                        i32.sub
                        call $fn_530
                      end
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 1
                            i32.load8_u offset=20
                            i32.const 32
                            i32.sub
                            br_table 0 (;@12;) 1 (;@11;) 5 (;@7;)
                          end
                          local.get 1
                          i32.load offset=12
                          local.tee 3
                          local.get 3
                          i32.load
                          i32.load offset=40
                          call_indirect (type 1)
                          local.tee 2
                          local.get 2
                          i32.load
                          i32.load offset=32
                          call_indirect (type 1)
                          local.tee 2
                          i32.const 3
                          i32.gt_u
                          br_if 2 (;@9;)
                          local.get 2
                          i32.const 2
                          i32.shl
                          i32.const 936364
                          i32.add
                          i32.load
                          i32.load
                          local.tee 2
                          i32.const 568
                          i32.ne
                          br_if 1 (;@10;)
                          br 2 (;@9;)
                        end
                        local.get 1
                        i32.load offset=12
                        local.tee 3
                        local.get 3
                        i32.load
                        i32.load offset=40
                        call_indirect (type 1)
                        local.tee 2
                        local.get 2
                        i32.load
                        i32.load offset=32
                        call_indirect (type 1)
                        local.tee 2
                        i32.const 3
                        i32.gt_u
                        br_if 1 (;@9;)
                        local.get 2
                        i32.const 2
                        i32.shl
                        i32.const 936380
                        i32.add
                        i32.load
                        i32.load
                        local.tee 2
                        i32.const 568
                        i32.eq
                        br_if 1 (;@9;)
                      end
                      local.get 7
                      local.get 2
                      local.get 3
                      local.get 3
                      i32.load
                      i32.load offset=64
                      call_indirect (type 1)
                      call $fn_402
                      local.get 4
                      i32.const 72
                      i32.add
                      local.get 6
                      local.get 0
                      local.get 6
                      i32.load
                      i32.load offset=12
                      call_indirect (type 4)
                      local.get 6
                      local.get 6
                      i32.load
                      i32.load offset=16
                      call_indirect (type 1)
                      local.set 2
                      local.get 4
                      i64.const 0
                      i64.store offset=64 align=4
                      local.get 6
                      i32.load
                      i32.load offset=28
                      local.set 3
                      local.get 4
                      local.get 4
                      i64.load offset=72 align=4
                      i64.store offset=16
                      local.get 4
                      i64.const 0
                      i64.store offset=8
                      local.get 6
                      local.get 0
                      local.get 4
                      i32.const 16
                      i32.add
                      local.get 2
                      local.get 4
                      i32.const 8
                      i32.add
                      local.get 3
                      call_indirect (type 10)
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 7
                      local.get 1
                      i32.load offset=12
                      local.tee 1
                      local.get 1
                      i32.load
                      i32.load offset=64
                      call_indirect (type 1)
                      local.get 0
                      i32.load offset=44
                      call $fn_441
                      i32.const 1
                      local.set 5
                    end
                    local.get 6
                    local.get 6
                    i32.load
                    i32.load offset=4
                    call_indirect (type 0)
                  end
                  local.get 4
                  i32.const 80
                  i32.add
                  global.set 0
                  local.get 5
                  br 1 (;@6;)
                end
                unreachable
              end
              local.set 4
              br 4 (;@1;)
            end
            global.get 0
            i32.const 32
            i32.sub
            local.tee 3
            global.set 0
            local.get 1
            i32.const 20
            i32.add
            local.set 4
            block (result i32)  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 1
                    i32.load8_u offset=24
                    local.tee 5
                    i32.const 2
                    i32.lt_u
                    br_if 0 (;@8;)
                    local.get 4
                    i32.load8_u
                    local.set 6
                    i32.const 1
                    local.set 2
                    loop  ;; label = @9
                      local.get 2
                      local.get 4
                      i32.add
                      i32.load8_u
                      local.get 2
                      local.get 6
                      i32.add
                      i32.const 255
                      i32.and
                      i32.eq
                      if  ;; label = @10
                        local.get 5
                        local.get 2
                        i32.const 1
                        i32.add
                        local.tee 2
                        i32.ne
                        br_if 1 (;@9;)
                        br 2 (;@8;)
                      end
                    end
                    local.get 0
                    local.get 1
                    i32.load offset=16
                    i32.const 1
                    call $fn_266
                    br_if 1 (;@7;)
                    i32.const 0
                    br 3 (;@5;)
                  end
                  local.get 1
                  i32.load offset=16
                  local.tee 2
                  i32.load offset=8
                  i32.const 50
                  i32.eq
                  if  ;; label = @8
                    local.get 4
                    i32.load8_s
                    local.set 1
                    local.get 3
                    local.get 5
                    i32.store offset=28
                    local.get 3
                    local.get 1
                    i32.store offset=24
                    local.get 3
                    local.get 3
                    i64.load offset=24 align=4
                    i64.store
                    local.get 0
                    local.get 2
                    local.get 3
                    call $fn_5314
                    br 3 (;@5;)
                  end
                  i32.const 0
                  local.get 0
                  local.get 2
                  i32.const 1
                  call $fn_266
                  i32.eqz
                  br_if 2 (;@5;)
                  drop
                  local.get 4
                  i32.load8_u
                  br_if 0 (;@7;)
                  local.get 0
                  i32.const 24
                  i32.add
                  local.get 1
                  i32.load offset=16
                  i32.load offset=12
                  local.tee 2
                  local.get 2
                  i32.load
                  i32.load offset=64
                  call_indirect (type 1)
                  local.get 1
                  i32.load8_u offset=24
                  i32.sub
                  local.get 0
                  i32.load offset=44
                  call $fn_441
                  br 1 (;@6;)
                end
                local.get 1
                i32.load offset=16
                i32.load offset=12
                local.tee 2
                local.get 2
                i32.load
                i32.load offset=64
                call_indirect (type 1)
                local.set 2
                local.get 3
                local.get 1
                i32.load8_u offset=24
                i32.store offset=20
                local.get 3
                local.get 4
                i32.store offset=16
                local.get 3
                local.get 3
                i64.load offset=16 align=4
                i64.store offset=8
                local.get 0
                i32.const 24
                i32.add
                local.get 2
                local.get 3
                i32.const 8
                i32.add
                call $fn_863
              end
              i32.const 1
            end
            local.set 4
            local.get 3
            i32.const 32
            i32.add
            global.set 0
            br 3 (;@1;)
          end
          local.get 0
          local.get 1
          i32.load offset=16
          local.get 1
          i32.load offset=20
          local.get 1
          i32.load offset=24
          call $fn_3377
          local.set 4
          br 2 (;@1;)
        end
        global.get 0
        i32.const 16
        i32.sub
        local.tee 3
        global.set 0
        block (result i32)  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.load offset=12
              local.tee 2
              local.get 2
              i32.load
              i32.load offset=92
              call_indirect (type 1)
              i32.eqz
              if  ;; label = @6
                local.get 1
                i32.load offset=12
                local.tee 2
                local.get 2
                i32.load
                i32.load offset=104
                call_indirect (type 1)
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 1
              local.set 2
              i32.const 0
              local.set 4
              block  ;; label = @6
                loop  ;; label = @7
                  local.get 2
                  i32.load offset=8
                  i32.const 50
                  i32.eq
                  if  ;; label = @8
                    local.get 2
                    i32.load8_u offset=20
                    br_if 2 (;@6;)
                    local.get 2
                    i32.load offset=16
                    local.tee 2
                    i32.load8_u offset=28
                    i32.const 4
                    i32.and
                    i32.eqz
                    br_if 2 (;@6;)
                    local.get 2
                    call $fn_1040
                    local.tee 2
                    br_if 1 (;@7;)
                    br 2 (;@6;)
                  end
                end
                local.get 2
                i32.const 0
                local.get 2
                call $fn_785
                select
                local.set 4
              end
              local.get 4
              if  ;; label = @6
                local.get 0
                local.get 4
                i32.const 1
                call $fn_266
                br 3 (;@3;)
              end
              local.get 0
              i32.load offset=224
              local.tee 2
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              i32.const 1
              local.get 1
              i32.load offset=16
              local.tee 4
              i32.const 16
              i32.shr_u
              local.get 4
              i32.xor
              i32.const -2048144789
              i32.mul
              local.tee 6
              i32.const 13
              i32.shr_u
              local.get 6
              i32.xor
              i32.const -1028477387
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
              local.tee 6
              local.get 2
              i32.const 1
              i32.sub
              i32.and
              local.set 7
              local.get 0
              i32.load offset=228
              local.set 9
              loop  ;; label = @6
                local.get 9
                local.get 7
                i32.const 3
                i32.shl
                i32.add
                local.tee 10
                i32.load
                local.tee 12
                i32.eqz
                br_if 1 (;@5;)
                local.get 6
                local.get 12
                i32.eq
                if  ;; label = @7
                  local.get 10
                  i32.load offset=4
                  local.get 4
                  i32.eq
                  br_if 3 (;@4;)
                end
                local.get 7
                local.get 2
                i32.const 0
                local.get 7
                i32.const 0
                i32.le_s
                select
                i32.add
                i32.const 1
                i32.sub
                local.set 7
                local.get 5
                i32.const 1
                i32.add
                local.tee 5
                local.get 2
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 3
            i32.const 0
            i32.store offset=8
            local.get 3
            local.get 1
            i32.load offset=12
            local.tee 2
            local.get 2
            i32.load
            i32.load offset=64
            call_indirect (type 1)
            i32.store offset=12
            local.get 3
            local.get 3
            i64.load offset=8 align=4
            i64.store
            local.get 0
            local.get 1
            local.get 3
            call $fn_5314
            br 1 (;@3;)
          end
          local.get 0
          local.get 4
          call $fn_1040
          i32.const 1
          call $fn_266
        end
        local.set 4
        local.get 3
        i32.const 16
        i32.add
        global.set 0
        br 1 (;@1;)
      end
      i32.const 0
      local.set 4
    end
    local.get 8
    i32.const 48
    i32.add
    global.set 0
    local.get 4)
  ;; Function 267
  ;; Public source: hb_sparseset_t<hb_bit_set_invertible_t>::fini() | third_party/externals/harfbuzz/src/hb-face.cc (shared by several files) | match: likely
  (func $fn_267 (type 0) (param i32)
    (local i32)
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
    i32.load offset=24
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=28
      local.get 0
      i32.load offset=32
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=32
    local.get 0
    i64.const 0
    i64.store offset=24 align=4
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
    i64.store offset=36 align=4)
  ;; Function 268
  ;; Public source: icu::UnicodeString::~UnicodeString() | third_party/externals/icu/source/common/unistr.cpp | match: likely
  ;; Initial table slot: 3762
  (func $fn_268 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 943520
    i32.store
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
    local.get 0)
  ;; Function 269
  ;; Public source: SkReadBuffer::readUInt() | src/core/SkReadBuffer.cpp | match: exact
  (func $fn_269 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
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
      local.tee 1
      local.get 2
      i32.sub
      i32.const 3
      i32.gt_u
      i32.and
      local.tee 4
      br_if 0 (;@1;)
      local.get 3
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.store8 offset=97
      local.get 0
      local.get 1
      i32.store
      i32.const 0
      return
    end
    i32.const 0
    local.set 1
    block  ;; label = @1
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      local.get 2
      i32.load
      local.set 1
      local.get 0
      local.get 2
      i32.const 4
      i32.add
      i32.store
    end
    local.get 1)
  ;; Function 270
  ;; Public source: OT::DeltaSetIndexMap::map(unsigned int) const | third_party/externals/harfbuzz/src/OT/Var/VARC/VARC.cc (shared by several files) | match: close
  (func $fn_270 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load8_u
          br_table 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        local.get 0
        i32.load16_u offset=2 align=1
        local.tee 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        local.get 0
        i32.load8_u offset=1
        local.tee 4
        i32.const 4
        i32.shr_u
        i32.const 3
        i32.and
        local.tee 5
        i32.const 1
        i32.add
        local.tee 3
        local.get 1
        local.get 2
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
        local.get 1
        local.get 2
        i32.lt_u
        select
        i32.mul
        i32.add
        local.tee 1
        i32.load8_u offset=4
        local.set 0
        block  ;; label = @3
          local.get 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load8_u offset=5
          local.get 0
          i32.const 8
          i32.shl
          i32.or
          local.set 0
          local.get 3
          i32.const 2
          i32.eq
          br_if 0 (;@3;)
          local.get 1
          i32.load8_u offset=6
          local.get 0
          i32.const 8
          i32.shl
          i32.or
          local.set 0
          local.get 3
          i32.const 3
          i32.eq
          br_if 0 (;@3;)
          local.get 1
          i32.load8_u offset=7
          local.get 0
          i32.const 8
          i32.shl
          i32.or
          local.set 0
        end
        local.get 0
        local.get 4
        i32.const 15
        i32.and
        i32.const 1
        i32.add
        local.tee 1
        i32.shr_u
        i32.const 16
        i32.shl
        local.get 0
        i32.const -1
        local.get 1
        i32.shl
        i32.const -1
        i32.xor
        i32.and
        i32.or
        return
      end
      local.get 0
      i32.load offset=2 align=1
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load8_u offset=1
      local.tee 4
      i32.const 4
      i32.shr_u
      i32.const 3
      i32.and
      local.tee 5
      i32.const 1
      i32.add
      local.tee 3
      local.get 1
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
      i32.sub
      local.get 1
      local.get 2
      i32.lt_u
      select
      i32.mul
      i32.add
      local.tee 1
      i32.load8_u offset=6
      local.set 0
      block  ;; label = @2
        local.get 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load8_u offset=7
        local.get 0
        i32.const 8
        i32.shl
        i32.or
        local.set 0
        local.get 3
        i32.const 2
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        i32.load8_u offset=8
        local.get 0
        i32.const 8
        i32.shl
        i32.or
        local.set 0
        local.get 3
        i32.const 3
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        i32.load8_u offset=9
        local.get 0
        i32.const 8
        i32.shl
        i32.or
        local.set 0
      end
      local.get 0
      local.get 4
      i32.const 15
      i32.and
      i32.const 1
      i32.add
      local.tee 1
      i32.shr_u
      i32.const 16
      i32.shl
      local.get 0
      i32.const -1
      local.get 1
      i32.shl
      i32.const -1
      i32.xor
      i32.and
      i32.or
      local.set 1
    end
    local.get 1)
  ;; Function 271
  ;; Public source: hb_bit_set_invertible_t::iter_t::iter_t(hb_bit_set_invertible_t const&, bool) | third_party/externals/harfbuzz/src/hb-ot-layout.cc (shared by several files) | match: exact
  (func $fn_271 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i64.const 4294967295
    i64.store offset=4 align=4
    local.get 0
    local.get 1
    i32.store
    local.get 0
    i32.const 4
    i32.add
    local.set 3
    local.get 0
    local.get 1
    call $fn_300
    i32.const 1
    i32.add
    i32.store offset=8
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 4
      i32.load8_u offset=36
      i32.eqz
      if  ;; label = @2
        local.get 4
        local.get 3
        call $fn_221
        drop
        br 1 (;@1;)
      end
      local.get 2
      local.get 3
      i32.load
      local.tee 1
      i32.store offset=12
      local.get 1
      i32.const -2
      i32.eq
      if  ;; label = @2
        local.get 3
        i32.const -1
        i32.store
        br 1 (;@1;)
      end
      local.get 2
      local.get 1
      i32.store offset=8
      local.get 4
      local.get 2
      i32.const 8
      i32.add
      local.tee 5
      call $fn_221
      drop
      local.get 3
      local.get 1
      i32.const 1
      i32.add
      local.tee 3
      local.get 2
      i32.load offset=8
      i32.ge_u
      if (result i32)  ;; label = @2
        local.get 2
        local.get 1
        i32.store offset=8
        local.get 4
        local.get 2
        i32.const 12
        i32.add
        local.get 5
        call $fn_256
        local.get 2
        i32.load offset=8
        i32.const 1
        i32.add
      else
        local.get 3
      end
      i32.store
    end
    local.get 0
    i32.load offset=8
    local.tee 1
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.const 1
      i32.sub
      i32.store offset=8
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 272
  ;; Public source: hb_language_to_string | third_party/externals/harfbuzz/src/hb-common.cc | match: exact
  ;; Initial table slot: 1, 52, 176, 843, 860, 937, 1052, 1065, 1152, 1212, 1252, 1254, 1360, 2032, 2062, 2127, 2153, 2156, 2173, 2263, 2267, 2268, 2282, 2460, 2526, 2669, 2767, 2970, 3172, 3175, 3189, 3193, 3389, 3750, 3799, 3805, 3822, 3891, 3895, 3927, 3950, 3959, 4120, 4124, 4129, 4142, 4277, 4450, 4783, 4785, 4858, 5401, 5484, 5850, 5894, 6015, 6039, 6046, 6089, 6156, 6163, 6170, 6177, 6240, 6247, 6292, 6837, 6849, 6856, 6914, 6945, 6988, 7005, 7024, 7049, 7121, 7144, 7193, 7250, 7261, 7271, 7319, 7327, 7573, 7574, 7740, 7747, 7844, 7907, 7916, 7971, 8090, 8124, 8205, 8207, 8240, 8279, 8368, 8373, 8602, 8603, 8620, 8686, 8697, 8704, 8705, 8733, 8853, 8854, 9040, 9135, 9190, 9195, 9242, 9258, 9340
  (func $fn_272 (type 1) (param i32) (result i32)
    local.get 0)
  ;; Function 273
  ;; Public source: strncmp | match: exact
  ;; Direct callers in the API: pencil_make_webgl_gr_context
  (func $fn_273 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 2
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    i32.load8_u
    local.tee 3
    if (result i32)  ;; label = @1
      block  ;; label = @2
        loop  ;; label = @3
          local.get 3
          local.get 1
          i32.load8_u
          local.tee 4
          i32.ne
          br_if 1 (;@2;)
          local.get 4
          i32.eqz
          br_if 1 (;@2;)
          local.get 2
          i32.const 1
          i32.sub
          local.tee 2
          i32.eqz
          br_if 1 (;@2;)
          local.get 1
          i32.const 1
          i32.add
          local.set 1
          local.get 0
          i32.load8_u offset=1
          local.set 3
          local.get 0
          i32.const 1
          i32.add
          local.set 0
          local.get 3
          br_if 0 (;@3;)
        end
        i32.const 0
        local.set 3
      end
      local.get 3
    else
      i32.const 0
    end
    local.get 1
    i32.load8_u
    i32.sub)
  ;; Function 274
  ;; Public source: OT::VarData::_get_delta(unsigned int, int const*, unsigned int, OT::VarRegionList const&, OT::hb_scalar_cache_t*) const | third_party/externals/harfbuzz/src/hb-ot-font.cc (shared by several files) | match: close
  (func $fn_274 (type 91) (param i32 i32 i32 i32 i32 i32) (result f32)
    (local f32 f32 f32 f32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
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
    if  ;; label = @1
      f32.const 0x0p+0 (;=0;)
      return
    end
    local.get 0
    i32.load16_u offset=4 align=1
    local.tee 12
    i32.const 8
    i32.shl
    local.get 12
    i32.const 8
    i32.shr_u
    i32.or
    i32.const 65535
    i32.and
    local.tee 21
    local.get 0
    i32.load16_u offset=2 align=1
    local.tee 13
    i32.const 8
    i32.shl
    local.get 13
    i32.const 8
    i32.shr_u
    i32.or
    i32.const 32767
    i32.and
    local.tee 16
    local.get 13
    i32.const 128
    i32.and
    local.tee 10
    i32.const 7
    i32.shr_u
    select
    local.set 18
    local.get 21
    i32.const 1
    i32.shl
    local.get 0
    i32.add
    local.get 16
    local.get 21
    i32.add
    local.get 13
    i32.const 7
    i32.shr_u
    i32.const 1
    i32.and
    i32.shl
    local.get 1
    i32.mul
    i32.add
    i32.const 6
    i32.add
    local.set 17
    i32.const 0
    local.set 12
    block  ;; label = @1
      local.get 10
      i32.eqz
      br_if 0 (;@1;)
      local.get 13
      i32.const 65407
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const 4
      i32.add
      local.set 20
      local.get 5
      i32.const 4
      i32.add
      local.set 19
      local.get 0
      i32.const 6
      i32.add
      local.set 22
      loop  ;; label = @2
        block  ;; label = @3
          local.get 22
          local.get 12
          i32.const 1
          i32.shl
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
          local.tee 13
          local.get 4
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
          i32.ge_u
          br_if 0 (;@3;)
          block  ;; label = @4
            block  ;; label = @5
              local.get 5
              i32.eqz
              br_if 0 (;@5;)
              local.get 5
              i32.load
              local.get 13
              i32.le_u
              br_if 2 (;@3;)
              local.get 19
              local.get 13
              i32.const 2
              i32.shl
              i32.add
              i32.atomic.load
              local.tee 1
              i32.eqz
              br_if 2 (;@3;)
              local.get 1
              i32.const -2147483648
              i32.eq
              br_if 0 (;@5;)
              local.get 1
              f32.convert_i32_s
              f32.const 0x1p-30 (;=9.31323e-10;)
              f32.mul
              local.set 6
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 4
              i32.load16_u align=1
              local.tee 1
              i32.eqz
              if  ;; label = @6
                f32.const 0x1p+0 (;=1;)
                local.set 6
                br 1 (;@5;)
              end
              local.get 20
              local.get 1
              i32.const 8
              i32.shl
              local.get 1
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              local.tee 1
              local.get 13
              i32.mul
              i32.const 6
              i32.mul
              i32.add
              local.set 23
              i32.const 1
              local.get 1
              local.get 1
              i32.const 1
              i32.le_u
              select
              local.set 24
              i32.const 0
              local.set 1
              f32.const 0x1p+0 (;=1;)
              local.set 6
              loop  ;; label = @6
                i32.const 0
                local.set 10
                local.get 1
                local.get 3
                i32.lt_u
                if  ;; label = @7
                  local.get 2
                  local.get 1
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.set 10
                end
                local.get 6
                local.set 7
                block  ;; label = @7
                  local.get 23
                  local.get 1
                  i32.const 6
                  i32.mul
                  i32.add
                  local.tee 14
                  i32.load16_u offset=2 align=1
                  local.tee 11
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 11
                  i32.const 8
                  i32.shl
                  local.get 11
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.extend16_s
                  local.tee 11
                  local.get 10
                  i32.eq
                  br_if 0 (;@7;)
                  f32.const 0x0p+0 (;=0;)
                  local.set 6
                  local.get 10
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 11
                  local.get 14
                  i32.load16_u align=1
                  local.tee 15
                  i32.const 8
                  i32.shl
                  local.get 15
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.extend16_s
                  local.tee 15
                  i32.lt_s
                  if  ;; label = @8
                    local.get 7
                    local.set 6
                    br 1 (;@7;)
                  end
                  local.get 14
                  i32.load16_u offset=4 align=1
                  local.tee 14
                  i32.const 8
                  i32.shl
                  local.get 14
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.extend16_s
                  local.tee 14
                  local.get 11
                  i32.lt_s
                  if  ;; label = @8
                    local.get 7
                    local.set 6
                    br 1 (;@7;)
                  end
                  block  ;; label = @8
                    local.get 15
                    i32.const 0
                    i32.ge_s
                    br_if 0 (;@8;)
                    local.get 14
                    i32.const 0
                    i32.le_s
                    br_if 0 (;@8;)
                    local.get 7
                    local.set 6
                    br 1 (;@7;)
                  end
                  local.get 10
                  local.get 15
                  i32.le_s
                  br_if 2 (;@5;)
                  local.get 10
                  local.get 14
                  i32.ge_s
                  br_if 2 (;@5;)
                  local.get 10
                  local.get 15
                  i32.sub
                  local.get 14
                  local.get 10
                  i32.sub
                  local.get 10
                  local.get 11
                  i32.lt_s
                  local.tee 10
                  select
                  f32.convert_i32_s
                  local.get 11
                  local.get 15
                  i32.sub
                  local.get 14
                  local.get 11
                  i32.sub
                  local.get 10
                  select
                  f32.convert_i32_s
                  f32.div
                  local.tee 9
                  f32.const 0x0p+0 (;=0;)
                  f32.eq
                  br_if 2 (;@5;)
                  local.get 7
                  local.get 9
                  f32.mul
                  local.set 6
                end
                local.get 1
                i32.const 1
                i32.add
                local.tee 1
                local.get 24
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            i32.load
            local.get 13
            i32.le_u
            br_if 0 (;@4;)
            local.get 19
            local.get 13
            i32.const 2
            i32.shl
            i32.add
            local.get 6
            f32.const 0x1p+30 (;=1.07374e+09;)
            f32.mul
            f32.const 0x1p-1 (;=0.5;)
            f32.add
            f32.floor
            i32.trunc_sat_f32_s
            i32.atomic.store
          end
          local.get 6
          f32.const 0x0p+0 (;=0;)
          f32.eq
          br_if 0 (;@3;)
          local.get 8
          local.get 6
          local.get 17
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
          f32.convert_i32_s
          f32.mul
          f32.add
          local.set 8
        end
        local.get 17
        i32.const 4
        i32.add
        local.set 17
        local.get 12
        i32.const 1
        i32.add
        local.tee 12
        local.get 16
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 12
      local.get 18
      i32.ge_u
      if  ;; label = @2
        local.get 12
        local.set 18
        br 1 (;@1;)
      end
      local.get 4
      i32.const 4
      i32.add
      local.set 20
      local.get 5
      i32.const 4
      i32.add
      local.set 19
      local.get 0
      i32.const 6
      i32.add
      local.set 22
      local.get 18
      local.get 12
      i32.sub
      i32.const 1
      i32.shl
      local.set 23
      local.get 17
      local.set 13
      loop  ;; label = @2
        block  ;; label = @3
          local.get 22
          local.get 12
          i32.const 1
          i32.shl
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
          local.tee 11
          local.get 4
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
          i32.ge_u
          br_if 0 (;@3;)
          block  ;; label = @4
            block  ;; label = @5
              local.get 5
              i32.eqz
              br_if 0 (;@5;)
              local.get 5
              i32.load
              local.get 11
              i32.le_u
              br_if 2 (;@3;)
              local.get 19
              local.get 11
              i32.const 2
              i32.shl
              i32.add
              i32.atomic.load
              local.tee 1
              i32.eqz
              br_if 2 (;@3;)
              local.get 1
              i32.const -2147483648
              i32.eq
              br_if 0 (;@5;)
              local.get 1
              f32.convert_i32_s
              f32.const 0x1p-30 (;=9.31323e-10;)
              f32.mul
              local.set 6
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 4
              i32.load16_u align=1
              local.tee 1
              i32.eqz
              if  ;; label = @6
                f32.const 0x1p+0 (;=1;)
                local.set 6
                br 1 (;@5;)
              end
              local.get 20
              local.get 1
              i32.const 8
              i32.shl
              local.get 1
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              local.tee 1
              local.get 11
              i32.mul
              i32.const 6
              i32.mul
              i32.add
              local.set 24
              i32.const 1
              local.get 1
              local.get 1
              i32.const 1
              i32.le_u
              select
              local.set 25
              i32.const 0
              local.set 1
              f32.const 0x1p+0 (;=1;)
              local.set 6
              loop  ;; label = @6
                i32.const 0
                local.set 10
                local.get 1
                local.get 3
                i32.lt_u
                if  ;; label = @7
                  local.get 2
                  local.get 1
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.set 10
                end
                local.get 6
                local.set 7
                block  ;; label = @7
                  local.get 24
                  local.get 1
                  i32.const 6
                  i32.mul
                  i32.add
                  local.tee 16
                  i32.load16_u offset=2 align=1
                  local.tee 15
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 15
                  i32.const 8
                  i32.shl
                  local.get 15
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.extend16_s
                  local.tee 15
                  local.get 10
                  i32.eq
                  br_if 0 (;@7;)
                  f32.const 0x0p+0 (;=0;)
                  local.set 6
                  local.get 10
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 15
                  local.get 16
                  i32.load16_u align=1
                  local.tee 14
                  i32.const 8
                  i32.shl
                  local.get 14
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.extend16_s
                  local.tee 14
                  i32.lt_s
                  if  ;; label = @8
                    local.get 7
                    local.set 6
                    br 1 (;@7;)
                  end
                  local.get 16
                  i32.load16_u offset=4 align=1
                  local.tee 16
                  i32.const 8
                  i32.shl
                  local.get 16
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.extend16_s
                  local.tee 16
                  local.get 15
                  i32.lt_s
                  if  ;; label = @8
                    local.get 7
                    local.set 6
                    br 1 (;@7;)
                  end
                  block  ;; label = @8
                    local.get 14
                    i32.const 0
                    i32.ge_s
                    br_if 0 (;@8;)
                    local.get 16
                    i32.const 0
                    i32.le_s
                    br_if 0 (;@8;)
                    local.get 7
                    local.set 6
                    br 1 (;@7;)
                  end
                  local.get 10
                  local.get 14
                  i32.le_s
                  br_if 2 (;@5;)
                  local.get 10
                  local.get 16
                  i32.ge_s
                  br_if 2 (;@5;)
                  local.get 10
                  local.get 14
                  i32.sub
                  local.get 16
                  local.get 10
                  i32.sub
                  local.get 10
                  local.get 15
                  i32.lt_s
                  local.tee 10
                  select
                  f32.convert_i32_s
                  local.get 15
                  local.get 14
                  i32.sub
                  local.get 16
                  local.get 15
                  i32.sub
                  local.get 10
                  select
                  f32.convert_i32_s
                  f32.div
                  local.tee 9
                  f32.const 0x0p+0 (;=0;)
                  f32.eq
                  br_if 2 (;@5;)
                  local.get 7
                  local.get 9
                  f32.mul
                  local.set 6
                end
                local.get 1
                i32.const 1
                i32.add
                local.tee 1
                local.get 25
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            i32.load
            local.get 11
            i32.le_u
            br_if 0 (;@4;)
            local.get 19
            local.get 11
            i32.const 2
            i32.shl
            i32.add
            local.get 6
            f32.const 0x1p+30 (;=1.07374e+09;)
            f32.mul
            f32.const 0x1p-1 (;=0.5;)
            f32.add
            f32.floor
            i32.trunc_sat_f32_s
            i32.atomic.store
          end
          local.get 6
          f32.const 0x0p+0 (;=0;)
          f32.eq
          br_if 0 (;@3;)
          local.get 8
          local.get 6
          local.get 13
          i32.load16_u align=1
          local.tee 1
          i32.const 8
          i32.shl
          local.get 1
          i32.const 8
          i32.shr_u
          i32.or
          i32.extend16_s
          f32.convert_i32_s
          f32.mul
          f32.add
          local.set 8
        end
        local.get 13
        i32.const 2
        i32.add
        local.set 13
        local.get 12
        i32.const 1
        i32.add
        local.tee 12
        local.get 18
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 17
      local.get 23
      i32.add
      local.set 17
    end
    local.get 18
    local.get 21
    i32.lt_u
    if  ;; label = @1
      local.get 4
      i32.const 4
      i32.add
      local.set 14
      local.get 5
      i32.const 4
      i32.add
      local.set 15
      local.get 0
      i32.const 6
      i32.add
      local.set 16
      loop  ;; label = @2
        block  ;; label = @3
          local.get 16
          local.get 18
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
          local.tee 0
          local.get 4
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
          i32.ge_u
          br_if 0 (;@3;)
          block  ;; label = @4
            block  ;; label = @5
              local.get 5
              i32.eqz
              br_if 0 (;@5;)
              local.get 5
              i32.load
              local.get 0
              i32.le_u
              br_if 2 (;@3;)
              local.get 15
              local.get 0
              i32.const 2
              i32.shl
              i32.add
              i32.atomic.load
              local.tee 1
              i32.eqz
              br_if 2 (;@3;)
              local.get 1
              i32.const -2147483648
              i32.eq
              br_if 0 (;@5;)
              local.get 1
              f32.convert_i32_s
              f32.const 0x1p-30 (;=9.31323e-10;)
              f32.mul
              local.set 6
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 4
              i32.load16_u align=1
              local.tee 1
              i32.eqz
              if  ;; label = @6
                f32.const 0x1p+0 (;=1;)
                local.set 6
                br 1 (;@5;)
              end
              local.get 14
              local.get 1
              i32.const 8
              i32.shl
              local.get 1
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              local.tee 1
              local.get 0
              i32.mul
              i32.const 6
              i32.mul
              i32.add
              local.set 19
              i32.const 1
              local.get 1
              local.get 1
              i32.const 1
              i32.le_u
              select
              local.set 20
              i32.const 0
              local.set 1
              f32.const 0x1p+0 (;=1;)
              local.set 6
              loop  ;; label = @6
                i32.const 0
                local.set 10
                local.get 1
                local.get 3
                i32.lt_u
                if  ;; label = @7
                  local.get 2
                  local.get 1
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.set 10
                end
                local.get 6
                local.set 7
                block  ;; label = @7
                  local.get 19
                  local.get 1
                  i32.const 6
                  i32.mul
                  i32.add
                  local.tee 11
                  i32.load16_u offset=2 align=1
                  local.tee 12
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 12
                  i32.const 8
                  i32.shl
                  local.get 12
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.extend16_s
                  local.tee 12
                  local.get 10
                  i32.eq
                  br_if 0 (;@7;)
                  f32.const 0x0p+0 (;=0;)
                  local.set 6
                  local.get 10
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 12
                  local.get 11
                  i32.load16_u align=1
                  local.tee 13
                  i32.const 8
                  i32.shl
                  local.get 13
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.extend16_s
                  local.tee 13
                  i32.lt_s
                  if  ;; label = @8
                    local.get 7
                    local.set 6
                    br 1 (;@7;)
                  end
                  local.get 11
                  i32.load16_u offset=4 align=1
                  local.tee 11
                  i32.const 8
                  i32.shl
                  local.get 11
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.extend16_s
                  local.tee 11
                  local.get 12
                  i32.lt_s
                  if  ;; label = @8
                    local.get 7
                    local.set 6
                    br 1 (;@7;)
                  end
                  block  ;; label = @8
                    local.get 13
                    i32.const 0
                    i32.ge_s
                    br_if 0 (;@8;)
                    local.get 11
                    i32.const 0
                    i32.le_s
                    br_if 0 (;@8;)
                    local.get 7
                    local.set 6
                    br 1 (;@7;)
                  end
                  local.get 10
                  local.get 13
                  i32.le_s
                  br_if 2 (;@5;)
                  local.get 10
                  local.get 11
                  i32.ge_s
                  br_if 2 (;@5;)
                  local.get 10
                  local.get 13
                  i32.sub
                  local.get 11
                  local.get 10
                  i32.sub
                  local.get 10
                  local.get 12
                  i32.lt_s
                  local.tee 10
                  select
                  f32.convert_i32_s
                  local.get 12
                  local.get 13
                  i32.sub
                  local.get 11
                  local.get 12
                  i32.sub
                  local.get 10
                  select
                  f32.convert_i32_s
                  f32.div
                  local.tee 9
                  f32.const 0x0p+0 (;=0;)
                  f32.eq
                  br_if 2 (;@5;)
                  local.get 7
                  local.get 9
                  f32.mul
                  local.set 6
                end
                local.get 1
                i32.const 1
                i32.add
                local.tee 1
                local.get 20
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            i32.load
            local.get 0
            i32.le_u
            br_if 0 (;@4;)
            local.get 15
            local.get 0
            i32.const 2
            i32.shl
            i32.add
            local.get 6
            f32.const 0x1p+30 (;=1.07374e+09;)
            f32.mul
            f32.const 0x1p-1 (;=0.5;)
            f32.add
            f32.floor
            i32.trunc_sat_f32_s
            i32.atomic.store
          end
          local.get 6
          f32.const 0x0p+0 (;=0;)
          f32.eq
          br_if 0 (;@3;)
          local.get 8
          local.get 6
          local.get 17
          i32.load8_s
          f32.convert_i32_s
          f32.mul
          f32.add
          local.set 8
        end
        local.get 17
        i32.const 1
        i32.add
        local.set 17
        local.get 18
        i32.const 1
        i32.add
        local.tee 18
        local.get 21
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 8)
  ;; Function 275
  ;; Public source: hb_ot_map_builder_t::add_feature(unsigned int, hb_ot_map_feature_flags_t, unsigned int) | third_party/externals/harfbuzz/src/hb-ot-map.cc | match: exact
  (func $fn_275 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32)
    local.get 1
    if  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.const -64
        i32.sub
        local.get 0
        i32.load offset=68
        i32.const 1
        i32.add
        local.tee 4
        i32.const 0
        local.get 4
        i32.const 0
        i32.gt_s
        select
        local.tee 5
        i32.const 0
        call $fn_4850
        if  ;; label = @3
          block  ;; label = @4
            local.get 5
            local.get 0
            i32.load offset=68
            local.tee 4
            i32.le_u
            br_if 0 (;@4;)
            local.get 5
            local.get 4
            i32.sub
            i32.const 28
            i32.mul
            local.tee 6
            i32.eqz
            br_if 0 (;@4;)
            local.get 6
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=72
            local.get 4
            i32.const 28
            i32.mul
            i32.add
            i32.const 0
            local.get 6
            memory.fill
          end
          local.get 0
          local.get 5
          i32.store offset=68
          local.get 0
          i32.load offset=72
          local.get 5
          i32.const 28
          i32.mul
          i32.add
          i32.const 28
          i32.sub
          local.set 4
          br 1 (;@2;)
        end
        i32.const 1858944
        local.tee 4
        i32.const 810032
        v128.load
        v128.store
        i32.const 1858968
        i32.const 810056
        i32.load
        i32.store
        i32.const 1858960
        i32.const 810048
        i64.load
        i64.store
        local.get 0
        i32.load offset=68
        local.set 5
      end
      local.get 4
      local.get 2
      i32.store offset=12
      local.get 4
      local.get 3
      i32.store offset=8
      local.get 4
      local.get 5
      i32.store offset=4
      local.get 4
      local.get 1
      i32.store
      local.get 4
      i32.const 0
      local.get 2
      i32.const 1
      i32.and
      i32.sub
      local.get 3
      i32.and
      i32.store offset=16
      local.get 4
      local.get 0
      i32.load offset=56
      i32.store offset=20
      local.get 4
      local.get 0
      i32.load offset=60
      i32.store offset=24
    end)
  ;; Function 276
  ;; Public source: ft_mem_qrealloc | third_party/externals/freetype/src/base/ftbase.c | match: exact
  ;; Initial table slot: 1812
  (func $fn_276 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    local.get 1
    local.get 2
    i32.or
    local.get 3
    i32.or
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 5
      i32.const 6
      i32.store
      local.get 4
      return
    end
    block  ;; label = @1
      local.get 1
      i32.const 0
      local.get 3
      select
      i32.eqz
      if  ;; label = @2
        local.get 4
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        local.get 4
        local.get 0
        i32.load offset=8
        call_indirect (type 2)
        br 1 (;@1;)
      end
      i32.const 2147483647
      local.get 1
      i32.div_u
      local.get 3
      i32.lt_s
      if  ;; label = @2
        local.get 5
        i32.const 10
        i32.store
        local.get 4
        return
      end
      local.get 2
      i32.eqz
      if  ;; label = @2
        local.get 5
        i32.const 0
        i32.const 64
        local.get 0
        local.get 1
        local.get 3
        i32.mul
        local.get 0
        i32.load offset=4
        call_indirect (type 3)
        local.tee 0
        select
        i32.store
        local.get 0
        return
      end
      local.get 5
      i32.const 0
      i32.const 64
      local.get 0
      local.get 1
      local.get 2
      i32.mul
      local.get 1
      local.get 3
      i32.mul
      local.get 4
      local.get 0
      i32.load offset=12
      call_indirect (type 8)
      local.tee 0
      select
      i32.store
      local.get 0
      local.get 4
      local.get 0
      select
      return
    end
    local.get 5
    i32.const 0
    i32.store
    i32.const 0)
  ;; Function 277
  ;; Public source: sk_malloc_throw(unsigned long, unsigned long) | src/core/SkMalloc.cpp | match: exact
  ;; Initial table slot: 5113
  ;; Direct callers in the API: pencil_canvas_draw_simple_text
  (func $fn_277 (type 3) (param i32 i32) (result i32)
    (local i64)
    i32.const -1
    local.get 0
    i64.extend_i32_u
    local.get 1
    i64.extend_i32_u
    i64.mul
    local.tee 2
    i32.wrap_i64
    local.get 2
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    select
    i32.const 2
    call $fn_313)
  ;; Function 278
  ;; Public source: icu::CharString::append(char const*, int, UErrorCode&) | third_party/externals/icu/source/common/charstr.cpp | match: close
  (func $fn_278 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 3
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 2
        i32.const -1
        i32.ge_s
        if  ;; label = @3
          local.get 1
          br_if 1 (;@2;)
          local.get 2
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 3
        i32.const 1
        i32.store
        br 1 (;@1;)
      end
      local.get 2
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 1
        call $fn_218
        local.set 2
      end
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 6
      local.get 0
      i32.load offset=52
      local.tee 4
      i32.add
      local.tee 7
      local.get 1
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.load offset=4
        local.get 4
        i32.sub
        local.get 2
        i32.le_s
        if  ;; label = @3
          local.get 3
          i32.const 5
          i32.store
          br 2 (;@1;)
        end
        local.get 0
        local.get 2
        local.get 4
        i32.add
        local.tee 1
        i32.store offset=52
        local.get 1
        local.get 6
        i32.add
        i32.const 0
        i32.store8
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 1
        local.get 6
        i32.lt_u
        br_if 0 (;@2;)
        local.get 1
        local.get 7
        i32.ge_u
        br_if 0 (;@2;)
        local.get 2
        local.get 0
        i32.load offset=4
        local.get 4
        i32.sub
        i32.lt_s
        br_if 0 (;@2;)
        local.get 5
        i32.const 8
        i32.add
        local.tee 4
        i32.const 0
        i32.store offset=52
        local.get 4
        i32.const 40
        i32.store offset=4
        local.get 4
        i32.const 0
        i32.store16 offset=8
        local.get 4
        local.get 4
        i32.const 9
        i32.add
        i32.store
        local.get 4
        local.get 1
        local.get 2
        local.get 3
        call $fn_278
        drop
        local.get 0
        local.get 4
        i32.load
        local.get 4
        i32.load offset=52
        local.get 3
        call $fn_278
        local.set 0
        local.get 4
        i32.load8_u offset=8
        i32.eqz
        br_if 1 (;@1;)
        local.get 4
        i32.load
        call $fn_214
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      local.get 4
      i32.add
      i32.const 1
      i32.add
      i32.const 0
      local.get 3
      call $fn_1719
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      if  ;; label = @2
        local.get 0
        i32.load
        local.get 0
        i32.load offset=52
        i32.add
        local.get 1
        local.get 2
        memory.copy
      end
      local.get 0
      local.get 0
      i32.load offset=52
      local.get 2
      i32.add
      local.tee 1
      i32.store offset=52
      local.get 0
      i32.load
      local.get 1
      i32.add
      i32.const 0
      i32.store8
    end
    local.get 5
    i32.const -64
    i32.sub
    global.set 0
    local.get 0)
  ;; Function 279
  ;; Public source: SkSL::Parser::nextRawToken() | src/sksl/SkSLParser.cpp | match: close
  (func $fn_279 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.const -1
    i32.store offset=8
    local.get 0
    i64.const -4294967203
    i64.store align=4
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=88
        i32.const 93
        i32.ne
        if  ;; label = @3
          local.get 0
          local.get 1
          i64.load offset=88 align=4
          i64.store align=4
          local.get 0
          local.get 1
          i32.load offset=96
          i32.store offset=8
          local.get 1
          i32.const 93
          i32.store offset=88
          br 1 (;@2;)
        end
        i32.const 1
        local.set 3
        local.get 1
        i32.load offset=80
        local.tee 5
        local.set 6
        local.get 0
        local.tee 7
        block (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=76
            local.tee 9
            local.get 5
            i32.gt_s
            if  ;; label = @5
              local.get 1
              i32.load offset=72
              local.set 8
              i32.const 1
              local.set 0
              block  ;; label = @6
                loop  ;; label = @7
                  i32.const 18
                  local.get 6
                  local.get 8
                  i32.add
                  i32.load8_u
                  i32.const 9
                  i32.sub
                  local.tee 3
                  local.get 3
                  i32.const 255
                  i32.and
                  i32.const 117
                  i32.gt_u
                  select
                  i32.const 255
                  i32.and
                  i32.const 342928
                  i32.add
                  i32.load8_u
                  local.set 4
                  block (result i32)  ;; label = @8
                    local.get 0
                    local.tee 3
                    i32.const 1
                    i32.shl
                    i32.const 343056
                    i32.add
                    i32.load16_s
                    local.tee 0
                    i32.const 0
                    i32.lt_s
                    if  ;; label = @9
                      local.get 0
                      i32.const -1
                      i32.xor
                      i32.const 150
                      i32.mul
                      i32.const 344256
                      i32.add
                      local.get 4
                      i32.const 1
                      i32.shl
                      i32.add
                      i32.load16_u
                      br 1 (;@8;)
                    end
                    local.get 0
                    i32.const 24
                    i32.mul
                    i32.const 347568
                    i32.add
                    local.tee 0
                    i32.load
                    local.get 0
                    local.get 4
                    i32.const 2
                    i32.shr_u
                    i32.add
                    i32.load8_u offset=4
                    local.get 4
                    i32.const 1
                    i32.shl
                    i32.const 6
                    i32.and
                    i32.shr_u
                    i32.const 3
                    i32.and
                    i32.const 10
                    i32.mul
                    i32.shr_u
                    i32.const 1023
                    i32.and
                  end
                  local.tee 0
                  if  ;; label = @8
                    local.get 1
                    local.get 6
                    i32.const 1
                    i32.add
                    local.tee 6
                    i32.store offset=80
                    local.get 6
                    local.get 9
                    i32.eq
                    br_if 2 (;@6;)
                    br 1 (;@7;)
                  end
                end
                local.get 3
                i32.const 342320
                i32.add
                i32.load8_u
                local.set 3
                br 2 (;@4;)
              end
              local.get 9
              local.set 6
              local.get 0
              local.set 3
            end
            i32.const 0
            local.set 0
            i32.const 0
            local.get 5
            local.get 9
            i32.eq
            br_if 1 (;@3;)
            drop
            i32.const 0
            local.get 3
            i32.const 342320
            i32.add
            i32.load8_u
            local.tee 3
            i32.const 255
            i32.eq
            br_if 1 (;@3;)
            drop
          end
          local.get 3
          i32.const 255
          i32.and
          local.set 0
          local.get 6
          local.get 5
          i32.sub
        end
        i32.store offset=8
        local.get 7
        local.get 5
        i32.store offset=4
        local.get 7
        local.get 0
        i32.store
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 7
              i32.load
              local.tee 0
              i32.const 40
              i32.sub
              br_table 1 (;@4;) 0 (;@5;) 2 (;@3;)
            end
            local.get 1
            i32.load8_u offset=53
            local.tee 0
            i32.const 12
            i32.le_u
            i32.const 0
            i32.const 1
            local.get 0
            i32.shl
            i32.const 6368
            i32.and
            select
            br_if 0 (;@4;)
            local.get 7
            i32.const 42
            i32.store
            br 2 (;@2;)
          end
          local.get 7
          i32.load offset=8
          local.tee 5
          i32.const 2147483640
          i32.ge_u
          br_if 2 (;@1;)
          local.get 7
          i32.load offset=4
          local.set 4
          local.get 1
          i32.load offset=56
          local.tee 8
          i32.load8_s offset=11
          local.set 9
          local.get 8
          i32.load
          local.set 3
          block  ;; label = @4
            block  ;; label = @5
              local.get 5
              i32.const 11
              i32.ge_u
              if  ;; label = @6
                local.get 5
                i32.const 7
                i32.or
                local.tee 0
                i32.const 1
                i32.add
                call $allocate_or_abort_207
                local.set 6
                local.get 2
                local.get 0
                i32.const 2147483647
                i32.sub
                i32.store offset=36
                local.get 2
                local.get 6
                i32.store offset=28
                local.get 2
                local.get 5
                i32.store offset=32
                br 1 (;@5;)
              end
              local.get 2
              local.get 5
              i32.store8 offset=39
              local.get 2
              i32.const 28
              i32.add
              local.set 6
              local.get 5
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 6
            local.get 3
            local.get 8
            local.get 9
            i32.const 0
            i32.lt_s
            select
            local.get 4
            i32.add
            local.get 5
            memory.copy
          end
          local.get 5
          local.get 6
          i32.add
          i32.const 0
          i32.store8
          local.get 2
          local.get 2
          i32.const 28
          i32.add
          i32.const 113542
          i32.const 6
          call $fn_260
          local.tee 0
          i32.load offset=8
          i32.store offset=48
          local.get 2
          local.get 0
          i64.load align=4
          i64.store offset=40
          local.get 0
          i64.const 0
          i64.store align=4
          local.get 0
          i32.const 0
          i32.store offset=8
          local.get 2
          i32.const -64
          i32.sub
          local.get 2
          i32.const 40
          i32.add
          i32.const 64752
          i32.const 13
          call $fn_212
          local.tee 0
          i32.load offset=8
          i32.store
          local.get 2
          local.get 0
          i64.load align=4
          i64.store offset=56
          local.get 0
          i64.const 0
          i64.store align=4
          local.get 0
          i32.const 0
          i32.store offset=8
          local.get 2
          i32.load offset=60
          local.get 2
          i32.load8_s offset=67
          local.tee 0
          local.get 0
          i32.const 0
          i32.lt_s
          local.tee 0
          select
          local.set 3
          local.get 2
          i32.load offset=56
          local.get 2
          i32.const 56
          i32.add
          local.get 0
          select
          local.set 0
          local.get 1
          i32.load
          i32.load offset=20
          i32.load offset=8
          local.get 2
          local.get 3
          i32.store offset=72
          local.get 2
          local.get 0
          i32.store offset=68
          local.get 2
          local.get 4
          i32.const 0
          i32.lt_s
          if (result i32)  ;; label = @4
            i32.const 16777215
          else
            local.get 4
            i32.const 16777215
            i32.and
            i32.const 255
            local.get 5
            local.get 5
            i32.const 255
            i32.ge_u
            select
            i32.const 24
            i32.shl
            i32.or
          end
          local.tee 0
          i32.store offset=76
          local.get 2
          local.get 0
          i32.store offset=12
          local.get 2
          local.get 2
          i64.load offset=68 align=4
          i64.store
          local.get 2
          i32.const 12
          i32.add
          local.get 2
          call $fn_233
          local.get 2
          i32.load8_s offset=67
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 2
            i32.load offset=64
            drop
            local.get 2
            i32.load offset=56
            call $free
          end
          local.get 2
          i32.load8_s offset=51
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 2
            i32.load offset=48
            drop
            local.get 2
            i32.load offset=40
            call $free
          end
          local.get 2
          i32.load8_s offset=39
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 2
            i32.load offset=36
            drop
            local.get 2
            i32.load offset=28
            call $free
          end
          local.get 7
          i32.const 42
          i32.store
          br 1 (;@2;)
        end
        local.get 0
        i32.const 3
        i32.ne
        br_if 0 (;@2;)
        local.get 7
        i32.load offset=8
        local.tee 4
        i32.const 2147483640
        i32.ge_u
        br_if 1 (;@1;)
        local.get 7
        i32.load offset=4
        local.set 8
        local.get 1
        i32.load offset=56
        local.tee 6
        i32.load8_s offset=11
        local.set 7
        local.get 6
        i32.load
        local.set 9
        block  ;; label = @3
          block  ;; label = @4
            local.get 4
            i32.const 11
            i32.ge_u
            if  ;; label = @5
              local.get 4
              i32.const 7
              i32.or
              local.tee 3
              i32.const 1
              i32.add
              call $allocate_or_abort_207
              local.set 0
              local.get 2
              local.get 3
              i32.const 2147483647
              i32.sub
              i32.store offset=36
              local.get 2
              local.get 0
              i32.store offset=28
              local.get 2
              local.get 4
              i32.store offset=32
              br 1 (;@4;)
            end
            local.get 2
            local.get 4
            i32.store8 offset=39
            local.get 2
            i32.const 28
            i32.add
            local.set 0
            local.get 4
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          local.get 9
          local.get 6
          local.get 7
          i32.const 0
          i32.lt_s
          select
          local.get 8
          i32.add
          local.get 4
          memory.copy
        end
        local.get 0
        local.get 4
        i32.add
        i32.const 0
        i32.store8
        local.get 2
        local.get 2
        i32.const 28
        i32.add
        i32.const 113991
        i32.const 1
        call $fn_260
        local.tee 0
        i32.load offset=8
        i32.store offset=48
        local.get 2
        local.get 0
        i64.load align=4
        i64.store offset=40
        local.get 0
        i64.const 0
        i64.store align=4
        local.get 0
        i32.const 0
        i32.store offset=8
        local.get 2
        i32.const -64
        i32.sub
        local.get 2
        i32.const 40
        i32.add
        i32.const 42417
        i32.const 29
        call $fn_212
        local.tee 0
        i32.load offset=8
        i32.store
        local.get 2
        local.get 0
        i64.load align=4
        i64.store offset=56
        local.get 0
        i64.const 0
        i64.store align=4
        local.get 0
        i32.const 0
        i32.store offset=8
        local.get 2
        i32.load offset=60
        local.get 2
        i32.load8_s offset=67
        local.tee 0
        local.get 0
        i32.const 0
        i32.lt_s
        local.tee 0
        select
        local.set 3
        local.get 2
        i32.load offset=56
        local.get 2
        i32.const 56
        i32.add
        local.get 0
        select
        local.set 0
        local.get 1
        i32.load
        i32.load offset=20
        i32.load offset=8
        local.get 2
        local.get 3
        i32.store offset=72
        local.get 2
        local.get 0
        i32.store offset=68
        local.get 2
        local.get 8
        i32.const 0
        i32.lt_s
        if (result i32)  ;; label = @3
          i32.const 16777215
        else
          local.get 8
          i32.const 16777215
          i32.and
          i32.const 255
          local.get 4
          local.get 4
          i32.const 255
          i32.ge_u
          select
          i32.const 24
          i32.shl
          i32.or
        end
        local.tee 0
        i32.store offset=76
        local.get 2
        local.get 0
        i32.store offset=24
        local.get 2
        local.get 2
        i64.load offset=68 align=4
        i64.store offset=16
        local.get 2
        i32.const 24
        i32.add
        local.get 2
        i32.const 16
        i32.add
        call $fn_233
        local.get 2
        i32.load8_s offset=67
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 2
          i32.load offset=64
          drop
          local.get 2
          i32.load offset=56
          call $free
        end
        local.get 2
        i32.load8_s offset=51
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 2
          i32.load offset=48
          drop
          local.get 2
          i32.load offset=40
          call $free
        end
        local.get 2
        i32.load8_s offset=39
        i32.const 0
        i32.ge_s
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=36
        drop
        local.get 2
        i32.load offset=28
        call $free
      end
      local.get 2
      i32.const 80
      i32.add
      global.set 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 280
  ;; Public source: SkArenaAlloc::~SkArenaAlloc() | src/core/SkArenaAlloc.cpp | match: exact
  (func $fn_280 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.load
    local.tee 1
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        i32.const 1
        i32.sub
        i32.load8_u
        local.set 2
        local.get 1
        local.get 1
        i32.const 5
        i32.sub
        i32.load align=1
        call_indirect (type 1)
        local.tee 3
        local.get 2
        i32.sub
        local.set 1
        local.get 3
        br_if 0 (;@2;)
      end
    end
    local.get 0)
  ;; Function 281
  ;; Public source: skia_private::TArray<SkSize, true>::push_back(SkSize const&) | src/utils/SkMultiPictureDocument.cpp | match: exact
  ;; Direct callers in the API: pencil_path_builder_arc_to_tangent, pencil_path_builder_r_line_to, pencil_path_builder_r_move_to
  (func $fn_281 (type 2) (param i32 i32)
    (local i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 3
      local.get 0
      i32.load offset=8
      i32.const 1
      i32.shr_u
      i32.lt_s
      if  ;; label = @2
        local.get 0
        i32.load
        local.get 3
        i32.const 3
        i32.shl
        i32.add
        local.get 1
        i64.load align=4
        i64.store align=4
        br 1 (;@1;)
      end
      local.get 3
      i32.const 536870911
      i32.ge_u
      if  ;; label = @2
        call $fn_230
        local.get 0
        i32.load offset=4
        local.set 3
      end
      local.get 2
      i64.const 536870911
      i64.store offset=24
      local.get 2
      i32.const 8
      i32.store offset=16
      local.get 2
      i32.const 8
      i32.add
      local.get 2
      i32.const 16
      i32.add
      local.get 3
      i32.const 1
      i32.add
      f64.const 0x1.8p+0 (;=1.5;)
      call $fn_220
      local.get 2
      i32.load offset=8
      local.get 0
      i32.load offset=4
      i32.const 3
      i32.shl
      i32.add
      local.get 1
      i64.load align=4
      i64.store align=4
      local.get 2
      i64.load offset=8
      local.set 4
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        i32.const 3
        i32.shl
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.wrap_i64
        local.get 0
        i32.load
        local.get 1
        memory.copy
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
      local.get 4
      i64.store32
      local.get 0
      local.get 4
      i64.const 34
      i64.shr_u
      i32.wrap_i64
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
    local.get 2
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 282
  ;; Public source: WebPSafeMalloc | third_party/externals/libwebp/src/utils/utils.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  ;; Direct callers in the API: pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_282 (type 99) (param i64 i32) (result i32)
    (local i32 i64 i64)
    block  ;; label = @1
      local.get 0
      i64.const 0
      i64.ne
      if  ;; label = @2
        i64.const 2147418112
        local.get 0
        i64.div_u
        local.get 0
        local.get 1
        i64.extend_i32_u
        local.tee 4
        i64.mul
        i64.const 4294967295
        i64.gt_u
        br_if 1 (;@1;)
        local.get 4
        i64.lt_u
        br_if 1 (;@1;)
      end
      local.get 1
      local.get 0
      i32.wrap_i64
      i32.mul
      call $malloc
      local.set 2
    end
    local.get 2)
  ;; Function 283
  ;; Public source: icu::StringPiece::StringPiece(char const*) | third_party/externals/icu/source/common/stringpiece.cpp | match: exact
  (func $fn_283 (type 3) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    i32.store
    local.get 1
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=4
      local.get 0
      return
    end
    local.get 0
    local.get 1
    call $fn_218
    i32.store offset=4
    local.get 0)
  ;; Function 284
  ;; Public source: png_error | third_party/externals/libpng/pngerror.c | match: exact
  (func $fn_284 (type 2) (param i32 i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=168
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      local.get 2
      call_indirect (type 2)
    end
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 1
    i32.const 65549
    local.get 1
    select
    i32.store
    i32.const 908168
    i32.load
    local.tee 1
    i32.const 38079
    local.get 2
    call $via_image_encode_to_bytes_3660
    local.get 1
    call $fn_2713
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=156
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=160
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      local.get 1
      call_indirect (type 2)
    end
    call $fn_225
    unreachable)
  ;; Function 285
  ;; Public source: SkIntersections::insert(double, double, SkDPoint const&) | src/pathops/SkIntersections.cpp | match: exact
  (func $fn_285 (type 100) (param i32 f64 f64 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f64 f64)
    block  ;; label = @1
      local.get 0
      i32.load16_u offset=448
      i32.const 3
      i32.eq
      if  ;; label = @2
        i32.const -1
        local.set 4
        local.get 0
        f64.load offset=240
        local.get 1
        f64.sub
        local.get 0
        f64.load offset=248
        local.get 1
        f64.sub
        f64.mul
        f64.const 0x0p+0 (;=0;)
        f64.le
        br_if 1 (;@1;)
      end
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=454
        local.tee 7
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 7
          br 1 (;@2;)
        end
        local.get 0
        i32.const 240
        i32.add
        local.set 11
        local.get 0
        i32.const 344
        i32.add
        local.set 12
        block  ;; label = @3
          loop  ;; label = @4
            local.get 12
            local.get 6
            i32.const 3
            i32.shl
            local.tee 5
            i32.add
            local.tee 8
            f64.load
            local.set 14
            i32.const -1
            local.set 4
            local.get 5
            local.get 11
            i32.add
            local.tee 9
            f64.load
            local.tee 15
            local.get 1
            f64.eq
            local.get 2
            local.get 14
            f64.eq
            i32.and
            br_if 3 (;@1;)
            block  ;; label = @5
              local.get 15
              local.get 1
              f64.sub
              f64.abs
              f64.const 0x1p-15 (;=3.05176e-05;)
              f64.lt
              i32.eqz
              br_if 0 (;@5;)
              local.get 14
              local.get 2
              f64.sub
              f64.abs
              f64.const 0x1p-15 (;=3.05176e-05;)
              f64.lt
              i32.eqz
              br_if 0 (;@5;)
              block  ;; label = @6
                local.get 15
                f64.abs
                f64.const 0x1p-50 (;=8.88178e-16;)
                f64.lt
                i32.eqz
                local.get 1
                f64.abs
                f64.const 0x1p-50 (;=8.88178e-16;)
                f64.lt
                i32.and
                br_if 0 (;@6;)
                local.get 1
                f64.const -0x1p+0 (;=-1;)
                f64.add
                f64.abs
                f64.const 0x1p-50 (;=8.88178e-16;)
                f64.lt
                if  ;; label = @7
                  local.get 15
                  f64.const -0x1p+0 (;=-1;)
                  f64.add
                  f64.abs
                  f64.const 0x1p-50 (;=8.88178e-16;)
                  f64.lt
                  i32.eqz
                  br_if 1 (;@6;)
                end
                local.get 14
                f64.abs
                f64.const 0x1p-50 (;=8.88178e-16;)
                f64.lt
                i32.eqz
                local.get 2
                f64.abs
                f64.const 0x1p-50 (;=8.88178e-16;)
                f64.lt
                i32.and
                br_if 0 (;@6;)
                local.get 2
                f64.const -0x1p+0 (;=-1;)
                f64.add
                f64.abs
                f64.const 0x1p-50 (;=8.88178e-16;)
                f64.lt
                i32.eqz
                br_if 5 (;@1;)
                local.get 14
                f64.const -0x1p+0 (;=-1;)
                f64.add
                f64.abs
                f64.const 0x1p-50 (;=8.88178e-16;)
                f64.lt
                br_if 5 (;@1;)
              end
              local.get 6
              i32.const 1
              i32.add
              local.set 13
              local.get 7
              local.get 6
              i32.const -1
              i32.xor
              i32.add
              local.tee 5
              i32.const 4
              i32.shl
              local.tee 4
              if  ;; label = @6
                local.get 0
                local.get 6
                i32.const 4
                i32.shl
                i32.add
                local.get 0
                local.get 13
                i32.const 4
                i32.shl
                i32.add
                local.get 4
                memory.copy
              end
              local.get 13
              i32.const 3
              i32.shl
              local.set 7
              local.get 5
              i32.const 3
              i32.shl
              local.tee 5
              i32.eqz
              local.tee 4
              i32.eqz
              if  ;; label = @6
                local.get 9
                local.get 7
                local.get 11
                i32.add
                local.get 5
                memory.copy
              end
              local.get 4
              i32.eqz
              if  ;; label = @6
                local.get 8
                local.get 7
                local.get 12
                i32.add
                local.get 5
                memory.copy
              end
              local.get 0
              local.get 0
              i32.load8_u offset=454
              i32.const 1
              i32.sub
              local.tee 4
              i32.store8 offset=454
              local.get 0
              local.get 0
              i32.load16_u offset=448
              local.tee 5
              i32.const -1
              local.get 6
              i32.shl
              local.tee 7
              local.get 5
              i32.const 1
              i32.shr_u
              i32.and
              i32.sub
              i32.store16 offset=448
              local.get 0
              local.get 0
              i32.load16_u offset=450
              local.tee 5
              local.get 5
              i32.const 1
              i32.shr_u
              local.get 7
              i32.and
              i32.sub
              i32.store16 offset=450
              local.get 4
              i32.const 255
              i32.and
              local.set 7
              br 2 (;@3;)
            end
            local.get 6
            i32.const 1
            i32.add
            local.tee 6
            local.get 7
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 7
          local.set 4
        end
        i32.const 0
        local.set 5
        local.get 4
        i32.const 255
        i32.and
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 6
          br 1 (;@2;)
        end
        local.get 0
        i32.const 240
        i32.add
        local.set 5
        i32.const 0
        local.set 6
        loop  ;; label = @3
          local.get 1
          local.get 5
          local.get 6
          i32.const 3
          i32.shl
          i32.add
          f64.load
          f64.lt
          if  ;; label = @4
            local.get 4
            local.set 5
            br 2 (;@2;)
          end
          local.get 6
          i32.const 1
          i32.add
          local.tee 6
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 4
        local.set 5
        local.get 7
        local.set 6
      end
      i32.const 0
      local.set 4
      local.get 0
      i32.load8_u offset=455
      local.get 5
      i32.const 255
      i32.and
      i32.gt_u
      if  ;; label = @2
        local.get 7
        local.get 6
        i32.sub
        local.tee 7
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 6
          i32.const 1
          i32.add
          local.set 5
          local.get 7
          i32.const 4
          i32.shl
          local.tee 4
          if  ;; label = @4
            local.get 0
            local.get 5
            i32.const 4
            i32.shl
            i32.add
            local.get 0
            local.get 6
            i32.const 4
            i32.shl
            i32.add
            local.get 4
            memory.copy
          end
          local.get 6
          i32.const 3
          i32.shl
          local.set 8
          local.get 5
          i32.const 3
          i32.shl
          local.set 9
          local.get 7
          i32.const 3
          i32.shl
          local.tee 7
          i32.eqz
          local.tee 5
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.const 240
            i32.add
            local.tee 4
            local.get 9
            i32.add
            local.get 4
            local.get 8
            i32.add
            local.get 7
            memory.copy
          end
          local.get 5
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.const 344
            i32.add
            local.tee 4
            local.get 9
            i32.add
            local.get 4
            local.get 8
            i32.add
            local.get 7
            memory.copy
          end
          local.get 0
          local.get 0
          i32.load16_u offset=448
          local.tee 5
          i32.const -1
          local.get 6
          i32.shl
          local.tee 4
          i32.and
          local.get 5
          i32.add
          i32.store16 offset=448
          local.get 0
          local.get 4
          local.get 0
          i32.load16_u offset=450
          local.tee 4
          i32.and
          local.get 4
          i32.add
          i32.store16 offset=450
        end
        local.get 0
        local.get 6
        i32.const 4
        i32.shl
        i32.add
        local.get 3
        v128.load align=8
        v128.store align=8
        i32.const -1
        local.set 4
        local.get 1
        f64.const 0x0p+0 (;=0;)
        f64.lt
        br_if 1 (;@1;)
        local.get 1
        f64.const 0x1p+0 (;=1;)
        f64.gt
        br_if 1 (;@1;)
        local.get 2
        f64.const 0x0p+0 (;=0;)
        f64.lt
        br_if 1 (;@1;)
        local.get 2
        f64.const 0x1p+0 (;=1;)
        f64.gt
        br_if 1 (;@1;)
        local.get 0
        local.get 6
        i32.const 3
        i32.shl
        i32.add
        local.tee 3
        local.get 2
        f64.store offset=344
        local.get 3
        local.get 1
        f64.store offset=240
        local.get 0
        i32.load8_u offset=454
        i32.const 1
        i32.add
        local.set 10
        local.get 6
        local.set 4
      end
      local.get 0
      local.get 10
      i32.store8 offset=454
    end
    local.get 4)
  ;; Function 286
  ;; Direct callers in the API: pencil_canvas_draw_patch, pencil_paint_copy, pencil_paragraph_builder_push_paint_style, pencil_text_style_set_background_color4f, pencil_text_style_set_foreground_color4f
  (func $fn_286 (type 3) (param i32 i32) (result i32)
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
    local.get 1
    i32.load offset=4
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 0
    local.get 2
    i32.store offset=4
    local.get 1
    i32.load offset=8
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 0
    local.get 2
    i32.store offset=8
    local.get 1
    i32.load offset=12
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 0
    local.get 2
    i32.store offset=12
    local.get 1
    i32.load offset=16
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 0
    local.get 2
    i32.store offset=16
    local.get 1
    i32.load offset=20
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 0
    local.get 2
    i32.store offset=20
    local.get 0
    local.get 1
    i64.load offset=24 align=4
    i64.store offset=24 align=4
    local.get 0
    local.get 1
    v128.load offset=32 align=4
    v128.store offset=32 align=4
    local.get 0
    local.get 1
    i32.load offset=48
    i32.store offset=48
    local.get 0)
  ;; Function 287
  ;; Public source: SkCachedData::internalUnref(bool) const | src/core/SkCachedData.cpp | match: likely
  ;; Direct call path from pencil_image_make_copy_with_default_mipmaps
  ;; Direct callers in the API: pencil_image_make_copy_with_default_mipmaps
  (func $via_image_make_copy_with_default_mipmaps_287 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 0
    i32.const 4
    i32.add
    local.set 3
    local.get 0
    i32.const 1
    i32.atomic.rmw.sub offset=4
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 3
      call $fn_253
    end
    local.get 0
    local.get 0
    i32.load offset=32
    i32.const 1
    i32.sub
    local.tee 2
    i32.store offset=32
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            br_table 0 (;@4;) 1 (;@3;) 3 (;@1;)
          end
          local.get 0
          i32.load8_u offset=37
          i32.const 1
          i32.ne
          br_if 2 (;@1;)
          local.get 0
          i32.const 0
          i32.store8 offset=37
          local.get 0
          i32.load offset=24
          local.tee 2
          i32.eqz
          br_if 2 (;@1;)
          local.get 0
          local.get 2
          i32.const 0
          local.get 0
          i32.load
          i32.load offset=8
          call_indirect (type 4)
          local.get 0
          i32.const 0
          i32.store offset=24
          local.get 0
          i32.load8_u offset=20
          i32.eqz
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 1
        br_if 1 (;@1;)
        local.get 0
        i32.load8_u offset=36
        i32.const 1
        i32.and
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.const 0
        i32.store8 offset=37
        local.get 0
        i32.load offset=24
        local.tee 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        local.get 2
        i32.const 0
        local.get 0
        i32.load
        i32.load offset=8
        call_indirect (type 4)
        local.get 0
        i32.const 0
        i32.store offset=24
        local.get 0
        i32.load8_u offset=20
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=16
      local.tee 2
      local.get 2
      i32.load
      i32.load offset=16
      call_indirect (type 0)
    end
    local.get 1
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store8 offset=36
    end
    local.get 0
    i32.load offset=32
    local.get 0
    i32.const 1
    i32.atomic.rmw.add offset=4
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 3
      i32.const 1
      call $fn_255
    end
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end)
  ;; Function 288
  ;; Public source: hb_face_reference_table | third_party/externals/harfbuzz/src/hb-face.cc | match: exact
  (func $fn_288 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=24
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 1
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
    local.get 0)
  ;; Function 289
  ;; Public source: emscripten_builtin_calloc | match: exact
  (func $fn_289 (type 3) (param i32 i32) (result i32)
    (local i32 i64)
    block  ;; label = @1
      block (result i32)  ;; label = @2
        i32.const 0
        local.get 0
        i32.eqz
        br_if 0 (;@2;)
        drop
        local.get 0
        i64.extend_i32_u
        local.get 1
        i64.extend_i32_u
        i64.mul
        local.tee 3
        i32.wrap_i64
        local.tee 2
        local.get 0
        local.get 1
        i32.or
        i32.const 65536
        i32.lt_u
        br_if 0 (;@2;)
        drop
        i32.const -1
        local.get 2
        local.get 3
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        select
      end
      local.tee 2
      call $malloc
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 4
      i32.sub
      i32.load8_u
      i32.const 3
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      local.get 2
      call $fn_1404
    end
    local.get 0)
  ;; Function 290
  ;; Public source: hb_buffer_t::enlarge(unsigned int) | third_party/externals/harfbuzz/src/hb-buffer.cc | match: exact
  (func $fn_290 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i64)
    local.get 0
    i32.load offset=180
    local.get 1
    i32.lt_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store8 offset=64
      i32.const 0
      return
    end
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=64
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.set 4
      local.get 0
      i32.load offset=88
      local.set 5
      local.get 0
      i32.load offset=80
      local.set 2
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.const 214748364
              i32.gt_u
              br_if 0 (;@5;)
              local.get 1
              local.get 2
              i32.ge_u
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 1
                  local.get 2
                  local.get 2
                  i32.const 1
                  i32.shr_u
                  i32.add
                  i32.const 32
                  i32.add
                  local.tee 2
                  i32.ge_u
                  br_if 0 (;@7;)
                end
              end
              local.get 2
              i64.extend_i32_u
              i64.const 20
              i64.mul
              local.tee 7
              i64.const 32
              i64.shr_u
              i32.wrap_i64
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=92
              local.get 7
              i32.wrap_i64
              local.tee 3
              call $fn_229
              local.set 1
              local.get 0
              i32.load offset=84
              local.get 3
              call $fn_229
              local.set 3
              local.get 1
              i32.eqz
              br_if 1 (;@4;)
              local.get 3
              i32.eqz
              br_if 1 (;@4;)
              local.get 0
              local.get 1
              i32.store offset=92
              br 2 (;@3;)
            end
            local.get 0
            i32.const 0
            i32.store8 offset=64
            br 2 (;@2;)
          end
          local.get 0
          i32.const 0
          i32.store8 offset=64
          local.get 1
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.store offset=92
          end
          local.get 3
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 0
        local.get 3
        i32.store offset=84
      end
      local.get 0
      local.get 0
      i32.const 84
      i32.const 92
      local.get 4
      local.get 5
      i32.eq
      select
      i32.add
      i32.load
      i32.store offset=88
      local.get 0
      i32.load8_u offset=64
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      i32.store offset=80
      i32.const 1
      local.set 6
    end
    local.get 6)
  ;; Function 291
  ;; Public source: SkString::appendf(char const*, ...) | src/core/SkString.cpp | match: exact
  (func $fn_291 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 2
    i32.store offset=12
    local.get 0
    local.get 1
    local.get 2
    call $fn_5338
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 292
  (func $fn_292 (type 31) (param i32 f32 f32)
    local.get 0
    i32.const 1065353216
    i32.store offset=32
    local.get 0
    i64.const 0
    i64.store offset=24 align=4
    local.get 0
    local.get 2
    f32.store offset=20
    local.get 0
    i64.const 4575657221408423936
    i64.store offset=12 align=4
    local.get 0
    local.get 1
    f32.store offset=8
    local.get 0
    i64.const 1065353216
    i64.store align=4
    local.get 0
    i32.const 17
    i32.const 17
    i32.const 16
    local.get 2
    f32.const 0x0p+0 (;=0;)
    f32.ne
    select
    local.get 1
    f32.const 0x0p+0 (;=0;)
    f32.ne
    select
    i32.store offset=36)
  ;; Function 293
  ;; Public source: SkReadBuffer::readScalar() | src/core/SkReadBuffer.cpp | match: exact
  (func $fn_293 (type 24) (param i32) (result f32)
    (local i32 i32 i32 i32 f32)
    local.get 0
    i32.load8_u offset=97
    local.set 2
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 1
      i32.const 3
      i32.and
      i32.eqz
      local.get 0
      i32.load offset=4
      local.tee 3
      local.get 1
      i32.sub
      i32.const 3
      i32.gt_u
      i32.and
      local.tee 4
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
      f32.const 0x0p+0 (;=0;)
      return
    end
    block  ;; label = @1
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      local.get 1
      f32.load
      local.set 5
      local.get 0
      local.get 1
      i32.const 4
      i32.add
      i32.store
    end
    local.get 5)
  ;; Function 294
  ;; Public source: png_free | third_party/externals/libpng/pngmem.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  ;; Initial table slot: 1736
  (func $via_image_encode_to_bytes_294 (type 2) (param i32 i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=752
      local.tee 2
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        call_indirect (type 2)
        return
      end
      local.get 1
      call $free
    end)
  ;; Function 295
  ;; Public source: FT_DivFix | third_party/externals/freetype/src/base/ftbase.c | match: exact
  (func $fn_295 (type 3) (param i32 i32) (result i32)
    (local i64 i64 i32)
    i64.const 0
    local.get 1
    i64.extend_i32_s
    local.tee 2
    i64.sub
    local.get 2
    local.get 1
    i32.const 0
    i32.lt_s
    local.tee 4
    select
    local.tee 2
    i64.eqz
    if (result i32)  ;; label = @1
      i32.const 2147483647
    else
      i64.const 0
      local.get 0
      i64.extend_i32_s
      local.tee 3
      i64.sub
      local.get 3
      local.get 0
      i32.const 0
      i32.lt_s
      select
      i64.const 16
      i64.shl
      local.get 2
      i64.const 1
      i64.shr_u
      i64.add
      local.get 2
      i64.div_u
      i32.wrap_i64
    end
    i32.const 0
    local.get 0
    i32.const 31
    i32.shr_s
    i32.const 1
    i32.or
    local.tee 0
    i32.sub
    local.get 0
    local.get 4
    select
    i32.mul)
  ;; Function 296
  ;; Public source: std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>::~basic_string() | match: likely
  (func $fn_296 (type 1) (param i32) (result i32)
    local.get 0
    i32.load8_s offset=11
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 0
      i32.load offset=8
      drop
      local.get 0
      i32.load
      call $free
    end
    local.get 0)
  ;; Function 297
  ;; Public source: utext_setNativeIndex | third_party/externals/icu/source/common/utext.cpp | match: close
  (func $fn_297 (type 41) (param i32 i64)
    (local i32 i64)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i64.load offset=32
        local.tee 3
        local.get 1
        i64.le_s
        if  ;; label = @3
          local.get 1
          local.get 0
          i64.load offset=16
          i64.lt_s
          br_if 1 (;@2;)
        end
        local.get 0
        local.get 1
        i32.const 1
        local.get 0
        i32.load offset=52
        i32.load offset=24
        call_indirect (type 35)
        drop
        local.get 0
        i32.load offset=40
        local.set 2
        br 1 (;@1;)
      end
      local.get 1
      local.get 3
      i64.sub
      i32.wrap_i64
      local.tee 2
      local.get 0
      i32.load offset=28
      i32.gt_s
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 0
        i32.load offset=52
        i32.load offset=44
        call_indirect (type 72)
        local.set 2
      end
      local.get 0
      local.get 2
      i32.store offset=40
    end
    block  ;; label = @1
      local.get 2
      local.get 0
      i32.load offset=44
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=48
      local.get 2
      i32.const 1
      i32.shl
      i32.add
      i32.load16_u
      i32.const 64512
      i32.and
      i32.const 56320
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 0
        i64.load offset=32
        i32.const 0
        local.get 0
        i32.load offset=52
        i32.load offset=24
        call_indirect (type 35)
        drop
      end
      local.get 0
      i32.load offset=40
      local.tee 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=48
      local.get 2
      i32.const 1
      i32.shl
      i32.add
      i32.const 2
      i32.sub
      i32.load16_u
      i32.const 64512
      i32.and
      i32.const 55296
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      i32.const 1
      i32.sub
      i32.store offset=40
    end)
  ;; Function 298
  ;; Public source: main | match: exact
  ;; Initial table slot: 55, 870, 877, 920, 938, 1178, 1270, 1281, 1910, 2103, 2139, 2141, 2142, 2148, 2150, 2152, 2155, 2390, 2446, 2476, 2490, 2518, 2521, 2528, 2636, 2639, 2654, 2677, 2728, 2958, 3016, 3017, 3146, 3147, 3359, 3373, 3429, 3451, 3577, 3616, 3730, 4010, 4234, 4677, 4680, 4683, 4686, 4689, 4692, 4695, 4698, 4701, 4704, 4720, 4723, 4726, 4729, 4732, 4735, 4738, 4741, 4837, 5425, 5429, 5441, 5444, 5791, 5814, 5846, 6829, 6834, 6952, 7040, 7041, 7042, 7180, 7960, 8158, 8309, 8340, 8457, 8477, 8517, 8824, 9002
  (func $fn_298 (type 3) (param i32 i32) (result i32)
    i32.const 0)
  ;; Function 299
  ;; Public source: arith_decode | third_party/externals/libjpeg-turbo/src/jdarith.c | match: close
  (func $fn_299 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=444
      local.tee 4
      i32.load offset=24
      local.tee 2
      i32.const 32768
      i32.ge_s
      if  ;; label = @2
        local.get 4
        i32.load offset=28
        local.set 3
        br 1 (;@1;)
      end
      local.get 4
      i32.load offset=28
      local.set 3
      loop  ;; label = @2
        local.get 4
        local.get 3
        i32.const 1
        i32.sub
        local.tee 2
        i32.store offset=28
        block  ;; label = @3
          local.get 3
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            local.get 2
            local.set 3
            br 1 (;@3;)
          end
          i32.const 0
          local.set 5
          local.get 0
          i32.load offset=416
          i32.eqz
          if  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=24
              local.tee 2
              i32.load offset=4
              br_if 0 (;@5;)
              local.get 0
              local.get 2
              i32.load offset=12
              call_indirect (type 1)
              br_if 0 (;@5;)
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
            local.get 2
            i32.load offset=4
            i32.const 1
            i32.sub
            i32.store offset=4
            local.get 2
            local.get 2
            i32.load
            local.tee 2
            i32.const 1
            i32.add
            i32.store
            block  ;; label = @5
              local.get 2
              i32.load8_u
              local.tee 5
              i32.const 255
              i32.ne
              br_if 0 (;@5;)
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.load offset=24
                  local.tee 2
                  i32.load offset=4
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 2
                  i32.load offset=12
                  call_indirect (type 1)
                  br_if 0 (;@7;)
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
                local.get 2
                i32.load offset=4
                i32.const 1
                i32.sub
                i32.store offset=4
                local.get 2
                local.get 2
                i32.load
                local.tee 2
                i32.const 1
                i32.add
                i32.store
                i32.const 255
                local.set 5
                local.get 2
                i32.load8_u
                local.tee 2
                i32.const 255
                i32.eq
                br_if 0 (;@6;)
              end
              local.get 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              local.get 2
              i32.store offset=416
              i32.const 0
              local.set 5
            end
            local.get 4
            i32.load offset=28
            local.set 2
          end
          local.get 4
          local.get 2
          i32.const 8
          i32.add
          local.tee 3
          i32.store offset=28
          local.get 4
          local.get 4
          i32.load offset=20
          i32.const 8
          i32.shl
          local.get 5
          i32.or
          i32.store offset=20
          local.get 2
          i32.const -9
          i32.gt_s
          br_if 0 (;@3;)
          local.get 4
          local.get 2
          i32.const 9
          i32.add
          local.tee 3
          i32.store offset=28
          local.get 3
          br_if 0 (;@3;)
          local.get 4
          i32.const 32768
          i32.store offset=24
          i32.const 0
          local.set 3
        end
        local.get 4
        local.get 4
        i32.load offset=24
        i32.const 1
        i32.shl
        local.tee 2
        i32.store offset=24
        local.get 2
        i32.const 32768
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 4
    local.get 2
    local.get 1
    i32.load8_u
    local.tee 0
    i32.const 127
    i32.and
    i32.const 2
    i32.shl
    i32.const 813648
    i32.add
    i32.load
    local.tee 5
    i32.const 16
    i32.shr_s
    local.tee 6
    i32.sub
    local.tee 2
    i32.store offset=24
    local.get 5
    i32.const 8
    i32.shr_u
    local.set 7
    block  ;; label = @1
      local.get 4
      i32.load offset=20
      local.tee 8
      local.get 2
      local.get 3
      i32.shl
      local.tee 3
      i32.ge_s
      if  ;; label = @2
        local.get 4
        local.get 6
        i32.store offset=24
        local.get 4
        local.get 8
        local.get 3
        i32.sub
        i32.store offset=20
        local.get 0
        i32.const 128
        i32.and
        local.set 3
        local.get 2
        local.get 6
        i32.lt_s
        if  ;; label = @3
          local.get 1
          local.get 3
          local.get 7
          i32.xor
          i32.store8
          br 2 (;@1;)
        end
        local.get 1
        local.get 3
        local.get 5
        i32.xor
        i32.store8
        local.get 0
        i32.const 128
        i32.xor
        local.set 0
        br 1 (;@1;)
      end
      local.get 2
      i32.const 32767
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.const 128
      i32.and
      local.set 3
      local.get 2
      local.get 6
      i32.lt_s
      if  ;; label = @2
        local.get 1
        local.get 3
        local.get 5
        i32.xor
        i32.store8
        local.get 0
        i32.const 128
        i32.xor
        local.set 0
        br 1 (;@1;)
      end
      local.get 1
      local.get 3
      local.get 7
      i32.xor
      i32.store8
    end
    local.get 0
    i32.const 7
    i32.shr_u)

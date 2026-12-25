  ;; Function 8300
  ;; Public source: hb_font_get_font_h_extents_default(hb_font_t*, void*, hb_font_extents_t*, void*) | third_party/externals/harfbuzz/src/hb-font.cc | match: exact
  ;; Initial table slot: 4576
  (func $fn_8300 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i64 i64 i32)
    local.get 0
    i32.load offset=20
    local.set 1
    local.get 2
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=32 align=1
    local.get 2
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=1
    local.get 2
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=1
    local.get 1
    i32.load offset=128
    local.tee 3
    i32.load offset=20
    local.set 6
    local.get 1
    local.get 1
    i32.load offset=132
    local.get 2
    local.get 3
    i32.load offset=12
    local.tee 3
    if (result i32)  ;; label = @1
      local.get 3
      i32.load
    else
      i32.const 0
    end
    local.get 6
    call_indirect (type 8)
    local.tee 1
    if  ;; label = @1
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=20
          local.tee 3
          if  ;; label = @4
            local.get 3
            i32.load offset=32
            local.tee 3
            local.get 0
            i32.load offset=32
            local.tee 0
            i32.ne
            br_if 1 (;@3;)
            local.get 2
            i32.const 8
            i32.add
            local.set 0
            local.get 2
            i32.load offset=8
            br 2 (;@2;)
          end
          local.get 2
          i32.const 8
          i32.add
          local.set 0
          local.get 2
          i32.load offset=8
          br 1 (;@2;)
        end
        local.get 2
        local.get 0
        i64.extend_i32_s
        local.tee 4
        local.get 2
        i64.load32_s
        i64.mul
        local.get 3
        i64.extend_i32_s
        local.tee 5
        i64.div_s
        i64.store32
        local.get 2
        local.get 4
        local.get 2
        i64.load32_s offset=4
        i64.mul
        local.get 5
        i64.div_s
        i64.store32 offset=4
        local.get 2
        i32.const 8
        i32.add
        local.set 0
        local.get 4
        local.get 2
        i64.load32_s offset=8
        i64.mul
        local.get 5
        i64.div_s
        i32.wrap_i64
      end
      local.set 2
      local.get 0
      local.get 2
      i32.store
    end
    local.get 1
    i32.const 0
    i32.ne)
  ;; Function 8301
  ;; Public source: portable::gather_a8(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 222
  (func $fn_8301 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 0
    i32.load offset=4
    local.tee 1
    i32.load
    local.tee 2
    local.get 1
    v128.load32_splat offset=4
    local.get 1
    v128.load32_splat offset=12
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    i32x4.add
    local.get 5
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    local.get 5
    local.get 5
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    f32x4.lt
    v128.bitselect
    f32x4.pmin
    local.get 1
    i32.load8_u offset=80
    i32x4.splat
    local.tee 5
    i32x4.sub
    i32x4.trunc_sat_f32x4_s
    i32x4.mul
    local.get 1
    v128.load32_splat offset=8
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    i32x4.add
    local.get 5
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    local.get 4
    local.get 4
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    f32x4.lt
    v128.bitselect
    f32x4.pmin
    local.get 5
    i32x4.sub
    i32x4.trunc_sat_f32x4_s
    i32x4.add
    local.tee 4
    i32x4.extract_lane 3
    i32.add
    local.get 2
    local.get 4
    i32x4.extract_lane 2
    i32.add
    local.get 2
    local.get 4
    i32x4.extract_lane 1
    i32.add
    local.get 2
    local.get 4
    i32x4.extract_lane 0
    i32.add
    v128.load8_splat
    v128.load8_lane 1
    v128.load8_lane 2
    v128.load8_lane 3
    i16x8.extend_low_i8x16_u
    i32x4.extend_low_i16x8_u
    f32x4.convert_i32x4_u
    v128.const i32x4 0x3b808081 0x3b808081 0x3b808081 0x3b808081
    f32x4.mul
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8302
  ;; Initial table slot: 4603
  (func $fn_8302 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    local.get 4
    if  ;; label = @1
      local.get 3
      i32.const 0
      i32.store8
    end
    i32.const 0)
  ;; Function 8303
  ;; Initial table slot: 4602
  (func $fn_8303 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    local.get 5
    i32.const 0
    i32.store
    local.get 4
    i32.const 0
    i32.store
    i32.const 0)
  ;; Function 8304
  ;; Initial table slot: 4601
  (func $fn_8304 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=1
    i32.const 0)
  ;; Function 8305
  ;; Public source: hb_font_get_glyph_v_origins_default(hb_font_t*, void*, unsigned int, unsigned int const*, unsigned int, int*, unsigned int, int*, unsigned int, void*) | third_party/externals/harfbuzz/src/hb-font.cc | match: exact
  ;; Initial table slot: 4584
  (func $fn_8305 (type 37) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=128
      i32.load offset=60
      i32.const 1825168
      i32.load
      i32.ne
      if  ;; label = @2
        local.get 2
        i32.eqz
        if  ;; label = @3
          i32.const 1
          return
        end
        i32.const 0
        local.set 9
        loop  ;; label = @3
          local.get 3
          i32.load
          local.set 10
          local.get 7
          i32.const 0
          i32.store
          local.get 5
          i32.const 0
          i32.store
          local.get 0
          i32.load offset=128
          local.tee 11
          i32.load offset=60
          local.set 12
          i32.const 0
          local.set 1
          local.get 0
          local.get 0
          i32.load offset=132
          local.get 10
          local.get 5
          local.get 7
          local.get 11
          i32.load offset=12
          local.tee 11
          if (result i32)  ;; label = @4
            local.get 11
            i32.load offset=40
          else
            i32.const 0
          end
          local.get 12
          call_indirect (type 12)
          drop
          local.get 7
          local.get 8
          i32.add
          local.set 7
          local.get 5
          local.get 6
          i32.add
          local.set 5
          local.get 3
          local.get 4
          i32.add
          local.set 3
          local.get 9
          i32.const 1
          i32.add
          local.tee 9
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=20
      local.tee 1
      i32.load offset=132
      local.set 10
      local.get 1
      i32.load offset=128
      local.tee 9
      i32.load offset=68
      local.set 11
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            local.get 10
            local.get 2
            local.get 3
            local.get 4
            local.get 5
            local.get 6
            local.get 7
            local.get 8
            local.get 9
            i32.load offset=12
            local.tee 9
            if (result i32)  ;; label = @5
              local.get 9
              i32.load offset=48
            else
              i32.const 0
            end
            local.get 11
            call_indirect (type 37)
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load8_u offset=36
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.eqz
            br_if 1 (;@3;)
            local.get 1
            i32.load8_u offset=48
            i32.const 1
            i32.and
            br_if 1 (;@3;)
            i32.const 0
            local.get 1
            i32.load offset=56
            local.tee 3
            i32.sub
            local.get 3
            local.get 1
            i32.load offset=32
            i32.const 0
            i32.lt_s
            select
            local.set 4
            i32.const 0
            local.get 1
            i32.load offset=52
            local.tee 3
            i32.sub
            local.get 3
            local.get 1
            i32.load offset=28
            i32.const 0
            i32.lt_s
            select
            local.set 9
            local.get 5
            local.set 3
            local.get 7
            local.set 1
            local.get 2
            i32.const 1
            i32.ne
            if  ;; label = @5
              local.get 2
              i32.const -2
              i32.and
              local.set 11
              i32.const 0
              local.set 10
              loop  ;; label = @6
                local.get 3
                local.get 3
                i32.load
                local.get 9
                i32.add
                i32.store
                local.get 1
                local.get 1
                i32.load
                local.get 4
                i32.add
                i32.store
                local.get 3
                local.get 6
                i32.add
                local.tee 3
                local.get 3
                i32.load
                local.get 9
                i32.add
                i32.store
                local.get 1
                local.get 8
                i32.add
                local.tee 1
                local.get 1
                i32.load
                local.get 4
                i32.add
                i32.store
                local.get 1
                local.get 8
                i32.add
                local.set 1
                local.get 3
                local.get 6
                i32.add
                local.set 3
                local.get 10
                i32.const 2
                i32.add
                local.tee 10
                local.get 11
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 2
            i32.const 1
            i32.and
            i32.eqz
            br_if 2 (;@2;)
            local.get 3
            local.get 3
            i32.load
            local.get 9
            i32.add
            i32.store
            local.get 1
            local.get 1
            i32.load
            local.get 4
            i32.add
            i32.store
            br 2 (;@2;)
          end
          local.get 3
          br_if 0 (;@3;)
          i32.const 0
          return
        end
        local.get 2
        br_if 0 (;@2;)
        i32.const 1
        return
      end
      local.get 0
      i32.load offset=20
      local.tee 3
      i32.eqz
      if  ;; label = @2
        i32.const 1
        return
      end
      i32.const 0
      local.set 9
      loop  ;; label = @2
        local.get 5
        i32.load
        local.set 1
        local.get 5
        local.get 3
        i32.load offset=28
        local.tee 4
        local.get 0
        i32.load offset=28
        local.tee 10
        i32.ne
        if (result i32)  ;; label = @3
          local.get 10
          i64.extend_i32_s
          local.get 1
          i64.extend_i32_s
          i64.mul
          local.get 4
          i64.extend_i32_s
          i64.div_s
          i32.wrap_i64
        else
          local.get 1
        end
        i32.store
        local.get 7
        i32.load
        local.set 1
        local.get 7
        local.get 3
        i32.load offset=32
        local.tee 4
        local.get 0
        i32.load offset=32
        local.tee 10
        i32.ne
        if (result i32)  ;; label = @3
          local.get 10
          i64.extend_i32_s
          local.get 1
          i64.extend_i32_s
          i64.mul
          local.get 4
          i64.extend_i32_s
          i64.div_s
          i32.wrap_i64
        else
          local.get 1
        end
        i32.store
        local.get 7
        local.get 8
        i32.add
        local.set 7
        local.get 5
        local.get 6
        i32.add
        local.set 5
        local.get 9
        i32.const 1
        i32.add
        local.tee 9
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end
    i32.const 1)
  ;; Function 8306
  ;; Public source: hb_font_get_glyph_h_origins_default(hb_font_t*, void*, unsigned int, unsigned int const*, unsigned int, int*, unsigned int, int*, unsigned int, void*) | third_party/externals/harfbuzz/src/hb-font.cc | match: exact
  ;; Initial table slot: 4598
  (func $fn_8306 (type 37) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=128
      i32.load offset=56
      i32.const 1825164
      i32.load
      i32.ne
      if  ;; label = @2
        local.get 2
        i32.eqz
        if  ;; label = @3
          i32.const 1
          return
        end
        i32.const 0
        local.set 9
        loop  ;; label = @3
          local.get 3
          i32.load
          local.set 10
          local.get 7
          i32.const 0
          i32.store
          local.get 5
          i32.const 0
          i32.store
          local.get 0
          i32.load offset=128
          local.tee 11
          i32.load offset=56
          local.set 12
          i32.const 0
          local.set 1
          local.get 0
          local.get 0
          i32.load offset=132
          local.get 10
          local.get 5
          local.get 7
          local.get 11
          i32.load offset=12
          local.tee 11
          if (result i32)  ;; label = @4
            local.get 11
            i32.load offset=36
          else
            i32.const 0
          end
          local.get 12
          call_indirect (type 12)
          drop
          local.get 7
          local.get 8
          i32.add
          local.set 7
          local.get 5
          local.get 6
          i32.add
          local.set 5
          local.get 3
          local.get 4
          i32.add
          local.set 3
          i32.const 1
          local.set 1
          local.get 9
          i32.const 1
          i32.add
          local.tee 9
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=20
      local.tee 10
      i32.load offset=132
      local.set 11
      local.get 10
      i32.load offset=128
      local.tee 12
      i32.load offset=64
      local.set 13
      i32.const 0
      local.set 1
      i32.const 0
      local.set 9
      local.get 10
      local.get 11
      local.get 2
      local.get 3
      local.get 4
      local.get 5
      local.get 6
      local.get 7
      local.get 8
      local.get 12
      i32.load offset=12
      local.tee 12
      if (result i32)  ;; label = @2
        local.get 12
        i32.load offset=44
      else
        i32.const 0
      end
      local.get 13
      call_indirect (type 37)
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 10
          i32.load8_u offset=48
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          i32.const 0
          local.get 10
          i32.load offset=56
          local.tee 1
          i32.sub
          local.get 1
          local.get 10
          i32.load offset=32
          i32.const 0
          i32.lt_s
          select
          local.set 4
          i32.const 0
          local.get 10
          i32.load offset=52
          local.tee 1
          i32.sub
          local.get 1
          local.get 10
          i32.load offset=28
          i32.const 0
          i32.lt_s
          select
          local.set 9
          local.get 5
          local.set 3
          local.get 7
          local.set 1
          local.get 2
          i32.const 1
          i32.ne
          if  ;; label = @4
            local.get 2
            i32.const -2
            i32.and
            local.set 11
            i32.const 0
            local.set 10
            loop  ;; label = @5
              local.get 3
              local.get 3
              i32.load
              local.get 9
              i32.add
              i32.store
              local.get 1
              local.get 1
              i32.load
              local.get 4
              i32.add
              i32.store
              local.get 3
              local.get 6
              i32.add
              local.tee 3
              local.get 3
              i32.load
              local.get 9
              i32.add
              i32.store
              local.get 1
              local.get 8
              i32.add
              local.tee 1
              local.get 1
              i32.load
              local.get 4
              i32.add
              i32.store
              local.get 1
              local.get 8
              i32.add
              local.set 1
              local.get 3
              local.get 6
              i32.add
              local.set 3
              local.get 10
              i32.const 2
              i32.add
              local.tee 10
              local.get 11
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 2
          i32.const 1
          i32.and
          i32.eqz
          br_if 1 (;@2;)
          local.get 3
          local.get 3
          i32.load
          local.get 9
          i32.add
          i32.store
          local.get 1
          local.get 1
          i32.load
          local.get 4
          i32.add
          i32.store
          br 1 (;@2;)
        end
        local.get 2
        br_if 0 (;@2;)
        i32.const 1
        return
      end
      local.get 0
      i32.load offset=20
      local.tee 3
      i32.eqz
      if  ;; label = @2
        i32.const 1
        return
      end
      i32.const 0
      local.set 9
      loop  ;; label = @2
        local.get 5
        i32.load
        local.set 1
        local.get 5
        local.get 3
        i32.load offset=28
        local.tee 4
        local.get 0
        i32.load offset=28
        local.tee 10
        i32.ne
        if (result i32)  ;; label = @3
          local.get 10
          i64.extend_i32_s
          local.get 1
          i64.extend_i32_s
          i64.mul
          local.get 4
          i64.extend_i32_s
          i64.div_s
          i32.wrap_i64
        else
          local.get 1
        end
        i32.store
        local.get 7
        i32.load
        local.set 1
        local.get 7
        local.get 3
        i32.load offset=32
        local.tee 4
        local.get 0
        i32.load offset=32
        local.tee 10
        i32.ne
        if (result i32)  ;; label = @3
          local.get 10
          i64.extend_i32_s
          local.get 1
          i64.extend_i32_s
          i64.mul
          local.get 4
          i64.extend_i32_s
          i64.div_s
          i32.wrap_i64
        else
          local.get 1
        end
        i32.store
        local.get 7
        local.get 8
        i32.add
        local.set 7
        local.get 5
        local.get 6
        i32.add
        local.set 5
        i32.const 1
        local.set 1
        local.get 9
        i32.const 1
        i32.add
        local.tee 9
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 1)
  ;; Function 8307
  ;; Initial table slot: 4596
  (func $fn_8307 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    local.get 4
    i32.const 0
    i32.store
    local.get 3
    i32.const 0
    i32.store
    i32.const 1)
  ;; Function 8308
  ;; Public source: hb_font_get_glyph_v_advances_default(hb_font_t*, void*, unsigned int, unsigned int const*, unsigned int, int*, unsigned int, void*) | third_party/externals/harfbuzz/src/hb-font.cc | match: exact
  ;; Initial table slot: 4583
  (func $fn_8308 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=128
      i32.load offset=44
      i32.const 1825152
      i32.load
      i32.ne
      if  ;; label = @2
        local.get 2
        i32.eqz
        br_if 1 (;@1;)
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 0
          i32.load offset=128
          local.tee 8
          i32.load offset=44
          local.set 9
          i32.const 0
          local.set 7
          local.get 5
          local.get 0
          local.get 0
          i32.load offset=132
          local.get 3
          i32.load
          local.get 8
          i32.load offset=12
          local.tee 8
          if (result i32)  ;; label = @4
            local.get 8
            i32.load offset=24
          else
            i32.const 0
          end
          local.get 9
          call_indirect (type 8)
          i32.store
          local.get 5
          local.get 6
          i32.add
          local.set 5
          local.get 3
          local.get 4
          i32.add
          local.set 3
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=20
      local.tee 1
      i32.load offset=132
      local.set 8
      local.get 1
      i32.load offset=128
      local.tee 7
      i32.load offset=52
      local.set 9
      local.get 1
      local.get 8
      local.get 2
      local.get 3
      local.get 4
      local.get 5
      local.get 6
      local.get 7
      i32.load offset=12
      local.tee 7
      if (result i32)  ;; label = @2
        local.get 7
        i32.load offset=32
      else
        i32.const 0
      end
      local.get 9
      call_indirect (type 18)
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=20
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 1
      i32.ne
      if  ;; label = @2
        local.get 2
        i32.const -2
        i32.and
        local.set 8
        i32.const 0
        local.set 7
        loop  ;; label = @3
          local.get 5
          i32.load
          local.set 1
          local.get 5
          local.get 3
          i32.load offset=32
          local.tee 4
          local.get 0
          i32.load offset=32
          local.tee 9
          i32.ne
          if (result i32)  ;; label = @4
            local.get 9
            i64.extend_i32_s
            local.get 1
            i64.extend_i32_s
            i64.mul
            local.get 4
            i64.extend_i32_s
            i64.div_s
            i32.wrap_i64
          else
            local.get 1
          end
          i32.store
          local.get 5
          local.get 6
          i32.add
          local.tee 4
          i32.load
          local.set 1
          local.get 4
          local.get 3
          i32.load offset=32
          local.tee 5
          local.get 0
          i32.load offset=32
          local.tee 9
          i32.ne
          if (result i32)  ;; label = @4
            local.get 9
            i64.extend_i32_s
            local.get 1
            i64.extend_i32_s
            i64.mul
            local.get 5
            i64.extend_i32_s
            i64.div_s
            i32.wrap_i64
          else
            local.get 1
          end
          i32.store
          local.get 4
          local.get 6
          i32.add
          local.set 5
          local.get 7
          i32.const 2
          i32.add
          local.tee 7
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 2
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.load
      local.set 7
      local.get 5
      local.get 3
      i32.load offset=32
      local.tee 1
      local.get 0
      i32.load offset=32
      local.tee 0
      i32.ne
      if (result i32)  ;; label = @2
        local.get 0
        i64.extend_i32_s
        local.get 7
        i64.extend_i32_s
        i64.mul
        local.get 1
        i64.extend_i32_s
        i64.div_s
        i32.wrap_i64
      else
        local.get 7
      end
      i32.store
    end)
  ;; Function 8309
  ;; Public source: hb_font_get_glyph_h_advances_default(hb_font_t*, void*, unsigned int, unsigned int const*, unsigned int, int*, unsigned int, void*) | third_party/externals/harfbuzz/src/hb-font.cc | match: exact
  ;; Initial table slot: 4582
  (func $fn_8309 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=128
      i32.load offset=40
      i32.const 1825148
      i32.load
      i32.ne
      if  ;; label = @2
        local.get 2
        i32.eqz
        br_if 1 (;@1;)
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 0
          i32.load offset=128
          local.tee 8
          i32.load offset=40
          local.set 9
          i32.const 0
          local.set 7
          local.get 5
          local.get 0
          local.get 0
          i32.load offset=132
          local.get 3
          i32.load
          local.get 8
          i32.load offset=12
          local.tee 8
          if (result i32)  ;; label = @4
            local.get 8
            i32.load offset=20
          else
            i32.const 0
          end
          local.get 9
          call_indirect (type 8)
          i32.store
          local.get 5
          local.get 6
          i32.add
          local.set 5
          local.get 3
          local.get 4
          i32.add
          local.set 3
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=20
      local.tee 1
      i32.load offset=132
      local.set 8
      local.get 1
      i32.load offset=128
      local.tee 7
      i32.load offset=48
      local.set 9
      local.get 1
      local.get 8
      local.get 2
      local.get 3
      local.get 4
      local.get 5
      local.get 6
      local.get 7
      i32.load offset=12
      local.tee 7
      if (result i32)  ;; label = @2
        local.get 7
        i32.load offset=28
      else
        i32.const 0
      end
      local.get 9
      call_indirect (type 18)
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=20
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 1
      i32.ne
      if  ;; label = @2
        local.get 2
        i32.const -2
        i32.and
        local.set 8
        i32.const 0
        local.set 7
        loop  ;; label = @3
          local.get 5
          i32.load
          local.set 1
          local.get 5
          local.get 3
          i32.load offset=28
          local.tee 4
          local.get 0
          i32.load offset=28
          local.tee 9
          i32.ne
          if (result i32)  ;; label = @4
            local.get 9
            i64.extend_i32_s
            local.get 1
            i64.extend_i32_s
            i64.mul
            local.get 4
            i64.extend_i32_s
            i64.div_s
            i32.wrap_i64
          else
            local.get 1
          end
          i32.store
          local.get 5
          local.get 6
          i32.add
          local.tee 4
          i32.load
          local.set 1
          local.get 4
          local.get 3
          i32.load offset=28
          local.tee 5
          local.get 0
          i32.load offset=28
          local.tee 9
          i32.ne
          if (result i32)  ;; label = @4
            local.get 9
            i64.extend_i32_s
            local.get 1
            i64.extend_i32_s
            i64.mul
            local.get 5
            i64.extend_i32_s
            i64.div_s
            i32.wrap_i64
          else
            local.get 1
          end
          i32.store
          local.get 4
          local.get 6
          i32.add
          local.set 5
          local.get 7
          i32.const 2
          i32.add
          local.tee 7
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 2
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.load
      local.set 7
      local.get 5
      local.get 3
      i32.load offset=28
      local.tee 1
      local.get 0
      i32.load offset=28
      local.tee 0
      i32.ne
      if (result i32)  ;; label = @2
        local.get 0
        i64.extend_i32_s
        local.get 7
        i64.extend_i32_s
        i64.mul
        local.get 1
        i64.extend_i32_s
        i64.div_s
        i32.wrap_i64
      else
        local.get 7
      end
      i32.store
    end)
  ;; Function 8310
  ;; Public source: portable::store_a8(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 221
  (func $fn_8310 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 i32)
    local.get 0
    i32.load offset=4
    local.tee 13
    i32.load
    local.get 13
    i32.load offset=4
    local.get 2
    i32.mul
    i32.add
    local.get 1
    i32.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 7
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    f32x4.mul
    local.tee 12
    f32x4.add
    local.get 12
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.lt
    v128.bitselect
    local.tee 12
    f32x4.nearest
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    local.get 12
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_u
    local.get 7
    i8x16.shuffle 0 4 8 12 0 0 0 0 0 0 0 0 0 0 0 0
    v128.store32_lane align=1 0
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
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8311
  ;; Initial table slot: 4595
  (func $fn_8311 (type 8) (param i32 i32 i32 i32) (result i32)
    i32.const 0
    local.get 0
    i32.load offset=32
    i32.sub)
  ;; Function 8312
  ;; Initial table slot: 4594
  (func $fn_8312 (type 8) (param i32 i32 i32 i32) (result i32)
    local.get 0
    i32.load offset=28)
  ;; Function 8313
  ;; Public source: hb_font_get_nominal_glyphs_default(hb_font_t*, void*, unsigned int, unsigned int const*, unsigned int, unsigned int*, unsigned int, void*) | third_party/externals/harfbuzz/src/hb-font.cc | match: exact
  ;; Initial table slot: 4579
  (func $fn_8313 (type 15) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=128
    i32.load offset=28
    i32.const 1825136
    i32.load
    i32.ne
    if  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 1
          br 1 (;@2;)
        end
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 3
          i32.load
          local.set 8
          local.get 5
          i32.const 0
          i32.store
          local.get 0
          i32.load offset=128
          local.tee 9
          i32.load offset=28
          local.set 10
          i32.const 0
          local.set 7
          local.get 0
          local.get 0
          i32.load offset=132
          local.get 8
          local.get 5
          local.get 9
          i32.load offset=12
          local.tee 9
          if (result i32)  ;; label = @4
            local.get 9
            i32.load offset=8
          else
            i32.const 0
          end
          local.get 10
          call_indirect (type 10)
          i32.eqz
          br_if 1 (;@2;)
          local.get 5
          local.get 6
          i32.add
          local.set 5
          local.get 3
          local.get 4
          i32.add
          local.set 3
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 2
        local.set 1
      end
      local.get 1
      local.get 2
      local.get 1
      local.get 2
      i32.lt_u
      select
      return
    end
    local.get 0
    i32.load offset=20
    local.tee 0
    i32.load offset=132
    local.set 1
    local.get 0
    i32.load offset=128
    local.tee 8
    i32.load offset=32
    local.set 7
    local.get 8
    i32.load offset=12
    local.tee 8
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      local.get 5
      local.get 6
      i32.const 0
      local.get 7
      call_indirect (type 15)
      return
    end
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 8
    i32.load offset=12
    local.get 7
    call_indirect (type 15))
  ;; Function 8314
  ;; Initial table slot: 4592
  (func $fn_8314 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    local.get 3
    i32.const 0
    i32.store
    i32.const 0)
  ;; Function 8315
  ;; Public source: portable::load_a8_dst(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 220
  (func $fn_8315 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
    local.get 1
    local.get 0
    i32.load offset=4
    local.tee 1
    i32.load
    local.get 1
    i32.load offset=4
    local.get 2
    i32.mul
    i32.add
    i32.add
    v128.load32_zero align=1
    i16x8.extend_low_i8x16_u
    i32x4.extend_low_i16x8_u
    f32x4.convert_i32x4_u
    v128.const i32x4 0x3b808081 0x3b808081 0x3b808081 0x3b808081
    f32x4.mul
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8316
  ;; Public source: OT::cff1::accelerator_t::gname_t::cmp(void const*, void const*) | third_party/externals/harfbuzz/src/hb-ot-font.cc | match: exact
  ;; Initial table slot: 4571
  (func $fn_8316 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load
    local.get 1
    i32.load
    local.get 0
    i32.load offset=4
    local.tee 0
    local.get 1
    i32.load offset=4
    local.tee 1
    local.get 0
    local.get 1
    i32.lt_u
    select
    call $fn_273
    local.tee 2
    local.get 0
    local.get 1
    i32.sub
    local.get 2
    select)
  ;; Function 8317
  ;; Public source: portable::load_a8(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 219
  (func $fn_8317 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 1
    local.get 0
    i32.load offset=4
    local.tee 1
    i32.load
    local.get 1
    i32.load offset=4
    local.get 2
    i32.mul
    i32.add
    i32.add
    v128.load32_zero align=1
    i16x8.extend_low_i8x16_u
    i32x4.extend_low_i16x8_u
    f32x4.convert_i32x4_u
    v128.const i32x4 0x3b808081 0x3b808081 0x3b808081 0x3b808081
    f32x4.mul
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8318
  ;; Initial table slot: 4575
  (func $fn_8318 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32)
    local.get 1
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
    local.set 18
    block  ;; label = @1
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 3
        i32.load
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 0
          br 1 (;@2;)
        end
        local.get 5
        i32.load offset=36
        local.set 8
        i32.const 0
        local.set 0
        local.get 18
        local.get 2
        i32.sub
        local.tee 15
        i32.const 0
        local.get 15
        local.get 18
        i32.le_u
        select
        local.set 15
        local.get 1
        i32.const 3
        i32.add
        local.set 21
        loop  ;; label = @3
          local.get 0
          local.get 15
          i32.eq
          if  ;; label = @4
            local.get 15
            local.set 0
            br 2 (;@2;)
          end
          local.get 0
          local.get 2
          i32.add
          local.tee 9
          local.get 1
          i32.load16_u offset=1 align=1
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
          if (result i32)  ;; label = @4
            i32.const 810032
          else
            local.get 21
            local.get 9
            i32.const 10
            i32.mul
            i32.add
          end
          local.tee 6
          local.set 19
          local.get 6
          i32.load offset=6 align=1
          local.tee 6
          i32.const 24
          i32.shl
          local.get 6
          i32.const 65280
          i32.and
          i32.const 8
          i32.shl
          i32.or
          local.get 6
          i32.const 8
          i32.shr_u
          i32.const 65280
          i32.and
          local.get 6
          i32.const 24
          i32.shr_u
          i32.or
          i32.or
          local.set 9
          f32.const 0x0p+0 (;=0;)
          local.set 22
          global.get 0
          i32.const 16
          i32.sub
          local.tee 16
          global.set 0
          local.get 4
          local.get 0
          i32.const 12
          i32.mul
          i32.add
          local.tee 20
          block (result f32)  ;; label = @4
            f32.const 0x0p+0 (;=0;)
            local.get 9
            i32.const -1
            i32.eq
            local.tee 13
            br_if 0 (;@4;)
            drop
            f32.const 0x0p+0 (;=0;)
            local.get 8
            i32.load offset=12
            local.tee 11
            i32.eqz
            br_if 0 (;@4;)
            drop
            local.get 9
            local.set 6
            local.get 8
            i32.load offset=4
            local.tee 7
            if  ;; label = @5
              local.get 7
              local.get 6
              call $fn_270
              local.set 6
              local.get 8
              i32.load offset=12
              local.set 11
            end
            f32.const 0x0p+0 (;=0;)
            local.get 6
            i32.const 16
            i32.shr_u
            local.tee 12
            local.get 8
            i32.load
            local.tee 17
            i32.load16_u offset=6 align=1
            local.tee 7
            i32.const 8
            i32.shl
            local.get 7
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            i32.ge_u
            br_if 0 (;@4;)
            drop
            local.get 8
            i32.load offset=20
            local.set 14
            local.get 8
            i32.load offset=8
            local.set 10
            local.get 17
            local.get 12
            i32.const 2
            i32.shl
            i32.add
            i32.load offset=8 align=1
            local.tee 7
            if (result i32)  ;; label = @5
              local.get 17
              local.get 7
              i32.const 24
              i32.shl
              local.get 7
              i32.const 65280
              i32.and
              i32.const 8
              i32.shl
              i32.or
              local.get 7
              i32.const 8
              i32.shr_u
              i32.const 65280
              i32.and
              local.get 7
              i32.const 24
              i32.shr_u
              i32.or
              i32.or
              i32.add
            else
              i32.const 810032
            end
            local.set 12
            local.get 17
            i32.load offset=2 align=1
            local.tee 7
            if (result i32)  ;; label = @5
              local.get 17
              local.get 7
              i32.const 24
              i32.shl
              local.get 7
              i32.const 65280
              i32.and
              i32.const 8
              i32.shl
              i32.or
              local.get 7
              i32.const 8
              i32.shr_u
              i32.const 65280
              i32.and
              local.get 7
              i32.const 24
              i32.shr_u
              i32.or
              i32.or
              i32.add
            else
              i32.const 810032
            end
            local.set 7
            f32.const 0x0p+0 (;=0;)
            local.get 12
            i32.load16_u offset=4 align=1
            i32.eqz
            br_if 0 (;@4;)
            drop
            local.get 12
            local.get 6
            i32.const 65535
            i32.and
            local.get 10
            local.get 11
            local.get 7
            local.get 14
            call $fn_274
          end
          local.get 19
          i32.load16_u align=1
          local.tee 6
          i32.const 8
          i32.shl
          local.get 6
          i32.const 8
          i32.shr_u
          i32.or
          i32.extend16_s
          f32.convert_i32_s
          f32.add
          f32.const 0x1p-14 (;=6.10352e-05;)
          f32.mul
          f32.store
          local.get 19
          i32.load16_u offset=2 align=1
          local.set 12
          block  ;; label = @4
            local.get 13
            br_if 0 (;@4;)
            local.get 8
            i32.load offset=12
            local.tee 14
            i32.eqz
            br_if 0 (;@4;)
            local.get 9
            i32.const 1
            i32.add
            local.set 11
            local.get 8
            i32.load offset=4
            local.tee 6
            if  ;; label = @5
              local.get 6
              local.get 11
              call $fn_270
              local.set 11
              local.get 8
              i32.load offset=12
              local.set 14
            end
            local.get 11
            i32.const 16
            i32.shr_u
            local.tee 10
            local.get 8
            i32.load
            local.tee 13
            i32.load16_u offset=6 align=1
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
            br_if 0 (;@4;)
            local.get 8
            i32.load offset=20
            local.set 7
            local.get 8
            i32.load offset=8
            local.set 9
            local.get 13
            local.get 10
            i32.const 2
            i32.shl
            i32.add
            i32.load offset=8 align=1
            local.tee 6
            if (result i32)  ;; label = @5
              local.get 13
              local.get 6
              i32.const 24
              i32.shl
              local.get 6
              i32.const 65280
              i32.and
              i32.const 8
              i32.shl
              i32.or
              local.get 6
              i32.const 8
              i32.shr_u
              i32.const 65280
              i32.and
              local.get 6
              i32.const 24
              i32.shr_u
              i32.or
              i32.or
              i32.add
            else
              i32.const 810032
            end
            local.set 10
            local.get 13
            i32.load offset=2 align=1
            local.tee 6
            if (result i32)  ;; label = @5
              local.get 13
              local.get 6
              i32.const 24
              i32.shl
              local.get 6
              i32.const 65280
              i32.and
              i32.const 8
              i32.shl
              i32.or
              local.get 6
              i32.const 8
              i32.shr_u
              i32.const 65280
              i32.and
              local.get 6
              i32.const 24
              i32.shr_u
              i32.or
              i32.or
              i32.add
            else
              i32.const 810032
            end
            local.set 6
            local.get 10
            i32.load16_u offset=4 align=1
            i32.eqz
            br_if 0 (;@4;)
            local.get 10
            local.get 11
            i32.const 65535
            i32.and
            local.get 9
            local.get 14
            local.get 6
            local.get 7
            call $fn_274
            local.set 22
          end
          local.get 19
          i32.load16_u offset=4 align=1
          local.set 10
          local.get 16
          local.get 5
          i32.load offset=32
          local.tee 6
          i32.store offset=12
          local.get 20
          i32.const 1
          i32.store offset=4
          local.get 12
          i32.const 65535
          i32.ne
          if  ;; label = @4
            local.get 5
            i32.load offset=8
            local.tee 6
            i32.load offset=64
            local.set 9
            block (result i32)  ;; label = @5
              local.get 6
              local.get 5
              i32.load offset=12
              local.get 12
              i32.const 8
              i32.shl
              local.get 12
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              local.tee 7
              local.get 16
              i32.const 12
              i32.add
              local.get 6
              i32.load offset=68
              local.tee 6
              if (result i32)  ;; label = @6
                local.get 6
                i32.load offset=52
              else
                i32.const 0
              end
              local.get 9
              call_indirect (type 10)
              if  ;; label = @6
                local.get 16
                i32.load offset=12
                br 1 (;@5;)
              end
              i32.const 810032
              local.get 5
              i32.load offset=20
              local.get 7
              i32.const 2
              i32.shl
              i32.add
              local.get 5
              i32.load offset=24
              local.get 7
              i32.le_u
              select
              i32.load align=1
              local.tee 6
              i32.const 24
              i32.shl
              local.get 6
              i32.const 65280
              i32.and
              i32.const 8
              i32.shl
              i32.or
              local.get 6
              i32.const 8
              i32.shr_u
              i32.const 65280
              i32.and
              local.get 6
              i32.const 24
              i32.shr_u
              i32.or
              i32.or
            end
            local.set 6
            local.get 20
            i32.const 0
            i32.store offset=4
          end
          local.get 20
          local.get 22
          local.get 10
          i32.const 8
          i32.shl
          local.get 10
          i32.const 65280
          i32.and
          i32.const 8
          i32.shr_u
          i32.or
          i32.extend16_s
          f32.convert_i32_s
          f32.add
          f32.const 0x1p-14 (;=6.10352e-05;)
          f32.mul
          local.get 6
          i32.const 255
          i32.and
          f32.convert_i32_u
          f32.mul
          i32.trunc_sat_f32_u
          i32.const 255
          i32.and
          local.get 6
          i32.const -256
          i32.and
          i32.or
          i32.store offset=8
          local.get 16
          i32.const 16
          i32.add
          global.set 0
          local.get 0
          i32.const 1
          i32.add
          local.tee 0
          local.get 3
          i32.load
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 3
      local.get 0
      i32.store
    end
    local.get 18)
  ;; Function 8319
  ;; Initial table slot: 4573
  (func $fn_8319 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 5
    i32.load offset=36
    drop
    i32.const 0
    local.set 0
    global.get 0
    i32.const 16
    i32.sub
    local.tee 9
    global.set 0
    local.get 1
    i32.load16_u offset=1 align=1
    local.tee 8
    i32.const 8
    i32.shl
    local.get 8
    i32.const 8
    i32.shr_u
    i32.or
    i32.const 65535
    i32.and
    local.set 10
    block  ;; label = @1
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 3
        i32.load
        i32.eqz
        br_if 0 (;@2;)
        local.get 10
        local.get 2
        i32.sub
        local.tee 8
        i32.const 0
        local.get 8
        local.get 10
        i32.le_u
        select
        local.set 8
        local.get 1
        i32.const 3
        i32.add
        local.set 13
        loop  ;; label = @3
          local.get 0
          local.get 8
          i32.eq
          if  ;; label = @4
            local.get 8
            local.set 0
            br 2 (;@2;)
          end
          local.get 4
          local.get 0
          i32.const 12
          i32.mul
          i32.add
          local.tee 11
          local.get 0
          local.get 2
          i32.add
          local.tee 6
          local.get 1
          i32.load16_u offset=1 align=1
          local.tee 7
          i32.const 8
          i32.shl
          local.get 7
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          i32.ge_u
          if (result i32)  ;; label = @4
            i32.const 810032
          else
            local.get 13
            local.get 6
            i32.const 6
            i32.mul
            i32.add
          end
          local.tee 6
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
          f32.store
          local.get 6
          i32.load16_u offset=4 align=1
          local.set 12
          local.get 6
          i32.load16_u offset=2 align=1
          local.set 6
          local.get 9
          local.get 5
          i32.load offset=32
          local.tee 7
          i32.store offset=12
          local.get 11
          i32.const 1
          i32.store offset=4
          local.get 6
          i32.const 65535
          i32.ne
          if  ;; label = @4
            local.get 5
            i32.load offset=8
            local.tee 7
            i32.load offset=64
            local.set 14
            block (result i32)  ;; label = @5
              local.get 7
              local.get 5
              i32.load offset=12
              local.get 6
              i32.const 8
              i32.shl
              local.get 6
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              local.tee 6
              local.get 9
              i32.const 12
              i32.add
              local.get 7
              i32.load offset=68
              local.tee 7
              if (result i32)  ;; label = @6
                local.get 7
                i32.load offset=52
              else
                i32.const 0
              end
              local.get 14
              call_indirect (type 10)
              if  ;; label = @6
                local.get 9
                i32.load offset=12
                br 1 (;@5;)
              end
              i32.const 810032
              local.get 5
              i32.load offset=20
              local.get 6
              i32.const 2
              i32.shl
              i32.add
              local.get 5
              i32.load offset=24
              local.get 6
              i32.le_u
              select
              i32.load align=1
              local.tee 6
              i32.const 24
              i32.shl
              local.get 6
              i32.const 65280
              i32.and
              i32.const 8
              i32.shl
              i32.or
              local.get 6
              i32.const 8
              i32.shr_u
              i32.const 65280
              i32.and
              local.get 6
              i32.const 24
              i32.shr_u
              i32.or
              i32.or
            end
            local.set 7
            local.get 11
            i32.const 0
            i32.store offset=4
          end
          local.get 11
          local.get 12
          i32.const 8
          i32.shl
          local.get 12
          i32.const 65280
          i32.and
          i32.const 8
          i32.shr_u
          i32.or
          i32.extend16_s
          f32.convert_i32_s
          f32.const 0x1p-14 (;=6.10352e-05;)
          f32.mul
          local.get 7
          i32.const 255
          i32.and
          f32.convert_i32_u
          f32.mul
          i32.trunc_sat_f32_u
          i32.const 255
          i32.and
          local.get 7
          i32.const -256
          i32.and
          i32.or
          i32.store offset=8
          local.get 0
          i32.const 1
          i32.add
          local.tee 0
          local.get 3
          i32.load
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 3
      local.get 0
      i32.store
    end
    local.get 9
    i32.const 16
    i32.add
    global.set 0
    local.get 10)
  ;; Function 8320
  ;; Public source: portable::seed_shader(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 218
  (func $fn_8320 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 1
    i32x4.splat
    f32x4.convert_i32x4_s
    local.get 11
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    v128.const i32x4 0x3f000000 0x3fc00000 0x40200000 0x40600000
    f32x4.add
    local.get 2
    i32x4.splat
    f32x4.convert_i32x4_s
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    f32x4.add
    local.get 11
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8321
  ;; Public source: portable::uniform_color_dst(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 217
  (func $fn_8321 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
    local.get 0
    i32.load offset=4
    local.tee 1
    v128.load32_splat
    local.get 1
    v128.load32_splat offset=4
    local.get 1
    v128.load32_splat offset=8
    local.get 1
    v128.load32_splat offset=12
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8322
  ;; Public source: portable::white_color(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 215
  (func $fn_8322 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8323
  ;; Public source: portable::black_color(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 214
  (func $fn_8323 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8324
  ;; Public source: portable::swap_rb_dst(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 213
  (func $fn_8324 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
    local.get 10
    local.get 9
    local.get 8
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8325
  ;; Public source: portable::swap_rb(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 212
  (func $fn_8325 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 6
    local.get 5
    local.get 4
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8326
  ;; Initial table slot: 4570
  (func $fn_8326 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    block  ;; label = @1
      local.get 1
      i32.load
      local.tee 10
      i32.atomic.load offset=28
      local.tee 0
      br_if 0 (;@1;)
      local.get 10
      i32.const 28
      i32.add
      local.set 1
      loop  ;; label = @2
        local.get 10
        i32.load
        i32.eqz
        if  ;; label = @3
          i32.const 810032
          local.set 0
          br 2 (;@1;)
        end
        local.get 1
        call $fn_4784
        local.tee 0
        i32.eqz
        if  ;; label = @3
          i32.const 810032
          local.set 0
        end
        local.get 1
        i32.const 0
        local.get 0
        i32.atomic.rmw.cmpxchg
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        call $fn_4783
        local.get 1
        i32.atomic.load
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
      end
    end
    block (result i32)  ;; label = @1
      local.get 3
      local.set 6
      block  ;; label = @2
        block (result i32)  ;; label = @3
          local.get 0
          i32.load offset=4
          local.tee 1
          i32.const 131072
          i32.ne
          if  ;; label = @4
            local.get 1
            i32.const 65536
            i32.ne
            br_if 2 (;@2;)
            i32.const 258
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=8
          i32.load16_u align=1
          local.tee 1
          i32.eqz
          br_if 1 (;@2;)
          local.get 1
          i32.const 8
          i32.shl
          local.get 1
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
        end
        local.set 7
        local.get 6
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 2
          call $fn_218
          local.set 6
        end
        local.get 6
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 0
          i32.atomic.load offset=28
          local.tee 8
          br_if 0 (;@3;)
          local.get 7
          i32.const 1
          i32.shl
          local.set 11
          local.get 7
          i32.eqz
          if  ;; label = @4
            loop  ;; label = @5
              local.get 11
              call $malloc
              local.tee 8
              i32.eqz
              br_if 3 (;@2;)
              local.get 8
              i32.const 0
              local.get 0
              call $fn_3136
              local.get 0
              i32.const 0
              local.get 8
              i32.atomic.rmw.cmpxchg offset=28
              i32.eqz
              br_if 2 (;@3;)
              local.get 8
              call $free
              local.get 0
              i32.atomic.load offset=28
              local.tee 8
              i32.eqz
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          local.get 7
          i32.const 65528
          i32.and
          local.set 5
          local.get 7
          i32.const 8
          i32.lt_u
          local.set 12
          loop  ;; label = @4
            local.get 11
            call $malloc
            local.tee 8
            i32.eqz
            br_if 2 (;@2;)
            i32.const 0
            local.set 1
            block  ;; label = @5
              local.get 12
              i32.eqz
              if  ;; label = @6
                v128.const i32x4 0x00010000 0x00030002 0x00050004 0x00070006
                local.set 16
                loop  ;; label = @7
                  local.get 8
                  local.get 1
                  i32.const 1
                  i32.shl
                  i32.add
                  local.get 16
                  v128.store align=2
                  local.get 16
                  v128.const i32x4 0x00080008 0x00080008 0x00080008 0x00080008
                  i16x8.add
                  local.set 16
                  local.get 1
                  i32.const 8
                  i32.add
                  local.tee 1
                  local.get 5
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 5
                local.tee 1
                local.get 7
                i32.eq
                br_if 1 (;@5;)
              end
              loop  ;; label = @6
                local.get 8
                local.get 1
                i32.const 1
                i32.shl
                i32.add
                local.get 1
                i32.store16
                local.get 1
                i32.const 1
                i32.add
                local.tee 1
                local.get 7
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 8
            local.get 7
            local.get 0
            call $fn_3136
            local.get 0
            i32.const 0
            local.get 8
            i32.atomic.rmw.cmpxchg offset=28
            i32.eqz
            br_if 1 (;@3;)
            local.get 8
            call $free
            local.get 0
            i32.atomic.load offset=28
            local.tee 8
            i32.eqz
            br_if 0 (;@4;)
          end
        end
        local.get 7
        i32.const 1
        i32.sub
        local.set 1
        i32.const 0
        local.set 11
        block  ;; label = @3
          loop  ;; label = @4
            local.get 8
            local.get 1
            local.get 11
            i32.add
            local.tee 12
            i32.const -2
            i32.and
            i32.add
            local.tee 14
            i32.load16_u
            local.set 5
            block  ;; label = @5
              local.get 0
              i32.load offset=4
              local.tee 13
              i32.const 131072
              i32.ne
              if  ;; label = @6
                i32.const 0
                local.set 7
                i32.const 0
                local.set 9
                local.get 13
                i32.const 65536
                i32.ne
                br_if 1 (;@5;)
                local.get 5
                i32.const 257
                i32.gt_u
                br_if 1 (;@5;)
                local.get 5
                i32.const 2
                i32.shl
                i32.const 777088
                i32.add
                local.tee 5
                i32.load offset=4
                local.get 5
                i32.load
                local.tee 5
                i32.const -1
                i32.xor
                i32.add
                local.set 9
                local.get 5
                i32.const 775232
                i32.add
                local.set 7
                br 1 (;@5;)
              end
              i32.const 0
              local.set 7
              i32.const 0
              local.set 9
              local.get 5
              local.get 0
              i32.load offset=8
              local.tee 13
              i32.load16_u align=1
              local.tee 15
              i32.const 8
              i32.shl
              local.get 15
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              i32.ge_u
              br_if 0 (;@5;)
              local.get 13
              local.get 5
              i32.const 1
              i32.shl
              i32.add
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
              local.tee 5
              i32.const 257
              i32.le_u
              if  ;; label = @6
                local.get 5
                i32.const 2
                i32.shl
                i32.const 777088
                i32.add
                local.tee 5
                i32.load offset=4
                local.get 5
                i32.load
                local.tee 5
                i32.const -1
                i32.xor
                i32.add
                local.set 9
                local.get 5
                i32.const 775232
                i32.add
                local.set 7
                br 1 (;@5;)
              end
              local.get 5
              i32.const 258
              i32.sub
              local.tee 5
              local.get 0
              i32.load offset=16
              i32.ge_u
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=24
              local.get 0
              i32.load offset=20
              local.get 5
              i32.const 2
              i32.shl
              i32.add
              i32.load
              i32.add
              local.tee 5
              i32.const 1
              i32.add
              local.set 7
              local.get 5
              i32.load8_u
              local.set 9
            end
            local.get 12
            i32.const 1
            i32.shr_u
            local.set 5
            block  ;; label = @5
              local.get 6
              local.get 9
              i32.ne
              if (result i32)  ;; label = @6
                local.get 6
                local.get 9
                i32.sub
              else
                local.get 2
                local.get 7
                local.get 6
                call $fn_219
              end
              local.tee 7
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 5
                i32.const 1
                i32.sub
                local.set 1
                br 1 (;@5;)
              end
              local.get 7
              i32.eqz
              br_if 2 (;@3;)
              local.get 5
              i32.const 1
              i32.add
              local.set 11
            end
            local.get 1
            local.get 11
            i32.ge_s
            br_if 0 (;@4;)
          end
          i32.const 0
          br 2 (;@1;)
        end
        local.get 4
        local.get 14
        i32.load16_u
        i32.store
        i32.const 1
        local.set 9
      end
      local.get 9
    end
    if (result i32)  ;; label = @1
      i32.const 1
    else
      block  ;; label = @2
        local.get 10
        i32.atomic.load offset=64
        local.tee 1
        br_if 0 (;@2;)
        local.get 10
        i32.const -64
        i32.sub
        local.set 0
        loop  ;; label = @3
          local.get 10
          i32.load
          i32.eqz
          if  ;; label = @4
            i32.const 810032
            local.set 1
            br 2 (;@2;)
          end
          local.get 0
          call $fn_1688
          local.tee 1
          i32.eqz
          if  ;; label = @4
            i32.const 810032
            local.set 1
          end
          local.get 0
          i32.const 0
          local.get 1
          i32.atomic.rmw.cmpxchg
          i32.eqz
          br_if 1 (;@2;)
          local.get 1
          call $fn_1687
          local.get 0
          i32.atomic.load
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
        end
      end
      i32.const 0
      local.set 0
      global.get 0
      i32.const 32
      i32.sub
      local.tee 8
      global.set 0
      block  ;; label = @2
        local.get 1
        i32.load offset=44
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=148
        i32.const -1
        i32.ne
        br_if 0 (;@2;)
        local.get 3
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 2
          call $fn_218
          local.set 3
        end
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 1
          i32.atomic.load offset=224
          local.tee 5
          br_if 0 (;@3;)
          loop  ;; label = @4
            block  ;; label = @5
              i32.const 1
              i32.const 12
              call $fn_289
              local.tee 5
              i32.eqz
              if  ;; label = @6
                i32.const 0
                local.set 0
                local.get 1
                i32.const 0
                i32.const 0
                i32.atomic.rmw.cmpxchg offset=224
                br_if 1 (;@5;)
                br 4 (;@2;)
              end
              i32.const 0
              local.set 7
              local.get 5
              i32.const 0
              i32.store offset=8
              local.get 5
              i64.const 0
              i64.store align=4
              local.get 8
              i64.const -4294967296
              i64.store offset=24
              local.get 1
              i32.load offset=216
              local.tee 6
              if  ;; label = @6
                loop  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block (result i32)  ;; label = @11
                          local.get 1
                          i32.load offset=52
                          local.tee 0
                          i32.const 810032
                          i32.ne
                          if  ;; label = @12
                            local.get 0
                            local.get 7
                            local.get 6
                            local.get 8
                            i32.const 24
                            i32.add
                            call $fn_1957
                            br 1 (;@11;)
                          end
                          i32.const 0
                          local.set 0
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 1
                                i32.load offset=172
                                br_table 1 (;@13;) 2 (;@12;) 0 (;@14;) 4 (;@10;)
                              end
                              local.get 7
                              i32.const 86
                              i32.le_u
                              if (result i32)  ;; label = @14
                                local.get 7
                                i32.const 1
                                i32.shl
                                i32.const 773760
                                i32.add
                                i32.load16_u
                              else
                                i32.const 0
                              end
                              br 2 (;@11;)
                            end
                            local.get 7
                            i32.const 0
                            local.get 7
                            i32.const 229
                            i32.lt_u
                            select
                            local.set 0
                            br 2 (;@10;)
                          end
                          local.get 7
                          i32.const 165
                          i32.le_u
                          if (result i32)  ;; label = @12
                            local.get 7
                            i32.const 1
                            i32.shl
                            i32.const 773424
                            i32.add
                            i32.load16_u
                          else
                            i32.const 0
                          end
                        end
                        local.tee 0
                        i32.const 390
                        i32.gt_u
                        br_if 1 (;@9;)
                      end
                      local.get 0
                      i32.const 2
                      i32.shl
                      i32.const 781568
                      i32.add
                      local.tee 6
                      i32.load offset=4
                      local.get 6
                      i32.load
                      local.tee 6
                      i32.const -1
                      i32.xor
                      i32.add
                      local.set 9
                      local.get 6
                      i32.const 778124
                      i32.add
                      local.set 10
                      br 1 (;@8;)
                    end
                    local.get 8
                    i32.const 12
                    i32.add
                    local.get 1
                    i32.load offset=64
                    local.get 0
                    i32.const 391
                    i32.sub
                    call $fn_639
                    local.get 8
                    i32.load offset=12
                    local.tee 10
                    if  ;; label = @9
                      local.get 8
                      i32.load offset=16
                      local.set 9
                      br 1 (;@8;)
                    end
                    i32.const 126303
                    local.set 10
                    i32.const 0
                    local.set 9
                  end
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 5
                      i32.load offset=4
                      local.tee 6
                      local.get 5
                      i32.load
                      i32.ge_s
                      if  ;; label = @10
                        local.get 5
                        local.get 6
                        i32.const 1
                        i32.add
                        i32.const 0
                        call $fn_1472
                        i32.eqz
                        br_if 1 (;@9;)
                        local.get 5
                        i32.load offset=4
                        local.set 6
                      end
                      local.get 5
                      local.get 6
                      i32.const 1
                      i32.add
                      i32.store offset=4
                      local.get 5
                      i32.load offset=8
                      local.get 6
                      i32.const 4
                      i32.shl
                      i32.add
                      local.tee 6
                      local.get 0
                      i32.store16 offset=12
                      local.get 6
                      i32.const 0
                      i32.store offset=8
                      local.get 6
                      local.get 9
                      i32.store offset=4
                      local.get 6
                      local.get 10
                      i32.store
                      br 1 (;@8;)
                    end
                    i32.const 1858944
                    i32.const 810032
                    v128.load
                    v128.store
                  end
                  local.get 7
                  i32.const 1
                  i32.add
                  local.tee 7
                  local.get 1
                  i32.load offset=216
                  local.tee 6
                  i32.lt_u
                  br_if 0 (;@7;)
                end
              end
              local.get 5
              i32.load offset=4
              local.tee 0
              if  ;; label = @6
                local.get 5
                i32.load offset=8
                local.get 0
                i32.const 16
                i32.const 4571
                call $fn_4742
              end
              local.get 1
              i32.const 0
              local.get 5
              i32.atomic.rmw.cmpxchg offset=224
              i32.eqz
              br_if 2 (;@3;)
              local.get 5
              i32.load
              i32.const 1
              i32.sub
              i32.const -3
              i32.le_u
              if  ;; label = @6
                local.get 5
                i32.const 0
                i32.store offset=4
                local.get 5
                i32.load offset=8
                call $free
              end
              local.get 5
              i32.const 0
              i32.store offset=8
              local.get 5
              i64.const 0
              i64.store align=4
              local.get 5
              call $free
            end
            local.get 1
            i32.atomic.load offset=224
            local.tee 5
            i32.eqz
            br_if 0 (;@4;)
          end
        end
        i32.const 0
        local.set 0
        local.get 5
        i32.load offset=4
        local.tee 6
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 5
        i32.load offset=8
        local.set 7
        local.get 6
        i32.const 1
        i32.sub
        local.set 6
        i32.const 0
        local.set 5
        block  ;; label = @3
          loop  ;; label = @4
            block  ;; label = @5
              local.get 2
              local.get 7
              local.get 5
              local.get 6
              i32.add
              i32.const 1
              i32.shr_u
              local.tee 0
              i32.const 4
              i32.shl
              i32.add
              local.tee 9
              i32.load
              local.get 3
              local.get 9
              i32.load offset=4
              local.tee 9
              local.get 3
              local.get 9
              i32.lt_u
              select
              call $fn_273
              local.tee 10
              local.get 3
              local.get 9
              i32.sub
              local.get 10
              select
              local.tee 9
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 0
                i32.const 1
                i32.sub
                local.set 6
                br 1 (;@5;)
              end
              local.get 9
              i32.eqz
              br_if 2 (;@3;)
              local.get 0
              i32.const 1
              i32.add
              local.set 5
            end
            local.get 5
            local.get 6
            i32.le_s
            br_if 0 (;@4;)
          end
          i32.const 0
          local.set 0
          br 1 (;@2;)
        end
        local.get 7
        local.get 0
        i32.const 4
        i32.shl
        i32.add
        local.tee 5
        i32.load16_u offset=12
        local.set 0
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.load offset=52
              local.tee 2
              i32.const 810032
              i32.ne
              if  ;; label = @6
                local.get 2
                local.get 0
                local.get 1
                i32.load offset=216
                call $fn_1463
                local.set 0
                br 1 (;@5;)
              end
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 1
                    i32.load offset=172
                    br_table 0 (;@8;) 1 (;@7;) 2 (;@6;) 4 (;@4;)
                  end
                  local.get 0
                  i32.const 229
                  i32.lt_u
                  br_if 2 (;@5;)
                  i32.const 0
                  local.set 0
                  br 5 (;@2;)
                end
                block (result i32)  ;; label = @7
                  i32.const 0
                  local.set 1
                  i32.const 164
                  local.set 2
                  local.get 0
                  i32.const 65535
                  i32.and
                  local.set 3
                  block  ;; label = @8
                    loop  ;; label = @9
                      block  ;; label = @10
                        local.get 3
                        local.get 1
                        local.get 2
                        i32.add
                        i32.const 1
                        i32.shr_u
                        local.tee 0
                        i32.const 2
                        i32.shl
                        i32.const 773936
                        i32.add
                        i32.load16_u
                        local.tee 6
                        i32.lt_u
                        if  ;; label = @11
                          local.get 0
                          i32.const 1
                          i32.sub
                          local.set 2
                          br 1 (;@10;)
                        end
                        local.get 3
                        local.get 6
                        i32.eq
                        br_if 2 (;@8;)
                        local.get 0
                        i32.const 1
                        i32.add
                        local.set 1
                      end
                      local.get 1
                      local.get 2
                      i32.le_s
                      br_if 0 (;@9;)
                    end
                    i32.const 0
                    br 1 (;@7;)
                  end
                  local.get 0
                  i32.const 2
                  i32.shl
                  i32.const 773936
                  i32.add
                  i32.load8_u offset=2
                end
                local.set 0
                br 1 (;@5;)
              end
              block (result i32)  ;; label = @6
                i32.const 0
                local.set 1
                i32.const 85
                local.set 2
                local.get 0
                i32.const 65535
                i32.and
                local.set 3
                block  ;; label = @7
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 3
                      local.get 1
                      local.get 2
                      i32.add
                      i32.const 1
                      i32.shr_u
                      local.tee 0
                      i32.const 2
                      i32.shl
                      i32.const 774608
                      i32.add
                      i32.load16_u
                      local.tee 6
                      i32.lt_u
                      if  ;; label = @10
                        local.get 0
                        i32.const 1
                        i32.sub
                        local.set 2
                        br 1 (;@9;)
                      end
                      local.get 3
                      local.get 6
                      i32.eq
                      br_if 2 (;@7;)
                      local.get 0
                      i32.const 1
                      i32.add
                      local.set 1
                    end
                    local.get 1
                    local.get 2
                    i32.le_s
                    br_if 0 (;@8;)
                  end
                  i32.const 0
                  br 1 (;@6;)
                end
                local.get 0
                i32.const 2
                i32.shl
                i32.const 774608
                i32.add
                i32.load8_u offset=2
              end
              local.set 0
            end
            local.get 0
            br_if 1 (;@3;)
            local.get 5
            i32.load16_u offset=12
            local.set 0
          end
          local.get 0
          i32.const 65535
          i32.and
          i32.const 0
          local.set 0
          br_if 1 (;@2;)
        end
        local.get 4
        local.get 0
        i32.store
        i32.const 1
        local.set 0
      end
      local.get 8
      i32.const 32
      i32.add
      global.set 0
      local.get 0
    end)
  ;; Function 8327
  ;; Initial table slot: 4569
  (func $fn_8327 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 1
      i32.load
      local.tee 5
      i32.atomic.load offset=28
      local.tee 0
      br_if 0 (;@1;)
      local.get 5
      i32.const 28
      i32.add
      local.set 1
      loop  ;; label = @2
        local.get 5
        i32.load
        i32.eqz
        if  ;; label = @3
          i32.const 810032
          local.set 0
          br 2 (;@1;)
        end
        local.get 1
        call $fn_4784
        local.tee 0
        i32.eqz
        if  ;; label = @3
          i32.const 810032
          local.set 0
        end
        local.get 1
        i32.const 0
        local.get 0
        i32.atomic.rmw.cmpxchg
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        call $fn_4783
        local.get 1
        i32.atomic.load
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
      end
    end
    i32.const 0
    local.set 1
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        local.tee 6
        i32.const 131072
        i32.ne
        if  ;; label = @3
          local.get 6
          i32.const 65536
          i32.ne
          br_if 2 (;@1;)
          local.get 2
          i32.const 257
          i32.gt_u
          br_if 2 (;@1;)
          local.get 2
          i32.const 2
          i32.shl
          i32.const 777088
          i32.add
          local.tee 0
          i32.load offset=4
          local.get 0
          i32.load
          local.tee 1
          i32.const -1
          i32.xor
          i32.add
          local.set 0
          local.get 1
          i32.const 775232
          i32.add
          local.set 6
          br 1 (;@2;)
        end
        local.get 2
        local.get 0
        i32.load offset=8
        local.tee 6
        i32.load16_u align=1
        local.tee 7
        i32.const 8
        i32.shl
        local.get 7
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        i32.ge_u
        br_if 1 (;@1;)
        local.get 6
        local.get 2
        i32.const 1
        i32.shl
        i32.add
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
        local.tee 6
        i32.const 257
        i32.le_u
        if  ;; label = @3
          local.get 6
          i32.const 2
          i32.shl
          i32.const 777088
          i32.add
          local.tee 0
          i32.load offset=4
          local.get 0
          i32.load
          local.tee 1
          i32.const -1
          i32.xor
          i32.add
          local.set 0
          local.get 1
          i32.const 775232
          i32.add
          local.set 6
          br 1 (;@2;)
        end
        local.get 6
        i32.const 258
        i32.sub
        local.tee 6
        local.get 0
        i32.load offset=16
        i32.ge_u
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=24
        local.get 0
        i32.load offset=20
        local.get 6
        i32.const 2
        i32.shl
        i32.add
        i32.load
        i32.add
        local.tee 0
        i32.const 1
        i32.add
        local.set 6
        local.get 0
        i32.load8_u
        local.set 0
      end
      local.get 0
      i32.const 0
      i32.ne
      local.set 1
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.get 6
      local.get 4
      i32.const 1
      i32.sub
      local.tee 1
      local.get 0
      local.get 0
      local.get 1
      i32.gt_u
      select
      local.tee 0
      call $fn_1576
      local.get 0
      i32.add
      i32.const 0
      i32.store8
      i32.const 1
      local.set 1
    end
    local.get 1
    if (result i32)  ;; label = @1
      i32.const 1
    else
      block  ;; label = @2
        local.get 5
        i32.atomic.load offset=64
        local.tee 1
        br_if 0 (;@2;)
        local.get 5
        i32.const -64
        i32.sub
        local.set 0
        loop  ;; label = @3
          local.get 5
          i32.load
          i32.eqz
          if  ;; label = @4
            i32.const 810032
            local.set 1
            br 2 (;@2;)
          end
          local.get 0
          call $fn_1688
          local.tee 1
          i32.eqz
          if  ;; label = @4
            i32.const 810032
            local.set 1
          end
          local.get 0
          i32.const 0
          local.get 1
          i32.atomic.rmw.cmpxchg
          i32.eqz
          br_if 1 (;@2;)
          local.get 1
          call $fn_1687
          local.get 0
          i32.atomic.load
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
        end
      end
      i32.const 0
      local.set 6
      global.get 0
      i32.const 16
      i32.sub
      local.tee 0
      global.set 0
      block  ;; label = @2
        local.get 2
        local.get 1
        i32.load offset=216
        local.tee 5
        i32.ge_u
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=44
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=148
        i32.const -1
        i32.ne
        br_if 0 (;@2;)
        local.get 4
        if  ;; label = @3
          block (result i32)  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block (result i32)  ;; label = @7
                  local.get 1
                  i32.load offset=52
                  local.tee 7
                  i32.const 810032
                  i32.ne
                  if  ;; label = @8
                    local.get 7
                    local.get 2
                    local.get 5
                    i32.const 0
                    call $fn_1957
                    br 1 (;@7;)
                  end
                  i32.const 0
                  local.set 5
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 1
                        i32.load offset=172
                        br_table 0 (;@10;) 1 (;@9;) 2 (;@8;) 4 (;@6;)
                      end
                      local.get 2
                      i32.const 0
                      local.get 2
                      i32.const 229
                      i32.lt_u
                      select
                      local.set 5
                      br 3 (;@6;)
                    end
                    local.get 2
                    i32.const 165
                    i32.le_u
                    if (result i32)  ;; label = @9
                      local.get 2
                      i32.const 1
                      i32.shl
                      i32.const 773424
                      i32.add
                      i32.load16_u
                    else
                      i32.const 0
                    end
                    br 1 (;@7;)
                  end
                  local.get 2
                  i32.const 86
                  i32.le_u
                  if (result i32)  ;; label = @8
                    local.get 2
                    i32.const 1
                    i32.shl
                    i32.const 773760
                    i32.add
                    i32.load16_u
                  else
                    i32.const 0
                  end
                end
                local.tee 5
                i32.const 390
                i32.gt_u
                br_if 1 (;@5;)
              end
              local.get 5
              i32.const 2
              i32.shl
              i32.const 781568
              i32.add
              local.tee 1
              i32.load offset=4
              local.get 1
              i32.load
              local.tee 2
              i32.const -1
              i32.xor
              i32.add
              local.set 1
              local.get 2
              i32.const 778124
              i32.add
              br 1 (;@4;)
            end
            local.get 0
            i32.const 4
            i32.add
            local.get 1
            i32.load offset=64
            local.get 5
            i32.const 391
            i32.sub
            call $fn_639
            local.get 0
            i32.load offset=8
            local.set 1
            local.get 0
            i32.load offset=4
          end
          local.set 2
          local.get 1
          i32.eqz
          br_if 1 (;@2;)
          local.get 3
          local.get 2
          local.get 4
          i32.const 1
          i32.sub
          local.tee 2
          local.get 1
          local.get 1
          local.get 2
          i32.gt_u
          select
          local.tee 1
          call $fn_1576
          local.get 1
          i32.add
          i32.const 0
          i32.store8
        end
        i32.const 1
        local.set 6
      end
      local.get 0
      i32.const 16
      i32.add
      global.set 0
      local.get 6
    end)
  ;; Function 8328
  ;; Initial table slot: 4568
  (func $fn_8328 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 f32 f32 f32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 11
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load
      local.tee 8
      i32.atomic.load offset=156
      local.tee 4
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 8
        i32.load
        local.tee 1
        i32.eqz
        if  ;; label = @3
          i32.const 810032
          local.set 4
          br 2 (;@1;)
        end
        local.get 1
        call $fn_4788
        local.tee 4
        i32.eqz
        if  ;; label = @3
          i32.const 810032
          local.set 4
        end
        local.get 8
        i32.const 0
        local.get 4
        i32.atomic.rmw.cmpxchg offset=156
        i32.eqz
        br_if 1 (;@1;)
        local.get 4
        call $fn_1470
        local.get 8
        i32.atomic.load offset=156
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
      end
    end
    i32.const 1
    local.set 1
    block  ;; label = @1
      local.get 4
      local.get 0
      local.get 2
      local.get 3
      i32.const 1
      call $fn_4787
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 8
        i32.atomic.load offset=152
        local.tee 4
        br_if 0 (;@2;)
        local.get 8
        i32.const 152
        i32.add
        local.set 1
        loop  ;; label = @3
          local.get 8
          i32.load
          i32.eqz
          if  ;; label = @4
            i32.const 810032
            local.set 4
            br 2 (;@2;)
          end
          local.get 1
          call $fn_4790
          local.tee 4
          i32.eqz
          if  ;; label = @4
            i32.const 810032
            local.set 4
          end
          local.get 1
          i32.const 0
          local.get 4
          i32.atomic.rmw.cmpxchg
          i32.eqz
          br_if 1 (;@2;)
          local.get 4
          call $fn_4789
          local.get 1
          i32.atomic.load
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
        end
      end
      i32.const 1
      local.set 1
      local.get 4
      local.get 0
      local.get 2
      local.get 3
      i32.const 1
      call $fn_4786
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 8
        i32.atomic.load offset=144
        local.tee 4
        br_if 0 (;@2;)
        local.get 8
        i32.const 144
        i32.add
        local.set 5
        loop  ;; label = @3
          local.get 8
          i32.load
          i32.eqz
          if  ;; label = @4
            i32.const 810032
            local.set 4
            br 2 (;@2;)
          end
          local.get 5
          call $fn_4793
          local.tee 4
          i32.eqz
          if  ;; label = @4
            i32.const 810032
            local.set 4
          end
          local.get 5
          i32.const 0
          local.get 4
          i32.atomic.rmw.cmpxchg
          i32.eqz
          br_if 1 (;@2;)
          local.get 4
          call $fn_4792
          local.get 5
          i32.atomic.load
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
        end
      end
      i32.const 810032
      local.get 4
      i32.load
      local.tee 5
      i32.const 810032
      local.get 5
      select
      local.tee 5
      i32.load offset=12
      local.get 5
      i32.load offset=16
      i32.const 14
      i32.lt_u
      select
      local.tee 5
      i32.load16_u offset=2 align=1
      local.get 5
      i32.load16_u align=1
      i32.or
      if  ;; label = @2
        block  ;; label = @3
          local.get 4
          i32.atomic.load offset=4
          local.tee 6
          if  ;; label = @4
            local.get 4
            local.get 6
            i32.const 0
            i32.atomic.rmw.cmpxchg offset=4
            local.get 6
            i32.eq
            br_if 1 (;@3;)
          end
          i32.const 1
          i32.const 56
          call $fn_289
          local.set 6
        end
        local.get 6
        i32.eqz
        br_if 1 (;@1;)
        i32.const 810032
        local.get 4
        i32.load
        local.tee 5
        i32.const 810032
        local.get 5
        select
        local.tee 5
        i32.load offset=12
        local.get 5
        i32.load offset=16
        i32.const 14
        i32.lt_u
        select
        local.set 7
        global.get 0
        i32.const 32
        i32.sub
        local.tee 10
        global.set 0
        block (result i32)  ;; label = @3
          local.get 7
          i32.load16_u align=1
          i32.eqz
          if  ;; label = @4
            i32.const 1
            local.set 5
            i32.const 810032
            br 1 (;@3;)
          end
          block (result i32)  ;; label = @4
            i32.const 0
            local.get 7
            i32.load offset=30 align=1
            local.tee 5
            i32.eqz
            br_if 0 (;@4;)
            drop
            i32.const 810032
            local.get 5
            i32.eqz
            br_if 0 (;@4;)
            drop
            local.get 7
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
          end
          local.set 9
          block  ;; label = @4
            local.get 7
            i32.load16_u align=1
            i32.eqz
            br_if 0 (;@4;)
            local.get 7
            i32.load offset=26 align=1
            local.tee 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            i32.eqz
            if  ;; label = @5
              i32.const 810032
              local.set 12
              br 1 (;@4;)
            end
            local.get 7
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
            local.set 12
          end
          local.get 7
          i32.load16_u align=1
          i32.eqz
          local.set 5
          local.get 9
          i32.const 810032
          local.get 9
          select
        end
        local.set 9
        local.get 0
        i64.load offset=116 align=4
        local.set 13
        local.get 10
        i64.const 0
        i64.store offset=24
        local.get 10
        local.get 13
        i64.const 32
        i64.rotl
        i64.store offset=16
        local.get 10
        local.get 12
        i32.store offset=12
        local.get 10
        local.get 9
        i32.store offset=8
        block  ;; label = @3
          block (result i32)  ;; label = @4
            i32.const 810032
            local.get 5
            br_if 0 (;@4;)
            drop
            i32.const 810032
            local.get 7
            i32.load offset=22 align=1
            local.tee 5
            i32.eqz
            br_if 0 (;@4;)
            drop
            i32.const 810032
            local.get 5
            i32.eqz
            br_if 0 (;@4;)
            drop
            local.get 7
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
          end
          local.get 2
          local.get 3
          local.get 10
          i32.const 8
          i32.add
          call $fn_3138
          if  ;; label = @4
            local.get 0
            i64.load offset=80
            local.set 13
            local.get 3
            local.get 0
            i64.load offset=88
            local.tee 14
            local.get 3
            i32.load offset=4
            local.tee 5
            i64.extend_i32_u
            i64.extend16_s
            i64.mul
            i64.const 32768
            i64.add
            i64.const 16
            i64.shr_u
            i32.wrap_i64
            f32.convert_i32_s
            f32.const 0x1p-1 (;=0.5;)
            f32.add
            f32.floor
            i32.trunc_sat_f32_s
            local.tee 7
            i32.store offset=4
            local.get 3
            local.get 13
            local.get 3
            i32.load
            local.tee 9
            i64.extend_i32_u
            i64.extend16_s
            i64.mul
            i64.const 32768
            i64.add
            i64.const 16
            i64.shr_u
            i32.wrap_i64
            f32.convert_i32_s
            f32.const 0x1p-1 (;=0.5;)
            f32.add
            f32.floor
            i32.trunc_sat_f32_s
            local.tee 12
            i32.store
            local.get 3
            local.get 14
            local.get 5
            local.get 3
            i32.load offset=12
            i32.add
            i64.extend_i32_u
            i64.extend16_s
            i64.mul
            i64.const 32768
            i64.add
            i64.const 16
            i64.shr_u
            i32.wrap_i64
            f32.convert_i32_s
            f32.const 0x1p-1 (;=0.5;)
            f32.add
            f32.floor
            local.get 7
            f32.convert_i32_s
            f32.sub
            i32.trunc_sat_f32_s
            i32.store offset=12
            local.get 3
            local.get 13
            local.get 9
            local.get 3
            i32.load offset=8
            i32.add
            i64.extend_i32_u
            i64.extend16_s
            i64.mul
            i64.const 32768
            i64.add
            i64.const 16
            i64.shr_u
            i32.wrap_i64
            f32.convert_i32_s
            f32.const 0x1p-1 (;=0.5;)
            f32.add
            f32.floor
            local.get 12
            f32.convert_i32_s
            f32.sub
            i32.trunc_sat_f32_s
            i32.store offset=8
            i32.const 1
            local.set 7
            br 1 (;@3;)
          end
          call $fn_4823
          local.set 5
          local.get 6
          i32.const 20
          i32.add
          local.tee 9
          call $fn_4732
          local.get 7
          local.get 0
          local.get 2
          local.get 5
          local.get 9
          i32.const 0
          i32.const 0
          i32.const 1
          local.get 6
          call $fn_3142
          local.set 7
          block  ;; label = @4
            local.get 6
            i32.load offset=48
            local.tee 5
            i32.eqz
            if  ;; label = @5
              i32.const 1858944
              local.tee 5
              i32.const 810032
              v128.load
              v128.store
              i32.const 1858960
              i32.const 810048
              i32.load
              i32.store
              br 1 (;@4;)
            end
            local.get 6
            i32.load offset=52
            local.get 5
            i32.const 20
            i32.mul
            i32.add
            i32.const 20
            i32.sub
            local.set 5
          end
          local.get 5
          f32.load offset=4
          local.tee 15
          local.get 5
          f32.load offset=12
          local.tee 16
          f32.gt
          if  ;; label = @4
            local.get 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store align=4
            br 1 (;@3;)
          end
          local.get 3
          local.get 15
          f32x4.splat
          local.get 5
          f32.load offset=16
          local.tee 17
          f32x4.replace_lane 1
          local.get 16
          local.get 15
          f32.sub
          f32x4.replace_lane 2
          local.get 5
          f32.load offset=8
          local.get 17
          f32.sub
          f32x4.replace_lane 3
          i32x4.trunc_sat_f32x4_s
          v128.store align=4
        end
        local.get 10
        i32.const 32
        i32.add
        global.set 0
        local.get 4
        local.get 6
        call $fn_4791
        local.get 7
        br_if 1 (;@1;)
      end
      block  ;; label = @2
        local.get 8
        i32.atomic.load offset=92
        local.tee 4
        br_if 0 (;@2;)
        local.get 8
        i32.const 92
        i32.add
        local.set 5
        loop  ;; label = @3
          local.get 8
          i32.load
          i32.eqz
          if  ;; label = @4
            i32.const 810032
            local.set 4
            br 2 (;@2;)
          end
          local.get 5
          call $fn_3144
          local.tee 4
          i32.eqz
          if  ;; label = @4
            i32.const 810032
            local.set 4
          end
          local.get 5
          i32.const 0
          local.get 4
          i32.atomic.rmw.cmpxchg
          i32.eqz
          br_if 1 (;@2;)
          local.get 4
          call $fn_3143
          local.get 5
          i32.atomic.load
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
        end
      end
      i32.const 0
      local.set 7
      global.get 0
      i32.const 144
      i32.sub
      local.tee 6
      global.set 0
      block  ;; label = @2
        i32.const 810032
        local.get 4
        i32.load
        local.tee 5
        i32.const 810032
        local.get 5
        select
        local.tee 5
        i32.load offset=12
        local.get 5
        i32.load offset=16
        i32.const 24
        i32.lt_u
        select
        i32.load16_u align=1
        i32.eqz
        br_if 0 (;@2;)
        local.get 6
        v128.const i32x4 0x00000000 0x00000000 0xbf800000 0xbf800000
        v128.store offset=48
        block  ;; label = @3
          local.get 4
          i32.atomic.load offset=4
          local.tee 5
          if  ;; label = @4
            local.get 4
            local.get 5
            i32.const 0
            i32.atomic.rmw.cmpxchg offset=4
            local.get 5
            i32.eq
            br_if 1 (;@3;)
          end
          i32.const 1
          i32.const 132
          call $fn_289
          local.set 5
        end
        i32.const 1
        local.set 7
        local.get 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.load
        local.tee 7
        i32.const 810032
        local.get 7
        select
        local.tee 7
        i32.load offset=12
        local.set 10
        local.get 7
        i32.load offset=16
        local.set 9
        i32.const 0
        local.set 7
        local.get 6
        i32.const 0
        i32.store offset=128
        local.get 6
        i64.const 0
        i64.store offset=120 align=4
        local.get 6
        i32.const 0
        i32.store offset=112
        local.get 6
        i64.const 274877908992
        i64.store offset=132 align=4
        local.get 6
        local.get 6
        i32.const 48
        i32.add
        i32.store offset=116
        local.get 6
        local.get 5
        i32.store offset=140
        local.get 6
        local.get 0
        i32.store offset=108
        local.get 0
        i64.load offset=116 align=4
        local.set 13
        local.get 6
        i32.const 0
        i32.store offset=104
        local.get 6
        i64.const 0
        i64.store offset=80
        local.get 6
        i32.const 0
        i32.store offset=40
        local.get 6
        i64.const 0
        i64.store offset=24
        local.get 6
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x3f800000
        v128.store offset=64
        local.get 6
        local.get 13
        i64.const 32
        i64.rotl
        local.tee 13
        i64.store offset=32
        local.get 6
        local.get 13
        i64.store offset=96 align=4
        local.get 6
        local.get 6
        v128.load offset=64
        v128.store offset=8 align=8
        i32.const 810032
        local.get 10
        local.get 9
        i32.const 24
        i32.lt_u
        select
        local.get 6
        i32.const 108
        i32.add
        local.get 2
        local.get 6
        i32.const 32
        i32.add
        local.get 6
        i32.const 8
        i32.add
        i32.const -1
        i32.const 0
        call $fn_3146
        local.get 4
        i32.const 0
        local.get 5
        i32.atomic.rmw.cmpxchg offset=4
        if  ;; label = @3
          local.get 5
          i32.const 24
          i32.add
          call $via_font_collection_clear_caches_852
          drop
          local.get 5
          i32.load offset=12
          i32.const 1
          i32.sub
          i32.const -3
          i32.le_u
          if  ;; label = @4
            local.get 5
            i32.const 0
            i32.store offset=16
            local.get 5
            i32.load offset=20
            call $free
          end
          local.get 5
          i32.const 0
          i32.store offset=20
          local.get 5
          i64.const 0
          i64.store offset=12 align=4
          local.get 5
          i32.load
          i32.const 1
          i32.sub
          i32.const -3
          i32.le_u
          if  ;; label = @4
            local.get 5
            i32.const 0
            i32.store offset=4
            local.get 5
            i32.load offset=8
            call $free
          end
          local.get 5
          i32.const 0
          i32.store offset=8
          local.get 5
          i64.const 0
          i64.store align=4
          local.get 5
          call $free
        end
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=28
        local.set 9
        local.get 6
        f32.load offset=56
        local.set 15
        local.get 6
        f32.load offset=48
        local.set 16
        local.get 3
        local.get 6
        f32.load offset=52
        f32.const 0x1p-1 (;=0.5;)
        f32.add
        f32.floor
        i32.trunc_sat_f32_s
        local.tee 4
        local.get 6
        f32.load offset=60
        f32.const 0x1p-1 (;=0.5;)
        f32.add
        f32.floor
        i32.trunc_sat_f32_s
        local.tee 5
        local.get 0
        i32.load offset=32
        i32.const 0
        i32.lt_s
        local.tee 12
        select
        i32.store offset=4
        local.get 3
        local.get 15
        f32.const 0x1p-1 (;=0.5;)
        f32.add
        f32.floor
        i32.trunc_sat_f32_s
        local.tee 7
        local.get 16
        f32.const 0x1p-1 (;=0.5;)
        f32.add
        f32.floor
        i32.trunc_sat_f32_s
        local.tee 10
        local.get 9
        i32.const 0
        i32.lt_s
        local.tee 9
        select
        i32.store
        local.get 3
        local.get 5
        local.get 4
        i32.sub
        local.get 4
        local.get 5
        i32.sub
        local.get 12
        select
        i32.store offset=12
        local.get 3
        local.get 10
        local.get 7
        i32.sub
        local.get 7
        local.get 10
        i32.sub
        local.get 9
        select
        i32.store offset=8
        i32.const 1
        local.set 7
      end
      local.get 6
      i32.const 144
      i32.add
      global.set 0
      local.get 7
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 8
        i32.atomic.load offset=60
        local.tee 6
        br_if 0 (;@2;)
        local.get 8
        i32.const 60
        i32.add
        local.set 1
        loop  ;; label = @3
          local.get 8
          i32.load
          i32.eqz
          if  ;; label = @4
            i32.const 810032
            local.set 6
            br 2 (;@2;)
          end
          local.get 1
          call $fn_1469
          local.tee 6
          i32.eqz
          if  ;; label = @4
            i32.const 810032
            local.set 6
          end
          local.get 1
          i32.const 0
          local.get 6
          i32.atomic.rmw.cmpxchg
          i32.eqz
          br_if 1 (;@2;)
          local.get 6
          call $fn_1468
          local.get 1
          i32.atomic.load
          local.tee 6
          i32.eqz
          br_if 0 (;@3;)
        end
      end
      i32.const 1
      local.set 1
      local.get 0
      i32.load offset=120
      local.set 5
      i32.const 0
      local.set 4
      local.get 0
      i32.load8_u offset=112
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.load offset=116
        local.set 4
      end
      local.get 11
      i32.const 0
      i32.store offset=28
      local.get 11
      i32.const 0
      i32.store offset=16
      local.get 11
      local.get 4
      i32.store offset=24
      local.get 11
      local.get 5
      i32.store offset=20
      local.get 11
      local.get 11
      i64.load offset=20 align=4
      i64.store offset=8
      local.get 6
      local.get 0
      local.get 2
      local.get 3
      local.get 11
      i32.const 8
      i32.add
      call $fn_4785
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 8
        i32.atomic.load offset=68
        local.tee 4
        br_if 0 (;@2;)
        local.get 8
        i32.const 68
        i32.add
        local.set 5
        loop  ;; label = @3
          local.get 8
          i32.load
          i32.eqz
          if  ;; label = @4
            i32.const 810032
            local.set 4
            br 2 (;@2;)
          end
          local.get 5
          call $fn_2383
          local.tee 4
          i32.eqz
          if  ;; label = @4
            i32.const 810032
            local.set 4
          end
          local.get 5
          i32.const 0
          local.get 4
          i32.atomic.rmw.cmpxchg
          i32.eqz
          br_if 1 (;@2;)
          local.get 4
          call $fn_2382
          local.get 5
          i32.atomic.load
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
        end
      end
      local.get 4
      local.get 0
      local.get 2
      local.get 3
      call $fn_4816
      br_if 0 (;@1;)
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 8
          i32.const -64
          i32.sub
          local.tee 4
          i32.atomic.load
          local.tee 1
          br_if 0 (;@3;)
          local.get 4
          i32.const -64
          i32.add
          local.set 5
          loop  ;; label = @4
            i32.const 810032
            local.get 5
            i32.load
            i32.eqz
            br_if 2 (;@2;)
            drop
            local.get 4
            call $fn_1688
            local.tee 1
            i32.eqz
            if  ;; label = @5
              i32.const 810032
              local.set 1
            end
            local.get 4
            i32.const 0
            local.get 1
            i32.atomic.rmw.cmpxchg
            i32.eqz
            br_if 1 (;@3;)
            local.get 1
            call $fn_1687
            local.get 4
            i32.atomic.load
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
          end
        end
        local.get 1
      end
      local.get 0
      local.get 2
      local.get 3
      call $fn_4798
      local.set 1
    end
    local.get 11
    i32.const 32
    i32.add
    global.set 0
    local.get 1)
  ;; Function 8329
  ;; Initial table slot: 4567
  (func $fn_8329 (type 15) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=24
      local.tee 11
      i32.atomic.load offset=200
      local.tee 1
      br_if 0 (;@1;)
      local.get 11
      i32.const 200
      i32.add
      local.set 7
      loop  ;; label = @2
        local.get 11
        i32.load offset=56
        i32.eqz
        if  ;; label = @3
          i32.const 810032
          local.set 1
          br 2 (;@1;)
        end
        local.get 7
        call $fn_4793
        local.tee 1
        i32.eqz
        if  ;; label = @3
          i32.const 810032
          local.set 1
        end
        local.get 7
        i32.const 0
        local.get 1
        i32.atomic.rmw.cmpxchg
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        call $fn_4792
        local.get 7
        i32.atomic.load
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      i32.const 810032
      local.get 1
      i32.load
      local.tee 7
      i32.const 810032
      local.get 7
      select
      local.tee 7
      i32.load offset=12
      local.get 7
      i32.load offset=16
      i32.const 14
      i32.lt_u
      select
      local.tee 7
      i32.load16_u offset=2 align=1
      local.get 7
      i32.load16_u align=1
      i32.or
      if  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.atomic.load offset=4
          local.tee 7
          if  ;; label = @4
            local.get 1
            local.get 7
            i32.const 0
            i32.atomic.rmw.cmpxchg offset=4
            local.get 7
            i32.eq
            br_if 1 (;@3;)
          end
          i32.const 1
          i32.const 56
          call $fn_289
          local.set 7
        end
        local.get 7
        i32.eqz
        if  ;; label = @3
          i32.const 1
          return
        end
        i32.const 1
        local.set 11
        i32.const 810032
        local.get 1
        i32.load
        local.tee 8
        i32.const 810032
        local.get 8
        select
        local.tee 8
        i32.load offset=12
        local.get 8
        i32.load offset=16
        i32.const 14
        i32.lt_u
        select
        local.get 0
        local.get 2
        local.get 3
        local.get 4
        local.get 5
        local.get 6
        i32.const 1
        local.get 7
        call $fn_3142
        local.get 1
        local.get 7
        call $fn_4791
        br_if 1 (;@1;)
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=24
        local.tee 13
        i32.atomic.load offset=216
        local.tee 1
        br_if 0 (;@2;)
        local.get 13
        i32.const 216
        i32.add
        local.set 8
        loop  ;; label = @3
          local.get 13
          i32.load offset=56
          i32.eqz
          if  ;; label = @4
            i32.const 810032
            local.set 1
            br 2 (;@2;)
          end
          local.get 8
          i32.const 160
          i32.sub
          i32.load
          local.set 6
          i32.const 1
          i32.const 16
          call $fn_289
          local.tee 1
          if  ;; label = @4
            global.get 0
            i32.const 48
            i32.sub
            local.tee 5
            global.set 0
            local.get 1
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store align=4
            local.get 5
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=8 align=8
            local.get 5
            i64.const 0
            i64.store offset=21 align=1
            local.get 5
            i64.const 0
            i64.store
            local.get 5
            i32.const 0
            i32.store offset=32
            local.get 5
            i32.const 0
            i32.store8 offset=41
            local.get 6
            call $fn_324
            local.set 7
            local.get 5
            i32.const 1
            i32.store8 offset=40
            local.get 5
            local.get 7
            i32.store offset=36
            local.get 1
            block (result i32)  ;; label = @5
              block  ;; label = @6
                local.get 6
                i32.const 1398163232
                call $fn_288
                local.tee 11
                local.tee 6
                i32.eqz
                br_if 0 (;@6;)
                local.get 6
                i32.atomic.load
                i32.eqz
                br_if 0 (;@6;)
                local.get 6
                i32.const 1
                i32.atomic.rmw.add
                drop
              end
              local.get 5
              i32.const 0
              i32.store8 offset=28
              local.get 5
              local.get 6
              i32.store offset=32
              block  ;; label = @6
                local.get 6
                i32.eqz
                if  ;; label = @7
                  local.get 5
                  i32.load offset=4
                  local.set 7
                  local.get 5
                  i32.load offset=8
                  local.set 10
                  br 1 (;@6;)
                end
                local.get 5
                local.get 6
                i32.load offset=12
                local.tee 7
                i32.store offset=4
                local.get 5
                local.get 7
                local.get 6
                i32.load offset=16
                i32.add
                local.tee 10
                i32.store offset=8
              end
              local.get 5
              local.get 10
              local.get 7
              i32.sub
              local.tee 12
              i32.store offset=12
              local.get 5
              i32.const 0
              i32.store offset=24
              local.get 5
              i32.const 0
              i32.store
              local.get 5
              local.get 12
              i32.const 67108863
              i32.gt_u
              if (result i32)  ;; label = @6
                i32.const 1073741823
              else
                i32.const 1073741823
                i32.const 16384
                local.get 12
                i32.const 6
                i32.shl
                local.tee 9
                local.get 9
                i32.const 16384
                i32.le_u
                select
                local.tee 9
                local.get 9
                i32.const 1073741823
                i32.ge_u
                select
              end
              i32.store offset=16
              local.get 7
              i32.eqz
              if  ;; label = @6
                local.get 6
                call $via_font_collection_clear_caches_210
                local.get 5
                i32.const 0
                i32.store offset=32
                local.get 5
                i32.const 0
                i32.store offset=12
                local.get 5
                i64.const 0
                i64.store offset=4 align=4
                local.get 11
                br 1 (;@5;)
              end
              block  ;; label = @6
                block  ;; label = @7
                  local.get 12
                  i32.const 10
                  i32.lt_u
                  br_if 0 (;@7;)
                  local.get 12
                  local.get 7
                  i32.load offset=2 align=1
                  local.tee 9
                  if (result i32)  ;; label = @8
                    local.get 7
                    local.get 9
                    i32.const 24
                    i32.shl
                    local.get 9
                    i32.const 65280
                    i32.and
                    i32.const 8
                    i32.shl
                    i32.or
                    local.get 9
                    i32.const 8
                    i32.shr_u
                    i32.const 65280
                    i32.and
                    local.get 9
                    i32.const 24
                    i32.shr_u
                    i32.or
                    i32.or
                    i32.add
                  else
                    i32.const 810032
                  end
                  local.tee 9
                  local.get 7
                  i32.sub
                  i32.lt_u
                  br_if 0 (;@7;)
                  local.get 10
                  local.get 9
                  i32.sub
                  i32.const 2
                  i32.lt_u
                  br_if 0 (;@7;)
                  local.get 5
                  i32.load offset=12
                  local.get 9
                  i32.const 2
                  i32.add
                  local.tee 7
                  local.get 5
                  i32.load offset=4
                  i32.sub
                  i32.lt_u
                  if  ;; label = @8
                    local.get 5
                    i32.load offset=32
                    local.set 6
                    br 1 (;@7;)
                  end
                  local.get 5
                  i32.load offset=32
                  local.set 6
                  local.get 9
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
                  i32.const 12
                  i32.mul
                  local.tee 12
                  local.get 5
                  i32.load offset=8
                  local.get 7
                  i32.sub
                  i32.gt_u
                  br_if 0 (;@7;)
                  local.get 5
                  local.get 5
                  i32.load offset=16
                  local.get 12
                  i32.sub
                  local.tee 7
                  i32.store offset=16
                  local.get 6
                  call $via_font_collection_clear_caches_210
                  local.get 5
                  i32.const 0
                  i32.store offset=32
                  local.get 5
                  i32.const 0
                  i32.store offset=12
                  local.get 5
                  i64.const 0
                  i64.store offset=4 align=4
                  local.get 7
                  i32.const 0
                  i32.le_s
                  br_if 1 (;@6;)
                  local.get 11
                  i32.atomic.load8_u offset=4
                  i32.const 1
                  i32.and
                  if  ;; label = @8
                    local.get 11
                    i32.const 0
                    i32.atomic.store8 offset=4
                  end
                  local.get 11
                  br 2 (;@5;)
                end
                local.get 6
                call $via_font_collection_clear_caches_210
                local.get 5
                i32.const 0
                i32.store offset=32
                local.get 5
                i32.const 0
                i32.store offset=12
                local.get 5
                i64.const 0
                i64.store offset=4 align=4
              end
              local.get 11
              call $via_font_collection_clear_caches_210
              i32.const 810032
            end
            local.tee 6
            i32.store
            local.get 5
            i32.load offset=32
            local.tee 7
            if  ;; label = @5
              local.get 7
              call $via_font_collection_clear_caches_210
              local.get 1
              i32.load
              local.set 6
            end
            local.get 1
            i32.const 0
            i32.store offset=12
            local.get 1
            i64.const 0
            i64.store offset=4 align=4
            block  ;; label = @5
              i32.const 810032
              local.get 6
              i32.const 810032
              local.get 6
              select
              local.tee 6
              i32.load offset=12
              local.get 6
              i32.load offset=16
              i32.const 10
              i32.lt_u
              select
              local.tee 7
              i32.load offset=2 align=1
              local.tee 6
              i32.eqz
              br_if 0 (;@5;)
              local.get 7
              local.get 6
              i32.const 24
              i32.shl
              local.get 6
              i32.const 65280
              i32.and
              i32.const 8
              i32.shl
              i32.or
              local.get 6
              i32.const 8
              i32.shr_u
              i32.const 65280
              i32.and
              local.get 6
              i32.const 24
              i32.shr_u
              i32.or
              i32.or
              i32.add
              i32.load16_u align=1
              local.tee 7
              i32.eqz
              br_if 0 (;@5;)
              block  ;; label = @6
                local.get 1
                i32.const 4
                i32.add
                local.tee 6
                local.get 7
                i32.const 8
                i32.shl
                local.get 7
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                local.tee 7
                i32.const 0
                call $fn_242
                if  ;; label = @7
                  block  ;; label = @8
                    local.get 7
                    local.get 1
                    i32.load offset=8
                    local.tee 6
                    i32.le_u
                    br_if 0 (;@8;)
                    local.get 7
                    local.get 6
                    i32.sub
                    i32.const 2
                    i32.shl
                    local.tee 11
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 1
                    i32.load offset=12
                    local.get 6
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.const 0
                    local.get 11
                    memory.fill
                  end
                  local.get 1
                  local.get 7
                  i32.store offset=8
                  br 1 (;@6;)
                end
                local.get 6
                i32.const 0
                i32.const 0
                call $fn_242
                if  ;; label = @7
                  local.get 6
                  i32.load offset=4
                  drop
                  local.get 6
                  i32.const 0
                  i32.store offset=4
                end
                local.get 1
                i32.load offset=8
                i32.eqz
                br_if 1 (;@5;)
              end
              i32.const 0
              local.set 6
              loop  ;; label = @6
                local.get 1
                i32.load offset=12
                local.get 6
                i32.const 2
                i32.shl
                i32.add
                i32.const 0
                i32.atomic.store
                local.get 6
                i32.const 1
                i32.add
                local.tee 6
                local.get 1
                i32.load offset=8
                i32.lt_u
                br_if 0 (;@6;)
              end
            end
            local.get 5
            i32.const 48
            i32.add
            global.set 0
          end
          block  ;; label = @4
            local.get 1
            if  ;; label = @5
              local.get 8
              i32.const 0
              local.get 1
              i32.atomic.rmw.cmpxchg
              i32.eqz
              br_if 3 (;@2;)
              local.get 1
              i32.const 810032
              i32.eq
              br_if 1 (;@4;)
              local.get 1
              call $via_font_collection_clear_caches_4871
              br 1 (;@4;)
            end
            local.get 8
            i32.const 0
            i32.const 810032
            local.tee 1
            i32.atomic.rmw.cmpxchg
            i32.eqz
            br_if 2 (;@2;)
          end
          local.get 8
          i32.atomic.load
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
        end
      end
      i32.const 1
      local.set 11
      i32.const 0
      local.set 7
      block  ;; label = @2
        i32.const 810032
        local.get 1
        i32.load
        local.tee 8
        i32.const 810032
        local.get 8
        select
        local.tee 1
        i32.load offset=12
        local.get 1
        i32.load offset=16
        i32.const 10
        i32.lt_u
        select
        local.tee 5
        i32.load offset=2 align=1
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        block (result i32)  ;; label = @3
          i32.const 810032
          local.get 5
          local.get 1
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
          local.tee 9
          i32.add
          local.tee 5
          i32.load16_u align=1
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          drop
          local.get 5
          i32.const 2
          i32.add
          local.set 12
          local.get 1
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
          local.set 1
          i32.const 0
          local.set 5
          loop  ;; label = @4
            block  ;; label = @5
              local.get 12
              local.get 1
              local.get 5
              i32.add
              i32.const 1
              i32.shr_u
              local.tee 6
              i32.const 12
              i32.mul
              i32.add
              local.tee 10
              i32.load16_u align=1
              local.tee 13
              i32.const 8
              i32.shl
              local.get 13
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              local.get 2
              i32.le_u
              if  ;; label = @6
                local.get 10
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
                local.get 2
                i32.lt_u
                if  ;; label = @7
                  local.get 6
                  i32.const 1
                  i32.add
                  local.set 5
                  br 2 (;@5;)
                end
                local.get 12
                local.get 6
                i32.const 12
                i32.mul
                i32.add
                br 3 (;@3;)
              end
              local.get 6
              i32.const 1
              i32.sub
              local.set 1
            end
            local.get 1
            local.get 5
            i32.ge_s
            br_if 0 (;@4;)
          end
          i32.const 810032
        end
        local.set 5
        local.get 8
        local.get 5
        i32.load offset=4 align=1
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
        local.get 9
        i32.add
        local.get 5
        i32.load offset=8 align=1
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
        call $fn_1698
        local.tee 1
        i32.const 810032
        i32.eq
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=40
        local.set 5
        local.get 3
        local.get 4
        local.get 1
        i32.const 0
        i32.const 0
        i32.const 1937139488
        f32.const 0x0p+0 (;=0;)
        i32.const 0
        local.get 3
        i32.load offset=68
        local.tee 6
        if (result i32)  ;; label = @3
          local.get 6
          i32.load offset=28
        else
          i32.const 0
        end
        local.get 5
        call_indirect (type 81)
        local.get 1
        call $via_font_collection_clear_caches_210
        i32.const 0
        i32.ne
        local.set 7
      end
      local.get 7
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load offset=24
        local.tee 6
        i32.atomic.load offset=208
        local.tee 1
        br_if 0 (;@2;)
        local.get 6
        i32.const 208
        i32.add
        local.set 5
        loop  ;; label = @3
          local.get 6
          i32.load offset=56
          i32.eqz
          if  ;; label = @4
            i32.const 810032
            local.set 1
            br 2 (;@2;)
          end
          local.get 5
          call $fn_4790
          local.tee 1
          i32.eqz
          if  ;; label = @4
            i32.const 810032
            local.set 1
          end
          local.get 5
          i32.const 0
          local.get 1
          i32.atomic.rmw.cmpxchg
          i32.eqz
          br_if 1 (;@2;)
          local.get 1
          call $fn_4789
          local.get 5
          i32.atomic.load
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
        end
      end
      global.get 0
      i32.const 32
      i32.sub
      local.tee 9
      global.set 0
      block  ;; label = @2
        i32.const 810032
        local.get 1
        i32.load offset=4
        local.tee 5
        i32.const 810032
        local.get 5
        select
        local.tee 5
        i32.load offset=12
        local.get 5
        i32.load offset=16
        i32.const 4
        i32.lt_u
        select
        i32.load16_u align=1
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 6
          br 1 (;@2;)
        end
        local.get 9
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=16 align=8
        local.get 0
        i32.load offset=128
        local.tee 5
        i32.load offset=80
        local.set 7
        i32.const 0
        local.set 6
        local.get 0
        local.get 0
        i32.load offset=132
        local.get 2
        local.get 9
        i32.const 16
        i32.add
        local.get 5
        i32.load offset=12
        local.tee 5
        if (result i32)  ;; label = @3
          local.get 5
          i32.load offset=60
        else
          i32.const 0
        end
        local.get 7
        call_indirect (type 10)
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 0
        local.get 2
        local.get 9
        i32.const 0
        call $fn_4786
        i32.eqz
        br_if 0 (;@2;)
        block (result i32)  ;; label = @3
          block  ;; label = @4
            i32.const 810032
            local.tee 5
            local.get 1
            local.tee 12
            i32.load
            local.tee 1
            i32.const 810032
            local.get 1
            select
            local.tee 1
            i32.load offset=12
            local.get 1
            i32.load offset=16
            i32.const 8
            i32.lt_u
            select
            local.tee 10
            i32.load offset=4 align=1
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=100
            local.set 7
            local.get 0
            i32.load offset=96
            local.set 8
            local.get 10
            i32.const 8
            i32.add
            local.tee 13
            i32.const 810032
            local.get 10
            i32.load offset=4 align=1
            select
            local.set 15
            i32.const 0
            local.set 5
            local.get 1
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
            local.tee 16
            i32.const 2
            i32.ge_u
            if  ;; label = @5
              local.get 8
              local.get 7
              local.get 7
              local.get 8
              i32.lt_u
              select
              local.tee 1
              i32.const 1073741824
              local.get 1
              select
              local.set 14
              local.get 10
              i32.load8_u offset=52
              local.tee 1
              local.get 15
              i32.load8_u offset=45
              local.tee 7
              local.get 1
              local.get 7
              i32.gt_u
              select
              local.set 7
              i32.const 1
              local.set 1
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 10
                  i32.load offset=4 align=1
                  local.tee 8
                  i32.const 24
                  i32.shl
                  local.get 8
                  i32.const 65280
                  i32.and
                  i32.const 8
                  i32.shl
                  i32.or
                  local.get 8
                  i32.const 8
                  i32.shr_u
                  i32.const 65280
                  i32.and
                  local.get 8
                  i32.const 24
                  i32.shr_u
                  i32.or
                  i32.or
                  local.tee 8
                  local.get 1
                  i32.le_u
                  if (result i32)  ;; label = @8
                    i32.const 810032
                  else
                    local.get 10
                    i32.load offset=4 align=1
                    local.tee 8
                    i32.const 24
                    i32.shl
                    local.get 8
                    i32.const 65280
                    i32.and
                    i32.const 8
                    i32.shl
                    i32.or
                    local.get 8
                    i32.const 8
                    i32.shr_u
                    i32.const 65280
                    i32.and
                    local.get 8
                    i32.const 24
                    i32.shr_u
                    i32.or
                    i32.or
                    local.set 8
                    local.get 13
                    local.get 1
                    i32.const 48
                    i32.mul
                    i32.add
                  end
                  i32.load8_u offset=44
                  local.tee 15
                  i32.const 810032
                  local.get 13
                  local.get 1
                  i32.const 48
                  i32.mul
                  i32.add
                  local.get 1
                  local.get 8
                  i32.ge_u
                  select
                  i32.load8_u offset=45
                  local.tee 8
                  local.get 8
                  local.get 15
                  i32.lt_u
                  select
                  local.tee 8
                  local.get 14
                  i32.ge_u
                  local.get 7
                  local.get 8
                  i32.gt_u
                  i32.and
                  i32.eqz
                  if  ;; label = @8
                    local.get 7
                    local.get 14
                    i32.ge_u
                    br_if 1 (;@7;)
                    local.get 7
                    local.get 8
                    i32.ge_u
                    br_if 1 (;@7;)
                  end
                  local.get 1
                  local.set 5
                  local.get 8
                  local.set 7
                end
                local.get 1
                i32.const 1
                i32.add
                local.tee 1
                local.get 16
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 10
            i32.load offset=4 align=1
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
            local.get 5
            i32.le_u
            if  ;; label = @5
              i32.const 810032
              local.set 5
              br 1 (;@4;)
            end
            local.get 10
            local.get 5
            i32.const 48
            i32.mul
            i32.add
            i32.const 8
            i32.add
            local.set 5
          end
          block  ;; label = @4
            local.get 5
            i32.load offset=8 align=1
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            i32.load align=1
            local.tee 7
            i32.const 24
            i32.shl
            local.get 7
            i32.const 65280
            i32.and
            i32.const 8
            i32.shl
            i32.or
            local.get 7
            i32.const 8
            i32.shr_u
            i32.const 65280
            i32.and
            local.get 7
            i32.const 24
            i32.shr_u
            i32.or
            i32.or
            i32.const 810032
            local.get 12
            i32.load
            local.tee 7
            i32.const 810032
            local.get 7
            select
            local.tee 7
            i32.load offset=12
            local.get 7
            i32.load offset=16
            i32.const 8
            i32.lt_u
            select
            i32.add
            local.set 7
            local.get 1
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
            local.set 10
            i32.const 0
            local.set 1
            loop  ;; label = @5
              block  ;; label = @6
                local.get 7
                local.get 1
                i32.const 3
                i32.shl
                i32.add
                local.tee 8
                i32.load16_u align=1
                local.tee 13
                i32.const 8
                i32.shl
                local.get 13
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                local.tee 13
                local.get 2
                i32.le_u
                if  ;; label = @7
                  local.get 2
                  local.get 8
                  i32.load16_u offset=2 align=1
                  local.tee 14
                  i32.const 8
                  i32.shl
                  local.get 14
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.const 65535
                  i32.and
                  i32.le_u
                  br_if 1 (;@6;)
                end
                local.get 10
                local.get 1
                i32.const 1
                i32.add
                local.tee 1
                i32.ne
                br_if 1 (;@5;)
                br 2 (;@4;)
              end
            end
            local.get 5
            i32.load8_u offset=44
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            i32.load8_u offset=45
            i32.eqz
            br_if 0 (;@4;)
            local.get 8
            i32.load offset=4 align=1
            local.tee 1
            if (result i32)  ;; label = @5
              local.get 7
              local.get 1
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
              i32.add
            else
              i32.const 810032
            end
            local.tee 1
            i32.load16_u offset=2 align=1
            local.set 10
            local.get 2
            local.get 13
            i32.sub
            local.set 5
            block (result i32)  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  i32.load16_u align=1
                  local.tee 7
                  i32.const 8
                  i32.shl
                  local.get 7
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.const 65535
                  i32.and
                  i32.const 1
                  i32.sub
                  br_table 0 (;@7;) 3 (;@4;) 1 (;@6;) 3 (;@4;)
                end
                local.get 1
                local.get 5
                i32.const 2
                i32.shl
                i32.add
                local.tee 7
                i32.load offset=12 align=1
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
                local.tee 8
                local.get 7
                i32.load offset=8 align=1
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
                local.tee 5
                i32.le_u
                br_if 2 (;@4;)
                local.get 1
                i32.load offset=4 align=1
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
                local.get 5
                i32.add
                local.set 1
                local.get 8
                local.get 5
                i32.sub
                br 1 (;@5;)
              end
              local.get 1
              local.get 5
              i32.const 1
              i32.shl
              i32.add
              local.tee 5
              i32.load16_u offset=10 align=1
              local.tee 7
              i32.const 8
              i32.shl
              local.get 7
              i32.const 8
              i32.shr_u
              i32.or
              local.tee 7
              i32.const 65535
              i32.and
              local.get 5
              i32.load16_u offset=8 align=1
              local.tee 5
              i32.const 8
              i32.shl
              local.get 5
              i32.const 8
              i32.shr_u
              i32.or
              local.tee 5
              i32.const 65535
              i32.and
              i32.le_u
              br_if 1 (;@4;)
              local.get 5
              i32.const 65535
              i32.and
              local.get 1
              i32.load offset=4 align=1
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
              i32.add
              local.set 1
              local.get 7
              local.get 5
              i32.sub
              i32.const 65535
              i32.and
            end
            local.set 5
            local.get 12
            i32.load offset=4
            local.tee 7
            i32.const 810032
            local.get 7
            select
            local.tee 8
            i32.load offset=16
            local.tee 12
            local.get 1
            i32.lt_u
            br_if 0 (;@4;)
            local.get 12
            local.get 1
            i32.sub
            local.get 5
            i32.lt_u
            br_if 0 (;@4;)
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 10
                  i32.const 8
                  i32.shl
                  local.get 10
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.const 65535
                  i32.and
                  i32.const 17
                  i32.sub
                  br_table 0 (;@7;) 1 (;@6;) 2 (;@5;) 3 (;@4;)
                end
                local.get 5
                i32.const 8
                i32.le_u
                br_if 2 (;@4;)
                local.get 7
                local.get 1
                i32.const 9
                i32.add
                local.get 8
                i32.load offset=12
                local.get 1
                i32.add
                i32.load offset=5 align=1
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
                call $fn_1698
                br 3 (;@3;)
              end
              local.get 5
              i32.const 11
              i32.le_u
              br_if 1 (;@4;)
              local.get 7
              local.get 1
              i32.const 12
              i32.add
              local.get 8
              i32.load offset=12
              local.get 1
              i32.add
              i32.load offset=8 align=1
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
              call $fn_1698
              br 2 (;@3;)
            end
            local.get 5
            i32.const 3
            i32.le_u
            br_if 0 (;@4;)
            local.get 7
            local.get 1
            i32.const 4
            i32.add
            local.get 8
            i32.load offset=12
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
            call $fn_1698
            br 1 (;@3;)
          end
          i32.const 810032
        end
        local.tee 1
        i32.atomic.load8_u offset=4
        i32.const 1
        i32.xor
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=40
        local.set 5
        local.get 3
        local.get 4
        local.get 1
        local.get 9
        i32.load offset=8
        i32.const 0
        local.get 9
        i32.load offset=12
        i32.sub
        i32.const 1886283552
        f32.const 0x0p+0 (;=0;)
        local.get 9
        i32.const 16
        i32.add
        local.get 3
        i32.load offset=68
        local.tee 6
        if (result i32)  ;; label = @3
          local.get 6
          i32.load offset=28
        else
          i32.const 0
        end
        local.get 5
        call_indirect (type 81)
        local.get 1
        call $via_font_collection_clear_caches_210
        i32.const 0
        i32.ne
        local.set 6
      end
      local.get 9
      i32.const 32
      i32.add
      global.set 0
      local.get 6
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load offset=24
        local.tee 5
        i32.atomic.load offset=212
        local.tee 1
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 5
          i32.load offset=56
          local.tee 1
          i32.eqz
          if  ;; label = @4
            i32.const 810032
            local.set 1
            br 2 (;@2;)
          end
          local.get 1
          call $fn_4788
          local.tee 1
          i32.eqz
          if  ;; label = @4
            i32.const 810032
            local.set 1
          end
          local.get 5
          i32.const 0
          local.get 1
          i32.atomic.rmw.cmpxchg offset=212
          i32.eqz
          br_if 1 (;@2;)
          local.get 1
          call $fn_1470
          local.get 5
          i32.atomic.load offset=212
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
        end
      end
      global.get 0
      i32.const 48
      i32.sub
      local.tee 5
      global.set 0
      block  ;; label = @2
        i32.const 810032
        local.get 1
        i32.load
        local.tee 6
        i32.const 810032
        local.get 6
        select
        local.tee 6
        i32.load offset=12
        local.get 6
        i32.load offset=16
        i32.const 8
        i32.lt_u
        select
        i32.load16_u align=1
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 6
          br 1 (;@2;)
        end
        i32.const 0
        local.set 6
        local.get 5
        i32.const 0
        i32.store offset=44
        local.get 5
        i32.const 0
        i32.store offset=40
        local.get 5
        i32.const 0
        i32.store offset=36
        local.get 5
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=16 align=8
        local.get 0
        i32.load offset=128
        local.tee 7
        i32.load offset=80
        local.set 11
        local.get 0
        local.get 0
        i32.load offset=132
        local.get 2
        local.get 5
        i32.const 16
        i32.add
        local.get 7
        i32.load offset=12
        local.tee 7
        if (result i32)  ;; label = @3
          local.get 7
          i32.load offset=60
        else
          i32.const 0
        end
        local.get 11
        call_indirect (type 10)
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 0
        local.get 2
        local.get 5
        i32.const 0
        call $fn_4787
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 0
        call $fn_4758
        local.get 2
        local.get 1
        i32.load
        local.get 5
        i32.const 44
        i32.add
        local.get 5
        i32.const 40
        i32.add
        local.get 1
        i32.load offset=4
        local.get 5
        i32.const 36
        i32.add
        call $fn_4757
        local.tee 0
        i32.atomic.load8_u offset=4
        i32.const 1
        i32.xor
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=40
        local.set 1
        local.get 3
        local.get 4
        local.get 0
        local.get 5
        i32.load offset=8
        i32.const 0
        local.get 5
        i32.load offset=12
        i32.sub
        i32.const 1886283552
        f32.const 0x0p+0 (;=0;)
        local.get 5
        i32.const 16
        i32.add
        local.get 3
        i32.load offset=68
        local.tee 2
        if (result i32)  ;; label = @3
          local.get 2
          i32.load offset=28
        else
          i32.const 0
        end
        local.get 1
        call_indirect (type 81)
        local.get 0
        call $via_font_collection_clear_caches_210
        i32.const 0
        i32.ne
        local.set 6
      end
      local.get 5
      i32.const 48
      i32.add
      global.set 0
      local.get 6
      local.set 11
    end
    local.get 11)
  ;; Function 8330
  ;; Initial table slot: 4566
  (func $fn_8330 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 f32 f32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 9
    global.set 0
    local.get 9
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=32 align=4
    local.get 9
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=48 align=4
    local.get 9
    local.get 4
    i32.store offset=12
    local.get 9
    local.get 3
    i32.store offset=8
    local.get 9
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    block  ;; label = @1
      local.get 0
      i32.load offset=116
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 4
        br 1 (;@1;)
      end
      local.get 1
      local.get 0
      call $fn_3145
      block  ;; label = @2
        local.get 1
        i32.load
        local.tee 5
        i32.atomic.load offset=84
        local.tee 3
        br_if 0 (;@2;)
        local.get 5
        i32.const 84
        i32.add
        local.set 4
        loop  ;; label = @3
          local.get 5
          i32.load
          i32.eqz
          if  ;; label = @4
            i32.const 810032
            local.set 3
            br 2 (;@2;)
          end
          local.get 4
          call $fn_1958
          local.tee 3
          i32.eqz
          if  ;; label = @4
            i32.const 810032
            local.set 3
          end
          local.get 4
          i32.const 0
          local.get 3
          i32.atomic.rmw.cmpxchg
          i32.eqz
          br_if 1 (;@2;)
          local.get 3
          call $fn_1470
          local.get 4
          i32.atomic.load
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
        end
      end
      loop  ;; label = @2
        local.get 1
        i32.atomic.load offset=36
        local.tee 4
        i32.eqz
        if  ;; label = @3
          i32.const 810032
          local.tee 4
          local.get 3
          i32.load
          local.tee 3
          i32.const 810032
          local.get 3
          select
          local.tee 3
          i32.load offset=12
          local.get 3
          i32.load offset=16
          i32.const 20
          i32.lt_u
          select
          i32.load16_u offset=6 align=1
          local.tee 3
          i32.eqz
          br_if 2 (;@1;)
          local.get 3
          i32.const 8
          i32.shl
          local.get 3
          i32.const 8
          i32.shr_u
          i32.or
          local.tee 3
          i32.const 65535
          i32.and
          local.tee 8
          i32.const 2
          i32.shl
          i32.const 4
          i32.add
          call $malloc
          local.tee 4
          i32.eqz
          if  ;; label = @4
            i32.const 810032
            local.set 4
            br 3 (;@1;)
          end
          local.get 4
          local.get 8
          i32.store
          local.get 4
          i32.const 4
          i32.add
          local.set 6
          i32.const 0
          local.set 5
          block  ;; label = @4
            local.get 3
            i32.const 65535
            i32.and
            i32.const 4
            i32.lt_u
            br_if 0 (;@4;)
            local.get 8
            i32.const 4
            i32.sub
            local.tee 3
            i32.const 2
            i32.shr_u
            i32.const 1
            i32.add
            local.tee 11
            i32.const 3
            i32.and
            local.set 10
            local.get 3
            i32.const 12
            i32.ge_u
            if  ;; label = @5
              local.get 11
              i32.const 2147483644
              i32.and
              local.set 12
              i32.const 0
              local.set 11
              loop  ;; label = @6
                local.get 6
                local.get 5
                i32.const 2
                i32.shl
                i32.add
                local.tee 3
                i32.const -2147483648
                i32.atomic.store
                local.get 3
                i32.const -2147483648
                i32.atomic.store offset=4
                local.get 3
                i32.const -2147483648
                i32.atomic.store offset=8
                local.get 3
                i32.const -2147483648
                i32.atomic.store offset=12
                local.get 3
                i32.const -2147483648
                i32.atomic.store offset=16
                local.get 3
                i32.const -2147483648
                i32.atomic.store offset=20
                local.get 3
                i32.const -2147483648
                i32.atomic.store offset=24
                local.get 3
                i32.const -2147483648
                i32.atomic.store offset=28
                local.get 3
                i32.const -2147483648
                i32.atomic.store offset=32
                local.get 3
                i32.const -2147483648
                i32.atomic.store offset=36
                local.get 3
                i32.const -2147483648
                i32.atomic.store offset=40
                local.get 3
                i32.const -2147483648
                i32.atomic.store offset=44
                local.get 3
                i32.const -2147483648
                i32.atomic.store offset=48
                local.get 3
                i32.const -2147483648
                i32.atomic.store offset=52
                local.get 3
                i32.const -2147483648
                i32.atomic.store offset=56
                local.get 3
                i32.const -2147483648
                i32.atomic.store offset=60
                local.get 5
                i32.const 16
                i32.add
                local.set 5
                local.get 11
                i32.const 4
                i32.add
                local.tee 11
                local.get 12
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 10
            i32.eqz
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 6
              local.get 5
              i32.const 2
              i32.shl
              i32.add
              local.tee 3
              i32.const -2147483648
              i32.atomic.store
              local.get 3
              i32.const -2147483648
              i32.atomic.store offset=4
              local.get 3
              i32.const -2147483648
              i32.atomic.store offset=8
              local.get 3
              i32.const -2147483648
              i32.atomic.store offset=12
              local.get 5
              i32.const 4
              i32.add
              local.set 5
              local.get 7
              i32.const 1
              i32.add
              local.tee 7
              local.get 10
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 5
          local.get 8
          i32.ge_u
          br_if 2 (;@1;)
          local.get 8
          local.get 5
          local.tee 7
          i32.sub
          i32.const 7
          i32.and
          local.tee 10
          if  ;; label = @4
            i32.const 0
            local.set 3
            loop  ;; label = @5
              local.get 6
              local.get 7
              i32.const 2
              i32.shl
              i32.add
              i32.const -2147483648
              i32.atomic.store
              local.get 7
              i32.const 1
              i32.add
              local.set 7
              local.get 3
              i32.const 1
              i32.add
              local.tee 3
              local.get 10
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 5
          local.get 8
          i32.sub
          i32.const -8
          i32.gt_u
          br_if 2 (;@1;)
          local.get 6
          i32.const 28
          i32.add
          local.set 5
          local.get 6
          i32.const 24
          i32.add
          local.set 10
          local.get 6
          i32.const 20
          i32.add
          local.set 11
          local.get 6
          i32.const 16
          i32.add
          local.set 12
          local.get 6
          i32.const 12
          i32.add
          local.set 13
          local.get 6
          i32.const 8
          i32.add
          local.set 14
          local.get 6
          i32.const 4
          i32.add
          local.set 15
          loop  ;; label = @4
            local.get 6
            local.get 7
            i32.const 2
            i32.shl
            local.tee 3
            i32.add
            i32.const -2147483648
            i32.atomic.store
            local.get 3
            local.get 15
            i32.add
            i32.const -2147483648
            i32.atomic.store
            local.get 3
            local.get 14
            i32.add
            i32.const -2147483648
            i32.atomic.store
            local.get 3
            local.get 13
            i32.add
            i32.const -2147483648
            i32.atomic.store
            local.get 3
            local.get 12
            i32.add
            i32.const -2147483648
            i32.atomic.store
            local.get 3
            local.get 11
            i32.add
            i32.const -2147483648
            i32.atomic.store
            local.get 3
            local.get 10
            i32.add
            i32.const -2147483648
            i32.atomic.store
            local.get 3
            local.get 5
            i32.add
            i32.const -2147483648
            i32.atomic.store
            local.get 7
            i32.const 8
            i32.add
            local.tee 7
            local.get 8
            i32.ne
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        local.get 1
        local.get 4
        i32.const 0
        i32.atomic.rmw.cmpxchg offset=36
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=24
      local.tee 7
      i32.atomic.load offset=148
      local.tee 3
      br_if 0 (;@1;)
      local.get 7
      i32.const 148
      i32.add
      local.set 5
      loop  ;; label = @2
        local.get 7
        i32.load offset=56
        i32.eqz
        if  ;; label = @3
          i32.const 810032
          local.set 3
          br 2 (;@1;)
        end
        local.get 5
        call $fn_3144
        local.tee 3
        i32.eqz
        if  ;; label = @3
          i32.const 810032
          local.set 3
        end
        local.get 5
        i32.const 0
        local.get 3
        i32.atomic.rmw.cmpxchg
        i32.eqz
        br_if 1 (;@1;)
        local.get 3
        call $fn_3143
        local.get 5
        i32.atomic.load
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
      end
    end
    i32.const 1
    local.set 5
    local.get 9
    i32.const 8
    i32.add
    local.set 8
    global.get 0
    i32.const 128
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      i32.const 810032
      local.get 3
      i32.load
      local.tee 7
      i32.const 810032
      local.get 7
      select
      local.tee 7
      i32.load offset=12
      local.get 7
      i32.load offset=16
      i32.const 24
      i32.lt_u
      select
      i32.load16_u align=1
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 8
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 3
        i32.atomic.load offset=4
        local.tee 7
        if  ;; label = @3
          local.get 3
          local.get 7
          i32.const 0
          i32.atomic.rmw.cmpxchg offset=4
          local.get 7
          i32.eq
          br_if 1 (;@2;)
        end
        i32.const 1
        i32.const 132
        call $fn_289
        local.set 7
      end
      local.get 7
      i32.eqz
      if  ;; label = @2
        i32.const 1
        local.set 8
        br 1 (;@1;)
      end
      local.get 3
      i32.load
      local.tee 10
      i32.const 810032
      local.get 10
      select
      local.tee 10
      i32.load offset=12
      local.set 11
      local.get 10
      i32.load offset=16
      local.set 10
      local.get 6
      local.get 8
      i32.store offset=96
      local.get 6
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=100 align=4
      local.get 6
      i64.const 274877908992
      i64.store offset=116 align=4
      local.get 6
      local.get 7
      i32.store offset=124
      local.get 6
      local.get 0
      i32.store offset=92
      local.get 0
      i64.load offset=116 align=4
      local.set 16
      local.get 6
      i32.const 0
      i32.store offset=88
      local.get 6
      i32.const -64
      i32.sub
      i64.const 0
      i64.store
      local.get 6
      i32.const 0
      i32.store offset=40
      local.get 6
      i64.const 0
      i64.store offset=24
      local.get 6
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x3f800000
      v128.store offset=48
      local.get 6
      local.get 16
      i64.const 32
      i64.rotl
      local.tee 16
      i64.store offset=32
      local.get 6
      local.get 16
      i64.store offset=80 align=4
      local.get 6
      local.get 6
      v128.load offset=48
      v128.store offset=8 align=8
      i32.const 810032
      local.get 11
      local.get 10
      i32.const 24
      i32.lt_u
      select
      local.get 6
      i32.const 92
      i32.add
      local.get 2
      local.get 6
      i32.const 32
      i32.add
      local.get 6
      i32.const 8
      i32.add
      i32.const -1
      i32.const 0
      call $fn_3146
      local.set 8
      local.get 3
      i32.const 0
      local.get 7
      i32.atomic.rmw.cmpxchg offset=4
      i32.eqz
      br_if 0 (;@1;)
      local.get 7
      i32.const 24
      i32.add
      call $via_font_collection_clear_caches_852
      drop
      local.get 7
      i32.load offset=12
      i32.const 1
      i32.sub
      i32.const -3
      i32.le_u
      if  ;; label = @2
        local.get 7
        i32.const 0
        i32.store offset=16
        local.get 7
        i32.load offset=20
        call $free
      end
      local.get 7
      i32.const 0
      i32.store offset=20
      local.get 7
      i64.const 0
      i64.store offset=12 align=4
      local.get 7
      i32.load
      i32.const 1
      i32.sub
      i32.const -3
      i32.le_u
      if  ;; label = @2
        local.get 7
        i32.const 0
        i32.store offset=4
        local.get 7
        i32.load offset=8
        call $free
      end
      local.get 7
      i32.const 0
      i32.store offset=8
      local.get 7
      i64.const 0
      i64.store align=4
      local.get 7
      call $free
    end
    local.get 6
    i32.const 128
    i32.add
    global.set 0
    block  ;; label = @1
      local.get 8
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load offset=24
        local.tee 6
        i32.atomic.load offset=116
        local.tee 3
        br_if 0 (;@2;)
        local.get 6
        i32.const 116
        i32.add
        local.set 7
        loop  ;; label = @3
          local.get 6
          i32.load offset=56
          i32.eqz
          if  ;; label = @4
            i32.const 810032
            local.set 3
            br 2 (;@2;)
          end
          local.get 7
          call $fn_1469
          local.tee 3
          i32.eqz
          if  ;; label = @4
            i32.const 810032
            local.set 3
          end
          local.get 7
          i32.const 0
          local.get 3
          i32.atomic.rmw.cmpxchg
          i32.eqz
          br_if 1 (;@2;)
          local.get 3
          call $fn_1468
          local.get 7
          i32.atomic.load
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
        end
      end
      local.get 9
      i32.const 8
      i32.add
      local.set 8
      global.get 0
      i32.const 160
      i32.sub
      local.tee 6
      global.set 0
      block  ;; label = @2
        local.get 3
        i32.load offset=16
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 8
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 3
          i32.atomic.load offset=28
          local.tee 7
          if  ;; label = @4
            local.get 3
            local.get 7
            i32.const 0
            i32.atomic.rmw.cmpxchg offset=28
            local.get 7
            i32.eq
            br_if 1 (;@3;)
          end
          i32.const 1
          i32.const 108
          call $fn_289
          local.set 7
        end
        local.get 7
        i32.eqz
        if  ;; label = @3
          i32.const 1
          local.set 8
          br 1 (;@2;)
        end
        local.get 6
        i32.const 0
        i32.store8 offset=148
        local.get 6
        i32.const 0
        i32.store8 offset=136
        local.get 6
        i32.const 0
        i32.store8 offset=124
        local.get 6
        i32.const 0
        i32.store8 offset=112
        local.get 6
        i32.const 0
        i32.store8 offset=100
        local.get 6
        local.get 8
        i32.store offset=96
        local.get 6
        local.get 0
        i32.store offset=92
        local.get 0
        i32.load offset=120
        local.set 10
        i32.const 0
        local.set 8
        local.get 0
        i32.load8_u offset=112
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.load offset=116
          local.set 8
        end
        local.get 6
        i32.const 0
        i32.store offset=88
        local.get 6
        local.get 8
        i32.store offset=84
        local.get 6
        local.get 10
        i32.store offset=80
        local.get 6
        i32.const 12
        i32.add
        local.tee 8
        local.get 6
        i32.const 92
        i32.add
        i32.const 68
        memory.copy
        local.get 6
        local.get 6
        i32.load offset=88
        i32.store offset=8
        local.get 6
        local.get 6
        i64.load offset=80 align=4
        i64.store
        local.get 3
        local.get 0
        local.get 2
        local.get 8
        local.get 6
        local.get 7
        local.get 4
        call $fn_4776
        local.set 8
        local.get 3
        i32.const 0
        local.get 7
        i32.atomic.rmw.cmpxchg offset=28
        i32.eqz
        br_if 0 (;@2;)
        local.get 7
        call $via_font_collection_clear_caches_852
        call $free
      end
      local.get 6
      i32.const 160
      i32.add
      global.set 0
      local.get 8
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load offset=24
        local.tee 6
        i32.atomic.load offset=124
        local.tee 3
        br_if 0 (;@2;)
        local.get 6
        i32.const 124
        i32.add
        local.set 7
        loop  ;; label = @3
          local.get 6
          i32.load offset=56
          i32.eqz
          if  ;; label = @4
            i32.const 810032
            local.set 3
            br 2 (;@2;)
          end
          local.get 7
          call $fn_2383
          local.tee 3
          i32.eqz
          if  ;; label = @4
            i32.const 810032
            local.set 3
          end
          local.get 7
          i32.const 0
          local.get 3
          i32.atomic.rmw.cmpxchg
          i32.eqz
          br_if 1 (;@2;)
          local.get 3
          call $fn_2382
          local.get 7
          i32.atomic.load
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
        end
      end
      i32.const 0
      local.set 7
      global.get 0
      i32.const 32
      i32.sub
      local.tee 6
      global.set 0
      local.get 0
      i32.load offset=120
      local.set 8
      local.get 0
      i32.load8_u offset=112
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.load offset=116
        local.set 7
      end
      local.get 6
      i32.const 0
      i32.store offset=28
      local.get 6
      i32.const 0
      i32.store offset=16
      local.get 6
      local.get 7
      i32.store offset=24
      local.get 6
      local.get 8
      i32.store offset=20
      local.get 6
      local.get 6
      i64.load offset=20 align=4
      i64.store offset=8
      local.get 3
      local.get 0
      local.get 2
      local.get 9
      i32.const 8
      i32.add
      local.get 6
      i32.const 8
      i32.add
      call $fn_4814
      local.get 6
      i32.const 32
      i32.add
      global.set 0
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load offset=24
        local.tee 7
        i32.atomic.load offset=120
        local.tee 3
        br_if 0 (;@2;)
        local.get 7
        i32.const 120
        i32.add
        local.set 5
        loop  ;; label = @3
          local.get 7
          i32.load offset=56
          i32.eqz
          if  ;; label = @4
            i32.const 810032
            local.set 3
            br 2 (;@2;)
          end
          local.get 5
          call $fn_1688
          local.tee 3
          i32.eqz
          if  ;; label = @4
            i32.const 810032
            local.set 3
          end
          local.get 5
          i32.const 0
          local.get 3
          i32.atomic.rmw.cmpxchg
          i32.eqz
          br_if 1 (;@2;)
          local.get 3
          call $fn_1687
          local.get 5
          i32.atomic.load
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
        end
      end
      local.get 3
      local.get 0
      local.get 2
      local.get 9
      i32.const 8
      i32.add
      i32.const 0
      i32.const 0
      call $fn_2386
      local.set 5
    end
    block  ;; label = @1
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 0
      local.get 4
      i32.atomic.rmw.cmpxchg offset=36
      local.get 4
      i32.const 810032
      i32.eq
      br_if 0 (;@1;)
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      call $free
    end
    local.get 9
    i32.load offset=16
    if  ;; label = @1
      local.get 9
      i32.const 16
      i32.add
      local.set 1
      local.get 9
      i32.load offset=12
      local.set 2
      local.get 9
      i32.load offset=8
      local.set 0
      local.get 9
      f32.load offset=24
      local.set 17
      block  ;; label = @2
        local.get 9
        f32.load offset=20
        local.tee 18
        local.get 9
        f32.load offset=28
        f32.eq
        if  ;; label = @3
          local.get 17
          local.get 9
          f32.load offset=32
          f32.eq
          br_if 1 (;@2;)
        end
        local.get 0
        i32.load offset=16
        local.set 3
        local.get 0
        local.get 2
        local.get 1
        local.get 18
        local.get 17
        local.get 0
        i32.load offset=32
        local.tee 4
        if (result i32)  ;; label = @3
          local.get 4
          i32.load offset=4
        else
          i32.const 0
        end
        local.get 3
        call_indirect (type 23)
      end
      local.get 0
      i32.load offset=28
      local.set 3
      local.get 0
      local.get 2
      local.get 1
      local.get 0
      i32.load offset=32
      local.tee 0
      if (result i32)  ;; label = @2
        local.get 0
        i32.load offset=16
      else
        i32.const 0
      end
      local.get 3
      call_indirect (type 6)
    end
    local.get 9
    i32.const -64
    i32.sub
    global.set 0
    local.get 5)
  ;; Function 8331
  ;; Public source: portable::force_opaque_dst(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 210
  (func $fn_8331 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
    local.get 8
    local.get 9
    local.get 10
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8332
  ;; Initial table slot: 4565
  (func $fn_8332 (type 37) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 14
    global.set 0
    local.get 0
    i32.load offset=128
    local.tee 9
    i32.load offset=48
    local.set 10
    local.get 1
    i32.load
    local.set 12
    local.get 0
    local.get 0
    i32.load offset=132
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 9
    i32.load offset=12
    local.tee 9
    if (result i32)  ;; label = @1
      local.get 9
      i32.load offset=28
    else
      i32.const 0
    end
    local.get 10
    call_indirect (type 18)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=52
          local.tee 9
          i32.eqz
          br_if 0 (;@3;)
          i32.const 1
          local.set 19
          local.get 0
          i32.load8_u offset=48
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          local.get 2
          i32.eqz
          br_if 2 (;@1;)
          i32.const 0
          local.get 9
          i32.sub
          local.get 9
          local.get 0
          i32.load offset=28
          i32.const 0
          i32.lt_s
          select
          local.set 10
          local.get 5
          local.set 9
          local.get 2
          i32.const 4
          i32.ge_u
          if  ;; label = @4
            local.get 2
            i32.const -4
            i32.and
            local.set 13
            loop  ;; label = @5
              local.get 9
              local.get 10
              i32.const 0
              local.get 9
              i32.load
              local.tee 15
              select
              local.get 15
              i32.add
              i32.store
              local.get 6
              local.get 9
              i32.add
              local.tee 9
              local.get 10
              i32.const 0
              local.get 9
              i32.load
              local.tee 15
              select
              local.get 15
              i32.add
              i32.store
              local.get 6
              local.get 9
              i32.add
              local.tee 9
              local.get 10
              i32.const 0
              local.get 9
              i32.load
              local.tee 15
              select
              local.get 15
              i32.add
              i32.store
              local.get 6
              local.get 9
              i32.add
              local.tee 9
              local.get 10
              i32.const 0
              local.get 9
              i32.load
              local.tee 15
              select
              local.get 15
              i32.add
              i32.store
              local.get 6
              local.get 9
              i32.add
              local.set 9
              local.get 11
              i32.const 4
              i32.add
              local.tee 11
              local.get 13
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 2
          i32.const 3
          i32.and
          local.tee 13
          i32.eqz
          br_if 1 (;@2;)
          i32.const 0
          local.set 11
          loop  ;; label = @4
            local.get 9
            local.get 10
            i32.const 0
            local.get 9
            i32.load
            local.tee 15
            select
            local.get 15
            i32.add
            i32.store
            local.get 6
            local.get 9
            i32.add
            local.set 9
            local.get 11
            i32.const 1
            i32.add
            local.tee 11
            local.get 13
            i32.ne
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        local.get 2
        br_if 0 (;@2;)
        i32.const 1
        local.set 19
        br 1 (;@1;)
      end
      local.get 2
      i32.const 1
      i32.ne
      if  ;; label = @2
        local.get 2
        i32.const -2
        i32.and
        local.set 9
        i32.const 0
        local.set 10
        loop  ;; label = @3
          local.get 5
          local.get 5
          i32.load
          i32.const 2
          i32.div_s
          i32.store
          local.get 5
          local.get 6
          i32.add
          local.tee 5
          local.get 5
          i32.load
          i32.const 2
          i32.div_s
          i32.store
          local.get 5
          local.get 6
          i32.add
          local.set 5
          local.get 10
          i32.const 2
          i32.add
          local.tee 10
          local.get 9
          i32.ne
          br_if 0 (;@3;)
        end
      end
      i32.const 0
      local.set 19
      local.get 2
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      local.get 5
      i32.load
      i32.const 2
      i32.div_s
      i32.store
    end
    loop  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.atomic.load offset=28
        local.tee 9
        i32.eqz
        if  ;; label = @3
          i32.const 1024
          call $malloc
          local.tee 9
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 9
            br 2 (;@2;)
          end
          i32.const 0
          local.set 6
          local.get 9
          i32.const 0
          i32.const 1024
          memory.fill
          local.get 9
          i32.const 28
          i32.add
          local.set 5
          local.get 9
          i32.const 24
          i32.add
          local.set 10
          local.get 9
          i32.const 20
          i32.add
          local.set 11
          local.get 9
          i32.const 16
          i32.add
          local.set 13
          local.get 9
          i32.const 12
          i32.add
          local.set 15
          local.get 9
          i32.const 8
          i32.add
          local.set 16
          local.get 9
          i32.const 4
          i32.add
          local.set 18
          loop  ;; label = @4
            local.get 6
            local.get 9
            i32.add
            i32.const -1
            i32.atomic.store
            local.get 6
            local.get 18
            i32.add
            i32.const -1
            i32.atomic.store
            local.get 6
            local.get 16
            i32.add
            i32.const -1
            i32.atomic.store
            local.get 6
            local.get 15
            i32.add
            i32.const -1
            i32.atomic.store
            local.get 6
            local.get 13
            i32.add
            i32.const -1
            i32.atomic.store
            local.get 6
            local.get 11
            i32.add
            i32.const -1
            i32.atomic.store
            local.get 6
            local.get 10
            i32.add
            i32.const -1
            i32.atomic.store
            local.get 5
            local.get 6
            i32.add
            i32.const -1
            i32.atomic.store
            local.get 6
            i32.const 32
            i32.add
            local.tee 6
            i32.const 1024
            i32.ne
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        local.get 1
        local.get 9
        i32.const 0
        i32.atomic.rmw.cmpxchg offset=28
        local.get 9
        i32.ne
        br_if 1 (;@1;)
      end
    end
    block  ;; label = @1
      local.get 12
      i32.atomic.load offset=52
      local.tee 6
      br_if 0 (;@1;)
      local.get 12
      i32.const 52
      i32.add
      local.set 10
      loop  ;; label = @2
        local.get 12
        i32.load
        i32.eqz
        if  ;; label = @3
          i32.const 810032
          local.set 6
          br 2 (;@1;)
        end
        global.get 0
        i32.const 48
        i32.sub
        local.tee 5
        global.set 0
        local.get 10
        i32.const 52
        i32.sub
        i32.load
        local.set 6
        local.get 5
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=8 align=8
        local.get 5
        i64.const 0
        i64.store offset=21 align=1
        local.get 5
        i64.const 0
        i64.store
        local.get 5
        i64.const 0
        i64.store offset=32
        local.get 5
        i32.const 1
        i32.store16 offset=40
        local.get 5
        local.get 6
        i32.const 1448038983
        call $fn_288
        call $fn_4777
        local.set 6
        local.get 5
        i32.load offset=32
        local.tee 11
        if  ;; label = @3
          local.get 11
          call $via_font_collection_clear_caches_210
        end
        local.get 5
        i32.const 48
        i32.add
        global.set 0
        local.get 10
        i32.const 0
        local.get 6
        i32.const 810032
        local.get 6
        select
        local.tee 6
        i32.atomic.rmw.cmpxchg
        i32.eqz
        br_if 1 (;@1;)
        local.get 6
        call $fn_316
        local.get 10
        i32.atomic.load
        local.tee 6
        i32.eqz
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 9
              i32.eqz
              br_if 0 (;@5;)
              i32.const 810032
              local.get 6
              i32.load offset=12
              local.get 6
              i32.load offset=16
              i32.const 8
              i32.lt_u
              select
              local.tee 15
              i32.load align=1
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.load8_u offset=112
              i32.eqz
              if  ;; label = @6
                local.get 19
                br_if 3 (;@3;)
                local.get 15
                i32.const 4
                i32.add
                local.set 19
                local.get 15
                i32.const 8
                i32.add
                local.set 16
                i32.const 0
                local.set 12
                loop  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 9
                      local.get 3
                      i32.load
                      local.tee 13
                      i32.const 255
                      i32.and
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.atomic.load
                      local.tee 5
                      i32.const -1
                      i32.eq
                      br_if 0 (;@9;)
                      local.get 5
                      i32.const 20
                      i32.shr_u
                      local.get 13
                      i32.const 8
                      i32.shr_u
                      i32.ne
                      br_if 0 (;@9;)
                      i32.const 0
                      local.get 5
                      i32.const 1048575
                      i32.and
                      local.tee 5
                      i32.sub
                      local.get 5
                      local.get 0
                      i32.load offset=32
                      i32.const 0
                      i32.lt_s
                      select
                      local.set 6
                      br 1 (;@8;)
                    end
                    block (result i32)  ;; label = @9
                      local.get 19
                      local.get 15
                      i32.load16_u offset=6 align=1
                      local.tee 5
                      i32.eqz
                      br_if 0 (;@9;)
                      drop
                      local.get 5
                      i32.const 8
                      i32.shl
                      local.get 5
                      i32.const 8
                      i32.shr_u
                      i32.or
                      i32.const 65535
                      i32.and
                      local.tee 18
                      i32.const 1
                      i32.sub
                      local.set 6
                      i32.const 0
                      local.set 5
                      block  ;; label = @10
                        loop  ;; label = @11
                          block  ;; label = @12
                            local.get 16
                            local.get 5
                            local.get 6
                            i32.add
                            i32.const 1
                            i32.shr_u
                            local.tee 10
                            i32.const 2
                            i32.shl
                            i32.add
                            local.tee 11
                            i32.load16_u align=1
                            local.tee 17
                            i32.const 8
                            i32.shl
                            local.get 17
                            i32.const 8
                            i32.shr_u
                            i32.or
                            i32.const 65535
                            i32.and
                            local.tee 17
                            local.get 13
                            i32.gt_u
                            if  ;; label = @13
                              local.get 10
                              i32.const 1
                              i32.sub
                              local.set 6
                              br 1 (;@12;)
                            end
                            local.get 13
                            local.get 17
                            i32.eq
                            br_if 2 (;@10;)
                            local.get 10
                            i32.const 1
                            i32.add
                            local.set 5
                          end
                          local.get 5
                          local.get 6
                          i32.le_s
                          br_if 0 (;@11;)
                        end
                        local.get 19
                        br 1 (;@9;)
                      end
                      block  ;; label = @10
                        local.get 10
                        local.get 18
                        i32.ge_u
                        if  ;; label = @11
                          i32.const 810032
                          local.set 11
                          br 1 (;@10;)
                        end
                        local.get 3
                        i32.load
                        local.set 13
                      end
                      local.get 11
                      i32.const 2
                      i32.add
                    end
                    local.set 5
                    i32.const 0
                    local.get 0
                    f32.load offset=72
                    local.get 5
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
                    f32.mul
                    f32.const 0x1p-1 (;=0.5;)
                    f32.add
                    f32.floor
                    i32.trunc_sat_f32_s
                    local.tee 6
                    i32.sub
                    local.get 6
                    local.get 0
                    i32.load offset=32
                    i32.const 0
                    i32.lt_s
                    select
                    local.tee 5
                    local.get 13
                    i32.or
                    i32.const 1048575
                    i32.gt_u
                    br_if 0 (;@8;)
                    local.get 9
                    local.get 13
                    i32.const 255
                    i32.and
                    i32.const 2
                    i32.shl
                    i32.add
                    local.get 5
                    local.get 13
                    i32.const 12
                    i32.shl
                    i32.const -1048576
                    i32.and
                    i32.or
                    i32.atomic.store
                  end
                  local.get 7
                  local.get 6
                  i32.store
                  local.get 7
                  local.get 8
                  i32.add
                  local.set 7
                  local.get 3
                  local.get 4
                  i32.add
                  local.set 3
                  local.get 12
                  i32.const 1
                  i32.add
                  local.tee 12
                  local.get 2
                  i32.ne
                  br_if 0 (;@7;)
                end
                br 3 (;@3;)
              end
              block  ;; label = @6
                local.get 12
                i32.atomic.load offset=48
                local.tee 6
                br_if 0 (;@6;)
                local.get 12
                i32.const 48
                i32.add
                local.set 5
                loop  ;; label = @7
                  local.get 12
                  i32.load
                  i32.eqz
                  if  ;; label = @8
                    i32.const 810032
                    local.set 6
                    br 2 (;@6;)
                  end
                  local.get 5
                  call $fn_1689
                  local.tee 6
                  i32.eqz
                  if  ;; label = @8
                    i32.const 810032
                    local.set 6
                  end
                  local.get 5
                  i32.const 0
                  local.get 6
                  i32.atomic.rmw.cmpxchg
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 6
                  call $fn_1099
                  local.get 5
                  i32.atomic.load
                  local.tee 6
                  i32.eqz
                  br_if 0 (;@7;)
                end
              end
              i32.const 810032
              local.tee 5
              local.get 6
              i32.load offset=24
              local.tee 6
              i32.const 810032
              local.get 6
              select
              local.tee 6
              i32.load offset=12
              local.get 6
              i32.load offset=16
              i32.const 24
              i32.lt_u
              select
              local.tee 18
              i32.load offset=4 align=1
              local.tee 6
              if  ;; label = @6
                local.get 18
                local.get 6
                i32.const 24
                i32.shl
                local.get 6
                i32.const 65280
                i32.and
                i32.const 8
                i32.shl
                i32.or
                local.get 6
                i32.const 8
                i32.shr_u
                i32.const 65280
                i32.and
                local.get 6
                i32.const 24
                i32.shr_u
                i32.or
                i32.or
                i32.add
                local.set 5
              end
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  i32.atomic.load offset=32
                  local.tee 12
                  i32.eqz
                  if  ;; label = @8
                    local.get 5
                    i32.load offset=2 align=1
                    local.tee 6
                    if (result i32)  ;; label = @9
                      local.get 5
                      local.get 6
                      i32.const 24
                      i32.shl
                      local.get 6
                      i32.const 65280
                      i32.and
                      i32.const 8
                      i32.shl
                      i32.or
                      local.get 6
                      i32.const 8
                      i32.shr_u
                      i32.const 65280
                      i32.and
                      local.get 6
                      i32.const 24
                      i32.shr_u
                      i32.or
                      i32.or
                      i32.add
                    else
                      i32.const 810032
                    end
                    i32.load16_u offset=2 align=1
                    local.tee 5
                    i32.eqz
                    if  ;; label = @9
                      i32.const 810032
                      local.set 12
                      br 2 (;@7;)
                    end
                    local.get 5
                    i32.const 8
                    i32.shl
                    local.get 5
                    i32.const 8
                    i32.shr_u
                    i32.or
                    local.tee 6
                    i32.const 65535
                    i32.and
                    local.tee 16
                    i32.const 2
                    i32.shl
                    i32.const 4
                    i32.add
                    call $malloc
                    local.tee 12
                    i32.eqz
                    if  ;; label = @9
                      i32.const 810032
                      local.set 12
                      br 2 (;@7;)
                    end
                    local.get 12
                    local.get 16
                    i32.store
                    local.get 12
                    i32.const 4
                    i32.add
                    local.set 11
                    i32.const 0
                    local.set 5
                    block  ;; label = @9
                      local.get 6
                      i32.const 65535
                      i32.and
                      i32.const 4
                      i32.lt_u
                      br_if 0 (;@9;)
                      local.get 16
                      i32.const 4
                      i32.sub
                      local.tee 6
                      i32.const 2
                      i32.shr_u
                      i32.const 1
                      i32.add
                      local.tee 13
                      i32.const 3
                      i32.and
                      local.set 17
                      i32.const 0
                      local.set 10
                      local.get 6
                      i32.const 12
                      i32.ge_u
                      if  ;; label = @10
                        local.get 13
                        i32.const 2147483644
                        i32.and
                        local.set 20
                        i32.const 0
                        local.set 13
                        loop  ;; label = @11
                          local.get 11
                          local.get 5
                          i32.const 2
                          i32.shl
                          i32.add
                          local.tee 6
                          i32.const -2147483648
                          i32.atomic.store
                          local.get 6
                          i32.const -2147483648
                          i32.atomic.store offset=4
                          local.get 6
                          i32.const -2147483648
                          i32.atomic.store offset=8
                          local.get 6
                          i32.const -2147483648
                          i32.atomic.store offset=12
                          local.get 6
                          i32.const -2147483648
                          i32.atomic.store offset=16
                          local.get 6
                          i32.const -2147483648
                          i32.atomic.store offset=20
                          local.get 6
                          i32.const -2147483648
                          i32.atomic.store offset=24
                          local.get 6
                          i32.const -2147483648
                          i32.atomic.store offset=28
                          local.get 6
                          i32.const -2147483648
                          i32.atomic.store offset=32
                          local.get 6
                          i32.const -2147483648
                          i32.atomic.store offset=36
                          local.get 6
                          i32.const -2147483648
                          i32.atomic.store offset=40
                          local.get 6
                          i32.const -2147483648
                          i32.atomic.store offset=44
                          local.get 6
                          i32.const -2147483648
                          i32.atomic.store offset=48
                          local.get 6
                          i32.const -2147483648
                          i32.atomic.store offset=52
                          local.get 6
                          i32.const -2147483648
                          i32.atomic.store offset=56
                          local.get 6
                          i32.const -2147483648
                          i32.atomic.store offset=60
                          local.get 5
                          i32.const 16
                          i32.add
                          local.set 5
                          local.get 13
                          i32.const 4
                          i32.add
                          local.tee 13
                          local.get 20
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 17
                      i32.eqz
                      br_if 0 (;@9;)
                      loop  ;; label = @10
                        local.get 11
                        local.get 5
                        i32.const 2
                        i32.shl
                        i32.add
                        local.tee 6
                        i32.const -2147483648
                        i32.atomic.store
                        local.get 6
                        i32.const -2147483648
                        i32.atomic.store offset=4
                        local.get 6
                        i32.const -2147483648
                        i32.atomic.store offset=8
                        local.get 6
                        i32.const -2147483648
                        i32.atomic.store offset=12
                        local.get 5
                        i32.const 4
                        i32.add
                        local.set 5
                        local.get 10
                        i32.const 1
                        i32.add
                        local.tee 10
                        local.get 17
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 5
                    local.get 16
                    i32.ge_u
                    br_if 1 (;@7;)
                    local.get 5
                    local.set 10
                    local.get 16
                    local.get 5
                    i32.sub
                    i32.const 7
                    i32.and
                    local.tee 13
                    if  ;; label = @9
                      i32.const 0
                      local.set 6
                      loop  ;; label = @10
                        local.get 11
                        local.get 10
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.const -2147483648
                        i32.atomic.store
                        local.get 10
                        i32.const 1
                        i32.add
                        local.set 10
                        local.get 6
                        i32.const 1
                        i32.add
                        local.tee 6
                        local.get 13
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 5
                    local.get 16
                    i32.sub
                    i32.const -8
                    i32.gt_u
                    br_if 1 (;@7;)
                    local.get 11
                    i32.const 28
                    i32.add
                    local.set 6
                    local.get 11
                    i32.const 24
                    i32.add
                    local.set 13
                    local.get 11
                    i32.const 20
                    i32.add
                    local.set 17
                    local.get 11
                    i32.const 16
                    i32.add
                    local.set 20
                    local.get 11
                    i32.const 12
                    i32.add
                    local.set 21
                    local.get 11
                    i32.const 8
                    i32.add
                    local.set 22
                    local.get 11
                    i32.const 4
                    i32.add
                    local.set 23
                    loop  ;; label = @9
                      local.get 11
                      local.get 10
                      i32.const 2
                      i32.shl
                      local.tee 5
                      i32.add
                      i32.const -2147483648
                      i32.atomic.store
                      local.get 5
                      local.get 23
                      i32.add
                      i32.const -2147483648
                      i32.atomic.store
                      local.get 5
                      local.get 22
                      i32.add
                      i32.const -2147483648
                      i32.atomic.store
                      local.get 5
                      local.get 21
                      i32.add
                      i32.const -2147483648
                      i32.atomic.store
                      local.get 5
                      local.get 20
                      i32.add
                      i32.const -2147483648
                      i32.atomic.store
                      local.get 5
                      local.get 17
                      i32.add
                      i32.const -2147483648
                      i32.atomic.store
                      local.get 5
                      local.get 13
                      i32.add
                      i32.const -2147483648
                      i32.atomic.store
                      local.get 5
                      local.get 6
                      i32.add
                      i32.const -2147483648
                      i32.atomic.store
                      local.get 10
                      i32.const 8
                      i32.add
                      local.tee 10
                      local.get 16
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    br 1 (;@7;)
                  end
                  local.get 1
                  local.get 12
                  i32.const 0
                  i32.atomic.rmw.cmpxchg offset=32
                  local.get 12
                  i32.ne
                  br_if 1 (;@6;)
                end
              end
              local.get 19
              br_if 1 (;@4;)
              local.get 15
              i32.const 4
              i32.add
              local.set 13
              local.get 15
              i32.const 8
              i32.add
              local.set 16
              i32.const 0
              local.set 19
              loop  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 9
                    local.get 3
                    i32.load
                    local.tee 10
                    i32.const 255
                    i32.and
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.atomic.load
                    local.tee 5
                    i32.const -1
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 5
                    i32.const 20
                    i32.shr_u
                    local.get 10
                    i32.const 8
                    i32.shr_u
                    i32.ne
                    br_if 0 (;@8;)
                    i32.const 0
                    local.get 5
                    i32.const 1048575
                    i32.and
                    local.tee 5
                    i32.sub
                    local.get 5
                    local.get 0
                    i32.load offset=32
                    i32.const 0
                    i32.lt_s
                    select
                    local.set 6
                    br 1 (;@7;)
                  end
                  block (result i32)  ;; label = @8
                    local.get 13
                    local.get 15
                    i32.load16_u offset=6 align=1
                    local.tee 5
                    i32.eqz
                    br_if 0 (;@8;)
                    drop
                    local.get 5
                    i32.const 8
                    i32.shl
                    local.get 5
                    i32.const 8
                    i32.shr_u
                    i32.or
                    i32.const 65535
                    i32.and
                    local.tee 17
                    i32.const 1
                    i32.sub
                    local.set 6
                    i32.const 0
                    local.set 5
                    block  ;; label = @9
                      loop  ;; label = @10
                        block  ;; label = @11
                          local.get 16
                          local.get 5
                          local.get 6
                          i32.add
                          i32.const 1
                          i32.shr_u
                          local.tee 11
                          i32.const 2
                          i32.shl
                          i32.add
                          local.tee 20
                          i32.load16_u align=1
                          local.tee 21
                          i32.const 8
                          i32.shl
                          local.get 21
                          i32.const 8
                          i32.shr_u
                          i32.or
                          i32.const 65535
                          i32.and
                          local.tee 21
                          local.get 10
                          i32.gt_u
                          if  ;; label = @12
                            local.get 11
                            i32.const 1
                            i32.sub
                            local.set 6
                            br 1 (;@11;)
                          end
                          local.get 10
                          local.get 21
                          i32.eq
                          br_if 2 (;@9;)
                          local.get 11
                          i32.const 1
                          i32.add
                          local.set 5
                        end
                        local.get 5
                        local.get 6
                        i32.le_s
                        br_if 0 (;@10;)
                      end
                      local.get 13
                      br 1 (;@8;)
                    end
                    i32.const 810032
                    local.get 20
                    local.get 11
                    local.get 17
                    i32.ge_u
                    select
                    i32.const 2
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
                  i32.extend16_s
                  f32.convert_i32_s
                  local.set 25
                  f32.const 0x0p+0 (;=0;)
                  local.set 24
                  block  ;; label = @8
                    local.get 18
                    i32.load offset=20 align=1
                    local.tee 5
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    i32.load offset=116
                    local.set 11
                    local.get 0
                    i32.load offset=120
                    local.set 17
                    local.get 18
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
                    local.get 3
                    i32.load
                    call $fn_270
                    local.tee 20
                    i32.const 16
                    i32.shr_u
                    local.tee 6
                    local.get 18
                    i32.load offset=4 align=1
                    local.tee 5
                    if (result i32)  ;; label = @9
                      local.get 18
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
                    local.tee 5
                    i32.load16_u offset=6 align=1
                    local.tee 10
                    i32.const 8
                    i32.shl
                    local.get 10
                    i32.const 8
                    i32.shr_u
                    i32.or
                    i32.const 65535
                    i32.and
                    i32.ge_u
                    br_if 0 (;@8;)
                    local.get 5
                    local.get 6
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load offset=8 align=1
                    local.tee 6
                    if (result i32)  ;; label = @9
                      local.get 5
                      local.get 6
                      i32.const 24
                      i32.shl
                      local.get 6
                      i32.const 65280
                      i32.and
                      i32.const 8
                      i32.shl
                      i32.or
                      local.get 6
                      i32.const 8
                      i32.shr_u
                      i32.const 65280
                      i32.and
                      local.get 6
                      i32.const 24
                      i32.shr_u
                      i32.or
                      i32.or
                      i32.add
                    else
                      i32.const 810032
                    end
                    local.set 10
                    local.get 5
                    i32.load offset=2 align=1
                    local.tee 6
                    if (result i32)  ;; label = @9
                      local.get 5
                      local.get 6
                      i32.const 24
                      i32.shl
                      local.get 6
                      i32.const 65280
                      i32.and
                      i32.const 8
                      i32.shl
                      i32.or
                      local.get 6
                      i32.const 8
                      i32.shr_u
                      i32.const 65280
                      i32.and
                      local.get 6
                      i32.const 24
                      i32.shr_u
                      i32.or
                      i32.or
                      i32.add
                    else
                      i32.const 810032
                    end
                    local.set 5
                    local.get 10
                    i32.load16_u offset=4 align=1
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 10
                    local.get 20
                    i32.const 65535
                    i32.and
                    local.get 17
                    local.get 11
                    local.get 5
                    local.get 12
                    call $fn_274
                    local.set 24
                  end
                  i32.const 0
                  local.get 24
                  local.get 25
                  f32.add
                  local.get 0
                  f32.load offset=72
                  f32.mul
                  f32.const 0x1p-1 (;=0.5;)
                  f32.add
                  f32.floor
                  i32.trunc_sat_f32_s
                  local.tee 6
                  i32.sub
                  local.get 6
                  local.get 0
                  i32.load offset=32
                  i32.const 0
                  i32.lt_s
                  select
                  local.tee 10
                  local.get 3
                  i32.load
                  local.tee 5
                  i32.or
                  i32.const 1048575
                  i32.gt_u
                  br_if 0 (;@7;)
                  local.get 9
                  local.get 5
                  i32.const 255
                  i32.and
                  i32.const 2
                  i32.shl
                  i32.add
                  local.get 10
                  local.get 5
                  i32.const 12
                  i32.shl
                  i32.const -1048576
                  i32.and
                  i32.or
                  i32.atomic.store
                end
                local.get 7
                local.get 6
                i32.store
                local.get 7
                local.get 8
                i32.add
                local.set 7
                local.get 3
                local.get 4
                i32.add
                local.set 3
                local.get 19
                i32.const 1
                i32.add
                local.tee 19
                local.get 2
                i32.ne
                br_if 0 (;@6;)
              end
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 12
              i32.atomic.load offset=48
              local.tee 6
              br_if 0 (;@5;)
              local.get 12
              i32.const 48
              i32.add
              local.set 5
              loop  ;; label = @6
                local.get 12
                i32.load
                i32.eqz
                if  ;; label = @7
                  i32.const 810032
                  local.set 6
                  br 2 (;@5;)
                end
                local.get 5
                call $fn_1689
                local.tee 6
                i32.eqz
                if  ;; label = @7
                  i32.const 810032
                  local.set 6
                end
                local.get 5
                i32.const 0
                local.get 6
                i32.atomic.rmw.cmpxchg
                i32.eqz
                br_if 1 (;@5;)
                local.get 6
                call $fn_1099
                local.get 5
                i32.atomic.load
                local.tee 6
                i32.eqz
                br_if 0 (;@6;)
              end
            end
            block  ;; label = @5
              local.get 12
              i32.atomic.load offset=60
              local.tee 13
              br_if 0 (;@5;)
              local.get 12
              i32.const 60
              i32.add
              local.set 5
              loop  ;; label = @6
                local.get 12
                i32.load
                i32.eqz
                if  ;; label = @7
                  i32.const 810032
                  local.set 13
                  br 2 (;@5;)
                end
                local.get 5
                call $fn_1469
                local.tee 13
                i32.eqz
                if  ;; label = @7
                  i32.const 810032
                  local.set 13
                end
                local.get 5
                i32.const 0
                local.get 13
                i32.atomic.rmw.cmpxchg
                i32.eqz
                br_if 1 (;@5;)
                local.get 13
                call $fn_1468
                local.get 5
                i32.atomic.load
                local.tee 13
                i32.eqz
                br_if 0 (;@6;)
              end
            end
            i32.const 1
            local.set 11
            local.get 9
            i32.eqz
            br_if 3 (;@1;)
            block  ;; label = @5
              local.get 6
              i32.load offset=4
              i32.eqz
              br_if 0 (;@5;)
              local.get 13
              i32.load offset=16
              i32.eqz
              br_if 0 (;@5;)
              block  ;; label = @6
                local.get 13
                i32.atomic.load offset=28
                local.tee 16
                if  ;; label = @7
                  local.get 13
                  local.get 16
                  i32.const 0
                  i32.atomic.rmw.cmpxchg offset=28
                  local.get 16
                  i32.eq
                  br_if 1 (;@6;)
                end
                i32.const 1
                i32.const 108
                call $fn_289
                local.set 16
              end
              local.get 16
              i32.eqz
              if  ;; label = @6
                i32.const 0
                local.set 11
                local.get 1
                i32.const 0
                local.get 9
                i32.atomic.rmw.cmpxchg offset=28
                br_if 4 (;@2;)
                br 5 (;@1;)
              end
              i32.const 0
              local.set 10
              block  ;; label = @6
                local.get 0
                i32.load8_u offset=112
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                block  ;; label = @7
                  local.get 12
                  i32.atomic.load offset=84
                  local.tee 6
                  br_if 0 (;@7;)
                  local.get 12
                  i32.const 84
                  i32.add
                  local.set 5
                  loop  ;; label = @8
                    local.get 12
                    i32.load
                    i32.eqz
                    if  ;; label = @9
                      i32.const 810032
                      local.set 6
                      br 2 (;@7;)
                    end
                    local.get 5
                    call $fn_1958
                    local.tee 6
                    i32.eqz
                    if  ;; label = @9
                      i32.const 810032
                      local.set 6
                    end
                    local.get 5
                    i32.const 0
                    local.get 6
                    i32.atomic.rmw.cmpxchg
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 6
                    call $fn_1470
                    local.get 5
                    i32.atomic.load
                    local.tee 6
                    i32.eqz
                    br_if 0 (;@8;)
                  end
                end
                loop  ;; label = @7
                  local.get 1
                  i32.atomic.load offset=36
                  local.tee 10
                  i32.eqz
                  if  ;; label = @8
                    i32.const 810032
                    local.tee 10
                    local.get 6
                    i32.load
                    local.tee 5
                    i32.const 810032
                    local.get 5
                    select
                    local.tee 5
                    i32.load offset=12
                    local.get 5
                    i32.load offset=16
                    i32.const 20
                    i32.lt_u
                    select
                    i32.load16_u offset=6 align=1
                    local.tee 5
                    i32.eqz
                    br_if 2 (;@6;)
                    local.get 5
                    i32.const 8
                    i32.shl
                    local.get 5
                    i32.const 8
                    i32.shr_u
                    i32.or
                    local.tee 6
                    i32.const 65535
                    i32.and
                    local.tee 18
                    i32.const 2
                    i32.shl
                    i32.const 4
                    i32.add
                    call $malloc
                    local.tee 10
                    i32.eqz
                    if  ;; label = @9
                      i32.const 810032
                      local.set 10
                      br 3 (;@6;)
                    end
                    local.get 10
                    local.get 18
                    i32.store
                    local.get 10
                    i32.const 4
                    i32.add
                    local.set 15
                    i32.const 0
                    local.set 5
                    block  ;; label = @9
                      local.get 6
                      i32.const 65535
                      i32.and
                      i32.const 4
                      i32.lt_u
                      br_if 0 (;@9;)
                      local.get 18
                      i32.const 4
                      i32.sub
                      local.tee 6
                      i32.const 2
                      i32.shr_u
                      i32.const 1
                      i32.add
                      local.tee 12
                      i32.const 3
                      i32.and
                      local.set 17
                      i32.const 0
                      local.set 11
                      local.get 6
                      i32.const 12
                      i32.ge_u
                      if  ;; label = @10
                        local.get 12
                        i32.const 2147483644
                        i32.and
                        local.set 20
                        i32.const 0
                        local.set 12
                        loop  ;; label = @11
                          local.get 15
                          local.get 5
                          i32.const 2
                          i32.shl
                          i32.add
                          local.tee 6
                          i32.const -2147483648
                          i32.atomic.store
                          local.get 6
                          i32.const -2147483648
                          i32.atomic.store offset=4
                          local.get 6
                          i32.const -2147483648
                          i32.atomic.store offset=8
                          local.get 6
                          i32.const -2147483648
                          i32.atomic.store offset=12
                          local.get 6
                          i32.const -2147483648
                          i32.atomic.store offset=16
                          local.get 6
                          i32.const -2147483648
                          i32.atomic.store offset=20
                          local.get 6
                          i32.const -2147483648
                          i32.atomic.store offset=24
                          local.get 6
                          i32.const -2147483648
                          i32.atomic.store offset=28
                          local.get 6
                          i32.const -2147483648
                          i32.atomic.store offset=32
                          local.get 6
                          i32.const -2147483648
                          i32.atomic.store offset=36
                          local.get 6
                          i32.const -2147483648
                          i32.atomic.store offset=40
                          local.get 6
                          i32.const -2147483648
                          i32.atomic.store offset=44
                          local.get 6
                          i32.const -2147483648
                          i32.atomic.store offset=48
                          local.get 6
                          i32.const -2147483648
                          i32.atomic.store offset=52
                          local.get 6
                          i32.const -2147483648
                          i32.atomic.store offset=56
                          local.get 6
                          i32.const -2147483648
                          i32.atomic.store offset=60
                          local.get 5
                          i32.const 16
                          i32.add
                          local.set 5
                          local.get 12
                          i32.const 4
                          i32.add
                          local.tee 12
                          local.get 20
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 17
                      i32.eqz
                      br_if 0 (;@9;)
                      loop  ;; label = @10
                        local.get 15
                        local.get 5
                        i32.const 2
                        i32.shl
                        i32.add
                        local.tee 6
                        i32.const -2147483648
                        i32.atomic.store
                        local.get 6
                        i32.const -2147483648
                        i32.atomic.store offset=4
                        local.get 6
                        i32.const -2147483648
                        i32.atomic.store offset=8
                        local.get 6
                        i32.const -2147483648
                        i32.atomic.store offset=12
                        local.get 5
                        i32.const 4
                        i32.add
                        local.set 5
                        local.get 11
                        i32.const 1
                        i32.add
                        local.tee 11
                        local.get 17
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 5
                    local.get 18
                    i32.ge_u
                    br_if 2 (;@6;)
                    local.get 5
                    local.set 11
                    local.get 18
                    local.get 5
                    i32.sub
                    i32.const 7
                    i32.and
                    local.tee 12
                    if  ;; label = @9
                      i32.const 0
                      local.set 6
                      loop  ;; label = @10
                        local.get 15
                        local.get 11
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.const -2147483648
                        i32.atomic.store
                        local.get 11
                        i32.const 1
                        i32.add
                        local.set 11
                        local.get 6
                        i32.const 1
                        i32.add
                        local.tee 6
                        local.get 12
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 5
                    local.get 18
                    i32.sub
                    i32.const -8
                    i32.gt_u
                    br_if 2 (;@6;)
                    local.get 15
                    i32.const 28
                    i32.add
                    local.set 6
                    local.get 15
                    i32.const 24
                    i32.add
                    local.set 12
                    local.get 15
                    i32.const 20
                    i32.add
                    local.set 17
                    local.get 15
                    i32.const 16
                    i32.add
                    local.set 20
                    local.get 15
                    i32.const 12
                    i32.add
                    local.set 21
                    local.get 15
                    i32.const 8
                    i32.add
                    local.set 22
                    local.get 15
                    i32.const 4
                    i32.add
                    local.set 23
                    loop  ;; label = @9
                      local.get 15
                      local.get 11
                      i32.const 2
                      i32.shl
                      local.tee 5
                      i32.add
                      i32.const -2147483648
                      i32.atomic.store
                      local.get 5
                      local.get 23
                      i32.add
                      i32.const -2147483648
                      i32.atomic.store
                      local.get 5
                      local.get 22
                      i32.add
                      i32.const -2147483648
                      i32.atomic.store
                      local.get 5
                      local.get 21
                      i32.add
                      i32.const -2147483648
                      i32.atomic.store
                      local.get 5
                      local.get 20
                      i32.add
                      i32.const -2147483648
                      i32.atomic.store
                      local.get 5
                      local.get 17
                      i32.add
                      i32.const -2147483648
                      i32.atomic.store
                      local.get 5
                      local.get 12
                      i32.add
                      i32.const -2147483648
                      i32.atomic.store
                      local.get 5
                      local.get 6
                      i32.add
                      i32.const -2147483648
                      i32.atomic.store
                      local.get 11
                      i32.const 8
                      i32.add
                      local.tee 11
                      local.get 18
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    br 2 (;@6;)
                  end
                  local.get 1
                  local.get 10
                  i32.const 0
                  i32.atomic.rmw.cmpxchg offset=36
                  local.get 10
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 19
              i32.eqz
              if  ;; label = @6
                i32.const 0
                local.set 11
                loop  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 9
                      local.get 3
                      i32.load
                      local.tee 6
                      i32.const 255
                      i32.and
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.atomic.load
                      local.tee 5
                      i32.const -1
                      i32.eq
                      br_if 0 (;@9;)
                      local.get 5
                      i32.const 20
                      i32.shr_u
                      local.get 6
                      i32.const 8
                      i32.shr_u
                      i32.ne
                      br_if 0 (;@9;)
                      i32.const 0
                      local.get 5
                      i32.const 1048575
                      i32.and
                      local.tee 5
                      i32.sub
                      local.get 5
                      local.get 0
                      i32.load offset=32
                      i32.const 0
                      i32.lt_s
                      select
                      local.set 5
                      br 1 (;@8;)
                    end
                    block  ;; label = @9
                      local.get 13
                      i32.load offset=16
                      local.get 6
                      i32.le_u
                      if  ;; label = @10
                        f32.const 0x0p+0 (;=0;)
                        local.set 24
                        br 1 (;@9;)
                      end
                      local.get 14
                      v128.const i32x4 0x7f7fffff 0x7f7fffff 0xff7fffff 0xff7fffff
                      v128.store offset=80 align=4
                      i32.const 0
                      local.set 5
                      local.get 14
                      i32.const 0
                      i32.store8 offset=76
                      local.get 14
                      i32.const 0
                      i32.store offset=68
                      local.get 14
                      local.get 14
                      i32.const 96
                      i32.add
                      i32.store offset=72
                      local.get 14
                      local.get 0
                      i32.store offset=64
                      local.get 0
                      i32.load8_u offset=112
                      i32.const 1
                      i32.eq
                      if  ;; label = @10
                        local.get 0
                        i32.load offset=116
                        local.set 5
                      end
                      local.get 0
                      i32.load offset=120
                      local.set 12
                      local.get 14
                      i32.const 0
                      i32.store offset=60
                      local.get 14
                      i32.const 0
                      i32.store offset=8
                      local.get 14
                      local.get 14
                      v128.load offset=80 align=4
                      v128.store offset=32 align=8
                      local.get 14
                      local.get 5
                      i32.store offset=56
                      local.get 14
                      local.get 12
                      i32.store offset=52
                      local.get 14
                      local.get 14
                      v128.load offset=64 align=4
                      v128.store offset=16 align=8
                      local.get 14
                      local.get 14
                      i64.load offset=52 align=4
                      i64.store
                      block (result f32)  ;; label = @10
                        local.get 13
                        local.get 0
                        local.get 6
                        local.get 14
                        i32.const 16
                        i32.add
                        local.get 14
                        local.get 16
                        local.get 10
                        call $fn_2384
                        i32.eqz
                        if  ;; label = @11
                          local.get 0
                          i32.load offset=24
                          local.tee 5
                          i32.atomic.load offset=16
                          local.tee 6
                          if (result i32)  ;; label = @12
                            local.get 6
                          else
                            local.get 5
                            call $fn_950
                          end
                          f32.convert_i32_u
                          br 1 (;@10;)
                        end
                        local.get 14
                        f32.load offset=124
                      end
                      local.set 24
                      local.get 3
                      i32.load
                      local.set 6
                    end
                    i32.const 0
                    local.get 24
                    local.get 0
                    f32.load offset=72
                    f32.mul
                    f32.const 0x1p-1 (;=0.5;)
                    f32.add
                    f32.floor
                    i32.trunc_sat_f32_s
                    local.tee 5
                    i32.sub
                    local.get 5
                    local.get 0
                    i32.load offset=32
                    i32.const 0
                    i32.lt_s
                    select
                    local.tee 12
                    local.get 6
                    i32.or
                    i32.const 1048575
                    i32.gt_u
                    br_if 0 (;@8;)
                    local.get 9
                    local.get 6
                    i32.const 255
                    i32.and
                    i32.const 2
                    i32.shl
                    i32.add
                    local.get 12
                    local.get 6
                    i32.const 12
                    i32.shl
                    i32.const -1048576
                    i32.and
                    i32.or
                    i32.atomic.store
                  end
                  local.get 7
                  local.get 5
                  i32.store
                  local.get 7
                  local.get 8
                  i32.add
                  local.set 7
                  local.get 3
                  local.get 4
                  i32.add
                  local.set 3
                  local.get 11
                  i32.const 1
                  i32.add
                  local.tee 11
                  local.get 2
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              block  ;; label = @6
                local.get 10
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                i32.const 0
                local.get 10
                i32.atomic.rmw.cmpxchg offset=36
                local.get 10
                i32.const 810032
                i32.eq
                br_if 0 (;@6;)
                i32.eqz
                br_if 0 (;@6;)
                local.get 10
                call $free
              end
              local.get 13
              i32.const 0
              local.get 16
              i32.atomic.rmw.cmpxchg offset=28
              if  ;; label = @6
                local.get 16
                call $via_font_collection_clear_caches_852
                call $free
              end
              i32.const 1
              local.set 11
              local.get 1
              i32.const 0
              local.get 9
              i32.atomic.rmw.cmpxchg offset=28
              br_if 3 (;@2;)
              br 4 (;@1;)
            end
            block  ;; label = @5
              local.get 0
              i32.const 15
              call $fn_1190
              i32.eqz
              br_if 0 (;@5;)
              local.get 14
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=128 align=8
              local.get 14
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=112 align=8
              local.get 14
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=96 align=8
              local.get 0
              i32.load offset=128
              local.tee 5
              i32.load offset=20
              local.set 6
              local.get 0
              local.get 0
              i32.load offset=132
              local.get 14
              i32.const 96
              i32.add
              local.get 5
              i32.load offset=12
              local.tee 5
              if (result i32)  ;; label = @6
                local.get 5
                i32.load
              else
                i32.const 0
              end
              local.get 6
              call_indirect (type 8)
              local.set 6
              local.get 0
              i32.load offset=32
              local.set 5
              block  ;; label = @6
                local.get 6
                if  ;; label = @7
                  local.get 14
                  i32.load offset=96
                  i32.const 0
                  local.get 0
                  i32.load offset=56
                  local.tee 6
                  i32.sub
                  local.get 6
                  local.get 5
                  i32.const 0
                  i32.lt_s
                  select
                  i32.add
                  local.set 6
                  local.get 14
                  i32.load offset=100
                  local.set 5
                  br 1 (;@6;)
                end
                local.get 14
                i32.const 0
                i32.store offset=104
                local.get 14
                local.get 5
                f64.convert_i32_s
                f64.const 0x1.999999999999ap-1 (;=0.8;)
                f64.mul
                i32.trunc_sat_f64_s
                local.tee 6
                local.get 5
                i32.sub
                local.tee 5
                i32.store offset=100
              end
              local.get 14
              local.get 6
              i32.store offset=96
              local.get 19
              br_if 0 (;@5;)
              local.get 6
              local.get 5
              i32.sub
              local.set 13
              i32.const 0
              local.set 10
              loop  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 9
                    local.get 3
                    i32.load
                    local.tee 5
                    i32.const 255
                    i32.and
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.atomic.load
                    local.tee 6
                    i32.const -1
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 6
                    i32.const 20
                    i32.shr_u
                    local.get 5
                    i32.const 8
                    i32.shr_u
                    i32.ne
                    br_if 0 (;@8;)
                    i32.const 0
                    local.get 6
                    i32.const 1048575
                    i32.and
                    local.tee 5
                    i32.sub
                    local.get 5
                    local.get 0
                    i32.load offset=32
                    i32.const 0
                    i32.lt_s
                    select
                    local.set 6
                    br 1 (;@7;)
                  end
                  local.get 14
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=64 align=8
                  i32.const 0
                  block (result i32)  ;; label = @8
                    local.get 0
                    local.get 5
                    local.get 14
                    i32.const -64
                    i32.sub
                    call $fn_3132
                    if  ;; label = @9
                      local.get 14
                      i32.load offset=68
                      local.get 13
                      local.get 14
                      i32.load offset=76
                      i32.add
                      i32.const 1
                      i32.shr_s
                      i32.add
                      br 1 (;@8;)
                    end
                    local.get 14
                    i32.load offset=96
                  end
                  local.tee 6
                  i32.sub
                  local.get 6
                  local.get 0
                  i32.load offset=32
                  i32.const 0
                  i32.lt_s
                  select
                  local.tee 12
                  local.get 3
                  i32.load
                  local.tee 5
                  i32.or
                  i32.const 1048575
                  i32.gt_u
                  br_if 0 (;@7;)
                  local.get 9
                  local.get 5
                  i32.const 255
                  i32.and
                  i32.const 2
                  i32.shl
                  i32.add
                  local.get 12
                  local.get 5
                  i32.const 12
                  i32.shl
                  i32.const -1048576
                  i32.and
                  i32.or
                  i32.atomic.store
                end
                local.get 7
                local.get 6
                i32.store
                local.get 7
                local.get 8
                i32.add
                local.set 7
                local.get 3
                local.get 4
                i32.add
                local.set 3
                local.get 10
                i32.const 1
                i32.add
                local.tee 10
                local.get 2
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 1
            i32.const 0
            local.get 9
            i32.atomic.rmw.cmpxchg offset=28
            i32.eqz
            br_if 3 (;@1;)
            br 2 (;@2;)
          end
          local.get 1
          i32.const 0
          local.get 12
          i32.atomic.rmw.cmpxchg offset=32
          local.get 12
          i32.const 810032
          i32.eq
          br_if 0 (;@3;)
          i32.eqz
          br_if 0 (;@3;)
          local.get 12
          call $free
        end
        i32.const 1
        local.set 11
        local.get 1
        i32.const 0
        local.get 9
        i32.atomic.rmw.cmpxchg offset=28
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 9
      call $free
    end
    local.get 14
    i32.const 144
    i32.add
    global.set 0
    local.get 11)
  ;; Function 8333
  ;; Initial table slot: 4564
  (func $fn_8333 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 i64)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 13
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load
      local.tee 7
      i32.atomic.load offset=48
      local.tee 10
      br_if 0 (;@1;)
      local.get 7
      i32.const 48
      i32.add
      local.set 9
      loop  ;; label = @2
        local.get 7
        i32.load
        i32.eqz
        if  ;; label = @3
          i32.const 810032
          local.set 10
          br 2 (;@1;)
        end
        local.get 9
        call $fn_1689
        local.tee 10
        i32.eqz
        if  ;; label = @3
          i32.const 810032
          local.set 10
        end
        local.get 9
        i32.const 0
        local.get 10
        i32.atomic.rmw.cmpxchg
        i32.eqz
        br_if 1 (;@1;)
        local.get 10
        call $fn_1099
        local.get 9
        i32.atomic.load
        local.tee 10
        i32.eqz
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 10
      i32.load offset=4
      i32.eqz
      if  ;; label = @2
        local.get 13
        i32.const 96
        i32.add
        local.tee 1
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=1
        local.get 1
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=32 align=1
        local.get 1
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=16 align=1
        local.get 0
        i32.load offset=128
        local.tee 3
        i32.load offset=20
        local.set 4
        local.get 0
        local.get 0
        i32.load offset=132
        local.get 1
        local.get 3
        i32.load offset=12
        local.tee 3
        if (result i32)  ;; label = @3
          local.get 3
          i32.load
        else
          i32.const 0
        end
        local.get 4
        call_indirect (type 8)
        local.set 4
        local.get 0
        i32.load offset=32
        local.set 3
        block  ;; label = @3
          local.get 4
          if  ;; label = @4
            local.get 1
            local.get 1
            i32.load
            i32.const 0
            local.get 0
            i32.load offset=56
            local.tee 0
            i32.sub
            local.get 0
            local.get 3
            i32.const 0
            i32.lt_s
            select
            i32.add
            i32.store
            br 1 (;@3;)
          end
          local.get 1
          i32.const 0
          i32.store offset=8
          local.get 1
          local.get 3
          f64.convert_i32_s
          f64.const 0x1.999999999999ap-1 (;=0.8;)
          f64.mul
          i32.trunc_sat_f64_s
          local.tee 0
          local.get 3
          i32.sub
          i32.store offset=4
          local.get 1
          local.get 0
          i32.store
        end
        local.get 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 13
        i32.load offset=100
        local.get 13
        i32.load offset=96
        i32.sub
        local.set 0
        local.get 2
        i32.const 8
        i32.ge_u
        if  ;; label = @3
          local.get 2
          i32.const -8
          i32.and
          local.set 1
          loop  ;; label = @4
            local.get 5
            local.get 0
            i32.store
            local.get 5
            local.get 6
            i32.add
            local.tee 3
            local.get 0
            i32.store
            local.get 3
            local.get 6
            i32.add
            local.tee 3
            local.get 0
            i32.store
            local.get 3
            local.get 6
            i32.add
            local.tee 3
            local.get 0
            i32.store
            local.get 3
            local.get 6
            i32.add
            local.tee 3
            local.get 0
            i32.store
            local.get 3
            local.get 6
            i32.add
            local.tee 3
            local.get 0
            i32.store
            local.get 3
            local.get 6
            i32.add
            local.tee 3
            local.get 0
            i32.store
            local.get 3
            local.get 6
            i32.add
            local.tee 3
            local.get 0
            i32.store
            local.get 3
            local.get 6
            i32.add
            local.set 5
            local.get 8
            i32.const 8
            i32.add
            local.tee 8
            local.get 1
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 2
        i32.const 7
        i32.and
        local.tee 1
        i32.eqz
        br_if 1 (;@1;)
        i32.const 0
        local.set 8
        loop  ;; label = @3
          local.get 5
          local.get 0
          i32.store
          local.get 5
          local.get 6
          i32.add
          local.set 5
          local.get 8
          i32.const 1
          i32.add
          local.tee 8
          local.get 1
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=112
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 0
        call $fn_3145
        loop  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.atomic.load offset=20
            local.tee 15
            i32.eqz
            if  ;; label = @5
              i32.const 1024
              call $malloc
              local.tee 15
              i32.eqz
              br_if 3 (;@2;)
              local.get 15
              i32.const 0
              i32.const 1024
              memory.fill
              local.get 15
              i32.const 28
              i32.add
              local.set 9
              local.get 15
              i32.const 24
              i32.add
              local.set 12
              local.get 15
              i32.const 20
              i32.add
              local.set 11
              local.get 15
              i32.const 16
              i32.add
              local.set 14
              local.get 15
              i32.const 12
              i32.add
              local.set 16
              local.get 15
              i32.const 8
              i32.add
              local.set 17
              local.get 15
              i32.const 4
              i32.add
              local.set 18
              loop  ;; label = @6
                local.get 8
                local.get 15
                i32.add
                i32.const -1
                i32.atomic.store
                local.get 8
                local.get 18
                i32.add
                i32.const -1
                i32.atomic.store
                local.get 8
                local.get 17
                i32.add
                i32.const -1
                i32.atomic.store
                local.get 8
                local.get 16
                i32.add
                i32.const -1
                i32.atomic.store
                local.get 8
                local.get 14
                i32.add
                i32.const -1
                i32.atomic.store
                local.get 8
                local.get 11
                i32.add
                i32.const -1
                i32.atomic.store
                local.get 8
                local.get 12
                i32.add
                i32.const -1
                i32.atomic.store
                local.get 8
                local.get 9
                i32.add
                i32.const -1
                i32.atomic.store
                local.get 8
                i32.const 32
                i32.add
                local.tee 8
                i32.const 1024
                i32.ne
                br_if 0 (;@6;)
              end
              br 1 (;@4;)
            end
            local.get 1
            local.get 15
            i32.const 0
            i32.atomic.rmw.cmpxchg offset=20
            local.get 15
            i32.ne
            br_if 1 (;@3;)
          end
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              i32.const 810032
              local.get 10
              i32.load offset=24
              local.tee 9
              i32.const 810032
              local.get 9
              select
              local.tee 9
              i32.load offset=12
              local.get 9
              i32.load offset=16
              i32.const 24
              i32.lt_u
              select
              local.tee 9
              i32.load16_u align=1
              if  ;; label = @6
                local.get 9
                i32.load offset=4 align=1
                local.tee 7
                if (result i32)  ;; label = @7
                  local.get 9
                  local.get 7
                  i32.const 24
                  i32.shl
                  local.get 7
                  i32.const 65280
                  i32.and
                  i32.const 8
                  i32.shl
                  i32.or
                  local.get 7
                  i32.const 8
                  i32.shr_u
                  i32.const 65280
                  i32.and
                  local.get 7
                  i32.const 24
                  i32.shr_u
                  i32.or
                  i32.or
                  i32.add
                else
                  i32.const 810032
                end
                local.set 9
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 1
                    i32.atomic.load offset=24
                    local.tee 12
                    i32.eqz
                    if  ;; label = @9
                      local.get 9
                      i32.load offset=2 align=1
                      local.tee 7
                      if (result i32)  ;; label = @10
                        local.get 9
                        local.get 7
                        i32.const 24
                        i32.shl
                        local.get 7
                        i32.const 65280
                        i32.and
                        i32.const 8
                        i32.shl
                        i32.or
                        local.get 7
                        i32.const 8
                        i32.shr_u
                        i32.const 65280
                        i32.and
                        local.get 7
                        i32.const 24
                        i32.shr_u
                        i32.or
                        i32.or
                        i32.add
                      else
                        i32.const 810032
                      end
                      i32.load16_u offset=2 align=1
                      local.tee 7
                      i32.eqz
                      if  ;; label = @10
                        i32.const 810032
                        local.set 12
                        br 2 (;@8;)
                      end
                      local.get 7
                      i32.const 8
                      i32.shl
                      local.get 7
                      i32.const 8
                      i32.shr_u
                      i32.or
                      local.tee 9
                      i32.const 65535
                      i32.and
                      local.tee 16
                      i32.const 2
                      i32.shl
                      i32.const 4
                      i32.add
                      call $malloc
                      local.tee 12
                      i32.eqz
                      if  ;; label = @10
                        i32.const 810032
                        local.set 12
                        br 2 (;@8;)
                      end
                      local.get 12
                      local.get 16
                      i32.store
                      local.get 12
                      i32.const 4
                      i32.add
                      local.set 11
                      i32.const 0
                      local.set 7
                      block  ;; label = @10
                        local.get 9
                        i32.const 65535
                        i32.and
                        i32.const 4
                        i32.lt_u
                        br_if 0 (;@10;)
                        local.get 16
                        i32.const 4
                        i32.sub
                        local.tee 8
                        i32.const 2
                        i32.shr_u
                        i32.const 1
                        i32.add
                        local.tee 14
                        i32.const 3
                        i32.and
                        local.set 17
                        i32.const 0
                        local.set 9
                        local.get 8
                        i32.const 12
                        i32.ge_u
                        if  ;; label = @11
                          local.get 14
                          i32.const 2147483644
                          i32.and
                          local.set 18
                          i32.const 0
                          local.set 14
                          loop  ;; label = @12
                            local.get 11
                            local.get 7
                            i32.const 2
                            i32.shl
                            i32.add
                            local.tee 8
                            i32.const -2147483648
                            i32.atomic.store
                            local.get 8
                            i32.const -2147483648
                            i32.atomic.store offset=4
                            local.get 8
                            i32.const -2147483648
                            i32.atomic.store offset=8
                            local.get 8
                            i32.const -2147483648
                            i32.atomic.store offset=12
                            local.get 8
                            i32.const -2147483648
                            i32.atomic.store offset=16
                            local.get 8
                            i32.const -2147483648
                            i32.atomic.store offset=20
                            local.get 8
                            i32.const -2147483648
                            i32.atomic.store offset=24
                            local.get 8
                            i32.const -2147483648
                            i32.atomic.store offset=28
                            local.get 8
                            i32.const -2147483648
                            i32.atomic.store offset=32
                            local.get 8
                            i32.const -2147483648
                            i32.atomic.store offset=36
                            local.get 8
                            i32.const -2147483648
                            i32.atomic.store offset=40
                            local.get 8
                            i32.const -2147483648
                            i32.atomic.store offset=44
                            local.get 8
                            i32.const -2147483648
                            i32.atomic.store offset=48
                            local.get 8
                            i32.const -2147483648
                            i32.atomic.store offset=52
                            local.get 8
                            i32.const -2147483648
                            i32.atomic.store offset=56
                            local.get 8
                            i32.const -2147483648
                            i32.atomic.store offset=60
                            local.get 7
                            i32.const 16
                            i32.add
                            local.set 7
                            local.get 14
                            i32.const 4
                            i32.add
                            local.tee 14
                            local.get 18
                            i32.ne
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 17
                        i32.eqz
                        br_if 0 (;@10;)
                        loop  ;; label = @11
                          local.get 11
                          local.get 7
                          i32.const 2
                          i32.shl
                          i32.add
                          local.tee 8
                          i32.const -2147483648
                          i32.atomic.store
                          local.get 8
                          i32.const -2147483648
                          i32.atomic.store offset=4
                          local.get 8
                          i32.const -2147483648
                          i32.atomic.store offset=8
                          local.get 8
                          i32.const -2147483648
                          i32.atomic.store offset=12
                          local.get 7
                          i32.const 4
                          i32.add
                          local.set 7
                          local.get 9
                          i32.const 1
                          i32.add
                          local.tee 9
                          local.get 17
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 7
                      local.get 16
                      i32.ge_u
                      br_if 1 (;@8;)
                      local.get 16
                      local.get 7
                      local.tee 9
                      i32.sub
                      i32.const 7
                      i32.and
                      local.tee 14
                      if  ;; label = @10
                        i32.const 0
                        local.set 8
                        loop  ;; label = @11
                          local.get 11
                          local.get 9
                          i32.const 2
                          i32.shl
                          i32.add
                          i32.const -2147483648
                          i32.atomic.store
                          local.get 9
                          i32.const 1
                          i32.add
                          local.set 9
                          local.get 8
                          i32.const 1
                          i32.add
                          local.tee 8
                          local.get 14
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 7
                      local.get 16
                      i32.sub
                      i32.const -8
                      i32.gt_u
                      br_if 1 (;@8;)
                      local.get 11
                      i32.const 28
                      i32.add
                      local.set 8
                      local.get 11
                      i32.const 24
                      i32.add
                      local.set 14
                      local.get 11
                      i32.const 20
                      i32.add
                      local.set 17
                      local.get 11
                      i32.const 16
                      i32.add
                      local.set 18
                      local.get 11
                      i32.const 12
                      i32.add
                      local.set 19
                      local.get 11
                      i32.const 8
                      i32.add
                      local.set 20
                      local.get 11
                      i32.const 4
                      i32.add
                      local.set 21
                      loop  ;; label = @10
                        local.get 11
                        local.get 9
                        i32.const 2
                        i32.shl
                        local.tee 7
                        i32.add
                        i32.const -2147483648
                        i32.atomic.store
                        local.get 7
                        local.get 21
                        i32.add
                        i32.const -2147483648
                        i32.atomic.store
                        local.get 7
                        local.get 20
                        i32.add
                        i32.const -2147483648
                        i32.atomic.store
                        local.get 7
                        local.get 19
                        i32.add
                        i32.const -2147483648
                        i32.atomic.store
                        local.get 7
                        local.get 18
                        i32.add
                        i32.const -2147483648
                        i32.atomic.store
                        local.get 7
                        local.get 17
                        i32.add
                        i32.const -2147483648
                        i32.atomic.store
                        local.get 7
                        local.get 14
                        i32.add
                        i32.const -2147483648
                        i32.atomic.store
                        local.get 7
                        local.get 8
                        i32.add
                        i32.const -2147483648
                        i32.atomic.store
                        local.get 9
                        i32.const 8
                        i32.add
                        local.tee 9
                        local.get 16
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      br 1 (;@8;)
                    end
                    local.get 1
                    local.get 12
                    i32.const 0
                    i32.atomic.rmw.cmpxchg offset=24
                    local.get 12
                    i32.ne
                    br_if 1 (;@7;)
                  end
                end
                local.get 2
                if  ;; label = @7
                  i32.const 0
                  local.set 9
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 15
                      local.get 3
                      i32.load
                      local.tee 7
                      i32.const 255
                      i32.and
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.atomic.load
                      local.tee 8
                      i32.const -1
                      i32.ne
                      if  ;; label = @10
                        local.get 8
                        i32.const 16
                        i32.shr_u
                        local.get 7
                        i32.const 8
                        i32.shr_u
                        i32.eq
                        br_if 1 (;@9;)
                      end
                      block (result i32)  ;; label = @10
                        local.get 10
                        i32.load offset=4
                        local.get 7
                        i32.gt_u
                        if  ;; label = @11
                          local.get 10
                          i32.load offset=20
                          local.tee 8
                          i32.const 810032
                          local.get 8
                          select
                          i32.load offset=12
                          local.get 7
                          local.get 10
                          i32.load
                          i32.const 1
                          i32.sub
                          local.tee 8
                          local.get 7
                          local.get 8
                          i32.lt_u
                          select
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
                          i32.const 65535
                          i32.and
                          br 1 (;@10;)
                        end
                        i32.const 0
                        local.get 10
                        i32.load offset=8
                        br_if 0 (;@10;)
                        drop
                        local.get 10
                        i32.load offset=16
                      end
                      local.set 16
                      local.get 0
                      i32.load offset=116
                      local.set 17
                      local.get 0
                      i32.load offset=120
                      local.set 18
                      f32.const 0x1p-1 (;=0.5;)
                      local.set 23
                      block  ;; label = @10
                        i32.const 810032
                        local.tee 14
                        local.get 10
                        i32.load offset=24
                        local.tee 8
                        i32.const 810032
                        local.get 8
                        select
                        local.tee 8
                        i32.load offset=12
                        local.get 8
                        i32.load offset=16
                        i32.const 24
                        i32.lt_u
                        select
                        local.tee 11
                        i32.load offset=8 align=1
                        local.tee 8
                        if (result i32)  ;; label = @11
                          local.get 11
                          local.get 8
                          i32.const 24
                          i32.shl
                          local.get 8
                          i32.const 65280
                          i32.and
                          i32.const 8
                          i32.shl
                          i32.or
                          local.get 8
                          i32.const 8
                          i32.shr_u
                          i32.const 65280
                          i32.and
                          local.get 8
                          i32.const 24
                          i32.shr_u
                          i32.or
                          i32.or
                          i32.add
                        else
                          i32.const 810032
                        end
                        local.get 7
                        call $fn_270
                        local.tee 14
                        i32.const 16
                        i32.shr_u
                        local.tee 8
                        local.get 11
                        i32.load offset=4 align=1
                        local.tee 7
                        if (result i32)  ;; label = @11
                          local.get 11
                          local.get 7
                          i32.const 24
                          i32.shl
                          local.get 7
                          i32.const 65280
                          i32.and
                          i32.const 8
                          i32.shl
                          i32.or
                          local.get 7
                          i32.const 8
                          i32.shr_u
                          i32.const 65280
                          i32.and
                          local.get 7
                          i32.const 24
                          i32.shr_u
                          i32.or
                          i32.or
                          i32.add
                        else
                          i32.const 810032
                        end
                        local.tee 7
                        i32.load16_u offset=6 align=1
                        local.tee 11
                        i32.const 8
                        i32.shl
                        local.get 11
                        i32.const 8
                        i32.shr_u
                        i32.or
                        i32.const 65535
                        i32.and
                        i32.ge_u
                        br_if 0 (;@10;)
                        local.get 7
                        local.get 8
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.load offset=8 align=1
                        local.tee 8
                        if (result i32)  ;; label = @11
                          local.get 7
                          local.get 8
                          i32.const 24
                          i32.shl
                          local.get 8
                          i32.const 65280
                          i32.and
                          i32.const 8
                          i32.shl
                          i32.or
                          local.get 8
                          i32.const 8
                          i32.shr_u
                          i32.const 65280
                          i32.and
                          local.get 8
                          i32.const 24
                          i32.shr_u
                          i32.or
                          i32.or
                          i32.add
                        else
                          i32.const 810032
                        end
                        local.set 11
                        local.get 7
                        i32.load offset=2 align=1
                        local.tee 8
                        if (result i32)  ;; label = @11
                          local.get 7
                          local.get 8
                          i32.const 24
                          i32.shl
                          local.get 8
                          i32.const 65280
                          i32.and
                          i32.const 8
                          i32.shl
                          i32.or
                          local.get 8
                          i32.const 8
                          i32.shr_u
                          i32.const 65280
                          i32.and
                          local.get 8
                          i32.const 24
                          i32.shr_u
                          i32.or
                          i32.or
                          i32.add
                        else
                          i32.const 810032
                        end
                        local.set 7
                        local.get 11
                        i32.load16_u offset=4 align=1
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 11
                        local.get 14
                        i32.const 65535
                        i32.and
                        local.get 18
                        local.get 17
                        local.get 7
                        local.get 12
                        call $fn_274
                        f32.const 0x1p-1 (;=0.5;)
                        f32.add
                        local.set 23
                      end
                      f32.const 0x0p+0 (;=0;)
                      local.get 23
                      f32.floor
                      local.get 16
                      f32.convert_i32_u
                      f32.add
                      local.tee 23
                      local.get 23
                      f32.const 0x0p+0 (;=0;)
                      f32.le
                      select
                      i32.trunc_sat_f32_u
                      local.tee 8
                      i32.const 65535
                      i32.gt_u
                      br_if 0 (;@9;)
                      local.get 3
                      i32.load
                      local.tee 7
                      i32.const 16777215
                      i32.gt_u
                      br_if 0 (;@9;)
                      local.get 15
                      local.get 7
                      i32.const 255
                      i32.and
                      i32.const 2
                      i32.shl
                      i32.add
                      local.get 7
                      i32.const 8
                      i32.shl
                      i32.const -65536
                      i32.and
                      local.get 8
                      i32.or
                      i32.atomic.store
                    end
                    local.get 5
                    local.get 0
                    i64.load offset=88
                    i32.const 0
                    local.get 8
                    i32.sub
                    i64.extend_i32_u
                    i64.extend16_s
                    i64.mul
                    i64.const 32768
                    i64.add
                    i64.const 16
                    i64.shr_u
                    i64.store32
                    local.get 5
                    local.get 6
                    i32.add
                    local.set 5
                    local.get 3
                    local.get 4
                    i32.add
                    local.set 3
                    local.get 9
                    i32.const 1
                    i32.add
                    local.tee 9
                    local.get 2
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 1
                i32.const 0
                local.get 12
                i32.atomic.rmw.cmpxchg offset=24
                local.set 0
                block  ;; label = @7
                  local.get 12
                  i32.const 810032
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 0
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 12
                  call $free
                end
                br 1 (;@5;)
              end
              block  ;; label = @6
                local.get 7
                i32.atomic.load offset=84
                local.tee 8
                br_if 0 (;@6;)
                local.get 7
                i32.const 84
                i32.add
                local.set 9
                loop  ;; label = @7
                  local.get 7
                  i32.load
                  i32.eqz
                  if  ;; label = @8
                    i32.const 810032
                    local.set 8
                    br 2 (;@6;)
                  end
                  local.get 9
                  call $fn_1958
                  local.tee 8
                  i32.eqz
                  if  ;; label = @8
                    i32.const 810032
                    local.set 8
                  end
                  local.get 9
                  i32.const 0
                  local.get 8
                  i32.atomic.rmw.cmpxchg
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 8
                  call $fn_1470
                  local.get 9
                  i32.atomic.load
                  local.tee 8
                  i32.eqz
                  br_if 0 (;@7;)
                end
              end
              i32.const 810032
              local.get 8
              i32.load
              local.tee 9
              i32.const 810032
              local.get 9
              select
              local.tee 9
              i32.load offset=12
              local.get 9
              i32.load offset=16
              i32.const 20
              i32.lt_u
              select
              i32.load align=1
              i32.eqz
              br_if 1 (;@4;)
              block  ;; label = @6
                local.get 7
                i32.atomic.load offset=60
                local.tee 9
                br_if 0 (;@6;)
                local.get 7
                i32.const 60
                i32.add
                local.set 12
                loop  ;; label = @7
                  local.get 7
                  i32.load
                  i32.eqz
                  if  ;; label = @8
                    i32.const 810032
                    local.set 9
                    br 2 (;@6;)
                  end
                  local.get 12
                  call $fn_1469
                  local.tee 9
                  i32.eqz
                  if  ;; label = @8
                    i32.const 810032
                    local.set 9
                  end
                  local.get 12
                  i32.const 0
                  local.get 9
                  i32.atomic.rmw.cmpxchg
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 9
                  call $fn_1468
                  local.get 12
                  i32.atomic.load
                  local.tee 9
                  i32.eqz
                  br_if 0 (;@7;)
                end
              end
              block  ;; label = @6
                local.get 9
                i32.load offset=16
                if  ;; label = @7
                  block  ;; label = @8
                    local.get 9
                    i32.atomic.load offset=28
                    local.tee 14
                    if  ;; label = @9
                      local.get 9
                      local.get 14
                      i32.const 0
                      i32.atomic.rmw.cmpxchg offset=28
                      local.get 14
                      i32.eq
                      br_if 1 (;@8;)
                    end
                    i32.const 1
                    i32.const 108
                    call $fn_289
                    local.set 14
                  end
                  local.get 14
                  br_if 1 (;@6;)
                end
                local.get 1
                i32.const 0
                local.get 15
                i32.atomic.rmw.cmpxchg offset=20
                br_if 3 (;@3;)
                br 4 (;@2;)
              end
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  i32.atomic.load offset=36
                  local.tee 12
                  i32.eqz
                  if  ;; label = @8
                    i32.const 810032
                    local.tee 12
                    local.get 8
                    i32.load
                    local.tee 7
                    i32.const 810032
                    local.get 7
                    select
                    local.tee 7
                    i32.load offset=12
                    local.get 7
                    i32.load offset=16
                    i32.const 20
                    i32.lt_u
                    select
                    i32.load16_u offset=6 align=1
                    local.tee 7
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 7
                    i32.const 8
                    i32.shl
                    local.get 7
                    i32.const 8
                    i32.shr_u
                    i32.or
                    local.tee 7
                    i32.const 65535
                    i32.and
                    local.tee 16
                    i32.const 2
                    i32.shl
                    i32.const 4
                    i32.add
                    call $malloc
                    local.tee 12
                    i32.eqz
                    if  ;; label = @9
                      i32.const 810032
                      local.set 12
                      br 2 (;@7;)
                    end
                    local.get 12
                    local.get 16
                    i32.store
                    local.get 12
                    i32.const 4
                    i32.add
                    local.set 11
                    i32.const 0
                    local.set 10
                    block  ;; label = @9
                      local.get 7
                      i32.const 65535
                      i32.and
                      i32.const 4
                      i32.lt_u
                      br_if 0 (;@9;)
                      local.get 16
                      i32.const 4
                      i32.sub
                      local.tee 8
                      i32.const 2
                      i32.shr_u
                      i32.const 1
                      i32.add
                      local.tee 18
                      i32.const 3
                      i32.and
                      local.set 17
                      i32.const 0
                      local.set 7
                      local.get 8
                      i32.const 12
                      i32.ge_u
                      if  ;; label = @10
                        local.get 18
                        i32.const 2147483644
                        i32.and
                        local.set 19
                        i32.const 0
                        local.set 18
                        loop  ;; label = @11
                          local.get 11
                          local.get 10
                          i32.const 2
                          i32.shl
                          i32.add
                          local.tee 8
                          i32.const -2147483648
                          i32.atomic.store
                          local.get 8
                          i32.const -2147483648
                          i32.atomic.store offset=4
                          local.get 8
                          i32.const -2147483648
                          i32.atomic.store offset=8
                          local.get 8
                          i32.const -2147483648
                          i32.atomic.store offset=12
                          local.get 8
                          i32.const -2147483648
                          i32.atomic.store offset=16
                          local.get 8
                          i32.const -2147483648
                          i32.atomic.store offset=20
                          local.get 8
                          i32.const -2147483648
                          i32.atomic.store offset=24
                          local.get 8
                          i32.const -2147483648
                          i32.atomic.store offset=28
                          local.get 8
                          i32.const -2147483648
                          i32.atomic.store offset=32
                          local.get 8
                          i32.const -2147483648
                          i32.atomic.store offset=36
                          local.get 8
                          i32.const -2147483648
                          i32.atomic.store offset=40
                          local.get 8
                          i32.const -2147483648
                          i32.atomic.store offset=44
                          local.get 8
                          i32.const -2147483648
                          i32.atomic.store offset=48
                          local.get 8
                          i32.const -2147483648
                          i32.atomic.store offset=52
                          local.get 8
                          i32.const -2147483648
                          i32.atomic.store offset=56
                          local.get 8
                          i32.const -2147483648
                          i32.atomic.store offset=60
                          local.get 10
                          i32.const 16
                          i32.add
                          local.set 10
                          local.get 18
                          i32.const 4
                          i32.add
                          local.tee 18
                          local.get 19
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 17
                      i32.eqz
                      br_if 0 (;@9;)
                      loop  ;; label = @10
                        local.get 11
                        local.get 10
                        i32.const 2
                        i32.shl
                        i32.add
                        local.tee 8
                        i32.const -2147483648
                        i32.atomic.store
                        local.get 8
                        i32.const -2147483648
                        i32.atomic.store offset=4
                        local.get 8
                        i32.const -2147483648
                        i32.atomic.store offset=8
                        local.get 8
                        i32.const -2147483648
                        i32.atomic.store offset=12
                        local.get 10
                        i32.const 4
                        i32.add
                        local.set 10
                        local.get 7
                        i32.const 1
                        i32.add
                        local.tee 7
                        local.get 17
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 10
                    local.get 16
                    i32.ge_u
                    br_if 1 (;@7;)
                    local.get 16
                    local.get 10
                    local.tee 7
                    i32.sub
                    i32.const 7
                    i32.and
                    local.tee 17
                    if  ;; label = @9
                      i32.const 0
                      local.set 8
                      loop  ;; label = @10
                        local.get 11
                        local.get 7
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.const -2147483648
                        i32.atomic.store
                        local.get 7
                        i32.const 1
                        i32.add
                        local.set 7
                        local.get 8
                        i32.const 1
                        i32.add
                        local.tee 8
                        local.get 17
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 10
                    local.get 16
                    i32.sub
                    i32.const -8
                    i32.gt_u
                    br_if 1 (;@7;)
                    local.get 11
                    i32.const 28
                    i32.add
                    local.set 8
                    local.get 11
                    i32.const 24
                    i32.add
                    local.set 17
                    local.get 11
                    i32.const 20
                    i32.add
                    local.set 18
                    local.get 11
                    i32.const 16
                    i32.add
                    local.set 19
                    local.get 11
                    i32.const 12
                    i32.add
                    local.set 20
                    local.get 11
                    i32.const 8
                    i32.add
                    local.set 21
                    local.get 11
                    i32.const 4
                    i32.add
                    local.set 22
                    loop  ;; label = @9
                      local.get 11
                      local.get 7
                      i32.const 2
                      i32.shl
                      local.tee 10
                      i32.add
                      i32.const -2147483648
                      i32.atomic.store
                      local.get 10
                      local.get 22
                      i32.add
                      i32.const -2147483648
                      i32.atomic.store
                      local.get 10
                      local.get 21
                      i32.add
                      i32.const -2147483648
                      i32.atomic.store
                      local.get 10
                      local.get 20
                      i32.add
                      i32.const -2147483648
                      i32.atomic.store
                      local.get 10
                      local.get 19
                      i32.add
                      i32.const -2147483648
                      i32.atomic.store
                      local.get 10
                      local.get 18
                      i32.add
                      i32.const -2147483648
                      i32.atomic.store
                      local.get 10
                      local.get 17
                      i32.add
                      i32.const -2147483648
                      i32.atomic.store
                      local.get 8
                      local.get 10
                      i32.add
                      i32.const -2147483648
                      i32.atomic.store
                      local.get 7
                      i32.const 8
                      i32.add
                      local.tee 7
                      local.get 16
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    br 1 (;@7;)
                  end
                  local.get 1
                  local.get 12
                  i32.const 0
                  i32.atomic.rmw.cmpxchg offset=36
                  local.get 12
                  i32.ne
                  br_if 1 (;@6;)
                end
              end
              local.get 2
              if  ;; label = @6
                i32.const 0
                local.set 7
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 15
                    local.get 3
                    i32.load
                    local.tee 8
                    i32.const 255
                    i32.and
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.atomic.load
                    local.tee 10
                    i32.const -1
                    i32.ne
                    if  ;; label = @9
                      local.get 10
                      i32.const 16
                      i32.shr_u
                      local.get 8
                      i32.const 8
                      i32.shr_u
                      i32.eq
                      br_if 1 (;@8;)
                    end
                    block  ;; label = @9
                      local.get 9
                      i32.load offset=16
                      local.get 8
                      i32.le_u
                      if  ;; label = @10
                        i32.const 0
                        local.set 10
                        br 1 (;@9;)
                      end
                      local.get 13
                      v128.const i32x4 0x7f7fffff 0x7f7fffff 0xff7fffff 0xff7fffff
                      v128.store offset=80 align=4
                      i32.const 0
                      local.set 10
                      local.get 13
                      i32.const 0
                      i32.store8 offset=76
                      local.get 13
                      i32.const 0
                      i32.store offset=68
                      local.get 13
                      local.get 13
                      i32.const 96
                      i32.add
                      i32.store offset=72
                      local.get 13
                      local.get 0
                      i32.store offset=64
                      local.get 0
                      i32.load8_u offset=112
                      i32.const 1
                      i32.eq
                      if  ;; label = @10
                        local.get 0
                        i32.load offset=116
                        local.set 10
                      end
                      local.get 0
                      i32.load offset=120
                      local.set 11
                      local.get 13
                      i32.const 0
                      i32.store offset=60
                      local.get 13
                      i32.const 0
                      i32.store offset=8
                      local.get 13
                      local.get 13
                      v128.load offset=80 align=4
                      v128.store offset=32 align=8
                      local.get 13
                      local.get 10
                      i32.store offset=56
                      local.get 13
                      local.get 11
                      i32.store offset=52
                      local.get 13
                      local.get 13
                      v128.load offset=64 align=4
                      v128.store offset=16 align=8
                      local.get 13
                      local.get 13
                      i64.load offset=52 align=4
                      i64.store
                      block  ;; label = @10
                        local.get 9
                        local.get 0
                        local.get 8
                        local.get 13
                        i32.const 16
                        i32.add
                        local.get 13
                        local.get 14
                        local.get 12
                        call $fn_2384
                        i32.eqz
                        if  ;; label = @11
                          local.get 0
                          i32.load offset=24
                          local.tee 8
                          i32.atomic.load offset=16
                          local.tee 10
                          br_if 1 (;@10;)
                          local.get 8
                          call $fn_950
                          local.set 10
                          br 1 (;@10;)
                        end
                        local.get 13
                        f32.load offset=124
                        local.get 13
                        f32.load offset=136
                        f32.sub
                        f32.const 0x1p-1 (;=0.5;)
                        f32.add
                        f32.floor
                        local.tee 23
                        f32.const 0x0p+0 (;=0;)
                        local.get 23
                        f32.const 0x0p+0 (;=0;)
                        f32.ge
                        select
                        local.tee 23
                        f32.const 0x1p+31 (;=2.14748e+09;)
                        local.get 23
                        f32.const 0x1p+31 (;=2.14748e+09;)
                        f32.le
                        select
                        i32.trunc_sat_f32_u
                        local.set 10
                      end
                      local.get 3
                      i32.load
                      local.set 8
                    end
                    local.get 10
                    i32.const 65535
                    i32.gt_u
                    br_if 0 (;@8;)
                    local.get 8
                    i32.const 16777215
                    i32.gt_u
                    br_if 0 (;@8;)
                    local.get 15
                    local.get 8
                    i32.const 255
                    i32.and
                    i32.const 2
                    i32.shl
                    i32.add
                    local.get 8
                    i32.const 8
                    i32.shl
                    i32.const -65536
                    i32.and
                    local.get 10
                    i32.or
                    i32.atomic.store
                  end
                  local.get 5
                  local.get 0
                  i64.load offset=88
                  i32.const 0
                  local.get 10
                  i32.sub
                  i64.extend_i32_u
                  i64.extend16_s
                  i64.mul
                  i64.const 32768
                  i64.add
                  i64.const 16
                  i64.shr_u
                  i64.store32
                  local.get 5
                  local.get 6
                  i32.add
                  local.set 5
                  local.get 3
                  local.get 4
                  i32.add
                  local.set 3
                  local.get 7
                  i32.const 1
                  i32.add
                  local.tee 7
                  local.get 2
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 1
              i32.const 0
              local.get 12
              i32.atomic.rmw.cmpxchg offset=36
              local.set 0
              block  ;; label = @6
                local.get 12
                i32.const 810032
                i32.eq
                br_if 0 (;@6;)
                local.get 0
                i32.eqz
                br_if 0 (;@6;)
                local.get 12
                call $free
              end
              local.get 9
              i32.const 0
              local.get 14
              i32.atomic.rmw.cmpxchg offset=28
              if  ;; label = @6
                local.get 14
                call $via_font_collection_clear_caches_852
                call $free
              end
            end
            local.get 1
            i32.const 0
            local.get 15
            i32.atomic.rmw.cmpxchg offset=20
            i32.eqz
            br_if 3 (;@1;)
            local.get 15
            call $free
            br 3 (;@1;)
          end
          local.get 1
          i32.const 0
          local.get 15
          i32.atomic.rmw.cmpxchg offset=20
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 15
        call $free
      end
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i64.load offset=88
      local.set 24
      i32.const 0
      local.set 8
      loop  ;; label = @2
        local.get 5
        local.get 24
        i32.const 0
        block (result i32)  ;; label = @3
          local.get 3
          i32.load
          local.tee 0
          local.get 10
          i32.load offset=4
          i32.lt_u
          if  ;; label = @4
            local.get 10
            i32.load offset=20
            local.tee 1
            i32.const 810032
            local.get 1
            select
            i32.load offset=12
            local.get 0
            local.get 10
            i32.load
            i32.const 1
            i32.sub
            local.tee 1
            local.get 0
            local.get 1
            i32.lt_u
            select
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
            br 1 (;@3;)
          end
          i32.const 0
          local.get 10
          i32.load offset=8
          br_if 0 (;@3;)
          drop
          local.get 10
          i32.load offset=16
        end
        i32.sub
        i64.extend_i32_u
        i64.extend16_s
        i64.mul
        i64.const 32768
        i64.add
        i64.const 16
        i64.shr_u
        i64.store32
        local.get 5
        local.get 6
        i32.add
        local.set 5
        local.get 3
        local.get 4
        i32.add
        local.set 3
        local.get 8
        i32.const 1
        i32.add
        local.tee 8
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 13
    i32.const 144
    i32.add
    global.set 0)
  ;; Function 8334
  ;; Public source: hb_ot_get_font_v_extents(hb_font_t*, void*, hb_font_extents_t*, void*) | third_party/externals/harfbuzz/src/hb-ot-font.cc | match: exact
  ;; Initial table slot: 4563
  (func $fn_8334 (type 8) (param i32 i32 i32 i32) (result i32)
    i32.const 0
    local.set 1
    block  ;; label = @1
      local.get 0
      i32.const 1986098019
      local.get 2
      call $fn_1690
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 1986294627
      local.get 2
      i32.const 4
      i32.add
      call $fn_1690
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 1986815856
      local.get 2
      i32.const 8
      i32.add
      call $fn_1690
      local.set 1
    end
    local.get 1)
  ;; Function 8335
  ;; Initial table slot: 4562
  (func $fn_8335 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 i64)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 14
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load
      local.tee 7
      i32.atomic.load offset=20
      local.tee 10
      br_if 0 (;@1;)
      local.get 7
      i32.const 20
      i32.add
      local.set 9
      loop  ;; label = @2
        local.get 7
        i32.load
        i32.eqz
        if  ;; label = @3
          i32.const 810032
          local.set 10
          br 2 (;@1;)
        end
        local.get 9
        call $fn_2385
        local.tee 10
        i32.eqz
        if  ;; label = @3
          i32.const 810032
          local.set 10
        end
        local.get 9
        i32.const 0
        local.get 10
        i32.atomic.rmw.cmpxchg
        i32.eqz
        br_if 1 (;@1;)
        local.get 10
        call $fn_1099
        local.get 9
        i32.atomic.load
        local.tee 10
        i32.eqz
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 10
      i32.load offset=4
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=24
        local.tee 1
        i32.atomic.load offset=16
        local.tee 3
        i32.eqz
        if  ;; label = @3
          local.get 1
          call $fn_950
          local.set 3
        end
        local.get 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i64.load offset=80
        local.get 3
        i32.const 1
        i32.shr_u
        i64.extend_i32_u
        i64.extend16_s
        i64.mul
        i64.const 32768
        i64.add
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        local.set 0
        local.get 2
        i32.const 8
        i32.ge_u
        if  ;; label = @3
          local.get 2
          i32.const -8
          i32.and
          local.set 1
          loop  ;; label = @4
            local.get 5
            local.get 0
            i32.store
            local.get 5
            local.get 6
            i32.add
            local.tee 3
            local.get 0
            i32.store
            local.get 3
            local.get 6
            i32.add
            local.tee 3
            local.get 0
            i32.store
            local.get 3
            local.get 6
            i32.add
            local.tee 3
            local.get 0
            i32.store
            local.get 3
            local.get 6
            i32.add
            local.tee 3
            local.get 0
            i32.store
            local.get 3
            local.get 6
            i32.add
            local.tee 3
            local.get 0
            i32.store
            local.get 3
            local.get 6
            i32.add
            local.tee 3
            local.get 0
            i32.store
            local.get 3
            local.get 6
            i32.add
            local.tee 3
            local.get 0
            i32.store
            local.get 3
            local.get 6
            i32.add
            local.set 5
            local.get 8
            i32.const 8
            i32.add
            local.tee 8
            local.get 1
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 2
        i32.const 7
        i32.and
        local.tee 1
        i32.eqz
        br_if 1 (;@1;)
        i32.const 0
        local.set 8
        loop  ;; label = @3
          local.get 5
          local.get 0
          i32.store
          local.get 5
          local.get 6
          i32.add
          local.set 5
          local.get 8
          i32.const 1
          i32.add
          local.tee 8
          local.get 1
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=112
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 0
        call $fn_3145
        loop  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.atomic.load offset=12
            local.tee 15
            i32.eqz
            if  ;; label = @5
              i32.const 1024
              call $malloc
              local.tee 15
              i32.eqz
              br_if 3 (;@2;)
              local.get 15
              i32.const 0
              i32.const 1024
              memory.fill
              local.get 15
              i32.const 28
              i32.add
              local.set 9
              local.get 15
              i32.const 24
              i32.add
              local.set 12
              local.get 15
              i32.const 20
              i32.add
              local.set 11
              local.get 15
              i32.const 16
              i32.add
              local.set 13
              local.get 15
              i32.const 12
              i32.add
              local.set 16
              local.get 15
              i32.const 8
              i32.add
              local.set 17
              local.get 15
              i32.const 4
              i32.add
              local.set 18
              loop  ;; label = @6
                local.get 8
                local.get 15
                i32.add
                i32.const -1
                i32.atomic.store
                local.get 8
                local.get 18
                i32.add
                i32.const -1
                i32.atomic.store
                local.get 8
                local.get 17
                i32.add
                i32.const -1
                i32.atomic.store
                local.get 8
                local.get 16
                i32.add
                i32.const -1
                i32.atomic.store
                local.get 8
                local.get 13
                i32.add
                i32.const -1
                i32.atomic.store
                local.get 8
                local.get 11
                i32.add
                i32.const -1
                i32.atomic.store
                local.get 8
                local.get 12
                i32.add
                i32.const -1
                i32.atomic.store
                local.get 8
                local.get 9
                i32.add
                i32.const -1
                i32.atomic.store
                local.get 8
                i32.const 32
                i32.add
                local.tee 8
                i32.const 1024
                i32.ne
                br_if 0 (;@6;)
              end
              br 1 (;@4;)
            end
            local.get 1
            local.get 15
            i32.const 0
            i32.atomic.rmw.cmpxchg offset=12
            local.get 15
            i32.ne
            br_if 1 (;@3;)
          end
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              i32.const 810032
              local.get 10
              i32.load offset=24
              local.tee 9
              i32.const 810032
              local.get 9
              select
              local.tee 9
              i32.load offset=12
              local.get 9
              i32.load offset=16
              i32.const 20
              i32.lt_u
              select
              local.tee 9
              i32.load16_u align=1
              if  ;; label = @6
                local.get 9
                i32.load offset=4 align=1
                local.tee 7
                if (result i32)  ;; label = @7
                  local.get 9
                  local.get 7
                  i32.const 24
                  i32.shl
                  local.get 7
                  i32.const 65280
                  i32.and
                  i32.const 8
                  i32.shl
                  i32.or
                  local.get 7
                  i32.const 8
                  i32.shr_u
                  i32.const 65280
                  i32.and
                  local.get 7
                  i32.const 24
                  i32.shr_u
                  i32.or
                  i32.or
                  i32.add
                else
                  i32.const 810032
                end
                local.set 9
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 1
                    i32.atomic.load offset=16
                    local.tee 12
                    i32.eqz
                    if  ;; label = @9
                      local.get 9
                      i32.load offset=2 align=1
                      local.tee 7
                      if (result i32)  ;; label = @10
                        local.get 9
                        local.get 7
                        i32.const 24
                        i32.shl
                        local.get 7
                        i32.const 65280
                        i32.and
                        i32.const 8
                        i32.shl
                        i32.or
                        local.get 7
                        i32.const 8
                        i32.shr_u
                        i32.const 65280
                        i32.and
                        local.get 7
                        i32.const 24
                        i32.shr_u
                        i32.or
                        i32.or
                        i32.add
                      else
                        i32.const 810032
                      end
                      i32.load16_u offset=2 align=1
                      local.tee 7
                      i32.eqz
                      if  ;; label = @10
                        i32.const 810032
                        local.set 12
                        br 2 (;@8;)
                      end
                      local.get 7
                      i32.const 8
                      i32.shl
                      local.get 7
                      i32.const 8
                      i32.shr_u
                      i32.or
                      local.tee 9
                      i32.const 65535
                      i32.and
                      local.tee 16
                      i32.const 2
                      i32.shl
                      i32.const 4
                      i32.add
                      call $malloc
                      local.tee 12
                      i32.eqz
                      if  ;; label = @10
                        i32.const 810032
                        local.set 12
                        br 2 (;@8;)
                      end
                      local.get 12
                      local.get 16
                      i32.store
                      local.get 12
                      i32.const 4
                      i32.add
                      local.set 11
                      i32.const 0
                      local.set 7
                      block  ;; label = @10
                        local.get 9
                        i32.const 65535
                        i32.and
                        i32.const 4
                        i32.lt_u
                        br_if 0 (;@10;)
                        local.get 16
                        i32.const 4
                        i32.sub
                        local.tee 8
                        i32.const 2
                        i32.shr_u
                        i32.const 1
                        i32.add
                        local.tee 13
                        i32.const 3
                        i32.and
                        local.set 17
                        i32.const 0
                        local.set 9
                        local.get 8
                        i32.const 12
                        i32.ge_u
                        if  ;; label = @11
                          local.get 13
                          i32.const 2147483644
                          i32.and
                          local.set 18
                          i32.const 0
                          local.set 13
                          loop  ;; label = @12
                            local.get 11
                            local.get 7
                            i32.const 2
                            i32.shl
                            i32.add
                            local.tee 8
                            i32.const -2147483648
                            i32.atomic.store
                            local.get 8
                            i32.const -2147483648
                            i32.atomic.store offset=4
                            local.get 8
                            i32.const -2147483648
                            i32.atomic.store offset=8
                            local.get 8
                            i32.const -2147483648
                            i32.atomic.store offset=12
                            local.get 8
                            i32.const -2147483648
                            i32.atomic.store offset=16
                            local.get 8
                            i32.const -2147483648
                            i32.atomic.store offset=20
                            local.get 8
                            i32.const -2147483648
                            i32.atomic.store offset=24
                            local.get 8
                            i32.const -2147483648
                            i32.atomic.store offset=28
                            local.get 8
                            i32.const -2147483648
                            i32.atomic.store offset=32
                            local.get 8
                            i32.const -2147483648
                            i32.atomic.store offset=36
                            local.get 8
                            i32.const -2147483648
                            i32.atomic.store offset=40
                            local.get 8
                            i32.const -2147483648
                            i32.atomic.store offset=44
                            local.get 8
                            i32.const -2147483648
                            i32.atomic.store offset=48
                            local.get 8
                            i32.const -2147483648
                            i32.atomic.store offset=52
                            local.get 8
                            i32.const -2147483648
                            i32.atomic.store offset=56
                            local.get 8
                            i32.const -2147483648
                            i32.atomic.store offset=60
                            local.get 7
                            i32.const 16
                            i32.add
                            local.set 7
                            local.get 13
                            i32.const 4
                            i32.add
                            local.tee 13
                            local.get 18
                            i32.ne
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 17
                        i32.eqz
                        br_if 0 (;@10;)
                        loop  ;; label = @11
                          local.get 11
                          local.get 7
                          i32.const 2
                          i32.shl
                          i32.add
                          local.tee 8
                          i32.const -2147483648
                          i32.atomic.store
                          local.get 8
                          i32.const -2147483648
                          i32.atomic.store offset=4
                          local.get 8
                          i32.const -2147483648
                          i32.atomic.store offset=8
                          local.get 8
                          i32.const -2147483648
                          i32.atomic.store offset=12
                          local.get 7
                          i32.const 4
                          i32.add
                          local.set 7
                          local.get 9
                          i32.const 1
                          i32.add
                          local.tee 9
                          local.get 17
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 7
                      local.get 16
                      i32.ge_u
                      br_if 1 (;@8;)
                      local.get 16
                      local.get 7
                      local.tee 9
                      i32.sub
                      i32.const 7
                      i32.and
                      local.tee 13
                      if  ;; label = @10
                        i32.const 0
                        local.set 8
                        loop  ;; label = @11
                          local.get 11
                          local.get 9
                          i32.const 2
                          i32.shl
                          i32.add
                          i32.const -2147483648
                          i32.atomic.store
                          local.get 9
                          i32.const 1
                          i32.add
                          local.set 9
                          local.get 8
                          i32.const 1
                          i32.add
                          local.tee 8
                          local.get 13
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 7
                      local.get 16
                      i32.sub
                      i32.const -8
                      i32.gt_u
                      br_if 1 (;@8;)
                      local.get 11
                      i32.const 28
                      i32.add
                      local.set 8
                      local.get 11
                      i32.const 24
                      i32.add
                      local.set 13
                      local.get 11
                      i32.const 20
                      i32.add
                      local.set 17
                      local.get 11
                      i32.const 16
                      i32.add
                      local.set 18
                      local.get 11
                      i32.const 12
                      i32.add
                      local.set 19
                      local.get 11
                      i32.const 8
                      i32.add
                      local.set 20
                      local.get 11
                      i32.const 4
                      i32.add
                      local.set 21
                      loop  ;; label = @10
                        local.get 11
                        local.get 9
                        i32.const 2
                        i32.shl
                        local.tee 7
                        i32.add
                        i32.const -2147483648
                        i32.atomic.store
                        local.get 7
                        local.get 21
                        i32.add
                        i32.const -2147483648
                        i32.atomic.store
                        local.get 7
                        local.get 20
                        i32.add
                        i32.const -2147483648
                        i32.atomic.store
                        local.get 7
                        local.get 19
                        i32.add
                        i32.const -2147483648
                        i32.atomic.store
                        local.get 7
                        local.get 18
                        i32.add
                        i32.const -2147483648
                        i32.atomic.store
                        local.get 7
                        local.get 17
                        i32.add
                        i32.const -2147483648
                        i32.atomic.store
                        local.get 7
                        local.get 13
                        i32.add
                        i32.const -2147483648
                        i32.atomic.store
                        local.get 7
                        local.get 8
                        i32.add
                        i32.const -2147483648
                        i32.atomic.store
                        local.get 9
                        i32.const 8
                        i32.add
                        local.tee 9
                        local.get 16
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      br 1 (;@8;)
                    end
                    local.get 1
                    local.get 12
                    i32.const 0
                    i32.atomic.rmw.cmpxchg offset=16
                    local.get 12
                    i32.ne
                    br_if 1 (;@7;)
                  end
                end
                local.get 2
                if  ;; label = @7
                  i32.const 0
                  local.set 9
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 15
                      local.get 3
                      i32.load
                      local.tee 7
                      i32.const 255
                      i32.and
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.atomic.load
                      local.tee 8
                      i32.const -1
                      i32.ne
                      if  ;; label = @10
                        local.get 8
                        i32.const 16
                        i32.shr_u
                        local.get 7
                        i32.const 8
                        i32.shr_u
                        i32.eq
                        br_if 1 (;@9;)
                      end
                      block (result i32)  ;; label = @10
                        local.get 10
                        i32.load offset=4
                        local.get 7
                        i32.gt_u
                        if  ;; label = @11
                          local.get 10
                          i32.load offset=20
                          local.tee 8
                          i32.const 810032
                          local.get 8
                          select
                          i32.load offset=12
                          local.get 7
                          local.get 10
                          i32.load
                          i32.const 1
                          i32.sub
                          local.tee 8
                          local.get 7
                          local.get 8
                          i32.lt_u
                          select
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
                          i32.const 65535
                          i32.and
                          br 1 (;@10;)
                        end
                        i32.const 0
                        local.get 10
                        i32.load offset=8
                        br_if 0 (;@10;)
                        drop
                        local.get 10
                        i32.load offset=16
                      end
                      local.set 16
                      local.get 0
                      i32.load offset=116
                      local.set 17
                      local.get 0
                      i32.load offset=120
                      local.set 18
                      f32.const 0x1p-1 (;=0.5;)
                      local.set 23
                      block  ;; label = @10
                        i32.const 810032
                        local.tee 13
                        local.get 10
                        i32.load offset=24
                        local.tee 8
                        i32.const 810032
                        local.get 8
                        select
                        local.tee 8
                        i32.load offset=12
                        local.get 8
                        i32.load offset=16
                        i32.const 20
                        i32.lt_u
                        select
                        local.tee 11
                        i32.load offset=8 align=1
                        local.tee 8
                        if (result i32)  ;; label = @11
                          local.get 11
                          local.get 8
                          i32.const 24
                          i32.shl
                          local.get 8
                          i32.const 65280
                          i32.and
                          i32.const 8
                          i32.shl
                          i32.or
                          local.get 8
                          i32.const 8
                          i32.shr_u
                          i32.const 65280
                          i32.and
                          local.get 8
                          i32.const 24
                          i32.shr_u
                          i32.or
                          i32.or
                          i32.add
                        else
                          i32.const 810032
                        end
                        local.get 7
                        call $fn_270
                        local.tee 13
                        i32.const 16
                        i32.shr_u
                        local.tee 8
                        local.get 11
                        i32.load offset=4 align=1
                        local.tee 7
                        if (result i32)  ;; label = @11
                          local.get 11
                          local.get 7
                          i32.const 24
                          i32.shl
                          local.get 7
                          i32.const 65280
                          i32.and
                          i32.const 8
                          i32.shl
                          i32.or
                          local.get 7
                          i32.const 8
                          i32.shr_u
                          i32.const 65280
                          i32.and
                          local.get 7
                          i32.const 24
                          i32.shr_u
                          i32.or
                          i32.or
                          i32.add
                        else
                          i32.const 810032
                        end
                        local.tee 7
                        i32.load16_u offset=6 align=1
                        local.tee 11
                        i32.const 8
                        i32.shl
                        local.get 11
                        i32.const 8
                        i32.shr_u
                        i32.or
                        i32.const 65535
                        i32.and
                        i32.ge_u
                        br_if 0 (;@10;)
                        local.get 7
                        local.get 8
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.load offset=8 align=1
                        local.tee 8
                        if (result i32)  ;; label = @11
                          local.get 7
                          local.get 8
                          i32.const 24
                          i32.shl
                          local.get 8
                          i32.const 65280
                          i32.and
                          i32.const 8
                          i32.shl
                          i32.or
                          local.get 8
                          i32.const 8
                          i32.shr_u
                          i32.const 65280
                          i32.and
                          local.get 8
                          i32.const 24
                          i32.shr_u
                          i32.or
                          i32.or
                          i32.add
                        else
                          i32.const 810032
                        end
                        local.set 11
                        local.get 7
                        i32.load offset=2 align=1
                        local.tee 8
                        if (result i32)  ;; label = @11
                          local.get 7
                          local.get 8
                          i32.const 24
                          i32.shl
                          local.get 8
                          i32.const 65280
                          i32.and
                          i32.const 8
                          i32.shl
                          i32.or
                          local.get 8
                          i32.const 8
                          i32.shr_u
                          i32.const 65280
                          i32.and
                          local.get 8
                          i32.const 24
                          i32.shr_u
                          i32.or
                          i32.or
                          i32.add
                        else
                          i32.const 810032
                        end
                        local.set 7
                        local.get 11
                        i32.load16_u offset=4 align=1
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 11
                        local.get 13
                        i32.const 65535
                        i32.and
                        local.get 18
                        local.get 17
                        local.get 7
                        local.get 12
                        call $fn_274
                        f32.const 0x1p-1 (;=0.5;)
                        f32.add
                        local.set 23
                      end
                      f32.const 0x0p+0 (;=0;)
                      local.get 23
                      f32.floor
                      local.get 16
                      f32.convert_i32_u
                      f32.add
                      local.tee 23
                      local.get 23
                      f32.const 0x0p+0 (;=0;)
                      f32.le
                      select
                      i32.trunc_sat_f32_u
                      local.tee 8
                      i32.const 65535
                      i32.gt_u
                      br_if 0 (;@9;)
                      local.get 3
                      i32.load
                      local.tee 7
                      i32.const 16777215
                      i32.gt_u
                      br_if 0 (;@9;)
                      local.get 15
                      local.get 7
                      i32.const 255
                      i32.and
                      i32.const 2
                      i32.shl
                      i32.add
                      local.get 7
                      i32.const 8
                      i32.shl
                      i32.const -65536
                      i32.and
                      local.get 8
                      i32.or
                      i32.atomic.store
                    end
                    local.get 5
                    local.get 0
                    i64.load offset=80
                    local.get 8
                    i64.extend_i32_u
                    i64.extend16_s
                    i64.mul
                    i64.const 32768
                    i64.add
                    i64.const 16
                    i64.shr_u
                    i64.store32
                    local.get 5
                    local.get 6
                    i32.add
                    local.set 5
                    local.get 3
                    local.get 4
                    i32.add
                    local.set 3
                    local.get 9
                    i32.const 1
                    i32.add
                    local.tee 9
                    local.get 2
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 1
                i32.const 0
                local.get 12
                i32.atomic.rmw.cmpxchg offset=16
                local.set 0
                block  ;; label = @7
                  local.get 12
                  i32.const 810032
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 0
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 12
                  call $free
                end
                br 1 (;@5;)
              end
              block  ;; label = @6
                local.get 7
                i32.atomic.load offset=84
                local.tee 8
                br_if 0 (;@6;)
                local.get 7
                i32.const 84
                i32.add
                local.set 9
                loop  ;; label = @7
                  local.get 7
                  i32.load
                  i32.eqz
                  if  ;; label = @8
                    i32.const 810032
                    local.set 8
                    br 2 (;@6;)
                  end
                  local.get 9
                  call $fn_1958
                  local.tee 8
                  i32.eqz
                  if  ;; label = @8
                    i32.const 810032
                    local.set 8
                  end
                  local.get 9
                  i32.const 0
                  local.get 8
                  i32.atomic.rmw.cmpxchg
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 8
                  call $fn_1470
                  local.get 9
                  i32.atomic.load
                  local.tee 8
                  i32.eqz
                  br_if 0 (;@7;)
                end
              end
              i32.const 810032
              local.get 8
              i32.load
              local.tee 9
              i32.const 810032
              local.get 9
              select
              local.tee 9
              i32.load offset=12
              local.get 9
              i32.load offset=16
              i32.const 20
              i32.lt_u
              select
              i32.load align=1
              i32.eqz
              br_if 1 (;@4;)
              block  ;; label = @6
                local.get 7
                i32.atomic.load offset=60
                local.tee 9
                br_if 0 (;@6;)
                local.get 7
                i32.const 60
                i32.add
                local.set 12
                loop  ;; label = @7
                  local.get 7
                  i32.load
                  i32.eqz
                  if  ;; label = @8
                    i32.const 810032
                    local.set 9
                    br 2 (;@6;)
                  end
                  local.get 12
                  call $fn_1469
                  local.tee 9
                  i32.eqz
                  if  ;; label = @8
                    i32.const 810032
                    local.set 9
                  end
                  local.get 12
                  i32.const 0
                  local.get 9
                  i32.atomic.rmw.cmpxchg
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 9
                  call $fn_1468
                  local.get 12
                  i32.atomic.load
                  local.tee 9
                  i32.eqz
                  br_if 0 (;@7;)
                end
              end
              block  ;; label = @6
                local.get 9
                i32.load offset=16
                if  ;; label = @7
                  block  ;; label = @8
                    local.get 9
                    i32.atomic.load offset=28
                    local.tee 13
                    if  ;; label = @9
                      local.get 9
                      local.get 13
                      i32.const 0
                      i32.atomic.rmw.cmpxchg offset=28
                      local.get 13
                      i32.eq
                      br_if 1 (;@8;)
                    end
                    i32.const 1
                    i32.const 108
                    call $fn_289
                    local.set 13
                  end
                  local.get 13
                  br_if 1 (;@6;)
                end
                local.get 1
                i32.const 0
                local.get 15
                i32.atomic.rmw.cmpxchg offset=12
                br_if 3 (;@3;)
                br 4 (;@2;)
              end
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  i32.atomic.load offset=36
                  local.tee 12
                  i32.eqz
                  if  ;; label = @8
                    i32.const 810032
                    local.tee 12
                    local.get 8
                    i32.load
                    local.tee 7
                    i32.const 810032
                    local.get 7
                    select
                    local.tee 7
                    i32.load offset=12
                    local.get 7
                    i32.load offset=16
                    i32.const 20
                    i32.lt_u
                    select
                    i32.load16_u offset=6 align=1
                    local.tee 7
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 7
                    i32.const 8
                    i32.shl
                    local.get 7
                    i32.const 8
                    i32.shr_u
                    i32.or
                    local.tee 7
                    i32.const 65535
                    i32.and
                    local.tee 16
                    i32.const 2
                    i32.shl
                    i32.const 4
                    i32.add
                    call $malloc
                    local.tee 12
                    i32.eqz
                    if  ;; label = @9
                      i32.const 810032
                      local.set 12
                      br 2 (;@7;)
                    end
                    local.get 12
                    local.get 16
                    i32.store
                    local.get 12
                    i32.const 4
                    i32.add
                    local.set 11
                    i32.const 0
                    local.set 10
                    block  ;; label = @9
                      local.get 7
                      i32.const 65535
                      i32.and
                      i32.const 4
                      i32.lt_u
                      br_if 0 (;@9;)
                      local.get 16
                      i32.const 4
                      i32.sub
                      local.tee 8
                      i32.const 2
                      i32.shr_u
                      i32.const 1
                      i32.add
                      local.tee 18
                      i32.const 3
                      i32.and
                      local.set 17
                      i32.const 0
                      local.set 7
                      local.get 8
                      i32.const 12
                      i32.ge_u
                      if  ;; label = @10
                        local.get 18
                        i32.const 2147483644
                        i32.and
                        local.set 19
                        i32.const 0
                        local.set 18
                        loop  ;; label = @11
                          local.get 11
                          local.get 10
                          i32.const 2
                          i32.shl
                          i32.add
                          local.tee 8
                          i32.const -2147483648
                          i32.atomic.store
                          local.get 8
                          i32.const -2147483648
                          i32.atomic.store offset=4
                          local.get 8
                          i32.const -2147483648
                          i32.atomic.store offset=8
                          local.get 8
                          i32.const -2147483648
                          i32.atomic.store offset=12
                          local.get 8
                          i32.const -2147483648
                          i32.atomic.store offset=16
                          local.get 8
                          i32.const -2147483648
                          i32.atomic.store offset=20
                          local.get 8
                          i32.const -2147483648
                          i32.atomic.store offset=24
                          local.get 8
                          i32.const -2147483648
                          i32.atomic.store offset=28
                          local.get 8
                          i32.const -2147483648
                          i32.atomic.store offset=32
                          local.get 8
                          i32.const -2147483648
                          i32.atomic.store offset=36
                          local.get 8
                          i32.const -2147483648
                          i32.atomic.store offset=40
                          local.get 8
                          i32.const -2147483648
                          i32.atomic.store offset=44
                          local.get 8
                          i32.const -2147483648
                          i32.atomic.store offset=48
                          local.get 8
                          i32.const -2147483648
                          i32.atomic.store offset=52
                          local.get 8
                          i32.const -2147483648
                          i32.atomic.store offset=56
                          local.get 8
                          i32.const -2147483648
                          i32.atomic.store offset=60
                          local.get 10
                          i32.const 16
                          i32.add
                          local.set 10
                          local.get 18
                          i32.const 4
                          i32.add
                          local.tee 18
                          local.get 19
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 17
                      i32.eqz
                      br_if 0 (;@9;)
                      loop  ;; label = @10
                        local.get 11
                        local.get 10
                        i32.const 2
                        i32.shl
                        i32.add
                        local.tee 8
                        i32.const -2147483648
                        i32.atomic.store
                        local.get 8
                        i32.const -2147483648
                        i32.atomic.store offset=4
                        local.get 8
                        i32.const -2147483648
                        i32.atomic.store offset=8
                        local.get 8
                        i32.const -2147483648
                        i32.atomic.store offset=12
                        local.get 10
                        i32.const 4
                        i32.add
                        local.set 10
                        local.get 7
                        i32.const 1
                        i32.add
                        local.tee 7
                        local.get 17
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 10
                    local.get 16
                    i32.ge_u
                    br_if 1 (;@7;)
                    local.get 16
                    local.get 10
                    local.tee 7
                    i32.sub
                    i32.const 7
                    i32.and
                    local.tee 17
                    if  ;; label = @9
                      i32.const 0
                      local.set 8
                      loop  ;; label = @10
                        local.get 11
                        local.get 7
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.const -2147483648
                        i32.atomic.store
                        local.get 7
                        i32.const 1
                        i32.add
                        local.set 7
                        local.get 8
                        i32.const 1
                        i32.add
                        local.tee 8
                        local.get 17
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 10
                    local.get 16
                    i32.sub
                    i32.const -8
                    i32.gt_u
                    br_if 1 (;@7;)
                    local.get 11
                    i32.const 28
                    i32.add
                    local.set 8
                    local.get 11
                    i32.const 24
                    i32.add
                    local.set 17
                    local.get 11
                    i32.const 20
                    i32.add
                    local.set 18
                    local.get 11
                    i32.const 16
                    i32.add
                    local.set 19
                    local.get 11
                    i32.const 12
                    i32.add
                    local.set 20
                    local.get 11
                    i32.const 8
                    i32.add
                    local.set 21
                    local.get 11
                    i32.const 4
                    i32.add
                    local.set 22
                    loop  ;; label = @9
                      local.get 11
                      local.get 7
                      i32.const 2
                      i32.shl
                      local.tee 10
                      i32.add
                      i32.const -2147483648
                      i32.atomic.store
                      local.get 10
                      local.get 22
                      i32.add
                      i32.const -2147483648
                      i32.atomic.store
                      local.get 10
                      local.get 21
                      i32.add
                      i32.const -2147483648
                      i32.atomic.store
                      local.get 10
                      local.get 20
                      i32.add
                      i32.const -2147483648
                      i32.atomic.store
                      local.get 10
                      local.get 19
                      i32.add
                      i32.const -2147483648
                      i32.atomic.store
                      local.get 10
                      local.get 18
                      i32.add
                      i32.const -2147483648
                      i32.atomic.store
                      local.get 10
                      local.get 17
                      i32.add
                      i32.const -2147483648
                      i32.atomic.store
                      local.get 8
                      local.get 10
                      i32.add
                      i32.const -2147483648
                      i32.atomic.store
                      local.get 7
                      i32.const 8
                      i32.add
                      local.tee 7
                      local.get 16
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    br 1 (;@7;)
                  end
                  local.get 1
                  local.get 12
                  i32.const 0
                  i32.atomic.rmw.cmpxchg offset=36
                  local.get 12
                  i32.ne
                  br_if 1 (;@6;)
                end
              end
              local.get 2
              if  ;; label = @6
                i32.const 0
                local.set 7
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 15
                    local.get 3
                    i32.load
                    local.tee 8
                    i32.const 255
                    i32.and
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.atomic.load
                    local.tee 10
                    i32.const -1
                    i32.ne
                    if  ;; label = @9
                      local.get 10
                      i32.const 16
                      i32.shr_u
                      local.get 8
                      i32.const 8
                      i32.shr_u
                      i32.eq
                      br_if 1 (;@8;)
                    end
                    block  ;; label = @9
                      local.get 9
                      i32.load offset=16
                      local.get 8
                      i32.le_u
                      if  ;; label = @10
                        i32.const 0
                        local.set 10
                        br 1 (;@9;)
                      end
                      local.get 14
                      v128.const i32x4 0x7f7fffff 0x7f7fffff 0xff7fffff 0xff7fffff
                      v128.store offset=80 align=4
                      i32.const 0
                      local.set 10
                      local.get 14
                      i32.const 0
                      i32.store8 offset=76
                      local.get 14
                      i32.const 0
                      i32.store offset=68
                      local.get 14
                      local.get 14
                      i32.const 96
                      i32.add
                      i32.store offset=72
                      local.get 14
                      local.get 0
                      i32.store offset=64
                      local.get 0
                      i32.load8_u offset=112
                      i32.const 1
                      i32.eq
                      if  ;; label = @10
                        local.get 0
                        i32.load offset=116
                        local.set 10
                      end
                      local.get 0
                      i32.load offset=120
                      local.set 11
                      local.get 14
                      i32.const 0
                      i32.store offset=60
                      local.get 14
                      i32.const 0
                      i32.store offset=8
                      local.get 14
                      local.get 14
                      v128.load offset=80 align=4
                      v128.store offset=32 align=8
                      local.get 14
                      local.get 10
                      i32.store offset=56
                      local.get 14
                      local.get 11
                      i32.store offset=52
                      local.get 14
                      local.get 14
                      v128.load offset=64 align=4
                      v128.store offset=16 align=8
                      local.get 14
                      local.get 14
                      i64.load offset=52 align=4
                      i64.store
                      block (result i32)  ;; label = @10
                        local.get 9
                        local.get 0
                        local.get 8
                        local.get 14
                        i32.const 16
                        i32.add
                        local.get 14
                        local.get 13
                        local.get 12
                        call $fn_2384
                        i32.eqz
                        if  ;; label = @11
                          local.get 0
                          i32.load offset=24
                          local.tee 10
                          i32.atomic.load offset=16
                          local.tee 8
                          if (result i32)  ;; label = @12
                            local.get 8
                          else
                            local.get 10
                            call $fn_950
                          end
                          i32.const 1
                          i32.shr_u
                          br 1 (;@10;)
                        end
                        local.get 14
                        f32.load offset=108
                        local.get 14
                        f32.load offset=96
                        f32.sub
                        f32.const 0x1p-1 (;=0.5;)
                        f32.add
                        f32.floor
                        local.tee 23
                        f32.const 0x0p+0 (;=0;)
                        local.get 23
                        f32.const 0x0p+0 (;=0;)
                        f32.ge
                        select
                        local.tee 23
                        f32.const 0x1p+31 (;=2.14748e+09;)
                        local.get 23
                        f32.const 0x1p+31 (;=2.14748e+09;)
                        f32.le
                        select
                        i32.trunc_sat_f32_u
                      end
                      local.set 10
                      local.get 3
                      i32.load
                      local.set 8
                    end
                    local.get 10
                    i32.const 65535
                    i32.gt_u
                    br_if 0 (;@8;)
                    local.get 8
                    i32.const 16777215
                    i32.gt_u
                    br_if 0 (;@8;)
                    local.get 15
                    local.get 8
                    i32.const 255
                    i32.and
                    i32.const 2
                    i32.shl
                    i32.add
                    local.get 8
                    i32.const 8
                    i32.shl
                    i32.const -65536
                    i32.and
                    local.get 10
                    i32.or
                    i32.atomic.store
                  end
                  local.get 5
                  local.get 0
                  i64.load offset=80
                  local.get 10
                  i64.extend_i32_u
                  i64.extend16_s
                  i64.mul
                  i64.const 32768
                  i64.add
                  i64.const 16
                  i64.shr_u
                  i64.store32
                  local.get 5
                  local.get 6
                  i32.add
                  local.set 5
                  local.get 3
                  local.get 4
                  i32.add
                  local.set 3
                  local.get 7
                  i32.const 1
                  i32.add
                  local.tee 7
                  local.get 2
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 1
              i32.const 0
              local.get 12
              i32.atomic.rmw.cmpxchg offset=36
              local.set 0
              block  ;; label = @6
                local.get 12
                i32.const 810032
                i32.eq
                br_if 0 (;@6;)
                local.get 0
                i32.eqz
                br_if 0 (;@6;)
                local.get 12
                call $free
              end
              local.get 9
              i32.const 0
              local.get 13
              i32.atomic.rmw.cmpxchg offset=28
              if  ;; label = @6
                local.get 13
                call $via_font_collection_clear_caches_852
                call $free
              end
            end
            local.get 1
            i32.const 0
            local.get 15
            i32.atomic.rmw.cmpxchg offset=12
            i32.eqz
            br_if 3 (;@1;)
            local.get 15
            call $free
            br 3 (;@1;)
          end
          local.get 1
          i32.const 0
          local.get 15
          i32.atomic.rmw.cmpxchg offset=12
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 15
        call $free
      end
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i64.load offset=80
      local.set 24
      i32.const 0
      local.set 8
      loop  ;; label = @2
        local.get 5
        local.get 24
        block (result i32)  ;; label = @3
          local.get 3
          i32.load
          local.tee 0
          local.get 10
          i32.load offset=4
          i32.lt_u
          if  ;; label = @4
            local.get 10
            i32.load offset=20
            local.tee 1
            i32.const 810032
            local.get 1
            select
            i32.load offset=12
            local.get 0
            local.get 10
            i32.load
            i32.const 1
            i32.sub
            local.tee 1
            local.get 0
            local.get 1
            i32.lt_u
            select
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
            br 1 (;@3;)
          end
          i32.const 0
          local.get 10
          i32.load offset=8
          br_if 0 (;@3;)
          drop
          local.get 10
          i32.load offset=16
        end
        i64.extend_i32_u
        i64.extend16_s
        i64.mul
        i64.const 32768
        i64.add
        i64.const 16
        i64.shr_u
        i64.store32
        local.get 5
        local.get 6
        i32.add
        local.set 5
        local.get 3
        local.get 4
        i32.add
        local.set 3
        local.get 8
        i32.const 1
        i32.add
        local.tee 8
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 14
    i32.const 144
    i32.add
    global.set 0)
  ;; Function 8336
  ;; Public source: hb_ot_get_font_h_extents(hb_font_t*, void*, hb_font_extents_t*, void*) | third_party/externals/harfbuzz/src/hb-ot-font.cc | match: exact
  ;; Initial table slot: 4561
  (func $fn_8336 (type 8) (param i32 i32 i32 i32) (result i32)
    i32.const 0
    local.set 1
    block  ;; label = @1
      local.get 0
      i32.const 1751216995
      local.get 2
      call $fn_1690
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 1751413603
      local.get 2
      i32.const 4
      i32.add
      call $fn_1690
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 1751934832
      local.get 2
      i32.const 8
      i32.add
      call $fn_1690
      local.set 1
    end
    local.get 1)
  ;; Function 8337
  ;; Initial table slot: 4560
  (func $fn_8337 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    block  ;; label = @1
      local.get 1
      i32.load
      local.tee 5
      i32.atomic.load offset=12
      local.tee 1
      br_if 0 (;@1;)
      local.get 5
      i32.const 12
      i32.add
      local.set 0
      loop  ;; label = @2
        local.get 5
        i32.load
        i32.eqz
        if  ;; label = @3
          i32.const 810032
          local.get 2
          local.get 3
          local.get 4
          call $fn_4795
          return
        end
        local.get 0
        call $fn_3102
        local.tee 1
        i32.eqz
        if  ;; label = @3
          i32.const 810032
          local.set 1
        end
        local.get 0
        i32.const 0
        local.get 1
        i32.atomic.rmw.cmpxchg
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        call $fn_3101
        local.get 0
        i32.atomic.load
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
      end
    end
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    call $fn_4795)
  ;; Function 8338
  ;; Initial table slot: 4559
  (func $fn_8338 (type 15) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 1
      i32.load
      local.tee 7
      i32.atomic.load offset=12
      local.tee 1
      br_if 0 (;@1;)
      local.get 7
      i32.const 12
      i32.add
      local.set 0
      loop  ;; label = @2
        local.get 7
        i32.load
        i32.eqz
        if  ;; label = @3
          i32.const 810032
          local.set 1
          br 2 (;@1;)
        end
        local.get 0
        call $fn_3102
        local.tee 1
        i32.eqz
        if  ;; label = @3
          i32.const 810032
          local.set 1
        end
        local.get 0
        i32.const 0
        local.get 1
        i32.atomic.rmw.cmpxchg
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        call $fn_3101
        local.get 0
        i32.atomic.load
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
      end
    end
    i32.const 0
    local.set 0
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=8
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.load
            local.tee 7
            i32.const 255
            i32.and
            i32.const 2
            i32.shl
            local.tee 9
            local.get 1
            i32.load offset=44
            i32.add
            i32.atomic.load
            local.tee 8
            i32.const -1
            i32.eq
            br_if 0 (;@4;)
            local.get 8
            i32.const 19
            i32.shr_u
            local.get 7
            i32.const 8
            i32.shr_u
            i32.ne
            br_if 0 (;@4;)
            local.get 5
            local.get 8
            i32.const 524287
            i32.and
            i32.store
            br 1 (;@3;)
          end
          local.get 1
          i32.load offset=12
          local.get 7
          local.get 5
          local.get 1
          i32.load offset=8
          call_indirect (type 5)
          i32.eqz
          br_if 2 (;@1;)
          local.get 7
          i32.const 2097151
          i32.gt_u
          br_if 0 (;@3;)
          local.get 5
          i32.load
          local.tee 8
          i32.const 524287
          i32.gt_u
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=44
          local.get 9
          i32.add
          local.get 8
          local.get 7
          i32.const 11
          i32.shl
          i32.const -524288
          i32.and
          i32.or
          i32.atomic.store
        end
        local.get 5
        local.get 6
        i32.add
        local.set 5
        local.get 3
        local.get 4
        i32.add
        local.set 3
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
    local.get 0)
  ;; Function 8339
  ;; Initial table slot: 4558
  (func $fn_8339 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 1
      i32.load
      local.tee 4
      i32.atomic.load offset=12
      local.tee 1
      br_if 0 (;@1;)
      local.get 4
      i32.const 12
      i32.add
      local.set 0
      loop  ;; label = @2
        local.get 4
        i32.load
        i32.eqz
        if  ;; label = @3
          i32.const 810032
          local.set 1
          br 2 (;@1;)
        end
        local.get 0
        call $fn_3102
        local.tee 1
        i32.eqz
        if  ;; label = @3
          i32.const 810032
          local.set 1
        end
        local.get 0
        i32.const 0
        local.get 1
        i32.atomic.rmw.cmpxchg
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        call $fn_3101
        local.get 0
        i32.atomic.load
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
      end
    end
    i32.const 0
    local.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=8
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        i32.load offset=44
        local.get 2
        i32.const 255
        i32.and
        local.tee 6
        i32.const 2
        i32.shl
        i32.add
        i32.atomic.load
        local.tee 4
        i32.const -1
        i32.eq
        br_if 0 (;@2;)
        local.get 4
        i32.const 19
        i32.shr_u
        local.get 2
        i32.const 8
        i32.shr_u
        i32.ne
        br_if 0 (;@2;)
        local.get 3
        local.get 4
        i32.const 524287
        i32.and
        i32.store
        i32.const 1
        return
      end
      local.get 1
      i32.load offset=12
      local.get 2
      local.get 3
      local.get 5
      call_indirect (type 5)
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1
      local.set 0
      local.get 2
      i32.const 2097151
      i32.gt_u
      br_if 0 (;@1;)
      local.get 3
      i32.load
      local.tee 3
      i32.const 524287
      i32.gt_u
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=44
      local.get 6
      i32.const 2
      i32.shl
      i32.add
      local.get 3
      local.get 2
      i32.const 11
      i32.shl
      i32.const -524288
      i32.and
      i32.or
      i32.atomic.store
    end
    local.get 0)
  ;; Function 8340
  ;; Initial table slot: 4557
  (func $fn_8340 (type 0) (param i32)
    (local i32)
    block  ;; label = @1
      loop  ;; label = @2
        local.get 0
        i32.atomic.load offset=36
        local.tee 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        local.get 1
        i32.const 0
        i32.atomic.rmw.cmpxchg offset=36
        local.get 1
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 1
      i32.const 810032
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      call $free
    end
    block  ;; label = @1
      loop  ;; label = @2
        local.get 0
        i32.atomic.load offset=28
        local.tee 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        local.get 1
        i32.const 0
        i32.atomic.rmw.cmpxchg offset=28
        local.get 1
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 1
      call $free
    end
    block  ;; label = @1
      loop  ;; label = @2
        local.get 0
        i32.atomic.load offset=32
        local.tee 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        local.get 1
        i32.const 0
        i32.atomic.rmw.cmpxchg offset=32
        local.get 1
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 1
      i32.const 810032
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      call $free
    end
    block  ;; label = @1
      loop  ;; label = @2
        local.get 0
        i32.atomic.load offset=20
        local.tee 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        local.get 1
        i32.const 0
        i32.atomic.rmw.cmpxchg offset=20
        local.get 1
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 1
      call $free
    end
    block  ;; label = @1
      loop  ;; label = @2
        local.get 0
        i32.atomic.load offset=24
        local.tee 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        local.get 1
        i32.const 0
        i32.atomic.rmw.cmpxchg offset=24
        local.get 1
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 1
      i32.const 810032
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      call $free
    end
    block  ;; label = @1
      loop  ;; label = @2
        local.get 0
        i32.atomic.load offset=12
        local.tee 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        local.get 1
        i32.const 0
        i32.atomic.rmw.cmpxchg offset=12
        local.get 1
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 1
      call $free
    end
    block  ;; label = @1
      loop  ;; label = @2
        local.get 0
        i32.atomic.load offset=16
        local.tee 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        local.get 1
        i32.const 0
        i32.atomic.rmw.cmpxchg offset=16
        local.get 1
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 1
      i32.const 810032
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      call $free
    end
    local.get 0
    call $free)
  ;; Function 8341
  ;; Public source: portable::force_opaque(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 209
  (func $fn_8341 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8342
  ;; Initial table slot: 4556
  (func $fn_8342 (type 38) (param i32 i32 i32 f32 f32 f32 f32 i32)
    local.get 1
    i32.load offset=4
    i32.eqz
    if  ;; label = @1
      local.get 1
      i32.const 0
      i32.store8
    end)
  ;; Function 8343
  ;; Public source: hb_paint_bounded_paint_image(hb_paint_funcs_t*, void*, hb_blob_t*, unsigned int, unsigned int, unsigned int, float, hb_glyph_extents_t*, void*) | third_party/externals/harfbuzz/src/hb-paint-bounded.cc | match: exact
  ;; Initial table slot: 4553
  (func $fn_8343 (type 81) (param i32 i32 i32 i32 i32 i32 f32 i32 i32) (result i32)
    local.get 1
    local.get 1
    i32.load offset=4
    local.tee 0
    i32.const 1
    i32.add
    local.tee 2
    i32.store offset=4
    local.get 2
    i32.eqz
    if  ;; label = @1
      local.get 1
      i32.const 0
      i32.store8
      i32.const 1
      return
    end
    local.get 1
    local.get 0
    i32.store offset=4
    i32.const 1)
  ;; Function 8344
  ;; Initial table slot: 4552
  (func $fn_8344 (type 9) (param i32 i32 i32 i32 i32)
    local.get 1
    i32.load offset=4
    i32.eqz
    if  ;; label = @1
      local.get 1
      i32.const 0
      i32.store8
    end)
  ;; Function 8345
  ;; Public source: hb_paint_bounded_pop_group(hb_paint_funcs_t*, void*, hb_paint_composite_mode_t, void*) | third_party/externals/harfbuzz/src/hb-paint-bounded.cc | match: exact
  ;; Initial table slot: 4551
  (func $fn_8345 (type 6) (param i32 i32 i32 i32)
    (local i32 i32)
    local.get 1
    i32.load8_u
    local.set 3
    block  ;; label = @1
      local.get 1
      i32.load offset=12
      local.tee 0
      i32.eqz
      if  ;; label = @2
        i32.const 810032
        i32.load8_u
        local.set 4
        br 1 (;@1;)
      end
      local.get 0
      i32.const 1
      i32.sub
      local.tee 0
      local.get 1
      i32.load offset=16
      i32.add
      i32.load8_u
      local.set 4
      local.get 1
      local.get 0
      i32.store offset=12
    end
    i32.const 1
    local.set 0
    local.get 1
    local.get 4
    i32.const 1
    i32.and
    local.tee 5
    i32.store8
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              br_table 3 (;@2;) 0 (;@5;) 4 (;@1;) 2 (;@3;) 2 (;@3;) 1 (;@4;) 1 (;@4;) 0 (;@5;) 4 (;@1;) 2 (;@3;)
            end
            local.get 3
            local.set 0
            br 2 (;@2;)
          end
          local.get 3
          local.get 5
          i32.and
          local.set 0
          br 1 (;@2;)
        end
        local.get 3
        local.get 4
        i32.or
        i32.const 1
        i32.and
        local.set 0
      end
      local.get 1
      local.get 0
      i32.store8
    end)
  ;; Function 8346
  ;; Public source: hb_paint_bounded_push_group(hb_paint_funcs_t*, void*, void*) | third_party/externals/harfbuzz/src/hb-paint-bounded.cc | match: exact
  ;; Initial table slot: 4550
  (func $fn_8346 (type 4) (param i32 i32 i32)
    local.get 1
    i32.const 8
    i32.add
    local.get 1
    call $fn_344
    local.get 1
    i32.const 1
    i32.store8)
  ;; Function 8347
  ;; Initial table slot: 4548
  (func $fn_8347 (type 75) (param i32 i32 f32 f32 f32 f32 i32)
    local.get 1
    local.get 1
    i32.load offset=4
    i32.const 1
    i32.add
    i32.store offset=4)
  ;; Function 8348
  ;; Initial table slot: 4547
  (func $fn_8348 (type 9) (param i32 i32 i32 i32 i32)
    local.get 1
    local.get 1
    i32.load offset=4
    i32.const 1
    i32.add
    i32.store offset=4)
  ;; Function 8349
  ;; Public source: OT::hb_transforming_pen_close_path(hb_draw_funcs_t*, void*, hb_draw_state_t*, void*) | third_party/externals/harfbuzz/src/OT/Var/VARC/VARC.cc | match: exact
  ;; Initial table slot: 4546
  (func $fn_8349 (type 6) (param i32 i32 i32 i32)
    (local i32 f32 f32)
    local.get 1
    i32.load offset=32
    local.tee 0
    i32.load
    if  ;; label = @1
      local.get 1
      i32.load offset=28
      local.set 3
      local.get 1
      i32.load offset=24
      local.set 1
      local.get 0
      f32.load offset=8
      local.set 5
      block  ;; label = @2
        local.get 0
        f32.load offset=4
        local.tee 6
        local.get 0
        f32.load offset=12
        f32.eq
        if  ;; label = @3
          local.get 5
          local.get 0
          f32.load offset=16
          f32.eq
          br_if 1 (;@2;)
        end
        local.get 1
        i32.load offset=16
        local.set 4
        local.get 1
        local.get 3
        local.get 0
        local.get 6
        local.get 5
        local.get 1
        i32.load offset=32
        local.tee 2
        if (result i32)  ;; label = @3
          local.get 2
          i32.load offset=4
        else
          i32.const 0
        end
        local.get 4
        call_indirect (type 23)
      end
      local.get 1
      i32.load offset=28
      local.set 4
      local.get 1
      local.get 3
      local.get 0
      local.get 1
      i32.load offset=32
      local.tee 2
      if (result i32)  ;; label = @2
        local.get 2
        i32.load offset=16
      else
        i32.const 0
      end
      local.get 4
      call_indirect (type 6)
    end
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 0
    i32.const 0
    i32.store offset=16)
  ;; Function 8350
  ;; Public source: portable::premul_dst(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 208
  (func $fn_8350 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
    local.get 8
    local.get 11
    f32x4.mul
    local.get 9
    local.get 11
    f32x4.mul
    local.get 10
    local.get 11
    f32x4.mul
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8351
  ;; Public source: OT::hb_transforming_pen_cubic_to(hb_draw_funcs_t*, void*, hb_draw_state_t*, float, float, float, float, float, float, void*) | third_party/externals/harfbuzz/src/OT/Var/VARC/VARC.cc | match: exact
  ;; Initial table slot: 4545
  (func $fn_8351 (type 22) (param i32 i32 i32 f32 f32 f32 f32 f32 f32 i32)
    (local f32 f32 f32 f32 f32 f32 i32)
    local.get 1
    i32.load offset=28
    local.set 2
    local.get 1
    i32.load offset=24
    local.set 0
    local.get 1
    f32.load offset=12
    local.set 10
    local.get 1
    f32.load offset=4
    local.set 11
    local.get 1
    f32.load offset=20
    local.set 12
    local.get 1
    f32.load offset=8
    local.set 13
    local.get 1
    f32.load
    local.set 14
    local.get 1
    f32.load offset=16
    local.set 15
    local.get 1
    i32.load offset=32
    local.tee 1
    i32.load
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 2
      local.get 1
      call $fn_302
    end
    local.get 0
    i32.load offset=24
    local.set 16
    local.get 0
    local.get 2
    local.get 1
    local.get 15
    local.get 3
    local.get 14
    f32.mul
    f32.add
    local.get 4
    local.get 13
    f32.mul
    f32.add
    local.get 12
    local.get 3
    local.get 11
    f32.mul
    f32.add
    local.get 4
    local.get 10
    f32.mul
    f32.add
    local.get 15
    local.get 5
    local.get 14
    f32.mul
    f32.add
    local.get 6
    local.get 13
    f32.mul
    f32.add
    local.get 12
    local.get 5
    local.get 11
    f32.mul
    f32.add
    local.get 6
    local.get 10
    f32.mul
    f32.add
    local.get 15
    local.get 7
    local.get 14
    f32.mul
    f32.add
    local.get 8
    local.get 13
    f32.mul
    f32.add
    local.tee 3
    local.get 12
    local.get 7
    local.get 11
    f32.mul
    f32.add
    local.get 8
    local.get 10
    f32.mul
    f32.add
    local.tee 4
    local.get 0
    i32.load offset=32
    local.tee 9
    if (result i32)  ;; label = @1
      local.get 9
      i32.load offset=12
    else
      i32.const 0
    end
    local.get 16
    call_indirect (type 22)
    local.get 1
    local.get 4
    f32.store offset=16
    local.get 1
    local.get 3
    f32.store offset=12)
  ;; Function 8352
  ;; Public source: OT::hb_transforming_pen_quadratic_to(hb_draw_funcs_t*, void*, hb_draw_state_t*, float, float, float, float, void*) | third_party/externals/harfbuzz/src/OT/Var/VARC/VARC.cc | match: exact
  ;; Initial table slot: 4544
  (func $fn_8352 (type 38) (param i32 i32 i32 f32 f32 f32 f32 i32)
    (local f32 f32 f32 f32 f32 f32 i32)
    local.get 1
    i32.load offset=28
    local.set 2
    local.get 1
    i32.load offset=24
    local.set 0
    local.get 1
    f32.load offset=12
    local.set 8
    local.get 1
    f32.load offset=4
    local.set 9
    local.get 1
    f32.load offset=20
    local.set 10
    local.get 1
    f32.load offset=8
    local.set 11
    local.get 1
    f32.load
    local.set 12
    local.get 1
    f32.load offset=16
    local.set 13
    local.get 1
    i32.load offset=32
    local.tee 1
    i32.load
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 2
      local.get 1
      call $fn_302
    end
    local.get 0
    i32.load offset=20
    local.set 14
    local.get 0
    local.get 2
    local.get 1
    local.get 13
    local.get 3
    local.get 12
    f32.mul
    f32.add
    local.get 4
    local.get 11
    f32.mul
    f32.add
    local.get 10
    local.get 3
    local.get 9
    f32.mul
    f32.add
    local.get 4
    local.get 8
    f32.mul
    f32.add
    local.get 13
    local.get 5
    local.get 12
    f32.mul
    f32.add
    local.get 6
    local.get 11
    f32.mul
    f32.add
    local.tee 3
    local.get 10
    local.get 5
    local.get 9
    f32.mul
    f32.add
    local.get 6
    local.get 8
    f32.mul
    f32.add
    local.tee 4
    local.get 0
    i32.load offset=32
    local.tee 7
    if (result i32)  ;; label = @1
      local.get 7
      i32.load offset=8
    else
      i32.const 0
    end
    local.get 14
    call_indirect (type 38)
    local.get 1
    local.get 4
    f32.store offset=16
    local.get 1
    local.get 3
    f32.store offset=12)
  ;; Function 8353
  ;; Public source: OT::hb_transforming_pen_line_to(hb_draw_funcs_t*, void*, hb_draw_state_t*, float, float, void*) | third_party/externals/harfbuzz/src/OT/Var/VARC/VARC.cc | match: exact
  ;; Initial table slot: 4543
  (func $fn_8353 (type 23) (param i32 i32 i32 f32 f32 i32)
    (local f32 f32 f32 f32 f32 f32 i32)
    local.get 1
    i32.load offset=28
    local.set 2
    local.get 1
    i32.load offset=24
    local.set 0
    local.get 1
    f32.load offset=12
    local.set 7
    local.get 1
    f32.load offset=4
    local.set 8
    local.get 1
    f32.load offset=20
    local.set 9
    local.get 1
    f32.load offset=8
    local.set 6
    local.get 1
    f32.load
    local.set 10
    local.get 1
    f32.load offset=16
    local.set 11
    local.get 1
    i32.load offset=32
    local.tee 1
    i32.load
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 2
      local.get 1
      call $fn_302
    end
    local.get 0
    i32.load offset=16
    local.set 12
    local.get 0
    local.get 2
    local.get 1
    local.get 11
    local.get 3
    local.get 10
    f32.mul
    f32.add
    local.get 4
    local.get 6
    f32.mul
    f32.add
    local.tee 6
    local.get 9
    local.get 3
    local.get 8
    f32.mul
    f32.add
    local.get 4
    local.get 7
    f32.mul
    f32.add
    local.tee 3
    local.get 0
    i32.load offset=32
    local.tee 5
    if (result i32)  ;; label = @1
      local.get 5
      i32.load offset=4
    else
      i32.const 0
    end
    local.get 12
    call_indirect (type 23)
    local.get 1
    local.get 3
    f32.store offset=16
    local.get 1
    local.get 6
    f32.store offset=12)
  ;; Function 8354
  ;; Public source: OT::hb_transforming_pen_move_to(hb_draw_funcs_t*, void*, hb_draw_state_t*, float, float, void*) | third_party/externals/harfbuzz/src/OT/Var/VARC/VARC.cc | match: exact
  ;; Initial table slot: 4542
  (func $fn_8354 (type 23) (param i32 i32 i32 f32 f32 i32)
    (local i32 f32 f32 f32 f32 f32 f32 f32 f32)
    local.get 1
    f32.load offset=12
    local.set 8
    local.get 1
    f32.load offset=4
    local.set 9
    local.get 1
    f32.load offset=20
    local.set 10
    local.get 1
    f32.load offset=8
    local.set 11
    local.get 1
    f32.load
    local.set 12
    local.get 1
    f32.load offset=16
    local.set 13
    local.get 1
    i32.load offset=32
    local.tee 0
    i32.load
    if  ;; label = @1
      local.get 1
      i32.load offset=28
      local.set 2
      local.get 1
      i32.load offset=24
      local.set 1
      local.get 0
      f32.load offset=8
      local.set 7
      block  ;; label = @2
        local.get 0
        f32.load offset=4
        local.tee 14
        local.get 0
        f32.load offset=12
        f32.eq
        if  ;; label = @3
          local.get 7
          local.get 0
          f32.load offset=16
          f32.eq
          br_if 1 (;@2;)
        end
        local.get 1
        i32.load offset=16
        local.set 6
        local.get 1
        local.get 2
        local.get 0
        local.get 14
        local.get 7
        local.get 1
        i32.load offset=32
        local.tee 5
        if (result i32)  ;; label = @3
          local.get 5
          i32.load offset=4
        else
          i32.const 0
        end
        local.get 6
        call_indirect (type 23)
      end
      local.get 1
      i32.load offset=28
      local.set 6
      i32.const 0
      local.set 5
      local.get 1
      local.get 2
      local.get 0
      local.get 1
      i32.load offset=32
      local.tee 1
      if (result i32)  ;; label = @2
        local.get 1
        i32.load offset=16
      else
        i32.const 0
      end
      local.get 6
      call_indirect (type 6)
      local.get 0
      i32.const 0
      i32.store offset=8
      local.get 0
      i64.const 0
      i64.store align=4
    end
    local.get 0
    local.get 10
    local.get 3
    local.get 9
    f32.mul
    f32.add
    local.get 4
    local.get 8
    f32.mul
    f32.add
    f32.store offset=16
    local.get 0
    local.get 13
    local.get 3
    local.get 12
    f32.mul
    f32.add
    local.get 4
    local.get 11
    f32.mul
    f32.add
    f32.store offset=12)
  ;; Function 8355
  ;; Public source: portable::premul(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 207
  (func $fn_8355 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 7
    f32x4.mul
    local.get 5
    local.get 7
    f32x4.mul
    local.get 6
    local.get 7
    f32x4.mul
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8356
  ;; Public source: portable::clamp_gamut(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 206
  (func $fn_8356 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 7
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 7
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.gt
    v128.bitselect
    local.tee 7
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 7
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    f32x4.lt
    v128.bitselect
    local.tee 7
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.gt
    v128.bitselect
    f32x4.pmin
    local.get 7
    local.get 5
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 5
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.gt
    v128.bitselect
    f32x4.pmin
    local.get 7
    local.get 6
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 6
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.gt
    v128.bitselect
    f32x4.pmin
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8357
  ;; Public source: portable::clamp_a_01(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 205
  (func $fn_8357 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 7
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.pmax
    f32x4.pmin
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8358
  ;; Public source: hb_outline_recording_pen_close_path(hb_draw_funcs_t*, void*, hb_draw_state_t*, void*) | third_party/externals/harfbuzz/src/hb-outline.cc | match: exact
  ;; Initial table slot: 4541
  (func $fn_8358 (type 6) (param i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.load offset=16
      local.tee 0
      local.get 1
      i32.load offset=12
      i32.ge_s
      if  ;; label = @2
        local.get 1
        i32.const 12
        i32.add
        local.get 0
        i32.const 1
        i32.add
        i32.const 0
        call $fn_242
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=16
        local.set 0
      end
      local.get 1
      local.get 0
      i32.const 1
      i32.add
      i32.store offset=16
      local.get 1
      i32.load offset=20
      local.get 0
      i32.const 2
      i32.shl
      i32.add
      local.get 1
      i32.load offset=4
      i32.store
      return
    end
    i32.const 1858944
    i32.const 810032
    i32.load
    i32.store)
  ;; Function 8359
  ;; Public source: hb_outline_recording_pen_cubic_to(hb_draw_funcs_t*, void*, hb_draw_state_t*, float, float, float, float, float, float, void*) | third_party/externals/harfbuzz/src/hb-outline.cc | match: exact
  ;; Initial table slot: 4540
  (func $fn_8359 (type 22) (param i32 i32 i32 f32 f32 f32 f32 f32 f32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=4
        local.tee 0
        local.get 1
        i32.load
        i32.ge_s
        if  ;; label = @3
          local.get 1
          local.get 0
          i32.const 1
          i32.add
          i32.const 0
          call $fn_223
          i32.eqz
          br_if 1 (;@2;)
          local.get 1
          i32.load offset=4
          local.set 0
        end
        local.get 1
        local.get 0
        i32.const 1
        i32.add
        local.tee 2
        i32.store offset=4
        local.get 1
        i32.load offset=8
        local.get 0
        i32.const 12
        i32.mul
        i32.add
        local.tee 0
        i32.const 3
        i32.store offset=8
        local.get 0
        local.get 4
        f32.store offset=4
        local.get 0
        local.get 3
        f32.store
        br 1 (;@1;)
      end
      i32.const 1858944
      i32.const 810032
      i64.load
      i64.store
      i32.const 1858952
      i32.const 810040
      i32.load
      i32.store
      local.get 1
      i32.load offset=4
      local.set 2
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load
        local.get 2
        i32.le_s
        if  ;; label = @3
          local.get 1
          local.get 2
          i32.const 1
          i32.add
          i32.const 0
          call $fn_223
          i32.eqz
          br_if 1 (;@2;)
          local.get 1
          i32.load offset=4
          local.set 2
        end
        local.get 1
        local.get 2
        i32.const 1
        i32.add
        local.tee 0
        i32.store offset=4
        local.get 1
        i32.load offset=8
        local.get 2
        i32.const 12
        i32.mul
        i32.add
        local.tee 2
        i32.const 3
        i32.store offset=8
        local.get 2
        local.get 6
        f32.store offset=4
        local.get 2
        local.get 5
        f32.store
        br 1 (;@1;)
      end
      i32.const 1858944
      i32.const 810032
      i64.load
      i64.store
      i32.const 1858952
      i32.const 810040
      i32.load
      i32.store
      local.get 1
      i32.load offset=4
      local.set 0
    end
    block  ;; label = @1
      local.get 1
      i32.load
      local.get 0
      i32.le_s
      if  ;; label = @2
        local.get 1
        local.get 0
        i32.const 1
        i32.add
        i32.const 0
        call $fn_223
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=4
        local.set 0
      end
      local.get 1
      local.get 0
      i32.const 1
      i32.add
      i32.store offset=4
      local.get 1
      i32.load offset=8
      local.get 0
      i32.const 12
      i32.mul
      i32.add
      local.tee 0
      i32.const 3
      i32.store offset=8
      local.get 0
      local.get 8
      f32.store offset=4
      local.get 0
      local.get 7
      f32.store
      return
    end
    i32.const 1858944
    i32.const 810032
    i64.load
    i64.store
    i32.const 1858952
    i32.const 810040
    i32.load
    i32.store)
  ;; Function 8360
  ;; Public source: portable::clamp_01(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 204
  (func $fn_8360 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.pmax
    f32x4.pmin
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 5
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.pmax
    f32x4.pmin
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 6
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.pmax
    f32x4.pmin
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 7
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.pmax
    f32x4.pmin
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8361
  ;; Public source: hb_outline_recording_pen_quadratic_to(hb_draw_funcs_t*, void*, hb_draw_state_t*, float, float, float, float, void*) | third_party/externals/harfbuzz/src/hb-outline.cc | match: exact
  ;; Initial table slot: 4539
  (func $fn_8361 (type 38) (param i32 i32 i32 f32 f32 f32 f32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=4
        local.tee 2
        local.get 1
        i32.load
        i32.ge_s
        if  ;; label = @3
          local.get 1
          local.get 2
          i32.const 1
          i32.add
          i32.const 0
          call $fn_223
          i32.eqz
          br_if 1 (;@2;)
          local.get 1
          i32.load offset=4
          local.set 2
        end
        local.get 1
        local.get 2
        i32.const 1
        i32.add
        local.tee 0
        i32.store offset=4
        local.get 1
        i32.load offset=8
        local.get 2
        i32.const 12
        i32.mul
        i32.add
        local.tee 2
        i32.const 2
        i32.store offset=8
        local.get 2
        local.get 4
        f32.store offset=4
        local.get 2
        local.get 3
        f32.store
        br 1 (;@1;)
      end
      i32.const 1858944
      i32.const 810032
      i64.load
      i64.store
      i32.const 1858952
      i32.const 810040
      i32.load
      i32.store
      local.get 1
      i32.load offset=4
      local.set 0
    end
    block  ;; label = @1
      local.get 1
      i32.load
      local.get 0
      i32.le_s
      if  ;; label = @2
        local.get 1
        local.get 0
        i32.const 1
        i32.add
        i32.const 0
        call $fn_223
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=4
        local.set 0
      end
      local.get 1
      local.get 0
      i32.const 1
      i32.add
      i32.store offset=4
      local.get 1
      i32.load offset=8
      local.get 0
      i32.const 12
      i32.mul
      i32.add
      local.tee 0
      i32.const 2
      i32.store offset=8
      local.get 0
      local.get 6
      f32.store offset=4
      local.get 0
      local.get 5
      f32.store
      return
    end
    i32.const 1858944
    i32.const 810032
    i64.load
    i64.store
    i32.const 1858952
    i32.const 810040
    i32.load
    i32.store)
  ;; Function 8362
  ;; Public source: hb_outline_recording_pen_line_to(hb_draw_funcs_t*, void*, hb_draw_state_t*, float, float, void*) | third_party/externals/harfbuzz/src/hb-outline.cc | match: exact
  ;; Initial table slot: 4538
  (func $fn_8362 (type 23) (param i32 i32 i32 f32 f32 i32)
    block  ;; label = @1
      local.get 1
      i32.load offset=4
      local.tee 0
      local.get 1
      i32.load
      i32.ge_s
      if  ;; label = @2
        local.get 1
        local.get 0
        i32.const 1
        i32.add
        i32.const 0
        call $fn_223
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=4
        local.set 0
      end
      local.get 1
      local.get 0
      i32.const 1
      i32.add
      i32.store offset=4
      local.get 1
      i32.load offset=8
      local.get 0
      i32.const 12
      i32.mul
      i32.add
      local.tee 0
      i32.const 1
      i32.store offset=8
      local.get 0
      local.get 4
      f32.store offset=4
      local.get 0
      local.get 3
      f32.store
      return
    end
    i32.const 1858944
    i32.const 810032
    i64.load
    i64.store
    i32.const 1858952
    i32.const 810040
    i32.load
    i32.store)
  ;; Function 8363
  ;; Public source: hb_outline_recording_pen_move_to(hb_draw_funcs_t*, void*, hb_draw_state_t*, float, float, void*) | third_party/externals/harfbuzz/src/hb-outline.cc | match: exact
  ;; Initial table slot: 4537
  (func $fn_8363 (type 23) (param i32 i32 i32 f32 f32 i32)
    block  ;; label = @1
      local.get 1
      i32.load offset=4
      local.tee 0
      local.get 1
      i32.load
      i32.ge_s
      if  ;; label = @2
        local.get 1
        local.get 0
        i32.const 1
        i32.add
        i32.const 0
        call $fn_223
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=4
        local.set 0
      end
      local.get 1
      local.get 0
      i32.const 1
      i32.add
      i32.store offset=4
      local.get 1
      i32.load offset=8
      local.get 0
      i32.const 12
      i32.mul
      i32.add
      local.tee 0
      i32.const 0
      i32.store offset=8
      local.get 0
      local.get 4
      f32.store offset=4
      local.get 0
      local.get 3
      f32.store
      return
    end
    i32.const 1858944
    i32.const 810032
    i64.load
    i64.store
    i32.const 1858952
    i32.const 810040
    i32.load
    i32.store)
  ;; Function 8364
  ;; Initial table slot: 4536
  (func $fn_8364 (type 38) (param i32 i32 i32 f32 f32 f32 f32 i32)
    local.get 1
    call $fn_2388)
  ;; Function 8365
  ;; Public source: hb_paint_extents_paint_image(hb_paint_funcs_t*, void*, hb_blob_t*, unsigned int, unsigned int, unsigned int, float, hb_glyph_extents_t*, void*) | third_party/externals/harfbuzz/src/hb-paint-extents.cc | match: exact
  ;; Initial table slot: 4533
  (func $fn_8365 (type 81) (param i32 i32 i32 i32 i32 i32 f32 i32 i32) (result i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 0
    global.set 0
    block  ;; label = @1
      local.get 7
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 7
        br 1 (;@1;)
      end
      local.get 7
      i32.load offset=4
      local.set 2
      local.get 7
      i32.load offset=12
      local.set 3
      local.get 7
      i32.load offset=8
      local.set 4
      local.get 0
      local.get 7
      i32.load
      f32.convert_i32_s
      local.tee 6
      f32.store offset=16
      local.get 0
      local.get 6
      local.get 4
      f32.convert_i32_s
      f32.add
      f32.store offset=24
      local.get 0
      local.get 2
      f32.convert_i32_s
      local.tee 6
      f32.store offset=28
      local.get 0
      local.get 6
      local.get 3
      f32.convert_i32_s
      f32.add
      f32.store offset=20
      local.get 0
      local.get 0
      v128.load offset=16 align=4
      v128.store align=8
      local.get 1
      local.get 0
      call $fn_3151
      local.get 1
      call $fn_2388
      i32.const 1
      local.set 7
      local.get 1
      i32.load offset=16
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.const 1
      i32.sub
      i32.store offset=16
    end
    local.get 0
    i32.const 32
    i32.add
    global.set 0
    local.get 7)
  ;; Function 8366
  ;; Public source: portable::swap_src_dst(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 203
  (func $fn_8366 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8367
  ;; Initial table slot: 4532
  (func $fn_8367 (type 9) (param i32 i32 i32 i32 i32)
    local.get 1
    call $fn_2388)
  ;; Function 8368
  ;; Public source: hb_paint_extents_pop_group(hb_paint_funcs_t*, void*, hb_paint_composite_mode_t, void*) | third_party/externals/harfbuzz/src/hb-paint-extents.cc | match: exact
  ;; Initial table slot: 4531
  (func $fn_8368 (type 6) (param i32 i32 i32 i32)
    (local v128 v128)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=28
            local.tee 0
            i32.eqz
            if  ;; label = @5
              i32.const 810036
              v128.load align=4
              local.set 4
              i32.const 810032
              i32.load
              local.set 3
              br 1 (;@4;)
            end
            local.get 1
            i32.load offset=32
            local.get 0
            i32.const 20
            i32.mul
            i32.add
            local.tee 3
            i32.const 16
            i32.sub
            v128.load align=4
            local.set 4
            local.get 3
            i32.const 20
            i32.sub
            i32.load
            local.set 3
            local.get 1
            local.get 0
            i32.const 1
            i32.sub
            local.tee 0
            i32.store offset=28
            local.get 0
            br_if 1 (;@3;)
          end
          i32.const 1858944
          local.tee 0
          i32.const 810032
          v128.load
          v128.store
          i32.const 1858960
          i32.const 810048
          i32.load
          i32.store
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=32
        local.get 0
        i32.const 20
        i32.mul
        i32.add
        i32.const 20
        i32.sub
        local.set 0
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 2
                br_table 3 (;@3;) 0 (;@6;) 5 (;@1;) 2 (;@4;) 2 (;@4;) 1 (;@5;) 1 (;@5;) 0 (;@6;) 5 (;@1;) 2 (;@4;)
              end
              local.get 0
              local.get 4
              v128.store offset=4 align=4
              local.get 0
              local.get 3
              i32.store
              br 4 (;@1;)
            end
            block  ;; label = @5
              local.get 3
              i32.const 1
              i32.sub
              br_table 0 (;@5;) 2 (;@3;) 4 (;@1;)
            end
            block  ;; label = @5
              local.get 0
              i32.load
              br_table 3 (;@2;) 0 (;@5;) 4 (;@1;)
            end
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 4
                  f32x4.extract_lane 0
                  local.get 4
                  f32x4.extract_lane 2
                  f32.ge
                  br_if 0 (;@7;)
                  local.get 4
                  f32x4.extract_lane 1
                  local.get 4
                  f32x4.extract_lane 3
                  f32.ge
                  br_if 0 (;@7;)
                  local.get 0
                  v128.load offset=4 align=4
                  local.tee 5
                  f32x4.extract_lane 0
                  local.get 5
                  f32x4.extract_lane 2
                  f32.ge
                  br_if 0 (;@7;)
                  local.get 5
                  f32x4.extract_lane 1
                  local.get 5
                  f32x4.extract_lane 3
                  f32.ge
                  i32.eqz
                  br_if 1 (;@6;)
                end
                local.get 0
                v128.const i32x4 0x00000000 0x00000000 0xbf800000 0xbf800000
                v128.store offset=4 align=4
                br 1 (;@5;)
              end
              local.get 0
              local.get 5
              local.get 4
              local.get 5
              local.get 4
              f32x4.ge
              local.get 5
              local.get 4
              f32x4.le
              i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
              v128.bitselect
              local.tee 4
              v128.store offset=4 align=4
              local.get 4
              f32x4.extract_lane 0
              local.get 4
              f32x4.extract_lane 2
              f32.ge
              br_if 0 (;@5;)
              local.get 4
              f32x4.extract_lane 1
              local.get 4
              f32x4.extract_lane 3
              f32.ge
              i32.eqz
              br_if 4 (;@1;)
            end
            br 1 (;@3;)
          end
          block  ;; label = @4
            block  ;; label = @5
              local.get 3
              br_table 0 (;@5;) 1 (;@4;) 4 (;@1;)
            end
            local.get 0
            i32.const 0
            i32.store
            br 3 (;@1;)
          end
          block  ;; label = @4
            local.get 0
            i32.load
            i32.const 1
            i32.sub
            br_table 0 (;@4;) 2 (;@2;) 3 (;@1;)
          end
          local.get 4
          f32x4.extract_lane 0
          local.get 4
          f32x4.extract_lane 2
          f32.ge
          br_if 2 (;@1;)
          local.get 4
          f32x4.extract_lane 1
          local.get 4
          f32x4.extract_lane 3
          f32.ge
          br_if 2 (;@1;)
          local.get 0
          v128.load offset=4 align=4
          local.tee 5
          f32x4.extract_lane 0
          local.get 5
          f32x4.extract_lane 2
          f32.ge
          local.get 5
          f32x4.extract_lane 1
          local.get 5
          f32x4.extract_lane 3
          f32.ge
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 4
            v128.store offset=4 align=4
            br 3 (;@1;)
          end
          local.get 0
          local.get 5
          local.get 4
          local.get 5
          local.get 4
          f32x4.le
          local.get 5
          local.get 4
          f32x4.ge
          i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
          v128.bitselect
          v128.store offset=4 align=4
          br 2 (;@1;)
        end
        local.get 0
        i32.const 2
        i32.store
        br 1 (;@1;)
      end
      local.get 0
      local.get 4
      v128.store offset=4 align=4
      local.get 0
      i32.const 1
      i32.store
    end)
  ;; Function 8369
  ;; Public source: hb_paint_extents_push_group(hb_paint_funcs_t*, void*, void*) | third_party/externals/harfbuzz/src/hb-paint-extents.cc | match: exact
  ;; Initial table slot: 4530
  (func $fn_8369 (type 4) (param i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.load offset=28
      local.tee 0
      local.get 1
      i32.load offset=24
      i32.ge_s
      if  ;; label = @2
        local.get 1
        i32.const 24
        i32.add
        local.get 0
        i32.const 1
        i32.add
        call $fn_1321
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=28
        local.set 0
      end
      local.get 1
      local.get 0
      i32.const 1
      i32.add
      i32.store offset=28
      local.get 1
      i32.load offset=32
      local.get 0
      i32.const 20
      i32.mul
      i32.add
      local.tee 0
      v128.const i32x4 0x00000000 0x00000000 0xbf800000 0xbf800000
      v128.store offset=4 align=4
      local.get 0
      i32.const 2
      i32.store
      return
    end
    i32.const 1858944
    i32.const 810032
    v128.load
    v128.store
    i32.const 1858960
    i32.const 810048
    i32.load
    i32.store)
  ;; Function 8370
  ;; Initial table slot: 4529
  (func $fn_8370 (type 4) (param i32 i32 i32)
    local.get 1
    i32.load offset=16
    local.tee 0
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.const 1
      i32.sub
      i32.store offset=16
    end)
  ;; Function 8371
  ;; Public source: hb_paint_extents_push_clip_rectangle(hb_paint_funcs_t*, void*, float, float, float, float, void*) | third_party/externals/harfbuzz/src/hb-paint-extents.cc | match: exact
  ;; Initial table slot: 4528
  (func $fn_8371 (type 75) (param i32 i32 f32 f32 f32 f32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    local.get 4
    f32.store offset=24
    local.get 0
    local.get 5
    f32.store offset=28
    local.get 0
    local.get 3
    f32.store offset=20
    local.get 0
    local.get 2
    f32.store offset=16
    local.get 0
    local.get 0
    v128.load offset=16 align=4
    v128.store align=8
    local.get 1
    local.get 0
    call $fn_3151
    local.get 0
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 8372
  ;; Public source: hb_paint_extents_push_clip_glyph(hb_paint_funcs_t*, void*, unsigned int, hb_font_t*, void*) | third_party/externals/harfbuzz/src/hb-paint-extents.cc | match: exact
  ;; Initial table slot: 4527
  (func $fn_8372 (type 9) (param i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0xbf800000 0xbf800000
    v128.store offset=16
    local.get 3
    local.get 2
    call $fn_4825
    local.get 0
    i32.const 16
    i32.add
    call $fn_4731
    drop
    local.get 0
    local.get 0
    v128.load offset=16
    v128.store align=8
    local.get 1
    local.get 0
    call $fn_3151
    local.get 0
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 8373
  ;; Public source: hb_paint_extents_push_transform(hb_paint_funcs_t*, void*, float, float, float, float, float, float, void*) | third_party/externals/harfbuzz/src/hb-paint-extents.cc | match: exact
  ;; Initial table slot: 4525
  (func $fn_8373 (type 39) (param i32 i32 f32 f32 f32 f32 f32 f32 i32)
    (local i32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    local.get 7
    f32.store offset=28
    local.get 0
    local.get 6
    f32.store offset=24
    local.get 0
    local.get 5
    f32.store offset=20
    local.get 0
    local.get 4
    f32.store offset=16
    local.get 0
    local.get 3
    f32.store offset=12
    local.get 0
    local.get 2
    f32.store offset=8
    block  ;; label = @1
      local.get 1
      i32.load offset=4
      local.tee 8
      i32.eqz
      if  ;; label = @2
        i32.const 1858944
        local.tee 9
        i32.const 810032
        v128.load
        v128.store
        i32.const 1858960
        i32.const 810048
        i64.load
        i64.store
        local.get 1
        i32.load offset=4
        local.set 8
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=8
      local.get 8
      i32.const 24
      i32.mul
      i32.add
      i32.const 24
      i32.sub
      local.set 9
    end
    local.get 0
    f32.load offset=20
    local.set 6
    local.get 9
    f32.load offset=12
    local.set 2
    local.get 0
    f32.load offset=16
    local.set 7
    local.get 9
    f32.load offset=4
    local.set 3
    local.get 9
    f32.load offset=8
    local.set 4
    local.get 9
    f32.load
    local.set 5
    local.get 0
    f32.load offset=12
    local.set 10
    local.get 0
    f32.load offset=8
    local.set 11
    local.get 0
    f32.load offset=28
    local.set 12
    local.get 0
    f32.load offset=24
    local.set 13
    local.get 9
    f32.load offset=20
    local.set 14
    local.get 9
    f32.load offset=16
    local.set 15
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load
        local.get 8
        i32.le_s
        if  ;; label = @3
          local.get 1
          local.get 8
          i32.const 1
          i32.add
          call $fn_1695
          i32.eqz
          br_if 1 (;@2;)
          local.get 1
          i32.load offset=4
          local.set 8
        end
        local.get 1
        local.get 8
        i32.const 1
        i32.add
        i32.store offset=4
        local.get 1
        i32.load offset=8
        local.get 8
        i32.const 24
        i32.mul
        i32.add
        local.tee 1
        local.get 14
        local.get 3
        local.get 13
        f32.mul
        local.get 2
        local.get 12
        f32.mul
        f32.add
        f32.add
        f32.store offset=20
        local.get 1
        local.get 15
        local.get 5
        local.get 13
        f32.mul
        local.get 4
        local.get 12
        f32.mul
        f32.add
        f32.add
        f32.store offset=16
        local.get 1
        local.get 3
        local.get 7
        f32.mul
        local.get 2
        local.get 6
        f32.mul
        f32.add
        f32.store offset=12
        local.get 1
        local.get 5
        local.get 7
        f32.mul
        local.get 4
        local.get 6
        f32.mul
        f32.add
        f32.store offset=8
        local.get 1
        local.get 3
        local.get 11
        f32.mul
        local.get 2
        local.get 10
        f32.mul
        f32.add
        f32.store offset=4
        local.get 1
        local.get 5
        local.get 11
        f32.mul
        local.get 4
        local.get 10
        f32.mul
        f32.add
        f32.store
        br 1 (;@1;)
      end
      i32.const 1858944
      i32.const 810032
      v128.load
      v128.store
      i32.const 1858960
      i32.const 810048
      i64.load
      i64.store
    end
    local.get 0
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 8374
  ;; Public source: portable::move_dst_src(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 202
  (func $fn_8374 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8375
  ;; Public source: hb_draw_extents_cubic_to(hb_draw_funcs_t*, void*, hb_draw_state_t*, float, float, float, float, float, float, void*) | third_party/externals/harfbuzz/src/hb-draw.cc | match: exact
  ;; Initial table slot: 4524
  (func $fn_8375 (type 22) (param i32 i32 i32 f32 f32 f32 f32 f32 f32 i32)
    (local f32 f32 f32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          f32.load
          local.tee 11
          local.get 1
          f32.load offset=8
          local.tee 10
          f32.gt
          if  ;; label = @4
            local.get 3
            local.set 10
            local.get 4
            local.set 11
            br 1 (;@3;)
          end
          local.get 10
          local.get 3
          local.get 3
          local.get 10
          f32.le
          select
          local.set 10
          local.get 10
          local.get 11
          local.get 3
          local.get 3
          local.get 11
          f32.ge
          select
          local.tee 3
          f32.lt
          if  ;; label = @4
            local.get 5
            local.set 10
            local.get 6
            local.set 3
            br 2 (;@2;)
          end
          local.get 1
          f32.load offset=12
          local.tee 11
          local.get 4
          local.get 4
          local.get 11
          f32.le
          select
          local.set 11
          local.get 1
          f32.load offset=4
          local.tee 12
          local.get 4
          local.get 4
          local.get 12
          f32.ge
          select
          local.set 4
        end
        local.get 10
        local.get 5
        local.get 5
        local.get 10
        f32.le
        select
        local.tee 10
        local.get 3
        local.get 5
        local.get 3
        local.get 5
        f32.le
        select
        local.tee 5
        f32.lt
        br_if 1 (;@1;)
        local.get 11
        local.get 6
        local.get 6
        local.get 11
        f32.le
        select
        local.set 3
        local.get 4
        local.get 6
        local.get 4
        local.get 6
        f32.le
        select
        local.set 6
      end
      local.get 1
      local.get 3
      local.get 8
      local.get 3
      local.get 8
      f32.ge
      select
      f32.store offset=12
      local.get 1
      local.get 10
      local.get 7
      local.get 7
      local.get 10
      f32.le
      select
      f32.store offset=8
      local.get 1
      local.get 6
      local.get 8
      local.get 6
      local.get 8
      f32.le
      select
      f32.store offset=4
      local.get 1
      local.get 5
      local.get 7
      local.get 5
      local.get 7
      f32.le
      select
      f32.store
      return
    end
    local.get 1
    local.get 8
    f32.store offset=12
    local.get 1
    local.get 7
    f32.store
    local.get 1
    local.get 7
    f32.store offset=8
    local.get 1
    local.get 8
    f32.store offset=4)
  ;; Function 8376
  ;; Public source: hb_draw_extents_quadratic_to(hb_draw_funcs_t*, void*, hb_draw_state_t*, float, float, float, float, void*) | third_party/externals/harfbuzz/src/hb-draw.cc | match: exact
  ;; Initial table slot: 4523
  (func $fn_8376 (type 38) (param i32 i32 i32 f32 f32 f32 f32 i32)
    (local f32 f32 f32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        f32.load
        local.tee 8
        local.get 1
        f32.load offset=8
        local.tee 9
        f32.gt
        if  ;; label = @3
          local.get 3
          local.set 9
          local.get 4
          local.set 8
          br 1 (;@2;)
        end
        local.get 9
        local.get 3
        local.get 3
        local.get 9
        f32.le
        select
        local.tee 9
        local.get 8
        local.get 3
        local.get 3
        local.get 8
        f32.ge
        select
        local.tee 3
        f32.lt
        br_if 1 (;@1;)
        local.get 1
        f32.load offset=12
        local.tee 8
        local.get 4
        local.get 4
        local.get 8
        f32.le
        select
        local.set 8
        local.get 1
        f32.load offset=4
        local.tee 10
        local.get 4
        local.get 4
        local.get 10
        f32.ge
        select
        local.set 4
      end
      local.get 1
      local.get 8
      local.get 6
      local.get 6
      local.get 8
      f32.le
      select
      f32.store offset=12
      local.get 1
      local.get 9
      local.get 5
      local.get 5
      local.get 9
      f32.le
      select
      f32.store offset=8
      local.get 1
      local.get 4
      local.get 6
      local.get 4
      local.get 6
      f32.le
      select
      f32.store offset=4
      local.get 1
      local.get 3
      local.get 5
      local.get 3
      local.get 5
      f32.le
      select
      f32.store
      return
    end
    local.get 1
    local.get 6
    f32.store offset=12
    local.get 1
    local.get 5
    f32.store
    local.get 1
    local.get 5
    f32.store offset=8
    local.get 1
    local.get 6
    f32.store offset=4)
  ;; Function 8377
  ;; Public source: hb_draw_quadratic_to_nil(hb_draw_funcs_t*, void*, hb_draw_state_t*, float, float, float, float, void*) | third_party/externals/harfbuzz/src/hb-draw.cc | match: exact
  ;; Initial table slot: 4518
  (func $fn_8377 (type 38) (param i32 i32 i32 f32 f32 f32 f32 i32)
    (local f32 i32)
    local.get 0
    i32.load offset=24
    local.set 9
    local.get 0
    local.get 1
    local.get 2
    local.get 2
    f32.load offset=12
    local.tee 8
    local.get 3
    local.get 8
    f32.sub
    f32.const 0x1.555556p-1 (;=0.666667;)
    f32.mul
    f32.add
    local.get 2
    f32.load offset=16
    local.tee 8
    local.get 4
    local.get 8
    f32.sub
    f32.const 0x1.555556p-1 (;=0.666667;)
    f32.mul
    f32.add
    local.get 5
    local.get 3
    local.get 5
    f32.sub
    f32.const 0x1.555556p-1 (;=0.666667;)
    f32.mul
    f32.add
    local.get 6
    local.get 4
    local.get 6
    f32.sub
    f32.const 0x1.555556p-1 (;=0.666667;)
    f32.mul
    f32.add
    local.get 5
    local.get 6
    local.get 0
    i32.load offset=32
    local.tee 7
    if (result i32)  ;; label = @1
      local.get 7
      i32.load offset=12
    else
      i32.const 0
    end
    local.get 9
    call_indirect (type 22))
  ;; Function 8378
  ;; Public source: portable::move_src_dst(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 201
  (func $fn_8378 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8379
  ;; Initial table slot: 4511
  (func $fn_8379 (type 38) (param i32 i32 i32 f32 f32 f32 f32 i32))
  ;; Function 8380
  ;; Public source: portable::RGB_to_BGR1(unsigned int*, unsigned char const*, int) | src/core/SkSwizzler_opts.cpp | match: exact
  ;; Initial table slot: 195
  (func $fn_8380 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 2
        i32.const 28
        i32.lt_u
        if  ;; label = @3
          local.get 1
          local.set 3
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 0
          local.get 1
          local.get 2
          i32.const 3
          i32.mul
          i32.add
          i32.ge_u
          br_if 0 (;@3;)
          local.get 1
          local.get 0
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          i32.ge_u
          br_if 0 (;@3;)
          local.get 1
          local.set 3
          br 1 (;@2;)
        end
        local.get 1
        local.get 2
        i32.const 2147483644
        i32.and
        local.tee 5
        i32.const 3
        i32.mul
        i32.add
        local.set 3
        loop  ;; label = @3
          local.get 0
          local.get 6
          i32.const 2
          i32.shl
          i32.add
          local.get 1
          local.get 6
          i32.const 3
          i32.mul
          i32.add
          local.tee 4
          i32.const 9
          i32.add
          local.get 4
          i32.const 6
          i32.add
          local.get 4
          i32.const 3
          i32.add
          local.get 4
          v128.load8_splat
          v128.load8_lane 4
          v128.load8_lane 8
          v128.load8_lane 12
          i32.const 16
          i32x4.shl
          local.get 4
          i32.const 10
          i32.add
          local.get 4
          i32.const 7
          i32.add
          local.get 4
          i32.const 4
          i32.add
          local.get 4
          v128.load8_splat offset=1
          v128.load8_lane 1
          v128.load8_lane 2
          v128.load8_lane 3
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32.const 8
          i32x4.shl
          v128.or
          local.get 4
          i32.const 11
          i32.add
          local.get 4
          i32.const 8
          i32.add
          local.get 4
          i32.const 5
          i32.add
          local.get 4
          v128.load8_splat offset=2
          v128.load8_lane 1
          v128.load8_lane 2
          v128.load8_lane 3
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.or
          v128.const i32x4 0xff000000 0xff000000 0xff000000 0xff000000
          v128.or
          v128.store align=4
          local.get 6
          i32.const 4
          i32.add
          local.tee 6
          local.get 5
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 2
        local.get 5
        i32.eq
        br_if 1 (;@1;)
      end
      local.get 5
      i32.const 1
      i32.or
      local.set 1
      local.get 2
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        local.get 5
        i32.const 2
        i32.shl
        i32.add
        local.get 3
        i32.load8_u offset=2
        local.get 3
        i32.load8_u
        i32.const 16
        i32.shl
        local.get 3
        i32.load8_u offset=1
        i32.const 8
        i32.shl
        i32.or
        i32.or
        i32.const -16777216
        i32.or
        i32.store
        local.get 1
        local.set 5
        local.get 3
        i32.const 3
        i32.add
        local.set 3
      end
      local.get 1
      local.get 2
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.const 4
      i32.add
      local.set 1
      loop  ;; label = @2
        local.get 0
        local.get 5
        i32.const 2
        i32.shl
        local.tee 4
        i32.add
        local.get 3
        i32.load8_u offset=2
        local.get 3
        i32.load8_u
        i32.const 16
        i32.shl
        local.get 3
        i32.load8_u offset=1
        i32.const 8
        i32.shl
        i32.or
        i32.or
        i32.const -16777216
        i32.or
        i32.store
        local.get 1
        local.get 4
        i32.add
        local.get 3
        i32.load8_u offset=5
        local.get 3
        i32.load8_u offset=3
        i32.const 16
        i32.shl
        local.get 3
        i32.load8_u offset=4
        i32.const 8
        i32.shl
        i32.or
        i32.or
        i32.const -16777216
        i32.or
        i32.store
        local.get 3
        i32.const 6
        i32.add
        local.set 3
        local.get 5
        i32.const 2
        i32.add
        local.tee 5
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8381
  ;; Initial table slot: 4508
  (func $fn_8381 (type 81) (param i32 i32 i32 i32 i32 i32 f32 i32 i32) (result i32)
    i32.const 0)
  ;; Function 8382
  ;; Initial table slot: 4505
  (func $fn_8382 (type 75) (param i32 i32 f32 f32 f32 f32 i32))
  ;; Function 8383
  ;; Public source: portable::RGB_to_RGB1(unsigned int*, unsigned char const*, int) | src/core/SkSwizzler_opts.cpp | match: exact
  ;; Initial table slot: 194
  (func $fn_8383 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 2
        i32.const 28
        i32.lt_u
        if  ;; label = @3
          local.get 1
          local.set 3
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 0
          local.get 1
          local.get 2
          i32.const 3
          i32.mul
          i32.add
          i32.ge_u
          br_if 0 (;@3;)
          local.get 1
          local.get 0
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          i32.ge_u
          br_if 0 (;@3;)
          local.get 1
          local.set 3
          br 1 (;@2;)
        end
        local.get 1
        local.get 2
        i32.const 2147483644
        i32.and
        local.tee 5
        i32.const 3
        i32.mul
        i32.add
        local.set 3
        loop  ;; label = @3
          local.get 0
          local.get 6
          i32.const 2
          i32.shl
          i32.add
          local.get 1
          local.get 6
          i32.const 3
          i32.mul
          i32.add
          local.tee 4
          i32.const 10
          i32.add
          local.get 4
          i32.const 7
          i32.add
          local.get 4
          i32.const 4
          i32.add
          local.get 4
          v128.load8_splat offset=1
          v128.load8_lane 1
          v128.load8_lane 2
          v128.load8_lane 3
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32.const 8
          i32x4.shl
          local.get 4
          i32.const 9
          i32.add
          local.get 4
          i32.const 6
          i32.add
          local.get 4
          i32.const 3
          i32.add
          local.get 4
          v128.load8_splat
          v128.load8_lane 1
          v128.load8_lane 2
          v128.load8_lane 3
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.or
          local.get 4
          i32.const 11
          i32.add
          local.get 4
          i32.const 8
          i32.add
          local.get 4
          i32.const 5
          i32.add
          local.get 4
          v128.load8_splat offset=2
          v128.load8_lane 4
          v128.load8_lane 8
          v128.load8_lane 12
          i32.const 16
          i32x4.shl
          v128.or
          v128.const i32x4 0xff000000 0xff000000 0xff000000 0xff000000
          v128.or
          v128.store align=4
          local.get 6
          i32.const 4
          i32.add
          local.tee 6
          local.get 5
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 2
        local.get 5
        i32.eq
        br_if 1 (;@1;)
      end
      local.get 5
      i32.const 1
      i32.or
      local.set 1
      local.get 2
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        local.get 5
        i32.const 2
        i32.shl
        i32.add
        local.get 3
        i32.load16_u align=1
        local.get 3
        i32.load8_u offset=2
        i32.const 16
        i32.shl
        i32.or
        i32.const -16777216
        i32.or
        i32.store
        local.get 1
        local.set 5
        local.get 3
        i32.const 3
        i32.add
        local.set 3
      end
      local.get 1
      local.get 2
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.const 4
      i32.add
      local.set 1
      loop  ;; label = @2
        local.get 0
        local.get 5
        i32.const 2
        i32.shl
        local.tee 4
        i32.add
        local.get 3
        i32.load16_u align=1
        local.get 3
        i32.load8_u offset=2
        i32.const 16
        i32.shl
        i32.or
        i32.const -16777216
        i32.or
        i32.store
        local.get 1
        local.get 4
        i32.add
        local.get 3
        i32.load16_u offset=3 align=1
        local.get 3
        i32.load8_u offset=5
        i32.const 16
        i32.shl
        i32.or
        i32.const -16777216
        i32.or
        i32.store
        local.get 3
        i32.const 6
        i32.add
        local.set 3
        local.get 5
        i32.const 2
        i32.add
        local.tee 5
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8384
  ;; Initial table slot: 4502
  (func $fn_8384 (type 39) (param i32 i32 f32 f32 f32 f32 f32 f32 i32))
  ;; Function 8385
  ;; Initial table slot: 4499
  (func $fn_8385 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load8_u offset=19
    local.get 1
    i32.load8_u offset=19
    i32.sub)
  ;; Function 8386
  ;; Public source: setup_masks_myanmar(hb_ot_shape_plan_t const*, hb_buffer_t*, hb_font_t*) | third_party/externals/harfbuzz/src/hb-ot-shaper-myanmar.cc | match: exact
  ;; Initial table slot: 4501
  (func $fn_8386 (type 4) (param i32 i32 i32)
    (local i32)
    local.get 1
    local.get 1
    i32.load8_u offset=168
    i32.const 192
    i32.or
    i32.store8 offset=168
    local.get 1
    i32.load offset=72
    local.tee 0
    if  ;; label = @1
      local.get 1
      i32.load offset=84
      local.set 2
      i32.const 0
      local.set 1
      loop  ;; label = @2
        local.get 2
        local.get 1
        i32.const 20
        i32.mul
        i32.add
        local.tee 3
        local.get 3
        i32.load
        call $fn_3153
        i32.store8 offset=18
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 0
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8387
  ;; Initial table slot: 4498
  (func $fn_8387 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 7
    global.set 0
    local.get 2
    local.get 1
    i32.const 42497
    i32.const 0
    call $fn_309
    if  ;; label = @1
      local.get 1
      local.get 2
      i32.const 1
      i32.const 11
      i32.const -1
      i32.const -1
      call $fn_2389
      local.set 15
      local.get 2
      i32.load offset=72
      local.tee 13
      if  ;; label = @2
        local.get 13
        i32.const 1
        i32.sub
        local.set 3
        i32.const 0
        local.set 0
        local.get 2
        i32.load offset=84
        i32.const 15
        i32.add
        local.tee 5
        i32.load8_u
        local.set 9
        loop  ;; label = @3
          block  ;; label = @4
            local.get 0
            local.get 3
            i32.eq
            if  ;; label = @5
              local.get 13
              local.set 0
              br 1 (;@4;)
            end
            local.get 9
            local.get 5
            local.get 0
            i32.const 1
            i32.add
            local.tee 0
            i32.const 20
            i32.mul
            i32.add
            i32.load8_u
            i32.eq
            br_if 1 (;@3;)
          end
        end
        local.get 2
        i32.load offset=84
        local.tee 10
        i32.load8_u offset=15
        local.set 4
        i32.const 0
        local.set 3
        loop  ;; label = @3
          local.get 0
          local.set 9
          block  ;; label = @4
            local.get 4
            i32.const 14
            i32.and
            br_if 0 (;@4;)
            block (result i32)  ;; label = @5
              block  ;; label = @6
                local.get 0
                local.get 3
                i32.const 3
                i32.add
                local.tee 0
                i32.lt_u
                br_if 0 (;@6;)
                local.get 10
                local.get 3
                i32.const 20
                i32.mul
                i32.add
                local.tee 4
                i32.load8_u offset=18
                i32.const 15
                i32.ne
                br_if 0 (;@6;)
                local.get 4
                i32.load8_u offset=38
                i32.const 32
                i32.ne
                br_if 0 (;@6;)
                i32.const 3
                local.get 4
                i32.load8_u offset=58
                i32.const 4
                i32.eq
                br_if 1 (;@5;)
                drop
              end
              local.get 3
              local.set 0
              i32.const 0
            end
            local.set 5
            block (result i32)  ;; label = @5
              local.get 3
              local.get 0
              local.get 9
              i32.ge_u
              br_if 0 (;@5;)
              drop
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 10
                  local.get 0
                  i32.const 20
                  i32.mul
                  i32.add
                  local.tee 4
                  i32.load8_u offset=12
                  i32.const 32
                  i32.and
                  br_if 0 (;@7;)
                  local.get 4
                  i32.load8_u offset=18
                  local.tee 4
                  i32.const 31
                  i32.gt_u
                  br_if 0 (;@7;)
                  i32.const 1
                  local.get 4
                  i32.shl
                  i32.const 297990
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  br 2 (;@5;)
                end
                local.get 0
                i32.const 1
                i32.add
                local.tee 0
                local.get 9
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 3
            end
            local.set 4
            local.get 3
            local.tee 0
            local.get 0
            local.get 5
            i32.add
            local.tee 5
            i32.lt_u
            if  ;; label = @5
              local.get 10
              i32.const 19
              i32.add
              local.set 6
              loop  ;; label = @6
                local.get 6
                local.get 0
                i32.const 20
                i32.mul
                i32.add
                i32.const 5
                i32.store8
                local.get 0
                i32.const 1
                i32.add
                local.tee 0
                local.get 5
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 5
              local.set 0
            end
            local.get 0
            local.get 4
            i32.lt_u
            if  ;; label = @5
              local.get 10
              i32.const 19
              i32.add
              local.set 6
              block  ;; label = @6
                local.get 4
                local.get 0
                i32.sub
                local.tee 8
                i32.const 16
                i32.ge_u
                if  ;; label = @7
                  local.get 0
                  i32x4.splat
                  local.tee 17
                  v128.const i32x4 0x0000000c 0x0000000d 0x0000000e 0x0000000f
                  i32x4.add
                  local.set 18
                  local.get 17
                  v128.const i32x4 0x00000008 0x00000009 0x0000000a 0x0000000b
                  i32x4.add
                  local.set 19
                  local.get 17
                  v128.const i32x4 0x00000004 0x00000005 0x00000006 0x00000007
                  i32x4.add
                  local.set 20
                  local.get 17
                  v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
                  i32x4.add
                  local.set 17
                  local.get 0
                  local.get 8
                  i32.const -16
                  i32.and
                  local.tee 11
                  i32.add
                  local.set 0
                  i32.const 0
                  local.set 5
                  loop  ;; label = @8
                    local.get 6
                    local.get 17
                    v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                    i32x4.mul
                    local.tee 16
                    i32x4.extract_lane 0
                    i32.add
                    i32.const 3
                    i32.store8
                    local.get 6
                    local.get 16
                    i32x4.extract_lane 1
                    i32.add
                    i32.const 3
                    i32.store8
                    local.get 6
                    local.get 16
                    i32x4.extract_lane 2
                    i32.add
                    i32.const 3
                    i32.store8
                    local.get 6
                    local.get 16
                    i32x4.extract_lane 3
                    i32.add
                    i32.const 3
                    i32.store8
                    local.get 6
                    local.get 20
                    v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                    i32x4.mul
                    local.tee 16
                    i32x4.extract_lane 0
                    i32.add
                    i32.const 3
                    i32.store8
                    local.get 6
                    local.get 16
                    i32x4.extract_lane 1
                    i32.add
                    i32.const 3
                    i32.store8
                    local.get 6
                    local.get 16
                    i32x4.extract_lane 2
                    i32.add
                    i32.const 3
                    i32.store8
                    local.get 6
                    local.get 16
                    i32x4.extract_lane 3
                    i32.add
                    i32.const 3
                    i32.store8
                    local.get 6
                    local.get 19
                    v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                    i32x4.mul
                    local.tee 16
                    i32x4.extract_lane 0
                    i32.add
                    i32.const 3
                    i32.store8
                    local.get 6
                    local.get 16
                    i32x4.extract_lane 1
                    i32.add
                    i32.const 3
                    i32.store8
                    local.get 6
                    local.get 16
                    i32x4.extract_lane 2
                    i32.add
                    i32.const 3
                    i32.store8
                    local.get 6
                    local.get 16
                    i32x4.extract_lane 3
                    i32.add
                    i32.const 3
                    i32.store8
                    local.get 6
                    local.get 18
                    v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                    i32x4.mul
                    local.tee 16
                    i32x4.extract_lane 0
                    i32.add
                    i32.const 3
                    i32.store8
                    local.get 6
                    local.get 16
                    i32x4.extract_lane 1
                    i32.add
                    i32.const 3
                    i32.store8
                    local.get 6
                    local.get 16
                    i32x4.extract_lane 2
                    i32.add
                    i32.const 3
                    i32.store8
                    local.get 6
                    local.get 16
                    i32x4.extract_lane 3
                    i32.add
                    i32.const 3
                    i32.store8
                    local.get 17
                    v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                    i32x4.add
                    local.set 17
                    local.get 20
                    v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                    i32x4.add
                    local.set 20
                    local.get 19
                    v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                    i32x4.add
                    local.set 19
                    local.get 18
                    v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                    i32x4.add
                    local.set 18
                    local.get 5
                    i32.const 16
                    i32.add
                    local.tee 5
                    local.get 11
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  local.get 8
                  local.get 11
                  i32.eq
                  br_if 1 (;@6;)
                end
                loop  ;; label = @7
                  local.get 6
                  local.get 0
                  i32.const 20
                  i32.mul
                  i32.add
                  i32.const 3
                  i32.store8
                  local.get 0
                  i32.const 1
                  i32.add
                  local.tee 0
                  local.get 4
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 4
              local.set 0
            end
            local.get 0
            local.get 9
            i32.lt_u
            if  ;; label = @5
              local.get 10
              local.get 0
              i32.const 20
              i32.mul
              i32.add
              i32.const 4
              i32.store8 offset=19
              local.get 0
              i32.const 1
              i32.add
              local.set 0
            end
            local.get 0
            local.get 9
            i32.lt_u
            if  ;; label = @5
              local.get 10
              i32.const 1
              i32.sub
              local.set 8
              i32.const 5
              local.set 5
              loop  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 10
                          local.get 0
                          i32.const 20
                          i32.mul
                          local.tee 11
                          i32.add
                          local.tee 4
                          i32.load8_u offset=18
                          local.tee 6
                          i32.const 22
                          i32.sub
                          br_table 1 (;@10;) 3 (;@8;) 3 (;@8;) 3 (;@8;) 3 (;@8;) 3 (;@8;) 3 (;@8;) 3 (;@8;) 3 (;@8;) 3 (;@8;) 3 (;@8;) 3 (;@8;) 3 (;@8;) 3 (;@8;) 0 (;@11;) 3 (;@8;) 3 (;@8;) 3 (;@8;) 2 (;@9;) 3 (;@8;)
                        end
                        local.get 4
                        i32.const 3
                        i32.store8 offset=19
                        br 3 (;@7;)
                      end
                      local.get 4
                      i32.const 2
                      i32.store8 offset=19
                      br 2 (;@7;)
                    end
                    local.get 4
                    local.get 8
                    local.get 11
                    i32.add
                    i32.load8_u
                    i32.store8 offset=19
                    br 1 (;@7;)
                  end
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 5
                      i32.const 5
                      i32.eq
                      local.get 6
                      i32.const 21
                      i32.eq
                      i32.and
                      br_if 0 (;@9;)
                      local.get 5
                      i32.const 8
                      i32.ne
                      br_if 1 (;@8;)
                      local.get 6
                      i32.const 9
                      i32.eq
                      if  ;; label = @10
                        local.get 4
                        i32.const 7
                        i32.store8 offset=19
                        i32.const 8
                        local.set 5
                        br 3 (;@7;)
                      end
                      local.get 6
                      i32.const 21
                      i32.eq
                      br_if 0 (;@9;)
                      i32.const 9
                      local.set 5
                      br 1 (;@8;)
                    end
                    i32.const 8
                    local.set 5
                  end
                  local.get 4
                  local.get 5
                  i32.store8 offset=19
                end
                local.get 0
                i32.const 1
                i32.add
                local.tee 0
                local.get 9
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 2
            local.get 3
            local.get 9
            i32.const 4499
            call $fn_4601
            local.get 3
            local.get 9
            i32.ge_u
            br_if 0 (;@4;)
            local.get 3
            i32.const 1
            i32.add
            local.set 0
            local.get 10
            i32.const 19
            i32.add
            local.set 4
            block  ;; label = @5
              local.get 9
              local.get 3
              i32.sub
              i32.const 1
              i32.and
              i32.eqz
              if  ;; label = @6
                local.get 9
                local.tee 6
                local.set 5
                br 1 (;@5;)
              end
              local.get 3
              local.get 9
              local.get 4
              local.get 3
              i32.const 20
              i32.mul
              i32.add
              i32.load8_u
              i32.const 2
              i32.eq
              select
              local.tee 5
              local.set 6
              local.get 0
              local.set 3
            end
            local.get 0
            local.get 9
            i32.ne
            if  ;; label = @5
              loop  ;; label = @6
                local.get 3
                i32.const 1
                i32.add
                local.tee 0
                local.get 3
                local.get 6
                local.get 4
                local.get 3
                i32.const 20
                i32.mul
                i32.add
                local.tee 6
                i32.load8_u
                i32.const 2
                i32.eq
                local.tee 8
                select
                local.get 6
                i32.load8_u offset=20
                i32.const 2
                i32.eq
                local.tee 11
                select
                local.set 6
                local.get 0
                local.get 3
                local.get 5
                local.get 5
                local.get 9
                i32.eq
                select
                local.get 5
                local.get 8
                select
                local.tee 0
                local.get 0
                local.get 9
                i32.eq
                select
                local.get 0
                local.get 11
                select
                local.set 5
                local.get 3
                i32.const 2
                i32.add
                local.tee 3
                local.get 9
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 5
            local.get 6
            i32.ge_u
            br_if 0 (;@4;)
            block  ;; label = @5
              local.get 6
              i32.const 1
              i32.add
              local.tee 8
              local.get 2
              i32.load offset=72
              local.tee 0
              local.get 0
              local.get 8
              i32.gt_u
              select
              local.tee 4
              local.get 5
              local.get 0
              local.get 0
              local.get 5
              i32.gt_u
              select
              local.tee 3
              i32.const 2
              i32.add
              i32.lt_u
              br_if 0 (;@5;)
              local.get 3
              local.get 4
              local.get 3
              i32.sub
              i32.const 1
              i32.shr_u
              local.get 3
              i32.add
              local.tee 14
              i32.ge_u
              br_if 0 (;@5;)
              local.get 2
              i32.load offset=84
              local.set 12
              loop  ;; label = @6
                local.get 7
                local.get 12
                local.get 4
                i32.const 1
                i32.sub
                local.tee 4
                i32.const 20
                i32.mul
                i32.add
                local.tee 11
                local.tee 0
                i32.const 16
                i32.add
                i32.load
                i32.store offset=24
                local.get 7
                local.get 11
                v128.load align=4
                v128.store offset=8 align=8
                local.get 0
                local.get 12
                local.get 3
                i32.const 20
                i32.mul
                i32.add
                local.tee 0
                i32.const 16
                i32.add
                i32.load
                i32.store offset=16
                local.get 11
                local.get 0
                i64.load offset=8 align=4
                i64.store offset=8 align=4
                local.get 11
                local.get 0
                i64.load align=4
                i64.store align=4
                local.get 0
                local.get 7
                i32.load offset=24
                i32.store offset=16
                local.get 0
                local.get 7
                i64.load offset=16
                i64.store offset=8 align=4
                local.get 0
                local.get 7
                i64.load offset=8
                i64.store align=4
                local.get 3
                i32.const 1
                i32.add
                local.tee 3
                local.get 14
                i32.ne
                br_if 0 (;@6;)
              end
            end
            block  ;; label = @5
              local.get 2
              i32.load8_u offset=66
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 8
              local.get 2
              i32.load offset=72
              local.tee 0
              local.get 0
              local.get 8
              i32.gt_u
              select
              local.tee 4
              local.get 5
              local.get 0
              local.get 0
              local.get 5
              i32.gt_u
              select
              local.tee 3
              i32.const 2
              i32.add
              i32.lt_u
              br_if 0 (;@5;)
              local.get 3
              local.get 4
              local.get 3
              i32.sub
              i32.const 1
              i32.shr_u
              local.get 3
              i32.add
              local.tee 12
              i32.ge_u
              br_if 0 (;@5;)
              local.get 2
              i32.load offset=92
              local.set 11
              loop  ;; label = @6
                local.get 7
                local.get 11
                local.get 4
                i32.const 1
                i32.sub
                local.tee 4
                i32.const 20
                i32.mul
                i32.add
                local.tee 8
                local.tee 0
                i32.const 16
                i32.add
                i32.load
                i32.store offset=24
                local.get 7
                local.get 8
                v128.load align=4
                v128.store offset=8 align=8
                local.get 0
                local.get 11
                local.get 3
                i32.const 20
                i32.mul
                i32.add
                local.tee 0
                i32.const 16
                i32.add
                i32.load
                i32.store offset=16
                local.get 8
                local.get 0
                i64.load offset=8 align=4
                i64.store offset=8 align=4
                local.get 8
                local.get 0
                i64.load align=4
                i64.store align=4
                local.get 0
                local.get 7
                i32.load offset=24
                i32.store offset=16
                local.get 0
                local.get 7
                i64.load offset=16
                i64.store offset=8 align=4
                local.get 0
                local.get 7
                i64.load offset=8
                i64.store align=4
                local.get 3
                i32.const 1
                i32.add
                local.tee 3
                local.get 12
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 10
            i32.const 18
            i32.add
            local.set 12
            local.get 5
            local.set 0
            loop  ;; label = @5
              local.get 0
              local.set 4
              local.get 5
              local.tee 3
              i32.const 1
              i32.add
              local.set 5
              block  ;; label = @6
                local.get 12
                local.get 3
                i32.const 20
                i32.mul
                i32.add
                i32.load8_u
                i32.const 22
                i32.ne
                br_if 0 (;@6;)
                block  ;; label = @7
                  local.get 5
                  local.get 2
                  i32.load offset=72
                  local.tee 0
                  local.get 0
                  local.get 5
                  i32.gt_u
                  select
                  local.tee 10
                  local.get 4
                  local.get 0
                  local.get 0
                  local.get 4
                  i32.gt_u
                  select
                  local.tee 3
                  i32.const 2
                  i32.add
                  i32.lt_u
                  br_if 0 (;@7;)
                  local.get 3
                  local.get 10
                  local.get 3
                  i32.sub
                  i32.const 1
                  i32.shr_u
                  local.get 3
                  i32.add
                  local.tee 14
                  i32.ge_u
                  br_if 0 (;@7;)
                  local.get 2
                  i32.load offset=84
                  local.set 11
                  loop  ;; label = @8
                    local.get 7
                    local.get 11
                    local.get 10
                    i32.const 1
                    i32.sub
                    local.tee 10
                    i32.const 20
                    i32.mul
                    i32.add
                    local.tee 8
                    local.tee 0
                    i32.const 16
                    i32.add
                    i32.load
                    i32.store offset=24
                    local.get 7
                    local.get 8
                    v128.load align=4
                    v128.store offset=8 align=8
                    local.get 0
                    local.get 11
                    local.get 3
                    i32.const 20
                    i32.mul
                    i32.add
                    local.tee 0
                    i32.const 16
                    i32.add
                    i32.load
                    i32.store offset=16
                    local.get 8
                    local.get 0
                    i64.load offset=8 align=4
                    i64.store offset=8 align=4
                    local.get 8
                    local.get 0
                    i64.load align=4
                    i64.store align=4
                    local.get 0
                    local.get 7
                    i32.load offset=24
                    i32.store offset=16
                    local.get 0
                    local.get 7
                    i64.load offset=16
                    i64.store offset=8 align=4
                    local.get 0
                    local.get 7
                    i64.load offset=8
                    i64.store align=4
                    local.get 3
                    i32.const 1
                    i32.add
                    local.tee 3
                    local.get 14
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 5
                local.set 0
                local.get 2
                i32.load8_u offset=66
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 0
                local.get 2
                i32.load offset=72
                local.tee 3
                local.get 0
                local.get 3
                i32.lt_u
                select
                local.tee 10
                local.get 4
                local.get 3
                local.get 3
                local.get 4
                i32.gt_u
                select
                local.tee 3
                i32.const 2
                i32.add
                i32.lt_u
                br_if 0 (;@6;)
                local.get 3
                local.get 10
                local.get 3
                i32.sub
                i32.const 1
                i32.shr_u
                local.get 3
                i32.add
                local.tee 11
                i32.ge_u
                br_if 0 (;@6;)
                local.get 2
                i32.load offset=92
                local.set 8
                loop  ;; label = @7
                  local.get 7
                  local.get 8
                  local.get 10
                  i32.const 1
                  i32.sub
                  local.tee 10
                  i32.const 20
                  i32.mul
                  i32.add
                  local.tee 4
                  local.tee 0
                  i32.const 16
                  i32.add
                  i32.load
                  i32.store offset=24
                  local.get 7
                  local.get 4
                  v128.load align=4
                  v128.store offset=8 align=8
                  local.get 0
                  local.get 8
                  local.get 3
                  i32.const 20
                  i32.mul
                  i32.add
                  local.tee 0
                  i32.const 16
                  i32.add
                  i32.load
                  i32.store offset=16
                  local.get 4
                  local.get 0
                  i64.load offset=8 align=4
                  i64.store offset=8 align=4
                  local.get 4
                  local.get 0
                  i64.load align=4
                  i64.store align=4
                  local.get 0
                  local.get 7
                  i32.load offset=24
                  i32.store offset=16
                  local.get 0
                  local.get 7
                  i64.load offset=16
                  i64.store offset=8 align=4
                  local.get 0
                  local.get 7
                  i64.load offset=8
                  i64.store align=4
                  local.get 3
                  i32.const 1
                  i32.add
                  local.tee 3
                  local.get 11
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 5
                local.set 0
              end
              local.get 5
              local.get 6
              i32.le_u
              br_if 0 (;@5;)
            end
          end
          local.get 2
          i32.load offset=72
          local.tee 0
          local.get 9
          i32.const 1
          i32.add
          local.tee 3
          local.get 0
          local.get 3
          i32.gt_u
          select
          local.tee 3
          i32.const 1
          i32.sub
          local.set 5
          local.get 2
          i32.load offset=84
          local.tee 10
          i32.const 15
          i32.add
          local.set 6
          local.get 10
          local.get 9
          i32.const 20
          i32.mul
          i32.add
          i32.load8_u offset=15
          local.set 4
          local.get 9
          local.set 0
          loop  ;; label = @4
            block  ;; label = @5
              local.get 0
              local.get 5
              i32.eq
              if  ;; label = @6
                local.get 3
                local.set 0
                br 1 (;@5;)
              end
              local.get 4
              local.get 6
              local.get 0
              i32.const 1
              i32.add
              local.tee 0
              i32.const 20
              i32.mul
              i32.add
              i32.load8_u
              i32.eq
              br_if 1 (;@4;)
            end
          end
          local.get 9
          local.tee 3
          local.get 13
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 2
      local.get 1
      i32.const 42522
      i32.const 0
      call $fn_309
      drop
    end
    local.get 2
    local.get 2
    i32.load8_u offset=168
    i32.const 63
    i32.and
    i32.store8 offset=168
    local.get 7
    i32.const 32
    i32.add
    global.set 0
    local.get 15)
  ;; Function 8388
  ;; Public source: setup_syllables_myanmar(hb_ot_shape_plan_t const*, hb_font_t*, hb_buffer_t*) | third_party/externals/harfbuzz/src/hb-ot-shaper-myanmar.cc | match: exact
  ;; Initial table slot: 4497
  (func $fn_8388 (type 5) (param i32 i32 i32) (result i32)
    (local v128 v128 v128 v128 v128 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 2
    local.get 2
    i32.load8_u offset=168
    i32.const 8
    i32.or
    i32.store8 offset=168
    i32.const 0
    local.set 0
    local.get 2
    local.tee 17
    i32.load offset=84
    local.set 18
    i32.const 1
    local.set 14
    local.get 2
    i32.load offset=72
    local.tee 19
    i32.eqz
    local.set 1
    loop  ;; label = @1
      block  ;; label = @2
        block (result i32)  ;; label = @3
          local.get 1
          i32.eqz
          if  ;; label = @4
            local.get 16
            i32.const 1
            i32.shl
            local.tee 8
            i32.const 772336
            i32.add
            i32.load16_s
            i32.const 769488
            i32.add
            local.set 2
            local.get 10
            local.get 0
            local.get 16
            i32.const 772752
            i32.add
            i32.load8_u
            i32.const 2
            i32.eq
            select
            local.set 0
            local.get 16
            i32.const 772448
            i32.add
            i32.load8_s
            local.set 16
            local.get 18
            local.get 10
            i32.const 20
            i32.mul
            i32.add
            i32.load8_u offset=18
            local.tee 13
            local.get 8
            i32.const 769376
            i32.add
            i32.load8_u
            local.tee 1
            i32.ge_u
            if (result i32)  ;; label = @5
              local.get 16
              local.get 13
              local.get 1
              i32.sub
              i32.const 255
              i32.and
              local.get 13
              local.get 8
              i32.const 769377
              i32.add
              i32.load8_u
              i32.gt_u
              select
            else
              local.get 16
            end
            local.get 2
            i32.add
            i32.load8_s
            br 1 (;@3;)
          end
          local.get 16
          i32.eqz
          br_if 1 (;@2;)
          local.get 19
          local.set 10
          local.get 16
          i32.const 1
          i32.shl
          i32.const 772640
          i32.add
          i32.load16_s
          i32.const 1
          i32.sub
        end
        local.tee 1
        i32.const 772512
        i32.add
        i32.load8_s
        local.set 16
        block  ;; label = @3
          i64.const 1
          local.get 1
          i64.extend_i32_u
          i64.shl
          i64.const 1151373392195092430
          i64.and
          i64.const 0
          i64.ne
          br_if 0 (;@3;)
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
                                local.get 1
                                i32.const 772576
                                i32.add
                                i32.load8_u
                                i32.const 3
                                i32.sub
                                br_table 3 (;@11;) 1 (;@13;) 9 (;@5;) 8 (;@6;) 4 (;@10;) 0 (;@14;) 5 (;@9;) 2 (;@12;) 7 (;@7;) 6 (;@8;) 11 (;@3;)
                              end
                              block  ;; label = @14
                                local.get 0
                                local.get 10
                                i32.const 1
                                i32.add
                                local.tee 12
                                i32.ge_u
                                br_if 0 (;@14;)
                                local.get 18
                                i32.const 15
                                i32.add
                                local.set 9
                                local.get 14
                                i32.const 4
                                i32.shl
                                local.set 8
                                local.get 0
                                local.set 1
                                local.get 10
                                local.get 0
                                i32.sub
                                i32.const 1
                                i32.add
                                local.tee 13
                                i32.const 16
                                i32.ge_u
                                if  ;; label = @15
                                  local.get 0
                                  i32x4.splat
                                  local.tee 3
                                  v128.const i32x4 0x0000000c 0x0000000d 0x0000000e 0x0000000f
                                  i32x4.add
                                  local.set 4
                                  local.get 3
                                  v128.const i32x4 0x00000008 0x00000009 0x0000000a 0x0000000b
                                  i32x4.add
                                  local.set 5
                                  local.get 3
                                  v128.const i32x4 0x00000004 0x00000005 0x00000006 0x00000007
                                  i32x4.add
                                  local.set 6
                                  local.get 3
                                  v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
                                  i32x4.add
                                  local.set 7
                                  local.get 0
                                  local.get 13
                                  i32.const -16
                                  i32.and
                                  local.tee 2
                                  i32.add
                                  local.set 1
                                  i32.const 0
                                  local.set 15
                                  loop  ;; label = @16
                                    local.get 9
                                    local.get 7
                                    v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                                    i32x4.mul
                                    local.tee 3
                                    i32x4.extract_lane 0
                                    i32.add
                                    local.get 8
                                    i32.store8
                                    local.get 9
                                    local.get 3
                                    i32x4.extract_lane 1
                                    i32.add
                                    local.get 8
                                    i32.store8
                                    local.get 9
                                    local.get 3
                                    i32x4.extract_lane 2
                                    i32.add
                                    local.get 8
                                    i32.store8
                                    local.get 9
                                    local.get 3
                                    i32x4.extract_lane 3
                                    i32.add
                                    local.get 8
                                    i32.store8
                                    local.get 9
                                    local.get 6
                                    v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                                    i32x4.mul
                                    local.tee 3
                                    i32x4.extract_lane 0
                                    i32.add
                                    local.get 8
                                    i32.store8
                                    local.get 9
                                    local.get 3
                                    i32x4.extract_lane 1
                                    i32.add
                                    local.get 8
                                    i32.store8
                                    local.get 9
                                    local.get 3
                                    i32x4.extract_lane 2
                                    i32.add
                                    local.get 8
                                    i32.store8
                                    local.get 9
                                    local.get 3
                                    i32x4.extract_lane 3
                                    i32.add
                                    local.get 8
                                    i32.store8
                                    local.get 9
                                    local.get 5
                                    v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                                    i32x4.mul
                                    local.tee 3
                                    i32x4.extract_lane 0
                                    i32.add
                                    local.get 8
                                    i32.store8
                                    local.get 9
                                    local.get 3
                                    i32x4.extract_lane 1
                                    i32.add
                                    local.get 8
                                    i32.store8
                                    local.get 9
                                    local.get 3
                                    i32x4.extract_lane 2
                                    i32.add
                                    local.get 8
                                    i32.store8
                                    local.get 9
                                    local.get 3
                                    i32x4.extract_lane 3
                                    i32.add
                                    local.get 8
                                    i32.store8
                                    local.get 9
                                    local.get 4
                                    v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                                    i32x4.mul
                                    local.tee 3
                                    i32x4.extract_lane 0
                                    i32.add
                                    local.get 8
                                    i32.store8
                                    local.get 9
                                    local.get 3
                                    i32x4.extract_lane 1
                                    i32.add
                                    local.get 8
                                    i32.store8
                                    local.get 9
                                    local.get 3
                                    i32x4.extract_lane 2
                                    i32.add
                                    local.get 8
                                    i32.store8
                                    local.get 9
                                    local.get 3
                                    i32x4.extract_lane 3
                                    i32.add
                                    local.get 8
                                    i32.store8
                                    local.get 7
                                    v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                                    i32x4.add
                                    local.set 7
                                    local.get 6
                                    v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                                    i32x4.add
                                    local.set 6
                                    local.get 5
                                    v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                                    i32x4.add
                                    local.set 5
                                    local.get 4
                                    v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                                    i32x4.add
                                    local.set 4
                                    local.get 15
                                    i32.const 16
                                    i32.add
                                    local.tee 15
                                    local.get 2
                                    i32.ne
                                    br_if 0 (;@16;)
                                  end
                                  local.get 2
                                  local.get 13
                                  i32.eq
                                  br_if 1 (;@14;)
                                end
                                loop  ;; label = @15
                                  local.get 9
                                  local.get 1
                                  i32.const 20
                                  i32.mul
                                  i32.add
                                  local.get 8
                                  i32.store8
                                  local.get 1
                                  local.get 10
                                  i32.eq
                                  local.get 1
                                  i32.const 1
                                  i32.add
                                  local.set 1
                                  i32.eqz
                                  br_if 0 (;@15;)
                                end
                              end
                              i32.const 1
                              local.get 14
                              i32.const 1
                              i32.add
                              local.tee 1
                              local.get 1
                              i32.const 16
                              i32.eq
                              select
                              local.set 14
                              br 10 (;@3;)
                            end
                            block  ;; label = @13
                              local.get 0
                              local.get 10
                              i32.const 1
                              i32.add
                              local.tee 12
                              i32.ge_u
                              br_if 0 (;@13;)
                              local.get 18
                              i32.const 15
                              i32.add
                              local.set 9
                              local.get 14
                              i32.const 4
                              i32.shl
                              i32.const 2
                              i32.or
                              local.set 8
                              local.get 0
                              local.set 1
                              local.get 10
                              local.get 0
                              i32.sub
                              i32.const 1
                              i32.add
                              local.tee 13
                              i32.const 16
                              i32.ge_u
                              if  ;; label = @14
                                local.get 0
                                i32x4.splat
                                local.tee 3
                                v128.const i32x4 0x0000000c 0x0000000d 0x0000000e 0x0000000f
                                i32x4.add
                                local.set 4
                                local.get 3
                                v128.const i32x4 0x00000008 0x00000009 0x0000000a 0x0000000b
                                i32x4.add
                                local.set 5
                                local.get 3
                                v128.const i32x4 0x00000004 0x00000005 0x00000006 0x00000007
                                i32x4.add
                                local.set 6
                                local.get 3
                                v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
                                i32x4.add
                                local.set 7
                                local.get 0
                                local.get 13
                                i32.const -16
                                i32.and
                                local.tee 2
                                i32.add
                                local.set 1
                                i32.const 0
                                local.set 15
                                loop  ;; label = @15
                                  local.get 9
                                  local.get 7
                                  v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                                  i32x4.mul
                                  local.tee 3
                                  i32x4.extract_lane 0
                                  i32.add
                                  local.get 8
                                  i32.store8
                                  local.get 9
                                  local.get 3
                                  i32x4.extract_lane 1
                                  i32.add
                                  local.get 8
                                  i32.store8
                                  local.get 9
                                  local.get 3
                                  i32x4.extract_lane 2
                                  i32.add
                                  local.get 8
                                  i32.store8
                                  local.get 9
                                  local.get 3
                                  i32x4.extract_lane 3
                                  i32.add
                                  local.get 8
                                  i32.store8
                                  local.get 9
                                  local.get 6
                                  v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                                  i32x4.mul
                                  local.tee 3
                                  i32x4.extract_lane 0
                                  i32.add
                                  local.get 8
                                  i32.store8
                                  local.get 9
                                  local.get 3
                                  i32x4.extract_lane 1
                                  i32.add
                                  local.get 8
                                  i32.store8
                                  local.get 9
                                  local.get 3
                                  i32x4.extract_lane 2
                                  i32.add
                                  local.get 8
                                  i32.store8
                                  local.get 9
                                  local.get 3
                                  i32x4.extract_lane 3
                                  i32.add
                                  local.get 8
                                  i32.store8
                                  local.get 9
                                  local.get 5
                                  v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                                  i32x4.mul
                                  local.tee 3
                                  i32x4.extract_lane 0
                                  i32.add
                                  local.get 8
                                  i32.store8
                                  local.get 9
                                  local.get 3
                                  i32x4.extract_lane 1
                                  i32.add
                                  local.get 8
                                  i32.store8
                                  local.get 9
                                  local.get 3
                                  i32x4.extract_lane 2
                                  i32.add
                                  local.get 8
                                  i32.store8
                                  local.get 9
                                  local.get 3
                                  i32x4.extract_lane 3
                                  i32.add
                                  local.get 8
                                  i32.store8
                                  local.get 9
                                  local.get 4
                                  v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                                  i32x4.mul
                                  local.tee 3
                                  i32x4.extract_lane 0
                                  i32.add
                                  local.get 8
                                  i32.store8
                                  local.get 9
                                  local.get 3
                                  i32x4.extract_lane 1
                                  i32.add
                                  local.get 8
                                  i32.store8
                                  local.get 9
                                  local.get 3
                                  i32x4.extract_lane 2
                                  i32.add
                                  local.get 8
                                  i32.store8
                                  local.get 9
                                  local.get 3
                                  i32x4.extract_lane 3
                                  i32.add
                                  local.get 8
                                  i32.store8
                                  local.get 7
                                  v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                                  i32x4.add
                                  local.set 7
                                  local.get 6
                                  v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                                  i32x4.add
                                  local.set 6
                                  local.get 5
                                  v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                                  i32x4.add
                                  local.set 5
                                  local.get 4
                                  v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                                  i32x4.add
                                  local.set 4
                                  local.get 15
                                  i32.const 16
                                  i32.add
                                  local.tee 15
                                  local.get 2
                                  i32.ne
                                  br_if 0 (;@15;)
                                end
                                local.get 2
                                local.get 13
                                i32.eq
                                br_if 1 (;@13;)
                              end
                              loop  ;; label = @14
                                local.get 9
                                local.get 1
                                i32.const 20
                                i32.mul
                                i32.add
                                local.get 8
                                i32.store8
                                local.get 1
                                local.get 10
                                i32.eq
                                local.get 1
                                i32.const 1
                                i32.add
                                local.set 1
                                i32.eqz
                                br_if 0 (;@14;)
                              end
                            end
                            i32.const 1
                            local.get 14
                            i32.const 1
                            i32.add
                            local.tee 1
                            local.get 1
                            i32.const 16
                            i32.eq
                            select
                            local.set 14
                            br 9 (;@3;)
                          end
                          block  ;; label = @12
                            local.get 0
                            local.get 10
                            i32.const 1
                            i32.add
                            local.tee 12
                            i32.ge_u
                            br_if 0 (;@12;)
                            local.get 18
                            i32.const 15
                            i32.add
                            local.set 9
                            local.get 14
                            i32.const 4
                            i32.shl
                            i32.const 1
                            i32.or
                            local.set 8
                            local.get 0
                            local.set 1
                            local.get 10
                            local.get 0
                            i32.sub
                            i32.const 1
                            i32.add
                            local.tee 13
                            i32.const 16
                            i32.ge_u
                            if  ;; label = @13
                              local.get 0
                              i32x4.splat
                              local.tee 3
                              v128.const i32x4 0x0000000c 0x0000000d 0x0000000e 0x0000000f
                              i32x4.add
                              local.set 4
                              local.get 3
                              v128.const i32x4 0x00000008 0x00000009 0x0000000a 0x0000000b
                              i32x4.add
                              local.set 5
                              local.get 3
                              v128.const i32x4 0x00000004 0x00000005 0x00000006 0x00000007
                              i32x4.add
                              local.set 6
                              local.get 3
                              v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
                              i32x4.add
                              local.set 7
                              local.get 0
                              local.get 13
                              i32.const -16
                              i32.and
                              local.tee 2
                              i32.add
                              local.set 1
                              i32.const 0
                              local.set 15
                              loop  ;; label = @14
                                local.get 9
                                local.get 7
                                v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                                i32x4.mul
                                local.tee 3
                                i32x4.extract_lane 0
                                i32.add
                                local.get 8
                                i32.store8
                                local.get 9
                                local.get 3
                                i32x4.extract_lane 1
                                i32.add
                                local.get 8
                                i32.store8
                                local.get 9
                                local.get 3
                                i32x4.extract_lane 2
                                i32.add
                                local.get 8
                                i32.store8
                                local.get 9
                                local.get 3
                                i32x4.extract_lane 3
                                i32.add
                                local.get 8
                                i32.store8
                                local.get 9
                                local.get 6
                                v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                                i32x4.mul
                                local.tee 3
                                i32x4.extract_lane 0
                                i32.add
                                local.get 8
                                i32.store8
                                local.get 9
                                local.get 3
                                i32x4.extract_lane 1
                                i32.add
                                local.get 8
                                i32.store8
                                local.get 9
                                local.get 3
                                i32x4.extract_lane 2
                                i32.add
                                local.get 8
                                i32.store8
                                local.get 9
                                local.get 3
                                i32x4.extract_lane 3
                                i32.add
                                local.get 8
                                i32.store8
                                local.get 9
                                local.get 5
                                v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                                i32x4.mul
                                local.tee 3
                                i32x4.extract_lane 0
                                i32.add
                                local.get 8
                                i32.store8
                                local.get 9
                                local.get 3
                                i32x4.extract_lane 1
                                i32.add
                                local.get 8
                                i32.store8
                                local.get 9
                                local.get 3
                                i32x4.extract_lane 2
                                i32.add
                                local.get 8
                                i32.store8
                                local.get 9
                                local.get 3
                                i32x4.extract_lane 3
                                i32.add
                                local.get 8
                                i32.store8
                                local.get 9
                                local.get 4
                                v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                                i32x4.mul
                                local.tee 3
                                i32x4.extract_lane 0
                                i32.add
                                local.get 8
                                i32.store8
                                local.get 9
                                local.get 3
                                i32x4.extract_lane 1
                                i32.add
                                local.get 8
                                i32.store8
                                local.get 9
                                local.get 3
                                i32x4.extract_lane 2
                                i32.add
                                local.get 8
                                i32.store8
                                local.get 9
                                local.get 3
                                i32x4.extract_lane 3
                                i32.add
                                local.get 8
                                i32.store8
                                local.get 7
                                v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                                i32x4.add
                                local.set 7
                                local.get 6
                                v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                                i32x4.add
                                local.set 6
                                local.get 5
                                v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                                i32x4.add
                                local.set 5
                                local.get 4
                                v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                                i32x4.add
                                local.set 4
                                local.get 15
                                i32.const 16
                                i32.add
                                local.tee 15
                                local.get 2
                                i32.ne
                                br_if 0 (;@14;)
                              end
                              local.get 2
                              local.get 13
                              i32.eq
                              br_if 1 (;@12;)
                            end
                            loop  ;; label = @13
                              local.get 9
                              local.get 1
                              i32.const 20
                              i32.mul
                              i32.add
                              local.get 8
                              i32.store8
                              local.get 1
                              local.get 10
                              i32.eq
                              local.get 1
                              i32.const 1
                              i32.add
                              local.set 1
                              i32.eqz
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 17
                          local.get 17
                          i32.load offset=176
                          i32.const 32
                          i32.or
                          i32.store offset=176
                          i32.const 1
                          local.get 14
                          i32.const 1
                          i32.add
                          local.tee 1
                          local.get 1
                          i32.const 16
                          i32.eq
                          select
                          local.set 14
                          br 8 (;@3;)
                        end
                        block  ;; label = @11
                          local.get 0
                          local.get 10
                          i32.const 1
                          i32.add
                          local.tee 12
                          i32.ge_u
                          br_if 0 (;@11;)
                          local.get 18
                          i32.const 15
                          i32.add
                          local.set 9
                          local.get 14
                          i32.const 4
                          i32.shl
                          i32.const 2
                          i32.or
                          local.set 8
                          local.get 0
                          local.set 1
                          local.get 10
                          local.get 0
                          i32.sub
                          i32.const 1
                          i32.add
                          local.tee 13
                          i32.const 16
                          i32.ge_u
                          if  ;; label = @12
                            local.get 0
                            i32x4.splat
                            local.tee 3
                            v128.const i32x4 0x0000000c 0x0000000d 0x0000000e 0x0000000f
                            i32x4.add
                            local.set 4
                            local.get 3
                            v128.const i32x4 0x00000008 0x00000009 0x0000000a 0x0000000b
                            i32x4.add
                            local.set 5
                            local.get 3
                            v128.const i32x4 0x00000004 0x00000005 0x00000006 0x00000007
                            i32x4.add
                            local.set 6
                            local.get 3
                            v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
                            i32x4.add
                            local.set 7
                            local.get 0
                            local.get 13
                            i32.const -16
                            i32.and
                            local.tee 2
                            i32.add
                            local.set 1
                            i32.const 0
                            local.set 15
                            loop  ;; label = @13
                              local.get 9
                              local.get 7
                              v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                              i32x4.mul
                              local.tee 3
                              i32x4.extract_lane 0
                              i32.add
                              local.get 8
                              i32.store8
                              local.get 9
                              local.get 3
                              i32x4.extract_lane 1
                              i32.add
                              local.get 8
                              i32.store8
                              local.get 9
                              local.get 3
                              i32x4.extract_lane 2
                              i32.add
                              local.get 8
                              i32.store8
                              local.get 9
                              local.get 3
                              i32x4.extract_lane 3
                              i32.add
                              local.get 8
                              i32.store8
                              local.get 9
                              local.get 6
                              v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                              i32x4.mul
                              local.tee 3
                              i32x4.extract_lane 0
                              i32.add
                              local.get 8
                              i32.store8
                              local.get 9
                              local.get 3
                              i32x4.extract_lane 1
                              i32.add
                              local.get 8
                              i32.store8
                              local.get 9
                              local.get 3
                              i32x4.extract_lane 2
                              i32.add
                              local.get 8
                              i32.store8
                              local.get 9
                              local.get 3
                              i32x4.extract_lane 3
                              i32.add
                              local.get 8
                              i32.store8
                              local.get 9
                              local.get 5
                              v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                              i32x4.mul
                              local.tee 3
                              i32x4.extract_lane 0
                              i32.add
                              local.get 8
                              i32.store8
                              local.get 9
                              local.get 3
                              i32x4.extract_lane 1
                              i32.add
                              local.get 8
                              i32.store8
                              local.get 9
                              local.get 3
                              i32x4.extract_lane 2
                              i32.add
                              local.get 8
                              i32.store8
                              local.get 9
                              local.get 3
                              i32x4.extract_lane 3
                              i32.add
                              local.get 8
                              i32.store8
                              local.get 9
                              local.get 4
                              v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                              i32x4.mul
                              local.tee 3
                              i32x4.extract_lane 0
                              i32.add
                              local.get 8
                              i32.store8
                              local.get 9
                              local.get 3
                              i32x4.extract_lane 1
                              i32.add
                              local.get 8
                              i32.store8
                              local.get 9
                              local.get 3
                              i32x4.extract_lane 2
                              i32.add
                              local.get 8
                              i32.store8
                              local.get 9
                              local.get 3
                              i32x4.extract_lane 3
                              i32.add
                              local.get 8
                              i32.store8
                              local.get 7
                              v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                              i32x4.add
                              local.set 7
                              local.get 6
                              v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                              i32x4.add
                              local.set 6
                              local.get 5
                              v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                              i32x4.add
                              local.set 5
                              local.get 4
                              v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                              i32x4.add
                              local.set 4
                              local.get 15
                              i32.const 16
                              i32.add
                              local.tee 15
                              local.get 2
                              i32.ne
                              br_if 0 (;@13;)
                            end
                            local.get 2
                            local.get 13
                            i32.eq
                            br_if 1 (;@11;)
                          end
                          loop  ;; label = @12
                            local.get 9
                            local.get 1
                            i32.const 20
                            i32.mul
                            i32.add
                            local.get 8
                            i32.store8
                            local.get 1
                            local.get 10
                            i32.eq
                            local.get 1
                            i32.const 1
                            i32.add
                            local.set 1
                            i32.eqz
                            br_if 0 (;@12;)
                          end
                        end
                        i32.const 1
                        local.get 14
                        i32.const 1
                        i32.add
                        local.tee 1
                        local.get 1
                        i32.const 16
                        i32.eq
                        select
                        local.set 14
                        br 7 (;@3;)
                      end
                      local.get 10
                      i32.const 1
                      i32.sub
                      block  ;; label = @10
                        local.get 0
                        local.get 10
                        i32.ge_u
                        br_if 0 (;@10;)
                        local.get 18
                        i32.const 15
                        i32.add
                        local.set 9
                        local.get 14
                        i32.const 4
                        i32.shl
                        local.set 8
                        local.get 0
                        local.set 1
                        local.get 10
                        local.get 0
                        i32.sub
                        local.tee 13
                        i32.const 16
                        i32.ge_u
                        if  ;; label = @11
                          local.get 0
                          i32x4.splat
                          local.tee 3
                          v128.const i32x4 0x0000000c 0x0000000d 0x0000000e 0x0000000f
                          i32x4.add
                          local.set 4
                          local.get 3
                          v128.const i32x4 0x00000008 0x00000009 0x0000000a 0x0000000b
                          i32x4.add
                          local.set 5
                          local.get 3
                          v128.const i32x4 0x00000004 0x00000005 0x00000006 0x00000007
                          i32x4.add
                          local.set 6
                          local.get 3
                          v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
                          i32x4.add
                          local.set 7
                          local.get 0
                          local.get 13
                          i32.const -16
                          i32.and
                          local.tee 12
                          i32.add
                          local.set 1
                          i32.const 0
                          local.set 15
                          loop  ;; label = @12
                            local.get 9
                            local.get 7
                            v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                            i32x4.mul
                            local.tee 3
                            i32x4.extract_lane 0
                            i32.add
                            local.get 8
                            i32.store8
                            local.get 9
                            local.get 3
                            i32x4.extract_lane 1
                            i32.add
                            local.get 8
                            i32.store8
                            local.get 9
                            local.get 3
                            i32x4.extract_lane 2
                            i32.add
                            local.get 8
                            i32.store8
                            local.get 9
                            local.get 3
                            i32x4.extract_lane 3
                            i32.add
                            local.get 8
                            i32.store8
                            local.get 9
                            local.get 6
                            v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                            i32x4.mul
                            local.tee 3
                            i32x4.extract_lane 0
                            i32.add
                            local.get 8
                            i32.store8
                            local.get 9
                            local.get 3
                            i32x4.extract_lane 1
                            i32.add
                            local.get 8
                            i32.store8
                            local.get 9
                            local.get 3
                            i32x4.extract_lane 2
                            i32.add
                            local.get 8
                            i32.store8
                            local.get 9
                            local.get 3
                            i32x4.extract_lane 3
                            i32.add
                            local.get 8
                            i32.store8
                            local.get 9
                            local.get 5
                            v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                            i32x4.mul
                            local.tee 3
                            i32x4.extract_lane 0
                            i32.add
                            local.get 8
                            i32.store8
                            local.get 9
                            local.get 3
                            i32x4.extract_lane 1
                            i32.add
                            local.get 8
                            i32.store8
                            local.get 9
                            local.get 3
                            i32x4.extract_lane 2
                            i32.add
                            local.get 8
                            i32.store8
                            local.get 9
                            local.get 3
                            i32x4.extract_lane 3
                            i32.add
                            local.get 8
                            i32.store8
                            local.get 9
                            local.get 4
                            v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                            i32x4.mul
                            local.tee 3
                            i32x4.extract_lane 0
                            i32.add
                            local.get 8
                            i32.store8
                            local.get 9
                            local.get 3
                            i32x4.extract_lane 1
                            i32.add
                            local.get 8
                            i32.store8
                            local.get 9
                            local.get 3
                            i32x4.extract_lane 2
                            i32.add
                            local.get 8
                            i32.store8
                            local.get 9
                            local.get 3
                            i32x4.extract_lane 3
                            i32.add
                            local.get 8
                            i32.store8
                            local.get 7
                            v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                            i32x4.add
                            local.set 7
                            local.get 6
                            v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                            i32x4.add
                            local.set 6
                            local.get 5
                            v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                            i32x4.add
                            local.set 5
                            local.get 4
                            v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                            i32x4.add
                            local.set 4
                            local.get 15
                            i32.const 16
                            i32.add
                            local.tee 15
                            local.get 12
                            i32.ne
                            br_if 0 (;@12;)
                          end
                          local.get 12
                          local.get 13
                          i32.eq
                          br_if 1 (;@10;)
                        end
                        loop  ;; label = @11
                          local.get 9
                          local.get 1
                          i32.const 20
                          i32.mul
                          i32.add
                          local.get 8
                          i32.store8
                          local.get 1
                          i32.const 1
                          i32.add
                          local.tee 1
                          local.get 10
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      i32.const 1
                      local.get 14
                      i32.const 1
                      i32.add
                      local.tee 1
                      local.get 1
                      i32.const 16
                      i32.eq
                      select
                      local.set 14
                      local.get 10
                      local.set 12
                      local.set 10
                      br 6 (;@3;)
                    end
                    local.get 10
                    i32.const 1
                    i32.sub
                    block  ;; label = @9
                      local.get 0
                      local.get 10
                      i32.ge_u
                      br_if 0 (;@9;)
                      local.get 18
                      i32.const 15
                      i32.add
                      local.set 9
                      local.get 14
                      i32.const 4
                      i32.shl
                      i32.const 1
                      i32.or
                      local.set 8
                      local.get 0
                      local.set 1
                      local.get 10
                      local.get 0
                      i32.sub
                      local.tee 13
                      i32.const 16
                      i32.ge_u
                      if  ;; label = @10
                        local.get 0
                        i32x4.splat
                        local.tee 3
                        v128.const i32x4 0x0000000c 0x0000000d 0x0000000e 0x0000000f
                        i32x4.add
                        local.set 4
                        local.get 3
                        v128.const i32x4 0x00000008 0x00000009 0x0000000a 0x0000000b
                        i32x4.add
                        local.set 5
                        local.get 3
                        v128.const i32x4 0x00000004 0x00000005 0x00000006 0x00000007
                        i32x4.add
                        local.set 6
                        local.get 3
                        v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
                        i32x4.add
                        local.set 7
                        local.get 0
                        local.get 13
                        i32.const -16
                        i32.and
                        local.tee 12
                        i32.add
                        local.set 1
                        i32.const 0
                        local.set 15
                        loop  ;; label = @11
                          local.get 9
                          local.get 7
                          v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                          i32x4.mul
                          local.tee 3
                          i32x4.extract_lane 0
                          i32.add
                          local.get 8
                          i32.store8
                          local.get 9
                          local.get 3
                          i32x4.extract_lane 1
                          i32.add
                          local.get 8
                          i32.store8
                          local.get 9
                          local.get 3
                          i32x4.extract_lane 2
                          i32.add
                          local.get 8
                          i32.store8
                          local.get 9
                          local.get 3
                          i32x4.extract_lane 3
                          i32.add
                          local.get 8
                          i32.store8
                          local.get 9
                          local.get 6
                          v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                          i32x4.mul
                          local.tee 3
                          i32x4.extract_lane 0
                          i32.add
                          local.get 8
                          i32.store8
                          local.get 9
                          local.get 3
                          i32x4.extract_lane 1
                          i32.add
                          local.get 8
                          i32.store8
                          local.get 9
                          local.get 3
                          i32x4.extract_lane 2
                          i32.add
                          local.get 8
                          i32.store8
                          local.get 9
                          local.get 3
                          i32x4.extract_lane 3
                          i32.add
                          local.get 8
                          i32.store8
                          local.get 9
                          local.get 5
                          v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                          i32x4.mul
                          local.tee 3
                          i32x4.extract_lane 0
                          i32.add
                          local.get 8
                          i32.store8
                          local.get 9
                          local.get 3
                          i32x4.extract_lane 1
                          i32.add
                          local.get 8
                          i32.store8
                          local.get 9
                          local.get 3
                          i32x4.extract_lane 2
                          i32.add
                          local.get 8
                          i32.store8
                          local.get 9
                          local.get 3
                          i32x4.extract_lane 3
                          i32.add
                          local.get 8
                          i32.store8
                          local.get 9
                          local.get 4
                          v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                          i32x4.mul
                          local.tee 3
                          i32x4.extract_lane 0
                          i32.add
                          local.get 8
                          i32.store8
                          local.get 9
                          local.get 3
                          i32x4.extract_lane 1
                          i32.add
                          local.get 8
                          i32.store8
                          local.get 9
                          local.get 3
                          i32x4.extract_lane 2
                          i32.add
                          local.get 8
                          i32.store8
                          local.get 9
                          local.get 3
                          i32x4.extract_lane 3
                          i32.add
                          local.get 8
                          i32.store8
                          local.get 7
                          v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                          i32x4.add
                          local.set 7
                          local.get 6
                          v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                          i32x4.add
                          local.set 6
                          local.get 5
                          v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                          i32x4.add
                          local.set 5
                          local.get 4
                          v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                          i32x4.add
                          local.set 4
                          local.get 15
                          i32.const 16
                          i32.add
                          local.tee 15
                          local.get 12
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        local.get 12
                        local.get 13
                        i32.eq
                        br_if 1 (;@9;)
                      end
                      loop  ;; label = @10
                        local.get 9
                        local.get 1
                        i32.const 20
                        i32.mul
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 1
                        i32.const 1
                        i32.add
                        local.tee 1
                        local.get 10
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 17
                    local.get 17
                    i32.load offset=176
                    i32.const 32
                    i32.or
                    i32.store offset=176
                    i32.const 1
                    local.get 14
                    i32.const 1
                    i32.add
                    local.tee 1
                    local.get 1
                    i32.const 16
                    i32.eq
                    select
                    local.set 14
                    local.get 10
                    local.set 12
                    local.set 10
                    br 5 (;@3;)
                  end
                  local.get 10
                  i32.const 1
                  i32.sub
                  block  ;; label = @8
                    local.get 0
                    local.get 10
                    i32.ge_u
                    br_if 0 (;@8;)
                    local.get 18
                    i32.const 15
                    i32.add
                    local.set 9
                    local.get 14
                    i32.const 4
                    i32.shl
                    i32.const 2
                    i32.or
                    local.set 8
                    local.get 0
                    local.set 1
                    local.get 10
                    local.get 0
                    i32.sub
                    local.tee 13
                    i32.const 16
                    i32.ge_u
                    if  ;; label = @9
                      local.get 0
                      i32x4.splat
                      local.tee 3
                      v128.const i32x4 0x0000000c 0x0000000d 0x0000000e 0x0000000f
                      i32x4.add
                      local.set 4
                      local.get 3
                      v128.const i32x4 0x00000008 0x00000009 0x0000000a 0x0000000b
                      i32x4.add
                      local.set 5
                      local.get 3
                      v128.const i32x4 0x00000004 0x00000005 0x00000006 0x00000007
                      i32x4.add
                      local.set 6
                      local.get 3
                      v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
                      i32x4.add
                      local.set 7
                      local.get 0
                      local.get 13
                      i32.const -16
                      i32.and
                      local.tee 12
                      i32.add
                      local.set 1
                      i32.const 0
                      local.set 15
                      loop  ;; label = @10
                        local.get 9
                        local.get 7
                        v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                        i32x4.mul
                        local.tee 3
                        i32x4.extract_lane 0
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 9
                        local.get 3
                        i32x4.extract_lane 1
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 9
                        local.get 3
                        i32x4.extract_lane 2
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 9
                        local.get 3
                        i32x4.extract_lane 3
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 9
                        local.get 6
                        v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                        i32x4.mul
                        local.tee 3
                        i32x4.extract_lane 0
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 9
                        local.get 3
                        i32x4.extract_lane 1
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 9
                        local.get 3
                        i32x4.extract_lane 2
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 9
                        local.get 3
                        i32x4.extract_lane 3
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 9
                        local.get 5
                        v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                        i32x4.mul
                        local.tee 3
                        i32x4.extract_lane 0
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 9
                        local.get 3
                        i32x4.extract_lane 1
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 9
                        local.get 3
                        i32x4.extract_lane 2
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 9
                        local.get 3
                        i32x4.extract_lane 3
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 9
                        local.get 4
                        v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                        i32x4.mul
                        local.tee 3
                        i32x4.extract_lane 0
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 9
                        local.get 3
                        i32x4.extract_lane 1
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 9
                        local.get 3
                        i32x4.extract_lane 2
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 9
                        local.get 3
                        i32x4.extract_lane 3
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 7
                        v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                        i32x4.add
                        local.set 7
                        local.get 6
                        v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                        i32x4.add
                        local.set 6
                        local.get 5
                        v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                        i32x4.add
                        local.set 5
                        local.get 4
                        v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                        i32x4.add
                        local.set 4
                        local.get 15
                        i32.const 16
                        i32.add
                        local.tee 15
                        local.get 12
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      local.get 12
                      local.get 13
                      i32.eq
                      br_if 1 (;@8;)
                    end
                    loop  ;; label = @9
                      local.get 9
                      local.get 1
                      i32.const 20
                      i32.mul
                      i32.add
                      local.get 8
                      i32.store8
                      local.get 1
                      i32.const 1
                      i32.add
                      local.tee 1
                      local.get 10
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  i32.const 1
                  local.get 14
                  i32.const 1
                  i32.add
                  local.tee 1
                  local.get 1
                  i32.const 16
                  i32.eq
                  select
                  local.set 14
                  local.get 10
                  local.set 12
                  local.set 10
                  br 4 (;@3;)
                end
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 11
                    i32.const 2
                    i32.sub
                    br_table 0 (;@8;) 1 (;@7;) 5 (;@3;)
                  end
                  local.get 12
                  i32.const 1
                  i32.sub
                  local.set 10
                  block  ;; label = @8
                    local.get 0
                    local.get 12
                    i32.ge_u
                    br_if 0 (;@8;)
                    local.get 18
                    i32.const 15
                    i32.add
                    local.set 11
                    local.get 14
                    i32.const 4
                    i32.shl
                    i32.const 2
                    i32.or
                    local.set 8
                    local.get 0
                    local.set 1
                    local.get 12
                    local.get 0
                    i32.sub
                    local.tee 13
                    i32.const 16
                    i32.ge_u
                    if  ;; label = @9
                      local.get 0
                      i32x4.splat
                      local.tee 3
                      v128.const i32x4 0x0000000c 0x0000000d 0x0000000e 0x0000000f
                      i32x4.add
                      local.set 4
                      local.get 3
                      v128.const i32x4 0x00000008 0x00000009 0x0000000a 0x0000000b
                      i32x4.add
                      local.set 5
                      local.get 3
                      v128.const i32x4 0x00000004 0x00000005 0x00000006 0x00000007
                      i32x4.add
                      local.set 6
                      local.get 3
                      v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
                      i32x4.add
                      local.set 7
                      local.get 0
                      local.get 13
                      i32.const -16
                      i32.and
                      local.tee 2
                      i32.add
                      local.set 1
                      i32.const 0
                      local.set 15
                      loop  ;; label = @10
                        local.get 11
                        local.get 7
                        v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                        i32x4.mul
                        local.tee 3
                        i32x4.extract_lane 0
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 11
                        local.get 3
                        i32x4.extract_lane 1
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 11
                        local.get 3
                        i32x4.extract_lane 2
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 11
                        local.get 3
                        i32x4.extract_lane 3
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 11
                        local.get 6
                        v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                        i32x4.mul
                        local.tee 3
                        i32x4.extract_lane 0
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 11
                        local.get 3
                        i32x4.extract_lane 1
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 11
                        local.get 3
                        i32x4.extract_lane 2
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 11
                        local.get 3
                        i32x4.extract_lane 3
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 11
                        local.get 5
                        v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                        i32x4.mul
                        local.tee 3
                        i32x4.extract_lane 0
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 11
                        local.get 3
                        i32x4.extract_lane 1
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 11
                        local.get 3
                        i32x4.extract_lane 2
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 11
                        local.get 3
                        i32x4.extract_lane 3
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 11
                        local.get 4
                        v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                        i32x4.mul
                        local.tee 3
                        i32x4.extract_lane 0
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 11
                        local.get 3
                        i32x4.extract_lane 1
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 11
                        local.get 3
                        i32x4.extract_lane 2
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 11
                        local.get 3
                        i32x4.extract_lane 3
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 7
                        v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                        i32x4.add
                        local.set 7
                        local.get 6
                        v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                        i32x4.add
                        local.set 6
                        local.get 5
                        v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                        i32x4.add
                        local.set 5
                        local.get 4
                        v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                        i32x4.add
                        local.set 4
                        local.get 15
                        i32.const 16
                        i32.add
                        local.tee 15
                        local.get 2
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      local.get 2
                      local.get 13
                      i32.eq
                      br_if 1 (;@8;)
                    end
                    loop  ;; label = @9
                      local.get 11
                      local.get 1
                      i32.const 20
                      i32.mul
                      i32.add
                      local.get 8
                      i32.store8
                      local.get 1
                      i32.const 1
                      i32.add
                      local.tee 1
                      local.get 12
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  i32.const 1
                  local.get 14
                  i32.const 1
                  i32.add
                  local.tee 1
                  local.get 1
                  i32.const 16
                  i32.eq
                  select
                  local.set 14
                  i32.const 2
                  local.set 11
                  br 4 (;@3;)
                end
                local.get 12
                i32.const 1
                i32.sub
                local.set 10
                block  ;; label = @7
                  local.get 0
                  local.get 12
                  i32.ge_u
                  br_if 0 (;@7;)
                  local.get 18
                  i32.const 15
                  i32.add
                  local.set 11
                  local.get 14
                  i32.const 4
                  i32.shl
                  i32.const 1
                  i32.or
                  local.set 8
                  local.get 0
                  local.set 1
                  local.get 12
                  local.get 0
                  i32.sub
                  local.tee 13
                  i32.const 16
                  i32.ge_u
                  if  ;; label = @8
                    local.get 0
                    i32x4.splat
                    local.tee 3
                    v128.const i32x4 0x0000000c 0x0000000d 0x0000000e 0x0000000f
                    i32x4.add
                    local.set 4
                    local.get 3
                    v128.const i32x4 0x00000008 0x00000009 0x0000000a 0x0000000b
                    i32x4.add
                    local.set 5
                    local.get 3
                    v128.const i32x4 0x00000004 0x00000005 0x00000006 0x00000007
                    i32x4.add
                    local.set 6
                    local.get 3
                    v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
                    i32x4.add
                    local.set 7
                    local.get 0
                    local.get 13
                    i32.const -16
                    i32.and
                    local.tee 2
                    i32.add
                    local.set 1
                    i32.const 0
                    local.set 15
                    loop  ;; label = @9
                      local.get 11
                      local.get 7
                      v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                      i32x4.mul
                      local.tee 3
                      i32x4.extract_lane 0
                      i32.add
                      local.get 8
                      i32.store8
                      local.get 11
                      local.get 3
                      i32x4.extract_lane 1
                      i32.add
                      local.get 8
                      i32.store8
                      local.get 11
                      local.get 3
                      i32x4.extract_lane 2
                      i32.add
                      local.get 8
                      i32.store8
                      local.get 11
                      local.get 3
                      i32x4.extract_lane 3
                      i32.add
                      local.get 8
                      i32.store8
                      local.get 11
                      local.get 6
                      v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                      i32x4.mul
                      local.tee 3
                      i32x4.extract_lane 0
                      i32.add
                      local.get 8
                      i32.store8
                      local.get 11
                      local.get 3
                      i32x4.extract_lane 1
                      i32.add
                      local.get 8
                      i32.store8
                      local.get 11
                      local.get 3
                      i32x4.extract_lane 2
                      i32.add
                      local.get 8
                      i32.store8
                      local.get 11
                      local.get 3
                      i32x4.extract_lane 3
                      i32.add
                      local.get 8
                      i32.store8
                      local.get 11
                      local.get 5
                      v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                      i32x4.mul
                      local.tee 3
                      i32x4.extract_lane 0
                      i32.add
                      local.get 8
                      i32.store8
                      local.get 11
                      local.get 3
                      i32x4.extract_lane 1
                      i32.add
                      local.get 8
                      i32.store8
                      local.get 11
                      local.get 3
                      i32x4.extract_lane 2
                      i32.add
                      local.get 8
                      i32.store8
                      local.get 11
                      local.get 3
                      i32x4.extract_lane 3
                      i32.add
                      local.get 8
                      i32.store8
                      local.get 11
                      local.get 4
                      v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                      i32x4.mul
                      local.tee 3
                      i32x4.extract_lane 0
                      i32.add
                      local.get 8
                      i32.store8
                      local.get 11
                      local.get 3
                      i32x4.extract_lane 1
                      i32.add
                      local.get 8
                      i32.store8
                      local.get 11
                      local.get 3
                      i32x4.extract_lane 2
                      i32.add
                      local.get 8
                      i32.store8
                      local.get 11
                      local.get 3
                      i32x4.extract_lane 3
                      i32.add
                      local.get 8
                      i32.store8
                      local.get 7
                      v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                      i32x4.add
                      local.set 7
                      local.get 6
                      v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                      i32x4.add
                      local.set 6
                      local.get 5
                      v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                      i32x4.add
                      local.set 5
                      local.get 4
                      v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                      i32x4.add
                      local.set 4
                      local.get 15
                      i32.const 16
                      i32.add
                      local.tee 15
                      local.get 2
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 2
                    local.get 13
                    i32.eq
                    br_if 1 (;@7;)
                  end
                  loop  ;; label = @8
                    local.get 11
                    local.get 1
                    i32.const 20
                    i32.mul
                    i32.add
                    local.get 8
                    i32.store8
                    local.get 1
                    i32.const 1
                    i32.add
                    local.tee 1
                    local.get 12
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 17
                local.get 17
                i32.load offset=176
                i32.const 32
                i32.or
                i32.store offset=176
                i32.const 1
                local.get 14
                i32.const 1
                i32.add
                local.tee 1
                local.get 1
                i32.const 16
                i32.eq
                select
                local.set 14
                br 2 (;@4;)
              end
              local.get 10
              i32.const 1
              i32.add
              local.set 12
              i32.const 2
              local.set 11
              br 2 (;@3;)
            end
            local.get 10
            i32.const 1
            i32.add
            local.set 12
          end
          i32.const 3
          local.set 11
        end
        local.get 0
        i32.const 0
        local.get 16
        i32.const 772816
        i32.add
        i32.load8_u
        i32.const 1
        i32.ne
        select
        local.set 0
        local.get 19
        local.get 10
        i32.const 1
        i32.add
        local.tee 10
        i32.eq
        if  ;; label = @3
          i32.const 1
          local.set 1
          br 2 (;@1;)
        end
        i32.const 0
        local.set 1
        br 1 (;@1;)
      end
    end
    local.get 17
    i32.load offset=72
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.const 1
      i32.sub
      local.set 12
      i32.const 0
      local.set 0
      local.get 17
      i32.load offset=84
      i32.const 15
      i32.add
      local.tee 10
      i32.load8_u
      local.set 1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.get 12
          i32.eq
          if  ;; label = @4
            local.get 2
            local.set 0
            br 1 (;@3;)
          end
          local.get 1
          local.get 10
          local.get 0
          i32.const 1
          i32.add
          local.tee 0
          i32.const 20
          i32.mul
          i32.add
          i32.load8_u
          i32.eq
          br_if 1 (;@2;)
        end
      end
      local.get 2
      local.set 12
      i32.const 0
      local.set 10
      loop  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.tee 1
          i32.const -1
          i32.ne
          local.get 0
          local.get 10
          i32.sub
          i32.const 255
          i32.gt_u
          i32.and
          br_if 0 (;@3;)
          local.get 0
          local.get 12
          local.get 0
          local.get 12
          i32.lt_u
          select
          local.tee 0
          local.get 10
          i32.sub
          i32.const 2
          i32.lt_u
          br_if 0 (;@3;)
          local.get 17
          i32.const 3
          local.get 10
          local.get 0
          i32.const 1
          i32.const 0
          call $fn_308
          local.get 17
          i32.load offset=72
          local.set 12
        end
        local.get 12
        local.get 1
        i32.const 1
        i32.add
        local.tee 0
        local.get 0
        local.get 12
        i32.lt_u
        select
        local.tee 10
        i32.const 1
        i32.sub
        local.set 16
        local.get 17
        i32.load offset=84
        local.tee 0
        i32.const 15
        i32.add
        local.set 13
        local.get 0
        local.get 1
        i32.const 20
        i32.mul
        i32.add
        i32.load8_u offset=15
        local.set 19
        local.get 1
        local.set 0
        loop  ;; label = @3
          block  ;; label = @4
            local.get 0
            local.get 16
            i32.eq
            if  ;; label = @5
              local.get 10
              local.set 0
              br 1 (;@4;)
            end
            local.get 19
            local.get 13
            local.get 0
            i32.const 1
            i32.add
            local.tee 0
            i32.const 20
            i32.mul
            i32.add
            i32.load8_u
            i32.eq
            br_if 1 (;@3;)
          end
        end
        local.get 1
        local.tee 10
        local.get 2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    i32.const 0)
  ;; Function 8389
  ;; Initial table slot: 4500
  (func $fn_8389 (type 0) (param i32)
    local.get 0
    i32.const 24
    i32.add
    local.tee 0
    i32.const 4497
    call $fn_389
    local.get 0
    i32.const 1819239276
    i32.const 65
    i32.const 1
    call $fn_275
    local.get 0
    i32.const 1667460464
    i32.const 65
    i32.const 1
    call $fn_275
    local.get 0
    i32.const 4498
    call $fn_389
    local.get 0
    i32.const 1919969382
    i32.const 73
    i32.const 1
    call $fn_275
    local.get 0
    i32.const 0
    call $fn_389
    local.get 0
    i32.const 1886545254
    i32.const 73
    i32.const 1
    call $fn_275
    local.get 0
    i32.const 0
    call $fn_389
    local.get 0
    i32.const 1651275622
    i32.const 73
    i32.const 1
    call $fn_275
    local.get 0
    i32.const 0
    call $fn_389
    local.get 0
    i32.const 1886614630
    i32.const 73
    i32.const 1
    call $fn_275
    local.get 0
    i32.const 0
    call $fn_389
    local.get 0
    i32.const 4489
    call $fn_389
    local.get 0
    i32.const 1886545267
    i32.const 9
    i32.const 1
    call $fn_275
    local.get 0
    i32.const 1633842803
    i32.const 9
    i32.const 1
    call $fn_275
    local.get 0
    i32.const 1651275635
    i32.const 9
    i32.const 1
    call $fn_275
    local.get 0
    i32.const 1886614643
    i32.const 9
    i32.const 1
    call $fn_275)
  ;; Function 8390
  ;; Public source: setup_masks_khmer(hb_ot_shape_plan_t const*, hb_buffer_t*, hb_font_t*) | third_party/externals/harfbuzz/src/hb-ot-shaper-khmer.cc | match: exact
  ;; Initial table slot: 4496
  (func $fn_8390 (type 4) (param i32 i32 i32)
    (local i32)
    local.get 1
    local.get 1
    i32.load8_u offset=168
    i32.const 64
    i32.or
    i32.store8 offset=168
    local.get 1
    i32.load offset=72
    local.tee 0
    if  ;; label = @1
      local.get 1
      i32.load offset=84
      local.set 2
      i32.const 0
      local.set 1
      loop  ;; label = @2
        local.get 2
        local.get 1
        i32.const 20
        i32.mul
        i32.add
        local.tee 3
        local.get 3
        i32.load
        call $fn_3153
        i32.store8 offset=18
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 0
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8391
  ;; Initial table slot: 4494
  (func $fn_8391 (type 8) (param i32 i32 i32 i32) (result i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.const 6078
                i32.sub
                br_table 0 (;@6;) 1 (;@5;) 2 (;@4;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 3 (;@3;) 4 (;@2;) 5 (;@1;)
              end
              local.get 2
              i32.const 6081
              i32.store
              local.get 3
              i32.const 6078
              i32.store
              i32.const 1
              return
            end
            local.get 2
            i32.const 6081
            i32.store
            local.get 3
            i32.const 6079
            i32.store
            i32.const 1
            return
          end
          local.get 2
          i32.const 6081
          i32.store
          local.get 3
          i32.const 6080
          i32.store
          i32.const 1
          return
        end
        local.get 2
        i32.const 6081
        i32.store
        local.get 3
        i32.const 6084
        i32.store
        i32.const 1
        return
      end
      local.get 2
      i32.const 6081
      i32.store
      local.get 3
      i32.const 6085
      i32.store
      i32.const 1
      return
    end
    local.get 0
    i32.load offset=12
    local.set 0
    local.get 2
    local.get 1
    i32.store
    local.get 3
    i32.const 0
    i32.store
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    local.get 0
    i32.load offset=72
    local.get 0
    i32.load offset=40
    call_indirect (type 10)
    i32.const 0
    i32.ne)
  ;; Function 8392
  ;; Public source: portable::gray_to_RGB1(unsigned int*, unsigned char const*, int) | src/core/SkSwizzler_opts.cpp | match: close
  ;; Initial table slot: 196
  (func $fn_8392 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 2
        i32.const 8
        i32.lt_u
        br_if 0 (;@2;)
        local.get 1
        local.get 2
        i32.add
        local.get 0
        i32.gt_u
        if  ;; label = @3
          local.get 1
          local.get 0
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          i32.lt_u
          br_if 1 (;@2;)
        end
        local.get 2
        i32.const 2147483644
        i32.and
        local.set 4
        loop  ;; label = @3
          local.get 0
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          local.get 1
          local.get 3
          i32.add
          v128.load32_zero align=1
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          v128.const i32x4 0x00010101 0x00010101 0x00010101 0x00010101
          i32x4.mul
          v128.const i32x4 0xff000000 0xff000000 0xff000000 0xff000000
          v128.or
          v128.store align=4
          local.get 3
          i32.const 4
          i32.add
          local.tee 3
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 2
        local.get 4
        i32.eq
        br_if 1 (;@1;)
      end
      local.get 4
      local.set 3
      local.get 2
      i32.const 3
      i32.and
      local.tee 6
      if  ;; label = @2
        loop  ;; label = @3
          local.get 0
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          local.get 1
          local.get 3
          i32.add
          i32.load8_u
          i32.const 65793
          i32.mul
          i32.const -16777216
          i32.or
          i32.store
          local.get 3
          i32.const 1
          i32.add
          local.set 3
          local.get 5
          i32.const 1
          i32.add
          local.tee 5
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 4
      local.get 2
      i32.sub
      i32.const -4
      i32.gt_u
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 0
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.get 1
        local.get 3
        i32.add
        i32.load8_u
        i32.const 65793
        i32.mul
        i32.const -16777216
        i32.or
        i32.store
        local.get 0
        local.get 3
        i32.const 1
        i32.add
        local.tee 4
        i32.const 2
        i32.shl
        i32.add
        local.get 1
        local.get 4
        i32.add
        i32.load8_u
        i32.const 65793
        i32.mul
        i32.const -16777216
        i32.or
        i32.store
        local.get 0
        local.get 3
        i32.const 2
        i32.add
        local.tee 4
        i32.const 2
        i32.shl
        i32.add
        local.get 1
        local.get 4
        i32.add
        i32.load8_u
        i32.const 65793
        i32.mul
        i32.const -16777216
        i32.or
        i32.store
        local.get 0
        local.get 3
        i32.const 3
        i32.add
        local.tee 4
        i32.const 2
        i32.shl
        i32.add
        local.get 1
        local.get 4
        i32.add
        i32.load8_u
        i32.const 65793
        i32.mul
        i32.const -16777216
        i32.or
        i32.store
        local.get 3
        i32.const 4
        i32.add
        local.tee 3
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8393
  ;; Public source: data_create_khmer(hb_ot_shape_plan_t const*) | third_party/externals/harfbuzz/src/hb-ot-shaper-khmer.cc | match: exact
  ;; Initial table slot: 4492
  (func $fn_8393 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    i32.const 1
    i32.const 36
    call $fn_289
    local.tee 4
    if  ;; label = @1
      loop  ;; label = @2
        local.get 4
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        block (result i32)  ;; label = @3
          i32.const 0
          local.get 3
          i32.const 3
          i32.shl
          i32.const 767712
          i32.add
          local.tee 1
          i32.load8_u offset=4
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          drop
          i32.const 0
          local.get 0
          i32.load offset=44
          local.tee 2
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          drop
          local.get 0
          i32.load offset=48
          local.set 7
          local.get 1
          i32.load
          local.set 5
          local.get 2
          i32.const 1
          i32.sub
          local.set 1
          i32.const 0
          local.set 2
          block  ;; label = @4
            loop  ;; label = @5
              block  ;; label = @6
                local.get 7
                local.get 1
                local.get 2
                i32.add
                i32.const 1
                i32.shr_u
                local.tee 6
                i32.const 36
                i32.mul
                i32.add
                local.tee 8
                i32.load
                local.tee 9
                local.get 5
                i32.gt_u
                if  ;; label = @7
                  local.get 6
                  i32.const 1
                  i32.sub
                  local.set 1
                  br 1 (;@6;)
                end
                local.get 5
                local.get 9
                i32.eq
                br_if 2 (;@4;)
                local.get 6
                i32.const 1
                i32.add
                local.set 2
              end
              local.get 1
              local.get 2
              i32.ge_s
              br_if 0 (;@5;)
            end
            i32.const 0
            br 1 (;@3;)
          end
          local.get 8
          i32.load offset=28
        end
        i32.store
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        i32.const 9
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 4)
  ;; Function 8394
  ;; Public source: override_features_khmer(hb_ot_shape_planner_t*) | third_party/externals/harfbuzz/src/hb-ot-shaper-khmer.cc | match: exact
  ;; Initial table slot: 4491
  (func $fn_8394 (type 0) (param i32)
    local.get 0
    i32.const 24
    i32.add
    local.tee 0
    i32.const 1668049255
    i32.const 1
    i32.const 1
    call $fn_275
    local.get 0
    i32.const 1818847073
    i32.const 1
    i32.const 0
    call $fn_275)
  ;; Function 8395
  ;; Public source: reorder_khmer(hb_ot_shape_plan_t const*, hb_font_t*, hb_buffer_t*) | third_party/externals/harfbuzz/src/hb-ot-shaper-khmer.cc | match: exact
  ;; Initial table slot: 4488
  (func $fn_8395 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 9
    global.set 0
    local.get 2
    local.get 1
    i32.const 40923
    i32.const 0
    call $fn_309
    if  ;; label = @1
      local.get 1
      local.get 2
      i32.const 1
      i32.const 11
      i32.const -1
      i32.const -1
      call $fn_2389
      local.set 18
      local.get 2
      i32.load offset=72
      local.tee 15
      if  ;; label = @2
        local.get 15
        i32.const 1
        i32.sub
        local.set 5
        local.get 2
        i32.load offset=84
        i32.const 15
        i32.add
        local.tee 7
        i32.load8_u
        local.set 4
        loop  ;; label = @3
          block  ;; label = @4
            local.get 3
            local.get 5
            i32.eq
            if  ;; label = @5
              local.get 15
              local.set 3
              br 1 (;@4;)
            end
            local.get 4
            local.get 7
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            i32.const 20
            i32.mul
            i32.add
            i32.load8_u
            i32.eq
            br_if 1 (;@3;)
          end
        end
        local.get 2
        i32.load offset=84
        local.tee 10
        i32.load8_u offset=15
        local.set 5
        local.get 0
        local.set 19
        local.get 15
        local.set 11
        loop  ;; label = @3
          local.get 3
          local.set 7
          block  ;; label = @4
            local.get 5
            i32.const 14
            i32.and
            br_if 0 (;@4;)
            local.get 6
            i32.const 1
            i32.add
            local.tee 5
            local.get 3
            i32.ge_u
            br_if 0 (;@4;)
            local.get 19
            i32.load offset=112
            local.tee 14
            i32.load offset=8
            local.get 14
            i32.load offset=4
            i32.or
            local.get 14
            i32.load offset=12
            i32.or
            local.set 4
            i32.const 0
            local.set 3
            local.get 5
            local.set 0
            local.get 7
            local.get 6
            i32.const -1
            i32.xor
            i32.add
            i32.const 3
            i32.and
            local.tee 11
            if  ;; label = @5
              loop  ;; label = @6
                local.get 10
                local.get 0
                i32.const 20
                i32.mul
                i32.add
                local.tee 8
                local.get 4
                local.get 8
                i32.load offset=4
                i32.or
                i32.store offset=4
                local.get 0
                i32.const 1
                i32.add
                local.set 0
                local.get 3
                i32.const 1
                i32.add
                local.tee 3
                local.get 11
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 7
            local.get 6
            i32.sub
            i32.const 2
            i32.sub
            i32.const 2
            i32.gt_u
            if  ;; label = @5
              loop  ;; label = @6
                local.get 10
                local.get 0
                i32.const 20
                i32.mul
                i32.add
                local.tee 3
                local.get 4
                local.get 3
                i32.load offset=4
                i32.or
                i32.store offset=4
                local.get 3
                local.get 4
                local.get 3
                i32.load offset=24
                i32.or
                i32.store offset=24
                local.get 3
                local.get 4
                local.get 3
                i32.load offset=44
                i32.or
                i32.store offset=44
                local.get 3
                local.get 4
                local.get 3
                i32.load offset=64
                i32.or
                i32.store offset=64
                local.get 0
                i32.const 4
                i32.add
                local.tee 0
                local.get 7
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 7
            i32.const 3
            i32.sub
            local.set 20
            local.get 14
            i32.const 20
            i32.add
            local.set 21
            local.get 10
            local.get 5
            i32.const 20
            i32.mul
            i32.add
            local.set 16
            local.get 10
            local.get 6
            i32.const 20
            i32.mul
            i32.add
            local.tee 12
            i32.const -64
            i32.sub
            local.set 22
            local.get 12
            i32.const 40
            i32.add
            local.set 23
            i32.const 0
            local.set 11
            local.get 14
            i32.const 16
            i32.add
            local.tee 17
            local.get 10
            local.get 7
            i32.const 20
            i32.mul
            i32.add
            i32.const 12
            i32.sub
            i32.lt_u
            local.set 24
            i32.const 0
            local.set 3
            loop  ;; label = @5
              block (result i32)  ;; label = @6
                block  ;; label = @7
                  local.get 10
                  local.get 5
                  i32.const 20
                  i32.mul
                  i32.add
                  local.tee 8
                  i32.load8_u offset=18
                  local.tee 4
                  i32.const 4
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 3
                  i32.const 2
                  i32.gt_u
                  br_if 0 (;@7;)
                  local.get 7
                  local.get 5
                  i32.const 1
                  i32.add
                  local.tee 4
                  i32.le_u
                  if  ;; label = @8
                    local.get 4
                    br 2 (;@6;)
                  end
                  local.get 10
                  local.get 4
                  i32.const 20
                  i32.mul
                  i32.add
                  local.tee 0
                  i32.load8_u offset=18
                  i32.const 15
                  i32.ne
                  if  ;; label = @8
                    local.get 3
                    i32.const 1
                    i32.add
                    local.set 3
                    local.get 4
                    br 2 (;@6;)
                  end
                  local.get 8
                  local.get 8
                  i32.load offset=4
                  local.get 14
                  i32.load
                  i32.or
                  i32.store offset=4
                  local.get 8
                  local.get 8
                  i32.load offset=24
                  local.get 14
                  i32.load
                  i32.or
                  i32.store offset=24
                  block  ;; label = @8
                    local.get 5
                    i32.const 2
                    i32.add
                    local.tee 3
                    local.get 6
                    i32.sub
                    local.tee 13
                    i32.const 2
                    i32.lt_u
                    br_if 0 (;@8;)
                    local.get 2
                    i32.load offset=20
                    i32.const 2
                    i32.ge_u
                    if  ;; label = @9
                      local.get 3
                      i32.const -1
                      i32.ne
                      local.get 13
                      i32.const 255
                      i32.gt_u
                      i32.and
                      br_if 1 (;@8;)
                      local.get 3
                      local.get 2
                      i32.load offset=72
                      local.tee 13
                      local.get 3
                      local.get 13
                      i32.lt_u
                      select
                      local.tee 13
                      local.get 6
                      i32.sub
                      i32.const 2
                      i32.lt_u
                      br_if 1 (;@8;)
                      local.get 2
                      i32.const 3
                      local.get 6
                      local.get 13
                      i32.const 1
                      i32.const 0
                      call $fn_308
                      br 1 (;@8;)
                    end
                    local.get 2
                    local.get 6
                    local.get 3
                    call $fn_574
                  end
                  local.get 9
                  local.get 8
                  i32.load offset=16
                  i32.store offset=40
                  local.get 9
                  local.get 8
                  v128.load align=4
                  v128.store offset=24 align=8
                  local.get 9
                  local.get 0
                  i32.load offset=16
                  i32.store offset=16
                  local.get 9
                  local.get 0
                  v128.load align=4
                  v128.store align=8
                  local.get 5
                  local.get 6
                  i32.sub
                  i32.const 20
                  i32.mul
                  local.tee 0
                  if  ;; label = @8
                    local.get 23
                    local.get 12
                    local.get 0
                    memory.copy
                  end
                  local.get 12
                  local.get 9
                  i32.load offset=40
                  i32.store offset=16
                  local.get 12
                  local.get 9
                  v128.load offset=24 align=8
                  v128.store align=4
                  local.get 16
                  local.get 9
                  i32.load offset=16
                  i32.store offset=16
                  local.get 16
                  local.get 9
                  v128.load align=8
                  v128.store align=4
                  block  ;; label = @8
                    local.get 3
                    local.get 7
                    i32.ge_u
                    br_if 0 (;@8;)
                    local.get 17
                    i32.load
                    i32.eqz
                    br_if 0 (;@8;)
                    block  ;; label = @9
                      local.get 20
                      local.get 6
                      local.get 11
                      i32.add
                      i32.sub
                      local.tee 0
                      i32.const 5
                      i32.lt_u
                      br_if 0 (;@9;)
                      local.get 22
                      local.get 11
                      i32.const 20
                      i32.mul
                      i32.add
                      local.get 21
                      i32.lt_u
                      local.get 24
                      i32.and
                      br_if 0 (;@9;)
                      local.get 3
                      local.get 0
                      local.get 0
                      i32.const 3
                      i32.and
                      local.tee 0
                      i32.const 4
                      local.get 0
                      select
                      i32.sub
                      local.tee 13
                      i32.add
                      local.get 17
                      v128.load32_splat
                      local.set 29
                      i32.const 0
                      local.set 0
                      loop  ;; label = @10
                        local.get 10
                        local.get 0
                        local.get 3
                        i32.add
                        i32.const 20
                        i32.mul
                        i32.add
                        local.tee 8
                        i32.const 24
                        i32.add
                        local.tee 25
                        local.get 8
                        i32.const -64
                        i32.sub
                        local.tee 26
                        local.get 8
                        i32.const 44
                        i32.add
                        local.tee 27
                        local.get 25
                        local.get 8
                        v128.load32_zero offset=4
                        v128.load32_lane 1
                        v128.load32_lane 2
                        v128.load32_lane 3
                        local.get 29
                        v128.or
                        local.tee 28
                        v128.store32_lane 1
                        local.get 8
                        local.get 28
                        v128.store32_lane offset=4 0
                        local.get 27
                        local.get 28
                        v128.store32_lane 2
                        local.get 26
                        local.get 28
                        v128.store32_lane 3
                        local.get 0
                        i32.const 4
                        i32.add
                        local.tee 0
                        local.get 13
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      local.set 3
                    end
                    loop  ;; label = @9
                      local.get 10
                      local.get 3
                      i32.const 20
                      i32.mul
                      i32.add
                      local.tee 0
                      local.get 0
                      i32.load offset=4
                      local.get 17
                      i32.load
                      i32.or
                      i32.store offset=4
                      local.get 3
                      i32.const 1
                      i32.add
                      local.tee 3
                      local.get 7
                      i32.lt_u
                      br_if 0 (;@9;)
                    end
                  end
                  i32.const 2
                  local.set 3
                  local.get 4
                  br 1 (;@6;)
                end
                local.get 5
                i32.const 1
                i32.add
                local.set 0
                local.get 4
                i32.const 22
                i32.eq
                if  ;; label = @7
                  block  ;; label = @8
                    local.get 0
                    local.get 6
                    i32.sub
                    local.tee 4
                    i32.const 2
                    i32.lt_u
                    br_if 0 (;@8;)
                    local.get 2
                    i32.load offset=20
                    i32.const 2
                    i32.ge_u
                    if  ;; label = @9
                      local.get 0
                      i32.const -1
                      i32.ne
                      local.get 4
                      i32.const 255
                      i32.gt_u
                      i32.and
                      br_if 1 (;@8;)
                      local.get 0
                      local.get 2
                      i32.load offset=72
                      local.tee 4
                      local.get 0
                      local.get 4
                      i32.lt_u
                      select
                      local.tee 4
                      local.get 6
                      i32.sub
                      i32.const 2
                      i32.lt_u
                      br_if 1 (;@8;)
                      local.get 2
                      i32.const 3
                      local.get 6
                      local.get 4
                      i32.const 1
                      i32.const 0
                      call $fn_308
                      br 1 (;@8;)
                    end
                    local.get 2
                    local.get 6
                    local.get 0
                    call $fn_574
                  end
                  local.get 9
                  local.get 8
                  i32.load offset=16
                  i32.store offset=40
                  local.get 9
                  local.get 8
                  v128.load align=4
                  v128.store offset=24 align=8
                  local.get 5
                  local.get 6
                  i32.sub
                  i32.const 20
                  i32.mul
                  local.tee 5
                  if  ;; label = @8
                    local.get 16
                    local.get 12
                    local.get 5
                    memory.copy
                  end
                  local.get 12
                  local.get 9
                  i32.load offset=40
                  i32.store offset=16
                  local.get 12
                  local.get 9
                  v128.load offset=24 align=8
                  v128.store align=4
                end
                local.get 0
              end
              local.set 5
              local.get 11
              i32.const 1
              i32.add
              local.set 11
              local.get 5
              local.get 7
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 2
            i32.load offset=84
            local.set 10
            local.get 2
            i32.load offset=72
            local.set 11
          end
          local.get 11
          local.get 7
          i32.const 1
          i32.add
          local.tee 0
          local.get 0
          local.get 11
          i32.lt_u
          select
          local.tee 0
          i32.const 1
          i32.sub
          local.set 4
          local.get 10
          i32.const 15
          i32.add
          local.set 6
          local.get 10
          local.get 7
          i32.const 20
          i32.mul
          i32.add
          i32.load8_u offset=15
          local.set 5
          local.get 7
          local.set 3
          loop  ;; label = @4
            block  ;; label = @5
              local.get 3
              local.get 4
              i32.eq
              if  ;; label = @6
                local.get 0
                local.set 3
                br 1 (;@5;)
              end
              local.get 6
              local.get 3
              i32.const 1
              i32.add
              local.tee 3
              i32.const 20
              i32.mul
              i32.add
              i32.load8_u
              local.get 5
              i32.const 255
              i32.and
              i32.eq
              br_if 1 (;@4;)
            end
          end
          local.get 7
          local.tee 6
          local.get 15
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 2
      local.get 1
      i32.const 40946
      i32.const 0
      call $fn_309
      drop
    end
    local.get 2
    local.get 2
    i32.load8_u offset=168
    i32.const 191
    i32.and
    i32.store8 offset=168
    local.get 9
    i32.const 48
    i32.add
    global.set 0
    local.get 18)
  ;; Function 8396
  ;; Public source: setup_syllables_khmer(hb_ot_shape_plan_t const*, hb_font_t*, hb_buffer_t*) | third_party/externals/harfbuzz/src/hb-ot-shaper-khmer.cc | match: exact
  ;; Initial table slot: 4487
  (func $fn_8396 (type 5) (param i32 i32 i32) (result i32)
    (local v128 v128 v128 v128 v128 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 2
    local.get 2
    i32.load8_u offset=168
    i32.const 8
    i32.or
    i32.store8 offset=168
    i32.const 0
    local.set 1
    local.get 2
    local.tee 16
    i32.load offset=84
    local.set 17
    i32.const 21
    local.set 18
    i32.const 1
    local.set 15
    local.get 2
    i32.load offset=72
    local.tee 19
    i32.eqz
    local.set 0
    loop  ;; label = @1
      block  ;; label = @2
        block (result i32)  ;; label = @3
          local.get 0
          i32.eqz
          if  ;; label = @4
            local.get 18
            i32.const 1
            i32.shl
            local.tee 8
            i32.const 768848
            i32.add
            i32.load16_s
            i32.const 767888
            i32.add
            local.set 2
            local.get 10
            local.get 1
            local.get 18
            i32.const 769216
            i32.add
            i32.load8_u
            i32.const 7
            i32.eq
            select
            local.set 1
            local.get 18
            i32.const 768944
            i32.add
            i32.load8_s
            local.set 13
            local.get 17
            local.get 10
            i32.const 20
            i32.mul
            i32.add
            i32.load8_u offset=18
            local.tee 14
            local.get 8
            i32.const 767792
            i32.add
            i32.load8_u
            local.tee 0
            i32.ge_u
            if (result i32)  ;; label = @5
              local.get 13
              local.get 14
              local.get 0
              i32.sub
              i32.const 255
              i32.and
              local.get 14
              local.get 8
              i32.const 767793
              i32.add
              i32.load8_u
              i32.gt_u
              select
            else
              local.get 13
            end
            local.get 2
            i32.add
            i32.load8_s
            br 1 (;@3;)
          end
          local.get 18
          i32.const 21
          i32.eq
          br_if 1 (;@2;)
          local.get 19
          local.set 10
          local.get 18
          i32.const 1
          i32.shl
          i32.const 769120
          i32.add
          i32.load16_s
          i32.const 1
          i32.sub
        end
        local.tee 0
        i32.const 768992
        i32.add
        i32.load8_s
        local.set 18
        block  ;; label = @3
          i64.const 1
          local.get 0
          i64.extend_i32_u
          i64.shl
          i64.const 274836122274530
          i64.and
          i64.const 0
          i64.ne
          br_if 0 (;@3;)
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
                                local.get 0
                                i32.const 769056
                                i32.add
                                i32.load8_u
                                i32.const 1
                                i32.sub
                                br_table 5 (;@9;) 0 (;@14;) 6 (;@8;) 8 (;@6;) 7 (;@7;) 11 (;@3;) 11 (;@3;) 1 (;@13;) 9 (;@5;) 2 (;@12;) 3 (;@11;) 4 (;@10;) 11 (;@3;)
                              end
                              local.get 10
                              i32.const 1
                              i32.add
                              local.set 12
                              br 10 (;@3;)
                            end
                            block  ;; label = @13
                              local.get 1
                              local.get 10
                              i32.const 1
                              i32.add
                              local.tee 12
                              i32.ge_u
                              br_if 0 (;@13;)
                              local.get 17
                              i32.const 15
                              i32.add
                              local.set 9
                              local.get 15
                              i32.const 4
                              i32.shl
                              i32.const 2
                              i32.or
                              local.set 8
                              local.get 1
                              local.set 0
                              local.get 10
                              local.get 1
                              i32.sub
                              i32.const 1
                              i32.add
                              local.tee 14
                              i32.const 16
                              i32.ge_u
                              if  ;; label = @14
                                local.get 1
                                i32x4.splat
                                local.tee 3
                                v128.const i32x4 0x0000000c 0x0000000d 0x0000000e 0x0000000f
                                i32x4.add
                                local.set 4
                                local.get 3
                                v128.const i32x4 0x00000008 0x00000009 0x0000000a 0x0000000b
                                i32x4.add
                                local.set 5
                                local.get 3
                                v128.const i32x4 0x00000004 0x00000005 0x00000006 0x00000007
                                i32x4.add
                                local.set 6
                                local.get 3
                                v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
                                i32x4.add
                                local.set 7
                                local.get 1
                                local.get 14
                                i32.const -16
                                i32.and
                                local.tee 2
                                i32.add
                                local.set 0
                                i32.const 0
                                local.set 13
                                loop  ;; label = @15
                                  local.get 9
                                  local.get 7
                                  v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                                  i32x4.mul
                                  local.tee 3
                                  i32x4.extract_lane 0
                                  i32.add
                                  local.get 8
                                  i32.store8
                                  local.get 9
                                  local.get 3
                                  i32x4.extract_lane 1
                                  i32.add
                                  local.get 8
                                  i32.store8
                                  local.get 9
                                  local.get 3
                                  i32x4.extract_lane 2
                                  i32.add
                                  local.get 8
                                  i32.store8
                                  local.get 9
                                  local.get 3
                                  i32x4.extract_lane 3
                                  i32.add
                                  local.get 8
                                  i32.store8
                                  local.get 9
                                  local.get 6
                                  v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                                  i32x4.mul
                                  local.tee 3
                                  i32x4.extract_lane 0
                                  i32.add
                                  local.get 8
                                  i32.store8
                                  local.get 9
                                  local.get 3
                                  i32x4.extract_lane 1
                                  i32.add
                                  local.get 8
                                  i32.store8
                                  local.get 9
                                  local.get 3
                                  i32x4.extract_lane 2
                                  i32.add
                                  local.get 8
                                  i32.store8
                                  local.get 9
                                  local.get 3
                                  i32x4.extract_lane 3
                                  i32.add
                                  local.get 8
                                  i32.store8
                                  local.get 9
                                  local.get 5
                                  v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                                  i32x4.mul
                                  local.tee 3
                                  i32x4.extract_lane 0
                                  i32.add
                                  local.get 8
                                  i32.store8
                                  local.get 9
                                  local.get 3
                                  i32x4.extract_lane 1
                                  i32.add
                                  local.get 8
                                  i32.store8
                                  local.get 9
                                  local.get 3
                                  i32x4.extract_lane 2
                                  i32.add
                                  local.get 8
                                  i32.store8
                                  local.get 9
                                  local.get 3
                                  i32x4.extract_lane 3
                                  i32.add
                                  local.get 8
                                  i32.store8
                                  local.get 9
                                  local.get 4
                                  v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                                  i32x4.mul
                                  local.tee 3
                                  i32x4.extract_lane 0
                                  i32.add
                                  local.get 8
                                  i32.store8
                                  local.get 9
                                  local.get 3
                                  i32x4.extract_lane 1
                                  i32.add
                                  local.get 8
                                  i32.store8
                                  local.get 9
                                  local.get 3
                                  i32x4.extract_lane 2
                                  i32.add
                                  local.get 8
                                  i32.store8
                                  local.get 9
                                  local.get 3
                                  i32x4.extract_lane 3
                                  i32.add
                                  local.get 8
                                  i32.store8
                                  local.get 7
                                  v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                                  i32x4.add
                                  local.set 7
                                  local.get 6
                                  v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                                  i32x4.add
                                  local.set 6
                                  local.get 5
                                  v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                                  i32x4.add
                                  local.set 5
                                  local.get 4
                                  v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                                  i32x4.add
                                  local.set 4
                                  local.get 13
                                  i32.const 16
                                  i32.add
                                  local.tee 13
                                  local.get 2
                                  i32.ne
                                  br_if 0 (;@15;)
                                end
                                local.get 2
                                local.get 14
                                i32.eq
                                br_if 1 (;@13;)
                              end
                              loop  ;; label = @14
                                local.get 9
                                local.get 0
                                i32.const 20
                                i32.mul
                                i32.add
                                local.get 8
                                i32.store8
                                local.get 0
                                local.get 10
                                i32.eq
                                local.get 0
                                i32.const 1
                                i32.add
                                local.set 0
                                i32.eqz
                                br_if 0 (;@14;)
                              end
                            end
                            i32.const 1
                            local.get 15
                            i32.const 1
                            i32.add
                            local.tee 0
                            local.get 0
                            i32.const 16
                            i32.eq
                            select
                            local.set 15
                            br 9 (;@3;)
                          end
                          local.get 10
                          i32.const 1
                          i32.sub
                          block  ;; label = @12
                            local.get 1
                            local.get 10
                            i32.ge_u
                            br_if 0 (;@12;)
                            local.get 17
                            i32.const 15
                            i32.add
                            local.set 9
                            local.get 15
                            i32.const 4
                            i32.shl
                            local.set 8
                            local.get 1
                            local.set 0
                            local.get 10
                            local.get 1
                            i32.sub
                            local.tee 13
                            i32.const 16
                            i32.ge_u
                            if  ;; label = @13
                              local.get 1
                              i32x4.splat
                              local.tee 3
                              v128.const i32x4 0x0000000c 0x0000000d 0x0000000e 0x0000000f
                              i32x4.add
                              local.set 4
                              local.get 3
                              v128.const i32x4 0x00000008 0x00000009 0x0000000a 0x0000000b
                              i32x4.add
                              local.set 5
                              local.get 3
                              v128.const i32x4 0x00000004 0x00000005 0x00000006 0x00000007
                              i32x4.add
                              local.set 6
                              local.get 3
                              v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
                              i32x4.add
                              local.set 7
                              local.get 1
                              local.get 13
                              i32.const -16
                              i32.and
                              local.tee 14
                              i32.add
                              local.set 0
                              i32.const 0
                              local.set 12
                              loop  ;; label = @14
                                local.get 9
                                local.get 7
                                v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                                i32x4.mul
                                local.tee 3
                                i32x4.extract_lane 0
                                i32.add
                                local.get 8
                                i32.store8
                                local.get 9
                                local.get 3
                                i32x4.extract_lane 1
                                i32.add
                                local.get 8
                                i32.store8
                                local.get 9
                                local.get 3
                                i32x4.extract_lane 2
                                i32.add
                                local.get 8
                                i32.store8
                                local.get 9
                                local.get 3
                                i32x4.extract_lane 3
                                i32.add
                                local.get 8
                                i32.store8
                                local.get 9
                                local.get 6
                                v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                                i32x4.mul
                                local.tee 3
                                i32x4.extract_lane 0
                                i32.add
                                local.get 8
                                i32.store8
                                local.get 9
                                local.get 3
                                i32x4.extract_lane 1
                                i32.add
                                local.get 8
                                i32.store8
                                local.get 9
                                local.get 3
                                i32x4.extract_lane 2
                                i32.add
                                local.get 8
                                i32.store8
                                local.get 9
                                local.get 3
                                i32x4.extract_lane 3
                                i32.add
                                local.get 8
                                i32.store8
                                local.get 9
                                local.get 5
                                v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                                i32x4.mul
                                local.tee 3
                                i32x4.extract_lane 0
                                i32.add
                                local.get 8
                                i32.store8
                                local.get 9
                                local.get 3
                                i32x4.extract_lane 1
                                i32.add
                                local.get 8
                                i32.store8
                                local.get 9
                                local.get 3
                                i32x4.extract_lane 2
                                i32.add
                                local.get 8
                                i32.store8
                                local.get 9
                                local.get 3
                                i32x4.extract_lane 3
                                i32.add
                                local.get 8
                                i32.store8
                                local.get 9
                                local.get 4
                                v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                                i32x4.mul
                                local.tee 3
                                i32x4.extract_lane 0
                                i32.add
                                local.get 8
                                i32.store8
                                local.get 9
                                local.get 3
                                i32x4.extract_lane 1
                                i32.add
                                local.get 8
                                i32.store8
                                local.get 9
                                local.get 3
                                i32x4.extract_lane 2
                                i32.add
                                local.get 8
                                i32.store8
                                local.get 9
                                local.get 3
                                i32x4.extract_lane 3
                                i32.add
                                local.get 8
                                i32.store8
                                local.get 7
                                v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                                i32x4.add
                                local.set 7
                                local.get 6
                                v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                                i32x4.add
                                local.set 6
                                local.get 5
                                v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                                i32x4.add
                                local.set 5
                                local.get 4
                                v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                                i32x4.add
                                local.set 4
                                local.get 12
                                i32.const 16
                                i32.add
                                local.tee 12
                                local.get 14
                                i32.ne
                                br_if 0 (;@14;)
                              end
                              local.get 13
                              local.get 14
                              i32.eq
                              br_if 1 (;@12;)
                            end
                            loop  ;; label = @13
                              local.get 9
                              local.get 0
                              i32.const 20
                              i32.mul
                              i32.add
                              local.get 8
                              i32.store8
                              local.get 0
                              i32.const 1
                              i32.add
                              local.tee 0
                              local.get 10
                              i32.ne
                              br_if 0 (;@13;)
                            end
                          end
                          i32.const 1
                          local.get 15
                          i32.const 1
                          i32.add
                          local.tee 0
                          local.get 0
                          i32.const 16
                          i32.eq
                          select
                          local.set 15
                          local.get 10
                          local.set 12
                          local.set 10
                          br 8 (;@3;)
                        end
                        local.get 10
                        i32.const 1
                        i32.sub
                        block  ;; label = @11
                          local.get 1
                          local.get 10
                          i32.ge_u
                          br_if 0 (;@11;)
                          local.get 17
                          i32.const 15
                          i32.add
                          local.set 9
                          local.get 15
                          i32.const 4
                          i32.shl
                          i32.const 1
                          i32.or
                          local.set 8
                          local.get 1
                          local.set 0
                          local.get 10
                          local.get 1
                          i32.sub
                          local.tee 13
                          i32.const 16
                          i32.ge_u
                          if  ;; label = @12
                            local.get 1
                            i32x4.splat
                            local.tee 3
                            v128.const i32x4 0x0000000c 0x0000000d 0x0000000e 0x0000000f
                            i32x4.add
                            local.set 4
                            local.get 3
                            v128.const i32x4 0x00000008 0x00000009 0x0000000a 0x0000000b
                            i32x4.add
                            local.set 5
                            local.get 3
                            v128.const i32x4 0x00000004 0x00000005 0x00000006 0x00000007
                            i32x4.add
                            local.set 6
                            local.get 3
                            v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
                            i32x4.add
                            local.set 7
                            local.get 1
                            local.get 13
                            i32.const -16
                            i32.and
                            local.tee 14
                            i32.add
                            local.set 0
                            i32.const 0
                            local.set 12
                            loop  ;; label = @13
                              local.get 9
                              local.get 7
                              v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                              i32x4.mul
                              local.tee 3
                              i32x4.extract_lane 0
                              i32.add
                              local.get 8
                              i32.store8
                              local.get 9
                              local.get 3
                              i32x4.extract_lane 1
                              i32.add
                              local.get 8
                              i32.store8
                              local.get 9
                              local.get 3
                              i32x4.extract_lane 2
                              i32.add
                              local.get 8
                              i32.store8
                              local.get 9
                              local.get 3
                              i32x4.extract_lane 3
                              i32.add
                              local.get 8
                              i32.store8
                              local.get 9
                              local.get 6
                              v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                              i32x4.mul
                              local.tee 3
                              i32x4.extract_lane 0
                              i32.add
                              local.get 8
                              i32.store8
                              local.get 9
                              local.get 3
                              i32x4.extract_lane 1
                              i32.add
                              local.get 8
                              i32.store8
                              local.get 9
                              local.get 3
                              i32x4.extract_lane 2
                              i32.add
                              local.get 8
                              i32.store8
                              local.get 9
                              local.get 3
                              i32x4.extract_lane 3
                              i32.add
                              local.get 8
                              i32.store8
                              local.get 9
                              local.get 5
                              v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                              i32x4.mul
                              local.tee 3
                              i32x4.extract_lane 0
                              i32.add
                              local.get 8
                              i32.store8
                              local.get 9
                              local.get 3
                              i32x4.extract_lane 1
                              i32.add
                              local.get 8
                              i32.store8
                              local.get 9
                              local.get 3
                              i32x4.extract_lane 2
                              i32.add
                              local.get 8
                              i32.store8
                              local.get 9
                              local.get 3
                              i32x4.extract_lane 3
                              i32.add
                              local.get 8
                              i32.store8
                              local.get 9
                              local.get 4
                              v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                              i32x4.mul
                              local.tee 3
                              i32x4.extract_lane 0
                              i32.add
                              local.get 8
                              i32.store8
                              local.get 9
                              local.get 3
                              i32x4.extract_lane 1
                              i32.add
                              local.get 8
                              i32.store8
                              local.get 9
                              local.get 3
                              i32x4.extract_lane 2
                              i32.add
                              local.get 8
                              i32.store8
                              local.get 9
                              local.get 3
                              i32x4.extract_lane 3
                              i32.add
                              local.get 8
                              i32.store8
                              local.get 7
                              v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                              i32x4.add
                              local.set 7
                              local.get 6
                              v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                              i32x4.add
                              local.set 6
                              local.get 5
                              v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                              i32x4.add
                              local.set 5
                              local.get 4
                              v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                              i32x4.add
                              local.set 4
                              local.get 12
                              i32.const 16
                              i32.add
                              local.tee 12
                              local.get 14
                              i32.ne
                              br_if 0 (;@13;)
                            end
                            local.get 13
                            local.get 14
                            i32.eq
                            br_if 1 (;@11;)
                          end
                          loop  ;; label = @12
                            local.get 9
                            local.get 0
                            i32.const 20
                            i32.mul
                            i32.add
                            local.get 8
                            i32.store8
                            local.get 0
                            i32.const 1
                            i32.add
                            local.tee 0
                            local.get 10
                            i32.ne
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 16
                        local.get 16
                        i32.load offset=176
                        i32.const 32
                        i32.or
                        i32.store offset=176
                        i32.const 1
                        local.get 15
                        i32.const 1
                        i32.add
                        local.tee 0
                        local.get 0
                        i32.const 16
                        i32.eq
                        select
                        local.set 15
                        local.get 10
                        local.set 12
                        local.set 10
                        br 7 (;@3;)
                      end
                      local.get 10
                      i32.const 1
                      i32.sub
                      block  ;; label = @10
                        local.get 1
                        local.get 10
                        i32.ge_u
                        br_if 0 (;@10;)
                        local.get 17
                        i32.const 15
                        i32.add
                        local.set 9
                        local.get 15
                        i32.const 4
                        i32.shl
                        i32.const 2
                        i32.or
                        local.set 8
                        local.get 1
                        local.set 0
                        local.get 10
                        local.get 1
                        i32.sub
                        local.tee 13
                        i32.const 16
                        i32.ge_u
                        if  ;; label = @11
                          local.get 1
                          i32x4.splat
                          local.tee 3
                          v128.const i32x4 0x0000000c 0x0000000d 0x0000000e 0x0000000f
                          i32x4.add
                          local.set 4
                          local.get 3
                          v128.const i32x4 0x00000008 0x00000009 0x0000000a 0x0000000b
                          i32x4.add
                          local.set 5
                          local.get 3
                          v128.const i32x4 0x00000004 0x00000005 0x00000006 0x00000007
                          i32x4.add
                          local.set 6
                          local.get 3
                          v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
                          i32x4.add
                          local.set 7
                          local.get 1
                          local.get 13
                          i32.const -16
                          i32.and
                          local.tee 14
                          i32.add
                          local.set 0
                          i32.const 0
                          local.set 12
                          loop  ;; label = @12
                            local.get 9
                            local.get 7
                            v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                            i32x4.mul
                            local.tee 3
                            i32x4.extract_lane 0
                            i32.add
                            local.get 8
                            i32.store8
                            local.get 9
                            local.get 3
                            i32x4.extract_lane 1
                            i32.add
                            local.get 8
                            i32.store8
                            local.get 9
                            local.get 3
                            i32x4.extract_lane 2
                            i32.add
                            local.get 8
                            i32.store8
                            local.get 9
                            local.get 3
                            i32x4.extract_lane 3
                            i32.add
                            local.get 8
                            i32.store8
                            local.get 9
                            local.get 6
                            v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                            i32x4.mul
                            local.tee 3
                            i32x4.extract_lane 0
                            i32.add
                            local.get 8
                            i32.store8
                            local.get 9
                            local.get 3
                            i32x4.extract_lane 1
                            i32.add
                            local.get 8
                            i32.store8
                            local.get 9
                            local.get 3
                            i32x4.extract_lane 2
                            i32.add
                            local.get 8
                            i32.store8
                            local.get 9
                            local.get 3
                            i32x4.extract_lane 3
                            i32.add
                            local.get 8
                            i32.store8
                            local.get 9
                            local.get 5
                            v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                            i32x4.mul
                            local.tee 3
                            i32x4.extract_lane 0
                            i32.add
                            local.get 8
                            i32.store8
                            local.get 9
                            local.get 3
                            i32x4.extract_lane 1
                            i32.add
                            local.get 8
                            i32.store8
                            local.get 9
                            local.get 3
                            i32x4.extract_lane 2
                            i32.add
                            local.get 8
                            i32.store8
                            local.get 9
                            local.get 3
                            i32x4.extract_lane 3
                            i32.add
                            local.get 8
                            i32.store8
                            local.get 9
                            local.get 4
                            v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                            i32x4.mul
                            local.tee 3
                            i32x4.extract_lane 0
                            i32.add
                            local.get 8
                            i32.store8
                            local.get 9
                            local.get 3
                            i32x4.extract_lane 1
                            i32.add
                            local.get 8
                            i32.store8
                            local.get 9
                            local.get 3
                            i32x4.extract_lane 2
                            i32.add
                            local.get 8
                            i32.store8
                            local.get 9
                            local.get 3
                            i32x4.extract_lane 3
                            i32.add
                            local.get 8
                            i32.store8
                            local.get 7
                            v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                            i32x4.add
                            local.set 7
                            local.get 6
                            v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                            i32x4.add
                            local.set 6
                            local.get 5
                            v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                            i32x4.add
                            local.set 5
                            local.get 4
                            v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                            i32x4.add
                            local.set 4
                            local.get 12
                            i32.const 16
                            i32.add
                            local.tee 12
                            local.get 14
                            i32.ne
                            br_if 0 (;@12;)
                          end
                          local.get 13
                          local.get 14
                          i32.eq
                          br_if 1 (;@10;)
                        end
                        loop  ;; label = @11
                          local.get 9
                          local.get 0
                          i32.const 20
                          i32.mul
                          i32.add
                          local.get 8
                          i32.store8
                          local.get 0
                          i32.const 1
                          i32.add
                          local.tee 0
                          local.get 10
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      i32.const 1
                      local.get 15
                      i32.const 1
                      i32.add
                      local.tee 0
                      local.get 0
                      i32.const 16
                      i32.eq
                      select
                      local.set 15
                      local.get 10
                      local.set 12
                      local.set 10
                      br 6 (;@3;)
                    end
                    local.get 12
                    i32.const 1
                    i32.sub
                    local.set 10
                    block  ;; label = @9
                      local.get 1
                      local.get 12
                      i32.ge_u
                      br_if 0 (;@9;)
                      local.get 17
                      i32.const 15
                      i32.add
                      local.set 9
                      local.get 15
                      i32.const 4
                      i32.shl
                      local.set 8
                      local.get 1
                      local.set 0
                      local.get 12
                      local.get 1
                      i32.sub
                      local.tee 14
                      i32.const 16
                      i32.ge_u
                      if  ;; label = @10
                        local.get 1
                        i32x4.splat
                        local.tee 3
                        v128.const i32x4 0x0000000c 0x0000000d 0x0000000e 0x0000000f
                        i32x4.add
                        local.set 4
                        local.get 3
                        v128.const i32x4 0x00000008 0x00000009 0x0000000a 0x0000000b
                        i32x4.add
                        local.set 5
                        local.get 3
                        v128.const i32x4 0x00000004 0x00000005 0x00000006 0x00000007
                        i32x4.add
                        local.set 6
                        local.get 3
                        v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
                        i32x4.add
                        local.set 7
                        local.get 1
                        local.get 14
                        i32.const -16
                        i32.and
                        local.tee 2
                        i32.add
                        local.set 0
                        i32.const 0
                        local.set 13
                        loop  ;; label = @11
                          local.get 9
                          local.get 7
                          v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                          i32x4.mul
                          local.tee 3
                          i32x4.extract_lane 0
                          i32.add
                          local.get 8
                          i32.store8
                          local.get 9
                          local.get 3
                          i32x4.extract_lane 1
                          i32.add
                          local.get 8
                          i32.store8
                          local.get 9
                          local.get 3
                          i32x4.extract_lane 2
                          i32.add
                          local.get 8
                          i32.store8
                          local.get 9
                          local.get 3
                          i32x4.extract_lane 3
                          i32.add
                          local.get 8
                          i32.store8
                          local.get 9
                          local.get 6
                          v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                          i32x4.mul
                          local.tee 3
                          i32x4.extract_lane 0
                          i32.add
                          local.get 8
                          i32.store8
                          local.get 9
                          local.get 3
                          i32x4.extract_lane 1
                          i32.add
                          local.get 8
                          i32.store8
                          local.get 9
                          local.get 3
                          i32x4.extract_lane 2
                          i32.add
                          local.get 8
                          i32.store8
                          local.get 9
                          local.get 3
                          i32x4.extract_lane 3
                          i32.add
                          local.get 8
                          i32.store8
                          local.get 9
                          local.get 5
                          v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                          i32x4.mul
                          local.tee 3
                          i32x4.extract_lane 0
                          i32.add
                          local.get 8
                          i32.store8
                          local.get 9
                          local.get 3
                          i32x4.extract_lane 1
                          i32.add
                          local.get 8
                          i32.store8
                          local.get 9
                          local.get 3
                          i32x4.extract_lane 2
                          i32.add
                          local.get 8
                          i32.store8
                          local.get 9
                          local.get 3
                          i32x4.extract_lane 3
                          i32.add
                          local.get 8
                          i32.store8
                          local.get 9
                          local.get 4
                          v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                          i32x4.mul
                          local.tee 3
                          i32x4.extract_lane 0
                          i32.add
                          local.get 8
                          i32.store8
                          local.get 9
                          local.get 3
                          i32x4.extract_lane 1
                          i32.add
                          local.get 8
                          i32.store8
                          local.get 9
                          local.get 3
                          i32x4.extract_lane 2
                          i32.add
                          local.get 8
                          i32.store8
                          local.get 9
                          local.get 3
                          i32x4.extract_lane 3
                          i32.add
                          local.get 8
                          i32.store8
                          local.get 7
                          v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                          i32x4.add
                          local.set 7
                          local.get 6
                          v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                          i32x4.add
                          local.set 6
                          local.get 5
                          v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                          i32x4.add
                          local.set 5
                          local.get 4
                          v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                          i32x4.add
                          local.set 4
                          local.get 13
                          i32.const 16
                          i32.add
                          local.tee 13
                          local.get 2
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        local.get 2
                        local.get 14
                        i32.eq
                        br_if 1 (;@9;)
                      end
                      loop  ;; label = @10
                        local.get 9
                        local.get 0
                        i32.const 20
                        i32.mul
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 0
                        i32.const 1
                        i32.add
                        local.tee 0
                        local.get 12
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    i32.const 1
                    local.get 15
                    i32.const 1
                    i32.add
                    local.tee 0
                    local.get 0
                    i32.const 16
                    i32.eq
                    select
                    local.set 15
                    br 5 (;@3;)
                  end
                  local.get 12
                  i32.const 1
                  i32.sub
                  local.set 10
                  block  ;; label = @8
                    local.get 1
                    local.get 12
                    i32.ge_u
                    br_if 0 (;@8;)
                    local.get 17
                    i32.const 15
                    i32.add
                    local.set 9
                    local.get 15
                    i32.const 4
                    i32.shl
                    i32.const 1
                    i32.or
                    local.set 8
                    local.get 1
                    local.set 0
                    local.get 12
                    local.get 1
                    i32.sub
                    local.tee 14
                    i32.const 16
                    i32.ge_u
                    if  ;; label = @9
                      local.get 1
                      i32x4.splat
                      local.tee 3
                      v128.const i32x4 0x0000000c 0x0000000d 0x0000000e 0x0000000f
                      i32x4.add
                      local.set 4
                      local.get 3
                      v128.const i32x4 0x00000008 0x00000009 0x0000000a 0x0000000b
                      i32x4.add
                      local.set 5
                      local.get 3
                      v128.const i32x4 0x00000004 0x00000005 0x00000006 0x00000007
                      i32x4.add
                      local.set 6
                      local.get 3
                      v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
                      i32x4.add
                      local.set 7
                      local.get 1
                      local.get 14
                      i32.const -16
                      i32.and
                      local.tee 2
                      i32.add
                      local.set 0
                      i32.const 0
                      local.set 13
                      loop  ;; label = @10
                        local.get 9
                        local.get 7
                        v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                        i32x4.mul
                        local.tee 3
                        i32x4.extract_lane 0
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 9
                        local.get 3
                        i32x4.extract_lane 1
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 9
                        local.get 3
                        i32x4.extract_lane 2
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 9
                        local.get 3
                        i32x4.extract_lane 3
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 9
                        local.get 6
                        v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                        i32x4.mul
                        local.tee 3
                        i32x4.extract_lane 0
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 9
                        local.get 3
                        i32x4.extract_lane 1
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 9
                        local.get 3
                        i32x4.extract_lane 2
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 9
                        local.get 3
                        i32x4.extract_lane 3
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 9
                        local.get 5
                        v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                        i32x4.mul
                        local.tee 3
                        i32x4.extract_lane 0
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 9
                        local.get 3
                        i32x4.extract_lane 1
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 9
                        local.get 3
                        i32x4.extract_lane 2
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 9
                        local.get 3
                        i32x4.extract_lane 3
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 9
                        local.get 4
                        v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                        i32x4.mul
                        local.tee 3
                        i32x4.extract_lane 0
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 9
                        local.get 3
                        i32x4.extract_lane 1
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 9
                        local.get 3
                        i32x4.extract_lane 2
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 9
                        local.get 3
                        i32x4.extract_lane 3
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 7
                        v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                        i32x4.add
                        local.set 7
                        local.get 6
                        v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                        i32x4.add
                        local.set 6
                        local.get 5
                        v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                        i32x4.add
                        local.set 5
                        local.get 4
                        v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                        i32x4.add
                        local.set 4
                        local.get 13
                        i32.const 16
                        i32.add
                        local.tee 13
                        local.get 2
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      local.get 2
                      local.get 14
                      i32.eq
                      br_if 1 (;@8;)
                    end
                    loop  ;; label = @9
                      local.get 9
                      local.get 0
                      i32.const 20
                      i32.mul
                      i32.add
                      local.get 8
                      i32.store8
                      local.get 0
                      i32.const 1
                      i32.add
                      local.tee 0
                      local.get 12
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 16
                  local.get 16
                  i32.load offset=176
                  i32.const 32
                  i32.or
                  i32.store offset=176
                  i32.const 1
                  local.get 15
                  i32.const 1
                  i32.add
                  local.tee 0
                  local.get 0
                  i32.const 16
                  i32.eq
                  select
                  local.set 15
                  br 4 (;@3;)
                end
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 11
                    i32.const 2
                    i32.sub
                    br_table 0 (;@8;) 1 (;@7;) 5 (;@3;)
                  end
                  local.get 12
                  i32.const 1
                  i32.sub
                  local.set 10
                  block  ;; label = @8
                    local.get 1
                    local.get 12
                    i32.ge_u
                    br_if 0 (;@8;)
                    local.get 17
                    i32.const 15
                    i32.add
                    local.set 11
                    local.get 15
                    i32.const 4
                    i32.shl
                    i32.const 1
                    i32.or
                    local.set 8
                    local.get 1
                    local.set 0
                    local.get 12
                    local.get 1
                    i32.sub
                    local.tee 14
                    i32.const 16
                    i32.ge_u
                    if  ;; label = @9
                      local.get 1
                      i32x4.splat
                      local.tee 3
                      v128.const i32x4 0x0000000c 0x0000000d 0x0000000e 0x0000000f
                      i32x4.add
                      local.set 4
                      local.get 3
                      v128.const i32x4 0x00000008 0x00000009 0x0000000a 0x0000000b
                      i32x4.add
                      local.set 5
                      local.get 3
                      v128.const i32x4 0x00000004 0x00000005 0x00000006 0x00000007
                      i32x4.add
                      local.set 6
                      local.get 3
                      v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
                      i32x4.add
                      local.set 7
                      local.get 1
                      local.get 14
                      i32.const -16
                      i32.and
                      local.tee 2
                      i32.add
                      local.set 0
                      i32.const 0
                      local.set 13
                      loop  ;; label = @10
                        local.get 11
                        local.get 7
                        v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                        i32x4.mul
                        local.tee 3
                        i32x4.extract_lane 0
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 11
                        local.get 3
                        i32x4.extract_lane 1
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 11
                        local.get 3
                        i32x4.extract_lane 2
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 11
                        local.get 3
                        i32x4.extract_lane 3
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 11
                        local.get 6
                        v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                        i32x4.mul
                        local.tee 3
                        i32x4.extract_lane 0
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 11
                        local.get 3
                        i32x4.extract_lane 1
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 11
                        local.get 3
                        i32x4.extract_lane 2
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 11
                        local.get 3
                        i32x4.extract_lane 3
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 11
                        local.get 5
                        v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                        i32x4.mul
                        local.tee 3
                        i32x4.extract_lane 0
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 11
                        local.get 3
                        i32x4.extract_lane 1
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 11
                        local.get 3
                        i32x4.extract_lane 2
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 11
                        local.get 3
                        i32x4.extract_lane 3
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 11
                        local.get 4
                        v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                        i32x4.mul
                        local.tee 3
                        i32x4.extract_lane 0
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 11
                        local.get 3
                        i32x4.extract_lane 1
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 11
                        local.get 3
                        i32x4.extract_lane 2
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 11
                        local.get 3
                        i32x4.extract_lane 3
                        i32.add
                        local.get 8
                        i32.store8
                        local.get 7
                        v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                        i32x4.add
                        local.set 7
                        local.get 6
                        v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                        i32x4.add
                        local.set 6
                        local.get 5
                        v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                        i32x4.add
                        local.set 5
                        local.get 4
                        v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                        i32x4.add
                        local.set 4
                        local.get 13
                        i32.const 16
                        i32.add
                        local.tee 13
                        local.get 2
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      local.get 2
                      local.get 14
                      i32.eq
                      br_if 1 (;@8;)
                    end
                    loop  ;; label = @9
                      local.get 11
                      local.get 0
                      i32.const 20
                      i32.mul
                      i32.add
                      local.get 8
                      i32.store8
                      local.get 0
                      i32.const 1
                      i32.add
                      local.tee 0
                      local.get 12
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 16
                  local.get 16
                  i32.load offset=176
                  i32.const 32
                  i32.or
                  i32.store offset=176
                  i32.const 1
                  local.get 15
                  i32.const 1
                  i32.add
                  local.tee 0
                  local.get 0
                  i32.const 16
                  i32.eq
                  select
                  local.set 15
                  i32.const 2
                  local.set 11
                  br 4 (;@3;)
                end
                local.get 12
                i32.const 1
                i32.sub
                local.set 10
                block  ;; label = @7
                  local.get 1
                  local.get 12
                  i32.ge_u
                  br_if 0 (;@7;)
                  local.get 17
                  i32.const 15
                  i32.add
                  local.set 11
                  local.get 15
                  i32.const 4
                  i32.shl
                  i32.const 2
                  i32.or
                  local.set 8
                  local.get 1
                  local.set 0
                  local.get 12
                  local.get 1
                  i32.sub
                  local.tee 14
                  i32.const 16
                  i32.ge_u
                  if  ;; label = @8
                    local.get 1
                    i32x4.splat
                    local.tee 3
                    v128.const i32x4 0x0000000c 0x0000000d 0x0000000e 0x0000000f
                    i32x4.add
                    local.set 4
                    local.get 3
                    v128.const i32x4 0x00000008 0x00000009 0x0000000a 0x0000000b
                    i32x4.add
                    local.set 5
                    local.get 3
                    v128.const i32x4 0x00000004 0x00000005 0x00000006 0x00000007
                    i32x4.add
                    local.set 6
                    local.get 3
                    v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
                    i32x4.add
                    local.set 7
                    local.get 1
                    local.get 14
                    i32.const -16
                    i32.and
                    local.tee 2
                    i32.add
                    local.set 0
                    i32.const 0
                    local.set 13
                    loop  ;; label = @9
                      local.get 11
                      local.get 7
                      v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                      i32x4.mul
                      local.tee 3
                      i32x4.extract_lane 0
                      i32.add
                      local.get 8
                      i32.store8
                      local.get 11
                      local.get 3
                      i32x4.extract_lane 1
                      i32.add
                      local.get 8
                      i32.store8
                      local.get 11
                      local.get 3
                      i32x4.extract_lane 2
                      i32.add
                      local.get 8
                      i32.store8
                      local.get 11
                      local.get 3
                      i32x4.extract_lane 3
                      i32.add
                      local.get 8
                      i32.store8
                      local.get 11
                      local.get 6
                      v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                      i32x4.mul
                      local.tee 3
                      i32x4.extract_lane 0
                      i32.add
                      local.get 8
                      i32.store8
                      local.get 11
                      local.get 3
                      i32x4.extract_lane 1
                      i32.add
                      local.get 8
                      i32.store8
                      local.get 11
                      local.get 3
                      i32x4.extract_lane 2
                      i32.add
                      local.get 8
                      i32.store8
                      local.get 11
                      local.get 3
                      i32x4.extract_lane 3
                      i32.add
                      local.get 8
                      i32.store8
                      local.get 11
                      local.get 5
                      v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                      i32x4.mul
                      local.tee 3
                      i32x4.extract_lane 0
                      i32.add
                      local.get 8
                      i32.store8
                      local.get 11
                      local.get 3
                      i32x4.extract_lane 1
                      i32.add
                      local.get 8
                      i32.store8
                      local.get 11
                      local.get 3
                      i32x4.extract_lane 2
                      i32.add
                      local.get 8
                      i32.store8
                      local.get 11
                      local.get 3
                      i32x4.extract_lane 3
                      i32.add
                      local.get 8
                      i32.store8
                      local.get 11
                      local.get 4
                      v128.const i32x4 0x00000014 0x00000014 0x00000014 0x00000014
                      i32x4.mul
                      local.tee 3
                      i32x4.extract_lane 0
                      i32.add
                      local.get 8
                      i32.store8
                      local.get 11
                      local.get 3
                      i32x4.extract_lane 1
                      i32.add
                      local.get 8
                      i32.store8
                      local.get 11
                      local.get 3
                      i32x4.extract_lane 2
                      i32.add
                      local.get 8
                      i32.store8
                      local.get 11
                      local.get 3
                      i32x4.extract_lane 3
                      i32.add
                      local.get 8
                      i32.store8
                      local.get 7
                      v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                      i32x4.add
                      local.set 7
                      local.get 6
                      v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                      i32x4.add
                      local.set 6
                      local.get 5
                      v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                      i32x4.add
                      local.set 5
                      local.get 4
                      v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
                      i32x4.add
                      local.set 4
                      local.get 13
                      i32.const 16
                      i32.add
                      local.tee 13
                      local.get 2
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 2
                    local.get 14
                    i32.eq
                    br_if 1 (;@7;)
                  end
                  loop  ;; label = @8
                    local.get 11
                    local.get 0
                    i32.const 20
                    i32.mul
                    i32.add
                    local.get 8
                    i32.store8
                    local.get 0
                    i32.const 1
                    i32.add
                    local.tee 0
                    local.get 12
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                i32.const 1
                local.get 15
                i32.const 1
                i32.add
                local.tee 0
                local.get 0
                i32.const 16
                i32.eq
                select
                local.set 15
                br 2 (;@4;)
              end
              local.get 10
              i32.const 1
              i32.add
              local.set 12
              i32.const 2
              local.set 11
              br 2 (;@3;)
            end
            local.get 10
            i32.const 1
            i32.add
            local.set 12
          end
          i32.const 3
          local.set 11
        end
        local.get 1
        i32.const 0
        local.get 18
        i32.const 769264
        i32.add
        i32.load8_u
        i32.const 6
        i32.ne
        select
        local.set 1
        local.get 19
        local.get 10
        i32.const 1
        i32.add
        local.tee 10
        i32.eq
        if  ;; label = @3
          i32.const 1
          local.set 0
          br 2 (;@1;)
        end
        i32.const 0
        local.set 0
        br 1 (;@1;)
      end
    end
    local.get 16
    i32.load offset=72
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.const 1
      i32.sub
      local.set 12
      i32.const 0
      local.set 0
      local.get 16
      i32.load offset=84
      i32.const 15
      i32.add
      local.tee 10
      i32.load8_u
      local.set 1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.get 12
          i32.eq
          if  ;; label = @4
            local.get 2
            local.set 0
            br 1 (;@3;)
          end
          local.get 1
          local.get 10
          local.get 0
          i32.const 1
          i32.add
          local.tee 0
          i32.const 20
          i32.mul
          i32.add
          i32.load8_u
          i32.eq
          br_if 1 (;@2;)
        end
      end
      local.get 2
      local.set 12
      i32.const 0
      local.set 10
      loop  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.tee 1
          i32.const -1
          i32.ne
          local.get 1
          local.get 10
          i32.sub
          i32.const 255
          i32.gt_u
          i32.and
          br_if 0 (;@3;)
          local.get 1
          local.get 12
          local.get 1
          local.get 12
          i32.lt_u
          select
          local.tee 0
          local.get 10
          i32.sub
          i32.const 2
          i32.lt_u
          br_if 0 (;@3;)
          local.get 16
          i32.const 3
          local.get 10
          local.get 0
          i32.const 1
          i32.const 0
          call $fn_308
          local.get 16
          i32.load offset=72
          local.set 12
        end
        local.get 12
        local.get 1
        i32.const 1
        i32.add
        local.tee 0
        local.get 0
        local.get 12
        i32.lt_u
        select
        local.tee 10
        i32.const 1
        i32.sub
        local.set 13
        local.get 16
        i32.load offset=84
        local.tee 0
        i32.const 15
        i32.add
        local.set 14
        local.get 0
        local.get 1
        i32.const 20
        i32.mul
        i32.add
        i32.load8_u offset=15
        local.set 19
        local.get 1
        local.set 0
        loop  ;; label = @3
          block  ;; label = @4
            local.get 0
            local.get 13
            i32.eq
            if  ;; label = @5
              local.get 10
              local.set 0
              br 1 (;@4;)
            end
            local.get 19
            local.get 14
            local.get 0
            i32.const 1
            i32.add
            local.tee 0
            i32.const 20
            i32.mul
            i32.add
            i32.load8_u
            i32.eq
            br_if 1 (;@3;)
          end
        end
        local.get 1
        local.tee 10
        local.get 2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    i32.const 0)
  ;; Function 8397
  ;; Initial table slot: 4490
  (func $fn_8397 (type 0) (param i32)
    local.get 0
    i32.const 24
    i32.add
    local.tee 0
    i32.const 4487
    call $fn_389
    local.get 0
    i32.const 4488
    call $fn_389
    local.get 0
    i32.const 1819239276
    i32.const 65
    i32.const 1
    call $fn_275
    local.get 0
    i32.const 1667460464
    i32.const 65
    i32.const 1
    call $fn_275
    local.get 0
    i32.const 1886545254
    i32.const 76
    i32.const 1
    call $fn_275
    local.get 0
    i32.const 1651275622
    i32.const 76
    i32.const 1
    call $fn_275
    local.get 0
    i32.const 1633842790
    i32.const 76
    i32.const 1
    call $fn_275
    local.get 0
    i32.const 1886614630
    i32.const 76
    i32.const 1
    call $fn_275
    local.get 0
    i32.const 1667654002
    i32.const 76
    i32.const 1
    call $fn_275
    local.get 0
    i32.const 4489
    call $fn_389
    local.get 0
    i32.const 1886545267
    i32.const 13
    i32.const 1
    call $fn_275
    local.get 0
    i32.const 1633842803
    i32.const 13
    i32.const 1
    call $fn_275
    local.get 0
    i32.const 1651275635
    i32.const 13
    i32.const 1
    call $fn_275
    local.get 0
    i32.const 1886614643
    i32.const 13
    i32.const 1
    call $fn_275)
  ;; Function 8398
  ;; Initial table slot: 4489
  (func $fn_8398 (type 5) (param i32 i32 i32) (result i32)
    local.get 2
    local.get 2
    i32.load8_u offset=168
    i32.const 247
    i32.and
    i32.store8 offset=168
    i32.const 0)
  ;; Function 8399
  ;; Initial table slot: 4486
  (func $fn_8399 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load16_u
    local.tee 0
    local.get 1
    i32.load16_u
    local.tee 1
    i32.gt_u
    local.get 0
    local.get 1
    i32.lt_u
    i32.sub)

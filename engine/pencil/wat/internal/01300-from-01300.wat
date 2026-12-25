  ;; Function 1300
  ;; Public source: SkParse::FindScalars(char const*, float*, int) | src/utils/SkParse.cpp | match: exact
  ;; Direct call path from pencil_path_make_from_svg
  ;; Direct callers in the API: pencil_path_make_from_svg
  (func $via_path_make_from_svg_1300 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 f64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 0
        local.tee 3
        i32.const 1
        i32.add
        local.set 0
        local.get 3
        i32.load8_s
        i32.const 1
        i32.sub
        i32.const 32
        i32.lt_u
        br_if 0 (;@2;)
        local.get 3
        local.get 4
        i32.const 12
        i32.add
        call $via_path_make_from_svg_2153
        local.set 5
        local.get 4
        i32.load offset=12
        local.tee 0
        local.get 3
        i32.eq
        if  ;; label = @3
          i32.const 0
          local.set 0
          br 2 (;@1;)
        end
        local.get 1
        if  ;; label = @3
          local.get 1
          local.get 5
          f32.demote_f64
          f32.store
        end
        local.get 2
        i32.const 1
        i32.sub
        local.tee 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.eqz
        br_if 1 (;@1;)
        loop  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load8_u
              local.tee 3
              i32.extend8_s
              i32.const 1
              i32.sub
              i32.const 32
              i32.lt_u
              br_if 0 (;@5;)
              local.get 3
              i32.const 44
              i32.sub
              br_table 0 (;@5;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 0 (;@5;) 1 (;@4;)
            end
            local.get 0
            i32.const 1
            i32.add
            local.set 0
            br 1 (;@3;)
          end
        end
        local.get 1
        i32.const 4
        i32.add
        i32.const 0
        local.get 1
        select
        local.set 1
        br 0 (;@2;)
      end
      unreachable
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 1301
  ;; Public source: void std::__2::__hash_table<int, std::__2::hash<int>, std::__2::equal_to<int>, std::__2::allocator<int>>::__do_rehash<true>(unsigned long) | modules/skparagraph/src/ParagraphImpl.cpp (shared by several files) | match: likely
  ;; Direct call path from pencil_typeface_provider_register_font
  (func $via_typeface_provider_register_font_1301 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          if  ;; label = @4
            local.get 1
            i32.const 1073741824
            i32.ge_u
            br_if 1 (;@3;)
            local.get 1
            i32.const 2
            i32.shl
            local.tee 2
            call $allocate_or_abort_207
            local.set 5
            local.get 0
            i32.load
            local.set 3
            local.get 0
            local.get 5
            i32.store
            local.get 3
            if  ;; label = @5
              local.get 0
              i32.load offset=4
              drop
              local.get 3
              call $free
              local.get 0
              i32.load
              local.set 5
            end
            local.get 0
            local.get 1
            i32.store offset=4
            local.get 2
            if  ;; label = @5
              local.get 5
              i32.const 0
              local.get 2
              memory.fill
            end
            local.get 0
            i32.load offset=8
            local.tee 2
            i32.eqz
            br_if 3 (;@1;)
            local.get 0
            i32.const 8
            i32.add
            local.set 0
            local.get 2
            i32.load offset=4
            local.set 4
            local.get 1
            local.get 1
            i32.const 1
            i32.sub
            local.tee 3
            i32.and
            i32.eqz
            br_if 2 (;@2;)
            local.get 1
            local.get 4
            i32.le_u
            if  ;; label = @5
              local.get 4
              local.get 1
              i32.rem_u
              local.set 4
            end
            local.get 5
            local.get 4
            i32.const 2
            i32.shl
            i32.add
            local.get 0
            i32.store
            loop  ;; label = @5
              local.get 2
              i32.load
              local.tee 3
              i32.eqz
              br_if 4 (;@1;)
              local.get 1
              local.get 3
              i32.load offset=4
              local.tee 0
              i32.le_u
              if  ;; label = @6
                local.get 0
                local.get 1
                i32.rem_u
                local.set 0
              end
              local.get 0
              local.get 4
              i32.eq
              if  ;; label = @6
                local.get 3
                local.set 2
                br 1 (;@5;)
              end
              local.get 5
              local.get 0
              i32.const 2
              i32.shl
              i32.add
              local.tee 6
              i32.load
              if  ;; label = @6
                local.get 2
                local.get 3
                i32.load
                i32.store
                local.get 3
                local.get 6
                i32.load
                i32.load
                i32.store
                local.get 6
                i32.load
                local.get 3
                i32.store
              else
                local.get 6
                local.get 2
                i32.store
                local.get 3
                local.set 2
                local.get 0
                local.set 4
              end
              br 0 (;@5;)
            end
            unreachable
          end
          local.get 0
          i32.load
          local.set 1
          local.get 0
          i32.const 0
          i32.store
          local.get 1
          if  ;; label = @4
            local.get 0
            i32.load offset=4
            drop
            local.get 1
            call $free
          end
          local.get 0
          i32.const 0
          i32.store offset=4
          br 2 (;@1;)
        end
        call $fn_237
        unreachable
      end
      local.get 5
      local.get 3
      local.get 4
      i32.and
      local.tee 4
      i32.const 2
      i32.shl
      i32.add
      local.get 0
      i32.store
      local.get 2
      i32.load
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 1
      i32.sub
      local.set 6
      loop  ;; label = @2
        block  ;; label = @3
          local.get 4
          local.get 0
          i32.load offset=4
          local.get 6
          i32.and
          local.tee 1
          i32.eq
          if  ;; label = @4
            local.get 0
            local.set 2
            br 1 (;@3;)
          end
          local.get 5
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          local.tee 3
          i32.load
          if  ;; label = @4
            local.get 2
            local.get 0
            i32.load
            i32.store
            local.get 0
            local.get 3
            i32.load
            i32.load
            i32.store
            local.get 3
            i32.load
            local.get 0
            i32.store
            br 1 (;@3;)
          end
          local.get 3
          local.get 2
          i32.store
          local.get 0
          local.set 2
          local.get 1
          local.set 4
        end
        local.get 2
        i32.load
        local.tee 0
        br_if 0 (;@2;)
      end
    end)
  ;; Function 1302
  ;; Public source: SkChopQuadAt(SkPoint const*, SkPoint*, float) | src/core/SkGeometry.cpp | match: exact
  (func $fn_1302 (type 34) (param i32 i32 f32)
    (local f32 f32 f32 f32 i32 i32 i32)
    local.get 0
    f32.load offset=8 align=1
    local.set 3
    local.get 0
    f32.load offset=12 align=1
    local.set 4
    local.get 0
    i32.load align=1
    local.set 7
    local.get 0
    i32.load offset=4 align=1
    local.set 8
    local.get 1
    local.get 0
    i32.load offset=16 align=1
    local.tee 9
    i64.extend_i32_u
    local.get 0
    i32.load offset=20 align=1
    local.tee 0
    i64.extend_i32_u
    i64.const 32
    i64.shl
    i64.or
    i64.store offset=32 align=4
    local.get 1
    local.get 7
    i64.extend_i32_u
    local.get 8
    i64.extend_i32_u
    i64.const 32
    i64.shl
    i64.or
    i64.store align=4
    local.get 1
    local.get 3
    local.get 2
    local.get 9
    f32.reinterpret_i32
    local.get 3
    f32.sub
    f32.mul
    f32.add
    local.tee 5
    i32.reinterpret_f32
    i64.extend_i32_u
    local.get 4
    local.get 2
    local.get 0
    f32.reinterpret_i32
    local.get 4
    f32.sub
    f32.mul
    f32.add
    local.tee 6
    i32.reinterpret_f32
    i64.extend_i32_u
    i64.const 32
    i64.shl
    i64.or
    i64.store offset=24 align=4
    local.get 1
    local.get 2
    local.get 4
    local.get 8
    f32.reinterpret_i32
    local.tee 4
    f32.sub
    f32.mul
    local.get 4
    f32.add
    local.tee 4
    f32x4.splat
    local.get 4
    local.get 2
    local.get 6
    local.get 4
    f32.sub
    f32.mul
    f32.add
    f32x4.replace_lane 2
    i32.const 32
    i64x2.shl
    local.get 2
    local.get 3
    local.get 7
    f32.reinterpret_i32
    local.tee 3
    f32.sub
    f32.mul
    local.get 3
    f32.add
    local.tee 3
    f32x4.splat
    local.get 3
    local.get 2
    local.get 5
    local.get 3
    f32.sub
    f32.mul
    f32.add
    f32x4.replace_lane 1
    i64x2.extend_low_i32x4_u
    v128.or
    v128.store offset=8 align=4)
  ;; Function 1303
  ;; Public source: skia::textlayout::Run::placeholderStyle() const | modules/skparagraph/src/Run.cpp | match: exact
  (func $fn_1303 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=40
    local.tee 1
    i32.const -1
    i32.eq
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    i32.load
    local.tee 0
    i32.load offset=484
    local.get 1
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.load offset=480
      local.get 1
      i32.const 320
      i32.mul
      i32.add
      i32.const 8
      i32.add
      return
    end
    unreachable)
  ;; Function 1304
  ;; Public source: VP8LColorCacheClear | third_party/externals/libwebp/src/utils/color_cache_utils.c | match: exact
  (func $fn_1304 (type 0) (param i32)
    local.get 0
    if  ;; label = @1
      local.get 0
      i32.load
      call $free
      local.get 0
      i32.const 0
      i32.store
    end)
  ;; Function 1305
  ;; Public source: VP8BitWriterWipeOut | third_party/externals/libwebp/src/utils/bit_writer_utils.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  ;; Direct callers in the API: pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_1305 (type 0) (param i32)
    local.get 0
    if  ;; label = @1
      local.get 0
      i32.load offset=16
      call $free
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=16 align=4
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
    end)
  ;; Function 1306
  ;; Public source: Flush | third_party/externals/libwebp/src/utils/bit_writer_utils.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_1306 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i64)
    local.get 0
    local.get 0
    i32.load offset=12
    local.tee 1
    i32.const 8
    i32.sub
    i32.store offset=12
    local.get 0
    local.get 0
    i32.load offset=4
    local.tee 4
    local.get 4
    local.get 1
    i32.const 8
    i32.add
    local.tee 1
    i32.shr_s
    local.tee 4
    local.get 1
    i32.shl
    i32.sub
    i32.store offset=4
    local.get 4
    i32.const 255
    i32.and
    i32.const 255
    i32.ne
    if  ;; label = @1
      local.get 0
      i32.load offset=8
      i32.const 1
      i32.add
      i64.extend_i32_u
      local.get 0
      i32.load offset=20
      local.tee 1
      i64.extend_i32_u
      i64.add
      local.tee 6
      i64.const 4294967296
      i64.ge_u
      if  ;; label = @2
        local.get 0
        i32.const 1
        i32.store offset=28
        return
      end
      local.get 0
      i32.load offset=24
      local.tee 3
      local.get 6
      i32.wrap_i64
      local.tee 2
      i32.lt_u
      if  ;; label = @2
        i64.const 1
        i32.const 1024
        local.get 3
        i32.const 1
        i32.shl
        local.tee 3
        local.get 2
        local.get 2
        local.get 3
        i32.lt_u
        select
        local.tee 2
        local.get 2
        i32.const 1024
        i32.le_u
        select
        local.tee 5
        call $via_image_encode_to_bytes_282
        local.tee 2
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 1
          i32.store offset=28
          return
        end
        block  ;; label = @3
          local.get 0
          i32.load offset=20
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 0
          i32.load offset=16
          local.get 3
          memory.copy
        end
        local.get 0
        i32.load offset=16
        call $free
        local.get 0
        local.get 5
        i32.store offset=24
        local.get 0
        local.get 2
        i32.store offset=16
      end
      block  ;; label = @2
        local.get 4
        i32.const 256
        i32.and
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=16
        local.get 1
        i32.add
        i32.const 1
        i32.sub
        local.tee 3
        local.get 3
        i32.load8_u
        i32.const 1
        i32.add
        i32.store8
      end
      local.get 0
      i32.load offset=8
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        i32.const 0
        i32.const -1
        local.get 2
        select
        local.set 2
        loop  ;; label = @3
          local.get 0
          i32.load offset=16
          local.get 1
          i32.add
          local.get 2
          i32.store8
          local.get 0
          local.get 0
          i32.load offset=8
          local.tee 3
          i32.const 1
          i32.sub
          i32.store offset=8
          local.get 1
          i32.const 1
          i32.add
          local.set 1
          local.get 3
          i32.const 1
          i32.gt_s
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load offset=16
      local.get 1
      i32.add
      local.get 4
      i32.store8
      local.get 0
      local.get 1
      i32.const 1
      i32.add
      i32.store offset=20
      return
    end
    local.get 0
    local.get 0
    i32.load offset=8
    i32.const 1
    i32.add
    i32.store offset=8)
  ;; Function 1307
  ;; Public source: emit_eobrun | third_party/externals/libjpeg-turbo/src/jcphuff.c | match: exact
  (func $fn_1307 (type 0) (param i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=68
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.clz
      local.tee 4
      i32.const 31
      i32.xor
      local.tee 3
      i32.const 15
      i32.ge_u
      if  ;; label = @2
        local.get 0
        i32.load offset=44
        local.tee 1
        i32.load
        local.tee 2
        i32.const 40
        i32.store offset=20
        local.get 1
        local.get 2
        i32.load
        call_indirect (type 0)
      end
      local.get 3
      i32.const 4
      i32.shl
      local.set 1
      local.get 0
      i32.load offset=64
      local.set 2
      block  ;; label = @2
        local.get 0
        i32.load offset=24
        if  ;; label = @3
          local.get 0
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          i32.load offset=104
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          local.tee 1
          local.get 1
          i32.load
          i32.const 1
          i32.add
          i32.store
          br 1 (;@2;)
        end
        local.get 0
        local.get 0
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.load offset=88
        local.tee 2
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.get 1
        local.get 2
        i32.add
        i32.load8_s offset=1024
        call $fn_775
      end
      local.get 4
      i32.const 31
      i32.ne
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load offset=68
        local.get 3
        call $fn_775
      end
      local.get 0
      i32.const 0
      i32.store offset=68
      block  ;; label = @2
        local.get 0
        i32.load offset=72
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=24
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=76
        local.set 1
        loop  ;; label = @3
          local.get 0
          local.get 1
          i32.load8_s
          i32.const 1
          call $fn_775
          local.get 1
          i32.const 1
          i32.add
          local.set 1
          local.get 3
          i32.const 1
          i32.sub
          local.tee 3
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.const 0
      i32.store offset=72
    end)
  ;; Function 1308
  ;; Initial table slot: 4978, 4982, 4983, 5618, 5619, 5621, 5624, 5627
  (func $fn_1308 (type 9) (param i32 i32 i32 i32 i32)
    local.get 0
    i32.load
    local.tee 1
    i32.const 27
    i32.store offset=20
    local.get 0
    local.get 1
    i32.load
    call_indirect (type 0))
  ;; Function 1309
  ;; Public source: add_huff_table | third_party/externals/libjpeg-turbo/src/jcparam.c (shared by several files) | match: exact
  (func $fn_1309 (type 6) (param i32 i32 i32 i32)
    (local i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load
        local.tee 4
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.const 280
          local.get 0
          i32.load offset=4
          i32.load
          call_indirect (type 5)
          local.tee 4
          i32.const 0
          i32.store offset=276
          local.get 1
          local.get 4
          i32.store
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=16
        br_if 1 (;@1;)
      end
      local.get 4
      local.get 2
      v128.load align=1
      v128.store align=1
      local.get 4
      local.get 2
      i32.load8_u offset=16
      i32.store8 offset=16
      local.get 2
      i32.load8_u offset=16
      local.get 2
      i32.load8_u offset=15
      local.get 2
      i32.load8_u offset=14
      local.get 2
      i32.load8_u offset=13
      local.get 2
      i32.load8_u offset=12
      local.get 2
      i32.load8_u offset=11
      local.get 2
      i32.load8_u offset=10
      local.get 2
      i32.load8_u offset=9
      local.get 2
      i32.load8_u offset=8
      local.get 2
      i32.load8_u offset=7
      local.get 2
      i32.load8_u offset=6
      local.get 2
      i32.load8_u offset=5
      local.get 2
      i32.load8_u offset=4
      local.get 2
      i32.load8_u offset=3
      local.get 2
      i32.load8_u offset=1
      local.get 2
      i32.load8_u offset=2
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
      local.tee 2
      i32.const 257
      i32.sub
      i32.const -257
      i32.le_u
      if  ;; label = @2
        local.get 0
        i32.load
        local.tee 4
        i32.const 8
        i32.store offset=20
        local.get 0
        local.get 4
        i32.load
        call_indirect (type 0)
      end
      local.get 2
      if  ;; label = @2
        local.get 1
        i32.load
        i32.const 17
        i32.add
        local.get 3
        local.get 2
        memory.copy
      end
      i32.const 256
      local.get 2
      i32.sub
      local.tee 0
      if  ;; label = @2
        local.get 1
        i32.load
        local.get 2
        i32.add
        i32.const 17
        i32.add
        i32.const 0
        local.get 0
        memory.fill
      end
      local.get 1
      i32.load
      i32.const 0
      i32.store offset=276
    end)
  ;; Function 1310
  ;; Public source: hb_buffer_destroy | third_party/externals/harfbuzz/src/hb-buffer.cc | match: likely
  (func $fn_1310 (type 0) (param i32)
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
      i32.load offset=12
      call $fn_1945
      local.get 0
      i32.load offset=84
      call $free
      local.get 0
      i32.load offset=92
      call $free
      local.get 0
      i32.load offset=196
      local.tee 1
      if  ;; label = @2
        local.get 0
        i32.load offset=192
        local.get 1
        call_indirect (type 0)
      end
      local.get 0
      call $free
    end)
  ;; Function 1311
  ;; Public source: hb_buffer_t::merge_out_clusters_impl(unsigned int, unsigned int) | third_party/externals/harfbuzz/src/hb-buffer.cc | match: exact
  (func $fn_1311 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    local.get 0
    i32.load offset=184
    local.get 1
    local.get 2
    i32.sub
    i32.add
    local.tee 3
    i32.store offset=184
    local.get 3
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store8 offset=64
    end
    local.get 0
    i32.load offset=88
    local.tee 7
    local.get 1
    i32.const 20
    i32.mul
    i32.add
    i32.load offset=8
    local.set 4
    local.get 2
    local.get 1
    i32.const 1
    i32.add
    local.tee 6
    i32.gt_u
    if  ;; label = @1
      block  ;; label = @2
        local.get 2
        local.get 1
        i32.const -1
        i32.xor
        i32.add
        local.tee 3
        i32.const 5
        i32.lt_u
        if  ;; label = @3
          local.get 6
          local.set 5
          br 1 (;@2;)
        end
        local.get 6
        local.get 3
        local.get 3
        i32.const 3
        i32.and
        local.tee 3
        i32.const 4
        local.get 3
        select
        i32.sub
        local.tee 8
        i32.add
        local.set 5
        local.get 4
        i32x4.splat
        local.set 10
        i32.const 0
        local.set 3
        loop  ;; label = @3
          local.get 10
          local.get 7
          local.get 3
          local.get 6
          i32.add
          i32.const 20
          i32.mul
          i32.add
          local.tee 4
          i32.const 68
          i32.add
          local.get 4
          i32.const 48
          i32.add
          local.get 4
          i32.const 28
          i32.add
          local.get 4
          v128.load32_zero offset=8
          v128.load32_lane 1
          v128.load32_lane 2
          v128.load32_lane 3
          i32x4.min_u
          local.set 10
          local.get 3
          i32.const 4
          i32.add
          local.tee 3
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 10
        local.get 10
        local.get 10
        i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
        i32x4.min_u
        local.tee 10
        local.get 10
        local.get 10
        i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
        i32x4.min_u
        i32x4.extract_lane 0
        local.set 4
      end
      loop  ;; label = @2
        local.get 4
        local.get 7
        local.get 5
        i32.const 20
        i32.mul
        i32.add
        i32.load offset=8
        local.tee 3
        local.get 3
        local.get 4
        i32.gt_u
        select
        local.set 4
        local.get 5
        i32.const 1
        i32.add
        local.tee 5
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 7
    i32.const 12
    i32.sub
    local.set 5
    i32.const 0
    local.set 3
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 5
        local.get 1
        i32.const 20
        i32.mul
        local.tee 6
        i32.add
        i32.load
        local.get 6
        local.get 7
        i32.add
        i32.load offset=8
        i32.ne
        if  ;; label = @3
          local.get 1
          local.set 3
          br 2 (;@1;)
        end
        local.get 1
        i32.const 1
        i32.sub
        local.tee 1
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          local.get 0
          i32.load offset=76
          local.tee 1
          i32.ge_u
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 5
            local.get 2
            i32.const 20
            i32.mul
            local.tee 6
            i32.add
            i32.load
            local.get 6
            local.get 7
            i32.add
            i32.load offset=8
            i32.ne
            br_if 1 (;@3;)
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            local.get 1
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 1
          local.set 2
          br 1 (;@2;)
        end
        local.get 1
        local.get 2
        i32.ne
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=68
      local.tee 5
      local.get 0
      i32.load offset=72
      local.tee 6
      i32.ge_u
      br_if 0 (;@1;)
      local.get 7
      local.get 1
      i32.const 20
      i32.mul
      i32.add
      i32.const 12
      i32.sub
      local.set 1
      local.get 0
      i32.load offset=84
      local.set 8
      loop  ;; label = @2
        local.get 8
        local.get 5
        i32.const 20
        i32.mul
        i32.add
        local.tee 0
        i32.load offset=8
        local.tee 9
        local.get 1
        i32.load
        i32.ne
        br_if 1 (;@1;)
        local.get 4
        local.get 9
        i32.ne
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load offset=4
          i32.const -8
          i32.and
          i32.store offset=4
        end
        local.get 0
        local.get 4
        i32.store offset=8
        local.get 5
        i32.const 1
        i32.add
        local.tee 5
        local.get 6
        i32.ne
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 2
      local.get 3
      i32.le_u
      br_if 0 (;@1;)
      local.get 3
      i32.const 1
      i32.add
      local.get 2
      local.get 3
      i32.sub
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 4
        local.get 7
        local.get 3
        i32.const 20
        i32.mul
        i32.add
        local.tee 0
        i32.load offset=8
        i32.ne
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load offset=4
          i32.const -8
          i32.and
          i32.store offset=4
        end
        local.get 0
        local.get 4
        i32.store offset=8
        local.get 3
        i32.const 1
        i32.add
        local.set 3
      end
      local.get 2
      i32.eq
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 4
        local.get 7
        local.get 3
        i32.const 20
        i32.mul
        i32.add
        local.tee 0
        i32.load offset=8
        i32.ne
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load offset=4
          i32.const -8
          i32.and
          i32.store offset=4
        end
        local.get 0
        local.get 4
        i32.store offset=8
        local.get 4
        local.get 0
        i32.load offset=28
        i32.ne
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load offset=24
          i32.const -8
          i32.and
          i32.store offset=24
        end
        local.get 0
        local.get 4
        i32.store offset=28
        local.get 3
        i32.const 2
        i32.add
        local.tee 3
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 1312
  ;; Public source: hb_bit_set_invertible_t::del(unsigned int) | third_party/externals/harfbuzz/src/hb-face.cc (shared by several files) | match: close
  (func $fn_1312 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load8_u offset=36
    i32.const 1
    i32.eq
    if  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.const -1
        i32.eq
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const -1
        i32.store offset=4
        local.get 0
        local.get 1
        call $fn_243
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.const 3
        i32.shr_u
        i32.const 56
        i32.and
        i32.add
        local.tee 2
        local.get 2
        i64.load offset=8
        i64.const 1
        local.get 1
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
      return
    end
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
        local.set 3
        loop  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 5
              local.get 3
              local.get 6
              i32.add
              i32.const 1
              i32.shr_u
              local.tee 2
              i32.const 3
              i32.shl
              i32.add
              i32.load
              local.tee 7
              local.get 4
              i32.gt_s
              if  ;; label = @6
                local.get 2
                i32.const 1
                i32.sub
                local.set 3
                br 1 (;@5;)
              end
              local.get 4
              local.get 7
              i32.eq
              br_if 1 (;@4;)
              local.get 2
              i32.const 1
              i32.add
              local.set 6
            end
            local.get 3
            local.get 6
            i32.ge_s
            br_if 1 (;@3;)
            br 3 (;@1;)
          end
        end
        local.get 0
        local.get 2
        i32.atomic.store offset=8
        local.get 0
        i32.load offset=32
        local.get 5
        local.get 2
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
  ;; Function 1313
  (func $fn_1313 (type 6) (param i32 i32 i32 i32)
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
    end)
  ;; Function 1314
  (func $fn_1314 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.load offset=4
      local.tee 3
      i32.eqz
      if  ;; label = @2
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
        local.get 0
        i32.const 12
        i32.add
        i32.const 810044
        call $fn_749
        local.get 0
        i32.load8_u offset=12
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
        local.get 0
        i32.const 810080
        i32.load8_u
        i32.store8 offset=48
        return
      end
      local.get 1
      i32.load offset=8
      local.set 2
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
      local.get 2
      local.get 3
      i32.const 52
      i32.mul
      i32.add
      local.tee 4
      i32.const 40
      i32.sub
      local.tee 5
      i32.load8_u
      i32.const 1
      i32.and
      if (result i32)  ;; label = @2
        local.get 0
        local.get 4
        i32.const 4
        i32.sub
        local.tee 2
        i32.load8_u
        i32.store8 offset=48
        local.get 2
        i32.const 0
        i32.store8
        local.get 0
        i32.const 12
        i32.add
        local.get 5
        call $fn_2372
        local.get 1
        i32.load offset=8
        local.set 2
        local.get 1
        i32.load offset=4
      else
        local.get 3
      end
      i32.const 52
      i32.mul
      local.get 2
      i32.add
      local.tee 0
      i32.const 52
      i32.sub
      call $fn_267
      local.get 0
      i32.const 16
      i32.sub
      local.tee 2
      i32.load
      i32.const 1
      i32.sub
      i32.const -3
      i32.le_u
      if  ;; label = @2
        local.get 0
        i32.const 12
        i32.sub
        i32.const 0
        i32.store
        local.get 0
        i32.const 8
        i32.sub
        i32.load
        call $free
      end
      local.get 0
      i32.const 12
      i32.sub
      i32.const 0
      i32.store
      local.get 2
      i32.const 0
      i32.store
      local.get 0
      i32.const 8
      i32.sub
      i32.const 0
      i32.store
      local.get 0
      i32.const 28
      i32.sub
      local.tee 2
      i32.load
      i32.const 1
      i32.sub
      i32.const -3
      i32.le_u
      if  ;; label = @2
        local.get 0
        i32.const 24
        i32.sub
        i32.const 0
        i32.store
        local.get 0
        i32.const 20
        i32.sub
        i32.load
        call $free
      end
      local.get 0
      i32.const 24
      i32.sub
      i32.const 0
      i32.store
      local.get 2
      i32.const 0
      i32.store
      local.get 0
      i32.const 20
      i32.sub
      i32.const 0
      i32.store
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      i32.store offset=4
    end)
  ;; Function 1315
  ;; Public source: OT::GDEF::mark_set_covers(unsigned int, unsigned int) const | third_party/externals/harfbuzz/src/hb-ot-layout.cc (shared by several files) | match: close
  (func $fn_1315 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    block (result i32)  ;; label = @1
      i32.const 810032
      local.get 0
      i32.load16_u align=1
      i32.const 256
      i32.ne
      br_if 0 (;@1;)
      drop
      i32.const 810032
      local.get 0
      i32.load align=1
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
      i32.const 65538
      i32.lt_u
      br_if 0 (;@1;)
      drop
      i32.const 810032
      local.get 0
      i32.load16_u offset=12 align=1
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      drop
      local.get 0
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
    end
    local.set 0
    i32.const 0
    local.set 3
    local.get 0
    i32.load16_u align=1
    i32.const 256
    i32.eq
    if (result i32)  ;; label = @1
      local.get 0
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
      local.get 1
      i32.le_u
      if (result i32)  ;; label = @2
        i32.const 810032
      else
        local.get 0
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        i32.const 4
        i32.add
      end
      i32.load align=1
      local.tee 1
      if (result i32)  ;; label = @2
        local.get 0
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
      local.get 2
      call $fn_301
      i32.const -1
      i32.ne
    else
      i32.const 0
    end)
  ;; Function 1316
  ;; Public source: OT::ItemVariationStore::sanitize(hb_sanitize_context_t*) const | third_party/externals/harfbuzz/src/OT/Var/VARC/VARC.cc (shared by several files) | match: close
  (func $fn_1316 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    block  ;; label = @1
      local.get 1
      i32.load offset=12
      local.tee 5
      local.get 0
      local.get 1
      i32.load offset=4
      local.tee 6
      i32.sub
      i32.lt_u
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=8
      local.tee 3
      local.get 0
      i32.sub
      i32.const 8
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load16_u align=1
      i32.const 256
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const 2
      i32.add
      local.tee 2
      local.get 6
      i32.sub
      local.get 5
      i32.gt_u
      br_if 0 (;@1;)
      local.get 3
      local.get 2
      i32.sub
      i32.const 4
      i32.lt_u
      br_if 0 (;@1;)
      local.get 2
      i32.load align=1
      local.tee 2
      if  ;; label = @2
        local.get 0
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
        i32.add
        local.tee 4
        local.get 6
        i32.sub
        local.get 5
        i32.gt_u
        br_if 1 (;@1;)
        local.get 3
        local.get 4
        i32.sub
        i32.const 4
        i32.lt_u
        br_if 1 (;@1;)
        local.get 4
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
        local.get 4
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
        i32.mul
        i64.extend_i32_u
        i64.const 6
        i64.mul
        local.tee 14
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        br_if 1 (;@1;)
        local.get 4
        i32.const 4
        i32.add
        local.tee 4
        local.get 6
        i32.sub
        local.get 5
        i32.gt_u
        br_if 1 (;@1;)
        local.get 14
        i32.wrap_i64
        local.tee 2
        local.get 3
        local.get 4
        i32.sub
        i32.gt_u
        br_if 1 (;@1;)
        local.get 1
        local.get 1
        i32.load offset=16
        local.get 2
        i32.sub
        local.tee 2
        i32.store offset=16
        local.get 2
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
      end
      local.get 0
      i32.const 6
      i32.add
      local.tee 2
      local.get 6
      i32.sub
      local.get 5
      i32.gt_u
      br_if 0 (;@1;)
      local.get 3
      local.get 2
      i32.sub
      i32.const 2
      i32.lt_u
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=12
      local.get 0
      i32.const 8
      i32.add
      local.tee 8
      local.get 1
      i32.load offset=4
      i32.sub
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load16_u offset=6 align=1
      local.tee 3
      i32.const 8
      i32.shl
      local.get 3
      i32.const 8
      i32.shr_u
      i32.or
      i32.const 65535
      i32.and
      i32.const 2
      i32.shl
      local.tee 3
      local.get 1
      i32.load offset=8
      local.get 8
      i32.sub
      i32.gt_u
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load offset=16
      local.get 3
      i32.sub
      local.tee 3
      i32.store offset=16
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 1
      local.set 12
      local.get 2
      i32.load16_u align=1
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1
      local.get 3
      i32.const 8
      i32.shl
      local.get 3
      i32.const 8
      i32.shr_u
      i32.or
      i32.const 65535
      i32.and
      local.tee 3
      local.get 3
      i32.const 1
      i32.le_u
      select
      local.set 13
      i32.const 0
      local.set 3
      loop  ;; label = @2
        local.get 1
        i32.load offset=12
        local.get 8
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.tee 2
        local.get 1
        i32.load offset=4
        i32.sub
        i32.lt_u
        if  ;; label = @3
          i32.const 0
          return
        end
        local.get 1
        i32.load offset=8
        local.get 2
        i32.sub
        i32.const 4
        i32.lt_u
        if  ;; label = @3
          i32.const 0
          return
        end
        block  ;; label = @3
          local.get 2
          i32.load align=1
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          i32.const 0
          local.set 9
          block  ;; label = @4
            local.get 1
            i32.load offset=12
            local.tee 10
            local.get 0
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
            i32.add
            local.tee 7
            local.get 1
            i32.load offset=4
            local.tee 5
            local.tee 4
            i32.sub
            i32.lt_u
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=8
            local.tee 6
            local.tee 2
            local.get 7
            i32.sub
            i32.const 6
            i32.lt_u
            br_if 0 (;@4;)
            local.get 10
            local.get 7
            i32.const 4
            i32.add
            local.tee 11
            local.get 4
            i32.sub
            i32.lt_u
            br_if 0 (;@4;)
            local.get 2
            local.get 11
            i32.sub
            i32.const 2
            i32.lt_u
            br_if 0 (;@4;)
            local.get 7
            i32.const 6
            i32.add
            local.tee 4
            local.get 5
            i32.sub
            local.get 10
            i32.gt_u
            br_if 0 (;@4;)
            local.get 7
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
            i32.const 1
            i32.shl
            local.tee 2
            local.get 6
            local.get 4
            i32.sub
            i32.gt_u
            br_if 0 (;@4;)
            local.get 1
            local.get 1
            i32.load offset=16
            local.get 2
            i32.sub
            local.tee 2
            i32.store offset=16
            local.get 2
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 7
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
            local.tee 5
            local.get 7
            i32.load16_u offset=2 align=1
            local.tee 6
            i32.const 65407
            i32.and
            i32.const 8
            i32.shl
            local.get 6
            i32.const 8
            i32.shr_u
            i32.or
            local.tee 4
            i32.const 32767
            i32.and
            i32.lt_u
            br_if 0 (;@4;)
            local.get 7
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
            i64.extend_i32_u
            local.get 4
            i32.const 65535
            i32.and
            local.get 5
            i32.add
            local.get 6
            i32.const 7
            i32.shr_u
            i32.const 1
            i32.and
            i32.shl
            i64.extend_i32_u
            i64.mul
            local.tee 14
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=12
            local.get 11
            local.get 5
            i32.const 1
            i32.shl
            i32.add
            i32.const 2
            i32.add
            local.tee 4
            local.get 1
            i32.load offset=4
            i32.sub
            i32.lt_u
            br_if 0 (;@4;)
            local.get 14
            i32.wrap_i64
            local.tee 2
            local.get 1
            i32.load offset=8
            local.get 4
            i32.sub
            i32.gt_u
            br_if 0 (;@4;)
            local.get 1
            local.get 1
            i32.load offset=16
            local.get 2
            i32.sub
            local.tee 2
            i32.store offset=16
            local.get 2
            i32.const 0
            i32.gt_s
            local.set 9
          end
          local.get 9
          br_if 0 (;@3;)
          i32.const 0
          return
        end
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 13
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 12)
  ;; Function 1317
  ;; Public source: OT::ClassDef::sanitize(hb_sanitize_context_t*) const | third_party/externals/harfbuzz/src/hb-aat-layout.cc (shared by several files) | match: exact
  (func $fn_1317 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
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
      i32.const 2
      i32.lt_u
      br_if 0 (;@1;)
      i32.const 1
      local.set 3
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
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
              i32.const 1
              i32.sub
              br_table 0 (;@5;) 1 (;@4;) 3 (;@2;)
            end
            local.get 1
            i32.load offset=12
            local.tee 3
            local.get 0
            local.get 1
            i32.load offset=4
            local.tee 4
            i32.sub
            i32.lt_u
            br_if 3 (;@1;)
            local.get 1
            i32.load offset=8
            local.tee 5
            local.get 0
            i32.sub
            i32.const 6
            i32.lt_u
            br_if 3 (;@1;)
            local.get 3
            local.get 0
            i32.const 4
            i32.add
            local.tee 2
            local.get 4
            i32.sub
            i32.lt_u
            br_if 3 (;@1;)
            local.get 5
            local.get 2
            i32.sub
            i32.const 2
            i32.lt_u
            br_if 3 (;@1;)
            local.get 1
            i32.load offset=12
            local.get 0
            i32.const 6
            i32.add
            local.tee 4
            local.get 1
            i32.load offset=4
            i32.sub
            i32.lt_u
            br_if 3 (;@1;)
            i32.const 0
            local.set 3
            local.get 2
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
            i32.const 1
            i32.shl
            local.tee 0
            local.get 1
            i32.load offset=8
            local.get 4
            i32.sub
            i32.le_u
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          local.get 1
          i32.load offset=12
          local.get 0
          i32.const 2
          i32.add
          local.tee 2
          local.get 1
          i32.load offset=4
          i32.sub
          i32.lt_u
          br_if 2 (;@1;)
          local.get 1
          i32.load offset=8
          local.get 2
          i32.sub
          i32.const 2
          i32.lt_u
          br_if 2 (;@1;)
          local.get 1
          i32.load offset=12
          local.get 0
          i32.const 4
          i32.add
          local.tee 4
          local.get 1
          i32.load offset=4
          i32.sub
          i32.lt_u
          br_if 2 (;@1;)
          i32.const 0
          local.set 3
          local.get 2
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
          i32.const 6
          i32.mul
          local.tee 0
          local.get 1
          i32.load offset=8
          local.get 4
          i32.sub
          i32.gt_u
          br_if 1 (;@2;)
        end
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
        local.set 3
      end
      local.get 3
      return
    end
    i32.const 0)
  ;; Function 1318
  ;; Public source: hb_hashmap_t<unsigned int, hb::unique_ptr<hb_set_t>, false>::fini() | third_party/externals/harfbuzz/src/hb-ot-layout.cc (shared by several files) | match: likely
  (func $fn_1318 (type 0) (param i32)
    (local i32 i32 i32)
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
      local.get 0
      i32.load offset=24
      local.tee 3
      i32.const -1
      i32.ne
      if (result i32)  ;; label = @2
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 0
          i32.load offset=32
          local.get 1
          i32.const 12
          i32.mul
          i32.add
          local.tee 2
          i32.load offset=8
          call $fn_440
          local.get 2
          i32.const 0
          i32.store offset=8
          local.get 1
          local.get 3
          i32.eq
          local.get 1
          i32.const 1
          i32.add
          local.set 1
          i32.eqz
          br_if 0 (;@3;)
        end
        local.get 0
        i32.load offset=32
      else
        local.get 1
      end
      call $free
      local.get 0
      i32.const 0
      i32.store offset=32
    end
    local.get 0
    i64.const 0
    i64.store offset=16 align=4)
  ;; Function 1319
  ;; Public source: hb_lazy_loader_t<OT::GDEF_accelerator_t, hb_face_lazy_loader_t<OT::GDEF_accelerator_t, 25u>, hb_face_t, 25u, OT::GDEF_accelerator_t>::do_destroy(OT::GDEF_accelerator_t*) | third_party/externals/harfbuzz/src/hb-aat-layout.cc (shared by several files) | match: exact
  (func $fn_1319 (type 0) (param i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 810032
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.load
      call $via_font_collection_clear_caches_210
      local.get 0
      i32.const 0
      i32.store
      local.get 0
      i32.load offset=4
      i32.const 1
      i32.sub
      i32.const -3
      i32.le_u
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store offset=8
        local.get 0
        i32.load offset=12
        call $free
      end
      local.get 0
      i32.const 0
      i32.store offset=12
      local.get 0
      i64.const 0
      i64.store offset=4 align=4
      local.get 0
      call $free
    end)
  ;; Function 1320
  ;; Public source: OT::GDEF_accelerator_t* hb_data_wrapper_t<hb_face_t, 25u>::call_create<OT::GDEF_accelerator_t, hb_face_lazy_loader_t<OT::GDEF_accelerator_t, 25u>>() const | third_party/externals/harfbuzz/src/hb-aat-layout.cc (shared by several files) | match: close
  (func $fn_1320 (type 1) (param i32) (result i32)
    (local i64 i64 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.const 100
    i32.sub
    i32.load
    local.set 0
    i32.const 1
    i32.const 528
    call $fn_289
    local.tee 5
    if  ;; label = @1
      global.get 0
      i32.const 48
      i32.sub
      local.tee 6
      global.set 0
      local.get 5
      i32.const 0
      i32.const 528
      memory.fill
      local.get 5
      i32.const 30
      i32.add
      local.set 4
      local.get 5
      i32.const 28
      i32.add
      local.set 7
      local.get 5
      i32.const 26
      i32.add
      local.set 8
      local.get 5
      i32.const 24
      i32.add
      local.set 9
      local.get 5
      i32.const 22
      i32.add
      local.set 10
      local.get 5
      i32.const 20
      i32.add
      local.set 11
      local.get 5
      i32.const 18
      i32.add
      local.set 12
      local.get 5
      i32.const 16
      i32.add
      local.set 13
      loop  ;; label = @2
        local.get 3
        local.get 13
        i32.add
        i32.const 65535
        i32.atomic.store16
        local.get 3
        local.get 12
        i32.add
        i32.const 65535
        i32.atomic.store16
        local.get 3
        local.get 11
        i32.add
        i32.const 65535
        i32.atomic.store16
        local.get 3
        local.get 10
        i32.add
        i32.const 65535
        i32.atomic.store16
        local.get 3
        local.get 9
        i32.add
        i32.const 65535
        i32.atomic.store16
        local.get 3
        local.get 8
        i32.add
        i32.const 65535
        i32.atomic.store16
        local.get 3
        local.get 7
        i32.add
        i32.const 65535
        i32.atomic.store16
        local.get 3
        local.get 4
        i32.add
        i32.const 65535
        i32.atomic.store16
        local.get 3
        i32.const 16
        i32.add
        local.tee 3
        i32.const 512
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 6
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=8 align=8
      local.get 6
      i64.const 0
      i64.store offset=21 align=1
      local.get 6
      i64.const 0
      i64.store
      local.get 6
      i32.const 0
      i32.store offset=32
      local.get 6
      i32.const 0
      i32.store8 offset=41
      local.get 0
      call $fn_324
      local.set 4
      local.get 6
      i32.const 1
      i32.store8 offset=40
      local.get 6
      local.get 4
      i32.store offset=36
      local.get 5
      local.get 6
      local.get 0
      i32.const 1195656518
      call $fn_288
      call $fn_4690
      local.tee 4
      i32.store
      local.get 6
      i32.load offset=32
      local.tee 3
      if (result i32)  ;; label = @2
        local.get 3
        call $via_font_collection_clear_caches_210
        local.get 5
        i32.load
      else
        local.get 4
      end
      i64.load32_u offset=16
      i64.const 42
      i64.shl
      local.set 1
      block  ;; label = @2
        local.get 0
        i32.atomic.load offset=160
        local.tee 4
        br_if 0 (;@2;)
        local.get 0
        i32.const 160
        i32.add
        local.set 3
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
            local.get 3
            call $fn_1188
            local.tee 4
            if  ;; label = @5
              local.get 3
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
            local.get 3
            i32.const 0
            i32.const 810032
            local.tee 4
            i32.atomic.rmw.cmpxchg
            i32.eqz
            br_if 2 (;@2;)
          end
          local.get 3
          i32.atomic.load
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
        end
      end
      local.get 4
      i32.load
      local.tee 4
      i32.const 810032
      local.get 4
      select
      i64.load32_u offset=16
      i64.const 21
      i64.shl
      local.get 1
      i64.or
      local.set 1
      block  ;; label = @2
        local.get 0
        i32.atomic.load offset=164
        local.tee 4
        br_if 0 (;@2;)
        local.get 0
        i32.const 164
        i32.add
        local.set 3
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
            local.get 3
            call $fn_2375
            local.tee 4
            if  ;; label = @5
              local.get 3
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
            local.get 3
            i32.const 0
            i32.const 810032
            local.tee 4
            i32.atomic.rmw.cmpxchg
            i32.eqz
            br_if 2 (;@2;)
          end
          local.get 3
          i32.atomic.load
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
        end
      end
      i32.const 1
      local.set 0
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          local.get 4
          i32.load
          local.tee 4
          i32.const 810032
          local.get 4
          select
          i64.load32_u offset=16
          i64.or
          local.tee 1
          i64.const 4002248677964403
          i64.le_s
          if  ;; label = @4
            local.get 1
            i64.const 2155049178407589
            i64.le_s
            if  ;; label = @5
              local.get 1
              i64.const 1891166027028941
              i64.le_s
              if  ;; label = @6
                local.get 1
                i64.const 826833297739105
                i64.le_s
                if  ;; label = @7
                  local.get 1
                  i64.const 791675748228182
                  i64.eq
                  br_if 5 (;@2;)
                  local.get 1
                  i64.const 826833264185100
                  i64.ne
                  br_if 4 (;@3;)
                  br 5 (;@2;)
                end
                local.get 1
                i64.const 826833297739106
                i64.eq
                br_if 4 (;@2;)
                local.get 1
                i64.const 844451433946198
                i64.eq
                br_if 4 (;@2;)
                local.get 1
                i64.const 844451542998102
                i64.ne
                br_if 3 (;@3;)
                br 4 (;@2;)
              end
              local.get 1
              i64.const 1943942585161931
              i64.le_s
              if  ;; label = @6
                local.get 1
                i64.const 1891166027028942
                i64.eq
                br_if 4 (;@2;)
                local.get 1
                i64.const 1891166027030230
                i64.ne
                br_if 3 (;@3;)
                br 4 (;@2;)
              end
              local.get 1
              i64.const 1943942585161932
              i64.eq
              br_if 3 (;@2;)
              local.get 1
              i64.const 1943942585164854
              i64.eq
              br_if 3 (;@2;)
              local.get 1
              i64.const 2102272620274606
              i64.ne
              br_if 2 (;@3;)
              br 3 (;@2;)
            end
            local.get 1
            i64.const 3659190056826937
            i64.le_s
            if  ;; label = @5
              local.get 1
              i64.const 2586061997881425
              i64.le_s
              if  ;; label = @6
                local.get 1
                i64.const 2155049178407590
                i64.eq
                br_if 4 (;@2;)
                local.get 1
                i64.const 2586061997881246
                i64.ne
                br_if 3 (;@3;)
                br 4 (;@2;)
              end
              local.get 1
              i64.const 2586061997881426
              i64.eq
              br_if 3 (;@2;)
              local.get 1
              i64.const 3588822453469852
              i64.eq
              br_if 3 (;@2;)
              local.get 1
              i64.const 3588822453469938
              i64.ne
              br_if 2 (;@3;)
              br 3 (;@2;)
            end
            local.get 1
            i64.const 3931889555506855
            i64.le_s
            if  ;; label = @5
              local.get 1
              i64.const 3659190056826938
              i64.eq
              br_if 3 (;@2;)
              local.get 1
              i64.const 3711966568821154
              i64.ne
              br_if 2 (;@3;)
              br 3 (;@2;)
            end
            local.get 1
            i64.const 3931889555506856
            i64.eq
            br_if 2 (;@2;)
            local.get 1
            i64.const 3931889572283560
            i64.eq
            br_if 2 (;@2;)
            local.get 1
            i64.const 3949472094664070
            i64.ne
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          local.get 1
          i64.const 4477262879585643
          i64.le_s
          if  ;; label = @4
            local.get 1
            i64.const 4371709557795759
            i64.le_s
            if  ;; label = @5
              local.get 1
              i64.const 4134212605111611
              i64.le_s
              if  ;; label = @6
                local.get 1
                i64.const 4002248677964404
                i64.eq
                br_if 4 (;@2;)
                local.get 1
                i64.const 4081436021811140
                i64.ne
                br_if 3 (;@3;)
                br 4 (;@2;)
              end
              local.get 1
              i64.const 4134212605111612
              i64.eq
              br_if 3 (;@2;)
              local.get 1
              i64.const 4239766824479400
              i64.eq
              br_if 3 (;@2;)
              local.get 1
              i64.const 4292543374225424
              i64.ne
              br_if 2 (;@3;)
              br 3 (;@2;)
            end
            local.get 1
            i64.const 4424486329839521
            i64.le_s
            if  ;; label = @5
              local.get 1
              i64.const 4371709557795760
              i64.eq
              br_if 3 (;@2;)
              local.get 1
              i64.const 4415762622069236
              i64.eq
              br_if 3 (;@2;)
              local.get 1
              i64.const 4424486107541804
              i64.ne
              br_if 2 (;@3;)
              br 3 (;@2;)
            end
            local.get 1
            i64.const 4424486329839522
            i64.sub
            local.tee 1
            i64.const 6
            i64.gt_u
            br_if 1 (;@3;)
            local.get 1
            i32.wrap_i64
            i32.const 1
            i32.sub
            br_table 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 2 (;@2;)
          end
          local.get 1
          i64.const 4653231842012713
          i64.le_s
          if  ;; label = @4
            local.get 1
            i64.const 4600507200979671
            i64.le_s
            if  ;; label = @5
              local.get 1
              i64.const 4477262879585644
              i64.sub
              local.tee 2
              i64.const 6
              i64.gt_u
              if  ;; label = @6
                local.get 1
                i64.const 4600455279685944
                i64.ne
                br_if 3 (;@3;)
                br 4 (;@2;)
              end
              local.get 2
              i32.wrap_i64
              i32.const 1
              i32.sub
              br_table 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 3 (;@2;)
            end
            local.get 1
            i64.const 4600507200979672
            i64.eq
            br_if 2 (;@2;)
            local.get 1
            i64.const 4600507205174726
            i64.ne
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          local.get 1
          i64.const 4653283775889793
          i64.le_s
          if  ;; label = @4
            local.get 1
            i64.const 4653231842012714
            i64.eq
            br_if 2 (;@2;)
            local.get 1
            i64.const 4653283771696234
            i64.ne
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          local.get 1
          i64.const 4653283775889794
          i64.eq
          br_if 1 (;@2;)
          local.get 1
          i64.const 5849632345219666
          i64.eq
          br_if 1 (;@2;)
          local.get 1
          i64.const 5849632345220700
          i64.eq
          br_if 1 (;@2;)
        end
        i32.const 0
        local.set 0
      end
      local.get 5
      i32.load
      local.set 3
      local.get 0
      if  ;; label = @2
        local.get 3
        call $via_font_collection_clear_caches_210
        local.get 5
        i32.const 810032
        local.tee 3
        i32.store
      end
      local.get 5
      i32.const 4
      i32.add
      local.set 8
      block  ;; label = @2
        i32.const 810032
        local.tee 0
        local.get 3
        i32.const 810032
        local.get 3
        select
        local.tee 4
        i32.load offset=12
        local.get 4
        i32.load offset=16
        i32.const 4
        i32.lt_u
        select
        local.tee 4
        i32.load16_u align=1
        i32.const 256
        i32.ne
        br_if 0 (;@2;)
        local.get 4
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
        i32.const 65538
        i32.lt_u
        if  ;; label = @3
          i32.const 810032
          local.set 0
          br 1 (;@2;)
        end
        local.get 4
        i32.load16_u offset=12 align=1
        local.tee 0
        i32.eqz
        if  ;; label = @3
          i32.const 810032
          local.set 0
          br 1 (;@2;)
        end
        local.get 4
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
        local.set 0
      end
      block  ;; label = @2
        local.get 0
        i32.load16_u align=1
        i32.const 256
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load16_u offset=2 align=1
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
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
        i32.const 2
        i32.shl
        i32.add
        local.set 9
        local.get 0
        local.set 4
        loop  ;; label = @3
          local.get 4
          i32.load offset=4 align=1
          local.tee 3
          if (result i32)  ;; label = @4
            local.get 0
            local.get 3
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
            i32.add
          else
            i32.const 810032
          end
          block  ;; label = @4
            local.get 8
            local.get 5
            i32.load offset=8
            i32.const 1
            i32.add
            local.tee 3
            i32.const 0
            local.get 3
            i32.const 0
            i32.gt_s
            select
            local.tee 7
            call $fn_1695
            if  ;; label = @5
              local.get 5
              i32.load offset=8
              local.tee 3
              local.get 7
              i32.lt_u
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 5
                  i32.load offset=12
                  local.get 3
                  i32.const 24
                  i32.mul
                  i32.add
                  local.tee 3
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store align=8
                  local.get 3
                  i64.const 0
                  i64.store offset=16
                  local.get 5
                  local.get 5
                  i32.load offset=8
                  i32.const 1
                  i32.add
                  local.tee 3
                  i32.store offset=8
                  local.get 3
                  local.get 7
                  i32.lt_u
                  br_if 0 (;@7;)
                end
              end
              local.get 5
              local.get 7
              i32.store offset=8
              local.get 5
              i32.load offset=12
              local.get 7
              i32.const 24
              i32.mul
              i32.add
              i32.const 24
              i32.sub
              local.set 3
              br 1 (;@4;)
            end
            i32.const 1858944
            local.tee 3
            i32.const 810032
            v128.load
            v128.store
            i32.const 1858960
            i32.const 810048
            i64.load
            i64.store
          end
          local.get 3
          call $fn_600
          local.get 4
          i32.const 4
          i32.add
          local.tee 4
          local.get 9
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 6
      i32.const 48
      i32.add
      global.set 0
    end
    local.get 5)
  ;; Function 1321
  ;; Public source: hb_vector_t<hb_bounds_t<float>, false>::alloc(unsigned int, bool) | third_party/externals/harfbuzz/src/hb-font.cc (shared by several files) | match: exact
  (func $fn_1321 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.load
    local.tee 3
    i32.const 0
    i32.ge_s
    if  ;; label = @1
      local.get 1
      local.get 3
      i32.le_u
      if  ;; label = @2
        i32.const 1
        return
      end
      local.get 3
      local.set 2
      loop  ;; label = @2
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
        br_if 0 (;@2;)
      end
      block (result i32)  ;; label = @2
        local.get 2
        i32.const 214748365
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
              i32.const 20
              i32.mul
              call $fn_229
              local.tee 1
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
            local.get 2
            i32.const 20
            i32.mul
            call $malloc
            local.tee 1
            i32.eqz
            br_if 1 (;@3;)
            local.get 0
            i32.load offset=4
            i32.const 20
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
  ;; Function 1322
  ;; Public source: hb_array_t<char const>::hash() const | third_party/externals/harfbuzz/src/hb-face-builder.cc (shared by several files) | match: exact
  (func $fn_1322 (type 1) (param i32) (result i32)
    (local i64 i64 i32 i32 i32)
    local.get 0
    i32.load
    local.tee 3
    local.get 0
    i32.load offset=4
    local.tee 4
    i32.const -8
    i32.and
    i32.add
    local.set 0
    local.get 4
    i64.extend_i32_u
    i64.const -8645972361240307355
    i64.mul
    i64.const 4097310694
    i64.xor
    local.set 2
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.const 7
        i32.and
        if  ;; label = @3
          local.get 4
          i32.const 8
          i32.lt_u
          br_if 2 (;@1;)
          local.get 4
          i32.const 8
          i32.sub
          local.tee 5
          i32.const 8
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 2
            local.get 3
            i64.load align=1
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
            i64.xor
            local.get 1
            i64.xor
            i64.const -8645972361240307355
            i64.mul
            local.set 2
            local.get 3
            i32.const 8
            i32.add
            local.set 3
          end
          local.get 5
          i32.const 8
          i32.lt_u
          br_if 1 (;@2;)
          loop  ;; label = @4
            local.get 2
            local.get 3
            i64.load align=1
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
            i64.xor
            local.get 1
            i64.xor
            i64.const -8645972361240307355
            i64.mul
            local.get 3
            i64.load offset=8 align=1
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
            i64.xor
            local.get 1
            i64.xor
            i64.const -8645972361240307355
            i64.mul
            local.set 2
            local.get 3
            i32.const 16
            i32.add
            local.tee 3
            local.get 0
            i32.ne
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        local.get 4
        i32.const 8
        i32.lt_u
        br_if 1 (;@1;)
        local.get 4
        i32.const 8
        i32.sub
        local.tee 5
        i32.const 8
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 2
          local.get 3
          i64.load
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
          i64.xor
          local.get 1
          i64.xor
          i64.const -8645972361240307355
          i64.mul
          local.set 2
          local.get 3
          i32.const 8
          i32.add
          local.set 3
        end
        local.get 5
        i32.const 8
        i32.lt_u
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 2
          local.get 3
          i64.load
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
          i64.xor
          local.get 1
          i64.xor
          i64.const -8645972361240307355
          i64.mul
          local.get 3
          i64.load offset=8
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
          i64.xor
          local.get 1
          i64.xor
          i64.const -8645972361240307355
          i64.mul
          local.set 2
          local.get 3
          i32.const 16
          i32.add
          local.tee 3
          local.get 0
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.set 3
    end
    i64.const 0
    local.set 1
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 4
                    i32.const 7
                    i32.and
                    i32.const 1
                    i32.sub
                    br_table 6 (;@2;) 5 (;@3;) 4 (;@4;) 3 (;@5;) 2 (;@6;) 1 (;@7;) 0 (;@8;) 7 (;@1;)
                  end
                  local.get 3
                  i64.load8_u offset=6
                  i64.const 48
                  i64.shl
                  local.set 1
                end
                local.get 3
                i64.load8_u offset=5
                i64.const 40
                i64.shl
                local.get 1
                i64.or
                local.set 1
              end
              local.get 3
              i64.load8_u offset=4
              i64.const 32
              i64.shl
              local.get 1
              i64.xor
              local.set 1
            end
            local.get 3
            i64.load8_u offset=3
            i64.const 24
            i64.shl
            local.get 1
            i64.xor
            local.set 1
          end
          local.get 3
          i64.load8_u offset=2
          i64.const 16
          i64.shl
          local.get 1
          i64.xor
          local.set 1
        end
        local.get 3
        i64.load8_u offset=1
        i64.const 8
        i64.shl
        local.get 1
        i64.xor
        local.set 1
      end
      local.get 2
      local.get 3
      i64.load8_u
      local.get 1
      i64.const 23
      i64.shr_u
      i64.xor
      local.get 1
      i64.xor
      i64.const 2388976653695081527
      i64.mul
      local.tee 1
      i64.const 47
      i64.shr_u
      i64.xor
      local.get 1
      i64.xor
      i64.const -8645972361240307355
      i64.mul
      local.set 2
    end
    local.get 2
    i64.const 23
    i64.shr_u
    local.get 2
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
    i32.wrap_i64)
  ;; Function 1323
  (func $fn_1323 (type 19) (result i32)
    block  ;; label = @1
      i32.const 1858364
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1858364
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1858360
      call $fn_335
      i32.store
      i32.const 1858364
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1858360
    i32.load)
  ;; Function 1324
  (func $fn_1324 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 6
    global.set 0
    i32.const -1
    local.set 4
    block  ;; label = @1
      local.get 3
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 0
      i32.store8
      local.get 1
      i32.const 4
      i32.and
      local.set 10
      local.get 1
      i32.const 1
      i32.and
      local.set 11
      block  ;; label = @2
        loop  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              i32.const 1
              i32.const 2
              block (result i32)  ;; label = @6
                local.get 0
                i32.load offset=12
                local.tee 4
                if  ;; label = @7
                  local.get 4
                  local.get 0
                  i32.load offset=16
                  call $fn_713
                  br 1 (;@6;)
                end
                local.get 0
                i32.load offset=4
                i32.load offset=4
                local.tee 5
                local.get 0
                i32.load
                local.tee 4
                i32.load offset=8
                local.get 4
                i32.load16_s offset=4
                local.tee 7
                i32.const 5
                i32.shr_s
                local.get 7
                i32.const 0
                i32.lt_s
                select
                i32.ge_s
                if  ;; label = @7
                  i32.const -1
                  local.set 4
                  i32.const 2
                  local.set 5
                  br 2 (;@5;)
                end
                local.get 4
                local.get 5
                call $fn_713
              end
              local.tee 4
              i32.const 65536
              i32.lt_u
              select
              local.set 5
              local.get 0
              i32.load offset=12
              local.tee 7
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              local.get 0
              i32.load offset=16
              local.get 5
              i32.add
              local.tee 9
              i32.store offset=16
              i32.const 1
              local.set 5
              local.get 9
              local.get 7
              i32.load offset=8
              local.get 7
              i32.load16_s offset=4
              local.tee 7
              i32.const 5
              i32.shr_s
              local.get 7
              i32.const 0
              i32.lt_s
              select
              i32.ne
              br_if 1 (;@4;)
              i32.const 0
              local.set 5
              local.get 0
              i32.const 0
              i32.store offset=12
              br 1 (;@4;)
            end
            local.get 0
            i32.load offset=4
            local.tee 7
            local.get 7
            i32.load offset=4
            local.get 5
            i32.add
            local.tee 9
            i32.store offset=4
            i32.const 0
            local.set 5
            local.get 9
            local.get 0
            i32.load
            local.tee 8
            i32.load offset=8
            local.get 8
            i32.load16_s offset=4
            local.tee 8
            i32.const 5
            i32.shr_s
            local.get 8
            i32.const 0
            i32.lt_s
            select
            local.tee 8
            i32.le_s
            br_if 0 (;@4;)
            local.get 7
            local.get 8
            i32.store offset=4
          end
          block  ;; label = @4
            local.get 4
            i32.const 36
            i32.ne
            br_if 0 (;@4;)
            local.get 11
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=8
            local.tee 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 6
            i32.const 16
            i32.add
            local.tee 7
            local.get 5
            local.get 0
            i32.load
            local.tee 4
            local.get 0
            i32.load offset=4
            local.get 4
            i32.load offset=8
            local.get 4
            i32.load16_s offset=4
            local.tee 4
            i32.const 5
            i32.shr_s
            local.get 4
            i32.const 0
            i32.lt_s
            select
            local.get 5
            i32.load
            i32.load offset=16
            call_indirect (type 9)
            local.get 6
            i32.load offset=24
            local.get 6
            i32.load16_s offset=20
            local.tee 4
            i32.const 5
            i32.shr_s
            local.get 4
            i32.const 0
            i32.lt_s
            select
            i32.eqz
            br_if 2 (;@2;)
            local.get 0
            i32.const 0
            i32.store offset=16
            local.get 0
            local.get 0
            i32.load offset=8
            local.tee 4
            local.get 7
            local.get 4
            i32.load
            i32.load offset=8
            call_indirect (type 3)
            local.tee 4
            i32.store offset=12
            local.get 4
            i32.eqz
            if  ;; label = @5
              local.get 3
              i32.const 65554
              i32.store
              local.get 7
              call $fn_268
              drop
              i32.const -1
              local.set 4
              br 4 (;@1;)
            end
            local.get 4
            i32.load offset=8
            local.get 4
            i32.load16_s offset=4
            local.tee 4
            i32.const 5
            i32.shr_s
            local.get 4
            i32.const 0
            i32.lt_s
            select
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.const 0
              i32.store offset=12
            end
            local.get 6
            i32.const 16
            i32.add
            call $fn_268
            drop
            br 1 (;@3;)
          end
          local.get 10
          if  ;; label = @4
            local.get 4
            call $fn_3253
            br_if 1 (;@3;)
          end
        end
        local.get 4
        i32.const 92
        i32.ne
        br_if 1 (;@1;)
        i32.const 92
        local.set 4
        local.get 1
        i32.const 2
        i32.and
        i32.eqz
        br_if 1 (;@1;)
        local.get 6
        i32.const 2
        i32.store16 offset=20
        local.get 6
        i32.const 943520
        i32.store offset=16
        local.get 6
        i32.const 0
        i32.store offset=12
        block  ;; label = @3
          local.get 0
          i32.load offset=12
          local.tee 1
          if  ;; label = @4
            local.get 6
            i32.const 16
            i32.add
            i32.const 0
            i32.const 0
            local.get 1
            local.get 0
            i32.load offset=16
            i32.const 12
            call $fn_2006
            br 1 (;@3;)
          end
          local.get 6
          i32.const 16
          i32.add
          i32.const 0
          i32.const 0
          local.get 0
          i32.load
          local.get 0
          i32.load offset=4
          i32.load offset=4
          i32.const 12
          call $fn_2006
        end
        i32.const 3761
        local.get 6
        i32.const 12
        i32.add
        local.get 6
        i32.const 16
        i32.add
        local.tee 1
        i32.load offset=8
        local.get 1
        i32.load16_s offset=4
        local.tee 4
        i32.const 5
        i32.shr_s
        local.get 4
        i32.const 0
        i32.lt_s
        select
        local.get 1
        call $fn_5064
        local.set 1
        local.get 6
        i32.load offset=12
        local.set 4
        block  ;; label = @3
          local.get 0
          i32.load offset=12
          local.tee 5
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load offset=16
            local.get 4
            i32.add
            local.tee 4
            i32.store offset=16
            local.get 4
            local.get 5
            i32.load offset=8
            local.get 5
            i32.load16_s offset=4
            local.tee 5
            i32.const 5
            i32.shr_s
            local.get 5
            i32.const 0
            i32.lt_s
            select
            i32.ne
            br_if 1 (;@3;)
            local.get 0
            i32.const 0
            i32.store offset=12
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=4
          local.tee 5
          local.get 5
          i32.load offset=4
          local.get 4
          i32.add
          local.tee 4
          i32.store offset=4
          local.get 4
          local.get 0
          i32.load
          local.tee 0
          i32.load offset=8
          local.get 0
          i32.load16_s offset=4
          local.tee 0
          i32.const 5
          i32.shr_s
          local.get 0
          i32.const 0
          i32.lt_s
          select
          local.tee 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 5
          local.get 0
          i32.store offset=4
        end
        local.get 2
        i32.const 1
        i32.store8
        i32.const -1
        local.set 4
        local.get 1
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 3
          i32.const 65540
          i32.store
          local.get 6
          i32.const 16
          i32.add
          call $fn_268
          drop
          br 2 (;@1;)
        end
        local.get 6
        i32.const 16
        i32.add
        call $fn_268
        drop
        local.get 1
        local.set 4
        br 1 (;@1;)
      end
      local.get 6
      i32.const 16
      i32.add
      call $fn_268
      drop
      i32.const 36
      local.set 4
    end
    local.get 6
    i32.const 80
    i32.add
    global.set 0
    local.get 4)
  ;; Function 1325
  (func $fn_1325 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 320
    i32.sub
    local.tee 17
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
          local.get 2
          i32.const 1
          i32.shl
          local.get 1
          local.tee 2
          i32.add
          local.set 12
          local.get 4
          local.tee 0
          i32.load offset=848
          local.tee 10
          i32.const 4
          i32.sub
          local.tee 15
          local.get 0
          i32.load offset=832
          local.tee 9
          i32.const 2
          i32.shl
          i32.add
          local.set 18
          local.get 15
          local.get 0
          i32.load offset=844
          local.tee 6
          i32.const 2
          i32.shl
          i32.add
          local.set 19
          local.get 0
          i32.const 776
          i32.add
          local.set 20
          local.get 0
          i32.const 520
          i32.add
          local.set 21
          local.get 0
          i32.const 4
          i32.add
          local.set 22
          local.get 0
          i32.const 264
          i32.add
          local.set 23
          local.get 9
          local.get 0
          i32.load offset=828
          local.tee 7
          i32.add
          i32.const 1
          i32.shr_s
          local.set 13
          local.get 10
          local.get 7
          i32.const 2
          i32.shl
          i32.add
          local.set 24
          local.get 6
          local.get 0
          i32.load offset=840
          local.tee 11
          i32.add
          i32.const 1
          i32.shr_s
          local.set 14
          local.get 10
          local.get 11
          i32.const 2
          i32.shl
          i32.add
          local.set 25
          block  ;; label = @4
            local.get 3
            i32.eqz
            if  ;; label = @5
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  i32.load16_u
                  local.tee 5
                  i32.const 255
                  i32.le_u
                  if  ;; label = @8
                    local.get 2
                    local.set 0
                    local.get 5
                    local.get 22
                    i32.add
                    i32.load8_u
                    i32.eqz
                    br_if 1 (;@7;)
                    br 4 (;@4;)
                  end
                  local.get 5
                  i32.const 2047
                  i32.le_u
                  if  ;; label = @8
                    local.get 2
                    local.set 0
                    local.get 23
                    local.get 5
                    i32.const 63
                    i32.and
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    local.get 5
                    i32.const 6
                    i32.shr_u
                    i32.shr_u
                    i32.const 1
                    i32.and
                    i32.eqz
                    br_if 1 (;@7;)
                    br 4 (;@4;)
                  end
                  local.get 5
                  i32.const -8192
                  i32.sub
                  i32.const 65535
                  i32.and
                  i32.const 63487
                  i32.le_u
                  if  ;; label = @8
                    local.get 21
                    local.get 5
                    i32.const 4
                    i32.shr_u
                    i32.const 252
                    i32.and
                    i32.add
                    i32.load
                    local.get 5
                    i32.const 12
                    i32.shr_u
                    local.tee 0
                    i32.shr_u
                    i32.const 65537
                    i32.and
                    local.tee 3
                    i32.const 1
                    i32.le_u
                    if  ;; label = @9
                      local.get 2
                      local.set 0
                      local.get 3
                      i32.eqz
                      br_if 2 (;@7;)
                      br 5 (;@4;)
                    end
                    block  ;; label = @9
                      local.get 5
                      local.get 10
                      local.get 20
                      local.get 0
                      i32.const 2
                      i32.shl
                      i32.add
                      local.tee 3
                      i32.load
                      local.tee 0
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      i32.lt_s
                      if  ;; label = @10
                        local.get 0
                        local.set 3
                        br 1 (;@9;)
                      end
                      local.get 0
                      local.get 3
                      i32.load offset=4
                      local.tee 3
                      i32.ge_s
                      br_if 0 (;@9;)
                      local.get 15
                      local.get 3
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      local.get 5
                      i32.le_s
                      br_if 0 (;@9;)
                      local.get 0
                      local.get 3
                      i32.add
                      i32.const 1
                      i32.shr_s
                      local.tee 4
                      local.get 0
                      i32.eq
                      br_if 0 (;@9;)
                      loop  ;; label = @10
                        local.get 0
                        local.get 4
                        local.get 10
                        local.get 4
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.load
                        local.get 5
                        i32.gt_s
                        local.tee 8
                        select
                        local.tee 0
                        local.get 0
                        local.get 4
                        local.get 3
                        local.get 8
                        select
                        local.tee 3
                        i32.add
                        i32.const 1
                        i32.shr_s
                        local.tee 4
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 2
                    local.set 0
                    local.get 3
                    i32.const 1
                    i32.and
                    i32.eqz
                    br_if 1 (;@7;)
                    br 4 (;@4;)
                  end
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 5
                      i32.const 56319
                      i32.gt_u
                      br_if 0 (;@9;)
                      local.get 2
                      i32.const 2
                      i32.add
                      local.tee 0
                      local.get 12
                      i32.eq
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load16_u
                      local.tee 3
                      i32.const -8192
                      i32.sub
                      i32.const 65535
                      i32.and
                      i32.const 64511
                      i32.gt_u
                      br_if 1 (;@8;)
                    end
                    local.get 7
                    local.get 9
                    local.get 24
                    i32.load
                    local.get 5
                    i32.gt_s
                    local.tee 0
                    select
                    local.set 3
                    block  ;; label = @9
                      local.get 0
                      br_if 0 (;@9;)
                      local.get 7
                      local.get 9
                      i32.ge_s
                      br_if 0 (;@9;)
                      local.get 9
                      local.set 3
                      local.get 18
                      i32.load
                      local.get 5
                      i32.le_s
                      br_if 0 (;@9;)
                      local.get 7
                      local.tee 4
                      local.get 13
                      local.tee 0
                      i32.eq
                      br_if 0 (;@9;)
                      loop  ;; label = @10
                        local.get 4
                        local.get 0
                        local.get 10
                        local.get 0
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.load
                        local.get 5
                        i32.gt_s
                        local.tee 8
                        select
                        local.tee 4
                        local.get 4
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
                    local.get 2
                    local.set 0
                    local.get 3
                    i32.const 1
                    i32.and
                    i32.eqz
                    br_if 1 (;@7;)
                    br 4 (;@4;)
                  end
                  local.get 11
                  local.get 6
                  local.get 5
                  i32.const 10
                  i32.shl
                  local.get 3
                  i32.add
                  i32.const 56613888
                  i32.sub
                  local.tee 8
                  local.get 25
                  i32.load
                  i32.lt_s
                  local.tee 4
                  select
                  local.set 3
                  block  ;; label = @8
                    local.get 4
                    br_if 0 (;@8;)
                    local.get 6
                    local.get 11
                    i32.le_s
                    br_if 0 (;@8;)
                    local.get 6
                    local.set 3
                    local.get 8
                    local.get 19
                    i32.load
                    i32.ge_s
                    br_if 0 (;@8;)
                    local.get 11
                    local.tee 4
                    local.get 14
                    local.tee 5
                    i32.eq
                    br_if 0 (;@8;)
                    loop  ;; label = @9
                      local.get 4
                      local.get 5
                      local.get 8
                      local.get 10
                      local.get 5
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      i32.lt_s
                      local.tee 16
                      select
                      local.tee 4
                      local.get 4
                      local.get 5
                      local.get 3
                      local.get 16
                      select
                      local.tee 3
                      i32.add
                      i32.const 1
                      i32.shr_s
                      local.tee 5
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 3
                  i32.const 1
                  i32.and
                  br_if 3 (;@4;)
                end
                local.get 0
                i32.const 2
                i32.add
                local.tee 2
                local.get 12
                i32.lt_u
                br_if 0 (;@6;)
                br 2 (;@4;)
              end
              unreachable
            end
            loop  ;; label = @5
              block  ;; label = @6
                local.get 2
                i32.load16_u
                local.tee 5
                i32.const 255
                i32.le_u
                if  ;; label = @7
                  local.get 2
                  local.set 0
                  local.get 5
                  local.get 22
                  i32.add
                  i32.load8_u
                  br_if 1 (;@6;)
                  br 3 (;@4;)
                end
                local.get 5
                i32.const 2047
                i32.le_u
                if  ;; label = @7
                  local.get 2
                  local.set 0
                  local.get 23
                  local.get 5
                  i32.const 63
                  i32.and
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.get 5
                  i32.const 6
                  i32.shr_u
                  i32.shr_u
                  i32.const 1
                  i32.and
                  br_if 1 (;@6;)
                  br 3 (;@4;)
                end
                local.get 5
                i32.const -8192
                i32.sub
                i32.const 65535
                i32.and
                i32.const 63487
                i32.le_u
                if  ;; label = @7
                  local.get 21
                  local.get 5
                  i32.const 4
                  i32.shr_u
                  i32.const 252
                  i32.and
                  i32.add
                  i32.load
                  local.get 5
                  i32.const 12
                  i32.shr_u
                  local.tee 0
                  i32.shr_u
                  i32.const 65537
                  i32.and
                  local.tee 3
                  i32.const 1
                  i32.le_u
                  if  ;; label = @8
                    local.get 2
                    local.set 0
                    local.get 3
                    br_if 2 (;@6;)
                    br 4 (;@4;)
                  end
                  block  ;; label = @8
                    local.get 5
                    local.get 10
                    local.get 20
                    local.get 0
                    i32.const 2
                    i32.shl
                    i32.add
                    local.tee 3
                    i32.load
                    local.tee 0
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    i32.lt_s
                    if  ;; label = @9
                      local.get 0
                      local.set 3
                      br 1 (;@8;)
                    end
                    local.get 0
                    local.get 3
                    i32.load offset=4
                    local.tee 3
                    i32.ge_s
                    br_if 0 (;@8;)
                    local.get 15
                    local.get 3
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    local.get 5
                    i32.le_s
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 3
                    i32.add
                    i32.const 1
                    i32.shr_s
                    local.tee 4
                    local.get 0
                    i32.eq
                    br_if 0 (;@8;)
                    loop  ;; label = @9
                      local.get 0
                      local.get 4
                      local.get 10
                      local.get 4
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      local.get 5
                      i32.gt_s
                      local.tee 8
                      select
                      local.tee 0
                      local.get 0
                      local.get 4
                      local.get 3
                      local.get 8
                      select
                      local.tee 3
                      i32.add
                      i32.const 1
                      i32.shr_s
                      local.tee 4
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 2
                  local.set 0
                  local.get 3
                  i32.const 1
                  i32.and
                  br_if 1 (;@6;)
                  br 3 (;@4;)
                end
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 5
                    i32.const 56319
                    i32.gt_u
                    br_if 0 (;@8;)
                    local.get 2
                    i32.const 2
                    i32.add
                    local.tee 0
                    local.get 12
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 0
                    i32.load16_u
                    local.tee 3
                    i32.const -8192
                    i32.sub
                    i32.const 65535
                    i32.and
                    i32.const 64511
                    i32.gt_u
                    br_if 1 (;@7;)
                  end
                  local.get 7
                  local.get 9
                  local.get 24
                  i32.load
                  local.get 5
                  i32.gt_s
                  local.tee 0
                  select
                  local.set 3
                  block  ;; label = @8
                    local.get 0
                    br_if 0 (;@8;)
                    local.get 7
                    local.get 9
                    i32.ge_s
                    br_if 0 (;@8;)
                    local.get 9
                    local.set 3
                    local.get 18
                    i32.load
                    local.get 5
                    i32.le_s
                    br_if 0 (;@8;)
                    local.get 7
                    local.tee 4
                    local.get 13
                    local.tee 0
                    i32.eq
                    br_if 0 (;@8;)
                    loop  ;; label = @9
                      local.get 4
                      local.get 0
                      local.get 10
                      local.get 0
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      local.get 5
                      i32.gt_s
                      local.tee 8
                      select
                      local.tee 4
                      local.get 4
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
                  local.get 2
                  local.set 0
                  local.get 3
                  i32.const 1
                  i32.and
                  br_if 1 (;@6;)
                  br 3 (;@4;)
                end
                local.get 11
                local.get 6
                local.get 5
                i32.const 10
                i32.shl
                local.get 3
                i32.add
                i32.const 56613888
                i32.sub
                local.tee 8
                local.get 25
                i32.load
                i32.lt_s
                local.tee 4
                select
                local.set 3
                block  ;; label = @7
                  local.get 4
                  br_if 0 (;@7;)
                  local.get 6
                  local.get 11
                  i32.le_s
                  br_if 0 (;@7;)
                  local.get 6
                  local.set 3
                  local.get 8
                  local.get 19
                  i32.load
                  i32.ge_s
                  br_if 0 (;@7;)
                  local.get 11
                  local.tee 4
                  local.get 14
                  local.tee 5
                  i32.eq
                  br_if 0 (;@7;)
                  loop  ;; label = @8
                    local.get 4
                    local.get 5
                    local.get 8
                    local.get 10
                    local.get 5
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    i32.lt_s
                    local.tee 16
                    select
                    local.tee 4
                    local.get 4
                    local.get 5
                    local.get 3
                    local.get 16
                    select
                    local.tee 3
                    i32.add
                    i32.const 1
                    i32.shr_s
                    local.tee 5
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 3
                i32.const 1
                i32.and
                i32.eqz
                br_if 2 (;@4;)
              end
              local.get 0
              i32.const 2
              i32.add
              local.tee 2
              local.get 12
              i32.lt_u
              br_if 0 (;@5;)
            end
          end
          local.get 2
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
      local.tee 4
      if  ;; label = @2
        local.get 4
        local.get 1
        local.get 2
        local.get 3
        call $fn_4976
        local.set 5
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
          local.get 17
          local.get 0
          local.get 4
          i32.const 42
          i32.const 41
          local.get 3
          select
          call $fn_1989
          local.tee 4
          i32.load offset=180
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
          local.get 5
          i32.const 1
          i32.add
          local.set 9
          block  ;; label = @4
            local.get 1
            local.get 5
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
            local.tee 6
            i32.const 64512
            i32.and
            i32.const 55296
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            local.get 9
            i32.eq
            br_if 0 (;@4;)
            local.get 1
            local.get 9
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
            local.get 5
            i32.const 2
            i32.add
            local.set 9
            local.get 6
            i32.const 10
            i32.shl
            local.get 3
            i32.add
            i32.const 56613888
            i32.sub
            local.set 6
          end
          local.get 0
          local.set 4
          block (result i32)  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=24
              local.tee 3
              i32.eqz
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 4
                  i32.load offset=48
                  local.tee 3
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 3
                  i32.const 4
                  i32.add
                  local.set 4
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
            local.set 7
            block  ;; label = @5
              local.get 6
              local.get 4
              i32.load offset=8
              local.tee 11
              i32.load
              i32.lt_s
              br_if 0 (;@5;)
              local.get 4
              i32.load offset=16
              local.tee 3
              i32.const 1
              i32.sub
              local.set 7
              local.get 3
              i32.const 2
              i32.lt_s
              br_if 0 (;@5;)
              local.get 3
              i32.const 2
              i32.eq
              br_if 0 (;@5;)
              local.get 6
              local.get 11
              local.get 3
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
              local.set 3
              i32.const 0
              local.set 4
              loop  ;; label = @6
                local.get 4
                local.get 3
                local.get 6
                local.get 11
                local.get 3
                i32.const 2
                i32.shl
                i32.add
                i32.load
                i32.lt_s
                local.tee 14
                select
                local.tee 4
                local.get 4
                local.get 3
                local.get 7
                local.get 14
                select
                local.tee 7
                i32.add
                i32.const 1
                i32.shr_u
                local.tee 3
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 7
            i32.const 1
            i32.and
          end
          local.get 13
          i32.ne
          br_if 2 (;@1;)
          local.get 9
          local.tee 5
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
      call $fn_4976
      local.set 5
      local.get 4
      call $fn_1103
      drop
    end
    local.get 17
    i32.const 320
    i32.add
    global.set 0
    local.get 5)
  ;; Function 1326
  ;; Public source: icu::UVector32::UVector32(UErrorCode&) | third_party/externals/icu/source/common/uvectr32.cpp | match: exact
  (func $fn_1326 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=4 align=4
    local.get 0
    i32.const 1818276
    i32.store
    local.get 0
    i32.const 32
    call $fn_228
    local.tee 2
    i32.store offset=16
    local.get 2
    i32.eqz
    if  ;; label = @1
      local.get 1
      i32.const 7
      i32.store
      local.get 0
      return
    end
    local.get 0
    i32.const 8
    i32.store offset=8
    local.get 0)
  ;; Function 1327
  (func $fn_1327 (type 19) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      i32.const 1856920
      i32.atomic.load
      i32.const 2
      i32.eq
      br_if 0 (;@1;)
      i32.const 1856920
      call $fn_467
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1856924
      block (result i32)  ;; label = @2
        i32.const 688
        call $fn_228
        local.tee 0
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store8 offset=8
          local.get 0
          i32.const 19
          i32.store
          local.get 0
          i32.const 1809768
          i32.store offset=4
          local.get 0
          i32.const 4
          i32.add
          i32.const 0
          i32.const 0
          call $fn_540
          local.set 1
          local.get 0
          i32.const 0
          i32.store8 offset=44
          local.get 0
          i32.const 1809768
          i32.store offset=40
          local.get 0
          i32.const 40
          i32.add
          i32.const 0
          i32.const 0
          call $fn_540
          drop
          local.get 0
          i32.const 0
          i32.store8 offset=80
          local.get 0
          i32.const 1809768
          i32.store offset=76
          local.get 0
          i32.const 76
          i32.add
          i32.const 0
          i32.const 0
          call $fn_540
          drop
          local.get 0
          i32.const 0
          i32.store8 offset=116
          local.get 0
          i32.const 1809768
          i32.store offset=112
          local.get 0
          i32.const 112
          i32.add
          i32.const 0
          i32.const 0
          call $fn_540
          drop
          local.get 0
          i32.const 0
          i32.store8 offset=152
          local.get 0
          i32.const 1809768
          i32.store offset=148
          local.get 0
          i32.const 148
          i32.add
          i32.const 0
          i32.const 0
          call $fn_540
          drop
          local.get 0
          i32.const 0
          i32.store8 offset=188
          local.get 0
          i32.const 1809768
          i32.store offset=184
          local.get 0
          i32.const 184
          i32.add
          i32.const 0
          i32.const 0
          call $fn_540
          drop
          local.get 0
          i32.const 0
          i32.store8 offset=224
          local.get 0
          i32.const 1809768
          i32.store offset=220
          local.get 0
          i32.const 220
          i32.add
          i32.const 0
          i32.const 0
          call $fn_540
          drop
          local.get 0
          i32.const 0
          i32.store8 offset=260
          local.get 0
          i32.const 1809768
          i32.store offset=256
          local.get 0
          i32.const 256
          i32.add
          i32.const 0
          i32.const 0
          call $fn_540
          drop
          local.get 0
          i32.const 0
          i32.store8 offset=296
          local.get 0
          i32.const 1809768
          i32.store offset=292
          local.get 0
          i32.const 292
          i32.add
          i32.const 0
          i32.const 0
          call $fn_540
          drop
          local.get 0
          i32.const 0
          i32.store8 offset=332
          local.get 0
          i32.const 1809768
          i32.store offset=328
          local.get 0
          i32.const 328
          i32.add
          i32.const 0
          i32.const 0
          call $fn_540
          drop
          local.get 0
          i32.const 0
          i32.store8 offset=368
          local.get 0
          i32.const 1809768
          i32.store offset=364
          local.get 0
          i32.const 364
          i32.add
          i32.const 0
          i32.const 0
          call $fn_540
          drop
          local.get 0
          i32.const 0
          i32.store8 offset=404
          local.get 0
          i32.const 1809768
          i32.store offset=400
          local.get 0
          i32.const 400
          i32.add
          i32.const 0
          i32.const 0
          call $fn_540
          drop
          local.get 0
          i32.const 0
          i32.store8 offset=440
          local.get 0
          i32.const 1809768
          i32.store offset=436
          local.get 0
          i32.const 436
          i32.add
          i32.const 0
          i32.const 0
          call $fn_540
          drop
          local.get 0
          i32.const 0
          i32.store8 offset=476
          local.get 0
          i32.const 1809768
          i32.store offset=472
          local.get 0
          i32.const 472
          i32.add
          i32.const 0
          i32.const 0
          call $fn_540
          drop
          local.get 0
          i32.const 0
          i32.store8 offset=512
          local.get 0
          i32.const 1809768
          i32.store offset=508
          local.get 0
          i32.const 508
          i32.add
          i32.const 0
          i32.const 0
          call $fn_540
          drop
          local.get 0
          i32.const 0
          i32.store8 offset=548
          local.get 0
          i32.const 1809768
          i32.store offset=544
          local.get 0
          i32.const 544
          i32.add
          i32.const 0
          i32.const 0
          call $fn_540
          drop
          local.get 0
          i32.const 0
          i32.store8 offset=584
          local.get 0
          i32.const 1809768
          i32.store offset=580
          local.get 0
          i32.const 580
          i32.add
          i32.const 0
          i32.const 0
          call $fn_540
          drop
          local.get 0
          i32.const 0
          i32.store8 offset=620
          local.get 0
          i32.const 1809768
          i32.store offset=616
          local.get 0
          i32.const 616
          i32.add
          i32.const 0
          i32.const 0
          call $fn_540
          drop
          local.get 0
          i32.const 0
          i32.store8 offset=656
          local.get 0
          i32.const 1809768
          i32.store offset=652
          local.get 0
          i32.const 652
          i32.add
          i32.const 0
          i32.const 0
          call $fn_540
          drop
          i32.const 1856860
          local.get 1
          i32.store
          i32.const 6
          i32.const 3866
          call $fn_490
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 3
                      i32.const 12
                      i32.add
                      i32.const 126303
                      i32.const 0
                      call $fn_482
                      local.tee 0
                      i32.const 1856860
                      i32.load
                      local.tee 1
                      i32.const 648
                      i32.add
                      i32.ne
                      if  ;; label = @10
                        block  ;; label = @11
                          local.get 1
                          i32.load8_u offset=652
                          i32.const 2
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 1
                          i32.load offset=676
                          local.tee 2
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 2
                          i32.load offset=8
                          call $fn_222
                          local.get 2
                          i32.load offset=4
                          call $fn_222
                          local.get 2
                          call $fn_222
                        end
                        local.get 1
                        i32.const 0
                        i32.store8 offset=652
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 0
                              i32.load8_u offset=4
                              br_table 2 (;@11;) 1 (;@12;) 0 (;@13;) 5 (;@8;)
                            end
                            local.get 0
                            i32.load offset=28
                            local.set 2
                            local.get 1
                            i32.const 2
                            i32.store8 offset=652
                            local.get 1
                            local.get 2
                            i32.store offset=676
                            local.get 0
                            i32.const 0
                            i32.store8 offset=4
                            local.get 1
                            local.get 0
                            i32.load offset=13 align=1
                            i32.store offset=661 align=1
                            local.get 1
                            local.get 0
                            i64.load offset=5 align=1
                            i64.store offset=653 align=1
                            local.get 1
                            local.get 0
                            i32.load offset=17 align=1
                            i32.store offset=665 align=1
                            local.get 1
                            local.get 0
                            i32.load16_u offset=21 align=1
                            i32.store16 offset=669 align=1
                            local.get 1
                            local.get 0
                            i32.load offset=23 align=1
                            i32.store offset=671 align=1
                            local.get 0
                            i32.const 1809768
                            i32.store
                            br 3 (;@9;)
                          end
                          local.get 1
                          local.get 0
                          v128.load offset=4 align=4
                          v128.store offset=652 align=4
                          local.get 1
                          local.get 0
                          v128.load offset=20 align=4
                          v128.store offset=668 align=4
                        end
                        local.get 0
                        i32.const 1809768
                        i32.store
                        br 1 (;@9;)
                      end
                      local.get 0
                      i32.const 1809768
                      i32.store
                      local.get 0
                      i32.load8_u offset=4
                      i32.const 2
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=28
                      local.tee 0
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=8
                      call $fn_222
                      local.get 0
                      i32.load offset=4
                      call $fn_222
                      local.get 0
                      call $fn_222
                    end
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 3
                        i32.const 12
                        i32.add
                        i32.const 49509
                        i32.const 0
                        call $fn_482
                        local.tee 0
                        i32.const 1856860
                        i32.load
                        local.tee 1
                        i32.eq
                        br_if 0 (;@10;)
                        block  ;; label = @11
                          local.get 1
                          i32.load8_u offset=4
                          i32.const 2
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 1
                          i32.load offset=28
                          local.tee 2
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 2
                          i32.load offset=8
                          call $fn_222
                          local.get 2
                          i32.load offset=4
                          call $fn_222
                          local.get 2
                          call $fn_222
                        end
                        local.get 1
                        i32.const 0
                        i32.store8 offset=4
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 0
                              i32.load8_u offset=4
                              br_table 0 (;@13;) 2 (;@11;) 1 (;@12;) 5 (;@8;)
                            end
                            local.get 0
                            i32.const 1809768
                            i32.store
                            br 3 (;@9;)
                          end
                          local.get 0
                          i32.load offset=28
                          local.set 2
                          local.get 1
                          i32.const 2
                          i32.store8 offset=4
                          local.get 1
                          local.get 2
                          i32.store offset=28
                          local.get 0
                          i32.const 0
                          i32.store8 offset=4
                          local.get 1
                          local.get 0
                          i32.load offset=13 align=1
                          i32.store offset=13 align=1
                          local.get 1
                          local.get 0
                          i64.load offset=5 align=1
                          i64.store offset=5 align=1
                          local.get 1
                          local.get 0
                          i32.load offset=17 align=1
                          i32.store offset=17 align=1
                          local.get 1
                          local.get 0
                          i32.load16_u offset=21 align=1
                          i32.store16 offset=21 align=1
                          local.get 1
                          local.get 0
                          i32.load offset=23 align=1
                          i32.store offset=23 align=1
                          br 1 (;@10;)
                        end
                        local.get 1
                        local.get 0
                        v128.load offset=4 align=4
                        v128.store offset=4 align=4
                        local.get 1
                        local.get 0
                        v128.load offset=20 align=4
                        v128.store offset=20 align=4
                      end
                      local.get 0
                      i32.const 1809768
                      i32.store
                      local.get 0
                      i32.load8_u offset=4
                      i32.const 2
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=28
                      local.tee 0
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=8
                      call $fn_222
                      local.get 0
                      i32.load offset=4
                      call $fn_222
                      local.get 0
                      call $fn_222
                    end
                    block  ;; label = @9
                      local.get 3
                      i32.const 12
                      i32.add
                      i32.const 39519
                      i32.const 0
                      call $fn_482
                      local.tee 0
                      i32.const 1856860
                      i32.load
                      local.tee 1
                      i32.const 36
                      i32.add
                      i32.ne
                      if  ;; label = @10
                        block  ;; label = @11
                          local.get 1
                          i32.load8_u offset=40
                          i32.const 2
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 1
                          i32.load offset=64
                          local.tee 2
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 2
                          i32.load offset=8
                          call $fn_222
                          local.get 2
                          i32.load offset=4
                          call $fn_222
                          local.get 2
                          call $fn_222
                        end
                        local.get 1
                        i32.const 0
                        i32.store8 offset=40
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 0
                              i32.load8_u offset=4
                              br_table 2 (;@11;) 1 (;@12;) 0 (;@13;) 5 (;@8;)
                            end
                            local.get 0
                            i32.load offset=28
                            local.set 2
                            local.get 1
                            i32.const 2
                            i32.store8 offset=40
                            local.get 1
                            local.get 2
                            i32.store offset=64
                            local.get 0
                            i32.const 0
                            i32.store8 offset=4
                            local.get 1
                            local.get 0
                            i32.load offset=13 align=1
                            i32.store offset=49 align=1
                            local.get 1
                            local.get 0
                            i64.load offset=5 align=1
                            i64.store offset=41 align=1
                            local.get 1
                            local.get 0
                            i32.load offset=17 align=1
                            i32.store offset=53 align=1
                            local.get 1
                            local.get 0
                            i32.load16_u offset=21 align=1
                            i32.store16 offset=57 align=1
                            local.get 1
                            local.get 0
                            i32.load offset=23 align=1
                            i32.store offset=59 align=1
                            local.get 0
                            i32.const 1809768
                            i32.store
                            br 3 (;@9;)
                          end
                          local.get 1
                          local.get 0
                          v128.load offset=4 align=4
                          v128.store offset=40 align=4
                          local.get 1
                          local.get 0
                          v128.load offset=20 align=4
                          v128.store offset=56 align=4
                        end
                        local.get 0
                        i32.const 1809768
                        i32.store
                        br 1 (;@9;)
                      end
                      local.get 0
                      i32.const 1809768
                      i32.store
                      local.get 0
                      i32.load8_u offset=4
                      i32.const 2
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=28
                      local.tee 0
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=8
                      call $fn_222
                      local.get 0
                      i32.load offset=4
                      call $fn_222
                      local.get 0
                      call $fn_222
                    end
                    block  ;; label = @9
                      local.get 3
                      i32.const 12
                      i32.add
                      i32.const 62821
                      i32.const 0
                      call $fn_482
                      local.tee 0
                      i32.const 1856860
                      i32.load
                      local.tee 1
                      i32.const 72
                      i32.add
                      i32.ne
                      if  ;; label = @10
                        block  ;; label = @11
                          local.get 1
                          i32.load8_u offset=76
                          i32.const 2
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 1
                          i32.load offset=100
                          local.tee 2
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 2
                          i32.load offset=8
                          call $fn_222
                          local.get 2
                          i32.load offset=4
                          call $fn_222
                          local.get 2
                          call $fn_222
                        end
                        local.get 1
                        i32.const 0
                        i32.store8 offset=76
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 0
                              i32.load8_u offset=4
                              br_table 2 (;@11;) 1 (;@12;) 0 (;@13;) 5 (;@8;)
                            end
                            local.get 0
                            i32.load offset=28
                            local.set 2
                            local.get 1
                            i32.const 2
                            i32.store8 offset=76
                            local.get 1
                            local.get 2
                            i32.store offset=100
                            local.get 0
                            i32.const 0
                            i32.store8 offset=4
                            local.get 1
                            local.get 0
                            i32.load offset=13 align=1
                            i32.store offset=85 align=1
                            local.get 1
                            local.get 0
                            i64.load offset=5 align=1
                            i64.store offset=77 align=1
                            local.get 1
                            local.get 0
                            i32.load offset=17 align=1
                            i32.store offset=89 align=1
                            local.get 1
                            local.get 0
                            i32.load16_u offset=21 align=1
                            i32.store16 offset=93 align=1
                            local.get 1
                            local.get 0
                            i32.load offset=23 align=1
                            i32.store offset=95 align=1
                            local.get 0
                            i32.const 1809768
                            i32.store
                            br 3 (;@9;)
                          end
                          local.get 1
                          local.get 0
                          v128.load offset=4 align=4
                          v128.store offset=76 align=4
                          local.get 1
                          local.get 0
                          v128.load offset=20 align=4
                          v128.store offset=92 align=4
                        end
                        local.get 0
                        i32.const 1809768
                        i32.store
                        br 1 (;@9;)
                      end
                      local.get 0
                      i32.const 1809768
                      i32.store
                      local.get 0
                      i32.load8_u offset=4
                      i32.const 2
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=28
                      local.tee 0
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=8
                      call $fn_222
                      local.get 0
                      i32.load offset=4
                      call $fn_222
                      local.get 0
                      call $fn_222
                    end
                    block  ;; label = @9
                      local.get 3
                      i32.const 12
                      i32.add
                      i32.const 30602
                      i32.const 0
                      call $fn_482
                      local.tee 0
                      i32.const 1856860
                      i32.load
                      local.tee 1
                      i32.const 108
                      i32.add
                      i32.ne
                      if  ;; label = @10
                        block  ;; label = @11
                          local.get 1
                          i32.load8_u offset=112
                          i32.const 2
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 1
                          i32.load offset=136
                          local.tee 2
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 2
                          i32.load offset=8
                          call $fn_222
                          local.get 2
                          i32.load offset=4
                          call $fn_222
                          local.get 2
                          call $fn_222
                        end
                        local.get 1
                        i32.const 0
                        i32.store8 offset=112
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 0
                              i32.load8_u offset=4
                              br_table 2 (;@11;) 1 (;@12;) 0 (;@13;) 5 (;@8;)
                            end
                            local.get 0
                            i32.load offset=28
                            local.set 2
                            local.get 1
                            i32.const 2
                            i32.store8 offset=112
                            local.get 1
                            local.get 2
                            i32.store offset=136
                            local.get 0
                            i32.const 0
                            i32.store8 offset=4
                            local.get 1
                            local.get 0
                            i32.load offset=13 align=1
                            i32.store offset=121 align=1
                            local.get 1
                            local.get 0
                            i64.load offset=5 align=1
                            i64.store offset=113 align=1
                            local.get 1
                            local.get 0
                            i32.load offset=17 align=1
                            i32.store offset=125 align=1
                            local.get 1
                            local.get 0
                            i32.load16_u offset=21 align=1
                            i32.store16 offset=129 align=1
                            local.get 1
                            local.get 0
                            i32.load offset=23 align=1
                            i32.store offset=131 align=1
                            local.get 0
                            i32.const 1809768
                            i32.store
                            br 3 (;@9;)
                          end
                          local.get 1
                          local.get 0
                          v128.load offset=4 align=4
                          v128.store offset=112 align=4
                          local.get 1
                          local.get 0
                          v128.load offset=20 align=4
                          v128.store offset=128 align=4
                        end
                        local.get 0
                        i32.const 1809768
                        i32.store
                        br 1 (;@9;)
                      end
                      local.get 0
                      i32.const 1809768
                      i32.store
                      local.get 0
                      i32.load8_u offset=4
                      i32.const 2
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=28
                      local.tee 0
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=8
                      call $fn_222
                      local.get 0
                      i32.load offset=4
                      call $fn_222
                      local.get 0
                      call $fn_222
                    end
                    block  ;; label = @9
                      local.get 3
                      i32.const 12
                      i32.add
                      i32.const 69992
                      i32.const 0
                      call $fn_482
                      local.tee 0
                      i32.const 1856860
                      i32.load
                      local.tee 1
                      i32.const 144
                      i32.add
                      i32.ne
                      if  ;; label = @10
                        block  ;; label = @11
                          local.get 1
                          i32.load8_u offset=148
                          i32.const 2
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 1
                          i32.load offset=172
                          local.tee 2
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 2
                          i32.load offset=8
                          call $fn_222
                          local.get 2
                          i32.load offset=4
                          call $fn_222
                          local.get 2
                          call $fn_222
                        end
                        local.get 1
                        i32.const 0
                        i32.store8 offset=148
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 0
                              i32.load8_u offset=4
                              br_table 2 (;@11;) 1 (;@12;) 0 (;@13;) 5 (;@8;)
                            end
                            local.get 0
                            i32.load offset=28
                            local.set 2
                            local.get 1
                            i32.const 2
                            i32.store8 offset=148
                            local.get 1
                            local.get 2
                            i32.store offset=172
                            local.get 0
                            i32.const 0
                            i32.store8 offset=4
                            local.get 1
                            local.get 0
                            i32.load offset=13 align=1
                            i32.store offset=157 align=1
                            local.get 1
                            local.get 0
                            i64.load offset=5 align=1
                            i64.store offset=149 align=1
                            local.get 1
                            local.get 0
                            i32.load offset=17 align=1
                            i32.store offset=161 align=1
                            local.get 1
                            local.get 0
                            i32.load16_u offset=21 align=1
                            i32.store16 offset=165 align=1
                            local.get 1
                            local.get 0
                            i32.load offset=23 align=1
                            i32.store offset=167 align=1
                            local.get 0
                            i32.const 1809768
                            i32.store
                            br 3 (;@9;)
                          end
                          local.get 1
                          local.get 0
                          v128.load offset=4 align=4
                          v128.store offset=148 align=4
                          local.get 1
                          local.get 0
                          v128.load offset=20 align=4
                          v128.store offset=164 align=4
                        end
                        local.get 0
                        i32.const 1809768
                        i32.store
                        br 1 (;@9;)
                      end
                      local.get 0
                      i32.const 1809768
                      i32.store
                      local.get 0
                      i32.load8_u offset=4
                      i32.const 2
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=28
                      local.tee 0
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=8
                      call $fn_222
                      local.get 0
                      i32.load offset=4
                      call $fn_222
                      local.get 0
                      call $fn_222
                    end
                    block  ;; label = @9
                      local.get 3
                      i32.const 12
                      i32.add
                      i32.const 46584
                      i32.const 0
                      call $fn_482
                      local.tee 0
                      i32.const 1856860
                      i32.load
                      local.tee 1
                      i32.const 180
                      i32.add
                      i32.ne
                      if  ;; label = @10
                        block  ;; label = @11
                          local.get 1
                          i32.load8_u offset=184
                          i32.const 2
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 1
                          i32.load offset=208
                          local.tee 2
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 2
                          i32.load offset=8
                          call $fn_222
                          local.get 2
                          i32.load offset=4
                          call $fn_222
                          local.get 2
                          call $fn_222
                        end
                        local.get 1
                        i32.const 0
                        i32.store8 offset=184
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 0
                              i32.load8_u offset=4
                              br_table 2 (;@11;) 1 (;@12;) 0 (;@13;) 5 (;@8;)
                            end
                            local.get 0
                            i32.load offset=28
                            local.set 2
                            local.get 1
                            i32.const 2
                            i32.store8 offset=184
                            local.get 1
                            local.get 2
                            i32.store offset=208
                            local.get 0
                            i32.const 0
                            i32.store8 offset=4
                            local.get 1
                            local.get 0
                            i32.load offset=13 align=1
                            i32.store offset=193 align=1
                            local.get 1
                            local.get 0
                            i64.load offset=5 align=1
                            i64.store offset=185 align=1
                            local.get 1
                            local.get 0
                            i32.load offset=17 align=1
                            i32.store offset=197 align=1
                            local.get 1
                            local.get 0
                            i32.load16_u offset=21 align=1
                            i32.store16 offset=201 align=1
                            local.get 1
                            local.get 0
                            i32.load offset=23 align=1
                            i32.store offset=203 align=1
                            local.get 0
                            i32.const 1809768
                            i32.store
                            br 3 (;@9;)
                          end
                          local.get 1
                          local.get 0
                          v128.load offset=4 align=4
                          v128.store offset=184 align=4
                          local.get 1
                          local.get 0
                          v128.load offset=20 align=4
                          v128.store offset=200 align=4
                        end
                        local.get 0
                        i32.const 1809768
                        i32.store
                        br 1 (;@9;)
                      end
                      local.get 0
                      i32.const 1809768
                      i32.store
                      local.get 0
                      i32.load8_u offset=4
                      i32.const 2
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=28
                      local.tee 0
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=8
                      call $fn_222
                      local.get 0
                      i32.load offset=4
                      call $fn_222
                      local.get 0
                      call $fn_222
                    end
                    block  ;; label = @9
                      local.get 3
                      i32.const 12
                      i32.add
                      i32.const 54224
                      i32.const 0
                      call $fn_482
                      local.tee 0
                      i32.const 1856860
                      i32.load
                      local.tee 1
                      i32.const 216
                      i32.add
                      i32.ne
                      if  ;; label = @10
                        block  ;; label = @11
                          local.get 1
                          i32.load8_u offset=220
                          i32.const 2
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 1
                          i32.load offset=244
                          local.tee 2
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 2
                          i32.load offset=8
                          call $fn_222
                          local.get 2
                          i32.load offset=4
                          call $fn_222
                          local.get 2
                          call $fn_222
                        end
                        local.get 1
                        i32.const 0
                        i32.store8 offset=220
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 0
                              i32.load8_u offset=4
                              br_table 2 (;@11;) 1 (;@12;) 0 (;@13;) 5 (;@8;)
                            end
                            local.get 0
                            i32.load offset=28
                            local.set 2
                            local.get 1
                            i32.const 2
                            i32.store8 offset=220
                            local.get 1
                            local.get 2
                            i32.store offset=244
                            local.get 0
                            i32.const 0
                            i32.store8 offset=4
                            local.get 1
                            local.get 0
                            i32.load offset=13 align=1
                            i32.store offset=229 align=1
                            local.get 1
                            local.get 0
                            i64.load offset=5 align=1
                            i64.store offset=221 align=1
                            local.get 1
                            local.get 0
                            i32.load offset=17 align=1
                            i32.store offset=233 align=1
                            local.get 1
                            local.get 0
                            i32.load16_u offset=21 align=1
                            i32.store16 offset=237 align=1
                            local.get 1
                            local.get 0
                            i32.load offset=23 align=1
                            i32.store offset=239 align=1
                            local.get 0
                            i32.const 1809768
                            i32.store
                            br 3 (;@9;)
                          end
                          local.get 1
                          local.get 0
                          v128.load offset=4 align=4
                          v128.store offset=220 align=4
                          local.get 1
                          local.get 0
                          v128.load offset=20 align=4
                          v128.store offset=236 align=4
                        end
                        local.get 0
                        i32.const 1809768
                        i32.store
                        br 1 (;@9;)
                      end
                      local.get 0
                      i32.const 1809768
                      i32.store
                      local.get 0
                      i32.load8_u offset=4
                      i32.const 2
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=28
                      local.tee 0
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=8
                      call $fn_222
                      local.get 0
                      i32.load offset=4
                      call $fn_222
                      local.get 0
                      call $fn_222
                    end
                    block  ;; label = @9
                      local.get 3
                      i32.const 12
                      i32.add
                      i32.const 39519
                      i32.const 74217
                      call $fn_482
                      local.tee 0
                      i32.const 1856860
                      i32.load
                      local.tee 1
                      i32.const 252
                      i32.add
                      i32.ne
                      if  ;; label = @10
                        block  ;; label = @11
                          local.get 1
                          i32.load8_u offset=256
                          i32.const 2
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 1
                          i32.load offset=280
                          local.tee 2
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 2
                          i32.load offset=8
                          call $fn_222
                          local.get 2
                          i32.load offset=4
                          call $fn_222
                          local.get 2
                          call $fn_222
                        end
                        local.get 1
                        i32.const 0
                        i32.store8 offset=256
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 0
                              i32.load8_u offset=4
                              br_table 2 (;@11;) 1 (;@12;) 0 (;@13;) 5 (;@8;)
                            end
                            local.get 0
                            i32.load offset=28
                            local.set 2
                            local.get 1
                            i32.const 2
                            i32.store8 offset=256
                            local.get 1
                            local.get 2
                            i32.store offset=280
                            local.get 0
                            i32.const 0
                            i32.store8 offset=4
                            local.get 1
                            local.get 0
                            i32.load offset=13 align=1
                            i32.store offset=265 align=1
                            local.get 1
                            local.get 0
                            i64.load offset=5 align=1
                            i64.store offset=257 align=1
                            local.get 1
                            local.get 0
                            i32.load offset=17 align=1
                            i32.store offset=269 align=1
                            local.get 1
                            local.get 0
                            i32.load16_u offset=21 align=1
                            i32.store16 offset=273 align=1
                            local.get 1
                            local.get 0
                            i32.load offset=23 align=1
                            i32.store offset=275 align=1
                            local.get 0
                            i32.const 1809768
                            i32.store
                            br 3 (;@9;)
                          end
                          local.get 1
                          local.get 0
                          v128.load offset=4 align=4
                          v128.store offset=256 align=4
                          local.get 1
                          local.get 0
                          v128.load offset=20 align=4
                          v128.store offset=272 align=4
                        end
                        local.get 0
                        i32.const 1809768
                        i32.store
                        br 1 (;@9;)
                      end
                      local.get 0
                      i32.const 1809768
                      i32.store
                      local.get 0
                      i32.load8_u offset=4
                      i32.const 2
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=28
                      local.tee 0
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=8
                      call $fn_222
                      local.get 0
                      i32.load offset=4
                      call $fn_222
                      local.get 0
                      call $fn_222
                    end
                    block  ;; label = @9
                      local.get 3
                      i32.const 12
                      i32.add
                      i32.const 62821
                      i32.const 78659
                      call $fn_482
                      local.tee 0
                      i32.const 1856860
                      i32.load
                      local.tee 1
                      i32.const 288
                      i32.add
                      i32.ne
                      if  ;; label = @10
                        block  ;; label = @11
                          local.get 1
                          i32.load8_u offset=292
                          i32.const 2
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 1
                          i32.load offset=316
                          local.tee 2
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 2
                          i32.load offset=8
                          call $fn_222
                          local.get 2
                          i32.load offset=4
                          call $fn_222
                          local.get 2
                          call $fn_222
                        end
                        local.get 1
                        i32.const 0
                        i32.store8 offset=292
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 0
                              i32.load8_u offset=4
                              br_table 2 (;@11;) 1 (;@12;) 0 (;@13;) 5 (;@8;)
                            end
                            local.get 0
                            i32.load offset=28
                            local.set 2
                            local.get 1
                            i32.const 2
                            i32.store8 offset=292
                            local.get 1
                            local.get 2
                            i32.store offset=316
                            local.get 0
                            i32.const 0
                            i32.store8 offset=4
                            local.get 1
                            local.get 0
                            i32.load offset=13 align=1
                            i32.store offset=301 align=1
                            local.get 1
                            local.get 0
                            i64.load offset=5 align=1
                            i64.store offset=293 align=1
                            local.get 1
                            local.get 0
                            i32.load offset=17 align=1
                            i32.store offset=305 align=1
                            local.get 1
                            local.get 0
                            i32.load16_u offset=21 align=1
                            i32.store16 offset=309 align=1
                            local.get 1
                            local.get 0
                            i32.load offset=23 align=1
                            i32.store offset=311 align=1
                            local.get 0
                            i32.const 1809768
                            i32.store
                            br 3 (;@9;)
                          end
                          local.get 1
                          local.get 0
                          v128.load offset=4 align=4
                          v128.store offset=292 align=4
                          local.get 1
                          local.get 0
                          v128.load offset=20 align=4
                          v128.store offset=308 align=4
                        end
                        local.get 0
                        i32.const 1809768
                        i32.store
                        br 1 (;@9;)
                      end
                      local.get 0
                      i32.const 1809768
                      i32.store
                      local.get 0
                      i32.load8_u offset=4
                      i32.const 2
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=28
                      local.tee 0
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=8
                      call $fn_222
                      local.get 0
                      i32.load offset=4
                      call $fn_222
                      local.get 0
                      call $fn_222
                    end
                    block  ;; label = @9
                      local.get 3
                      i32.const 12
                      i32.add
                      i32.const 30602
                      i32.const 71575
                      call $fn_482
                      local.tee 0
                      i32.const 1856860
                      i32.load
                      local.tee 1
                      i32.const 324
                      i32.add
                      i32.ne
                      if  ;; label = @10
                        block  ;; label = @11
                          local.get 1
                          i32.load8_u offset=328
                          i32.const 2
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 1
                          i32.load offset=352
                          local.tee 2
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 2
                          i32.load offset=8
                          call $fn_222
                          local.get 2
                          i32.load offset=4
                          call $fn_222
                          local.get 2
                          call $fn_222
                        end
                        local.get 1
                        i32.const 0
                        i32.store8 offset=328
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 0
                              i32.load8_u offset=4
                              br_table 2 (;@11;) 1 (;@12;) 0 (;@13;) 5 (;@8;)
                            end
                            local.get 0
                            i32.load offset=28
                            local.set 2
                            local.get 1
                            i32.const 2
                            i32.store8 offset=328
                            local.get 1
                            local.get 2
                            i32.store offset=352
                            local.get 0
                            i32.const 0
                            i32.store8 offset=4
                            local.get 1
                            local.get 0
                            i32.load offset=13 align=1
                            i32.store offset=337 align=1
                            local.get 1
                            local.get 0
                            i64.load offset=5 align=1
                            i64.store offset=329 align=1
                            local.get 1
                            local.get 0
                            i32.load offset=17 align=1
                            i32.store offset=341 align=1
                            local.get 1
                            local.get 0
                            i32.load16_u offset=21 align=1
                            i32.store16 offset=345 align=1
                            local.get 1
                            local.get 0
                            i32.load offset=23 align=1
                            i32.store offset=347 align=1
                            local.get 0
                            i32.const 1809768
                            i32.store
                            br 3 (;@9;)
                          end
                          local.get 1
                          local.get 0
                          v128.load offset=4 align=4
                          v128.store offset=328 align=4
                          local.get 1
                          local.get 0
                          v128.load offset=20 align=4
                          v128.store offset=344 align=4
                        end
                        local.get 0
                        i32.const 1809768
                        i32.store
                        br 1 (;@9;)
                      end
                      local.get 0
                      i32.const 1809768
                      i32.store
                      local.get 0
                      i32.load8_u offset=4
                      i32.const 2
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=28
                      local.tee 0
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=8
                      call $fn_222
                      local.get 0
                      i32.load offset=4
                      call $fn_222
                      local.get 0
                      call $fn_222
                    end
                    block  ;; label = @9
                      local.get 3
                      i32.const 12
                      i32.add
                      i32.const 69992
                      i32.const 74905
                      call $fn_482
                      local.tee 0
                      i32.const 1856860
                      i32.load
                      local.tee 1
                      i32.const 360
                      i32.add
                      i32.ne
                      if  ;; label = @10
                        block  ;; label = @11
                          local.get 1
                          i32.load8_u offset=364
                          i32.const 2
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 1
                          i32.load offset=388
                          local.tee 2
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 2
                          i32.load offset=8
                          call $fn_222
                          local.get 2
                          i32.load offset=4
                          call $fn_222
                          local.get 2
                          call $fn_222
                        end
                        local.get 1
                        i32.const 0
                        i32.store8 offset=364
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 0
                              i32.load8_u offset=4
                              br_table 2 (;@11;) 1 (;@12;) 0 (;@13;) 5 (;@8;)
                            end
                            local.get 0
                            i32.load offset=28
                            local.set 2
                            local.get 1
                            i32.const 2
                            i32.store8 offset=364
                            local.get 1
                            local.get 2
                            i32.store offset=388
                            local.get 0
                            i32.const 0
                            i32.store8 offset=4
                            local.get 1
                            local.get 0
                            i32.load offset=13 align=1
                            i32.store offset=373 align=1
                            local.get 1
                            local.get 0
                            i64.load offset=5 align=1
                            i64.store offset=365 align=1
                            local.get 1
                            local.get 0
                            i32.load offset=17 align=1
                            i32.store offset=377 align=1
                            local.get 1
                            local.get 0
                            i32.load16_u offset=21 align=1
                            i32.store16 offset=381 align=1
                            local.get 1
                            local.get 0
                            i32.load offset=23 align=1
                            i32.store offset=383 align=1
                            local.get 0
                            i32.const 1809768
                            i32.store
                            br 3 (;@9;)
                          end
                          local.get 1
                          local.get 0
                          v128.load offset=4 align=4
                          v128.store offset=364 align=4
                          local.get 1
                          local.get 0
                          v128.load offset=20 align=4
                          v128.store offset=380 align=4
                        end
                        local.get 0
                        i32.const 1809768
                        i32.store
                        br 1 (;@9;)
                      end
                      local.get 0
                      i32.const 1809768
                      i32.store
                      local.get 0
                      i32.load8_u offset=4
                      i32.const 2
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=28
                      local.tee 0
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=8
                      call $fn_222
                      local.get 0
                      i32.load offset=4
                      call $fn_222
                      local.get 0
                      call $fn_222
                    end
                    block  ;; label = @9
                      local.get 3
                      i32.const 12
                      i32.add
                      i32.const 46584
                      i32.const 74100
                      call $fn_482
                      local.tee 0
                      i32.const 1856860
                      i32.load
                      local.tee 1
                      i32.const 396
                      i32.add
                      i32.ne
                      if  ;; label = @10
                        block  ;; label = @11
                          local.get 1
                          i32.load8_u offset=400
                          i32.const 2
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 1
                          i32.load offset=424
                          local.tee 2
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 2
                          i32.load offset=8
                          call $fn_222
                          local.get 2
                          i32.load offset=4
                          call $fn_222
                          local.get 2
                          call $fn_222
                        end
                        local.get 1
                        i32.const 0
                        i32.store8 offset=400
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 0
                              i32.load8_u offset=4
                              br_table 2 (;@11;) 1 (;@12;) 0 (;@13;) 5 (;@8;)
                            end
                            local.get 0
                            i32.load offset=28
                            local.set 2
                            local.get 1
                            i32.const 2
                            i32.store8 offset=400
                            local.get 1
                            local.get 2
                            i32.store offset=424
                            local.get 0
                            i32.const 0
                            i32.store8 offset=4
                            local.get 1
                            local.get 0
                            i32.load offset=13 align=1
                            i32.store offset=409 align=1
                            local.get 1
                            local.get 0
                            i64.load offset=5 align=1
                            i64.store offset=401 align=1
                            local.get 1
                            local.get 0
                            i32.load offset=17 align=1
                            i32.store offset=413 align=1
                            local.get 1
                            local.get 0
                            i32.load16_u offset=21 align=1
                            i32.store16 offset=417 align=1
                            local.get 1
                            local.get 0
                            i32.load offset=23 align=1
                            i32.store offset=419 align=1
                            local.get 0
                            i32.const 1809768
                            i32.store
                            br 3 (;@9;)
                          end
                          local.get 1
                          local.get 0
                          v128.load offset=4 align=4
                          v128.store offset=400 align=4
                          local.get 1
                          local.get 0
                          v128.load offset=20 align=4
                          v128.store offset=416 align=4
                        end
                        local.get 0
                        i32.const 1809768
                        i32.store
                        br 1 (;@9;)
                      end
                      local.get 0
                      i32.const 1809768
                      i32.store
                      local.get 0
                      i32.load8_u offset=4
                      i32.const 2
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=28
                      local.tee 0
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=8
                      call $fn_222
                      local.get 0
                      i32.load offset=4
                      call $fn_222
                      local.get 0
                      call $fn_222
                    end
                    block  ;; label = @9
                      local.get 3
                      i32.const 12
                      i32.add
                      i32.const 54224
                      i32.const 75895
                      call $fn_482
                      local.tee 0
                      i32.const 1856860
                      i32.load
                      local.tee 1
                      i32.const 432
                      i32.add
                      i32.ne
                      if  ;; label = @10
                        block  ;; label = @11
                          local.get 1
                          i32.load8_u offset=436
                          i32.const 2
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 1
                          i32.load offset=460
                          local.tee 2
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 2
                          i32.load offset=8
                          call $fn_222
                          local.get 2
                          i32.load offset=4
                          call $fn_222
                          local.get 2
                          call $fn_222
                        end
                        local.get 1
                        i32.const 0
                        i32.store8 offset=436
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 0
                              i32.load8_u offset=4
                              br_table 2 (;@11;) 1 (;@12;) 0 (;@13;) 5 (;@8;)
                            end
                            local.get 0
                            i32.load offset=28
                            local.set 2
                            local.get 1
                            i32.const 2
                            i32.store8 offset=436
                            local.get 1
                            local.get 2
                            i32.store offset=460
                            local.get 0
                            i32.const 0
                            i32.store8 offset=4
                            local.get 1
                            local.get 0
                            i32.load offset=13 align=1
                            i32.store offset=445 align=1
                            local.get 1
                            local.get 0
                            i64.load offset=5 align=1
                            i64.store offset=437 align=1
                            local.get 1
                            local.get 0
                            i32.load offset=17 align=1
                            i32.store offset=449 align=1
                            local.get 1
                            local.get 0
                            i32.load16_u offset=21 align=1
                            i32.store16 offset=453 align=1
                            local.get 1
                            local.get 0
                            i32.load offset=23 align=1
                            i32.store offset=455 align=1
                            local.get 0
                            i32.const 1809768
                            i32.store
                            br 3 (;@9;)
                          end
                          local.get 1
                          local.get 0
                          v128.load offset=4 align=4
                          v128.store offset=436 align=4
                          local.get 1
                          local.get 0
                          v128.load offset=20 align=4
                          v128.store offset=452 align=4
                        end
                        local.get 0
                        i32.const 1809768
                        i32.store
                        br 1 (;@9;)
                      end
                      local.get 0
                      i32.const 1809768
                      i32.store
                      local.get 0
                      i32.load8_u offset=4
                      i32.const 2
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=28
                      local.tee 0
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=8
                      call $fn_222
                      local.get 0
                      i32.load offset=4
                      call $fn_222
                      local.get 0
                      call $fn_222
                    end
                    block  ;; label = @9
                      local.get 3
                      i32.const 12
                      i32.add
                      i32.const 54224
                      i32.const 70945
                      call $fn_482
                      local.tee 0
                      i32.const 1856860
                      i32.load
                      local.tee 1
                      i32.const 468
                      i32.add
                      i32.ne
                      if  ;; label = @10
                        block  ;; label = @11
                          local.get 1
                          i32.load8_u offset=472
                          i32.const 2
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 1
                          i32.load offset=496
                          local.tee 2
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 2
                          i32.load offset=8
                          call $fn_222
                          local.get 2
                          i32.load offset=4
                          call $fn_222
                          local.get 2
                          call $fn_222
                        end
                        local.get 1
                        i32.const 0
                        i32.store8 offset=472
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 0
                              i32.load8_u offset=4
                              br_table 2 (;@11;) 1 (;@12;) 0 (;@13;) 5 (;@8;)
                            end
                            local.get 0
                            i32.load offset=28
                            local.set 2
                            local.get 1
                            i32.const 2
                            i32.store8 offset=472
                            local.get 1
                            local.get 2
                            i32.store offset=496
                            local.get 0
                            i32.const 0
                            i32.store8 offset=4
                            local.get 1
                            local.get 0
                            i32.load offset=13 align=1
                            i32.store offset=481 align=1
                            local.get 1
                            local.get 0
                            i64.load offset=5 align=1
                            i64.store offset=473 align=1
                            local.get 1
                            local.get 0
                            i32.load offset=17 align=1
                            i32.store offset=485 align=1
                            local.get 1
                            local.get 0
                            i32.load16_u offset=21 align=1
                            i32.store16 offset=489 align=1
                            local.get 1
                            local.get 0
                            i32.load offset=23 align=1
                            i32.store offset=491 align=1
                            local.get 0
                            i32.const 1809768
                            i32.store
                            br 3 (;@9;)
                          end
                          local.get 1
                          local.get 0
                          v128.load offset=4 align=4
                          v128.store offset=472 align=4
                          local.get 1
                          local.get 0
                          v128.load offset=20 align=4
                          v128.store offset=488 align=4
                        end
                        local.get 0
                        i32.const 1809768
                        i32.store
                        br 1 (;@9;)
                      end
                      local.get 0
                      i32.const 1809768
                      i32.store
                      local.get 0
                      i32.load8_u offset=4
                      i32.const 2
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=28
                      local.tee 0
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=8
                      call $fn_222
                      local.get 0
                      i32.load offset=4
                      call $fn_222
                      local.get 0
                      call $fn_222
                    end
                    block  ;; label = @9
                      local.get 3
                      i32.const 12
                      i32.add
                      i32.const 49509
                      i32.const 79620
                      call $fn_482
                      local.tee 0
                      i32.const 1856860
                      i32.load
                      local.tee 1
                      i32.const 504
                      i32.add
                      i32.ne
                      if  ;; label = @10
                        block  ;; label = @11
                          local.get 1
                          i32.load8_u offset=508
                          i32.const 2
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 1
                          i32.load offset=532
                          local.tee 2
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 2
                          i32.load offset=8
                          call $fn_222
                          local.get 2
                          i32.load offset=4
                          call $fn_222
                          local.get 2
                          call $fn_222
                        end
                        local.get 1
                        i32.const 0
                        i32.store8 offset=508
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 0
                              i32.load8_u offset=4
                              br_table 2 (;@11;) 1 (;@12;) 0 (;@13;) 5 (;@8;)
                            end
                            local.get 0
                            i32.load offset=28
                            local.set 2
                            local.get 1
                            i32.const 2
                            i32.store8 offset=508
                            local.get 1
                            local.get 2
                            i32.store offset=532
                            local.get 0
                            i32.const 0
                            i32.store8 offset=4
                            local.get 1
                            local.get 0
                            i32.load offset=13 align=1
                            i32.store offset=517 align=1
                            local.get 1
                            local.get 0
                            i64.load offset=5 align=1
                            i64.store offset=509 align=1
                            local.get 1
                            local.get 0
                            i32.load offset=17 align=1
                            i32.store offset=521 align=1
                            local.get 1
                            local.get 0
                            i32.load16_u offset=21 align=1
                            i32.store16 offset=525 align=1
                            local.get 1
                            local.get 0
                            i32.load offset=23 align=1
                            i32.store offset=527 align=1
                            local.get 0
                            i32.const 1809768
                            i32.store
                            br 3 (;@9;)
                          end
                          local.get 1
                          local.get 0
                          v128.load offset=4 align=4
                          v128.store offset=508 align=4
                          local.get 1
                          local.get 0
                          v128.load offset=20 align=4
                          v128.store offset=524 align=4
                        end
                        local.get 0
                        i32.const 1809768
                        i32.store
                        br 1 (;@9;)
                      end
                      local.get 0
                      i32.const 1809768
                      i32.store
                      local.get 0
                      i32.load8_u offset=4
                      i32.const 2
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=28
                      local.tee 0
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=8
                      call $fn_222
                      local.get 0
                      i32.load offset=4
                      call $fn_222
                      local.get 0
                      call $fn_222
                    end
                    block  ;; label = @9
                      local.get 3
                      i32.const 12
                      i32.add
                      i32.const 49509
                      i32.const 71989
                      call $fn_482
                      local.tee 0
                      i32.const 1856860
                      i32.load
                      local.tee 1
                      i32.const 540
                      i32.add
                      i32.ne
                      if  ;; label = @10
                        block  ;; label = @11
                          local.get 1
                          i32.load8_u offset=544
                          i32.const 2
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 1
                          i32.load offset=568
                          local.tee 2
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 2
                          i32.load offset=8
                          call $fn_222
                          local.get 2
                          i32.load offset=4
                          call $fn_222
                          local.get 2
                          call $fn_222
                        end
                        local.get 1
                        i32.const 0
                        i32.store8 offset=544
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 0
                              i32.load8_u offset=4
                              br_table 2 (;@11;) 1 (;@12;) 0 (;@13;) 5 (;@8;)
                            end
                            local.get 0
                            i32.load offset=28
                            local.set 2
                            local.get 1
                            i32.const 2
                            i32.store8 offset=544
                            local.get 1
                            local.get 2
                            i32.store offset=568
                            local.get 0
                            i32.const 0
                            i32.store8 offset=4
                            local.get 1
                            local.get 0
                            i32.load offset=13 align=1
                            i32.store offset=553 align=1
                            local.get 1
                            local.get 0
                            i64.load offset=5 align=1
                            i64.store offset=545 align=1
                            local.get 1
                            local.get 0
                            i32.load offset=17 align=1
                            i32.store offset=557 align=1
                            local.get 1
                            local.get 0
                            i32.load16_u offset=21 align=1
                            i32.store16 offset=561 align=1
                            local.get 1
                            local.get 0
                            i32.load offset=23 align=1
                            i32.store offset=563 align=1
                            local.get 0
                            i32.const 1809768
                            i32.store
                            br 3 (;@9;)
                          end
                          local.get 1
                          local.get 0
                          v128.load offset=4 align=4
                          v128.store offset=544 align=4
                          local.get 1
                          local.get 0
                          v128.load offset=20 align=4
                          v128.store offset=560 align=4
                        end
                        local.get 0
                        i32.const 1809768
                        i32.store
                        br 1 (;@9;)
                      end
                      local.get 0
                      i32.const 1809768
                      i32.store
                      local.get 0
                      i32.load8_u offset=4
                      i32.const 2
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=28
                      local.tee 0
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=8
                      call $fn_222
                      local.get 0
                      i32.load offset=4
                      call $fn_222
                      local.get 0
                      call $fn_222
                    end
                    block  ;; label = @9
                      local.get 3
                      i32.const 12
                      i32.add
                      i32.const 49509
                      i32.const 79937
                      call $fn_482
                      local.tee 0
                      i32.const 1856860
                      i32.load
                      local.tee 1
                      i32.const 576
                      i32.add
                      i32.ne
                      if  ;; label = @10
                        block  ;; label = @11
                          local.get 1
                          i32.load8_u offset=580
                          i32.const 2
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 1
                          i32.load offset=604
                          local.tee 2
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 2
                          i32.load offset=8
                          call $fn_222
                          local.get 2
                          i32.load offset=4
                          call $fn_222
                          local.get 2
                          call $fn_222
                        end
                        local.get 1
                        i32.const 0
                        i32.store8 offset=580
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 0
                              i32.load8_u offset=4
                              br_table 2 (;@11;) 1 (;@12;) 0 (;@13;) 5 (;@8;)
                            end
                            local.get 0
                            i32.load offset=28
                            local.set 2
                            local.get 1
                            i32.const 2
                            i32.store8 offset=580
                            local.get 1
                            local.get 2
                            i32.store offset=604
                            local.get 0
                            i32.const 0
                            i32.store8 offset=4
                            local.get 1
                            local.get 0
                            i32.load offset=13 align=1
                            i32.store offset=589 align=1
                            local.get 1
                            local.get 0
                            i64.load offset=5 align=1
                            i64.store offset=581 align=1
                            local.get 1
                            local.get 0
                            i32.load offset=17 align=1
                            i32.store offset=593 align=1
                            local.get 1
                            local.get 0
                            i32.load16_u offset=21 align=1
                            i32.store16 offset=597 align=1
                            local.get 1
                            local.get 0
                            i32.load offset=23 align=1
                            i32.store offset=599 align=1
                            local.get 0
                            i32.const 1809768
                            i32.store
                            br 3 (;@9;)
                          end
                          local.get 1
                          local.get 0
                          v128.load offset=4 align=4
                          v128.store offset=580 align=4
                          local.get 1
                          local.get 0
                          v128.load offset=20 align=4
                          v128.store offset=596 align=4
                        end
                        local.get 0
                        i32.const 1809768
                        i32.store
                        br 1 (;@9;)
                      end
                      local.get 0
                      i32.const 1809768
                      i32.store
                      local.get 0
                      i32.load8_u offset=4
                      i32.const 2
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=28
                      local.tee 0
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=8
                      call $fn_222
                      local.get 0
                      i32.load offset=4
                      call $fn_222
                      local.get 0
                      call $fn_222
                    end
                    local.get 3
                    i32.const 12
                    i32.add
                    i32.const 39519
                    i32.const 79937
                    call $fn_482
                    local.tee 0
                    i32.const 1856860
                    i32.load
                    local.tee 1
                    i32.const 612
                    i32.add
                    i32.eq
                    br_if 3 (;@5;)
                    block  ;; label = @9
                      local.get 1
                      i32.load8_u offset=616
                      i32.const 2
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 1
                      i32.load offset=640
                      local.tee 2
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 2
                      i32.load offset=8
                      call $fn_222
                      local.get 2
                      i32.load offset=4
                      call $fn_222
                      local.get 2
                      call $fn_222
                    end
                    local.get 1
                    i32.const 0
                    i32.store8 offset=616
                    block  ;; label = @9
                      local.get 0
                      i32.load8_u offset=4
                      br_table 3 (;@6;) 2 (;@7;) 0 (;@9;) 1 (;@8;)
                    end
                    local.get 0
                    i32.load offset=28
                    local.set 2
                    local.get 1
                    i32.const 2
                    i32.store8 offset=616
                    local.get 1
                    local.get 2
                    i32.store offset=640
                    local.get 0
                    i32.const 0
                    i32.store8 offset=4
                    local.get 1
                    local.get 0
                    i32.load offset=13 align=1
                    i32.store offset=625 align=1
                    local.get 1
                    local.get 0
                    i64.load offset=5 align=1
                    i64.store offset=617 align=1
                    local.get 1
                    local.get 0
                    i32.load offset=17 align=1
                    i32.store offset=629 align=1
                    local.get 1
                    local.get 0
                    i32.load16_u offset=21 align=1
                    i32.store16 offset=633 align=1
                    local.get 1
                    local.get 0
                    i32.load offset=23 align=1
                    i32.store offset=635 align=1
                    local.get 0
                    i32.const 1809768
                    i32.store
                    br 4 (;@4;)
                  end
                  call $fn_225
                  unreachable
                end
                local.get 1
                local.get 0
                v128.load offset=4 align=4
                v128.store offset=616 align=4
                local.get 1
                local.get 0
                v128.load offset=20 align=4
                v128.store offset=632 align=4
              end
              local.get 0
              i32.const 1809768
              i32.store
              br 1 (;@4;)
            end
            local.get 0
            i32.const 1809768
            i32.store
            local.get 0
            i32.load8_u offset=4
            i32.const 2
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=28
            local.tee 0
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=8
            call $fn_222
            local.get 0
            i32.load offset=4
            call $fn_222
            local.get 0
            call $fn_222
          end
          i32.const 0
          br 1 (;@2;)
        end
        i32.const 1856860
        i32.const 0
        i32.store
        i32.const 7
      end
      i32.store
      i32.const 1856424
      i32.load
      drop
      i32.const 1856920
      i32.const 2
      i32.atomic.store
      i32.const 1856432
      i32.load
      drop
    end
    i32.const 1856860
    i32.load
    local.set 0
    local.get 3
    i32.const 48
    i32.add
    global.set 0
    i32.const 648
    i32.const 0
    local.get 0
    select
    local.get 0
    i32.add)
  ;; Function 1328
  (func $fn_1328 (type 2) (param i32 i32)
    (local i32)
    local.get 0
    local.get 1
    i32.ne
    if  ;; label = @1
      local.get 1
      i32.const 4
      i32.add
      local.set 2
      block  ;; label = @2
        local.get 0
        i32.const 4
        i32.add
        local.tee 1
        i32.load8_u
        i32.const 2
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=28
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=8
        call $fn_222
        local.get 0
        i32.load offset=4
        call $fn_222
        local.get 0
        call $fn_222
      end
      local.get 1
      i32.const 0
      i32.store8
      local.get 1
      local.get 2
      call $fn_1478
    end)
  ;; Function 1329
  ;; Public source: ures_getString | third_party/externals/icu/source/common/uresbund.cpp | match: exact
  (func $fn_1329 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 2
      if  ;; label = @2
        local.get 2
        i32.load
        i32.const 0
        i32.gt_s
        br_if 1 (;@1;)
        local.get 2
        local.get 0
        if (result i32)  ;; label = @3
          local.get 0
          i32.load offset=4
          i32.const 20
          i32.add
          local.get 0
          i32.load offset=88
          local.get 1
          call $fn_1104
          local.tee 3
          br_if 2 (;@1;)
          i32.const 17
        else
          i32.const 1
        end
        i32.store
      end
      i32.const 0
      local.set 3
    end
    local.get 3)
  ;; Function 1330
  ;; Public source: icu::LSR::deleteOwned() | third_party/externals/icu/source/common/lsr.cpp | match: exact
  (func $fn_1330 (type 0) (param i32)
    local.get 0
    i32.load offset=12
    call $fn_214)
  ;; Function 1331
  (func $fn_1331 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load offset=4
    local.set 4
    block  ;; label = @1
      local.get 0
      i32.load offset=20
      if  ;; label = @2
        i32.const -1
        local.set 5
        local.get 4
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        loop  ;; label = @3
          local.get 0
          i32.load offset=20
          local.set 6
          local.get 3
          local.get 1
          i32.store offset=12
          local.get 3
          local.get 0
          i32.load offset=12
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 4
          i32.store offset=8
          local.get 3
          local.get 1
          i32.store offset=4
          local.get 3
          local.get 4
          i32.store
          local.get 3
          i32.const 4
          i32.add
          local.get 3
          local.get 6
          call_indirect (type 3)
          if  ;; label = @4
            local.get 2
            local.set 5
            br 3 (;@1;)
          end
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          local.get 0
          i32.load offset=4
          i32.lt_s
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      i32.const -1
      local.set 5
      local.get 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.set 0
      loop  ;; label = @2
        local.get 0
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.get 1
        i32.eq
        if  ;; label = @3
          local.get 2
          local.set 5
          br 2 (;@1;)
        end
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 5)
  ;; Function 1332
  ;; Public source: icu::UVector::addElement(void*, UErrorCode&) | third_party/externals/icu/source/common/uvector.cpp | match: exact
  (func $fn_1332 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.load
      i32.const 0
      i32.le_s
      if  ;; label = @2
        local.get 0
        i32.load offset=4
        local.tee 3
        i32.const -2
        i32.le_s
        if  ;; label = @3
          br 2 (;@1;)
        end
        local.get 3
        i32.const 1
        i32.add
        local.set 5
        block  ;; label = @3
          local.get 3
          local.get 0
          i32.load offset=8
          local.tee 4
          i32.lt_s
          if  ;; label = @4
            local.get 0
            i32.load offset=12
            local.set 4
            br 1 (;@3;)
          end
          local.get 4
          i32.const 1073741824
          i32.ge_s
          if  ;; label = @4
            br 3 (;@1;)
          end
          local.get 4
          i32.const 1
          i32.shl
          local.tee 3
          local.get 5
          local.get 3
          local.get 5
          i32.gt_s
          select
          local.tee 3
          i32.const 536870912
          i32.ge_u
          if  ;; label = @4
            br 3 (;@1;)
          end
          local.get 0
          i32.load offset=12
          local.get 3
          i32.const 2
          i32.shl
          call $fn_491
          local.tee 4
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.const 7
            i32.store
            return
          end
          local.get 0
          local.get 3
          i32.store offset=8
          local.get 0
          local.get 4
          i32.store offset=12
          local.get 0
          i32.load offset=4
          local.tee 3
          i32.const 1
          i32.add
          local.set 5
        end
        local.get 0
        local.get 5
        i32.store offset=4
        local.get 4
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.get 1
        i32.store
      end
      return
    end
    local.get 2
    i32.const 1
    i32.store)
  ;; Function 1333
  (func $fn_1333 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.const 128
      i32.lt_u
      br_if 0 (;@1;)
      i32.const 4095
      i32.const 65535
      local.get 0
      i32.load8_u offset=22
      local.tee 2
      select
      local.get 1
      i32.ge_u
      if  ;; label = @2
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
        local.set 1
        br 1 (;@1;)
      end
      local.get 1
      i32.const 1114111
      i32.le_u
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        local.get 1
        i32.le_s
        if  ;; label = @3
          local.get 0
          i32.load offset=12
          i32.const 2
          i32.sub
          local.set 1
          br 2 (;@1;)
        end
        local.get 0
        i32.load
        local.tee 3
        local.get 1
        i32.const 8
        i32.shr_u
        i32.const 62
        i32.and
        i32.add
        local.get 3
        local.get 1
        i32.const 13
        i32.shr_u
        i32.const 524286
        i32.and
        i32.add
        i32.const 128
        i32.const 2040
        local.get 2
        select
        i32.add
        i32.load16_u
        i32.const 1
        i32.shl
        i32.add
        i32.load16_s
        local.tee 6
        i32.const 65535
        i32.and
        local.set 2
        local.get 1
        i32.const 4
        i32.shr_u
        local.tee 4
        i32.const 31
        i32.and
        local.set 5
        block (result i32)  ;; label = @3
          local.get 6
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            local.get 3
            local.get 5
            i32.const 1
            i32.shl
            i32.add
            local.get 2
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
            br 1 (;@3;)
          end
          local.get 3
          local.get 2
          i32.const 32767
          i32.and
          i32.const 1
          i32.shl
          i32.add
          local.get 4
          i32.const 24
          i32.and
          i32.const 1
          i32.shl
          i32.add
          local.get 5
          i32.const 2
          i32.shr_u
          i32.const 6
          i32.and
          i32.add
          local.tee 3
          i32.load16_u
          local.get 4
          i32.const 7
          i32.and
          i32.const 1
          i32.shl
          local.tee 2
          i32.const 2
          i32.add
          i32.shl
          i32.const 196608
          i32.and
          local.get 2
          local.get 3
          i32.add
          i32.load16_u offset=2
          i32.or
        end
        local.get 1
        i32.const 15
        i32.and
        i32.add
        local.set 1
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=12
      i32.const 1
      i32.sub
      local.set 1
    end
    local.get 0
    i32.load offset=4
    local.set 3
    i32.const -1
    local.set 2
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load8_u offset=23
            br_table 0 (;@4;) 1 (;@3;) 2 (;@2;) 3 (;@1;)
          end
          local.get 3
          local.get 1
          i32.const 1
          i32.shl
          i32.add
          i32.load16_u
          return
        end
        local.get 3
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        i32.load
        return
      end
      local.get 1
      local.get 3
      i32.add
      i32.load8_u
      local.set 2
    end
    local.get 2)
  ;; Function 1334
  ;; Public source: SkTextBlob::operator new(unsigned long, void*) | src/core/SkTextBlob.cpp | match: likely
  ;; Initial table slot: 3797, 4202, 9108, 9146
  (func $fn_1334 (type 3) (param i32 i32) (result i32)
    local.get 1)
  ;; Function 1335
  ;; Public source: icu::UnicodeString::moveIndex32(int, int) const | third_party/externals/icu/source/common/unistr.cpp | match: likely
  (func $fn_1335 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 1
    local.get 0
    i32.load offset=8
    local.get 0
    i32.load16_u offset=4
    local.tee 4
    i32.extend16_s
    local.tee 3
    i32.const 5
    i32.shr_s
    local.get 3
    i32.const 0
    i32.lt_s
    select
    local.tee 5
    local.get 1
    local.get 5
    i32.lt_s
    select
    local.tee 3
    i32.const 0
    local.get 1
    i32.const 0
    i32.ge_s
    select
    local.set 1
    local.get 0
    i32.const 6
    i32.add
    local.get 0
    i32.load offset=16
    local.get 4
    i32.const 2
    i32.and
    select
    local.set 4
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 5
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          loop  ;; label = @4
            local.get 4
            local.get 1
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
            local.tee 6
            i32.eqz
            local.get 1
            local.get 5
            i32.ge_s
            i32.and
            br_if 3 (;@1;)
            local.get 2
            local.set 3
            local.get 1
            i32.const 1
            i32.add
            local.set 0
            block (result i32)  ;; label = @5
              local.get 0
              local.get 6
              i32.const 64512
              i32.and
              i32.const 55296
              i32.ne
              br_if 0 (;@5;)
              drop
              local.get 0
              local.get 0
              local.get 5
              i32.eq
              br_if 0 (;@5;)
              drop
              local.get 1
              i32.const 2
              i32.add
              local.get 0
              local.get 4
              local.get 0
              i32.const 1
              i32.shl
              i32.add
              i32.load16_u
              i32.const 64512
              i32.and
              i32.const 56320
              i32.eq
              select
            end
            local.set 1
            local.get 3
            i32.const 1
            i32.sub
            local.set 2
            local.get 3
            i32.const 1
            i32.gt_s
            br_if 0 (;@4;)
            br 3 (;@1;)
          end
          unreachable
        end
        loop  ;; label = @3
          local.get 1
          local.get 5
          i32.ge_s
          br_if 2 (;@1;)
          local.get 2
          local.set 3
          local.get 1
          i32.const 1
          i32.add
          local.set 0
          block (result i32)  ;; label = @4
            local.get 0
            local.get 4
            local.get 1
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
            i32.const 64512
            i32.and
            i32.const 55296
            i32.ne
            br_if 0 (;@4;)
            drop
            local.get 0
            local.get 0
            local.get 5
            i32.eq
            br_if 0 (;@4;)
            drop
            local.get 1
            i32.const 2
            i32.add
            local.get 0
            local.get 4
            local.get 0
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
            i32.const 64512
            i32.and
            i32.const 56320
            i32.eq
            select
          end
          local.set 1
          local.get 3
          i32.const 1
          i32.sub
          local.set 2
          local.get 3
          i32.const 1
          i32.gt_s
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 4
      i32.const 4
      i32.sub
      local.set 5
      i32.const 0
      local.get 2
      i32.sub
      local.set 2
      local.get 3
      local.set 1
      loop  ;; label = @2
        block (result i32)  ;; label = @3
          local.get 4
          local.get 1
          i32.const 1
          i32.sub
          local.tee 0
          i32.const 1
          i32.shl
          i32.add
          i32.load16_u
          i32.const 64512
          i32.and
          i32.const 56320
          i32.ne
          if  ;; label = @4
            local.get 0
            br 1 (;@3;)
          end
          local.get 0
          local.get 1
          i32.const 2
          i32.lt_u
          br_if 0 (;@3;)
          drop
          local.get 1
          i32.const 2
          i32.sub
          local.get 0
          local.get 5
          local.get 1
          i32.const 1
          i32.shl
          i32.add
          i32.load16_u
          i32.const 64512
          i32.and
          i32.const 55296
          i32.eq
          select
        end
        local.set 1
        local.get 2
        i32.const 2
        i32.lt_s
        br_if 1 (;@1;)
        local.get 2
        i32.const 1
        i32.sub
        local.set 2
        local.get 1
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
      end
    end
    local.get 1)
  ;; Function 1336
  (func $fn_1336 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 9
    global.set 0
    block (result i32)  ;; label = @1
      i32.const 0
      local.get 0
      i32.load16_u offset=4
      local.tee 5
      i32.const 17
      i32.and
      br_if 0 (;@1;)
      drop
      i32.const 29
      local.get 0
      i32.load offset=12
      local.get 5
      i32.const 2
      i32.and
      select
      local.get 1
      local.get 1
      i32.const -1
      i32.eq
      select
      local.set 6
      block  ;; label = @2
        local.get 5
        i32.const 8
        i32.and
        br_if 0 (;@2;)
        local.get 5
        i32.const 4
        i32.and
        if  ;; label = @3
          local.get 0
          i32.load offset=16
          i32.const 4
          i32.sub
          i32.atomic.load
          i32.const 1
          i32.gt_s
          br_if 1 (;@2;)
        end
        i32.const 1
        local.get 6
        i32.const 29
        local.get 0
        i32.load offset=12
        local.get 5
        i32.const 2
        i32.and
        select
        i32.le_s
        br_if 1 (;@1;)
        drop
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              block (result i32)  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 2
                            i32.const 0
                            i32.lt_s
                            if  ;; label = @13
                              local.get 0
                              i32.load16_u offset=4
                              local.set 5
                              local.get 6
                              local.set 2
                              br 1 (;@12;)
                            end
                            block  ;; label = @13
                              local.get 2
                              i32.const 30
                              i32.lt_u
                              br_if 0 (;@13;)
                              i32.const 29
                              local.set 1
                              local.get 6
                              i32.const 29
                              i32.gt_s
                              br_if 0 (;@13;)
                              local.get 0
                              i32.load16_u offset=4
                              local.set 5
                              br 2 (;@11;)
                            end
                            local.get 0
                            i32.load16_u offset=4
                            local.set 5
                            local.get 2
                            local.get 6
                            i32.ge_s
                            br_if 0 (;@12;)
                            block  ;; label = @13
                              local.get 5
                              i32.const 4
                              i32.and
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 0
                              i32.load offset=16
                              i32.const 4
                              i32.sub
                              i32.const 1
                              i32.atomic.rmw.sub
                              i32.const 1
                              i32.ne
                              br_if 0 (;@13;)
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
                            i32.const 0
                            br 11 (;@1;)
                          end
                          local.get 2
                          i32.const 2147483638
                          i32.ge_s
                          br_if 1 (;@10;)
                          local.get 2
                          local.set 1
                        end
                        i32.const 0
                        local.set 2
                        local.get 0
                        i32.load offset=8
                        local.get 5
                        i32.extend16_s
                        local.tee 7
                        i32.const 5
                        i32.shr_s
                        local.get 7
                        i32.const 0
                        i32.lt_s
                        select
                        local.set 7
                        local.get 5
                        i32.const 2
                        i32.and
                        local.tee 10
                        i32.eqz
                        br_if 1 (;@9;)
                        local.get 3
                        i32.eqz
                        br_if 2 (;@8;)
                        local.get 1
                        i32.const 30
                        i32.lt_s
                        br_if 2 (;@8;)
                        local.get 9
                        local.set 2
                        local.get 7
                        i32.const 0
                        i32.le_s
                        br_if 3 (;@7;)
                        local.get 7
                        i32.const 1
                        i32.shl
                        local.tee 8
                        i32.eqz
                        br_if 3 (;@7;)
                        local.get 2
                        local.get 0
                        i32.const 6
                        i32.add
                        local.get 8
                        memory.copy
                        br 3 (;@7;)
                      end
                      block  ;; label = @10
                        local.get 5
                        i32.const 4
                        i32.and
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 0
                        i32.load offset=16
                        i32.const 4
                        i32.sub
                        i32.const 1
                        i32.atomic.rmw.sub
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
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
                      i32.const 0
                      br 8 (;@1;)
                    end
                    local.get 0
                    i32.load offset=16
                    local.set 2
                  end
                  local.get 1
                  i32.const 30
                  i32.ge_s
                  br_if 0 (;@7;)
                  i32.const 2
                  br 1 (;@6;)
                end
                local.get 1
                i32.const 1
                i32.shl
                i32.const 21
                i32.add
                i32.const -16
                i32.and
                local.tee 11
                call $fn_228
                local.tee 8
                if  ;; label = @7
                  local.get 8
                  i32.const 1
                  i32.store
                  local.get 0
                  local.get 8
                  i32.const 4
                  i32.add
                  i32.store offset=16
                  local.get 0
                  local.get 11
                  i32.const 4
                  i32.sub
                  i32.const 1
                  i32.shr_u
                  i32.store offset=12
                  i32.const 4
                  br 1 (;@6;)
                end
                local.get 0
                i32.const 1
                i32.store16 offset=4
                local.get 0
                i64.const 0
                i64.store offset=12 align=4
                local.get 1
                local.get 6
                i32.le_s
                br_if 2 (;@4;)
                i32.const 2
                local.get 6
                i32.const 30
                i32.lt_s
                br_if 0 (;@6;)
                drop
                local.get 6
                i32.const 1
                i32.shl
                i32.const 21
                i32.add
                i32.const -16
                i32.and
                local.tee 6
                call $fn_228
                local.tee 1
                i32.eqz
                br_if 1 (;@5;)
                local.get 1
                i32.const 1
                i32.store
                local.get 0
                local.get 1
                i32.const 4
                i32.add
                i32.store offset=16
                local.get 0
                local.get 6
                i32.const 4
                i32.sub
                i32.const 1
                i32.shr_u
                i32.store offset=12
                i32.const 4
              end
              local.tee 1
              i32.store16 offset=4
              block  ;; label = @6
                local.get 3
                if  ;; label = @7
                  i32.const 29
                  local.get 0
                  i32.load offset=12
                  local.get 1
                  i32.const 2
                  i32.and
                  local.tee 6
                  select
                  local.tee 3
                  local.get 7
                  local.get 3
                  local.get 7
                  i32.lt_s
                  select
                  local.set 3
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      if  ;; label = @10
                        local.get 3
                        i32.const 0
                        i32.le_s
                        br_if 1 (;@9;)
                        local.get 3
                        i32.const 1
                        i32.shl
                        local.tee 1
                        if  ;; label = @11
                          local.get 0
                          i32.const 6
                          i32.add
                          local.get 0
                          i32.load offset=16
                          local.get 6
                          select
                          local.get 2
                          local.get 1
                          memory.copy
                        end
                        local.get 0
                        i32.load16_u offset=4
                        local.set 1
                      end
                      local.get 3
                      i32.const 1023
                      i32.gt_s
                      br_if 1 (;@8;)
                    end
                    local.get 0
                    local.get 1
                    i32.const 31
                    i32.and
                    local.get 3
                    i32.const 5
                    i32.shl
                    i32.or
                    i32.store16 offset=4
                    br 2 (;@6;)
                  end
                  local.get 0
                  local.get 3
                  i32.store offset=8
                  local.get 0
                  local.get 1
                  i32.const 65504
                  i32.or
                  i32.store16 offset=4
                  br 1 (;@6;)
                end
                local.get 0
                local.get 1
                i32.store16 offset=4
              end
              local.get 5
              i32.const 4
              i32.and
              i32.eqz
              br_if 3 (;@2;)
              local.get 2
              i32.const 4
              i32.sub
              local.tee 0
              i32.const 1
              i32.atomic.rmw.sub
              i32.const 1
              i32.ne
              br_if 3 (;@2;)
              local.get 4
              br_if 2 (;@3;)
              local.get 0
              call $fn_214
              br 3 (;@2;)
            end
            local.get 0
            i64.const 0
            i64.store offset=12 align=4
          end
          i32.const 0
          local.set 1
          local.get 10
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 2
            i32.store offset=16
            local.get 2
            local.set 1
          end
          local.get 0
          local.get 5
          i32.store16 offset=4
          block  ;; label = @4
            local.get 5
            i32.const 4
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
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
          local.get 0
          i32.const 1
          i32.store16 offset=4
          local.get 0
          i64.const 0
          i64.store offset=12 align=4
          i32.const 0
          br 2 (;@1;)
        end
        local.get 4
        local.get 0
        i32.store
      end
      i32.const 1
    end
    local.get 9
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 1337
  ;; Public source: icu::CharString::appendInvariantChars(icu::UnicodeString const&, UErrorCode&) | third_party/externals/icu/source/common/charstr.cpp | match: exact
  (func $fn_1337 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 1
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
      local.get 1
      i32.const 6
      i32.add
      local.get 4
      i32.const 2
      i32.and
      br_if 0 (;@1;)
      drop
      local.get 1
      i32.load offset=16
    end
    local.set 3
    block  ;; label = @1
      local.get 2
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 3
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
      call $fn_2457
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 26
        i32.store
        local.get 0
        return
      end
      local.get 0
      local.get 1
      local.get 0
      i32.load offset=52
      i32.add
      i32.const 1
      i32.add
      i32.const 0
      local.get 2
      call $fn_1719
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load
      local.get 0
      i32.load offset=52
      i32.add
      local.get 1
      call $fn_1489
      local.get 0
      local.get 0
      i32.load offset=52
      local.get 1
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
    local.get 0)
  ;; Function 1338
  (func $fn_1338 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.const 192
            i32.and
            i32.const 128
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            i32.load
            local.tee 6
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 0
            local.get 6
            i32.const 1
            i32.sub
            local.tee 5
            i32.add
            i32.load8_u
            local.tee 4
            i32.const 62
            i32.add
            i32.const 255
            i32.and
            i32.const 50
            i32.le_u
            if  ;; label = @5
              local.get 4
              i32.const 223
              i32.le_u
              if  ;; label = @6
                local.get 1
                local.get 5
                i32.store
                local.get 2
                i32.const 63
                i32.and
                local.get 4
                i32.const 6
                i32.shl
                i32.or
                i32.const 12288
                i32.sub
                return
              end
              block (result i32)  ;; label = @6
                local.get 4
                i32.const 239
                i32.le_u
                if  ;; label = @7
                  local.get 4
                  i32.const 15
                  i32.and
                  i32.const 106686
                  i32.add
                  local.set 0
                  local.get 2
                  i32.const 5
                  i32.shr_u
                  i32.const 5
                  i32.and
                  br 1 (;@6;)
                end
                local.get 2
                i32.const 4
                i32.shr_u
                i32.const 11
                i32.and
                i32.const 363992
                i32.add
                local.set 0
                local.get 4
                i32.const 7
                i32.and
              end
              local.set 2
              local.get 0
              i32.load8_u
              local.get 2
              i32.shr_u
              i32.const 1
              i32.and
              i32.eqz
              br_if 1 (;@4;)
              local.get 1
              local.get 5
              i32.store
              local.get 3
              i32.const 0
              i32.ge_s
              if  ;; label = @6
                i32.const 159
                return
              end
              br 4 (;@1;)
            end
            local.get 5
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 4
            i32.extend8_s
            i32.const -65
            i32.gt_s
            br_if 0 (;@4;)
            local.get 2
            i32.const 63
            i32.and
            local.set 7
            local.get 0
            local.get 6
            i32.const 2
            i32.sub
            local.tee 5
            i32.add
            i32.load8_u
            local.tee 2
            i32.const 32
            i32.add
            i32.const 255
            i32.and
            i32.const 20
            i32.le_u
            if  ;; label = @5
              local.get 2
              i32.const 239
              i32.le_u
              if  ;; label = @6
                local.get 2
                i32.const 15
                i32.and
                local.set 0
                local.get 3
                i32.const -2
                i32.ne
                if  ;; label = @7
                  local.get 0
                  i32.const 106686
                  i32.add
                  i32.load8_u
                  local.get 4
                  i32.const 5
                  i32.shr_u
                  i32.shr_u
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 3 (;@4;)
                  local.get 1
                  local.get 5
                  i32.store
                  local.get 4
                  i32.const 6
                  i32.shl
                  i32.const 4032
                  i32.and
                  local.get 0
                  i32.const 12
                  i32.shl
                  i32.or
                  local.get 7
                  i32.or
                  local.set 2
                  local.get 3
                  i32.const 0
                  i32.le_s
                  br_if 5 (;@2;)
                  local.get 2
                  i32.const 64976
                  i32.lt_u
                  br_if 5 (;@2;)
                  i32.const 65535
                  i32.const 65535
                  local.get 2
                  local.get 2
                  i32.const 65534
                  i32.and
                  i32.const 65534
                  i32.eq
                  select
                  local.get 2
                  i32.const 65008
                  i32.lt_u
                  select
                  return
                end
                local.get 0
                i32.eqz
                local.get 4
                i32.const 63
                i32.and
                local.tee 2
                i32.const 32
                i32.lt_u
                i32.and
                br_if 3 (;@3;)
                local.get 1
                local.get 5
                i32.store
                local.get 0
                i32.const 12
                i32.shl
                local.get 2
                i32.const 6
                i32.shl
                i32.or
                local.get 7
                i32.or
                return
              end
              local.get 4
              i32.const 4
              i32.shr_u
              i32.const 363992
              i32.add
              i32.load8_u
              local.get 2
              i32.const 7
              i32.and
              i32.shr_u
              i32.const 1
              i32.and
              i32.eqz
              br_if 1 (;@4;)
              local.get 1
              local.get 5
              i32.store
              local.get 3
              i32.const 0
              i32.ge_s
              if  ;; label = @6
                i32.const 65535
                return
              end
              br 4 (;@1;)
            end
            local.get 5
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 2
            i32.extend8_s
            i32.const -65
            i32.gt_s
            br_if 0 (;@4;)
            local.get 0
            local.get 6
            i32.const 3
            i32.sub
            local.tee 5
            i32.add
            i32.load8_u
            local.tee 0
            i32.const 16
            i32.add
            i32.const 255
            i32.and
            i32.const 4
            i32.gt_u
            br_if 0 (;@4;)
            local.get 2
            i32.const 4
            i32.shr_u
            i32.const 363992
            i32.add
            i32.load8_u
            local.get 0
            i32.const 7
            i32.and
            local.tee 0
            i32.shr_u
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            local.get 5
            i32.store
            local.get 2
            i32.const 12
            i32.shl
            i32.const 258048
            i32.and
            local.get 0
            i32.const 18
            i32.shl
            i32.or
            local.tee 0
            local.get 4
            i32.const 6
            i32.shl
            i32.const 4032
            i32.and
            local.get 7
            i32.or
            i32.or
            local.set 2
            local.get 3
            i32.const 0
            i32.le_s
            br_if 2 (;@2;)
            local.get 2
            i32.const 64976
            i32.lt_u
            br_if 2 (;@2;)
            local.get 2
            i32.const 65008
            i32.ge_u
            if  ;; label = @5
              local.get 2
              i32.const 65534
              i32.and
              i32.const 65534
              i32.ne
              br_if 3 (;@2;)
              local.get 0
              i32.const 1114111
              i32.gt_u
              br_if 3 (;@2;)
            end
            i32.const 1114111
            return
          end
          local.get 3
          i32.const 0
          i32.lt_s
          br_if 0 (;@3;)
          i32.const 21
          return
        end
        i32.const 65533
        i32.const -1
        local.get 3
        i32.const -3
        i32.eq
        select
        local.set 2
      end
      local.get 2
      return
    end
    i32.const 65533
    i32.const -1
    local.get 3
    i32.const -3
    i32.eq
    select)
  ;; Function 1339
  ;; Public source: SkReadBuffer::readSampling() | src/core/SkReadBuffer.cpp | match: exact
  (func $fn_1339 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.load
    local.set 2
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.load offset=24
                i32.const 1
                i32.sub
                i32.const 90
                i32.le_u
                if  ;; label = @7
                  local.get 1
                  i32.load8_u offset=97
                  local.set 5
                  local.get 1
                  i32.load offset=4
                  local.set 4
                  br 1 (;@6;)
                end
                local.get 1
                i32.load8_u offset=97
                local.set 5
                block  ;; label = @7
                  local.get 2
                  i32.const 3
                  i32.and
                  i32.eqz
                  local.get 1
                  i32.load offset=4
                  local.tee 4
                  local.get 2
                  i32.sub
                  i32.const 3
                  i32.gt_u
                  i32.and
                  local.tee 3
                  br_if 0 (;@7;)
                  local.get 5
                  i32.const 1
                  i32.and
                  br_if 0 (;@7;)
                  br 4 (;@3;)
                end
                local.get 3
                i32.eqz
                br_if 0 (;@6;)
                local.get 5
                i32.const 1
                i32.and
                br_if 0 (;@6;)
                local.get 2
                i32.load
                local.set 3
                local.get 1
                local.get 2
                i32.const 4
                i32.add
                local.tee 2
                i32.store
                local.get 3
                br_if 1 (;@5;)
                i32.const 0
                local.set 5
              end
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 2
                          i32.const 3
                          i32.and
                          local.tee 6
                          i32.eqz
                          local.get 4
                          local.get 2
                          i32.sub
                          local.tee 7
                          i32.const 3
                          i32.gt_u
                          i32.and
                          local.tee 8
                          i32.eqz
                          if  ;; label = @12
                            i32.const 0
                            local.set 3
                            local.get 5
                            i32.const 1
                            i32.and
                            i32.eqz
                            br_if 1 (;@11;)
                          end
                          i32.const 1
                          local.set 3
                          local.get 8
                          i32.const -1
                          i32.xor
                          local.get 5
                          i32.or
                          i32.const 1
                          i32.and
                          br_if 2 (;@9;)
                          local.get 2
                          i32.load
                          local.set 7
                          local.get 1
                          local.get 2
                          i32.const 4
                          i32.add
                          local.tee 2
                          i32.store
                          local.get 7
                          i32.const 2
                          i32.lt_u
                          br_if 1 (;@10;)
                        end
                        i32.const 1
                        local.set 5
                        local.get 1
                        i32.const 1
                        i32.store8 offset=97
                        local.get 1
                        local.get 4
                        i32.store
                        local.get 4
                        local.set 2
                        local.get 3
                        local.set 7
                      end
                      local.get 2
                      i32.const 3
                      i32.and
                      local.set 6
                      local.get 7
                      br_if 1 (;@8;)
                      local.get 4
                      local.get 2
                      i32.sub
                      local.set 7
                    end
                    local.get 6
                    i32.eqz
                    local.get 7
                    i32.const 3
                    i32.gt_u
                    i32.and
                    local.tee 3
                    local.get 5
                    i32.const 1
                    i32.and
                    i32.or
                    i32.eqz
                    br_if 2 (;@6;)
                    i32.const 0
                    local.set 6
                    local.get 3
                    i32.const -1
                    i32.xor
                    local.get 5
                    i32.or
                    i32.const 1
                    i32.and
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 2
                    local.set 3
                    br 4 (;@4;)
                  end
                  block  ;; label = @8
                    local.get 6
                    i32.eqz
                    local.get 4
                    local.get 2
                    i32.sub
                    i32.const 3
                    i32.gt_u
                    i32.and
                    local.tee 3
                    local.get 5
                    i32.or
                    i32.const 1
                    i32.and
                    i32.eqz
                    if  ;; label = @9
                      local.get 1
                      i32.const 1
                      i32.store8 offset=97
                      local.get 1
                      local.get 4
                      i32.store
                      i32.const 0
                      local.set 6
                      i32.const 0
                      local.set 4
                      br 1 (;@8;)
                    end
                    block  ;; label = @9
                      local.get 3
                      i32.const -1
                      i32.xor
                      local.get 5
                      i32.or
                      i32.const 1
                      i32.and
                      if  ;; label = @10
                        i32.const 0
                        local.set 6
                        br 1 (;@9;)
                      end
                      local.get 2
                      i32.load
                      local.set 6
                      local.get 1
                      local.get 2
                      i32.const 4
                      i32.add
                      local.tee 2
                      i32.store
                    end
                    local.get 2
                    i32.const 3
                    i32.and
                    i32.eqz
                    local.get 4
                    local.get 2
                    i32.sub
                    i32.const 3
                    i32.gt_u
                    i32.and
                    local.tee 3
                    local.get 5
                    i32.or
                    i32.const 1
                    i32.and
                    i32.eqz
                    if  ;; label = @9
                      local.get 1
                      i32.const 1
                      i32.store8 offset=97
                      local.get 1
                      local.get 4
                      i32.store
                      i32.const 0
                      local.set 4
                      br 1 (;@8;)
                    end
                    i32.const 0
                    local.set 4
                    local.get 3
                    i32.const -1
                    i32.xor
                    local.get 5
                    i32.or
                    i32.const 1
                    i32.and
                    br_if 0 (;@8;)
                    local.get 2
                    i32.load
                    local.set 4
                    local.get 1
                    local.get 2
                    i32.const 4
                    i32.add
                    i32.store
                  end
                  local.get 0
                  i64.const 0
                  i64.store offset=16 align=4
                  local.get 0
                  local.get 4
                  i32.store offset=12
                  local.get 0
                  local.get 6
                  i32.store offset=8
                  local.get 0
                  i32.const 1
                  i32.store8 offset=4
                  local.get 0
                  i32.const 0
                  i32.store
                  return
                end
                local.get 2
                i32.load
                local.set 6
                local.get 1
                local.get 2
                i32.const 4
                i32.add
                local.tee 3
                i32.store
                local.get 6
                i32.const 1
                i32.le_u
                br_if 2 (;@4;)
              end
              br 2 (;@3;)
            end
            local.get 0
            i32.const 0
            i32.store8 offset=4
            local.get 0
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=8 align=4
            local.get 0
            i32.const 1
            local.get 3
            local.get 3
            i32.const 1
            i32.le_s
            select
            i32.store
            return
          end
          local.get 3
          i32.const 3
          i32.and
          i32.eqz
          local.get 4
          local.get 3
          i32.sub
          i32.const 3
          i32.gt_u
          i32.and
          local.tee 7
          local.get 5
          i32.or
          i32.const 1
          i32.and
          if  ;; label = @4
            i32.const 0
            local.set 2
            local.get 7
            i32.const -1
            i32.xor
            local.get 5
            i32.or
            i32.const 1
            i32.and
            br_if 3 (;@1;)
            local.get 3
            i32.load
            local.set 2
            local.get 1
            local.get 3
            i32.const 4
            i32.add
            i32.store
            local.get 2
            i32.const 3
            i32.lt_u
            br_if 3 (;@1;)
          end
          local.get 1
          i32.const 1
          i32.store8 offset=97
          local.get 1
          local.get 4
          i32.store
          br 1 (;@2;)
        end
        local.get 1
        i32.const 1
        i32.store8 offset=97
        local.get 1
        local.get 4
        i32.store
        i32.const 0
        local.set 6
      end
      i32.const 0
      local.set 2
    end
    local.get 0
    local.get 2
    i32.store offset=20
    local.get 0
    local.get 6
    i32.store offset=16
    local.get 0
    i64.const 0
    i64.store offset=8 align=4
    local.get 0
    i32.const 0
    i32.store8 offset=4
    local.get 0
    i32.const 0
    i32.store)

  ;; Function 207
  ;; Public source: operator new(unsigned long) | match: likely
  ;; Inferred from instructions and callers
  ;; Initial table slot: 4873
  ;; Direct callers in the API: pencil_canvas_draw_glyphs, pencil_canvas_draw_simple_text, pencil_color_filter_make_matrix, pencil_contour_measure_get_segment, pencil_contour_measure_iter_make, pencil_font_collection_make, pencil_font_copy, pencil_font_make ...
  (func $allocate_or_abort_207 (type 1) (param $size i32) (result i32)
    local.get $size
    call $allocate_at_least_one_byte_5904
    local.tee $size
    i32.eqz
    if  ;; label = @1
      call $fn_237
      unreachable
    end
    local.get $size)
  ;; Function 208
  ;; Public source: sk_free(void*) | src/ports/SkMemory_malloc.cpp | match: exact
  ;; Inferred from instructions and callers
  ;; Initial table slot: 4806
  ;; Direct callers in the API: pencil_canvas_draw_simple_text, pencil_gr_context_free_gpu_resources, pencil_make_webgl_gr_context, pencil_path_to_svg, pencil_runtime_effect_make_shader, pencil_text_blob_dispose, pencil_text_style_set_font_variations
  (func $free_if_nonzero_208 (type 0) (param $pointer i32)
    local.get $pointer
    if  ;; label = @1
      local.get $pointer
      call $free
    end)
  ;; Function 209
  ;; Public source: SkString::~SkString() | src/core/SkString.cpp | match: likely
  ;; Initial table slot: 4879
  ;; Direct callers in the API: pencil_font_collection_make, pencil_font_mgr_get_family_name, pencil_font_mgr_match_family_style, pencil_make_webgl_gr_context, pencil_paragraph_style_dispose, pencil_paragraph_style_set_ellipsis, pencil_paragraph_style_set_strut_style, pencil_path_make_from_svg ...
  (func $fn_209 (type 1) (param i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 1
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
  ;; Function 210
  ;; Public source: hb_blob_destroy | third_party/externals/harfbuzz/src/hb-blob.cc | match: likely
  ;; Direct call path from pencil_font_collection_clear_caches
  ;; Initial table slot: 4476
  (func $via_font_collection_clear_caches_210 (type 0) (param i32)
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
      i32.load offset=28
      local.tee 1
      if  ;; label = @2
        local.get 0
        i32.load offset=24
        local.get 1
        call_indirect (type 0)
        local.get 0
        i64.const 0
        i64.store offset=24 align=4
      end
      local.get 0
      call $free
    end)
  ;; Function 211
  ;; Public source: SkColorInfo::~SkColorInfo() | src/core/SkImageInfo.cpp | match: likely
  ;; Initial table slot: 4902
  ;; Direct callers in the API: pencil_canvas_read_pixels, pencil_canvas_write_pixels, pencil_image_encode_to_bytes, pencil_image_get_image_info, pencil_image_read_pixels, pencil_surface_image_info, pencil_surface_make_compatible_surface, pencil_surface_make_raster ...
  (func $fn_211 (type 1) (param i32) (result i32)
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
      call $free
    end
    local.get 0)
  ;; Function 212
  (func $fn_212 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 2
      local.get 0
      i32.load offset=8
      i32.const 2147483647
      i32.and
      i32.const 1
      i32.sub
      i32.const 10
      local.get 0
      i32.load8_s offset=11
      local.tee 4
      i32.const 0
      i32.lt_s
      local.tee 3
      select
      local.tee 5
      local.get 0
      i32.load offset=4
      local.get 4
      local.get 3
      select
      local.tee 3
      i32.sub
      i32.le_u
      if  ;; label = @2
        local.get 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load
        local.get 0
        local.get 4
        i32.const 0
        i32.lt_s
        select
        local.set 4
        local.get 2
        if  ;; label = @3
          local.get 3
          local.get 4
          i32.add
          local.get 1
          local.get 2
          memory.copy
        end
        local.get 2
        local.get 3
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
        local.get 4
        i32.add
        i32.const 0
        i32.store8
        local.get 0
        return
      end
      local.get 0
      local.get 5
      local.get 2
      local.get 3
      i32.add
      local.get 5
      i32.sub
      local.get 3
      local.get 3
      i32.const 0
      local.get 2
      local.get 1
      call $fn_2133
    end
    local.get 0)
  ;; Function 213
  ;; Public source: GrGLSLShaderBuilder::codeAppendf(char const*, ...) | src/gpu/ganesh/GrColorSpaceXform.cpp (shared by several files) | match: exact
  (func $fn_213 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 2
    i32.store offset=12
    block  ;; label = @1
      local.get 0
      i32.load offset=300
      local.tee 2
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 2
        local.get 0
        i32.load offset=88
        i32.lt_s
        br_if 1 (;@1;)
      end
      unreachable
    end
    local.get 0
    i32.load offset=84
    local.get 2
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    local.get 3
    i32.load offset=12
    call $fn_5338
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 214
  ;; Public source: uprv_free | third_party/externals/icu/source/common/cmemory.cpp | match: exact
  (func $fn_214 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 363968
    i32.ne
    if  ;; label = @1
      i32.const 1856416
      i32.load
      local.tee 1
      if  ;; label = @2
        i32.const 1856412
        i32.load
        local.get 0
        local.get 1
        call_indirect (type 2)
        return
      end
      local.get 0
      call $free
    end)
  ;; Function 215
  ;; Public source: __cxa_guard_acquire | match: exact
  (func $fn_215 (type 1) (param i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load8_u
      if (result i32)  ;; label = @2
        i32.const 0
      else
        local.get 0
        i32.load8_u offset=1
        local.tee 1
        i32.const 1
        i32.ne
        if  ;; label = @3
          local.get 1
          i32.const 2
          i32.and
          br_if 2 (;@1;)
          local.get 0
          i32.const 2
          i32.store8 offset=1
        end
        local.get 1
        i32.const 1
        i32.ne
      end
      return
    end
    call $fn_237
    unreachable)

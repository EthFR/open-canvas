  ;; Function 600
  ;; Public source: bool OT::Layout::Common::Coverage::collect_coverage<hb_set_digest_t>(hb_set_digest_t*) const | third_party/externals/harfbuzz/src/hb-aat-layout.cc (shared by several files) | match: exact
  (func $fn_600 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 v128 v128 v128 v128 v128)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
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
          br_table 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        local.get 0
        i32.load16_u offset=2 align=1
        local.tee 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        i32.const 8
        i32.shl
        local.get 2
        i32.const 8
        i32.shr_u
        i32.or
        local.tee 5
        i32.const 65535
        i32.and
        local.set 4
        local.get 0
        i32.const 4
        i32.add
        local.set 2
        local.get 1
        i64.load offset=16
        local.set 8
        local.get 1
        i64.load offset=8
        local.set 9
        local.get 1
        i64.load align=1
        local.set 10
        block  ;; label = @3
          block  ;; label = @4
            local.get 5
            i32.const 65535
            i32.and
            i32.const 2
            i32.lt_u
            if  ;; label = @5
              local.get 2
              local.set 0
              br 1 (;@4;)
            end
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 10
            i64x2.replace_lane 0
            local.set 14
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 9
            i64x2.replace_lane 0
            local.set 15
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 8
            i64x2.replace_lane 0
            local.set 16
            local.get 2
            local.get 4
            i32.const 65534
            i32.and
            local.tee 3
            i32.const 1
            i32.shl
            i32.add
            local.set 0
            i32.const 0
            local.set 5
            loop  ;; label = @5
              i64.const 1
              local.get 2
              local.get 5
              i32.const 1
              i32.shl
              i32.add
              v128.load32_zero align=1
              local.get 13
              i8x16.shuffle 1 0 3 2 5 4 7 6 9 8 11 10 13 12 15 14
              i32x4.extend_low_i16x8_u
              local.tee 13
              v128.const i32x4 0x0000003f 0x0000003f 0x0000003f 0x0000003f
              v128.and
              i64x2.extend_low_i32x4_u
              local.tee 17
              i64x2.extract_lane 0
              i64.shl
              i64x2.splat
              i64.const 1
              local.get 17
              i64x2.extract_lane 1
              i64.shl
              i64x2.replace_lane 1
              local.get 15
              v128.or
              local.set 15
              i64.const 1
              local.get 13
              i32.const 6
              i32x4.shr_u
              v128.const i32x4 0x0000003f 0x0000003f 0x0000003f 0x0000003f
              v128.and
              i64x2.extend_low_i32x4_u
              local.tee 17
              i64x2.extract_lane 0
              i64.shl
              i64x2.splat
              i64.const 1
              local.get 17
              i64x2.extract_lane 1
              i64.shl
              i64x2.replace_lane 1
              local.get 16
              v128.or
              local.set 16
              i64.const 1
              local.get 13
              i32.const 4
              i32x4.shr_u
              v128.const i32x4 0x0000003f 0x0000003f 0x0000003f 0x0000003f
              v128.and
              i64x2.extend_low_i32x4_u
              local.tee 13
              i64x2.extract_lane 0
              i64.shl
              i64x2.splat
              i64.const 1
              local.get 13
              i64x2.extract_lane 1
              i64.shl
              i64x2.replace_lane 1
              local.get 14
              v128.or
              local.set 14
              local.get 5
              i32.const 2
              i32.add
              local.tee 5
              local.get 3
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 14
            local.get 14
            local.get 13
            i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 4 5 6 7
            v128.or
            i64x2.extract_lane 0
            local.set 10
            local.get 15
            local.get 15
            local.get 13
            i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 4 5 6 7
            v128.or
            i64x2.extract_lane 0
            local.set 9
            local.get 16
            local.get 16
            local.get 13
            i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 4 5 6 7
            v128.or
            i64x2.extract_lane 0
            local.set 8
            local.get 3
            local.get 4
            i32.eq
            br_if 1 (;@3;)
          end
          loop  ;; label = @4
            i64.const 1
            local.get 0
            i32.load16_u align=1
            local.tee 2
            i32.const 8
            i32.shl
            local.get 2
            i32.const 8
            i32.shr_u
            i32.or
            local.tee 2
            i32.const 63
            i32.and
            i64.extend_i32_u
            i64.shl
            local.get 9
            i64.or
            local.set 9
            i64.const 1
            local.get 2
            i32.const 6
            i32.shr_u
            i32.const 63
            i32.and
            i64.extend_i32_u
            i64.shl
            local.get 8
            i64.or
            local.set 8
            i64.const 1
            local.get 2
            i32.const 4
            i32.shr_u
            i32.const 63
            i32.and
            i64.extend_i32_u
            i64.shl
            local.get 10
            i64.or
            local.set 10
            local.get 0
            i32.const 2
            i32.add
            local.set 0
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            local.get 4
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 1
        local.get 8
        i64.store offset=16
        local.get 1
        local.get 9
        i64.store offset=8
        local.get 1
        local.get 10
        i64.store
        return
      end
      local.get 0
      i32.load16_u offset=2 align=1
      local.tee 2
      i32.eqz
      if  ;; label = @2
        return
      end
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
      i32.const 6
      i32.mul
      i32.add
      i32.const 4
      i32.add
      local.set 5
      local.get 0
      i32.const 4
      i32.add
      local.set 0
      loop  ;; label = @2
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
        local.set 2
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
        local.set 3
        i32.const 0
        local.set 4
        local.get 1
        i64.load offset=8
        local.set 8
        local.get 1
        i64.load
        local.set 9
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i64.load offset=16
            local.tee 10
            i64.const -1
            i64.ne
            br_if 0 (;@4;)
            local.get 8
            i64.const -1
            i64.ne
            br_if 0 (;@4;)
            local.get 9
            i64.const -1
            i64.eq
            br_if 1 (;@3;)
          end
          local.get 1
          local.get 3
          i32.const 4
          i32.shr_u
          local.tee 4
          local.get 2
          i32.const 4
          i32.shr_u
          local.tee 6
          i32.sub
          local.tee 7
          i32.const 62
          i32.le_u
          if (result i64)  ;; label = @4
            local.get 9
            i64.const 2
            local.get 4
            i32.const 63
            i32.and
            i64.extend_i32_u
            local.tee 11
            i64.shl
            i64.const 1
            local.get 6
            i32.const 63
            i32.and
            i64.extend_i32_u
            i64.shl
            local.tee 12
            i64.sub
            i64.const 1
            local.get 11
            i64.shl
            local.get 12
            i64.lt_u
            i64.extend_i32_u
            i64.sub
            i64.or
          else
            i64.const -1
          end
          i64.store
          i64.const -1
          local.set 9
          block (result i32)  ;; label = @4
            local.get 3
            local.get 2
            i32.sub
            i32.const 62
            i32.gt_u
            if  ;; label = @5
              i64.const -1
              local.set 8
              local.get 7
              i32.const 63
              i32.lt_u
              br 1 (;@4;)
            end
            local.get 8
            i64.const 2
            local.get 3
            i32.const 63
            i32.and
            i64.extend_i32_u
            local.tee 11
            i64.shl
            i64.const 1
            local.get 2
            i32.const 63
            i32.and
            i64.extend_i32_u
            i64.shl
            local.tee 12
            i64.sub
            i64.const 1
            local.get 11
            i64.shl
            local.get 12
            i64.lt_u
            i64.extend_i32_u
            i64.sub
            i64.or
            local.set 8
            i32.const 1
          end
          local.set 4
          local.get 1
          local.get 8
          i64.store offset=8
          local.get 1
          local.get 3
          i32.const 6
          i32.shr_u
          local.tee 3
          local.get 2
          i32.const 6
          i32.shr_u
          local.tee 2
          i32.sub
          i32.const 62
          i32.le_u
          if (result i64)  ;; label = @4
            i32.const 1
            local.set 4
            local.get 10
            i64.const 2
            local.get 3
            i32.const 63
            i32.and
            i64.extend_i32_u
            local.tee 8
            i64.shl
            i64.const 1
            local.get 2
            i32.const 63
            i32.and
            i64.extend_i32_u
            i64.shl
            local.tee 9
            i64.sub
            i64.const 1
            local.get 8
            i64.shl
            local.get 9
            i64.lt_u
            i64.extend_i32_u
            i64.sub
            i64.or
          else
            i64.const -1
          end
          i64.store offset=16
        end
        local.get 4
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.const 6
        i32.add
        local.tee 0
        local.get 5
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 601
  ;; Public source: cff1_path_procs_extents_t::curve(CFF::cff1_cs_interp_env_t&, cff1_extents_param_t&, CFF::point_t const&, CFF::point_t const&, CFF::point_t const&) | third_party/externals/harfbuzz/src/hb-ot-cff1-table.cc | match: close
  (func $fn_601 (type 9) (param i32 i32 i32 i32 i32)
    (local f64 f64 f64 f64 f64)
    block  ;; label = @1
      local.get 1
      i32.load8_u
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 1
        f64.load offset=8
        local.set 5
        br 1 (;@1;)
      end
      local.get 1
      i32.const 1
      i32.store8
      block (result f64)  ;; label = @2
        local.get 1
        f64.load offset=8
        local.tee 5
        local.get 0
        f64.load offset=4392
        local.tee 6
        f64.gt
        i32.eqz
        if  ;; label = @3
          local.get 6
          br 1 (;@2;)
        end
        local.get 1
        local.get 6
        f64.store offset=8
        local.get 6
        local.set 5
        local.get 0
        f64.load offset=4392
      end
      local.tee 8
      local.get 1
      f64.load offset=24
      f64.gt
      if  ;; label = @2
        local.get 1
        local.get 8
        f64.store offset=24
      end
      local.get 0
      f64.load offset=4400
      local.tee 6
      local.get 1
      f64.load offset=16
      f64.lt
      if  ;; label = @2
        local.get 1
        local.get 6
        f64.store offset=16
        local.get 0
        f64.load offset=4400
        local.set 6
      end
      local.get 6
      local.get 1
      f64.load offset=32
      f64.gt
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 6
      f64.store offset=32
    end
    block (result f64)  ;; label = @1
      local.get 5
      local.get 2
      f64.load
      local.tee 7
      f64.gt
      i32.eqz
      if  ;; label = @2
        local.get 7
        br 1 (;@1;)
      end
      local.get 1
      local.get 7
      f64.store offset=8
      local.get 7
      local.set 5
      local.get 2
      f64.load
    end
    local.tee 6
    local.get 1
    f64.load offset=24
    local.tee 8
    f64.gt
    if  ;; label = @1
      local.get 1
      local.get 6
      f64.store offset=24
      local.get 6
      local.set 8
    end
    block (result f64)  ;; label = @1
      local.get 1
      f64.load offset=16
      local.tee 9
      local.get 2
      f64.load offset=8
      local.tee 7
      f64.gt
      i32.eqz
      if  ;; label = @2
        local.get 7
        br 1 (;@1;)
      end
      local.get 1
      local.get 7
      f64.store offset=16
      local.get 7
      local.set 9
      local.get 2
      f64.load offset=8
    end
    local.tee 6
    local.get 1
    f64.load offset=32
    local.tee 7
    f64.gt
    if  ;; label = @1
      local.get 1
      local.get 6
      f64.store offset=32
      local.get 6
      local.set 7
    end
    local.get 3
    f64.load
    local.tee 6
    local.get 5
    f64.lt
    if  ;; label = @1
      local.get 1
      local.get 6
      f64.store offset=8
      local.get 3
      f64.load
      local.set 6
    end
    local.get 6
    local.get 8
    f64.gt
    if  ;; label = @1
      local.get 1
      local.get 6
      f64.store offset=24
    end
    local.get 3
    f64.load offset=8
    local.tee 5
    local.get 9
    f64.lt
    if  ;; label = @1
      local.get 1
      local.get 5
      f64.store offset=16
      local.get 3
      f64.load offset=8
      local.set 5
    end
    local.get 5
    local.get 7
    f64.gt
    if  ;; label = @1
      local.get 1
      local.get 5
      f64.store offset=32
    end
    local.get 0
    local.get 4
    v128.load align=8
    v128.store offset=4392 align=8
    local.get 0
    f64.load offset=4392
    local.tee 5
    local.get 1
    f64.load offset=8
    f64.lt
    if  ;; label = @1
      local.get 1
      local.get 5
      f64.store offset=8
      local.get 0
      i32.const 4392
      i32.add
      f64.load
      local.set 5
    end
    local.get 1
    f64.load offset=24
    local.get 5
    f64.lt
    if  ;; label = @1
      local.get 1
      local.get 5
      f64.store offset=24
    end
    local.get 0
    f64.load offset=4400
    local.tee 5
    local.get 1
    f64.load offset=16
    f64.lt
    if  ;; label = @1
      local.get 1
      local.get 5
      f64.store offset=16
      local.get 0
      f64.load offset=4400
      local.set 5
    end
    local.get 1
    f64.load offset=32
    local.get 5
    f64.lt
    if  ;; label = @1
      local.get 1
      local.get 5
      f64.store offset=32
    end)
  ;; Function 602
  ;; Public source: SkPaint::setMaskFilter(sk_sp<SkMaskFilter>) | src/core/SkPaint.cpp | match: likely
  ;; Direct callers in the API: pencil_make_webgl_gr_context, pencil_paint_set_mask_filter
  (func $fn_602 (type 2) (param i32 i32)
    (local i32)
    local.get 1
    i32.load
    local.set 2
    local.get 1
    i32.const 0
    i32.store
    local.get 0
    i32.load offset=8
    local.set 1
    local.get 0
    local.get 2
    i32.store offset=8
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
  ;; Function 603
  ;; Public source: classify(skcms_TransferFunction const&, TF_PQish*, TF_HLGish*) | modules/skcms/skcms.cc | match: exact
  (func $fn_603 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 f32 f32 f32 f32 f32)
    block  ;; label = @1
      local.get 0
      f32.load
      local.tee 5
      f32.const 0x0p+0 (;=0;)
      f32.lt
      if  ;; label = @2
        local.get 5
        f32.const -0x1p+7 (;=-128;)
        f32.lt
        br_if 1 (;@1;)
        local.get 5
        local.get 5
        i32.trunc_sat_f32_s
        local.tee 4
        f32.convert_i32_s
        f32.ne
        br_if 1 (;@1;)
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 4
                  i32.const 6
                  i32.add
                  br_table 4 (;@3;) 3 (;@4;) 2 (;@5;) 1 (;@6;) 0 (;@7;) 6 (;@1;)
                end
                i32.const 2
                local.set 3
                local.get 1
                i32.eqz
                br_if 5 (;@1;)
                local.get 1
                local.get 0
                v128.load offset=4 align=4
                v128.store align=4
                local.get 1
                local.get 0
                i64.load offset=20 align=4
                i64.store offset=16 align=4
                i32.const 2
                return
              end
              i32.const 3
              local.set 3
              local.get 2
              i32.eqz
              br_if 4 (;@1;)
              local.get 2
              local.get 0
              v128.load offset=4 align=4
              v128.store align=4
              local.get 2
              local.get 0
              i64.load offset=20 align=4
              i64.store offset=16 align=4
              i32.const 3
              return
            end
            i32.const 4
            local.set 3
            local.get 2
            i32.eqz
            br_if 3 (;@1;)
            local.get 2
            local.get 0
            v128.load offset=4 align=4
            v128.store align=4
            local.get 2
            local.get 0
            i64.load offset=20 align=4
            i64.store offset=16 align=4
            i32.const 4
            return
          end
          i32.const 0
          i32.const 5
          i32.const 0
          local.get 0
          f32.load offset=24
          f32.const 0x0p+0 (;=0;)
          f32.eq
          select
          local.get 0
          v128.load offset=8 align=4
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          f32x4.ne
          v128.any_true
          select
          return
        end
        i32.const 6
        i32.const 0
        local.get 0
        f32.load offset=24
        f32.const 0x0p+0 (;=0;)
        f32.eq
        select
        i32.const 0
        local.get 0
        f32.load offset=20
        f32.const 0x0p+0 (;=0;)
        f32.eq
        select
        i32.const 0
        local.get 0
        f32.load offset=16
        f32.const 0x0p+0 (;=0;)
        f32.eq
        select
        return
      end
      block  ;; label = @2
        local.get 5
        local.get 0
        f32.load offset=4
        local.tee 6
        local.get 0
        f32.load offset=8
        local.tee 8
        f32.add
        local.get 0
        f32.load offset=12
        local.tee 9
        f32.add
        local.get 0
        f32.load offset=16
        local.tee 7
        f32.add
        local.get 0
        f32.load offset=20
        f32.add
        local.get 0
        f32.load offset=24
        f32.add
        f32.add
        f32.const 0x0p+0 (;=0;)
        f32.mul
        f32.const 0x0p+0 (;=0;)
        f32.ne
        br_if 0 (;@2;)
        local.get 6
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.eqz
        br_if 0 (;@2;)
        local.get 9
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.eqz
        br_if 0 (;@2;)
        local.get 7
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.eqz
        br_if 0 (;@2;)
        i32.const 1
        local.set 3
        local.get 8
        local.get 6
        local.get 7
        f32.mul
        f32.add
        f32.const 0x0p+0 (;=0;)
        f32.ge
        br_if 1 (;@1;)
      end
      i32.const 0
      local.set 3
    end
    local.get 3)
  ;; Function 604
  ;; Public source: SkBlockAllocator::addBlock(int, int) | src/core/SkBlockAllocator.cpp | match: close
  (func $fn_604 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i64)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=20
          local.tee 4
          if  ;; label = @4
            local.get 4
            i32.load offset=8
            local.tee 3
            local.get 1
            i32.lt_s
            br_if 1 (;@3;)
            local.get 0
            i32.const 0
            i32.store offset=20
            br 3 (;@1;)
          end
          local.get 1
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
          i32.const 8
          i32.load
          local.set 3
          local.get 0
          i32.const 0
          i32.store offset=20
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 1
          local.get 2
          i32.lt_s
          if  ;; label = @4
            local.get 0
            local.get 0
            i64.load offset=8
            local.tee 7
            i64.const -70368744177664
            i64.and
            local.get 7
            i32.wrap_i64
            local.tee 3
            local.get 7
            i64.const 23
            i64.shr_u
            i32.wrap_i64
            local.tee 4
            i32.const 8388607
            local.get 4
            i32.const 8388607
            i32.and
            local.get 3
            i32.const 8388607
            i32.and
            i32.add
            local.tee 3
            local.get 3
            i32.const 8388607
            i32.ge_u
            select
            local.tee 4
            local.get 0
            i32.load offset=4
            local.tee 5
            i32.const 16
            i32.shr_u
            i32.const 3
            i32.and
            local.tee 6
            i32.const 2
            i32.eq
            select
            local.get 6
            i32.const 2
            i32.lt_u
            select
            i32.const 8388607
            i32.and
            i64.extend_i32_u
            i64.or
            local.get 4
            i64.extend_i32_u
            i64.const 23
            i64.shl
            i64.or
            i64.store offset=8
            local.get 2
            local.get 5
            i32.const 3
            i32.shl
            i32.const 524280
            i32.and
            local.tee 4
            i32.div_s
            local.get 3
            i32.ge_s
            br_if 1 (;@3;)
            local.get 2
            local.set 3
            br 2 (;@2;)
          end
          local.get 1
          i32.const 4095
          i32.const 7
          local.get 1
          i32.const 32768
          i32.gt_s
          select
          local.tee 1
          i32.add
          local.get 1
          i32.const -1
          i32.xor
          i32.and
          local.set 3
          br 1 (;@2;)
        end
        local.get 2
        i32.const 4095
        i32.const 7
        local.get 1
        local.get 3
        local.get 4
        i32.mul
        local.tee 3
        local.get 1
        local.get 3
        i32.gt_s
        select
        local.tee 1
        i32.const 32768
        i32.gt_u
        select
        local.tee 3
        local.get 1
        i32.add
        local.get 3
        i32.const -1
        i32.xor
        i32.and
        local.tee 1
        local.get 1
        local.get 2
        i32.gt_s
        select
        local.set 3
      end
      local.get 3
      call $allocate_or_abort_207
      local.set 4
    end
    local.get 0
    i32.load
    local.set 1
    local.get 4
    i32.const 0
    i32.store offset=20
    local.get 4
    i64.const 24
    i64.store offset=12 align=4
    local.get 4
    local.get 3
    i32.store offset=8
    local.get 4
    local.get 1
    i32.store offset=4
    local.get 4
    i32.const 0
    i32.store
    local.get 1
    local.get 4
    i32.store
    local.get 0
    local.get 4
    i32.store)
  ;; Function 605
  ;; Public source: SkSL::Type::toCompound(SkSL::Context const&, int, int) const | src/sksl/ir/SkSLType.cpp | match: close
  (func $fn_605 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 320
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 1
        i32.eq
        local.get 3
        i32.const 1
        i32.eq
        i32.and
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 0
          local.get 1
          i32.load
          i32.load
          local.get 0
          i32.load
          i32.load offset=28
          call_indirect (type 3)
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.load
            i32.load offset=124
            local.get 0
            i32.load
            i32.load offset=28
            call_indirect (type 3)
            i32.eqz
            br_if 1 (;@3;)
          end
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 3
                    i32.const 1
                    i32.sub
                    br_table 0 (;@8;) 1 (;@7;) 2 (;@6;) 3 (;@5;) 4 (;@4;)
                  end
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 2
                            i32.const 1
                            i32.sub
                            br_table 0 (;@12;) 1 (;@11;) 2 (;@10;) 3 (;@9;) 4 (;@8;)
                          end
                          local.get 1
                          i32.load
                          i32.load
                          local.set 0
                          br 9 (;@2;)
                        end
                        local.get 1
                        i32.load
                        i32.load offset=4
                        local.set 0
                        br 8 (;@2;)
                      end
                      local.get 1
                      i32.load
                      i32.load offset=8
                      local.set 0
                      br 7 (;@2;)
                    end
                    local.get 1
                    i32.load
                    i32.load offset=12
                    local.set 0
                    br 6 (;@2;)
                  end
                  local.get 4
                  local.get 2
                  i32.store offset=24
                  local.get 4
                  i32.const 1116
                  i32.store offset=20
                  local.get 4
                  i32.const 44690
                  i32.store offset=16
                  i32.const 126059
                  local.get 4
                  i32.const 16
                  i32.add
                  call $fn_231
                  br 6 (;@1;)
                end
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 2
                        i32.const 2
                        i32.sub
                        br_table 0 (;@10;) 1 (;@9;) 2 (;@8;) 3 (;@7;)
                      end
                      local.get 1
                      i32.load
                      i32.load offset=132
                      local.set 0
                      br 7 (;@2;)
                    end
                    local.get 1
                    i32.load
                    i32.load offset=144
                    local.set 0
                    br 6 (;@2;)
                  end
                  local.get 1
                  i32.load
                  i32.load offset=156
                  local.set 0
                  br 5 (;@2;)
                end
                local.get 4
                local.get 2
                i32.store offset=40
                local.get 4
                i32.const 1123
                i32.store offset=36
                local.get 4
                i32.const 44690
                i32.store offset=32
                i32.const 125980
                local.get 4
                i32.const 32
                i32.add
                call $fn_231
                br 5 (;@1;)
              end
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      i32.const 2
                      i32.sub
                      br_table 0 (;@9;) 1 (;@8;) 2 (;@7;) 3 (;@6;)
                    end
                    local.get 1
                    i32.load
                    i32.load offset=136
                    local.set 0
                    br 6 (;@2;)
                  end
                  local.get 1
                  i32.load
                  i32.load offset=148
                  local.set 0
                  br 5 (;@2;)
                end
                local.get 1
                i32.load
                i32.load offset=160
                local.set 0
                br 4 (;@2;)
              end
              local.get 4
              local.get 2
              i32.store offset=56
              local.get 4
              i32.const 1130
              i32.store offset=52
              local.get 4
              i32.const 44690
              i32.store offset=48
              i32.const 125980
              local.get 4
              i32.const 48
              i32.add
              call $fn_231
              br 4 (;@1;)
            end
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    i32.const 2
                    i32.sub
                    br_table 0 (;@8;) 1 (;@7;) 2 (;@6;) 3 (;@5;)
                  end
                  local.get 1
                  i32.load
                  i32.load offset=140
                  local.set 0
                  br 5 (;@2;)
                end
                local.get 1
                i32.load
                i32.load offset=152
                local.set 0
                br 4 (;@2;)
              end
              local.get 1
              i32.load
              i32.load offset=164
              local.set 0
              br 3 (;@2;)
            end
            local.get 4
            local.get 2
            i32.store offset=72
            local.get 4
            i32.const 1137
            i32.store offset=68
            local.get 4
            i32.const 44690
            i32.store offset=64
            i32.const 125980
            local.get 4
            i32.const -64
            i32.sub
            call $fn_231
            br 3 (;@1;)
          end
          local.get 4
          local.get 3
          i32.store offset=8
          local.get 4
          i32.const 1139
          i32.store offset=4
          local.get 4
          i32.const 44690
          i32.store
          i32.const 125911
          local.get 4
          call $fn_231
          br 2 (;@1;)
        end
        local.get 0
        local.get 1
        i32.load
        i32.load offset=16
        local.get 0
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        if  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 3
                    i32.const 1
                    i32.sub
                    br_table 0 (;@8;) 1 (;@7;) 2 (;@6;) 3 (;@5;) 4 (;@4;)
                  end
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 2
                            i32.const 1
                            i32.sub
                            br_table 0 (;@12;) 1 (;@11;) 2 (;@10;) 3 (;@9;) 4 (;@8;)
                          end
                          local.get 1
                          i32.load
                          i32.load offset=16
                          local.set 0
                          br 9 (;@2;)
                        end
                        local.get 1
                        i32.load
                        i32.load offset=20
                        local.set 0
                        br 8 (;@2;)
                      end
                      local.get 1
                      i32.load
                      i32.load offset=24
                      local.set 0
                      br 7 (;@2;)
                    end
                    local.get 1
                    i32.load
                    i32.load offset=28
                    local.set 0
                    br 6 (;@2;)
                  end
                  local.get 4
                  local.get 2
                  i32.store offset=104
                  local.get 4
                  i32.const 1149
                  i32.store offset=100
                  local.get 4
                  i32.const 44690
                  i32.store offset=96
                  i32.const 126059
                  local.get 4
                  i32.const 96
                  i32.add
                  call $fn_231
                  br 6 (;@1;)
                end
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 2
                        i32.const 2
                        i32.sub
                        br_table 0 (;@10;) 1 (;@9;) 2 (;@8;) 3 (;@7;)
                      end
                      local.get 1
                      i32.load
                      i32.load offset=168
                      local.set 0
                      br 7 (;@2;)
                    end
                    local.get 1
                    i32.load
                    i32.load offset=180
                    local.set 0
                    br 6 (;@2;)
                  end
                  local.get 1
                  i32.load
                  i32.load offset=192
                  local.set 0
                  br 5 (;@2;)
                end
                local.get 4
                local.get 2
                i32.store offset=120
                local.get 4
                i32.const 1156
                i32.store offset=116
                local.get 4
                i32.const 44690
                i32.store offset=112
                i32.const 125980
                local.get 4
                i32.const 112
                i32.add
                call $fn_231
                br 5 (;@1;)
              end
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      i32.const 2
                      i32.sub
                      br_table 0 (;@9;) 1 (;@8;) 2 (;@7;) 3 (;@6;)
                    end
                    local.get 1
                    i32.load
                    i32.load offset=172
                    local.set 0
                    br 6 (;@2;)
                  end
                  local.get 1
                  i32.load
                  i32.load offset=184
                  local.set 0
                  br 5 (;@2;)
                end
                local.get 1
                i32.load
                i32.load offset=196
                local.set 0
                br 4 (;@2;)
              end
              local.get 4
              local.get 2
              i32.store offset=136
              local.get 4
              i32.const 1163
              i32.store offset=132
              local.get 4
              i32.const 44690
              i32.store offset=128
              i32.const 125980
              local.get 4
              i32.const 128
              i32.add
              call $fn_231
              br 4 (;@1;)
            end
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    i32.const 2
                    i32.sub
                    br_table 0 (;@8;) 1 (;@7;) 2 (;@6;) 3 (;@5;)
                  end
                  local.get 1
                  i32.load
                  i32.load offset=176
                  local.set 0
                  br 5 (;@2;)
                end
                local.get 1
                i32.load
                i32.load offset=188
                local.set 0
                br 4 (;@2;)
              end
              local.get 1
              i32.load
              i32.load offset=200
              local.set 0
              br 3 (;@2;)
            end
            local.get 4
            local.get 2
            i32.store offset=152
            local.get 4
            i32.const 1170
            i32.store offset=148
            local.get 4
            i32.const 44690
            i32.store offset=144
            i32.const 125980
            local.get 4
            i32.const 144
            i32.add
            call $fn_231
            br 3 (;@1;)
          end
          local.get 4
          local.get 3
          i32.store offset=88
          local.get 4
          i32.const 1172
          i32.store offset=84
          local.get 4
          i32.const 44690
          i32.store offset=80
          i32.const 125911
          local.get 4
          i32.const 80
          i32.add
          call $fn_231
          br 2 (;@1;)
        end
        block  ;; label = @3
          local.get 0
          local.get 1
          i32.load
          i32.load offset=32
          local.get 0
          i32.load
          i32.load offset=28
          call_indirect (type 3)
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.load
            i32.load offset=128
            local.get 0
            i32.load
            i32.load offset=28
            call_indirect (type 3)
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 3
          i32.const 1
          i32.eq
          if  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      i32.const 1
                      i32.sub
                      br_table 0 (;@9;) 1 (;@8;) 2 (;@7;) 3 (;@6;) 4 (;@5;)
                    end
                    local.get 1
                    i32.load
                    i32.load offset=32
                    local.set 0
                    br 6 (;@2;)
                  end
                  local.get 1
                  i32.load
                  i32.load offset=36
                  local.set 0
                  br 5 (;@2;)
                end
                local.get 1
                i32.load
                i32.load offset=40
                local.set 0
                br 4 (;@2;)
              end
              local.get 1
              i32.load
              i32.load offset=44
              local.set 0
              br 3 (;@2;)
            end
            local.get 4
            local.get 2
            i32.store offset=168
            local.get 4
            i32.const 1182
            i32.store offset=164
            local.get 4
            i32.const 44690
            i32.store offset=160
            i32.const 126059
            local.get 4
            i32.const 160
            i32.add
            call $fn_231
            br 3 (;@1;)
          end
          local.get 4
          local.get 3
          i32.store offset=184
          local.get 4
          i32.const 1184
          i32.store offset=180
          local.get 4
          i32.const 44690
          i32.store offset=176
          i32.const 125911
          local.get 4
          i32.const 176
          i32.add
          call $fn_231
          br 2 (;@1;)
        end
        local.get 0
        local.get 1
        i32.load
        i32.load offset=64
        local.get 0
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        if  ;; label = @3
          local.get 3
          i32.const 1
          i32.eq
          if  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      i32.const 1
                      i32.sub
                      br_table 0 (;@9;) 1 (;@8;) 2 (;@7;) 3 (;@6;) 4 (;@5;)
                    end
                    local.get 1
                    i32.load
                    i32.load offset=64
                    local.set 0
                    br 6 (;@2;)
                  end
                  local.get 1
                  i32.load
                  i32.load offset=68
                  local.set 0
                  br 5 (;@2;)
                end
                local.get 1
                i32.load
                i32.load offset=72
                local.set 0
                br 4 (;@2;)
              end
              local.get 1
              i32.load
              i32.load offset=76
              local.set 0
              br 3 (;@2;)
            end
            local.get 4
            local.get 2
            i32.store offset=200
            local.get 4
            i32.const 1194
            i32.store offset=196
            local.get 4
            i32.const 44690
            i32.store offset=192
            i32.const 126059
            local.get 4
            i32.const 192
            i32.add
            call $fn_231
            br 3 (;@1;)
          end
          local.get 4
          local.get 3
          i32.store offset=216
          local.get 4
          i32.const 1196
          i32.store offset=212
          local.get 4
          i32.const 44690
          i32.store offset=208
          i32.const 125911
          local.get 4
          i32.const 208
          i32.add
          call $fn_231
          br 2 (;@1;)
        end
        local.get 0
        local.get 1
        i32.load
        i32.load offset=48
        local.get 0
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        if  ;; label = @3
          local.get 3
          i32.const 1
          i32.eq
          if  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      i32.const 1
                      i32.sub
                      br_table 0 (;@9;) 1 (;@8;) 2 (;@7;) 3 (;@6;) 4 (;@5;)
                    end
                    local.get 1
                    i32.load
                    i32.load offset=48
                    local.set 0
                    br 6 (;@2;)
                  end
                  local.get 1
                  i32.load
                  i32.load offset=52
                  local.set 0
                  br 5 (;@2;)
                end
                local.get 1
                i32.load
                i32.load offset=56
                local.set 0
                br 4 (;@2;)
              end
              local.get 1
              i32.load
              i32.load offset=60
              local.set 0
              br 3 (;@2;)
            end
            local.get 4
            local.get 2
            i32.store offset=232
            local.get 4
            i32.const 1206
            i32.store offset=228
            local.get 4
            i32.const 44690
            i32.store offset=224
            i32.const 126059
            local.get 4
            i32.const 224
            i32.add
            call $fn_231
            br 3 (;@1;)
          end
          local.get 4
          local.get 3
          i32.store offset=248
          local.get 4
          i32.const 1208
          i32.store offset=244
          local.get 4
          i32.const 44690
          i32.store offset=240
          i32.const 125911
          local.get 4
          i32.const 240
          i32.add
          call $fn_231
          br 2 (;@1;)
        end
        local.get 0
        local.get 1
        i32.load
        i32.load offset=80
        local.get 0
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        if  ;; label = @3
          local.get 3
          i32.const 1
          i32.eq
          if  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      i32.const 1
                      i32.sub
                      br_table 0 (;@9;) 1 (;@8;) 2 (;@7;) 3 (;@6;) 4 (;@5;)
                    end
                    local.get 1
                    i32.load
                    i32.load offset=80
                    local.set 0
                    br 6 (;@2;)
                  end
                  local.get 1
                  i32.load
                  i32.load offset=84
                  local.set 0
                  br 5 (;@2;)
                end
                local.get 1
                i32.load
                i32.load offset=88
                local.set 0
                br 4 (;@2;)
              end
              local.get 1
              i32.load
              i32.load offset=92
              local.set 0
              br 3 (;@2;)
            end
            local.get 4
            local.get 2
            i32.store offset=264
            local.get 4
            i32.const 1218
            i32.store offset=260
            local.get 4
            i32.const 44690
            i32.store offset=256
            i32.const 126059
            local.get 4
            i32.const 256
            i32.add
            call $fn_231
            br 3 (;@1;)
          end
          local.get 4
          local.get 3
          i32.store offset=280
          local.get 4
          i32.const 1220
          i32.store offset=276
          local.get 4
          i32.const 44690
          i32.store offset=272
          i32.const 125911
          local.get 4
          i32.const 272
          i32.add
          call $fn_231
          br 2 (;@1;)
        end
        local.get 0
        local.get 1
        i32.load
        i32.load offset=96
        local.get 0
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        if  ;; label = @3
          local.get 3
          i32.const 1
          i32.eq
          if  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      i32.const 1
                      i32.sub
                      br_table 0 (;@9;) 1 (;@8;) 2 (;@7;) 3 (;@6;) 4 (;@5;)
                    end
                    local.get 1
                    i32.load
                    i32.load offset=96
                    local.set 0
                    br 6 (;@2;)
                  end
                  local.get 1
                  i32.load
                  i32.load offset=100
                  local.set 0
                  br 5 (;@2;)
                end
                local.get 1
                i32.load
                i32.load offset=104
                local.set 0
                br 4 (;@2;)
              end
              local.get 1
              i32.load
              i32.load offset=108
              local.set 0
              br 3 (;@2;)
            end
            local.get 4
            local.get 2
            i32.store offset=296
            local.get 4
            i32.const 1230
            i32.store offset=292
            local.get 4
            i32.const 44690
            i32.store offset=288
            i32.const 126059
            local.get 4
            i32.const 288
            i32.add
            call $fn_231
            br 3 (;@1;)
          end
          local.get 4
          local.get 3
          i32.store offset=312
          local.get 4
          i32.const 1232
          i32.store offset=308
          local.get 4
          i32.const 44690
          i32.store offset=304
          i32.const 125911
          local.get 4
          i32.const 304
          i32.add
          call $fn_231
          br 2 (;@1;)
        end
        local.get 1
        i32.load
        i32.load offset=120
        local.set 0
      end
      local.get 4
      i32.const 320
      i32.add
      global.set 0
      local.get 0
      return
    end
    unreachable)
  ;; Function 606
  ;; Public source: SkSL::Pool::FreeMemory(void*) | src/sksl/SkSLPool.cpp | match: likely
  (func $fn_606 (type 0) (param i32)
    i32.const 1024
    i32.load
    i32.eqz
    if  ;; label = @1
      local.get 0
      call $free
    end)
  ;; Function 607
  ;; Direct callers in the API: pencil_path_builder_arc_to_tangent, pencil_path_builder_conic_to, pencil_path_builder_r_conic_to, pencil_path_make_as_winding
  (func $fn_607 (type 55) (param i32 i32 i32 f32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get 3
    f32.store offset=12
    local.get 0
    call $fn_398
    block  ;; label = @1
      local.get 3
      f32.const 0x0p+0 (;=0;)
      f32.le
      if  ;; label = @2
        local.get 4
        local.get 2
        i64.load align=4
        i64.store offset=16
        local.get 0
        call $fn_398
        local.get 0
        i32.const 256
        i32.add
        local.get 4
        i32.const 16
        i32.add
        call $fn_281
        local.get 4
        i32.const 1
        i32.store8 offset=31
        local.get 0
        i32.const 300
        i32.add
        local.get 4
        i32.const 31
        i32.add
        call $fn_333
        local.get 0
        local.get 0
        i32.load offset=396
        i32.const 1
        i32.or
        i32.store offset=396
        br 1 (;@1;)
      end
      local.get 0
      i32.const 256
      i32.add
      i32.const 2
      call $fn_470
      local.tee 5
      local.get 1
      i64.load align=4
      i64.store align=4
      local.get 5
      local.get 2
      i64.load align=4
      i64.store offset=8 align=4
      local.get 3
      f32.const 0x1p+0 (;=1;)
      f32.eq
      if  ;; label = @2
        local.get 4
        i32.const 2
        i32.store8 offset=16
        local.get 0
        i32.const 300
        i32.add
        local.get 4
        i32.const 16
        i32.add
        call $fn_333
        local.get 0
        local.get 0
        i32.load offset=396
        i32.const 2
        i32.or
        i32.store offset=396
        br 1 (;@1;)
      end
      local.get 0
      i32.const 300
      i32.add
      local.set 1
      local.get 3
      local.get 3
      f32.sub
      local.tee 3
      local.get 3
      f32.eq
      if  ;; label = @2
        local.get 4
        i32.const 3
        i32.store8 offset=16
        local.get 1
        local.get 4
        i32.const 16
        i32.add
        call $fn_333
        local.get 0
        i32.const 376
        i32.add
        local.get 4
        i32.const 12
        i32.add
        call $fn_5638
        local.get 0
        local.get 0
        i32.load offset=396
        i32.const 4
        i32.or
        i32.store offset=396
        br 1 (;@1;)
      end
      local.get 4
      i32.const 1
      i32.store8 offset=16
      local.get 1
      local.get 4
      i32.const 16
      i32.add
      local.tee 2
      call $fn_333
      local.get 4
      i32.const 1
      i32.store8 offset=16
      local.get 1
      local.get 2
      call $fn_333
      local.get 0
      local.get 0
      i32.load offset=396
      i32.const 1
      i32.or
      i32.store offset=396
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 608
  ;; Public source: skip_spaces | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  (func $fn_608 (type 2) (param i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 2
      local.get 1
      i32.ge_u
      br_if 0 (;@1;)
      loop  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.load8_u
            br_table 1 (;@3;) 3 (;@1;) 3 (;@1;) 3 (;@1;) 3 (;@1;) 3 (;@1;) 3 (;@1;) 3 (;@1;) 3 (;@1;) 1 (;@3;) 1 (;@3;) 3 (;@1;) 1 (;@3;) 1 (;@3;) 3 (;@1;) 3 (;@1;) 3 (;@1;) 3 (;@1;) 3 (;@1;) 3 (;@1;) 3 (;@1;) 3 (;@1;) 3 (;@1;) 3 (;@1;) 3 (;@1;) 3 (;@1;) 3 (;@1;) 3 (;@1;) 3 (;@1;) 3 (;@1;) 3 (;@1;) 3 (;@1;) 1 (;@3;) 3 (;@1;) 3 (;@1;) 3 (;@1;) 3 (;@1;) 0 (;@4;) 3 (;@1;)
          end
          i32.const 37
          local.set 3
          loop  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.const 10
              i32.sub
              br_table 2 (;@3;) 0 (;@5;) 0 (;@5;) 2 (;@3;) 0 (;@5;)
            end
            local.get 1
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            i32.ne
            if  ;; label = @5
              local.get 2
              i32.load8_u
              local.set 3
              br 1 (;@4;)
            end
          end
          local.get 1
          local.set 2
        end
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 1
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 2
    i32.store)
  ;; Function 609
  ;; Public source: FT_Stream_ReadFields | third_party/externals/freetype/src/base/ftbase.c | match: close
  (func $fn_609 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.eqz
    if  ;; label = @1
      i32.const 6
      return
    end
    local.get 0
    i32.eqz
    if  ;; label = @1
      i32.const 40
      return
    end
    local.get 0
    i32.load offset=32
    local.set 3
    block  ;; label = @1
      loop  ;; label = @2
        block  ;; label = @3
          block (result i32)  ;; label = @4
            block (result i32)  ;; label = @5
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
                                  local.get 1
                                  i32.load8_u
                                  local.tee 7
                                  i32.const 4
                                  i32.sub
                                  br_table 0 (;@15;) 8 (;@7;) 8 (;@7;) 8 (;@7;) 9 (;@6;) 9 (;@6;) 8 (;@7;) 8 (;@7;) 2 (;@13;) 2 (;@13;) 3 (;@12;) 3 (;@12;) 4 (;@11;) 4 (;@11;) 5 (;@10;) 5 (;@10;) 6 (;@9;) 6 (;@9;) 7 (;@8;) 7 (;@8;) 1 (;@14;) 1 (;@14;) 8 (;@7;)
                                end
                                local.get 0
                                i32.load offset=4
                                local.set 3
                                local.get 1
                                i32.load16_u offset=2
                                local.set 5
                                local.get 0
                                i32.load offset=20
                                local.tee 4
                                if  ;; label = @15
                                  local.get 3
                                  local.get 5
                                  i32.lt_u
                                  if  ;; label = @16
                                    i32.const 85
                                    local.set 6
                                    br 15 (;@1;)
                                  end
                                  local.get 0
                                  i32.load offset=28
                                  local.set 7
                                  i32.const 0
                                  local.set 6
                                  i32.const 0
                                  local.set 3
                                  local.get 5
                                  if  ;; label = @16
                                    local.get 7
                                    local.get 5
                                    local.get 7
                                    i32.load offset=4
                                    call_indirect (type 3)
                                    local.tee 3
                                    i32.eqz
                                    br_if 13 (;@3;)
                                    local.get 0
                                    i32.load offset=20
                                    local.set 4
                                  end
                                  local.get 0
                                  local.get 3
                                  i32.store
                                  local.get 0
                                  local.get 0
                                  i32.load offset=8
                                  local.get 3
                                  local.get 5
                                  local.get 4
                                  call_indirect (type 8)
                                  local.set 4
                                  local.get 0
                                  i32.load
                                  local.set 3
                                  local.get 4
                                  local.get 5
                                  i32.lt_u
                                  if  ;; label = @16
                                    local.get 3
                                    if  ;; label = @17
                                      local.get 7
                                      local.get 3
                                      local.get 7
                                      i32.load offset=8
                                      call_indirect (type 2)
                                    end
                                    local.get 0
                                    i32.const 0
                                    i32.store
                                    i32.const 85
                                    local.set 6
                                    i32.const 0
                                    local.set 3
                                  end
                                  local.get 0
                                  local.get 3
                                  i32.store offset=32
                                  local.get 0
                                  local.get 3
                                  local.get 5
                                  i32.add
                                  i32.const 0
                                  local.get 3
                                  select
                                  i32.store offset=36
                                  local.get 0
                                  local.get 0
                                  i32.load offset=8
                                  local.get 4
                                  i32.add
                                  i32.store offset=8
                                  i32.const 1
                                  local.get 4
                                  local.get 5
                                  i32.ge_u
                                  br_if 11 (;@4;)
                                  drop
                                  br 14 (;@1;)
                                end
                                i32.const 85
                                local.set 6
                                local.get 3
                                local.get 0
                                i32.load offset=8
                                local.tee 4
                                i32.le_u
                                br_if 13 (;@1;)
                                local.get 3
                                local.get 4
                                i32.sub
                                local.get 5
                                i32.lt_u
                                br_if 13 (;@1;)
                                local.get 0
                                local.get 4
                                local.get 5
                                i32.add
                                i32.store offset=8
                                local.get 0
                                local.get 0
                                i32.load
                                local.get 4
                                i32.add
                                local.tee 3
                                i32.store offset=32
                                local.get 0
                                local.get 3
                                local.get 5
                                i32.add
                                i32.store offset=36
                                i32.const 1
                                br 10 (;@4;)
                              end
                              local.get 1
                              i32.load8_u offset=1
                              local.tee 4
                              local.get 0
                              i32.load offset=36
                              local.get 3
                              i32.sub
                              i32.gt_u
                              if  ;; label = @14
                                i32.const 85
                                local.set 6
                                br 13 (;@1;)
                              end
                              block  ;; label = @14
                                local.get 7
                                i32.const 24
                                i32.ne
                                br_if 0 (;@14;)
                                local.get 4
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 2
                                local.get 1
                                i32.load16_u offset=2
                                i32.add
                                local.get 3
                                local.get 4
                                memory.copy
                              end
                              local.get 3
                              local.get 4
                              i32.add
                              local.set 3
                              local.get 8
                              br 9 (;@4;)
                            end
                            local.get 3
                            i32.const 2
                            i32.add
                            local.set 5
                            i32.const 16
                            local.set 6
                            local.get 3
                            i32.load8_u offset=1
                            local.get 3
                            i32.load8_u
                            i32.const 8
                            i32.shl
                            i32.or
                            br 7 (;@5;)
                          end
                          local.get 3
                          i32.const 2
                          i32.add
                          local.set 5
                          i32.const 16
                          local.set 6
                          local.get 3
                          i32.load16_u align=1
                          br 6 (;@5;)
                        end
                        local.get 3
                        i32.const 4
                        i32.add
                        local.set 5
                        i32.const 0
                        local.set 6
                        local.get 3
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
                        br 5 (;@5;)
                      end
                      local.get 3
                      i32.const 4
                      i32.add
                      local.set 5
                      i32.const 0
                      local.set 6
                      local.get 3
                      i32.load align=1
                      br 4 (;@5;)
                    end
                    i32.const 8
                    local.set 6
                    local.get 3
                    i32.const 3
                    i32.add
                    local.set 5
                    local.get 3
                    i32.load8_u offset=2
                    local.get 3
                    i32.load8_u offset=1
                    i32.const 8
                    i32.shl
                    local.get 3
                    i32.load8_u
                    i32.const 16
                    i32.shl
                    i32.or
                    i32.or
                    br 3 (;@5;)
                  end
                  i32.const 8
                  local.set 6
                  local.get 3
                  i32.const 3
                  i32.add
                  local.set 5
                  local.get 3
                  i32.load8_u
                  local.get 3
                  i32.load8_u offset=1
                  i32.const 8
                  i32.shl
                  local.get 3
                  i32.load8_u offset=2
                  i32.const 16
                  i32.shl
                  i32.or
                  i32.or
                  br 2 (;@5;)
                end
                local.get 0
                local.get 3
                i32.store offset=32
                i32.const 0
                local.set 6
                br 5 (;@1;)
              end
              local.get 3
              i32.const 1
              i32.add
              local.set 5
              i32.const 24
              local.set 6
              local.get 3
              i32.load8_u
            end
            local.tee 4
            local.get 6
            i32.shl
            local.get 6
            i32.shr_s
            local.get 4
            local.get 7
            i32.const 1
            i32.and
            select
            local.set 4
            local.get 2
            local.get 1
            i32.load16_u offset=2
            i32.add
            local.set 3
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 1
                    i32.load8_u offset=1
                    i32.const 1
                    i32.sub
                    br_table 0 (;@8;) 1 (;@7;) 2 (;@6;)
                  end
                  local.get 3
                  local.get 4
                  i32.store8
                  br 2 (;@5;)
                end
                local.get 3
                local.get 4
                i32.store16
                br 1 (;@5;)
              end
              local.get 3
              local.get 4
              i32.store
            end
            local.get 5
            local.set 3
            local.get 8
          end
          local.get 1
          i32.const 4
          i32.add
          local.set 1
          local.set 8
          br 1 (;@2;)
        end
      end
      local.get 0
      i32.const 0
      i32.store
      i32.const 64
      local.set 6
    end
    local.get 8
    i32.const 255
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=20
      if  ;; label = @2
        local.get 0
        i32.load
        local.tee 1
        if  ;; label = @3
          local.get 0
          i32.load offset=28
          local.tee 2
          local.get 1
          local.get 2
          i32.load offset=8
          call_indirect (type 2)
        end
        local.get 0
        i32.const 0
        i32.store
      end
      local.get 0
      i64.const 0
      i64.store offset=32 align=4
    end
    local.get 6)
  ;; Function 610
  ;; Public source: ft_mem_alloc | third_party/externals/freetype/src/base/ftbase.c | match: exact
  ;; Initial table slot: 1818
  (func $fn_610 (type 5) (param i32 i32 i32) (result i32)
    local.get 1
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 2
      i32.const 6
      i32.const 0
      local.get 1
      select
      i32.store
      i32.const 0
      return
    end
    local.get 0
    local.get 1
    local.get 0
    i32.load offset=4
    call_indirect (type 3)
    local.tee 0
    i32.eqz
    if  ;; label = @1
      local.get 2
      i32.const 64
      i32.store
      i32.const 0
      return
    end
    local.get 1
    if  ;; label = @1
      local.get 0
      i32.const 0
      local.get 1
      memory.fill
    end
    local.get 2
    i32.const 0
    i32.store
    local.get 0)
  ;; Function 611
  ;; Public source: hb_draw_close_path_nil(hb_draw_funcs_t*, void*, hb_draw_state_t*, void*) | third_party/externals/harfbuzz/src/hb-draw.cc | match: exact
  ;; Initial table slot: 1060, 1094, 1445, 2009, 3003, 3034, 3036, 3043, 3044, 3046, 3110, 3621, 3634, 3635, 3638, 3756, 4513, 4520, 5784, 6826, 6912, 7431, 7675
  (func $fn_611 (type 6) (param i32 i32 i32 i32))
  ;; Function 612
  (func $fn_612 (type 4) (param i32 i32 i32)
    (local i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 10
        i32.le_u
        if  ;; label = @3
          local.get 0
          local.get 2
          i32.store8 offset=11
          br 1 (;@2;)
        end
        local.get 2
        i32.const 2147483639
        i32.ge_u
        br_if 1 (;@1;)
        local.get 2
        i32.const 7
        i32.or
        local.tee 4
        i32.const 1
        i32.add
        call $allocate_or_abort_207
        local.set 3
        local.get 0
        local.get 4
        i32.const 2147483647
        i32.sub
        i32.store offset=8
        local.get 0
        local.get 3
        i32.store
        local.get 0
        local.get 2
        i32.store offset=4
        local.get 3
        local.set 0
      end
      local.get 2
      i32.const 1
      i32.add
      local.tee 2
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        memory.copy
      end
      return
    end
    call $fn_237
    unreachable)
  ;; Function 613
  ;; Direct callers in the API: pencil_canvas_draw_atlas, pencil_canvas_draw_glyphs, pencil_canvas_draw_points, pencil_font_get_glyphs, pencil_font_get_widths, pencil_font_mgr_make_from_data, pencil_path_builder_add_polygon, pencil_path_effect_make_dash ...
  (func $fn_613 (type 25)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 110823
    i32.store offset=8
    local.get 0
    i32.const 176
    i32.store offset=4
    local.get 0
    i32.const 56749
    i32.store
    i32.const 125774
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 614
  ;; Public source: fmodf | match: close
  ;; Direct callers in the API: pencil_path_effect_make_path1d
  (func $fn_614 (type 83) (param f32 f32) (result f32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.reinterpret_f32
        local.tee 2
        local.tee 6
        i32.const 1
        i32.shl
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.reinterpret_f32
        local.tee 7
        i32.const 23
        i32.shr_u
        i32.const 255
        i32.and
        local.tee 3
        i32.const 255
        i32.eq
        br_if 0 (;@2;)
        local.get 2
        i32.const 2147483647
        i32.and
        i32.const 2139095041
        i32.lt_u
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 1
      f32.mul
      local.tee 0
      local.get 0
      f32.div
      return
    end
    local.get 4
    local.get 7
    i32.const 1
    i32.shl
    local.tee 2
    i32.ge_u
    if  ;; label = @1
      local.get 0
      f32.const 0x0p+0 (;=0;)
      f32.mul
      local.get 0
      local.get 2
      local.get 4
      i32.eq
      select
      return
    end
    local.get 6
    i32.const 23
    i32.shr_u
    i32.const 255
    i32.and
    local.set 5
    block (result i32)  ;; label = @1
      local.get 3
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 3
        local.get 7
        i32.const 9
        i32.shl
        local.tee 2
        i32.const 0
        i32.ge_s
        if  ;; label = @3
          loop  ;; label = @4
            local.get 3
            i32.const 1
            i32.sub
            local.set 3
            local.get 2
            i32.const 1
            i32.shl
            local.tee 2
            i32.const 0
            i32.ge_s
            br_if 0 (;@4;)
          end
        end
        local.get 7
        i32.const 1
        local.get 3
        i32.sub
        i32.shl
        br 1 (;@1;)
      end
      local.get 7
      i32.const 8388607
      i32.and
      i32.const 8388608
      i32.or
    end
    local.set 2
    block (result i32)  ;; label = @1
      local.get 5
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 5
        local.get 6
        i32.const 9
        i32.shl
        local.tee 4
        i32.const 0
        i32.ge_s
        if  ;; label = @3
          loop  ;; label = @4
            local.get 5
            i32.const 1
            i32.sub
            local.set 5
            local.get 4
            i32.const 1
            i32.shl
            local.tee 4
            i32.const 0
            i32.ge_s
            br_if 0 (;@4;)
          end
        end
        local.get 6
        i32.const 1
        local.get 5
        i32.sub
        i32.shl
        br 1 (;@1;)
      end
      local.get 6
      i32.const 8388607
      i32.and
      i32.const 8388608
      i32.or
    end
    local.set 6
    local.get 3
    local.get 5
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 2
          local.get 6
          i32.sub
          local.tee 4
          i32.const 0
          i32.lt_s
          br_if 0 (;@3;)
          local.get 4
          local.tee 2
          br_if 0 (;@3;)
          local.get 0
          f32.const 0x0p+0 (;=0;)
          f32.mul
          return
        end
        local.get 2
        i32.const 1
        i32.shl
        local.set 2
        local.get 3
        i32.const 1
        i32.sub
        local.tee 3
        local.get 5
        i32.gt_s
        br_if 0 (;@2;)
      end
      local.get 5
      local.set 3
    end
    block  ;; label = @1
      local.get 2
      local.get 6
      i32.sub
      local.tee 4
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 4
      local.tee 2
      br_if 0 (;@1;)
      local.get 0
      f32.const 0x0p+0 (;=0;)
      f32.mul
      return
    end
    local.get 2
    i32.const 8388607
    i32.le_u
    if  ;; label = @1
      loop  ;; label = @2
        local.get 3
        i32.const 1
        i32.sub
        local.set 3
        local.get 2
        local.tee 4
        i32.const 1
        i32.shl
        local.set 2
        local.get 4
        i32.const 4194304
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 7
    i32.const -2147483648
    i32.and
    local.set 4
    local.get 3
    i32.const 0
    i32.gt_s
    if (result i32)  ;; label = @1
      local.get 2
      i32.const 8388608
      i32.sub
      local.get 3
      i32.const 23
      i32.shl
      i32.or
    else
      local.get 2
      i32.const 1
      local.get 3
      i32.sub
      i32.shr_u
    end
    local.get 4
    i32.or
    f32.reinterpret_i32)
  ;; Function 615
  ;; Public source: SkOpPtT::contains(SkOpPtT const*) const | src/pathops/SkOpSpan.cpp | match: exact
  (func $fn_615 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    local.set 2
    loop  ;; label = @1
      local.get 1
      local.get 2
      i32.load offset=20
      local.tee 2
      i32.ne
      if  ;; label = @2
        local.get 0
        local.get 2
        i32.ne
        br_if 1 (;@1;)
      end
    end
    local.get 0
    local.get 2
    i32.ne)
  ;; Function 616
  ;; Public source: SkMasks::getBlue(unsigned int) const | src/core/SkMasks.cpp | match: exact
  (func $fn_616 (type 3) (param i32 i32) (result i32)
    (local i32)
    block (result i32)  ;; label = @1
      i32.const 0
      local.get 0
      i32.load offset=32
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      drop
      local.get 0
      i32.load offset=24
      local.get 1
      i32.and
      local.get 0
      i32.load offset=28
      i32.shr_u
      local.tee 0
      local.get 2
      i32.const 7
      i32.gt_u
      br_if 0 (;@1;)
      drop
      local.get 0
      i32.const 255
      i32.and
      i32.const 1
      local.get 2
      i32.shl
      i32.add
      i32.const 846350
      i32.add
      i32.load8_u
    end
    i32.const 255
    i32.and)
  ;; Function 617
  ;; Public source: SkMasks::getGreen(unsigned int) const | src/core/SkMasks.cpp | match: exact
  (func $fn_617 (type 3) (param i32 i32) (result i32)
    (local i32)
    block (result i32)  ;; label = @1
      i32.const 0
      local.get 0
      i32.load offset=20
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      drop
      local.get 0
      i32.load offset=12
      local.get 1
      i32.and
      local.get 0
      i32.load offset=16
      i32.shr_u
      local.tee 0
      local.get 2
      i32.const 7
      i32.gt_u
      br_if 0 (;@1;)
      drop
      local.get 0
      i32.const 255
      i32.and
      i32.const 1
      local.get 2
      i32.shl
      i32.add
      i32.const 846350
      i32.add
      i32.load8_u
    end
    i32.const 255
    i32.and)
  ;; Function 618
  ;; Public source: SkMasks::getRed(unsigned int) const | src/core/SkMasks.cpp | match: exact
  (func $fn_618 (type 3) (param i32 i32) (result i32)
    (local i32)
    block (result i32)  ;; label = @1
      i32.const 0
      local.get 0
      i32.load offset=8
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      drop
      local.get 0
      i32.load
      local.get 1
      i32.and
      local.get 0
      i32.load offset=4
      i32.shr_u
      local.tee 0
      local.get 2
      i32.const 7
      i32.gt_u
      br_if 0 (;@1;)
      drop
      local.get 0
      i32.const 255
      i32.and
      i32.const 1
      local.get 2
      i32.shl
      i32.add
      i32.const 846350
      i32.add
      i32.load8_u
    end
    i32.const 255
    i32.and)
  ;; Function 619
  ;; Public source: WebPSafeCalloc | third_party/externals/libwebp/src/utils/utils.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_619 (type 99) (param i64 i32) (result i32)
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
      local.get 0
      i32.wrap_i64
      local.get 1
      call $fn_289
      local.set 2
    end
    local.get 2)
  ;; Function 620
  (func $fn_620 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 19
    global.set 0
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
                                                                      local.get 0
                                                                      i32.load8_u
                                                                      i32.const 1
                                                                      i32.sub
                                                                      br_table 0 (;@33;) 1 (;@32;) 2 (;@31;) 3 (;@30;) 4 (;@29;) 5 (;@28;) 6 (;@27;) 7 (;@26;) 8 (;@25;) 9 (;@24;) 10 (;@23;) 11 (;@22;) 12 (;@21;) 13 (;@20;) 14 (;@19;) 15 (;@18;) 16 (;@17;) 17 (;@16;) 18 (;@15;) 19 (;@14;) 20 (;@13;) 21 (;@12;) 22 (;@11;) 23 (;@10;) 24 (;@9;) 25 (;@8;) 26 (;@7;) 27 (;@6;) 28 (;@5;) 29 (;@4;) 30 (;@3;) 31 (;@2;) 32 (;@1;)
                                                                    end
                                                                    global.get 0
                                                                    i32.const 16
                                                                    i32.sub
                                                                    local.tee 8
                                                                    global.set 0
                                                                    local.get 1
                                                                    i32.load offset=4
                                                                    local.tee 2
                                                                    i32.load offset=18 align=1
                                                                    local.tee 3
                                                                    if (result i32)  ;; label = @33
                                                                      local.get 2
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
                                                                    local.set 6
                                                                    local.get 8
                                                                    i32.const 0
                                                                    i32.store offset=8
                                                                    local.get 8
                                                                    local.get 1
                                                                    i32.const 52
                                                                    i32.add
                                                                    i32.store offset=4
                                                                    local.get 1
                                                                    local.get 1
                                                                    i32.load8_u offset=52
                                                                    local.tee 3
                                                                    i32.const 1
                                                                    i32.xor
                                                                    i32.store8 offset=52
                                                                    block  ;; label = @33
                                                                      local.get 1
                                                                      i32.load offset=56
                                                                      local.tee 2
                                                                      i32.eqz
                                                                      if  ;; label = @34
                                                                        local.get 1
                                                                        local.get 8
                                                                        i32.const 4
                                                                        i32.add
                                                                        local.tee 2
                                                                        i32.store offset=56
                                                                        br 1 (;@33;)
                                                                      end
                                                                      local.get 3
                                                                      i32.const 1
                                                                      i32.and
                                                                      i32.eqz
                                                                      if  ;; label = @34
                                                                        local.get 1
                                                                        local.get 2
                                                                        i32.load
                                                                        i32.store offset=56
                                                                      end
                                                                      local.get 8
                                                                      local.get 1
                                                                      i32.load offset=60
                                                                      local.tee 2
                                                                      i32.store offset=8
                                                                      local.get 2
                                                                      local.get 8
                                                                      i32.const 4
                                                                      i32.add
                                                                      local.tee 2
                                                                      i32.store
                                                                    end
                                                                    local.get 1
                                                                    local.get 2
                                                                    i32.store offset=60
                                                                    block  ;; label = @33
                                                                      local.get 0
                                                                      i32.load offset=2 align=1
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
                                                                      local.get 7
                                                                      local.get 0
                                                                      i32.load8_u offset=1
                                                                      i32.add
                                                                      i32.ge_u
                                                                      br_if 0 (;@33;)
                                                                      local.get 6
                                                                      i32.const 4
                                                                      i32.add
                                                                      local.set 5
                                                                      loop  ;; label = @34
                                                                        local.get 8
                                                                        local.get 7
                                                                        i32.store offset=12
                                                                        local.get 8
                                                                        i32.load offset=4
                                                                        i32.load offset=4
                                                                        local.tee 2
                                                                        local.get 8
                                                                        i32.const 4
                                                                        i32.add
                                                                        i32.ne
                                                                        if  ;; label = @35
                                                                          local.get 2
                                                                          i32.load offset=8
                                                                          local.get 7
                                                                          i32.eq
                                                                          br_if 2 (;@33;)
                                                                        end
                                                                        i32.const 810032
                                                                        local.get 5
                                                                        local.get 7
                                                                        i32.const 2
                                                                        i32.shl
                                                                        i32.add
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
                                                                        local.get 7
                                                                        i32.le_u
                                                                        select
                                                                        i32.load align=1
                                                                        local.tee 2
                                                                        if (result i32)  ;; label = @35
                                                                          local.get 6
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
                                                                        else
                                                                          i32.const 810032
                                                                        end
                                                                        local.set 4
                                                                        block  ;; label = @35
                                                                          local.get 1
                                                                          i32.load offset=64
                                                                          local.tee 3
                                                                          i32.const 0
                                                                          i32.le_s
                                                                          br_if 0 (;@35;)
                                                                          local.get 1
                                                                          i32.load offset=68
                                                                          local.tee 2
                                                                          i32.const 0
                                                                          i32.le_s
                                                                          br_if 0 (;@35;)
                                                                          local.get 1
                                                                          local.get 2
                                                                          i32.const 1
                                                                          i32.sub
                                                                          i32.store offset=68
                                                                          local.get 1
                                                                          local.get 3
                                                                          i32.const 1
                                                                          i32.sub
                                                                          i32.store offset=64
                                                                          local.get 4
                                                                          local.get 1
                                                                          call $fn_620
                                                                          local.get 1
                                                                          local.get 1
                                                                          i32.load offset=64
                                                                          i32.const 1
                                                                          i32.add
                                                                          i32.store offset=64
                                                                        end
                                                                        local.get 7
                                                                        i32.const 1
                                                                        i32.add
                                                                        local.tee 7
                                                                        local.get 0
                                                                        i32.load8_u offset=1
                                                                        local.get 0
                                                                        i32.load offset=2 align=1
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
                                                                        i32.add
                                                                        i32.lt_u
                                                                        br_if 0 (;@34;)
                                                                      end
                                                                    end
                                                                    local.get 8
                                                                    i32.load offset=4
                                                                    local.tee 1
                                                                    local.get 8
                                                                    i32.load offset=8
                                                                    local.tee 0
                                                                    i32.store offset=8
                                                                    local.get 0
                                                                    if  ;; label = @33
                                                                      local.get 0
                                                                      local.get 1
                                                                      i32.store
                                                                    end
                                                                    local.get 1
                                                                    i32.load8_u
                                                                    local.tee 0
                                                                    i32.const 1
                                                                    i32.eq
                                                                    if  ;; label = @33
                                                                      local.get 1
                                                                      local.get 1
                                                                      i32.load offset=4
                                                                      i32.load offset=4
                                                                      i32.store offset=4
                                                                    end
                                                                    local.get 1
                                                                    local.get 0
                                                                    i32.const 1
                                                                    i32.xor
                                                                    i32.store8
                                                                    local.get 8
                                                                    i32.const 16
                                                                    i32.add
                                                                    global.set 0
                                                                    br 31 (;@1;)
                                                                  end
                                                                  local.get 0
                                                                  i32.load16_u offset=3 align=1
                                                                  local.set 5
                                                                  local.get 0
                                                                  i32.load16_u offset=1 align=1
                                                                  local.set 3
                                                                  local.get 19
                                                                  local.get 1
                                                                  i32.load offset=32
                                                                  local.tee 0
                                                                  i32.store offset=12
                                                                  block (result i32)  ;; label = @32
                                                                    i32.const 1
                                                                    local.get 3
                                                                    i32.const 65535
                                                                    i32.eq
                                                                    br_if 0 (;@32;)
                                                                    drop
                                                                    local.get 1
                                                                    i32.load offset=8
                                                                    local.tee 0
                                                                    i32.load offset=64
                                                                    local.set 2
                                                                    local.get 0
                                                                    local.get 1
                                                                    i32.load offset=12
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
                                                                    local.get 19
                                                                    i32.const 12
                                                                    i32.add
                                                                    local.get 0
                                                                    i32.load offset=68
                                                                    local.tee 0
                                                                    if (result i32)  ;; label = @33
                                                                      local.get 0
                                                                      i32.load offset=52
                                                                    else
                                                                      i32.const 0
                                                                    end
                                                                    local.get 2
                                                                    call_indirect (type 10)
                                                                    if  ;; label = @33
                                                                      local.get 19
                                                                      i32.load offset=12
                                                                      local.set 0
                                                                      i32.const 0
                                                                      br 1 (;@32;)
                                                                    end
                                                                    i32.const 810032
                                                                    local.get 1
                                                                    i32.load offset=20
                                                                    local.get 3
                                                                    i32.const 2
                                                                    i32.shl
                                                                    i32.add
                                                                    local.get 1
                                                                    i32.load offset=24
                                                                    local.get 3
                                                                    i32.le_u
                                                                    select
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
                                                                    local.set 0
                                                                    i32.const 0
                                                                  end
                                                                  local.set 3
                                                                  local.get 1
                                                                  i32.load offset=8
                                                                  local.tee 4
                                                                  i32.load offset=36
                                                                  local.set 2
                                                                  local.get 4
                                                                  local.get 1
                                                                  i32.load offset=12
                                                                  local.get 3
                                                                  local.get 5
                                                                  i32.const 8
                                                                  i32.shl
                                                                  local.get 5
                                                                  i32.const 65280
                                                                  i32.and
                                                                  i32.const 8
                                                                  i32.shr_u
                                                                  i32.or
                                                                  i32.extend16_s
                                                                  f32.convert_i32_s
                                                                  f32.const 0x1p-14 (;=6.10352e-05;)
                                                                  f32.mul
                                                                  local.get 0
                                                                  i32.const 255
                                                                  i32.and
                                                                  f32.convert_i32_u
                                                                  f32.mul
                                                                  i32.trunc_sat_f32_u
                                                                  i32.const 255
                                                                  i32.and
                                                                  local.get 0
                                                                  i32.const -256
                                                                  i32.and
                                                                  i32.or
                                                                  local.get 4
                                                                  i32.load offset=68
                                                                  local.tee 0
                                                                  if (result i32)  ;; label = @32
                                                                    local.get 0
                                                                    i32.load offset=24
                                                                  else
                                                                    i32.const 0
                                                                  end
                                                                  local.get 2
                                                                  call_indirect (type 9)
                                                                  br 30 (;@1;)
                                                                end
                                                                local.get 0
                                                                i32.load offset=5 align=1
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
                                                                local.set 9
                                                                global.get 0
                                                                i32.const 16
                                                                i32.sub
                                                                local.tee 11
                                                                global.set 0
                                                                local.get 0
                                                                i32.load16_u offset=1 align=1
                                                                local.set 7
                                                                block  ;; label = @31
                                                                  local.get 9
                                                                  i32.const -1
                                                                  i32.eq
                                                                  br_if 0 (;@31;)
                                                                  local.get 1
                                                                  i32.load offset=36
                                                                  local.tee 3
                                                                  i32.load offset=12
                                                                  local.tee 6
                                                                  i32.eqz
                                                                  br_if 0 (;@31;)
                                                                  local.get 3
                                                                  i32.load offset=4
                                                                  local.tee 2
                                                                  if  ;; label = @32
                                                                    local.get 2
                                                                    local.get 9
                                                                    call $fn_270
                                                                    local.set 9
                                                                    local.get 3
                                                                    i32.load offset=12
                                                                    local.set 6
                                                                  end
                                                                  local.get 9
                                                                  i32.const 16
                                                                  i32.shr_u
                                                                  local.tee 5
                                                                  local.get 3
                                                                  i32.load
                                                                  local.tee 8
                                                                  i32.load16_u offset=6 align=1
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
                                                                  br_if 0 (;@31;)
                                                                  local.get 3
                                                                  i32.load offset=20
                                                                  local.set 4
                                                                  local.get 3
                                                                  i32.load offset=8
                                                                  local.set 3
                                                                  local.get 8
                                                                  local.get 5
                                                                  i32.const 2
                                                                  i32.shl
                                                                  i32.add
                                                                  i32.load offset=8 align=1
                                                                  local.tee 2
                                                                  if (result i32)  ;; label = @32
                                                                    local.get 8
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
                                                                  else
                                                                    i32.const 810032
                                                                  end
                                                                  local.set 5
                                                                  local.get 8
                                                                  i32.load offset=2 align=1
                                                                  local.tee 2
                                                                  if (result i32)  ;; label = @32
                                                                    local.get 8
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
                                                                  else
                                                                    i32.const 810032
                                                                  end
                                                                  local.set 2
                                                                  local.get 5
                                                                  i32.load16_u offset=4 align=1
                                                                  i32.eqz
                                                                  br_if 0 (;@31;)
                                                                  local.get 5
                                                                  local.get 9
                                                                  i32.const 65535
                                                                  i32.and
                                                                  local.get 3
                                                                  local.get 6
                                                                  local.get 2
                                                                  local.get 4
                                                                  call $fn_274
                                                                  local.set 20
                                                                end
                                                                local.get 0
                                                                i32.load16_u offset=3 align=1
                                                                local.set 4
                                                                local.get 11
                                                                local.get 1
                                                                i32.load offset=32
                                                                local.tee 9
                                                                i32.store offset=12
                                                                block (result i32)  ;; label = @31
                                                                  i32.const 1
                                                                  local.get 7
                                                                  i32.const 65535
                                                                  i32.eq
                                                                  br_if 0 (;@31;)
                                                                  drop
                                                                  local.get 1
                                                                  i32.load offset=8
                                                                  local.tee 0
                                                                  i32.load offset=64
                                                                  local.set 2
                                                                  local.get 0
                                                                  local.get 1
                                                                  i32.load offset=12
                                                                  local.get 7
                                                                  i32.const 8
                                                                  i32.shl
                                                                  local.get 7
                                                                  i32.const 8
                                                                  i32.shr_u
                                                                  i32.or
                                                                  i32.const 65535
                                                                  i32.and
                                                                  local.tee 3
                                                                  local.get 11
                                                                  i32.const 12
                                                                  i32.add
                                                                  local.get 0
                                                                  i32.load offset=68
                                                                  local.tee 0
                                                                  if (result i32)  ;; label = @32
                                                                    local.get 0
                                                                    i32.load offset=52
                                                                  else
                                                                    i32.const 0
                                                                  end
                                                                  local.get 2
                                                                  call_indirect (type 10)
                                                                  if  ;; label = @32
                                                                    local.get 11
                                                                    i32.load offset=12
                                                                    local.set 9
                                                                    i32.const 0
                                                                    br 1 (;@31;)
                                                                  end
                                                                  i32.const 810032
                                                                  local.get 1
                                                                  i32.load offset=20
                                                                  local.get 3
                                                                  i32.const 2
                                                                  i32.shl
                                                                  i32.add
                                                                  local.get 1
                                                                  i32.load offset=24
                                                                  local.get 3
                                                                  i32.le_u
                                                                  select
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
                                                                  local.set 9
                                                                  i32.const 0
                                                                end
                                                                local.set 0
                                                                local.get 1
                                                                i32.load offset=8
                                                                local.tee 3
                                                                i32.load offset=36
                                                                local.set 2
                                                                local.get 3
                                                                local.get 1
                                                                i32.load offset=12
                                                                local.get 0
                                                                local.get 20
                                                                local.get 4
                                                                i32.const 8
                                                                i32.shl
                                                                local.get 4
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
                                                                local.get 9
                                                                i32.const 255
                                                                i32.and
                                                                f32.convert_i32_u
                                                                f32.mul
                                                                i32.trunc_sat_f32_u
                                                                i32.const 255
                                                                i32.and
                                                                local.get 9
                                                                i32.const -256
                                                                i32.and
                                                                i32.or
                                                                local.get 3
                                                                i32.load offset=68
                                                                local.tee 0
                                                                if (result i32)  ;; label = @31
                                                                  local.get 0
                                                                  i32.load offset=24
                                                                else
                                                                  i32.const 0
                                                                end
                                                                local.get 2
                                                                call_indirect (type 9)
                                                                local.get 11
                                                                i32.const 16
                                                                i32.add
                                                                global.set 0
                                                                br 29 (;@1;)
                                                              end
                                                              global.get 0
                                                              i32.const -64
                                                              i32.add
                                                              local.tee 5
                                                              global.set 0
                                                              local.get 0
                                                              i32.load8_u offset=3
                                                              local.set 4
                                                              local.get 0
                                                              i32.load8_u offset=2
                                                              local.set 3
                                                              local.get 0
                                                              i32.load8_u offset=1
                                                              local.set 2
                                                              local.get 5
                                                              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                                              v128.store offset=44 align=4
                                                              local.get 5
                                                              i32.const 0
                                                              i32.store offset=60
                                                              local.get 5
                                                              i32.const 4572
                                                              i32.store offset=24
                                                              local.get 5
                                                              local.get 1
                                                              i32.store offset=20
                                                              local.get 5
                                                              i32.const 4573
                                                              i32.store offset=16
                                                              local.get 5
                                                              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                                              v128.store offset=28 align=4
                                                              local.get 5
                                                              local.get 0
                                                              local.get 4
                                                              local.get 3
                                                              i32.const 8
                                                              i32.shl
                                                              local.get 2
                                                              i32.const 16
                                                              i32.shl
                                                              i32.or
                                                              i32.or
                                                              local.tee 2
                                                              i32.add
                                                              i32.const 810032
                                                              local.get 2
                                                              select
                                                              i32.store offset=12
                                                              local.get 1
                                                              i32.load offset=8
                                                              local.tee 3
                                                              i32.load offset=44
                                                              local.set 2
                                                              local.get 3
                                                              local.get 1
                                                              i32.load offset=12
                                                              local.get 5
                                                              i32.const 12
                                                              i32.add
                                                              local.get 0
                                                              i32.load16_u offset=4 align=1
                                                              local.tee 1
                                                              i32.const 8
                                                              i32.shl
                                                              local.get 1
                                                              i32.const 65280
                                                              i32.and
                                                              i32.const 8
                                                              i32.shr_u
                                                              i32.or
                                                              i32.extend16_s
                                                              f32.convert_i32_s
                                                              f32.const 0x0p+0 (;=0;)
                                                              f32.add
                                                              local.get 0
                                                              i32.load16_u offset=6 align=1
                                                              local.tee 1
                                                              i32.const 8
                                                              i32.shl
                                                              local.get 1
                                                              i32.const 65280
                                                              i32.and
                                                              i32.const 8
                                                              i32.shr_u
                                                              i32.or
                                                              i32.extend16_s
                                                              f32.convert_i32_s
                                                              f32.const 0x0p+0 (;=0;)
                                                              f32.add
                                                              local.get 0
                                                              i32.load16_u offset=8 align=1
                                                              local.tee 1
                                                              i32.const 8
                                                              i32.shl
                                                              local.get 1
                                                              i32.const 65280
                                                              i32.and
                                                              i32.const 8
                                                              i32.shr_u
                                                              i32.or
                                                              i32.extend16_s
                                                              f32.convert_i32_s
                                                              f32.const 0x0p+0 (;=0;)
                                                              f32.add
                                                              local.get 0
                                                              i32.load16_u offset=10 align=1
                                                              local.tee 1
                                                              i32.const 8
                                                              i32.shl
                                                              local.get 1
                                                              i32.const 65280
                                                              i32.and
                                                              i32.const 8
                                                              i32.shr_u
                                                              i32.or
                                                              i32.extend16_s
                                                              f32.convert_i32_s
                                                              f32.const 0x0p+0 (;=0;)
                                                              f32.add
                                                              local.get 0
                                                              i32.load16_u offset=12 align=1
                                                              local.tee 1
                                                              i32.const 8
                                                              i32.shl
                                                              local.get 1
                                                              i32.const 65280
                                                              i32.and
                                                              i32.const 8
                                                              i32.shr_u
                                                              i32.or
                                                              i32.extend16_s
                                                              f32.convert_i32_s
                                                              f32.const 0x0p+0 (;=0;)
                                                              f32.add
                                                              local.get 0
                                                              i32.load16_u offset=14 align=1
                                                              local.tee 0
                                                              i32.const 8
                                                              i32.shl
                                                              local.get 0
                                                              i32.const 65280
                                                              i32.and
                                                              i32.const 8
                                                              i32.shr_u
                                                              i32.or
                                                              i32.extend16_s
                                                              f32.convert_i32_s
                                                              f32.const 0x0p+0 (;=0;)
                                                              f32.add
                                                              local.get 3
                                                              i32.load offset=68
                                                              local.tee 0
                                                              if (result i32)  ;; label = @30
                                                                local.get 0
                                                                i32.load offset=32
                                                              else
                                                                i32.const 0
                                                              end
                                                              local.get 2
                                                              call_indirect (type 22)
                                                              local.get 5
                                                              i32.const -64
                                                              i32.sub
                                                              global.set 0
                                                              br 28 (;@1;)
                                                            end
                                                            local.get 0
                                                            i32.load offset=16 align=1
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
                                                            global.get 0
                                                            i32.const -64
                                                            i32.add
                                                            local.tee 12
                                                            global.set 0
                                                            local.get 0
                                                            i32.load8_u offset=3
                                                            local.set 5
                                                            local.get 0
                                                            i32.load8_u offset=2
                                                            local.set 4
                                                            local.get 0
                                                            i32.load8_u offset=1
                                                            local.set 3
                                                            local.get 12
                                                            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                                            v128.store offset=44 align=4
                                                            local.get 12
                                                            i32.const 0
                                                            i32.store offset=60
                                                            local.get 12
                                                            i32.const 4574
                                                            i32.store offset=24
                                                            local.get 12
                                                            local.get 1
                                                            i32.store offset=20
                                                            local.get 12
                                                            i32.const 4575
                                                            i32.store offset=16
                                                            local.get 12
                                                            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                                            v128.store offset=28 align=4
                                                            local.get 12
                                                            local.get 0
                                                            local.get 5
                                                            local.get 4
                                                            i32.const 8
                                                            i32.shl
                                                            local.get 3
                                                            i32.const 16
                                                            i32.shl
                                                            i32.or
                                                            i32.or
                                                            local.tee 3
                                                            i32.add
                                                            i32.const 810032
                                                            local.get 3
                                                            select
                                                            i32.store offset=12
                                                            local.get 0
                                                            i32.load16_u offset=4 align=1
                                                            local.set 13
                                                            local.get 1
                                                            i32.load offset=12
                                                            local.set 11
                                                            local.get 1
                                                            i32.load offset=8
                                                            local.set 18
                                                            block (result f32)  ;; label = @29
                                                              f32.const 0x0p+0 (;=0;)
                                                              local.get 2
                                                              i32.const -1
                                                              i32.eq
                                                              local.tee 8
                                                              br_if 0 (;@29;)
                                                              drop
                                                              f32.const 0x0p+0 (;=0;)
                                                              local.get 1
                                                              i32.load offset=36
                                                              local.tee 5
                                                              i32.load offset=12
                                                              local.tee 10
                                                              i32.eqz
                                                              br_if 0 (;@29;)
                                                              drop
                                                              local.get 2
                                                              local.set 3
                                                              local.get 5
                                                              i32.load offset=4
                                                              local.tee 4
                                                              if  ;; label = @30
                                                                local.get 4
                                                                local.get 2
                                                                call $fn_270
                                                                local.set 3
                                                                local.get 5
                                                                i32.load offset=12
                                                                local.set 10
                                                              end
                                                              f32.const 0x0p+0 (;=0;)
                                                              local.get 3
                                                              i32.const 16
                                                              i32.shr_u
                                                              local.tee 7
                                                              local.get 5
                                                              i32.load
                                                              local.tee 9
                                                              i32.load16_u offset=6 align=1
                                                              local.tee 4
                                                              i32.const 8
                                                              i32.shl
                                                              local.get 4
                                                              i32.const 8
                                                              i32.shr_u
                                                              i32.or
                                                              i32.const 65535
                                                              i32.and
                                                              i32.ge_u
                                                              br_if 0 (;@29;)
                                                              drop
                                                              local.get 5
                                                              i32.load offset=20
                                                              local.set 6
                                                              local.get 5
                                                              i32.load offset=8
                                                              local.set 5
                                                              local.get 9
                                                              local.get 7
                                                              i32.const 2
                                                              i32.shl
                                                              i32.add
                                                              i32.load offset=8 align=1
                                                              local.tee 4
                                                              if (result i32)  ;; label = @30
                                                                local.get 9
                                                                local.get 4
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
                                                                i32.add
                                                              else
                                                                i32.const 810032
                                                              end
                                                              local.set 7
                                                              local.get 9
                                                              i32.load offset=2 align=1
                                                              local.tee 4
                                                              if (result i32)  ;; label = @30
                                                                local.get 9
                                                                local.get 4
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
                                                                i32.add
                                                              else
                                                                i32.const 810032
                                                              end
                                                              local.set 4
                                                              f32.const 0x0p+0 (;=0;)
                                                              local.get 7
                                                              i32.load16_u offset=4 align=1
                                                              i32.eqz
                                                              br_if 0 (;@29;)
                                                              drop
                                                              local.get 7
                                                              local.get 3
                                                              i32.const 65535
                                                              i32.and
                                                              local.get 5
                                                              local.get 10
                                                              local.get 4
                                                              local.get 6
                                                              call $fn_274
                                                            end
                                                            local.set 23
                                                            local.get 0
                                                            i32.load16_u offset=6 align=1
                                                            local.set 15
                                                            block  ;; label = @29
                                                              local.get 8
                                                              br_if 0 (;@29;)
                                                              local.get 1
                                                              i32.load offset=36
                                                              local.tee 5
                                                              i32.load offset=12
                                                              local.tee 10
                                                              i32.eqz
                                                              br_if 0 (;@29;)
                                                              local.get 2
                                                              i32.const 1
                                                              i32.add
                                                              local.set 3
                                                              local.get 5
                                                              i32.load offset=4
                                                              local.tee 4
                                                              if  ;; label = @30
                                                                local.get 4
                                                                local.get 3
                                                                call $fn_270
                                                                local.set 3
                                                                local.get 5
                                                                i32.load offset=12
                                                                local.set 10
                                                              end
                                                              local.get 3
                                                              i32.const 16
                                                              i32.shr_u
                                                              local.tee 7
                                                              local.get 5
                                                              i32.load
                                                              local.tee 8
                                                              i32.load16_u offset=6 align=1
                                                              local.tee 4
                                                              i32.const 8
                                                              i32.shl
                                                              local.get 4
                                                              i32.const 8
                                                              i32.shr_u
                                                              i32.or
                                                              i32.const 65535
                                                              i32.and
                                                              i32.ge_u
                                                              br_if 0 (;@29;)
                                                              local.get 5
                                                              i32.load offset=20
                                                              local.set 6
                                                              local.get 5
                                                              i32.load offset=8
                                                              local.set 5
                                                              local.get 8
                                                              local.get 7
                                                              i32.const 2
                                                              i32.shl
                                                              i32.add
                                                              i32.load offset=8 align=1
                                                              local.tee 4
                                                              if (result i32)  ;; label = @30
                                                                local.get 8
                                                                local.get 4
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
                                                                i32.add
                                                              else
                                                                i32.const 810032
                                                              end
                                                              local.set 7
                                                              local.get 8
                                                              i32.load offset=2 align=1
                                                              local.tee 4
                                                              if (result i32)  ;; label = @30
                                                                local.get 8
                                                                local.get 4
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
                                                                i32.add
                                                              else
                                                                i32.const 810032
                                                              end
                                                              local.set 4
                                                              local.get 7
                                                              i32.load16_u offset=4 align=1
                                                              i32.eqz
                                                              br_if 0 (;@29;)
                                                              local.get 7
                                                              local.get 3
                                                              i32.const 65535
                                                              i32.and
                                                              local.get 5
                                                              local.get 10
                                                              local.get 4
                                                              local.get 6
                                                              call $fn_274
                                                              local.set 24
                                                            end
                                                            local.get 0
                                                            i32.load16_u offset=8 align=1
                                                            local.set 14
                                                            block (result f32)  ;; label = @29
                                                              f32.const 0x0p+0 (;=0;)
                                                              local.get 2
                                                              i32.const -1
                                                              i32.eq
                                                              local.tee 7
                                                              br_if 0 (;@29;)
                                                              drop
                                                              f32.const 0x0p+0 (;=0;)
                                                              local.get 1
                                                              i32.load offset=36
                                                              local.tee 4
                                                              i32.load offset=12
                                                              local.tee 10
                                                              i32.eqz
                                                              br_if 0 (;@29;)
                                                              drop
                                                              local.get 2
                                                              i32.const 2
                                                              i32.add
                                                              local.set 9
                                                              local.get 4
                                                              i32.load offset=4
                                                              local.tee 3
                                                              if  ;; label = @30
                                                                local.get 3
                                                                local.get 9
                                                                call $fn_270
                                                                local.set 9
                                                                local.get 4
                                                                i32.load offset=12
                                                                local.set 10
                                                              end
                                                              f32.const 0x0p+0 (;=0;)
                                                              local.get 9
                                                              i32.const 16
                                                              i32.shr_u
                                                              local.tee 6
                                                              local.get 4
                                                              i32.load
                                                              local.tee 8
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
                                                              i32.ge_u
                                                              br_if 0 (;@29;)
                                                              drop
                                                              local.get 4
                                                              i32.load offset=20
                                                              local.set 5
                                                              local.get 4
                                                              i32.load offset=8
                                                              local.set 4
                                                              local.get 8
                                                              local.get 6
                                                              i32.const 2
                                                              i32.shl
                                                              i32.add
                                                              i32.load offset=8 align=1
                                                              local.tee 3
                                                              if (result i32)  ;; label = @30
                                                                local.get 8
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
                                                              local.set 6
                                                              local.get 8
                                                              i32.load offset=2 align=1
                                                              local.tee 3
                                                              if (result i32)  ;; label = @30
                                                                local.get 8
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
                                                              local.set 3
                                                              f32.const 0x0p+0 (;=0;)
                                                              local.get 6
                                                              i32.load16_u offset=4 align=1
                                                              i32.eqz
                                                              br_if 0 (;@29;)
                                                              drop
                                                              local.get 6
                                                              local.get 9
                                                              i32.const 65535
                                                              i32.and
                                                              local.get 4
                                                              local.get 10
                                                              local.get 3
                                                              local.get 5
                                                              call $fn_274
                                                            end
                                                            local.set 21
                                                            local.get 0
                                                            i32.load16_u offset=10 align=1
                                                            local.set 16
                                                            block  ;; label = @29
                                                              local.get 7
                                                              br_if 0 (;@29;)
                                                              local.get 1
                                                              i32.load offset=36
                                                              local.tee 4
                                                              i32.load offset=12
                                                              local.tee 10
                                                              i32.eqz
                                                              br_if 0 (;@29;)
                                                              local.get 2
                                                              i32.const 3
                                                              i32.add
                                                              local.set 9
                                                              local.get 4
                                                              i32.load offset=4
                                                              local.tee 3
                                                              if  ;; label = @30
                                                                local.get 3
                                                                local.get 9
                                                                call $fn_270
                                                                local.set 9
                                                                local.get 4
                                                                i32.load offset=12
                                                                local.set 10
                                                              end
                                                              local.get 9
                                                              i32.const 16
                                                              i32.shr_u
                                                              local.tee 6
                                                              local.get 4
                                                              i32.load
                                                              local.tee 7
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
                                                              i32.ge_u
                                                              br_if 0 (;@29;)
                                                              local.get 4
                                                              i32.load offset=20
                                                              local.set 5
                                                              local.get 4
                                                              i32.load offset=8
                                                              local.set 4
                                                              local.get 7
                                                              local.get 6
                                                              i32.const 2
                                                              i32.shl
                                                              i32.add
                                                              i32.load offset=8 align=1
                                                              local.tee 3
                                                              if (result i32)  ;; label = @30
                                                                local.get 7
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
                                                              local.set 6
                                                              local.get 7
                                                              i32.load offset=2 align=1
                                                              local.tee 3
                                                              if (result i32)  ;; label = @30
                                                                local.get 7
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
                                                              local.set 3
                                                              local.get 6
                                                              i32.load16_u offset=4 align=1
                                                              i32.eqz
                                                              br_if 0 (;@29;)
                                                              local.get 6
                                                              local.get 9
                                                              i32.const 65535
                                                              i32.and
                                                              local.get 4
                                                              local.get 10
                                                              local.get 3
                                                              local.get 5
                                                              call $fn_274
                                                              local.set 25
                                                            end
                                                            local.get 0
                                                            i32.load16_u offset=12 align=1
                                                            local.set 10
                                                            block (result f32)  ;; label = @29
                                                              f32.const 0x0p+0 (;=0;)
                                                              local.get 2
                                                              i32.const -1
                                                              i32.eq
                                                              local.tee 8
                                                              br_if 0 (;@29;)
                                                              drop
                                                              f32.const 0x0p+0 (;=0;)
                                                              local.get 1
                                                              i32.load offset=36
                                                              local.tee 5
                                                              i32.load offset=12
                                                              local.tee 9
                                                              i32.eqz
                                                              br_if 0 (;@29;)
                                                              drop
                                                              local.get 2
                                                              i32.const 4
                                                              i32.add
                                                              local.set 3
                                                              local.get 5
                                                              i32.load offset=4
                                                              local.tee 4
                                                              if  ;; label = @30
                                                                local.get 4
                                                                local.get 3
                                                                call $fn_270
                                                                local.set 3
                                                                local.get 5
                                                                i32.load offset=12
                                                                local.set 9
                                                              end
                                                              f32.const 0x0p+0 (;=0;)
                                                              local.get 3
                                                              i32.const 16
                                                              i32.shr_u
                                                              local.tee 7
                                                              local.get 5
                                                              i32.load
                                                              local.tee 17
                                                              i32.load16_u offset=6 align=1
                                                              local.tee 4
                                                              i32.const 8
                                                              i32.shl
                                                              local.get 4
                                                              i32.const 8
                                                              i32.shr_u
                                                              i32.or
                                                              i32.const 65535
                                                              i32.and
                                                              i32.ge_u
                                                              br_if 0 (;@29;)
                                                              drop
                                                              local.get 5
                                                              i32.load offset=20
                                                              local.set 6
                                                              local.get 5
                                                              i32.load offset=8
                                                              local.set 5
                                                              local.get 17
                                                              local.get 7
                                                              i32.const 2
                                                              i32.shl
                                                              i32.add
                                                              i32.load offset=8 align=1
                                                              local.tee 4
                                                              if (result i32)  ;; label = @30
                                                                local.get 17
                                                                local.get 4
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
                                                                i32.add
                                                              else
                                                                i32.const 810032
                                                              end
                                                              local.set 7
                                                              local.get 17
                                                              i32.load offset=2 align=1
                                                              local.tee 4
                                                              if (result i32)  ;; label = @30
                                                                local.get 17
                                                                local.get 4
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
                                                                i32.add
                                                              else
                                                                i32.const 810032
                                                              end
                                                              local.set 4
                                                              f32.const 0x0p+0 (;=0;)
                                                              local.get 7
                                                              i32.load16_u offset=4 align=1
                                                              i32.eqz
                                                              br_if 0 (;@29;)
                                                              drop
                                                              local.get 7
                                                              local.get 3
                                                              i32.const 65535
                                                              i32.and
                                                              local.get 5
                                                              local.get 9
                                                              local.get 4
                                                              local.get 6
                                                              call $fn_274
                                                            end
                                                            local.set 20
                                                            local.get 0
                                                            i32.load16_u offset=14 align=1
                                                            local.set 4
                                                            block  ;; label = @29
                                                              local.get 8
                                                              br_if 0 (;@29;)
                                                              local.get 1
                                                              i32.load offset=36
                                                              local.tee 1
                                                              i32.load offset=12
                                                              local.tee 9
                                                              i32.eqz
                                                              br_if 0 (;@29;)
                                                              local.get 2
                                                              i32.const 5
                                                              i32.add
                                                              local.set 6
                                                              local.get 1
                                                              i32.load offset=4
                                                              local.tee 0
                                                              if  ;; label = @30
                                                                local.get 0
                                                                local.get 6
                                                                call $fn_270
                                                                local.set 6
                                                                local.get 1
                                                                i32.load offset=12
                                                                local.set 9
                                                              end
                                                              local.get 6
                                                              i32.const 16
                                                              i32.shr_u
                                                              local.tee 3
                                                              local.get 1
                                                              i32.load
                                                              local.tee 5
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
                                                              i32.ge_u
                                                              br_if 0 (;@29;)
                                                              local.get 1
                                                              i32.load offset=20
                                                              local.set 2
                                                              local.get 1
                                                              i32.load offset=8
                                                              local.set 1
                                                              local.get 5
                                                              local.get 3
                                                              i32.const 2
                                                              i32.shl
                                                              i32.add
                                                              i32.load offset=8 align=1
                                                              local.tee 0
                                                              if (result i32)  ;; label = @30
                                                                local.get 5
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
                                                                i32.add
                                                              else
                                                                i32.const 810032
                                                              end
                                                              local.set 3
                                                              local.get 5
                                                              i32.load offset=2 align=1
                                                              local.tee 0
                                                              if (result i32)  ;; label = @30
                                                                local.get 5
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
                                                                i32.add
                                                              else
                                                                i32.const 810032
                                                              end
                                                              local.set 0
                                                              local.get 3
                                                              i32.load16_u offset=4 align=1
                                                              i32.eqz
                                                              br_if 0 (;@29;)
                                                              local.get 3
                                                              local.get 6
                                                              i32.const 65535
                                                              i32.and
                                                              local.get 1
                                                              local.get 9
                                                              local.get 0
                                                              local.get 2
                                                              call $fn_274
                                                              local.set 22
                                                            end
                                                            local.get 18
                                                            i32.load offset=44
                                                            local.set 1
                                                            local.get 18
                                                            local.get 11
                                                            local.get 12
                                                            i32.const 12
                                                            i32.add
                                                            local.get 23
                                                            local.get 13
                                                            i32.const 8
                                                            i32.shl
                                                            local.get 13
                                                            i32.const 65280
                                                            i32.and
                                                            i32.const 8
                                                            i32.shr_u
                                                            i32.or
                                                            i32.extend16_s
                                                            f32.convert_i32_s
                                                            f32.add
                                                            local.get 24
                                                            local.get 15
                                                            i32.const 8
                                                            i32.shl
                                                            local.get 15
                                                            i32.const 65280
                                                            i32.and
                                                            i32.const 8
                                                            i32.shr_u
                                                            i32.or
                                                            i32.extend16_s
                                                            f32.convert_i32_s
                                                            f32.add
                                                            local.get 21
                                                            local.get 14
                                                            i32.const 8
                                                            i32.shl
                                                            local.get 14
                                                            i32.const 65280
                                                            i32.and
                                                            i32.const 8
                                                            i32.shr_u
                                                            i32.or
                                                            i32.extend16_s
                                                            f32.convert_i32_s
                                                            f32.add
                                                            local.get 25
                                                            local.get 16
                                                            i32.const 8
                                                            i32.shl
                                                            local.get 16
                                                            i32.const 65280
                                                            i32.and
                                                            i32.const 8
                                                            i32.shr_u
                                                            i32.or
                                                            i32.extend16_s
                                                            f32.convert_i32_s
                                                            f32.add
                                                            local.get 20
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
                                                            local.get 22
                                                            local.get 4
                                                            i32.const 8
                                                            i32.shl
                                                            local.get 4
                                                            i32.const 65280
                                                            i32.and
                                                            i32.const 8
                                                            i32.shr_u
                                                            i32.or
                                                            i32.extend16_s
                                                            f32.convert_i32_s
                                                            f32.add
                                                            local.get 18
                                                            i32.load offset=68
                                                            local.tee 0
                                                            if (result i32)  ;; label = @29
                                                              local.get 0
                                                              i32.load offset=32
                                                            else
                                                              i32.const 0
                                                            end
                                                            local.get 1
                                                            call_indirect (type 22)
                                                            local.get 12
                                                            i32.const -64
                                                            i32.sub
                                                            global.set 0
                                                            br 27 (;@1;)
                                                          end
                                                          global.get 0
                                                          i32.const -64
                                                          i32.add
                                                          local.tee 5
                                                          global.set 0
                                                          local.get 0
                                                          i32.load8_u offset=3
                                                          local.set 4
                                                          local.get 0
                                                          i32.load8_u offset=2
                                                          local.set 3
                                                          local.get 0
                                                          i32.load8_u offset=1
                                                          local.set 2
                                                          local.get 5
                                                          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                                          v128.store offset=44 align=4
                                                          local.get 5
                                                          i32.const 0
                                                          i32.store offset=60
                                                          local.get 5
                                                          i32.const 4572
                                                          i32.store offset=24
                                                          local.get 5
                                                          local.get 1
                                                          i32.store offset=20
                                                          local.get 5
                                                          i32.const 4573
                                                          i32.store offset=16
                                                          local.get 5
                                                          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                                          v128.store offset=28 align=4
                                                          local.get 5
                                                          local.get 0
                                                          local.get 4
                                                          local.get 3
                                                          i32.const 8
                                                          i32.shl
                                                          local.get 2
                                                          i32.const 16
                                                          i32.shl
                                                          i32.or
                                                          i32.or
                                                          local.tee 2
                                                          i32.add
                                                          i32.const 810032
                                                          local.get 2
                                                          select
                                                          i32.store offset=12
                                                          local.get 1
                                                          i32.load offset=8
                                                          local.tee 3
                                                          i32.load offset=48
                                                          local.set 2
                                                          local.get 3
                                                          local.get 1
                                                          i32.load offset=12
                                                          local.get 5
                                                          i32.const 12
                                                          i32.add
                                                          local.get 0
                                                          i32.load16_u offset=4 align=1
                                                          local.tee 1
                                                          i32.const 8
                                                          i32.shl
                                                          local.get 1
                                                          i32.const 65280
                                                          i32.and
                                                          i32.const 8
                                                          i32.shr_u
                                                          i32.or
                                                          i32.extend16_s
                                                          f32.convert_i32_s
                                                          f32.const 0x0p+0 (;=0;)
                                                          f32.add
                                                          local.get 0
                                                          i32.load16_u offset=6 align=1
                                                          local.tee 1
                                                          i32.const 8
                                                          i32.shl
                                                          local.get 1
                                                          i32.const 65280
                                                          i32.and
                                                          i32.const 8
                                                          i32.shr_u
                                                          i32.or
                                                          i32.extend16_s
                                                          f32.convert_i32_s
                                                          f32.const 0x0p+0 (;=0;)
                                                          f32.add
                                                          local.get 0
                                                          i32.load16_u offset=8 align=1
                                                          local.tee 1
                                                          i32.const 8
                                                          i32.shl
                                                          local.get 1
                                                          i32.const 65280
                                                          i32.and
                                                          i32.const 8
                                                          i32.shr_u
                                                          i32.or
                                                          i32.const 65535
                                                          i32.and
                                                          f32.convert_i32_u
                                                          f32.const 0x0p+0 (;=0;)
                                                          f32.add
                                                          local.get 0
                                                          i32.load16_u offset=10 align=1
                                                          local.tee 1
                                                          i32.const 8
                                                          i32.shl
                                                          local.get 1
                                                          i32.const 65280
                                                          i32.and
                                                          i32.const 8
                                                          i32.shr_u
                                                          i32.or
                                                          i32.extend16_s
                                                          f32.convert_i32_s
                                                          f32.const 0x0p+0 (;=0;)
                                                          f32.add
                                                          local.get 0
                                                          i32.load16_u offset=12 align=1
                                                          local.tee 1
                                                          i32.const 8
                                                          i32.shl
                                                          local.get 1
                                                          i32.const 65280
                                                          i32.and
                                                          i32.const 8
                                                          i32.shr_u
                                                          i32.or
                                                          i32.extend16_s
                                                          f32.convert_i32_s
                                                          f32.const 0x0p+0 (;=0;)
                                                          f32.add
                                                          local.get 0
                                                          i32.load16_u offset=14 align=1
                                                          local.tee 0
                                                          i32.const 8
                                                          i32.shl
                                                          local.get 0
                                                          i32.const 65280
                                                          i32.and
                                                          i32.const 8
                                                          i32.shr_u
                                                          i32.or
                                                          i32.const 65535
                                                          i32.and
                                                          f32.convert_i32_u
                                                          f32.const 0x0p+0 (;=0;)
                                                          f32.add
                                                          local.get 3
                                                          i32.load offset=68
                                                          local.tee 0
                                                          if (result i32)  ;; label = @28
                                                            local.get 0
                                                            i32.load offset=36
                                                          else
                                                            i32.const 0
                                                          end
                                                          local.get 2
                                                          call_indirect (type 22)
                                                          local.get 5
                                                          i32.const -64
                                                          i32.sub
                                                          global.set 0
                                                          br 26 (;@1;)
                                                        end
                                                        local.get 0
                                                        i32.load offset=16 align=1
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
                                                        global.get 0
                                                        i32.const -64
                                                        i32.add
                                                        local.tee 12
                                                        global.set 0
                                                        local.get 0
                                                        i32.load8_u offset=3
                                                        local.set 5
                                                        local.get 0
                                                        i32.load8_u offset=2
                                                        local.set 4
                                                        local.get 0
                                                        i32.load8_u offset=1
                                                        local.set 3
                                                        local.get 12
                                                        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                                        v128.store offset=44 align=4
                                                        local.get 12
                                                        i32.const 0
                                                        i32.store offset=60
                                                        local.get 12
                                                        i32.const 4574
                                                        i32.store offset=24
                                                        local.get 12
                                                        local.get 1
                                                        i32.store offset=20
                                                        local.get 12
                                                        i32.const 4575
                                                        i32.store offset=16
                                                        local.get 12
                                                        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                                        v128.store offset=28 align=4
                                                        local.get 12
                                                        local.get 0
                                                        local.get 5
                                                        local.get 4
                                                        i32.const 8
                                                        i32.shl
                                                        local.get 3
                                                        i32.const 16
                                                        i32.shl
                                                        i32.or
                                                        i32.or
                                                        local.tee 3
                                                        i32.add
                                                        i32.const 810032
                                                        local.get 3
                                                        select
                                                        i32.store offset=12
                                                        local.get 0
                                                        i32.load16_u offset=4 align=1
                                                        local.set 13
                                                        local.get 1
                                                        i32.load offset=12
                                                        local.set 11
                                                        local.get 1
                                                        i32.load offset=8
                                                        local.set 18
                                                        block (result f32)  ;; label = @27
                                                          f32.const 0x0p+0 (;=0;)
                                                          local.get 2
                                                          i32.const -1
                                                          i32.eq
                                                          local.tee 8
                                                          br_if 0 (;@27;)
                                                          drop
                                                          f32.const 0x0p+0 (;=0;)
                                                          local.get 1
                                                          i32.load offset=36
                                                          local.tee 5
                                                          i32.load offset=12
                                                          local.tee 10
                                                          i32.eqz
                                                          br_if 0 (;@27;)
                                                          drop
                                                          local.get 2
                                                          local.set 3
                                                          local.get 5
                                                          i32.load offset=4
                                                          local.tee 4
                                                          if  ;; label = @28
                                                            local.get 4
                                                            local.get 2
                                                            call $fn_270
                                                            local.set 3
                                                            local.get 5
                                                            i32.load offset=12
                                                            local.set 10
                                                          end
                                                          f32.const 0x0p+0 (;=0;)
                                                          local.get 3
                                                          i32.const 16
                                                          i32.shr_u
                                                          local.tee 7
                                                          local.get 5
                                                          i32.load
                                                          local.tee 9
                                                          i32.load16_u offset=6 align=1
                                                          local.tee 4
                                                          i32.const 8
                                                          i32.shl
                                                          local.get 4
                                                          i32.const 8
                                                          i32.shr_u
                                                          i32.or
                                                          i32.const 65535
                                                          i32.and
                                                          i32.ge_u
                                                          br_if 0 (;@27;)
                                                          drop
                                                          local.get 5
                                                          i32.load offset=20
                                                          local.set 6
                                                          local.get 5
                                                          i32.load offset=8
                                                          local.set 5
                                                          local.get 9
                                                          local.get 7
                                                          i32.const 2
                                                          i32.shl
                                                          i32.add
                                                          i32.load offset=8 align=1
                                                          local.tee 4
                                                          if (result i32)  ;; label = @28
                                                            local.get 9
                                                            local.get 4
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
                                                            i32.add
                                                          else
                                                            i32.const 810032
                                                          end
                                                          local.set 7
                                                          local.get 9
                                                          i32.load offset=2 align=1
                                                          local.tee 4
                                                          if (result i32)  ;; label = @28
                                                            local.get 9
                                                            local.get 4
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
                                                            i32.add
                                                          else
                                                            i32.const 810032
                                                          end
                                                          local.set 4
                                                          f32.const 0x0p+0 (;=0;)
                                                          local.get 7
                                                          i32.load16_u offset=4 align=1
                                                          i32.eqz
                                                          br_if 0 (;@27;)
                                                          drop
                                                          local.get 7
                                                          local.get 3
                                                          i32.const 65535
                                                          i32.and
                                                          local.get 5
                                                          local.get 10
                                                          local.get 4
                                                          local.get 6
                                                          call $fn_274
                                                        end
                                                        local.set 23
                                                        local.get 0
                                                        i32.load16_u offset=6 align=1
                                                        local.set 15
                                                        block  ;; label = @27
                                                          local.get 8
                                                          br_if 0 (;@27;)
                                                          local.get 1
                                                          i32.load offset=36
                                                          local.tee 5
                                                          i32.load offset=12
                                                          local.tee 10
                                                          i32.eqz
                                                          br_if 0 (;@27;)
                                                          local.get 2
                                                          i32.const 1
                                                          i32.add
                                                          local.set 3
                                                          local.get 5
                                                          i32.load offset=4
                                                          local.tee 4
                                                          if  ;; label = @28
                                                            local.get 4
                                                            local.get 3
                                                            call $fn_270
                                                            local.set 3
                                                            local.get 5
                                                            i32.load offset=12
                                                            local.set 10
                                                          end
                                                          local.get 3
                                                          i32.const 16
                                                          i32.shr_u
                                                          local.tee 7
                                                          local.get 5
                                                          i32.load
                                                          local.tee 8
                                                          i32.load16_u offset=6 align=1
                                                          local.tee 4
                                                          i32.const 8
                                                          i32.shl
                                                          local.get 4
                                                          i32.const 8
                                                          i32.shr_u
                                                          i32.or
                                                          i32.const 65535
                                                          i32.and
                                                          i32.ge_u
                                                          br_if 0 (;@27;)
                                                          local.get 5
                                                          i32.load offset=20
                                                          local.set 6
                                                          local.get 5
                                                          i32.load offset=8
                                                          local.set 5
                                                          local.get 8
                                                          local.get 7
                                                          i32.const 2
                                                          i32.shl
                                                          i32.add
                                                          i32.load offset=8 align=1
                                                          local.tee 4
                                                          if (result i32)  ;; label = @28
                                                            local.get 8
                                                            local.get 4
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
                                                            i32.add
                                                          else
                                                            i32.const 810032
                                                          end
                                                          local.set 7
                                                          local.get 8
                                                          i32.load offset=2 align=1
                                                          local.tee 4
                                                          if (result i32)  ;; label = @28
                                                            local.get 8
                                                            local.get 4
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
                                                            i32.add
                                                          else
                                                            i32.const 810032
                                                          end
                                                          local.set 4
                                                          local.get 7
                                                          i32.load16_u offset=4 align=1
                                                          i32.eqz
                                                          br_if 0 (;@27;)
                                                          local.get 7
                                                          local.get 3
                                                          i32.const 65535
                                                          i32.and
                                                          local.get 5
                                                          local.get 10
                                                          local.get 4
                                                          local.get 6
                                                          call $fn_274
                                                          local.set 24
                                                        end
                                                        local.get 0
                                                        i32.load16_u offset=8 align=1
                                                        local.set 14
                                                        block (result f32)  ;; label = @27
                                                          f32.const 0x0p+0 (;=0;)
                                                          local.get 2
                                                          i32.const -1
                                                          i32.eq
                                                          local.tee 7
                                                          br_if 0 (;@27;)
                                                          drop
                                                          f32.const 0x0p+0 (;=0;)
                                                          local.get 1
                                                          i32.load offset=36
                                                          local.tee 4
                                                          i32.load offset=12
                                                          local.tee 10
                                                          i32.eqz
                                                          br_if 0 (;@27;)
                                                          drop
                                                          local.get 2
                                                          i32.const 2
                                                          i32.add
                                                          local.set 9
                                                          local.get 4
                                                          i32.load offset=4
                                                          local.tee 3
                                                          if  ;; label = @28
                                                            local.get 3
                                                            local.get 9
                                                            call $fn_270
                                                            local.set 9
                                                            local.get 4
                                                            i32.load offset=12
                                                            local.set 10
                                                          end
                                                          f32.const 0x0p+0 (;=0;)
                                                          local.get 9
                                                          i32.const 16
                                                          i32.shr_u
                                                          local.tee 6
                                                          local.get 4
                                                          i32.load
                                                          local.tee 8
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
                                                          i32.ge_u
                                                          br_if 0 (;@27;)
                                                          drop
                                                          local.get 4
                                                          i32.load offset=20
                                                          local.set 5
                                                          local.get 4
                                                          i32.load offset=8
                                                          local.set 4
                                                          local.get 8
                                                          local.get 6
                                                          i32.const 2
                                                          i32.shl
                                                          i32.add
                                                          i32.load offset=8 align=1
                                                          local.tee 3
                                                          if (result i32)  ;; label = @28
                                                            local.get 8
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
                                                          local.set 6
                                                          local.get 8
                                                          i32.load offset=2 align=1
                                                          local.tee 3
                                                          if (result i32)  ;; label = @28
                                                            local.get 8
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
                                                          local.set 3
                                                          f32.const 0x0p+0 (;=0;)
                                                          local.get 6
                                                          i32.load16_u offset=4 align=1
                                                          i32.eqz
                                                          br_if 0 (;@27;)
                                                          drop
                                                          local.get 6
                                                          local.get 9
                                                          i32.const 65535
                                                          i32.and
                                                          local.get 4
                                                          local.get 10
                                                          local.get 3
                                                          local.get 5
                                                          call $fn_274
                                                        end
                                                        local.set 21
                                                        local.get 0
                                                        i32.load16_u offset=10 align=1
                                                        local.set 16
                                                        block  ;; label = @27
                                                          local.get 7
                                                          br_if 0 (;@27;)
                                                          local.get 1
                                                          i32.load offset=36
                                                          local.tee 4
                                                          i32.load offset=12
                                                          local.tee 10
                                                          i32.eqz
                                                          br_if 0 (;@27;)
                                                          local.get 2
                                                          i32.const 3
                                                          i32.add
                                                          local.set 9
                                                          local.get 4
                                                          i32.load offset=4
                                                          local.tee 3
                                                          if  ;; label = @28
                                                            local.get 3
                                                            local.get 9
                                                            call $fn_270
                                                            local.set 9
                                                            local.get 4
                                                            i32.load offset=12
                                                            local.set 10
                                                          end
                                                          local.get 9
                                                          i32.const 16
                                                          i32.shr_u
                                                          local.tee 6
                                                          local.get 4
                                                          i32.load
                                                          local.tee 7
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
                                                          i32.ge_u
                                                          br_if 0 (;@27;)
                                                          local.get 4
                                                          i32.load offset=20
                                                          local.set 5
                                                          local.get 4
                                                          i32.load offset=8
                                                          local.set 4
                                                          local.get 7
                                                          local.get 6
                                                          i32.const 2
                                                          i32.shl
                                                          i32.add
                                                          i32.load offset=8 align=1
                                                          local.tee 3
                                                          if (result i32)  ;; label = @28
                                                            local.get 7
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
                                                          local.set 6
                                                          local.get 7
                                                          i32.load offset=2 align=1
                                                          local.tee 3
                                                          if (result i32)  ;; label = @28
                                                            local.get 7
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
                                                          local.set 3
                                                          local.get 6
                                                          i32.load16_u offset=4 align=1
                                                          i32.eqz
                                                          br_if 0 (;@27;)
                                                          local.get 6
                                                          local.get 9
                                                          i32.const 65535
                                                          i32.and
                                                          local.get 4
                                                          local.get 10
                                                          local.get 3
                                                          local.get 5
                                                          call $fn_274
                                                          local.set 25
                                                        end
                                                        local.get 0
                                                        i32.load16_u offset=12 align=1
                                                        local.set 10
                                                        block (result f32)  ;; label = @27
                                                          f32.const 0x0p+0 (;=0;)
                                                          local.get 2
                                                          i32.const -1
                                                          i32.eq
                                                          local.tee 8
                                                          br_if 0 (;@27;)
                                                          drop
                                                          f32.const 0x0p+0 (;=0;)
                                                          local.get 1
                                                          i32.load offset=36
                                                          local.tee 5
                                                          i32.load offset=12
                                                          local.tee 9
                                                          i32.eqz
                                                          br_if 0 (;@27;)
                                                          drop
                                                          local.get 2
                                                          i32.const 4
                                                          i32.add
                                                          local.set 3
                                                          local.get 5
                                                          i32.load offset=4
                                                          local.tee 4
                                                          if  ;; label = @28
                                                            local.get 4
                                                            local.get 3
                                                            call $fn_270
                                                            local.set 3
                                                            local.get 5
                                                            i32.load offset=12
                                                            local.set 9
                                                          end
                                                          f32.const 0x0p+0 (;=0;)
                                                          local.get 3
                                                          i32.const 16
                                                          i32.shr_u
                                                          local.tee 7
                                                          local.get 5
                                                          i32.load
                                                          local.tee 17
                                                          i32.load16_u offset=6 align=1
                                                          local.tee 4
                                                          i32.const 8
                                                          i32.shl
                                                          local.get 4
                                                          i32.const 8
                                                          i32.shr_u
                                                          i32.or
                                                          i32.const 65535
                                                          i32.and
                                                          i32.ge_u
                                                          br_if 0 (;@27;)
                                                          drop
                                                          local.get 5
                                                          i32.load offset=20
                                                          local.set 6
                                                          local.get 5
                                                          i32.load offset=8
                                                          local.set 5
                                                          local.get 17
                                                          local.get 7
                                                          i32.const 2
                                                          i32.shl
                                                          i32.add
                                                          i32.load offset=8 align=1
                                                          local.tee 4
                                                          if (result i32)  ;; label = @28
                                                            local.get 17
                                                            local.get 4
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
                                                            i32.add
                                                          else
                                                            i32.const 810032
                                                          end
                                                          local.set 7
                                                          local.get 17
                                                          i32.load offset=2 align=1
                                                          local.tee 4
                                                          if (result i32)  ;; label = @28
                                                            local.get 17
                                                            local.get 4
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
                                                            i32.add
                                                          else
                                                            i32.const 810032
                                                          end
                                                          local.set 4
                                                          f32.const 0x0p+0 (;=0;)
                                                          local.get 7
                                                          i32.load16_u offset=4 align=1
                                                          i32.eqz
                                                          br_if 0 (;@27;)
                                                          drop
                                                          local.get 7
                                                          local.get 3
                                                          i32.const 65535
                                                          i32.and
                                                          local.get 5
                                                          local.get 9
                                                          local.get 4
                                                          local.get 6
                                                          call $fn_274
                                                        end
                                                        local.set 20
                                                        local.get 0
                                                        i32.load16_u offset=14 align=1
                                                        local.set 4
                                                        block  ;; label = @27
                                                          local.get 8
                                                          br_if 0 (;@27;)
                                                          local.get 1
                                                          i32.load offset=36
                                                          local.tee 1
                                                          i32.load offset=12
                                                          local.tee 9
                                                          i32.eqz
                                                          br_if 0 (;@27;)
                                                          local.get 2
                                                          i32.const 5
                                                          i32.add
                                                          local.set 6
                                                          local.get 1
                                                          i32.load offset=4
                                                          local.tee 0
                                                          if  ;; label = @28
                                                            local.get 0
                                                            local.get 6
                                                            call $fn_270
                                                            local.set 6
                                                            local.get 1
                                                            i32.load offset=12
                                                            local.set 9
                                                          end
                                                          local.get 6
                                                          i32.const 16
                                                          i32.shr_u
                                                          local.tee 3
                                                          local.get 1
                                                          i32.load
                                                          local.tee 5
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
                                                          i32.ge_u
                                                          br_if 0 (;@27;)
                                                          local.get 1
                                                          i32.load offset=20
                                                          local.set 2
                                                          local.get 1
                                                          i32.load offset=8
                                                          local.set 1
                                                          local.get 5
                                                          local.get 3
                                                          i32.const 2
                                                          i32.shl
                                                          i32.add
                                                          i32.load offset=8 align=1
                                                          local.tee 0
                                                          if (result i32)  ;; label = @28
                                                            local.get 5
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
                                                            i32.add
                                                          else
                                                            i32.const 810032
                                                          end
                                                          local.set 3
                                                          local.get 5
                                                          i32.load offset=2 align=1
                                                          local.tee 0
                                                          if (result i32)  ;; label = @28
                                                            local.get 5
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
                                                            i32.add
                                                          else
                                                            i32.const 810032
                                                          end
                                                          local.set 0
                                                          local.get 3
                                                          i32.load16_u offset=4 align=1
                                                          i32.eqz
                                                          br_if 0 (;@27;)
                                                          local.get 3
                                                          local.get 6
                                                          i32.const 65535
                                                          i32.and
                                                          local.get 1
                                                          local.get 9
                                                          local.get 0
                                                          local.get 2
                                                          call $fn_274
                                                          local.set 22
                                                        end
                                                        local.get 18
                                                        i32.load offset=48
                                                        local.set 1
                                                        local.get 18
                                                        local.get 11
                                                        local.get 12
                                                        i32.const 12
                                                        i32.add
                                                        local.get 23
                                                        local.get 13
                                                        i32.const 8
                                                        i32.shl
                                                        local.get 13
                                                        i32.const 65280
                                                        i32.and
                                                        i32.const 8
                                                        i32.shr_u
                                                        i32.or
                                                        i32.extend16_s
                                                        f32.convert_i32_s
                                                        f32.add
                                                        local.get 24
                                                        local.get 15
                                                        i32.const 8
                                                        i32.shl
                                                        local.get 15
                                                        i32.const 65280
                                                        i32.and
                                                        i32.const 8
                                                        i32.shr_u
                                                        i32.or
                                                        i32.extend16_s
                                                        f32.convert_i32_s
                                                        f32.add
                                                        local.get 21
                                                        local.get 14
                                                        i32.const 8
                                                        i32.shl
                                                        local.get 14
                                                        i32.const 65280
                                                        i32.and
                                                        i32.const 8
                                                        i32.shr_u
                                                        i32.or
                                                        i32.const 65535
                                                        i32.and
                                                        f32.convert_i32_u
                                                        f32.add
                                                        local.get 25
                                                        local.get 16
                                                        i32.const 8
                                                        i32.shl
                                                        local.get 16
                                                        i32.const 65280
                                                        i32.and
                                                        i32.const 8
                                                        i32.shr_u
                                                        i32.or
                                                        i32.extend16_s
                                                        f32.convert_i32_s
                                                        f32.add
                                                        local.get 20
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
                                                        local.get 22
                                                        local.get 4
                                                        i32.const 8
                                                        i32.shl
                                                        local.get 4
                                                        i32.const 65280
                                                        i32.and
                                                        i32.const 8
                                                        i32.shr_u
                                                        i32.or
                                                        i32.const 65535
                                                        i32.and
                                                        f32.convert_i32_u
                                                        f32.add
                                                        local.get 18
                                                        i32.load offset=68
                                                        local.tee 0
                                                        if (result i32)  ;; label = @27
                                                          local.get 0
                                                          i32.load offset=36
                                                        else
                                                          i32.const 0
                                                        end
                                                        local.get 1
                                                        call_indirect (type 22)
                                                        local.get 12
                                                        i32.const -64
                                                        i32.sub
                                                        global.set 0
                                                        br 25 (;@1;)
                                                      end
                                                      global.get 0
                                                      i32.const -64
                                                      i32.add
                                                      local.tee 5
                                                      global.set 0
                                                      local.get 0
                                                      i32.load8_u offset=3
                                                      local.set 4
                                                      local.get 0
                                                      i32.load8_u offset=2
                                                      local.set 3
                                                      local.get 0
                                                      i32.load8_u offset=1
                                                      local.set 2
                                                      local.get 5
                                                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                                      v128.store offset=44 align=4
                                                      local.get 5
                                                      i32.const 0
                                                      i32.store offset=60
                                                      local.get 5
                                                      i32.const 4572
                                                      i32.store offset=24
                                                      local.get 5
                                                      local.get 1
                                                      i32.store offset=20
                                                      local.get 5
                                                      i32.const 4573
                                                      i32.store offset=16
                                                      local.get 5
                                                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                                      v128.store offset=28 align=4
                                                      local.get 5
                                                      local.get 0
                                                      local.get 4
                                                      local.get 3
                                                      i32.const 8
                                                      i32.shl
                                                      local.get 2
                                                      i32.const 16
                                                      i32.shl
                                                      i32.or
                                                      i32.or
                                                      local.tee 2
                                                      i32.add
                                                      i32.const 810032
                                                      local.get 2
                                                      select
                                                      i32.store offset=12
                                                      local.get 1
                                                      i32.load offset=8
                                                      local.tee 3
                                                      i32.load offset=52
                                                      local.set 2
                                                      local.get 3
                                                      local.get 1
                                                      i32.load offset=12
                                                      local.get 5
                                                      i32.const 12
                                                      i32.add
                                                      local.get 0
                                                      i32.load16_u offset=4 align=1
                                                      local.tee 1
                                                      i32.const 8
                                                      i32.shl
                                                      local.get 1
                                                      i32.const 65280
                                                      i32.and
                                                      i32.const 8
                                                      i32.shr_u
                                                      i32.or
                                                      i32.extend16_s
                                                      f32.convert_i32_s
                                                      f32.const 0x0p+0 (;=0;)
                                                      f32.add
                                                      local.get 0
                                                      i32.load16_u offset=6 align=1
                                                      local.tee 1
                                                      i32.const 8
                                                      i32.shl
                                                      local.get 1
                                                      i32.const 65280
                                                      i32.and
                                                      i32.const 8
                                                      i32.shr_u
                                                      i32.or
                                                      i32.extend16_s
                                                      f32.convert_i32_s
                                                      f32.const 0x0p+0 (;=0;)
                                                      f32.add
                                                      local.get 0
                                                      i32.load16_u offset=8 align=1
                                                      local.tee 1
                                                      i32.const 8
                                                      i32.shl
                                                      local.get 1
                                                      i32.const 65280
                                                      i32.and
                                                      i32.const 8
                                                      i32.shr_u
                                                      i32.or
                                                      i32.extend16_s
                                                      f32.convert_i32_s
                                                      f32.const 0x0p+0 (;=0;)
                                                      f32.add
                                                      f32.const 0x1p-14 (;=6.10352e-05;)
                                                      f32.mul
                                                      f32.const 0x1p+0 (;=1;)
                                                      f32.add
                                                      f32.const 0x1.921fb6p+1 (;=3.14159;)
                                                      f32.mul
                                                      local.get 0
                                                      i32.load16_u offset=10 align=1
                                                      local.tee 0
                                                      i32.const 8
                                                      i32.shl
                                                      local.get 0
                                                      i32.const 65280
                                                      i32.and
                                                      i32.const 8
                                                      i32.shr_u
                                                      i32.or
                                                      i32.extend16_s
                                                      f32.convert_i32_s
                                                      f32.const 0x0p+0 (;=0;)
                                                      f32.add
                                                      f32.const 0x1p-14 (;=6.10352e-05;)
                                                      f32.mul
                                                      f32.const 0x1p+0 (;=1;)
                                                      f32.add
                                                      f32.const 0x1.921fb6p+1 (;=3.14159;)
                                                      f32.mul
                                                      local.get 3
                                                      i32.load offset=68
                                                      local.tee 0
                                                      if (result i32)  ;; label = @26
                                                        local.get 0
                                                        i32.load offset=40
                                                      else
                                                        i32.const 0
                                                      end
                                                      local.get 2
                                                      call_indirect (type 38)
                                                      local.get 5
                                                      i32.const -64
                                                      i32.sub
                                                      global.set 0
                                                      br 24 (;@1;)
                                                    end
                                                    local.get 0
                                                    i32.load offset=12 align=1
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
                                                    global.get 0
                                                    i32.const -64
                                                    i32.add
                                                    local.tee 15
                                                    global.set 0
                                                    local.get 0
                                                    i32.load8_u offset=3
                                                    local.set 5
                                                    local.get 0
                                                    i32.load8_u offset=2
                                                    local.set 4
                                                    local.get 0
                                                    i32.load8_u offset=1
                                                    local.set 3
                                                    local.get 15
                                                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                                    v128.store offset=44 align=4
                                                    local.get 15
                                                    i32.const 0
                                                    i32.store offset=60
                                                    local.get 15
                                                    i32.const 4574
                                                    i32.store offset=24
                                                    local.get 15
                                                    local.get 1
                                                    i32.store offset=20
                                                    local.get 15
                                                    i32.const 4575
                                                    i32.store offset=16
                                                    local.get 15
                                                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                                    v128.store offset=28 align=4
                                                    local.get 15
                                                    local.get 0
                                                    local.get 5
                                                    local.get 4
                                                    i32.const 8
                                                    i32.shl
                                                    local.get 3
                                                    i32.const 16
                                                    i32.shl
                                                    i32.or
                                                    i32.or
                                                    local.tee 3
                                                    i32.add
                                                    i32.const 810032
                                                    local.get 3
                                                    select
                                                    i32.store offset=12
                                                    local.get 0
                                                    i32.load16_u offset=4 align=1
                                                    local.set 10
                                                    local.get 1
                                                    i32.load offset=12
                                                    local.set 11
                                                    local.get 1
                                                    i32.load offset=8
                                                    local.set 16
                                                    block (result f32)  ;; label = @25
                                                      f32.const 0x0p+0 (;=0;)
                                                      local.get 2
                                                      i32.const -1
                                                      i32.eq
                                                      local.tee 8
                                                      br_if 0 (;@25;)
                                                      drop
                                                      f32.const 0x0p+0 (;=0;)
                                                      local.get 1
                                                      i32.load offset=36
                                                      local.tee 5
                                                      i32.load offset=12
                                                      local.tee 13
                                                      i32.eqz
                                                      br_if 0 (;@25;)
                                                      drop
                                                      local.get 2
                                                      local.set 3
                                                      local.get 5
                                                      i32.load offset=4
                                                      local.tee 4
                                                      if  ;; label = @26
                                                        local.get 4
                                                        local.get 2
                                                        call $fn_270
                                                        local.set 3
                                                        local.get 5
                                                        i32.load offset=12
                                                        local.set 13
                                                      end
                                                      f32.const 0x0p+0 (;=0;)
                                                      local.get 3
                                                      i32.const 16
                                                      i32.shr_u
                                                      local.tee 7
                                                      local.get 5
                                                      i32.load
                                                      local.tee 9
                                                      i32.load16_u offset=6 align=1
                                                      local.tee 4
                                                      i32.const 8
                                                      i32.shl
                                                      local.get 4
                                                      i32.const 8
                                                      i32.shr_u
                                                      i32.or
                                                      i32.const 65535
                                                      i32.and
                                                      i32.ge_u
                                                      br_if 0 (;@25;)
                                                      drop
                                                      local.get 5
                                                      i32.load offset=20
                                                      local.set 6
                                                      local.get 5
                                                      i32.load offset=8
                                                      local.set 5
                                                      local.get 9
                                                      local.get 7
                                                      i32.const 2
                                                      i32.shl
                                                      i32.add
                                                      i32.load offset=8 align=1
                                                      local.tee 4
                                                      if (result i32)  ;; label = @26
                                                        local.get 9
                                                        local.get 4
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
                                                        i32.add
                                                      else
                                                        i32.const 810032
                                                      end
                                                      local.set 7
                                                      local.get 9
                                                      i32.load offset=2 align=1
                                                      local.tee 4
                                                      if (result i32)  ;; label = @26
                                                        local.get 9
                                                        local.get 4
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
                                                        i32.add
                                                      else
                                                        i32.const 810032
                                                      end
                                                      local.set 4
                                                      f32.const 0x0p+0 (;=0;)
                                                      local.get 7
                                                      i32.load16_u offset=4 align=1
                                                      i32.eqz
                                                      br_if 0 (;@25;)
                                                      drop
                                                      local.get 7
                                                      local.get 3
                                                      i32.const 65535
                                                      i32.and
                                                      local.get 5
                                                      local.get 13
                                                      local.get 4
                                                      local.get 6
                                                      call $fn_274
                                                    end
                                                    local.set 21
                                                    local.get 0
                                                    i32.load16_u offset=6 align=1
                                                    local.set 9
                                                    block  ;; label = @25
                                                      local.get 8
                                                      br_if 0 (;@25;)
                                                      local.get 1
                                                      i32.load offset=36
                                                      local.tee 5
                                                      i32.load offset=12
                                                      local.tee 13
                                                      i32.eqz
                                                      br_if 0 (;@25;)
                                                      local.get 2
                                                      i32.const 1
                                                      i32.add
                                                      local.set 3
                                                      local.get 5
                                                      i32.load offset=4
                                                      local.tee 4
                                                      if  ;; label = @26
                                                        local.get 4
                                                        local.get 3
                                                        call $fn_270
                                                        local.set 3
                                                        local.get 5
                                                        i32.load offset=12
                                                        local.set 13
                                                      end
                                                      local.get 3
                                                      i32.const 16
                                                      i32.shr_u
                                                      local.tee 7
                                                      local.get 5
                                                      i32.load
                                                      local.tee 8
                                                      i32.load16_u offset=6 align=1
                                                      local.tee 4
                                                      i32.const 8
                                                      i32.shl
                                                      local.get 4
                                                      i32.const 8
                                                      i32.shr_u
                                                      i32.or
                                                      i32.const 65535
                                                      i32.and
                                                      i32.ge_u
                                                      br_if 0 (;@25;)
                                                      local.get 5
                                                      i32.load offset=20
                                                      local.set 6
                                                      local.get 5
                                                      i32.load offset=8
                                                      local.set 5
                                                      local.get 8
                                                      local.get 7
                                                      i32.const 2
                                                      i32.shl
                                                      i32.add
                                                      i32.load offset=8 align=1
                                                      local.tee 4
                                                      if (result i32)  ;; label = @26
                                                        local.get 8
                                                        local.get 4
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
                                                        i32.add
                                                      else
                                                        i32.const 810032
                                                      end
                                                      local.set 7
                                                      local.get 8
                                                      i32.load offset=2 align=1
                                                      local.tee 4
                                                      if (result i32)  ;; label = @26
                                                        local.get 8
                                                        local.get 4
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
                                                        i32.add
                                                      else
                                                        i32.const 810032
                                                      end
                                                      local.set 4
                                                      local.get 7
                                                      i32.load16_u offset=4 align=1
                                                      i32.eqz
                                                      br_if 0 (;@25;)
                                                      local.get 7
                                                      local.get 3
                                                      i32.const 65535
                                                      i32.and
                                                      local.get 5
                                                      local.get 13
                                                      local.get 4
                                                      local.get 6
                                                      call $fn_274
                                                      local.set 22
                                                    end
                                                    block (result f32)  ;; label = @25
                                                      f32.const 0x0p+0 (;=0;)
                                                      local.get 2
                                                      i32.const -1
                                                      i32.eq
                                                      local.tee 7
                                                      br_if 0 (;@25;)
                                                      drop
                                                      f32.const 0x0p+0 (;=0;)
                                                      local.get 1
                                                      i32.load offset=36
                                                      local.tee 4
                                                      i32.load offset=12
                                                      local.tee 8
                                                      i32.eqz
                                                      br_if 0 (;@25;)
                                                      drop
                                                      local.get 2
                                                      i32.const 2
                                                      i32.add
                                                      local.set 13
                                                      local.get 4
                                                      i32.load offset=4
                                                      local.tee 3
                                                      if  ;; label = @26
                                                        local.get 3
                                                        local.get 13
                                                        call $fn_270
                                                        local.set 13
                                                        local.get 4
                                                        i32.load offset=12
                                                        local.set 8
                                                      end
                                                      f32.const 0x0p+0 (;=0;)
                                                      local.get 13
                                                      i32.const 16
                                                      i32.shr_u
                                                      local.tee 6
                                                      local.get 4
                                                      i32.load
                                                      local.tee 14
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
                                                      i32.ge_u
                                                      br_if 0 (;@25;)
                                                      drop
                                                      local.get 4
                                                      i32.load offset=20
                                                      local.set 5
                                                      local.get 4
                                                      i32.load offset=8
                                                      local.set 4
                                                      local.get 14
                                                      local.get 6
                                                      i32.const 2
                                                      i32.shl
                                                      i32.add
                                                      i32.load offset=8 align=1
                                                      local.tee 3
                                                      if (result i32)  ;; label = @26
                                                        local.get 14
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
                                                      local.set 6
                                                      local.get 14
                                                      i32.load offset=2 align=1
                                                      local.tee 3
                                                      if (result i32)  ;; label = @26
                                                        local.get 14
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
                                                      local.set 3
                                                      f32.const 0x0p+0 (;=0;)
                                                      local.get 6
                                                      i32.load16_u offset=4 align=1
                                                      i32.eqz
                                                      br_if 0 (;@25;)
                                                      drop
                                                      local.get 6
                                                      local.get 13
                                                      i32.const 65535
                                                      i32.and
                                                      local.get 4
                                                      local.get 8
                                                      local.get 3
                                                      local.get 5
                                                      call $fn_274
                                                    end
                                                    local.set 20
                                                    local.get 0
                                                    i32.load16_u offset=8 align=1
                                                    local.set 6
                                                    block  ;; label = @25
                                                      local.get 7
                                                      br_if 0 (;@25;)
                                                      local.get 1
                                                      i32.load offset=36
                                                      local.tee 14
                                                      i32.load offset=12
                                                      local.tee 3
                                                      i32.eqz
                                                      br_if 0 (;@25;)
                                                      local.get 2
                                                      i32.const 3
                                                      i32.add
                                                      local.set 8
                                                      local.get 14
                                                      i32.load offset=4
                                                      local.tee 1
                                                      if  ;; label = @26
                                                        local.get 1
                                                        local.get 8
                                                        call $fn_270
                                                        local.set 8
                                                        local.get 14
                                                        i32.load offset=12
                                                        local.set 3
                                                      end
                                                      local.get 8
                                                      i32.const 16
                                                      i32.shr_u
                                                      local.tee 5
                                                      local.get 14
                                                      i32.load
                                                      local.tee 7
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
                                                      br_if 0 (;@25;)
                                                      local.get 14
                                                      i32.load offset=20
                                                      local.set 4
                                                      local.get 14
                                                      i32.load offset=8
                                                      local.set 2
                                                      local.get 7
                                                      local.get 5
                                                      i32.const 2
                                                      i32.shl
                                                      i32.add
                                                      i32.load offset=8 align=1
                                                      local.tee 1
                                                      if (result i32)  ;; label = @26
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
                                                      local.set 5
                                                      local.get 7
                                                      i32.load offset=2 align=1
                                                      local.tee 1
                                                      if (result i32)  ;; label = @26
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
                                                      local.set 1
                                                      local.get 5
                                                      i32.load16_u offset=4 align=1
                                                      i32.eqz
                                                      br_if 0 (;@25;)
                                                      local.get 5
                                                      local.get 8
                                                      i32.const 65535
                                                      i32.and
                                                      local.get 2
                                                      local.get 3
                                                      local.get 1
                                                      local.get 4
                                                      call $fn_274
                                                      local.set 23
                                                    end
                                                    local.get 16
                                                    i32.load offset=52
                                                    local.set 1
                                                    local.get 16
                                                    local.get 11
                                                    local.get 15
                                                    i32.const 12
                                                    i32.add
                                                    local.get 21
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
                                                    local.get 22
                                                    local.get 9
                                                    i32.const 8
                                                    i32.shl
                                                    local.get 9
                                                    i32.const 65280
                                                    i32.and
                                                    i32.const 8
                                                    i32.shr_u
                                                    i32.or
                                                    i32.extend16_s
                                                    f32.convert_i32_s
                                                    f32.add
                                                    local.get 20
                                                    local.get 6
                                                    i32.const 8
                                                    i32.shl
                                                    local.get 6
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
                                                    f32.const 0x1p+0 (;=1;)
                                                    f32.add
                                                    f32.const 0x1.921fb6p+1 (;=3.14159;)
                                                    f32.mul
                                                    local.get 23
                                                    local.get 0
                                                    i32.load16_u offset=10 align=1
                                                    local.tee 0
                                                    i32.const 8
                                                    i32.shl
                                                    local.get 0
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
                                                    f32.const 0x1p+0 (;=1;)
                                                    f32.add
                                                    f32.const 0x1.921fb6p+1 (;=3.14159;)
                                                    f32.mul
                                                    local.get 16
                                                    i32.load offset=68
                                                    local.tee 0
                                                    if (result i32)  ;; label = @25
                                                      local.get 0
                                                      i32.load offset=40
                                                    else
                                                      i32.const 0
                                                    end
                                                    local.get 1
                                                    call_indirect (type 38)
                                                    local.get 15
                                                    i32.const -64
                                                    i32.sub
                                                    global.set 0
                                                    br 23 (;@1;)
                                                  end
                                                  local.get 1
                                                  i32.load offset=12
                                                  local.set 4
                                                  local.get 1
                                                  i32.load offset=8
                                                  local.set 6
                                                  local.get 1
                                                  i32.load offset=16
                                                  local.tee 5
                                                  i32.load offset=24
                                                  local.tee 2
                                                  i32.atomic.load offset=16
                                                  local.tee 7
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 2
                                                    call $fn_950
                                                    local.set 7
                                                  end
                                                  local.get 6
                                                  i32.load offset=12
                                                  local.set 3
                                                  local.get 6
                                                  local.get 4
                                                  local.get 7
                                                  f32.convert_i32_u
                                                  local.tee 20
                                                  local.get 5
                                                  i32.load offset=28
                                                  local.tee 2
                                                  f32.convert_i32_s
                                                  local.get 20
                                                  local.get 2
                                                  select
                                                  i32.trunc_sat_f32_s
                                                  f32.convert_i32_s
                                                  f32.div
                                                  f32.const 0x0p+0 (;=0;)
                                                  f32.const 0x0p+0 (;=0;)
                                                  local.get 20
                                                  local.get 5
                                                  i32.load offset=32
                                                  local.tee 2
                                                  f32.convert_i32_s
                                                  local.get 20
                                                  local.get 2
                                                  select
                                                  i32.trunc_sat_f32_s
                                                  f32.convert_i32_s
                                                  f32.div
                                                  f32.const 0x0p+0 (;=0;)
                                                  f32.const 0x0p+0 (;=0;)
                                                  local.get 6
                                                  i32.load offset=68
                                                  local.tee 2
                                                  if (result i32)  ;; label = @24
                                                    local.get 2
                                                    i32.load
                                                  else
                                                    i32.const 0
                                                  end
                                                  local.get 3
                                                  call_indirect (type 39)
                                                  local.get 1
                                                  i32.load offset=8
                                                  local.tee 4
                                                  i32.load offset=24
                                                  local.set 3
                                                  local.get 4
                                                  local.get 1
                                                  i32.load offset=12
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
                                                  local.get 1
                                                  i32.load offset=16
                                                  local.get 4
                                                  i32.load offset=68
                                                  local.tee 2
                                                  if (result i32)  ;; label = @24
                                                    local.get 2
                                                    i32.load offset=12
                                                  else
                                                    i32.const 0
                                                  end
                                                  local.get 3
                                                  call_indirect (type 9)
                                                  local.get 1
                                                  i32.load offset=12
                                                  local.set 4
                                                  local.get 1
                                                  i32.load offset=8
                                                  local.set 6
                                                  local.get 1
                                                  i32.load offset=16
                                                  local.tee 5
                                                  i32.load offset=24
                                                  local.tee 2
                                                  i32.atomic.load offset=16
                                                  local.tee 7
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 2
                                                    call $fn_950
                                                    local.set 7
                                                  end
                                                  local.get 6
                                                  i32.load offset=12
                                                  local.set 3
                                                  local.get 6
                                                  local.get 4
                                                  local.get 5
                                                  i32.load offset=28
                                                  f32.convert_i32_s
                                                  local.get 7
                                                  f32.convert_i32_u
                                                  local.tee 20
                                                  f32.div
                                                  f32.const 0x0p+0 (;=0;)
                                                  f32.const 0x0p+0 (;=0;)
                                                  local.get 5
                                                  i32.load offset=32
                                                  f32.convert_i32_s
                                                  local.get 20
                                                  f32.div
                                                  f32.const 0x0p+0 (;=0;)
                                                  f32.const 0x0p+0 (;=0;)
                                                  local.get 6
                                                  i32.load offset=68
                                                  local.tee 2
                                                  if (result i32)  ;; label = @24
                                                    local.get 2
                                                    i32.load
                                                  else
                                                    i32.const 0
                                                  end
                                                  local.get 3
                                                  call_indirect (type 39)
                                                  block  ;; label = @24
                                                    local.get 1
                                                    i32.load offset=64
                                                    local.tee 6
                                                    i32.const 0
                                                    i32.le_s
                                                    br_if 0 (;@24;)
                                                    local.get 1
                                                    i32.load offset=68
                                                    local.tee 5
                                                    i32.const 0
                                                    i32.le_s
                                                    br_if 0 (;@24;)
                                                    local.get 0
                                                    i32.load8_u offset=3
                                                    local.set 4
                                                    local.get 0
                                                    i32.load8_u offset=1
                                                    local.set 3
                                                    local.get 0
                                                    i32.load8_u offset=2
                                                    local.set 2
                                                    local.get 1
                                                    local.get 5
                                                    i32.const 1
                                                    i32.sub
                                                    i32.store offset=68
                                                    local.get 1
                                                    local.get 6
                                                    i32.const 1
                                                    i32.sub
                                                    i32.store offset=64
                                                    local.get 0
                                                    local.get 4
                                                    local.get 3
                                                    i32.const 16
                                                    i32.shl
                                                    local.get 2
                                                    i32.const 8
                                                    i32.shl
                                                    i32.or
                                                    i32.or
                                                    local.tee 2
                                                    i32.add
                                                    i32.const 810032
                                                    local.get 2
                                                    select
                                                    local.get 1
                                                    call $fn_620
                                                    local.get 1
                                                    local.get 1
                                                    i32.load offset=64
                                                    i32.const 1
                                                    i32.add
                                                    i32.store offset=64
                                                  end
                                                  local.get 1
                                                  i32.load offset=8
                                                  local.tee 0
                                                  i32.load offset=16
                                                  local.set 2
                                                  local.get 0
                                                  local.get 1
                                                  i32.load offset=12
                                                  local.get 0
                                                  i32.load offset=68
                                                  local.tee 0
                                                  if (result i32)  ;; label = @24
                                                    local.get 0
                                                    i32.load offset=4
                                                  else
                                                    i32.const 0
                                                  end
                                                  local.get 2
                                                  call_indirect (type 4)
                                                  local.get 1
                                                  i32.load offset=8
                                                  local.tee 0
                                                  i32.load offset=32
                                                  local.set 2
                                                  local.get 0
                                                  local.get 1
                                                  i32.load offset=12
                                                  local.get 0
                                                  i32.load offset=68
                                                  local.tee 0
                                                  if (result i32)  ;; label = @24
                                                    local.get 0
                                                    i32.load offset=20
                                                  else
                                                    i32.const 0
                                                  end
                                                  local.get 2
                                                  call_indirect (type 4)
                                                  local.get 1
                                                  i32.load offset=12
                                                  local.set 2
                                                  local.get 1
                                                  i32.load offset=8
                                                  local.tee 3
                                                  i32.load offset=16
                                                  local.set 1
                                                  block  ;; label = @24
                                                    local.get 3
                                                    i32.load offset=68
                                                    local.tee 0
                                                    i32.eqz
                                                    if  ;; label = @25
                                                      local.get 3
                                                      local.get 2
                                                      i32.const 0
                                                      local.get 1
                                                      call_indirect (type 4)
                                                      br 1 (;@24;)
                                                    end
                                                    local.get 3
                                                    local.get 2
                                                    local.get 0
                                                    i32.load offset=4
                                                    local.get 1
                                                    call_indirect (type 4)
                                                  end
                                                  br 22 (;@1;)
                                                end
                                                global.get 0
                                                i32.const -64
                                                i32.add
                                                local.tee 9
                                                global.set 0
                                                local.get 9
                                                i32.const 0
                                                i32.store offset=32
                                                local.get 9
                                                local.get 1
                                                i32.const 40
                                                i32.add
                                                local.tee 11
                                                i32.store offset=28
                                                local.get 1
                                                local.get 1
                                                i32.load8_u offset=40
                                                local.tee 3
                                                i32.const 1
                                                i32.xor
                                                i32.store8 offset=40
                                                block  ;; label = @23
                                                  local.get 1
                                                  i32.load offset=44
                                                  local.tee 2
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 1
                                                    local.get 9
                                                    i32.const 28
                                                    i32.add
                                                    local.tee 2
                                                    i32.store offset=44
                                                    local.get 1
                                                    local.get 2
                                                    i32.store offset=48
                                                    br 1 (;@23;)
                                                  end
                                                  local.get 3
                                                  i32.const 1
                                                  i32.and
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 1
                                                    local.get 2
                                                    i32.load
                                                    i32.store offset=44
                                                  end
                                                  local.get 9
                                                  local.get 1
                                                  i32.load offset=48
                                                  local.tee 2
                                                  i32.store offset=32
                                                  local.get 2
                                                  local.get 9
                                                  i32.const 28
                                                  i32.add
                                                  local.tee 2
                                                  i32.store
                                                  local.get 1
                                                  local.get 2
                                                  i32.store offset=48
                                                  local.get 9
                                                  i32.load offset=28
                                                  local.set 11
                                                end
                                                local.get 9
                                                local.get 0
                                                i32.load16_u offset=1 align=1
                                                local.tee 2
                                                i32.const 8
                                                i32.shl
                                                local.get 2
                                                i32.const 8
                                                i32.shr_u
                                                i32.or
                                                i32.const 65535
                                                i32.and
                                                local.tee 3
                                                i32.store offset=36
                                                block  ;; label = @23
                                                  local.get 11
                                                  i32.load offset=4
                                                  local.tee 2
                                                  local.get 9
                                                  i32.const 28
                                                  i32.add
                                                  i32.ne
                                                  if  ;; label = @24
                                                    local.get 2
                                                    i32.load offset=8
                                                    local.get 3
                                                    i32.eq
                                                    br_if 1 (;@23;)
                                                  end
                                                  local.get 1
                                                  i32.load offset=12
                                                  local.set 4
                                                  local.get 1
                                                  i32.load offset=8
                                                  local.set 7
                                                  local.get 1
                                                  i32.load offset=16
                                                  local.tee 6
                                                  i32.load offset=24
                                                  local.tee 2
                                                  i32.atomic.load offset=16
                                                  local.tee 5
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 2
                                                    call $fn_950
                                                    local.set 5
                                                  end
                                                  local.get 7
                                                  i32.load offset=12
                                                  local.set 3
                                                  local.get 7
                                                  local.get 4
                                                  local.get 5
                                                  f32.convert_i32_u
                                                  local.tee 20
                                                  local.get 6
                                                  i32.load offset=28
                                                  local.tee 2
                                                  f32.convert_i32_s
                                                  local.get 20
                                                  local.get 2
                                                  select
                                                  i32.trunc_sat_f32_s
                                                  f32.convert_i32_s
                                                  f32.div
                                                  f32.const 0x0p+0 (;=0;)
                                                  f32.const 0x0p+0 (;=0;)
                                                  local.get 20
                                                  local.get 6
                                                  i32.load offset=32
                                                  local.tee 2
                                                  f32.convert_i32_s
                                                  local.get 20
                                                  local.get 2
                                                  select
                                                  i32.trunc_sat_f32_s
                                                  f32.convert_i32_s
                                                  f32.div
                                                  f32.const 0x0p+0 (;=0;)
                                                  f32.const 0x0p+0 (;=0;)
                                                  local.get 7
                                                  i32.load offset=68
                                                  local.tee 2
                                                  if (result i32)  ;; label = @24
                                                    local.get 2
                                                    i32.load
                                                  else
                                                    i32.const 0
                                                  end
                                                  local.get 3
                                                  call_indirect (type 39)
                                                  local.get 1
                                                  i32.load offset=8
                                                  local.tee 4
                                                  i32.load offset=20
                                                  local.set 3
                                                  local.get 4
                                                  local.get 1
                                                  i32.load offset=12
                                                  local.get 0
                                                  i32.load16_u offset=1 align=1
                                                  local.tee 2
                                                  i32.const 8
                                                  i32.shl
                                                  local.get 2
                                                  i32.const 8
                                                  i32.shr_u
                                                  i32.or
                                                  i32.const 65535
                                                  i32.and
                                                  local.get 1
                                                  i32.load offset=16
                                                  local.get 4
                                                  i32.load offset=68
                                                  local.tee 2
                                                  if (result i32)  ;; label = @24
                                                    local.get 2
                                                    i32.load offset=12
                                                  else
                                                    i32.const 0
                                                  end
                                                  local.get 3
                                                  call_indirect (type 10)
                                                  local.get 1
                                                  i32.load offset=12
                                                  local.set 4
                                                  local.get 1
                                                  i32.load offset=8
                                                  local.tee 6
                                                  i32.load offset=68
                                                  local.set 5
                                                  local.get 6
                                                  i32.load offset=16
                                                  local.set 3
                                                  if  ;; label = @24
                                                    local.get 5
                                                    i32.eqz
                                                    if  ;; label = @25
                                                      local.get 6
                                                      local.get 4
                                                      i32.const 0
                                                      local.get 3
                                                      call_indirect (type 4)
                                                      br 2 (;@23;)
                                                    end
                                                    local.get 6
                                                    local.get 4
                                                    local.get 5
                                                    i32.load offset=4
                                                    local.get 3
                                                    call_indirect (type 4)
                                                    br 1 (;@23;)
                                                  end
                                                  local.get 6
                                                  local.get 4
                                                  local.get 5
                                                  if (result i32)  ;; label = @24
                                                    local.get 5
                                                    i32.load offset=4
                                                  else
                                                    i32.const 0
                                                  end
                                                  local.get 3
                                                  call_indirect (type 4)
                                                  local.get 0
                                                  i32.load16_u offset=1 align=1
                                                  local.tee 7
                                                  i32.const 8
                                                  i32.shr_u
                                                  local.get 7
                                                  i32.const 8
                                                  i32.shl
                                                  i32.or
                                                  local.set 4
                                                  block (result i32)  ;; label = @24
                                                    i32.const 0
                                                    local.get 7
                                                    block (result i32)  ;; label = @25
                                                      i32.const 810032
                                                      local.get 1
                                                      i32.load offset=4
                                                      local.tee 8
                                                      i32.load offset=14 align=1
                                                      local.tee 0
                                                      if (result i32)  ;; label = @26
                                                        local.get 8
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
                                                        i32.add
                                                      else
                                                        i32.const 810032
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
                                                      local.tee 0
                                                      i32.const 0
                                                      i32.le_s
                                                      br_if 0 (;@25;)
                                                      drop
                                                      local.get 3
                                                      i32.const 4
                                                      i32.add
                                                      local.set 2
                                                      local.get 0
                                                      i32.const 1
                                                      i32.sub
                                                      local.set 11
                                                      i32.const 0
                                                      local.set 6
                                                      block  ;; label = @26
                                                        loop  ;; label = @27
                                                          block  ;; label = @28
                                                            local.get 4
                                                            i32.const 65535
                                                            i32.and
                                                            local.get 2
                                                            local.get 6
                                                            local.get 11
                                                            i32.add
                                                            i32.const 1
                                                            i32.shr_u
                                                            local.tee 5
                                                            i32.const 6
                                                            i32.mul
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
                                                            i32.lt_u
                                                            if  ;; label = @29
                                                              local.get 5
                                                              i32.const 1
                                                              i32.sub
                                                              local.set 11
                                                              br 1 (;@28;)
                                                            end
                                                            local.get 0
                                                            local.get 7
                                                            i32.eq
                                                            br_if 2 (;@26;)
                                                            local.get 5
                                                            i32.const 1
                                                            i32.add
                                                            local.set 6
                                                          end
                                                          local.get 6
                                                          local.get 11
                                                          i32.le_s
                                                          br_if 0 (;@27;)
                                                        end
                                                        i32.const 810032
                                                        br 1 (;@25;)
                                                      end
                                                      local.get 2
                                                      local.get 5
                                                      i32.const 6
                                                      i32.mul
                                                      i32.add
                                                    end
                                                    local.tee 0
                                                    i32.load16_u align=1
                                                    i32.ne
                                                    br_if 0 (;@24;)
                                                    drop
                                                    i32.const 810032
                                                    local.get 0
                                                    i32.load offset=2 align=1
                                                    local.tee 0
                                                    i32.eqz
                                                    br_if 0 (;@24;)
                                                    drop
                                                    local.get 3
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
                                                    i32.add
                                                  end
                                                  local.set 5
                                                  local.get 4
                                                  i32.const 65535
                                                  i32.and
                                                  local.set 2
                                                  local.get 9
                                                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                                  v128.store offset=8 align=8
                                                  local.get 9
                                                  local.get 1
                                                  i32.load offset=36
                                                  local.tee 0
                                                  i64.load offset=16 align=4
                                                  i64.store offset=56
                                                  local.get 9
                                                  local.get 0
                                                  v128.load align=4
                                                  v128.store offset=40 align=8
                                                  block (result i32)  ;; label = @24
                                                    i32.const 810032
                                                    local.get 8
                                                    i32.load16_u align=1
                                                    i32.eqz
                                                    br_if 0 (;@24;)
                                                    drop
                                                    i32.const 810032
                                                    local.get 8
                                                    i32.load offset=22 align=1
                                                    local.tee 0
                                                    i32.eqz
                                                    br_if 0 (;@24;)
                                                    drop
                                                    i32.const 810032
                                                    local.get 0
                                                    i32.eqz
                                                    br_if 0 (;@24;)
                                                    drop
                                                    local.get 8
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
                                                    i32.add
                                                  end
                                                  local.get 2
                                                  local.get 9
                                                  i32.const 8
                                                  i32.add
                                                  local.get 9
                                                  i32.const 40
                                                  i32.add
                                                  call $fn_3138
                                                  local.tee 3
                                                  if  ;; label = @24
                                                    local.get 9
                                                    i32.load offset=8
                                                    local.tee 0
                                                    local.get 9
                                                    i32.load offset=16
                                                    i32.add
                                                    f32.convert_i32_s
                                                    local.set 20
                                                    local.get 1
                                                    i32.load offset=8
                                                    local.tee 4
                                                    i32.load offset=28
                                                    local.set 2
                                                    local.get 4
                                                    local.get 1
                                                    i32.load offset=12
                                                    local.get 0
                                                    f32.convert_i32_s
                                                    local.get 9
                                                    i32.load offset=12
                                                    local.tee 0
                                                    local.get 9
                                                    i32.load offset=20
                                                    i32.add
                                                    f32.convert_i32_s
                                                    local.get 20
                                                    local.get 0
                                                    f32.convert_i32_s
                                                    local.get 4
                                                    i32.load offset=68
                                                    local.tee 0
                                                    if (result i32)  ;; label = @25
                                                      local.get 0
                                                      i32.load offset=16
                                                    else
                                                      i32.const 0
                                                    end
                                                    local.get 2
                                                    call_indirect (type 75)
                                                  end
                                                  block  ;; label = @24
                                                    local.get 5
                                                    i32.eqz
                                                    br_if 0 (;@24;)
                                                    local.get 1
                                                    i32.load offset=64
                                                    local.tee 2
                                                    i32.const 0
                                                    i32.le_s
                                                    br_if 0 (;@24;)
                                                    local.get 1
                                                    i32.load offset=68
                                                    local.tee 0
                                                    i32.const 0
                                                    i32.le_s
                                                    br_if 0 (;@24;)
                                                    local.get 1
                                                    local.get 0
                                                    i32.const 1
                                                    i32.sub
                                                    i32.store offset=68
                                                    local.get 1
                                                    local.get 2
                                                    i32.const 1
                                                    i32.sub
                                                    i32.store offset=64
                                                    local.get 5
                                                    local.get 1
                                                    call $fn_620
                                                    local.get 1
                                                    local.get 1
                                                    i32.load offset=64
                                                    i32.const 1
                                                    i32.add
                                                    i32.store offset=64
                                                  end
                                                  local.get 3
                                                  i32.eqz
                                                  br_if 0 (;@23;)
                                                  local.get 1
                                                  i32.load offset=8
                                                  local.tee 0
                                                  i32.load offset=32
                                                  local.set 2
                                                  local.get 0
                                                  local.get 1
                                                  i32.load offset=12
                                                  local.get 0
                                                  i32.load offset=68
                                                  local.tee 0
                                                  if (result i32)  ;; label = @24
                                                    local.get 0
                                                    i32.load offset=20
                                                  else
                                                    i32.const 0
                                                  end
                                                  local.get 2
                                                  call_indirect (type 4)
                                                end
                                                local.get 9
                                                i32.load offset=28
                                                local.tee 1
                                                local.get 9
                                                i32.load offset=32
                                                local.tee 0
                                                i32.store offset=8
                                                local.get 0
                                                if  ;; label = @23
                                                  local.get 0
                                                  local.get 1
                                                  i32.store
                                                end
                                                local.get 1
                                                i32.load8_u
                                                local.tee 0
                                                i32.const 1
                                                i32.eq
                                                if  ;; label = @23
                                                  local.get 1
                                                  local.get 1
                                                  i32.load offset=4
                                                  i32.load offset=4
                                                  i32.store offset=4
                                                end
                                                local.get 1
                                                local.get 0
                                                i32.const 1
                                                i32.xor
                                                i32.store8
                                                local.get 9
                                                i32.const -64
                                                i32.sub
                                                global.set 0
                                                br 21 (;@1;)
                                              end
                                              local.get 0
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
                                              local.tee 2
                                              i32.add
                                              i32.const 810032
                                              local.get 2
                                              select
                                              local.get 1
                                              i32.const -1
                                              call $fn_4748
                                              block  ;; label = @22
                                                local.get 1
                                                i32.load offset=64
                                                local.tee 6
                                                i32.const 0
                                                i32.le_s
                                                br_if 0 (;@22;)
                                                local.get 1
                                                i32.load offset=68
                                                local.tee 5
                                                i32.const 0
                                                i32.le_s
                                                br_if 0 (;@22;)
                                                local.get 0
                                                i32.load8_u offset=3
                                                local.set 4
                                                local.get 0
                                                i32.load8_u offset=1
                                                local.set 3
                                                local.get 0
                                                i32.load8_u offset=2
                                                local.set 2
                                                local.get 1
                                                local.get 5
                                                i32.const 1
                                                i32.sub
                                                i32.store offset=68
                                                local.get 1
                                                local.get 6
                                                i32.const 1
                                                i32.sub
                                                i32.store offset=64
                                                local.get 0
                                                local.get 4
                                                local.get 3
                                                i32.const 16
                                                i32.shl
                                                local.get 2
                                                i32.const 8
                                                i32.shl
                                                i32.or
                                                i32.or
                                                local.tee 2
                                                i32.add
                                                i32.const 810032
                                                local.get 2
                                                select
                                                local.get 1
                                                call $fn_620
                                                local.get 1
                                                local.get 1
                                                i32.load offset=64
                                                i32.const 1
                                                i32.add
                                                i32.store offset=64
                                              end
                                              local.get 1
                                              i32.load offset=12
                                              local.set 2
                                              local.get 1
                                              i32.load offset=8
                                              local.tee 3
                                              i32.load offset=16
                                              local.set 1
                                              block  ;; label = @22
                                                local.get 3
                                                i32.load offset=68
                                                local.tee 0
                                                i32.eqz
                                                if  ;; label = @23
                                                  local.get 3
                                                  local.get 2
                                                  i32.const 0
                                                  local.get 1
                                                  call_indirect (type 4)
                                                  br 1 (;@22;)
                                                end
                                                local.get 3
                                                local.get 2
                                                local.get 0
                                                i32.load offset=4
                                                local.get 1
                                                call_indirect (type 4)
                                              end
                                              br 20 (;@1;)
                                            end
                                            local.get 0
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
                                            local.tee 2
                                            i32.add
                                            i32.const 810032
                                            local.get 2
                                            select
                                            local.tee 2
                                            local.get 1
                                            local.get 2
                                            i32.load offset=24 align=1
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
                                            call $fn_4748
                                            block  ;; label = @21
                                              local.get 1
                                              i32.load offset=64
                                              local.tee 6
                                              i32.const 0
                                              i32.le_s
                                              br_if 0 (;@21;)
                                              local.get 1
                                              i32.load offset=68
                                              local.tee 5
                                              i32.const 0
                                              i32.le_s
                                              br_if 0 (;@21;)
                                              local.get 0
                                              i32.load8_u offset=3
                                              local.set 4
                                              local.get 0
                                              i32.load8_u offset=1
                                              local.set 3
                                              local.get 0
                                              i32.load8_u offset=2
                                              local.set 2
                                              local.get 1
                                              local.get 5
                                              i32.const 1
                                              i32.sub
                                              i32.store offset=68
                                              local.get 1
                                              local.get 6
                                              i32.const 1
                                              i32.sub
                                              i32.store offset=64
                                              local.get 0
                                              local.get 4
                                              local.get 3
                                              i32.const 16
                                              i32.shl
                                              local.get 2
                                              i32.const 8
                                              i32.shl
                                              i32.or
                                              i32.or
                                              local.tee 2
                                              i32.add
                                              i32.const 810032
                                              local.get 2
                                              select
                                              local.get 1
                                              call $fn_620
                                              local.get 1
                                              local.get 1
                                              i32.load offset=64
                                              i32.const 1
                                              i32.add
                                              i32.store offset=64
                                            end
                                            local.get 1
                                            i32.load offset=12
                                            local.set 2
                                            local.get 1
                                            i32.load offset=8
                                            local.tee 3
                                            i32.load offset=16
                                            local.set 1
                                            block  ;; label = @21
                                              local.get 3
                                              i32.load offset=68
                                              local.tee 0
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 3
                                                local.get 2
                                                i32.const 0
                                                local.get 1
                                                call_indirect (type 4)
                                                br 1 (;@21;)
                                              end
                                              local.get 3
                                              local.get 2
                                              local.get 0
                                              i32.load offset=4
                                              local.get 1
                                              call_indirect (type 4)
                                            end
                                            br 19 (;@1;)
                                          end
                                          local.get 1
                                          i32.load offset=8
                                          local.tee 4
                                          i32.load offset=12
                                          local.set 3
                                          local.get 4
                                          local.get 1
                                          i32.load offset=12
                                          f32.const 0x1p+0 (;=1;)
                                          f32.const 0x0p+0 (;=0;)
                                          f32.const 0x0p+0 (;=0;)
                                          f32.const 0x1p+0 (;=1;)
                                          local.get 0
                                          i32.load16_u offset=4 align=1
                                          local.tee 2
                                          i32.const 8
                                          i32.shl
                                          local.get 2
                                          i32.const 8
                                          i32.shr_u
                                          i32.or
                                          i32.extend16_s
                                          f32.convert_i32_s
                                          local.get 0
                                          i32.load16_u offset=6 align=1
                                          local.tee 2
                                          i32.const 8
                                          i32.shl
                                          local.get 2
                                          i32.const 8
                                          i32.shr_u
                                          i32.or
                                          i32.extend16_s
                                          f32.convert_i32_s
                                          local.get 4
                                          i32.load offset=68
                                          local.tee 2
                                          if (result i32)  ;; label = @20
                                            local.get 2
                                            i32.load
                                          else
                                            i32.const 0
                                          end
                                          local.get 3
                                          call_indirect (type 39)
                                          block  ;; label = @20
                                            local.get 1
                                            i32.load offset=64
                                            local.tee 6
                                            i32.const 0
                                            i32.le_s
                                            br_if 0 (;@20;)
                                            local.get 1
                                            i32.load offset=68
                                            local.tee 5
                                            i32.const 0
                                            i32.le_s
                                            br_if 0 (;@20;)
                                            local.get 0
                                            i32.load8_u offset=3
                                            local.set 4
                                            local.get 0
                                            i32.load8_u offset=1
                                            local.set 3
                                            local.get 0
                                            i32.load8_u offset=2
                                            local.set 2
                                            local.get 1
                                            local.get 5
                                            i32.const 1
                                            i32.sub
                                            i32.store offset=68
                                            local.get 1
                                            local.get 6
                                            i32.const 1
                                            i32.sub
                                            i32.store offset=64
                                            local.get 0
                                            local.get 4
                                            local.get 3
                                            i32.const 16
                                            i32.shl
                                            local.get 2
                                            i32.const 8
                                            i32.shl
                                            i32.or
                                            i32.or
                                            local.tee 2
                                            i32.add
                                            i32.const 810032
                                            local.get 2
                                            select
                                            local.get 1
                                            call $fn_620
                                            local.get 1
                                            local.get 1
                                            i32.load offset=64
                                            i32.const 1
                                            i32.add
                                            i32.store offset=64
                                          end
                                          local.get 1
                                          i32.load offset=12
                                          local.set 2
                                          local.get 1
                                          i32.load offset=8
                                          local.tee 3
                                          i32.load offset=16
                                          local.set 1
                                          local.get 3
                                          i32.load offset=68
                                          local.tee 0
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 3
                                            local.get 2
                                            i32.const 0
                                            local.get 1
                                            call_indirect (type 4)
                                            br 19 (;@1;)
                                          end
                                          local.get 3
                                          local.get 2
                                          local.get 0
                                          i32.load offset=4
                                          local.get 1
                                          call_indirect (type 4)
                                          br 18 (;@1;)
                                        end
                                        local.get 0
                                        i32.load offset=8 align=1
                                        local.tee 10
                                        i32.const 24
                                        i32.shl
                                        local.get 10
                                        i32.const 65280
                                        i32.and
                                        i32.const 8
                                        i32.shl
                                        i32.or
                                        local.get 10
                                        i32.const 8
                                        i32.shr_u
                                        i32.const 65280
                                        i32.and
                                        local.get 10
                                        i32.const 24
                                        i32.shr_u
                                        i32.or
                                        i32.or
                                        local.set 3
                                        local.get 0
                                        i32.load16_u offset=4 align=1
                                        local.tee 2
                                        i32.const 8
                                        i32.shl
                                        local.get 2
                                        i32.const 8
                                        i32.shr_u
                                        i32.or
                                        i32.extend16_s
                                        block (result f32)  ;; label = @19
                                          f32.const 0x0p+0 (;=0;)
                                          local.get 10
                                          i32.const -1
                                          i32.eq
                                          br_if 0 (;@19;)
                                          drop
                                          f32.const 0x0p+0 (;=0;)
                                          local.get 1
                                          i32.load offset=36
                                          local.tee 5
                                          i32.load offset=12
                                          local.tee 11
                                          i32.eqz
                                          br_if 0 (;@19;)
                                          drop
                                          local.get 3
                                          local.set 4
                                          local.get 5
                                          i32.load offset=4
                                          local.tee 2
                                          if  ;; label = @20
                                            local.get 2
                                            local.get 3
                                            call $fn_270
                                            local.set 4
                                            local.get 5
                                            i32.load offset=12
                                            local.set 11
                                          end
                                          f32.const 0x0p+0 (;=0;)
                                          local.get 4
                                          i32.const 16
                                          i32.shr_u
                                          local.tee 7
                                          local.get 5
                                          i32.load
                                          local.tee 9
                                          i32.load16_u offset=6 align=1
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
                                          br_if 0 (;@19;)
                                          drop
                                          local.get 5
                                          i32.load offset=20
                                          local.set 6
                                          local.get 5
                                          i32.load offset=8
                                          local.set 5
                                          local.get 9
                                          local.get 7
                                          i32.const 2
                                          i32.shl
                                          i32.add
                                          i32.load offset=8 align=1
                                          local.tee 2
                                          if (result i32)  ;; label = @20
                                            local.get 9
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
                                          else
                                            i32.const 810032
                                          end
                                          local.set 7
                                          local.get 9
                                          i32.load offset=2 align=1
                                          local.tee 2
                                          if (result i32)  ;; label = @20
                                            local.get 9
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
                                          else
                                            i32.const 810032
                                          end
                                          local.set 2
                                          f32.const 0x0p+0 (;=0;)
                                          local.get 7
                                          i32.load16_u offset=4 align=1
                                          i32.eqz
                                          br_if 0 (;@19;)
                                          drop
                                          local.get 7
                                          local.get 4
                                          i32.const 65535
                                          i32.and
                                          local.get 5
                                          local.get 11
                                          local.get 2
                                          local.get 6
                                          call $fn_274
                                        end
                                        local.set 23
                                        f32.convert_i32_s
                                        local.set 20
                                        local.get 0
                                        i32.load16_u offset=6 align=1
                                        local.tee 2
                                        i32.const 8
                                        i32.shl
                                        local.get 2
                                        i32.const 8
                                        i32.shr_u
                                        i32.or
                                        i32.extend16_s
                                        f32.convert_i32_s
                                        local.set 21
                                        block  ;; label = @19
                                          local.get 10
                                          i32.const -1
                                          i32.eq
                                          br_if 0 (;@19;)
                                          local.get 1
                                          i32.load offset=36
                                          local.tee 4
                                          i32.load offset=12
                                          local.tee 2
                                          i32.eqz
                                          br_if 0 (;@19;)
                                          local.get 3
                                          i32.const 1
                                          i32.add
                                          local.set 8
                                          local.get 4
                                          i32.load offset=4
                                          local.tee 3
                                          if  ;; label = @20
                                            local.get 3
                                            local.get 8
                                            call $fn_270
                                            local.set 8
                                            local.get 4
                                            i32.load offset=12
                                            local.set 2
                                          end
                                          local.get 8
                                          i32.const 16
                                          i32.shr_u
                                          local.tee 6
                                          local.get 4
                                          i32.load
                                          local.tee 7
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
                                          i32.ge_u
                                          br_if 0 (;@19;)
                                          local.get 4
                                          i32.load offset=20
                                          local.set 5
                                          local.get 4
                                          i32.load offset=8
                                          local.set 4
                                          local.get 7
                                          local.get 6
                                          i32.const 2
                                          i32.shl
                                          i32.add
                                          i32.load offset=8 align=1
                                          local.tee 3
                                          if (result i32)  ;; label = @20
                                            local.get 7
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
                                          local.set 6
                                          local.get 7
                                          i32.load offset=2 align=1
                                          local.tee 3
                                          if (result i32)  ;; label = @20
                                            local.get 7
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
                                          local.set 3
                                          local.get 6
                                          i32.load16_u offset=4 align=1
                                          i32.eqz
                                          br_if 0 (;@19;)
                                          local.get 6
                                          local.get 8
                                          i32.const 65535
                                          i32.and
                                          local.get 4
                                          local.get 2
                                          local.get 3
                                          local.get 5
                                          call $fn_274
                                          local.set 22
                                        end
                                        local.get 1
                                        i32.load offset=8
                                        local.tee 2
                                        i32.load offset=12
                                        local.set 3
                                        local.get 2
                                        local.get 1
                                        i32.load offset=12
                                        f32.const 0x1p+0 (;=1;)
                                        f32.const 0x0p+0 (;=0;)
                                        f32.const 0x0p+0 (;=0;)
                                        f32.const 0x1p+0 (;=1;)
                                        f32.const 0x0p+0 (;=0;)
                                        local.get 23
                                        local.get 20
                                        f32.add
                                        local.tee 20
                                        local.get 20
                                        f32.const 0x0p+0 (;=0;)
                                        f32.eq
                                        select
                                        f32.const 0x0p+0 (;=0;)
                                        local.get 22
                                        local.get 21
                                        f32.add
                                        local.tee 20
                                        local.get 20
                                        f32.const 0x0p+0 (;=0;)
                                        f32.eq
                                        select
                                        local.get 2
                                        i32.load offset=68
                                        local.tee 2
                                        if (result i32)  ;; label = @19
                                          local.get 2
                                          i32.load
                                        else
                                          i32.const 0
                                        end
                                        local.get 3
                                        call_indirect (type 39)
                                        block  ;; label = @19
                                          local.get 1
                                          i32.load offset=64
                                          local.tee 6
                                          i32.const 0
                                          i32.le_s
                                          br_if 0 (;@19;)
                                          local.get 1
                                          i32.load offset=68
                                          local.tee 5
                                          i32.const 0
                                          i32.le_s
                                          br_if 0 (;@19;)
                                          local.get 0
                                          i32.load8_u offset=3
                                          local.set 4
                                          local.get 0
                                          i32.load8_u offset=1
                                          local.set 3
                                          local.get 0
                                          i32.load8_u offset=2
                                          local.set 2
                                          local.get 1
                                          local.get 5
                                          i32.const 1
                                          i32.sub
                                          i32.store offset=68
                                          local.get 1
                                          local.get 6
                                          i32.const 1
                                          i32.sub
                                          i32.store offset=64
                                          local.get 0
                                          local.get 4
                                          local.get 3
                                          i32.const 16
                                          i32.shl
                                          local.get 2
                                          i32.const 8
                                          i32.shl
                                          i32.or
                                          i32.or
                                          local.tee 2
                                          i32.add
                                          i32.const 810032
                                          local.get 2
                                          select
                                          local.get 1
                                          call $fn_620
                                          local.get 1
                                          local.get 1
                                          i32.load offset=64
                                          i32.const 1
                                          i32.add
                                          i32.store offset=64
                                        end
                                        local.get 1
                                        i32.load offset=12
                                        local.set 2
                                        local.get 1
                                        i32.load offset=8
                                        local.tee 3
                                        i32.load offset=16
                                        local.set 1
                                        local.get 3
                                        i32.load offset=68
                                        local.tee 0
                                        i32.eqz
                                        if  ;; label = @19
                                          local.get 3
                                          local.get 2
                                          i32.const 0
                                          local.get 1
                                          call_indirect (type 4)
                                          br 18 (;@1;)
                                        end
                                        local.get 3
                                        local.get 2
                                        local.get 0
                                        i32.load offset=4
                                        local.get 1
                                        call_indirect (type 4)
                                        br 17 (;@1;)
                                      end
                                      local.get 1
                                      i32.load offset=8
                                      local.tee 4
                                      i32.load offset=12
                                      local.set 3
                                      local.get 4
                                      local.get 1
                                      i32.load offset=12
                                      local.get 0
                                      i32.load16_u offset=4 align=1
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
                                      f32.const 0x0p+0 (;=0;)
                                      f32.const 0x0p+0 (;=0;)
                                      local.get 0
                                      i32.load16_u offset=6 align=1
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
                                      f32.const 0x0p+0 (;=0;)
                                      f32.const 0x0p+0 (;=0;)
                                      local.get 4
                                      i32.load offset=68
                                      local.tee 2
                                      if (result i32)  ;; label = @18
                                        local.get 2
                                        i32.load
                                      else
                                        i32.const 0
                                      end
                                      local.get 3
                                      call_indirect (type 39)
                                      block  ;; label = @18
                                        local.get 1
                                        i32.load offset=64
                                        local.tee 6
                                        i32.const 0
                                        i32.le_s
                                        br_if 0 (;@18;)
                                        local.get 1
                                        i32.load offset=68
                                        local.tee 5
                                        i32.const 0
                                        i32.le_s
                                        br_if 0 (;@18;)
                                        local.get 0
                                        i32.load8_u offset=3
                                        local.set 4
                                        local.get 0
                                        i32.load8_u offset=1
                                        local.set 3
                                        local.get 0
                                        i32.load8_u offset=2
                                        local.set 2
                                        local.get 1
                                        local.get 5
                                        i32.const 1
                                        i32.sub
                                        i32.store offset=68
                                        local.get 1
                                        local.get 6
                                        i32.const 1
                                        i32.sub
                                        i32.store offset=64
                                        local.get 0
                                        local.get 4
                                        local.get 3
                                        i32.const 16
                                        i32.shl
                                        local.get 2
                                        i32.const 8
                                        i32.shl
                                        i32.or
                                        i32.or
                                        local.tee 2
                                        i32.add
                                        i32.const 810032
                                        local.get 2
                                        select
                                        local.get 1
                                        call $fn_620
                                        local.get 1
                                        local.get 1
                                        i32.load offset=64
                                        i32.const 1
                                        i32.add
                                        i32.store offset=64
                                      end
                                      local.get 1
                                      i32.load offset=12
                                      local.set 2
                                      local.get 1
                                      i32.load offset=8
                                      local.tee 3
                                      i32.load offset=16
                                      local.set 1
                                      local.get 3
                                      i32.load offset=68
                                      local.tee 0
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 3
                                        local.get 2
                                        i32.const 0
                                        local.get 1
                                        call_indirect (type 4)
                                        br 17 (;@1;)
                                      end
                                      local.get 3
                                      local.get 2
                                      local.get 0
                                      i32.load offset=4
                                      local.get 1
                                      call_indirect (type 4)
                                      br 16 (;@1;)
                                    end
                                    local.get 0
                                    i32.load offset=8 align=1
                                    local.tee 9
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
                                    local.set 3
                                    block (result f32)  ;; label = @17
                                      f32.const 0x0p+0 (;=0;)
                                      local.get 9
                                      i32.const -1
                                      i32.eq
                                      br_if 0 (;@17;)
                                      drop
                                      f32.const 0x0p+0 (;=0;)
                                      local.get 1
                                      i32.load offset=36
                                      local.tee 6
                                      i32.load offset=12
                                      local.tee 4
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      drop
                                      local.get 3
                                      local.set 2
                                      local.get 6
                                      i32.load offset=4
                                      local.tee 5
                                      if  ;; label = @18
                                        local.get 5
                                        local.get 2
                                        call $fn_270
                                        local.set 2
                                        local.get 6
                                        i32.load offset=12
                                        local.set 4
                                      end
                                      f32.const 0x0p+0 (;=0;)
                                      local.get 2
                                      i32.const 16
                                      i32.shr_u
                                      local.tee 8
                                      local.get 6
                                      i32.load
                                      local.tee 11
                                      i32.load16_u offset=6 align=1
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
                                      br_if 0 (;@17;)
                                      drop
                                      local.get 6
                                      i32.load offset=20
                                      local.set 7
                                      local.get 6
                                      i32.load offset=8
                                      local.set 6
                                      local.get 11
                                      local.get 8
                                      i32.const 2
                                      i32.shl
                                      i32.add
                                      i32.load offset=8 align=1
                                      local.tee 5
                                      if (result i32)  ;; label = @18
                                        local.get 11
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
                                      local.set 8
                                      local.get 11
                                      i32.load offset=2 align=1
                                      local.tee 5
                                      if (result i32)  ;; label = @18
                                        local.get 11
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
                                      local.set 5
                                      f32.const 0x0p+0 (;=0;)
                                      local.get 8
                                      i32.load16_u offset=4 align=1
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      drop
                                      local.get 8
                                      local.get 2
                                      i32.const 65535
                                      i32.and
                                      local.get 6
                                      local.get 4
                                      local.get 5
                                      local.get 7
                                      call $fn_274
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
                                    i32.extend16_s
                                    f32.convert_i32_s
                                    f32.add
                                    local.set 20
                                    block  ;; label = @17
                                      local.get 9
                                      i32.const -1
                                      i32.eq
                                      br_if 0 (;@17;)
                                      local.get 1
                                      i32.load offset=36
                                      local.tee 4
                                      i32.load offset=12
                                      local.tee 2
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      local.get 3
                                      i32.const 1
                                      i32.add
                                      local.set 8
                                      local.get 4
                                      i32.load offset=4
                                      local.tee 3
                                      if  ;; label = @18
                                        local.get 3
                                        local.get 8
                                        call $fn_270
                                        local.set 8
                                        local.get 4
                                        i32.load offset=12
                                        local.set 2
                                      end
                                      local.get 8
                                      i32.const 16
                                      i32.shr_u
                                      local.tee 6
                                      local.get 4
                                      i32.load
                                      local.tee 7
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
                                      i32.ge_u
                                      br_if 0 (;@17;)
                                      local.get 4
                                      i32.load offset=20
                                      local.set 5
                                      local.get 4
                                      i32.load offset=8
                                      local.set 4
                                      local.get 7
                                      local.get 6
                                      i32.const 2
                                      i32.shl
                                      i32.add
                                      i32.load offset=8 align=1
                                      local.tee 3
                                      if (result i32)  ;; label = @18
                                        local.get 7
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
                                      local.set 6
                                      local.get 7
                                      i32.load offset=2 align=1
                                      local.tee 3
                                      if (result i32)  ;; label = @18
                                        local.get 7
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
                                      local.set 3
                                      local.get 6
                                      i32.load16_u offset=4 align=1
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      local.get 6
                                      local.get 8
                                      i32.const 65535
                                      i32.and
                                      local.get 4
                                      local.get 2
                                      local.get 3
                                      local.get 5
                                      call $fn_274
                                      local.set 22
                                    end
                                    local.get 1
                                    i32.load offset=8
                                    local.tee 4
                                    i32.load offset=12
                                    local.set 3
                                    local.get 4
                                    local.get 1
                                    i32.load offset=12
                                    local.get 20
                                    f32.const 0x1p-14 (;=6.10352e-05;)
                                    f32.mul
                                    f32.const 0x0p+0 (;=0;)
                                    f32.const 0x0p+0 (;=0;)
                                    local.get 22
                                    local.get 0
                                    i32.load16_u offset=6 align=1
                                    local.tee 2
                                    i32.const 8
                                    i32.shl
                                    local.get 2
                                    i32.const 8
                                    i32.shr_u
                                    i32.or
                                    i32.extend16_s
                                    f32.convert_i32_s
                                    f32.add
                                    f32.const 0x1p-14 (;=6.10352e-05;)
                                    f32.mul
                                    f32.const 0x0p+0 (;=0;)
                                    f32.const 0x0p+0 (;=0;)
                                    local.get 4
                                    i32.load offset=68
                                    local.tee 2
                                    if (result i32)  ;; label = @17
                                      local.get 2
                                      i32.load
                                    else
                                      i32.const 0
                                    end
                                    local.get 3
                                    call_indirect (type 39)
                                    block  ;; label = @17
                                      local.get 1
                                      i32.load offset=64
                                      local.tee 6
                                      i32.const 0
                                      i32.le_s
                                      br_if 0 (;@17;)
                                      local.get 1
                                      i32.load offset=68
                                      local.tee 5
                                      i32.const 0
                                      i32.le_s
                                      br_if 0 (;@17;)
                                      local.get 0
                                      i32.load8_u offset=3
                                      local.set 4
                                      local.get 0
                                      i32.load8_u offset=1
                                      local.set 3
                                      local.get 0
                                      i32.load8_u offset=2
                                      local.set 2
                                      local.get 1
                                      local.get 5
                                      i32.const 1
                                      i32.sub
                                      i32.store offset=68
                                      local.get 1
                                      local.get 6
                                      i32.const 1
                                      i32.sub
                                      i32.store offset=64
                                      local.get 0
                                      local.get 4
                                      local.get 3
                                      i32.const 16
                                      i32.shl
                                      local.get 2
                                      i32.const 8
                                      i32.shl
                                      i32.or
                                      i32.or
                                      local.tee 2
                                      i32.add
                                      i32.const 810032
                                      local.get 2
                                      select
                                      local.get 1
                                      call $fn_620
                                      local.get 1
                                      local.get 1
                                      i32.load offset=64
                                      i32.const 1
                                      i32.add
                                      i32.store offset=64
                                    end
                                    local.get 1
                                    i32.load offset=12
                                    local.set 2
                                    local.get 1
                                    i32.load offset=8
                                    local.tee 3
                                    i32.load offset=16
                                    local.set 1
                                    local.get 3
                                    i32.load offset=68
                                    local.tee 0
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 3
                                      local.get 2
                                      i32.const 0
                                      local.get 1
                                      call_indirect (type 4)
                                      br 16 (;@1;)
                                    end
                                    local.get 3
                                    local.get 2
                                    local.get 0
                                    i32.load offset=4
                                    local.get 1
                                    call_indirect (type 4)
                                    br 15 (;@1;)
                                  end
                                  local.get 0
                                  local.get 1
                                  i32.const -1
                                  call $fn_4753
                                  br 14 (;@1;)
                                end
                                local.get 0
                                local.get 1
                                local.get 0
                                i32.load offset=12 align=1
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
                                call $fn_4753
                                br 13 (;@1;)
                              end
                              local.get 1
                              i32.load offset=8
                              local.tee 4
                              i32.load offset=12
                              local.set 3
                              local.get 4
                              local.get 1
                              i32.load offset=12
                              local.get 0
                              i32.load16_u offset=4 align=1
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
                              local.tee 20
                              f32.const 0x0p+0 (;=0;)
                              f32.const 0x0p+0 (;=0;)
                              local.get 20
                              f32.const 0x0p+0 (;=0;)
                              f32.const 0x0p+0 (;=0;)
                              local.get 4
                              i32.load offset=68
                              local.tee 2
                              if (result i32)  ;; label = @14
                                local.get 2
                                i32.load
                              else
                                i32.const 0
                              end
                              local.get 3
                              call_indirect (type 39)
                              block  ;; label = @14
                                local.get 1
                                i32.load offset=64
                                local.tee 6
                                i32.const 0
                                i32.le_s
                                br_if 0 (;@14;)
                                local.get 1
                                i32.load offset=68
                                local.tee 5
                                i32.const 0
                                i32.le_s
                                br_if 0 (;@14;)
                                local.get 0
                                i32.load8_u offset=3
                                local.set 4
                                local.get 0
                                i32.load8_u offset=1
                                local.set 3
                                local.get 0
                                i32.load8_u offset=2
                                local.set 2
                                local.get 1
                                local.get 5
                                i32.const 1
                                i32.sub
                                i32.store offset=68
                                local.get 1
                                local.get 6
                                i32.const 1
                                i32.sub
                                i32.store offset=64
                                local.get 0
                                local.get 4
                                local.get 3
                                i32.const 16
                                i32.shl
                                local.get 2
                                i32.const 8
                                i32.shl
                                i32.or
                                i32.or
                                local.tee 2
                                i32.add
                                i32.const 810032
                                local.get 2
                                select
                                local.get 1
                                call $fn_620
                                local.get 1
                                local.get 1
                                i32.load offset=64
                                i32.const 1
                                i32.add
                                i32.store offset=64
                              end
                              local.get 1
                              i32.load offset=12
                              local.set 2
                              local.get 1
                              i32.load offset=8
                              local.tee 3
                              i32.load offset=16
                              local.set 1
                              local.get 3
                              i32.load offset=68
                              local.tee 0
                              i32.eqz
                              if  ;; label = @14
                                local.get 3
                                local.get 2
                                i32.const 0
                                local.get 1
                                call_indirect (type 4)
                                br 13 (;@1;)
                              end
                              local.get 3
                              local.get 2
                              local.get 0
                              i32.load offset=4
                              local.get 1
                              call_indirect (type 4)
                              br 12 (;@1;)
                            end
                            block  ;; label = @13
                              local.get 0
                              i32.load offset=6 align=1
                              local.tee 2
                              i32.const -1
                              i32.eq
                              br_if 0 (;@13;)
                              local.get 1
                              i32.load offset=36
                              local.tee 3
                              i32.load offset=12
                              local.tee 7
                              i32.eqz
                              br_if 0 (;@13;)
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
                              local.set 8
                              local.get 3
                              i32.load offset=4
                              local.tee 2
                              if  ;; label = @14
                                local.get 2
                                local.get 8
                                call $fn_270
                                local.set 8
                                local.get 3
                                i32.load offset=12
                                local.set 7
                              end
                              local.get 8
                              i32.const 16
                              i32.shr_u
                              local.tee 5
                              local.get 3
                              i32.load
                              local.tee 6
                              i32.load16_u offset=6 align=1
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
                              br_if 0 (;@13;)
                              local.get 3
                              i32.load offset=20
                              local.set 4
                              local.get 3
                              i32.load offset=8
                              local.set 3
                              local.get 6
                              local.get 5
                              i32.const 2
                              i32.shl
                              i32.add
                              i32.load offset=8 align=1
                              local.tee 2
                              if (result i32)  ;; label = @14
                                local.get 6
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
                              else
                                i32.const 810032
                              end
                              local.set 5
                              local.get 6
                              i32.load offset=2 align=1
                              local.tee 2
                              if (result i32)  ;; label = @14
                                local.get 6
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
                              else
                                i32.const 810032
                              end
                              local.set 2
                              local.get 5
                              i32.load16_u offset=4 align=1
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 5
                              local.get 8
                              i32.const 65535
                              i32.and
                              local.get 3
                              local.get 7
                              local.get 2
                              local.get 4
                              call $fn_274
                              local.set 20
                            end
                            local.get 1
                            i32.load offset=8
                            local.tee 4
                            i32.load offset=12
                            local.set 3
                            local.get 4
                            local.get 1
                            i32.load offset=12
                            local.get 20
                            local.get 0
                            i32.load16_u offset=4 align=1
                            local.tee 2
                            i32.const 8
                            i32.shl
                            local.get 2
                            i32.const 8
                            i32.shr_u
                            i32.or
                            i32.extend16_s
                            f32.convert_i32_s
                            f32.add
                            f32.const 0x1p-14 (;=6.10352e-05;)
                            f32.mul
                            local.tee 20
                            f32.const 0x0p+0 (;=0;)
                            f32.const 0x0p+0 (;=0;)
                            local.get 20
                            f32.const 0x0p+0 (;=0;)
                            f32.const 0x0p+0 (;=0;)
                            local.get 4
                            i32.load offset=68
                            local.tee 2
                            if (result i32)  ;; label = @13
                              local.get 2
                              i32.load
                            else
                              i32.const 0
                            end
                            local.get 3
                            call_indirect (type 39)
                            block  ;; label = @13
                              local.get 1
                              i32.load offset=64
                              local.tee 6
                              i32.const 0
                              i32.le_s
                              br_if 0 (;@13;)
                              local.get 1
                              i32.load offset=68
                              local.tee 5
                              i32.const 0
                              i32.le_s
                              br_if 0 (;@13;)
                              local.get 0
                              i32.load8_u offset=3
                              local.set 4
                              local.get 0
                              i32.load8_u offset=1
                              local.set 3
                              local.get 0
                              i32.load8_u offset=2
                              local.set 2
                              local.get 1
                              local.get 5
                              i32.const 1
                              i32.sub
                              i32.store offset=68
                              local.get 1
                              local.get 6
                              i32.const 1
                              i32.sub
                              i32.store offset=64
                              local.get 0
                              local.get 4
                              local.get 3
                              i32.const 16
                              i32.shl
                              local.get 2
                              i32.const 8
                              i32.shl
                              i32.or
                              i32.or
                              local.tee 2
                              i32.add
                              i32.const 810032
                              local.get 2
                              select
                              local.get 1
                              call $fn_620
                              local.get 1
                              local.get 1
                              i32.load offset=64
                              i32.const 1
                              i32.add
                              i32.store offset=64
                            end
                            local.get 1
                            i32.load offset=12
                            local.set 2
                            local.get 1
                            i32.load offset=8
                            local.tee 3
                            i32.load offset=16
                            local.set 1
                            local.get 3
                            i32.load offset=68
                            local.tee 0
                            i32.eqz
                            if  ;; label = @13
                              local.get 3
                              local.get 2
                              i32.const 0
                              local.get 1
                              call_indirect (type 4)
                              br 12 (;@1;)
                            end
                            local.get 3
                            local.get 2
                            local.get 0
                            i32.load offset=4
                            local.get 1
                            call_indirect (type 4)
                            br 11 (;@1;)
                          end
                          local.get 0
                          local.get 1
                          i32.const -1
                          call $fn_4752
                          br 10 (;@1;)
                        end
                        local.get 0
                        local.get 1
                        local.get 0
                        i32.load offset=10 align=1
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
                        call $fn_4752
                        br 9 (;@1;)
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
                      i32.extend16_s
                      f32.convert_i32_s
                      f32.const 0x1p-14 (;=6.10352e-05;)
                      f32.mul
                      local.get 1
                      i32.load offset=12
                      local.set 4
                      local.get 1
                      i32.load offset=8
                      local.tee 5
                      i32.load offset=12
                      local.set 3
                      local.get 5
                      i32.load offset=68
                      local.tee 2
                      if (result i32)  ;; label = @10
                        local.get 2
                        i32.load
                      else
                        i32.const 0
                      end
                      local.set 2
                      f32.const 0x1.921fb6p+1 (;=3.14159;)
                      f32.mul
                      local.tee 20
                      call $sin_f32_738
                      local.set 21
                      local.get 5
                      local.get 4
                      local.get 20
                      call $cos_f32_551
                      local.tee 20
                      local.get 21
                      local.get 21
                      f32.neg
                      local.get 20
                      f32.const 0x0p+0 (;=0;)
                      f32.const 0x0p+0 (;=0;)
                      local.get 2
                      local.get 3
                      call_indirect (type 39)
                      block  ;; label = @10
                        local.get 1
                        i32.load offset=64
                        local.tee 6
                        i32.const 0
                        i32.le_s
                        br_if 0 (;@10;)
                        local.get 1
                        i32.load offset=68
                        local.tee 5
                        i32.const 0
                        i32.le_s
                        br_if 0 (;@10;)
                        local.get 0
                        i32.load8_u offset=3
                        local.set 4
                        local.get 0
                        i32.load8_u offset=1
                        local.set 3
                        local.get 0
                        i32.load8_u offset=2
                        local.set 2
                        local.get 1
                        local.get 5
                        i32.const 1
                        i32.sub
                        i32.store offset=68
                        local.get 1
                        local.get 6
                        i32.const 1
                        i32.sub
                        i32.store offset=64
                        local.get 0
                        local.get 4
                        local.get 3
                        i32.const 16
                        i32.shl
                        local.get 2
                        i32.const 8
                        i32.shl
                        i32.or
                        i32.or
                        local.tee 2
                        i32.add
                        i32.const 810032
                        local.get 2
                        select
                        local.get 1
                        call $fn_620
                        local.get 1
                        local.get 1
                        i32.load offset=64
                        i32.const 1
                        i32.add
                        i32.store offset=64
                      end
                      local.get 1
                      i32.load offset=12
                      local.set 2
                      local.get 1
                      i32.load offset=8
                      local.tee 3
                      i32.load offset=16
                      local.set 1
                      local.get 3
                      i32.load offset=68
                      local.tee 0
                      i32.eqz
                      if  ;; label = @10
                        local.get 3
                        local.get 2
                        i32.const 0
                        local.get 1
                        call_indirect (type 4)
                        br 9 (;@1;)
                      end
                      local.get 3
                      local.get 2
                      local.get 0
                      i32.load offset=4
                      local.get 1
                      call_indirect (type 4)
                      br 8 (;@1;)
                    end
                    block  ;; label = @9
                      local.get 0
                      i32.load offset=6 align=1
                      local.tee 2
                      i32.const -1
                      i32.eq
                      br_if 0 (;@9;)
                      local.get 1
                      i32.load offset=36
                      local.tee 3
                      i32.load offset=12
                      local.tee 7
                      i32.eqz
                      br_if 0 (;@9;)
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
                      local.set 8
                      local.get 3
                      i32.load offset=4
                      local.tee 2
                      if  ;; label = @10
                        local.get 2
                        local.get 8
                        call $fn_270
                        local.set 8
                        local.get 3
                        i32.load offset=12
                        local.set 7
                      end
                      local.get 8
                      i32.const 16
                      i32.shr_u
                      local.tee 5
                      local.get 3
                      i32.load
                      local.tee 6
                      i32.load16_u offset=6 align=1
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
                      br_if 0 (;@9;)
                      local.get 3
                      i32.load offset=20
                      local.set 4
                      local.get 3
                      i32.load offset=8
                      local.set 3
                      local.get 6
                      local.get 5
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load offset=8 align=1
                      local.tee 2
                      if (result i32)  ;; label = @10
                        local.get 6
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
                      else
                        i32.const 810032
                      end
                      local.set 5
                      local.get 6
                      i32.load offset=2 align=1
                      local.tee 2
                      if (result i32)  ;; label = @10
                        local.get 6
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
                      else
                        i32.const 810032
                      end
                      local.set 2
                      local.get 5
                      i32.load16_u offset=4 align=1
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 5
                      local.get 8
                      i32.const 65535
                      i32.and
                      local.get 3
                      local.get 7
                      local.get 2
                      local.get 4
                      call $fn_274
                      local.set 20
                    end
                    local.get 20
                    local.get 0
                    i32.load16_u offset=4 align=1
                    local.tee 2
                    i32.const 8
                    i32.shl
                    local.get 2
                    i32.const 8
                    i32.shr_u
                    i32.or
                    i32.extend16_s
                    f32.convert_i32_s
                    f32.add
                    f32.const 0x1p-14 (;=6.10352e-05;)
                    f32.mul
                    local.get 1
                    i32.load offset=12
                    local.set 4
                    local.get 1
                    i32.load offset=8
                    local.tee 5
                    i32.load offset=12
                    local.set 3
                    local.get 5
                    i32.load offset=68
                    local.tee 2
                    if (result i32)  ;; label = @9
                      local.get 2
                      i32.load
                    else
                      i32.const 0
                    end
                    local.set 2
                    f32.const 0x1.921fb6p+1 (;=3.14159;)
                    f32.mul
                    local.tee 20
                    call $sin_f32_738
                    local.set 21
                    local.get 5
                    local.get 4
                    local.get 20
                    call $cos_f32_551
                    local.tee 20
                    local.get 21
                    local.get 21
                    f32.neg
                    local.get 20
                    f32.const 0x0p+0 (;=0;)
                    f32.const 0x0p+0 (;=0;)
                    local.get 2
                    local.get 3
                    call_indirect (type 39)
                    block  ;; label = @9
                      local.get 1
                      i32.load offset=64
                      local.tee 6
                      i32.const 0
                      i32.le_s
                      br_if 0 (;@9;)
                      local.get 1
                      i32.load offset=68
                      local.tee 5
                      i32.const 0
                      i32.le_s
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load8_u offset=3
                      local.set 4
                      local.get 0
                      i32.load8_u offset=1
                      local.set 3
                      local.get 0
                      i32.load8_u offset=2
                      local.set 2
                      local.get 1
                      local.get 5
                      i32.const 1
                      i32.sub
                      i32.store offset=68
                      local.get 1
                      local.get 6
                      i32.const 1
                      i32.sub
                      i32.store offset=64
                      local.get 0
                      local.get 4
                      local.get 3
                      i32.const 16
                      i32.shl
                      local.get 2
                      i32.const 8
                      i32.shl
                      i32.or
                      i32.or
                      local.tee 2
                      i32.add
                      i32.const 810032
                      local.get 2
                      select
                      local.get 1
                      call $fn_620
                      local.get 1
                      local.get 1
                      i32.load offset=64
                      i32.const 1
                      i32.add
                      i32.store offset=64
                    end
                    local.get 1
                    i32.load offset=12
                    local.set 2
                    local.get 1
                    i32.load offset=8
                    local.tee 3
                    i32.load offset=16
                    local.set 1
                    local.get 3
                    i32.load offset=68
                    local.tee 0
                    i32.eqz
                    if  ;; label = @9
                      local.get 3
                      local.get 2
                      i32.const 0
                      local.get 1
                      call_indirect (type 4)
                      br 8 (;@1;)
                    end
                    local.get 3
                    local.get 2
                    local.get 0
                    i32.load offset=4
                    local.get 1
                    call_indirect (type 4)
                    br 7 (;@1;)
                  end
                  local.get 0
                  local.get 1
                  i32.const -1
                  call $fn_4751
                  br 6 (;@1;)
                end
                local.get 0
                local.get 1
                local.get 0
                i32.load offset=10 align=1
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
                call $fn_4751
                br 5 (;@1;)
              end
              local.get 0
              i32.load16_u offset=6 align=1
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
              local.set 22
              local.get 0
              i32.load16_u offset=4 align=1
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
              local.get 1
              i32.load offset=12
              local.set 4
              local.get 1
              i32.load offset=8
              local.tee 5
              i32.load offset=12
              local.set 3
              local.get 5
              i32.load offset=68
              local.tee 2
              if (result i32)  ;; label = @6
                local.get 2
                i32.load
              else
                i32.const 0
              end
              local.set 2
              f32.const -0x1.921fb6p+1 (;=-3.14159;)
              f32.mul
              local.tee 23
              call $fn_1056
              local.set 21
              local.get 5
              local.get 4
              f32.const 0x1p+0 (;=1;)
              local.get 22
              f32.const 0x1.921fb6p+1 (;=3.14159;)
              f32.mul
              local.tee 20
              call $fn_1056
              f32.const 0x0p+0 (;=0;)
              local.get 20
              f32.const 0x0p+0 (;=0;)
              f32.ne
              select
              local.get 21
              f32.const 0x0p+0 (;=0;)
              local.get 23
              f32.const 0x0p+0 (;=0;)
              f32.ne
              select
              f32.const 0x1p+0 (;=1;)
              f32.const 0x0p+0 (;=0;)
              f32.const 0x0p+0 (;=0;)
              local.get 2
              local.get 3
              call_indirect (type 39)
              block  ;; label = @6
                local.get 1
                i32.load offset=64
                local.tee 6
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                local.get 1
                i32.load offset=68
                local.tee 5
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                local.get 0
                i32.load8_u offset=3
                local.set 4
                local.get 0
                i32.load8_u offset=1
                local.set 3
                local.get 0
                i32.load8_u offset=2
                local.set 2
                local.get 1
                local.get 5
                i32.const 1
                i32.sub
                i32.store offset=68
                local.get 1
                local.get 6
                i32.const 1
                i32.sub
                i32.store offset=64
                local.get 0
                local.get 4
                local.get 3
                i32.const 16
                i32.shl
                local.get 2
                i32.const 8
                i32.shl
                i32.or
                i32.or
                local.tee 2
                i32.add
                i32.const 810032
                local.get 2
                select
                local.get 1
                call $fn_620
                local.get 1
                local.get 1
                i32.load offset=64
                i32.const 1
                i32.add
                i32.store offset=64
              end
              local.get 1
              i32.load offset=12
              local.set 2
              local.get 1
              i32.load offset=8
              local.tee 3
              i32.load offset=16
              local.set 1
              local.get 3
              i32.load offset=68
              local.tee 0
              i32.eqz
              if  ;; label = @6
                local.get 3
                local.get 2
                i32.const 0
                local.get 1
                call_indirect (type 4)
                br 5 (;@1;)
              end
              local.get 3
              local.get 2
              local.get 0
              i32.load offset=4
              local.get 1
              call_indirect (type 4)
              br 4 (;@1;)
            end
            local.get 0
            i32.load offset=8 align=1
            local.tee 9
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
            local.set 3
            block (result f32)  ;; label = @5
              f32.const 0x0p+0 (;=0;)
              local.get 9
              i32.const -1
              i32.eq
              br_if 0 (;@5;)
              drop
              f32.const 0x0p+0 (;=0;)
              local.get 1
              i32.load offset=36
              local.tee 6
              i32.load offset=12
              local.tee 4
              i32.eqz
              br_if 0 (;@5;)
              drop
              local.get 3
              local.set 2
              local.get 6
              i32.load offset=4
              local.tee 5
              if  ;; label = @6
                local.get 5
                local.get 2
                call $fn_270
                local.set 2
                local.get 6
                i32.load offset=12
                local.set 4
              end
              f32.const 0x0p+0 (;=0;)
              local.get 2
              i32.const 16
              i32.shr_u
              local.tee 8
              local.get 6
              i32.load
              local.tee 11
              i32.load16_u offset=6 align=1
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
              br_if 0 (;@5;)
              drop
              local.get 6
              i32.load offset=20
              local.set 7
              local.get 6
              i32.load offset=8
              local.set 6
              local.get 11
              local.get 8
              i32.const 2
              i32.shl
              i32.add
              i32.load offset=8 align=1
              local.tee 5
              if (result i32)  ;; label = @6
                local.get 11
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
              local.set 8
              local.get 11
              i32.load offset=2 align=1
              local.tee 5
              if (result i32)  ;; label = @6
                local.get 11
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
              local.set 5
              f32.const 0x0p+0 (;=0;)
              local.get 8
              i32.load16_u offset=4 align=1
              i32.eqz
              br_if 0 (;@5;)
              drop
              local.get 8
              local.get 2
              i32.const 65535
              i32.and
              local.get 6
              local.get 4
              local.get 5
              local.get 7
              call $fn_274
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
            i32.extend16_s
            f32.convert_i32_s
            f32.add
            block  ;; label = @5
              local.get 9
              i32.const -1
              i32.eq
              br_if 0 (;@5;)
              local.get 1
              i32.load offset=36
              local.tee 4
              i32.load offset=12
              local.tee 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.const 1
              i32.add
              local.set 8
              local.get 4
              i32.load offset=4
              local.tee 3
              if  ;; label = @6
                local.get 3
                local.get 8
                call $fn_270
                local.set 8
                local.get 4
                i32.load offset=12
                local.set 2
              end
              local.get 8
              i32.const 16
              i32.shr_u
              local.tee 6
              local.get 4
              i32.load
              local.tee 7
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
              i32.ge_u
              br_if 0 (;@5;)
              local.get 4
              i32.load offset=20
              local.set 5
              local.get 4
              i32.load offset=8
              local.set 4
              local.get 7
              local.get 6
              i32.const 2
              i32.shl
              i32.add
              i32.load offset=8 align=1
              local.tee 3
              if (result i32)  ;; label = @6
                local.get 7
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
              local.set 6
              local.get 7
              i32.load offset=2 align=1
              local.tee 3
              if (result i32)  ;; label = @6
                local.get 7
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
              local.set 3
              local.get 6
              i32.load16_u offset=4 align=1
              i32.eqz
              br_if 0 (;@5;)
              local.get 6
              local.get 8
              i32.const 65535
              i32.and
              local.get 4
              local.get 2
              local.get 3
              local.get 5
              call $fn_274
              local.set 22
            end
            f32.const 0x1p-14 (;=6.10352e-05;)
            f32.mul
            local.get 22
            local.get 0
            i32.load16_u offset=6 align=1
            local.tee 2
            i32.const 8
            i32.shl
            local.get 2
            i32.const 8
            i32.shr_u
            i32.or
            i32.extend16_s
            f32.convert_i32_s
            f32.add
            f32.const 0x1p-14 (;=6.10352e-05;)
            f32.mul
            local.set 20
            local.get 1
            i32.load offset=12
            local.set 4
            local.get 1
            i32.load offset=8
            local.tee 5
            i32.load offset=12
            local.set 3
            local.get 5
            i32.load offset=68
            local.tee 2
            if (result i32)  ;; label = @5
              local.get 2
              i32.load
            else
              i32.const 0
            end
            local.set 2
            f32.const -0x1.921fb6p+1 (;=-3.14159;)
            f32.mul
            local.tee 23
            call $fn_1056
            local.set 21
            local.get 5
            local.get 4
            f32.const 0x1p+0 (;=1;)
            local.get 20
            f32.const 0x1.921fb6p+1 (;=3.14159;)
            f32.mul
            local.tee 20
            call $fn_1056
            f32.const 0x0p+0 (;=0;)
            local.get 20
            f32.const 0x0p+0 (;=0;)
            f32.ne
            select
            local.get 21
            f32.const 0x0p+0 (;=0;)
            local.get 23
            f32.const 0x0p+0 (;=0;)
            f32.ne
            select
            f32.const 0x1p+0 (;=1;)
            f32.const 0x0p+0 (;=0;)
            f32.const 0x0p+0 (;=0;)
            local.get 2
            local.get 3
            call_indirect (type 39)
            block  ;; label = @5
              local.get 1
              i32.load offset=64
              local.tee 6
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              local.get 1
              i32.load offset=68
              local.tee 5
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              local.get 0
              i32.load8_u offset=3
              local.set 4
              local.get 0
              i32.load8_u offset=1
              local.set 3
              local.get 0
              i32.load8_u offset=2
              local.set 2
              local.get 1
              local.get 5
              i32.const 1
              i32.sub
              i32.store offset=68
              local.get 1
              local.get 6
              i32.const 1
              i32.sub
              i32.store offset=64
              local.get 0
              local.get 4
              local.get 3
              i32.const 16
              i32.shl
              local.get 2
              i32.const 8
              i32.shl
              i32.or
              i32.or
              local.tee 2
              i32.add
              i32.const 810032
              local.get 2
              select
              local.get 1
              call $fn_620
              local.get 1
              local.get 1
              i32.load offset=64
              i32.const 1
              i32.add
              i32.store offset=64
            end
            local.get 1
            i32.load offset=12
            local.set 2
            local.get 1
            i32.load offset=8
            local.tee 3
            i32.load offset=16
            local.set 1
            local.get 3
            i32.load offset=68
            local.tee 0
            i32.eqz
            if  ;; label = @5
              local.get 3
              local.get 2
              i32.const 0
              local.get 1
              call_indirect (type 4)
              br 4 (;@1;)
            end
            local.get 3
            local.get 2
            local.get 0
            i32.load offset=4
            local.get 1
            call_indirect (type 4)
            br 3 (;@1;)
          end
          local.get 0
          local.get 1
          i32.const -1
          call $fn_4750
          br 2 (;@1;)
        end
        local.get 0
        local.get 1
        local.get 0
        i32.load offset=12 align=1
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
        call $fn_4750
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=8
      local.tee 2
      i32.load offset=56
      local.set 3
      local.get 2
      local.get 1
      i32.load offset=12
      local.get 2
      i32.load offset=68
      local.tee 2
      if (result i32)  ;; label = @2
        local.get 2
        i32.load offset=44
      else
        i32.const 0
      end
      local.get 3
      call_indirect (type 4)
      block  ;; label = @2
        local.get 1
        i32.load offset=64
        local.tee 6
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=68
        local.tee 5
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=7
        local.set 4
        local.get 0
        i32.load8_u offset=5
        local.set 3
        local.get 0
        i32.load8_u offset=6
        local.set 2
        local.get 1
        local.get 5
        i32.const 1
        i32.sub
        i32.store offset=68
        local.get 1
        local.get 6
        i32.const 1
        i32.sub
        i32.store offset=64
        local.get 0
        local.get 4
        local.get 3
        i32.const 16
        i32.shl
        local.get 2
        i32.const 8
        i32.shl
        i32.or
        i32.or
        local.tee 2
        i32.add
        i32.const 810032
        local.get 2
        select
        local.get 1
        call $fn_620
        local.get 1
        local.get 1
        i32.load offset=64
        i32.const 1
        i32.add
        i32.store offset=64
      end
      local.get 1
      i32.load offset=8
      local.tee 2
      i32.load offset=56
      local.set 3
      local.get 2
      local.get 1
      i32.load offset=12
      local.get 2
      i32.load offset=68
      local.tee 2
      if (result i32)  ;; label = @2
        local.get 2
        i32.load offset=44
      else
        i32.const 0
      end
      local.get 3
      call_indirect (type 4)
      block  ;; label = @2
        local.get 1
        i32.load offset=64
        local.tee 6
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=68
        local.tee 5
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=3
        local.set 4
        local.get 0
        i32.load8_u offset=1
        local.set 3
        local.get 0
        i32.load8_u offset=2
        local.set 2
        local.get 1
        local.get 5
        i32.const 1
        i32.sub
        i32.store offset=68
        local.get 1
        local.get 6
        i32.const 1
        i32.sub
        i32.store offset=64
        local.get 0
        local.get 4
        local.get 3
        i32.const 16
        i32.shl
        local.get 2
        i32.const 8
        i32.shl
        i32.or
        i32.or
        local.tee 2
        i32.add
        i32.const 810032
        local.get 2
        select
        local.get 1
        call $fn_620
        local.get 1
        local.get 1
        i32.load offset=64
        i32.const 1
        i32.add
        i32.store offset=64
      end
      local.get 1
      i32.load offset=8
      local.tee 3
      i32.load offset=60
      local.set 2
      local.get 3
      local.get 1
      i32.load offset=12
      local.get 0
      i32.load8_u offset=4
      local.get 3
      i32.load offset=68
      local.tee 0
      if (result i32)  ;; label = @2
        local.get 0
        i32.load offset=48
      else
        i32.const 0
      end
      local.get 2
      call_indirect (type 6)
      local.get 1
      i32.load offset=8
      local.tee 0
      i32.load offset=60
      local.set 2
      local.get 0
      local.get 1
      i32.load offset=12
      i32.const 3
      local.get 0
      i32.load offset=68
      local.tee 0
      if (result i32)  ;; label = @2
        local.get 0
        i32.load offset=48
      else
        i32.const 0
      end
      local.get 2
      call_indirect (type 6)
    end
    local.get 19
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 621
  (func $fn_621 (type 6) (param i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get 1
    i32.store offset=24
    local.get 4
    local.get 2
    i32.store offset=20
    local.get 4
    local.get 1
    i32.store offset=16
    local.get 4
    local.get 2
    i32.store offset=12
    local.get 4
    i32.const 28
    i32.add
    local.get 0
    local.get 4
    i32.const 16
    i32.add
    local.get 4
    i32.const 12
    i32.add
    i32.const 3
    local.get 3
    call $fn_3246
    local.get 4
    i32.load offset=28
    drop
    local.get 4
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 622
  ;; Public source: icu::UnicodeString::UnicodeString(icu::UnicodeString const&) | third_party/externals/icu/source/common/unistr.cpp | match: exact
  (func $fn_622 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.const 2
    i32.store16 offset=4
    local.get 0
    i32.const 943520
    i32.store
    local.get 0
    local.get 1
    i32.const 0
    call $fn_2454)
  ;; Function 623
  ;; Public source: SkBitmap::tryAllocPixels(SkImageInfo const&, unsigned long) | src/core/SkBitmap.cpp | match: likely
  ;; Direct call path from pencil_image_encode_to_bytes
  ;; Direct callers in the API: pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_623 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 0
      local.get 1
      local.get 2
      call $fn_960
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load
        local.set 1
        i32.const 0
        local.set 2
        local.get 0
        i32.const 0
        i32.store
        block  ;; label = @3
          local.get 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          local.get 1
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 0
        i32.const 4
        i32.add
        call $fn_762
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=16
      i32.eqz
      if  ;; label = @2
        i32.const 1
        local.set 2
        br 1 (;@1;)
      end
      local.get 4
      i32.const 12
      i32.add
      local.get 0
      i32.const 12
      i32.add
      local.tee 7
      local.get 0
      i32.load offset=8
      call $fn_2037
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 4
          i32.load offset=12
          local.tee 5
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.load
            local.set 1
            local.get 0
            i32.const 0
            i32.store
            block  ;; label = @5
              local.get 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 1
              local.get 1
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 0
            i32.const 4
            i32.add
            local.set 1
            br 1 (;@3;)
          end
          i32.const 0
          local.set 2
          local.get 4
          i32.const 0
          i32.store offset=12
          local.get 0
          i32.load
          local.set 3
          local.get 0
          local.get 5
          i32.const 0
          local.get 0
          i32.load offset=16
          local.tee 6
          select
          local.tee 1
          i32.store
          local.get 3
          if  ;; label = @4
            local.get 3
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 3
              local.get 3
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 0
            i32.load
            local.set 1
          end
          i32.const 0
          local.get 5
          local.get 6
          select
          local.set 3
          block  ;; label = @4
            local.get 1
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.load offset=8
              local.set 6
              br 1 (;@4;)
            end
            local.get 1
            i32.load offset=44
            local.set 6
            local.get 1
            i32.load offset=40
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 7
            i32.load offset=4
            local.tee 2
            i32.const 30
            i32.ge_u
            if  ;; label = @5
              unreachable
            end
            local.get 2
            i32.const 2
            i32.shl
            i32.const 129996
            i32.add
            i32.load
            drop
            local.get 1
            local.set 2
          end
          local.get 0
          i32.const 4
          i32.add
          local.tee 1
          local.get 7
          local.get 2
          local.get 6
          call $fn_628
          block  ;; label = @4
            local.get 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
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
          i32.const 1
          local.get 1
          i32.load
          br_if 1 (;@2;)
          drop
          local.get 0
          i32.load
          local.set 2
          local.get 0
          i32.const 0
          i32.store
          local.get 2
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
        local.get 1
        call $fn_762
        i32.const 0
      end
      local.set 2
      local.get 4
      i32.load offset=12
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
    global.set 0
    local.get 2)
  ;; Function 624
  ;; Public source: SkCanvas::drawImage(SkImage const*, float, float, SkSamplingOptions const&, SkPaint const*) | src/core/SkCanvas.cpp | match: exact
  ;; Direct callers in the API: pencil_canvas_draw_image, pencil_canvas_draw_image_cubic
  (func $fn_624 (type 44) (param i32 i32 f32 f32 i32 i32)
    (local i32 i32 i32 f32 f32 f32 f32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=20
      local.set 7
      local.get 1
      i32.load offset=24
      local.set 8
      local.get 6
      i64.const 0
      i64.store offset=16 align=4
      local.get 6
      local.get 8
      f32.convert_i32_s
      local.tee 10
      f32.store offset=28
      local.get 6
      local.get 7
      f32.convert_i32_s
      local.tee 9
      f32.store offset=24
      local.get 6
      local.get 3
      f32.store offset=4
      local.get 6
      local.get 3
      local.get 10
      f32.add
      local.tee 11
      f32.store offset=12
      local.get 6
      local.get 2
      f32.store
      local.get 6
      local.get 2
      local.get 9
      f32.add
      local.tee 12
      f32.store offset=8
      local.get 11
      local.get 3
      f32.sub
      local.tee 3
      f32.const 0x0p+0 (;=0;)
      f32.gt
      i32.eqz
      br_if 0 (;@1;)
      local.get 12
      local.get 2
      f32.sub
      local.tee 2
      f32.const 0x0p+0 (;=0;)
      f32.gt
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 2
      f32.sub
      local.get 3
      f32.mul
      local.tee 2
      local.get 2
      f32.ne
      br_if 0 (;@1;)
      local.get 8
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 7
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 9
      local.get 9
      f32.sub
      local.get 10
      f32.mul
      local.tee 2
      local.get 2
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      local.get 6
      i32.const 16
      i32.add
      local.get 6
      local.get 4
      local.get 5
      i32.const 1
      local.get 0
      i32.load
      i32.load offset=144
      call_indirect (type 13)
    end
    local.get 6
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 625
  ;; Public source: SkPaint::setColor(unsigned int) | src/core/SkPaint.cpp | match: exact
  ;; Direct call path from pencil_paint_set_color_int
  ;; Direct callers in the API: pencil_paint_set_color_int
  (func $via_paint_set_color_int_625 (type 2) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 1
    call $fn_537
    local.get 0
    local.get 2
    v128.load align=4
    v128.store offset=24 align=4
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 626
  ;; Public source: SkPaint::setPathEffect(sk_sp<SkPathEffect>) | src/core/SkPaint.cpp | match: likely
  ;; Direct callers in the API: pencil_paint_set_path_effect
  (func $fn_626 (type 2) (param i32 i32)
    (local i32)
    local.get 1
    i32.load
    local.set 2
    local.get 1
    i32.const 0
    i32.store
    local.get 0
    i32.load
    local.set 1
    local.get 0
    local.get 2
    i32.store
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
  ;; Function 627
  ;; Public source: SkDrawable::getFlattenableType() const | src/android/SkAnimatedImage.cpp (shared by several files) | match: exact
  ;; Initial table slot: 921, 1985, 2851, 2920, 3303, 3333, 3355, 3383, 3466, 3486, 3517, 3526, 3546, 3719, 5964, 6310, 6358, 7238, 7262, 7264, 9244, 9260
  (func $fn_627 (type 1) (param i32) (result i32)
    i32.const 2)
  ;; Function 628
  ;; Public source: SkPixmap::reset(SkImageInfo const&, void const*, unsigned long) | src/core/SkPixmap.cpp | match: likely
  (func $fn_628 (type 6) (param i32 i32 i32 i32)
    local.get 0
    local.get 3
    i32.store offset=4
    local.get 0
    local.get 2
    i32.store
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    call $fn_360
    local.get 0
    local.get 1
    i64.load offset=12 align=4
    i64.store offset=20 align=4)
  ;; Function 629
  ;; Public source: SkColorSpaceXformSteps::apply(float*) const | src/core/SkColorSpaceXformSteps.cpp | match: exact
  (func $fn_629 (type 2) (param i32 i32)
    (local f32 f32 f32 i32)
    local.get 0
    i32.load8_u
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 1
      f32.load
      f32.const 0x1p+0 (;=1;)
      local.get 1
      f32.load offset=12
      f32.div
      local.tee 2
      f32.const 0x0p+0 (;=0;)
      local.get 2
      f32.const 0x0p+0 (;=0;)
      f32.mul
      f32.const 0x0p+0 (;=0;)
      f32.eq
      select
      local.tee 2
      f32.mul
      f32.store
      local.get 1
      local.get 1
      f32.load offset=4
      local.get 2
      f32.mul
      f32.store offset=4
      local.get 1
      local.get 2
      local.get 1
      f32.load offset=8
      f32.mul
      f32.store offset=8
    end
    local.get 0
    i32.load8_u offset=1
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.const 8
      i32.add
      local.tee 5
      local.get 1
      f32.load
      call $fn_914
      f32.store
      local.get 1
      local.get 5
      local.get 1
      f32.load offset=4
      call $fn_914
      f32.store offset=4
      local.get 1
      local.get 5
      local.get 1
      f32.load offset=8
      call $fn_914
      f32.store offset=8
    end
    local.get 0
    i32.load8_u offset=2
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 1
      f32.load offset=8
      local.tee 2
      local.get 0
      f32.load offset=100
      local.get 1
      f32.load
      local.tee 3
      f32.mul
      local.get 0
      f32.load offset=104
      local.get 1
      f32.load offset=4
      local.tee 4
      f32.mul
      f32.add
      local.get 2
      local.get 0
      f32.load offset=108
      f32.mul
      f32.add
      local.get 0
      f32.load offset=112
      call $fn_1148
      local.tee 2
      f32.mul
      f32.store offset=8
      local.get 1
      local.get 4
      local.get 2
      f32.mul
      f32.store offset=4
      local.get 1
      local.get 3
      local.get 2
      f32.mul
      f32.store
    end
    local.get 0
    i32.load8_u offset=3
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 1
      f32.load
      local.tee 2
      local.get 0
      f32.load offset=64
      f32.mul
      local.get 1
      f32.load offset=4
      local.tee 3
      local.get 0
      f32.load offset=76
      f32.mul
      f32.add
      local.get 1
      f32.load offset=8
      local.tee 4
      local.get 0
      f32.load offset=88
      f32.mul
      f32.add
      f32.store
      local.get 1
      local.get 2
      local.get 0
      f32.load offset=68
      f32.mul
      local.get 3
      local.get 0
      f32.load offset=80
      f32.mul
      f32.add
      local.get 4
      local.get 0
      f32.load offset=92
      f32.mul
      f32.add
      f32.store offset=4
      local.get 1
      local.get 2
      local.get 0
      f32.load offset=72
      f32.mul
      local.get 3
      local.get 0
      f32.load offset=84
      f32.mul
      f32.add
      local.get 4
      local.get 0
      f32.load offset=96
      f32.mul
      f32.add
      f32.store offset=8
    end
    local.get 0
    i32.load8_u offset=4
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 1
      f32.load offset=8
      local.tee 2
      local.get 0
      f32.load offset=116
      local.get 1
      f32.load
      local.tee 3
      f32.mul
      local.get 0
      f32.load offset=120
      local.get 1
      f32.load offset=4
      local.tee 4
      f32.mul
      f32.add
      local.get 2
      local.get 0
      f32.load offset=124
      f32.mul
      f32.add
      local.get 0
      f32.load offset=128
      call $fn_1148
      local.tee 2
      f32.mul
      f32.store offset=8
      local.get 1
      local.get 4
      local.get 2
      f32.mul
      f32.store offset=4
      local.get 1
      local.get 3
      local.get 2
      f32.mul
      f32.store
    end
    local.get 0
    i32.load8_u offset=5
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.const 36
      i32.add
      local.tee 5
      local.get 1
      f32.load
      call $fn_914
      f32.store
      local.get 1
      local.get 5
      local.get 1
      f32.load offset=4
      call $fn_914
      f32.store offset=4
      local.get 1
      local.get 5
      local.get 1
      f32.load offset=8
      call $fn_914
      f32.store offset=8
    end
    local.get 0
    i32.load8_u offset=6
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 1
      f32.load offset=12
      local.tee 2
      local.get 1
      f32.load
      f32.mul
      f32.store
      local.get 1
      local.get 2
      local.get 1
      f32.load offset=4
      f32.mul
      f32.store offset=4
      local.get 1
      local.get 2
      local.get 1
      f32.load offset=8
      f32.mul
      f32.store offset=8
    end)
  ;; Function 630
  ;; Public source: strtol | match: exact
  (func $fn_630 (type 3) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    i32.const 10
    i64.const 2147483648
    call $fn_1401
    i32.wrap_i64)
  ;; Function 631
  ;; Direct callers in the API: pencil_canvas_draw_atlas, pencil_canvas_draw_glyphs, pencil_canvas_draw_points, pencil_font_get_glyphs, pencil_font_get_widths, pencil_path_builder_add_polygon, pencil_path_effect_make_dash, pencil_path_make_polygon ...
  (func $fn_631 (type 25)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 106841
    i32.store offset=8
    local.get 0
    i32.const 175
    i32.store offset=4
    local.get 0
    i32.const 56749
    i32.store
    i32.const 125774
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 632
  ;; Public source: GrMeshDrawOp::createProgramInfo(GrMeshDrawTarget*) | src/gpu/ganesh/ops/GrMeshDrawOp.cpp | match: exact
  (func $fn_632 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 2
    global.set 0
    local.get 1
    local.get 1
    i32.load
    i32.load offset=108
    call_indirect (type 1)
    local.set 3
    local.get 1
    local.get 1
    i32.load
    i32.load offset=116
    call_indirect (type 1)
    local.set 4
    local.get 1
    local.get 1
    i32.load
    i32.load offset=56
    call_indirect (type 1)
    local.set 5
    local.get 1
    local.get 1
    i32.load
    i32.load offset=72
    call_indirect (type 1)
    local.set 6
    local.get 2
    i32.const 8
    i32.add
    local.tee 7
    local.get 1
    local.get 1
    i32.load
    i32.load offset=64
    call_indirect (type 2)
    local.get 0
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    local.get 1
    local.get 1
    i32.load
    i32.load offset=68
    call_indirect (type 1)
    local.get 1
    local.get 1
    i32.load
    i32.load offset=76
    call_indirect (type 1)
    local.get 1
    local.get 1
    i32.load
    i32.load offset=80
    call_indirect (type 1)
    local.get 0
    i32.load
    i32.load offset=60
    call_indirect (type 21)
    local.get 2
    i32.load offset=60
    local.set 0
    local.get 2
    i32.const 0
    i32.store offset=60
    local.get 0
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 2
      i32.load offset=36
      i32.const 2
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=40
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.const 1
      i32.sub
      local.tee 1
      i32.store
      local.get 1
      br_if 0 (;@1;)
      local.get 0
      call $free
    end
    local.get 2
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 633
  ;; Public source: GrProcessorSet::~GrProcessorSet() | src/gpu/ganesh/GrProcessorSet.cpp | match: exact
  (func $fn_633 (type 0) (param i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=12
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load offset=8
      i32.const 1
      i32.sub
      local.tee 2
      i32.store offset=8
      local.get 2
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=4
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.load
    local.set 1
    local.get 0
    i32.const 0
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end)
  ;; Function 634
  ;; Public source: jpeg_fill_bit_buffer | third_party/externals/libjpeg-turbo/src/jdhuff.c | match: exact
  (func $fn_634 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.set 7
    local.get 0
    i32.load
    local.set 6
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=16
        local.tee 5
        i32.load offset=416
        if  ;; label = @3
          local.get 6
          local.set 4
          br 1 (;@2;)
        end
        local.get 2
        i32.const 24
        i32.gt_s
        if  ;; label = @3
          local.get 2
          local.set 8
          local.get 6
          local.set 4
          br 2 (;@1;)
        end
        loop  ;; label = @3
          local.get 7
          i32.eqz
          if  ;; label = @4
            local.get 5
            local.get 5
            i32.load offset=24
            i32.load offset=12
            call_indirect (type 1)
            i32.eqz
            if  ;; label = @5
              i32.const 0
              return
            end
            local.get 5
            i32.load offset=24
            local.tee 4
            i32.load offset=4
            local.set 7
            local.get 4
            i32.load
            local.set 6
          end
          local.get 6
          i32.const 1
          i32.add
          local.set 4
          local.get 7
          i32.const 1
          i32.sub
          local.set 7
          block  ;; label = @4
            local.get 6
            i32.load8_u
            local.tee 8
            i32.const 255
            i32.eq
            if  ;; label = @5
              loop  ;; label = @6
                local.get 7
                i32.eqz
                if  ;; label = @7
                  local.get 5
                  local.get 5
                  i32.load offset=24
                  i32.load offset=12
                  call_indirect (type 1)
                  i32.eqz
                  if  ;; label = @8
                    i32.const 0
                    return
                  end
                  local.get 5
                  i32.load offset=24
                  local.tee 4
                  i32.load offset=4
                  local.set 7
                  local.get 4
                  i32.load
                  local.set 4
                end
                local.get 7
                i32.const 1
                i32.sub
                local.set 7
                local.get 4
                i32.load8_u
                local.set 6
                i32.const 255
                local.set 8
                local.get 4
                i32.const 1
                i32.add
                local.set 4
                local.get 6
                i32.const 255
                i32.eq
                br_if 0 (;@6;)
              end
              local.get 6
              br_if 1 (;@4;)
            end
            local.get 8
            local.get 1
            i32.const 8
            i32.shl
            i32.or
            local.set 1
            local.get 2
            i32.const 17
            i32.lt_s
            local.get 4
            local.set 6
            local.get 2
            i32.const 8
            i32.add
            local.tee 8
            local.set 2
            br_if 1 (;@3;)
            br 3 (;@1;)
          end
        end
        local.get 5
        local.get 6
        i32.store offset=416
      end
      local.get 2
      local.get 3
      i32.ge_s
      if  ;; label = @2
        local.get 2
        local.set 8
        br 1 (;@1;)
      end
      local.get 5
      i32.load offset=444
      i32.load offset=16
      i32.eqz
      if  ;; label = @2
        local.get 5
        i32.load
        local.tee 3
        i32.const 117
        i32.store offset=20
        local.get 5
        i32.const -1
        local.get 3
        i32.load offset=4
        call_indirect (type 2)
        local.get 5
        i32.load offset=444
        i32.const 1
        i32.store offset=16
      end
      i32.const 25
      local.set 8
      local.get 1
      i32.const 25
      local.get 2
      i32.sub
      i32.shl
      local.set 1
    end
    local.get 0
    local.get 8
    i32.store offset=12
    local.get 0
    local.get 1
    i32.store offset=8
    local.get 0
    local.get 7
    i32.store offset=4
    local.get 0
    local.get 4
    i32.store
    i32.const 1)
  ;; Function 635
  (func $fn_635 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.le_s
      if  ;; label = @2
        local.get 0
        i32.load
        local.set 4
        local.get 0
        i32.load offset=8
        local.set 2
        local.get 0
        i32.load offset=4
        local.set 6
        br 1 (;@1;)
      end
      local.get 0
      i32.load
      local.set 4
      local.get 0
      i32.load offset=8
      local.set 2
      local.get 0
      i32.load offset=4
      local.set 6
      loop  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.const 0
          i32.ge_s
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=12
          local.tee 3
          local.get 0
          i32.load offset=20
          i32.lt_u
          if  ;; label = @4
            local.get 3
            i32.load align=1
            local.set 5
            local.get 0
            local.get 3
            i32.const 3
            i32.add
            i32.store offset=12
            local.get 0
            local.get 4
            i32.const 24
            i32.shl
            local.get 5
            i32.const 8
            i32.shr_u
            i32.const 65280
            i32.and
            local.get 5
            i32.const 24
            i32.shl
            local.get 5
            i32.const 65280
            i32.and
            i32.const 8
            i32.shl
            i32.or
            i32.or
            i32.const 8
            i32.shr_u
            i32.or
            local.tee 4
            i32.store
            local.get 2
            i32.const 24
            i32.add
            local.set 2
            br 1 (;@3;)
          end
          local.get 0
          block (result i32)  ;; label = @4
            local.get 0
            i32.load offset=16
            local.get 3
            i32.gt_u
            if  ;; label = @5
              local.get 0
              local.get 3
              i32.const 1
              i32.add
              i32.store offset=12
              local.get 3
              i32.load8_u
              local.get 4
              i32.const 8
              i32.shl
              i32.or
              br 1 (;@4;)
            end
            local.get 0
            i32.load offset=24
            if  ;; label = @5
              i32.const 0
              local.set 2
              br 2 (;@3;)
            end
            local.get 0
            i32.const 1
            i32.store offset=24
            local.get 4
            i32.const 8
            i32.shl
          end
          local.tee 4
          i32.store
          local.get 2
          i32.const 8
          i32.add
          local.set 2
        end
        block (result i32)  ;; label = @3
          local.get 4
          local.get 2
          i32.shr_u
          local.tee 5
          local.get 6
          i32.const 1
          i32.shr_u
          i32.const 16777215
          i32.and
          local.tee 3
          i32.gt_u
          if  ;; label = @4
            local.get 0
            local.get 3
            i32.const -1
            i32.xor
            local.get 2
            i32.shl
            local.get 4
            i32.add
            local.tee 4
            i32.store
            local.get 6
            local.get 3
            i32.sub
            br 1 (;@3;)
          end
          local.get 3
          i32.const 1
          i32.add
        end
        local.set 6
        local.get 3
        local.get 5
        i32.lt_u
        local.get 1
        i32.const 1
        i32.sub
        local.tee 3
        i32.shl
        local.get 7
        i32.or
        local.set 7
        local.get 2
        local.get 6
        i32.clz
        i32.const 24
        i32.xor
        local.tee 5
        i32.sub
        local.set 2
        local.get 6
        local.get 5
        i32.shl
        i32.const 1
        i32.sub
        local.set 6
        local.get 1
        i32.const 1
        i32.gt_u
        local.get 3
        local.set 1
        br_if 0 (;@2;)
      end
      local.get 0
      local.get 2
      i32.store offset=8
      local.get 0
      local.get 6
      i32.store offset=4
    end
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.tee 1
      local.get 0
      i32.load offset=20
      i32.lt_u
      if  ;; label = @2
        local.get 1
        i32.load align=1
        local.set 3
        local.get 0
        local.get 1
        i32.const 3
        i32.add
        i32.store offset=12
        local.get 0
        local.get 4
        i32.const 24
        i32.shl
        local.get 3
        i32.const 8
        i32.shr_u
        i32.const 65280
        i32.and
        local.get 3
        i32.const 24
        i32.shl
        local.get 3
        i32.const 65280
        i32.and
        i32.const 8
        i32.shl
        i32.or
        i32.or
        i32.const 8
        i32.shr_u
        i32.or
        local.tee 4
        i32.store
        local.get 2
        i32.const 24
        i32.add
        local.set 2
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=16
      local.get 1
      i32.gt_u
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 1
        i32.add
        i32.store offset=12
        local.get 0
        local.get 1
        i32.load8_u
        local.get 4
        i32.const 8
        i32.shl
        i32.or
        local.tee 4
        i32.store
        local.get 2
        i32.const 8
        i32.add
        local.set 2
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=24
      if  ;; label = @2
        i32.const 0
        local.set 2
        br 1 (;@1;)
      end
      local.get 0
      i32.const 1
      i32.store offset=24
      local.get 0
      local.get 4
      i32.const 8
      i32.shl
      local.tee 4
      i32.store
      local.get 2
      i32.const 8
      i32.add
      local.set 2
    end
    local.get 0
    local.get 2
    block (result i32)  ;; label = @1
      local.get 4
      local.get 2
      i32.shr_u
      local.tee 5
      local.get 6
      i32.const 1
      i32.shr_u
      i32.const 16777215
      i32.and
      local.tee 3
      i32.gt_u
      if  ;; label = @2
        local.get 0
        local.get 3
        i32.const -1
        i32.xor
        local.get 2
        i32.shl
        local.get 4
        i32.add
        i32.store
        local.get 6
        local.get 3
        i32.sub
        br 1 (;@1;)
      end
      local.get 3
      i32.const 1
      i32.add
    end
    local.tee 1
    i32.clz
    i32.const 24
    i32.xor
    local.tee 2
    i32.sub
    i32.store offset=8
    local.get 0
    local.get 1
    local.get 2
    i32.shl
    i32.const 1
    i32.sub
    i32.store offset=4
    i32.const 0
    local.get 7
    i32.sub
    local.get 7
    local.get 3
    local.get 5
    i32.lt_u
    select)
  ;; Function 636
  ;; Public source: SkPoint::setLength(float) | src/core/SkPoint.cpp | match: exact
  ;; Direct callers in the API: pencil_path_builder_arc_to_tangent
  (func $fn_636 (type 60) (param i32 f32) (result i32)
    (local f32 f32 f32 i32 f64 f64 f64)
    local.get 0
    block (result f32)  ;; label = @1
      f32.const 0x0p+0 (;=0;)
      local.get 1
      f64.promote_f32
      local.get 0
      f32.load
      f64.promote_f32
      local.tee 6
      local.get 6
      f64.mul
      local.get 0
      f32.load offset=4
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
      local.tee 1
      f32.mul
      local.tee 4
      local.get 4
      f32.ne
      br_if 0 (;@1;)
      drop
      local.get 2
      f32.const 0x0p+0 (;=0;)
      f32.eq
      if  ;; label = @2
        f32.const 0x0p+0 (;=0;)
        local.get 1
        f32.const 0x0p+0 (;=0;)
        f32.eq
        br_if 1 (;@1;)
        drop
      end
      i32.const 1
      local.set 5
      local.get 2
      local.set 3
      local.get 1
    end
    f32.store offset=4
    local.get 0
    local.get 3
    f32.store
    local.get 5)
  ;; Function 637
  ;; Public source: VP8PutBits | third_party/externals/libwebp/src/utils/bit_writer_utils.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  ;; Direct callers in the API: pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_637 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    i32.const 1
    local.get 2
    i32.const 1
    i32.sub
    i32.shl
    local.set 3
    loop  ;; label = @1
      local.get 0
      i32.load
      local.tee 5
      i32.const 1
      i32.shr_s
      local.set 2
      local.get 3
      local.tee 4
      local.get 1
      i32.and
      if  ;; label = @2
        local.get 0
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 0
        i32.load offset=4
        i32.add
        i32.store offset=4
        local.get 5
        local.get 2
        i32.sub
        local.set 2
      end
      local.get 0
      local.get 2
      i32.store
      block  ;; label = @2
        local.get 2
        i32.const 126
        i32.gt_s
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load offset=4
        i32.const 1
        i32.shl
        i32.store offset=4
        local.get 0
        local.get 0
        i32.load offset=12
        local.tee 3
        i32.const 1
        i32.add
        i32.store offset=12
        local.get 0
        local.get 2
        i32.const 830928
        i32.add
        i32.load8_u
        i32.store
        local.get 3
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        local.get 0
        call $via_image_encode_to_bytes_1306
      end
      local.get 4
      i32.const 1
      i32.shr_u
      local.set 3
      local.get 4
      i32.const 1
      i32.gt_u
      br_if 0 (;@1;)
    end)
  ;; Function 638
  ;; Public source: OT::Layout::Common::Coverage::iter_t::__next__() | third_party/externals/harfbuzz/src/hb-ot-layout.cc (shared by several files) | match: likely
  (func $fn_638 (type 0) (param i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load
          i32.const 1
          i32.sub
          br_table 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        local.get 0
        local.get 0
        i32.load offset=8
        i32.const 1
        i32.add
        i32.store offset=8
        return
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=16
        local.get 0
        i32.load offset=8
        local.tee 3
        local.get 0
        i32.load offset=4
        local.tee 2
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
        i32.ge_u
        if (result i32)  ;; label = @3
          i32.const 810682
        else
          local.get 2
          local.get 3
          i32.const 6
          i32.mul
          i32.add
          i32.const 4
          i32.add
        end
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
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load offset=8
          i32.const 1
          i32.add
          local.tee 1
          i32.store offset=8
          i32.const 0
          local.set 3
          local.get 1
          local.get 0
          i32.load offset=4
          local.tee 2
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
          i32.ge_u
          br_if 1 (;@2;)
          local.get 0
          local.get 2
          local.get 1
          i32.const 6
          i32.mul
          i32.add
          local.tee 1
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
          i32.store offset=16
          local.get 0
          i32.load offset=12
          local.get 0
          local.get 1
          i32.load16_u offset=8 align=1
          local.tee 1
          i32.const 8
          i32.shl
          local.get 1
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          local.tee 1
          i32.store offset=12
          i32.const 1
          i32.add
          local.get 1
          i32.eq
          br_if 2 (;@1;)
          local.get 0
          local.get 4
          i32.store offset=8
          br 1 (;@2;)
        end
        local.get 0
        local.get 0
        i32.load offset=12
        i32.const 1
        i32.add
        i32.store offset=12
        local.get 0
        i32.load offset=16
        i32.const 1
        i32.add
        local.set 3
      end
      local.get 0
      local.get 3
      i32.store offset=16
    end)
  ;; Function 639
  ;; Public source: OT::CFFIndex<OT::NumType<true, unsigned short, 2u>>::operator[](unsigned int) const | third_party/externals/harfbuzz/src/OT/Var/VARC/VARC.cc (shared by several files) | match: close
  (func $fn_639 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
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
      local.get 2
      i32.le_u
      if  ;; label = @2
        br 1 (;@1;)
      end
      local.get 1
      i32.const 3
      i32.add
      local.set 3
      block  ;; label = @2
        block (result i32)  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  i32.load8_u offset=2
                  local.tee 7
                  i32.const 1
                  i32.sub
                  local.tee 8
                  br_table 0 (;@7;) 1 (;@6;) 2 (;@5;) 3 (;@4;) 5 (;@2;)
                end
                local.get 2
                local.get 3
                i32.add
                local.tee 2
                i32.load8_u offset=1
                local.set 4
                local.get 2
                i32.load8_u
                br 3 (;@3;)
              end
              local.get 3
              local.get 2
              i32.const 1
              i32.shl
              i32.add
              local.tee 2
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
              local.set 4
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
              br 2 (;@3;)
            end
            local.get 3
            local.get 2
            i32.const 3
            i32.mul
            i32.add
            local.tee 2
            i32.load8_u offset=4
            i32.const 8
            i32.shl
            local.get 2
            i32.load8_u offset=3
            i32.const 16
            i32.shl
            i32.or
            local.get 2
            i32.load8_u offset=5
            i32.or
            local.set 4
            local.get 2
            i32.load8_u offset=2
            local.get 2
            i32.load8_u offset=1
            i32.const 8
            i32.shl
            local.get 2
            i32.load8_u
            i32.const 16
            i32.shl
            i32.or
            i32.or
            br 1 (;@3;)
          end
          local.get 3
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          local.tee 5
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
          local.set 4
          local.get 5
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
        end
        local.set 5
        local.get 4
        local.get 5
        i32.lt_u
        br_if 1 (;@1;)
      end
      local.get 1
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
      local.set 2
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 8
                br_table 0 (;@6;) 1 (;@5;) 2 (;@4;) 3 (;@3;) 4 (;@2;)
              end
              local.get 2
              local.get 3
              i32.add
              i32.load8_u
              local.set 6
              br 3 (;@2;)
            end
            local.get 3
            local.get 2
            i32.const 1
            i32.shl
            i32.add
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
            local.set 6
            br 2 (;@2;)
          end
          local.get 3
          local.get 2
          i32.const 3
          i32.mul
          i32.add
          local.tee 3
          i32.load8_u offset=1
          i32.const 8
          i32.shl
          local.get 3
          i32.load8_u
          i32.const 16
          i32.shl
          i32.or
          local.get 3
          i32.load8_u offset=2
          i32.or
          local.set 6
          br 1 (;@2;)
        end
        local.get 3
        local.get 2
        i32.const 2
        i32.shl
        i32.add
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
        local.set 6
      end
      block  ;; label = @2
        local.get 4
        local.get 6
        i32.le_u
        br_if 0 (;@2;)
        br 1 (;@1;)
      end
      local.get 0
      i32.const 0
      i32.store offset=8
      local.get 0
      local.get 4
      local.get 5
      i32.sub
      i32.store offset=4
      local.get 0
      local.get 1
      i32.const 2
      i32.add
      local.get 2
      i32.const 1
      i32.add
      local.get 7
      i32.mul
      i32.add
      local.get 5
      i32.add
      i32.store
      return
    end
    local.get 0
    i64.const 0
    i64.store align=4
    local.get 0
    i32.const 0
    i32.store offset=8)
  ;; Function 640
  ;; Public source: icu::UnicodeSet::compact() | third_party/externals/icu/source/common/uniset.cpp | match: exact
  (func $fn_640 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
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
      i32.load offset=28
      local.tee 2
      local.get 0
      i32.const 52
      i32.add
      local.tee 1
      i32.ne
      if  ;; label = @2
        local.get 2
        call $fn_214
        local.get 0
        i64.const 0
        i64.store offset=28 align=4
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=8
        local.tee 2
        local.get 1
        i32.eq
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=16
        local.tee 3
        i32.const 25
        i32.le_s
        if  ;; label = @3
          local.get 3
          i32.const 2
          i32.shl
          local.tee 3
          if  ;; label = @4
            local.get 1
            local.get 2
            local.get 3
            memory.copy
          end
          local.get 2
          call $fn_214
          local.get 0
          i32.const 25
          i32.store offset=12
          local.get 0
          local.get 1
          i32.store offset=8
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=12
        local.get 3
        i32.const 7
        i32.add
        i32.le_s
        br_if 0 (;@2;)
        local.get 2
        local.get 3
        i32.const 2
        i32.shl
        call $fn_491
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.store offset=8
        local.get 0
        local.get 0
        i32.load offset=16
        i32.store offset=12
      end
      local.get 0
      i32.load offset=44
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=4
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
      local.get 0
      i32.const 0
      i32.store offset=44
    end
    local.get 0)
  ;; Function 641
  ;; Public source: ures_getByKey | third_party/externals/icu/source/common/uresbund.cpp | match: exact
  (func $fn_641 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get 1
    i32.store offset=8
    block  ;; label = @1
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      i32.eqz
      if  ;; label = @2
        local.get 3
        i32.const 1
        i32.store
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=88
      local.tee 5
      i32.const -268435456
      i32.and
      i32.const 536870912
      i32.ne
      local.get 5
      i32.const -536870912
      i32.and
      i32.const 1073741824
      i32.ne
      i32.and
      i32.eqz
      if  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=4
          i32.const 20
          i32.add
          local.get 5
          local.get 4
          i32.const 4
          i32.add
          local.get 4
          i32.const 8
          i32.add
          local.tee 6
          call $fn_1480
          local.tee 5
          i32.const -1
          i32.eq
          if  ;; label = @4
            local.get 4
            local.get 1
            i32.store offset=8
            local.get 0
            i32.load8_u offset=92
            i32.eqz
            br_if 1 (;@3;)
            local.get 0
            local.get 6
            local.get 4
            i32.const 12
            i32.add
            local.get 3
            call $fn_5014
            local.get 3
            i32.load
            i32.const 0
            i32.gt_s
            br_if 1 (;@3;)
            local.get 4
            i32.load offset=12
            local.get 4
            i32.load offset=8
            i32.const -1
            local.get 0
            i32.load offset=12
            local.get 0
            i32.load offset=16
            i32.const 0
            local.get 2
            local.get 3
            call $fn_1020
            local.set 2
            br 3 (;@1;)
          end
          local.get 0
          i32.load offset=4
          local.get 5
          local.get 4
          i32.load offset=8
          i32.const -1
          local.get 0
          i32.load offset=12
          local.get 0
          i32.load offset=16
          i32.const 0
          local.get 2
          local.get 3
          call $fn_1020
          local.set 2
          br 2 (;@1;)
        end
        local.get 3
        i32.const 2
        i32.store
        br 1 (;@1;)
      end
      local.get 3
      i32.const 17
      i32.store
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 642
  ;; Public source: skcms_PrimariesToXYZD50 | modules/skcms/skcms.cc | match: exact
  ;; Direct call path from pencil_images_deferred_from_encoded_data
  (func $via_images_deferred_from_encoded_data_642 (type 101) (param f32 f32 f32 f32 f32 f32 f32 f32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 192
    i32.sub
    local.tee 9
    global.set 0
    block  ;; label = @1
      local.get 0
      f32.const 0x0p+0 (;=0;)
      f32.ge
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      f32.const 0x1p+0 (;=1;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      f32.const 0x0p+0 (;=0;)
      f32.ge
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      f32.const 0x1p+0 (;=1;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      f32.const 0x0p+0 (;=0;)
      f32.ge
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      f32.const 0x1p+0 (;=1;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      f32.const 0x0p+0 (;=0;)
      f32.ge
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      f32.const 0x1p+0 (;=1;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      f32.const 0x0p+0 (;=0;)
      f32.ge
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      f32.const 0x1p+0 (;=1;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      f32.const 0x0p+0 (;=0;)
      f32.ge
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      f32.const 0x1p+0 (;=1;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      f32.const 0x0p+0 (;=0;)
      f32.ge
      i32.eqz
      local.tee 12
      br_if 0 (;@1;)
      local.get 6
      f32.const 0x1p+0 (;=1;)
      f32.le
      i32.eqz
      local.tee 13
      br_if 0 (;@1;)
      local.get 7
      f32.const 0x0p+0 (;=0;)
      f32.gt
      i32.eqz
      local.tee 14
      br_if 0 (;@1;)
      local.get 7
      f32.const 0x1p+0 (;=1;)
      f32.le
      i32.eqz
      local.tee 15
      br_if 0 (;@1;)
      local.get 8
      i32.eqz
      br_if 0 (;@1;)
      local.get 9
      local.get 4
      f32.store offset=164
      local.get 9
      local.get 5
      f32.store offset=176
      local.get 9
      f32.const 0x1p+0 (;=1;)
      local.get 4
      f32.sub
      local.get 5
      f32.sub
      f32.store offset=188
      local.get 9
      local.get 2
      f32.store offset=160
      local.get 9
      local.get 3
      f32.store offset=172
      local.get 9
      f32.const 0x1p+0 (;=1;)
      local.get 2
      f32.sub
      local.get 3
      f32.sub
      f32.store offset=184
      local.get 9
      local.get 0
      f32.store offset=156
      local.get 9
      local.get 1
      f32.store offset=168
      local.get 9
      f32.const 0x1p+0 (;=1;)
      local.get 0
      f32.sub
      local.get 1
      f32.sub
      f32.store offset=180
      local.get 9
      i32.const 156
      i32.add
      local.tee 11
      local.get 9
      i32.const 120
      i32.add
      call $fn_1502
      i32.eqz
      br_if 0 (;@1;)
      local.get 9
      f32.load offset=128
      local.set 2
      local.get 9
      f32.load offset=124
      local.set 3
      local.get 9
      f32.load offset=120
      local.set 4
      local.get 9
      f32.load offset=140
      local.set 5
      local.get 9
      f32.load offset=136
      local.set 18
      local.get 9
      f32.load offset=132
      local.set 19
      local.get 9
      local.get 6
      local.get 7
      f32.div
      local.tee 0
      local.get 9
      f32.load offset=144
      f32.mul
      local.get 9
      f32.load offset=148
      f32.add
      f32.const 0x1p+0 (;=1;)
      local.get 6
      f32.sub
      local.get 7
      f32.sub
      local.get 7
      f32.div
      local.tee 1
      local.get 9
      f32.load offset=152
      f32.mul
      f32.add
      f32.store offset=112
      local.get 9
      local.get 18
      local.get 0
      local.get 19
      f32.mul
      f32.add
      local.get 1
      local.get 5
      f32.mul
      f32.add
      f32.store offset=96
      local.get 9
      i32.const 0
      i32.store offset=108
      local.get 9
      i64.const 0
      i64.store offset=100 align=4
      local.get 9
      i32.const 0
      i32.store offset=92
      local.get 9
      i64.const 0
      i64.store offset=84 align=4
      local.get 9
      local.get 3
      local.get 0
      local.get 4
      f32.mul
      f32.add
      local.get 1
      local.get 2
      f32.mul
      f32.add
      f32.store offset=80
      local.get 9
      i32.const 44
      i32.add
      local.tee 10
      local.get 11
      local.get 9
      i32.const 80
      i32.add
      local.tee 16
      call $fn_2490
      local.get 9
      local.get 9
      i32.load offset=76
      i32.store offset=112
      local.get 9
      local.get 9
      v128.load offset=60 align=4
      v128.store offset=96 align=8
      local.get 9
      local.get 9
      v128.load offset=44 align=4
      v128.store offset=80 align=8
      i32.const 0
      local.set 11
      block  ;; label = @2
        local.get 12
        br_if 0 (;@2;)
        local.get 13
        br_if 0 (;@2;)
        local.get 14
        br_if 0 (;@2;)
        local.get 15
        br_if 0 (;@2;)
        local.get 10
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        f32.const 0x1.3eab36p-5 (;=0.0389;)
        f32.mul
        f32.const -0x1.189374p-4 (;=-0.0685;)
        f32.add
        local.get 1
        f32.const 0x1.0793dep+0 (;=1.0296;)
        f32.mul
        f32.add
        local.tee 2
        f32.const 0x0p+0 (;=0;)
        f32.eq
        br_if 0 (;@2;)
        local.get 0
        f32.const 0x1.ca4a8cp-1 (;=0.8951;)
        f32.mul
        f32.const 0x1.10cb2ap-2 (;=0.2664;)
        f32.add
        local.get 1
        f32.const -0x1.4a8c16p-3 (;=-0.1614;)
        f32.mul
        f32.add
        local.tee 3
        f32.const 0x0p+0 (;=0;)
        f32.eq
        br_if 0 (;@2;)
        local.get 0
        f32.const -0x1.801a36p-1 (;=-0.7502;)
        f32.mul
        f32.const 0x1.b6a7fp+0 (;=1.7135;)
        f32.add
        local.get 1
        f32.const 0x1.2ca57ap-5 (;=0.0367;)
        f32.mul
        f32.add
        local.tee 4
        f32.const 0x0p+0 (;=0;)
        f32.eq
        br_if 0 (;@2;)
        f32.const 0x1.a3255ap-1 (;=0.818644;)
        local.get 2
        f32.div
        local.tee 0
        f32.const 0x1.3eab36p-5 (;=0.0389;)
        f32.mul
        f32.const 0x0p+0 (;=0;)
        f32.add
        local.tee 1
        f32.const 0x1.479a86p-3 (;=0.159963;)
        f32.mul
        f32.const 0x1.fe18fep-1 (;=0.996284;)
        local.get 3
        f32.div
        local.tee 2
        f32.const 0x1.ca4a8cp-1 (;=0.8951;)
        f32.mul
        f32.const 0x0p+0 (;=0;)
        f32.add
        local.tee 3
        f32.const 0x1.f95722p-1 (;=0.986993;)
        f32.mul
        f32.const 0x1.053abcp+0 (;=1.02043;)
        local.get 4
        f32.div
        local.tee 4
        f32.const -0x1.801a36p-1 (;=-0.7502;)
        f32.mul
        f32.const 0x0p+0 (;=0;)
        f32.add
        local.tee 5
        f32.const 0x1.2d2acep-3 (;=0.147054;)
        f32.mul
        f32.sub
        f32.add
        local.tee 19
        f32.const 0x0p+0 (;=0;)
        f32.mul
        f32.const 0x0p+0 (;=0;)
        f32.ne
        br_if 0 (;@2;)
        local.get 0
        f32.const -0x1.189374p-4 (;=-0.0685;)
        f32.mul
        f32.const 0x0p+0 (;=0;)
        f32.add
        local.tee 6
        f32.const 0x1.479a86p-3 (;=0.159963;)
        f32.mul
        local.get 2
        f32.const 0x1.10cb2ap-2 (;=0.2664;)
        f32.mul
        f32.const 0x0p+0 (;=0;)
        f32.add
        local.tee 7
        f32.const 0x1.f95722p-1 (;=0.986993;)
        f32.mul
        local.get 4
        f32.const 0x1.b6a7fp+0 (;=1.7135;)
        f32.mul
        f32.const 0x0p+0 (;=0;)
        f32.add
        local.tee 18
        f32.const 0x1.2d2acep-3 (;=0.147054;)
        f32.mul
        f32.sub
        f32.add
        local.tee 20
        f32.const 0x0p+0 (;=0;)
        f32.mul
        f32.const 0x0p+0 (;=0;)
        f32.ne
        br_if 0 (;@2;)
        local.get 0
        f32.const 0x1.0793dep+0 (;=1.0296;)
        f32.mul
        f32.const 0x0p+0 (;=0;)
        f32.add
        local.tee 0
        f32.const 0x1.479a86p-3 (;=0.159963;)
        f32.mul
        local.get 2
        f32.const -0x1.4a8c16p-3 (;=-0.1614;)
        f32.mul
        f32.const 0x0p+0 (;=0;)
        f32.add
        local.tee 2
        f32.const 0x1.f95722p-1 (;=0.986993;)
        f32.mul
        local.get 4
        f32.const 0x1.2ca57ap-5 (;=0.0367;)
        f32.mul
        f32.const 0x0p+0 (;=0;)
        f32.add
        local.tee 4
        f32.const 0x1.2d2acep-3 (;=0.147054;)
        f32.mul
        f32.sub
        f32.add
        local.tee 21
        f32.const 0x0p+0 (;=0;)
        f32.mul
        f32.const 0x0p+0 (;=0;)
        f32.ne
        br_if 0 (;@2;)
        local.get 1
        f32.const 0x1.93cb24p-5 (;=0.0492912;)
        f32.mul
        local.get 3
        f32.const 0x1.baae3ep-2 (;=0.432305;)
        f32.mul
        local.get 5
        f32.const 0x1.096686p-1 (;=0.51836;)
        f32.mul
        f32.add
        f32.add
        local.tee 22
        f32.const 0x0p+0 (;=0;)
        f32.mul
        f32.const 0x0p+0 (;=0;)
        f32.ne
        br_if 0 (;@2;)
        local.get 6
        f32.const 0x1.93cb24p-5 (;=0.0492912;)
        f32.mul
        local.get 7
        f32.const 0x1.baae3ep-2 (;=0.432305;)
        f32.mul
        local.get 18
        f32.const 0x1.096686p-1 (;=0.51836;)
        f32.mul
        f32.add
        f32.add
        local.tee 23
        f32.const 0x0p+0 (;=0;)
        f32.mul
        f32.const 0x0p+0 (;=0;)
        f32.ne
        br_if 0 (;@2;)
        local.get 0
        f32.const 0x1.93cb24p-5 (;=0.0492912;)
        f32.mul
        local.get 2
        f32.const 0x1.baae3ep-2 (;=0.432305;)
        f32.mul
        local.get 4
        f32.const 0x1.096686p-1 (;=0.51836;)
        f32.mul
        f32.add
        f32.add
        local.tee 24
        f32.const 0x0p+0 (;=0;)
        f32.mul
        f32.const 0x0p+0 (;=0;)
        f32.ne
        br_if 0 (;@2;)
        local.get 1
        f32.const 0x1.efdd7ep-1 (;=0.968487;)
        f32.mul
        local.get 5
        f32.const 0x1.4807d6p-5 (;=0.0400428;)
        f32.mul
        local.get 3
        f32.const 0x1.1777ecp-7 (;=0.0085287;)
        f32.mul
        f32.sub
        f32.add
        local.tee 1
        f32.const 0x0p+0 (;=0;)
        f32.mul
        f32.const 0x0p+0 (;=0;)
        f32.ne
        br_if 0 (;@2;)
        local.get 6
        f32.const 0x1.efdd7ep-1 (;=0.968487;)
        f32.mul
        local.get 18
        f32.const 0x1.4807d6p-5 (;=0.0400428;)
        f32.mul
        local.get 7
        f32.const 0x1.1777ecp-7 (;=0.0085287;)
        f32.mul
        f32.sub
        f32.add
        local.tee 3
        f32.const 0x0p+0 (;=0;)
        f32.mul
        f32.const 0x0p+0 (;=0;)
        f32.ne
        br_if 0 (;@2;)
        local.get 0
        f32.const 0x1.efdd7ep-1 (;=0.968487;)
        f32.mul
        local.get 4
        f32.const 0x1.4807d6p-5 (;=0.0400428;)
        f32.mul
        local.get 2
        f32.const 0x1.1777ecp-7 (;=0.0085287;)
        f32.mul
        f32.sub
        f32.add
        local.tee 0
        f32.const 0x0p+0 (;=0;)
        f32.mul
        f32.const 0x0p+0 (;=0;)
        f32.ne
        br_if 0 (;@2;)
        local.get 10
        local.get 0
        f32.store offset=32
        local.get 10
        local.get 3
        f32.store offset=28
        local.get 10
        local.get 1
        f32.store offset=24
        local.get 10
        local.get 24
        f32.store offset=20
        local.get 10
        local.get 23
        f32.store offset=16
        local.get 10
        local.get 22
        f32.store offset=12
        local.get 10
        local.get 21
        f32.store offset=8
        local.get 10
        local.get 20
        f32.store offset=4
        local.get 10
        local.get 19
        f32.store
        i32.const 1
        local.set 11
      end
      local.get 11
      i32.eqz
      br_if 0 (;@1;)
      local.get 9
      i32.const 8
      i32.add
      local.tee 11
      local.get 10
      local.get 16
      call $fn_2490
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 11
          local.tee 10
          f32.load
          f32.const 0x0p+0 (;=0;)
          f32.mul
          f32.const 0x0p+0 (;=0;)
          f32.ne
          br_if 0 (;@3;)
          local.get 10
          f32.load offset=4
          f32.const 0x0p+0 (;=0;)
          f32.mul
          f32.const 0x0p+0 (;=0;)
          f32.ne
          br_if 0 (;@3;)
          local.get 10
          f32.load offset=8
          f32.const 0x0p+0 (;=0;)
          f32.mul
          f32.const 0x0p+0 (;=0;)
          f32.ne
          br_if 0 (;@3;)
          local.get 10
          f32.load offset=12
          f32.const 0x0p+0 (;=0;)
          f32.mul
          f32.const 0x0p+0 (;=0;)
          f32.ne
          br_if 0 (;@3;)
          local.get 10
          f32.load offset=16
          f32.const 0x0p+0 (;=0;)
          f32.mul
          f32.const 0x0p+0 (;=0;)
          f32.ne
          br_if 0 (;@3;)
          local.get 10
          f32.load offset=20
          f32.const 0x0p+0 (;=0;)
          f32.mul
          f32.const 0x0p+0 (;=0;)
          f32.ne
          br_if 0 (;@3;)
          local.get 10
          f32.load offset=24
          f32.const 0x0p+0 (;=0;)
          f32.mul
          f32.const 0x0p+0 (;=0;)
          f32.ne
          br_if 0 (;@3;)
          local.get 10
          f32.load offset=28
          f32.const 0x0p+0 (;=0;)
          f32.mul
          f32.const 0x0p+0 (;=0;)
          f32.ne
          br_if 0 (;@3;)
          i32.const 1
          local.get 10
          f32.load offset=32
          f32.const 0x0p+0 (;=0;)
          f32.mul
          f32.const 0x0p+0 (;=0;)
          f32.eq
          br_if 1 (;@2;)
          drop
        end
        i32.const 0
      end
      local.tee 17
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      local.get 9
      v128.load offset=8 align=4
      v128.store align=4
      local.get 8
      local.get 9
      i32.load offset=40
      i32.store offset=32
      local.get 8
      local.get 9
      v128.load offset=24 align=4
      v128.store offset=16 align=4
    end
    local.get 9
    i32.const 192
    i32.add
    global.set 0
    local.get 17)
  ;; Function 643
  ;; Public source: SkPaint::SkPaint(SkPaint&&) | src/core/SkPaint.cpp | match: exact
  ;; Direct callers in the API: pencil_paragraph_builder_push_paint_style, pencil_text_style_set_background_color4f, pencil_text_style_set_foreground_color4f
  (func $fn_643 (type 3) (param i32 i32) (result i32)
    (local i32 v128)
    local.get 1
    v128.load align=4
    local.set 3
    local.get 1
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 0
    local.get 3
    v128.store align=4
    local.get 1
    i32.load offset=16
    local.set 2
    local.get 1
    i32.const 0
    i32.store offset=16
    local.get 0
    local.get 2
    i32.store offset=16
    local.get 1
    i32.load offset=20
    local.set 2
    local.get 1
    i32.const 0
    i32.store offset=20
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
  ;; Function 644
  (func $fn_644 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 f32 f32 f32 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    call $fn_269
    local.tee 5
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 1
      i32.load8_u offset=97
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 1
        i32.store8 offset=97
        local.get 1
        local.get 1
        i32.load offset=4
        i32.store
      end
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=97
        local.tee 4
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 2
          i32.const 0
          i32.lt_s
          br_if 0 (;@3;)
          local.get 2
          local.get 5
          i32.eq
          br_if 0 (;@3;)
          local.get 4
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.const 1
            i32.store8 offset=97
            local.get 1
            local.get 1
            i32.load offset=4
            i32.store
          end
          local.get 1
          i32.load8_u offset=97
          i32.const 1
          i32.and
          br_if 1 (;@2;)
        end
        i32.const 1
        local.set 2
        local.get 5
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 0
          i32.const 28
          i32.add
          local.set 6
          loop  ;; label = @4
            local.get 3
            local.get 1
            call $fn_541
            if (result i32)  ;; label = @5
              local.get 1
              i32.const 4
              call $fn_459
            else
              i32.const 0
            end
            i32.store
            local.get 6
            local.get 3
            call $fn_311
            drop
            block  ;; label = @5
              local.get 3
              i32.load
              local.tee 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 4
              local.get 4
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 1
            i32.load8_u offset=97
            br_if 2 (;@2;)
            local.get 7
            i32.const 1
            i32.add
            local.tee 7
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 1
        i32.load offset=24
        i32.const 1
        i32.sub
        i32.const 101
        i32.gt_u
        br_if 1 (;@1;)
        local.get 3
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=8
        local.get 1
        local.get 3
        call $fn_518
        local.get 1
        i32.load8_u offset=97
        br_if 0 (;@2;)
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            f32.load
            local.tee 8
            local.get 3
            f32.load offset=8
            local.tee 9
            f32.le
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            f32.load offset=4
            local.tee 10
            local.get 3
            f32.load offset=12
            local.tee 11
            f32.le
            i32.eqz
            br_if 0 (;@4;)
            local.get 9
            local.get 8
            f32.sub
            local.tee 8
            local.get 8
            f32.sub
            local.get 11
            local.get 10
            f32.sub
            f32.mul
            local.tee 8
            local.get 8
            f32.eq
            br_if 1 (;@3;)
          end
          local.get 1
          i32.load8_u offset=97
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.const 1
            i32.store8 offset=97
            local.get 1
            local.get 1
            i32.load offset=4
            i32.store
          end
          local.get 1
          i32.load8_u offset=97
          i32.const 1
          i32.and
          br_if 1 (;@2;)
        end
        local.get 1
        call $fn_269
        local.set 2
        local.get 1
        i32.load8_u offset=97
        br_if 0 (;@2;)
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              br_table 2 (;@3;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 1 (;@4;) 0 (;@5;)
            end
            local.get 1
            i32.load8_u offset=97
            i32.eqz
            if  ;; label = @5
              local.get 1
              i32.const 1
              i32.store8 offset=97
              local.get 1
              local.get 1
              i32.load offset=4
              i32.store
            end
            local.get 1
            i32.load8_u offset=97
            i32.const 1
            i32.and
            br_if 2 (;@2;)
            local.get 2
            i32.const 15
            i32.ne
            br_if 1 (;@3;)
          end
          local.get 0
          local.get 3
          v128.load align=8
          v128.store align=4
          local.get 0
          i32.load8_u offset=16
          br_if 0 (;@3;)
          local.get 0
          i32.const 1
          i32.store8 offset=16
        end
        local.get 1
        i32.load8_u offset=97
        i32.const 1
        i32.xor
        local.set 2
        br 1 (;@1;)
      end
      i32.const 0
      local.set 2
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 2
    i32.const 1
    i32.and)
  ;; Function 645
  ;; Public source: skia_private::TArray<int, true>::push_back(int const&) | src/sksl/codegen/SkSLRasterPipelineCodeGenerator.cpp | match: exact
  (func $fn_645 (type 2) (param i32 i32)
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
        i32.const 2
        i32.shl
        i32.add
        local.get 1
        i32.load
        i32.store
        br 1 (;@1;)
      end
      local.get 3
      i32.const 1073741823
      i32.ge_u
      if  ;; label = @2
        call $fn_230
        local.get 0
        i32.load offset=4
        local.set 3
      end
      local.get 2
      i64.const 1073741823
      i64.store offset=24
      local.get 2
      i32.const 4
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
      i32.const 2
      i32.shl
      i32.add
      local.get 1
      i32.load
      i32.store
      local.get 2
      i64.load offset=8
      local.set 4
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        i32.const 2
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
      i64.const 33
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
  ;; Function 646
  ;; Public source: SkSL::SymbolTable::~SymbolTable() | src/sksl/SkSLCompiler.cpp (shared by several files) | match: exact
  (func $fn_646 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.load offset=32
    local.set 4
    local.get 0
    i32.const 0
    i32.store offset=32
    local.get 4
    if  ;; label = @1
      block  ;; label = @2
        local.get 4
        i32.const 4
        i32.sub
        local.tee 6
        i32.load
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 2
        i32.const 20
        i32.mul
        local.tee 2
        i32.add
        local.set 1
        local.get 2
        i32.const 20
        i32.sub
        local.tee 3
        i32.const 20
        i32.div_u
        local.set 2
        local.get 3
        i32.const 60
        i32.ge_u
        if  ;; label = @3
          local.get 1
          i32.const 80
          i32.sub
          local.set 7
          local.get 1
          i32.const 60
          i32.sub
          local.set 8
          local.get 1
          i32.const 40
          i32.sub
          local.set 9
          local.get 1
          i32.const 20
          i32.sub
          local.set 10
          local.get 1
          local.get 2
          i32.const 1
          i32.add
          local.tee 11
          i32.const 536870908
          i32.and
          local.tee 5
          i32.const -20
          i32.mul
          i32.add
          local.set 1
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 7
            local.get 3
            i32.const -20
            i32.mul
            local.tee 2
            i32.add
            local.tee 12
            local.get 2
            local.get 8
            i32.add
            local.tee 13
            local.get 2
            local.get 9
            i32.add
            local.tee 14
            local.get 2
            local.get 10
            i32.add
            local.tee 2
            v128.load32_zero
            v128.load32_lane 1
            v128.load32_lane 2
            v128.load32_lane 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            i32x4.ne
            local.tee 15
            i32x4.extract_lane 0
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 2
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 1
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 14
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 2
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 13
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 3
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 12
              i32.const 0
              i32.store
            end
            local.get 3
            i32.const 4
            i32.add
            local.tee 3
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 5
          local.get 11
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 1
          i32.const 20
          i32.sub
          local.tee 1
          i32.load
          if  ;; label = @4
            local.get 1
            i32.const 0
            i32.store
          end
          local.get 1
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 6
      call $free
    end
    local.get 0
    i32.load offset=20
    local.tee 1
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        i32.load
        local.get 1
        i32.load8_s offset=15
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 1
          i32.load offset=12
          drop
          local.get 1
          i32.load offset=4
          call $free
        end
        local.get 1
        call $free
        local.tee 1
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.const 0
    i32.store offset=20
    local.get 0
    i32.load offset=4
    local.tee 2
    if  ;; label = @1
      local.get 2
      local.tee 3
      local.get 0
      i32.load offset=8
      local.tee 1
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          local.get 1
          i32.const 4
          i32.sub
          local.tee 1
          i32.load
          local.set 3
          local.get 1
          i32.const 0
          i32.store
          local.get 3
          if  ;; label = @4
            local.get 3
            local.get 3
            i32.load
            i32.load offset=4
            call_indirect (type 0)
          end
          local.get 1
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 0
        i32.load offset=4
        local.set 3
      end
      local.get 0
      local.get 2
      i32.store offset=8
      local.get 0
      i32.load offset=12
      drop
      local.get 3
      call $free
    end
    local.get 0)
  ;; Function 647
  ;; Public source: std::__2::unique_ptr<SkSL::Module const, std::__2::default_delete<SkSL::Module const>>::reset[abi:nn190106](SkSL::Module const*) | src/sksl/SkSLModuleLoader.cpp | match: exact
  (func $fn_647 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 0
    i32.load
    local.set 2
    local.get 0
    local.get 1
    i32.store
    local.get 2
    if  ;; label = @1
      local.get 2
      i32.load offset=8
      local.tee 3
      if  ;; label = @2
        local.get 3
        local.tee 1
        local.get 2
        i32.load offset=12
        local.tee 0
        i32.ne
        if  ;; label = @3
          loop  ;; label = @4
            local.get 0
            i32.const 4
            i32.sub
            local.tee 0
            i32.load
            local.set 1
            local.get 0
            i32.const 0
            i32.store
            local.get 1
            if  ;; label = @5
              local.get 1
              local.get 1
              i32.load
              i32.load offset=4
              call_indirect (type 0)
            end
            local.get 0
            local.get 3
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 2
          i32.load offset=8
          local.set 1
        end
        local.get 2
        local.get 3
        i32.store offset=12
        local.get 2
        i32.load offset=16
        drop
        local.get 1
        call $free
      end
      local.get 2
      i32.load offset=4
      local.set 0
      local.get 2
      i32.const 0
      i32.store offset=4
      local.get 0
      if  ;; label = @2
        local.get 0
        call $fn_646
        call $free
      end
      local.get 2
      call $free
    end)
  ;; Function 648
  ;; Public source: SkSL::Type::MakeVectorType(std::__2::basic_string_view<char, std::__2::char_traits<char>>, char const*, SkSL::Type const&, int) | src/sksl/ir/SkSLType.cpp | match: exact
  (func $fn_648 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32)
    i32.const 40
    call $fn_245
    local.tee 4
    local.get 0
    i64.load align=4
    i64.store offset=12 align=4
    local.get 4
    i64.const 42966450175
    i64.store offset=4 align=4
    local.get 4
    i32.const 11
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
    local.get 1
    call $fn_443
    drop
    local.get 4
    local.get 3
    i32.store8 offset=36
    local.get 4
    local.get 2
    i32.store offset=32
    local.get 4
    i32.const 933608
    i32.store
    local.get 4)
  ;; Function 649
  ;; Public source: Cr_z__tr_flush_bits | third_party/externals/zlib/trees.c | match: exact
  (func $fn_649 (type 0) (param i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      block (result i32)  ;; label = @2
        local.get 0
        i32.load offset=5904
        local.tee 1
        i32.const 16
        i32.eq
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load offset=20
          local.tee 1
          i32.const 1
          i32.add
          i32.store offset=20
          local.get 1
          local.get 0
          i32.load offset=8
          i32.add
          local.get 0
          i32.load8_u offset=5900
          i32.store8
          local.get 0
          local.get 0
          i32.load offset=20
          local.tee 1
          i32.const 1
          i32.add
          i32.store offset=20
          local.get 1
          local.get 0
          i32.load offset=8
          i32.add
          local.get 0
          i32.load8_u offset=5901
          i32.store8
          local.get 0
          i32.const 0
          i32.store16 offset=5900
          i32.const 0
          br 1 (;@2;)
        end
        local.get 1
        i32.const 8
        i32.lt_s
        br_if 1 (;@1;)
        local.get 0
        local.get 0
        i32.load offset=20
        local.tee 1
        i32.const 1
        i32.add
        i32.store offset=20
        local.get 1
        local.get 0
        i32.load offset=8
        i32.add
        local.get 0
        i32.load8_u offset=5900
        i32.store8
        local.get 0
        local.get 0
        i32.load8_u offset=5901
        i32.store16 offset=5900
        local.get 0
        i32.load offset=5904
        i32.const 8
        i32.sub
      end
      i32.store offset=5904
    end)
  ;; Function 650
  ;; Public source: FT_Stream_GetULong | third_party/externals/freetype/src/base/ftbase.c | match: likely
  (func $fn_650 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    local.get 0
    i32.load offset=36
    local.get 0
    i32.load offset=32
    local.tee 0
    i32.const 3
    i32.add
    i32.gt_u
    if (result i32)  ;; label = @1
      local.get 0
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
      local.set 1
      local.get 0
      i32.const 4
      i32.add
    else
      local.get 0
    end
    i32.store offset=32
    local.get 1)
  ;; Function 651
  ;; Public source: SkPath::Iter::Iter(SkPath const&, bool) | src/core/SkPath.cpp | match: exact
  ;; Direct callers in the API: pencil_path_get_segments, pencil_path_to_svg
  (func $fn_651 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    local.get 1
    i32.load
    local.tee 1
    i32.load offset=36
    i32.store
    local.get 1
    i32.load offset=56
    local.set 3
    local.get 0
    local.get 1
    i32.load offset=52
    local.tee 4
    i32.store offset=4
    local.get 0
    local.get 3
    local.get 4
    i32.add
    i32.store offset=8
    local.get 1
    i32.load offset=44
    local.set 1
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 0
    i32.const 0
    i32.store8 offset=65
    local.get 0
    local.get 2
    i32.store8 offset=64
    local.get 0
    local.get 1
    i32.const 4
    i32.sub
    i32.const 0
    local.get 1
    select
    i32.store offset=12
    local.get 0)
  ;; Function 652
  ;; Direct callers in the API: pencil_path_make_transformed
  (func $fn_652 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load
      call $fn_729
      i32.eq
      if  ;; label = @2
        local.get 1
        i32.load
        local.tee 2
        if  ;; label = @3
          local.get 2
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 0
        local.get 2
        i32.store
        local.get 0
        local.get 1
        i32.load16_u offset=4
        i32.store16 offset=4
        br 1 (;@1;)
      end
      local.get 3
      i32.const 12
      i32.add
      local.get 1
      i32.load
      local.get 2
      call $fn_3583
      local.get 3
      i32.load offset=12
      local.tee 2
      if  ;; label = @2
        local.get 1
        i32.load16_u offset=4
        local.set 1
        local.get 2
        i32.const 1
        i32.atomic.rmw.add
        drop
        local.get 0
        local.get 1
        i32.store16 offset=4
        local.get 0
        local.get 2
        i32.store
        local.get 2
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
        local.get 2
        call $fn_566
        call $free
        br 1 (;@1;)
      end
      call $fn_729
      local.tee 2
      if  ;; label = @2
        local.get 2
        i32.const 1
        i32.atomic.rmw.add
        drop
      end
      local.get 1
      i32.load8_u offset=4
      local.set 1
      local.get 0
      i32.const 0
      i32.store8 offset=5
      local.get 0
      local.get 1
      i32.store8 offset=4
      local.get 0
      local.get 2
      i32.store
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 653
  ;; Direct callers in the API: pencil_path_make_rect
  (func $fn_653 (type 6) (param i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 12
    i32.add
    local.get 1
    local.get 2
    local.get 3
    i32.const 3
    i32.and
    call $fn_5819
    block  ;; label = @1
      local.get 4
      i32.load offset=12
      br_if 0 (;@1;)
      call $fn_729
      local.tee 2
      if  ;; label = @2
        local.get 2
        i32.const 1
        i32.atomic.rmw.add
        drop
      end
      local.get 4
      i32.load offset=12
      local.set 1
      local.get 4
      local.get 2
      i32.store offset=12
      local.get 1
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
    local.get 4
    i32.load offset=12
    local.set 1
    local.get 0
    i32.const 0
    i32.store8 offset=5
    local.get 0
    i32.const 0
    i32.store8 offset=4
    local.get 0
    local.get 1
    i32.store
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 654
  ;; Public source: SkAAClipBlitter::~SkAAClipBlitter() | src/core/SkAAClip.cpp | match: exact
  ;; Initial table slot: 1124
  (func $fn_654 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=1072
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=1072
    local.get 0
    i32.const 914296
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load offset=40
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=40
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free_if_nonzero_208
    end
    local.get 0
    call $fn_410)
  ;; Function 655
  ;; Public source: skgpu::UniqueKey::operator=(skgpu::UniqueKey const&) | src/gpu/ganesh/GrResourceAllocator.cpp (shared by several files) | match: likely
  (func $fn_655 (type 2) (param i32 i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      i32.load
      i32.load offset=4
      local.tee 2
      i32.const 65535
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load
        local.tee 3
        local.get 0
        i32.const 4
        i32.add
        local.tee 2
        i32.ne
        if  ;; label = @3
          local.get 3
          call $free_if_nonzero_208
        end
        local.get 0
        i64.const 0
        i64.store offset=4 align=4
        local.get 0
        local.get 2
        i32.store
        br 1 (;@1;)
      end
      local.get 0
      i32.load
      local.tee 4
      local.get 0
      i32.const 4
      i32.add
      local.tee 3
      i32.ne
      if  ;; label = @2
        local.get 4
        call $free_if_nonzero_208
      end
      local.get 2
      i32.const 14
      i32.shr_u
      i32.const 262140
      i32.and
      local.tee 4
      i32.const 8
      i32.add
      local.set 2
      local.get 4
      i32.const 25
      i32.ge_u
      if  ;; label = @2
        local.get 2
        i32.const 2
        i32.shr_u
        i32.const 4
        call $fn_277
        local.set 3
      end
      local.get 0
      local.get 3
      i32.store
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.get 1
      i32.load
      local.get 2
      memory.copy
    end
    local.get 1
    i32.load offset=36
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 0
    i32.load offset=36
    local.set 3
    local.get 0
    local.get 2
    i32.store offset=36
    block  ;; label = @1
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=4
      local.tee 2
      if  ;; label = @2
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
    local.get 0
    local.get 1
    i32.load offset=40
    i32.store offset=40)
  ;; Function 656
  ;; Public source: GrGpuResource::~GrGpuResource() | src/gpu/ganesh/GrGpuResource.cpp | match: close
  ;; Initial table slot: 8662
  (func $fn_656 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 1849332
    i32.store
    local.get 0
    i32.load8_s offset=139
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 0
      i32.load offset=136
      drop
      local.get 0
      i32.load offset=128
      call $free
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=104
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
    i32.load offset=68
    local.tee 1
    local.get 0
    i32.const 72
    i32.add
    i32.ne
    if  ;; label = @1
      local.get 1
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load offset=32
    local.tee 1
    local.get 0
    i32.const 36
    i32.add
    i32.ne
    if  ;; label = @1
      local.get 1
      call $free_if_nonzero_208
    end
    local.get 0)
  ;; Function 657
  ;; Public source: GrImageInfo::GrImageInfo(SkImageInfo const&) | src/gpu/ganesh/GrImageInfo.cpp | match: exact
  (func $fn_657 (type 3) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    call $fn_939
    local.tee 0
    local.get 1
    i64.load offset=12 align=4
    i64.store offset=16 align=4
    local.get 0)
  ;; Function 658
  (func $fn_658 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.load offset=12
        local.tee 5
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 0
          i32.const 23
          i32.gt_u
          br_if 0 (;@3;)
          i32.const 1
          local.get 0
          i32.shl
          local.tee 3
          i32.const 10223626
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 3
            i32.const 18432
            i32.and
            i32.eqz
            br_if 1 (;@3;)
            br 3 (;@1;)
          end
          local.get 2
          i32.load8_u offset=4
          br_if 1 (;@2;)
        end
        local.get 6
        i32.const 0
        i32.store offset=24
        local.get 6
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=8 align=4
        local.get 6
        local.get 0
        i32.store offset=28
        local.get 1
        i32.load offset=20
        if  ;; label = @3
          local.get 1
          i32.const 24
          i32.add
          local.set 13
          i32.const 810032
          i64.load
          local.set 14
          i32.const 0
          local.set 5
          loop  ;; label = @4
            local.get 12
            local.tee 7
            i32.const 1
            i32.add
            local.set 12
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block (result i32)  ;; label = @10
                        local.get 13
                        local.get 5
                        i32.const 5
                        i32.shl
                        i32.add
                        local.tee 9
                        i32.load offset=20
                        if  ;; label = @11
                          local.get 4
                          local.get 7
                          i32.gt_s
                          br_if 5 (;@6;)
                          local.get 4
                          i32.const 0
                          i32.ge_s
                          if  ;; label = @12
                            local.get 12
                            local.get 4
                            local.tee 3
                            i32.le_u
                            br_if 6 (;@6;)
                            loop  ;; label = @13
                              local.get 12
                              local.get 3
                              local.get 3
                              i32.const 1
                              i32.shr_u
                              i32.add
                              i32.const 8
                              i32.add
                              local.tee 3
                              i32.gt_u
                              br_if 0 (;@13;)
                            end
                            local.get 3
                            i32.const 536870911
                            i32.le_u
                            if  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  local.get 4
                                  if (result i32)  ;; label = @16
                                    local.get 8
                                  else
                                    local.get 8
                                    br_if 1 (;@15;)
                                    i32.const 0
                                  end
                                  local.get 3
                                  i32.const 3
                                  i32.shl
                                  call $fn_229
                                  local.tee 10
                                  i32.eqz
                                  br_if 1 (;@14;)
                                  br 8 (;@7;)
                                end
                                local.get 3
                                i32.const 3
                                i32.shl
                                call $malloc
                                local.tee 10
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 7
                                i32.const 3
                                i32.shl
                                local.tee 4
                                i32.eqz
                                br_if 7 (;@7;)
                                local.get 4
                                i32.eqz
                                br_if 7 (;@7;)
                                local.get 10
                                local.get 8
                                local.get 4
                                memory.copy
                                br 7 (;@7;)
                              end
                              local.get 3
                              local.get 4
                              i32.le_u
                              br_if 7 (;@6;)
                            end
                            local.get 4
                            i32.const -1
                            i32.xor
                            local.set 4
                          end
                          i32.const 1858944
                          local.get 14
                          i64.store
                          local.get 9
                          i32.load offset=8
                          br 1 (;@10;)
                        end
                        local.get 4
                        local.get 7
                        i32.gt_s
                        br_if 2 (;@8;)
                        local.get 4
                        i32.const 0
                        i32.ge_s
                        if  ;; label = @11
                          local.get 12
                          local.get 4
                          local.tee 3
                          i32.le_u
                          br_if 3 (;@8;)
                          loop  ;; label = @12
                            local.get 12
                            local.get 3
                            local.get 3
                            i32.const 1
                            i32.shr_u
                            i32.add
                            i32.const 8
                            i32.add
                            local.tee 3
                            i32.gt_u
                            br_if 0 (;@12;)
                          end
                          local.get 3
                          i32.const 536870911
                          i32.le_u
                          if  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 4
                                if (result i32)  ;; label = @15
                                  local.get 8
                                else
                                  local.get 8
                                  br_if 1 (;@14;)
                                  i32.const 0
                                end
                                local.get 3
                                i32.const 3
                                i32.shl
                                call $fn_229
                                local.tee 10
                                i32.eqz
                                br_if 1 (;@13;)
                                br 5 (;@9;)
                              end
                              local.get 3
                              i32.const 3
                              i32.shl
                              call $malloc
                              local.tee 10
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 7
                              i32.const 3
                              i32.shl
                              local.tee 4
                              i32.eqz
                              br_if 4 (;@9;)
                              local.get 4
                              i32.eqz
                              br_if 4 (;@9;)
                              local.get 10
                              local.get 8
                              local.get 4
                              memory.copy
                              br 4 (;@9;)
                            end
                            local.get 3
                            local.get 4
                            i32.le_u
                            br_if 4 (;@8;)
                          end
                          local.get 4
                          i32.const -1
                          i32.xor
                          local.set 4
                        end
                        i32.const 1858944
                        local.get 14
                        i64.store
                        i32.const 1
                      end
                      local.set 3
                      local.get 7
                      local.set 12
                      br 4 (;@5;)
                    end
                    local.get 10
                    local.set 8
                    local.get 3
                    local.set 4
                  end
                  local.get 8
                  local.get 7
                  i32.const 3
                  i32.shl
                  i32.add
                  local.get 9
                  i64.load
                  i64.store
                  i32.const 1
                  local.set 3
                  br 2 (;@5;)
                end
                local.get 10
                local.set 8
                local.get 3
                local.set 4
              end
              local.get 8
              local.get 7
              i32.const 3
              i32.shl
              i32.add
              local.get 9
              i64.load
              i64.store
              local.get 9
              i32.load offset=8
              local.set 3
            end
            local.get 3
            local.get 5
            i32.add
            local.tee 5
            local.get 1
            i32.load offset=20
            i32.lt_u
            br_if 0 (;@4;)
          end
          local.get 6
          local.get 8
          i32.store offset=12
          local.get 6
          local.get 12
          i32.store offset=8
          local.get 2
          i32.load offset=12
          local.set 5
        end
        local.get 6
        local.get 4
        i32.store offset=4
        local.get 5
        local.get 6
        i32.const 4
        i32.add
        call $fn_2884
        local.get 6
        i32.load offset=16
        i32.const 1
        i32.sub
        i32.const -3
        i32.le_u
        if  ;; label = @3
          local.get 6
          i32.const 0
          i32.store offset=20
          local.get 6
          i32.load offset=24
          call $free
        end
        local.get 6
        i32.const 0
        i32.store offset=24
        local.get 6
        i64.const 0
        i64.store offset=16 align=4
        local.get 6
        i32.load offset=4
        i32.const 1
        i32.sub
        i32.const -3
        i32.gt_u
        br_if 0 (;@2;)
        local.get 6
        i32.const 0
        i32.store offset=8
        local.get 6
        i32.load offset=12
        call $free
      end
      block  ;; label = @2
        local.get 0
        i32.const 23
        i32.gt_u
        br_if 0 (;@2;)
        i32.const 1
        local.get 0
        i32.shl
        local.tee 4
        i32.const 10223626
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 4
          i32.const 18432
          i32.and
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 2
        i32.load8_u offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        i32.const 0
        i32.store offset=20
        br 1 (;@1;)
      end
      i32.const 0
      local.set 10
      global.get 0
      i32.const 16
      i32.sub
      local.tee 13
      global.set 0
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load offset=20
          local.tee 3
          if  ;; label = @4
            local.get 1
            i32.const 24
            i32.add
            local.set 12
            loop  ;; label = @5
              block (result i32)  ;; label = @6
                local.get 12
                local.get 10
                i32.const 5
                i32.shl
                i32.add
                local.tee 4
                i32.load offset=20
                if  ;; label = @7
                  local.get 4
                  i32.load offset=8
                  i32.const 1
                  i32.sub
                  local.get 3
                  i32.ge_u
                  br_if 4 (;@3;)
                  i32.const 0
                  local.set 5
                  global.get 0
                  i32.const 16
                  i32.sub
                  local.tee 9
                  global.set 0
                  local.get 9
                  local.get 2
                  i32.load
                  i32.store offset=8
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 4
                        i32.load offset=8
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 1
                        i32.const 24
                        i32.add
                        local.set 7
                        block  ;; label = @11
                          loop  ;; label = @12
                            block  ;; label = @13
                              local.get 5
                              local.get 10
                              i32.add
                              local.tee 3
                              local.get 1
                              i32.load offset=20
                              i32.ge_u
                              if  ;; label = @14
                                local.get 1
                                i32.const 1
                                i32.store8 offset=16
                                i32.const 1858944
                                local.tee 11
                                i32.const 810032
                                v128.load
                                v128.store
                                i32.const 1858960
                                i32.const 810048
                                v128.load
                                v128.store
                                br 1 (;@13;)
                              end
                              local.get 7
                              local.get 3
                              i32.const 5
                              i32.shl
                              i32.add
                              local.set 11
                            end
                            block  ;; label = @13
                              local.get 11
                              i32.load offset=20
                              local.tee 3
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 4
                              i32.load offset=8
                              local.get 11
                              i32.load offset=8
                              i32.ne
                              br_if 0 (;@13;)
                              local.get 11
                              i32.load offset=12
                              local.get 5
                              i32.ne
                              br_if 0 (;@13;)
                              local.get 3
                              local.get 1
                              i32.load offset=16732
                              i32.ne
                              br_if 0 (;@13;)
                              local.get 9
                              i32.const 8
                              i32.add
                              local.get 11
                              call $fn_384
                              local.get 5
                              i32.const 1
                              i32.add
                              local.tee 5
                              local.get 4
                              i32.load offset=8
                              local.tee 3
                              i32.ge_u
                              br_if 2 (;@11;)
                              br 1 (;@12;)
                            end
                          end
                          local.get 1
                          local.get 1
                          i32.load offset=4
                          i32.const 1
                          i32.add
                          i32.store offset=8
                          br 3 (;@8;)
                        end
                        local.get 3
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 1
                        i32.const 24
                        i32.add
                        local.set 7
                        i32.const 0
                        local.set 8
                        loop  ;; label = @11
                          block  ;; label = @12
                            local.get 8
                            local.get 10
                            i32.add
                            local.tee 3
                            local.get 1
                            i32.load offset=20
                            i32.ge_u
                            if  ;; label = @13
                              local.get 1
                              i32.const 1
                              i32.store8 offset=16
                              i32.const 1858944
                              local.tee 5
                              i32.const 810032
                              v128.load
                              v128.store
                              i32.const 1858960
                              i32.const 810048
                              v128.load
                              v128.store
                              br 1 (;@12;)
                            end
                            local.get 7
                            local.get 3
                            i32.const 5
                            i32.shl
                            i32.add
                            local.set 5
                          end
                          local.get 5
                          i32.load offset=20
                          local.tee 3
                          if  ;; label = @12
                            i32.const 0
                            local.set 11
                            loop  ;; label = @13
                              local.get 9
                              i32.const 8
                              i32.add
                              i32.const 810032
                              local.get 5
                              i32.load offset=24
                              local.get 11
                              i32.const 3
                              i32.shl
                              i32.add
                              local.get 3
                              local.get 11
                              i32.le_u
                              select
                              call $fn_384
                              local.get 11
                              i32.const 1
                              i32.add
                              local.tee 11
                              local.get 5
                              i32.load offset=20
                              local.tee 3
                              i32.lt_u
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 8
                          i32.const 1
                          i32.add
                          local.tee 8
                          local.get 4
                          i32.load offset=8
                          local.tee 11
                          i32.lt_u
                          br_if 0 (;@11;)
                        end
                        br 1 (;@9;)
                      end
                      i32.const 0
                      local.set 11
                    end
                    local.get 9
                    i32.const 8
                    i32.add
                    local.get 11
                    call $fn_942
                    local.get 9
                    i32.const 16
                    i32.store8 offset=15
                    local.get 9
                    i32.load offset=8
                    local.tee 7
                    i32.load offset=4
                    local.tee 3
                    local.get 7
                    i32.load
                    i32.lt_s
                    if  ;; label = @9
                      local.get 7
                      local.get 3
                      i32.const 1
                      i32.add
                      i32.store offset=4
                      local.get 7
                      i32.load offset=8
                      local.get 3
                      i32.add
                      i32.const 16
                      i32.store8
                      br 1 (;@8;)
                    end
                    local.get 7
                    local.get 9
                    i32.const 15
                    i32.add
                    call $fn_344
                  end
                  local.get 9
                  i32.const 16
                  i32.add
                  global.set 0
                  local.get 4
                  i32.load offset=8
                  br 1 (;@6;)
                end
                local.get 13
                local.get 2
                i32.load
                i32.store offset=8
                local.get 13
                i32.const 8
                i32.add
                local.get 4
                call $fn_384
                i32.const 1
              end
              local.get 10
              i32.add
              local.tee 10
              local.get 1
              i32.load offset=20
              local.tee 3
              i32.lt_u
              br_if 0 (;@5;)
            end
          end
          local.get 1
          i32.const 0
          i32.store offset=20
          br 1 (;@2;)
        end
        local.get 1
        local.get 1
        i32.load offset=4
        i32.const 1
        i32.add
        i32.store offset=8
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.const 11
          i32.sub
          br_table 1 (;@2;) 0 (;@3;) 0 (;@3;) 1 (;@2;) 0 (;@3;)
        end
        local.get 13
        local.get 2
        i32.load
        i32.store offset=12
        local.get 13
        i32.const 12
        i32.add
        local.get 0
        call $fn_1632
      end
      local.get 13
      i32.const 16
      i32.add
      global.set 0
    end
    local.get 6
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 659
  ;; Public source: SkDCubic::ptAtT(double) const | src/pathops/SkPathOpsCubic.cpp | match: likely
  (func $fn_659 (type 29) (param i32 i32 f64)
    (local f64 f64 f64 f64)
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
      v128.load offset=48 align=8
      v128.store align=8
      return
    end
    local.get 0
    f64.const 0x1p+0 (;=1;)
    local.get 2
    f64.sub
    local.tee 3
    local.get 3
    local.get 3
    f64.mul
    local.tee 4
    f64.mul
    local.tee 5
    local.get 1
    f64.load
    f64.mul
    local.get 2
    local.get 4
    f64.const 0x1.8p+1 (;=3;)
    f64.mul
    f64.mul
    local.tee 4
    local.get 1
    f64.load offset=16
    f64.mul
    f64.add
    local.get 2
    local.get 2
    f64.mul
    local.tee 6
    local.get 3
    f64.const 0x1.8p+1 (;=3;)
    f64.mul
    f64.mul
    local.tee 3
    local.get 1
    f64.load offset=32
    f64.mul
    f64.add
    local.get 2
    local.get 6
    f64.mul
    local.tee 2
    local.get 1
    f64.load offset=48
    f64.mul
    f64.add
    f64.store
    local.get 0
    local.get 5
    local.get 1
    f64.load offset=8
    f64.mul
    local.get 4
    local.get 1
    f64.load offset=24
    f64.mul
    f64.add
    local.get 3
    local.get 1
    f64.load offset=40
    f64.mul
    f64.add
    local.get 2
    local.get 1
    f64.load offset=56
    f64.mul
    f64.add
    f64.store offset=8)
  ;; Function 660
  ;; Public source: SkEncodedInfo::SkEncodedInfo(SkEncodedInfo&&) | src/codec/SkEncodedInfo.cpp | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_660 (type 3) (param i32 i32) (result i32)
    (local i32 i64 v128 v128 v128 f32)
    local.get 0
    local.get 1
    v128.load align=4
    v128.store align=4
    local.get 0
    local.get 1
    i32.load16_u offset=16
    i32.store16 offset=16
    local.get 1
    i32.load offset=20
    local.set 2
    local.get 1
    i32.const 0
    i32.store offset=20
    local.get 0
    local.get 2
    i32.store offset=20
    local.get 1
    i64.load offset=69 align=1
    local.set 3
    local.get 1
    v128.load offset=56 align=4
    local.set 4
    local.get 1
    v128.load offset=40 align=4
    local.set 5
    local.get 1
    v128.load offset=24 align=4
    local.set 6
    local.get 0
    i32.const 0
    i32.store8 offset=136
    local.get 0
    i32.const 0
    i32.store8 offset=80
    local.get 0
    local.get 6
    v128.store offset=24 align=4
    local.get 0
    local.get 5
    v128.store offset=40 align=4
    local.get 0
    local.get 4
    v128.store offset=56 align=4
    local.get 0
    local.get 3
    i64.store offset=69 align=1
    local.get 1
    i32.load8_u offset=136
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      f32.load offset=80
      local.set 7
      local.get 0
      i32.const 0
      i32.store8 offset=132
      local.get 0
      i32.const 0
      i32.store8 offset=84
      local.get 0
      local.get 7
      f32.store offset=80
      local.get 1
      i32.load8_u offset=132
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.const 84
        i32.add
        local.tee 2
        local.get 1
        v128.load offset=84 align=4
        v128.store align=4
        local.get 2
        local.get 1
        i32.load offset=116
        i32.store offset=32
        local.get 2
        local.get 1
        v128.load offset=100 align=4
        v128.store offset=16 align=4
        local.get 0
        i32.const 0
        i32.store offset=128
        local.get 0
        i64.const 0
        i64.store offset=120 align=4
        local.get 0
        local.get 1
        i32.load offset=120
        i32.store offset=120
        local.get 0
        local.get 1
        i32.load offset=124
        i32.store offset=124
        local.get 0
        local.get 1
        i32.load offset=128
        i32.store offset=128
        local.get 1
        i32.const 0
        i32.store offset=128
        local.get 1
        i64.const 0
        i64.store offset=120 align=4
        local.get 0
        i32.const 1
        i32.store8 offset=132
      end
      local.get 0
      i32.const 1
      i32.store8 offset=136
    end
    local.get 0)
  ;; Function 661
  (func $fn_661 (type 0) (param i32)
    (local i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.const 0
      i32.const 1
      call $fn_575
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=76
        local.set 1
        br 1 (;@1;)
      end
      block (result i32)  ;; label = @2
        local.get 0
        i32.load offset=68
        local.tee 1
        local.get 0
        i32.load offset=72
        i32.lt_u
        if  ;; label = @3
          local.get 0
          i32.load offset=76
          local.set 2
          local.get 0
          i32.load offset=88
          local.set 3
          local.get 0
          i32.load offset=84
          local.get 1
          i32.const 20
          i32.mul
          i32.add
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=88
        local.tee 3
        local.get 0
        i32.load offset=76
        local.tee 2
        i32.const 1
        i32.sub
        local.tee 1
        i32.const 0
        local.get 1
        local.get 2
        i32.le_u
        select
        i32.const 20
        i32.mul
        i32.add
      end
      local.set 1
      local.get 3
      local.get 2
      i32.const 20
      i32.mul
      i32.add
      local.tee 2
      local.get 1
      v128.load align=4
      v128.store align=4
      local.get 2
      local.get 1
      i32.load offset=16
      i32.store offset=16
      local.get 2
      i32.const 9676
      i32.store
      local.get 0
      local.get 0
      i32.load offset=76
      i32.const 1
      i32.add
      local.tee 1
      i32.store offset=76
    end
    local.get 0
    i32.load offset=88
    local.get 1
    i32.const 1
    i32.sub
    local.tee 2
    i32.const 0
    local.get 1
    local.get 2
    i32.ge_u
    select
    i32.const 20
    i32.mul
    i32.add
    local.tee 1
    local.get 1
    i32.load16_u offset=16
    i32.const 65407
    i32.and
    i32.store16 offset=16
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=65
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load offset=88
        local.tee 3
        local.get 0
        i32.load offset=84
        local.tee 4
        i32.eq
        local.get 0
        i32.load offset=76
        local.tee 1
        local.get 0
        i32.load offset=68
        local.tee 2
        i32.eq
        i32.and
        if (result i32)  ;; label = @3
          local.get 1
        else
          block  ;; label = @4
            local.get 1
            i32.const 1
            i32.add
            local.tee 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            local.get 0
            i32.load offset=80
            i32.lt_u
            br_if 0 (;@4;)
            local.get 0
            local.get 5
            call $fn_290
            i32.eqz
            br_if 3 (;@1;)
            local.get 0
            i32.load offset=68
            local.set 2
            local.get 0
            i32.load offset=76
            local.set 1
            local.get 0
            i32.load offset=88
            local.set 3
            local.get 0
            i32.load offset=84
            local.set 4
          end
          local.get 3
          local.get 1
          i32.const 20
          i32.mul
          i32.add
          local.tee 1
          local.get 4
          local.get 2
          i32.const 20
          i32.mul
          i32.add
          local.tee 2
          v128.load align=4
          v128.store align=4
          local.get 1
          local.get 2
          i32.load offset=16
          i32.store offset=16
          local.get 0
          i32.load offset=76
        end
        i32.const 1
        i32.add
        i32.store offset=76
      end
      local.get 0
      local.get 0
      i32.load offset=68
      i32.const 1
      i32.add
      i32.store offset=68
    end)
  ;; Function 662
  ;; Public source: hb_font_get_glyph | third_party/externals/harfbuzz/src/hb-font.cc | match: exact
  (func $fn_662 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 2
    i32.const 0
    i32.store
    local.get 0
    i32.load offset=132
    local.set 4
    local.get 0
    i32.load offset=128
    local.tee 3
    i32.load offset=12
    local.set 5
    local.get 3
    i32.load offset=28
    local.set 3
    local.get 5
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 4
      local.get 1
      local.get 2
      i32.const 0
      local.get 3
      call_indirect (type 10)
      return
    end
    local.get 0
    local.get 4
    local.get 1
    local.get 2
    local.get 5
    i32.load offset=8
    local.get 3
    call_indirect (type 10))
  ;; Function 663
  ;; Public source: AAT::Lookup<OT::NumType<true, unsigned short, 2u>>::get_value(unsigned int, unsigned int) const | third_party/externals/harfbuzz/src/hb-aat-layout.cc | match: close
  (func $fn_663 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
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
                br_table 0 (;@6;) 5 (;@1;) 1 (;@5;) 5 (;@1;) 4 (;@2;) 5 (;@1;) 3 (;@3;) 5 (;@1;) 2 (;@4;) 5 (;@1;)
              end
              local.get 0
              local.get 1
              i32.const 1
              i32.shl
              i32.add
              i32.const 2
              i32.add
              i32.const 0
              local.get 1
              local.get 2
              i32.lt_u
              select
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
            local.set 3
            local.get 0
            i32.const 12
            i32.add
            local.set 5
            local.get 0
            i32.load16_u offset=2 align=1
            local.set 0
            block (result i32)  ;; label = @5
              local.get 2
              i32.eqz
              if  ;; label = @6
                local.get 0
                i32.const 8
                i32.shl
                local.get 0
                i32.const 65280
                i32.and
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                local.set 4
                i32.const 0
                br 1 (;@5;)
              end
              i32.const 0
              local.get 5
              local.get 0
              i32.const 8
              i32.shl
              local.get 0
              i32.const 65280
              i32.and
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              local.tee 4
              local.get 3
              i32.const 1
              i32.sub
              i32.mul
              i32.add
              local.tee 0
              i32.load16_u align=1
              i32.const 65535
              i32.ne
              br_if 0 (;@5;)
              drop
              i32.const -1
              i32.const 0
              local.get 0
              i32.load16_u offset=2 align=1
              i32.const 65535
              i32.eq
              select
            end
            local.set 2
            i32.const 0
            local.set 0
            block  ;; label = @5
              local.get 2
              local.get 3
              i32.add
              local.tee 2
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              local.get 2
              i32.const 1
              i32.sub
              local.set 2
              i32.const 0
              local.set 3
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 5
                  local.get 2
                  local.get 3
                  i32.add
                  i32.const 1
                  i32.shr_u
                  local.tee 7
                  local.get 4
                  i32.mul
                  i32.add
                  local.tee 0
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
                  i32.le_u
                  if  ;; label = @8
                    local.get 1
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
                    i32.le_u
                    br_if 3 (;@5;)
                    local.get 7
                    i32.const 1
                    i32.add
                    local.set 3
                    br 1 (;@7;)
                  end
                  local.get 7
                  i32.const 1
                  i32.sub
                  local.set 2
                end
                local.get 2
                local.get 3
                i32.ge_s
                br_if 0 (;@6;)
              end
              i32.const 0
              local.set 0
            end
            local.get 0
            i32.const 4
            i32.add
            i32.const 0
            local.get 0
            select
            return
          end
          local.get 1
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
          local.tee 2
          i32.lt_u
          br_if 2 (;@1;)
          local.get 1
          local.get 2
          i32.sub
          local.tee 1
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
          i32.ge_u
          br_if 2 (;@1;)
          local.get 0
          local.get 1
          i32.const 1
          i32.shl
          i32.add
          i32.const 6
          i32.add
          local.set 3
          br 2 (;@1;)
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
        local.set 3
        local.get 0
        i32.const 12
        i32.add
        local.set 5
        local.get 0
        i32.load16_u offset=2 align=1
        local.set 0
        block (result i32)  ;; label = @3
          local.get 2
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.const 8
            i32.shl
            local.get 0
            i32.const 65280
            i32.and
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            local.set 4
            i32.const 0
            br 1 (;@3;)
          end
          i32.const -1
          i32.const 0
          local.get 5
          local.get 0
          i32.const 8
          i32.shl
          local.get 0
          i32.const 65280
          i32.and
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          local.tee 4
          local.get 3
          i32.const 1
          i32.sub
          i32.mul
          i32.add
          i32.load16_u align=1
          i32.const 65535
          i32.eq
          select
        end
        local.set 2
        i32.const 0
        local.set 0
        block  ;; label = @3
          local.get 2
          local.get 3
          i32.add
          local.tee 2
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 2
          i32.const 1
          i32.sub
          local.set 2
          i32.const 0
          local.set 3
          loop  ;; label = @4
            block  ;; label = @5
              local.get 5
              local.get 2
              local.get 3
              i32.add
              i32.const 1
              i32.shr_u
              local.tee 7
              local.get 4
              i32.mul
              i32.add
              local.tee 0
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
              local.tee 6
              local.get 1
              i32.gt_u
              if  ;; label = @6
                local.get 7
                i32.const 1
                i32.sub
                local.set 2
                br 1 (;@5;)
              end
              local.get 1
              local.get 6
              i32.eq
              br_if 2 (;@3;)
              local.get 7
              i32.const 1
              i32.add
              local.set 3
            end
            local.get 2
            local.get 3
            i32.ge_s
            br_if 0 (;@4;)
          end
          i32.const 0
          local.set 0
        end
        local.get 0
        i32.const 2
        i32.add
        i32.const 0
        local.get 0
        select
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
      local.set 5
      local.get 0
      i32.const 12
      i32.add
      local.set 7
      local.get 0
      i32.load16_u offset=2 align=1
      local.set 4
      block (result i32)  ;; label = @2
        local.get 2
        i32.eqz
        if  ;; label = @3
          local.get 4
          i32.const 8
          i32.shl
          local.get 4
          i32.const 65280
          i32.and
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          local.set 4
          i32.const 0
          br 1 (;@2;)
        end
        i32.const 0
        local.get 7
        local.get 4
        i32.const 8
        i32.shl
        local.get 4
        i32.const 65280
        i32.and
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        local.tee 4
        local.get 5
        i32.const 1
        i32.sub
        i32.mul
        i32.add
        local.tee 6
        i32.load16_u align=1
        i32.const 65535
        i32.ne
        br_if 0 (;@2;)
        drop
        i32.const -1
        i32.const 0
        local.get 6
        i32.load16_u offset=2 align=1
        i32.const 65535
        i32.eq
        select
      end
      local.get 5
      i32.add
      local.tee 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 1
      i32.sub
      local.set 2
      loop  ;; label = @2
        block  ;; label = @3
          local.get 7
          local.get 2
          local.get 3
          i32.add
          i32.const 1
          i32.shr_u
          local.tee 5
          local.get 4
          i32.mul
          i32.add
          local.tee 6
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
          local.get 1
          i32.le_u
          if  ;; label = @4
            local.get 6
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
            i32.lt_u
            if  ;; label = @5
              local.get 5
              i32.const 1
              i32.add
              local.set 3
              br 2 (;@3;)
            end
            local.get 0
            local.get 6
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
            i32.add
            local.get 1
            local.get 8
            i32.sub
            i32.const 1
            i32.shl
            i32.add
            return
          end
          local.get 5
          i32.const 1
          i32.sub
          local.set 2
        end
        local.get 2
        local.get 3
        i32.ge_s
        br_if 0 (;@2;)
      end
      i32.const 0
      return
    end
    local.get 3)
  ;; Function 664
  ;; Public source: icu::BytesTrie::next(int) | third_party/externals/icu/source/common/bytestrie.cpp | match: exact
  (func $fn_664 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=8
    local.tee 2
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 2
    i32.const 1
    i32.add
    local.set 3
    local.get 1
    i32.const 23
    i32.shr_u
    i32.const 256
    i32.and
    local.get 1
    i32.add
    local.set 5
    local.get 2
    i32.load8_u
    local.set 1
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=12
          local.tee 4
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            local.get 1
            local.get 5
            i32.ne
            br_if 1 (;@3;)
            local.get 0
            local.get 3
            i32.store offset=8
            local.get 0
            local.get 4
            i32.const 1
            i32.sub
            i32.store offset=12
            i32.const 1
            local.set 2
            local.get 4
            br_if 2 (;@2;)
            local.get 3
            i32.load8_u
            local.tee 0
            i32.const 32
            i32.lt_u
            br_if 2 (;@2;)
            br 3 (;@1;)
          end
          local.get 1
          i32.const 15
          i32.gt_u
          if  ;; label = @4
            loop  ;; label = @5
              local.get 1
              i32.const 255
              i32.and
              local.tee 4
              i32.const 31
              i32.le_u
              if  ;; label = @6
                local.get 5
                local.get 3
                i32.load8_u
                i32.ne
                br_if 3 (;@3;)
                local.get 0
                local.get 2
                local.tee 3
                i32.const 2
                i32.add
                i32.store offset=8
                local.get 0
                local.get 1
                i32.const 17
                i32.sub
                i32.store offset=12
                i32.const 1
                local.set 2
                local.get 4
                i32.const 16
                i32.ne
                br_if 4 (;@2;)
                local.get 3
                i32.load8_u offset=2
                local.tee 0
                i32.const 32
                i32.lt_u
                br_if 4 (;@2;)
                br 5 (;@1;)
              end
              local.get 1
              i32.const 1
              i32.and
              br_if 2 (;@3;)
              block (result i32)  ;; label = @6
                local.get 3
                local.get 4
                i32.const 162
                i32.lt_u
                br_if 0 (;@6;)
                drop
                local.get 2
                i32.const 2
                i32.add
                local.get 4
                i32.const 215
                i32.le_u
                br_if 0 (;@6;)
                drop
                local.get 2
                i32.const 3
                i32.add
                local.get 4
                i32.const 251
                i32.le_u
                br_if 0 (;@6;)
                drop
                local.get 3
                local.get 1
                i32.const 1
                i32.shr_u
                i32.const 1
                i32.and
                i32.add
                i32.const 3
                i32.add
              end
              local.tee 2
              i32.const 1
              i32.add
              local.set 3
              local.get 2
              i32.load8_u
              local.tee 1
              i32.const 16
              i32.ge_u
              br_if 0 (;@5;)
            end
          end
          local.get 0
          local.get 3
          local.get 1
          local.get 5
          call $fn_5011
          return
        end
        i32.const 0
        local.set 2
        local.get 0
        i32.const 0
        i32.store offset=8
      end
      local.get 2
      return
    end
    local.get 0
    i32.const 1
    i32.and
    i32.const 3
    i32.xor)
  ;; Function 665
  ;; Public source: SkImageFilter_Base::getChildOutputLayerBounds(int, skif::Mapping const&, std::__2::optional<skif::LayerSpace<SkIRect>>) const | src/core/SkImageFilter.cpp | match: exact
  (func $fn_665 (type 9) (param i32 i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      local.get 1
      i32.load offset=24
      i32.ge_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        i32.load offset=8
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 1
        if  ;; label = @3
          local.get 1
          i32.load
          i32.load offset=56
          local.set 2
          local.get 5
          local.get 4
          i32.load offset=16
          i32.store offset=24
          local.get 5
          local.get 4
          v128.load align=4
          v128.store offset=8 align=8
          local.get 0
          local.get 1
          local.get 3
          local.get 5
          i32.const 8
          i32.add
          local.get 2
          call_indirect (type 6)
          br 1 (;@2;)
        end
        local.get 0
        local.get 4
        v128.load align=4
        v128.store align=4
        local.get 0
        local.get 4
        i32.load offset=16
        i32.store offset=16
      end
      local.get 5
      i32.const 32
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 666
  ;; Public source: SkImageFilter_Base::getChildInputLayerBounds(int, skif::Mapping const&, skif::LayerSpace<SkIRect> const&, std::__2::optional<skif::LayerSpace<SkIRect>>) const | src/core/SkImageFilter.cpp | match: exact
  (func $fn_666 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      local.get 1
      i32.load offset=24
      i32.ge_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        i32.load offset=8
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 1
        if  ;; label = @3
          local.get 1
          i32.load
          i32.load offset=52
          local.set 2
          local.get 6
          local.get 5
          i32.load offset=16
          i32.store offset=24
          local.get 6
          local.get 5
          v128.load align=4
          v128.store offset=8 align=8
          local.get 0
          local.get 1
          local.get 3
          local.get 4
          local.get 6
          i32.const 8
          i32.add
          local.get 2
          call_indirect (type 9)
          br 1 (;@2;)
        end
        local.get 6
        local.get 4
        v128.load align=4
        v128.store offset=32 align=8
        block  ;; label = @3
          local.get 5
          i32.load8_u offset=16
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 6
          i32.const 32
          i32.add
          local.tee 1
          local.get 1
          local.get 5
          call $fn_248
          br_if 0 (;@3;)
          local.get 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=4
          br 1 (;@2;)
        end
        local.get 0
        local.get 6
        v128.load offset=32 align=8
        v128.store align=4
      end
      local.get 6
      i32.const 48
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 667
  ;; Public source: SkSize skif::Mapping::map<SkSize>(SkSize const&, SkMatrix const&) | src/core/SkImageFilterTypes.cpp | match: exact
  (func $fn_667 (type 4) (param i32 i32 i32)
    (local i32 i32 i64 f32 f32 f32 f32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 3
    global.set 0
    local.get 2
    i32.load offset=36
    local.tee 4
    i32.const 128
    i32.and
    if  ;; label = @1
      local.get 2
      local.get 2
      call $fn_252
      local.tee 4
      i32.store offset=36
    end
    local.get 1
    f32.load
    local.set 6
    local.get 0
    block (result f32)  ;; label = @1
      local.get 4
      i32.const 12
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 3
        local.get 1
        f32.load offset=4
        f32.store offset=60
        local.get 3
        local.get 6
        f32.store offset=56
        local.get 3
        i32.const 1
        i32.store offset=68
        local.get 3
        local.get 3
        i32.const 56
        i32.add
        local.tee 1
        i64.extend_i32_u
        i64.const 4294967296
        i64.or
        local.tee 5
        i64.store offset=16
        local.get 3
        local.get 5
        i64.store offset=72
        local.get 3
        local.get 1
        i32.store offset=64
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
        call $via_picture_recorder_finish_587
        local.get 3
        f32.load offset=56
        f32.abs
        local.set 7
        local.get 3
        f32.load offset=60
        f32.abs
        br 1 (;@1;)
      end
      local.get 3
      i32.const 0
      i32.store offset=60
      local.get 3
      local.get 6
      f32.store offset=56
      local.get 3
      i32.const 1
      i32.store offset=68
      local.get 3
      local.get 3
      i32.const 56
      i32.add
      local.tee 4
      i64.extend_i32_u
      i64.const 4294967296
      i64.or
      local.tee 5
      i64.store offset=48
      local.get 3
      local.get 5
      i64.store offset=72
      local.get 3
      local.get 4
      i32.store offset=64
      local.get 3
      local.get 3
      i64.load offset=64 align=4
      i64.store offset=40
      local.get 2
      local.get 3
      i32.const 48
      i32.add
      local.get 3
      i32.const 40
      i32.add
      call $via_picture_recorder_finish_587
      local.get 3
      f32.load offset=56
      local.get 3
      f32.load offset=60
      local.get 3
      local.get 1
      f32.load offset=4
      f32.store offset=60
      local.get 3
      i32.const 0
      i32.store offset=56
      local.get 3
      i32.const 1
      i32.store offset=68
      local.get 3
      local.get 5
      i64.store offset=32
      local.get 3
      local.get 5
      i64.store offset=72
      local.get 3
      local.get 4
      i32.store offset=64
      local.get 3
      local.get 3
      i64.load offset=64 align=4
      i64.store offset=24
      local.get 2
      local.get 3
      i32.const 32
      i32.add
      local.get 3
      i32.const 24
      i32.add
      call $via_picture_recorder_finish_587
      local.get 3
      f32.load offset=56
      local.set 8
      local.get 3
      f32.load offset=60
      local.set 9
      call $fn_330
      local.set 7
      local.get 8
      local.get 9
      call $fn_330
    end
    f32.store offset=4
    local.get 0
    local.get 7
    f32.store
    local.get 3
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 668
  ;; Public source: png_write_complete_chunk | third_party/externals/libpng/pngwutil.c | match: close
  (func $fn_668 (type 6) (param i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 0
      if  ;; label = @2
        local.get 3
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 0
        i32.const 34
        i32.store offset=824
        local.get 4
        local.get 1
        i32.store8 offset=11
        local.get 4
        local.get 1
        i32.const 8
        i32.shr_u
        i32.store8 offset=10
        local.get 4
        local.get 1
        i32.const 16
        i32.shr_u
        i32.store8 offset=9
        local.get 4
        local.get 1
        i32.const 24
        i32.shr_u
        i32.store8 offset=8
        local.get 4
        local.get 3
        i32.store8 offset=7
        local.get 4
        local.get 3
        i32.const 8
        i32.shr_u
        i32.store8 offset=6
        local.get 4
        local.get 3
        i32.const 16
        i32.shr_u
        i32.store8 offset=5
        local.get 4
        local.get 3
        i32.const 24
        i32.shr_u
        i32.store8 offset=4
        local.get 0
        local.get 4
        i32.const 4
        i32.add
        i32.const 8
        call $fn_378
        local.get 0
        local.get 1
        i32.store offset=380
        local.get 0
        call $fn_831
        local.get 0
        local.get 4
        i32.const 8
        i32.add
        i32.const 4
        call $fn_317
        local.get 0
        i32.const 66
        i32.store offset=824
        block  ;; label = @3
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          local.get 3
          call $fn_378
          local.get 0
          local.get 2
          local.get 3
          call $fn_317
        end
        local.get 0
        i32.const 130
        i32.store offset=824
        local.get 4
        local.get 0
        i32.load offset=408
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
        i32.store offset=12 align=1
        local.get 0
        local.get 4
        i32.const 12
        i32.add
        i32.const 4
        call $fn_378
      end
      local.get 4
      i32.const 16
      i32.add
      global.set 0
      return
    end
    local.get 0
    i32.const 49809
    call $fn_284
    unreachable)
  ;; Function 669
  ;; Public source: FT_Outline_Translate | third_party/externals/freetype/src/base/ftbase.c | match: close
  (func $fn_669 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 v128)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load16_u offset=2
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.set 5
      block  ;; label = @2
        local.get 4
        i32.const 4
        i32.lt_u
        if  ;; label = @3
          local.get 5
          local.set 0
          br 1 (;@2;)
        end
        local.get 1
        i32x4.splat
        local.get 2
        i32x4.splat
        i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 16 17 18 19
        local.set 8
        local.get 5
        local.get 4
        i32.const 65532
        i32.and
        local.tee 3
        i32.const 3
        i32.shl
        i32.add
        local.set 0
        loop  ;; label = @3
          local.get 5
          local.get 6
          i32.const 3
          i32.shl
          i32.add
          local.tee 7
          local.get 7
          v128.load align=4
          local.get 8
          i32x4.add
          v128.store align=4
          local.get 7
          local.get 7
          v128.load offset=16 align=4
          local.get 8
          i32x4.add
          v128.store offset=16 align=4
          local.get 6
          i32.const 4
          i32.add
          local.tee 6
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 4
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        local.get 1
        i32.add
        i32.store
        local.get 0
        local.get 0
        i32.load offset=4
        local.get 2
        i32.add
        i32.store offset=4
        local.get 0
        i32.const 8
        i32.add
        local.set 0
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        i32.const 65535
        i32.and
        local.get 4
        i32.lt_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 670
  ;; Public source: SkDeque::push_back() | src/core/SkDeque.cpp | match: exact
  ;; Direct callers in the API: pencil_canvas_reset_matrix
  (func $fn_670 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    local.get 0
    i32.load offset=24
    i32.const 1
    i32.add
    i32.store offset=24
    local.get 0
    i32.load offset=12
    local.tee 1
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.load offset=28
      local.tee 2
      local.get 0
      i32.load offset=16
      i32.mul
      i32.const 20
      i32.add
      i32.const 2
      call $fn_313
      local.set 1
      local.get 0
      i32.load offset=16
      local.set 3
      local.get 1
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      local.get 1
      local.get 1
      local.get 2
      local.get 3
      i32.mul
      i32.add
      i32.const 20
      i32.add
      i32.store offset=16
      local.get 0
      local.get 1
      i32.store offset=8
      local.get 0
      local.get 1
      i32.store offset=12
    end
    block  ;; label = @1
      local.get 1
      i32.load offset=8
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        local.tee 2
        local.get 1
        i32.load offset=12
        i32.add
        local.tee 3
        local.get 1
        i32.load offset=16
        i32.le_u
        br_if 1 (;@1;)
        local.get 2
        local.get 0
        i32.load offset=28
        local.tee 2
        i32.mul
        i32.const 20
        i32.add
        i32.const 2
        call $fn_313
        local.set 1
        local.get 0
        i32.load offset=16
        local.set 3
        local.get 1
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=4
        local.get 1
        local.get 1
        local.get 2
        local.get 3
        i32.mul
        i32.add
        i32.const 20
        i32.add
        i32.store offset=16
        local.get 1
        local.get 0
        i32.load offset=12
        local.tee 2
        i32.store offset=4
        local.get 2
        local.get 1
        i32.store
        local.get 0
        local.get 1
        i32.store offset=12
      end
      local.get 1
      local.get 1
      i32.const 20
      i32.add
      local.tee 3
      i32.store offset=8
      local.get 3
      local.get 0
      i32.load offset=16
      local.tee 2
      i32.add
      local.set 3
    end
    local.get 1
    local.get 3
    i32.store offset=12
    local.get 3
    local.get 2
    i32.sub
    local.set 1
    local.get 0
    i32.load offset=4
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.store
    end
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 1)
  ;; Function 671
  ;; Public source: SkImageShader::appendStages(SkStageRec const&, SkShaders::MatrixRec const&) const::$_0::operator()((anonymous namespace)::MipLevelHelper const*) const | src/shaders/SkImageShader.cpp | match: exact
  (func $fn_671 (type 2) (param i32 i32)
    (local i32 i32)
    block  ;; label = @1
      block (result i32)  ;; label = @2
        local.get 0
        i32.load
        i32.load8_u
        if  ;; label = @3
          i32.const 87
          local.set 2
          i32.const 80
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=8
        local.tee 2
        i32.load offset=36
        i32.const 1
        i32.sub
        local.tee 3
        i32.const 2
        i32.le_u
        if  ;; label = @3
          local.get 0
          i32.load offset=4
          i32.load
          local.get 3
          i32.const 2
          i32.shl
          local.tee 3
          i32.const 135500
          i32.add
          i32.load
          local.get 1
          local.get 3
          i32.const 135488
          i32.add
          i32.load
          i32.add
          i32.load
          call $via_image_encode_to_bytes_227
        end
        local.get 2
        i32.load offset=40
        i32.const 1
        i32.sub
        local.tee 2
        i32.const 2
        i32.gt_u
        br_if 1 (;@1;)
        local.get 2
        i32.const 2
        i32.shl
        local.tee 3
        i32.const 135524
        i32.add
        i32.load
        local.set 2
        local.get 3
        i32.const 135512
        i32.add
        i32.load
      end
      local.set 3
      local.get 0
      i32.load offset=4
      i32.load
      local.get 2
      local.get 1
      local.get 3
      i32.add
      i32.load
      call $via_image_encode_to_bytes_227
    end
    local.get 1
    i32.load offset=68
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
                                                              local.get 1
                                                              i32.load offset=12
                                                              i32.const 1
                                                              i32.sub
                                                              br_table 0 (;@29;) 4 (;@25;) 5 (;@24;) 10 (;@19;) 19 (;@10;) 25 (;@4;) 11 (;@18;) 21 (;@8;) 22 (;@7;) 24 (;@5;) 23 (;@6;) 15 (;@14;) 16 (;@13;) 17 (;@12;) 13 (;@16;) 13 (;@16;) 20 (;@9;) 14 (;@15;) 6 (;@23;) 2 (;@27;) 3 (;@26;) 9 (;@20;) 1 (;@28;) 7 (;@22;) 8 (;@21;) 12 (;@17;) 27 (;@2;) 18 (;@11;) 26 (;@3;) 28 (;@1;)
                                                            end
                                                            local.get 0
                                                            i32.load offset=4
                                                            i32.load
                                                            i32.const 21
                                                            local.get 2
                                                            call $via_image_encode_to_bytes_227
                                                            br 27 (;@1;)
                                                          end
                                                          local.get 0
                                                          i32.load offset=4
                                                          i32.load
                                                          i32.const 125
                                                          local.get 2
                                                          call $via_image_encode_to_bytes_227
                                                          br 26 (;@1;)
                                                        end
                                                        local.get 0
                                                        i32.load offset=4
                                                        i32.load
                                                        i32.const 141
                                                        local.get 2
                                                        call $via_image_encode_to_bytes_227
                                                        br 25 (;@1;)
                                                      end
                                                      local.get 0
                                                      i32.load offset=4
                                                      i32.load
                                                      i32.const 145
                                                      local.get 2
                                                      call $via_image_encode_to_bytes_227
                                                      br 24 (;@1;)
                                                    end
                                                    local.get 0
                                                    i32.load offset=4
                                                    i32.load
                                                    i32.const 25
                                                    local.get 2
                                                    call $via_image_encode_to_bytes_227
                                                    br 23 (;@1;)
                                                  end
                                                  local.get 0
                                                  i32.load offset=4
                                                  i32.load
                                                  i32.const 29
                                                  local.get 2
                                                  call $via_image_encode_to_bytes_227
                                                  br 22 (;@1;)
                                                end
                                                local.get 0
                                                i32.load offset=4
                                                i32.load
                                                i32.const 37
                                                local.get 2
                                                call $via_image_encode_to_bytes_227
                                                br 21 (;@1;)
                                              end
                                              local.get 0
                                              i32.load offset=4
                                              i32.load
                                              i32.const 129
                                              local.get 2
                                              call $via_image_encode_to_bytes_227
                                              br 20 (;@1;)
                                            end
                                            local.get 0
                                            i32.load offset=4
                                            i32.load
                                            i32.const 133
                                            local.get 2
                                            call $via_image_encode_to_bytes_227
                                            br 19 (;@1;)
                                          end
                                          local.get 0
                                          i32.load offset=4
                                          i32.load
                                          i32.const 149
                                          local.get 2
                                          call $via_image_encode_to_bytes_227
                                          br 18 (;@1;)
                                        end
                                        local.get 0
                                        i32.load offset=4
                                        i32.load
                                        i32.const 33
                                        local.get 2
                                        call $via_image_encode_to_bytes_227
                                        br 17 (;@1;)
                                      end
                                      local.get 0
                                      i32.load offset=4
                                      i32.load
                                      i32.const 157
                                      local.get 2
                                      call $via_image_encode_to_bytes_227
                                      br 16 (;@1;)
                                    end
                                    local.get 0
                                    i32.load offset=4
                                    i32.load
                                    i32.const 121
                                    local.get 2
                                    call $via_image_encode_to_bytes_227
                                    br 15 (;@1;)
                                  end
                                  local.get 0
                                  i32.load offset=4
                                  i32.load
                                  i32.const 137
                                  local.get 2
                                  call $via_image_encode_to_bytes_227
                                  br 14 (;@1;)
                                end
                                local.get 0
                                i32.load offset=4
                                i32.load
                                i32.const 153
                                local.get 2
                                call $via_image_encode_to_bytes_227
                                br 13 (;@1;)
                              end
                              local.get 0
                              i32.load offset=4
                              i32.load
                              i32.const 166
                              local.get 2
                              call $via_image_encode_to_bytes_227
                              local.get 0
                              i32.load offset=4
                              i32.load
                              i32.const 11
                              i32.const 0
                              call $via_image_encode_to_bytes_227
                              br 12 (;@1;)
                            end
                            local.get 0
                            i32.load offset=4
                            i32.load
                            i32.const 165
                            local.get 2
                            call $via_image_encode_to_bytes_227
                            br 11 (;@1;)
                          end
                          local.get 0
                          i32.load offset=4
                          i32.load
                          i32.const 21
                          local.get 2
                          call $via_image_encode_to_bytes_227
                          local.get 0
                          i32.load offset=4
                          i32.load
                          i32.const 39
                          i32.const 0
                          call $via_image_encode_to_bytes_227
                          br 10 (;@1;)
                        end
                        local.get 0
                        i32.load offset=4
                        i32.load
                        i32.const 21
                        local.get 2
                        call $via_image_encode_to_bytes_227
                        local.get 0
                        i32.load offset=4
                        i32.load
                        i32.const 41
                        i32.const 0
                        call $via_image_encode_to_bytes_227
                        br 9 (;@1;)
                      end
                      local.get 0
                      i32.load offset=4
                      i32.load
                      i32.const 33
                      local.get 2
                      call $via_image_encode_to_bytes_227
                      local.get 0
                      i32.load offset=4
                      i32.load
                      i32.const 8
                      i32.const 0
                      call $via_image_encode_to_bytes_227
                      br 8 (;@1;)
                    end
                    local.get 0
                    i32.load offset=4
                    i32.load
                    i32.const 137
                    local.get 2
                    call $via_image_encode_to_bytes_227
                    local.get 0
                    i32.load offset=4
                    i32.load
                    i32.const 8
                    i32.const 0
                    call $via_image_encode_to_bytes_227
                    br 7 (;@1;)
                  end
                  local.get 0
                  i32.load offset=4
                  i32.load
                  i32.const 157
                  local.get 2
                  call $via_image_encode_to_bytes_227
                  local.get 0
                  i32.load offset=4
                  i32.load
                  i32.const 11
                  i32.const 0
                  call $via_image_encode_to_bytes_227
                  br 6 (;@1;)
                end
                local.get 0
                i32.load offset=4
                i32.load
                i32.const 157
                local.get 2
                call $via_image_encode_to_bytes_227
                local.get 0
                i32.load offset=4
                i32.load
                i32.const 8
                i32.const 0
                call $via_image_encode_to_bytes_227
                br 5 (;@1;)
              end
              local.get 0
              i32.load offset=4
              i32.load
              i32.const 161
              local.get 2
              call $via_image_encode_to_bytes_227
              local.get 0
              i32.load offset=4
              i32.load
              i32.const 8
              i32.const 0
              call $via_image_encode_to_bytes_227
              local.get 0
              i32.load offset=4
              i32.load
              i32.const 11
              i32.const 0
              call $via_image_encode_to_bytes_227
              br 4 (;@1;)
            end
            local.get 0
            i32.load offset=4
            i32.load
            i32.const 157
            local.get 2
            call $via_image_encode_to_bytes_227
            local.get 0
            i32.load offset=4
            i32.load
            i32.const 8
            i32.const 0
            call $via_image_encode_to_bytes_227
            local.get 0
            i32.load offset=4
            i32.load
            i32.const 11
            i32.const 0
            call $via_image_encode_to_bytes_227
            br 3 (;@1;)
          end
          local.get 0
          i32.load offset=4
          i32.load
          i32.const 33
          local.get 2
          call $via_image_encode_to_bytes_227
          local.get 0
          i32.load offset=4
          i32.load
          i32.const 11
          i32.const 0
          call $via_image_encode_to_bytes_227
          br 2 (;@1;)
        end
        local.get 0
        i32.load offset=4
        i32.load
        i32.const 33
        local.get 2
        call $via_image_encode_to_bytes_227
        local.get 0
        i32.load offset=4
        i32.load
        i32.const 8
        i32.const 0
        call $via_image_encode_to_bytes_227
        local.get 0
        i32.load offset=4
        i32.load
        i32.const 11
        i32.const 0
        call $via_image_encode_to_bytes_227
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=4
      i32.load
      i32.const 33
      local.get 2
      call $via_image_encode_to_bytes_227
      local.get 0
      i32.load offset=4
      i32.load
      i32.const 126576
      call $via_image_encode_to_bytes_1253
    end
    local.get 1
    i32.load offset=80
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=4
      i32.load
      i32.const 88
      local.get 1
      call $via_image_encode_to_bytes_227
    end)
  ;; Function 672
  ;; Public source: SkSL::GLSLCodeGenerator::getTypeName(SkSL::Type const&) | src/sksl/codegen/SkSLGLSLCodeGenerator.cpp | match: close
  (func $fn_672 (type 4) (param i32 i32 i32)
    (local i32 i32 i64 i64)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      local.get 2
                      i32.load
                      i32.load offset=24
                      call_indirect (type 1)
                      local.tee 2
                      local.get 2
                      i32.load
                      i32.load offset=100
                      call_indirect (type 1)
                      local.tee 3
                      i32.load8_u offset=28
                      br_table 2 (;@7;) 4 (;@5;) 4 (;@5;) 4 (;@5;) 1 (;@8;) 4 (;@5;) 4 (;@5;) 4 (;@5;) 3 (;@6;) 4 (;@5;) 4 (;@5;) 0 (;@9;) 4 (;@5;)
                    end
                    local.get 3
                    local.get 3
                    i32.load
                    i32.load offset=40
                    call_indirect (type 1)
                    local.set 2
                    local.get 0
                    i32.const 0
                    i32.store offset=8
                    local.get 0
                    i64.const 0
                    i64.store align=4
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 2
                        local.get 1
                        i32.load offset=8
                        i32.load
                        local.get 2
                        i32.load
                        i32.load offset=28
                        call_indirect (type 3)
                        i32.eqz
                        if  ;; label = @11
                          local.get 2
                          local.get 1
                          i32.load offset=8
                          i32.load offset=16
                          local.get 2
                          i32.load
                          i32.load offset=28
                          call_indirect (type 3)
                          i32.eqz
                          br_if 1 (;@10;)
                        end
                        block (result i32)  ;; label = @11
                          local.get 0
                          i32.load8_s offset=11
                          i32.const 0
                          i32.lt_s
                          if  ;; label = @12
                            local.get 0
                            i32.const 3
                            i32.store offset=4
                            local.get 0
                            i32.load
                            br 1 (;@11;)
                          end
                          local.get 0
                          i32.const 3
                          i32.store8 offset=11
                          local.get 0
                        end
                        local.tee 1
                        i32.const 0
                        i32.store8 offset=3
                        local.get 1
                        i32.const 68961
                        i32.load16_u align=1
                        i32.store16 align=1
                        local.get 1
                        i32.const 68963
                        i32.load8_u
                        i32.store8 offset=2
                        br 1 (;@9;)
                      end
                      local.get 2
                      local.get 2
                      i32.load
                      i32.load offset=32
                      call_indirect (type 1)
                      i32.const 1
                      i32.eq
                      if  ;; label = @10
                        block (result i32)  ;; label = @11
                          local.get 0
                          i32.load8_s offset=11
                          i32.const 0
                          i32.lt_s
                          if  ;; label = @12
                            local.get 0
                            i32.const 4
                            i32.store offset=4
                            local.get 0
                            i32.load
                            br 1 (;@11;)
                          end
                          local.get 0
                          i32.const 4
                          i32.store8 offset=11
                          local.get 0
                        end
                        local.tee 1
                        i32.const 0
                        i32.store8 offset=4
                        local.get 1
                        i32.const 1667593833
                        i32.store align=1
                        br 1 (;@9;)
                      end
                      local.get 2
                      local.get 2
                      i32.load
                      i32.load offset=32
                      call_indirect (type 1)
                      i32.const 2
                      i32.eq
                      if  ;; label = @10
                        block (result i32)  ;; label = @11
                          local.get 0
                          i32.load8_s offset=11
                          i32.const 0
                          i32.lt_s
                          if  ;; label = @12
                            local.get 0
                            i32.const 4
                            i32.store offset=4
                            local.get 0
                            i32.load
                            br 1 (;@11;)
                          end
                          local.get 0
                          i32.const 4
                          i32.store8 offset=11
                          local.get 0
                        end
                        local.tee 1
                        i32.const 0
                        i32.store8 offset=4
                        local.get 1
                        i32.const 1667593845
                        i32.store align=1
                        br 1 (;@9;)
                      end
                      local.get 2
                      local.get 1
                      i32.load offset=8
                      i32.load offset=96
                      local.get 2
                      i32.load
                      i32.load offset=28
                      call_indirect (type 3)
                      i32.eqz
                      br_if 6 (;@3;)
                      block (result i32)  ;; label = @10
                        local.get 0
                        i32.load8_s offset=11
                        i32.const 0
                        i32.lt_s
                        if  ;; label = @11
                          local.get 0
                          i32.const 4
                          i32.store offset=4
                          local.get 0
                          i32.load
                          br 1 (;@10;)
                        end
                        local.get 0
                        i32.const 4
                        i32.store8 offset=11
                        local.get 0
                      end
                      local.tee 1
                      i32.const 0
                      i32.store8 offset=4
                      local.get 1
                      i32.const 1667593826
                      i32.store align=1
                    end
                    local.get 4
                    i32.const 68
                    i32.add
                    local.tee 1
                    local.get 3
                    local.get 3
                    i32.load
                    i32.load offset=48
                    call_indirect (type 1)
                    call $fn_383
                    local.get 0
                    local.get 4
                    i32.load offset=68
                    local.get 1
                    local.get 4
                    i32.load8_s offset=79
                    local.tee 1
                    i32.const 0
                    i32.lt_s
                    local.tee 0
                    select
                    local.get 4
                    i32.load offset=72
                    local.get 1
                    local.get 0
                    select
                    call $fn_212
                    drop
                    local.get 4
                    i32.load8_s offset=79
                    i32.const 0
                    i32.ge_s
                    br_if 4 (;@4;)
                    local.get 4
                    i32.load offset=76
                    drop
                    local.get 4
                    i32.load offset=68
                    call $free
                    br 4 (;@4;)
                  end
                  local.get 0
                  i64.const 0
                  i64.store align=4
                  local.get 0
                  i32.const 0
                  i32.store offset=8
                  local.get 3
                  local.get 3
                  i32.load
                  i32.load offset=40
                  call_indirect (type 1)
                  local.tee 2
                  local.get 1
                  i32.load offset=8
                  i32.load
                  local.get 2
                  i32.load
                  i32.load offset=28
                  call_indirect (type 3)
                  i32.eqz
                  if  ;; label = @8
                    local.get 2
                    local.get 1
                    i32.load offset=8
                    i32.load offset=16
                    local.get 2
                    i32.load
                    i32.load offset=28
                    call_indirect (type 3)
                    i32.eqz
                    br_if 6 (;@2;)
                  end
                  block (result i32)  ;; label = @8
                    local.get 0
                    i32.load8_s offset=11
                    i32.const 0
                    i32.lt_s
                    if  ;; label = @9
                      local.get 0
                      i32.const 3
                      i32.store offset=4
                      local.get 0
                      i32.load
                      br 1 (;@8;)
                    end
                    local.get 0
                    i32.const 3
                    i32.store8 offset=11
                    local.get 0
                  end
                  local.tee 1
                  i32.const 0
                  i32.store8 offset=3
                  local.get 1
                  i32.const 32154
                  i32.load16_u align=1
                  i32.store16 align=1
                  local.get 1
                  i32.const 32156
                  i32.load8_u
                  i32.store8 offset=2
                  local.get 4
                  i32.const 68
                  i32.add
                  local.tee 1
                  local.get 3
                  local.get 3
                  i32.load
                  i32.load offset=48
                  call_indirect (type 1)
                  call $fn_383
                  local.get 0
                  local.get 4
                  i32.load offset=68
                  local.get 1
                  local.get 4
                  i32.load8_s offset=79
                  local.tee 2
                  i32.const 0
                  i32.lt_s
                  local.tee 1
                  select
                  local.get 4
                  i32.load offset=72
                  local.get 2
                  local.get 1
                  select
                  call $fn_212
                  drop
                  local.get 4
                  i32.load8_s offset=79
                  i32.const 0
                  i32.lt_s
                  if  ;; label = @8
                    local.get 4
                    i32.load offset=76
                    drop
                    local.get 4
                    i32.load offset=68
                    call $free
                  end
                  local.get 3
                  local.get 3
                  i32.load
                  i32.load offset=48
                  call_indirect (type 1)
                  local.get 3
                  local.get 3
                  i32.load
                  i32.load offset=52
                  call_indirect (type 1)
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 0
                  i32.const 26541
                  i32.const 1
                  call $fn_212
                  drop
                  local.get 4
                  i32.const 68
                  i32.add
                  local.tee 1
                  local.get 3
                  local.get 3
                  i32.load
                  i32.load offset=52
                  call_indirect (type 1)
                  call $fn_383
                  local.get 0
                  local.get 4
                  i32.load offset=68
                  local.get 1
                  local.get 4
                  i32.load8_s offset=79
                  local.tee 1
                  i32.const 0
                  i32.lt_s
                  local.tee 0
                  select
                  local.get 4
                  i32.load offset=72
                  local.get 1
                  local.get 0
                  select
                  call $fn_212
                  drop
                  local.get 4
                  i32.load8_s offset=79
                  i32.const 0
                  i32.ge_s
                  br_if 3 (;@4;)
                  local.get 4
                  i32.load offset=76
                  drop
                  local.get 4
                  i32.load offset=68
                  call $free
                  br 3 (;@4;)
                end
                local.get 4
                i32.const 68
                i32.add
                local.tee 2
                local.get 1
                local.get 3
                local.get 3
                i32.load
                i32.load offset=40
                call_indirect (type 1)
                call $fn_672
                local.get 3
                local.get 3
                i32.load
                i32.load offset=116
                call_indirect (type 1)
                local.set 1
                local.get 4
                i32.load offset=68
                local.get 2
                local.get 4
                i32.load8_s offset=79
                i32.const 0
                i32.lt_s
                select
                local.set 2
                block  ;; label = @7
                  local.get 1
                  if  ;; label = @8
                    local.get 4
                    local.get 2
                    i32.store offset=32
                    local.get 0
                    i32.const 70276
                    local.get 4
                    i32.const 32
                    i32.add
                    call $fn_421
                    br 1 (;@7;)
                  end
                  local.get 4
                  local.get 3
                  local.get 3
                  i32.load
                  i32.load offset=48
                  call_indirect (type 1)
                  i32.store offset=52
                  local.get 4
                  local.get 2
                  i32.store offset=48
                  local.get 0
                  i32.const 70262
                  local.get 4
                  i32.const 48
                  i32.add
                  call $fn_421
                end
                local.get 4
                i32.load8_s offset=79
                i32.const 0
                i32.ge_s
                br_if 2 (;@4;)
                local.get 4
                i32.load offset=76
                drop
                local.get 4
                i32.load offset=68
                call $free
                br 2 (;@4;)
              end
              local.get 3
              local.get 1
              i32.load offset=8
              i32.load offset=16
              local.get 3
              i32.load
              i32.load offset=28
              call_indirect (type 3)
              if  ;; label = @6
                local.get 0
                i32.const 5
                i32.store8 offset=11
                local.get 0
                i32.const 0
                i32.store8 offset=5
                local.get 0
                i32.const 32022
                i32.load align=1
                i32.store align=1
                local.get 0
                i32.const 32026
                i32.load8_u
                i32.store8 offset=4
                br 2 (;@4;)
              end
              local.get 3
              local.get 1
              i32.load offset=8
              i32.load offset=64
              local.get 3
              i32.load
              i32.load offset=28
              call_indirect (type 3)
              if  ;; label = @6
                local.get 0
                i32.const 3
                i32.store8 offset=11
                local.get 0
                i32.const 0
                i32.store8 offset=3
                local.get 0
                i32.const 29687
                i32.load16_u align=1
                i32.store16 align=1
                local.get 0
                i32.const 29689
                i32.load8_u
                i32.store8 offset=2
                br 2 (;@4;)
              end
              local.get 3
              local.get 1
              i32.load offset=8
              i32.load offset=80
              local.get 3
              i32.load
              i32.load offset=28
              call_indirect (type 3)
              if  ;; label = @6
                local.get 0
                i32.const 0
                i32.store8 offset=4
                local.get 0
                i32.const 1953393013
                i32.store
                local.get 0
                i32.const 4
                i32.store8 offset=11
                br 2 (;@4;)
              end
              local.get 3
              i64.load offset=12 align=4
              local.tee 5
              i64.const 9223372002495037440
              i64.ge_u
              br_if 4 (;@1;)
              local.get 5
              i64.const 32
              i64.shr_u
              local.tee 6
              i32.wrap_i64
              local.set 3
              block  ;; label = @6
                block  ;; label = @7
                  local.get 5
                  i64.const 47244640256
                  i64.ge_u
                  if  ;; label = @8
                    local.get 3
                    i32.const 7
                    i32.or
                    local.tee 2
                    i32.const 1
                    i32.add
                    call $allocate_or_abort_207
                    local.set 1
                    local.get 0
                    local.get 2
                    i32.const 2147483647
                    i32.sub
                    i32.store offset=8
                    local.get 0
                    local.get 1
                    i32.store
                    local.get 0
                    local.get 3
                    i32.store offset=4
                    local.get 1
                    local.set 0
                    br 1 (;@7;)
                  end
                  local.get 0
                  local.get 6
                  i64.store8 offset=11
                  local.get 5
                  i64.const 4294967296
                  i64.lt_u
                  br_if 1 (;@6;)
                end
                local.get 3
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                local.get 5
                i32.wrap_i64
                local.get 3
                memory.copy
              end
              local.get 0
              local.get 3
              i32.add
              i32.const 0
              i32.store8
              br 1 (;@4;)
            end
            local.get 3
            i64.load offset=12 align=4
            local.tee 5
            i64.const 9223372002495037440
            i64.ge_u
            br_if 3 (;@1;)
            local.get 5
            i64.const 32
            i64.shr_u
            local.tee 6
            i32.wrap_i64
            local.set 3
            block  ;; label = @5
              block  ;; label = @6
                local.get 5
                i64.const 47244640256
                i64.ge_u
                if  ;; label = @7
                  local.get 3
                  i32.const 7
                  i32.or
                  local.tee 2
                  i32.const 1
                  i32.add
                  call $allocate_or_abort_207
                  local.set 1
                  local.get 0
                  local.get 2
                  i32.const 2147483647
                  i32.sub
                  i32.store offset=8
                  local.get 0
                  local.get 1
                  i32.store
                  local.get 0
                  local.get 3
                  i32.store offset=4
                  local.get 1
                  local.set 0
                  br 1 (;@6;)
                end
                local.get 0
                local.get 6
                i64.store8 offset=11
                local.get 5
                i64.const 4294967296
                i64.lt_u
                br_if 1 (;@5;)
              end
              local.get 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              local.get 5
              i32.wrap_i64
              local.get 3
              memory.copy
            end
            local.get 0
            local.get 3
            i32.add
            i32.const 0
            i32.store8
          end
          local.get 4
          i32.const 80
          i32.add
          global.set 0
          return
        end
        local.get 4
        i32.const 340
        i32.store offset=4
        local.get 4
        i32.const 43438
        i32.store
        i32.const 122664
        local.get 4
        call $fn_231
        unreachable
      end
      local.get 4
      i32.const 353
      i32.store offset=20
      local.get 4
      i32.const 43438
      i32.store offset=16
      i32.const 122598
      local.get 4
      i32.const 16
      i32.add
      call $fn_231
      unreachable
    end
    call $fn_225
    unreachable)
  ;; Function 673
  ;; Public source: SkSL::GLSLCodeGenerator::writeIdentifier(std::__2::basic_string_view<char, std::__2::char_traits<char>>) | src/sksl/codegen/SkSLGLSLCodeGenerator.cpp | match: close
  (func $fn_673 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 v128)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 6
    global.set 0
    local.get 1
    i64.load align=4
    local.tee 21
    i32.wrap_i64
    local.set 8
    block  ;; label = @1
      block  ;; label = @2
        local.get 21
        i64.const 32
        i64.shr_u
        local.tee 22
        i32.wrap_i64
        local.tee 5
        i32.const 2
        i32.lt_s
        br_if 0 (;@2;)
        local.get 5
        local.get 8
        i32.add
        local.set 4
        local.get 5
        local.set 3
        local.get 8
        local.set 2
        block  ;; label = @3
          block  ;; label = @4
            loop  ;; label = @5
              local.get 2
              i32.const 95
              local.get 3
              i32.const 1
              i32.sub
              call $fn_471
              local.tee 2
              i32.eqz
              br_if 1 (;@4;)
              local.get 2
              i32.load16_u align=1
              i32.const 24415
              i32.ne
              if  ;; label = @6
                local.get 4
                local.get 2
                i32.const 1
                i32.add
                local.tee 2
                i32.sub
                local.tee 3
                i32.const 2
                i32.ge_s
                br_if 1 (;@5;)
                br 2 (;@4;)
              end
            end
            local.get 2
            local.get 4
            i32.eq
            br_if 0 (;@4;)
            local.get 2
            local.get 8
            i32.sub
            i32.const -1
            i32.ne
            br_if 1 (;@3;)
          end
          local.get 5
          local.set 3
          local.get 8
          local.set 2
          loop  ;; label = @4
            local.get 2
            i32.const 95
            local.get 3
            i32.const 1
            i32.sub
            call $fn_471
            local.tee 2
            i32.eqz
            br_if 2 (;@2;)
            local.get 2
            i32.load16_u align=1
            i32.const 22623
            i32.ne
            if  ;; label = @5
              local.get 4
              local.get 2
              i32.const 1
              i32.add
              local.tee 2
              i32.sub
              local.tee 3
              i32.const 2
              i32.ge_s
              br_if 1 (;@4;)
              br 3 (;@2;)
            end
          end
          local.get 2
          local.get 4
          i32.eq
          br_if 1 (;@2;)
          local.get 2
          local.get 8
          i32.sub
          i32.const -1
          i32.eq
          br_if 1 (;@2;)
        end
        local.get 21
        i64.const 4294967296
        i64.lt_u
        br_if 1 (;@1;)
        loop  ;; label = @3
          local.get 6
          local.get 8
          i32.load8_u
          local.tee 1
          i32.store8 offset=20
          local.get 0
          i32.load8_u offset=152
          local.get 0
          i32.load8_u offset=166
          i32.and
          local.get 0
          i32.load offset=148
          i32.const 0
          i32.gt_s
          i32.and
          local.set 5
          block  ;; label = @4
            local.get 1
            i32.const 95
            i32.eq
            if  ;; label = @5
              i32.const 0
              local.set 3
              local.get 5
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 0
                  i32.load offset=32
                  local.tee 1
                  i32.const 115965
                  local.get 1
                  i32.load
                  i32.load offset=8
                  call_indirect (type 2)
                  local.get 3
                  i32.const 1
                  i32.add
                  local.tee 3
                  local.get 0
                  i32.load offset=148
                  i32.lt_s
                  br_if 0 (;@7;)
                end
              end
              local.get 0
              i32.load offset=32
              local.tee 1
              i32.const 70722
              i32.const 2
              local.get 1
              i32.load
              i32.load offset=12
              call_indirect (type 4)
              br 1 (;@4;)
            end
            i32.const 0
            local.set 3
            local.get 5
            if  ;; label = @5
              loop  ;; label = @6
                local.get 0
                i32.load offset=32
                local.tee 1
                i32.const 115965
                local.get 1
                i32.load
                i32.load offset=8
                call_indirect (type 2)
                local.get 3
                i32.const 1
                i32.add
                local.tee 3
                local.get 0
                i32.load offset=148
                i32.lt_s
                br_if 0 (;@6;)
              end
            end
            local.get 0
            i32.load offset=32
            local.tee 1
            local.get 6
            i32.const 20
            i32.add
            i32.const 1
            local.get 1
            i32.load
            i32.load offset=12
            call_indirect (type 4)
          end
          local.get 0
          i32.const 0
          i32.store8 offset=152
          local.get 8
          i32.const 1
          i32.add
          local.tee 8
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      block  ;; label = @2
        i32.const 1870700
        i32.atomic.load8_u
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        i32.const 1870700
        call $fn_215
        i32.eqz
        br_if 0 (;@2;)
        local.get 6
        i32.const 20
        i32.add
        local.tee 2
        i32.const 1850420
        i32.const 104
        memory.copy
        local.get 6
        i32.const 13
        i32.store offset=128
        local.get 6
        local.get 2
        i32.store offset=124
        local.get 6
        local.get 6
        i64.load offset=124 align=4
        i64.store offset=8
        global.get 0
        i32.const 16
        i32.sub
        local.tee 4
        global.set 0
        local.get 6
        i32.const 132
        i32.add
        local.tee 7
        i32.const 0
        i32.store offset=8
        local.get 7
        i64.const 0
        i64.store align=4
        local.get 7
        local.get 6
        i32.load offset=12
        local.tee 2
        i32.const 4
        i32.ge_u
        if (result i32)  ;; label = @3
          i32.const 1
          i32.const 32
          local.get 2
          i32.const 2
          i32.shl
          i32.const 3
          i32.div_u
          i32.const 1
          i32.sub
          i32.clz
          i32.sub
          i32.shl
        else
          i32.const 4
        end
        call $fn_5435
        local.get 2
        if  ;; label = @3
          local.get 6
          i32.load offset=8
          local.tee 3
          local.get 2
          i32.const 3
          i32.shl
          i32.add
          local.set 2
          loop  ;; label = @4
            local.get 4
            local.get 3
            i64.load align=4
            local.tee 21
            i64.store
            local.get 4
            local.get 21
            i64.store offset=8
            local.get 7
            local.get 4
            call $fn_5445
            local.get 3
            i32.const 8
            i32.add
            local.tee 3
            local.get 2
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 4
        i32.const 16
        i32.add
        global.set 0
        i32.const 1870696
        i32.const 0
        i32.store
        i32.const 1870688
        i64.const 0
        i64.store align=4
        local.get 7
        i32.const 1870688
        i32.ne
        if  ;; label = @3
          i32.const 1870688
          local.get 7
          i32.load
          i32.store
          i32.const 1870692
          local.get 7
          i32.load offset=4
          i32.store
          local.get 7
          i32.load offset=8
          local.set 2
          local.get 7
          i32.const 0
          i32.store offset=8
          i32.const 1870696
          i32.load
          local.set 9
          i32.const 1870696
          local.get 2
          i32.store
          local.get 9
          if  ;; label = @4
            block  ;; label = @5
              local.get 9
              i32.const 4
              i32.sub
              local.tee 15
              i32.load
              local.tee 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 9
              local.get 2
              i32.const 12
              i32.mul
              local.tee 2
              i32.add
              local.set 3
              local.get 2
              i32.const 12
              i32.sub
              local.tee 4
              i32.const 12
              i32.div_u
              local.set 2
              local.get 4
              i32.const 36
              i32.ge_u
              if  ;; label = @6
                local.get 3
                i32.const 48
                i32.sub
                local.set 16
                local.get 3
                i32.const 36
                i32.sub
                local.set 17
                local.get 3
                i32.const 24
                i32.sub
                local.set 18
                local.get 3
                i32.const 12
                i32.sub
                local.set 19
                local.get 3
                local.get 2
                i32.const 1
                i32.add
                local.tee 10
                i32.const 1073741820
                i32.and
                local.tee 11
                i32.const -12
                i32.mul
                i32.add
                local.set 3
                loop  ;; label = @7
                  local.get 16
                  local.get 14
                  i32.const -12
                  i32.mul
                  local.tee 2
                  i32.add
                  local.tee 12
                  local.get 2
                  local.get 17
                  i32.add
                  local.tee 13
                  local.get 2
                  local.get 18
                  i32.add
                  local.tee 4
                  local.get 2
                  local.get 19
                  i32.add
                  local.tee 2
                  v128.load32_zero
                  v128.load32_lane 1
                  v128.load32_lane 2
                  v128.load32_lane 3
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  i32x4.ne
                  local.tee 23
                  i32x4.extract_lane 0
                  i32.const 1
                  i32.and
                  if  ;; label = @8
                    local.get 2
                    i32.const 0
                    i32.store
                  end
                  local.get 23
                  i32x4.extract_lane 1
                  i32.const 1
                  i32.and
                  if  ;; label = @8
                    local.get 4
                    i32.const 0
                    i32.store
                  end
                  local.get 23
                  i32x4.extract_lane 2
                  i32.const 1
                  i32.and
                  if  ;; label = @8
                    local.get 13
                    i32.const 0
                    i32.store
                  end
                  local.get 23
                  i32x4.extract_lane 3
                  i32.const 1
                  i32.and
                  if  ;; label = @8
                    local.get 12
                    i32.const 0
                    i32.store
                  end
                  local.get 14
                  i32.const 4
                  i32.add
                  local.tee 14
                  local.get 11
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 10
                local.get 11
                i32.eq
                br_if 1 (;@5;)
              end
              loop  ;; label = @6
                local.get 3
                i32.const 12
                i32.sub
                local.tee 3
                i32.load
                if  ;; label = @7
                  local.get 3
                  i32.const 0
                  i32.store
                end
                local.get 3
                local.get 9
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 15
            call $free
          end
          local.get 7
          i64.const 0
          i64.store align=4
        end
        local.get 7
        i32.load offset=8
        local.set 9
        local.get 7
        i32.const 0
        i32.store offset=8
        local.get 9
        if  ;; label = @3
          block  ;; label = @4
            local.get 9
            i32.const 4
            i32.sub
            local.tee 14
            i32.load
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 9
            local.get 2
            i32.const 12
            i32.mul
            local.tee 2
            i32.add
            local.set 3
            local.get 2
            i32.const 12
            i32.sub
            local.tee 4
            i32.const 12
            i32.div_u
            local.set 2
            local.get 4
            i32.const 36
            i32.ge_u
            if  ;; label = @5
              local.get 3
              i32.const 48
              i32.sub
              local.set 15
              local.get 3
              i32.const 36
              i32.sub
              local.set 16
              local.get 3
              i32.const 24
              i32.sub
              local.set 17
              local.get 3
              i32.const 12
              i32.sub
              local.set 18
              local.get 3
              local.get 2
              i32.const 1
              i32.add
              local.tee 19
              i32.const 1073741820
              i32.and
              local.tee 11
              i32.const -12
              i32.mul
              i32.add
              local.set 3
              i32.const 0
              local.set 2
              loop  ;; label = @6
                local.get 15
                local.get 2
                i32.const -12
                i32.mul
                local.tee 4
                i32.add
                local.tee 10
                local.get 4
                local.get 16
                i32.add
                local.tee 12
                local.get 4
                local.get 17
                i32.add
                local.tee 13
                local.get 4
                local.get 18
                i32.add
                local.tee 4
                v128.load32_zero
                v128.load32_lane 1
                v128.load32_lane 2
                v128.load32_lane 3
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                i32x4.ne
                local.tee 23
                i32x4.extract_lane 0
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 4
                  i32.const 0
                  i32.store
                end
                local.get 23
                i32x4.extract_lane 1
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 13
                  i32.const 0
                  i32.store
                end
                local.get 23
                i32x4.extract_lane 2
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 12
                  i32.const 0
                  i32.store
                end
                local.get 23
                i32x4.extract_lane 3
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 10
                  i32.const 0
                  i32.store
                end
                local.get 2
                i32.const 4
                i32.add
                local.tee 2
                local.get 11
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 11
              local.get 19
              i32.eq
              br_if 1 (;@4;)
            end
            loop  ;; label = @5
              local.get 3
              i32.const 12
              i32.sub
              local.tee 3
              i32.load
              if  ;; label = @6
                local.get 3
                i32.const 0
                i32.store
              end
              local.get 3
              local.get 9
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 14
          call $free
        end
        i32.const 1870700
        i32.const 257
        i32.store16 align=1
      end
      local.get 8
      local.get 5
      i32.const 0
      call $fn_250
      local.set 2
      block  ;; label = @2
        i32.const 1870692
        i32.load
        local.tee 10
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        i32.const 1
        local.get 2
        local.get 2
        i32.const 1
        i32.le_u
        select
        local.tee 12
        local.get 10
        i32.const 1
        i32.sub
        i32.and
        local.set 3
        i32.const 1870696
        i32.load
        local.set 13
        loop  ;; label = @3
          local.get 13
          local.get 3
          i32.const 12
          i32.mul
          i32.add
          local.tee 4
          i32.load
          local.tee 2
          i32.eqz
          br_if 1 (;@2;)
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              local.get 12
              i32.ne
              br_if 0 (;@5;)
              local.get 22
              local.get 4
              i64.load offset=4 align=4
              local.tee 21
              i64.const 32
              i64.shr_u
              i64.ne
              br_if 0 (;@5;)
              local.get 8
              local.get 21
              i32.wrap_i64
              local.get 5
              call $fn_219
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 3
            local.get 10
            i32.const 0
            local.get 3
            i32.const 0
            i32.le_s
            select
            i32.add
            i32.const 1
            i32.sub
            local.set 3
            local.get 20
            i32.const 1
            i32.add
            local.tee 20
            local.get 10
            i32.ne
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
        end
        block  ;; label = @3
          local.get 0
          i32.load8_u offset=152
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load8_u offset=166
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=148
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 0
            i32.load offset=32
            local.tee 5
            i32.const 115965
            local.get 5
            i32.load
            i32.load offset=8
            call_indirect (type 2)
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            local.get 0
            i32.load offset=148
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.load offset=32
        local.tee 5
        i32.const 70200
        i32.const 12
        local.get 5
        i32.load
        i32.load offset=12
        call_indirect (type 4)
        local.get 0
        i32.const 0
        i32.store8 offset=152
      end
      local.get 1
      i64.load align=4
      local.tee 21
      i64.const 4294967296
      i64.lt_u
      br_if 0 (;@1;)
      local.get 21
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      local.set 2
      local.get 21
      i32.wrap_i64
      local.set 5
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=152
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=166
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=148
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        i32.const 0
        local.set 3
        loop  ;; label = @3
          local.get 0
          i32.load offset=32
          local.tee 1
          i32.const 115965
          local.get 1
          i32.load
          i32.load offset=8
          call_indirect (type 2)
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          local.get 0
          i32.load offset=148
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load offset=32
      local.tee 1
      local.get 5
      local.get 2
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 4)
      local.get 0
      i32.const 0
      i32.store8 offset=152
    end
    local.get 6
    i32.const 144
    i32.add
    global.set 0)
  ;; Function 674
  ;; Public source: DefaultGeoProc::Impl::~Impl() | src/gpu/ganesh/GrDefaultGeoProcFactory.cpp | match: exact
  ;; Initial table slot: 7379, 7430, 7452, 7470, 7488, 7528, 7549, 7674, 7718, 7886, 7954, 8328, 8335, 8365, 8378, 8381, 8435, 8438, 8441, 8450
  (func $fn_674 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.const 1839628
    i32.store
    local.get 0
    i32.load offset=12
    local.tee 1
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        i32.load
        local.get 1
        i32.const 48
        i32.add
        call $fn_209
        drop
        local.get 1
        i32.const 44
        i32.add
        call $fn_209
        drop
        local.get 1
        i32.const 40
        i32.add
        call $fn_209
        drop
        local.get 1
        call $free
        local.tee 1
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load offset=4
    local.set 2
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 2
    if  ;; label = @1
      local.get 0
      i32.load offset=8
      drop
      local.get 2
      call $free
    end
    local.get 0
    call $free)
  ;; Function 675
  ;; Public source: GrMatrixEffect::Make(SkMatrix const&, std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>) | src/gpu/ganesh/effects/GrMatrixEffect.cpp | match: close
  (func $fn_675 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=4
        i32.const 36
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        i32.const 44
        i32.add
        local.set 4
        local.get 1
        i32.load offset=80
        local.tee 2
        i32.const 192
        i32.and
        i32.const 128
        i32.eq
        if  ;; label = @3
          local.get 1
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
          local.tee 2
          i32.store offset=80
        end
        local.get 2
        i32.const 8
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.load offset=36
          local.tee 2
          i32.const 192
          i32.and
          i32.const 128
          i32.eq
          if  ;; label = @4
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
          local.get 2
          i32.const 8
          i32.and
          br_if 1 (;@2;)
        end
        local.get 4
        local.get 0
        call $via_picture_recorder_finish_589
        br 1 (;@1;)
      end
      i32.const 84
      call $fn_357
      local.set 2
      local.get 3
      local.get 0
      i64.load offset=32 align=4
      i64.store offset=48
      local.get 3
      local.get 0
      v128.load offset=16 align=4
      v128.store offset=32 align=8
      local.get 3
      local.get 0
      v128.load align=4
      v128.store offset=16 align=8
      local.get 1
      i32.load offset=32
      local.set 0
      local.get 2
      local.get 2
      i32.const 8
      i32.add
      i32.store offset=16
      local.get 2
      i32.const 36
      i32.store offset=4
      local.get 2
      i32.const 0
      i32.store8 offset=40
      local.get 2
      i32.const 0
      i32.store offset=36
      local.get 2
      i32.const 0
      i32.store offset=28
      local.get 2
      i64.const 17179869184
      i64.store offset=20 align=4
      local.get 2
      i32.const 1838048
      i32.store
      local.get 2
      local.get 0
      i32.const 7
      i32.and
      i32.store offset=32
      local.get 2
      local.get 3
      v128.load offset=40 align=8
      v128.store offset=68 align=4
      local.get 2
      local.get 3
      v128.load offset=24 align=8
      v128.store offset=52 align=4
      local.get 2
      local.get 3
      i64.load offset=16
      i64.store offset=44 align=4
      local.get 3
      i32.load offset=52
      local.tee 0
      i32.const 192
      i32.and
      i32.const 128
      i32.eq
      if  ;; label = @2
        local.get 3
        i32.const 15
        i32.const 15
        i32.const 15
        i32.const 192
        local.get 3
        f32.load offset=48
        f32.const 0x1p+0 (;=1;)
        f32.ne
        select
        local.get 3
        f32.load offset=44
        f32.const 0x0p+0 (;=0;)
        f32.ne
        select
        local.get 3
        f32.load offset=40
        f32.const 0x0p+0 (;=0;)
        f32.ne
        select
        local.tee 0
        i32.store offset=52
      end
      local.get 3
      i32.const 2
      i32.store offset=56
      local.get 3
      local.get 0
      i32.const 3
      i32.shr_u
      i32.const 1
      i32.and
      i32.store8 offset=60
      local.get 3
      local.get 3
      i64.load offset=56 align=4
      i64.store offset=8
      local.get 2
      local.get 1
      local.get 3
      i32.const 8
      i32.add
      call $fn_465
      local.get 2
      local.set 1
    end
    local.get 3
    i32.const -64
    i32.sub
    global.set 0
    local.get 1)
  ;; Function 676
  ;; Public source: GrProcessor::operator delete(void*) | src/gpu/ganesh/GrProcessor.cpp | match: likely
  (func $fn_676 (type 0) (param i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    i32.const 1868408
    i32.const 1
    i32.atomic.rmw8.xchg_u
    i32.const 1
    i32.and
    if  ;; label = @1
      i32.const 1868408
      call $fn_435
    end
    block  ;; label = @1
      i32.const 1868416
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1868416
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      call $fn_2835
      local.set 1
      local.get 2
      i32.const 0
      i32.store offset=12
      local.get 2
      i32.const 12
      i32.add
      call $fn_2834
      i32.const 1868412
      local.get 1
      i32.store
      i32.const 1868416
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1868412
    i32.load
    local.set 3
    block  ;; label = @1
      local.get 0
      i32.const 8
      i32.sub
      local.tee 1
      local.get 1
      i32.load
      local.tee 4
      i32.sub
      i32.const -8
      i32.and
      local.tee 0
      i32.load offset=16
      local.tee 5
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 3
        local.get 0
        call $fn_1215
        br 1 (;@1;)
      end
      local.get 0
      local.get 5
      i32.const 1
      i32.sub
      i32.store offset=16
      local.get 0
      i32.load offset=12
      local.get 1
      i32.load offset=4
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 4
        i32.store offset=12
      end
    end
    i32.const 1868408
    i32.const 0
    i32.atomic.store8
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 677
  ;; Public source: bool hb_hashmap_t<unsigned int, unsigned int, false>::set_with_hash<unsigned int const&, unsigned int>(unsigned int const&, unsigned int, unsigned int&&, bool) | third_party/externals/harfbuzz/src/hb-subset-cff2.cc | match: exact
  (func $fn_677 (type 8) (param i32 i32 i32 i32) (result i32)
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
        call $fn_770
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
      local.get 3
      i32.load
      local.set 1
      local.get 2
      local.get 9
      i32.const 2
      i32.shl
      i32.const 3
      i32.or
      i32.store offset=4
      local.get 2
      local.get 1
      i32.store offset=8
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
      call $fn_770
      drop
    end
    local.get 4)
  ;; Function 678
  ;; Public source: hb_iter_t<hb_filter_iter_t<hb_zip_iter_t<OT::Layout::Common::Coverage::iter_t, hb_array_t<OT::Layout::GPOS_impl::EntryExitRecord const>>, hb_set_t const&, $_9 const&, (void*)0>, hb_pair_t<unsigned int, OT::Layout::GPOS_impl::EntryExitRecord const&>>::operator++() & | third_party/externals/harfbuzz/src/hb-subset-table-layout.cc | match: close
  (func $fn_678 (type 1) (param i32) (result i32)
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
        i32.const 4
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
  ;; Function 679
  ;; Public source: TrellisQuantizeBlock | third_party/externals/libwebp/src/enc/quant_enc.c | match: close
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_679 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64)
    global.get 0
    i32.const 192
    i32.sub
    local.tee 11
    global.set 0
    i32.const -1
    i32.const 0
    local.get 4
    select
    local.set 7
    local.get 0
    local.get 4
    i32.const 264
    i32.mul
    i32.add
    i32.const 3420
    i32.add
    local.tee 19
    local.get 4
    i32.eqz
    local.tee 15
    i32.const 827632
    i32.add
    i32.load8_u
    i32.const 33
    i32.mul
    i32.add
    local.get 3
    i32.const 11
    i32.mul
    i32.add
    i32.load8_u
    local.set 12
    local.get 0
    local.get 4
    i32.const 192
    i32.mul
    i32.add
    i32.const 21756
    i32.add
    local.set 20
    local.get 5
    i32.load16_u offset=2
    local.tee 0
    local.get 0
    i32.mul
    i32.const 2
    i32.shr_u
    local.set 16
    local.get 11
    i32.const 32
    i32.add
    local.set 8
    i32.const 15
    local.set 0
    block  ;; label = @1
      loop  ;; label = @2
        local.get 1
        local.get 0
        i32.const 830736
        i32.add
        i32.load8_u
        i32.const 1
        i32.shl
        i32.add
        i32.load16_s
        local.tee 13
        local.get 13
        i32.mul
        local.get 16
        i32.gt_u
        br_if 1 (;@1;)
        local.get 0
        local.get 15
        i32.gt_u
        local.get 0
        i32.const 1
        i32.sub
        local.set 0
        br_if 0 (;@2;)
      end
      local.get 7
      local.set 0
    end
    local.get 20
    local.get 15
    i32.const 12
    i32.mul
    i32.add
    local.get 3
    i32.const 2
    i32.shl
    i32.add
    i32.load
    local.set 7
    local.get 12
    i32.const 1
    i32.shl
    i32.const 823024
    i32.add
    i64.load16_u
    local.set 34
    local.get 6
    i64.extend_i32_s
    local.set 35
    local.get 3
    i32.eqz
    if  ;; label = @1
      local.get 12
      i32.const 255
      i32.xor
      i32.const 1
      i32.shl
      i32.const 823024
      i32.add
      i64.load16_u
      local.get 35
      i64.mul
      local.set 33
    end
    local.get 11
    local.get 7
    i32.store offset=24
    local.get 11
    local.get 33
    i64.store offset=16
    local.get 11
    local.get 7
    i32.store offset=8
    local.get 11
    local.get 33
    i64.store
    block  ;; label = @1
      local.get 0
      local.get 0
      i32.const 15
      i32.lt_s
      i32.add
      local.tee 25
      local.get 15
      i32.lt_s
      if  ;; label = @2
        i32.const 255
        local.set 16
        i32.const -1
        local.set 7
        i32.const -1
        local.set 13
        br 1 (;@1;)
      end
      local.get 34
      local.get 35
      i64.mul
      local.set 34
      local.get 5
      i32.const 192
      i32.add
      local.set 26
      local.get 5
      i32.const 32
      i32.add
      local.set 27
      i32.const -1
      local.set 16
      local.get 11
      local.set 3
      i32.const -1
      local.set 13
      i32.const -1
      local.set 7
      local.get 15
      local.set 6
      loop  ;; label = @2
        local.get 8
        local.set 12
        local.get 3
        local.set 8
        local.get 5
        local.get 6
        local.tee 0
        i32.const 830736
        i32.add
        i32.load8_u
        i32.const 1
        i32.shl
        local.tee 3
        i32.add
        i32.load16_u
        local.set 21
        local.get 12
        local.get 20
        local.get 0
        i32.const 1
        i32.add
        local.tee 6
        i32.const 12
        i32.mul
        i32.add
        local.tee 28
        i32.const 2
        local.get 3
        local.get 26
        i32.add
        i32.load16_u
        local.get 1
        local.get 3
        i32.add
        i32.load16_s
        local.tee 9
        local.get 9
        i32.const 31
        i32.shr_s
        local.tee 10
        i32.xor
        local.get 10
        i32.sub
        i32.add
        local.tee 17
        local.get 3
        local.get 27
        i32.add
        i32.load16_u
        i32.mul
        local.tee 18
        i32.const 17
        i32.shr_u
        local.tee 10
        local.get 10
        i32.const 2
        i32.ge_u
        select
        local.tee 29
        i32.const 2
        i32.shl
        i32.add
        i32.load
        i32.store offset=8
        i32.const 2047
        local.get 18
        i32.const 65536
        i32.add
        i32.const 17
        i32.shr_u
        local.tee 14
        local.get 14
        i32.const 2047
        i32.ge_u
        select
        local.set 30
        local.get 3
        i32.const 830752
        i32.add
        local.set 22
        local.get 17
        i32.const 1
        i32.shl
        local.set 17
        local.get 9
        i32.const 32768
        i32.and
        i32.const 15
        i32.shr_u
        local.set 23
        local.get 6
        i32.const 827632
        i32.add
        i32.load8_u
        local.set 24
        block  ;; label = @3
          i32.const 2047
          local.get 10
          local.get 10
          i32.const 2047
          i32.ge_u
          select
          local.tee 9
          local.get 14
          i32.gt_u
          if  ;; label = @4
            i64.const 36028797018963967
            local.set 33
            local.get 12
            i64.const 36028797018963967
            i64.store
            br 1 (;@3;)
          end
          i32.const 67
          local.get 10
          local.get 10
          i32.const 67
          i32.ge_u
          select
          i32.const 1
          i32.shl
          local.tee 3
          local.get 8
          i32.load offset=24
          i32.add
          i32.load16_u
          local.set 14
          local.get 8
          i32.load offset=8
          local.get 3
          i32.add
          i32.load16_u
          local.set 31
          local.get 8
          i64.load offset=16
          local.set 32
          local.get 11
          i32.const -64
          i32.sub
          local.get 0
          i32.const 3
          i32.shl
          i32.add
          local.tee 3
          local.get 9
          i32.store16 offset=2
          local.get 3
          local.get 23
          i32.store8 offset=1
          local.get 3
          local.get 32
          local.get 14
          local.get 9
          i32.const 1
          i32.shl
          i32.const 823536
          i32.add
          i32.load16_u
          local.tee 3
          i32.add
          i64.extend_i32_u
          local.get 35
          i64.mul
          i64.add
          local.tee 32
          local.get 3
          local.get 31
          i32.add
          i64.extend_i32_u
          local.get 35
          i64.mul
          local.get 33
          i64.add
          local.tee 33
          i64.lt_s
          local.tee 3
          i32.store8
          local.get 12
          local.get 22
          i32.load16_u
          local.get 9
          local.get 21
          i32.mul
          local.tee 14
          local.get 17
          i32.sub
          local.get 14
          i32.mul
          i32.mul
          i64.extend_i32_s
          i64.const 8
          i64.shl
          local.get 32
          local.get 33
          local.get 3
          select
          i64.add
          local.tee 33
          i64.store
          local.get 18
          i32.const 131072
          i32.lt_u
          br_if 0 (;@3;)
          local.get 33
          local.get 34
          i64.ge_s
          br_if 0 (;@3;)
          i64.const 0
          local.set 32
          local.get 0
          i32.const 14
          i32.le_u
          if (result i64)  ;; label = @4
            local.get 19
            local.get 24
            i32.const 33
            i32.mul
            i32.add
            local.get 29
            i32.const 11
            i32.mul
            i32.add
            i32.load8_u
            i32.const 1
            i32.shl
            i32.const 823024
            i32.add
            i64.load16_u
          else
            i64.const 0
          end
          local.get 35
          i64.mul
          local.get 33
          i64.add
          local.tee 32
          local.get 34
          i64.ge_s
          br_if 0 (;@3;)
          i32.const 0
          local.set 13
          local.get 32
          local.set 34
          local.get 0
          local.set 7
          local.get 3
          local.set 16
        end
        local.get 12
        local.get 28
        i32.const 2
        local.get 9
        i32.const 1
        i32.add
        local.tee 9
        local.get 9
        i32.const 2
        i32.ge_u
        select
        local.tee 18
        i32.const 2
        i32.shl
        i32.add
        i32.load
        i32.store offset=24
        block  ;; label = @3
          local.get 10
          local.get 30
          i32.lt_u
          if  ;; label = @4
            i32.const 67
            local.get 9
            local.get 9
            i32.const 67
            i32.ge_u
            select
            i32.const 1
            i32.shl
            local.tee 3
            local.get 8
            i32.load offset=24
            i32.add
            i32.load16_u
            local.set 10
            local.get 8
            i32.load offset=8
            local.get 3
            i32.add
            i32.load16_u
            local.set 14
            local.get 8
            i64.load offset=16
            local.set 32
            local.get 8
            i64.load
            local.set 36
            local.get 11
            i32.const -64
            i32.sub
            local.get 0
            i32.const 3
            i32.shl
            i32.add
            local.tee 3
            local.get 9
            i32.store16 offset=6
            local.get 3
            local.get 23
            i32.store8 offset=5
            local.get 3
            local.get 32
            local.get 10
            local.get 9
            i32.const 1
            i32.shl
            i32.const 823536
            i32.add
            i32.load16_u
            local.tee 3
            i32.add
            i64.extend_i32_u
            local.get 35
            i64.mul
            i64.add
            local.tee 32
            local.get 36
            local.get 3
            local.get 14
            i32.add
            i64.extend_i32_u
            local.get 35
            i64.mul
            i64.add
            local.tee 36
            i64.lt_s
            local.tee 3
            i32.store8 offset=4
            local.get 12
            local.get 22
            i32.load16_u
            local.get 9
            local.get 21
            i32.mul
            local.tee 10
            local.get 17
            i32.sub
            local.get 10
            i32.mul
            i32.mul
            i64.extend_i32_s
            i64.const 8
            i64.shl
            local.get 32
            local.get 36
            local.get 3
            select
            i64.add
            local.tee 32
            i64.store offset=16
            local.get 32
            local.get 34
            i64.ge_s
            br_if 1 (;@3;)
            i64.const 0
            local.set 36
            local.get 0
            i32.const 14
            i32.le_u
            if (result i64)  ;; label = @5
              local.get 19
              local.get 24
              i32.const 33
              i32.mul
              i32.add
              local.get 18
              i32.const 11
              i32.mul
              i32.add
              i32.load8_u
              i32.const 1
              i32.shl
              i32.const 823024
              i32.add
              i64.load16_u
            else
              i64.const 0
            end
            local.get 35
            i64.mul
            local.get 32
            i64.add
            local.tee 32
            local.get 34
            i64.ge_s
            br_if 1 (;@3;)
            i32.const 1
            local.set 13
            local.get 32
            local.set 34
            local.get 0
            local.set 7
            local.get 3
            local.set 16
            br 1 (;@3;)
          end
          local.get 12
          i64.const 36028797018963967
          i64.store offset=16
        end
        local.get 12
        local.set 3
        local.get 0
        local.get 25
        i32.ne
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 4
      i32.eqz
      if  ;; label = @2
        local.get 1
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=2 align=2
        local.get 1
        i64.const 0
        i64.store offset=24 align=2
        local.get 1
        i64.const 0
        i64.store offset=18 align=2
        local.get 2
        i64.const 0
        i64.store offset=24 align=2
        local.get 2
        i64.const 0
        i64.store offset=18 align=2
        local.get 2
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=2 align=2
        br 1 (;@1;)
      end
      local.get 1
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=2
      local.get 1
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=16 align=2
      local.get 2
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=16 align=2
      local.get 2
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=2
    end
    block (result i32)  ;; label = @1
      i32.const 0
      local.get 7
      i32.const -1
      i32.eq
      br_if 0 (;@1;)
      drop
      local.get 11
      i32.const -64
      i32.sub
      local.get 7
      i32.const 3
      i32.shl
      i32.add
      local.get 13
      i32.const 2
      i32.shl
      i32.add
      local.get 16
      i32.store8
      i32.const 0
      local.tee 8
      local.get 7
      local.get 15
      i32.lt_s
      br_if 0 (;@1;)
      drop
      loop  ;; label = @2
        local.get 2
        local.get 7
        i32.const 1
        i32.shl
        i32.add
        i32.const 0
        local.get 11
        i32.const -64
        i32.sub
        local.get 7
        i32.const 3
        i32.shl
        i32.add
        local.get 13
        i32.const 2
        i32.shl
        i32.add
        local.tee 0
        i32.load16_s offset=2
        local.tee 3
        i32.sub
        local.get 3
        local.get 0
        i32.load8_u offset=1
        select
        local.tee 4
        i32.store16
        local.get 1
        local.get 7
        i32.const 830736
        i32.add
        i32.load8_u
        i32.const 1
        i32.shl
        local.tee 6
        i32.add
        local.get 5
        local.get 6
        i32.add
        i32.load16_u
        local.get 4
        i32.mul
        i32.store16
        local.get 3
        local.get 8
        i32.or
        local.set 8
        local.get 0
        i32.load8_s
        local.set 13
        local.get 7
        local.get 15
        i32.gt_s
        local.get 7
        i32.const 1
        i32.sub
        local.set 7
        br_if 0 (;@2;)
      end
      local.get 8
      i32.const 0
      i32.ne
    end
    local.get 11
    i32.const 192
    i32.add
    global.set 0)
  ;; Function 680
  ;; Public source: SkEncodedInfo::Make(int, int, SkEncodedInfo::Color, SkEncodedInfo::Alpha, int, std::__2::unique_ptr<SkCodecs::ColorProfile, std::__2::default_delete<SkCodecs::ColorProfile>>, int) | src/codec/SkEncodedInfo.cpp | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_680 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i64 v128 v128 v128 f32)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 8
    global.set 0
    local.get 8
    i32.const 12
    i32.add
    i32.const 0
    i32.const 116
    memory.fill
    local.get 0
    local.get 6
    i32.store offset=20
    local.get 0
    local.get 7
    i32.store8 offset=17
    local.get 0
    local.get 5
    i32.store8 offset=16
    local.get 0
    local.get 4
    i32.store offset=12
    local.get 0
    local.get 3
    i32.store offset=8
    local.get 0
    local.get 2
    i32.store offset=4
    local.get 0
    local.get 1
    i32.store
    local.get 8
    i64.load offset=57 align=1
    local.set 9
    local.get 8
    v128.load offset=44 align=4
    local.set 10
    local.get 8
    v128.load offset=28 align=4
    local.set 11
    local.get 8
    v128.load offset=12 align=4
    local.set 12
    local.get 0
    i32.const 0
    i32.store8 offset=136
    local.get 0
    i32.const 0
    i32.store8 offset=80
    local.get 0
    local.get 12
    v128.store offset=24 align=4
    local.get 0
    local.get 11
    v128.store offset=40 align=4
    local.get 0
    local.get 10
    v128.store offset=56 align=4
    local.get 0
    local.get 9
    i64.store offset=69 align=1
    i32.const 1
    local.set 6
    block  ;; label = @1
      local.get 8
      i32.load8_u offset=124
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 8
      f32.load offset=68
      local.set 13
      local.get 0
      i32.const 0
      i32.store8 offset=132
      local.get 0
      i32.const 0
      i32.store8 offset=84
      local.get 0
      local.get 13
      f32.store offset=80
      local.get 8
      i32.load8_u offset=120
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 8
        v128.load offset=72 align=4
        v128.store offset=84 align=4
        local.get 0
        local.get 8
        i32.load offset=104
        i32.store offset=116
        local.get 0
        local.get 8
        v128.load offset=88 align=4
        v128.store offset=100 align=4
        local.get 0
        i32.const 0
        i32.store offset=128
        local.get 0
        i64.const 0
        i64.store offset=120 align=4
        local.get 0
        i32.const 120
        i32.add
        local.get 8
        i32.load offset=108
        local.tee 1
        local.get 8
        i32.load offset=112
        local.tee 2
        local.get 2
        local.get 1
        i32.sub
        i32.const 40
        i32.div_s
        call $via_image_encode_to_bytes_3082
        local.get 0
        i32.const 1
        i32.store8 offset=132
        local.get 8
        i32.load8_u offset=124
        local.set 6
      end
      local.get 0
      i32.const 1
      i32.store8 offset=136
      local.get 6
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      i32.load8_u offset=120
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      i32.load offset=108
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.tee 6
      local.get 8
      i32.load offset=112
      local.tee 0
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          local.get 0
          i32.const 12
          i32.sub
          i32.load
          local.tee 2
          if  ;; label = @4
            local.get 0
            i32.const 8
            i32.sub
            local.get 2
            i32.store
            local.get 0
            i32.const 4
            i32.sub
            i32.load
            drop
            local.get 2
            call $free
          end
          local.get 1
          local.get 0
          i32.const 40
          i32.sub
          local.tee 0
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 8
        i32.load offset=108
        local.set 6
      end
      local.get 8
      local.get 1
      i32.store offset=112
      local.get 8
      i32.load offset=116
      drop
      local.get 6
      call $free
    end
    local.get 8
    i32.const 128
    i32.add
    global.set 0)
  ;; Function 681
  ;; Public source: OT::CFFIndex<OT::NumType<true, unsigned int, 4u>>::operator[](unsigned int) const | third_party/externals/harfbuzz/src/OT/Var/VARC/VARC.cc (shared by several files) | match: close
  (func $fn_681 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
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
      local.get 2
      i32.le_u
      if  ;; label = @2
        br 1 (;@1;)
      end
      local.get 1
      i32.const 5
      i32.add
      local.set 3
      block  ;; label = @2
        block (result i32)  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  i32.load8_u offset=4
                  local.tee 7
                  i32.const 1
                  i32.sub
                  local.tee 8
                  br_table 0 (;@7;) 1 (;@6;) 2 (;@5;) 3 (;@4;) 5 (;@2;)
                end
                local.get 2
                local.get 3
                i32.add
                local.tee 2
                i32.load8_u offset=1
                local.set 4
                local.get 2
                i32.load8_u
                br 3 (;@3;)
              end
              local.get 3
              local.get 2
              i32.const 1
              i32.shl
              i32.add
              local.tee 2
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
              local.set 4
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
              br 2 (;@3;)
            end
            local.get 3
            local.get 2
            i32.const 3
            i32.mul
            i32.add
            local.tee 2
            i32.load8_u offset=4
            i32.const 8
            i32.shl
            local.get 2
            i32.load8_u offset=3
            i32.const 16
            i32.shl
            i32.or
            local.get 2
            i32.load8_u offset=5
            i32.or
            local.set 4
            local.get 2
            i32.load8_u offset=2
            local.get 2
            i32.load8_u offset=1
            i32.const 8
            i32.shl
            local.get 2
            i32.load8_u
            i32.const 16
            i32.shl
            i32.or
            i32.or
            br 1 (;@3;)
          end
          local.get 3
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          local.tee 5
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
          local.set 4
          local.get 5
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
        end
        local.set 5
        local.get 4
        local.get 5
        i32.lt_u
        br_if 1 (;@1;)
      end
      local.get 1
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
      local.set 2
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 8
                br_table 0 (;@6;) 1 (;@5;) 2 (;@4;) 3 (;@3;) 4 (;@2;)
              end
              local.get 2
              local.get 3
              i32.add
              i32.load8_u
              local.set 6
              br 3 (;@2;)
            end
            local.get 3
            local.get 2
            i32.const 1
            i32.shl
            i32.add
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
            local.set 6
            br 2 (;@2;)
          end
          local.get 3
          local.get 2
          i32.const 3
          i32.mul
          i32.add
          local.tee 3
          i32.load8_u offset=1
          i32.const 8
          i32.shl
          local.get 3
          i32.load8_u
          i32.const 16
          i32.shl
          i32.or
          local.get 3
          i32.load8_u offset=2
          i32.or
          local.set 6
          br 1 (;@2;)
        end
        local.get 3
        local.get 2
        i32.const 2
        i32.shl
        i32.add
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
        local.set 6
      end
      block  ;; label = @2
        local.get 4
        local.get 6
        i32.le_u
        br_if 0 (;@2;)
        br 1 (;@1;)
      end
      local.get 0
      i32.const 0
      i32.store offset=8
      local.get 0
      local.get 4
      local.get 5
      i32.sub
      i32.store offset=4
      local.get 0
      local.get 1
      i32.const 4
      i32.add
      local.get 2
      i32.const 1
      i32.add
      local.get 7
      i32.mul
      i32.add
      local.get 5
      i32.add
      i32.store
      return
    end
    local.get 0
    i64.const 0
    i64.store align=4
    local.get 0
    i32.const 0
    i32.store offset=8)
  ;; Function 682
  ;; Public source: icu::ReorderingBuffer::appendZeroCC(char16_t const*, char16_t const*, UErrorCode&) | third_party/externals/icu/source/common/normalizer2impl.cpp | match: exact
  (func $fn_682 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    local.get 2
    i32.ne
    if  ;; label = @1
      block  ;; label = @2
        local.get 2
        local.get 1
        i32.sub
        local.tee 6
        i32.const 1
        i32.shr_s
        local.tee 2
        local.get 0
        i32.load offset=20
        i32.le_s
        if  ;; label = @3
          local.get 0
          i32.load offset=16
          local.set 3
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=12
        local.set 7
        local.get 0
        i32.load offset=4
        local.get 0
        i32.load offset=16
        local.get 0
        i32.load offset=8
        local.tee 8
        i32.sub
        local.tee 9
        i32.const 1
        i32.shr_s
        local.tee 5
        call $fn_820
        local.get 0
        local.get 0
        i32.load offset=4
        local.tee 4
        i32.const 256
        local.get 2
        local.get 5
        i32.add
        local.tee 10
        i32.const 58
        local.get 4
        i32.load offset=12
        i32.const 1
        i32.shl
        local.get 4
        i32.load16_u offset=4
        i32.const 2
        i32.and
        select
        local.tee 4
        local.get 4
        local.get 10
        i32.lt_s
        select
        local.tee 4
        local.get 4
        i32.const 256
        i32.le_s
        select
        call $fn_958
        local.tee 4
        i32.store offset=8
        local.get 4
        i32.eqz
        if  ;; label = @3
          local.get 3
          i32.const 7
          i32.store
          i32.const 0
          return
        end
        local.get 0
        local.get 4
        local.get 9
        i32.add
        local.tee 3
        i32.store offset=16
        local.get 0
        local.get 4
        local.get 7
        local.get 8
        i32.sub
        i32.add
        i32.store offset=12
        local.get 0
        i32.const 29
        local.get 0
        i32.load offset=4
        local.tee 4
        i32.load offset=12
        local.get 4
        i32.load16_u offset=4
        i32.const 2
        i32.and
        select
        local.get 5
        i32.sub
        i32.store offset=20
      end
      block  ;; label = @2
        local.get 2
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 2
        i32.const 1
        i32.shl
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 1
        local.get 4
        memory.copy
      end
      local.get 0
      i32.const 0
      i32.store8 offset=24
      local.get 0
      local.get 0
      i32.load offset=16
      local.get 6
      i32.add
      local.tee 1
      i32.store offset=16
      local.get 0
      local.get 0
      i32.load offset=20
      local.get 2
      i32.sub
      i32.store offset=20
      local.get 0
      local.get 1
      i32.store offset=12
    end
    i32.const 1)
  ;; Function 683
  (func $fn_683 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32)
    block  ;; label = @1
      i32.const 1114111
      local.get 1
      local.get 1
      i32.const 1114111
      i32.ge_u
      select
      i32.const 0
      local.get 1
      i32.const 0
      i32.ge_s
      select
      local.tee 3
      local.get 0
      i32.load offset=8
      local.tee 4
      i32.load
      i32.ge_s
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        local.tee 1
        i32.const 1
        i32.sub
        local.set 2
        block  ;; label = @3
          local.get 1
          i32.const 2
          i32.lt_s
          br_if 0 (;@3;)
          local.get 1
          i32.const 2
          i32.eq
          br_if 0 (;@3;)
          local.get 3
          local.get 4
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          i32.const 8
          i32.sub
          i32.load
          i32.ge_s
          br_if 0 (;@3;)
          local.get 2
          i32.const 1
          i32.shr_u
          local.set 1
          loop  ;; label = @4
            local.get 5
            local.get 1
            local.get 3
            local.get 4
            local.get 1
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.lt_s
            local.tee 6
            select
            local.tee 5
            local.get 5
            local.get 1
            local.get 2
            local.get 6
            select
            local.tee 2
            i32.add
            i32.const 1
            i32.shr_u
            local.tee 1
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 2
        i32.const 1
        i32.and
        br_if 1 (;@1;)
      end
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
        local.get 4
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        local.tee 1
        i32.load
        i32.const 1
        i32.sub
        local.get 3
        i32.eq
        if  ;; label = @3
          local.get 1
          local.get 3
          i32.store
          local.get 3
          i32.const 1114111
          i32.eq
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load offset=16
            i32.const 1
            i32.add
            call $fn_1475
            i32.eqz
            br_if 3 (;@1;)
            local.get 0
            local.get 0
            i32.load offset=16
            local.tee 1
            i32.const 1
            i32.add
            i32.store offset=16
            local.get 0
            i32.load offset=8
            local.tee 4
            local.get 1
            i32.const 2
            i32.shl
            i32.add
            i32.const 1114112
            i32.store
          end
          local.get 2
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          local.get 3
          local.get 4
          local.get 2
          i32.const 2
          i32.shl
          local.tee 2
          i32.add
          local.tee 1
          i32.const 4
          i32.sub
          local.tee 5
          i32.load
          i32.ne
          br_if 1 (;@2;)
          local.get 0
          local.get 1
          i32.const 4
          i32.add
          local.tee 3
          local.get 4
          local.get 0
          i32.load offset=16
          local.tee 1
          i32.const 2
          i32.shl
          i32.add
          i32.lt_u
          if (result i32)  ;; label = @4
            local.get 2
            local.get 4
            i32.add
            local.tee 2
            i32.const 8
            i32.add
            local.tee 6
            local.get 1
            i32.const 2
            i32.shl
            local.get 4
            i32.add
            local.tee 1
            local.get 1
            local.get 6
            i32.lt_u
            select
            local.get 2
            i32.sub
            i32.const 5
            i32.sub
            i32.const -4
            i32.and
            i32.const 4
            i32.add
            local.tee 1
            if  ;; label = @5
              local.get 5
              local.get 3
              local.get 1
              memory.copy
            end
            local.get 0
            i32.load offset=16
          else
            local.get 1
          end
          i32.const 2
          i32.sub
          i32.store offset=16
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 2
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 3
          local.get 1
          i32.const 4
          i32.sub
          local.tee 1
          i32.load
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          local.get 3
          i32.const 1
          i32.add
          i32.store
          br 1 (;@2;)
        end
        local.get 0
        local.get 0
        i32.load offset=16
        i32.const 2
        i32.add
        call $fn_1475
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        i32.const 2
        i32.shl
        local.set 1
        local.get 0
        i32.load offset=16
        local.get 2
        i32.sub
        i32.const 2
        i32.shl
        local.tee 2
        if  ;; label = @3
          local.get 0
          i32.load offset=8
          local.get 1
          i32.add
          local.tee 4
          i32.const 8
          i32.add
          local.get 4
          local.get 2
          memory.copy
        end
        local.get 0
        i32.load offset=8
        local.get 1
        i32.add
        local.tee 1
        local.get 3
        i32.store
        local.get 1
        local.get 3
        i32.const 1
        i32.add
        i32.store offset=4
        local.get 0
        local.get 0
        i32.load offset=16
        i32.const 2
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
    end)
  ;; Function 684
  ;; Public source: icu::BMPSet::~BMPSet() | match: exact
  ;; Initial table slot: 3800, 3806, 3823, 3885, 3896, 3928, 3951, 3960, 3980, 3992, 4002, 4130, 4132, 4278, 4282, 4286, 4290, 4294, 4318
  (func $fn_684 (type 0) (param i32)
    local.get 0
    call $fn_222)
  ;; Function 685
  (func $fn_685 (type 2) (param i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load16_u offset=4
      local.tee 3
      i32.const 17
      i32.and
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=4
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        block  ;; label = @3
          local.get 3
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
      local.get 0
      local.get 1
      i32.load
      i32.const 0
      local.get 2
      call $fn_372
      drop
    end)
  ;; Function 686
  ;; Public source: SkPaint::setColor(SkRGBA4f<(SkAlphaType)3> const&, SkColorSpace*) | src/core/SkPaint.cpp | match: exact
  ;; Direct callers in the API: pencil_paint_set_color4f, pencil_text_style_set_background_color4f, pencil_text_style_set_foreground_color4f
  (func $fn_686 (type 4) (param i32 i32 i32)
    (local f32 i32 i64)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 12
    i32.add
    local.get 2
    i32.const 3
    call $fn_508
    i32.const 3
    call $fn_428
    local.get 1
    f32.load offset=12
    local.set 3
    local.get 1
    i64.load align=4
    local.set 5
    local.get 0
    local.get 1
    f32.load offset=8
    f32.store offset=32
    local.get 0
    local.get 5
    i64.store offset=24 align=4
    local.get 0
    f32.const 0x1p+0 (;=1;)
    local.get 3
    f32.const 0x0p+0 (;=0;)
    local.get 3
    f32.const 0x0p+0 (;=0;)
    f32.gt
    select
    local.get 3
    f32.const 0x1p+0 (;=1;)
    f32.gt
    select
    f32.store offset=36
    local.get 0
    i32.const 24
    i32.add
    call $fn_629
    local.get 4
    i32.const 144
    i32.add
    global.set 0)
  ;; Function 687
  (func $fn_687 (type 9) (param i32 i32 i32 i32 i32)
    (local i32)
    i32.const 20
    call $allocate_or_abort_207
    local.tee 5
    local.get 2
    i32.store offset=16
    local.get 5
    local.get 1
    i32.store offset=12
    local.get 5
    local.get 4
    i32.store offset=8
    local.get 5
    local.get 3
    i32.store offset=4
    local.get 5
    i32.const 1
    i32.store
    local.get 0
    local.get 5
    i32.store)
  ;; Function 688
  ;; Public source: SkSL::Type::coerceExpression(std::__2::unique_ptr<SkSL::Expression, std::__2::default_delete<SkSL::Expression>>, SkSL::Context const&) const | src/sksl/ir/SkSLType.cpp | match: exact
  (func $fn_688 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 160
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 1
          local.get 2
          call $fn_3431
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=12
          local.tee 4
          local.get 0
          local.get 4
          i32.load
          i32.load offset=28
          call_indirect (type 3)
          if  ;; label = @4
            local.get 1
            local.set 5
            br 2 (;@2;)
          end
          local.get 2
          i32.load offset=4
          local.set 6
          local.get 1
          i32.load offset=4
          local.set 4
          local.get 3
          i32.const 144
          i32.add
          local.get 1
          i32.load offset=12
          local.get 0
          call $fn_923
          block  ;; label = @4
            local.get 3
            i32.load8_u offset=152
            i32.const 1
            i32.ne
            if  ;; label = @5
              local.get 3
              i32.load offset=148
              i32.eqz
              br_if 1 (;@4;)
              local.get 6
              i32.load8_u offset=37
              i32.const 1
              i32.and
              br_if 1 (;@4;)
            end
            local.get 2
            i32.load offset=8
            local.get 3
            local.get 4
            i32.store offset=140
            local.get 0
            local.get 0
            i32.load
            i32.load offset=100
            call_indirect (type 1)
            i64.load offset=12 align=4
            local.tee 7
            i64.const 9223372002495037440
            i64.ge_u
            br_if 3 (;@1;)
            local.get 7
            i64.const 32
            i64.shr_u
            local.tee 8
            i32.wrap_i64
            local.set 2
            block  ;; label = @5
              block  ;; label = @6
                local.get 7
                i64.const 47244640256
                i64.ge_u
                if  ;; label = @7
                  local.get 2
                  i32.const 7
                  i32.or
                  local.tee 4
                  i32.const 1
                  i32.add
                  call $allocate_or_abort_207
                  local.set 0
                  local.get 3
                  local.get 4
                  i32.const 2147483647
                  i32.sub
                  i32.store offset=84
                  local.get 3
                  local.get 0
                  i32.store offset=76
                  local.get 3
                  local.get 2
                  i32.store offset=80
                  br 1 (;@6;)
                end
                local.get 3
                local.get 8
                i64.store8 offset=87
                local.get 3
                i32.const 76
                i32.add
                local.set 0
                local.get 7
                i64.const 4294967296
                i64.lt_u
                br_if 1 (;@5;)
              end
              local.get 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              local.get 7
              i32.wrap_i64
              local.get 2
              memory.copy
            end
            local.get 0
            local.get 2
            i32.add
            i32.const 0
            i32.store8
            local.get 3
            local.get 3
            i32.const 76
            i32.add
            i32.const 113834
            i32.const 10
            call $fn_260
            local.tee 0
            i32.load offset=8
            i32.store offset=96
            local.get 3
            local.get 0
            i64.load align=4
            i64.store offset=88
            local.get 0
            i64.const 0
            i64.store align=4
            local.get 0
            i32.const 0
            i32.store offset=8
            local.get 3
            local.get 3
            i32.const 88
            i32.add
            i32.const 113778
            i32.const 14
            call $fn_212
            local.tee 0
            i32.load offset=8
            i32.store offset=112
            local.get 3
            local.get 0
            i64.load align=4
            i64.store offset=104
            local.get 0
            i64.const 0
            i64.store align=4
            local.get 0
            i32.const 0
            i32.store offset=8
            local.get 1
            i32.load offset=12
            local.tee 0
            local.get 0
            i32.load
            i32.load offset=100
            call_indirect (type 1)
            i64.load offset=12 align=4
            local.tee 7
            i64.const 9223372002495037440
            i64.ge_u
            br_if 3 (;@1;)
            local.get 7
            i64.const 32
            i64.shr_u
            local.tee 8
            i32.wrap_i64
            local.set 2
            block  ;; label = @5
              block  ;; label = @6
                local.get 7
                i64.const 47244640256
                i64.ge_u
                if  ;; label = @7
                  local.get 2
                  i32.const 7
                  i32.or
                  local.tee 4
                  i32.const 1
                  i32.add
                  call $allocate_or_abort_207
                  local.set 0
                  local.get 3
                  local.get 4
                  i32.const 2147483647
                  i32.sub
                  i32.store offset=72
                  local.get 3
                  local.get 0
                  i32.store offset=64
                  local.get 3
                  local.get 2
                  i32.store offset=68
                  br 1 (;@6;)
                end
                local.get 3
                local.get 8
                i64.store8 offset=75
                local.get 3
                i32.const -64
                i32.sub
                local.set 0
                local.get 7
                i64.const 4294967296
                i64.lt_u
                br_if 1 (;@5;)
              end
              local.get 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              local.get 7
              i32.wrap_i64
              local.get 2
              memory.copy
            end
            local.get 0
            local.get 2
            i32.add
            i32.const 0
            i32.store8
            local.get 3
            local.get 3
            i32.const 104
            i32.add
            local.get 3
            i32.load offset=64
            local.get 3
            i32.const -64
            i32.sub
            local.get 3
            i32.load8_s offset=75
            local.tee 0
            i32.const 0
            i32.lt_s
            local.tee 2
            select
            local.get 3
            i32.load offset=68
            local.get 0
            local.get 2
            select
            call $fn_212
            local.tee 0
            i32.load offset=8
            i32.store offset=128
            local.get 3
            local.get 0
            i64.load align=4
            i64.store offset=120
            local.get 0
            i64.const 0
            i64.store align=4
            local.get 0
            i32.const 0
            i32.store offset=8
            local.get 3
            local.get 3
            i32.const 120
            i32.add
            i32.const 113991
            i32.const 1
            call $fn_212
            local.tee 0
            i32.load offset=8
            i32.store offset=152
            local.get 3
            local.get 0
            i64.load align=4
            i64.store offset=144
            local.get 0
            i64.const 0
            i64.store align=4
            local.get 0
            i32.const 0
            i32.store offset=8
            local.get 3
            local.get 3
            i32.load offset=148
            local.get 3
            i32.load8_s offset=155
            local.tee 0
            local.get 0
            i32.const 0
            i32.lt_s
            local.tee 0
            select
            i32.store offset=136
            local.get 3
            local.get 3
            i32.load offset=144
            local.get 3
            i32.const 144
            i32.add
            local.get 0
            select
            i32.store offset=132
            local.get 3
            local.get 3
            i32.load offset=140
            i32.store offset=8
            local.get 3
            local.get 3
            i64.load offset=132 align=4
            i64.store
            local.get 3
            i32.const 8
            i32.add
            local.get 3
            call $fn_233
            local.get 3
            i32.load8_s offset=155
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 3
              i32.load offset=152
              drop
              local.get 3
              i32.load offset=144
              call $free
            end
            local.get 3
            i32.load8_s offset=131
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 3
              i32.load offset=128
              drop
              local.get 3
              i32.load offset=120
              call $free
            end
            local.get 3
            i32.load8_s offset=75
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 3
              i32.load offset=72
              drop
              local.get 3
              i32.load offset=64
              call $free
            end
            local.get 3
            i32.load8_s offset=115
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 3
              i32.load offset=112
              drop
              local.get 3
              i32.load offset=104
              call $free
            end
            local.get 3
            i32.load8_s offset=99
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 3
              i32.load offset=96
              drop
              local.get 3
              i32.load offset=88
              call $free
            end
            local.get 3
            i32.load8_s offset=87
            i32.const 0
            i32.ge_s
            br_if 1 (;@3;)
            local.get 3
            i32.load offset=84
            drop
            local.get 3
            i32.load offset=76
            call $free
            br 1 (;@3;)
          end
          local.get 0
          local.get 0
          i32.load
          i32.load offset=92
          call_indirect (type 1)
          if  ;; label = @4
            local.get 3
            local.get 4
            i32.store offset=12
            local.get 3
            local.get 4
            i32.store offset=60
            local.get 2
            local.get 3
            i32.const 12
            i32.add
            local.get 0
            local.get 1
            call $fn_1224
            local.set 5
            br 2 (;@2;)
          end
          block  ;; label = @4
            local.get 0
            local.get 0
            i32.load
            i32.load offset=104
            call_indirect (type 1)
            i32.eqz
            if  ;; label = @5
              local.get 0
              local.get 0
              i32.load
              i32.load offset=108
              call_indirect (type 1)
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 3
            local.get 4
            i32.store offset=16
            local.get 3
            local.get 4
            i32.store offset=56
            local.get 2
            local.get 3
            i32.const 16
            i32.add
            local.get 0
            local.get 1
            call $fn_1528
            local.set 5
            br 2 (;@2;)
          end
          local.get 0
          local.get 0
          i32.load
          i32.load offset=112
          call_indirect (type 1)
          if  ;; label = @4
            local.get 3
            local.get 4
            i32.store offset=20
            local.get 3
            local.get 4
            i32.store offset=52
            local.get 2
            local.get 3
            i32.const 20
            i32.add
            local.get 0
            local.get 1
            call $fn_3422
            local.set 5
            br 2 (;@2;)
          end
          local.get 2
          i32.load offset=8
          local.get 3
          local.get 4
          i32.store offset=48
          local.get 3
          i32.const 104
          i32.add
          local.tee 4
          local.get 0
          call $fn_2053
          local.get 3
          i32.const 120
          i32.add
          local.tee 0
          i32.const 112657
          local.get 4
          call $fn_1762
          local.get 3
          i32.const 144
          i32.add
          local.tee 4
          local.get 0
          i32.const 113991
          call $fn_1124
          local.get 3
          local.get 3
          i32.load offset=148
          local.get 3
          i32.load8_s offset=155
          local.tee 0
          local.get 0
          i32.const 0
          i32.lt_s
          local.tee 0
          select
          i32.store offset=44
          local.get 3
          local.get 3
          i32.load offset=144
          local.get 4
          local.get 0
          select
          i32.store offset=40
          local.get 3
          local.get 3
          i32.load offset=48
          i32.store offset=36
          local.get 3
          local.get 3
          i64.load offset=40 align=4
          i64.store offset=24
          local.get 3
          i32.const 36
          i32.add
          local.get 3
          i32.const 24
          i32.add
          call $fn_233
          local.get 3
          i32.load8_s offset=155
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 3
            i32.load offset=152
            drop
            local.get 3
            i32.load offset=144
            call $free
          end
          local.get 3
          i32.load8_s offset=131
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 3
            i32.load offset=128
            drop
            local.get 3
            i32.load offset=120
            call $free
          end
          local.get 3
          i32.load8_s offset=115
          i32.const 0
          i32.ge_s
          br_if 0 (;@3;)
          local.get 3
          i32.load offset=112
          drop
          local.get 3
          i32.load offset=104
          call $free
        end
        local.get 1
        local.get 1
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 3
      i32.const 160
      i32.add
      global.set 0
      local.get 5
      return
    end
    call $fn_225
    unreachable)
  ;; Function 689
  ;; Public source: SkSL::Type::MakeGenericType(char const*, SkSpan<SkSL::Type const* const, 4294967295ul>, SkSL::Type const*) | src/sksl/ir/SkSLType.cpp | match: exact
  (func $fn_689 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i64)
    i32.const 76
    call $fn_245
    local.set 3
    local.get 1
    i64.load align=4
    local.set 4
    local.get 0
    call $fn_218
    local.set 1
    local.get 3
    i32.const 2
    i32.store8 offset=28
    local.get 3
    i64.const 304942678016
    i64.store offset=20 align=4
    local.get 3
    local.get 1
    i32.store offset=16
    local.get 3
    local.get 0
    i32.store offset=12
    local.get 3
    i64.const 42966450175
    i64.store offset=4 align=4
    local.get 3
    local.get 2
    i32.store offset=68
    local.get 3
    i32.const 932264
    i32.store
    local.get 3
    local.get 4
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    local.tee 0
    i32.store offset=72
    block  ;; label = @1
      local.get 4
      i64.const 4294967296
      i64.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.const 2
      i32.shl
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const 32
      i32.add
      local.get 4
      i32.wrap_i64
      local.get 0
      memory.copy
    end
    local.get 3)
  ;; Function 690
  ;; Public source: SkSL::ConstantFolder::GetConstantValueForVariable(SkSL::Expression const&) | src/sksl/SkSLConstantFolder.cpp | match: exact
  (func $fn_690 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    local.set 1
    block  ;; label = @1
      loop  ;; label = @2
        local.get 1
        i32.load offset=8
        i32.const 50
        i32.eq
        if  ;; label = @3
          local.get 1
          i32.load8_u offset=20
          br_if 2 (;@1;)
          local.get 1
          i32.load offset=16
          local.tee 1
          i32.load8_u offset=28
          i32.const 4
          i32.and
          i32.eqz
          br_if 2 (;@1;)
          local.get 1
          call $fn_1040
          local.tee 1
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      local.get 1
      i32.const 0
      local.get 1
      call $fn_785
      select
      local.set 2
    end
    local.get 2
    local.get 0
    local.get 2
    select)
  ;; Function 691
  ;; Public source: SkSL::Analysis::HasSideEffects(SkSL::Expression const&) | src/sksl/analysis/SkSLHasSideEffects.cpp | match: exact
  (func $fn_691 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    i32.const 931132
    i32.store offset=8
    i32.const 1
    local.set 2
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=8
              i32.const 25
              i32.sub
              br_table 2 (;@3;) 3 (;@2;) 3 (;@2;) 3 (;@2;) 3 (;@2;) 3 (;@2;) 3 (;@2;) 3 (;@2;) 3 (;@2;) 3 (;@2;) 3 (;@2;) 3 (;@2;) 3 (;@2;) 3 (;@2;) 0 (;@5;) 3 (;@2;) 3 (;@2;) 3 (;@2;) 3 (;@2;) 4 (;@1;) 1 (;@4;) 3 (;@2;)
            end
            local.get 0
            i32.load offset=16
            i32.load8_u offset=50
            i32.const 1
            i32.and
            br_if 2 (;@2;)
            br 3 (;@1;)
          end
          local.get 0
          i32.load8_u offset=16
          i32.const 254
          i32.and
          i32.const 32
          i32.ne
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 1
        local.get 0
        i32.load8_u offset=20
        i32.store8 offset=15
        local.get 1
        i32.load8_u offset=15
        local.tee 3
        i32.const 32
        i32.lt_u
        i32.const -4161536
        local.get 3
        i32.shr_u
        i32.and
        br_if 1 (;@1;)
      end
      local.get 1
      i32.const 8
      i32.add
      local.get 0
      call $fn_585
      local.set 2
    end
    local.get 1
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 692
  ;; Public source: SkMatrix::mapRadius(float) const | src/core/SkMatrix.cpp | match: exact
  (func $fn_692 (type 76) (param i32 f32) (result f32)
    (local i32 i32 i64 f32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 1
    f32.store offset=28
    local.get 2
    i64.const 0
    i64.store offset=20 align=4
    local.get 2
    local.get 1
    f32.store offset=16
    local.get 2
    i32.const 2
    i32.store offset=36
    local.get 2
    local.get 2
    i32.const 16
    i32.add
    local.tee 3
    i64.extend_i32_u
    i64.const 8589934592
    i64.or
    local.tee 4
    i64.store offset=8
    local.get 2
    local.get 4
    i64.store offset=40
    local.get 2
    local.get 3
    i32.store offset=32
    local.get 2
    local.get 2
    i64.load offset=32 align=4
    i64.store
    local.get 0
    local.get 2
    i32.const 8
    i32.add
    local.get 2
    call $via_picture_recorder_finish_587
    local.get 2
    f32.load offset=16
    local.get 2
    f32.load offset=20
    call $fn_330
    local.get 2
    f32.load offset=24
    local.get 2
    f32.load offset=28
    call $fn_330
    local.get 2
    i32.const 48
    i32.add
    global.set 0
    f32.mul
    f32.sqrt)
  ;; Function 693
  ;; Public source: png_malloc | third_party/externals/libpng/pngmem.c | match: exact
  (func $fn_693 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 1
        br 1 (;@1;)
      end
      block (result i32)  ;; label = @2
        local.get 0
        i32.load offset=748
        local.tee 2
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 2
          call_indirect (type 3)
          br 1 (;@2;)
        end
        local.get 1
        call $malloc
      end
      local.tee 1
      br_if 0 (;@1;)
      local.get 0
      i32.const 24938
      call $fn_284
      unreachable
    end
    local.get 1)
  ;; Function 694
  ;; Direct callers in the API: pencil_path_builder_quad_to, pencil_path_make_as_winding, pencil_path_make_from_svg
  (func $fn_694 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    call $fn_398
    local.get 0
    i32.const 256
    i32.add
    i32.const 2
    call $fn_470
    local.tee 4
    local.get 1
    i64.load align=4
    i64.store align=4
    local.get 4
    local.get 2
    i64.load align=4
    i64.store offset=8 align=4
    local.get 3
    i32.const 2
    i32.store8 offset=15
    local.get 0
    i32.const 300
    i32.add
    local.get 3
    i32.const 15
    i32.add
    call $fn_333
    local.get 0
    local.get 0
    i32.load offset=396
    i32.const 2
    i32.or
    i32.store offset=396
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 695
  ;; Public source: FT_Stream_Skip | third_party/externals/freetype/src/base/ftbase.c | match: exact
  (func $fn_695 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    i32.const 85
    local.set 2
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      local.get 1
      i32.add
      local.set 1
      block  ;; label = @2
        local.get 0
        i32.load offset=20
        local.tee 3
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.const 0
          i32.const 0
          local.get 3
          call_indirect (type 8)
          i32.eqz
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 1
        local.get 0
        i32.load offset=4
        i32.gt_u
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 1
      i32.store offset=8
      i32.const 0
      local.set 2
    end
    local.get 2)
  ;; Function 696
  ;; Public source: FT_Get_Char_Index | third_party/externals/freetype/src/base/ftbase.c | match: exact
  (func $fn_696 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=92
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.get 1
      local.get 3
      i32.load offset=12
      i32.load offset=12
      call_indirect (type 3)
      local.tee 1
      i32.const 0
      local.get 1
      local.get 0
      i32.load offset=16
      i32.lt_u
      select
      local.set 2
    end
    local.get 2)
  ;; Function 697
  ;; Public source: SkPathStroker::lineTo(SkPoint const&, SkPath::Iter const*) | src/core/SkStroke.cpp | match: exact
  (func $fn_697 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 f32 f32)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 3
    global.set 0
    i32.const 915724
    i32.load
    local.set 5
    local.get 0
    f32.load offset=12
    f32.const 0x1p-12 (;=0.000244141;)
    f32.mul
    local.tee 6
    local.get 0
    f32.load offset=60
    local.get 1
    f32.load
    f32.sub
    f32.abs
    f32.ge
    if  ;; label = @1
      local.get 0
      f32.load offset=64
      local.get 1
      f32.load offset=4
      f32.sub
      f32.abs
      local.get 6
      f32.le
      local.set 4
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 4
        if  ;; label = @3
          local.get 5
          local.get 0
          i32.load offset=88
          i32.eq
          br_if 1 (;@2;)
        end
        block  ;; label = @3
          local.get 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load8_u offset=1329
          br_if 1 (;@2;)
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.const 60
          i32.add
          local.tee 4
          local.get 2
          i32.const 68
          memory.copy
          local.get 3
          i32.const 40
          i32.add
          local.get 4
          call $fn_392
          local.get 3
          i32.load8_u offset=56
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 3
            i32.load offset=48
            local.set 4
            local.get 3
            i32.load offset=44
            local.set 2
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 3
                    i32.load8_u offset=40
                    br_table 5 (;@3;) 0 (;@8;) 1 (;@7;) 1 (;@7;) 2 (;@6;) 5 (;@3;) 3 (;@5;)
                  end
                  block  ;; label = @8
                    local.get 4
                    br_table 7 (;@1;) 7 (;@1;) 0 (;@8;)
                  end
                  local.get 2
                  f32.load
                  local.get 2
                  f32.load offset=8
                  f32.ne
                  br_if 5 (;@2;)
                  local.get 2
                  f32.load offset=4
                  local.get 2
                  f32.load offset=12
                  f32.eq
                  br_if 2 (;@5;)
                  br 5 (;@2;)
                end
                block  ;; label = @7
                  local.get 4
                  br_table 6 (;@1;) 6 (;@1;) 0 (;@7;)
                end
                local.get 2
                f32.load
                local.tee 6
                local.get 2
                f32.load offset=8
                f32.ne
                br_if 4 (;@2;)
                local.get 2
                f32.load offset=4
                local.tee 7
                local.get 2
                f32.load offset=12
                f32.ne
                br_if 4 (;@2;)
                local.get 4
                i32.const 2
                i32.le_u
                br_if 5 (;@1;)
                local.get 6
                local.get 2
                f32.load offset=16
                f32.ne
                br_if 4 (;@2;)
                local.get 7
                local.get 2
                f32.load offset=20
                f32.eq
                br_if 1 (;@5;)
                br 4 (;@2;)
              end
              block  ;; label = @6
                local.get 4
                br_table 5 (;@1;) 5 (;@1;) 0 (;@6;)
              end
              local.get 2
              f32.load
              local.tee 6
              local.get 2
              f32.load offset=8
              f32.ne
              br_if 3 (;@2;)
              local.get 2
              f32.load offset=4
              local.tee 7
              local.get 2
              f32.load offset=12
              f32.ne
              br_if 3 (;@2;)
              local.get 4
              i32.const 2
              i32.le_u
              br_if 4 (;@1;)
              local.get 6
              local.get 2
              f32.load offset=16
              f32.ne
              br_if 3 (;@2;)
              local.get 7
              local.get 2
              f32.load offset=20
              f32.ne
              br_if 3 (;@2;)
              local.get 4
              i32.const 3
              i32.eq
              br_if 4 (;@1;)
              local.get 6
              local.get 2
              f32.load offset=24
              f32.ne
              br_if 3 (;@2;)
              local.get 7
              local.get 2
              f32.load offset=28
              f32.ne
              br_if 3 (;@2;)
            end
            local.get 3
            i32.const 40
            i32.add
            local.get 3
            i32.const 60
            i32.add
            call $fn_392
            local.get 3
            i32.load8_u offset=56
            br_if 0 (;@4;)
          end
        end
        local.get 0
        local.get 1
        local.get 3
        i32.const 32
        i32.add
        local.get 3
        i32.const 24
        i32.add
        i32.const 1
        call $fn_2648
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 1
        f32.load
        local.get 3
        f32.load offset=32
        f32.add
        f32.store offset=60
        local.get 3
        local.get 1
        f32.load offset=4
        local.get 3
        f32.load offset=36
        f32.add
        f32.store offset=64
        local.get 3
        local.get 3
        i64.load offset=60 align=4
        i64.store offset=16
        local.get 0
        i32.const 504
        i32.add
        local.get 3
        i32.const 16
        i32.add
        call $fn_325
        drop
        local.get 3
        local.get 1
        f32.load
        local.get 3
        f32.load offset=32
        f32.sub
        f32.store offset=40
        local.get 3
        local.get 1
        f32.load offset=4
        local.get 3
        f32.load offset=36
        f32.sub
        f32.store offset=44
        local.get 3
        local.get 3
        i64.load offset=40 align=4
        i64.store offset=8
        local.get 0
        i32.const 96
        i32.add
        local.get 3
        i32.const 8
        i32.add
        call $fn_325
        drop
        local.get 0
        i32.const 1
        i32.store8 offset=1329
        local.get 0
        local.get 1
        i64.load align=4
        i64.store offset=60 align=4
        local.get 0
        local.get 3
        i64.load offset=24
        i64.store offset=44 align=4
        local.get 0
        local.get 3
        i64.load offset=32
        i64.store offset=28 align=4
        local.get 0
        local.get 0
        i32.load offset=80
        i32.const 1
        i32.add
        i32.store offset=80
      end
      local.get 3
      i32.const 128
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 698
  ;; Public source: SkRecords::FillBounds::adjustForSaveLayerPaints(SkRect*, int) const | src/core/SkRecordDraw.cpp | match: exact
  ;; Direct call path from pencil_picture_recorder_finish
  (func $via_picture_recorder_finish_698 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=80
        i32.const 1
        i32.sub
        local.tee 2
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          i32.const 1
          local.set 3
          br 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 2
          local.get 0
          i32.load offset=80
          i32.ge_s
          br_if 2 (;@1;)
          local.get 5
          i32.const 4
          i32.add
          local.tee 4
          local.get 2
          i32.const 6
          i32.shl
          local.tee 3
          local.get 0
          i32.load offset=72
          i32.add
          i32.const 24
          i32.add
          call $fn_303
          block  ;; label = @4
            local.get 5
            i32.load8_u offset=44
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 4
            local.get 1
            local.get 1
            call $fn_259
            drop
            local.get 2
            local.get 0
            i32.load offset=80
            local.tee 6
            i32.ge_s
            br_if 3 (;@1;)
            local.get 0
            i32.load offset=72
            local.get 3
            i32.add
            i32.load offset=20
            local.tee 4
            if (result i32)  ;; label = @5
              local.get 4
              call $via_picture_recorder_finish_581
              i32.eqz
              br_if 1 (;@4;)
              local.get 1
              local.get 4
              local.get 1
              local.get 1
              call $via_picture_recorder_finish_580
              v128.load align=4
              v128.store align=4
              local.get 0
              i32.load offset=80
            else
              local.get 6
            end
            local.get 2
            i32.le_s
            br_if 3 (;@1;)
            local.get 0
            i32.load offset=72
            local.get 3
            i32.add
            i32.const 24
            i32.add
            local.get 1
            local.get 1
            call $fn_259
            drop
            i32.const 1
            local.set 3
            local.get 2
            i32.const 0
            i32.le_s
            local.get 2
            i32.const 1
            i32.sub
            local.set 2
            i32.eqz
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
        end
        i32.const 0
        local.set 3
      end
      local.get 5
      i32.const 48
      i32.add
      global.set 0
      local.get 3
      return
    end
    unreachable)
  ;; Function 699
  ;; Public source: SkMatrixPriv::MapRect(SkM44 const&, SkRect const&) | src/core/SkM44.cpp | match: exact
  ;; Direct callers in the API: pencil_canvas_quick_reject
  (func $fn_699 (type 4) (param i32 i32 i32)
    (local f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32)
    local.get 1
    f32.load offset=4
    local.set 3
    local.get 1
    f32.load
    local.set 6
    local.get 1
    f32.load offset=60
    local.set 10
    local.get 1
    f32.load offset=28
    local.set 4
    block (result f32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          f32.load offset=12
          local.tee 9
          f32.const 0x0p+0 (;=0;)
          f32.ne
          br_if 0 (;@3;)
          local.get 4
          f32.const 0x0p+0 (;=0;)
          f32.ne
          br_if 0 (;@3;)
          local.get 1
          f32.load offset=44
          f32.const 0x0p+0 (;=0;)
          f32.ne
          br_if 0 (;@3;)
          local.get 10
          f32.const 0x1p+0 (;=1;)
          f32.eq
          br_if 1 (;@2;)
        end
        local.get 9
        local.get 2
        f32.load offset=8
        local.tee 5
        f32.mul
        local.tee 11
        local.get 4
        local.get 2
        f32.load offset=12
        local.tee 7
        f32.mul
        local.tee 8
        f32.add
        local.set 19
        local.get 3
        local.get 5
        f32.mul
        local.tee 14
        local.get 1
        f32.load offset=20
        local.tee 15
        local.get 7
        f32.mul
        local.tee 16
        f32.add
        local.set 21
        local.get 6
        local.get 5
        f32.mul
        local.tee 12
        local.get 1
        f32.load offset=16
        local.tee 22
        local.get 7
        f32.mul
        local.tee 7
        f32.add
        local.set 23
        local.get 10
        local.get 9
        local.get 2
        f32.load
        local.tee 5
        f32.mul
        local.tee 24
        local.get 8
        f32.add
        f32.add
        local.set 9
        local.get 1
        f32.load offset=52
        local.tee 8
        local.get 3
        local.get 5
        f32.mul
        local.tee 18
        local.get 16
        f32.add
        f32.add
        local.set 26
        local.get 1
        f32.load offset=48
        local.tee 13
        local.get 6
        local.get 5
        f32.mul
        local.tee 6
        local.get 7
        f32.add
        f32.add
        local.set 27
        local.get 10
        local.get 4
        local.get 2
        f32.load offset=4
        local.tee 3
        f32.mul
        local.tee 4
        local.get 11
        f32.add
        f32.add
        local.set 5
        local.get 8
        local.get 15
        local.get 3
        f32.mul
        local.tee 7
        local.get 14
        f32.add
        f32.add
        local.set 17
        local.get 13
        local.get 22
        local.get 3
        f32.mul
        local.tee 3
        local.get 12
        f32.add
        f32.add
        local.set 20
        local.get 8
        local.get 18
        local.get 7
        f32.add
        f32.add
        local.set 18
        local.get 13
        local.get 6
        local.get 3
        f32.add
        f32.add
        local.set 28
        block (result f32)  ;; label = @3
          local.get 10
          local.get 24
          local.get 4
          f32.add
          f32.add
          local.tee 7
          f32.const 0x1p-14 (;=6.10352e-05;)
          f32.ge
          if  ;; label = @4
            local.get 28
            local.get 7
            f32.div
            local.set 15
            local.get 18
            f32.neg
            local.get 7
            f32.div
            local.set 16
            local.get 28
            f32.neg
            local.get 7
            f32.div
            local.set 12
            local.get 18
            local.get 7
            f32.div
            br 1 (;@3;)
          end
          f32.const inf (;=inf;)
          local.set 14
          f32.const inf (;=inf;)
          local.set 15
          f32.const inf (;=inf;)
          local.set 12
          f32.const inf (;=inf;)
          local.set 11
          f32.const inf (;=inf;)
          local.set 16
          local.get 5
          f32.const 0x1p-14 (;=6.10352e-05;)
          f32.ge
          if  ;; label = @4
            local.get 17
            f32.const 0x1p-14 (;=6.10352e-05;)
            local.get 7
            f32.sub
            local.get 5
            local.get 7
            f32.sub
            f32.div
            local.tee 3
            f32.mul
            local.get 18
            f32.const 0x1p+0 (;=1;)
            local.get 3
            f32.sub
            local.tee 4
            f32.mul
            f32.add
            f32.const 0x1p+14 (;=16384;)
            f32.mul
            local.tee 11
            f32.neg
            local.set 16
            local.get 20
            local.get 3
            f32.mul
            local.get 28
            local.get 4
            f32.mul
            f32.add
            f32.const 0x1p+14 (;=16384;)
            f32.mul
            local.tee 15
            f32.neg
            local.set 12
          end
          f32.const inf (;=inf;)
          local.set 3
          f32.const inf (;=inf;)
          local.set 4
          f32.const inf (;=inf;)
          local.set 6
          local.get 9
          f32.const 0x1p-14 (;=6.10352e-05;)
          f32.ge
          if  ;; label = @4
            local.get 26
            f32.const 0x1p-14 (;=6.10352e-05;)
            local.get 7
            f32.sub
            local.get 9
            local.get 7
            f32.sub
            f32.div
            local.tee 3
            f32.mul
            local.get 18
            f32.const 0x1p+0 (;=1;)
            local.get 3
            f32.sub
            local.tee 14
            f32.mul
            f32.add
            f32.const 0x1p+14 (;=16384;)
            f32.mul
            local.tee 4
            f32.neg
            local.set 6
            local.get 27
            local.get 3
            f32.mul
            local.get 28
            local.get 14
            f32.mul
            f32.add
            f32.const 0x1p+14 (;=16384;)
            f32.mul
            local.tee 3
            f32.neg
            local.set 14
          end
          local.get 6
          local.get 16
          local.get 6
          local.get 16
          f32.lt
          select
          local.set 16
          local.get 14
          local.get 12
          local.get 12
          local.get 14
          f32.gt
          select
          local.set 12
          local.get 3
          local.get 15
          local.get 3
          local.get 15
          f32.lt
          select
          local.set 15
          local.get 4
          local.get 11
          local.get 4
          local.get 11
          f32.lt
          select
        end
        local.set 14
        local.get 10
        local.get 19
        f32.add
        local.set 10
        local.get 8
        local.get 21
        f32.add
        local.set 24
        local.get 13
        local.get 23
        f32.add
        local.set 29
        block (result f32)  ;; label = @3
          local.get 5
          f32.const 0x1p-14 (;=6.10352e-05;)
          f32.ge
          if  ;; label = @4
            local.get 20
            local.get 5
            f32.div
            local.set 19
            local.get 17
            f32.neg
            local.get 5
            f32.div
            local.set 21
            local.get 20
            f32.neg
            local.get 5
            f32.div
            local.set 11
            local.get 17
            local.get 5
            f32.div
            br 1 (;@3;)
          end
          f32.const inf (;=inf;)
          local.set 13
          f32.const inf (;=inf;)
          local.set 19
          f32.const inf (;=inf;)
          local.set 11
          f32.const inf (;=inf;)
          local.set 3
          f32.const inf (;=inf;)
          local.set 21
          local.get 10
          f32.const 0x1p-14 (;=6.10352e-05;)
          f32.ge
          if  ;; label = @4
            local.get 24
            f32.const 0x1p-14 (;=6.10352e-05;)
            local.get 5
            f32.sub
            local.get 10
            local.get 5
            f32.sub
            f32.div
            local.tee 4
            f32.mul
            local.get 17
            f32.const 0x1p+0 (;=1;)
            local.get 4
            f32.sub
            local.tee 6
            f32.mul
            f32.add
            f32.const 0x1p+14 (;=16384;)
            f32.mul
            local.tee 3
            f32.neg
            local.set 21
            local.get 29
            local.get 4
            f32.mul
            local.get 20
            local.get 6
            f32.mul
            f32.add
            f32.const 0x1p+14 (;=16384;)
            f32.mul
            local.tee 19
            f32.neg
            local.set 11
          end
          f32.const inf (;=inf;)
          local.set 4
          f32.const inf (;=inf;)
          local.set 6
          f32.const inf (;=inf;)
          local.set 8
          local.get 7
          f32.const 0x1p-14 (;=6.10352e-05;)
          f32.ge
          if  ;; label = @4
            local.get 18
            f32.const 0x1p-14 (;=6.10352e-05;)
            local.get 5
            f32.sub
            local.get 7
            local.get 5
            f32.sub
            f32.div
            local.tee 4
            f32.mul
            local.get 17
            f32.const 0x1p+0 (;=1;)
            local.get 4
            f32.sub
            local.tee 13
            f32.mul
            f32.add
            f32.const 0x1p+14 (;=16384;)
            f32.mul
            local.tee 6
            f32.neg
            local.set 8
            local.get 28
            local.get 4
            f32.mul
            local.get 20
            local.get 13
            f32.mul
            f32.add
            f32.const 0x1p+14 (;=16384;)
            f32.mul
            local.tee 4
            f32.neg
            local.set 13
          end
          local.get 8
          local.get 21
          local.get 8
          local.get 21
          f32.lt
          select
          local.set 21
          local.get 13
          local.get 11
          local.get 11
          local.get 13
          f32.gt
          select
          local.set 11
          local.get 4
          local.get 19
          local.get 4
          local.get 19
          f32.lt
          select
          local.set 19
          local.get 6
          local.get 3
          local.get 3
          local.get 6
          f32.gt
          select
        end
        local.set 13
        block (result f32)  ;; label = @3
          local.get 10
          f32.const 0x1p-14 (;=6.10352e-05;)
          f32.ge
          if  ;; label = @4
            local.get 24
            local.get 10
            f32.div
            local.set 17
            local.get 29
            local.get 10
            f32.div
            local.set 20
            local.get 24
            f32.neg
            local.get 10
            f32.div
            local.set 25
            local.get 29
            f32.neg
            local.get 10
            f32.div
            br 1 (;@3;)
          end
          f32.const inf (;=inf;)
          local.set 3
          f32.const inf (;=inf;)
          local.set 4
          f32.const inf (;=inf;)
          local.set 6
          f32.const inf (;=inf;)
          local.set 8
          f32.const inf (;=inf;)
          local.set 22
          local.get 9
          f32.const 0x1p-14 (;=6.10352e-05;)
          f32.ge
          if  ;; label = @4
            local.get 26
            f32.const 0x1p-14 (;=6.10352e-05;)
            local.get 10
            f32.sub
            local.get 9
            local.get 10
            f32.sub
            f32.div
            local.tee 4
            f32.mul
            local.get 24
            f32.const 0x1p+0 (;=1;)
            local.get 4
            f32.sub
            local.tee 6
            f32.mul
            f32.add
            f32.const 0x1p+14 (;=16384;)
            f32.mul
            local.tee 8
            f32.neg
            local.set 22
            local.get 27
            local.get 4
            f32.mul
            local.get 29
            local.get 6
            f32.mul
            f32.add
            f32.const 0x1p+14 (;=16384;)
            f32.mul
            local.tee 4
            f32.neg
            local.set 6
          end
          f32.const inf (;=inf;)
          local.set 23
          f32.const inf (;=inf;)
          local.set 30
          f32.const inf (;=inf;)
          local.set 25
          local.get 5
          f32.const 0x1p-14 (;=6.10352e-05;)
          f32.ge
          if  ;; label = @4
            local.get 17
            f32.const 0x1p-14 (;=6.10352e-05;)
            local.get 10
            f32.sub
            local.get 5
            local.get 10
            f32.sub
            f32.div
            local.tee 3
            f32.mul
            local.get 24
            f32.const 0x1p+0 (;=1;)
            local.get 3
            f32.sub
            local.tee 5
            f32.mul
            f32.add
            f32.const 0x1p+14 (;=16384;)
            f32.mul
            local.tee 30
            f32.neg
            local.set 25
            local.get 20
            local.get 3
            f32.mul
            local.get 29
            local.get 5
            f32.mul
            f32.add
            f32.const 0x1p+14 (;=16384;)
            f32.mul
            local.tee 23
            f32.neg
            local.set 3
          end
          local.get 25
          local.get 22
          local.get 22
          local.get 25
          f32.gt
          select
          local.set 25
          local.get 30
          local.get 8
          local.get 8
          local.get 30
          f32.gt
          select
          local.set 17
          local.get 23
          local.get 4
          local.get 4
          local.get 23
          f32.gt
          select
          local.set 20
          local.get 3
          local.get 6
          local.get 3
          local.get 6
          f32.lt
          select
        end
        local.set 3
        block  ;; label = @3
          local.get 9
          f32.const 0x1p-14 (;=6.10352e-05;)
          f32.ge
          if  ;; label = @4
            local.get 26
            local.get 9
            f32.div
            local.set 4
            local.get 27
            local.get 9
            f32.div
            local.set 5
            local.get 26
            f32.neg
            local.get 9
            f32.div
            local.set 10
            local.get 27
            f32.neg
            local.get 9
            f32.div
            local.set 9
            br 1 (;@3;)
          end
          f32.const inf (;=inf;)
          local.set 4
          f32.const inf (;=inf;)
          local.set 6
          f32.const inf (;=inf;)
          local.set 8
          f32.const inf (;=inf;)
          local.set 22
          f32.const inf (;=inf;)
          local.set 23
          local.get 7
          f32.const 0x1p-14 (;=6.10352e-05;)
          f32.ge
          if  ;; label = @4
            local.get 18
            f32.const 0x1p-14 (;=6.10352e-05;)
            local.get 9
            f32.sub
            local.get 7
            local.get 9
            f32.sub
            f32.div
            local.tee 6
            f32.mul
            local.get 26
            f32.const 0x1p+0 (;=1;)
            local.get 6
            f32.sub
            local.tee 5
            f32.mul
            f32.add
            f32.const 0x1p+14 (;=16384;)
            f32.mul
            local.tee 22
            f32.neg
            local.set 23
            local.get 28
            local.get 6
            f32.mul
            local.get 27
            local.get 5
            f32.mul
            f32.add
            f32.const 0x1p+14 (;=16384;)
            f32.mul
            local.tee 6
            f32.neg
            local.set 8
          end
          f32.const inf (;=inf;)
          local.set 5
          f32.const inf (;=inf;)
          local.set 7
          f32.const inf (;=inf;)
          local.set 18
          local.get 10
          f32.const 0x1p-14 (;=6.10352e-05;)
          f32.ge
          if  ;; label = @4
            local.get 24
            f32.const 0x1p-14 (;=6.10352e-05;)
            local.get 9
            f32.sub
            local.get 10
            local.get 9
            f32.sub
            f32.div
            local.tee 4
            f32.mul
            local.get 26
            f32.const 0x1p+0 (;=1;)
            local.get 4
            f32.sub
            local.tee 9
            f32.mul
            f32.add
            f32.const 0x1p+14 (;=16384;)
            f32.mul
            local.tee 7
            f32.neg
            local.set 18
            local.get 29
            local.get 4
            f32.mul
            local.get 27
            local.get 9
            f32.mul
            f32.add
            f32.const 0x1p+14 (;=16384;)
            f32.mul
            local.tee 5
            f32.neg
            local.set 4
          end
          local.get 18
          local.get 23
          local.get 18
          local.get 23
          f32.lt
          select
          local.set 10
          local.get 4
          local.get 8
          local.get 4
          local.get 8
          f32.lt
          select
          local.set 9
          local.get 7
          local.get 22
          local.get 7
          local.get 22
          f32.lt
          select
          local.set 4
          local.get 5
          local.get 6
          local.get 5
          local.get 6
          f32.lt
          select
          local.set 5
        end
        local.get 4
        local.get 17
        local.get 4
        local.get 17
        f32.lt
        select
        local.tee 4
        local.get 13
        local.get 14
        local.get 13
        local.get 14
        f32.lt
        select
        local.tee 6
        local.get 4
        local.get 6
        f32.lt
        select
        local.set 4
        local.get 5
        local.get 20
        local.get 5
        local.get 20
        f32.lt
        select
        local.tee 6
        local.get 19
        local.get 15
        local.get 15
        local.get 19
        f32.gt
        select
        local.tee 5
        local.get 5
        local.get 6
        f32.gt
        select
        local.set 8
        local.get 10
        local.get 25
        local.get 10
        local.get 25
        f32.lt
        select
        local.tee 6
        local.get 21
        local.get 16
        local.get 16
        local.get 21
        f32.gt
        select
        local.tee 5
        local.get 5
        local.get 6
        f32.gt
        select
        f32.neg
        local.set 17
        local.get 9
        local.get 3
        local.get 3
        local.get 9
        f32.gt
        select
        local.tee 3
        local.get 11
        local.get 12
        local.get 11
        local.get 12
        f32.lt
        select
        local.tee 6
        local.get 3
        local.get 6
        f32.lt
        select
        f32.neg
        br 1 (;@1;)
      end
      local.get 1
      f32.load offset=52
      local.tee 15
      local.get 3
      local.get 2
      f32.load offset=8
      local.tee 9
      f32.mul
      local.tee 4
      local.get 1
      f32.load offset=20
      local.tee 11
      local.get 2
      f32.load offset=12
      local.tee 5
      f32.mul
      local.tee 7
      f32.add
      local.tee 8
      local.get 3
      local.get 2
      f32.load
      local.tee 10
      f32.mul
      local.tee 14
      local.get 7
      f32.add
      local.tee 7
      local.get 7
      local.get 8
      f32.gt
      select
      local.tee 8
      local.get 11
      local.get 2
      f32.load offset=4
      local.tee 7
      f32.mul
      local.tee 16
      local.get 4
      f32.add
      local.tee 4
      local.get 14
      local.get 16
      f32.add
      local.tee 14
      local.get 4
      local.get 14
      f32.lt
      select
      local.tee 4
      local.get 4
      local.get 8
      f32.gt
      select
      f32.add
      local.set 4
      local.get 1
      f32.load offset=48
      local.tee 16
      local.get 6
      local.get 9
      f32.mul
      local.tee 8
      local.get 1
      f32.load offset=16
      local.tee 14
      local.get 5
      f32.mul
      local.tee 12
      f32.add
      local.tee 13
      local.get 6
      local.get 10
      f32.mul
      local.tee 19
      local.get 12
      f32.add
      local.tee 12
      local.get 12
      local.get 13
      f32.gt
      select
      local.tee 12
      local.get 14
      local.get 7
      f32.mul
      local.tee 13
      local.get 8
      f32.add
      local.tee 8
      local.get 19
      local.get 13
      f32.add
      local.tee 13
      local.get 8
      local.get 13
      f32.lt
      select
      local.tee 8
      local.get 8
      local.get 12
      f32.gt
      select
      f32.add
      local.set 8
      local.get 15
      local.get 9
      local.get 3
      f32.neg
      local.tee 3
      f32.mul
      local.tee 15
      local.get 5
      local.get 11
      f32.neg
      local.tee 11
      f32.mul
      local.tee 12
      f32.add
      local.tee 13
      local.get 10
      local.get 3
      f32.mul
      local.tee 3
      local.get 12
      f32.add
      local.tee 12
      local.get 12
      local.get 13
      f32.gt
      select
      local.tee 12
      local.get 7
      local.get 11
      f32.mul
      local.tee 11
      local.get 15
      f32.add
      local.tee 15
      local.get 3
      local.get 11
      f32.add
      local.tee 3
      local.get 3
      local.get 15
      f32.gt
      select
      local.tee 3
      local.get 3
      local.get 12
      f32.gt
      select
      f32.sub
      local.set 17
      local.get 16
      local.get 9
      local.get 6
      f32.neg
      local.tee 3
      f32.mul
      local.tee 6
      local.get 5
      local.get 14
      f32.neg
      local.tee 9
      f32.mul
      local.tee 5
      f32.add
      local.tee 11
      local.get 10
      local.get 3
      f32.mul
      local.tee 3
      local.get 5
      f32.add
      local.tee 5
      local.get 5
      local.get 11
      f32.gt
      select
      local.tee 5
      local.get 7
      local.get 9
      f32.mul
      local.tee 9
      local.get 6
      f32.add
      local.tee 6
      local.get 3
      local.get 9
      f32.add
      local.tee 3
      local.get 3
      local.get 6
      f32.gt
      select
      local.tee 3
      local.get 3
      local.get 5
      f32.gt
      select
      f32.sub
    end
    local.set 5
    local.get 0
    local.get 17
    f32.store offset=12
    local.get 0
    local.get 5
    f32.store offset=8
    local.get 0
    local.get 4
    f32.store offset=4
    local.get 0
    local.get 8
    f32.store)

  ;; Function 300
  ;; Public source: hb_bit_set_invertible_t::get_population() const | third_party/externals/harfbuzz/src/hb-ot-layout.cc (shared by several files) | match: exact
  (func $fn_300 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.set 2
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=36
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 2
          i32.const -1
          i32.ne
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=28
          local.tee 5
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 2
            br 2 (;@2;)
          end
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 0
            i32.load offset=32
            local.get 3
            i32.const 72
            i32.mul
            i32.add
            local.tee 1
            i32.load
            local.tee 4
            i32.const -1
            i32.eq
            if  ;; label = @5
              local.get 1
              local.get 1
              i64.load offset=64
              i64.popcnt
              i32.wrap_i64
              local.get 1
              i64.load offset=56
              i64.popcnt
              i32.wrap_i64
              local.get 1
              i64.load offset=48
              i64.popcnt
              i32.wrap_i64
              local.get 1
              i64.load offset=40
              i64.popcnt
              i32.wrap_i64
              local.get 1
              i64.load offset=32
              i64.popcnt
              i32.wrap_i64
              local.get 1
              i64.load offset=24
              i64.popcnt
              i32.wrap_i64
              local.get 1
              i64.load offset=16
              i64.popcnt
              i32.wrap_i64
              local.get 1
              i64.load offset=8
              i64.popcnt
              i32.wrap_i64
              i32.add
              i32.add
              i32.add
              i32.add
              i32.add
              i32.add
              i32.add
              local.tee 4
              i32.store
            end
            local.get 2
            local.get 4
            i32.add
            local.set 2
            local.get 5
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            i32.ne
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        local.get 2
        i32.const -1
        i32.eq
        if  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=28
            local.tee 5
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 2
              br 1 (;@4;)
            end
            i32.const 0
            local.set 2
            loop  ;; label = @5
              local.get 0
              i32.load offset=32
              local.get 3
              i32.const 72
              i32.mul
              i32.add
              local.tee 1
              i32.load
              local.tee 4
              i32.const -1
              i32.eq
              if  ;; label = @6
                local.get 1
                local.get 1
                i64.load offset=64
                i64.popcnt
                i32.wrap_i64
                local.get 1
                i64.load offset=56
                i64.popcnt
                i32.wrap_i64
                local.get 1
                i64.load offset=48
                i64.popcnt
                i32.wrap_i64
                local.get 1
                i64.load offset=40
                i64.popcnt
                i32.wrap_i64
                local.get 1
                i64.load offset=32
                i64.popcnt
                i32.wrap_i64
                local.get 1
                i64.load offset=24
                i64.popcnt
                i32.wrap_i64
                local.get 1
                i64.load offset=16
                i64.popcnt
                i32.wrap_i64
                local.get 1
                i64.load offset=8
                i64.popcnt
                i32.wrap_i64
                i32.add
                i32.add
                i32.add
                i32.add
                i32.add
                i32.add
                i32.add
                local.tee 4
                i32.store
              end
              local.get 2
              local.get 4
              i32.add
              local.set 2
              local.get 3
              i32.const 1
              i32.add
              local.tee 3
              local.get 5
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 0
          local.get 2
          i32.store offset=4
        end
        local.get 2
        return
      end
      local.get 0
      local.get 2
      i32.store offset=4
    end
    local.get 2
    i32.const -1
    i32.xor)
  ;; Function 301
  ;; Public source: OT::Layout::Common::Coverage::get_coverage(unsigned int) const | third_party/externals/harfbuzz/src/OT/Var/VARC/VARC.cc (shared by several files) | match: exact
  (func $fn_301 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    i32.const -1
    local.set 5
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
        local.get 0
        i32.const 4
        i32.add
        local.set 4
        local.get 2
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
        local.set 0
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.add
          local.tee 3
          i32.const 1
          i32.shr_u
          local.set 5
          block  ;; label = @4
            local.get 4
            local.get 3
            i32.const -2
            i32.and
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
            local.tee 3
            local.get 1
            i32.gt_u
            if  ;; label = @5
              local.get 5
              i32.const 1
              i32.sub
              local.set 0
              br 1 (;@4;)
            end
            local.get 1
            local.get 3
            i32.eq
            br_if 3 (;@1;)
            local.get 5
            i32.const 1
            i32.add
            local.set 2
          end
          local.get 0
          local.get 2
          i32.ge_s
          br_if 0 (;@3;)
        end
        i32.const -1
        return
      end
      block (result i32)  ;; label = @2
        i32.const 810682
        local.get 0
        i32.load16_u offset=2 align=1
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        drop
        local.get 0
        i32.const 4
        i32.add
        local.set 3
        local.get 2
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
        local.set 0
        i32.const 0
        local.set 2
        loop  ;; label = @3
          block  ;; label = @4
            local.get 3
            local.get 0
            local.get 2
            i32.add
            i32.const 1
            i32.shr_u
            local.tee 4
            i32.const 6
            i32.mul
            i32.add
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
            local.get 1
            i32.le_u
            if  ;; label = @5
              local.get 6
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
              local.get 1
              i32.lt_u
              if  ;; label = @6
                local.get 4
                i32.const 1
                i32.add
                local.set 2
                br 2 (;@4;)
              end
              local.get 3
              local.get 4
              i32.const 6
              i32.mul
              i32.add
              br 3 (;@2;)
            end
            local.get 4
            i32.const 1
            i32.sub
            local.set 0
          end
          local.get 0
          local.get 2
          i32.ge_s
          br_if 0 (;@3;)
        end
        i32.const 810682
      end
      local.tee 0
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
      i32.gt_u
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.sub
      local.get 0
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
      i32.add
      local.set 5
    end
    local.get 5)
  ;; Function 302
  ;; Public source: hb_draw_funcs_t::start_path(void*, hb_draw_state_t&) | third_party/externals/harfbuzz/src/OT/Var/VARC/VARC.cc (shared by several files) | match: exact
  (func $fn_302 (type 4) (param i32 i32 i32)
    (local i32)
    local.get 0
    i32.load offset=12
    local.set 3
    local.get 0
    local.get 1
    local.get 2
    local.get 2
    f32.load offset=12
    local.get 2
    f32.load offset=16
    local.get 0
    i32.load offset=32
    local.tee 0
    if (result i32)  ;; label = @1
      local.get 0
      i32.load
    else
      i32.const 0
    end
    local.get 3
    call_indirect (type 23)
    local.get 2
    i32.const 1
    i32.store
    local.get 2
    local.get 2
    i64.load offset=12 align=4
    i64.store offset=4 align=4)
  ;; Function 303
  ;; Public source: SkMatrix::invert() const | src/core/SkMatrix.cpp | match: likely
  ;; Direct callers in the API: pencil_canvas_draw_shadow, pencil_path_effect_make_line2d, pencil_path_effect_make_path2d, pencil_picture_make_shader
  (func $fn_303 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 f64 f64 f64 f64 f64 f64 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    i32.load offset=36
    local.tee 4
    i32.const 128
    i32.and
    if  ;; label = @1
      local.get 1
      local.get 1
      call $fn_252
      local.tee 4
      i32.store offset=36
    end
    block  ;; label = @1
      local.get 4
      i32.const 15
      i32.and
      local.tee 3
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 1
        v128.load align=4
        v128.store align=4
        local.get 0
        local.get 1
        i64.load offset=32 align=4
        i64.store offset=32 align=4
        local.get 0
        local.get 1
        v128.load offset=16 align=4
        v128.store offset=16 align=4
        local.get 0
        i32.const 1
        i32.store8 offset=40
        br 1 (;@1;)
      end
      local.get 3
      i32.const 3
      i32.le_u
      if  ;; label = @2
        local.get 3
        i32.const 1
        i32.ne
        if  ;; label = @3
          f32.const 0x1p+0 (;=1;)
          local.get 1
          f32.load
          f32.div
          local.tee 12
          local.get 12
          f32.sub
          f32.const 0x1p+0 (;=1;)
          local.get 1
          f32.load offset=16
          f32.div
          local.tee 14
          f32.mul
          local.tee 13
          local.get 13
          f32.ne
          if  ;; label = @4
            local.get 0
            i32.const 0
            i32.store8 offset=40
            local.get 0
            i32.const 0
            i32.store8
            br 3 (;@1;)
          end
          local.get 12
          local.get 1
          f32.load offset=8
          f32.neg
          f32.mul
          local.tee 13
          local.get 13
          f32.sub
          local.get 14
          local.get 1
          f32.load offset=20
          f32.neg
          f32.mul
          local.tee 15
          f32.mul
          local.tee 16
          local.get 16
          f32.ne
          if  ;; label = @4
            local.get 0
            i32.const 0
            i32.store8 offset=40
            local.get 0
            i32.const 0
            i32.store8
            br 3 (;@1;)
          end
          local.get 0
          i32.const 1
          i32.store8 offset=40
          local.get 0
          i32.const 1065353216
          i32.store offset=32
          local.get 0
          i64.const 0
          i64.store offset=24 align=4
          local.get 0
          local.get 15
          f32.store offset=20
          local.get 0
          local.get 14
          f32.store offset=16
          local.get 0
          i32.const 0
          i32.store offset=12
          local.get 0
          local.get 13
          f32.store offset=8
          local.get 0
          i32.const 0
          i32.store offset=4
          local.get 0
          local.get 12
          f32.store
          local.get 0
          local.get 3
          i32.const 16
          i32.or
          i32.store offset=36
          br 2 (;@1;)
        end
        local.get 1
        f32.load offset=8
        local.tee 12
        local.get 12
        f32.sub
        local.get 1
        f32.load offset=20
        local.tee 14
        f32.mul
        local.tee 13
        local.get 13
        f32.ne
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store8 offset=40
          local.get 0
          i32.const 0
          i32.store8
          br 2 (;@1;)
        end
        local.get 0
        i32.const 1
        i32.store8 offset=40
        local.get 0
        i32.const 1065353216
        i32.store offset=32
        local.get 0
        i64.const 0
        i64.store offset=24 align=4
        local.get 0
        i64.const 4575657221408423936
        i64.store offset=12 align=4
        local.get 0
        i64.const 1065353216
        i64.store align=4
        local.get 0
        local.get 14
        f32.neg
        f32.store offset=20
        local.get 0
        local.get 12
        f32.neg
        f32.store offset=8
        local.get 0
        i32.const 17
        i32.const 17
        i32.const 16
        local.get 14
        f32.const 0x0p+0 (;=0;)
        f32.ne
        select
        local.get 12
        f32.const 0x0p+0 (;=0;)
        f32.ne
        select
        i32.store offset=36
        br 1 (;@1;)
      end
      local.get 1
      f32.load offset=16
      f64.promote_f32
      local.set 6
      local.get 1
      f32.load
      f64.promote_f32
      local.set 7
      f64.const 0x0p+0 (;=0;)
      f64.const 0x1p+0 (;=1;)
      block (result f64)  ;; label = @2
        local.get 4
        i32.const 8
        i32.and
        local.tee 5
        if  ;; label = @3
          local.get 1
          f32.load offset=28
          f64.promote_f32
          local.tee 8
          local.get 1
          f32.load offset=12
          f64.promote_f32
          local.tee 9
          f64.mul
          local.get 6
          local.get 1
          f32.load offset=24
          f64.promote_f32
          local.tee 10
          f64.mul
          f64.sub
          local.get 1
          f32.load offset=8
          f64.promote_f32
          f64.mul
          local.get 6
          local.get 1
          f32.load offset=32
          f64.promote_f32
          local.tee 6
          f64.mul
          local.get 1
          f32.load offset=20
          f64.promote_f32
          local.tee 11
          local.get 8
          f64.mul
          f64.sub
          local.get 7
          f64.mul
          local.get 11
          local.get 10
          f64.mul
          local.get 6
          local.get 9
          f64.mul
          f64.sub
          local.get 1
          f32.load offset=4
          f64.promote_f32
          f64.mul
          f64.add
          f64.add
          br 1 (;@2;)
        end
        local.get 7
        local.get 6
        f64.mul
        local.get 1
        f32.load offset=4
        f64.promote_f32
        local.get 1
        f32.load offset=12
        f64.promote_f32
        f64.mul
        f64.sub
      end
      local.tee 6
      f64.div
      local.get 6
      f32.demote_f64
      f32.abs
      f32.const 0x1p-36 (;=1.45519e-11;)
      f32.le
      select
      local.tee 6
      f64.const 0x0p+0 (;=0;)
      f64.eq
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store8 offset=40
        local.get 0
        i32.const 0
        i32.store8
        br 1 (;@1;)
      end
      i32.const 0
      local.set 3
      local.get 1
      f32.load offset=16
      local.set 12
      block  ;; label = @2
        local.get 5
        if  ;; label = @3
          local.get 2
          local.get 6
          local.get 12
          local.get 1
          f32.load offset=32
          f32.mul
          local.get 1
          f32.load offset=20
          local.get 1
          f32.load offset=28
          f32.mul
          f32.sub
          f64.promote_f32
          f64.mul
          f32.demote_f64
          f32.store offset=8
          local.get 2
          local.get 6
          local.get 1
          f32.load offset=8
          local.get 1
          f32.load offset=28
          f32.mul
          local.get 1
          f32.load offset=4
          local.get 1
          f32.load offset=32
          f32.mul
          f32.sub
          f64.promote_f32
          f64.mul
          f32.demote_f64
          f32.store offset=12
          local.get 2
          local.get 6
          local.get 1
          f32.load offset=4
          local.get 1
          f32.load offset=20
          f32.mul
          local.get 1
          f32.load offset=8
          local.get 1
          f32.load offset=16
          f32.mul
          f32.sub
          f64.promote_f32
          f64.mul
          f32.demote_f64
          f32.store offset=16
          local.get 2
          local.get 6
          local.get 1
          f32.load offset=20
          local.get 1
          f32.load offset=24
          f32.mul
          local.get 1
          f32.load offset=12
          local.get 1
          f32.load offset=32
          f32.mul
          f32.sub
          f64.promote_f32
          f64.mul
          f32.demote_f64
          f32.store offset=20
          local.get 2
          local.get 6
          local.get 1
          f32.load
          local.get 1
          f32.load offset=32
          f32.mul
          local.get 1
          f32.load offset=8
          local.get 1
          f32.load offset=24
          f32.mul
          f32.sub
          f64.promote_f32
          f64.mul
          f32.demote_f64
          f32.store offset=24
          local.get 2
          local.get 6
          local.get 1
          f32.load offset=8
          local.get 1
          f32.load offset=12
          f32.mul
          local.get 1
          f32.load
          local.get 1
          f32.load offset=20
          f32.mul
          f32.sub
          f64.promote_f32
          f64.mul
          f32.demote_f64
          f32.store offset=28
          local.get 2
          local.get 6
          local.get 1
          f32.load offset=12
          local.get 1
          f32.load offset=28
          f32.mul
          local.get 1
          f32.load offset=16
          local.get 1
          f32.load offset=24
          f32.mul
          f32.sub
          f64.promote_f32
          f64.mul
          f32.demote_f64
          f32.store offset=32
          local.get 2
          local.get 6
          local.get 1
          f32.load offset=4
          local.get 1
          f32.load offset=24
          f32.mul
          local.get 1
          f32.load
          local.get 1
          f32.load offset=28
          f32.mul
          f32.sub
          f64.promote_f32
          f64.mul
          f32.demote_f64
          f32.store offset=36
          local.get 2
          local.get 6
          local.get 1
          f32.load
          local.get 1
          f32.load offset=16
          f32.mul
          local.get 1
          f32.load offset=4
          local.get 1
          f32.load offset=12
          f32.mul
          f32.sub
          f64.promote_f32
          f64.mul
          f32.demote_f64
          f32.store offset=40
          br 1 (;@2;)
        end
        local.get 2
        local.get 6
        local.get 12
        f64.promote_f32
        f64.mul
        f32.demote_f64
        f32.store offset=8
        local.get 2
        local.get 6
        local.get 1
        f32.load offset=4
        f32.neg
        f64.promote_f32
        f64.mul
        f32.demote_f64
        f32.store offset=12
        local.get 2
        local.get 6
        local.get 1
        f32.load offset=4
        f64.promote_f32
        local.get 1
        f32.load offset=20
        f64.promote_f32
        f64.mul
        local.get 1
        f32.load offset=16
        f64.promote_f32
        local.get 1
        f32.load offset=8
        f64.promote_f32
        f64.mul
        f64.sub
        f64.mul
        f32.demote_f64
        f32.store offset=16
        local.get 2
        local.get 6
        local.get 1
        f32.load offset=12
        f32.neg
        f64.promote_f32
        f64.mul
        f32.demote_f64
        f32.store offset=20
        local.get 2
        local.get 6
        local.get 1
        f32.load
        f64.promote_f32
        f64.mul
        f32.demote_f64
        f32.store offset=24
        local.get 1
        f32.load offset=12
        local.set 12
        local.get 1
        f32.load offset=8
        local.set 14
        local.get 1
        f32.load
        local.set 13
        local.get 1
        f32.load offset=20
        local.set 15
        local.get 2
        i64.const 0
        i64.store offset=32 align=4
        local.get 2
        local.get 6
        local.get 12
        f64.promote_f32
        local.get 14
        f64.promote_f32
        f64.mul
        local.get 13
        f64.promote_f32
        local.get 15
        f64.promote_f32
        f64.mul
        f64.sub
        f64.mul
        f32.demote_f64
        f32.store offset=28
        local.get 2
        f32.const 0x1p+0 (;=1;)
        f32.store offset=40
      end
      block  ;; label = @2
        local.get 2
        f32.load offset=8
        local.tee 12
        local.get 12
        f32.sub
        local.get 2
        f32.load offset=12
        f32.mul
        local.get 2
        f32.load offset=16
        f32.mul
        local.get 2
        f32.load offset=20
        f32.mul
        local.get 2
        f32.load offset=24
        f32.mul
        local.get 2
        f32.load offset=28
        f32.mul
        local.get 2
        f32.load offset=32
        f32.mul
        local.get 2
        f32.load offset=36
        f32.mul
        local.get 2
        f32.load offset=40
        f32.mul
        local.tee 12
        local.get 12
        f32.ne
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store8
          br 1 (;@2;)
        end
        local.get 2
        local.get 4
        i32.store offset=44
        local.get 0
        local.get 2
        v128.load offset=8 align=4
        v128.store align=4
        local.get 0
        local.get 2
        i64.load offset=40 align=4
        i64.store offset=32 align=4
        local.get 0
        local.get 2
        v128.load offset=24 align=4
        v128.store offset=16 align=4
        i32.const 1
        local.set 3
      end
      local.get 0
      local.get 3
      i32.store8 offset=40
    end
    local.get 2
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 304
  ;; Public source: SkPaintFilterCanvas::~SkPaintFilterCanvas() | src/utils/SkPaintFilterCanvas.cpp | match: likely
  ;; Initial table slot: 2, 934, 1027, 1032, 1051, 1140, 1172, 1211, 1253, 1352, 1384, 1414, 1997, 2081, 2128, 2225, 2428, 2689, 2858, 2978, 3070, 3155, 3161, 3222, 3228, 3240, 3434, 3853, 3892, 4093, 4143, 4188, 4210, 4253, 4276, 4357, 4784, 4817, 4832, 4865, 4916, 5420, 5466, 5898, 5959, 6002, 6199, 6447, 6476, 6824, 6839, 6875, 6886, 6893, 6915, 6951, 6986, 6995, 7136, 7141, 7148, 7186, 7242, 7256, 7298, 7382, 7384, 7791, 7812, 7862, 8066, 8197, 8599, 8663, 8730, 8732, 8814, 8838, 8878, 8882
  (func $fn_304 (type 0) (param i32)
    unreachable)
  ;; Function 305
  ;; Public source: ures_closeBundle(UResourceBundle*, signed char) | third_party/externals/icu/source/common/uresbund.cpp | match: close
  (func $fn_305 (type 0) (param i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.tee 1
      if  ;; label = @2
        i32.const 1856760
        call $fn_409
        loop  ;; label = @3
          local.get 1
          local.get 1
          i32.load offset=64
          i32.const 1
          i32.sub
          i32.store offset=64
          local.get 1
          i32.load offset=8
          local.tee 1
          br_if 0 (;@3;)
        end
        i32.const 1856784
        i32.atomic.load
        drop
      end
      local.get 0
      i32.load offset=8
      local.tee 1
      if  ;; label = @2
        local.get 1
        call $fn_214
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=16
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 0
        i32.const 20
        i32.add
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        call $fn_214
      end
      local.get 0
      i32.const 0
      i32.store offset=84
      local.get 0
      i32.const 0
      i32.store offset=16
      local.get 0
      i32.load offset=96
      i32.const 19700503
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=100
      i32.const 19641227
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      call $fn_214
    end)
  ;; Function 306
  ;; Public source: GrVertexChunkBuilder::allocChunk(int) | src/gpu/ganesh/GrVertexChunkArray.cpp | match: close
  (func $fn_306 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    i32.load offset=4
    local.tee 1
    i32.const 12
    i32.add
    local.set 2
    block  ;; label = @1
      local.get 1
      i32.load offset=16
      local.tee 1
      if  ;; label = @2
        local.get 2
        i32.load
        local.get 1
        i32.const 12
        i32.mul
        i32.add
        i32.const 8
        i32.sub
        local.get 0
        i32.load offset=20
        i32.store
        br 1 (;@1;)
      end
      local.get 0
      i32.const 1
      i32.const 524288
      local.get 0
      i32.load offset=8
      i32.div_u
      local.tee 1
      local.get 1
      i32.const 1
      i32.le_u
      select
      local.tee 1
      local.get 0
      i32.load offset=12
      local.tee 3
      local.get 1
      local.get 3
      i32.lt_s
      select
      i32.store offset=12
    end
    local.get 0
    i32.const 0
    i32.store offset=20
    local.get 2
    i32.const 1
    call $fn_6301
    local.tee 2
    i64.const 0
    i64.store align=4
    local.get 5
    local.get 0
    i32.load
    local.tee 3
    local.get 0
    i32.load offset=8
    i32.const 1
    local.get 0
    i32.load offset=12
    local.tee 4
    local.get 4
    i32.const 0
    i32.le_s
    select
    local.tee 1
    local.get 1
    local.get 2
    local.get 2
    i32.const 8
    i32.add
    local.tee 6
    local.get 0
    i32.const 24
    i32.add
    local.tee 1
    local.get 3
    i32.load
    i32.load offset=20
    call_indirect (type 17)
    i32.store offset=12
    local.get 0
    local.get 5
    i32.load offset=12
    local.tee 3
    i32.store offset=16
    block  ;; label = @1
      local.get 4
      i32.const 1
      i32.le_s
      br_if 0 (;@1;)
      local.get 3
      br_if 0 (;@1;)
      local.get 0
      i32.const 32768
      local.get 0
      i32.load offset=8
      local.tee 3
      i32.div_u
      local.tee 4
      i32.const 1
      local.get 4
      select
      local.tee 4
      i32.store offset=12
      local.get 5
      local.get 0
      i32.load
      local.tee 7
      local.get 3
      i32.const 1
      local.get 4
      local.get 2
      local.get 6
      local.get 1
      local.get 7
      i32.load
      i32.load offset=20
      call_indirect (type 17)
      i32.store offset=8
      local.get 0
      local.get 5
      i32.load offset=8
      local.tee 3
      i32.store offset=16
    end
    block  ;; label = @1
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.load
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load
            i32.const 0
            i32.gt_s
            br_if 1 (;@3;)
          end
          i32.const 120625
          i32.const 0
          call $fn_423
          local.get 0
          i32.load offset=4
          local.tee 0
          i32.load offset=16
          local.tee 2
          i32.eqz
          br_if 2 (;@1;)
          local.get 0
          local.get 0
          i32.load offset=12
          local.get 2
          i32.const 12
          i32.mul
          i32.add
          i32.const 12
          i32.sub
          i32.load
          local.tee 3
          if (result i32)  ;; label = @4
            local.get 3
            local.get 3
            i32.load
            i32.load offset=12
            call_indirect (type 0)
            local.get 0
            i32.load offset=16
          else
            local.get 2
          end
          i32.const 1
          i32.sub
          i32.store offset=16
          local.get 1
          i32.const 0
          i32.store
          i32.const 0
          br 1 (;@2;)
        end
        local.get 0
        local.get 0
        i32.load offset=12
        local.tee 2
        i32.const 1
        i32.shl
        i32.const 1
        i32.const 16777216
        local.get 0
        i32.load offset=8
        i32.div_u
        local.tee 0
        local.get 0
        i32.const 1
        i32.le_u
        select
        local.tee 0
        local.get 0
        i32.const 1
        i32.shr_u
        local.get 2
        i32.gt_s
        select
        i32.store offset=12
        i32.const 1
      end
      local.get 5
      i32.const 16
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 307
  ;; Direct call path from pencil_make_webgl_gr_context
  ;; Direct callers in the API: pencil_make_webgl_gr_context
  (func $via_make_webgl_gr_context_307 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    block (result i32)  ;; label = @1
      global.get 0
      i32.const 16
      i32.sub
      local.tee 3
      global.set 0
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=8
          i32.eqz
          if  ;; label = @4
            i32.const -1
            local.set 0
            br 1 (;@3;)
          end
          local.get 3
          i32.const 12
          i32.add
          local.get 1
          call $fn_236
          local.set 4
          local.get 0
          i32.load offset=8
          local.tee 2
          i32.eqz
          br_if 1 (;@2;)
          block (result i32)  ;; label = @4
            i32.const -1
            local.get 2
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            drop
            local.get 4
            i32.load
            local.set 5
            local.get 0
            i32.load offset=4
            local.set 6
            i32.const 0
            local.set 1
            local.get 2
            i32.const 1
            i32.ne
            if  ;; label = @5
              local.get 5
              i32.const 8
              i32.add
              local.set 7
              local.get 2
              i32.const 1
              i32.sub
              local.set 1
              i32.const 0
              local.set 0
              loop  ;; label = @6
                local.get 1
                local.get 0
                i32.sub
                i32.const 1
                i32.shr_s
                local.get 0
                i32.add
                local.tee 2
                i32.const 1
                i32.add
                local.get 0
                local.get 6
                local.get 2
                i32.const 2
                i32.shl
                i32.add
                i32.load
                i32.const 8
                i32.add
                local.get 7
                call $fn_235
                i32.const 0
                i32.lt_s
                local.tee 8
                select
                local.tee 0
                local.get 1
                local.get 2
                local.get 8
                select
                local.tee 1
                i32.lt_s
                br_if 0 (;@6;)
              end
            end
            i32.const -2
            local.get 1
            i32.sub
            local.get 6
            local.get 1
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.const 8
            i32.add
            local.tee 0
            local.get 5
            i32.const 8
            i32.add
            local.tee 2
            call $fn_235
            i32.const 0
            i32.lt_s
            br_if 0 (;@4;)
            drop
            local.get 2
            local.get 0
            call $fn_235
            i32.const 31
            i32.shr_s
            local.get 1
            i32.xor
          end
          local.set 0
          local.get 4
          call $fn_209
          drop
        end
        local.get 3
        i32.const 16
        i32.add
        global.set 0
        local.get 0
        br 1 (;@1;)
      end
      unreachable
    end
    i32.const -1
    i32.xor
    i32.const 31
    i32.shr_u)
  ;; Function 308
  ;; Public source: hb_buffer_t::_set_glyph_flags_impl(unsigned int, unsigned int, unsigned int, bool, bool) | third_party/externals/harfbuzz/src/hb-aat-layout.cc (shared by several files) | match: exact
  (func $fn_308 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 v128)
    block  ;; label = @1
      block  ;; label = @2
        local.get 5
        if  ;; label = @3
          local.get 0
          i32.load8_u offset=65
          i32.const 1
          i32.and
          br_if 1 (;@2;)
        end
        local.get 4
        i32.eqz
        if  ;; label = @3
          local.get 2
          local.get 3
          i32.ge_u
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=84
          local.set 6
          local.get 2
          local.set 5
          local.get 3
          local.get 2
          i32.sub
          i32.const 3
          i32.and
          local.tee 0
          if  ;; label = @4
            i32.const 0
            local.set 4
            loop  ;; label = @5
              local.get 6
              local.get 5
              i32.const 20
              i32.mul
              i32.add
              local.tee 7
              local.get 7
              i32.load offset=4
              local.get 1
              i32.or
              i32.store offset=4
              local.get 5
              i32.const 1
              i32.add
              local.set 5
              local.get 4
              i32.const 1
              i32.add
              local.tee 4
              local.get 0
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 2
          local.get 3
          i32.sub
          i32.const -4
          i32.gt_u
          br_if 2 (;@1;)
          loop  ;; label = @4
            local.get 6
            local.get 5
            i32.const 20
            i32.mul
            i32.add
            local.tee 0
            local.get 0
            i32.load offset=4
            local.get 1
            i32.or
            i32.store offset=4
            local.get 0
            local.get 0
            i32.load offset=24
            local.get 1
            i32.or
            i32.store offset=24
            local.get 0
            local.get 0
            i32.load offset=44
            local.get 1
            i32.or
            i32.store offset=44
            local.get 0
            local.get 0
            i32.load offset=64
            local.get 1
            i32.or
            i32.store offset=64
            local.get 5
            i32.const 4
            i32.add
            local.tee 5
            local.get 3
            i32.ne
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        local.get 2
        local.get 3
        i32.eq
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=84
        local.set 6
        block  ;; label = @3
          local.get 0
          i32.load offset=20
          local.tee 9
          i32.const 2
          i32.eq
          if  ;; label = @4
            i32.const -1
            local.set 4
            local.get 2
            local.get 3
            i32.ge_u
            br_if 1 (;@3;)
            local.get 2
            local.set 5
            local.get 3
            local.get 2
            i32.sub
            local.tee 7
            i32.const 5
            i32.ge_u
            if  ;; label = @5
              local.get 2
              local.get 7
              local.get 7
              i32.const 3
              i32.and
              local.tee 4
              i32.const 4
              local.get 4
              select
              i32.sub
              local.tee 8
              i32.add
              local.set 5
              v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
              local.set 14
              i32.const 0
              local.set 7
              loop  ;; label = @6
                local.get 14
                local.get 6
                local.get 2
                local.get 7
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
                local.set 14
                local.get 7
                i32.const 4
                i32.add
                local.tee 7
                local.get 8
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 14
              local.get 14
              local.get 14
              i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
              i32x4.min_u
              local.tee 14
              local.get 14
              local.get 14
              i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
              i32x4.min_u
              i32x4.extract_lane 0
              local.set 4
            end
            loop  ;; label = @5
              local.get 4
              local.get 6
              local.get 5
              i32.const 20
              i32.mul
              i32.add
              i32.load offset=8
              local.tee 7
              local.get 4
              local.get 7
              i32.lt_u
              select
              local.set 4
              local.get 5
              i32.const 1
              i32.add
              local.tee 5
              local.get 3
              i32.ne
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          local.get 6
          local.get 2
          i32.const 20
          i32.mul
          i32.add
          i32.load offset=8
          local.tee 4
          local.get 6
          local.get 3
          i32.const 20
          i32.mul
          i32.add
          i32.const 12
          i32.sub
          i32.load
          local.tee 5
          local.get 4
          local.get 5
          i32.lt_u
          select
          local.set 4
        end
        local.get 0
        local.get 0
        i32.load offset=184
        local.get 2
        local.get 3
        i32.sub
        i32.add
        local.tee 5
        i32.store offset=184
        local.get 5
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store8 offset=64
        end
        block  ;; label = @3
          local.get 9
          i32.const 2
          i32.ne
          if  ;; label = @4
            local.get 6
            local.get 3
            i32.const 20
            i32.mul
            i32.add
            i32.const 12
            i32.sub
            i32.load
            local.set 0
            local.get 4
            local.get 6
            local.get 2
            i32.const 20
            i32.mul
            i32.add
            i32.load offset=8
            i32.eq
            local.tee 5
            br_if 1 (;@3;)
            local.get 0
            local.get 4
            i32.eq
            br_if 1 (;@3;)
          end
          local.get 2
          local.get 3
          i32.ge_u
          br_if 2 (;@1;)
          local.get 2
          i32.const 1
          i32.add
          local.set 5
          local.get 3
          local.get 2
          i32.sub
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 6
            local.get 2
            i32.const 20
            i32.mul
            i32.add
            local.tee 0
            i32.load offset=8
            local.get 4
            i32.ne
            if  ;; label = @5
              local.get 0
              local.get 0
              i32.load offset=4
              local.get 1
              i32.or
              i32.store offset=4
            end
            local.get 2
            i32.const 1
            i32.add
            local.set 2
          end
          local.get 3
          local.get 5
          i32.eq
          br_if 2 (;@1;)
          loop  ;; label = @4
            local.get 6
            local.get 2
            i32.const 20
            i32.mul
            i32.add
            local.tee 0
            i32.load offset=8
            local.get 4
            i32.ne
            if  ;; label = @5
              local.get 0
              local.get 0
              i32.load offset=4
              local.get 1
              i32.or
              i32.store offset=4
            end
            local.get 0
            i32.load offset=28
            local.get 4
            i32.ne
            if  ;; label = @5
              local.get 0
              local.get 0
              i32.load offset=24
              local.get 1
              i32.or
              i32.store offset=24
            end
            local.get 2
            i32.const 2
            i32.add
            local.tee 2
            local.get 3
            i32.ne
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        local.get 5
        i32.eqz
        if  ;; label = @3
          local.get 2
          local.get 3
          i32.ge_u
          br_if 2 (;@1;)
          loop  ;; label = @4
            local.get 6
            local.get 2
            i32.const 20
            i32.mul
            i32.add
            local.tee 4
            i32.load offset=8
            local.get 0
            i32.eq
            br_if 3 (;@1;)
            local.get 4
            local.get 4
            i32.load offset=4
            local.get 1
            i32.or
            i32.store offset=4
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            local.get 3
            i32.ne
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        local.get 2
        local.get 3
        i32.ge_u
        br_if 1 (;@1;)
        loop  ;; label = @3
          local.get 6
          local.get 3
          i32.const 20
          i32.mul
          i32.add
          local.tee 0
          i32.const 12
          i32.sub
          i32.load
          local.get 4
          i32.eq
          br_if 2 (;@1;)
          local.get 0
          i32.const 16
          i32.sub
          local.tee 0
          local.get 0
          i32.load
          local.get 1
          i32.or
          i32.store
          local.get 2
          local.get 3
          i32.const 1
          i32.sub
          local.tee 3
          i32.lt_u
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 4
      i32.eqz
      if  ;; label = @2
        block  ;; label = @3
          local.get 2
          local.get 0
          i32.load offset=76
          local.tee 6
          i32.ge_u
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=88
          local.set 7
          local.get 2
          local.set 5
          local.get 6
          local.get 2
          i32.sub
          i32.const 3
          i32.and
          local.tee 9
          if  ;; label = @4
            i32.const 0
            local.set 4
            loop  ;; label = @5
              local.get 7
              local.get 5
              i32.const 20
              i32.mul
              i32.add
              local.tee 8
              local.get 8
              i32.load offset=4
              local.get 1
              i32.or
              i32.store offset=4
              local.get 5
              i32.const 1
              i32.add
              local.set 5
              local.get 4
              i32.const 1
              i32.add
              local.tee 4
              local.get 9
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 2
          local.get 6
          i32.sub
          i32.const -3
          i32.ge_u
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 7
            local.get 5
            i32.const 20
            i32.mul
            i32.add
            local.tee 2
            local.get 2
            i32.load offset=4
            local.get 1
            i32.or
            i32.store offset=4
            local.get 2
            local.get 2
            i32.load offset=24
            local.get 1
            i32.or
            i32.store offset=24
            local.get 2
            local.get 2
            i32.load offset=44
            local.get 1
            i32.or
            i32.store offset=44
            local.get 2
            local.get 2
            i32.load offset=64
            local.get 1
            i32.or
            i32.store offset=64
            local.get 5
            i32.const 4
            i32.add
            local.tee 5
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.load offset=68
        local.tee 5
        local.get 3
        i32.ge_u
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=84
        local.set 6
        local.get 3
        local.get 5
        local.tee 2
        i32.sub
        i32.const 3
        i32.and
        local.tee 0
        if  ;; label = @3
          i32.const 0
          local.set 4
          loop  ;; label = @4
            local.get 6
            local.get 2
            i32.const 20
            i32.mul
            i32.add
            local.tee 7
            local.get 7
            i32.load offset=4
            local.get 1
            i32.or
            i32.store offset=4
            local.get 2
            i32.const 1
            i32.add
            local.set 2
            local.get 4
            i32.const 1
            i32.add
            local.tee 4
            local.get 0
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 5
        local.get 3
        i32.sub
        i32.const -4
        i32.gt_u
        br_if 1 (;@1;)
        loop  ;; label = @3
          local.get 6
          local.get 2
          i32.const 20
          i32.mul
          i32.add
          local.tee 0
          local.get 0
          i32.load offset=4
          local.get 1
          i32.or
          i32.store offset=4
          local.get 0
          local.get 0
          i32.load offset=24
          local.get 1
          i32.or
          i32.store offset=24
          local.get 0
          local.get 0
          i32.load offset=44
          local.get 1
          i32.or
          i32.store offset=44
          local.get 0
          local.get 0
          i32.load offset=64
          local.get 1
          i32.or
          i32.store offset=64
          local.get 2
          i32.const 4
          i32.add
          local.tee 2
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=84
      local.set 9
      i32.const -1
      local.set 4
      block  ;; label = @2
        local.get 3
        local.get 0
        i32.load offset=68
        local.tee 5
        i32.eq
        local.tee 11
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=20
        i32.const 2
        i32.eq
        if  ;; label = @3
          local.get 3
          local.get 5
          i32.le_u
          br_if 1 (;@2;)
          local.get 3
          local.get 5
          local.tee 6
          i32.sub
          local.tee 7
          i32.const 5
          i32.ge_u
          if  ;; label = @4
            local.get 6
            local.get 7
            local.get 7
            i32.const 3
            i32.and
            local.tee 4
            i32.const 4
            local.get 4
            select
            i32.sub
            local.tee 8
            i32.add
            local.set 6
            v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
            local.set 14
            i32.const 0
            local.set 7
            loop  ;; label = @5
              local.get 14
              local.get 9
              local.get 5
              local.get 7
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
              local.set 14
              local.get 7
              i32.const 4
              i32.add
              local.tee 7
              local.get 8
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 14
            local.get 14
            local.get 14
            i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
            i32x4.min_u
            local.tee 14
            local.get 14
            local.get 14
            i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
            i32x4.min_u
            i32x4.extract_lane 0
            local.set 4
          end
          loop  ;; label = @4
            local.get 4
            local.get 9
            local.get 6
            i32.const 20
            i32.mul
            i32.add
            i32.load offset=8
            local.tee 7
            local.get 4
            local.get 7
            i32.lt_u
            select
            local.set 4
            local.get 6
            i32.const 1
            i32.add
            local.tee 6
            local.get 3
            i32.ne
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        local.get 9
        local.get 5
        i32.const 20
        i32.mul
        i32.add
        i32.load offset=8
        local.tee 4
        local.get 9
        local.get 3
        i32.const 20
        i32.mul
        i32.add
        i32.const 12
        i32.sub
        i32.load
        local.tee 6
        local.get 4
        local.get 6
        i32.lt_u
        select
        local.set 4
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=76
        local.tee 7
        local.get 2
        i32.eq
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=88
        local.set 8
        block  ;; label = @3
          local.get 0
          i32.load offset=20
          local.tee 12
          i32.const 2
          i32.eq
          if  ;; label = @4
            local.get 2
            local.get 7
            i32.ge_u
            br_if 1 (;@3;)
            block  ;; label = @5
              local.get 7
              local.get 2
              i32.sub
              local.tee 6
              i32.const 5
              i32.lt_u
              if  ;; label = @6
                local.get 2
                local.set 6
                br 1 (;@5;)
              end
              local.get 2
              local.get 6
              local.get 6
              i32.const 3
              i32.and
              local.tee 6
              i32.const 4
              local.get 6
              select
              i32.sub
              local.tee 13
              i32.add
              local.set 6
              local.get 4
              i32x4.splat
              local.set 14
              i32.const 0
              local.set 4
              loop  ;; label = @6
                local.get 14
                local.get 8
                local.get 2
                local.get 4
                i32.add
                i32.const 20
                i32.mul
                i32.add
                local.tee 10
                i32.const 68
                i32.add
                local.get 10
                i32.const 48
                i32.add
                local.get 10
                i32.const 28
                i32.add
                local.get 10
                v128.load32_zero offset=8
                v128.load32_lane 1
                v128.load32_lane 2
                v128.load32_lane 3
                i32x4.min_u
                local.set 14
                local.get 4
                i32.const 4
                i32.add
                local.tee 4
                local.get 13
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 14
              local.get 14
              local.get 14
              i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
              i32x4.min_u
              local.tee 14
              local.get 14
              local.get 14
              i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
              i32x4.min_u
              i32x4.extract_lane 0
              local.set 4
            end
            loop  ;; label = @5
              local.get 4
              local.get 8
              local.get 6
              i32.const 20
              i32.mul
              i32.add
              i32.load offset=8
              local.tee 10
              local.get 4
              local.get 10
              i32.lt_u
              select
              local.set 4
              local.get 6
              i32.const 1
              i32.add
              local.tee 6
              local.get 7
              i32.ne
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          local.get 4
          local.get 8
          local.get 2
          i32.const 20
          i32.mul
          i32.add
          i32.load offset=8
          local.tee 6
          local.get 8
          local.get 7
          i32.const 20
          i32.mul
          i32.add
          i32.const 12
          i32.sub
          i32.load
          local.tee 10
          local.get 6
          local.get 10
          i32.lt_u
          select
          local.tee 6
          local.get 4
          local.get 6
          i32.lt_u
          select
          local.set 4
        end
        local.get 0
        local.get 0
        i32.load offset=184
        local.get 2
        local.get 7
        i32.sub
        i32.add
        local.tee 6
        i32.store offset=184
        local.get 6
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store8 offset=64
        end
        block  ;; label = @3
          local.get 12
          i32.const 2
          i32.ne
          if  ;; label = @4
            local.get 8
            local.get 7
            i32.const 20
            i32.mul
            i32.add
            i32.const 12
            i32.sub
            i32.load
            local.set 6
            local.get 4
            local.get 8
            local.get 2
            i32.const 20
            i32.mul
            i32.add
            i32.load offset=8
            i32.eq
            local.tee 10
            br_if 1 (;@3;)
            local.get 4
            local.get 6
            i32.eq
            br_if 1 (;@3;)
          end
          local.get 2
          local.get 7
          i32.ge_u
          br_if 1 (;@2;)
          local.get 2
          i32.const 1
          i32.add
          local.set 10
          local.get 7
          local.get 2
          i32.sub
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 8
            local.get 2
            i32.const 20
            i32.mul
            i32.add
            local.tee 6
            i32.load offset=8
            local.get 4
            i32.ne
            if  ;; label = @5
              local.get 6
              local.get 6
              i32.load offset=4
              local.get 1
              i32.or
              i32.store offset=4
            end
            local.get 2
            i32.const 1
            i32.add
            local.set 2
          end
          local.get 7
          local.get 10
          i32.eq
          br_if 1 (;@2;)
          loop  ;; label = @4
            local.get 8
            local.get 2
            i32.const 20
            i32.mul
            i32.add
            local.tee 6
            i32.load offset=8
            local.get 4
            i32.ne
            if  ;; label = @5
              local.get 6
              local.get 6
              i32.load offset=4
              local.get 1
              i32.or
              i32.store offset=4
            end
            local.get 6
            i32.load offset=28
            local.get 4
            i32.ne
            if  ;; label = @5
              local.get 6
              local.get 6
              i32.load offset=24
              local.get 1
              i32.or
              i32.store offset=24
            end
            local.get 2
            i32.const 2
            i32.add
            local.tee 2
            local.get 7
            i32.ne
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        local.get 10
        i32.eqz
        if  ;; label = @3
          local.get 2
          local.get 7
          i32.ge_u
          br_if 1 (;@2;)
          loop  ;; label = @4
            local.get 8
            local.get 2
            i32.const 20
            i32.mul
            i32.add
            local.tee 10
            i32.load offset=8
            local.get 6
            i32.eq
            br_if 2 (;@2;)
            local.get 10
            local.get 10
            i32.load offset=4
            local.get 1
            i32.or
            i32.store offset=4
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            local.get 7
            i32.ne
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        local.get 2
        local.get 7
        i32.ge_u
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 8
          local.get 7
          i32.const 20
          i32.mul
          i32.add
          local.tee 6
          i32.const 12
          i32.sub
          i32.load
          local.get 4
          i32.eq
          br_if 1 (;@2;)
          local.get 6
          i32.const 16
          i32.sub
          local.tee 6
          local.get 6
          i32.load
          local.get 1
          i32.or
          i32.store
          local.get 2
          local.get 7
          i32.const 1
          i32.sub
          local.tee 7
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 11
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load offset=184
      local.get 5
      local.get 3
      i32.sub
      i32.add
      local.tee 2
      i32.store offset=184
      local.get 2
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store8 offset=64
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=20
        i32.const 2
        i32.ne
        if  ;; label = @3
          local.get 9
          local.get 3
          i32.const 20
          i32.mul
          i32.add
          i32.const 12
          i32.sub
          i32.load
          local.set 0
          local.get 4
          local.get 9
          local.get 5
          i32.const 20
          i32.mul
          i32.add
          i32.load offset=8
          i32.eq
          local.tee 2
          br_if 1 (;@2;)
          local.get 0
          local.get 4
          i32.eq
          br_if 1 (;@2;)
        end
        local.get 3
        local.get 5
        i32.le_u
        br_if 1 (;@1;)
        local.get 5
        i32.const 1
        i32.add
        local.get 3
        local.get 5
        i32.sub
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 9
          local.get 5
          i32.const 20
          i32.mul
          i32.add
          local.tee 0
          i32.load offset=8
          local.get 4
          i32.ne
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load offset=4
            local.get 1
            i32.or
            i32.store offset=4
          end
          local.get 5
          i32.const 1
          i32.add
          local.set 5
        end
        local.get 3
        i32.eq
        br_if 1 (;@1;)
        loop  ;; label = @3
          local.get 9
          local.get 5
          i32.const 20
          i32.mul
          i32.add
          local.tee 0
          i32.load offset=8
          local.get 4
          i32.ne
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load offset=4
            local.get 1
            i32.or
            i32.store offset=4
          end
          local.get 0
          i32.load offset=28
          local.get 4
          i32.ne
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load offset=24
            local.get 1
            i32.or
            i32.store offset=24
          end
          local.get 5
          i32.const 2
          i32.add
          local.tee 5
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 2
      i32.eqz
      if  ;; label = @2
        local.get 3
        local.get 5
        i32.le_u
        br_if 1 (;@1;)
        loop  ;; label = @3
          local.get 9
          local.get 5
          i32.const 20
          i32.mul
          i32.add
          local.tee 2
          i32.load offset=8
          local.get 0
          i32.eq
          br_if 2 (;@1;)
          local.get 2
          local.get 2
          i32.load offset=4
          local.get 1
          i32.or
          i32.store offset=4
          local.get 5
          i32.const 1
          i32.add
          local.tee 5
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 3
      local.get 5
      i32.le_u
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 9
        local.get 3
        i32.const 20
        i32.mul
        i32.add
        local.tee 0
        i32.const 12
        i32.sub
        i32.load
        local.get 4
        i32.eq
        br_if 1 (;@1;)
        local.get 0
        i32.const 16
        i32.sub
        local.tee 0
        local.get 0
        i32.load
        local.get 1
        i32.or
        i32.store
        local.get 5
        local.get 3
        i32.const 1
        i32.sub
        local.tee 3
        i32.lt_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 309
  ;; Public source: hb_buffer_t::message(hb_font_t*, char const*, ...) | third_party/externals/harfbuzz/src/hb-aat-layout.cc (shared by several files) | match: exact
  (func $fn_309 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    i32.const 1
    local.set 4
    local.get 0
    i32.load offset=188
    if  ;; label = @1
      local.get 5
      local.get 3
      i32.store offset=12
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      call $fn_4599
      local.set 4
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 310
  (func $fn_310 (type 0) (param i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=52
    local.tee 1
    i32.const 1
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.load offset=56
      i32.const 4
      i32.const 0
      local.get 1
      select
      i32.add
      local.tee 2
      local.get 1
      i32.const 1
      i32.sub
      local.tee 3
      i32.const 0
      local.get 1
      local.get 3
      i32.ge_u
      select
      i32.const 2
      i32.shl
      i32.add
      local.set 3
      loop  ;; label = @2
        local.get 2
        i32.load
        local.tee 1
        i32.load offset=8
        i32.const 1
        i32.sub
        i32.const -3
        i32.le_u
        if  ;; label = @3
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
        if  ;; label = @3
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
        local.get 2
        i32.const 4
        i32.add
        local.tee 2
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end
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
    i32.const -57005
    i32.atomic.store offset=60
    local.get 0
    i32.atomic.load offset=68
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
      i32.atomic.store offset=68
    end
    local.get 0
    i32.load offset=92
    local.tee 1
    if  ;; label = @1
      local.get 1
      call $free
      local.get 0
      i32.const 0
      i32.store offset=92
    end
    local.get 0
    i64.const 0
    i64.store offset=76 align=4
    local.get 0
    i32.load offset=44
    local.tee 1
    if  ;; label = @1
      loop  ;; label = @2
        local.get 0
        local.get 1
        i32.load offset=32
        i32.store offset=44
        local.get 1
        i32.load offset=8
        i32.const 1
        i32.sub
        i32.const -3
        i32.le_u
        if  ;; label = @3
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
        if  ;; label = @3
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
        local.get 0
        i32.load offset=44
        local.tee 1
        br_if 0 (;@2;)
      end
    end)
  ;; Function 311
  ;; Public source: skia_private::TArray<std::__2::unique_ptr<SkSL::Statement, std::__2::default_delete<SkSL::Statement>>, true>::push_back(std::__2::unique_ptr<SkSL::Statement, std::__2::default_delete<SkSL::Statement>>&&) | src/sksl/SkSLInliner.cpp (shared by several files) | match: exact
  ;; Direct callers in the API: pencil_canvas_draw_glyphs, pencil_canvas_draw_simple_text
  (func $fn_311 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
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
        local.set 4
        local.get 0
        i32.load
        local.get 1
        i32.const 0
        i32.store
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        local.tee 1
        local.get 4
        i32.store
        br 1 (;@1;)
      end
      local.get 2
      i32.const 1073741823
      i32.ge_u
      if  ;; label = @2
        call $fn_230
        local.get 0
        i32.load offset=4
        local.set 2
      end
      local.get 3
      i64.const 1073741823
      i64.store offset=24
      local.get 3
      i32.const 4
      i32.store offset=16
      local.get 3
      i32.const 8
      i32.add
      local.get 3
      i32.const 16
      i32.add
      local.get 2
      i32.const 1
      i32.add
      f64.const 0x1.8p+0 (;=1.5;)
      call $fn_220
      local.get 1
      i32.load
      local.set 4
      local.get 0
      i32.load offset=4
      local.set 2
      local.get 3
      i32.load offset=8
      local.get 1
      i32.const 0
      i32.store
      local.get 2
      i32.const 2
      i32.shl
      local.tee 2
      i32.add
      local.tee 1
      local.get 4
      i32.store
      local.get 3
      i64.load offset=8
      local.set 6
      block  ;; label = @2
        local.get 2
        i32.eqz
        local.tee 4
        br_if 0 (;@2;)
        local.get 4
        br_if 0 (;@2;)
        local.get 6
        i32.wrap_i64
        local.get 0
        i32.load
        local.get 2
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
      local.get 6
      i64.store32
      local.get 0
      local.get 6
      i64.const 33
      i64.shr_u
      i32.wrap_i64
      i32.const 1
      i32.or
      i32.store offset=8
      local.get 0
      i32.load offset=4
      local.set 2
    end
    local.get 0
    local.get 2
    i32.const 1
    i32.add
    i32.store offset=4
    local.get 3
    i32.const 32
    i32.add
    global.set 0
    local.get 1)
  ;; Function 312
  ;; Public source: FT_Stream_Seek | third_party/externals/freetype/src/base/ftbase.c | match: exact
  (func $fn_312 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=20
      local.tee 2
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 0
        i32.const 0
        local.get 2
        call_indirect (type 8)
        i32.eqz
        br_if 1 (;@1;)
        i32.const 85
        return
      end
      local.get 1
      local.get 0
      i32.load offset=4
      i32.le_u
      br_if 0 (;@1;)
      i32.const 85
      return
    end
    local.get 0
    local.get 1
    i32.store offset=8
    i32.const 0)
  ;; Function 313
  ;; Public source: sk_malloc_flags(unsigned long, unsigned int) | src/ports/SkMemory_malloc.cpp | match: exact
  (func $fn_313 (type 3) (param i32 i32) (result i32)
    (local i32)
    block (result i32)  ;; label = @1
      local.get 1
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        i32.const 1
        call $fn_289
        br 1 (;@1;)
      end
      local.get 0
      call $malloc
    end
    local.set 2
    block  ;; label = @1
      local.get 1
      i32.const 2
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      br_if 0 (;@1;)
      call $fn_225
      unreachable
    end
    local.get 2)
  ;; Function 314
  ;; Public source: _hb_ot_shaper_face_data_create | third_party/externals/harfbuzz/src/hb-ot-shape.cc | match: likely
  ;; Initial table slot: 22, 26, 896, 953, 2166, 2212, 2220, 2227, 2260, 2261, 2333, 2336, 2346, 2347, 2350, 2352, 2353, 2364, 2379, 2380, 2383, 2385, 2392, 2401, 2420, 2423, 2430, 2619, 2749, 2753, 2897, 2899, 2931, 2947, 3033, 3151, 3183, 3187, 3238, 3302, 3334, 3346, 3357, 3369, 3394, 3506, 4137, 4308, 5434, 5435, 5438, 5840, 5883, 6305, 6828, 6869, 6907, 6999, 7174, 7198, 7225, 7251, 7274, 7313, 7746, 8072, 8139, 8173, 9000, 9154, 9155, 9157
  (func $fn_314 (type 1) (param i32) (result i32)
    i32.const 1)
  ;; Function 315
  ;; Public source: strstr | match: likely
  ;; Direct call path from pencil_make_webgl_gr_context
  ;; Direct callers in the API: pencil_make_webgl_gr_context
  (func $via_make_webgl_gr_context_315 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.load8_s
    local.tee 2
    i32.eqz
    if  ;; label = @1
      local.get 0
      return
    end
    block  ;; label = @1
      local.get 0
      local.get 2
      call $via_make_webgl_gr_context_353
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load8_u offset=1
      local.tee 4
      i32.eqz
      if  ;; label = @2
        local.get 0
        return
      end
      local.get 0
      i32.load8_u offset=1
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load8_u offset=2
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.load8_u
        local.set 5
        local.get 2
        local.tee 1
        i32.const 0
        i32.ne
        local.set 2
        block  ;; label = @3
          local.get 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load8_u
          i32.const 8
          i32.shl
          local.get 1
          i32.or
          local.tee 3
          local.get 4
          i32.const 255
          i32.and
          local.get 5
          i32.const 8
          i32.shl
          i32.or
          local.tee 5
          i32.eq
          br_if 0 (;@3;)
          local.get 0
          i32.const 1
          i32.add
          local.set 1
          loop  ;; label = @4
            local.get 1
            local.tee 0
            i32.load8_u offset=1
            local.tee 4
            i32.const 0
            i32.ne
            local.set 2
            local.get 4
            i32.eqz
            br_if 1 (;@3;)
            local.get 1
            i32.const 1
            i32.add
            local.set 1
            local.get 3
            i32.const 8
            i32.shl
            i32.const 65280
            i32.and
            local.get 4
            i32.or
            local.tee 3
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.const 0
        local.get 2
        select
        return
      end
      local.get 0
      i32.load8_u offset=2
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load8_u offset=3
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 2
        i32.add
        local.set 2
        local.get 4
        local.tee 3
        i32.const 0
        i32.ne
        local.set 4
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load8_u offset=1
            i32.const 16
            i32.shl
            local.get 0
            i32.load8_u
            i32.const 24
            i32.shl
            i32.or
            local.get 3
            i32.const 8
            i32.shl
            i32.or
            local.tee 3
            local.get 1
            i32.load8_u offset=1
            i32.const 16
            i32.shl
            local.get 1
            i32.load8_u
            i32.const 24
            i32.shl
            i32.or
            local.get 1
            i32.load8_u offset=2
            i32.const 8
            i32.shl
            i32.or
            local.tee 5
            i32.eq
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 2
              i32.const 1
              i32.add
              local.set 0
              local.get 2
              i32.load8_u offset=1
              local.tee 1
              i32.const 0
              i32.ne
              local.set 4
              local.get 1
              i32.eqz
              br_if 2 (;@3;)
              local.get 0
              local.set 2
              local.get 1
              local.get 3
              i32.or
              i32.const 8
              i32.shl
              local.tee 3
              local.get 5
              i32.ne
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          local.get 2
          local.set 0
        end
        local.get 0
        i32.const 2
        i32.sub
        i32.const 0
        local.get 4
        select
        return
      end
      local.get 0
      i32.load8_u offset=3
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load8_u offset=4
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 3
        i32.add
        local.set 2
        local.get 4
        local.tee 3
        i32.const 0
        i32.ne
        local.set 4
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load8_u offset=1
            i32.const 16
            i32.shl
            local.get 0
            i32.load8_u
            i32.const 24
            i32.shl
            i32.or
            local.get 0
            i32.load8_u offset=2
            i32.const 8
            i32.shl
            i32.or
            local.get 3
            i32.or
            local.tee 3
            local.get 1
            i32.load align=1
            local.tee 0
            i32.const 16711935
            i32.and
            i32.const 8
            i32.rotr
            local.get 0
            i32.const 24
            i32.rotr
            i32.const 16711935
            i32.and
            i32.or
            local.tee 5
            i32.eq
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 2
              i32.const 1
              i32.add
              local.set 0
              local.get 2
              i32.load8_u offset=1
              local.tee 1
              i32.const 0
              i32.ne
              local.set 4
              local.get 1
              i32.eqz
              br_if 2 (;@3;)
              local.get 0
              local.set 2
              local.get 3
              i32.const 8
              i32.shl
              local.get 1
              i32.or
              local.tee 3
              local.get 5
              i32.ne
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          local.get 2
          local.set 0
        end
        local.get 0
        i32.const 3
        i32.sub
        i32.const 0
        local.get 4
        select
        return
      end
      global.get 0
      i32.const 1056
      i32.sub
      local.tee 10
      global.set 0
      local.get 10
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=1040
      local.get 10
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=1024
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                local.tee 5
                i32.load8_u
                local.tee 2
                i32.eqz
                if  ;; label = @7
                  i32.const -1
                  local.set 4
                  i32.const 1
                  local.set 1
                  br 1 (;@6;)
                end
                loop  ;; label = @7
                  local.get 0
                  local.get 6
                  i32.add
                  i32.load8_u
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 10
                  local.get 2
                  i32.const 255
                  i32.and
                  i32.const 2
                  i32.shl
                  i32.add
                  local.get 6
                  i32.const 1
                  i32.add
                  local.tee 6
                  i32.store
                  local.get 10
                  i32.const 1024
                  i32.add
                  local.get 2
                  i32.const 3
                  i32.shr_u
                  i32.const 28
                  i32.and
                  i32.add
                  local.tee 1
                  local.get 1
                  i32.load
                  i32.const 1
                  local.get 2
                  i32.shl
                  i32.or
                  i32.store
                  local.get 5
                  local.get 6
                  i32.add
                  i32.load8_u
                  local.tee 2
                  br_if 0 (;@7;)
                end
                i32.const 1
                local.set 1
                i32.const -1
                local.set 4
                local.get 6
                i32.const 1
                i32.gt_u
                br_if 2 (;@4;)
              end
              i32.const -1
              local.set 7
              i32.const 1
              local.set 8
              br 2 (;@3;)
            end
            i32.const 0
            local.set 0
            br 2 (;@2;)
          end
          i32.const 1
          local.set 9
          i32.const 1
          local.set 2
          loop  ;; label = @4
            block (result i32)  ;; label = @5
              local.get 4
              local.get 5
              i32.add
              local.get 2
              i32.add
              i32.load8_u
              local.tee 7
              local.get 1
              local.get 5
              i32.add
              i32.load8_u
              local.tee 8
              i32.eq
              if  ;; label = @6
                local.get 2
                local.get 9
                i32.eq
                if  ;; label = @7
                  local.get 3
                  local.get 9
                  i32.add
                  local.set 3
                  i32.const 1
                  br 2 (;@5;)
                end
                local.get 2
                i32.const 1
                i32.add
                br 1 (;@5;)
              end
              local.get 7
              local.get 8
              i32.gt_u
              if  ;; label = @6
                local.get 1
                local.get 4
                i32.sub
                local.set 9
                local.get 1
                local.set 3
                i32.const 1
                br 1 (;@5;)
              end
              local.get 3
              local.tee 4
              i32.const 1
              i32.add
              local.set 3
              i32.const 1
              local.set 9
              i32.const 1
            end
            local.tee 2
            local.get 3
            i32.add
            local.tee 1
            local.get 6
            i32.lt_u
            br_if 0 (;@4;)
          end
          i32.const -1
          local.set 7
          i32.const 0
          local.set 1
          i32.const 1
          local.set 3
          i32.const 1
          local.set 8
          i32.const 1
          local.set 2
          loop  ;; label = @4
            block (result i32)  ;; label = @5
              local.get 5
              local.get 7
              i32.add
              local.get 2
              i32.add
              i32.load8_u
              local.tee 11
              local.get 3
              local.get 5
              i32.add
              i32.load8_u
              local.tee 12
              i32.eq
              if  ;; label = @6
                local.get 2
                local.get 8
                i32.eq
                if  ;; label = @7
                  local.get 1
                  local.get 8
                  i32.add
                  local.set 1
                  i32.const 1
                  br 2 (;@5;)
                end
                local.get 2
                i32.const 1
                i32.add
                br 1 (;@5;)
              end
              local.get 11
              local.get 12
              i32.lt_u
              if  ;; label = @6
                local.get 3
                local.get 7
                i32.sub
                local.set 8
                local.get 3
                local.set 1
                i32.const 1
                br 1 (;@5;)
              end
              local.get 1
              local.tee 7
              i32.const 1
              i32.add
              local.set 1
              i32.const 1
              local.set 8
              i32.const 1
            end
            local.tee 2
            local.get 1
            i32.add
            local.tee 3
            local.get 6
            i32.lt_u
            br_if 0 (;@4;)
          end
          local.get 9
          local.set 1
        end
        block (result i32)  ;; label = @3
          local.get 5
          local.get 5
          local.get 8
          local.get 1
          local.get 7
          i32.const 1
          i32.add
          local.get 4
          i32.const 1
          i32.add
          i32.gt_u
          local.tee 1
          select
          local.tee 9
          i32.add
          local.get 7
          local.get 4
          local.get 1
          select
          local.tee 11
          i32.const 1
          i32.add
          local.tee 8
          call $fn_219
          if  ;; label = @4
            local.get 11
            local.get 6
            local.get 11
            i32.const -1
            i32.xor
            i32.add
            local.tee 1
            local.get 1
            local.get 11
            i32.lt_u
            select
            i32.const 1
            i32.add
            local.set 9
            i32.const 0
            br 1 (;@3;)
          end
          local.get 6
          local.get 9
          i32.sub
        end
        local.set 3
        local.get 6
        i32.const 63
        i32.or
        local.set 12
        i32.const 0
        local.set 2
        local.get 0
        local.set 4
        loop  ;; label = @3
          local.get 2
          local.set 7
          block  ;; label = @4
            local.get 4
            local.get 0
            local.tee 1
            i32.sub
            local.get 6
            i32.ge_u
            br_if 0 (;@4;)
            i32.const 0
            local.set 0
            local.get 4
            i32.const 0
            local.get 12
            call $fn_471
            local.tee 2
            local.get 4
            local.get 12
            i32.add
            local.get 2
            select
            local.set 4
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            local.get 1
            i32.sub
            local.get 6
            i32.lt_u
            br_if 2 (;@2;)
          end
          i32.const 0
          local.set 2
          local.get 10
          i32.const 1024
          i32.add
          local.get 1
          local.get 6
          i32.add
          local.tee 0
          i32.const 1
          i32.sub
          i32.load8_u
          local.tee 13
          i32.const 3
          i32.shr_u
          i32.const 28
          i32.and
          i32.add
          i32.load
          local.get 13
          i32.shr_u
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 10
          local.get 13
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 0
          local.get 6
          i32.ne
          if  ;; label = @4
            local.get 1
            local.get 6
            local.get 0
            i32.sub
            local.tee 0
            local.get 7
            local.get 0
            local.get 7
            i32.gt_u
            select
            i32.add
            local.set 0
            br 1 (;@3;)
          end
          block  ;; label = @4
            local.get 5
            local.get 8
            local.get 7
            local.get 7
            local.get 8
            i32.lt_u
            local.tee 13
            select
            local.tee 2
            i32.add
            i32.load8_u
            local.tee 0
            i32.eqz
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 1
              local.get 2
              i32.add
              i32.load8_u
              local.get 0
              i32.const 255
              i32.and
              i32.eq
              if  ;; label = @6
                local.get 5
                local.get 2
                i32.const 1
                i32.add
                local.tee 2
                i32.add
                i32.load8_u
                local.tee 0
                br_if 1 (;@5;)
                br 2 (;@4;)
              end
            end
            local.get 1
            local.get 2
            local.get 11
            i32.sub
            i32.add
            local.set 0
            i32.const 0
            local.set 2
            br 1 (;@3;)
          end
          local.get 8
          local.set 2
          block  ;; label = @4
            local.get 13
            i32.eqz
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 5
              local.get 2
              i32.const 1
              i32.sub
              local.tee 2
              i32.add
              i32.load8_u
              local.get 1
              local.get 2
              i32.add
              i32.load8_u
              i32.eq
              if  ;; label = @6
                local.get 2
                local.get 7
                i32.gt_u
                br_if 1 (;@5;)
                br 2 (;@4;)
              end
            end
            local.get 1
            local.get 9
            i32.add
            local.set 0
            local.get 3
            local.set 2
            br 1 (;@3;)
          end
        end
        local.get 1
        local.set 0
      end
      local.get 10
      i32.const 1056
      i32.add
      global.set 0
      local.get 0
      local.set 3
    end
    local.get 3)
  ;; Function 316
  ;; Public source: hb_lazy_loader_t<OT::head, hb_table_lazy_loader_t<OT::head, 1u, true>, hb_face_t, 1u, hb_blob_t>::do_destroy(hb_blob_t*) | third_party/externals/harfbuzz/src/OT/Var/VARC/VARC.cc (shared by several files) | match: exact
  (func $fn_316 (type 0) (param i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 810032
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      call $via_font_collection_clear_caches_210
    end)
  ;; Function 317
  ;; Public source: png_calculate_crc | third_party/externals/libpng/png.c | match: exact
  (func $fn_317 (type 4) (param i32 i32 i32)
    (local i32)
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=212
      local.tee 3
      i32.const 768
      i32.and
      i32.const 768
      i32.ne
      local.get 3
      i32.const 2048
      i32.and
      i32.eqz
      local.get 0
      i32.load8_u offset=383
      i32.const 32
      i32.and
      select
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load offset=408
      local.get 1
      local.get 2
      call $fn_563
      i32.store offset=408
    end)
  ;; Function 318
  ;; Public source: hb_face_t::load_num_glyphs() const | third_party/externals/harfbuzz/src/hb-static.cc | match: likely
  (func $fn_318 (type 1) (param i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.atomic.load offset=64
      local.tee 1
      br_if 0 (;@1;)
      local.get 0
      i32.const -64
      i32.sub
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
        local.get 2
        call $fn_3098
        local.tee 1
        i32.eqz
        if  ;; label = @3
          i32.const 810032
          local.set 1
        end
        local.get 2
        i32.const 0
        local.get 1
        i32.atomic.rmw.cmpxchg
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        call $fn_316
        local.get 2
        i32.atomic.load
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.const 810032
    local.get 1
    i32.load offset=12
    local.get 1
    i32.load offset=16
    i32.const 6
    i32.lt_u
    select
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
    local.tee 0
    i32.atomic.store offset=20
    local.get 0)
  ;; Function 319
  ;; Public source: SkPDFArray::appendScalar(float) | src/pdf/SkPDFTypes.cpp | match: exact
  (func $fn_319 (type 20) (param i32 f32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 5
    i32.store8 offset=12
    local.get 2
    local.get 1
    f32.store offset=8
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 3
      local.get 0
      i32.load offset=12
      i32.lt_u
      if  ;; label = @2
        local.get 3
        local.get 1
        f32.store
        local.get 3
        i32.const 5
        i32.store8 offset=4
        local.get 0
        local.get 3
        i32.const 8
        i32.add
        i32.store offset=8
        br 1 (;@1;)
      end
      local.get 0
      i32.const 4
      i32.add
      local.get 2
      i32.const 8
      i32.add
      call $fn_1173
      local.set 3
      local.get 2
      i32.load8_u offset=12
      local.set 4
      local.get 0
      local.get 3
      i32.store offset=8
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          i32.const 9
          i32.sub
          br_table 0 (;@3;) 0 (;@3;) 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        local.get 2
        i32.const 8
        i32.add
        call $fn_209
        drop
        br 1 (;@1;)
      end
      local.get 2
      i32.load offset=8
      local.set 0
      local.get 2
      i32.const 0
      i32.store offset=8
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 320
  ;; Public source: SkBitmap::SkBitmap(SkBitmap const&) | src/core/SkBitmap.cpp | match: likely
  (func $fn_320 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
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
    local.get 0
    local.get 1
    i64.load offset=4 align=4
    i64.store offset=4 align=4
    local.get 0
    i32.const 12
    i32.add
    local.set 2
    local.get 1
    i32.load offset=12
    local.tee 3
    if  ;; label = @1
      local.get 3
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 2
    local.get 3
    i32.store
    local.get 2
    local.get 1
    i64.load offset=16 align=4
    i64.store offset=4 align=4
    local.get 0
    local.get 1
    i64.load offset=24 align=4
    i64.store offset=24 align=4
    local.get 0)
  ;; Function 321
  ;; Public source: png_warning | third_party/externals/libpng/pngerror.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_321 (type 2) (param i32 i32)
    (local i32)
    local.get 0
    i32.eqz
    if  ;; label = @1
      local.get 1
      call $via_image_encode_to_bytes_869
      return
    end
    local.get 0
    i32.load offset=172
    local.tee 2
    i32.eqz
    if  ;; label = @1
      local.get 1
      call $via_image_encode_to_bytes_869
      return
    end
    local.get 0
    local.get 1
    local.get 2
    call_indirect (type 2))
  ;; Function 322
  ;; Public source: ft_validator_error | third_party/externals/freetype/src/base/ftbase.c | match: exact
  (func $fn_322 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    i32.store offset=168
    local.get 0
    i32.const 1
    call $via_image_encode_to_bytes_484
    unreachable)
  ;; Function 323
  ;; Public source: SkFloatToDecimal(float, char*) | src/utils/SkFloatToDecimal.cpp | match: exact
  (func $fn_323 (type 82) (param f32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f64 f64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 10
    global.set 0
    block (result i32)  ;; label = @1
      f32.const -0x1.fffffep+127 (;=-3.40282e+38;)
      f32.const 0x1.fffffep+127 (;=3.40282e+38;)
      local.get 0
      local.get 0
      f32.const inf (;=inf;)
      f32.eq
      select
      local.tee 0
      local.get 0
      f32.const -inf (;=-inf;)
      f32.eq
      select
      local.tee 0
      i32.reinterpret_f32
      i32.const 2147483647
      i32.and
      local.tee 2
      i32.const 1
      i32.sub
      i32.const 8388607
      i32.lt_u
      local.get 2
      i32.const 8388608
      i32.sub
      i32.const 2130706432
      i32.lt_u
      i32.or
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 48
        i32.store16 align=1
        i32.const 1
        br 1 (;@1;)
      end
      local.get 0
      f32.const 0x0p+0 (;=0;)
      f32.lt
      if  ;; label = @2
        local.get 1
        i32.const 45
        i32.store8
        i32.const 1
        local.set 6
        local.get 0
        f32.neg
        local.set 0
      end
      local.get 0
      local.get 10
      call $fn_3657
      drop
      local.get 10
      i32.load
      f64.convert_i32_s
      f64.const 0x1.34413509f79ffp-2 (;=0.30103;)
      f64.mul
      f64.floor
      i32.trunc_sat_f64_s
      local.tee 3
      i32.const 8
      i32.sub
      local.set 7
      block  ;; label = @2
        local.get 3
        i32.const 7
        i32.add
        local.tee 2
        i32.const 16
        i32.ge_u
        if  ;; label = @3
          local.get 3
          i32.const -8
          i32.le_s
          if  ;; label = @4
            f64.const 0x1.1c37937e08p+53 (;=1e+16;)
            f64.const 0x1.c6bf52634p+49 (;=1e+15;)
            i32.const -7
            local.get 3
            i32.sub
            local.tee 2
            i32.const 1
            i32.and
            select
            local.set 20
            local.get 3
            i32.const -8
            i32.eq
            br_if 2 (;@2;)
            f64.const 0x1.4p+3 (;=10;)
            local.set 21
            loop  ;; label = @5
              local.get 20
              local.get 21
              local.get 21
              f64.mul
              local.tee 21
              f64.mul
              local.get 20
              local.get 2
              i32.const 2
              i32.and
              select
              local.set 20
              local.get 2
              i32.const 4
              i32.lt_u
              local.get 2
              i32.const 1
              i32.shr_u
              local.set 2
              i32.eqz
              br_if 0 (;@5;)
            end
            br 2 (;@2;)
          end
          f64.const 0x1.999999999999ap-4 (;=0.1;)
          local.set 21
          f64.const 0x1.999999999999ap-4 (;=0.1;)
          f64.const 0x1p+0 (;=1;)
          local.get 3
          i32.const 1
          i32.and
          select
          local.set 20
          local.get 7
          i32.const 2
          i32.lt_u
          br_if 1 (;@2;)
          local.get 7
          local.set 2
          loop  ;; label = @4
            local.get 20
            local.get 21
            local.get 21
            f64.mul
            local.tee 21
            f64.mul
            local.get 20
            local.get 2
            i32.const 2
            i32.and
            select
            local.set 20
            local.get 2
            i32.const 1
            i32.shr_s
            local.tee 2
            i32.const 2
            i32.ge_u
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        local.get 2
        i32.const 3
        i32.shl
        i32.const 846984
        i32.add
        f64.load
        local.set 20
      end
      local.get 20
      local.get 0
      f64.promote_f32
      local.tee 21
      f64.mul
      f64.const 0x1p-1 (;=0.5;)
      f64.add
      i32.trunc_sat_f64_s
      local.tee 2
      i32.const 167772160
      i32.ge_s
      if  ;; label = @2
        local.get 3
        i32.const 7
        i32.sub
        local.set 7
        local.get 20
        f64.const 0x1.999999999999ap-4 (;=0.1;)
        f64.mul
        local.get 21
        f64.mul
        f64.const 0x1p-1 (;=0.5;)
        f64.add
        i32.trunc_sat_f64_s
        local.set 2
      end
      local.get 2
      i32.const 10
      i32.rem_s
      i32.eqz
      if  ;; label = @2
        loop  ;; label = @3
          local.get 7
          i32.const 1
          i32.add
          local.set 7
          local.get 2
          i32.const 10
          i32.div_s
          local.tee 2
          i32.const 10
          i32.rem_s
          i32.eqz
          br_if 0 (;@3;)
        end
      end
      local.get 1
      local.get 6
      i32.add
      local.set 9
      local.get 7
      i32.const -1
      i32.xor
      local.set 4
      local.get 6
      i32.const 1
      i32.add
      local.tee 8
      local.get 7
      i32.sub
      local.set 13
      local.get 1
      local.get 7
      local.get 8
      i32.add
      local.tee 17
      i32.add
      local.set 12
      i32.const 0
      local.set 3
      loop  ;; label = @2
        local.get 3
        local.tee 16
        local.get 10
        i32.const 7
        i32.add
        i32.add
        local.get 2
        local.get 2
        i32.const 10
        i32.div_s
        local.tee 14
        i32.const 10
        i32.mul
        i32.sub
        i32.store8
        local.get 12
        local.tee 5
        i32.const 1
        i32.add
        local.set 12
        local.get 17
        local.tee 15
        i32.const 1
        i32.add
        local.set 17
        local.get 4
        local.tee 18
        i32.const 1
        i32.sub
        local.set 4
        local.get 13
        local.tee 11
        i32.const 1
        i32.sub
        local.set 13
        local.get 3
        i32.const 1
        i32.add
        local.set 3
        local.get 2
        i32.const 9
        i32.add
        local.get 14
        local.set 2
        i32.const 18
        i32.gt_u
        br_if 0 (;@2;)
      end
      block  ;; label = @2
        local.get 7
        i32.const 0
        i32.ge_s
        if  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 16
              i32.const 15
              i32.lt_u
              if  ;; label = @6
                local.get 9
                local.set 2
                local.get 3
                local.set 4
                br 1 (;@5;)
              end
              local.get 3
              i32.const 15
              i32.and
              local.set 4
              local.get 9
              local.get 3
              i32.const -16
              i32.and
              local.tee 11
              i32.add
              local.set 2
              local.get 10
              i32.const 8
              i32.sub
              local.set 6
              i32.const 0
              local.set 13
              loop  ;; label = @6
                local.get 9
                local.get 13
                i32.add
                local.get 6
                local.get 16
                local.get 13
                i32.sub
                i32.add
                v128.load align=1
                v128.const i32x4 0x30303030 0x30303030 0x30303030 0x30303030
                i8x16.add
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                i8x16.shuffle 15 14 13 12 11 10 9 8 7 6 5 4 3 2 1 0
                v128.store align=1
                local.get 13
                i32.const 16
                i32.add
                local.tee 13
                local.get 11
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 3
              local.get 11
              i32.eq
              br_if 1 (;@4;)
            end
            loop  ;; label = @5
              local.get 2
              local.get 4
              i32.const 1
              i32.sub
              local.tee 4
              local.get 10
              i32.const 7
              i32.add
              i32.add
              i32.load8_u
              i32.const 48
              i32.add
              i32.store8
              local.get 2
              i32.const 1
              i32.add
              local.set 2
              local.get 4
              br_if 0 (;@5;)
            end
          end
          local.get 7
          i32.eqz
          if  ;; label = @4
            local.get 2
            local.set 5
            br 2 (;@2;)
          end
          local.get 7
          i32.eqz
          br_if 1 (;@2;)
          local.get 2
          i32.const 48
          local.get 7
          memory.fill
          br 1 (;@2;)
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 3
                local.get 7
                i32.add
                local.tee 12
                i32.const 0
                i32.gt_s
                if  ;; label = @7
                  local.get 12
                  i32.const 16
                  i32.ge_u
                  if  ;; label = @8
                    local.get 6
                    local.get 12
                    i32.const 2147483632
                    i32.and
                    local.tee 14
                    i32.or
                    local.set 5
                    local.get 3
                    local.get 14
                    i32.sub
                    local.set 3
                    local.get 10
                    i32.const 8
                    i32.sub
                    local.set 11
                    i32.const 0
                    local.set 4
                    loop  ;; label = @9
                      local.get 9
                      local.get 4
                      local.tee 2
                      i32.add
                      local.get 11
                      local.get 16
                      local.get 2
                      i32.sub
                      i32.add
                      v128.load align=1
                      v128.const i32x4 0x30303030 0x30303030 0x30303030 0x30303030
                      i8x16.add
                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                      i8x16.shuffle 15 14 13 12 11 10 9 8 7 6 5 4 3 2 1 0
                      v128.store align=1
                      local.get 2
                      i32.const 16
                      i32.add
                      local.tee 4
                      local.get 14
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 12
                    local.get 14
                    i32.eq
                    br_if 2 (;@6;)
                    local.get 9
                    local.get 14
                    i32.add
                    local.set 9
                    local.get 5
                    local.set 6
                  end
                  loop  ;; label = @8
                    local.get 9
                    local.get 3
                    local.tee 5
                    i32.const 1
                    i32.sub
                    local.tee 3
                    local.get 10
                    i32.const 7
                    i32.add
                    i32.add
                    i32.load8_u
                    i32.const 48
                    i32.add
                    i32.store8
                    local.get 1
                    local.get 6
                    local.tee 4
                    i32.const 1
                    i32.add
                    local.tee 6
                    i32.add
                    local.set 9
                    local.get 6
                    local.get 15
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  br 2 (;@5;)
                end
                local.get 9
                i32.const 46
                i32.store8
                local.get 12
                i32.const 0
                i32.ge_s
                br_if 2 (;@4;)
                i32.const 0
                local.get 7
                local.get 16
                i32.add
                i32.const 1
                i32.const 0
                local.get 12
                i32.sub
                local.tee 2
                local.get 2
                i32.const 0
                i32.gt_s
                select
                i32.add
                i32.sub
                local.tee 2
                if  ;; label = @7
                  local.get 1
                  local.get 8
                  i32.add
                  i32.const 48
                  local.get 2
                  memory.fill
                end
                local.get 11
                i32.const 1
                local.get 18
                local.get 18
                i32.const 0
                i32.gt_s
                select
                i32.sub
                local.set 8
                br 2 (;@4;)
              end
              local.get 5
              i32.const 1
              i32.sub
              local.set 4
              local.get 3
              i32.const 1
              i32.add
              local.set 5
              local.get 1
              local.get 6
              i32.add
              local.get 2
              i32.add
              i32.const 16
              i32.add
              local.set 9
            end
            local.get 9
            i32.const 46
            i32.store8
            local.get 4
            i32.const 2
            i32.add
            local.set 8
            local.get 5
            i32.const 2
            i32.lt_s
            br_if 1 (;@3;)
          end
          i32.const 0
          local.set 5
          block  ;; label = @4
            local.get 3
            local.get 3
            i32.const 0
            i32.ne
            i32.sub
            local.tee 4
            i32.const 47
            local.get 8
            i32.sub
            local.tee 2
            local.get 2
            local.get 4
            i32.gt_u
            select
            i32.const 1
            i32.add
            local.tee 11
            i32.const 16
            i32.lt_u
            if  ;; label = @5
              local.get 3
              local.set 2
              br 1 (;@4;)
            end
            local.get 1
            local.get 8
            i32.add
            local.set 6
            local.get 3
            local.get 11
            i32.const -16
            i32.and
            local.tee 15
            i32.sub
            local.set 2
            local.get 8
            local.get 15
            i32.add
            local.set 8
            local.get 10
            i32.const 8
            i32.sub
            local.set 4
            loop  ;; label = @5
              local.get 5
              local.get 6
              i32.add
              local.get 4
              local.get 3
              local.get 5
              i32.const -1
              i32.xor
              i32.add
              i32.add
              v128.load align=1
              v128.const i32x4 0x30303030 0x30303030 0x30303030 0x30303030
              i8x16.add
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              i8x16.shuffle 15 14 13 12 11 10 9 8 7 6 5 4 3 2 1 0
              v128.store align=1
              local.get 5
              i32.const 16
              i32.add
              local.tee 5
              local.get 15
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 11
            local.get 15
            i32.eq
            br_if 1 (;@3;)
          end
          loop  ;; label = @4
            local.get 1
            local.get 8
            i32.add
            local.get 2
            i32.const 1
            i32.sub
            local.tee 4
            local.get 10
            i32.const 7
            i32.add
            i32.add
            i32.load8_u
            i32.const 48
            i32.add
            i32.store8
            local.get 8
            i32.const 1
            i32.add
            local.tee 8
            i32.const 48
            i32.eq
            br_if 1 (;@3;)
            local.get 2
            i32.const 1
            i32.gt_u
            local.get 4
            local.set 2
            br_if 0 (;@4;)
          end
        end
        local.get 1
        local.get 8
        i32.add
        local.set 5
      end
      local.get 5
      i32.const 0
      i32.store8
      local.get 5
      local.get 1
      i32.sub
    end
    local.get 10
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 324
  ;; Public source: hb_face_get_glyph_count | third_party/externals/harfbuzz/src/hb-face.cc | match: likely
  (func $fn_324 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.atomic.load offset=20
    local.tee 1
    i32.const -1
    i32.eq
    if (result i32)  ;; label = @1
      local.get 0
      call $fn_318
    else
      local.get 1
    end)
  ;; Function 325
  ;; Public source: SkPathBuilder::lineTo(SkPoint) | src/core/SkPathBuilder.cpp | match: exact
  ;; Direct callers in the API: pencil_path_builder_line_to, pencil_path_make_as_winding, pencil_path_make_from_svg
  (func $fn_325 (type 3) (param i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    call $fn_398
    local.get 0
    i32.const 256
    i32.add
    local.get 1
    call $fn_281
    local.get 2
    i32.const 1
    i32.store8 offset=15
    local.get 0
    i32.const 300
    i32.add
    local.get 2
    i32.const 15
    i32.add
    call $fn_333
    local.get 0
    local.get 0
    i32.load offset=396
    i32.const 1
    i32.or
    i32.store offset=396
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 326
  ;; Public source: SkPDFDict::insertObject(char const*, std::__2::unique_ptr<SkPDFObject, std::__2::default_delete<SkPDFObject>>&&) | src/pdf/SkPDFTypes.cpp | match: exact
  (func $fn_326 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 6
    i32.store8 offset=12
    local.get 3
    local.get 1
    i32.store offset=8
    local.get 2
    i32.load
    local.set 1
    local.get 2
    i32.const 0
    i32.store
    local.get 3
    i32.const 12
    i32.store8 offset=4
    local.get 3
    local.get 1
    i32.store
    local.get 0
    block (result i32)  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 1
      local.get 0
      i32.load offset=12
      i32.lt_u
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.const 8
        i32.add
        local.get 3
        call $fn_773
        i32.const 16
        i32.add
        br 1 (;@1;)
      end
      local.get 0
      i32.const 4
      i32.add
      local.get 3
      i32.const 8
      i32.add
      local.get 3
      call $fn_807
    end
    i32.store offset=8
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.load8_u offset=4
          i32.const 9
          i32.sub
          br_table 0 (;@3;) 0 (;@3;) 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        local.get 3
        call $fn_209
        drop
        br 1 (;@1;)
      end
      local.get 3
      i32.load
      local.set 0
      local.get 3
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
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.load8_u offset=12
          i32.const 9
          i32.sub
          br_table 0 (;@3;) 0 (;@3;) 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        local.get 3
        i32.const 8
        i32.add
        call $fn_209
        drop
        br 1 (;@1;)
      end
      local.get 3
      i32.load offset=8
      local.set 0
      local.get 3
      i32.const 0
      i32.store offset=8
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 327
  ;; Public source: SkPDFDict::SkPDFDict(char const*) | src/pdf/SkPDFTypes.cpp | match: likely
  (func $fn_327 (type 3) (param i32 i32) (result i32)
    local.get 0
    v128.const i32x4 0x001bfa50 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 1
    if  ;; label = @1
      local.get 0
      i32.const 60224
      local.get 1
      call $fn_455
    end
    local.get 0)
  ;; Function 328
  ;; Public source: SkSL::Parser::expect(SkSL::Token::Kind, char const*, SkSL::Token*) | src/sksl/SkSLParser.cpp | match: exact
  (func $fn_328 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 4
    global.set 0
    loop  ;; label = @1
      local.get 4
      i32.const 104
      i32.add
      local.get 0
      call $fn_279
      local.get 4
      i32.load offset=104
      local.tee 7
      i32.const 89
      i32.sub
      i32.const 3
      i32.lt_u
      br_if 0 (;@1;)
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        local.get 7
        i32.eq
        if  ;; label = @3
          local.get 3
          i32.eqz
          br_if 1 (;@2;)
          local.get 3
          local.get 4
          i64.load offset=104 align=4
          i64.store align=4
          local.get 3
          local.get 4
          i32.load offset=112
          i32.store offset=8
          br 1 (;@2;)
        end
        local.get 4
        i32.load offset=112
        local.set 8
        local.get 4
        i32.load offset=108
        local.set 9
        local.get 2
        call $fn_218
        local.tee 3
        i32.const 2147483640
        i32.ge_u
        br_if 1 (;@1;)
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.const 11
            i32.ge_u
            if  ;; label = @5
              local.get 3
              i32.const 7
              i32.or
              local.tee 6
              i32.const 1
              i32.add
              call $allocate_or_abort_207
              local.set 5
              local.get 4
              local.get 6
              i32.const 2147483647
              i32.sub
              i32.store offset=36
              local.get 4
              local.get 5
              i32.store offset=28
              local.get 4
              local.get 3
              i32.store offset=32
              br 1 (;@4;)
            end
            local.get 4
            local.get 3
            i32.store8 offset=39
            local.get 4
            i32.const 28
            i32.add
            local.set 5
            local.get 3
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          local.get 2
          local.get 3
          memory.copy
        end
        local.get 3
        local.get 5
        i32.add
        i32.const 0
        i32.store8
        local.get 4
        local.get 4
        i32.const 28
        i32.add
        i32.const 114871
        i32.const 9
        call $fn_260
        local.tee 2
        i32.load offset=8
        i32.store offset=48
        local.get 4
        local.get 2
        i64.load align=4
        i64.store offset=40
        local.get 2
        i64.const 0
        i64.store align=4
        local.get 2
        i32.const 0
        i32.store offset=8
        local.get 4
        i32.const -64
        i32.sub
        local.get 4
        i32.const 40
        i32.add
        i32.const 113779
        i32.const 13
        call $fn_212
        local.tee 2
        i32.load offset=8
        i32.store
        local.get 4
        local.get 2
        i64.load align=4
        i64.store offset=56
        local.get 2
        i64.const 0
        i64.store align=4
        local.get 2
        i32.const 0
        i32.store offset=8
        local.get 4
        i32.load offset=112
        local.tee 3
        i32.const 2147483640
        i32.ge_u
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=56
        local.tee 5
        i32.load8_s offset=11
        local.set 6
        local.get 5
        i32.load
        local.set 10
        local.get 4
        i32.load offset=108
        local.set 11
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.const 11
            i32.ge_u
            if  ;; label = @5
              local.get 3
              i32.const 7
              i32.or
              local.tee 12
              i32.const 1
              i32.add
              call $allocate_or_abort_207
              local.set 2
              local.get 4
              local.get 12
              i32.const 2147483647
              i32.sub
              i32.store offset=24
              local.get 4
              local.get 2
              i32.store offset=16
              local.get 4
              local.get 3
              i32.store offset=20
              br 1 (;@4;)
            end
            local.get 4
            local.get 3
            i32.store8 offset=27
            local.get 4
            i32.const 16
            i32.add
            local.set 2
            local.get 3
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 10
          local.get 5
          local.get 6
          i32.const 0
          i32.lt_s
          select
          local.get 11
          i32.add
          local.get 3
          memory.copy
        end
        local.get 2
        local.get 3
        i32.add
        i32.const 0
        i32.store8
        local.get 4
        local.get 4
        i32.const 56
        i32.add
        local.get 4
        i32.load offset=16
        local.get 4
        i32.const 16
        i32.add
        local.get 4
        i32.load8_s offset=27
        local.tee 2
        i32.const 0
        i32.lt_s
        local.tee 3
        select
        local.get 4
        i32.load offset=20
        local.get 2
        local.get 3
        select
        call $fn_212
        local.tee 2
        i32.load offset=8
        i32.store offset=80
        local.get 4
        local.get 2
        i64.load align=4
        i64.store offset=72
        local.get 2
        i64.const 0
        i64.store align=4
        local.get 2
        i32.const 0
        i32.store offset=8
        local.get 4
        local.get 4
        i32.const 72
        i32.add
        i32.const 113991
        i32.const 1
        call $fn_212
        local.tee 2
        i32.load offset=8
        i32.store offset=96
        local.get 4
        local.get 2
        i64.load align=4
        i64.store offset=88
        local.get 2
        i64.const 0
        i64.store align=4
        local.get 2
        i32.const 0
        i32.store offset=8
        local.get 4
        i32.load offset=92
        local.get 4
        i32.load8_s offset=99
        local.tee 2
        local.get 2
        i32.const 0
        i32.lt_s
        local.tee 2
        select
        local.set 3
        local.get 4
        i32.load offset=88
        local.get 4
        i32.const 88
        i32.add
        local.get 2
        select
        local.set 2
        local.get 0
        i32.load
        i32.load offset=20
        i32.load offset=8
        local.get 4
        local.get 3
        i32.store offset=120
        local.get 4
        local.get 2
        i32.store offset=116
        local.get 4
        local.get 9
        i32.const 0
        i32.lt_s
        if (result i32)  ;; label = @3
          i32.const 16777215
        else
          local.get 9
          i32.const 16777215
          i32.and
          i32.const 255
          local.get 8
          local.get 8
          i32.const 255
          i32.ge_s
          select
          i32.const 24
          i32.shl
          i32.or
        end
        local.tee 2
        i32.store offset=124
        local.get 4
        local.get 2
        i32.store offset=12
        local.get 4
        local.get 4
        i64.load offset=116 align=4
        i64.store
        local.get 4
        i32.const 12
        i32.add
        local.get 4
        call $fn_233
        local.get 4
        i32.load8_s offset=99
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 4
          i32.load offset=96
          drop
          local.get 4
          i32.load offset=88
          call $free
        end
        local.get 4
        i32.load8_s offset=83
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 4
          i32.load offset=80
          drop
          local.get 4
          i32.load offset=72
          call $free
        end
        local.get 4
        i32.load8_s offset=27
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 4
          i32.load offset=24
          drop
          local.get 4
          i32.load offset=16
          call $free
        end
        local.get 4
        i32.load8_s offset=67
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 4
          i32.load offset=64
          drop
          local.get 4
          i32.load offset=56
          call $free
        end
        local.get 4
        i32.load8_s offset=51
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 4
          i32.load offset=48
          drop
          local.get 4
          i32.load offset=40
          call $free
        end
        local.get 4
        i32.load8_s offset=39
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 4
          i32.load offset=36
          drop
          local.get 4
          i32.load offset=28
          call $free
        end
        local.get 0
        i32.const 1
        i32.store8 offset=52
      end
      local.get 4
      i32.const 128
      i32.add
      global.set 0
      local.get 1
      local.get 7
      i32.eq
      return
    end
    call $fn_225
    unreachable)
  ;; Function 329
  ;; Public source: SkRect::intersect(SkRect const&) | src/core/SkRect.cpp | match: exact
  (func $fn_329 (type 3) (param i32 i32) (result i32)
    (local v128 v128)
    local.get 0
    v128.load align=4
    local.tee 2
    local.get 1
    v128.load align=4
    local.tee 3
    local.get 3
    local.get 2
    i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
    local.get 2
    local.get 3
    i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
    f32x4.lt
    v128.bitselect
    local.tee 2
    f32x4.extract_lane 0
    local.get 2
    f32x4.extract_lane 2
    f32.lt
    local.get 2
    f32x4.extract_lane 1
    local.get 2
    f32x4.extract_lane 3
    f32.lt
    i32.and
    local.tee 1
    if  ;; label = @1
      local.get 0
      local.get 2
      v128.store align=4
    end
    local.get 1)
  ;; Function 330
  ;; Public source: SkPoint::Length(float, float) | src/core/SkPoint.cpp | match: exact
  (func $fn_330 (type 83) (param f32 f32) (result f32)
    (local f64 f32 f32)
    local.get 0
    local.get 0
    f32.mul
    local.get 1
    local.get 1
    f32.mul
    f32.add
    local.tee 3
    local.get 3
    f32.sub
    local.tee 4
    local.get 4
    f32.eq
    if  ;; label = @1
      local.get 3
      f32.sqrt
      return
    end
    local.get 0
    f64.promote_f32
    local.tee 2
    local.get 2
    f64.mul
    local.get 1
    f64.promote_f32
    local.tee 2
    local.get 2
    f64.mul
    f64.add
    f64.sqrt
    f32.demote_f64)
  ;; Function 331
  ;; Public source: SkSL::RP::Builder::appendInstruction(SkSL::RP::BuilderOp, SkSL::RP::Builder::SlotList, int, int, int, int) | src/sksl/codegen/SkSLRasterPipelineBuilder.cpp | match: exact
  (func $fn_331 (type 9) (param i32 i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 1
    i32.store
    local.get 5
    local.get 2
    i32.load
    i32.store offset=4
    local.get 2
    i32.load offset=4
    local.set 1
    local.get 5
    i32.const 0
    i32.store offset=24
    local.get 5
    i32.const 0
    i32.store offset=20
    local.get 5
    local.get 4
    i32.store offset=16
    local.get 5
    local.get 3
    i32.store offset=12
    local.get 5
    local.get 1
    i32.store offset=8
    local.get 5
    local.get 0
    i32.load offset=20
    i32.store offset=28
    local.get 0
    local.get 5
    call $fn_337
    local.get 5
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 332
  ;; Public source: FT_Stream_ReadUShort | third_party/externals/freetype/src/base/ftbase.c | match: exact
  (func $fn_332 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    i32.const 85
    local.set 5
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.get 0
      i32.load offset=8
      local.tee 3
      i32.const 1
      i32.add
      i32.le_u
      br_if 0 (;@1;)
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block (result i32)  ;; label = @4
            local.get 0
            i32.load offset=20
            local.tee 6
            if  ;; label = @5
              local.get 0
              local.get 3
              local.get 4
              i32.const 14
              i32.add
              local.tee 7
              i32.const 2
              local.get 6
              call_indirect (type 8)
              i32.const 2
              i32.ne
              br_if 4 (;@1;)
              local.get 0
              i32.load offset=8
              local.set 3
              local.get 7
              br 1 (;@4;)
            end
            local.get 0
            i32.load
            local.tee 2
            i32.eqz
            br_if 1 (;@3;)
            local.get 2
            local.get 3
            i32.add
          end
          i32.load16_u align=1
          local.tee 2
          i32.const 8
          i32.shl
          local.get 2
          i32.const 8
          i32.shr_u
          i32.or
          br 1 (;@2;)
        end
        i32.const 0
      end
      local.set 2
      local.get 0
      local.get 3
      i32.const 2
      i32.add
      i32.store offset=8
      i32.const 0
      local.set 5
    end
    local.get 1
    local.get 5
    i32.store
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 2
    i32.const 65535
    i32.and)
  ;; Function 333
  ;; Public source: skia_private::TArray<bool, true>::push_back(bool&&) | src/sksl/transform/SkSLEliminateUnreachableCode.cpp | match: exact
  ;; Direct callers in the API: pencil_path_builder_arc_to_tangent, pencil_path_builder_r_cubic_to, pencil_path_builder_r_line_to, pencil_path_builder_r_move_to
  (func $fn_333 (type 2) (param i32 i32)
    (local i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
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
        local.get 0
        i32.load
        local.get 2
        i32.add
        local.get 1
        i32.load8_u
        i32.store8
        br 1 (;@1;)
      end
      local.get 2
      i32.const 2147483647
      i32.eq
      if  ;; label = @2
        call $fn_230
        local.get 0
        i32.load offset=4
        local.set 2
      end
      local.get 3
      i64.const 2147483647
      i64.store offset=24
      local.get 3
      i32.const 1
      i32.store offset=16
      local.get 3
      i32.const 8
      i32.add
      local.get 3
      i32.const 16
      i32.add
      local.get 2
      i32.const 1
      i32.add
      f64.const 0x1.8p+0 (;=1.5;)
      call $fn_220
      local.get 0
      i32.load offset=4
      local.tee 2
      local.get 3
      i32.load offset=8
      i32.add
      local.get 1
      i32.load8_u
      i32.store8
      local.get 3
      i64.load offset=8
      local.set 4
      block  ;; label = @2
        local.get 2
        i32.eqz
        local.tee 1
        br_if 0 (;@2;)
        local.get 1
        br_if 0 (;@2;)
        local.get 4
        i32.wrap_i64
        local.get 0
        i32.load
        local.get 2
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
      i32.const 2147483647
      local.get 4
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      local.tee 1
      local.get 1
      i32.const 2147483647
      i32.ge_u
      select
      i32.const 1
      i32.shl
      i32.const 1
      i32.or
      i32.store offset=8
      local.get 0
      i32.load offset=4
      local.set 2
    end
    local.get 0
    local.get 2
    i32.const 1
    i32.add
    i32.store offset=4
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 334
  ;; Public source: pow | match: close
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_334 (type 62) (param f64 f64) (result f64)
    (local f64 f64 f64 f64 f64 i64 i64 i64 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 13
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i64.reinterpret_f64
        local.tee 8
        i64.const 52
        i64.shr_u
        i32.wrap_i64
        local.tee 12
        i32.const 2047
        i32.and
        local.tee 14
        i32.const 1086
        i32.sub
        local.tee 15
        i32.const -129
        i32.gt_u
        local.get 0
        i64.reinterpret_f64
        local.tee 7
        i64.const 52
        i64.shr_u
        i32.wrap_i64
        local.tee 10
        i32.const 2047
        i32.sub
        i32.const -2046
        i32.ge_u
        i32.and
        br_if 0 (;@2;)
        local.get 8
        i64.const 1
        i64.shl
        local.tee 9
        i64.const 9007199254740992
        i64.add
        i64.const 9007199254740993
        i64.lt_u
        if  ;; label = @3
          f64.const 0x1p+0 (;=1;)
          local.set 2
          local.get 7
          i64.const 4607182418800017408
          i64.eq
          br_if 2 (;@1;)
          local.get 9
          i64.eqz
          br_if 2 (;@1;)
          local.get 9
          i64.const -9007199254740991
          i64.lt_u
          local.get 7
          i64.const 1
          i64.shl
          local.tee 7
          i64.const -9007199254740992
          i64.le_u
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 1
            f64.add
            local.set 2
            br 3 (;@1;)
          end
          local.get 7
          i64.const 9214364837600034816
          i64.eq
          br_if 2 (;@1;)
          f64.const 0x0p+0 (;=0;)
          local.get 1
          local.get 1
          f64.mul
          local.get 8
          i64.const 0
          i64.lt_s
          local.get 7
          i64.const 9214364837600034816
          i64.lt_u
          i32.xor
          select
          local.set 2
          br 2 (;@1;)
        end
        local.get 7
        i64.const 1
        i64.shl
        i64.const 9007199254740992
        i64.add
        i64.const 9007199254740993
        i64.lt_u
        if  ;; label = @3
          local.get 0
          local.get 0
          f64.mul
          local.set 2
          local.get 7
          i64.const 0
          i64.lt_s
          if  ;; label = @4
            local.get 2
            f64.neg
            local.get 2
            local.get 8
            call $via_image_encode_to_bytes_6035
            i32.const 1
            i32.eq
            select
            local.set 2
          end
          local.get 8
          i64.const 0
          i64.ge_s
          br_if 2 (;@1;)
          global.get 0
          i32.const 16
          i32.sub
          local.tee 10
          f64.const 0x1p+0 (;=1;)
          local.get 2
          f64.div
          f64.store offset=8
          local.get 10
          f64.load offset=8
          local.set 2
          br 2 (;@1;)
        end
        local.get 7
        i64.const 0
        i64.lt_s
        if  ;; label = @3
          local.get 8
          call $via_image_encode_to_bytes_6035
          local.tee 11
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 0
            f64.sub
            local.tee 0
            local.get 0
            f64.div
            local.set 2
            br 3 (;@1;)
          end
          local.get 10
          i32.const 2047
          i32.and
          local.set 10
          i32.const 262144
          i32.const 0
          local.get 11
          i32.const 1
          i32.eq
          select
          local.set 11
          local.get 0
          i64.reinterpret_f64
          i64.const 9223372036854775807
          i64.and
          local.set 7
        end
        local.get 15
        i32.const -129
        i32.le_u
        if  ;; label = @3
          f64.const 0x1p+0 (;=1;)
          local.set 2
          local.get 7
          i64.const 4607182418800017408
          i64.eq
          br_if 2 (;@1;)
          local.get 14
          i32.const 957
          i32.le_u
          if  ;; label = @4
            local.get 1
            local.get 1
            f64.neg
            local.get 7
            i64.const 4607182418800017408
            i64.gt_u
            select
            f64.const 0x1p+0 (;=1;)
            f64.add
            local.set 2
            br 3 (;@1;)
          end
          local.get 12
          i32.const 2047
          i32.gt_u
          local.get 7
          i64.const 4607182418800017408
          i64.gt_u
          i32.ne
          if  ;; label = @4
            global.get 0
            i32.const 16
            i32.sub
            local.tee 10
            f64.const 0x1p+769 (;=3.10504e+231;)
            f64.store offset=8
            local.get 10
            f64.load offset=8
            f64.const 0x1p+769 (;=3.10504e+231;)
            f64.mul
            local.set 2
            br 3 (;@1;)
          end
          global.get 0
          i32.const 16
          i32.sub
          local.tee 10
          f64.const 0x1p-767 (;=1.28823e-231;)
          f64.store offset=8
          local.get 10
          f64.load offset=8
          f64.const 0x1p-767 (;=1.28823e-231;)
          f64.mul
          local.set 2
          br 2 (;@1;)
        end
        local.get 10
        br_if 0 (;@2;)
        local.get 0
        f64.const 0x1p+52 (;=4.5036e+15;)
        f64.mul
        i64.reinterpret_f64
        i64.const 9223372036854775807
        i64.and
        i64.const 234187180623265792
        i64.sub
        local.set 7
      end
      block (result f64)  ;; label = @2
        local.get 8
        i64.const -134217728
        i64.and
        f64.reinterpret_i64
        local.tee 5
        local.get 13
        local.get 7
        i64.const 4604531861337669632
        i64.sub
        local.tee 8
        i64.const 52
        i64.shr_s
        f64.convert_i64_s
        local.tee 3
        i32.const 888760
        f64.load
        f64.mul
        local.get 8
        i64.const 45
        i64.shr_u
        i32.wrap_i64
        i32.const 127
        i32.and
        i32.const 5
        i32.shl
        local.tee 10
        f64.load offset=888848
        f64.add
        local.get 7
        local.get 8
        i64.const -4503599627370496
        i64.and
        i64.sub
        local.tee 7
        i64.const 2147483648
        i64.add
        i64.const -4294967296
        i64.and
        f64.reinterpret_i64
        local.tee 0
        local.get 10
        f64.load offset=888824
        local.tee 4
        f64.mul
        f64.const -0x1p+0 (;=-1;)
        f64.add
        local.tee 2
        local.get 7
        f64.reinterpret_i64
        local.get 0
        f64.sub
        local.get 4
        f64.mul
        local.tee 4
        f64.add
        local.tee 0
        local.get 3
        i32.const 888752
        f64.load
        f64.mul
        local.get 10
        f64.load offset=888840
        f64.add
        local.tee 3
        local.get 0
        local.get 3
        f64.add
        local.tee 3
        f64.sub
        f64.add
        f64.add
        local.get 4
        local.get 0
        i32.const 888768
        f64.load
        local.tee 4
        f64.mul
        local.tee 6
        local.get 2
        local.get 4
        f64.mul
        local.tee 4
        f64.add
        f64.mul
        f64.add
        local.get 2
        local.get 4
        f64.mul
        local.tee 2
        local.get 3
        local.get 3
        local.get 2
        f64.add
        local.tee 2
        f64.sub
        f64.add
        f64.add
        local.get 0
        local.get 0
        local.get 6
        f64.mul
        local.tee 3
        f64.mul
        local.get 3
        local.get 3
        local.get 0
        i32.const 888816
        f64.load
        f64.mul
        i32.const 888808
        f64.load
        f64.add
        f64.mul
        local.get 0
        i32.const 888800
        f64.load
        f64.mul
        i32.const 888792
        f64.load
        f64.add
        f64.add
        f64.mul
        local.get 0
        i32.const 888784
        f64.load
        f64.mul
        i32.const 888776
        f64.load
        f64.add
        f64.add
        f64.mul
        f64.add
        local.tee 0
        local.get 2
        local.get 2
        local.get 0
        f64.add
        local.tee 2
        f64.sub
        f64.add
        f64.store offset=8
        local.get 2
        i64.reinterpret_f64
        i64.const -134217728
        i64.and
        f64.reinterpret_i64
        local.tee 3
        f64.mul
        local.set 0
        local.get 1
        local.get 5
        f64.sub
        local.get 3
        f64.mul
        local.get 1
        local.get 13
        f64.load offset=8
        local.get 2
        local.get 3
        f64.sub
        f64.add
        f64.mul
        f64.add
        block  ;; label = @3
          local.get 0
          i64.reinterpret_f64
          i64.const 52
          i64.shr_u
          i32.wrap_i64
          i32.const 2047
          i32.and
          local.tee 10
          i32.const 969
          i32.sub
          i32.const 63
          i32.lt_u
          br_if 0 (;@3;)
          local.get 10
          i32.const 969
          i32.lt_u
          if  ;; label = @4
            local.get 0
            f64.const 0x1p+0 (;=1;)
            f64.add
            local.tee 0
            f64.neg
            local.get 0
            local.get 11
            select
            br 2 (;@2;)
          end
          local.get 10
          i32.const 1033
          i32.lt_u
          i32.const 0
          local.set 10
          br_if 0 (;@3;)
          local.get 0
          i64.reinterpret_f64
          i64.const 0
          i64.lt_s
          if  ;; label = @4
            global.get 0
            i32.const 16
            i32.sub
            local.tee 10
            f64.const -0x1p-767 (;=-1.28823e-231;)
            f64.const 0x1p-767 (;=1.28823e-231;)
            local.get 11
            select
            f64.store offset=8
            local.get 10
            f64.load offset=8
            f64.const 0x1p-767 (;=1.28823e-231;)
            f64.mul
            br 2 (;@2;)
          end
          global.get 0
          i32.const 16
          i32.sub
          local.tee 10
          f64.const -0x1p+769 (;=-3.10504e+231;)
          f64.const 0x1p+769 (;=3.10504e+231;)
          local.get 11
          select
          f64.store offset=8
          local.get 10
          f64.load offset=8
          f64.const 0x1p+769 (;=3.10504e+231;)
          f64.mul
          br 1 (;@2;)
        end
        local.get 0
        i32.const 879584
        f64.load
        f64.mul
        i32.const 879592
        f64.load
        local.tee 1
        f64.add
        local.tee 2
        local.get 1
        f64.sub
        local.tee 1
        i32.const 879608
        f64.load
        f64.mul
        local.get 1
        i32.const 879600
        f64.load
        f64.mul
        local.get 0
        f64.add
        f64.add
        f64.add
        local.tee 0
        local.get 0
        f64.mul
        local.tee 1
        local.get 1
        f64.mul
        local.get 0
        i32.const 879640
        f64.load
        f64.mul
        i32.const 879632
        f64.load
        f64.add
        f64.mul
        local.get 1
        local.get 0
        i32.const 879624
        f64.load
        f64.mul
        i32.const 879616
        f64.load
        f64.add
        f64.mul
        local.get 2
        i64.reinterpret_f64
        local.tee 8
        i32.wrap_i64
        i32.const 4
        i32.shl
        i32.const 2032
        i32.and
        local.tee 12
        f64.load offset=879696
        local.get 0
        f64.add
        f64.add
        f64.add
        local.set 0
        local.get 12
        i64.load offset=879704
        local.get 8
        local.get 11
        i64.extend_i32_u
        i64.add
        i64.const 45
        i64.shl
        i64.add
        local.set 7
        local.get 10
        i32.eqz
        if  ;; label = @3
          block (result f64)  ;; label = @4
            local.get 8
            i64.const 2147483648
            i64.and
            i64.eqz
            if  ;; label = @5
              local.get 7
              i64.const 4544132024016830464
              i64.sub
              f64.reinterpret_i64
              local.tee 1
              local.get 0
              f64.mul
              local.get 1
              f64.add
              f64.const 0x1p+1009 (;=5.48612e+303;)
              f64.mul
              br 1 (;@4;)
            end
            local.get 7
            i64.const 4602678819172646912
            i64.add
            local.tee 7
            f64.reinterpret_i64
            local.tee 1
            local.get 0
            f64.mul
            local.tee 3
            local.get 1
            f64.add
            local.tee 0
            f64.abs
            f64.const 0x1p+0 (;=1;)
            f64.lt
            if (result f64)  ;; label = @5
              global.get 0
              i32.const 16
              i32.sub
              local.tee 10
              local.get 10
              f64.const 0x1p-1022 (;=2.22507e-308;)
              f64.store offset=8
              local.get 10
              f64.load offset=8
              f64.const 0x1p-1022 (;=2.22507e-308;)
              f64.mul
              f64.store offset=8
              local.get 7
              i64.const -9223372036854775808
              i64.and
              f64.reinterpret_i64
              local.get 0
              f64.const -0x1p+0 (;=-1;)
              f64.const 0x1p+0 (;=1;)
              local.get 0
              f64.const 0x0p+0 (;=0;)
              f64.lt
              select
              local.tee 2
              f64.add
              local.tee 5
              local.get 3
              local.get 1
              local.get 0
              f64.sub
              f64.add
              local.get 0
              local.get 2
              local.get 5
              f64.sub
              f64.add
              f64.add
              f64.add
              local.get 2
              f64.sub
              local.tee 0
              local.get 0
              f64.const 0x0p+0 (;=0;)
              f64.eq
              select
            else
              local.get 0
            end
            f64.const 0x1p-1022 (;=2.22507e-308;)
            f64.mul
          end
          br 1 (;@2;)
        end
        local.get 7
        f64.reinterpret_i64
        local.tee 1
        local.get 0
        f64.mul
        local.get 1
        f64.add
      end
      local.set 2
    end
    local.get 13
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 335
  (func $fn_335 (type 19) (result i32)
    (local i32)
    i32.const 132
    call $allocate_or_abort_207
    local.tee 0
    i32.const 4367
    i32.store offset=128
    local.get 0
    i32.const 0
    i32.store offset=124
    local.get 0
    i32.const 4368
    i32.store offset=120
    local.get 0
    i32.const 4369
    i32.store offset=116
    local.get 0
    i32.const 4370
    i32.store offset=112
    local.get 0
    i32.const 4371
    i32.store offset=108
    local.get 0
    i32.const 4372
    i32.store offset=104
    local.get 0
    i32.const 4373
    i32.store offset=100
    local.get 0
    i32.const 4374
    i32.store offset=96
    local.get 0
    i32.const 4375
    i32.store offset=92
    local.get 0
    i32.const 4376
    i32.store offset=88
    local.get 0
    i32.const 4377
    i32.store offset=84
    local.get 0
    i32.const 4378
    i32.store offset=80
    local.get 0
    i32.const 4379
    i32.store offset=76
    local.get 0
    i32.const 4380
    i32.store offset=72
    local.get 0
    i32.const 4381
    i32.store offset=68
    local.get 0
    i32.const 4382
    i32.store offset=64
    local.get 0
    i32.const 4383
    i32.store offset=60
    local.get 0
    i32.const 4384
    i32.store offset=56
    local.get 0
    i32.const 4385
    i32.store offset=52
    local.get 0
    i32.const 4386
    i32.store offset=48
    local.get 0
    i32.const 4387
    i32.store offset=44
    local.get 0
    i32.const 4388
    i32.store offset=40
    local.get 0
    i32.const 4389
    i32.store offset=36
    local.get 0
    i32.const 4390
    i32.store offset=32
    local.get 0
    i32.const 4391
    i32.store offset=28
    local.get 0
    i32.const 4392
    i32.store offset=24
    local.get 0
    i32.const 4393
    i32.store offset=20
    local.get 0
    i32.const 4394
    i32.store offset=16
    local.get 0
    i32.const 4395
    i32.store offset=12
    local.get 0
    i32.const 4396
    i32.store offset=8
    local.get 0
    i32.const 4397
    i32.store offset=4
    local.get 0
    i32.const 4398
    i32.store
    local.get 0)
  ;; Function 336
  ;; Public source: icu::UnicodeSet::~UnicodeSet() | third_party/externals/icu/source/common/uniset.cpp | match: exact
  ;; Initial table slot: 3932
  (func $fn_336 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=8
    local.tee 1
    local.get 0
    i32.const 52
    i32.add
    local.tee 2
    i32.ne
    if  ;; label = @1
      local.get 1
      call $fn_214
    end
    local.get 0
    i32.load offset=24
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 2
    local.get 0
    i32.load offset=28
    local.tee 1
    i32.ne
    if  ;; label = @1
      local.get 1
      call $fn_214
    end
    local.get 0
    i32.load offset=44
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=48
    local.tee 1
    if  ;; label = @1
      local.get 1
      call $fn_1103
      call $fn_222
    end
    local.get 0
    i32.load offset=36
    local.tee 1
    if  ;; label = @1
      local.get 1
      call $fn_214
      local.get 0
      i64.const 0
      i64.store offset=36 align=4
    end
    local.get 0)
  ;; Function 337
  ;; Public source: skia_private::TArray<SkSL::RP::Instruction, true>::push_back(SkSL::RP::Instruction&&) | src/sksl/codegen/SkSLRasterPipelineBuilder.cpp | match: exact
  (func $fn_337 (type 2) (param i32 i32)
    (local i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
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
        local.get 0
        i32.load
        local.get 2
        i32.const 5
        i32.shl
        i32.add
        local.tee 2
        local.get 1
        v128.load align=4
        v128.store align=4
        local.get 2
        local.get 1
        v128.load offset=16 align=4
        v128.store offset=16 align=4
        br 1 (;@1;)
      end
      local.get 2
      i32.const 134217727
      i32.ge_u
      if  ;; label = @2
        call $fn_230
        local.get 0
        i32.load offset=4
        local.set 2
      end
      local.get 3
      i64.const 134217727
      i64.store offset=24
      local.get 3
      i32.const 32
      i32.store offset=16
      local.get 3
      i32.const 8
      i32.add
      local.get 3
      i32.const 16
      i32.add
      local.get 2
      i32.const 1
      i32.add
      f64.const 0x1.8p+0 (;=1.5;)
      call $fn_220
      local.get 3
      i32.load offset=8
      local.get 0
      i32.load offset=4
      i32.const 5
      i32.shl
      i32.add
      local.tee 2
      local.get 1
      v128.load align=4
      v128.store align=4
      local.get 2
      local.get 1
      v128.load offset=16 align=4
      v128.store offset=16 align=4
      local.get 3
      i64.load offset=8
      local.set 4
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        i32.const 5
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
      i64.const 36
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
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 338
  ;; Public source: SkRect::join(SkRect const&) | src/core/SkRect.cpp | match: exact
  ;; Direct callers in the API: pencil_text_blob_make_from_rsxform
  (func $fn_338 (type 2) (param i32 i32)
    (local f32 f32 f32 f32 f32)
    block  ;; label = @1
      local.get 1
      f32.load
      local.tee 2
      local.get 1
      f32.load offset=8
      f32.lt
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      f32.load offset=4
      local.get 1
      f32.load offset=12
      f32.lt
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        f32.load
        local.tee 3
        local.get 0
        f32.load offset=8
        local.tee 4
        f32.lt
        if  ;; label = @3
          local.get 0
          f32.load offset=4
          local.tee 5
          local.get 0
          f32.load offset=12
          local.tee 6
          f32.lt
          br_if 1 (;@2;)
        end
        local.get 0
        local.get 1
        v128.load align=4
        v128.store align=4
        return
      end
      local.get 0
      local.get 2
      local.get 3
      local.get 2
      local.get 3
      f32.lt
      select
      f32.store
      local.get 0
      local.get 1
      f32.load offset=4
      local.tee 2
      local.get 5
      local.get 2
      local.get 5
      f32.lt
      select
      f32.store offset=4
      local.get 0
      local.get 1
      f32.load offset=8
      local.tee 2
      local.get 4
      local.get 2
      local.get 4
      f32.gt
      select
      f32.store offset=8
      local.get 0
      local.get 1
      f32.load offset=12
      local.tee 2
      local.get 6
      local.get 2
      local.get 6
      f32.gt
      select
      f32.store offset=12
    end)
  ;; Function 339
  ;; Public source: SkSemaphore::~SkSemaphore() | src/core/SkSemaphore.cpp | match: exact
  (func $fn_339 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=8
    local.tee 1
    if  ;; label = @1
      local.get 1
      call $free
    end
    local.get 0)
  ;; Function 340
  ;; Public source: SkPDFDict::insertInt(char const*, int) | src/pdf/SkPDFTypes.cpp | match: exact
  (func $fn_340 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 6
    i32.store8 offset=12
    local.get 3
    local.get 1
    i32.store offset=8
    local.get 3
    i32.const 1
    i32.store8 offset=4
    local.get 3
    local.get 2
    i32.store
    local.get 0
    block (result i32)  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 1
      local.get 0
      i32.load offset=12
      i32.lt_u
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.const 8
        i32.add
        local.get 3
        call $fn_773
        i32.const 16
        i32.add
        br 1 (;@1;)
      end
      local.get 0
      i32.const 4
      i32.add
      local.get 3
      i32.const 8
      i32.add
      local.get 3
      call $fn_807
    end
    i32.store offset=8
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.load8_u offset=4
          i32.const 9
          i32.sub
          br_table 0 (;@3;) 0 (;@3;) 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        local.get 3
        call $fn_209
        drop
        br 1 (;@1;)
      end
      local.get 3
      i32.load
      local.set 0
      local.get 3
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
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.load8_u offset=12
          i32.const 9
          i32.sub
          br_table 0 (;@3;) 0 (;@3;) 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        local.get 3
        i32.const 8
        i32.add
        call $fn_209
        drop
        br 1 (;@1;)
      end
      local.get 3
      i32.load offset=8
      local.set 0
      local.get 3
      i32.const 0
      i32.store offset=8
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 341
  ;; Public source: SkDynamicMemoryWStream::~SkDynamicMemoryWStream() | src/core/SkStream.cpp | match: exact
  ;; Initial table slot: 47
  ;; Direct callers in the API: pencil_image_encode_to_bytes, pencil_path_to_svg, pencil_picture_serialize
  (func $fn_341 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 908872
    i32.store
    local.get 0
    i32.load offset=4
    local.tee 1
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        i32.load
        local.get 1
        call $free_if_nonzero_208
        local.tee 1
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0)
  ;; Function 342
  ;; Public source: skia_private::TArray<std::__2::unique_ptr<SkSL::Expression, std::__2::default_delete<SkSL::Expression>>, true>::operator=(skia_private::TArray<std::__2::unique_ptr<SkSL::Expression, std::__2::default_delete<SkSL::Expression>>, true>&&) | src/sksl/SkSLConstantFolder.cpp (shared by several files) | match: exact
  (func $fn_342 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    local.get 1
    i32.ne
    if  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 3
      if  ;; label = @2
        local.get 0
        i32.load
        local.tee 2
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.set 5
        loop  ;; label = @3
          local.get 2
          i32.load
          local.set 3
          local.get 2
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
          local.get 2
          i32.const 4
          i32.add
          local.tee 2
          local.get 5
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.const 0
      i32.store offset=4
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=8
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 0
          i32.load8_u offset=8
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 0
            i32.load
            call $free_if_nonzero_208
          end
          local.get 1
          i32.load
          local.set 2
          local.get 1
          i32.const 0
          i32.store
          local.get 0
          local.get 2
          i32.store
          local.get 0
          local.get 0
          i32.load offset=8
          i32.const 1
          i32.and
          local.get 1
          i32.load offset=8
          i32.const -2
          i32.and
          i32.or
          i32.store offset=8
          local.get 1
          local.get 1
          i32.load offset=8
          i32.const 1
          i32.and
          i32.store offset=8
          local.get 0
          local.get 0
          i32.load offset=8
          i32.const 1
          i32.or
          i32.store offset=8
          local.get 0
          local.get 1
          i32.load offset=4
          i32.store offset=4
          br 1 (;@2;)
        end
        local.get 0
        local.get 1
        i32.load offset=4
        local.tee 2
        local.get 0
        i32.load offset=8
        i32.const 1
        i32.shr_u
        i32.gt_s
        if (result i32)  ;; label = @3
          i32.const 0
          local.set 3
          local.get 2
          i32.const 1073741824
          i32.ge_u
          if  ;; label = @4
            call $fn_230
            local.get 0
            i32.load offset=4
            local.set 3
          end
          local.get 4
          i64.const 1073741823
          i64.store offset=24
          local.get 4
          i32.const 4
          i32.store offset=16
          local.get 4
          i32.const 8
          i32.add
          local.get 4
          i32.const 16
          i32.add
          local.get 2
          local.get 3
          i32.add
          f64.const 0x1p+0 (;=1;)
          call $fn_220
          local.get 4
          i32.load offset=12
          local.set 5
          local.get 4
          i32.load offset=8
          local.set 2
          block  ;; label = @4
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
            local.get 2
            local.get 0
            i32.load
            local.get 3
            memory.copy
          end
          local.get 0
          i32.load8_u offset=8
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 0
            i32.load
            call $free_if_nonzero_208
          end
          local.get 0
          local.get 2
          i32.store
          local.get 0
          local.get 5
          i32.const 1
          i32.shr_u
          i32.const 1
          i32.or
          i32.store offset=8
          local.get 1
          i32.load offset=4
        else
          local.get 2
        end
        i32.store offset=4
        local.get 1
        i32.load offset=4
        i32.const 2
        i32.shl
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.get 1
        i32.load
        local.get 2
        memory.copy
      end
      local.get 1
      i32.const 0
      i32.store offset=4
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 343
  ;; Public source: png_crc_finish_critical | third_party/externals/libpng/pngrutil.c | match: close
  (func $fn_343 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 1024
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.eqz
      if  ;; label = @2
        loop  ;; label = @3
          local.get 1
          i32.const 1025
          i32.lt_u
          local.get 1
          i32.const 1024
          i32.sub
          local.set 1
          i32.eqz
          br_if 0 (;@3;)
          br 2 (;@1;)
        end
        unreachable
      end
      loop  ;; label = @2
        local.get 0
        local.get 4
        i32.const 1024
        local.get 1
        local.get 1
        i32.const 1024
        i32.ge_u
        select
        local.tee 3
        call $fn_452
        local.get 0
        local.get 4
        local.get 3
        call $fn_317
        local.get 1
        local.get 3
        i32.sub
        local.tee 1
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load offset=212
                  local.tee 1
                  i32.const 2048
                  i32.and
                  br_if 0 (;@7;)
                  i32.const 0
                  local.set 2
                  br 1 (;@6;)
                end
                local.get 0
                i32.load offset=212
                local.set 1
                i32.const 1
                local.set 2
                local.get 0
                i32.load8_u offset=383
                i32.const 32
                i32.and
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 0
              i32.const 129
              i32.store offset=824
              local.get 0
              local.get 4
              i32.const 4
              call $fn_452
              local.get 1
              i32.const 768
              i32.and
              i32.const 768
              i32.eq
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
            local.get 0
            i32.const 129
            i32.store offset=824
            local.get 0
            local.get 4
            i32.const 4
            call $fn_452
            local.get 1
            i32.const 2048
            i32.and
            i32.eqz
            br_if 1 (;@3;)
          end
          i32.const 0
          br 1 (;@2;)
        end
        i32.const 0
        local.get 0
        i32.load offset=408
        local.get 4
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
        i32.eq
        br_if 0 (;@2;)
        drop
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            if  ;; label = @5
              local.get 0
              i32.load8_u offset=383
              i32.const 32
              i32.and
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 0
            i32.load8_u offset=213
            i32.const 2
            i32.and
            i32.eqz
            br_if 1 (;@3;)
            br 3 (;@1;)
          end
          local.get 0
          i32.load8_u offset=213
          i32.const 4
          i32.and
          i32.eqz
          br_if 2 (;@1;)
        end
        local.get 0
        i32.const 39101
        call $fn_2076
        i32.const 1
      end
      local.get 4
      i32.const 1024
      i32.add
      global.set 0
      return
    end
    local.get 0
    i32.const 39101
    call $fn_758
    unreachable)
  ;; Function 344
  ;; Public source: bool* hb_vector_t<bool, false>::push<bool&>(bool&) | third_party/externals/harfbuzz/src/hb-paint-bounded.cc | match: exact
  (func $fn_344 (type 2) (param i32 i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 3
      local.get 0
      i32.load
      local.tee 2
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 3
        i32.const 1
        i32.add
        local.tee 4
        local.get 2
        i32.le_u
        br_if 1 (;@1;)
        local.get 2
        local.set 3
        loop  ;; label = @3
          local.get 4
          local.get 3
          local.get 3
          i32.const 1
          i32.shr_u
          i32.add
          i32.const 8
          i32.add
          local.tee 3
          i32.gt_u
          br_if 0 (;@3;)
        end
        local.get 0
        i32.load offset=8
        local.set 4
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              if (result i32)  ;; label = @6
                local.get 4
              else
                local.get 4
                br_if 1 (;@5;)
                i32.const 0
              end
              local.get 3
              call $fn_229
              local.tee 4
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
            local.get 3
            call $malloc
            local.tee 4
            i32.eqz
            br_if 1 (;@3;)
            local.get 0
            i32.load offset=4
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            local.get 0
            i32.load offset=8
            local.get 2
            memory.copy
          end
          local.get 0
          local.get 3
          i32.store
          local.get 0
          local.get 4
          i32.store offset=8
          br 2 (;@1;)
        end
        local.get 3
        local.get 0
        i32.load
        local.tee 2
        i32.le_u
        br_if 1 (;@1;)
        local.get 0
        local.get 2
        i32.const -1
        i32.xor
        i32.store
      end
      i32.const 1858944
      i32.const 810032
      i32.load8_u
      i32.store8
      return
    end
    local.get 0
    local.get 0
    i32.load offset=4
    local.tee 2
    i32.const 1
    i32.add
    i32.store offset=4
    local.get 2
    local.get 0
    i32.load offset=8
    i32.add
    local.get 1
    i32.load8_u
    i32.store8)
  ;; Function 345
  ;; Public source: SkPathBuilder::~SkPathBuilder() | src/core/SkPathBuilder.cpp | match: exact
  ;; Direct callers in the API: pencil_contour_measure_get_segment, pencil_paragraph_get_path, pencil_path_builder_dispose, pencil_path_make_as_winding, pencil_path_make_dashed, pencil_path_make_from_svg, pencil_path_make_stroked, pencil_path_trim
  (func $fn_345 (type 1) (param i32) (result i32)
    local.get 0
    i32.load8_u offset=384
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=376
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load8_u offset=308
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=300
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load8_u offset=264
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=256
      call $free_if_nonzero_208
    end
    local.get 0)
  ;; Function 346
  (func $fn_346 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 0
    i32.load offset=4
    local.get 0
    i32.load8_s offset=11
    local.tee 2
    local.get 2
    i32.const 0
    i32.lt_s
    select
    local.tee 3
    local.get 1
    i32.lt_u
    if  ;; label = @1
      local.get 0
      local.get 1
      local.get 3
      i32.sub
      call $fn_3646
      return
    end
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.store offset=4
        local.get 0
        i32.load
        local.set 0
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      i32.const 127
      i32.and
      i32.store8 offset=11
    end
    local.get 0
    local.get 1
    i32.add
    i32.const 0
    i32.store8)
  ;; Function 347
  ;; Public source: GrImageInfo::GrImageInfo(GrImageInfo const&) | src/gpu/ganesh/GrImageInfo.cpp | match: exact
  (func $fn_347 (type 3) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    call $fn_1854
    local.tee 0
    local.get 1
    i64.load offset=16 align=4
    i64.store offset=16 align=4
    local.get 0)
  ;; Function 348
  ;; Public source: SkPDFArray::reserve(int) | src/pdf/SkPDFTypes.cpp | match: exact
  (func $fn_348 (type 2) (param i32 i32)
    (local i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        local.get 0
        i32.load offset=12
        local.get 0
        i32.load offset=4
        local.tee 2
        i32.sub
        i32.const 3
        i32.shr_s
        i32.le_u
        br_if 0 (;@2;)
        local.get 1
        i32.const 536870912
        i32.ge_u
        br_if 1 (;@1;)
        local.get 2
        local.get 0
        i32.load offset=8
        local.tee 3
        local.get 1
        i32.const 3
        i32.shl
        local.tee 4
        call $allocate_or_abort_207
        local.tee 1
        call $fn_4207
        local.get 0
        local.get 1
        local.get 3
        local.get 2
        i32.sub
        i32.add
        i32.store offset=8
        local.get 0
        i32.load offset=4
        local.set 2
        local.get 0
        local.get 1
        i32.store offset=4
        local.get 0
        i32.load offset=12
        drop
        local.get 0
        local.get 1
        local.get 4
        i32.add
        i32.store offset=12
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        call $free
      end
      return
    end
    call $fn_225
    unreachable)
  ;; Function 349
  ;; Public source: subtag_matches(char const*, char const*, char const*, unsigned int) | third_party/externals/harfbuzz/src/hb-ot-tag.cc | match: exact
  (func $fn_349 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 1
      local.get 0
      i32.sub
      local.get 3
      i32.lt_u
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 0
        local.get 2
        call $via_make_webgl_gr_context_315
        local.tee 0
        i32.const 0
        i32.ne
        local.get 0
        local.get 1
        i32.lt_u
        i32.and
        local.tee 4
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        local.get 3
        i32.add
        local.tee 0
        i32.load8_u
        local.tee 5
        i32.const 48
        i32.sub
        i32.const 255
        i32.and
        i32.const 10
        i32.lt_u
        br_if 0 (;@2;)
        local.get 5
        i32.const -33
        i32.and
        i32.const 65
        i32.sub
        i32.const 255
        i32.and
        i32.const 26
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 4)
  ;; Function 350
  ;; Public source: std::__2::locale::use_facet(std::__2::locale::id&) const | match: likely
  (func $fn_350 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load
    local.set 0
    block  ;; label = @1
      local.get 1
      call $fn_497
      local.tee 1
      local.get 0
      i32.load offset=12
      local.get 0
      i32.load offset=8
      local.tee 0
      i32.sub
      i32.const 2
      i32.shr_s
      i32.lt_u
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 0
        br_if 1 (;@1;)
      end
      call $fn_237
      unreachable
    end
    local.get 0)
  ;; Function 351
  (func $fn_351 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    call $fn_310
    local.get 0
    i32.const -57005
    i32.atomic.store offset=60
    local.get 0
    i32.atomic.load offset=68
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
      i32.atomic.store offset=68
    end
    local.get 0
    i32.load offset=92
    local.tee 1
    if  ;; label = @1
      local.get 1
      call $free
      local.get 0
      i32.const 0
      i32.store offset=92
    end
    local.get 0
    i64.const 0
    i64.store offset=76 align=4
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
    i32.const 0
    i32.store offset=28
    local.get 0
    i32.load offset=36
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=40
      local.set 1
      loop  ;; label = @2
        local.get 1
        i32.load
        call $free
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        local.get 2
        i32.const 1
        i32.sub
        local.tee 2
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load offset=32
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=36
      local.get 0
      i32.load offset=40
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=40
    local.get 0
    i64.const 0
    i64.store offset=32 align=4)
  ;; Function 352
  ;; Public source: skia_private::TArray<SkString, true>::push_back(SkString&&) | src/effects/imagefilters/SkRuntimeImageFilter.cpp (shared by several files) | match: exact
  (func $fn_352 (type 2) (param i32 i32)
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
        call $fn_234
        drop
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
      call $fn_234
      drop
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
  ;; Function 353
  ;; Public source: strchr | match: exact
  ;; Direct call path from pencil_make_webgl_gr_context
  (func $via_make_webgl_gr_context_353 (type 3) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    call $fn_3656
    local.tee 0
    i32.const 0
    local.get 0
    i32.load8_u
    local.get 1
    i32.const 255
    i32.and
    i32.eq
    select)
  ;; Function 354
  ;; Public source: SkPDFArray::appendInt(int) | src/pdf/SkPDFTypes.cpp | match: exact
  (func $fn_354 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 1
    i32.store8 offset=12
    local.get 2
    local.get 1
    i32.store offset=8
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 3
      local.get 0
      i32.load offset=12
      i32.lt_u
      if  ;; label = @2
        local.get 3
        local.get 1
        i32.store
        local.get 3
        i32.const 1
        i32.store8 offset=4
        local.get 0
        local.get 3
        i32.const 8
        i32.add
        i32.store offset=8
        br 1 (;@1;)
      end
      local.get 0
      i32.const 4
      i32.add
      local.get 2
      i32.const 8
      i32.add
      call $fn_1173
      local.set 1
      local.get 2
      i32.load8_u offset=12
      local.set 3
      local.get 0
      local.get 1
      i32.store offset=8
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 9
          i32.sub
          br_table 0 (;@3;) 0 (;@3;) 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        local.get 2
        i32.const 8
        i32.add
        call $fn_209
        drop
        br 1 (;@1;)
      end
      local.get 2
      i32.load offset=8
      local.set 0
      local.get 2
      i32.const 0
      i32.store offset=8
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 355
  ;; Public source: warning_callback | third_party/externals/freetype/src/sfnt/sfnt.c | match: likely
  ;; Initial table slot: 14, 893, 939, 940, 1156, 1790, 2135, 2137, 2138, 2861, 2872, 2932, 3035, 3050, 3432, 3570, 3571, 3580, 3581, 3617, 3618, 3741, 3938, 5457, 6034, 6147, 6471, 6831, 6832, 6843, 6848, 6901, 6908, 6909, 6953, 6987, 7043, 7044, 7149, 7182, 7188, 8191, 8210, 8211, 8685, 8703, 8759, 9003, 9004, 9053, 9058, 9335, 9339
  (func $fn_355 (type 2) (param i32 i32))
  ;; Function 356
  ;; Public source: png_chunk_benign_error | third_party/externals/libpng/pngerror.c | match: exact
  (func $fn_356 (type 2) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 224
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.load8_u offset=214
    i32.const 16
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=380
      local.get 2
      local.get 1
      call $fn_2077
      block  ;; label = @2
        local.get 0
        i32.load offset=172
        local.tee 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          call $via_image_encode_to_bytes_869
          br 1 (;@2;)
        end
        local.get 0
        local.get 2
        local.get 1
        call_indirect (type 2)
      end
      local.get 2
      i32.const 224
      i32.add
      global.set 0
      return
    end
    local.get 0
    local.get 1
    call $fn_758
    unreachable)
  ;; Function 357
  ;; Public source: GrProcessor::operator new(unsigned long) | src/gpu/ganesh/GrProcessor.cpp | match: likely
  (func $fn_357 (type 1) (param i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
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
      local.set 2
      local.get 1
      i32.const 0
      i32.store offset=12
      local.get 1
      i32.const 12
      i32.add
      call $fn_2834
      i32.const 1868412
      local.get 2
      i32.store
      i32.const 1868416
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1868412
    i32.load
    local.get 0
    call $fn_3918
    i32.const 1868408
    i32.const 0
    i32.atomic.store8
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 358
  ;; Public source: SkPDFDict::insertRef(char const*, SkPDFIndirectReference) | src/pdf/SkPDFTypes.cpp | match: exact
  (func $fn_358 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 6
    i32.store8 offset=12
    local.get 3
    local.get 1
    i32.store offset=8
    local.get 3
    i32.const 13
    i32.store8 offset=4
    local.get 3
    local.get 2
    i32.store
    local.get 0
    block (result i32)  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 1
      local.get 0
      i32.load offset=12
      i32.lt_u
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.const 8
        i32.add
        local.get 3
        call $fn_773
        i32.const 16
        i32.add
        br 1 (;@1;)
      end
      local.get 0
      i32.const 4
      i32.add
      local.get 3
      i32.const 8
      i32.add
      local.get 3
      call $fn_807
    end
    i32.store offset=8
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.load8_u offset=4
          i32.const 9
          i32.sub
          br_table 0 (;@3;) 0 (;@3;) 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        local.get 3
        call $fn_209
        drop
        br 1 (;@1;)
      end
      local.get 3
      i32.load
      local.set 0
      local.get 3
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
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.load8_u offset=12
          i32.const 9
          i32.sub
          br_table 0 (;@3;) 0 (;@3;) 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        local.get 3
        i32.const 8
        i32.add
        call $fn_209
        drop
        br 1 (;@1;)
      end
      local.get 3
      i32.load offset=8
      local.set 0
      local.get 3
      i32.const 0
      i32.store offset=8
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 359
  ;; Public source: ucptrie_internalSmallIndex | third_party/externals/icu/source/common/ucptrie.cpp | match: close
  (func $fn_359 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load
    local.tee 2
    local.get 1
    i32.const 8
    i32.shr_u
    i32.const 62
    i32.and
    i32.add
    local.get 2
    local.get 1
    i32.const 14
    i32.shr_s
    i32.const 1
    i32.shl
    i32.add
    i32.const 128
    i32.const 2040
    local.get 0
    i32.load8_u offset=22
    select
    i32.add
    i32.load16_u
    i32.const 1
    i32.shl
    i32.add
    i32.load16_s
    local.tee 5
    i32.const 65535
    i32.and
    local.set 0
    local.get 1
    i32.const 4
    i32.shr_u
    local.tee 3
    i32.const 31
    i32.and
    local.set 4
    block (result i32)  ;; label = @1
      local.get 5
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 2
        local.get 4
        i32.const 1
        i32.shl
        i32.add
        local.get 0
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u
        br 1 (;@1;)
      end
      local.get 2
      local.get 0
      i32.const 32767
      i32.and
      i32.const 1
      i32.shl
      i32.add
      local.get 3
      i32.const 24
      i32.and
      i32.const 1
      i32.shl
      i32.add
      local.get 4
      i32.const 2
      i32.shr_u
      i32.const 6
      i32.and
      i32.add
      local.tee 0
      i32.load16_u
      local.get 3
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
      local.get 0
      local.get 2
      i32.add
      i32.load16_u offset=2
      i32.or
    end
    local.get 1
    i32.const 15
    i32.and
    i32.add)
  ;; Function 360
  (func $fn_360 (type 2) (param i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      i32.load
      local.tee 3
      if  ;; label = @2
        local.get 3
        i32.const 1
        i32.atomic.rmw.add
        drop
      end
      local.get 0
      i32.load
      local.set 2
      local.get 0
      local.get 3
      i32.store
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      call $free
    end
    local.get 0
    local.get 1
    i64.load offset=4 align=4
    i64.store offset=4 align=4)
  ;; Function 361
  ;; Public source: SkRuntimeEffect::uniformSize() const | src/core/SkRuntimeEffect.cpp | match: exact
  ;; Direct callers in the API: pencil_runtime_effect_uniform_size
  (func $fn_361 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=40
    local.tee 1
    local.get 0
    i32.load offset=36
    i32.eq
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 1
    i32.const 12
    i32.sub
    i32.load
    local.tee 0
    i32.const 11
    i32.lt_u
    if  ;; label = @1
      local.get 1
      i32.const 16
      i32.sub
      i32.load
      local.get 1
      i32.const 8
      i32.sub
      i32.load
      local.get 0
      i32.const 2
      i32.shl
      i32.const 361280
      i32.add
      i32.load
      i32.mul
      i32.add
      i32.const 3
      i32.add
      i32.const -4
      i32.and
      return
    end
    unreachable)
  ;; Function 362
  ;; Public source: SkMatrix::mapPoints(SkSpan<SkPoint, 4294967295ul>, SkSpan<SkPoint const, 4294967295ul>) const | src/core/SkMatrix.cpp | match: exact
  (func $fn_362 (type 4) (param i32 i32 i32)
    (local i64 i64)
    local.get 2
    i64.load align=4
    local.set 3
    local.get 1
    i64.load align=4
    local.set 4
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
    local.get 0
    local.get 4
    i32.wrap_i64
    local.get 3
    i32.wrap_i64
    local.get 3
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    local.tee 0
    local.get 4
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    local.tee 1
    local.get 0
    local.get 1
    i32.lt_u
    select
    local.get 2
    i32.const 15
    i32.and
    i32.const 2
    i32.shl
    i32.const 908560
    i32.add
    i32.load
    call_indirect (type 6))
  ;; Function 363
  ;; Public source: cf2_stack_popFixed | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  (func $fn_363 (type 1) (param i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 2
      local.get 0
      i32.load offset=8
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.load offset=4
        local.tee 0
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load
        br_if 1 (;@1;)
        local.get 0
        i32.const 161
        i32.store
        i32.const 0
        return
      end
      local.get 0
      local.get 2
      i32.const 8
      i32.sub
      local.tee 0
      i32.store offset=12
      local.get 0
      i32.load
      local.set 1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.const 4
          i32.sub
          i32.load
          i32.const 1
          i32.sub
          br_table 1 (;@2;) 0 (;@3;) 2 (;@1;)
        end
        local.get 1
        i32.const 16
        i32.shl
        return
      end
      local.get 1
      local.get 1
      i32.const 31
      i32.shr_s
      i32.add
      i32.const -8192
      i32.sub
      i32.const 14
      i32.shr_s
      local.set 1
    end
    local.get 1)
  ;; Function 364
  ;; Public source: SkString::data() | src/core/SkString.cpp | match: close
  ;; Direct callers in the API: pencil_font_mgr_get_family_name, pencil_path_to_svg, pencil_runtime_effect_make_for_blender, pencil_runtime_effect_make_for_color_filter, pencil_runtime_effect_make_for_shader, pencil_typeface_get_family_name
  (func $fn_364 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load
        local.tee 1
        i32.load
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.atomic.load offset=4
        i32.const 1
        i32.eq
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 1
          i32.load
          local.tee 2
          i32.eqz
          if  ;; label = @4
            i32.const 1853300
            local.set 3
            br 1 (;@3;)
          end
          local.get 2
          i32.const -10
          i32.gt_u
          br_if 2 (;@1;)
          local.get 2
          i32.const 12
          i32.add
          local.tee 3
          local.get 2
          i32.const 9
          i32.add
          i32.lt_u
          br_if 2 (;@1;)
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
          if  ;; label = @4
            local.get 4
            local.get 1
            i32.const 8
            i32.add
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
        end
        local.get 0
        local.get 3
        i32.store
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 1853300
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        call $free
      end
      local.get 0
      i32.load
      i32.const 8
      i32.add
      return
    end
    call $fn_1138
    unreachable)
  ;; Function 365
  ;; Public source: ft_mem_realloc | third_party/externals/freetype/src/base/ftbase.c | match: exact
  (func $fn_365 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32)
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
      block  ;; label = @2
        local.get 2
        i32.eqz
        if  ;; label = @3
          i32.const 0
          i32.const 64
          local.get 0
          local.get 1
          local.get 3
          i32.mul
          local.get 0
          i32.load offset=4
          call_indirect (type 3)
          local.tee 4
          select
          local.set 0
          br 1 (;@2;)
        end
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
        local.tee 6
        select
        local.set 0
        local.get 6
        local.get 4
        local.get 6
        select
        local.set 4
      end
      block  ;; label = @2
        local.get 2
        local.get 3
        i32.ge_s
        br_if 0 (;@2;)
        local.get 0
        br_if 0 (;@2;)
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        i32.const 0
        local.set 0
        local.get 3
        local.get 2
        i32.sub
        local.get 1
        i32.mul
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 1
        local.get 2
        i32.mul
        i32.add
        i32.const 0
        local.get 3
        memory.fill
      end
      local.get 5
      local.get 0
      i32.store
      local.get 4
      return
    end
    local.get 5
    i32.const 0
    i32.store
    i32.const 0)
  ;; Function 366
  ;; Public source: OT::Layout::Common::Coverage::iter_t::__end__() const | third_party/externals/harfbuzz/src/hb-subset-plan-layout.cc (shared by several files) | match: exact
  (func $fn_366 (type 2) (param i32 i32)
    (local i32 i32 i32)
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=4 align=4
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          i32.const 810032
          i32.load16_u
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
        i32.const 810032
        i32.store offset=4
        br 1 (;@1;)
      end
      local.get 0
      i32.const 810032
      i32.store offset=4
      block  ;; label = @2
        i32.const 810034
        i32.load16_u
        local.tee 3
        i32.eqz
        if  ;; label = @3
          i32.const 810682
          local.tee 2
          i32.load16_u align=1
          local.tee 4
          i32.const 8
          i32.shl
          local.get 4
          i32.const 8
          i32.shr_u
          i32.or
          local.set 4
          br 1 (;@2;)
        end
        local.get 0
        i32.const 810036
        i32.load16_u
        local.tee 2
        i32.const 8
        i32.shl
        local.get 2
        i32.const 8
        i32.shr_u
        i32.or
        local.tee 4
        i32.const 65535
        i32.and
        i32.store offset=16
        i32.const 810036
        local.set 2
      end
      local.get 4
      i32.const 65535
      i32.and
      local.get 2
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
      i32.le_u
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.store offset=16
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
      i32.store offset=8
    end
    local.get 0
    local.get 1
    i32.load
    local.tee 2
    i32.store
    block  ;; label = @1
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.const 1
            i32.sub
            br_table 0 (;@4;) 1 (;@3;) 3 (;@1;)
          end
          local.get 1
          i32.load offset=4
          local.tee 1
          i32.load16_u offset=2 align=1
          local.set 2
          local.get 0
          local.get 1
          i32.store offset=4
          local.get 2
          i32.const 8
          i32.shl
          local.get 2
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          local.set 2
          i32.const 8
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 1
          i32.load offset=4
          local.tee 3
          i32.load16_u offset=2 align=1
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.load16_u offset=2 align=1
          i32.eqz
          local.tee 2
          br_if 0 (;@3;)
          local.get 2
          br_if 0 (;@3;)
        end
        local.get 1
        i32.load offset=4
        i32.load16_u offset=2 align=1
        local.set 1
        i32.const 0
        local.set 2
        local.get 0
        i32.const 0
        i32.store offset=12
        local.get 0
        local.get 3
        i32.store offset=4
        local.get 0
        local.get 1
        i32.const 8
        i32.shl
        local.get 1
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        i32.store offset=8
        i32.const 16
      end
      local.get 0
      i32.add
      local.get 2
      i32.store
    end)
  ;; Function 367
  ;; Public source: uhash_close | third_party/externals/icu/source/common/uhash.cpp | match: exact
  (func $fn_367 (type 0) (param i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 1
      if  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=16
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.load offset=20
            i32.eqz
            br_if 1 (;@3;)
          end
          i32.const -1
          local.set 3
          loop  ;; label = @4
            local.get 0
            i32.load
            local.set 1
            local.get 0
            i32.load offset=28
            local.set 4
            loop  ;; label = @5
              local.get 3
              i32.const 1
              i32.add
              local.tee 3
              local.get 4
              i32.ge_s
              br_if 2 (;@3;)
              local.get 1
              local.get 3
              i32.const 12
              i32.mul
              i32.add
              local.tee 2
              i32.load
              i32.const 0
              i32.lt_s
              br_if 0 (;@5;)
            end
            block  ;; label = @5
              local.get 0
              i32.load offset=16
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.load offset=8
              local.tee 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              local.get 1
              call_indirect (type 0)
            end
            local.get 0
            i32.load offset=20
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.load offset=4
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            local.get 1
            call_indirect (type 0)
            br 0 (;@4;)
          end
          unreachable
        end
        local.get 1
        call $fn_214
        local.get 0
        i32.const 0
        i32.store
      end
      local.get 0
      i32.load8_u offset=49
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      call $fn_214
    end)
  ;; Function 368
  ;; Direct call path from pencil_picture_recorder_finish
  (func $via_picture_recorder_finish_368 (type 0) (param i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=16
      local.tee 1
      i32.const 1
      i32.add
      i32.const 2
      i32.lt_u
      br_if 0 (;@1;)
      local.get 1
      i32.const 1
      i32.atomic.rmw.sub
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      call $free_if_nonzero_208
    end)
  ;; Function 369
  ;; Public source: SkSL::GLSLCodeGenerator::writeExpression(SkSL::Expression const&, SkSL::OperatorPrecedence) | src/sksl/codegen/SkSLGLSLCodeGenerator.cpp | match: close
  (func $fn_369 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 12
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
                                loop  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          local.get 1
                                          i32.load offset=8
                                          i32.const 25
                                          i32.sub
                                          br_table 0 (;@19;) 18 (;@1;) 5 (;@14;) 2 (;@17;) 3 (;@16;) 6 (;@13;) 1 (;@18;) 5 (;@14;) 6 (;@13;) 5 (;@14;) 5 (;@14;) 7 (;@12;) 8 (;@11;) 18 (;@1;) 9 (;@10;) 17 (;@2;) 10 (;@9;) 18 (;@1;) 18 (;@1;) 12 (;@7;) 11 (;@8;) 13 (;@6;) 14 (;@5;) 16 (;@3;) 18 (;@1;) 15 (;@4;) 18 (;@1;)
                                        end
                                        global.get 0
                                        i32.const 16
                                        i32.sub
                                        local.tee 4
                                        global.set 0
                                        local.get 1
                                        i32.load offset=24
                                        local.set 5
                                        local.get 1
                                        i32.load offset=16
                                        local.set 3
                                        local.get 4
                                        local.get 1
                                        i32.load8_u offset=20
                                        local.tee 6
                                        i32.store8 offset=7
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                local.get 0
                                                i32.load offset=28
                                                i32.load8_u offset=38
                                                i32.const 1
                                                i32.ne
                                                br_if 0 (;@22;)
                                                local.get 3
                                                i32.load offset=12
                                                local.tee 8
                                                local.get 8
                                                i32.load
                                                i32.load offset=108
                                                call_indirect (type 1)
                                                i32.eqz
                                                br_if 0 (;@22;)
                                                local.get 5
                                                i32.load offset=12
                                                local.tee 8
                                                local.get 8
                                                i32.load
                                                i32.load offset=108
                                                call_indirect (type 1)
                                                i32.eqz
                                                br_if 0 (;@22;)
                                                local.get 6
                                                i32.const 254
                                                i32.and
                                                i32.const 16
                                                i32.ne
                                                br_if 0 (;@22;)
                                                global.get 0
                                                i32.const 240
                                                i32.sub
                                                local.tee 2
                                                global.set 0
                                                local.get 1
                                                i32.load offset=24
                                                local.set 5
                                                local.get 1
                                                i32.load offset=16
                                                local.set 6
                                                local.get 2
                                                local.get 1
                                                i32.load8_u offset=20
                                                i32.store8 offset=239
                                                local.get 0
                                                local.get 0
                                                i32.load offset=144
                                                local.tee 1
                                                i32.const 1
                                                i32.add
                                                i32.store offset=144
                                                local.get 2
                                                i32.const 208
                                                i32.add
                                                local.tee 3
                                                local.get 1
                                                call $fn_383
                                                local.get 2
                                                local.get 3
                                                i32.const 25752
                                                i32.const 11
                                                call $fn_260
                                                local.tee 1
                                                i32.load offset=8
                                                i32.store offset=232
                                                local.get 2
                                                local.get 1
                                                i64.load align=4
                                                i64.store offset=224
                                                local.get 1
                                                i64.const 0
                                                i64.store align=4
                                                local.get 1
                                                i32.const 0
                                                i32.store offset=8
                                                local.get 2
                                                i32.load8_s offset=219
                                                i32.const 0
                                                i32.lt_s
                                                if  ;; label = @23
                                                  local.get 2
                                                  i32.load offset=216
                                                  drop
                                                  local.get 2
                                                  i32.load offset=208
                                                  call $free
                                                end
                                                local.get 0
                                                local.get 0
                                                i32.load offset=144
                                                local.tee 1
                                                i32.const 1
                                                i32.add
                                                i32.store offset=144
                                                local.get 2
                                                i32.const 192
                                                i32.add
                                                local.tee 3
                                                local.get 1
                                                call $fn_383
                                                local.get 2
                                                local.get 3
                                                i32.const 25752
                                                i32.const 11
                                                call $fn_260
                                                local.tee 1
                                                i32.load offset=8
                                                i32.store offset=216
                                                local.get 2
                                                local.get 1
                                                i64.load align=4
                                                i64.store offset=208
                                                local.get 1
                                                i64.const 0
                                                i64.store align=4
                                                local.get 1
                                                i32.const 0
                                                i32.store offset=8
                                                local.get 2
                                                i32.load8_s offset=203
                                                i32.const 0
                                                i32.lt_s
                                                if  ;; label = @23
                                                  local.get 2
                                                  i32.load offset=200
                                                  drop
                                                  local.get 2
                                                  i32.load offset=192
                                                  call $free
                                                end
                                                local.get 2
                                                i32.const 0
                                                i32.store8 offset=40
                                                local.get 2
                                                i32.const 538976288
                                                i32.store offset=36
                                                local.get 2
                                                i32.const 4
                                                i32.store8 offset=47
                                                local.get 2
                                                local.get 2
                                                i32.const 36
                                                i32.add
                                                local.get 0
                                                local.get 6
                                                i32.load offset=12
                                                call $fn_1152
                                                local.tee 1
                                                local.get 1
                                                call $fn_218
                                                call $fn_212
                                                local.tee 1
                                                i32.load offset=8
                                                i32.store offset=56
                                                local.get 2
                                                local.get 1
                                                i64.load align=4
                                                i64.store offset=48
                                                local.get 1
                                                i64.const 0
                                                i64.store align=4
                                                local.get 1
                                                i32.const 0
                                                i32.store offset=8
                                                local.get 2
                                                i32.const 24
                                                i32.add
                                                local.tee 1
                                                local.get 0
                                                local.get 6
                                                i32.load offset=12
                                                call $fn_672
                                                local.get 2
                                                local.get 2
                                                i32.const 48
                                                i32.add
                                                local.get 2
                                                i32.load offset=24
                                                local.get 1
                                                local.get 2
                                                i32.load8_s offset=35
                                                local.tee 1
                                                i32.const 0
                                                i32.lt_s
                                                local.tee 3
                                                select
                                                local.get 2
                                                i32.load offset=28
                                                local.get 1
                                                local.get 3
                                                select
                                                call $fn_212
                                                local.tee 1
                                                i32.load offset=8
                                                i32.store offset=72
                                                local.get 2
                                                local.get 1
                                                i64.load align=4
                                                i64.store offset=64
                                                local.get 1
                                                i64.const 0
                                                i64.store align=4
                                                local.get 1
                                                i32.const 0
                                                i32.store offset=8
                                                local.get 2
                                                local.get 2
                                                i32.const -64
                                                i32.sub
                                                i32.const 115968
                                                i32.const 1
                                                call $fn_212
                                                local.tee 1
                                                i32.load offset=8
                                                i32.store offset=88
                                                local.get 2
                                                local.get 1
                                                i64.load align=4
                                                i64.store offset=80
                                                local.get 1
                                                i64.const 0
                                                i64.store align=4
                                                local.get 1
                                                i32.const 0
                                                i32.store offset=8
                                                local.get 2
                                                local.get 2
                                                i32.const 80
                                                i32.add
                                                local.get 2
                                                i32.load offset=224
                                                local.get 2
                                                i32.const 224
                                                i32.add
                                                local.get 2
                                                i32.load8_s offset=235
                                                local.tee 1
                                                i32.const 0
                                                i32.lt_s
                                                local.tee 3
                                                select
                                                local.get 2
                                                i32.load offset=228
                                                local.get 1
                                                local.get 3
                                                select
                                                call $fn_212
                                                local.tee 1
                                                i32.load offset=8
                                                i32.store offset=104
                                                local.get 2
                                                local.get 1
                                                i64.load align=4
                                                i64.store offset=96
                                                local.get 1
                                                i64.const 0
                                                i64.store align=4
                                                local.get 1
                                                i32.const 0
                                                i32.store offset=8
                                                local.get 2
                                                local.get 2
                                                i32.const 96
                                                i32.add
                                                i32.const 115963
                                                i32.const 6
                                                call $fn_212
                                                local.tee 1
                                                i32.load offset=8
                                                i32.store offset=120
                                                local.get 2
                                                local.get 1
                                                i64.load align=4
                                                i64.store offset=112
                                                local.get 1
                                                i64.const 0
                                                i64.store align=4
                                                local.get 1
                                                i32.const 0
                                                i32.store offset=8
                                                local.get 2
                                                local.get 2
                                                i32.const 112
                                                i32.add
                                                local.get 0
                                                local.get 5
                                                i32.load offset=12
                                                call $fn_1152
                                                local.tee 1
                                                local.get 1
                                                call $fn_218
                                                call $fn_212
                                                local.tee 1
                                                i32.load offset=8
                                                i32.store offset=136
                                                local.get 2
                                                local.get 1
                                                i64.load align=4
                                                i64.store offset=128
                                                local.get 1
                                                i64.const 0
                                                i64.store align=4
                                                local.get 1
                                                i32.const 0
                                                i32.store offset=8
                                                local.get 2
                                                i32.const 12
                                                i32.add
                                                local.tee 1
                                                local.get 0
                                                local.get 5
                                                i32.load offset=12
                                                call $fn_672
                                                local.get 2
                                                local.get 2
                                                i32.const 128
                                                i32.add
                                                local.get 2
                                                i32.load offset=12
                                                local.get 1
                                                local.get 2
                                                i32.load8_s offset=23
                                                local.tee 1
                                                i32.const 0
                                                i32.lt_s
                                                local.tee 3
                                                select
                                                local.get 2
                                                i32.load offset=16
                                                local.get 1
                                                local.get 3
                                                select
                                                call $fn_212
                                                local.tee 1
                                                i32.load offset=8
                                                i32.store offset=152
                                                local.get 2
                                                local.get 1
                                                i64.load align=4
                                                i64.store offset=144
                                                local.get 1
                                                i64.const 0
                                                i64.store align=4
                                                local.get 1
                                                i32.const 0
                                                i32.store offset=8
                                                local.get 2
                                                local.get 2
                                                i32.const 144
                                                i32.add
                                                i32.const 115968
                                                i32.const 1
                                                call $fn_212
                                                local.tee 1
                                                i32.load offset=8
                                                i32.store offset=168
                                                local.get 2
                                                local.get 1
                                                i64.load align=4
                                                i64.store offset=160
                                                local.get 1
                                                i64.const 0
                                                i64.store align=4
                                                local.get 1
                                                i32.const 0
                                                i32.store offset=8
                                                local.get 2
                                                local.get 2
                                                i32.const 160
                                                i32.add
                                                local.get 2
                                                i32.load offset=208
                                                local.get 2
                                                i32.const 208
                                                i32.add
                                                local.get 2
                                                i32.load8_s offset=219
                                                local.tee 1
                                                i32.const 0
                                                i32.lt_s
                                                local.tee 3
                                                select
                                                local.get 2
                                                i32.load offset=212
                                                local.get 1
                                                local.get 3
                                                select
                                                call $fn_212
                                                local.tee 1
                                                i32.load offset=8
                                                i32.store offset=184
                                                local.get 2
                                                local.get 1
                                                i64.load align=4
                                                i64.store offset=176
                                                local.get 1
                                                i64.const 0
                                                i64.store align=4
                                                local.get 1
                                                i32.const 0
                                                i32.store offset=8
                                                local.get 2
                                                local.get 2
                                                i32.const 176
                                                i32.add
                                                i32.const 120322
                                                i32.const 2
                                                call $fn_212
                                                local.tee 1
                                                i32.load offset=8
                                                i32.store offset=200
                                                local.get 2
                                                local.get 1
                                                i64.load align=4
                                                i64.store offset=192
                                                local.get 1
                                                i64.const 0
                                                i64.store align=4
                                                local.get 1
                                                i32.const 0
                                                i32.store offset=8
                                                local.get 0
                                                i32.const 132
                                                i32.add
                                                local.get 2
                                                i32.load offset=192
                                                local.get 2
                                                i32.const 192
                                                i32.add
                                                local.get 2
                                                i32.load8_s offset=203
                                                local.tee 1
                                                i32.const 0
                                                i32.lt_s
                                                local.tee 3
                                                select
                                                local.get 2
                                                i32.load offset=196
                                                local.get 1
                                                local.get 3
                                                select
                                                call $fn_212
                                                drop
                                                local.get 2
                                                i32.load8_s offset=203
                                                i32.const 0
                                                i32.lt_s
                                                if  ;; label = @23
                                                  local.get 2
                                                  i32.load offset=200
                                                  drop
                                                  local.get 2
                                                  i32.load offset=192
                                                  call $free
                                                end
                                                local.get 2
                                                i32.load8_s offset=187
                                                i32.const 0
                                                i32.lt_s
                                                if  ;; label = @23
                                                  local.get 2
                                                  i32.load offset=184
                                                  drop
                                                  local.get 2
                                                  i32.load offset=176
                                                  call $free
                                                end
                                                local.get 2
                                                i32.load8_s offset=171
                                                i32.const 0
                                                i32.lt_s
                                                if  ;; label = @23
                                                  local.get 2
                                                  i32.load offset=168
                                                  drop
                                                  local.get 2
                                                  i32.load offset=160
                                                  call $free
                                                end
                                                local.get 2
                                                i32.load8_s offset=155
                                                i32.const 0
                                                i32.lt_s
                                                if  ;; label = @23
                                                  local.get 2
                                                  i32.load offset=152
                                                  drop
                                                  local.get 2
                                                  i32.load offset=144
                                                  call $free
                                                end
                                                local.get 2
                                                i32.load8_s offset=23
                                                i32.const 0
                                                i32.lt_s
                                                if  ;; label = @23
                                                  local.get 2
                                                  i32.load offset=20
                                                  drop
                                                  local.get 2
                                                  i32.load offset=12
                                                  call $free
                                                end
                                                local.get 2
                                                i32.load8_s offset=139
                                                i32.const 0
                                                i32.lt_s
                                                if  ;; label = @23
                                                  local.get 2
                                                  i32.load offset=136
                                                  drop
                                                  local.get 2
                                                  i32.load offset=128
                                                  call $free
                                                end
                                                local.get 2
                                                i32.load8_s offset=123
                                                i32.const 0
                                                i32.lt_s
                                                if  ;; label = @23
                                                  local.get 2
                                                  i32.load offset=120
                                                  drop
                                                  local.get 2
                                                  i32.load offset=112
                                                  call $free
                                                end
                                                local.get 2
                                                i32.load8_s offset=107
                                                i32.const 0
                                                i32.lt_s
                                                if  ;; label = @23
                                                  local.get 2
                                                  i32.load offset=104
                                                  drop
                                                  local.get 2
                                                  i32.load offset=96
                                                  call $free
                                                end
                                                local.get 2
                                                i32.load8_s offset=91
                                                i32.const 0
                                                i32.lt_s
                                                if  ;; label = @23
                                                  local.get 2
                                                  i32.load offset=88
                                                  drop
                                                  local.get 2
                                                  i32.load offset=80
                                                  call $free
                                                end
                                                local.get 2
                                                i32.load8_s offset=75
                                                i32.const 0
                                                i32.lt_s
                                                if  ;; label = @23
                                                  local.get 2
                                                  i32.load offset=72
                                                  drop
                                                  local.get 2
                                                  i32.load offset=64
                                                  call $free
                                                end
                                                local.get 2
                                                i32.load8_s offset=35
                                                i32.const 0
                                                i32.lt_s
                                                if  ;; label = @23
                                                  local.get 2
                                                  i32.load offset=32
                                                  drop
                                                  local.get 2
                                                  i32.load offset=24
                                                  call $free
                                                end
                                                local.get 2
                                                i32.load8_s offset=59
                                                i32.const 0
                                                i32.lt_s
                                                if  ;; label = @23
                                                  local.get 2
                                                  i32.load offset=56
                                                  drop
                                                  local.get 2
                                                  i32.load offset=48
                                                  call $free
                                                end
                                                local.get 2
                                                i32.load8_s offset=47
                                                i32.const 0
                                                i32.lt_s
                                                if  ;; label = @23
                                                  local.get 2
                                                  i32.load offset=44
                                                  drop
                                                  local.get 2
                                                  i32.load offset=36
                                                  call $free
                                                end
                                                block  ;; label = @23
                                                  block  ;; label = @24
                                                    local.get 2
                                                    i32.load offset=228
                                                    local.get 2
                                                    i32.load8_s offset=235
                                                    local.tee 9
                                                    local.get 9
                                                    i32.const 0
                                                    i32.lt_s
                                                    select
                                                    local.tee 3
                                                    i32.const 2
                                                    i32.add
                                                    local.tee 1
                                                    i32.const 2147483640
                                                    i32.ge_u
                                                    br_if 0 (;@24;)
                                                    block  ;; label = @25
                                                      block  ;; label = @26
                                                        local.get 1
                                                        i32.const 11
                                                        i32.ge_u
                                                        if  ;; label = @27
                                                          local.get 1
                                                          i32.const 7
                                                          i32.or
                                                          local.tee 7
                                                          i32.const 1
                                                          i32.add
                                                          call $allocate_or_abort_207
                                                          local.set 8
                                                          local.get 2
                                                          local.get 1
                                                          i32.store offset=180
                                                          local.get 2
                                                          local.get 8
                                                          i32.store offset=176
                                                          local.get 2
                                                          local.get 7
                                                          i32.const 2147483647
                                                          i32.sub
                                                          i32.store offset=184
                                                          local.get 8
                                                          i32.const 10280
                                                          i32.store16 align=1
                                                          local.get 8
                                                          i32.const 2
                                                          i32.add
                                                          local.set 1
                                                          br 1 (;@26;)
                                                        end
                                                        local.get 2
                                                        i32.const 0
                                                        i32.store offset=184
                                                        local.get 2
                                                        i64.const 0
                                                        i64.store offset=176
                                                        local.get 2
                                                        i32.const 10280
                                                        i32.store16 offset=176
                                                        local.get 2
                                                        local.get 1
                                                        i32.store8 offset=187
                                                        local.get 2
                                                        i32.const 176
                                                        i32.add
                                                        i32.const 2
                                                        i32.or
                                                        local.set 1
                                                        local.get 3
                                                        i32.eqz
                                                        br_if 1 (;@25;)
                                                      end
                                                      local.get 3
                                                      i32.eqz
                                                      br_if 0 (;@25;)
                                                      local.get 1
                                                      local.get 2
                                                      i32.load offset=224
                                                      local.get 2
                                                      i32.const 224
                                                      i32.add
                                                      local.get 9
                                                      i32.const 0
                                                      i32.lt_s
                                                      select
                                                      local.get 3
                                                      memory.copy
                                                    end
                                                    local.get 1
                                                    local.get 3
                                                    i32.add
                                                    i32.const 0
                                                    i32.store8
                                                    local.get 2
                                                    local.get 2
                                                    i32.const 176
                                                    i32.add
                                                    i32.const 115490
                                                    i32.const 3
                                                    call $fn_212
                                                    local.tee 1
                                                    i32.load offset=8
                                                    i32.store offset=200
                                                    local.get 2
                                                    local.get 1
                                                    i64.load align=4
                                                    i64.store offset=192
                                                    local.get 1
                                                    i64.const 0
                                                    i64.store align=4
                                                    local.get 1
                                                    i32.const 0
                                                    i32.store offset=8
                                                    local.get 2
                                                    i32.load offset=196
                                                    local.get 2
                                                    i32.load8_s offset=203
                                                    local.tee 1
                                                    local.get 1
                                                    i32.const 0
                                                    i32.lt_s
                                                    local.tee 3
                                                    select
                                                    local.tee 8
                                                    if (result i32)  ;; label = @25
                                                      local.get 2
                                                      i32.load offset=192
                                                      local.get 2
                                                      i32.const 192
                                                      i32.add
                                                      local.get 3
                                                      select
                                                      local.set 3
                                                      block  ;; label = @26
                                                        local.get 0
                                                        i32.load8_u offset=152
                                                        i32.const 1
                                                        i32.ne
                                                        br_if 0 (;@26;)
                                                        local.get 0
                                                        i32.load8_u offset=166
                                                        i32.const 1
                                                        i32.and
                                                        i32.eqz
                                                        br_if 0 (;@26;)
                                                        local.get 0
                                                        i32.load offset=148
                                                        i32.const 0
                                                        i32.le_s
                                                        br_if 0 (;@26;)
                                                        i32.const 0
                                                        local.set 1
                                                        loop  ;; label = @27
                                                          local.get 0
                                                          i32.load offset=32
                                                          local.tee 9
                                                          i32.const 115965
                                                          local.get 9
                                                          i32.load
                                                          i32.load offset=8
                                                          call_indirect (type 2)
                                                          local.get 1
                                                          i32.const 1
                                                          i32.add
                                                          local.tee 1
                                                          local.get 0
                                                          i32.load offset=148
                                                          i32.lt_s
                                                          br_if 0 (;@27;)
                                                        end
                                                      end
                                                      local.get 0
                                                      i32.load offset=32
                                                      local.tee 1
                                                      local.get 3
                                                      local.get 8
                                                      local.get 1
                                                      i32.load
                                                      i32.load offset=12
                                                      call_indirect (type 4)
                                                      local.get 0
                                                      i32.const 0
                                                      i32.store8 offset=152
                                                      local.get 2
                                                      i32.load8_u offset=203
                                                    else
                                                      local.get 1
                                                    end
                                                    i32.extend8_s
                                                    i32.const 0
                                                    i32.lt_s
                                                    if  ;; label = @25
                                                      local.get 2
                                                      i32.load offset=200
                                                      drop
                                                      local.get 2
                                                      i32.load offset=192
                                                      call $free
                                                    end
                                                    local.get 2
                                                    i32.load8_s offset=187
                                                    i32.const 0
                                                    i32.lt_s
                                                    if  ;; label = @25
                                                      local.get 2
                                                      i32.load offset=184
                                                      drop
                                                      local.get 2
                                                      i32.load offset=176
                                                      call $free
                                                    end
                                                    local.get 0
                                                    local.get 6
                                                    i32.const 16
                                                    call $fn_369
                                                    local.get 2
                                                    i32.load offset=212
                                                    local.get 2
                                                    i32.load8_s offset=219
                                                    local.tee 8
                                                    local.get 8
                                                    i32.const 0
                                                    i32.lt_s
                                                    select
                                                    local.tee 3
                                                    i32.const 4
                                                    i32.add
                                                    local.tee 1
                                                    i32.const 2147483640
                                                    i32.ge_u
                                                    br_if 0 (;@24;)
                                                    block  ;; label = @25
                                                      block  ;; label = @26
                                                        local.get 1
                                                        i32.const 11
                                                        i32.ge_u
                                                        if  ;; label = @27
                                                          local.get 1
                                                          i32.const 7
                                                          i32.or
                                                          local.tee 9
                                                          i32.const 1
                                                          i32.add
                                                          call $allocate_or_abort_207
                                                          local.set 6
                                                          local.get 2
                                                          local.get 1
                                                          i32.store offset=180
                                                          local.get 2
                                                          local.get 6
                                                          i32.store offset=176
                                                          local.get 2
                                                          local.get 9
                                                          i32.const 2147483647
                                                          i32.sub
                                                          i32.store offset=184
                                                          local.get 6
                                                          i32.const 673197097
                                                          i32.store align=1
                                                          local.get 6
                                                          i32.const 4
                                                          i32.add
                                                          local.set 1
                                                          br 1 (;@26;)
                                                        end
                                                        local.get 2
                                                        i64.const 0
                                                        i64.store offset=180 align=4
                                                        local.get 2
                                                        i32.const 673197097
                                                        i32.store offset=176
                                                        local.get 2
                                                        local.get 1
                                                        i32.store8 offset=187
                                                        local.get 2
                                                        i32.const 180
                                                        i32.add
                                                        local.set 1
                                                        local.get 3
                                                        i32.eqz
                                                        br_if 1 (;@25;)
                                                      end
                                                      local.get 3
                                                      i32.eqz
                                                      br_if 0 (;@25;)
                                                      local.get 1
                                                      local.get 2
                                                      i32.load offset=208
                                                      local.get 2
                                                      i32.const 208
                                                      i32.add
                                                      local.get 8
                                                      i32.const 0
                                                      i32.lt_s
                                                      select
                                                      local.get 3
                                                      memory.copy
                                                    end
                                                    local.get 1
                                                    local.get 3
                                                    i32.add
                                                    i32.const 0
                                                    i32.store8
                                                    local.get 2
                                                    local.get 2
                                                    i32.const 176
                                                    i32.add
                                                    i32.const 115490
                                                    i32.const 3
                                                    call $fn_212
                                                    local.tee 1
                                                    i32.load offset=8
                                                    i32.store offset=200
                                                    local.get 2
                                                    local.get 1
                                                    i64.load align=4
                                                    i64.store offset=192
                                                    local.get 1
                                                    i64.const 0
                                                    i64.store align=4
                                                    local.get 1
                                                    i32.const 0
                                                    i32.store offset=8
                                                    local.get 2
                                                    i32.load offset=196
                                                    local.get 2
                                                    i32.load8_s offset=203
                                                    local.tee 1
                                                    local.get 1
                                                    i32.const 0
                                                    i32.lt_s
                                                    local.tee 3
                                                    select
                                                    local.tee 6
                                                    if (result i32)  ;; label = @25
                                                      local.get 2
                                                      i32.load offset=192
                                                      local.get 2
                                                      i32.const 192
                                                      i32.add
                                                      local.get 3
                                                      select
                                                      local.set 3
                                                      block  ;; label = @26
                                                        local.get 0
                                                        i32.load8_u offset=152
                                                        i32.const 1
                                                        i32.ne
                                                        br_if 0 (;@26;)
                                                        local.get 0
                                                        i32.load8_u offset=166
                                                        i32.const 1
                                                        i32.and
                                                        i32.eqz
                                                        br_if 0 (;@26;)
                                                        local.get 0
                                                        i32.load offset=148
                                                        i32.const 0
                                                        i32.le_s
                                                        br_if 0 (;@26;)
                                                        i32.const 0
                                                        local.set 1
                                                        loop  ;; label = @27
                                                          local.get 0
                                                          i32.load offset=32
                                                          local.tee 8
                                                          i32.const 115965
                                                          local.get 8
                                                          i32.load
                                                          i32.load offset=8
                                                          call_indirect (type 2)
                                                          local.get 1
                                                          i32.const 1
                                                          i32.add
                                                          local.tee 1
                                                          local.get 0
                                                          i32.load offset=148
                                                          i32.lt_s
                                                          br_if 0 (;@27;)
                                                        end
                                                      end
                                                      local.get 0
                                                      i32.load offset=32
                                                      local.tee 1
                                                      local.get 3
                                                      local.get 6
                                                      local.get 1
                                                      i32.load
                                                      i32.load offset=12
                                                      call_indirect (type 4)
                                                      local.get 0
                                                      i32.const 0
                                                      i32.store8 offset=152
                                                      local.get 2
                                                      i32.load8_u offset=203
                                                    else
                                                      local.get 1
                                                    end
                                                    i32.extend8_s
                                                    i32.const 0
                                                    i32.lt_s
                                                    if  ;; label = @25
                                                      local.get 2
                                                      i32.load offset=200
                                                      drop
                                                      local.get 2
                                                      i32.load offset=192
                                                      call $free
                                                    end
                                                    local.get 2
                                                    i32.load8_s offset=187
                                                    i32.const 0
                                                    i32.lt_s
                                                    if  ;; label = @25
                                                      local.get 2
                                                      i32.load offset=184
                                                      drop
                                                      local.get 2
                                                      i32.load offset=176
                                                      call $free
                                                    end
                                                    local.get 0
                                                    local.get 5
                                                    i32.const 16
                                                    call $fn_369
                                                    local.get 2
                                                    i32.load offset=228
                                                    local.get 2
                                                    i32.load8_s offset=235
                                                    local.tee 6
                                                    local.get 6
                                                    i32.const 0
                                                    i32.lt_s
                                                    select
                                                    local.tee 3
                                                    i32.const 4
                                                    i32.add
                                                    local.tee 1
                                                    i32.const 2147483640
                                                    i32.ge_u
                                                    br_if 0 (;@24;)
                                                    block  ;; label = @25
                                                      block  ;; label = @26
                                                        local.get 1
                                                        i32.const 11
                                                        i32.ge_u
                                                        if  ;; label = @27
                                                          local.get 1
                                                          i32.const 7
                                                          i32.or
                                                          local.tee 8
                                                          i32.const 1
                                                          i32.add
                                                          call $allocate_or_abort_207
                                                          local.set 5
                                                          local.get 2
                                                          local.get 1
                                                          i32.store offset=196
                                                          local.get 2
                                                          local.get 5
                                                          i32.store offset=192
                                                          local.get 2
                                                          local.get 8
                                                          i32.const 2147483647
                                                          i32.sub
                                                          i32.store offset=200
                                                          local.get 5
                                                          i32.const 673197097
                                                          i32.store align=1
                                                          local.get 5
                                                          i32.const 4
                                                          i32.add
                                                          local.set 1
                                                          br 1 (;@26;)
                                                        end
                                                        local.get 2
                                                        i64.const 0
                                                        i64.store offset=196 align=4
                                                        local.get 2
                                                        i32.const 673197097
                                                        i32.store offset=192
                                                        local.get 2
                                                        local.get 1
                                                        i32.store8 offset=203
                                                        local.get 2
                                                        i32.const 196
                                                        i32.add
                                                        local.set 1
                                                        local.get 3
                                                        i32.eqz
                                                        br_if 1 (;@25;)
                                                      end
                                                      local.get 3
                                                      i32.eqz
                                                      br_if 0 (;@25;)
                                                      local.get 1
                                                      local.get 2
                                                      i32.load offset=224
                                                      local.get 2
                                                      i32.const 224
                                                      i32.add
                                                      local.get 6
                                                      i32.const 0
                                                      i32.lt_s
                                                      select
                                                      local.get 3
                                                      memory.copy
                                                    end
                                                    local.get 1
                                                    local.get 3
                                                    i32.add
                                                    i32.const 0
                                                    i32.store8
                                                    local.get 2
                                                    i32.load offset=196
                                                    local.get 2
                                                    i32.load8_s offset=203
                                                    local.tee 1
                                                    local.get 1
                                                    i32.const 0
                                                    i32.lt_s
                                                    local.tee 3
                                                    select
                                                    local.tee 5
                                                    if (result i32)  ;; label = @25
                                                      local.get 2
                                                      i32.load offset=192
                                                      local.get 2
                                                      i32.const 192
                                                      i32.add
                                                      local.get 3
                                                      select
                                                      local.set 3
                                                      block  ;; label = @26
                                                        local.get 0
                                                        i32.load8_u offset=152
                                                        i32.const 1
                                                        i32.ne
                                                        br_if 0 (;@26;)
                                                        local.get 0
                                                        i32.load8_u offset=166
                                                        i32.const 1
                                                        i32.and
                                                        i32.eqz
                                                        br_if 0 (;@26;)
                                                        local.get 0
                                                        i32.load offset=148
                                                        i32.const 0
                                                        i32.le_s
                                                        br_if 0 (;@26;)
                                                        i32.const 0
                                                        local.set 1
                                                        loop  ;; label = @27
                                                          local.get 0
                                                          i32.load offset=32
                                                          local.tee 6
                                                          i32.const 115965
                                                          local.get 6
                                                          i32.load
                                                          i32.load offset=8
                                                          call_indirect (type 2)
                                                          local.get 1
                                                          i32.const 1
                                                          i32.add
                                                          local.tee 1
                                                          local.get 0
                                                          i32.load offset=148
                                                          i32.lt_s
                                                          br_if 0 (;@27;)
                                                        end
                                                      end
                                                      local.get 0
                                                      i32.load offset=32
                                                      local.tee 1
                                                      local.get 3
                                                      local.get 5
                                                      local.get 1
                                                      i32.load
                                                      i32.load offset=12
                                                      call_indirect (type 4)
                                                      local.get 0
                                                      i32.const 0
                                                      i32.store8 offset=152
                                                      local.get 2
                                                      i32.load8_u offset=203
                                                    else
                                                      local.get 1
                                                    end
                                                    i32.extend8_s
                                                    i32.const 0
                                                    i32.lt_s
                                                    if  ;; label = @25
                                                      local.get 2
                                                      i32.load offset=200
                                                      drop
                                                      local.get 2
                                                      i32.load offset=192
                                                      call $free
                                                    end
                                                    local.get 2
                                                    i32.load8_u offset=239
                                                    local.tee 1
                                                    i32.const 35
                                                    i32.ge_u
                                                    if  ;; label = @25
                                                      unreachable
                                                    end
                                                    local.get 1
                                                    i32.const 2
                                                    i32.shl
                                                    i32.const 930984
                                                    i32.add
                                                    i32.load
                                                    local.tee 3
                                                    call $fn_218
                                                    local.tee 5
                                                    if  ;; label = @25
                                                      block  ;; label = @26
                                                        local.get 0
                                                        i32.load8_u offset=152
                                                        i32.const 1
                                                        i32.ne
                                                        br_if 0 (;@26;)
                                                        local.get 0
                                                        i32.load8_u offset=166
                                                        i32.const 1
                                                        i32.and
                                                        i32.eqz
                                                        br_if 0 (;@26;)
                                                        local.get 0
                                                        i32.load offset=148
                                                        i32.const 0
                                                        i32.le_s
                                                        br_if 0 (;@26;)
                                                        i32.const 0
                                                        local.set 1
                                                        loop  ;; label = @27
                                                          local.get 0
                                                          i32.load offset=32
                                                          local.tee 6
                                                          i32.const 115965
                                                          local.get 6
                                                          i32.load
                                                          i32.load offset=8
                                                          call_indirect (type 2)
                                                          local.get 1
                                                          i32.const 1
                                                          i32.add
                                                          local.tee 1
                                                          local.get 0
                                                          i32.load offset=148
                                                          i32.lt_s
                                                          br_if 0 (;@27;)
                                                        end
                                                      end
                                                      local.get 0
                                                      i32.load offset=32
                                                      local.tee 1
                                                      local.get 3
                                                      local.get 5
                                                      local.get 1
                                                      i32.load
                                                      i32.load offset=12
                                                      call_indirect (type 4)
                                                      local.get 0
                                                      i32.const 0
                                                      i32.store8 offset=152
                                                    end
                                                    local.get 2
                                                    i32.load offset=212
                                                    local.get 2
                                                    i32.load8_s offset=219
                                                    local.tee 6
                                                    local.get 6
                                                    i32.const 0
                                                    i32.lt_s
                                                    select
                                                    local.tee 1
                                                    i32.const 2
                                                    i32.add
                                                    local.tee 3
                                                    i32.const 2147483640
                                                    i32.ge_u
                                                    br_if 0 (;@24;)
                                                    block  ;; label = @25
                                                      block  ;; label = @26
                                                        local.get 3
                                                        i32.const 11
                                                        i32.ge_u
                                                        if  ;; label = @27
                                                          local.get 3
                                                          i32.const 7
                                                          i32.or
                                                          local.tee 8
                                                          i32.const 1
                                                          i32.add
                                                          call $allocate_or_abort_207
                                                          local.set 5
                                                          local.get 2
                                                          local.get 3
                                                          i32.store offset=196
                                                          local.get 2
                                                          local.get 5
                                                          i32.store offset=192
                                                          local.get 2
                                                          local.get 8
                                                          i32.const 2147483647
                                                          i32.sub
                                                          i32.store offset=200
                                                          br 1 (;@26;)
                                                        end
                                                        local.get 2
                                                        i32.const 0
                                                        i32.store offset=200
                                                        local.get 2
                                                        i64.const 0
                                                        i64.store offset=192
                                                        local.get 2
                                                        local.get 3
                                                        i32.store8 offset=203
                                                        local.get 2
                                                        i32.const 192
                                                        i32.add
                                                        local.set 5
                                                        local.get 1
                                                        i32.eqz
                                                        br_if 1 (;@25;)
                                                      end
                                                      local.get 1
                                                      i32.eqz
                                                      br_if 0 (;@25;)
                                                      local.get 5
                                                      local.get 2
                                                      i32.load offset=208
                                                      local.get 2
                                                      i32.const 208
                                                      i32.add
                                                      local.get 6
                                                      i32.const 0
                                                      i32.lt_s
                                                      select
                                                      local.get 1
                                                      memory.copy
                                                    end
                                                    local.get 1
                                                    local.get 5
                                                    i32.add
                                                    local.tee 1
                                                    i32.const 0
                                                    i32.store8 offset=2
                                                    local.get 1
                                                    i32.const 10537
                                                    i32.store16 align=1
                                                    local.get 2
                                                    i32.load offset=196
                                                    local.get 2
                                                    i32.load8_s offset=203
                                                    local.tee 1
                                                    local.get 1
                                                    i32.const 0
                                                    i32.lt_s
                                                    local.tee 3
                                                    select
                                                    local.tee 5
                                                    if (result i32)  ;; label = @25
                                                      local.get 2
                                                      i32.load offset=192
                                                      local.get 2
                                                      i32.const 192
                                                      i32.add
                                                      local.get 3
                                                      select
                                                      local.set 3
                                                      block  ;; label = @26
                                                        local.get 0
                                                        i32.load8_u offset=152
                                                        i32.const 1
                                                        i32.ne
                                                        br_if 0 (;@26;)
                                                        local.get 0
                                                        i32.load8_u offset=166
                                                        i32.const 1
                                                        i32.and
                                                        i32.eqz
                                                        br_if 0 (;@26;)
                                                        local.get 0
                                                        i32.load offset=148
                                                        i32.const 0
                                                        i32.le_s
                                                        br_if 0 (;@26;)
                                                        i32.const 0
                                                        local.set 1
                                                        loop  ;; label = @27
                                                          local.get 0
                                                          i32.load offset=32
                                                          local.tee 6
                                                          i32.const 115965
                                                          local.get 6
                                                          i32.load
                                                          i32.load offset=8
                                                          call_indirect (type 2)
                                                          local.get 1
                                                          i32.const 1
                                                          i32.add
                                                          local.tee 1
                                                          local.get 0
                                                          i32.load offset=148
                                                          i32.lt_s
                                                          br_if 0 (;@27;)
                                                        end
                                                      end
                                                      local.get 0
                                                      i32.load offset=32
                                                      local.tee 1
                                                      local.get 3
                                                      local.get 5
                                                      local.get 1
                                                      i32.load
                                                      i32.load offset=12
                                                      call_indirect (type 4)
                                                      local.get 0
                                                      i32.const 0
                                                      i32.store8 offset=152
                                                      local.get 2
                                                      i32.load8_u offset=203
                                                    else
                                                      local.get 1
                                                    end
                                                    i32.extend8_s
                                                    i32.const 0
                                                    i32.lt_s
                                                    if  ;; label = @25
                                                      local.get 2
                                                      i32.load offset=200
                                                      drop
                                                      local.get 2
                                                      i32.load offset=192
                                                      call $free
                                                    end
                                                    local.get 2
                                                    i32.load8_s offset=219
                                                    i32.const 0
                                                    i32.lt_s
                                                    if  ;; label = @25
                                                      local.get 2
                                                      i32.load offset=216
                                                      drop
                                                      local.get 2
                                                      i32.load offset=208
                                                      call $free
                                                    end
                                                    local.get 2
                                                    i32.load8_s offset=235
                                                    i32.const 0
                                                    i32.lt_s
                                                    if  ;; label = @25
                                                      local.get 2
                                                      i32.load offset=232
                                                      drop
                                                      local.get 2
                                                      i32.load offset=224
                                                      call $free
                                                    end
                                                    local.get 2
                                                    i32.const 240
                                                    i32.add
                                                    global.set 0
                                                    br 1 (;@23;)
                                                  end
                                                  call $fn_225
                                                  unreachable
                                                end
                                                br 1 (;@21;)
                                              end
                                              local.get 2
                                              local.get 4
                                              i32.const 7
                                              i32.add
                                              call $fn_3425
                                              local.tee 6
                                              i32.gt_u
                                              local.tee 8
                                              i32.eqz
                                              if  ;; label = @22
                                                block  ;; label = @23
                                                  local.get 0
                                                  i32.load8_u offset=152
                                                  i32.const 1
                                                  i32.ne
                                                  br_if 0 (;@23;)
                                                  local.get 0
                                                  i32.load8_u offset=166
                                                  i32.const 1
                                                  i32.and
                                                  i32.eqz
                                                  br_if 0 (;@23;)
                                                  local.get 0
                                                  i32.load offset=148
                                                  i32.const 0
                                                  i32.le_s
                                                  br_if 0 (;@23;)
                                                  i32.const 0
                                                  local.set 1
                                                  loop  ;; label = @24
                                                    local.get 0
                                                    i32.load offset=32
                                                    local.tee 2
                                                    i32.const 115965
                                                    local.get 2
                                                    i32.load
                                                    i32.load offset=8
                                                    call_indirect (type 2)
                                                    local.get 1
                                                    i32.const 1
                                                    i32.add
                                                    local.tee 1
                                                    local.get 0
                                                    i32.load offset=148
                                                    i32.lt_s
                                                    br_if 0 (;@24;)
                                                  end
                                                end
                                                local.get 0
                                                i32.load offset=32
                                                local.tee 1
                                                i32.const 111612
                                                i32.const 1
                                                local.get 1
                                                i32.load
                                                i32.load offset=12
                                                call_indirect (type 4)
                                                local.get 0
                                                i32.const 0
                                                i32.store8 offset=152
                                              end
                                              i32.const 0
                                              local.set 2
                                              block  ;; label = @22
                                                block  ;; label = @23
                                                  local.get 0
                                                  i32.load offset=4
                                                  i32.load offset=4
                                                  i32.load8_u offset=1
                                                  i32.const 1
                                                  i32.sub
                                                  br_table 0 (;@23;) 1 (;@22;) 1 (;@22;) 0 (;@23;) 1 (;@22;)
                                                end
                                                local.get 4
                                                i32.load8_u offset=7
                                                local.tee 1
                                                i32.const 32
                                                i32.lt_u
                                                i32.const -4161536
                                                local.get 1
                                                i32.shr_u
                                                i32.and
                                                i32.eqz
                                                br_if 0 (;@22;)
                                                local.get 3
                                                i32.load offset=8
                                                i32.const 37
                                                i32.ne
                                                br_if 0 (;@22;)
                                                local.get 4
                                                i32.const 8
                                                i32.add
                                                local.get 3
                                                i32.load offset=24
                                                i32.load offset=12
                                                local.tee 1
                                                local.get 1
                                                i32.load
                                                i32.load offset=72
                                                call_indirect (type 2)
                                                local.get 3
                                                i32.load offset=16
                                                local.tee 1
                                                local.get 4
                                                i32.load offset=12
                                                i32.ge_u
                                                br_if 2 (;@20;)
                                                local.get 4
                                                i32.load offset=8
                                                local.get 1
                                                i32.const 72
                                                i32.mul
                                                i32.add
                                                i32.load offset=36
                                                br_if 0 (;@22;)
                                                global.get 0
                                                i32.const 16
                                                i32.sub
                                                local.tee 1
                                                global.set 0
                                                local.get 1
                                                i32.const 934112
                                                i32.store offset=12
                                                block (result i32)  ;; label = @23
                                                  block  ;; label = @24
                                                    local.get 5
                                                    i32.load offset=8
                                                    i32.const 50
                                                    i32.ne
                                                    br_if 0 (;@24;)
                                                    local.get 5
                                                    i32.load offset=16
                                                    i64.load offset=12 align=4
                                                    local.tee 19
                                                    i64.const -4294967296
                                                    i64.and
                                                    i64.const 47244640256
                                                    i64.ne
                                                    br_if 0 (;@24;)
                                                    local.get 19
                                                    i32.wrap_i64
                                                    i32.const 316572
                                                    i32.const 11
                                                    call $fn_219
                                                    br_if 0 (;@24;)
                                                    i32.const 1
                                                    br 1 (;@23;)
                                                  end
                                                  local.get 1
                                                  i32.const 12
                                                  i32.add
                                                  local.get 5
                                                  call $fn_585
                                                end
                                                local.get 1
                                                i32.const 16
                                                i32.add
                                                global.set 0
                                                br_if 0 (;@22;)
                                                local.get 0
                                                i32.load offset=28
                                                i32.load8_u offset=34
                                                br_if 0 (;@22;)
                                                i32.const 1
                                                local.set 2
                                                block  ;; label = @23
                                                  local.get 0
                                                  i32.load8_u offset=152
                                                  i32.const 1
                                                  i32.ne
                                                  br_if 0 (;@23;)
                                                  local.get 0
                                                  i32.load8_u offset=166
                                                  i32.const 1
                                                  i32.and
                                                  i32.eqz
                                                  br_if 0 (;@23;)
                                                  local.get 0
                                                  i32.load offset=148
                                                  i32.const 0
                                                  i32.le_s
                                                  br_if 0 (;@23;)
                                                  i32.const 0
                                                  local.set 1
                                                  loop  ;; label = @24
                                                    local.get 0
                                                    i32.load offset=32
                                                    local.tee 9
                                                    i32.const 115965
                                                    local.get 9
                                                    i32.load
                                                    i32.load offset=8
                                                    call_indirect (type 2)
                                                    local.get 1
                                                    i32.const 1
                                                    i32.add
                                                    local.tee 1
                                                    local.get 0
                                                    i32.load offset=148
                                                    i32.lt_s
                                                    br_if 0 (;@24;)
                                                  end
                                                end
                                                local.get 0
                                                i32.load offset=32
                                                local.tee 1
                                                i32.const 111568
                                                i32.const 27
                                                local.get 1
                                                i32.load
                                                i32.load offset=12
                                                call_indirect (type 4)
                                                local.get 0
                                                i32.const 0
                                                i32.store8 offset=152
                                              end
                                              local.get 0
                                              local.get 3
                                              local.get 6
                                              call $fn_369
                                              local.get 4
                                              i32.load8_u offset=7
                                              local.tee 1
                                              i32.const 35
                                              i32.ge_u
                                              if  ;; label = @22
                                                unreachable
                                              end
                                              local.get 1
                                              i32.const 2
                                              i32.shl
                                              i32.const 930984
                                              i32.add
                                              i32.load
                                              local.tee 9
                                              call $fn_218
                                              local.tee 7
                                              if  ;; label = @22
                                                block  ;; label = @23
                                                  local.get 0
                                                  i32.load8_u offset=152
                                                  i32.const 1
                                                  i32.ne
                                                  br_if 0 (;@23;)
                                                  local.get 0
                                                  i32.load8_u offset=166
                                                  i32.const 1
                                                  i32.and
                                                  i32.eqz
                                                  br_if 0 (;@23;)
                                                  local.get 0
                                                  i32.load offset=148
                                                  i32.const 0
                                                  i32.le_s
                                                  br_if 0 (;@23;)
                                                  i32.const 0
                                                  local.set 1
                                                  loop  ;; label = @24
                                                    local.get 0
                                                    i32.load offset=32
                                                    local.tee 10
                                                    i32.const 115965
                                                    local.get 10
                                                    i32.load
                                                    i32.load offset=8
                                                    call_indirect (type 2)
                                                    local.get 1
                                                    i32.const 1
                                                    i32.add
                                                    local.tee 1
                                                    local.get 0
                                                    i32.load offset=148
                                                    i32.lt_s
                                                    br_if 0 (;@24;)
                                                  end
                                                end
                                                local.get 0
                                                i32.load offset=32
                                                local.tee 1
                                                local.get 9
                                                local.get 7
                                                local.get 1
                                                i32.load
                                                i32.load offset=12
                                                call_indirect (type 4)
                                                local.get 0
                                                i32.const 0
                                                i32.store8 offset=152
                                              end
                                              block  ;; label = @22
                                                block  ;; label = @23
                                                  block  ;; label = @24
                                                    local.get 0
                                                    i32.load offset=4
                                                    i32.load offset=4
                                                    i32.load8_u offset=1
                                                    br_table 0 (;@24;) 1 (;@23;) 1 (;@23;) 0 (;@24;) 1 (;@23;)
                                                  end
                                                  local.get 4
                                                  i32.load8_u offset=7
                                                  local.tee 1
                                                  i32.const 32
                                                  i32.lt_u
                                                  i32.const -4161536
                                                  local.get 1
                                                  i32.shr_u
                                                  i32.and
                                                  i32.eqz
                                                  br_if 0 (;@23;)
                                                  local.get 3
                                                  i32.load offset=8
                                                  i32.const 50
                                                  i32.ne
                                                  br_if 0 (;@23;)
                                                  local.get 3
                                                  i32.load offset=16
                                                  local.tee 1
                                                  local.get 1
                                                  i32.load
                                                  i32.load offset=12
                                                  call_indirect (type 1)
                                                  i32.load offset=32
                                                  i32.const 10020
                                                  i32.ne
                                                  br_if 0 (;@23;)
                                                  block  ;; label = @24
                                                    local.get 0
                                                    i32.load8_u offset=152
                                                    i32.const 1
                                                    i32.ne
                                                    br_if 0 (;@24;)
                                                    local.get 0
                                                    i32.load8_u offset=166
                                                    i32.const 1
                                                    i32.and
                                                    i32.eqz
                                                    br_if 0 (;@24;)
                                                    local.get 0
                                                    i32.load offset=148
                                                    i32.const 0
                                                    i32.le_s
                                                    br_if 0 (;@24;)
                                                    i32.const 0
                                                    local.set 1
                                                    loop  ;; label = @25
                                                      local.get 0
                                                      i32.load offset=32
                                                      local.tee 3
                                                      i32.const 115965
                                                      local.get 3
                                                      i32.load
                                                      i32.load offset=8
                                                      call_indirect (type 2)
                                                      local.get 1
                                                      i32.const 1
                                                      i32.add
                                                      local.tee 1
                                                      local.get 0
                                                      i32.load offset=148
                                                      i32.lt_s
                                                      br_if 0 (;@25;)
                                                    end
                                                  end
                                                  local.get 0
                                                  i32.load offset=32
                                                  local.tee 1
                                                  i32.const 111328
                                                  i32.const 4
                                                  local.get 1
                                                  i32.load
                                                  i32.load offset=12
                                                  call_indirect (type 4)
                                                  local.get 0
                                                  i32.const 0
                                                  i32.store8 offset=152
                                                  local.get 0
                                                  local.get 5
                                                  local.get 6
                                                  call $fn_369
                                                  block  ;; label = @24
                                                    local.get 0
                                                    i32.load8_u offset=152
                                                    i32.const 1
                                                    i32.ne
                                                    br_if 0 (;@24;)
                                                    local.get 0
                                                    i32.load8_u offset=166
                                                    i32.const 1
                                                    i32.and
                                                    i32.eqz
                                                    br_if 0 (;@24;)
                                                    local.get 0
                                                    i32.load offset=148
                                                    i32.const 0
                                                    i32.le_s
                                                    br_if 0 (;@24;)
                                                    i32.const 0
                                                    local.set 1
                                                    loop  ;; label = @25
                                                      local.get 0
                                                      i32.load offset=32
                                                      local.tee 3
                                                      i32.const 115965
                                                      local.get 3
                                                      i32.load
                                                      i32.load offset=8
                                                      call_indirect (type 2)
                                                      local.get 1
                                                      i32.const 1
                                                      i32.add
                                                      local.tee 1
                                                      local.get 0
                                                      i32.load offset=148
                                                      i32.lt_s
                                                      br_if 0 (;@25;)
                                                    end
                                                  end
                                                  local.get 0
                                                  i32.load offset=32
                                                  local.tee 1
                                                  i32.const 111313
                                                  i32.const 1
                                                  local.get 1
                                                  i32.load
                                                  i32.load offset=12
                                                  call_indirect (type 4)
                                                  local.get 0
                                                  i32.const 0
                                                  i32.store8 offset=152
                                                  br 1 (;@22;)
                                                end
                                                local.get 0
                                                local.get 5
                                                local.get 6
                                                call $fn_369
                                              end
                                              local.get 2
                                              if  ;; label = @22
                                                block  ;; label = @23
                                                  local.get 0
                                                  i32.load8_u offset=152
                                                  i32.const 1
                                                  i32.ne
                                                  br_if 0 (;@23;)
                                                  local.get 0
                                                  i32.load8_u offset=166
                                                  i32.const 1
                                                  i32.and
                                                  i32.eqz
                                                  br_if 0 (;@23;)
                                                  local.get 0
                                                  i32.load offset=148
                                                  i32.const 0
                                                  i32.le_s
                                                  br_if 0 (;@23;)
                                                  i32.const 0
                                                  local.set 1
                                                  loop  ;; label = @24
                                                    local.get 0
                                                    i32.load offset=32
                                                    local.tee 2
                                                    i32.const 115965
                                                    local.get 2
                                                    i32.load
                                                    i32.load offset=8
                                                    call_indirect (type 2)
                                                    local.get 1
                                                    i32.const 1
                                                    i32.add
                                                    local.tee 1
                                                    local.get 0
                                                    i32.load offset=148
                                                    i32.lt_s
                                                    br_if 0 (;@24;)
                                                  end
                                                end
                                                local.get 0
                                                i32.load offset=32
                                                local.tee 1
                                                i32.const 111313
                                                i32.const 1
                                                local.get 1
                                                i32.load
                                                i32.load offset=12
                                                call_indirect (type 4)
                                                local.get 0
                                                i32.const 0
                                                i32.store8 offset=152
                                              end
                                              local.get 8
                                              br_if 0 (;@21;)
                                              block  ;; label = @22
                                                local.get 0
                                                i32.load8_u offset=152
                                                i32.const 1
                                                i32.ne
                                                br_if 0 (;@22;)
                                                local.get 0
                                                i32.load8_u offset=166
                                                i32.const 1
                                                i32.and
                                                i32.eqz
                                                br_if 0 (;@22;)
                                                local.get 0
                                                i32.load offset=148
                                                i32.const 0
                                                i32.le_s
                                                br_if 0 (;@22;)
                                                i32.const 0
                                                local.set 1
                                                loop  ;; label = @23
                                                  local.get 0
                                                  i32.load offset=32
                                                  local.tee 2
                                                  i32.const 115965
                                                  local.get 2
                                                  i32.load
                                                  i32.load offset=8
                                                  call_indirect (type 2)
                                                  local.get 1
                                                  i32.const 1
                                                  i32.add
                                                  local.tee 1
                                                  local.get 0
                                                  i32.load offset=148
                                                  i32.lt_s
                                                  br_if 0 (;@23;)
                                                end
                                              end
                                              local.get 0
                                              i32.load offset=32
                                              local.tee 1
                                              i32.const 111313
                                              i32.const 1
                                              local.get 1
                                              i32.load
                                              i32.load offset=12
                                              call_indirect (type 4)
                                              local.get 0
                                              i32.const 0
                                              i32.store8 offset=152
                                            end
                                            local.get 4
                                            i32.const 16
                                            i32.add
                                            global.set 0
                                            br 1 (;@19;)
                                          end
                                          unreachable
                                        end
                                        br 17 (;@1;)
                                      end
                                      global.get 0
                                      i32.const 32
                                      i32.sub
                                      local.tee 2
                                      global.set 0
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          local.get 1
                                          i32.load offset=12
                                          local.tee 4
                                          local.get 4
                                          i32.load
                                          i32.load offset=48
                                          call_indirect (type 1)
                                          i32.const 4
                                          i32.ne
                                          br_if 0 (;@19;)
                                          local.get 1
                                          i32.load offset=12
                                          local.tee 4
                                          local.get 4
                                          i32.load
                                          i32.load offset=52
                                          call_indirect (type 1)
                                          i32.const 2
                                          i32.ne
                                          br_if 0 (;@19;)
                                          block  ;; label = @20
                                            local.get 0
                                            i32.load8_u offset=152
                                            i32.const 1
                                            i32.ne
                                            br_if 0 (;@20;)
                                            local.get 0
                                            i32.load8_u offset=166
                                            i32.const 1
                                            i32.and
                                            i32.eqz
                                            br_if 0 (;@20;)
                                            local.get 0
                                            i32.load offset=148
                                            i32.const 0
                                            i32.le_s
                                            br_if 0 (;@20;)
                                            i32.const 0
                                            local.set 4
                                            loop  ;; label = @21
                                              local.get 0
                                              i32.load offset=32
                                              local.tee 3
                                              i32.const 115965
                                              local.get 3
                                              i32.load
                                              i32.load offset=8
                                              call_indirect (type 2)
                                              local.get 4
                                              i32.const 1
                                              i32.add
                                              local.tee 4
                                              local.get 0
                                              i32.load offset=148
                                              i32.lt_s
                                              br_if 0 (;@21;)
                                            end
                                          end
                                          local.get 0
                                          i32.load offset=32
                                          local.tee 4
                                          i32.const 111612
                                          i32.const 1
                                          local.get 4
                                          i32.load
                                          i32.load offset=12
                                          call_indirect (type 4)
                                          local.get 0
                                          i32.const 0
                                          i32.store8 offset=152
                                          local.get 2
                                          i32.const 12
                                          i32.add
                                          local.tee 4
                                          local.get 0
                                          local.get 1
                                          i32.load offset=12
                                          call $fn_672
                                          local.get 2
                                          local.get 2
                                          i32.load offset=16
                                          local.get 2
                                          i32.load8_s offset=23
                                          local.tee 3
                                          local.get 3
                                          i32.const 0
                                          i32.lt_s
                                          local.tee 3
                                          select
                                          i32.store offset=28
                                          local.get 2
                                          local.get 2
                                          i32.load offset=12
                                          local.get 4
                                          local.get 3
                                          select
                                          i32.store offset=24
                                          local.get 2
                                          local.get 2
                                          i64.load offset=24 align=4
                                          i64.store
                                          local.get 0
                                          local.get 2
                                          call $fn_673
                                          local.get 2
                                          i32.load8_s offset=23
                                          i32.const 0
                                          i32.lt_s
                                          if  ;; label = @20
                                            local.get 2
                                            i32.load offset=20
                                            drop
                                            local.get 2
                                            i32.load offset=12
                                            call $free
                                          end
                                          block  ;; label = @20
                                            local.get 0
                                            i32.load8_u offset=152
                                            i32.const 1
                                            i32.ne
                                            br_if 0 (;@20;)
                                            local.get 0
                                            i32.load8_u offset=166
                                            i32.const 1
                                            i32.and
                                            i32.eqz
                                            br_if 0 (;@20;)
                                            local.get 0
                                            i32.load offset=148
                                            i32.const 0
                                            i32.le_s
                                            br_if 0 (;@20;)
                                            i32.const 0
                                            local.set 4
                                            loop  ;; label = @21
                                              local.get 0
                                              i32.load offset=32
                                              local.tee 3
                                              i32.const 115965
                                              local.get 3
                                              i32.load
                                              i32.load offset=8
                                              call_indirect (type 2)
                                              local.get 4
                                              i32.const 1
                                              i32.add
                                              local.tee 4
                                              local.get 0
                                              i32.load offset=148
                                              i32.lt_s
                                              br_if 0 (;@21;)
                                            end
                                          end
                                          local.get 0
                                          i32.load offset=32
                                          local.tee 4
                                          i32.const 115806
                                          i32.const 43
                                          local.get 4
                                          i32.load
                                          i32.load offset=12
                                          call_indirect (type 4)
                                          local.get 0
                                          i32.const 0
                                          i32.store8 offset=152
                                          local.get 0
                                          local.get 1
                                          i32.load offset=16
                                          i32.const 4
                                          call $fn_369
                                          block  ;; label = @20
                                            local.get 0
                                            i32.load8_u offset=152
                                            i32.const 1
                                            i32.ne
                                            br_if 0 (;@20;)
                                            local.get 0
                                            i32.load8_u offset=166
                                            i32.const 1
                                            i32.and
                                            i32.eqz
                                            br_if 0 (;@20;)
                                            local.get 0
                                            i32.load offset=148
                                            i32.const 0
                                            i32.le_s
                                            br_if 0 (;@20;)
                                            i32.const 0
                                            local.set 4
                                            loop  ;; label = @21
                                              local.get 0
                                              i32.load offset=32
                                              local.tee 1
                                              i32.const 115965
                                              local.get 1
                                              i32.load
                                              i32.load offset=8
                                              call_indirect (type 2)
                                              local.get 4
                                              i32.const 1
                                              i32.add
                                              local.tee 4
                                              local.get 0
                                              i32.load offset=148
                                              i32.lt_s
                                              br_if 0 (;@21;)
                                            end
                                          end
                                          local.get 0
                                          i32.load offset=32
                                          local.tee 1
                                          i32.const 111313
                                          i32.const 1
                                          local.get 1
                                          i32.load
                                          i32.load offset=12
                                          call_indirect (type 4)
                                          local.get 0
                                          i32.const 0
                                          i32.store8 offset=152
                                          br 1 (;@18;)
                                        end
                                        local.get 0
                                        local.get 1
                                        call $fn_2722
                                      end
                                      local.get 2
                                      i32.const 32
                                      i32.add
                                      global.set 0
                                      br 16 (;@1;)
                                    end
                                    local.get 1
                                    i32.load offset=16
                                    local.set 1
                                    br 1 (;@15;)
                                  end
                                end
                                global.get 0
                                i32.const 144
                                i32.sub
                                local.tee 2
                                global.set 0
                                block  ;; label = @15
                                  block  ;; label = @16
                                    local.get 1
                                    i32.load offset=12
                                    local.tee 4
                                    local.get 4
                                    i32.load
                                    i32.load offset=108
                                    call_indirect (type 1)
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    local.get 1
                                    i32.load offset=28
                                    i32.const 1
                                    i32.ne
                                    br_if 0 (;@16;)
                                    local.get 1
                                    i32.load offset=24
                                    i32.load
                                    local.tee 4
                                    i32.load offset=12
                                    local.tee 3
                                    local.get 3
                                    i32.load
                                    i32.load offset=104
                                    call_indirect (type 1)
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    local.get 4
                                    i32.load offset=12
                                    local.tee 3
                                    local.get 3
                                    i32.load
                                    i32.load offset=48
                                    call_indirect (type 1)
                                    i32.const 4
                                    i32.ne
                                    br_if 0 (;@16;)
                                    local.get 4
                                    call $fn_1759
                                    if  ;; label = @17
                                      local.get 2
                                      i32.const 128
                                      i32.add
                                      local.tee 3
                                      local.get 0
                                      local.get 1
                                      i32.load offset=12
                                      call $fn_672
                                      local.get 2
                                      local.get 2
                                      i32.load offset=132
                                      local.get 2
                                      i32.load8_s offset=139
                                      local.tee 1
                                      local.get 1
                                      i32.const 0
                                      i32.lt_s
                                      local.tee 1
                                      select
                                      i32.store offset=116
                                      local.get 2
                                      local.get 2
                                      i32.load offset=128
                                      local.get 3
                                      local.get 1
                                      select
                                      i32.store offset=112
                                      local.get 2
                                      local.get 2
                                      i64.load offset=112 align=4
                                      i64.store offset=8
                                      local.get 0
                                      local.get 2
                                      i32.const 8
                                      i32.add
                                      call $fn_673
                                      local.get 2
                                      i32.load8_s offset=139
                                      i32.const 0
                                      i32.lt_s
                                      if  ;; label = @18
                                        local.get 2
                                        i32.load offset=136
                                        drop
                                        local.get 2
                                        i32.load offset=128
                                        call $free
                                      end
                                      block  ;; label = @18
                                        local.get 0
                                        i32.load8_u offset=152
                                        i32.const 1
                                        i32.ne
                                        br_if 0 (;@18;)
                                        local.get 0
                                        i32.load8_u offset=166
                                        i32.const 1
                                        i32.and
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        local.get 0
                                        i32.load offset=148
                                        i32.const 0
                                        i32.le_s
                                        br_if 0 (;@18;)
                                        i32.const 0
                                        local.set 1
                                        loop  ;; label = @19
                                          local.get 0
                                          i32.load offset=32
                                          local.tee 3
                                          i32.const 115965
                                          local.get 3
                                          i32.load
                                          i32.load offset=8
                                          call_indirect (type 2)
                                          local.get 1
                                          i32.const 1
                                          i32.add
                                          local.tee 1
                                          local.get 0
                                          i32.load offset=148
                                          i32.lt_s
                                          br_if 0 (;@19;)
                                        end
                                      end
                                      local.get 0
                                      i32.load offset=32
                                      local.tee 1
                                      i32.const 111612
                                      i32.const 1
                                      local.get 1
                                      i32.load
                                      i32.load offset=12
                                      call_indirect (type 4)
                                      local.get 0
                                      i32.const 0
                                      i32.store8 offset=152
                                      local.get 0
                                      local.get 4
                                      i32.const 2
                                      call $fn_369
                                      block  ;; label = @18
                                        local.get 0
                                        i32.load8_u offset=152
                                        i32.const 1
                                        i32.ne
                                        br_if 0 (;@18;)
                                        local.get 0
                                        i32.load8_u offset=166
                                        i32.const 1
                                        i32.and
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        local.get 0
                                        i32.load offset=148
                                        i32.const 0
                                        i32.le_s
                                        br_if 0 (;@18;)
                                        i32.const 0
                                        local.set 1
                                        loop  ;; label = @19
                                          local.get 0
                                          i32.load offset=32
                                          local.tee 3
                                          i32.const 115965
                                          local.get 3
                                          i32.load
                                          i32.load offset=8
                                          call_indirect (type 2)
                                          local.get 1
                                          i32.const 1
                                          i32.add
                                          local.tee 1
                                          local.get 0
                                          i32.load offset=148
                                          i32.lt_s
                                          br_if 0 (;@19;)
                                        end
                                      end
                                      local.get 0
                                      i32.load offset=32
                                      local.tee 1
                                      i32.const 115673
                                      i32.const 5
                                      local.get 1
                                      i32.load
                                      i32.load offset=12
                                      call_indirect (type 4)
                                      local.get 0
                                      i32.const 0
                                      i32.store8 offset=152
                                      local.get 0
                                      local.get 4
                                      i32.const 2
                                      call $fn_369
                                      block  ;; label = @18
                                        local.get 0
                                        i32.load8_u offset=152
                                        i32.const 1
                                        i32.ne
                                        br_if 0 (;@18;)
                                        local.get 0
                                        i32.load8_u offset=166
                                        i32.const 1
                                        i32.and
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        local.get 0
                                        i32.load offset=148
                                        i32.const 0
                                        i32.le_s
                                        br_if 0 (;@18;)
                                        i32.const 0
                                        local.set 1
                                        loop  ;; label = @19
                                          local.get 0
                                          i32.load offset=32
                                          local.tee 4
                                          i32.const 115965
                                          local.get 4
                                          i32.load
                                          i32.load offset=8
                                          call_indirect (type 2)
                                          local.get 1
                                          i32.const 1
                                          i32.add
                                          local.tee 1
                                          local.get 0
                                          i32.load offset=148
                                          i32.lt_s
                                          br_if 0 (;@19;)
                                        end
                                      end
                                      local.get 0
                                      i32.load offset=32
                                      local.tee 1
                                      i32.const 108796
                                      i32.const 4
                                      local.get 1
                                      i32.load
                                      i32.load offset=12
                                      call_indirect (type 4)
                                      local.get 0
                                      i32.const 0
                                      i32.store8 offset=152
                                      br 2 (;@15;)
                                    end
                                    local.get 0
                                    local.get 0
                                    i32.load offset=144
                                    local.tee 3
                                    i32.const 1
                                    i32.add
                                    i32.store offset=144
                                    local.get 2
                                    i32.const 128
                                    i32.add
                                    local.tee 5
                                    local.get 3
                                    call $fn_383
                                    local.get 2
                                    local.get 5
                                    i32.const 68965
                                    i32.const 8
                                    call $fn_260
                                    local.tee 3
                                    i32.load offset=8
                                    i32.store offset=120
                                    local.get 2
                                    local.get 3
                                    i64.load align=4
                                    i64.store offset=112
                                    local.get 3
                                    i64.const 0
                                    i64.store align=4
                                    local.get 3
                                    i32.const 0
                                    i32.store offset=8
                                    local.get 2
                                    i32.load8_s offset=139
                                    i32.const 0
                                    i32.lt_s
                                    if  ;; label = @17
                                      local.get 2
                                      i32.load offset=136
                                      drop
                                      local.get 2
                                      i32.load offset=128
                                      call $free
                                    end
                                    local.get 2
                                    i32.const 0
                                    i32.store8 offset=40
                                    local.get 2
                                    i32.const 538976288
                                    i32.store offset=36
                                    local.get 2
                                    i32.const 4
                                    i32.store8 offset=47
                                    local.get 2
                                    local.get 2
                                    i32.const 36
                                    i32.add
                                    local.get 0
                                    local.get 4
                                    i32.load offset=12
                                    call $fn_1152
                                    local.tee 3
                                    local.get 3
                                    call $fn_218
                                    call $fn_212
                                    local.tee 3
                                    i32.load offset=8
                                    i32.store offset=56
                                    local.get 2
                                    local.get 3
                                    i64.load align=4
                                    i64.store offset=48
                                    local.get 3
                                    i64.const 0
                                    i64.store align=4
                                    local.get 3
                                    i32.const 0
                                    i32.store offset=8
                                    local.get 2
                                    i32.const 24
                                    i32.add
                                    local.tee 3
                                    local.get 0
                                    local.get 4
                                    i32.load offset=12
                                    call $fn_672
                                    local.get 2
                                    local.get 2
                                    i32.const 48
                                    i32.add
                                    local.get 2
                                    i32.load offset=24
                                    local.get 3
                                    local.get 2
                                    i32.load8_s offset=35
                                    local.tee 3
                                    i32.const 0
                                    i32.lt_s
                                    local.tee 5
                                    select
                                    local.get 2
                                    i32.load offset=28
                                    local.get 3
                                    local.get 5
                                    select
                                    call $fn_212
                                    local.tee 3
                                    i32.load offset=8
                                    i32.store offset=72
                                    local.get 2
                                    local.get 3
                                    i64.load align=4
                                    i64.store offset=64
                                    local.get 3
                                    i64.const 0
                                    i64.store align=4
                                    local.get 3
                                    i32.const 0
                                    i32.store offset=8
                                    local.get 2
                                    local.get 2
                                    i32.const -64
                                    i32.sub
                                    i32.const 115968
                                    i32.const 1
                                    call $fn_212
                                    local.tee 3
                                    i32.load offset=8
                                    i32.store offset=88
                                    local.get 2
                                    local.get 3
                                    i64.load align=4
                                    i64.store offset=80
                                    local.get 3
                                    i64.const 0
                                    i64.store align=4
                                    local.get 3
                                    i32.const 0
                                    i32.store offset=8
                                    local.get 2
                                    local.get 2
                                    i32.const 80
                                    i32.add
                                    local.get 2
                                    i32.load offset=112
                                    local.get 2
                                    i32.const 112
                                    i32.add
                                    local.get 2
                                    i32.load8_s offset=123
                                    local.tee 3
                                    i32.const 0
                                    i32.lt_s
                                    local.tee 5
                                    select
                                    local.get 2
                                    i32.load offset=116
                                    local.get 3
                                    local.get 5
                                    select
                                    call $fn_212
                                    local.tee 3
                                    i32.load offset=8
                                    i32.store offset=104
                                    local.get 2
                                    local.get 3
                                    i64.load align=4
                                    i64.store offset=96
                                    local.get 3
                                    i64.const 0
                                    i64.store align=4
                                    local.get 3
                                    i32.const 0
                                    i32.store offset=8
                                    local.get 2
                                    local.get 2
                                    i32.const 96
                                    i32.add
                                    i32.const 120322
                                    i32.const 2
                                    call $fn_212
                                    local.tee 3
                                    i32.load offset=8
                                    i32.store offset=136
                                    local.get 2
                                    local.get 3
                                    i64.load align=4
                                    i64.store offset=128
                                    local.get 3
                                    i64.const 0
                                    i64.store align=4
                                    local.get 3
                                    i32.const 0
                                    i32.store offset=8
                                    local.get 0
                                    i32.const 132
                                    i32.add
                                    local.get 2
                                    i32.load offset=128
                                    local.get 2
                                    i32.const 128
                                    i32.add
                                    local.get 2
                                    i32.load8_s offset=139
                                    local.tee 3
                                    i32.const 0
                                    i32.lt_s
                                    local.tee 5
                                    select
                                    local.get 2
                                    i32.load offset=132
                                    local.get 3
                                    local.get 5
                                    select
                                    call $fn_212
                                    drop
                                    local.get 2
                                    i32.load8_s offset=139
                                    i32.const 0
                                    i32.lt_s
                                    if  ;; label = @17
                                      local.get 2
                                      i32.load offset=136
                                      drop
                                      local.get 2
                                      i32.load offset=128
                                      call $free
                                    end
                                    local.get 2
                                    i32.load8_s offset=107
                                    i32.const 0
                                    i32.lt_s
                                    if  ;; label = @17
                                      local.get 2
                                      i32.load offset=104
                                      drop
                                      local.get 2
                                      i32.load offset=96
                                      call $free
                                    end
                                    local.get 2
                                    i32.load8_s offset=91
                                    i32.const 0
                                    i32.lt_s
                                    if  ;; label = @17
                                      local.get 2
                                      i32.load offset=88
                                      drop
                                      local.get 2
                                      i32.load offset=80
                                      call $free
                                    end
                                    local.get 2
                                    i32.load8_s offset=75
                                    i32.const 0
                                    i32.lt_s
                                    if  ;; label = @17
                                      local.get 2
                                      i32.load offset=72
                                      drop
                                      local.get 2
                                      i32.load offset=64
                                      call $free
                                    end
                                    local.get 2
                                    i32.load8_s offset=35
                                    i32.const 0
                                    i32.lt_s
                                    if  ;; label = @17
                                      local.get 2
                                      i32.load offset=32
                                      drop
                                      local.get 2
                                      i32.load offset=24
                                      call $free
                                    end
                                    local.get 2
                                    i32.load8_s offset=59
                                    i32.const 0
                                    i32.lt_s
                                    if  ;; label = @17
                                      local.get 2
                                      i32.load offset=56
                                      drop
                                      local.get 2
                                      i32.load offset=48
                                      call $free
                                    end
                                    local.get 2
                                    i32.load8_s offset=47
                                    i32.const 0
                                    i32.lt_s
                                    if  ;; label = @17
                                      local.get 2
                                      i32.load offset=44
                                      drop
                                      local.get 2
                                      i32.load offset=36
                                      call $free
                                    end
                                    block  ;; label = @17
                                      local.get 0
                                      i32.load8_u offset=152
                                      i32.const 1
                                      i32.ne
                                      br_if 0 (;@17;)
                                      local.get 0
                                      i32.load8_u offset=166
                                      i32.const 1
                                      i32.and
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      local.get 0
                                      i32.load offset=148
                                      i32.const 0
                                      i32.le_s
                                      br_if 0 (;@17;)
                                      i32.const 0
                                      local.set 3
                                      loop  ;; label = @18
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
                                        br_if 0 (;@18;)
                                      end
                                    end
                                    local.get 0
                                    i32.load offset=32
                                    local.tee 3
                                    i32.const 111525
                                    i32.const 2
                                    local.get 3
                                    i32.load
                                    i32.load offset=12
                                    call_indirect (type 4)
                                    local.get 0
                                    i32.const 0
                                    i32.store8 offset=152
                                    local.get 2
                                    i32.load offset=116
                                    local.get 2
                                    i32.load8_s offset=123
                                    local.tee 3
                                    local.get 3
                                    i32.const 0
                                    i32.lt_s
                                    local.tee 3
                                    select
                                    local.tee 5
                                    if  ;; label = @17
                                      local.get 0
                                      i32.load offset=32
                                      local.tee 6
                                      local.get 2
                                      i32.load offset=112
                                      local.get 2
                                      i32.const 112
                                      i32.add
                                      local.get 3
                                      select
                                      local.get 5
                                      local.get 6
                                      i32.load
                                      i32.load offset=12
                                      call_indirect (type 4)
                                      local.get 0
                                      i32.const 0
                                      i32.store8 offset=152
                                    end
                                    local.get 0
                                    i32.load offset=32
                                    local.tee 3
                                    i32.const 115490
                                    i32.const 3
                                    local.get 3
                                    i32.load
                                    i32.load offset=12
                                    call_indirect (type 4)
                                    local.get 0
                                    i32.const 0
                                    i32.store8 offset=152
                                    local.get 0
                                    local.get 4
                                    i32.const 16
                                    call $fn_369
                                    block  ;; label = @17
                                      local.get 0
                                      i32.load8_u offset=152
                                      i32.const 1
                                      i32.ne
                                      br_if 0 (;@17;)
                                      local.get 0
                                      i32.load8_u offset=166
                                      i32.const 1
                                      i32.and
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      local.get 0
                                      i32.load offset=148
                                      i32.const 0
                                      i32.le_s
                                      br_if 0 (;@17;)
                                      i32.const 0
                                      local.set 3
                                      loop  ;; label = @18
                                        local.get 0
                                        i32.load offset=32
                                        local.tee 4
                                        i32.const 115965
                                        local.get 4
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
                                        br_if 0 (;@18;)
                                      end
                                    end
                                    local.get 0
                                    i32.load offset=32
                                    local.tee 4
                                    i32.const 115772
                                    i32.const 3
                                    local.get 4
                                    i32.load
                                    i32.load offset=12
                                    call_indirect (type 4)
                                    local.get 0
                                    i32.const 0
                                    i32.store8 offset=152
                                    local.get 2
                                    i32.const 128
                                    i32.add
                                    local.tee 4
                                    local.get 0
                                    local.get 1
                                    i32.load offset=12
                                    call $fn_672
                                    local.get 2
                                    local.get 2
                                    i32.load offset=132
                                    local.get 2
                                    i32.load8_s offset=139
                                    local.tee 1
                                    local.get 1
                                    i32.const 0
                                    i32.lt_s
                                    local.tee 1
                                    select
                                    i32.store offset=100
                                    local.get 2
                                    local.get 2
                                    i32.load offset=128
                                    local.get 4
                                    local.get 1
                                    select
                                    i32.store offset=96
                                    local.get 2
                                    local.get 2
                                    i64.load offset=96 align=4
                                    i64.store offset=16
                                    local.get 0
                                    local.get 2
                                    i32.const 16
                                    i32.add
                                    call $fn_673
                                    local.get 2
                                    i32.load8_s offset=139
                                    i32.const 0
                                    i32.lt_s
                                    if  ;; label = @17
                                      local.get 2
                                      i32.load offset=136
                                      drop
                                      local.get 2
                                      i32.load offset=128
                                      call $free
                                    end
                                    block  ;; label = @17
                                      local.get 0
                                      i32.load8_u offset=152
                                      i32.const 1
                                      i32.ne
                                      br_if 0 (;@17;)
                                      local.get 0
                                      i32.load8_u offset=166
                                      i32.const 1
                                      i32.and
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      local.get 0
                                      i32.load offset=148
                                      i32.const 0
                                      i32.le_s
                                      br_if 0 (;@17;)
                                      i32.const 0
                                      local.set 1
                                      loop  ;; label = @18
                                        local.get 0
                                        i32.load offset=32
                                        local.tee 4
                                        i32.const 115965
                                        local.get 4
                                        i32.load
                                        i32.load offset=8
                                        call_indirect (type 2)
                                        local.get 1
                                        i32.const 1
                                        i32.add
                                        local.tee 1
                                        local.get 0
                                        i32.load offset=148
                                        i32.lt_s
                                        br_if 0 (;@18;)
                                      end
                                    end
                                    local.get 0
                                    i32.load offset=32
                                    local.tee 1
                                    i32.const 111612
                                    i32.const 1
                                    local.get 1
                                    i32.load
                                    i32.load offset=12
                                    call_indirect (type 4)
                                    local.get 0
                                    i32.const 0
                                    i32.store8 offset=152
                                    local.get 2
                                    i32.load offset=116
                                    local.get 2
                                    i32.load8_s offset=123
                                    local.tee 1
                                    local.get 1
                                    i32.const 0
                                    i32.lt_s
                                    local.tee 1
                                    select
                                    local.tee 4
                                    if  ;; label = @17
                                      local.get 0
                                      i32.load offset=32
                                      local.tee 3
                                      local.get 2
                                      i32.load offset=112
                                      local.get 2
                                      i32.const 112
                                      i32.add
                                      local.get 1
                                      select
                                      local.get 4
                                      local.get 3
                                      i32.load
                                      i32.load offset=12
                                      call_indirect (type 4)
                                      local.get 0
                                      i32.const 0
                                      i32.store8 offset=152
                                    end
                                    local.get 0
                                    i32.load offset=32
                                    local.tee 1
                                    i32.const 115673
                                    i32.const 5
                                    local.get 1
                                    i32.load
                                    i32.load offset=12
                                    call_indirect (type 4)
                                    local.get 0
                                    i32.const 0
                                    i32.store8 offset=152
                                    local.get 2
                                    i32.load offset=116
                                    local.get 2
                                    i32.load8_s offset=123
                                    local.tee 1
                                    local.get 1
                                    i32.const 0
                                    i32.lt_s
                                    local.tee 1
                                    select
                                    local.tee 4
                                    if  ;; label = @17
                                      local.get 0
                                      i32.load offset=32
                                      local.tee 3
                                      local.get 2
                                      i32.load offset=112
                                      local.get 2
                                      i32.const 112
                                      i32.add
                                      local.get 1
                                      select
                                      local.get 4
                                      local.get 3
                                      i32.load
                                      i32.load offset=12
                                      call_indirect (type 4)
                                      local.get 0
                                      i32.const 0
                                      i32.store8 offset=152
                                    end
                                    local.get 0
                                    i32.load offset=32
                                    local.tee 1
                                    i32.const 110615
                                    i32.const 5
                                    local.get 1
                                    i32.load
                                    i32.load offset=12
                                    call_indirect (type 4)
                                    local.get 0
                                    i32.const 0
                                    i32.store8 offset=152
                                    local.get 2
                                    i32.load8_s offset=123
                                    i32.const 0
                                    i32.ge_s
                                    br_if 1 (;@15;)
                                    local.get 2
                                    i32.load offset=120
                                    drop
                                    local.get 2
                                    i32.load offset=112
                                    call $free
                                    br 1 (;@15;)
                                  end
                                  local.get 0
                                  local.get 1
                                  call $fn_2722
                                end
                                local.get 2
                                i32.const 144
                                i32.add
                                global.set 0
                                br 13 (;@1;)
                              end
                              local.get 0
                              local.get 1
                              call $fn_2722
                              br 12 (;@1;)
                            end
                            global.get 0
                            i32.const 32
                            i32.sub
                            local.tee 4
                            global.set 0
                            local.get 4
                            i32.const 24
                            i32.add
                            local.get 1
                            local.get 1
                            i32.load
                            i32.load offset=36
                            call_indirect (type 2)
                            block  ;; label = @13
                              local.get 4
                              i32.load offset=28
                              if  ;; label = @14
                                local.get 4
                                i32.load offset=24
                                i32.load
                                local.set 3
                                local.get 4
                                i32.const 12
                                i32.add
                                local.tee 8
                                local.get 0
                                local.get 1
                                i32.load offset=12
                                call $fn_672
                                local.get 4
                                local.get 0
                                local.get 3
                                i32.load offset=12
                                call $fn_672
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      local.get 4
                                      i32.load offset=16
                                      local.get 4
                                      i32.load8_s offset=23
                                      local.tee 5
                                      local.get 5
                                      i32.const 0
                                      i32.lt_s
                                      local.tee 9
                                      select
                                      local.tee 7
                                      local.get 4
                                      i32.load offset=4
                                      local.get 4
                                      i32.load8_s offset=11
                                      local.tee 6
                                      local.get 6
                                      i32.const 0
                                      i32.lt_s
                                      local.tee 10
                                      select
                                      i32.eq
                                      if  ;; label = @18
                                        local.get 4
                                        i32.load offset=12
                                        local.get 8
                                        local.get 9
                                        select
                                        local.get 4
                                        i32.load
                                        local.tee 8
                                        local.get 4
                                        local.get 10
                                        select
                                        local.get 7
                                        call $fn_219
                                        i32.eqz
                                        br_if 1 (;@17;)
                                      end
                                      local.get 3
                                      i32.load offset=12
                                      local.tee 5
                                      local.get 0
                                      i32.load offset=8
                                      i32.load offset=124
                                      local.get 5
                                      i32.load
                                      i32.load offset=28
                                      call_indirect (type 3)
                                      local.get 4
                                      i32.load8_s offset=11
                                      i32.const 0
                                      i32.lt_s
                                      if  ;; label = @18
                                        local.get 4
                                        i32.load offset=8
                                        drop
                                        local.get 4
                                        i32.load
                                        call $free
                                      end
                                      local.get 4
                                      i32.load8_s offset=23
                                      i32.const 0
                                      i32.lt_s
                                      if  ;; label = @18
                                        local.get 4
                                        i32.load offset=20
                                        drop
                                        local.get 4
                                        i32.load offset=12
                                        call $free
                                      end
                                      br_if 1 (;@16;)
                                      local.get 0
                                      local.get 1
                                      call $fn_2722
                                      br 2 (;@15;)
                                    end
                                    local.get 6
                                    i32.const 0
                                    i32.lt_s
                                    if (result i32)  ;; label = @17
                                      local.get 4
                                      i32.load offset=8
                                      drop
                                      local.get 8
                                      call $free
                                      local.get 4
                                      i32.load8_u offset=23
                                    else
                                      local.get 5
                                    end
                                    i32.extend8_s
                                    i32.const 0
                                    i32.ge_s
                                    br_if 0 (;@16;)
                                    local.get 4
                                    i32.load offset=20
                                    drop
                                    local.get 4
                                    i32.load offset=12
                                    call $free
                                  end
                                  local.get 0
                                  local.get 3
                                  local.get 2
                                  call $fn_369
                                end
                                local.get 4
                                i32.const 32
                                i32.add
                                global.set 0
                                br 1 (;@13;)
                              end
                              unreachable
                            end
                            br 11 (;@1;)
                          end
                          block  ;; label = @12
                            local.get 0
                            i32.load8_u offset=152
                            i32.const 1
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 0
                            i32.load8_u offset=166
                            i32.const 1
                            i32.and
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 0
                            i32.load offset=148
                            i32.const 0
                            i32.le_s
                            br_if 0 (;@12;)
                            i32.const 0
                            local.set 1
                            loop  ;; label = @13
                              local.get 0
                              i32.load offset=32
                              local.tee 2
                              i32.const 115965
                              local.get 2
                              i32.load
                              i32.load offset=8
                              call_indirect (type 2)
                              local.get 1
                              i32.const 1
                              i32.add
                              local.tee 1
                              local.get 0
                              i32.load offset=148
                              i32.lt_s
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 0
                          i32.load offset=32
                          local.tee 1
                          i32.const 59127
                          i32.const 5
                          local.get 1
                          i32.load
                          i32.load offset=12
                          call_indirect (type 4)
                          local.get 0
                          i32.const 0
                          i32.store8 offset=152
                          br 10 (;@1;)
                        end
                        global.get 0
                        i32.const 32
                        i32.sub
                        local.tee 2
                        global.set 0
                        local.get 1
                        i32.load8_u offset=20
                        i32.eqz
                        if  ;; label = @11
                          local.get 0
                          local.get 1
                          i32.load offset=24
                          i32.const 2
                          call $fn_369
                          block  ;; label = @12
                            local.get 0
                            i32.load8_u offset=152
                            i32.const 1
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 0
                            i32.load8_u offset=166
                            i32.const 1
                            i32.and
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 0
                            i32.load offset=148
                            i32.const 0
                            i32.le_s
                            br_if 0 (;@12;)
                            loop  ;; label = @13
                              local.get 0
                              i32.load offset=32
                              local.tee 3
                              i32.const 115965
                              local.get 3
                              i32.load
                              i32.load offset=8
                              call_indirect (type 2)
                              local.get 4
                              i32.const 1
                              i32.add
                              local.tee 4
                              local.get 0
                              i32.load offset=148
                              i32.lt_s
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 0
                          i32.load offset=32
                          local.tee 4
                          i32.const 108403
                          i32.const 1
                          local.get 4
                          i32.load
                          i32.load offset=12
                          call_indirect (type 4)
                          local.get 0
                          i32.const 0
                          i32.store8 offset=152
                        end
                        local.get 2
                        i32.const 24
                        i32.add
                        local.get 1
                        i32.load offset=24
                        i32.load offset=12
                        local.tee 4
                        local.get 4
                        i32.load
                        i32.load offset=72
                        call_indirect (type 2)
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 1
                            i32.load offset=16
                            local.tee 3
                            local.get 2
                            i32.load offset=28
                            i32.ge_u
                            br_if 0 (;@12;)
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    local.get 2
                                    i32.load offset=24
                                    local.get 3
                                    i32.const 72
                                    i32.mul
                                    i32.add
                                    i32.load offset=36
                                    br_table 0 (;@16;) 1 (;@15;) 2 (;@14;)
                                  end
                                  block  ;; label = @16
                                    local.get 0
                                    i32.load8_u offset=152
                                    i32.const 1
                                    i32.ne
                                    br_if 0 (;@16;)
                                    local.get 0
                                    i32.load8_u offset=166
                                    i32.const 1
                                    i32.and
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    local.get 0
                                    i32.load offset=148
                                    i32.const 0
                                    i32.le_s
                                    br_if 0 (;@16;)
                                    i32.const 0
                                    local.set 4
                                    loop  ;; label = @17
                                      local.get 0
                                      i32.load offset=32
                                      local.tee 1
                                      i32.const 115965
                                      local.get 1
                                      i32.load
                                      i32.load offset=8
                                      call_indirect (type 2)
                                      local.get 4
                                      i32.const 1
                                      i32.add
                                      local.tee 4
                                      local.get 0
                                      i32.load offset=148
                                      i32.lt_s
                                      br_if 0 (;@17;)
                                    end
                                  end
                                  local.get 0
                                  i32.load offset=32
                                  local.tee 1
                                  i32.const 47268
                                  i32.const 11
                                  local.get 1
                                  i32.load
                                  i32.load offset=12
                                  call_indirect (type 4)
                                  local.get 0
                                  i32.const 0
                                  i32.store8 offset=152
                                  br 2 (;@13;)
                                end
                                block  ;; label = @15
                                  local.get 0
                                  i32.load8_u offset=152
                                  i32.const 1
                                  i32.ne
                                  br_if 0 (;@15;)
                                  local.get 0
                                  i32.load8_u offset=166
                                  i32.const 1
                                  i32.and
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 0
                                  i32.load offset=148
                                  i32.const 0
                                  i32.le_s
                                  br_if 0 (;@15;)
                                  i32.const 0
                                  local.set 4
                                  loop  ;; label = @16
                                    local.get 0
                                    i32.load offset=32
                                    local.tee 1
                                    i32.const 115965
                                    local.get 1
                                    i32.load
                                    i32.load offset=8
                                    call_indirect (type 2)
                                    local.get 4
                                    i32.const 1
                                    i32.add
                                    local.tee 4
                                    local.get 0
                                    i32.load offset=148
                                    i32.lt_s
                                    br_if 0 (;@16;)
                                  end
                                end
                                local.get 0
                                i32.load offset=32
                                local.tee 1
                                i32.const 58109
                                i32.const 12
                                local.get 1
                                i32.load
                                i32.load offset=12
                                call_indirect (type 4)
                                local.get 0
                                i32.const 0
                                i32.store8 offset=152
                                br 1 (;@13;)
                              end
                              local.get 2
                              i32.const 24
                              i32.add
                              local.get 4
                              local.get 4
                              i32.load
                              i32.load offset=72
                              call_indirect (type 2)
                              local.get 1
                              i32.load offset=16
                              local.tee 1
                              local.get 2
                              i32.load offset=28
                              i32.ge_u
                              br_if 1 (;@12;)
                              local.get 2
                              local.get 2
                              i32.load offset=24
                              local.get 1
                              i32.const 72
                              i32.mul
                              i32.add
                              i64.load offset=60 align=4
                              local.tee 19
                              i64.store offset=16
                              local.get 2
                              local.get 19
                              i64.store offset=8
                              local.get 0
                              local.get 2
                              i32.const 8
                              i32.add
                              call $fn_673
                            end
                            local.get 2
                            i32.const 32
                            i32.add
                            global.set 0
                            br 1 (;@11;)
                          end
                          unreachable
                        end
                        br 9 (;@1;)
                      end
                      i32.const 0
                      local.set 2
                      global.get 0
                      i32.const 160
                      i32.sub
                      local.tee 4
                      global.set 0
                      i32.const 111313
                      local.set 3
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
                                                              i32.load offset=16
                                                              local.tee 9
                                                              i32.load8_u offset=52
                                                              i32.const 8
                                                              i32.sub
                                                              br_table 0 (;@29;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 4 (;@25;) 3 (;@26;) 2 (;@27;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 5 (;@24;) 6 (;@23;) 17 (;@12;) 17 (;@12;) 3 (;@26;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 8 (;@21;) 7 (;@22;) 17 (;@12;) 17 (;@12;) 1 (;@28;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 9 (;@20;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 11 (;@18;) 12 (;@17;) 13 (;@16;) 10 (;@19;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 17 (;@12;) 14 (;@15;) 17 (;@12;)
                                                            end
                                                            local.get 0
                                                            i32.load offset=28
                                                            i32.load8_u offset=29
                                                            i32.const 1
                                                            i32.ne
                                                            br_if 16 (;@12;)
                                                            local.get 1
                                                            i32.load offset=32
                                                            i32.const 2
                                                            i32.ne
                                                            br_if 16 (;@12;)
                                                            local.get 1
                                                            i32.load offset=28
                                                            i32.load offset=4
                                                            local.tee 2
                                                            i32.load offset=8
                                                            i32.const 45
                                                            i32.ne
                                                            br_if 16 (;@12;)
                                                            local.get 2
                                                            i32.load8_u offset=16
                                                            i32.const 1
                                                            i32.ne
                                                            br_if 16 (;@12;)
                                                            local.get 4
                                                            i32.const 5
                                                            i32.store offset=132
                                                            local.get 4
                                                            i32.const 111415
                                                            i32.store offset=128
                                                            local.get 4
                                                            local.get 4
                                                            i64.load offset=128 align=4
                                                            i64.store offset=40
                                                            local.get 0
                                                            local.get 4
                                                            i32.const 40
                                                            i32.add
                                                            call $fn_1407
                                                            local.get 1
                                                            i32.load offset=32
                                                            i32.const 0
                                                            i32.le_s
                                                            br_if 15 (;@13;)
                                                            local.get 0
                                                            local.get 1
                                                            i32.load offset=28
                                                            i32.load
                                                            i32.const 17
                                                            call $fn_369
                                                            local.get 4
                                                            i32.const 9
                                                            i32.store offset=124
                                                            local.get 4
                                                            i32.const 115796
                                                            i32.store offset=120
                                                            local.get 4
                                                            local.get 4
                                                            i64.load offset=120 align=4
                                                            i64.store offset=32
                                                            local.get 0
                                                            local.get 4
                                                            i32.const 32
                                                            i32.add
                                                            call $fn_1407
                                                            local.get 0
                                                            local.get 2
                                                            i32.load offset=20
                                                            i32.const 4
                                                            call $fn_369
                                                            local.get 4
                                                            i32.const 1
                                                            i32.store offset=116
                                                            local.get 4
                                                            i32.const 111313
                                                            i32.store offset=112
                                                            local.get 4
                                                            local.get 4
                                                            i64.load offset=112 align=4
                                                            i64.store offset=24
                                                            local.get 0
                                                            local.get 4
                                                            i32.const 24
                                                            i32.add
                                                            call $fn_1407
                                                            br 18 (;@10;)
                                                          end
                                                          local.get 0
                                                          i32.load offset=28
                                                          i32.load8_u offset=30
                                                          i32.const 1
                                                          i32.ne
                                                          br_if 15 (;@12;)
                                                          local.get 1
                                                          i32.load offset=32
                                                          i32.const 2
                                                          i32.ne
                                                          br_if 15 (;@12;)
                                                          local.get 1
                                                          i32.load offset=28
                                                          i32.load offset=4
                                                          local.tee 2
                                                          i32.load offset=8
                                                          i32.const 45
                                                          i32.ne
                                                          br_if 15 (;@12;)
                                                          local.get 2
                                                          i32.load8_u offset=16
                                                          i32.const 1
                                                          i32.ne
                                                          br_if 15 (;@12;)
                                                          local.get 4
                                                          i32.const 6
                                                          i32.store offset=108
                                                          local.get 4
                                                          i32.const 111388
                                                          i32.store offset=104
                                                          local.get 4
                                                          local.get 4
                                                          i64.load offset=104 align=4
                                                          i64.store offset=64
                                                          local.get 0
                                                          local.get 4
                                                          i32.const -64
                                                          i32.sub
                                                          call $fn_1407
                                                          local.get 1
                                                          i32.load offset=32
                                                          i32.const 0
                                                          i32.le_s
                                                          br_if 14 (;@13;)
                                                          local.get 0
                                                          local.get 1
                                                          i32.load offset=28
                                                          i32.load
                                                          i32.const 17
                                                          call $fn_369
                                                          local.get 4
                                                          i32.const 2
                                                          i32.store offset=100
                                                          local.get 4
                                                          i32.const 115773
                                                          i32.store offset=96
                                                          local.get 4
                                                          local.get 4
                                                          i64.load offset=96 align=4
                                                          i64.store offset=56
                                                          local.get 0
                                                          local.get 4
                                                          i32.const 56
                                                          i32.add
                                                          call $fn_1407
                                                          local.get 0
                                                          local.get 2
                                                          i32.load offset=20
                                                          i32.const 4
                                                          call $fn_369
                                                          local.get 4
                                                          i32.const 6
                                                          i32.store offset=92
                                                          local.get 4
                                                          i32.const 110477
                                                          i32.store offset=88
                                                          local.get 4
                                                          local.get 4
                                                          i64.load offset=88 align=4
                                                          i64.store offset=48
                                                          local.get 0
                                                          local.get 4
                                                          i32.const 48
                                                          i32.add
                                                          call $fn_1407
                                                          br 17 (;@10;)
                                                        end
                                                        block  ;; label = @27
                                                          local.get 0
                                                          i32.load8_u offset=152
                                                          i32.const 1
                                                          i32.ne
                                                          br_if 0 (;@27;)
                                                          local.get 0
                                                          i32.load8_u offset=166
                                                          i32.const 1
                                                          i32.and
                                                          i32.eqz
                                                          br_if 0 (;@27;)
                                                          local.get 0
                                                          i32.load offset=148
                                                          i32.const 0
                                                          i32.le_s
                                                          br_if 0 (;@27;)
                                                          loop  ;; label = @28
                                                            local.get 0
                                                            i32.load offset=32
                                                            local.tee 3
                                                            i32.const 115965
                                                            local.get 3
                                                            i32.load
                                                            i32.load offset=8
                                                            call_indirect (type 2)
                                                            local.get 2
                                                            i32.const 1
                                                            i32.add
                                                            local.tee 2
                                                            local.get 0
                                                            i32.load offset=148
                                                            i32.lt_s
                                                            br_if 0 (;@28;)
                                                          end
                                                        end
                                                        local.get 0
                                                        i32.load offset=32
                                                        local.tee 2
                                                        i32.const 111612
                                                        i32.const 1
                                                        local.get 2
                                                        i32.load
                                                        i32.load offset=12
                                                        call_indirect (type 4)
                                                        local.get 0
                                                        i32.const 0
                                                        i32.store8 offset=152
                                                        local.get 0
                                                        i32.load offset=4
                                                        i32.load offset=4
                                                        i32.load8_u offset=7
                                                        i32.eqz
                                                        if  ;; label = @27
                                                          local.get 0
                                                          i32.load offset=32
                                                          local.tee 2
                                                          i32.const 115780
                                                          i32.const 15
                                                          local.get 2
                                                          i32.load
                                                          i32.load offset=12
                                                          call_indirect (type 4)
                                                          local.get 0
                                                          i32.const 0
                                                          i32.store8 offset=152
                                                        end
                                                        local.get 0
                                                        i32.load offset=32
                                                        local.tee 2
                                                        i32.const 25288
                                                        i32.const 4
                                                        local.get 2
                                                        i32.load
                                                        i32.load offset=12
                                                        call_indirect (type 4)
                                                        local.get 0
                                                        i32.const 0
                                                        i32.store8 offset=152
                                                        i32.const 110933
                                                        local.set 3
                                                        i32.const 1
                                                        local.set 2
                                                      end
                                                      local.get 0
                                                      i32.load8_u offset=160
                                                      br_if 11 (;@14;)
                                                      local.get 0
                                                      i32.load offset=28
                                                      i32.load offset=52
                                                      local.tee 5
                                                      i32.eqz
                                                      br_if 11 (;@14;)
                                                      local.get 5
                                                      call $fn_218
                                                      local.set 8
                                                      local.get 0
                                                      i32.const 40
                                                      i32.add
                                                      local.tee 6
                                                      i32.const 114364
                                                      i32.const 11
                                                      local.get 0
                                                      i32.load offset=40
                                                      i32.load offset=8
                                                      call_indirect (type 5)
                                                      drop
                                                      local.get 6
                                                      local.get 5
                                                      local.get 8
                                                      call $fn_396
                                                      drop
                                                      local.get 6
                                                      i32.const 118063
                                                      i32.const 11
                                                      local.get 0
                                                      i32.load offset=40
                                                      i32.load offset=8
                                                      call_indirect (type 5)
                                                      drop
                                                      local.get 0
                                                      i32.const 1
                                                      i32.store8 offset=160
                                                      br 11 (;@14;)
                                                    end
                                                    local.get 0
                                                    i32.load offset=28
                                                    i32.load8_u offset=25
                                                    br_if 12 (;@12;)
                                                    local.get 1
                                                    i32.load offset=32
                                                    i32.const 0
                                                    i32.le_s
                                                    br_if 11 (;@13;)
                                                    local.get 1
                                                    i32.load offset=28
                                                    i32.load
                                                    local.set 3
                                                    global.get 0
                                                    i32.const 16
                                                    i32.sub
                                                    local.tee 2
                                                    global.set 0
                                                    block  ;; label = @25
                                                      block  ;; label = @26
                                                        local.get 3
                                                        i32.load offset=12
                                                        local.tee 1
                                                        local.get 0
                                                        i32.load offset=8
                                                        i32.load offset=132
                                                        local.get 1
                                                        i32.load
                                                        i32.load offset=28
                                                        call_indirect (type 3)
                                                        i32.eqz
                                                        if  ;; label = @27
                                                          local.get 1
                                                          local.get 0
                                                          i32.load offset=8
                                                          i32.load offset=168
                                                          local.get 1
                                                          i32.load
                                                          i32.load offset=28
                                                          call_indirect (type 3)
                                                          i32.eqz
                                                          br_if 1 (;@26;)
                                                        end
                                                        block  ;; label = @27
                                                          local.get 0
                                                          i32.load8_u offset=152
                                                          i32.const 1
                                                          i32.ne
                                                          br_if 0 (;@27;)
                                                          local.get 0
                                                          i32.load8_u offset=166
                                                          i32.const 1
                                                          i32.and
                                                          i32.eqz
                                                          br_if 0 (;@27;)
                                                          local.get 0
                                                          i32.load offset=148
                                                          i32.const 0
                                                          i32.le_s
                                                          br_if 0 (;@27;)
                                                          i32.const 0
                                                          local.set 1
                                                          loop  ;; label = @28
                                                            local.get 0
                                                            i32.load offset=32
                                                            local.tee 5
                                                            i32.const 115965
                                                            local.get 5
                                                            i32.load
                                                            i32.load offset=8
                                                            call_indirect (type 2)
                                                            local.get 1
                                                            i32.const 1
                                                            i32.add
                                                            local.tee 1
                                                            local.get 0
                                                            i32.load offset=148
                                                            i32.lt_s
                                                            br_if 0 (;@28;)
                                                          end
                                                        end
                                                        local.get 0
                                                        i32.load offset=32
                                                        local.tee 1
                                                        i32.const 111496
                                                        i32.const 14
                                                        local.get 1
                                                        i32.load
                                                        i32.load offset=12
                                                        call_indirect (type 4)
                                                        local.get 0
                                                        i32.const 0
                                                        i32.store8 offset=152
                                                        local.get 0
                                                        i32.load8_u offset=167
                                                        br_if 1 (;@25;)
                                                        local.get 0
                                                        i32.const 1
                                                        i32.store8 offset=167
                                                        local.get 0
                                                        i32.const 104
                                                        i32.add
                                                        i32.const 875520
                                                        i32.const 67
                                                        local.get 0
                                                        i32.load offset=104
                                                        i32.load offset=8
                                                        call_indirect (type 5)
                                                        drop
                                                        br 1 (;@25;)
                                                      end
                                                      block  ;; label = @26
                                                        local.get 1
                                                        local.get 0
                                                        i32.load offset=8
                                                        i32.load offset=148
                                                        local.get 1
                                                        i32.load
                                                        i32.load offset=28
                                                        call_indirect (type 3)
                                                        i32.eqz
                                                        if  ;; label = @27
                                                          local.get 1
                                                          local.get 0
                                                          i32.load offset=8
                                                          i32.load offset=184
                                                          local.get 1
                                                          i32.load
                                                          i32.load offset=28
                                                          call_indirect (type 3)
                                                          i32.eqz
                                                          br_if 1 (;@26;)
                                                        end
                                                        block  ;; label = @27
                                                          local.get 0
                                                          i32.load8_u offset=152
                                                          i32.const 1
                                                          i32.ne
                                                          br_if 0 (;@27;)
                                                          local.get 0
                                                          i32.load8_u offset=166
                                                          i32.const 1
                                                          i32.and
                                                          i32.eqz
                                                          br_if 0 (;@27;)
                                                          local.get 0
                                                          i32.load offset=148
                                                          i32.const 0
                                                          i32.le_s
                                                          br_if 0 (;@27;)
                                                          i32.const 0
                                                          local.set 1
                                                          loop  ;; label = @28
                                                            local.get 0
                                                            i32.load offset=32
                                                            local.tee 5
                                                            i32.const 115965
                                                            local.get 5
                                                            i32.load
                                                            i32.load offset=8
                                                            call_indirect (type 2)
                                                            local.get 1
                                                            i32.const 1
                                                            i32.add
                                                            local.tee 1
                                                            local.get 0
                                                            i32.load offset=148
                                                            i32.lt_s
                                                            br_if 0 (;@28;)
                                                          end
                                                        end
                                                        local.get 0
                                                        i32.load offset=32
                                                        local.tee 1
                                                        i32.const 111470
                                                        i32.const 14
                                                        local.get 1
                                                        i32.load
                                                        i32.load offset=12
                                                        call_indirect (type 4)
                                                        local.get 0
                                                        i32.const 0
                                                        i32.store8 offset=152
                                                        local.get 0
                                                        i32.load8_u offset=168
                                                        br_if 1 (;@25;)
                                                        local.get 0
                                                        i32.const 1
                                                        i32.store8 offset=168
                                                        local.get 0
                                                        i32.const 104
                                                        i32.add
                                                        i32.const 875600
                                                        i32.const 266
                                                        local.get 0
                                                        i32.load offset=104
                                                        i32.load offset=8
                                                        call_indirect (type 5)
                                                        drop
                                                        br 1 (;@25;)
                                                      end
                                                      block  ;; label = @26
                                                        local.get 1
                                                        local.get 0
                                                        i32.load offset=8
                                                        i32.load offset=164
                                                        local.get 1
                                                        i32.load
                                                        i32.load offset=28
                                                        call_indirect (type 3)
                                                        i32.eqz
                                                        if  ;; label = @27
                                                          local.get 1
                                                          local.get 0
                                                          i32.load offset=8
                                                          i32.load offset=200
                                                          local.get 1
                                                          i32.load
                                                          i32.load offset=28
                                                          call_indirect (type 3)
                                                          i32.eqz
                                                          br_if 1 (;@26;)
                                                        end
                                                        block  ;; label = @27
                                                          local.get 0
                                                          i32.load8_u offset=152
                                                          i32.const 1
                                                          i32.ne
                                                          br_if 0 (;@27;)
                                                          local.get 0
                                                          i32.load8_u offset=166
                                                          i32.const 1
                                                          i32.and
                                                          i32.eqz
                                                          br_if 0 (;@27;)
                                                          local.get 0
                                                          i32.load offset=148
                                                          i32.const 0
                                                          i32.le_s
                                                          br_if 0 (;@27;)
                                                          i32.const 0
                                                          local.set 1
                                                          loop  ;; label = @28
                                                            local.get 0
                                                            i32.load offset=32
                                                            local.tee 5
                                                            i32.const 115965
                                                            local.get 5
                                                            i32.load
                                                            i32.load offset=8
                                                            call_indirect (type 2)
                                                            local.get 1
                                                            i32.const 1
                                                            i32.add
                                                            local.tee 1
                                                            local.get 0
                                                            i32.load offset=148
                                                            i32.lt_s
                                                            br_if 0 (;@28;)
                                                          end
                                                        end
                                                        local.get 0
                                                        i32.load offset=32
                                                        local.tee 1
                                                        i32.const 111437
                                                        i32.const 14
                                                        local.get 1
                                                        i32.load
                                                        i32.load offset=12
                                                        call_indirect (type 4)
                                                        local.get 0
                                                        i32.const 0
                                                        i32.store8 offset=152
                                                        local.get 0
                                                        i32.load8_u offset=169
                                                        br_if 1 (;@25;)
                                                        local.get 0
                                                        i32.const 1
                                                        i32.store8 offset=169
                                                        local.get 0
                                                        i32.const 104
                                                        i32.add
                                                        i32.const 875872
                                                        i32.const 608
                                                        local.get 0
                                                        i32.load offset=104
                                                        i32.load offset=8
                                                        call_indirect (type 5)
                                                        drop
                                                        br 1 (;@25;)
                                                      end
                                                      local.get 2
                                                      i32.const 12
                                                      i32.store offset=12
                                                      local.get 2
                                                      i32.const 111333
                                                      i32.store offset=8
                                                      local.get 2
                                                      local.get 2
                                                      i64.load offset=8 align=4
                                                      i64.store
                                                      local.get 0
                                                      local.get 2
                                                      call $fn_1407
                                                    end
                                                    local.get 0
                                                    local.get 3
                                                    i32.const 17
                                                    call $fn_369
                                                    block  ;; label = @25
                                                      local.get 0
                                                      i32.load8_u offset=152
                                                      i32.const 1
                                                      i32.ne
                                                      br_if 0 (;@25;)
                                                      local.get 0
                                                      i32.load8_u offset=166
                                                      i32.const 1
                                                      i32.and
                                                      i32.eqz
                                                      br_if 0 (;@25;)
                                                      local.get 0
                                                      i32.load offset=148
                                                      i32.const 0
                                                      i32.le_s
                                                      br_if 0 (;@25;)
                                                      i32.const 0
                                                      local.set 1
                                                      loop  ;; label = @26
                                                        local.get 0
                                                        i32.load offset=32
                                                        local.tee 3
                                                        i32.const 115965
                                                        local.get 3
                                                        i32.load
                                                        i32.load offset=8
                                                        call_indirect (type 2)
                                                        local.get 1
                                                        i32.const 1
                                                        i32.add
                                                        local.tee 1
                                                        local.get 0
                                                        i32.load offset=148
                                                        i32.lt_s
                                                        br_if 0 (;@26;)
                                                      end
                                                    end
                                                    local.get 0
                                                    i32.load offset=32
                                                    local.tee 1
                                                    i32.const 111313
                                                    i32.const 1
                                                    local.get 1
                                                    i32.load
                                                    i32.load offset=12
                                                    call_indirect (type 4)
                                                    local.get 0
                                                    i32.const 0
                                                    i32.store8 offset=152
                                                    local.get 2
                                                    i32.const 16
                                                    i32.add
                                                    global.set 0
                                                    br 14 (;@10;)
                                                  end
                                                  local.get 0
                                                  i32.load offset=28
                                                  i32.load8_u offset=24
                                                  br_if 11 (;@12;)
                                                  block  ;; label = @24
                                                    local.get 0
                                                    i32.load8_u offset=152
                                                    i32.const 1
                                                    i32.ne
                                                    br_if 0 (;@24;)
                                                    local.get 0
                                                    i32.load8_u offset=166
                                                    i32.const 1
                                                    i32.and
                                                    i32.eqz
                                                    br_if 0 (;@24;)
                                                    local.get 0
                                                    i32.load offset=148
                                                    i32.const 0
                                                    i32.le_s
                                                    br_if 0 (;@24;)
                                                    loop  ;; label = @25
                                                      local.get 0
                                                      i32.load offset=32
                                                      local.tee 3
                                                      i32.const 115965
                                                      local.get 3
                                                      i32.load
                                                      i32.load offset=8
                                                      call_indirect (type 2)
                                                      local.get 2
                                                      i32.const 1
                                                      i32.add
                                                      local.tee 2
                                                      local.get 0
                                                      i32.load offset=148
                                                      i32.lt_s
                                                      br_if 0 (;@25;)
                                                    end
                                                  end
                                                  local.get 0
                                                  i32.load offset=32
                                                  local.tee 2
                                                  i32.const 111525
                                                  i32.const 2
                                                  local.get 2
                                                  i32.load
                                                  i32.load offset=12
                                                  call_indirect (type 4)
                                                  local.get 0
                                                  i32.const 0
                                                  i32.store8 offset=152
                                                  local.get 1
                                                  i32.load offset=32
                                                  i32.const 0
                                                  i32.le_s
                                                  br_if 10 (;@13;)
                                                  local.get 0
                                                  local.get 1
                                                  i32.load offset=28
                                                  i32.load
                                                  i32.const 17
                                                  call $fn_369
                                                  block  ;; label = @24
                                                    local.get 0
                                                    i32.load8_u offset=152
                                                    i32.const 1
                                                    i32.ne
                                                    br_if 0 (;@24;)
                                                    local.get 0
                                                    i32.load8_u offset=166
                                                    i32.const 1
                                                    i32.and
                                                    i32.eqz
                                                    br_if 0 (;@24;)
                                                    local.get 0
                                                    i32.load offset=148
                                                    i32.const 0
                                                    i32.le_s
                                                    br_if 0 (;@24;)
                                                    i32.const 0
                                                    local.set 2
                                                    loop  ;; label = @25
                                                      local.get 0
                                                      i32.load offset=32
                                                      local.tee 3
                                                      i32.const 115965
                                                      local.get 3
                                                      i32.load
                                                      i32.load offset=8
                                                      call_indirect (type 2)
                                                      local.get 2
                                                      i32.const 1
                                                      i32.add
                                                      local.tee 2
                                                      local.get 0
                                                      i32.load offset=148
                                                      i32.lt_s
                                                      br_if 0 (;@25;)
                                                    end
                                                  end
                                                  local.get 0
                                                  i32.load offset=32
                                                  local.tee 2
                                                  i32.const 111608
                                                  i32.const 5
                                                  local.get 2
                                                  i32.load
                                                  i32.load offset=12
                                                  call_indirect (type 4)
                                                  local.get 0
                                                  i32.const 0
                                                  i32.store8 offset=152
                                                  local.get 1
                                                  i32.load offset=32
                                                  i32.const 1
                                                  i32.le_s
                                                  br_if 10 (;@13;)
                                                  local.get 0
                                                  local.get 1
                                                  i32.load offset=28
                                                  i32.load offset=4
                                                  i32.const 17
                                                  call $fn_369
                                                  block  ;; label = @24
                                                    local.get 0
                                                    i32.load8_u offset=152
                                                    i32.const 1
                                                    i32.ne
                                                    br_if 0 (;@24;)
                                                    local.get 0
                                                    i32.load8_u offset=166
                                                    i32.const 1
                                                    i32.and
                                                    i32.eqz
                                                    br_if 0 (;@24;)
                                                    local.get 0
                                                    i32.load offset=148
                                                    i32.const 0
                                                    i32.le_s
                                                    br_if 0 (;@24;)
                                                    i32.const 0
                                                    local.set 2
                                                    loop  ;; label = @25
                                                      local.get 0
                                                      i32.load offset=32
                                                      local.tee 3
                                                      i32.const 115965
                                                      local.get 3
                                                      i32.load
                                                      i32.load offset=8
                                                      call_indirect (type 2)
                                                      local.get 2
                                                      i32.const 1
                                                      i32.add
                                                      local.tee 2
                                                      local.get 0
                                                      i32.load offset=148
                                                      i32.lt_s
                                                      br_if 0 (;@25;)
                                                    end
                                                  end
                                                  local.get 0
                                                  i32.load offset=32
                                                  local.tee 2
                                                  i32.const 111602
                                                  i32.const 5
                                                  local.get 2
                                                  i32.load
                                                  i32.load offset=12
                                                  call_indirect (type 4)
                                                  local.get 0
                                                  i32.const 0
                                                  i32.store8 offset=152
                                                  local.get 1
                                                  i32.load offset=32
                                                  i32.const 2
                                                  i32.le_s
                                                  br_if 10 (;@13;)
                                                  local.get 0
                                                  local.get 1
                                                  i32.load offset=28
                                                  i32.load offset=8
                                                  i32.const 17
                                                  call $fn_369
                                                  block  ;; label = @24
                                                    local.get 0
                                                    i32.load8_u offset=152
                                                    i32.const 1
                                                    i32.ne
                                                    br_if 0 (;@24;)
                                                    local.get 0
                                                    i32.load8_u offset=166
                                                    i32.const 1
                                                    i32.and
                                                    i32.eqz
                                                    br_if 0 (;@24;)
                                                    local.get 0
                                                    i32.load offset=148
                                                    i32.const 0
                                                    i32.le_s
                                                    br_if 0 (;@24;)
                                                    i32.const 0
                                                    local.set 2
                                                    loop  ;; label = @25
                                                      local.get 0
                                                      i32.load offset=32
                                                      local.tee 1
                                                      i32.const 115965
                                                      local.get 1
                                                      i32.load
                                                      i32.load offset=8
                                                      call_indirect (type 2)
                                                      local.get 2
                                                      i32.const 1
                                                      i32.add
                                                      local.tee 2
                                                      local.get 0
                                                      i32.load offset=148
                                                      i32.lt_s
                                                      br_if 0 (;@25;)
                                                    end
                                                  end
                                                  local.get 0
                                                  i32.load offset=32
                                                  local.tee 1
                                                  i32.const 110933
                                                  i32.const 2
                                                  local.get 1
                                                  i32.load
                                                  i32.load offset=12
                                                  call_indirect (type 4)
                                                  local.get 0
                                                  i32.const 0
                                                  i32.store8 offset=152
                                                  br 13 (;@10;)
                                                end
                                                local.get 0
                                                i32.load offset=28
                                                i32.load8_u offset=28
                                                br_if 10 (;@12;)
                                                block  ;; label = @23
                                                  local.get 0
                                                  i32.load8_u offset=152
                                                  i32.const 1
                                                  i32.ne
                                                  br_if 0 (;@23;)
                                                  local.get 0
                                                  i32.load8_u offset=166
                                                  i32.const 1
                                                  i32.and
                                                  i32.eqz
                                                  br_if 0 (;@23;)
                                                  local.get 0
                                                  i32.load offset=148
                                                  i32.const 0
                                                  i32.le_s
                                                  br_if 0 (;@23;)
                                                  loop  ;; label = @24
                                                    local.get 0
                                                    i32.load offset=32
                                                    local.tee 3
                                                    i32.const 115965
                                                    local.get 3
                                                    i32.load
                                                    i32.load offset=8
                                                    call_indirect (type 2)
                                                    local.get 2
                                                    i32.const 1
                                                    i32.add
                                                    local.tee 2
                                                    local.get 0
                                                    i32.load offset=148
                                                    i32.lt_s
                                                    br_if 0 (;@24;)
                                                  end
                                                end
                                                local.get 0
                                                i32.load offset=32
                                                local.tee 2
                                                i32.const 111402
                                                i32.const 12
                                                local.get 2
                                                i32.load
                                                i32.load offset=12
                                                call_indirect (type 4)
                                                local.get 0
                                                i32.const 0
                                                i32.store8 offset=152
                                                local.get 1
                                                i32.load offset=32
                                                i32.const 0
                                                i32.le_s
                                                br_if 9 (;@13;)
                                                local.get 0
                                                local.get 1
                                                i32.load offset=28
                                                i32.load
                                                i32.const 17
                                                call $fn_369
                                                block  ;; label = @23
                                                  local.get 0
                                                  i32.load8_u offset=152
                                                  i32.const 1
                                                  i32.ne
                                                  br_if 0 (;@23;)
                                                  local.get 0
                                                  i32.load8_u offset=166
                                                  i32.const 1
                                                  i32.and
                                                  i32.eqz
                                                  br_if 0 (;@23;)
                                                  local.get 0
                                                  i32.load offset=148
                                                  i32.const 0
                                                  i32.le_s
                                                  br_if 0 (;@23;)
                                                  i32.const 0
                                                  local.set 2
                                                  loop  ;; label = @24
                                                    local.get 0
                                                    i32.load offset=32
                                                    local.tee 3
                                                    i32.const 115965
                                                    local.get 3
                                                    i32.load
                                                    i32.load offset=8
                                                    call_indirect (type 2)
                                                    local.get 2
                                                    i32.const 1
                                                    i32.add
                                                    local.tee 2
                                                    local.get 0
                                                    i32.load offset=148
                                                    i32.lt_s
                                                    br_if 0 (;@24;)
                                                  end
                                                end
                                                local.get 0
                                                i32.load offset=32
                                                local.tee 2
                                                i32.const 111346
                                                i32.const 21
                                                local.get 2
                                                i32.load
                                                i32.load offset=12
                                                call_indirect (type 4)
                                                local.get 0
                                                i32.const 0
                                                i32.store8 offset=152
                                                local.get 1
                                                i32.load offset=32
                                                i32.const 0
                                                i32.le_s
                                                br_if 9 (;@13;)
                                                local.get 0
                                                local.get 1
                                                i32.load offset=28
                                                i32.load
                                                i32.const 17
                                                call $fn_369
                                                block  ;; label = @23
                                                  local.get 0
                                                  i32.load8_u offset=152
                                                  i32.const 1
                                                  i32.ne
                                                  br_if 0 (;@23;)
                                                  local.get 0
                                                  i32.load8_u offset=166
                                                  i32.const 1
                                                  i32.and
                                                  i32.eqz
                                                  br_if 0 (;@23;)
                                                  local.get 0
                                                  i32.load offset=148
                                                  i32.const 0
                                                  i32.le_s
                                                  br_if 0 (;@23;)
                                                  i32.const 0
                                                  local.set 2
                                                  loop  ;; label = @24
                                                    local.get 0
                                                    i32.load offset=32
                                                    local.tee 1
                                                    i32.const 115965
                                                    local.get 1
                                                    i32.load
                                                    i32.load offset=8
                                                    call_indirect (type 2)
                                                    local.get 2
                                                    i32.const 1
                                                    i32.add
                                                    local.tee 2
                                                    local.get 0
                                                    i32.load offset=148
                                                    i32.lt_s
                                                    br_if 0 (;@24;)
                                                  end
                                                end
                                                local.get 0
                                                i32.load offset=32
                                                local.tee 1
                                                i32.const 110931
                                                i32.const 4
                                                local.get 1
                                                i32.load
                                                i32.load offset=12
                                                call_indirect (type 4)
                                                local.get 0
                                                i32.const 0
                                                i32.store8 offset=152
                                                br 12 (;@10;)
                                              end
                                              local.get 0
                                              i32.load offset=28
                                              i32.load offset=4
                                              i32.const 1
                                              i32.gt_s
                                              br_if 9 (;@12;)
                                              local.get 1
                                              i32.load offset=32
                                              i32.const 0
                                              i32.le_s
                                              br_if 8 (;@13;)
                                              local.get 1
                                              i32.load offset=28
                                              i32.load
                                              local.set 3
                                              global.get 0
                                              i32.const 16
                                              i32.sub
                                              local.tee 2
                                              global.set 0
                                              block  ;; label = @22
                                                block  ;; label = @23
                                                  local.get 3
                                                  i32.load offset=12
                                                  local.tee 1
                                                  local.get 0
                                                  i32.load offset=8
                                                  i32.load offset=132
                                                  local.get 1
                                                  i32.load
                                                  i32.load offset=28
                                                  call_indirect (type 3)
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 1
                                                    local.get 0
                                                    i32.load offset=8
                                                    i32.load offset=168
                                                    local.get 1
                                                    i32.load
                                                    i32.load offset=28
                                                    call_indirect (type 3)
                                                    i32.eqz
                                                    br_if 1 (;@23;)
                                                  end
                                                  block  ;; label = @24
                                                    local.get 0
                                                    i32.load8_u offset=152
                                                    i32.const 1
                                                    i32.ne
                                                    br_if 0 (;@24;)
                                                    local.get 0
                                                    i32.load8_u offset=166
                                                    i32.const 1
                                                    i32.and
                                                    i32.eqz
                                                    br_if 0 (;@24;)
                                                    local.get 0
                                                    i32.load offset=148
                                                    i32.const 0
                                                    i32.le_s
                                                    br_if 0 (;@24;)
                                                    i32.const 0
                                                    local.set 1
                                                    loop  ;; label = @25
                                                      local.get 0
                                                      i32.load offset=32
                                                      local.tee 5
                                                      i32.const 115965
                                                      local.get 5
                                                      i32.load
                                                      i32.load offset=8
                                                      call_indirect (type 2)
                                                      local.get 1
                                                      i32.const 1
                                                      i32.add
                                                      local.tee 1
                                                      local.get 0
                                                      i32.load offset=148
                                                      i32.lt_s
                                                      br_if 0 (;@25;)
                                                    end
                                                  end
                                                  local.get 0
                                                  i32.load offset=32
                                                  local.tee 1
                                                  i32.const 111511
                                                  i32.const 10
                                                  local.get 1
                                                  i32.load
                                                  i32.load offset=12
                                                  call_indirect (type 4)
                                                  local.get 0
                                                  i32.const 0
                                                  i32.store8 offset=152
                                                  local.get 0
                                                  i32.load8_u offset=170
                                                  br_if 1 (;@22;)
                                                  local.get 0
                                                  i32.const 1
                                                  i32.store8 offset=170
                                                  local.get 0
                                                  i32.const 104
                                                  i32.add
                                                  i32.const 876496
                                                  i32.const 109
                                                  local.get 0
                                                  i32.load offset=104
                                                  i32.load offset=8
                                                  call_indirect (type 5)
                                                  drop
                                                  br 1 (;@22;)
                                                end
                                                block  ;; label = @23
                                                  local.get 1
                                                  local.get 0
                                                  i32.load offset=8
                                                  i32.load offset=148
                                                  local.get 1
                                                  i32.load
                                                  i32.load offset=28
                                                  call_indirect (type 3)
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 1
                                                    local.get 0
                                                    i32.load offset=8
                                                    i32.load offset=184
                                                    local.get 1
                                                    i32.load
                                                    i32.load offset=28
                                                    call_indirect (type 3)
                                                    i32.eqz
                                                    br_if 1 (;@23;)
                                                  end
                                                  block  ;; label = @24
                                                    local.get 0
                                                    i32.load8_u offset=152
                                                    i32.const 1
                                                    i32.ne
                                                    br_if 0 (;@24;)
                                                    local.get 0
                                                    i32.load8_u offset=166
                                                    i32.const 1
                                                    i32.and
                                                    i32.eqz
                                                    br_if 0 (;@24;)
                                                    local.get 0
                                                    i32.load offset=148
                                                    i32.const 0
                                                    i32.le_s
                                                    br_if 0 (;@24;)
                                                    i32.const 0
                                                    local.set 1
                                                    loop  ;; label = @25
                                                      local.get 0
                                                      i32.load offset=32
                                                      local.tee 5
                                                      i32.const 115965
                                                      local.get 5
                                                      i32.load
                                                      i32.load offset=8
                                                      call_indirect (type 2)
                                                      local.get 1
                                                      i32.const 1
                                                      i32.add
                                                      local.tee 1
                                                      local.get 0
                                                      i32.load offset=148
                                                      i32.lt_s
                                                      br_if 0 (;@25;)
                                                    end
                                                  end
                                                  local.get 0
                                                  i32.load offset=32
                                                  local.tee 1
                                                  i32.const 111485
                                                  i32.const 10
                                                  local.get 1
                                                  i32.load
                                                  i32.load offset=12
                                                  call_indirect (type 4)
                                                  local.get 0
                                                  i32.const 0
                                                  i32.store8 offset=152
                                                  local.get 0
                                                  i32.load8_u offset=171
                                                  br_if 1 (;@22;)
                                                  local.get 0
                                                  i32.const 1
                                                  i32.store8 offset=171
                                                  local.get 0
                                                  i32.const 104
                                                  i32.add
                                                  i32.const 876608
                                                  i32.const 423
                                                  local.get 0
                                                  i32.load offset=104
                                                  i32.load offset=8
                                                  call_indirect (type 5)
                                                  drop
                                                  br 1 (;@22;)
                                                end
                                                block  ;; label = @23
                                                  local.get 1
                                                  local.get 0
                                                  i32.load offset=8
                                                  i32.load offset=164
                                                  local.get 1
                                                  i32.load
                                                  i32.load offset=28
                                                  call_indirect (type 3)
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 1
                                                    local.get 0
                                                    i32.load offset=8
                                                    i32.load offset=200
                                                    local.get 1
                                                    i32.load
                                                    i32.load offset=28
                                                    call_indirect (type 3)
                                                    i32.eqz
                                                    br_if 1 (;@23;)
                                                  end
                                                  block  ;; label = @24
                                                    local.get 0
                                                    i32.load8_u offset=152
                                                    i32.const 1
                                                    i32.ne
                                                    br_if 0 (;@24;)
                                                    local.get 0
                                                    i32.load8_u offset=166
                                                    i32.const 1
                                                    i32.and
                                                    i32.eqz
                                                    br_if 0 (;@24;)
                                                    local.get 0
                                                    i32.load offset=148
                                                    i32.const 0
                                                    i32.le_s
                                                    br_if 0 (;@24;)
                                                    i32.const 0
                                                    local.set 1
                                                    loop  ;; label = @25
                                                      local.get 0
                                                      i32.load offset=32
                                                      local.tee 5
                                                      i32.const 115965
                                                      local.get 5
                                                      i32.load
                                                      i32.load offset=8
                                                      call_indirect (type 2)
                                                      local.get 1
                                                      i32.const 1
                                                      i32.add
                                                      local.tee 1
                                                      local.get 0
                                                      i32.load offset=148
                                                      i32.lt_s
                                                      br_if 0 (;@25;)
                                                    end
                                                  end
                                                  local.get 0
                                                  i32.load offset=32
                                                  local.tee 1
                                                  i32.const 111459
                                                  i32.const 10
                                                  local.get 1
                                                  i32.load
                                                  i32.load offset=12
                                                  call_indirect (type 4)
                                                  local.get 0
                                                  i32.const 0
                                                  i32.store8 offset=152
                                                  local.get 0
                                                  i32.load8_u offset=172
                                                  br_if 1 (;@22;)
                                                  local.get 0
                                                  i32.const 1
                                                  i32.store8 offset=172
                                                  local.get 0
                                                  i32.const 104
                                                  i32.add
                                                  i32.const 877040
                                                  i32.const 1070
                                                  local.get 0
                                                  i32.load offset=104
                                                  i32.load offset=8
                                                  call_indirect (type 5)
                                                  drop
                                                  br 1 (;@22;)
                                                end
                                                local.get 2
                                                i32.const 8
                                                i32.store offset=12
                                                local.get 2
                                                i32.const 111428
                                                i32.store offset=8
                                                local.get 2
                                                local.get 2
                                                i64.load offset=8 align=4
                                                i64.store
                                                local.get 0
                                                local.get 2
                                                call $fn_1407
                                              end
                                              local.get 0
                                              local.get 3
                                              i32.const 17
                                              call $fn_369
                                              block  ;; label = @22
                                                local.get 0
                                                i32.load8_u offset=152
                                                i32.const 1
                                                i32.ne
                                                br_if 0 (;@22;)
                                                local.get 0
                                                i32.load8_u offset=166
                                                i32.const 1
                                                i32.and
                                                i32.eqz
                                                br_if 0 (;@22;)
                                                local.get 0
                                                i32.load offset=148
                                                i32.const 0
                                                i32.le_s
                                                br_if 0 (;@22;)
                                                i32.const 0
                                                local.set 1
                                                loop  ;; label = @23
                                                  local.get 0
                                                  i32.load offset=32
                                                  local.tee 3
                                                  i32.const 115965
                                                  local.get 3
                                                  i32.load
                                                  i32.load offset=8
                                                  call_indirect (type 2)
                                                  local.get 1
                                                  i32.const 1
                                                  i32.add
                                                  local.tee 1
                                                  local.get 0
                                                  i32.load offset=148
                                                  i32.lt_s
                                                  br_if 0 (;@23;)
                                                end
                                              end
                                              local.get 0
                                              i32.load offset=32
                                              local.tee 1
                                              i32.const 111313
                                              i32.const 1
                                              local.get 1
                                              i32.load
                                              i32.load offset=12
                                              call_indirect (type 4)
                                              local.get 0
                                              i32.const 0
                                              i32.store8 offset=152
                                              local.get 2
                                              i32.const 16
                                              i32.add
                                              global.set 0
                                              br 11 (;@10;)
                                            end
                                            local.get 0
                                            i32.load offset=28
                                            i32.load offset=4
                                            i32.const 0
                                            i32.gt_s
                                            br_if 8 (;@12;)
                                            local.get 1
                                            i32.load offset=32
                                            i32.const 0
                                            i32.le_s
                                            br_if 7 (;@13;)
                                            local.get 1
                                            i32.load offset=28
                                            i32.load
                                            local.set 1
                                            block  ;; label = @21
                                              local.get 0
                                              i32.load8_u offset=152
                                              i32.const 1
                                              i32.ne
                                              br_if 0 (;@21;)
                                              local.get 0
                                              i32.load8_u offset=166
                                              i32.const 1
                                              i32.and
                                              i32.eqz
                                              br_if 0 (;@21;)
                                              local.get 0
                                              i32.load offset=148
                                              i32.const 0
                                              i32.le_s
                                              br_if 0 (;@21;)
                                              loop  ;; label = @22
                                                local.get 0
                                                i32.load offset=32
                                                local.tee 3
                                                i32.const 115965
                                                local.get 3
                                                i32.load
                                                i32.load offset=8
                                                call_indirect (type 2)
                                                local.get 2
                                                i32.const 1
                                                i32.add
                                                local.tee 2
                                                local.get 0
                                                i32.load offset=148
                                                i32.lt_s
                                                br_if 0 (;@22;)
                                              end
                                            end
                                            local.get 0
                                            i32.load offset=32
                                            local.tee 2
                                            i32.const 111315
                                            i32.const 12
                                            local.get 2
                                            i32.load
                                            i32.load offset=12
                                            call_indirect (type 4)
                                            local.get 0
                                            i32.const 0
                                            i32.store8 offset=152
                                            local.get 0
                                            local.get 1
                                            i32.const 17
                                            call $fn_369
                                            block  ;; label = @21
                                              local.get 0
                                              i32.load8_u offset=152
                                              i32.const 1
                                              i32.ne
                                              br_if 0 (;@21;)
                                              local.get 0
                                              i32.load8_u offset=166
                                              i32.const 1
                                              i32.and
                                              i32.eqz
                                              br_if 0 (;@21;)
                                              local.get 0
                                              i32.load offset=148
                                              i32.const 0
                                              i32.le_s
                                              br_if 0 (;@21;)
                                              i32.const 0
                                              local.set 2
                                              loop  ;; label = @22
                                                local.get 0
                                                i32.load offset=32
                                                local.tee 1
                                                i32.const 115965
                                                local.get 1
                                                i32.load
                                                i32.load offset=8
                                                call_indirect (type 2)
                                                local.get 2
                                                i32.const 1
                                                i32.add
                                                local.tee 2
                                                local.get 0
                                                i32.load offset=148
                                                i32.lt_s
                                                br_if 0 (;@22;)
                                              end
                                            end
                                            local.get 0
                                            i32.load offset=32
                                            local.tee 1
                                            i32.const 110933
                                            i32.const 2
                                            local.get 1
                                            i32.load
                                            i32.load offset=12
                                            call_indirect (type 4)
                                            local.get 0
                                            i32.const 0
                                            i32.store8 offset=152
                                            br 10 (;@10;)
                                          end
                                          local.get 0
                                          i32.load offset=28
                                          i32.load8_u offset=27
                                          br_if 7 (;@12;)
                                          local.get 1
                                          i32.load offset=32
                                          local.tee 3
                                          i32.const 0
                                          i32.le_s
                                          br_if 6 (;@13;)
                                          block  ;; label = @20
                                            local.get 1
                                            i32.load offset=28
                                            local.tee 5
                                            i32.load
                                            local.tee 2
                                            i32.load offset=8
                                            i32.const 39
                                            i32.ne
                                            br_if 0 (;@20;)
                                            local.get 2
                                            i32.load offset=16
                                            i32.load8_u offset=52
                                            br_if 0 (;@20;)
                                            local.get 3
                                            i32.const 1
                                            i32.eq
                                            br_if 7 (;@13;)
                                            local.get 0
                                            local.get 2
                                            local.get 5
                                            i32.load offset=4
                                            call $fn_6073
                                            br 10 (;@10;)
                                          end
                                          local.get 3
                                          i32.const 1
                                          i32.eq
                                          br_if 6 (;@13;)
                                          local.get 5
                                          i32.load offset=4
                                          local.tee 3
                                          i32.load offset=8
                                          i32.const 39
                                          i32.ne
                                          if  ;; label = @20
                                            i32.const 111313
                                            local.set 3
                                            br 8 (;@12;)
                                          end
                                          local.get 3
                                          i32.load offset=16
                                          i32.load8_u offset=52
                                          if  ;; label = @20
                                            i32.const 111313
                                            local.set 3
                                            br 8 (;@12;)
                                          end
                                          local.get 0
                                          local.get 3
                                          local.get 2
                                          call $fn_6073
                                          br 9 (;@10;)
                                        end
                                        block  ;; label = @19
                                          local.get 0
                                          i32.load8_u offset=152
                                          i32.const 1
                                          i32.ne
                                          br_if 0 (;@19;)
                                          local.get 0
                                          i32.load8_u offset=166
                                          i32.const 1
                                          i32.and
                                          i32.eqz
                                          br_if 0 (;@19;)
                                          local.get 0
                                          i32.load offset=148
                                          i32.const 0
                                          i32.le_s
                                          br_if 0 (;@19;)
                                          loop  ;; label = @20
                                            local.get 0
                                            i32.load offset=32
                                            local.tee 3
                                            i32.const 115965
                                            local.get 3
                                            i32.load
                                            i32.load offset=8
                                            call_indirect (type 2)
                                            local.get 2
                                            i32.const 1
                                            i32.add
                                            local.tee 2
                                            local.get 0
                                            i32.load offset=148
                                            i32.lt_s
                                            br_if 0 (;@20;)
                                          end
                                        end
                                        local.get 0
                                        i32.load offset=32
                                        local.tee 2
                                        i32.const 111395
                                        i32.const 6
                                        local.get 2
                                        i32.load
                                        i32.load offset=12
                                        call_indirect (type 4)
                                        local.get 0
                                        i32.const 0
                                        i32.store8 offset=152
                                        local.get 1
                                        i32.load offset=32
                                        i32.const 0
                                        i32.le_s
                                        br_if 5 (;@13;)
                                        local.get 0
                                        local.get 1
                                        i32.load offset=28
                                        i32.load
                                        i32.const 17
                                        call $fn_369
                                        block  ;; label = @19
                                          local.get 0
                                          i32.load8_u offset=152
                                          i32.const 1
                                          i32.ne
                                          br_if 0 (;@19;)
                                          local.get 0
                                          i32.load8_u offset=166
                                          i32.const 1
                                          i32.and
                                          i32.eqz
                                          br_if 0 (;@19;)
                                          local.get 0
                                          i32.load offset=148
                                          i32.const 0
                                          i32.le_s
                                          br_if 0 (;@19;)
                                          i32.const 0
                                          local.set 2
                                          loop  ;; label = @20
                                            local.get 0
                                            i32.load offset=32
                                            local.tee 1
                                            i32.const 115965
                                            local.get 1
                                            i32.load
                                            i32.load offset=8
                                            call_indirect (type 2)
                                            local.get 2
                                            i32.const 1
                                            i32.add
                                            local.tee 2
                                            local.get 0
                                            i32.load offset=148
                                            i32.lt_s
                                            br_if 0 (;@20;)
                                          end
                                        end
                                        local.get 0
                                        i32.load offset=32
                                        local.tee 1
                                        i32.const 110555
                                        i32.const 11
                                        local.get 1
                                        i32.load
                                        i32.load offset=12
                                        call_indirect (type 4)
                                        local.get 0
                                        i32.const 0
                                        i32.store8 offset=152
                                        br 8 (;@10;)
                                      end
                                      local.get 1
                                      i32.load offset=32
                                      local.tee 2
                                      i32.const 0
                                      i32.le_s
                                      br_if 4 (;@13;)
                                      local.get 2
                                      i32.const 1
                                      i32.eq
                                      br_if 4 (;@13;)
                                      local.get 1
                                      i32.load offset=28
                                      local.tee 6
                                      i32.load offset=4
                                      i32.load offset=12
                                      local.set 2
                                      i32.const 126303
                                      local.set 3
                                      block  ;; label = @18
                                        block (result i32)  ;; label = @19
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                block  ;; label = @23
                                                  block  ;; label = @24
                                                    block  ;; label = @25
                                                      block  ;; label = @26
                                                        local.get 6
                                                        i32.load
                                                        i32.load offset=12
                                                        local.tee 6
                                                        local.get 6
                                                        i32.load
                                                        i32.load offset=80
                                                        call_indirect (type 1)
                                                        br_table 0 (;@26;) 1 (;@25;) 2 (;@24;) 3 (;@23;) 4 (;@22;) 5 (;@21;) 6 (;@20;) 8 (;@18;)
                                                      end
                                                      i32.const 1
                                                      local.set 5
                                                      local.get 2
                                                      local.get 0
                                                      i32.load offset=8
                                                      i32.load
                                                      local.get 2
                                                      i32.load
                                                      i32.load offset=28
                                                      call_indirect (type 3)
                                                      i32.const 1
                                                      i32.xor
                                                      local.set 8
                                                      i32.const 79411
                                                      local.set 3
                                                      br 7 (;@18;)
                                                    end
                                                    local.get 6
                                                    local.get 0
                                                    i32.load offset=8
                                                    i32.load offset=340
                                                    local.get 6
                                                    i32.load
                                                    i32.load offset=28
                                                    call_indirect (type 3)
                                                    i32.const 1
                                                    i32.xor
                                                    local.set 5
                                                    local.get 2
                                                    local.get 0
                                                    i32.load offset=8
                                                    i32.load offset=4
                                                    local.get 2
                                                    i32.load
                                                    i32.load offset=28
                                                    call_indirect (type 3)
                                                    i32.const 1
                                                    i32.xor
                                                    local.set 8
                                                    i32.const 79396
                                                    local.set 3
                                                    br 6 (;@18;)
                                                  end
                                                  i32.const 1
                                                  local.set 5
                                                  local.get 2
                                                  local.get 0
                                                  i32.load offset=8
                                                  i32.load offset=8
                                                  local.get 2
                                                  i32.load
                                                  i32.load offset=28
                                                  call_indirect (type 3)
                                                  i32.const 1
                                                  i32.xor
                                                  local.set 8
                                                  i32.const 79272
                                                  local.set 3
                                                  br 5 (;@18;)
                                                end
                                                i32.const 63570
                                                local.set 3
                                                i32.const 1
                                                local.set 5
                                                br 4 (;@18;)
                                              end
                                              i32.const 31908
                                              br 2 (;@19;)
                                            end
                                            i32.const 41659
                                            br 1 (;@19;)
                                          end
                                          i32.const 69825
                                        end
                                        local.set 3
                                      end
                                      block  ;; label = @18
                                        local.get 0
                                        i32.load8_u offset=152
                                        i32.const 1
                                        i32.ne
                                        br_if 0 (;@18;)
                                        local.get 0
                                        i32.load8_u offset=166
                                        i32.const 1
                                        i32.and
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        local.get 0
                                        i32.load offset=148
                                        i32.const 0
                                        i32.le_s
                                        br_if 0 (;@18;)
                                        i32.const 0
                                        local.set 2
                                        loop  ;; label = @19
                                          local.get 0
                                          i32.load offset=32
                                          local.tee 6
                                          i32.const 115965
                                          local.get 6
                                          i32.load
                                          i32.load offset=8
                                          call_indirect (type 2)
                                          local.get 2
                                          i32.const 1
                                          i32.add
                                          local.tee 2
                                          local.get 0
                                          i32.load offset=148
                                          i32.lt_s
                                          br_if 0 (;@19;)
                                        end
                                      end
                                      local.get 0
                                      i32.load offset=32
                                      local.tee 2
                                      i32.const 59262
                                      i32.const 7
                                      local.get 2
                                      i32.load
                                      i32.load offset=12
                                      call_indirect (type 4)
                                      local.get 0
                                      i32.const 0
                                      i32.store8 offset=152
                                      block  ;; label = @18
                                        local.get 0
                                        i32.load offset=28
                                        i32.load offset=4
                                        i32.const 0
                                        i32.gt_s
                                        br_if 0 (;@18;)
                                        local.get 3
                                        call $fn_218
                                        local.tee 2
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        local.get 0
                                        i32.load offset=32
                                        local.tee 6
                                        local.get 3
                                        local.get 2
                                        local.get 6
                                        i32.load
                                        i32.load offset=12
                                        call_indirect (type 4)
                                        local.get 0
                                        i32.const 0
                                        i32.store8 offset=152
                                      end
                                      local.get 8
                                      i32.eqz
                                      if  ;; label = @18
                                        i32.const 111313
                                        local.set 3
                                        br 7 (;@11;)
                                      end
                                      local.get 0
                                      i32.load offset=32
                                      local.tee 2
                                      i32.const 53885
                                      i32.const 4
                                      local.get 2
                                      i32.load
                                      i32.load offset=12
                                      call_indirect (type 4)
                                      local.get 0
                                      i32.const 0
                                      i32.store8 offset=152
                                      i32.const 111313
                                      local.set 3
                                      br 6 (;@11;)
                                    end
                                    block  ;; label = @17
                                      local.get 0
                                      i32.load8_u offset=152
                                      i32.const 1
                                      i32.ne
                                      br_if 0 (;@17;)
                                      local.get 0
                                      i32.load8_u offset=166
                                      i32.const 1
                                      i32.and
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      local.get 0
                                      i32.load offset=148
                                      i32.const 0
                                      i32.le_s
                                      br_if 0 (;@17;)
                                      loop  ;; label = @18
                                        local.get 0
                                        i32.load offset=32
                                        local.tee 3
                                        i32.const 115965
                                        local.get 3
                                        i32.load
                                        i32.load offset=8
                                        call_indirect (type 2)
                                        local.get 2
                                        i32.const 1
                                        i32.add
                                        local.tee 2
                                        local.get 0
                                        i32.load offset=148
                                        i32.lt_s
                                        br_if 0 (;@18;)
                                      end
                                    end
                                    local.get 0
                                    i32.load offset=32
                                    local.tee 2
                                    i32.const 66666
                                    i32.const 11
                                    local.get 2
                                    i32.load
                                    i32.load offset=12
                                    call_indirect (type 4)
                                    local.get 0
                                    i32.const 0
                                    i32.store8 offset=152
                                    i32.const 111313
                                    local.set 3
                                    br 5 (;@11;)
                                  end
                                  block  ;; label = @16
                                    local.get 0
                                    i32.load8_u offset=152
                                    i32.const 1
                                    i32.ne
                                    br_if 0 (;@16;)
                                    local.get 0
                                    i32.load8_u offset=166
                                    i32.const 1
                                    i32.and
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    local.get 0
                                    i32.load offset=148
                                    i32.const 0
                                    i32.le_s
                                    br_if 0 (;@16;)
                                    loop  ;; label = @17
                                      local.get 0
                                      i32.load offset=32
                                      local.tee 3
                                      i32.const 115965
                                      local.get 3
                                      i32.load
                                      i32.load offset=8
                                      call_indirect (type 2)
                                      local.get 2
                                      i32.const 1
                                      i32.add
                                      local.tee 2
                                      local.get 0
                                      i32.load offset=148
                                      i32.lt_s
                                      br_if 0 (;@17;)
                                    end
                                  end
                                  local.get 0
                                  i32.load offset=32
                                  local.tee 2
                                  i32.const 64087
                                  i32.const 10
                                  local.get 2
                                  i32.load
                                  i32.load offset=12
                                  call_indirect (type 4)
                                  local.get 0
                                  i32.const 0
                                  i32.store8 offset=152
                                  i32.const 111313
                                  local.set 3
                                  br 4 (;@11;)
                                end
                                local.get 0
                                i32.load offset=28
                                i32.load offset=4
                                i32.const 0
                                i32.gt_s
                                br_if 2 (;@12;)
                                local.get 1
                                i32.load offset=32
                                i32.const 0
                                i32.le_s
                                br_if 1 (;@13;)
                                local.get 1
                                i32.load offset=28
                                i32.load
                                local.set 15
                                global.get 0
                                i32.const 160
                                i32.sub
                                local.tee 2
                                global.set 0
                                local.get 15
                                i32.load offset=12
                                local.tee 1
                                local.get 1
                                i32.load
                                i32.load offset=48
                                call_indirect (type 1)
                                local.set 8
                                local.get 1
                                local.get 1
                                i32.load
                                i32.load offset=52
                                call_indirect (type 1)
                                local.set 9
                                local.get 2
                                i32.const 108
                                i32.add
                                local.tee 3
                                local.get 8
                                call $fn_383
                                local.get 2
                                local.get 3
                                i32.const 59014
                                i32.const 9
                                call $fn_260
                                local.tee 3
                                i32.load offset=8
                                i32.store offset=144
                                local.get 2
                                local.get 3
                                i64.load align=4
                                i64.store offset=136
                                local.get 3
                                i64.const 0
                                i64.store align=4
                                local.get 3
                                i32.const 0
                                i32.store offset=8
                                local.get 2
                                i32.const 96
                                i32.add
                                local.tee 3
                                local.get 9
                                call $fn_383
                                local.get 2
                                local.get 2
                                i32.const 136
                                i32.add
                                local.get 2
                                i32.load offset=96
                                local.get 3
                                local.get 2
                                i32.load8_s offset=107
                                local.tee 3
                                i32.const 0
                                i32.lt_s
                                local.tee 5
                                select
                                local.get 2
                                i32.load offset=100
                                local.get 3
                                local.get 5
                                select
                                call $fn_212
                                local.tee 3
                                i32.load offset=8
                                i32.store offset=128
                                local.get 2
                                local.get 3
                                i64.load align=4
                                i64.store offset=120
                                local.get 3
                                i64.const 0
                                i64.store align=4
                                local.get 3
                                i32.const 0
                                i32.store offset=8
                                local.get 2
                                i32.load8_s offset=107
                                i32.const 0
                                i32.lt_s
                                if  ;; label = @15
                                  local.get 2
                                  i32.load offset=104
                                  drop
                                  local.get 2
                                  i32.load offset=96
                                  call $free
                                end
                                local.get 2
                                i32.load8_s offset=147
                                i32.const 0
                                i32.lt_s
                                if  ;; label = @15
                                  local.get 2
                                  i32.load offset=144
                                  drop
                                  local.get 2
                                  i32.load offset=136
                                  call $free
                                end
                                local.get 2
                                i32.load8_s offset=119
                                i32.const 0
                                i32.lt_s
                                if  ;; label = @15
                                  local.get 2
                                  i32.load offset=116
                                  drop
                                  local.get 2
                                  i32.load offset=108
                                  call $free
                                end
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      local.get 8
                                      i32.const 3
                                      i32.mul
                                      local.get 0
                                      i32.add
                                      local.get 9
                                      i32.add
                                      local.tee 3
                                      i32.load8_u offset=165
                                      br_if 0 (;@17;)
                                      local.get 3
                                      i32.const 1
                                      i32.store8 offset=165
                                      local.get 2
                                      i32.const 108
                                      i32.add
                                      local.get 0
                                      local.get 1
                                      call $fn_672
                                      local.get 2
                                      i32.const 96
                                      i32.add
                                      local.get 0
                                      local.get 1
                                      local.get 1
                                      i32.load
                                      i32.load offset=40
                                      call_indirect (type 1)
                                      local.get 0
                                      i32.const 8
                                      i32.add
                                      local.get 9
                                      local.get 8
                                      call $fn_605
                                      call $fn_672
                                      local.get 2
                                      i32.load offset=100
                                      local.get 2
                                      i32.load8_s offset=107
                                      local.tee 6
                                      local.get 6
                                      i32.const 0
                                      i32.lt_s
                                      select
                                      local.tee 3
                                      i32.const 1
                                      i32.add
                                      local.tee 5
                                      i32.const 2147483640
                                      i32.ge_u
                                      br_if 1 (;@16;)
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          local.get 5
                                          i32.const 11
                                          i32.ge_u
                                          if  ;; label = @20
                                            local.get 5
                                            i32.const 7
                                            i32.or
                                            local.tee 7
                                            i32.const 1
                                            i32.add
                                            call $allocate_or_abort_207
                                            local.set 1
                                            local.get 2
                                            local.get 5
                                            i32.store offset=4
                                            local.get 2
                                            local.get 1
                                            i32.store
                                            local.get 2
                                            local.get 7
                                            i32.const 2147483647
                                            i32.sub
                                            i32.store offset=8
                                            br 1 (;@19;)
                                          end
                                          local.get 2
                                          i32.const 0
                                          i32.store offset=8
                                          local.get 2
                                          i64.const 0
                                          i64.store
                                          local.get 2
                                          local.get 5
                                          i32.store8 offset=11
                                          local.get 2
                                          local.set 1
                                          local.get 3
                                          i32.eqz
                                          br_if 1 (;@18;)
                                        end
                                        local.get 3
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        local.get 1
                                        local.get 2
                                        i32.load offset=96
                                        local.get 2
                                        i32.const 96
                                        i32.add
                                        local.get 6
                                        i32.const 0
                                        i32.lt_s
                                        select
                                        local.get 3
                                        memory.copy
                                      end
                                      local.get 1
                                      local.get 3
                                      i32.add
                                      i32.const 32
                                      i32.store16 align=1
                                      local.get 2
                                      local.get 2
                                      local.get 2
                                      i32.load offset=120
                                      local.get 2
                                      i32.const 120
                                      i32.add
                                      local.get 2
                                      i32.load8_s offset=131
                                      local.tee 1
                                      i32.const 0
                                      i32.lt_s
                                      local.tee 3
                                      select
                                      local.get 2
                                      i32.load offset=124
                                      local.get 1
                                      local.get 3
                                      select
                                      call $fn_212
                                      local.tee 1
                                      i32.load offset=8
                                      i32.store offset=24
                                      local.get 2
                                      local.get 1
                                      i64.load align=4
                                      i64.store offset=16
                                      local.get 1
                                      i64.const 0
                                      i64.store align=4
                                      local.get 1
                                      i32.const 0
                                      i32.store offset=8
                                      local.get 2
                                      local.get 2
                                      i32.const 16
                                      i32.add
                                      i32.const 111612
                                      i32.const 1
                                      call $fn_212
                                      local.tee 1
                                      i32.load offset=8
                                      i32.store offset=40
                                      local.get 2
                                      local.get 1
                                      i64.load align=4
                                      i64.store offset=32
                                      local.get 1
                                      i64.const 0
                                      i64.store align=4
                                      local.get 1
                                      i32.const 0
                                      i32.store offset=8
                                      local.get 2
                                      local.get 2
                                      i32.const 32
                                      i32.add
                                      local.get 2
                                      i32.load offset=108
                                      local.get 2
                                      i32.const 108
                                      i32.add
                                      local.get 2
                                      i32.load8_s offset=119
                                      local.tee 1
                                      i32.const 0
                                      i32.lt_s
                                      local.tee 3
                                      select
                                      local.get 2
                                      i32.load offset=112
                                      local.get 1
                                      local.get 3
                                      select
                                      call $fn_212
                                      local.tee 1
                                      i32.load offset=8
                                      i32.store offset=56
                                      local.get 2
                                      local.get 1
                                      i64.load align=4
                                      i64.store offset=48
                                      local.get 1
                                      i64.const 0
                                      i64.store align=4
                                      local.get 1
                                      i32.const 0
                                      i32.store offset=8
                                      local.get 2
                                      local.get 2
                                      i32.const 48
                                      i32.add
                                      i32.const 114350
                                      i32.const 13
                                      call $fn_212
                                      local.tee 1
                                      i32.load offset=8
                                      i32.store offset=72
                                      local.get 2
                                      local.get 1
                                      i64.load align=4
                                      i64.store offset=64
                                      local.get 1
                                      i64.const 0
                                      i64.store align=4
                                      local.get 1
                                      i32.const 0
                                      i32.store offset=8
                                      local.get 2
                                      local.get 2
                                      i32.const -64
                                      i32.sub
                                      local.get 2
                                      i32.load offset=96
                                      local.get 2
                                      i32.const 96
                                      i32.add
                                      local.get 2
                                      i32.load8_s offset=107
                                      local.tee 1
                                      i32.const 0
                                      i32.lt_s
                                      local.tee 3
                                      select
                                      local.get 2
                                      i32.load offset=100
                                      local.get 1
                                      local.get 3
                                      select
                                      call $fn_212
                                      local.tee 1
                                      i32.load offset=8
                                      i32.store offset=88
                                      local.get 2
                                      local.get 1
                                      i64.load align=4
                                      i64.store offset=80
                                      local.get 1
                                      i64.const 0
                                      i64.store align=4
                                      local.get 1
                                      i32.const 0
                                      i32.store offset=8
                                      local.get 2
                                      local.get 2
                                      i32.const 80
                                      i32.add
                                      i32.const 111612
                                      i32.const 1
                                      call $fn_212
                                      local.tee 1
                                      i32.load offset=8
                                      i32.store offset=144
                                      local.get 2
                                      local.get 1
                                      i64.load align=4
                                      i64.store offset=136
                                      local.get 1
                                      i64.const 0
                                      i64.store align=4
                                      local.get 1
                                      i32.const 0
                                      i32.store offset=8
                                      local.get 0
                                      i32.const 104
                                      i32.add
                                      local.tee 5
                                      local.get 2
                                      i32.load offset=136
                                      local.get 2
                                      i32.const 136
                                      i32.add
                                      local.get 2
                                      i32.load8_s offset=147
                                      i32.const 0
                                      i32.lt_s
                                      select
                                      local.tee 1
                                      local.get 1
                                      call $fn_218
                                      local.get 0
                                      i32.load offset=104
                                      i32.load offset=8
                                      call_indirect (type 5)
                                      drop
                                      local.get 2
                                      i32.load8_s offset=147
                                      i32.const 0
                                      i32.lt_s
                                      if  ;; label = @18
                                        local.get 2
                                        i32.load offset=144
                                        drop
                                        local.get 2
                                        i32.load offset=136
                                        call $free
                                      end
                                      local.get 2
                                      i32.load8_s offset=91
                                      i32.const 0
                                      i32.lt_s
                                      if  ;; label = @18
                                        local.get 2
                                        i32.load offset=88
                                        drop
                                        local.get 2
                                        i32.load offset=80
                                        call $free
                                      end
                                      local.get 2
                                      i32.load8_s offset=75
                                      i32.const 0
                                      i32.lt_s
                                      if  ;; label = @18
                                        local.get 2
                                        i32.load offset=72
                                        drop
                                        local.get 2
                                        i32.load offset=64
                                        call $free
                                      end
                                      local.get 2
                                      i32.load8_s offset=59
                                      i32.const 0
                                      i32.lt_s
                                      if  ;; label = @18
                                        local.get 2
                                        i32.load offset=56
                                        drop
                                        local.get 2
                                        i32.load offset=48
                                        call $free
                                      end
                                      local.get 2
                                      i32.load8_s offset=43
                                      i32.const 0
                                      i32.lt_s
                                      if  ;; label = @18
                                        local.get 2
                                        i32.load offset=40
                                        drop
                                        local.get 2
                                        i32.load offset=32
                                        call $free
                                      end
                                      local.get 2
                                      i32.load8_s offset=27
                                      i32.const 0
                                      i32.lt_s
                                      if  ;; label = @18
                                        local.get 2
                                        i32.load offset=24
                                        drop
                                        local.get 2
                                        i32.load offset=16
                                        call $free
                                      end
                                      local.get 2
                                      i32.load8_s offset=11
                                      i32.const 0
                                      i32.lt_s
                                      if  ;; label = @18
                                        local.get 2
                                        i32.load offset=8
                                        drop
                                        local.get 2
                                        i32.load
                                        call $free
                                      end
                                      i32.const 1
                                      local.set 1
                                      block  ;; label = @18
                                        i32.const 1853644
                                        i32.atomic.load8_u
                                        i32.const 1
                                        i32.and
                                        br_if 0 (;@18;)
                                        i32.const 1853644
                                        call $fn_215
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        local.get 2
                                        i32.const 0
                                        i32.store offset=144
                                        local.get 2
                                        i64.const 0
                                        i64.store offset=136
                                        local.get 2
                                        i32.const 148
                                        i32.add
                                        i32.const 115773
                                        call $fn_862
                                        drop
                                        local.get 2
                                        i32.const 136
                                        i32.add
                                        local.tee 3
                                        call $fn_919
                                        local.get 3
                                        call $fn_918
                                        i32.const 1853644
                                        i32.const 257
                                        i32.store16 align=1
                                      end
                                      local.get 2
                                      i32.const 1
                                      i32.store8
                                      block  ;; label = @18
                                        local.get 9
                                        i32.const 0
                                        i32.le_s
                                        br_if 0 (;@18;)
                                        local.get 8
                                        i32.const 0
                                        i32.le_s
                                        br_if 0 (;@18;)
                                        loop  ;; label = @19
                                          i32.const 0
                                          local.set 14
                                          loop  ;; label = @20
                                            local.get 5
                                            i32.const 1853620
                                            i32.const 1853632
                                            local.get 1
                                            i32.const 1
                                            i32.and
                                            local.tee 1
                                            select
                                            i32.load
                                            i32.const 1853620
                                            i32.const 1853632
                                            local.get 1
                                            select
                                            i32.const 1853631
                                            i32.const 1853643
                                            local.get 1
                                            select
                                            i32.load8_s
                                            i32.const 0
                                            i32.lt_s
                                            select
                                            local.tee 1
                                            local.get 1
                                            call $fn_218
                                            local.get 5
                                            i32.load
                                            i32.load offset=8
                                            call_indirect (type 5)
                                            drop
                                            local.get 2
                                            i32.const 32
                                            i32.add
                                            local.tee 3
                                            local.get 14
                                            call $fn_383
                                            block  ;; label = @21
                                              local.get 2
                                              i32.load offset=40
                                              i32.const 2147483647
                                              i32.and
                                              i32.const 1
                                              i32.sub
                                              i32.const 10
                                              local.get 2
                                              i32.load8_s offset=43
                                              local.tee 1
                                              i32.const 0
                                              i32.lt_s
                                              local.tee 10
                                              select
                                              local.tee 6
                                              local.get 2
                                              i32.load offset=36
                                              local.get 1
                                              local.get 10
                                              select
                                              local.tee 1
                                              i32.sub
                                              i32.const 2
                                              i32.ge_u
                                              if  ;; label = @22
                                                local.get 2
                                                i32.load offset=32
                                                local.get 3
                                                local.get 10
                                                select
                                                local.tee 3
                                                local.get 1
                                                if (result i32)  ;; label = @23
                                                  local.get 1
                                                  if  ;; label = @24
                                                    local.get 3
                                                    i32.const 2
                                                    i32.add
                                                    local.get 3
                                                    local.get 1
                                                    memory.copy
                                                  end
                                                  i32.const 2
                                                  i32.const 0
                                                  local.get 1
                                                  local.get 3
                                                  i32.add
                                                  i32.const 70306
                                                  i32.gt_u
                                                  select
                                                  i32.const 0
                                                  local.get 3
                                                  i32.const 70306
                                                  i32.le_u
                                                  select
                                                  i32.const 70306
                                                  i32.add
                                                else
                                                  i32.const 70306
                                                end
                                                i32.load16_u align=1
                                                i32.store16 align=1
                                                local.get 1
                                                i32.const 2
                                                i32.add
                                                local.set 1
                                                block  ;; label = @23
                                                  local.get 2
                                                  i32.load8_s offset=43
                                                  i32.const 0
                                                  i32.ge_s
                                                  if  ;; label = @24
                                                    local.get 2
                                                    local.get 1
                                                    i32.const 127
                                                    i32.and
                                                    i32.store8 offset=43
                                                    br 1 (;@23;)
                                                  end
                                                  local.get 2
                                                  local.get 1
                                                  i32.store offset=36
                                                end
                                                local.get 1
                                                local.get 3
                                                i32.add
                                                i32.const 0
                                                i32.store8
                                                br 1 (;@21;)
                                              end
                                              local.get 1
                                              i32.const 2
                                              i32.add
                                              local.tee 7
                                              local.get 6
                                              i32.sub
                                              i32.const 2147483638
                                              local.get 6
                                              i32.sub
                                              i32.gt_u
                                              br_if 5 (;@16;)
                                              i32.const 2147483639
                                              local.set 3
                                              local.get 2
                                              i32.load offset=32
                                              local.get 2
                                              i32.const 32
                                              i32.add
                                              local.get 10
                                              select
                                              local.set 11
                                              local.get 6
                                              i32.const 1073741810
                                              i32.le_u
                                              if  ;; label = @22
                                                i32.const 11
                                                local.get 7
                                                local.get 6
                                                i32.const 1
                                                i32.shl
                                                local.tee 3
                                                local.get 3
                                                local.get 7
                                                i32.lt_u
                                                select
                                                local.tee 3
                                                i32.const 7
                                                i32.or
                                                i32.const 1
                                                i32.add
                                                local.get 3
                                                i32.const 11
                                                i32.lt_u
                                                select
                                                local.set 3
                                              end
                                              local.get 3
                                              call $allocate_or_abort_207
                                              local.tee 10
                                              i32.const 23405
                                              i32.store16 align=1
                                              block  ;; label = @22
                                                local.get 1
                                                i32.eqz
                                                local.tee 13
                                                br_if 0 (;@22;)
                                                local.get 13
                                                br_if 0 (;@22;)
                                                local.get 10
                                                i32.const 2
                                                i32.add
                                                local.get 11
                                                local.get 1
                                                memory.copy
                                              end
                                              local.get 6
                                              i32.const 10
                                              i32.ne
                                              if  ;; label = @22
                                                local.get 11
                                                call $free
                                              end
                                              local.get 2
                                              local.get 3
                                              i32.const -2147483648
                                              i32.or
                                              i32.store offset=40
                                              local.get 2
                                              local.get 7
                                              i32.store offset=36
                                              local.get 2
                                              local.get 10
                                              i32.store offset=32
                                              local.get 7
                                              local.get 10
                                              i32.add
                                              i32.const 0
                                              i32.store8
                                            end
                                            local.get 2
                                            local.get 2
                                            i32.load offset=40
                                            local.tee 1
                                            i32.store offset=56
                                            local.get 2
                                            i32.const 0
                                            i32.store offset=40
                                            local.get 2
                                            local.get 2
                                            i64.load offset=32
                                            i64.store offset=48
                                            local.get 2
                                            i64.const 0
                                            i64.store offset=32
                                            block  ;; label = @21
                                              local.get 1
                                              i32.const 2147483647
                                              i32.and
                                              i32.const 1
                                              i32.sub
                                              i32.const 10
                                              local.get 2
                                              i32.load8_s offset=59
                                              local.tee 1
                                              i32.const 0
                                              i32.lt_s
                                              local.tee 7
                                              select
                                              local.tee 3
                                              local.get 2
                                              i32.load offset=52
                                              local.get 1
                                              local.get 7
                                              select
                                              local.tee 1
                                              i32.sub
                                              i32.const 2
                                              i32.ge_u
                                              if  ;; label = @22
                                                local.get 2
                                                i32.load offset=48
                                                local.get 2
                                                i32.const 48
                                                i32.add
                                                local.get 7
                                                select
                                                local.tee 3
                                                local.get 1
                                                i32.add
                                                i32.const 23389
                                                i32.store16 align=1
                                                local.get 1
                                                i32.const 2
                                                i32.add
                                                local.set 1
                                                block  ;; label = @23
                                                  local.get 2
                                                  i32.load8_s offset=59
                                                  i32.const 0
                                                  i32.ge_s
                                                  if  ;; label = @24
                                                    local.get 2
                                                    local.get 1
                                                    i32.const 127
                                                    i32.and
                                                    i32.store8 offset=59
                                                    br 1 (;@23;)
                                                  end
                                                  local.get 2
                                                  local.get 1
                                                  i32.store offset=52
                                                end
                                                local.get 1
                                                local.get 3
                                                i32.add
                                                i32.const 0
                                                i32.store8
                                                br 1 (;@21;)
                                              end
                                              local.get 1
                                              i32.const 2
                                              i32.add
                                              local.tee 6
                                              local.get 3
                                              i32.sub
                                              i32.const 2147483638
                                              local.get 3
                                              i32.sub
                                              i32.gt_u
                                              br_if 5 (;@16;)
                                              i32.const 2147483639
                                              local.set 10
                                              local.get 2
                                              i32.load offset=48
                                              local.get 2
                                              i32.const 48
                                              i32.add
                                              local.get 7
                                              select
                                              local.set 11
                                              local.get 3
                                              i32.const 1073741810
                                              i32.le_u
                                              if  ;; label = @22
                                                i32.const 11
                                                local.get 6
                                                local.get 3
                                                i32.const 1
                                                i32.shl
                                                local.tee 7
                                                local.get 6
                                                local.get 7
                                                i32.gt_u
                                                select
                                                local.tee 7
                                                i32.const 7
                                                i32.or
                                                i32.const 1
                                                i32.add
                                                local.get 7
                                                i32.const 11
                                                i32.lt_u
                                                select
                                                local.set 10
                                              end
                                              local.get 10
                                              call $allocate_or_abort_207
                                              local.set 7
                                              block  ;; label = @22
                                                local.get 1
                                                i32.eqz
                                                local.tee 13
                                                br_if 0 (;@22;)
                                                local.get 13
                                                br_if 0 (;@22;)
                                                local.get 7
                                                local.get 11
                                                local.get 1
                                                memory.copy
                                              end
                                              local.get 1
                                              local.get 7
                                              i32.add
                                              i32.const 23389
                                              i32.store16 align=1
                                              local.get 3
                                              i32.const 10
                                              i32.ne
                                              if  ;; label = @22
                                                local.get 11
                                                call $free
                                              end
                                              local.get 2
                                              local.get 10
                                              i32.const -2147483648
                                              i32.or
                                              i32.store offset=56
                                              local.get 2
                                              local.get 6
                                              i32.store offset=52
                                              local.get 2
                                              local.get 7
                                              i32.store offset=48
                                              local.get 6
                                              local.get 7
                                              i32.add
                                              i32.const 0
                                              i32.store8
                                            end
                                            local.get 2
                                            local.get 2
                                            i32.load offset=56
                                            i32.store offset=72
                                            local.get 2
                                            i32.const 0
                                            i32.store offset=56
                                            local.get 2
                                            local.get 2
                                            i64.load offset=48
                                            i64.store offset=64
                                            local.get 2
                                            i64.const 0
                                            i64.store offset=48
                                            local.get 2
                                            i32.const 16
                                            i32.add
                                            local.tee 1
                                            local.get 16
                                            call $fn_383
                                            local.get 2
                                            i32.load offset=16
                                            local.get 1
                                            local.get 2
                                            i32.load8_s offset=27
                                            local.tee 1
                                            i32.const 0
                                            i32.lt_s
                                            local.tee 3
                                            select
                                            local.set 13
                                            block  ;; label = @21
                                              local.get 2
                                              i32.load offset=20
                                              local.get 1
                                              local.get 3
                                              select
                                              local.tee 3
                                              local.get 2
                                              i32.load offset=72
                                              i32.const 2147483647
                                              i32.and
                                              i32.const 1
                                              i32.sub
                                              i32.const 10
                                              local.get 2
                                              i32.load8_s offset=75
                                              local.tee 1
                                              i32.const 0
                                              i32.lt_s
                                              local.tee 11
                                              select
                                              local.tee 7
                                              local.get 2
                                              i32.load offset=68
                                              local.get 1
                                              local.get 11
                                              select
                                              local.tee 6
                                              i32.sub
                                              i32.le_u
                                              if  ;; label = @22
                                                local.get 3
                                                i32.eqz
                                                br_if 1 (;@21;)
                                                local.get 2
                                                i32.load offset=64
                                                local.get 2
                                                i32.const -64
                                                i32.sub
                                                local.get 11
                                                select
                                                local.set 7
                                                local.get 3
                                                if  ;; label = @23
                                                  local.get 6
                                                  local.get 7
                                                  i32.add
                                                  local.get 13
                                                  local.get 3
                                                  memory.copy
                                                end
                                                local.get 3
                                                local.get 6
                                                i32.add
                                                local.set 1
                                                block  ;; label = @23
                                                  local.get 2
                                                  i32.load8_s offset=75
                                                  i32.const 0
                                                  i32.ge_s
                                                  if  ;; label = @24
                                                    local.get 2
                                                    local.get 1
                                                    i32.const 127
                                                    i32.and
                                                    i32.store8 offset=75
                                                    br 1 (;@23;)
                                                  end
                                                  local.get 2
                                                  local.get 1
                                                  i32.store offset=68
                                                end
                                                local.get 1
                                                local.get 7
                                                i32.add
                                                i32.const 0
                                                i32.store8
                                                br 1 (;@21;)
                                              end
                                              local.get 3
                                              local.get 6
                                              i32.add
                                              local.tee 10
                                              local.get 7
                                              i32.sub
                                              i32.const 2147483638
                                              local.get 7
                                              i32.sub
                                              i32.gt_u
                                              br_if 5 (;@16;)
                                              i32.const 2147483639
                                              local.set 1
                                              local.get 2
                                              i32.load offset=64
                                              local.get 2
                                              i32.const -64
                                              i32.sub
                                              local.get 11
                                              select
                                              local.set 17
                                              local.get 7
                                              i32.const 1073741810
                                              i32.le_u
                                              if  ;; label = @22
                                                i32.const 11
                                                local.get 10
                                                local.get 7
                                                i32.const 1
                                                i32.shl
                                                local.tee 1
                                                local.get 1
                                                local.get 10
                                                i32.lt_u
                                                select
                                                local.tee 1
                                                i32.const 7
                                                i32.or
                                                i32.const 1
                                                i32.add
                                                local.get 1
                                                i32.const 11
                                                i32.lt_u
                                                select
                                                local.set 1
                                              end
                                              local.get 1
                                              call $allocate_or_abort_207
                                              local.set 11
                                              block  ;; label = @22
                                                local.get 6
                                                i32.eqz
                                                local.tee 18
                                                br_if 0 (;@22;)
                                                local.get 18
                                                br_if 0 (;@22;)
                                                local.get 11
                                                local.get 17
                                                local.get 6
                                                memory.copy
                                              end
                                              local.get 3
                                              if  ;; label = @22
                                                local.get 6
                                                local.get 11
                                                i32.add
                                                local.get 13
                                                local.get 3
                                                memory.copy
                                              end
                                              local.get 7
                                              i32.const 10
                                              i32.ne
                                              if  ;; label = @22
                                                local.get 17
                                                call $free
                                              end
                                              local.get 2
                                              local.get 1
                                              i32.const -2147483648
                                              i32.or
                                              i32.store offset=72
                                              local.get 2
                                              local.get 10
                                              i32.store offset=68
                                              local.get 2
                                              local.get 11
                                              i32.store offset=64
                                              local.get 10
                                              local.get 11
                                              i32.add
                                              i32.const 0
                                              i32.store8
                                            end
                                            local.get 2
                                            local.get 2
                                            i32.load offset=72
                                            local.tee 1
                                            i32.store offset=88
                                            local.get 2
                                            i32.const 0
                                            i32.store offset=72
                                            local.get 2
                                            local.get 2
                                            i64.load offset=64
                                            i64.store offset=80
                                            local.get 2
                                            i64.const 0
                                            i64.store offset=64
                                            block  ;; label = @21
                                              local.get 1
                                              i32.const 2147483647
                                              i32.and
                                              i32.const 1
                                              i32.sub
                                              i32.const 10
                                              local.get 2
                                              i32.load8_s offset=91
                                              local.tee 3
                                              i32.const 0
                                              i32.lt_s
                                              local.tee 7
                                              select
                                              local.tee 1
                                              local.get 2
                                              i32.load offset=84
                                              local.get 3
                                              local.get 7
                                              select
                                              local.tee 3
                                              i32.ne
                                              if  ;; label = @22
                                                local.get 2
                                                i32.load offset=80
                                                local.get 2
                                                i32.const 80
                                                i32.add
                                                local.get 7
                                                select
                                                local.tee 6
                                                local.get 3
                                                i32.add
                                                i32.const 93
                                                i32.store8
                                                local.get 3
                                                i32.const 1
                                                i32.add
                                                local.set 1
                                                block  ;; label = @23
                                                  local.get 2
                                                  i32.load8_s offset=91
                                                  i32.const 0
                                                  i32.ge_s
                                                  if  ;; label = @24
                                                    local.get 2
                                                    local.get 1
                                                    i32.const 127
                                                    i32.and
                                                    i32.store8 offset=91
                                                    br 1 (;@23;)
                                                  end
                                                  local.get 2
                                                  local.get 1
                                                  i32.store offset=84
                                                end
                                                local.get 1
                                                local.get 6
                                                i32.add
                                                i32.const 0
                                                i32.store8
                                                br 1 (;@21;)
                                              end
                                              local.get 1
                                              i32.const 2147483638
                                              i32.eq
                                              br_if 5 (;@16;)
                                              local.get 1
                                              i32.const 1
                                              i32.add
                                              local.set 6
                                              i32.const 2147483639
                                              local.set 3
                                              local.get 2
                                              i32.load offset=80
                                              local.get 2
                                              i32.const 80
                                              i32.add
                                              local.get 7
                                              select
                                              local.set 10
                                              local.get 1
                                              i32.const 1073741810
                                              i32.le_u
                                              if  ;; label = @22
                                                i32.const 11
                                                local.get 6
                                                local.get 1
                                                i32.const 1
                                                i32.shl
                                                local.tee 3
                                                local.get 3
                                                local.get 6
                                                i32.lt_u
                                                select
                                                local.tee 3
                                                i32.const 7
                                                i32.or
                                                i32.const 1
                                                i32.add
                                                local.get 3
                                                i32.const 11
                                                i32.lt_u
                                                select
                                                local.set 3
                                              end
                                              local.get 3
                                              call $allocate_or_abort_207
                                              local.set 7
                                              block  ;; label = @22
                                                block  ;; label = @23
                                                  local.get 1
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 1
                                                    local.get 7
                                                    i32.add
                                                    i32.const 93
                                                    i32.store8
                                                    br 1 (;@23;)
                                                  end
                                                  local.get 1
                                                  if  ;; label = @24
                                                    local.get 7
                                                    local.get 10
                                                    local.get 1
                                                    memory.copy
                                                  end
                                                  local.get 1
                                                  local.get 7
                                                  i32.add
                                                  i32.const 93
                                                  i32.store8
                                                  local.get 6
                                                  i32.const 11
                                                  i32.eq
                                                  br_if 1 (;@22;)
                                                end
                                                local.get 10
                                                call $free
                                              end
                                              local.get 2
                                              local.get 3
                                              i32.const -2147483648
                                              i32.or
                                              i32.store offset=88
                                              local.get 2
                                              local.get 6
                                              i32.store offset=84
                                              local.get 2
                                              local.get 7
                                              i32.store offset=80
                                              local.get 6
                                              local.get 7
                                              i32.add
                                              i32.const 0
                                              i32.store8
                                            end
                                            local.get 2
                                            local.get 2
                                            i32.load offset=88
                                            i32.store offset=144
                                            local.get 2
                                            i32.const 0
                                            i32.store offset=88
                                            local.get 2
                                            local.get 2
                                            i64.load offset=80
                                            local.tee 19
                                            i64.store offset=136
                                            local.get 2
                                            i64.const 0
                                            i64.store offset=80
                                            local.get 5
                                            local.get 19
                                            i32.wrap_i64
                                            local.get 2
                                            i32.const 136
                                            i32.add
                                            local.get 2
                                            i32.load8_s offset=147
                                            i32.const 0
                                            i32.lt_s
                                            select
                                            local.tee 1
                                            local.get 1
                                            call $fn_218
                                            local.get 5
                                            i32.load
                                            i32.load offset=8
                                            call_indirect (type 5)
                                            drop
                                            local.get 2
                                            i32.load8_s offset=147
                                            i32.const 0
                                            i32.lt_s
                                            if  ;; label = @21
                                              local.get 2
                                              i32.load offset=144
                                              drop
                                              local.get 2
                                              i32.load offset=136
                                              call $free
                                            end
                                            local.get 2
                                            i32.load8_s offset=91
                                            i32.const 0
                                            i32.lt_s
                                            if  ;; label = @21
                                              local.get 2
                                              i32.load offset=88
                                              drop
                                              local.get 2
                                              i32.load offset=80
                                              call $free
                                            end
                                            local.get 2
                                            i32.load8_s offset=27
                                            i32.const 0
                                            i32.lt_s
                                            if  ;; label = @21
                                              local.get 2
                                              i32.load offset=24
                                              drop
                                              local.get 2
                                              i32.load offset=16
                                              call $free
                                            end
                                            local.get 2
                                            i32.load8_s offset=75
                                            i32.const 0
                                            i32.lt_s
                                            if  ;; label = @21
                                              local.get 2
                                              i32.load offset=72
                                              drop
                                              local.get 2
                                              i32.load offset=64
                                              call $free
                                            end
                                            local.get 2
                                            i32.load8_s offset=59
                                            i32.const 0
                                            i32.lt_s
                                            if  ;; label = @21
                                              local.get 2
                                              i32.load offset=56
                                              drop
                                              local.get 2
                                              i32.load offset=48
                                              call $free
                                            end
                                            local.get 2
                                            i32.load8_s offset=43
                                            i32.const 0
                                            i32.lt_s
                                            if  ;; label = @21
                                              local.get 2
                                              i32.load offset=40
                                              drop
                                              local.get 2
                                              i32.load offset=32
                                              call $free
                                            end
                                            i32.const 0
                                            local.set 1
                                            local.get 14
                                            i32.const 1
                                            i32.add
                                            local.tee 14
                                            local.get 8
                                            i32.ne
                                            br_if 0 (;@20;)
                                          end
                                          local.get 16
                                          i32.const 1
                                          i32.add
                                          local.tee 16
                                          local.get 9
                                          i32.ne
                                          br_if 0 (;@19;)
                                        end
                                      end
                                      local.get 5
                                      i32.const 116013
                                      i32.const 5
                                      local.get 5
                                      i32.load
                                      i32.load offset=8
                                      call_indirect (type 5)
                                      drop
                                      local.get 2
                                      i32.load8_s offset=107
                                      i32.const 0
                                      i32.lt_s
                                      if  ;; label = @18
                                        local.get 2
                                        i32.load offset=104
                                        drop
                                        local.get 2
                                        i32.load offset=96
                                        call $free
                                      end
                                      local.get 2
                                      i32.load8_s offset=119
                                      i32.const 0
                                      i32.ge_s
                                      br_if 0 (;@17;)
                                      local.get 2
                                      i32.load offset=116
                                      drop
                                      local.get 2
                                      i32.load offset=108
                                      call $free
                                    end
                                    local.get 2
                                    i32.load offset=124
                                    local.get 2
                                    i32.load8_s offset=131
                                    local.tee 6
                                    local.get 6
                                    i32.const 0
                                    i32.lt_s
                                    select
                                    local.tee 3
                                    i32.const 1
                                    i32.add
                                    local.tee 5
                                    i32.const 2147483640
                                    i32.ge_u
                                    br_if 0 (;@16;)
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        local.get 5
                                        i32.const 11
                                        i32.ge_u
                                        if  ;; label = @19
                                          local.get 5
                                          i32.const 7
                                          i32.or
                                          local.tee 8
                                          i32.const 1
                                          i32.add
                                          call $allocate_or_abort_207
                                          local.set 1
                                          local.get 2
                                          local.get 5
                                          i32.store offset=140
                                          local.get 2
                                          local.get 1
                                          i32.store offset=136
                                          local.get 2
                                          local.get 8
                                          i32.const 2147483647
                                          i32.sub
                                          i32.store offset=144
                                          br 1 (;@18;)
                                        end
                                        local.get 2
                                        i32.const 0
                                        i32.store offset=144
                                        local.get 2
                                        i64.const 0
                                        i64.store offset=136
                                        local.get 2
                                        local.get 5
                                        i32.store8 offset=147
                                        local.get 2
                                        i32.const 136
                                        i32.add
                                        local.set 1
                                        local.get 3
                                        i32.eqz
                                        br_if 1 (;@17;)
                                      end
                                      local.get 3
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      local.get 1
                                      local.get 2
                                      i32.load offset=120
                                      local.get 2
                                      i32.const 120
                                      i32.add
                                      local.get 6
                                      i32.const 0
                                      i32.lt_s
                                      select
                                      local.get 3
                                      memory.copy
                                    end
                                    local.get 1
                                    local.get 3
                                    i32.add
                                    i32.const 40
                                    i32.store16 align=1
                                    local.get 2
                                    i32.load offset=140
                                    local.get 2
                                    i32.load8_s offset=147
                                    local.tee 1
                                    local.get 1
                                    i32.const 0
                                    i32.lt_s
                                    local.tee 3
                                    select
                                    local.tee 5
                                    if (result i32)  ;; label = @17
                                      local.get 2
                                      i32.load offset=136
                                      local.get 2
                                      i32.const 136
                                      i32.add
                                      local.get 3
                                      select
                                      local.set 3
                                      block  ;; label = @18
                                        local.get 0
                                        i32.load8_u offset=152
                                        i32.const 1
                                        i32.ne
                                        br_if 0 (;@18;)
                                        local.get 0
                                        i32.load8_u offset=166
                                        i32.const 1
                                        i32.and
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        local.get 0
                                        i32.load offset=148
                                        i32.const 0
                                        i32.le_s
                                        br_if 0 (;@18;)
                                        i32.const 0
                                        local.set 1
                                        loop  ;; label = @19
                                          local.get 0
                                          i32.load offset=32
                                          local.tee 6
                                          i32.const 115965
                                          local.get 6
                                          i32.load
                                          i32.load offset=8
                                          call_indirect (type 2)
                                          local.get 1
                                          i32.const 1
                                          i32.add
                                          local.tee 1
                                          local.get 0
                                          i32.load offset=148
                                          i32.lt_s
                                          br_if 0 (;@19;)
                                        end
                                      end
                                      local.get 0
                                      i32.load offset=32
                                      local.tee 1
                                      local.get 3
                                      local.get 5
                                      local.get 1
                                      i32.load
                                      i32.load offset=12
                                      call_indirect (type 4)
                                      local.get 0
                                      i32.const 0
                                      i32.store8 offset=152
                                      local.get 2
                                      i32.load8_u offset=147
                                    else
                                      local.get 1
                                    end
                                    i32.extend8_s
                                    i32.const 0
                                    i32.lt_s
                                    if  ;; label = @17
                                      local.get 2
                                      i32.load offset=144
                                      drop
                                      local.get 2
                                      i32.load offset=136
                                      call $free
                                    end
                                    local.get 0
                                    local.get 15
                                    i32.const 17
                                    call $fn_369
                                    block  ;; label = @17
                                      local.get 0
                                      i32.load8_u offset=152
                                      i32.const 1
                                      i32.ne
                                      br_if 0 (;@17;)
                                      local.get 0
                                      i32.load8_u offset=166
                                      i32.const 1
                                      i32.and
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      local.get 0
                                      i32.load offset=148
                                      i32.const 0
                                      i32.le_s
                                      br_if 0 (;@17;)
                                      i32.const 0
                                      local.set 1
                                      loop  ;; label = @18
                                        local.get 0
                                        i32.load offset=32
                                        local.tee 3
                                        i32.const 115965
                                        local.get 3
                                        i32.load
                                        i32.load offset=8
                                        call_indirect (type 2)
                                        local.get 1
                                        i32.const 1
                                        i32.add
                                        local.tee 1
                                        local.get 0
                                        i32.load offset=148
                                        i32.lt_s
                                        br_if 0 (;@18;)
                                      end
                                    end
                                    local.get 0
                                    i32.load offset=32
                                    local.tee 1
                                    i32.const 111313
                                    i32.const 1
                                    local.get 1
                                    i32.load
                                    i32.load offset=12
                                    call_indirect (type 4)
                                    local.get 0
                                    i32.const 0
                                    i32.store8 offset=152
                                    local.get 2
                                    i32.load8_s offset=131
                                    i32.const 0
                                    i32.lt_s
                                    if  ;; label = @17
                                      local.get 2
                                      i32.load offset=128
                                      drop
                                      local.get 2
                                      i32.load offset=120
                                      call $free
                                    end
                                    local.get 2
                                    i32.const 160
                                    i32.add
                                    global.set 0
                                    br 1 (;@15;)
                                  end
                                  call $fn_225
                                  unreachable
                                end
                                br 4 (;@10;)
                              end
                              local.get 2
                              i32.eqz
                              br_if 1 (;@12;)
                              i32.const 0
                              local.set 5
                              br 2 (;@11;)
                            end
                            unreachable
                          end
                          local.get 4
                          i32.const 136
                          i32.add
                          local.tee 2
                          local.get 9
                          call $fn_5412
                          i32.const 0
                          local.set 5
                          local.get 4
                          local.get 4
                          i32.load offset=140
                          local.get 4
                          i32.load8_s offset=147
                          local.tee 6
                          local.get 6
                          i32.const 0
                          i32.lt_s
                          local.tee 6
                          select
                          i32.store offset=84
                          local.get 4
                          local.get 4
                          i32.load offset=136
                          local.get 2
                          local.get 6
                          select
                          i32.store offset=80
                          local.get 4
                          local.get 4
                          i64.load offset=80 align=4
                          i64.store offset=16
                          local.get 0
                          local.get 4
                          i32.const 16
                          i32.add
                          call $fn_673
                          local.get 4
                          i32.load8_s offset=147
                          i32.const 0
                          i32.ge_s
                          br_if 0 (;@11;)
                          local.get 4
                          i32.load offset=144
                          drop
                          local.get 4
                          i32.load offset=136
                          call $free
                        end
                        block  ;; label = @11
                          local.get 0
                          i32.load8_u offset=152
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 0
                          i32.load8_u offset=166
                          i32.const 1
                          i32.and
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 0
                          i32.load offset=148
                          i32.const 0
                          i32.le_s
                          br_if 0 (;@11;)
                          i32.const 0
                          local.set 2
                          loop  ;; label = @12
                            local.get 0
                            i32.load offset=32
                            local.tee 6
                            i32.const 115965
                            local.get 6
                            i32.load
                            i32.load offset=8
                            call_indirect (type 2)
                            local.get 2
                            i32.const 1
                            i32.add
                            local.tee 2
                            local.get 0
                            i32.load offset=148
                            i32.lt_s
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 0
                        i32.load offset=32
                        local.tee 2
                        i32.const 111612
                        i32.const 1
                        local.get 2
                        i32.load
                        i32.load offset=12
                        call_indirect (type 4)
                        local.get 0
                        i32.const 0
                        i32.store8 offset=152
                        block  ;; label = @11
                          i32.const 1853644
                          i32.atomic.load8_u
                          i32.const 1
                          i32.and
                          br_if 0 (;@11;)
                          i32.const 1853644
                          call $fn_215
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 4
                          i32.const 0
                          i32.store offset=144
                          local.get 4
                          i64.const 0
                          i64.store offset=136
                          local.get 4
                          i32.const 148
                          i32.add
                          i32.const 115773
                          call $fn_862
                          drop
                          local.get 4
                          i32.const 136
                          i32.add
                          local.tee 2
                          call $fn_919
                          local.get 2
                          call $fn_918
                          i32.const 1853644
                          i32.const 257
                          i32.store16 align=1
                        end
                        local.get 4
                        i32.const 1
                        i32.store8 offset=79
                        block  ;; label = @11
                          local.get 1
                          i32.load offset=32
                          local.tee 2
                          i32.eqz
                          if  ;; label = @12
                            i32.const 1
                            local.set 2
                            br 1 (;@11;)
                          end
                          local.get 1
                          i32.load offset=28
                          local.tee 1
                          local.get 2
                          i32.const 2
                          i32.shl
                          i32.add
                          local.set 6
                          i32.const 1
                          local.set 2
                          loop  ;; label = @12
                            i32.const 1853624
                            i32.const 1853636
                            local.get 2
                            select
                            i32.load
                            i32.const 1853631
                            i32.const 1853643
                            local.get 2
                            select
                            i32.load8_s
                            local.tee 8
                            local.get 8
                            i32.const 0
                            i32.lt_s
                            local.tee 8
                            select
                            local.tee 9
                            if  ;; label = @13
                              i32.const 1853620
                              i32.const 1853632
                              local.get 2
                              select
                              local.tee 2
                              i32.load
                              local.get 2
                              local.get 8
                              select
                              local.set 8
                              block  ;; label = @14
                                local.get 0
                                i32.load8_u offset=152
                                i32.const 1
                                i32.ne
                                br_if 0 (;@14;)
                                local.get 0
                                i32.load8_u offset=166
                                i32.const 1
                                i32.and
                                i32.eqz
                                br_if 0 (;@14;)
                                i32.const 0
                                local.set 2
                                local.get 0
                                i32.load offset=148
                                i32.const 0
                                i32.le_s
                                br_if 0 (;@14;)
                                loop  ;; label = @15
                                  local.get 0
                                  i32.load offset=32
                                  local.tee 7
                                  i32.const 115965
                                  local.get 7
                                  i32.load
                                  i32.load offset=8
                                  call_indirect (type 2)
                                  local.get 2
                                  i32.const 1
                                  i32.add
                                  local.tee 2
                                  local.get 0
                                  i32.load offset=148
                                  i32.lt_s
                                  br_if 0 (;@15;)
                                end
                              end
                              local.get 0
                              i32.load offset=32
                              local.tee 2
                              local.get 8
                              local.get 9
                              local.get 2
                              i32.load
                              i32.load offset=12
                              call_indirect (type 4)
                              local.get 0
                              i32.const 0
                              i32.store8 offset=152
                            end
                            local.get 0
                            local.get 1
                            i32.load
                            i32.const 17
                            call $fn_369
                            i32.const 0
                            local.set 2
                            local.get 1
                            i32.const 4
                            i32.add
                            local.tee 1
                            local.get 6
                            i32.ne
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 4
                        local.get 2
                        i32.store8 offset=79
                        block  ;; label = @11
                          local.get 5
                          local.get 0
                          i32.load offset=4
                          i32.load offset=4
                          i32.load8_u offset=6
                          i32.and
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 4
                          i64.const -4621143577752240128
                          i64.store
                          local.get 4
                          i32.const 136
                          i32.add
                          local.tee 2
                          i32.const 57614
                          local.get 4
                          call $fn_421
                          local.get 4
                          i32.load offset=140
                          local.get 4
                          i32.load8_s offset=147
                          local.tee 1
                          local.get 1
                          i32.const 0
                          i32.lt_s
                          local.tee 5
                          select
                          local.tee 6
                          if (result i32)  ;; label = @12
                            local.get 4
                            i32.load offset=136
                            local.get 2
                            local.get 5
                            select
                            local.set 1
                            block  ;; label = @13
                              local.get 0
                              i32.load8_u offset=152
                              i32.const 1
                              i32.ne
                              br_if 0 (;@13;)
                              local.get 0
                              i32.load8_u offset=166
                              i32.const 1
                              i32.and
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 0
                              i32.load offset=148
                              i32.const 0
                              i32.le_s
                              br_if 0 (;@13;)
                              i32.const 0
                              local.set 2
                              loop  ;; label = @14
                                local.get 0
                                i32.load offset=32
                                local.tee 5
                                i32.const 115965
                                local.get 5
                                i32.load
                                i32.load offset=8
                                call_indirect (type 2)
                                local.get 2
                                i32.const 1
                                i32.add
                                local.tee 2
                                local.get 0
                                i32.load offset=148
                                i32.lt_s
                                br_if 0 (;@14;)
                              end
                            end
                            local.get 0
                            i32.load offset=32
                            local.tee 2
                            local.get 1
                            local.get 6
                            local.get 2
                            i32.load
                            i32.load offset=12
                            call_indirect (type 4)
                            local.get 0
                            i32.const 0
                            i32.store8 offset=152
                            local.get 4
                            i32.load8_u offset=147
                          else
                            local.get 1
                          end
                          i32.extend8_s
                          i32.const 0
                          i32.ge_s
                          br_if 0 (;@11;)
                          local.get 4
                          i32.load offset=144
                          drop
                          local.get 4
                          i32.load offset=136
                          call $free
                        end
                        local.get 3
                        call $fn_218
                        local.tee 1
                        i32.eqz
                        br_if 0 (;@10;)
                        block  ;; label = @11
                          local.get 0
                          i32.load8_u offset=152
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 0
                          i32.load8_u offset=166
                          i32.const 1
                          i32.and
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 0
                          i32.load offset=148
                          i32.const 0
                          i32.le_s
                          br_if 0 (;@11;)
                          i32.const 0
                          local.set 2
                          loop  ;; label = @12
                            local.get 0
                            i32.load offset=32
                            local.tee 5
                            i32.const 115965
                            local.get 5
                            i32.load
                            i32.load offset=8
                            call_indirect (type 2)
                            local.get 2
                            i32.const 1
                            i32.add
                            local.tee 2
                            local.get 0
                            i32.load offset=148
                            i32.lt_s
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 0
                        i32.load offset=32
                        local.tee 2
                        local.get 3
                        local.get 1
                        local.get 2
                        i32.load
                        i32.load offset=12
                        call_indirect (type 4)
                        local.get 0
                        i32.const 0
                        i32.store8 offset=152
                      end
                      local.get 4
                      i32.const 160
                      i32.add
                      global.set 0
                      br 8 (;@1;)
                    end
                    global.get 0
                    i32.const 32
                    i32.sub
                    local.tee 2
                    global.set 0
                    block  ;; label = @9
                      local.get 1
                      i32.load offset=12
                      local.tee 4
                      local.get 4
                      i32.load
                      i32.load offset=32
                      call_indirect (type 1)
                      i32.const 1
                      i32.sub
                      i32.const 255
                      i32.and
                      i32.const 1
                      i32.le_u
                      if  ;; label = @10
                        local.get 4
                        local.get 0
                        i32.load offset=8
                        i32.load offset=48
                        local.get 4
                        i32.load
                        i32.load offset=28
                        call_indirect (type 3)
                        if  ;; label = @11
                          local.get 2
                          i32.const 4
                          i32.add
                          local.tee 4
                          local.get 1
                          f64.load offset=16
                          i64.trunc_sat_f64_s
                          i64.const 4294967295
                          i64.and
                          call $fn_1142
                          local.get 2
                          local.get 4
                          i32.const 28304
                          i32.const 1
                          call $fn_212
                          local.tee 1
                          i32.load offset=8
                          i32.store offset=24
                          local.get 2
                          local.get 1
                          i64.load align=4
                          i64.store offset=16
                          local.get 1
                          i64.const 0
                          i64.store align=4
                          local.get 1
                          i32.const 0
                          i32.store offset=8
                          local.get 2
                          i32.load offset=20
                          local.get 2
                          i32.load8_s offset=27
                          local.tee 1
                          local.get 1
                          i32.const 0
                          i32.lt_s
                          local.tee 4
                          select
                          local.tee 3
                          if (result i32)  ;; label = @12
                            local.get 2
                            i32.load offset=16
                            local.get 2
                            i32.const 16
                            i32.add
                            local.get 4
                            select
                            local.set 4
                            block  ;; label = @13
                              local.get 0
                              i32.load8_u offset=152
                              i32.const 1
                              i32.ne
                              br_if 0 (;@13;)
                              local.get 0
                              i32.load8_u offset=166
                              i32.const 1
                              i32.and
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 0
                              i32.load offset=148
                              i32.const 0
                              i32.le_s
                              br_if 0 (;@13;)
                              i32.const 0
                              local.set 1
                              loop  ;; label = @14
                                local.get 0
                                i32.load offset=32
                                local.tee 5
                                i32.const 115965
                                local.get 5
                                i32.load
                                i32.load offset=8
                                call_indirect (type 2)
                                local.get 1
                                i32.const 1
                                i32.add
                                local.tee 1
                                local.get 0
                                i32.load offset=148
                                i32.lt_s
                                br_if 0 (;@14;)
                              end
                            end
                            local.get 0
                            i32.load offset=32
                            local.tee 1
                            local.get 4
                            local.get 3
                            local.get 1
                            i32.load
                            i32.load offset=12
                            call_indirect (type 4)
                            local.get 0
                            i32.const 0
                            i32.store8 offset=152
                            local.get 2
                            i32.load8_u offset=27
                          else
                            local.get 1
                          end
                          i32.extend8_s
                          i32.const 0
                          i32.lt_s
                          if  ;; label = @12
                            local.get 2
                            i32.load offset=24
                            drop
                            local.get 2
                            i32.load offset=16
                            call $free
                          end
                          local.get 2
                          i32.load8_s offset=15
                          i32.const 0
                          i32.ge_s
                          br_if 2 (;@9;)
                          local.get 2
                          i32.load offset=12
                          drop
                          local.get 2
                          i32.load offset=4
                          call $free
                          br 2 (;@9;)
                        end
                        local.get 4
                        local.get 0
                        i32.load offset=8
                        i32.load offset=80
                        local.get 4
                        i32.load
                        i32.load offset=28
                        call_indirect (type 3)
                        if  ;; label = @11
                          local.get 2
                          i32.const 4
                          i32.add
                          local.tee 4
                          local.get 1
                          f64.load offset=16
                          i64.trunc_sat_f64_s
                          i64.const 65535
                          i64.and
                          call $fn_1142
                          local.get 2
                          local.get 4
                          i32.const 28304
                          i32.const 1
                          call $fn_212
                          local.tee 1
                          i32.load offset=8
                          i32.store offset=24
                          local.get 2
                          local.get 1
                          i64.load align=4
                          i64.store offset=16
                          local.get 1
                          i64.const 0
                          i64.store align=4
                          local.get 1
                          i32.const 0
                          i32.store offset=8
                          local.get 2
                          i32.load offset=20
                          local.get 2
                          i32.load8_s offset=27
                          local.tee 1
                          local.get 1
                          i32.const 0
                          i32.lt_s
                          local.tee 4
                          select
                          local.tee 3
                          if (result i32)  ;; label = @12
                            local.get 2
                            i32.load offset=16
                            local.get 2
                            i32.const 16
                            i32.add
                            local.get 4
                            select
                            local.set 4
                            block  ;; label = @13
                              local.get 0
                              i32.load8_u offset=152
                              i32.const 1
                              i32.ne
                              br_if 0 (;@13;)
                              local.get 0
                              i32.load8_u offset=166
                              i32.const 1
                              i32.and
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 0
                              i32.load offset=148
                              i32.const 0
                              i32.le_s
                              br_if 0 (;@13;)
                              i32.const 0
                              local.set 1
                              loop  ;; label = @14
                                local.get 0
                                i32.load offset=32
                                local.tee 5
                                i32.const 115965
                                local.get 5
                                i32.load
                                i32.load offset=8
                                call_indirect (type 2)
                                local.get 1
                                i32.const 1
                                i32.add
                                local.tee 1
                                local.get 0
                                i32.load offset=148
                                i32.lt_s
                                br_if 0 (;@14;)
                              end
                            end
                            local.get 0
                            i32.load offset=32
                            local.tee 1
                            local.get 4
                            local.get 3
                            local.get 1
                            i32.load
                            i32.load offset=12
                            call_indirect (type 4)
                            local.get 0
                            i32.const 0
                            i32.store8 offset=152
                            local.get 2
                            i32.load8_u offset=27
                          else
                            local.get 1
                          end
                          i32.extend8_s
                          i32.const 0
                          i32.lt_s
                          if  ;; label = @12
                            local.get 2
                            i32.load offset=24
                            drop
                            local.get 2
                            i32.load offset=16
                            call $free
                          end
                          local.get 2
                          i32.load8_s offset=15
                          i32.const 0
                          i32.ge_s
                          br_if 2 (;@9;)
                          local.get 2
                          i32.load offset=12
                          drop
                          local.get 2
                          i32.load offset=4
                          call $free
                          br 2 (;@9;)
                        end
                        local.get 2
                        i32.const 16
                        i32.add
                        local.tee 4
                        local.get 1
                        f64.load offset=16
                        i64.trunc_sat_f64_s
                        call $fn_1142
                        local.get 2
                        i32.load offset=20
                        local.get 2
                        i32.load8_s offset=27
                        local.tee 1
                        local.get 1
                        i32.const 0
                        i32.lt_s
                        local.tee 3
                        select
                        local.tee 5
                        if (result i32)  ;; label = @11
                          local.get 2
                          i32.load offset=16
                          local.get 4
                          local.get 3
                          select
                          local.set 4
                          block  ;; label = @12
                            local.get 0
                            i32.load8_u offset=152
                            i32.const 1
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 0
                            i32.load8_u offset=166
                            i32.const 1
                            i32.and
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 0
                            i32.load offset=148
                            i32.const 0
                            i32.le_s
                            br_if 0 (;@12;)
                            i32.const 0
                            local.set 1
                            loop  ;; label = @13
                              local.get 0
                              i32.load offset=32
                              local.tee 3
                              i32.const 115965
                              local.get 3
                              i32.load
                              i32.load offset=8
                              call_indirect (type 2)
                              local.get 1
                              i32.const 1
                              i32.add
                              local.tee 1
                              local.get 0
                              i32.load offset=148
                              i32.lt_s
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 0
                          i32.load offset=32
                          local.tee 1
                          local.get 4
                          local.get 5
                          local.get 1
                          i32.load
                          i32.load offset=12
                          call_indirect (type 4)
                          local.get 0
                          i32.const 0
                          i32.store8 offset=152
                          local.get 2
                          i32.load8_u offset=27
                        else
                          local.get 1
                        end
                        i32.extend8_s
                        i32.const 0
                        i32.ge_s
                        br_if 1 (;@9;)
                        local.get 2
                        i32.load offset=24
                        drop
                        local.get 2
                        i32.load offset=16
                        call $free
                        br 1 (;@9;)
                      end
                      local.get 2
                      i32.const 16
                      i32.add
                      local.tee 4
                      local.get 1
                      i32.const 17
                      local.get 1
                      i32.load
                      i32.load offset=28
                      call_indirect (type 4)
                      local.get 2
                      i32.load offset=20
                      local.get 2
                      i32.load8_s offset=27
                      local.tee 1
                      local.get 1
                      i32.const 0
                      i32.lt_s
                      local.tee 3
                      select
                      local.tee 5
                      if (result i32)  ;; label = @10
                        local.get 2
                        i32.load offset=16
                        local.get 4
                        local.get 3
                        select
                        local.set 4
                        block  ;; label = @11
                          local.get 0
                          i32.load8_u offset=152
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 0
                          i32.load8_u offset=166
                          i32.const 1
                          i32.and
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 0
                          i32.load offset=148
                          i32.const 0
                          i32.le_s
                          br_if 0 (;@11;)
                          i32.const 0
                          local.set 1
                          loop  ;; label = @12
                            local.get 0
                            i32.load offset=32
                            local.tee 3
                            i32.const 115965
                            local.get 3
                            i32.load
                            i32.load offset=8
                            call_indirect (type 2)
                            local.get 1
                            i32.const 1
                            i32.add
                            local.tee 1
                            local.get 0
                            i32.load offset=148
                            i32.lt_s
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 0
                        i32.load offset=32
                        local.tee 1
                        local.get 4
                        local.get 5
                        local.get 1
                        i32.load
                        i32.load offset=12
                        call_indirect (type 4)
                        local.get 0
                        i32.const 0
                        i32.store8 offset=152
                        local.get 2
                        i32.load8_u offset=27
                      else
                        local.get 1
                      end
                      i32.extend8_s
                      i32.const 0
                      i32.ge_s
                      br_if 0 (;@9;)
                      local.get 2
                      i32.load offset=24
                      drop
                      local.get 2
                      i32.load offset=16
                      call $free
                    end
                    local.get 2
                    i32.const 32
                    i32.add
                    global.set 0
                    br 7 (;@1;)
                  end
                  global.get 0
                  i32.const 16
                  i32.sub
                  local.tee 4
                  global.set 0
                  block  ;; label = @8
                    local.get 2
                    i32.const 3
                    i32.le_u
                    if  ;; label = @9
                      block  ;; label = @10
                        local.get 0
                        i32.load8_u offset=152
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 0
                        i32.load8_u offset=166
                        i32.const 1
                        i32.and
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 0
                        i32.load offset=148
                        i32.const 0
                        i32.le_s
                        br_if 0 (;@10;)
                        i32.const 0
                        local.set 2
                        loop  ;; label = @11
                          local.get 0
                          i32.load offset=32
                          local.tee 3
                          i32.const 115965
                          local.get 3
                          i32.load
                          i32.load offset=8
                          call_indirect (type 2)
                          local.get 2
                          i32.const 1
                          i32.add
                          local.tee 2
                          local.get 0
                          i32.load offset=148
                          i32.lt_s
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 0
                      i32.load offset=32
                      local.tee 2
                      i32.const 111612
                      i32.const 1
                      local.get 2
                      i32.load
                      i32.load offset=12
                      call_indirect (type 4)
                      local.get 0
                      i32.const 0
                      i32.store8 offset=152
                      local.get 4
                      local.get 1
                      i32.load8_u offset=16
                      i32.store8 offset=7
                      local.get 4
                      i32.const 8
                      i32.add
                      local.get 4
                      i32.const 7
                      i32.add
                      call $fn_722
                      local.get 4
                      i32.load offset=12
                      local.tee 3
                      if  ;; label = @10
                        local.get 4
                        i32.load offset=8
                        local.set 5
                        block  ;; label = @11
                          local.get 0
                          i32.load8_u offset=152
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 0
                          i32.load8_u offset=166
                          i32.const 1
                          i32.and
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 0
                          i32.load offset=148
                          i32.const 0
                          i32.le_s
                          br_if 0 (;@11;)
                          i32.const 0
                          local.set 2
                          loop  ;; label = @12
                            local.get 0
                            i32.load offset=32
                            local.tee 6
                            i32.const 115965
                            local.get 6
                            i32.load
                            i32.load offset=8
                            call_indirect (type 2)
                            local.get 2
                            i32.const 1
                            i32.add
                            local.tee 2
                            local.get 0
                            i32.load offset=148
                            i32.lt_s
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 0
                        i32.load offset=32
                        local.tee 2
                        local.get 5
                        local.get 3
                        local.get 2
                        i32.load
                        i32.load offset=12
                        call_indirect (type 4)
                        local.get 0
                        i32.const 0
                        i32.store8 offset=152
                      end
                      local.get 0
                      local.get 1
                      i32.load offset=20
                      i32.const 3
                      call $fn_369
                      block  ;; label = @10
                        local.get 0
                        i32.load8_u offset=152
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 0
                        i32.load8_u offset=166
                        i32.const 1
                        i32.and
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 0
                        i32.load offset=148
                        i32.const 0
                        i32.le_s
                        br_if 0 (;@10;)
                        i32.const 0
                        local.set 2
                        loop  ;; label = @11
                          local.get 0
                          i32.load offset=32
                          local.tee 1
                          i32.const 115965
                          local.get 1
                          i32.load
                          i32.load offset=8
                          call_indirect (type 2)
                          local.get 2
                          i32.const 1
                          i32.add
                          local.tee 2
                          local.get 0
                          i32.load offset=148
                          i32.lt_s
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 0
                      i32.load offset=32
                      local.tee 1
                      i32.const 111313
                      i32.const 1
                      local.get 1
                      i32.load
                      i32.load offset=12
                      call_indirect (type 4)
                      local.get 0
                      i32.const 0
                      i32.store8 offset=152
                      br 1 (;@8;)
                    end
                    local.get 4
                    local.get 1
                    i32.load8_u offset=16
                    i32.store8 offset=7
                    local.get 4
                    i32.const 8
                    i32.add
                    local.get 4
                    i32.const 7
                    i32.add
                    call $fn_722
                    local.get 4
                    i32.load offset=12
                    local.tee 3
                    if  ;; label = @9
                      local.get 4
                      i32.load offset=8
                      local.set 5
                      block  ;; label = @10
                        local.get 0
                        i32.load8_u offset=152
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 0
                        i32.load8_u offset=166
                        i32.const 1
                        i32.and
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 0
                        i32.load offset=148
                        i32.const 0
                        i32.le_s
                        br_if 0 (;@10;)
                        i32.const 0
                        local.set 2
                        loop  ;; label = @11
                          local.get 0
                          i32.load offset=32
                          local.tee 6
                          i32.const 115965
                          local.get 6
                          i32.load
                          i32.load offset=8
                          call_indirect (type 2)
                          local.get 2
                          i32.const 1
                          i32.add
                          local.tee 2
                          local.get 0
                          i32.load offset=148
                          i32.lt_s
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 0
                      i32.load offset=32
                      local.tee 2
                      local.get 5
                      local.get 3
                      local.get 2
                      i32.load
                      i32.load offset=12
                      call_indirect (type 4)
                      local.get 0
                      i32.const 0
                      i32.store8 offset=152
                    end
                    local.get 0
                    local.get 1
                    i32.load offset=20
                    i32.const 3
                    call $fn_369
                  end
                  local.get 4
                  i32.const 16
                  i32.add
                  global.set 0
                  br 6 (;@1;)
                end
                global.get 0
                i32.const 16
                i32.sub
                local.tee 4
                global.set 0
                block  ;; label = @7
                  local.get 2
                  i32.const 2
                  i32.le_u
                  if  ;; label = @8
                    block  ;; label = @9
                      local.get 0
                      i32.load8_u offset=152
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load8_u offset=166
                      i32.const 1
                      i32.and
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=148
                      i32.const 0
                      i32.le_s
                      br_if 0 (;@9;)
                      i32.const 0
                      local.set 2
                      loop  ;; label = @10
                        local.get 0
                        i32.load offset=32
                        local.tee 3
                        i32.const 115965
                        local.get 3
                        i32.load
                        i32.load offset=8
                        call_indirect (type 2)
                        local.get 2
                        i32.const 1
                        i32.add
                        local.tee 2
                        local.get 0
                        i32.load offset=148
                        i32.lt_s
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 0
                    i32.load offset=32
                    local.tee 2
                    i32.const 111612
                    i32.const 1
                    local.get 2
                    i32.load
                    i32.load offset=12
                    call_indirect (type 4)
                    local.get 0
                    i32.const 0
                    i32.store8 offset=152
                    local.get 0
                    local.get 1
                    i32.load offset=16
                    i32.const 2
                    call $fn_369
                    local.get 4
                    local.get 1
                    i32.load8_u offset=20
                    i32.store8 offset=7
                    local.get 4
                    i32.const 8
                    i32.add
                    local.get 4
                    i32.const 7
                    i32.add
                    call $fn_722
                    local.get 0
                    i32.load8_u offset=152
                    local.set 1
                    block  ;; label = @9
                      local.get 4
                      i32.load offset=12
                      local.tee 3
                      if  ;; label = @10
                        local.get 4
                        i32.load offset=8
                        local.set 5
                        block  ;; label = @11
                          local.get 1
                          i32.const 1
                          i32.and
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 0
                          i32.load8_u offset=166
                          i32.const 1
                          i32.and
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 0
                          i32.load offset=148
                          i32.const 0
                          i32.le_s
                          br_if 0 (;@11;)
                          i32.const 0
                          local.set 2
                          loop  ;; label = @12
                            local.get 0
                            i32.load offset=32
                            local.tee 1
                            i32.const 115965
                            local.get 1
                            i32.load
                            i32.load offset=8
                            call_indirect (type 2)
                            local.get 2
                            i32.const 1
                            i32.add
                            local.tee 2
                            local.get 0
                            i32.load offset=148
                            i32.lt_s
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 0
                        i32.load offset=32
                        local.tee 1
                        local.get 5
                        local.get 3
                        local.get 1
                        i32.load
                        i32.load offset=12
                        call_indirect (type 4)
                        local.get 0
                        i32.const 0
                        i32.store8 offset=152
                        br 1 (;@9;)
                      end
                      local.get 1
                      i32.const 1
                      i32.and
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load8_u offset=166
                      i32.const 1
                      i32.and
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=148
                      i32.const 0
                      i32.le_s
                      br_if 0 (;@9;)
                      i32.const 0
                      local.set 2
                      loop  ;; label = @10
                        local.get 0
                        i32.load offset=32
                        local.tee 1
                        i32.const 115965
                        local.get 1
                        i32.load
                        i32.load offset=8
                        call_indirect (type 2)
                        local.get 2
                        i32.const 1
                        i32.add
                        local.tee 2
                        local.get 0
                        i32.load offset=148
                        i32.lt_s
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 0
                    i32.load offset=32
                    local.tee 1
                    i32.const 111313
                    i32.const 1
                    local.get 1
                    i32.load
                    i32.load offset=12
                    call_indirect (type 4)
                    local.get 0
                    i32.const 0
                    i32.store8 offset=152
                    br 1 (;@7;)
                  end
                  local.get 0
                  local.get 1
                  i32.load offset=16
                  i32.const 2
                  call $fn_369
                  local.get 4
                  local.get 1
                  i32.load8_u offset=20
                  i32.store8 offset=7
                  local.get 4
                  i32.const 8
                  i32.add
                  local.get 4
                  i32.const 7
                  i32.add
                  call $fn_722
                  local.get 4
                  i32.load offset=12
                  local.tee 1
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 4
                  i32.load offset=8
                  local.set 3
                  block  ;; label = @8
                    local.get 0
                    i32.load8_u offset=152
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 0
                    i32.load8_u offset=166
                    i32.const 1
                    i32.and
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    i32.load offset=148
                    i32.const 0
                    i32.le_s
                    br_if 0 (;@8;)
                    i32.const 0
                    local.set 2
                    loop  ;; label = @9
                      local.get 0
                      i32.load offset=32
                      local.tee 5
                      i32.const 115965
                      local.get 5
                      i32.load
                      i32.load offset=8
                      call_indirect (type 2)
                      local.get 2
                      i32.const 1
                      i32.add
                      local.tee 2
                      local.get 0
                      i32.load offset=148
                      i32.lt_s
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 0
                  i32.load offset=32
                  local.tee 2
                  local.get 3
                  local.get 1
                  local.get 2
                  i32.load
                  i32.load offset=12
                  call_indirect (type 4)
                  local.get 0
                  i32.const 0
                  i32.store8 offset=152
                end
                local.get 4
                i32.const 16
                i32.add
                global.set 0
                br 5 (;@1;)
              end
              local.get 0
              local.get 1
              i32.load offset=16
              local.get 0
              i32.load offset=28
              i32.add
              i32.load8_u
              local.set 4
              local.get 1
              i32.load offset=4
              local.set 3
              local.get 1
              i32.load offset=12
              local.set 1
              i32.const 24
              call $fn_245
              local.tee 0
              local.get 1
              i32.store offset=12
              local.get 0
              i32.const 41
              i32.store offset=8
              local.get 0
              local.get 3
              i32.store offset=4
              local.get 0
              local.get 4
              f64.convert_i32_u
              f64.store offset=16
              local.get 0
              i32.const 929048
              i32.store
              local.get 0
              local.get 2
              call $fn_369
              local.get 0
              local.get 0
              i32.load
              i32.load offset=4
              call_indirect (type 0)
              br 4 (;@1;)
            end
            local.get 0
            local.get 1
            i32.load offset=16
            i32.const 2
            call $fn_369
            block  ;; label = @5
              local.get 0
              i32.load8_u offset=152
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 0
              i32.load8_u offset=166
              i32.const 1
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=148
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              i32.const 0
              local.set 2
              loop  ;; label = @6
                local.get 0
                i32.load offset=32
                local.tee 4
                i32.const 115965
                local.get 4
                i32.load
                i32.load offset=8
                call_indirect (type 2)
                local.get 2
                i32.const 1
                i32.add
                local.tee 2
                local.get 0
                i32.load offset=148
                i32.lt_s
                br_if 0 (;@6;)
              end
            end
            local.get 0
            i32.load offset=32
            local.tee 2
            i32.const 108403
            i32.const 1
            local.get 2
            i32.load
            i32.load offset=12
            call_indirect (type 4)
            local.get 0
            i32.const 0
            i32.store8 offset=152
            local.get 12
            i32.const 4
            i32.add
            local.tee 2
            local.get 1
            i32.const 20
            i32.add
            call $fn_5410
            local.get 12
            i32.load offset=8
            local.get 12
            i32.load8_s offset=15
            local.tee 1
            local.get 1
            i32.const 0
            i32.lt_s
            local.tee 4
            select
            local.tee 3
            if (result i32)  ;; label = @5
              local.get 12
              i32.load offset=4
              local.get 2
              local.get 4
              select
              local.set 2
              block  ;; label = @6
                local.get 0
                i32.load8_u offset=152
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 0
                i32.load8_u offset=166
                i32.const 1
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=148
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                i32.const 0
                local.set 1
                loop  ;; label = @7
                  local.get 0
                  i32.load offset=32
                  local.tee 4
                  i32.const 115965
                  local.get 4
                  i32.load
                  i32.load offset=8
                  call_indirect (type 2)
                  local.get 1
                  i32.const 1
                  i32.add
                  local.tee 1
                  local.get 0
                  i32.load offset=148
                  i32.lt_s
                  br_if 0 (;@7;)
                end
              end
              local.get 0
              i32.load offset=32
              local.tee 1
              local.get 2
              local.get 3
              local.get 1
              i32.load
              i32.load offset=12
              call_indirect (type 4)
              local.get 0
              i32.const 0
              i32.store8 offset=152
              local.get 12
              i32.load8_u offset=15
            else
              local.get 1
            end
            i32.extend8_s
            i32.const 0
            i32.ge_s
            br_if 3 (;@1;)
            local.get 12
            i32.load offset=12
            drop
            local.get 12
            i32.load offset=4
            call $free
            br 3 (;@1;)
          end
          global.get 0
          i32.const 80
          i32.sub
          local.tee 2
          global.set 0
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
                              local.get 1
                              i32.load offset=16
                              local.tee 4
                              local.get 4
                              i32.load
                              i32.load offset=12
                              call_indirect (type 1)
                              i32.load offset=32
                              local.tee 4
                              i32.const 15
                              i32.sub
                              br_table 1 (;@12;) 8 (;@5;) 2 (;@11;) 8 (;@5;) 8 (;@5;) 6 (;@7;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 3 (;@10;) 4 (;@9;) 0 (;@13;)
                            end
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 4
                                i32.const 10001
                                i32.sub
                                br_table 0 (;@14;) 9 (;@5;) 9 (;@5;) 9 (;@5;) 9 (;@5;) 9 (;@5;) 9 (;@5;) 6 (;@8;) 9 (;@5;) 9 (;@5;) 9 (;@5;) 1 (;@13;) 9 (;@5;) 9 (;@5;) 9 (;@5;) 9 (;@5;) 9 (;@5;) 9 (;@5;) 9 (;@5;) 8 (;@6;) 9 (;@5;)
                              end
                              local.get 0
                              i32.load8_u offset=152
                              local.get 0
                              i32.load8_u offset=166
                              i32.and
                              local.set 1
                              local.get 0
                              i32.load offset=28
                              i32.load offset=4
                              i32.const 0
                              i32.gt_s
                              if  ;; label = @14
                                block  ;; label = @15
                                  local.get 1
                                  i32.const 1
                                  i32.and
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 0
                                  i32.load offset=148
                                  i32.const 0
                                  i32.le_s
                                  br_if 0 (;@15;)
                                  i32.const 0
                                  local.set 1
                                  loop  ;; label = @16
                                    local.get 0
                                    i32.load offset=32
                                    local.tee 4
                                    i32.const 115965
                                    local.get 4
                                    i32.load
                                    i32.load offset=8
                                    call_indirect (type 2)
                                    local.get 1
                                    i32.const 1
                                    i32.add
                                    local.tee 1
                                    local.get 0
                                    i32.load offset=148
                                    i32.lt_s
                                    br_if 0 (;@16;)
                                  end
                                end
                                local.get 0
                                i32.load offset=32
                                local.tee 1
                                i32.const 39387
                                i32.const 12
                                local.get 1
                                i32.load
                                i32.load offset=12
                                call_indirect (type 4)
                                local.get 0
                                i32.const 0
                                i32.store8 offset=152
                                br 10 (;@4;)
                              end
                              block  ;; label = @14
                                local.get 1
                                i32.const 1
                                i32.and
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 0
                                i32.load offset=148
                                i32.const 0
                                i32.le_s
                                br_if 0 (;@14;)
                                i32.const 0
                                local.set 1
                                loop  ;; label = @15
                                  local.get 0
                                  i32.load offset=32
                                  local.tee 4
                                  i32.const 115965
                                  local.get 4
                                  i32.load
                                  i32.load offset=8
                                  call_indirect (type 2)
                                  local.get 1
                                  i32.const 1
                                  i32.add
                                  local.tee 1
                                  local.get 0
                                  i32.load offset=148
                                  i32.lt_s
                                  br_if 0 (;@15;)
                                end
                              end
                              local.get 0
                              i32.load offset=32
                              local.tee 1
                              i32.const 39334
                              i32.const 12
                              local.get 1
                              i32.load
                              i32.load offset=12
                              call_indirect (type 4)
                              local.get 0
                              i32.const 0
                              i32.store8 offset=152
                              br 9 (;@4;)
                            end
                            local.get 0
                            i32.load offset=28
                            i32.load8_u offset=10
                            i32.const 1
                            i32.eq
                            if  ;; label = @13
                              block  ;; label = @14
                                local.get 0
                                i32.load8_u offset=152
                                i32.const 1
                                i32.ne
                                br_if 0 (;@14;)
                                local.get 0
                                i32.load8_u offset=166
                                i32.const 1
                                i32.and
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 0
                                i32.load offset=148
                                i32.const 0
                                i32.le_s
                                br_if 0 (;@14;)
                                i32.const 0
                                local.set 1
                                loop  ;; label = @15
                                  local.get 0
                                  i32.load offset=32
                                  local.tee 4
                                  i32.const 115965
                                  local.get 4
                                  i32.load
                                  i32.load offset=8
                                  call_indirect (type 2)
                                  local.get 1
                                  i32.const 1
                                  i32.add
                                  local.tee 1
                                  local.get 0
                                  i32.load offset=148
                                  i32.lt_s
                                  br_if 0 (;@15;)
                                end
                              end
                              local.get 0
                              i32.load offset=32
                              local.tee 1
                              i32.const 71264
                              i32.const 24
                              local.get 1
                              i32.load
                              i32.load offset=12
                              call_indirect (type 4)
                              local.get 0
                              i32.const 0
                              i32.store8 offset=152
                              br 9 (;@4;)
                            end
                            local.get 0
                            i32.load offset=16
                            local.get 1
                            i32.load offset=4
                            local.set 0
                            local.get 2
                            i32.const 37
                            i32.store offset=72
                            local.get 2
                            i32.const 65109
                            i32.store offset=68
                            local.get 2
                            local.get 0
                            i32.store offset=76
                            local.get 2
                            local.get 0
                            i32.store offset=28
                            local.get 2
                            local.get 2
                            i64.load offset=68 align=4
                            i64.store offset=16
                            local.get 2
                            i32.const 28
                            i32.add
                            local.get 2
                            i32.const 16
                            i32.add
                            call $fn_233
                            br 8 (;@4;)
                          end
                          block  ;; label = @12
                            local.get 0
                            i32.load offset=28
                            local.tee 4
                            i32.load8_u offset=34
                            i32.eqz
                            if  ;; label = @13
                              local.get 0
                              i32.load8_u offset=165
                              i32.eqz
                              if  ;; label = @14
                                local.get 0
                                i32.const 132
                                i32.add
                                local.tee 1
                                i32.const 114339
                                i32.const 126303
                                local.get 4
                                i32.load8_u offset=9
                                local.tee 4
                                select
                                local.tee 3
                                i32.const 6
                                i32.const 0
                                local.get 4
                                select
                                local.tee 4
                                call $fn_212
                                drop
                                local.get 1
                                i32.const 119099
                                i32.const 62
                                call $fn_212
                                drop
                                local.get 1
                                local.get 3
                                local.get 4
                                call $fn_212
                                drop
                                local.get 1
                                i32.const 120094
                                i32.const 107
                                call $fn_212
                                drop
                                local.get 1
                                i32.const 120202
                                i32.const 75
                                call $fn_212
                                drop
                                local.get 0
                                i32.const 1
                                i32.store8 offset=165
                              end
                              block  ;; label = @14
                                local.get 0
                                i32.load8_u offset=152
                                i32.const 1
                                i32.ne
                                br_if 0 (;@14;)
                                local.get 0
                                i32.load8_u offset=166
                                i32.const 1
                                i32.and
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 0
                                i32.load offset=148
                                i32.const 0
                                i32.le_s
                                br_if 0 (;@14;)
                                i32.const 0
                                local.set 1
                                loop  ;; label = @15
                                  local.get 0
                                  i32.load offset=32
                                  local.tee 4
                                  i32.const 115965
                                  local.get 4
                                  i32.load
                                  i32.load offset=8
                                  call_indirect (type 2)
                                  local.get 1
                                  i32.const 1
                                  i32.add
                                  local.tee 1
                                  local.get 0
                                  i32.load offset=148
                                  i32.lt_s
                                  br_if 0 (;@15;)
                                end
                              end
                              local.get 0
                              i32.load offset=32
                              local.tee 1
                              i32.const 64766
                              i32.const 21
                              local.get 1
                              i32.load
                              i32.load offset=12
                              call_indirect (type 4)
                              br 1 (;@12;)
                            end
                            local.get 0
                            i32.load8_u offset=164
                            i32.eqz
                            if  ;; label = @13
                              local.get 0
                              i32.const 132
                              i32.add
                              local.tee 1
                              i32.const 114339
                              i32.const 126303
                              local.get 4
                              i32.load8_u offset=9
                              local.tee 4
                              select
                              i32.const 6
                              i32.const 0
                              local.get 4
                              select
                              call $fn_212
                              drop
                              local.get 1
                              i32.const 115726
                              i32.const 45
                              call $fn_212
                              drop
                              block  ;; label = @14
                                local.get 0
                                i32.load offset=4
                                i32.load offset=4
                                i32.load8_u offset=7
                                i32.const 1
                                i32.eq
                                if  ;; label = @15
                                  local.get 1
                                  i32.const 115709
                                  i32.const 16
                                  call $fn_212
                                  drop
                                  br 1 (;@14;)
                                end
                                local.get 1
                                i32.const 115679
                                i32.const 46
                                call $fn_212
                                drop
                              end
                              local.get 1
                              i32.const 119887
                              i32.const 33
                              call $fn_212
                              drop
                              local.get 0
                              i32.const 1
                              i32.store8 offset=164
                            end
                            block  ;; label = @13
                              local.get 0
                              i32.load8_u offset=152
                              i32.const 1
                              i32.ne
                              br_if 0 (;@13;)
                              local.get 0
                              i32.load8_u offset=166
                              i32.const 1
                              i32.and
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 0
                              i32.load offset=148
                              i32.const 0
                              i32.le_s
                              br_if 0 (;@13;)
                              i32.const 0
                              local.set 1
                              loop  ;; label = @14
                                local.get 0
                                i32.load offset=32
                                local.tee 4
                                i32.const 115965
                                local.get 4
                                i32.load
                                i32.load offset=8
                                call_indirect (type 2)
                                local.get 1
                                i32.const 1
                                i32.add
                                local.tee 1
                                local.get 0
                                i32.load offset=148
                                i32.lt_s
                                br_if 0 (;@14;)
                              end
                            end
                            local.get 0
                            i32.load offset=32
                            local.tee 1
                            i32.const 63881
                            i32.const 12
                            local.get 1
                            i32.load
                            i32.load offset=12
                            call_indirect (type 4)
                          end
                          local.get 0
                          i32.const 0
                          i32.store8 offset=152
                          br 7 (;@4;)
                        end
                        local.get 0
                        i32.load8_u offset=163
                        i32.eqz
                        if  ;; label = @11
                          local.get 0
                          i32.const 132
                          i32.add
                          local.tee 1
                          i32.const 119455
                          i32.const 40
                          call $fn_212
                          drop
                          local.get 0
                          i32.load offset=4
                          i32.load offset=4
                          i32.load8_u offset=7
                          i32.eqz
                          if  ;; label = @12
                            local.get 1
                            i32.const 116019
                            i32.const 74
                            call $fn_212
                            drop
                          end
                          local.get 0
                          i32.const 1
                          i32.store8 offset=163
                        end
                        block  ;; label = @11
                          local.get 0
                          i32.load8_u offset=152
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 0
                          i32.load8_u offset=166
                          i32.const 1
                          i32.and
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 0
                          i32.load offset=148
                          i32.const 0
                          i32.le_s
                          br_if 0 (;@11;)
                          i32.const 0
                          local.set 1
                          loop  ;; label = @12
                            local.get 0
                            i32.load offset=32
                            local.tee 4
                            i32.const 115965
                            local.get 4
                            i32.load
                            i32.load offset=8
                            call_indirect (type 2)
                            local.get 1
                            i32.const 1
                            i32.add
                            local.tee 1
                            local.get 0
                            i32.load offset=148
                            i32.lt_s
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 0
                        i32.load offset=32
                        local.tee 1
                        i32.const 59133
                        i32.const 12
                        local.get 1
                        i32.load
                        i32.load offset=12
                        call_indirect (type 4)
                        local.get 0
                        i32.const 0
                        i32.store8 offset=152
                        br 6 (;@4;)
                      end
                      block  ;; label = @10
                        local.get 0
                        i32.load8_u offset=152
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 0
                        i32.load8_u offset=166
                        i32.const 1
                        i32.and
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 0
                        i32.load offset=148
                        i32.const 0
                        i32.le_s
                        br_if 0 (;@10;)
                        i32.const 0
                        local.set 1
                        loop  ;; label = @11
                          local.get 0
                          i32.load offset=32
                          local.tee 4
                          i32.const 115965
                          local.get 4
                          i32.load
                          i32.load offset=8
                          call_indirect (type 2)
                          local.get 1
                          i32.const 1
                          i32.add
                          local.tee 1
                          local.get 0
                          i32.load offset=148
                          i32.lt_s
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 0
                      i32.load offset=32
                      local.tee 1
                      i32.const 79008
                      i32.const 11
                      local.get 1
                      i32.load
                      i32.load offset=12
                      call_indirect (type 4)
                      local.get 0
                      i32.const 0
                      i32.store8 offset=152
                      br 5 (;@4;)
                    end
                    block  ;; label = @9
                      local.get 0
                      i32.load8_u offset=152
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load8_u offset=166
                      i32.const 1
                      i32.and
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=148
                      i32.const 0
                      i32.le_s
                      br_if 0 (;@9;)
                      i32.const 0
                      local.set 1
                      loop  ;; label = @10
                        local.get 0
                        i32.load offset=32
                        local.tee 4
                        i32.const 115965
                        local.get 4
                        i32.load
                        i32.load offset=8
                        call_indirect (type 2)
                        local.get 1
                        i32.const 1
                        i32.add
                        local.tee 1
                        local.get 0
                        i32.load offset=148
                        i32.lt_s
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 0
                    i32.load offset=32
                    local.tee 1
                    i32.const 79076
                    i32.const 13
                    local.get 1
                    i32.load
                    i32.load offset=12
                    call_indirect (type 4)
                    local.get 0
                    i32.const 0
                    i32.store8 offset=152
                    br 4 (;@4;)
                  end
                  local.get 0
                  i32.load offset=28
                  i32.load offset=64
                  local.tee 4
                  if  ;; label = @8
                    local.get 4
                    call $fn_218
                    local.tee 3
                    i32.eqz
                    br_if 4 (;@4;)
                    block  ;; label = @9
                      local.get 0
                      i32.load8_u offset=152
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load8_u offset=166
                      i32.const 1
                      i32.and
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=148
                      i32.const 0
                      i32.le_s
                      br_if 0 (;@9;)
                      i32.const 0
                      local.set 1
                      loop  ;; label = @10
                        local.get 0
                        i32.load offset=32
                        local.tee 5
                        i32.const 115965
                        local.get 5
                        i32.load
                        i32.load offset=8
                        call_indirect (type 2)
                        local.get 1
                        i32.const 1
                        i32.add
                        local.tee 1
                        local.get 0
                        i32.load offset=148
                        i32.lt_s
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 0
                    i32.load offset=32
                    local.tee 1
                    local.get 4
                    local.get 3
                    local.get 1
                    i32.load
                    i32.load offset=12
                    call_indirect (type 4)
                    local.get 0
                    i32.const 0
                    i32.store8 offset=152
                    br 4 (;@4;)
                  end
                  local.get 0
                  i32.load offset=16
                  local.get 1
                  i32.load offset=4
                  local.set 0
                  local.get 2
                  i32.const 32
                  i32.store offset=60
                  local.get 2
                  i32.const 65147
                  i32.store offset=56
                  local.get 2
                  local.get 0
                  i32.store offset=64
                  local.get 2
                  local.get 0
                  i32.store offset=44
                  local.get 2
                  local.get 2
                  i64.load offset=56 align=4
                  i64.store offset=32
                  local.get 2
                  i32.const 44
                  i32.add
                  local.get 2
                  i32.const 32
                  i32.add
                  call $fn_233
                  br 3 (;@4;)
                end
                block  ;; label = @7
                  local.get 0
                  i32.load8_u offset=152
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load8_u offset=166
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load offset=148
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  i32.const 0
                  local.set 1
                  loop  ;; label = @8
                    local.get 0
                    i32.load offset=32
                    local.tee 4
                    i32.const 115965
                    local.get 4
                    i32.load
                    i32.load offset=8
                    call_indirect (type 2)
                    local.get 1
                    i32.const 1
                    i32.add
                    local.tee 1
                    local.get 0
                    i32.load offset=148
                    i32.lt_s
                    br_if 0 (;@8;)
                  end
                end
                local.get 0
                i32.load offset=32
                local.tee 1
                i32.const 109995
                i32.const 24
                local.get 1
                i32.load
                i32.load offset=12
                call_indirect (type 4)
                local.get 0
                i32.const 0
                i32.store8 offset=152
                br 2 (;@4;)
              end
              block  ;; label = @6
                local.get 0
                i32.load8_u offset=152
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 0
                i32.load8_u offset=166
                i32.const 1
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=148
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                i32.const 0
                local.set 1
                loop  ;; label = @7
                  local.get 0
                  i32.load offset=32
                  local.tee 4
                  i32.const 115965
                  local.get 4
                  i32.load
                  i32.load offset=8
                  call_indirect (type 2)
                  local.get 1
                  i32.const 1
                  i32.add
                  local.tee 1
                  local.get 0
                  i32.load offset=148
                  i32.lt_s
                  br_if 0 (;@7;)
                end
              end
              local.get 0
              i32.load offset=32
              local.tee 1
              i32.const 70287
              i32.const 16
              local.get 1
              i32.load
              i32.load offset=12
              call_indirect (type 4)
              local.get 0
              i32.const 0
              i32.store8 offset=152
              br 1 (;@4;)
            end
            local.get 2
            i32.const 48
            i32.add
            local.get 1
            i32.load offset=16
            local.tee 1
            local.get 1
            i32.load
            i32.load offset=28
            call_indirect (type 2)
            local.get 2
            local.get 2
            i64.load offset=48 align=4
            i64.store offset=8
            local.get 0
            local.get 2
            i32.const 8
            i32.add
            call $fn_673
          end
          local.get 2
          i32.const 80
          i32.add
          global.set 0
          br 2 (;@1;)
        end
        local.get 2
        i32.const 15
        i32.le_u
        if  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load8_u offset=152
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            i32.load8_u offset=166
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=148
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 0
              i32.load offset=32
              local.tee 3
              i32.const 115965
              local.get 3
              i32.load
              i32.load offset=8
              call_indirect (type 2)
              local.get 4
              i32.const 1
              i32.add
              local.tee 4
              local.get 0
              i32.load offset=148
              i32.lt_s
              br_if 0 (;@5;)
            end
          end
          local.get 0
          i32.load offset=32
          local.tee 4
          i32.const 111612
          i32.const 1
          local.get 4
          i32.load
          i32.load offset=12
          call_indirect (type 4)
          local.get 0
          i32.const 0
          i32.store8 offset=152
        end
        local.get 0
        local.get 1
        i32.load offset=16
        i32.const 15
        call $fn_369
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
          local.set 4
          loop  ;; label = @4
            local.get 0
            i32.load offset=32
            local.tee 3
            i32.const 115965
            local.get 3
            i32.load
            i32.load offset=8
            call_indirect (type 2)
            local.get 4
            i32.const 1
            i32.add
            local.tee 4
            local.get 0
            i32.load offset=148
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.load offset=32
        local.tee 4
        i32.const 114960
        i32.const 3
        local.get 4
        i32.load
        i32.load offset=12
        call_indirect (type 4)
        local.get 0
        i32.const 0
        i32.store8 offset=152
        local.get 0
        local.get 1
        i32.load offset=20
        i32.const 15
        call $fn_369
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
          local.set 4
          loop  ;; label = @4
            local.get 0
            i32.load offset=32
            local.tee 3
            i32.const 115965
            local.get 3
            i32.load
            i32.load offset=8
            call_indirect (type 2)
            local.get 4
            i32.const 1
            i32.add
            local.tee 4
            local.get 0
            i32.load offset=148
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.load offset=32
        local.tee 4
        i32.const 115623
        i32.const 3
        local.get 4
        i32.load
        i32.load offset=12
        call_indirect (type 4)
        local.get 0
        i32.const 0
        i32.store8 offset=152
        local.get 0
        local.get 1
        i32.load offset=24
        i32.const 15
        call $fn_369
        local.get 2
        i32.const 15
        i32.le_u
        if  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load8_u offset=152
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            i32.load8_u offset=166
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=148
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            i32.const 0
            local.set 4
            loop  ;; label = @5
              local.get 0
              i32.load offset=32
              local.tee 1
              i32.const 115965
              local.get 1
              i32.load
              i32.load offset=8
              call_indirect (type 2)
              local.get 4
              i32.const 1
              i32.add
              local.tee 4
              local.get 0
              i32.load offset=148
              i32.lt_s
              br_if 0 (;@5;)
            end
          end
          local.get 0
          i32.load offset=32
          local.tee 1
          i32.const 111313
          i32.const 1
          local.get 1
          i32.load
          i32.load offset=12
          call_indirect (type 4)
          local.get 0
          i32.const 0
          i32.store8 offset=152
        end
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      i32.load offset=16
      i32.const 2
      call $fn_369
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
        local.set 2
        loop  ;; label = @3
          local.get 0
          i32.load offset=32
          local.tee 4
          i32.const 115965
          local.get 4
          i32.load
          i32.load offset=8
          call_indirect (type 2)
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          local.get 0
          i32.load offset=148
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load offset=32
      local.tee 2
      i32.const 70310
      i32.const 1
      local.get 2
      i32.load
      i32.load offset=12
      call_indirect (type 4)
      local.get 0
      i32.const 0
      i32.store8 offset=152
      local.get 0
      local.get 1
      i32.load offset=20
      i32.const 17
      call $fn_369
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
        local.set 1
        loop  ;; label = @3
          local.get 0
          i32.load offset=32
          local.tee 2
          i32.const 115965
          local.get 2
          i32.load
          i32.load offset=8
          call_indirect (type 2)
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 0
          i32.load offset=148
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load offset=32
      local.tee 1
      i32.const 70302
      i32.const 1
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 4)
      local.get 0
      i32.const 0
      i32.store8 offset=152
    end
    local.get 12
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 370
  ;; Public source: VP8PutBit | third_party/externals/libwebp/src/utils/bit_writer_utils.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  ;; Direct callers in the API: pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_370 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load
    local.tee 3
    local.get 2
    i32.mul
    i32.const 8
    i32.shr_s
    local.set 2
    local.get 1
    if  ;; label = @1
      local.get 0
      local.get 2
      i32.const 1
      i32.add
      local.tee 2
      local.get 0
      i32.load offset=4
      i32.add
      i32.store offset=4
      local.get 3
      local.get 2
      i32.sub
      local.set 2
    end
    local.get 0
    local.get 2
    i32.store
    block  ;; label = @1
      local.get 2
      i32.const 126
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      i32.const 830928
      i32.add
      i32.load8_u
      i32.store
      local.get 0
      local.get 0
      i32.load offset=4
      local.get 2
      i32.const 830800
      i32.add
      i32.load8_u
      local.tee 2
      i32.shl
      i32.store offset=4
      local.get 0
      local.get 2
      local.get 0
      i32.load offset=12
      i32.add
      local.tee 2
      i32.store offset=12
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      call $via_image_encode_to_bytes_1306
    end
    local.get 1)
  ;; Function 371
  ;; Public source: bool hb_hashmap_t<unsigned int, unsigned int, true>::set_with_hash<unsigned int const&, unsigned int&>(unsigned int const&, unsigned int, unsigned int&, bool) | third_party/externals/harfbuzz/src/hb-face.cc (shared by several files) | match: exact
  (func $fn_371 (type 10) (param i32 i32 i32 i32 i32) (result i32)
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
      local.tee 5
      i32.const 1
      i32.shr_u
      local.get 5
      i32.add
      i32.le_u
      if  ;; label = @2
        i32.const 0
        local.set 5
        local.get 0
        i32.const 0
        call $fn_526
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=32
      local.tee 7
      local.get 2
      i32.const 1073741823
      i32.and
      local.tee 10
      local.get 0
      i32.load offset=28
      i32.rem_u
      local.tee 2
      i32.const 12
      i32.mul
      i32.add
      local.tee 8
      i32.load offset=4
      local.tee 9
      i32.const 2
      i32.and
      if (result i32)  ;; label = @2
        local.get 0
        i32.load offset=24
        local.set 11
        local.get 1
        i32.load
        local.set 12
        i32.const -1
        local.set 5
        loop  ;; label = @3
          block  ;; label = @4
            local.get 12
            local.get 8
            i32.load
            i32.eq
            if  ;; label = @5
              local.get 4
              br_if 1 (;@4;)
              i32.const 0
              return
            end
            local.get 5
            local.get 5
            local.get 2
            local.get 5
            i32.const -1
            i32.ne
            select
            local.get 9
            i32.const 1
            i32.and
            select
            local.set 5
            local.get 7
            local.get 11
            local.get 6
            i32.const 1
            i32.add
            local.tee 6
            local.get 2
            i32.add
            i32.and
            local.tee 2
            i32.const 12
            i32.mul
            i32.add
            local.tee 8
            i32.load offset=4
            local.tee 9
            i32.const 2
            i32.and
            br_if 1 (;@3;)
          end
        end
        local.get 2
        local.get 5
        local.get 5
        i32.const -1
        i32.eq
        select
      else
        local.get 2
      end
      i32.const 12
      i32.mul
      local.get 7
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
      local.get 10
      i32.const 2
      i32.shl
      i32.const 3
      i32.or
      i32.store offset=4
      local.get 2
      local.get 1
      i32.store offset=8
      i32.const 1
      local.set 5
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
      local.get 6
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
      call $fn_526
      drop
    end
    local.get 5)
  ;; Function 372
  ;; Public source: icu::UnicodeString::doAppend(char16_t const*, int, int) | third_party/externals/icu/source/common/unistr.cpp | match: close
  (func $fn_372 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load16_u offset=4
      local.tee 4
      i32.const 17
      i32.and
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.const 1
      i32.shl
      i32.add
      local.set 1
      local.get 3
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 1
        call $fn_577
        local.tee 3
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load16_u offset=4
        local.set 4
      end
      local.get 0
      i32.load offset=8
      local.get 4
      i32.extend16_s
      local.tee 2
      i32.const 5
      i32.shr_s
      local.get 2
      i32.const 0
      i32.lt_s
      select
      local.set 2
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          i32.const 25
          i32.and
          br_if 0 (;@3;)
          local.get 3
          i32.const 29
          local.get 0
          i32.load offset=12
          local.get 4
          i32.const 2
          i32.and
          select
          local.get 2
          i32.sub
          i32.gt_s
          br_if 0 (;@3;)
          local.get 4
          i32.const 4
          i32.and
          if  ;; label = @4
            local.get 0
            i32.load offset=16
            i32.const 4
            i32.sub
            i32.atomic.load
            i32.const 1
            i32.ne
            br_if 1 (;@3;)
            local.get 0
            i32.load16_u offset=4
            local.set 4
          end
          local.get 5
          local.get 2
          local.get 3
          i32.add
          local.tee 6
          i32.store offset=76
          local.get 3
          i32.const 4
          i32.gt_s
          br_if 1 (;@2;)
          local.get 2
          i32.const 1
          i32.shl
          local.get 0
          i32.const 6
          i32.add
          local.get 0
          i32.load offset=16
          local.get 4
          i32.const 2
          i32.and
          select
          i32.add
          local.tee 2
          local.get 1
          i32.load16_u
          i32.store16
          block  ;; label = @4
            local.get 3
            i32.const 2
            i32.lt_s
            br_if 0 (;@4;)
            local.get 2
            local.get 1
            i32.load16_u offset=2
            i32.store16 offset=2
            local.get 3
            i32.const 2
            i32.eq
            br_if 0 (;@4;)
            local.get 2
            local.get 1
            i32.load16_u offset=4
            i32.store16 offset=4
            local.get 3
            i32.const 4
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            local.get 1
            i32.load16_u offset=6
            i32.store16 offset=6
          end
          local.get 0
          i32.load16_u offset=4
          local.set 1
          local.get 6
          i32.const 1023
          i32.le_s
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.const 31
            i32.and
            local.get 6
            i32.const 5
            i32.shl
            i32.or
            i32.store16 offset=4
            br 3 (;@1;)
          end
          local.get 0
          local.get 6
          i32.store offset=8
          local.get 0
          local.get 1
          i32.const 65504
          i32.or
          i32.store16 offset=4
          br 2 (;@1;)
        end
        local.get 5
        local.get 2
        local.get 3
        i32.add
        local.tee 4
        i32.store offset=76
        local.get 3
        i32.const 0
        i32.lt_s
        local.get 2
        local.get 4
        i32.gt_s
        i32.xor
        local.get 0
        i32.load16_u offset=4
        local.set 4
        if  ;; label = @3
          block  ;; label = @4
            local.get 4
            i32.const 4
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=16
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
          br 2 (;@1;)
        end
        block  ;; label = @3
          local.get 4
          i32.const 25
          i32.and
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=16
          local.set 6
          local.get 4
          i32.const 4
          i32.and
          if (result i32)  ;; label = @4
            local.get 6
            i32.const 4
            i32.sub
            i32.atomic.load
            i32.const 1
            i32.eq
          else
            i32.const 1
          end
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.const 6
          i32.add
          local.get 6
          local.get 4
          i32.const 2
          i32.and
          select
          local.tee 4
          local.get 1
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          i32.ge_u
          br_if 0 (;@3;)
          local.get 1
          local.get 4
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          i32.ge_u
          br_if 0 (;@3;)
          local.get 5
          i32.const 2
          i32.store16 offset=16
          local.get 5
          i32.const 943520
          i32.store offset=12
          local.get 5
          i32.const 12
          i32.add
          local.get 1
          i32.const 0
          local.get 3
          call $fn_372
          drop
          block  ;; label = @4
            local.get 5
            i32.load16_u offset=16
            local.tee 1
            i32.const 1
            i32.and
            if  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load8_u offset=4
                i32.const 4
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=16
                i32.const 4
                i32.sub
                i32.const 1
                i32.atomic.rmw.sub
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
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
              br 1 (;@4;)
            end
            local.get 0
            local.get 5
            i32.const 18
            i32.add
            local.get 5
            i32.load offset=28
            local.get 1
            i32.const 2
            i32.and
            select
            i32.const 0
            local.get 3
            call $fn_372
            local.set 0
          end
          local.get 5
          i32.const 943520
          i32.store offset=12
          block  ;; label = @4
            local.get 5
            i32.load8_u offset=16
            i32.const 4
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            i32.load offset=28
            i32.const 4
            i32.sub
            i32.const 1
            i32.atomic.rmw.sub
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 5
            i32.load offset=28
            i32.const 4
            i32.sub
            call $fn_214
          end
          br 2 (;@1;)
        end
        local.get 0
        local.get 5
        i32.load offset=76
        local.tee 4
        i32.const 2147483637
        local.get 4
        local.get 4
        i32.const 2
        i32.shr_s
        i32.const 128
        i32.add
        local.tee 6
        i32.add
        local.get 6
        i32.const 2147483637
        local.get 4
        i32.sub
        i32.gt_s
        select
        i32.const 1
        i32.const 0
        call $fn_1336
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load16_u offset=4
        local.set 4
      end
      block  ;; label = @2
        local.get 3
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 1
        local.get 2
        i32.const 1
        i32.shl
        local.get 0
        i32.const 6
        i32.add
        local.get 0
        i32.load offset=16
        local.get 4
        i32.const 2
        i32.and
        select
        i32.add
        local.tee 2
        i32.eq
        br_if 0 (;@2;)
        local.get 3
        i32.const 1
        i32.shl
        local.tee 3
        if  ;; label = @3
          local.get 2
          local.get 1
          local.get 3
          memory.copy
        end
        local.get 0
        i32.load16_u offset=4
        local.set 4
      end
      local.get 5
      i32.load offset=76
      local.tee 1
      i32.const 1023
      i32.le_s
      if  ;; label = @2
        local.get 0
        local.get 4
        i32.const 31
        i32.and
        local.get 1
        i32.const 5
        i32.shl
        i32.or
        i32.store16 offset=4
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      i32.store offset=8
      local.get 0
      local.get 4
      i32.const 65504
      i32.or
      i32.store16 offset=4
    end
    local.get 5
    i32.const 80
    i32.add
    global.set 0
    local.get 0)
  ;; Function 373
  ;; Public source: SkStringPrintf(char const*, ...) | src/core/SkString.cpp | match: exact
  (func $fn_373 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 1040
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.const 1853300
    i32.store
    local.get 3
    local.get 2
    i32.store offset=4
    local.get 3
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    i32.const 16
    i32.add
    local.tee 2
    local.get 0
    call $fn_2545
    local.get 2
    local.get 3
    i32.load offset=8
    local.tee 1
    i32.eq
    if  ;; label = @1
      local.get 0
      local.get 1
      local.get 3
      i32.load offset=12
      call $fn_925
    end
    local.get 3
    i32.const 1040
    i32.add
    global.set 0)
  ;; Function 374
  ;; Public source: arith_encode | third_party/externals/libjpeg-turbo/src/jcarith.c | match: close
  (func $fn_374 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=364
    local.tee 3
    local.get 3
    i32.load offset=20
    local.get 1
    i32.load8_u
    local.tee 7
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
    local.tee 4
    i32.store offset=20
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 7
          i32.const 7
          i32.shr_u
          local.get 2
          i32.ne
          if  ;; label = @4
            local.get 4
            local.get 6
            i32.ge_s
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          local.get 4
          i32.const 32767
          i32.gt_s
          br_if 2 (;@1;)
          local.get 5
          i32.const 8
          i32.shr_u
          local.set 5
          local.get 4
          local.get 6
          i32.ge_s
          br_if 1 (;@2;)
        end
        local.get 3
        local.get 6
        i32.store offset=20
        local.get 3
        local.get 3
        i32.load offset=16
        local.get 4
        i32.add
        i32.store offset=16
      end
      local.get 1
      local.get 7
      i32.const 128
      i32.and
      local.get 5
      i32.xor
      i32.store8
      local.get 3
      i32.load offset=32
      local.set 2
      local.get 3
      i32.load offset=16
      local.set 4
      local.get 3
      i32.load offset=20
      local.set 1
      loop  ;; label = @2
        local.get 3
        local.get 2
        i32.const 1
        i32.sub
        local.tee 2
        i32.store offset=32
        local.get 3
        local.get 4
        i32.const 1
        i32.shl
        local.tee 4
        i32.store offset=16
        local.get 3
        local.get 1
        i32.const 1
        i32.shl
        local.tee 1
        i32.store offset=20
        local.get 2
        i32.eqz
        if  ;; label = @3
          block  ;; label = @4
            local.get 4
            i32.const 19
            i32.shr_s
            local.tee 4
            i32.const 256
            i32.ge_s
            if  ;; label = @5
              block  ;; label = @6
                local.get 3
                i32.load offset=36
                local.tee 1
                i32.const 0
                i32.lt_s
                br_if 0 (;@6;)
                local.get 3
                i32.load offset=28
                if  ;; label = @7
                  loop  ;; label = @8
                    local.get 0
                    i32.load offset=24
                    local.tee 1
                    local.get 1
                    i32.load
                    local.tee 2
                    i32.const 1
                    i32.add
                    i32.store
                    local.get 2
                    i32.const 0
                    i32.store8
                    local.get 1
                    local.get 1
                    i32.load offset=4
                    i32.const 1
                    i32.sub
                    local.tee 2
                    i32.store offset=4
                    block  ;; label = @9
                      local.get 2
                      br_if 0 (;@9;)
                      local.get 0
                      local.get 1
                      i32.load offset=12
                      call_indirect (type 1)
                      br_if 0 (;@9;)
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
                    local.get 3
                    local.get 3
                    i32.load offset=28
                    i32.const 1
                    i32.sub
                    local.tee 1
                    i32.store offset=28
                    local.get 1
                    br_if 0 (;@8;)
                  end
                  local.get 3
                  i32.load offset=36
                  local.set 1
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
                local.get 1
                i32.const 1
                i32.add
                i32.store8
                local.get 2
                local.get 2
                i32.load offset=4
                i32.const 1
                i32.sub
                local.tee 1
                i32.store offset=4
                block  ;; label = @7
                  local.get 1
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 2
                  i32.load offset=12
                  call_indirect (type 1)
                  br_if 0 (;@7;)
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
                local.get 3
                i32.load offset=36
                i32.const 254
                i32.ne
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=24
                local.tee 1
                local.get 1
                i32.load
                local.tee 2
                i32.const 1
                i32.add
                i32.store
                local.get 2
                i32.const 0
                i32.store8
                local.get 1
                local.get 1
                i32.load offset=4
                i32.const 1
                i32.sub
                local.tee 2
                i32.store offset=4
                local.get 2
                br_if 0 (;@6;)
                local.get 0
                local.get 1
                i32.load offset=12
                call_indirect (type 1)
                br_if 0 (;@6;)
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
              local.get 3
              local.get 4
              i32.const 255
              i32.and
              i32.store offset=36
              local.get 3
              i32.load offset=24
              local.set 1
              local.get 3
              i32.const 0
              i32.store offset=24
              local.get 3
              local.get 1
              local.get 3
              i32.load offset=28
              i32.add
              i32.store offset=28
              br 1 (;@4;)
            end
            local.get 4
            i32.const 255
            i32.eq
            if  ;; label = @5
              local.get 3
              local.get 3
              i32.load offset=24
              i32.const 1
              i32.add
              i32.store offset=24
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 3
              i32.load offset=36
              local.tee 2
              i32.eqz
              if  ;; label = @6
                local.get 3
                local.get 3
                i32.load offset=28
                i32.const 1
                i32.add
                i32.store offset=28
                br 1 (;@5;)
              end
              local.get 2
              i32.const 0
              i32.lt_s
              br_if 0 (;@5;)
              local.get 3
              i32.load offset=28
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 0
                  i32.load offset=24
                  local.tee 1
                  local.get 1
                  i32.load
                  local.tee 2
                  i32.const 1
                  i32.add
                  i32.store
                  local.get 2
                  i32.const 0
                  i32.store8
                  local.get 1
                  local.get 1
                  i32.load offset=4
                  i32.const 1
                  i32.sub
                  local.tee 2
                  i32.store offset=4
                  block  ;; label = @8
                    local.get 2
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 1
                    i32.load offset=12
                    call_indirect (type 1)
                    br_if 0 (;@8;)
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
                  local.get 3
                  local.get 3
                  i32.load offset=28
                  i32.const 1
                  i32.sub
                  local.tee 1
                  i32.store offset=28
                  local.get 1
                  br_if 0 (;@7;)
                end
                local.get 3
                i32.load offset=36
                local.set 2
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
              local.get 2
              i32.store8
              local.get 1
              local.get 1
              i32.load offset=4
              i32.const 1
              i32.sub
              local.tee 2
              i32.store offset=4
              local.get 2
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
            local.get 3
            i32.load offset=24
            if  ;; label = @5
              local.get 3
              i32.load offset=28
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 0
                  i32.load offset=24
                  local.tee 1
                  local.get 1
                  i32.load
                  local.tee 2
                  i32.const 1
                  i32.add
                  i32.store
                  local.get 2
                  i32.const 0
                  i32.store8
                  local.get 1
                  local.get 1
                  i32.load offset=4
                  i32.const 1
                  i32.sub
                  local.tee 2
                  i32.store offset=4
                  block  ;; label = @8
                    local.get 2
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 1
                    i32.load offset=12
                    call_indirect (type 1)
                    br_if 0 (;@8;)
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
                  local.get 3
                  local.get 3
                  i32.load offset=28
                  i32.const 1
                  i32.sub
                  local.tee 1
                  i32.store offset=28
                  local.get 1
                  br_if 0 (;@7;)
                end
              end
              loop  ;; label = @6
                local.get 0
                i32.load offset=24
                local.tee 1
                local.get 1
                i32.load
                local.tee 2
                i32.const 1
                i32.add
                i32.store
                local.get 2
                i32.const 255
                i32.store8
                local.get 1
                local.get 1
                i32.load offset=4
                i32.const 1
                i32.sub
                local.tee 2
                i32.store offset=4
                block  ;; label = @7
                  local.get 2
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 1
                  i32.load offset=12
                  call_indirect (type 1)
                  br_if 0 (;@7;)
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
                local.tee 2
                i32.const 1
                i32.add
                i32.store
                local.get 2
                i32.const 0
                i32.store8
                local.get 1
                local.get 1
                i32.load offset=4
                i32.const 1
                i32.sub
                local.tee 2
                i32.store offset=4
                block  ;; label = @7
                  local.get 2
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 1
                  i32.load offset=12
                  call_indirect (type 1)
                  br_if 0 (;@7;)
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
                local.get 3
                local.get 3
                i32.load offset=24
                i32.const 1
                i32.sub
                local.tee 1
                i32.store offset=24
                local.get 1
                br_if 0 (;@6;)
              end
            end
            local.get 3
            local.get 4
            i32.const 255
            i32.and
            i32.store offset=36
          end
          local.get 3
          local.get 3
          i32.load offset=16
          i32.const 524287
          i32.and
          local.tee 4
          i32.store offset=16
          local.get 3
          local.get 3
          i32.load offset=32
          i32.const 8
          i32.add
          local.tee 2
          i32.store offset=32
          local.get 3
          i32.load offset=20
          local.set 1
        end
        local.get 1
        i32.const 32768
        i32.lt_s
        br_if 0 (;@2;)
      end
    end)
  ;; Function 375
  ;; Public source: SkArenaAlloc::SkArenaAlloc(char*, unsigned long, unsigned long) | src/core/SkArenaAlloc.cpp | match: close
  ;; Direct callers in the API: pencil_pdf_make_document
  (func $fn_375 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    local.get 1
    i32.store
    local.get 0
    local.get 1
    local.get 2
    i32.add
    i32.store offset=8
    local.get 0
    local.get 3
    local.get 2
    i32.const 1024
    local.get 2
    select
    local.get 3
    select
    local.tee 3
    i32.const 6
    i32.shl
    local.tee 1
    i32.store offset=12
    local.get 3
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
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 376
  ;; Public source: icu::CharString::append(char, UErrorCode&) | third_party/externals/icu/source/common/charstr.cpp | match: exact
  (func $fn_376 (type 5) (param i32 i32 i32) (result i32)
    local.get 0
    local.get 0
    i32.load offset=52
    i32.const 2
    i32.add
    i32.const 0
    local.get 2
    call $fn_1719
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load offset=52
      local.tee 2
      i32.const 1
      i32.add
      i32.store offset=52
      local.get 2
      local.get 0
      i32.load
      i32.add
      local.get 1
      i32.store8
      local.get 0
      i32.load
      local.get 0
      i32.load offset=52
      i32.add
      i32.const 0
      i32.store8
    end
    local.get 0)
  ;; Function 377
  ;; Public source: SkMatrix::mapPointPerspective(SkPoint) const | src/core/SkMatrix.cpp | match: exact
  ;; Direct callers in the API: pencil_canvas_draw_shadow
  (func $fn_377 (type 4) (param i32 i32 i32)
    (local f32 f32 f32 f32 f32 f32)
    local.get 1
    f32.load offset=8
    local.set 6
    local.get 1
    f32.load
    local.set 7
    local.get 1
    f32.load offset=4
    local.set 8
    local.get 0
    local.get 1
    f32.load offset=20
    local.get 2
    f32.load
    local.tee 4
    local.get 1
    f32.load offset=12
    f32.mul
    local.get 2
    f32.load offset=4
    local.tee 5
    local.get 1
    f32.load offset=16
    f32.mul
    f32.add
    f32.add
    f32.const 0x1p+0 (;=1;)
    local.get 1
    f32.load offset=32
    local.get 4
    local.get 1
    f32.load offset=24
    f32.mul
    local.get 5
    local.get 1
    f32.load offset=28
    f32.mul
    f32.add
    f32.add
    local.tee 3
    f32.div
    local.get 3
    local.get 3
    f32.const 0x0p+0 (;=0;)
    f32.ne
    select
    local.tee 3
    f32.mul
    f32.store offset=4
    local.get 0
    local.get 6
    local.get 4
    local.get 7
    f32.mul
    local.get 5
    local.get 8
    f32.mul
    f32.add
    f32.add
    local.get 3
    f32.mul
    f32.store)
  ;; Function 378
  ;; Public source: png_write_data | third_party/externals/libpng/pngwio.c | match: exact
  (func $fn_378 (type 4) (param i32 i32 i32)
    (local i32)
    local.get 0
    i32.load offset=180
    local.tee 3
    if  ;; label = @1
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      call_indirect (type 4)
      return
    end
    local.get 0
    i32.const 47472
    call $fn_284
    unreachable)
  ;; Function 379
  ;; Public source: FT_Stream_ExitFrame | third_party/externals/freetype/src/base/ftbase.c | match: exact
  (func $fn_379 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.load offset=20
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 1
      if  ;; label = @2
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
    i64.store offset=32 align=4)
  ;; Function 380
  ;; Public source: png_read_push_finish_row | third_party/externals/libpng/pngpread.c | match: exact
  (func $fn_380 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 0
    local.get 0
    i32.load offset=376
    i32.const 1
    i32.add
    local.tee 1
    i32.store offset=376
    block  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=360
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=428
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.store offset=376
      local.get 0
      i32.load offset=368
      i32.const 1
      i32.add
      local.tee 1
      if  ;; label = @2
        local.get 0
        i32.load offset=384
        i32.const 0
        local.get 1
        memory.fill
      end
      local.get 0
      i32.load8_u offset=429
      local.set 1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.const 1
          i32.add
          local.set 3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 1
                        i32.const 255
                        i32.and
                        br_table 0 (;@10;) 4 (;@6;) 1 (;@9;) 4 (;@6;) 2 (;@8;) 4 (;@6;)
                      end
                      local.get 0
                      i32.load offset=352
                      local.tee 2
                      i32.const 5
                      i32.lt_u
                      br_if 2 (;@7;)
                      br 4 (;@5;)
                    end
                    local.get 0
                    i32.load offset=352
                    local.tee 2
                    i32.const 3
                    i32.lt_u
                    br_if 1 (;@7;)
                    br 3 (;@5;)
                  end
                  local.get 0
                  i32.load offset=352
                  local.tee 2
                  i32.const 1
                  i32.gt_u
                  br_if 2 (;@5;)
                end
                local.get 1
                i32.const 2
                i32.add
                local.set 3
                br 2 (;@4;)
              end
              local.get 3
              i32.const 255
              i32.and
              local.tee 2
              i32.const 7
              i32.gt_u
              br_if 2 (;@3;)
              i32.const 7
              local.set 1
              local.get 2
              i32.const 7
              i32.eq
              br_if 2 (;@3;)
            end
            local.get 0
            i32.load offset=352
            local.set 2
          end
          local.get 0
          local.get 2
          local.get 3
          i32.const 255
          i32.and
          local.tee 1
          i32.const 842296
          i32.add
          i32.load8_u
          local.tee 4
          i32.add
          local.get 1
          i32.const 842303
          i32.add
          i32.load8_u
          i32.const -1
          i32.xor
          i32.add
          local.tee 5
          local.get 4
          i32.div_u
          i32.store offset=372
          local.get 0
          i32.load8_u offset=216
          i32.const 2
          i32.and
          if  ;; label = @4
            local.get 3
            local.set 1
            br 1 (;@3;)
          end
          local.get 0
          local.get 1
          i32.const 842310
          i32.add
          i32.load8_u
          local.tee 2
          local.get 0
          i32.load offset=356
          i32.add
          local.get 1
          i32.const 842317
          i32.add
          i32.load8_u
          i32.const -1
          i32.xor
          i32.add
          local.tee 6
          local.get 2
          i32.div_u
          i32.store offset=360
          local.get 3
          local.set 1
          local.get 4
          local.get 5
          i32.gt_u
          br_if 1 (;@2;)
          local.get 2
          local.get 6
          i32.gt_u
          br_if 1 (;@2;)
        end
      end
      local.get 0
      local.get 1
      i32.store8 offset=429
    end)
  ;; Function 381
  ;; Public source: hb_serialize_context_t::discard_stale_objects() | third_party/externals/harfbuzz/src/hb-ot-shaper-arabic.cc (shared by several files) | match: exact
  (func $fn_381 (type 0) (param i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=24
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=52
      local.tee 1
      i32.const 2
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.const 60
      i32.add
      local.set 5
      loop  ;; label = @2
        local.get 1
        i32.const 2
        i32.shl
        local.tee 1
        local.get 0
        i32.load offset=56
        local.tee 3
        i32.add
        i32.const 4
        i32.sub
        i32.load
        i32.load
        local.get 0
        i32.load offset=8
        i32.ge_u
        br_if 1 (;@1;)
        local.get 2
        local.get 1
        local.get 3
        i32.add
        i32.const 4
        i32.sub
        i32.load
        local.tee 1
        i32.store offset=4
        block  ;; label = @3
          local.get 0
          i32.load offset=92
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=4
          local.set 4
          local.get 1
          i32.load
          local.set 3
          local.get 2
          i32.const 0
          i32.store offset=28
          local.get 2
          local.get 3
          i32.store offset=20
          local.get 2
          i32.const 128
          local.get 4
          local.get 3
          i32.sub
          local.tee 3
          local.get 3
          i32.const 128
          i32.ge_s
          select
          i32.store offset=24
          local.get 2
          i32.const 20
          i32.add
          call $fn_1322
          local.set 3
          local.get 1
          i32.load offset=12
          local.set 4
          local.get 1
          i32.load offset=16
          local.set 1
          local.get 2
          i32.const 0
          i32.store offset=16
          local.get 2
          local.get 1
          i32.store offset=8
          local.get 2
          local.get 4
          i32.const 12
          i32.mul
          i32.store offset=12
          local.get 5
          local.get 2
          i32.const 4
          i32.add
          local.get 2
          i32.const 8
          i32.add
          call $fn_1322
          local.get 3
          i32.xor
          call $fn_4720
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          local.get 1
          i32.load offset=4
          i32.const -2
          i32.and
          i32.store offset=4
          local.get 0
          local.get 0
          i32.load offset=76
          i32.const 1
          i32.sub
          i32.store offset=76
        end
        local.get 2
        i32.load offset=4
        local.tee 1
        i32.load offset=8
        i32.const 1
        i32.sub
        i32.const -3
        i32.le_u
        if  ;; label = @3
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
        if  ;; label = @3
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
        local.get 2
        i32.load offset=4
        local.tee 1
        local.get 0
        i32.load offset=28
        i32.store
        local.get 0
        local.get 1
        i32.store offset=28
        local.get 0
        i32.load offset=52
        local.tee 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        local.get 1
        i32.const 1
        i32.sub
        local.tee 1
        i32.store offset=52
        local.get 1
        i32.const 1
        i32.gt_u
        br_if 0 (;@2;)
      end
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 382
  (func $fn_382 (type 2) (param i32 i32)
    (local i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.eqz
        if  ;; label = @3
          i32.const 1853300
          local.set 2
          br 1 (;@2;)
        end
        local.get 1
        call $fn_218
        local.tee 3
        i32.eqz
        if  ;; label = @3
          i32.const 1853300
          local.set 2
          br 1 (;@2;)
        end
        local.get 3
        i32.const -10
        i32.gt_u
        br_if 1 (;@1;)
        local.get 3
        i32.const 12
        i32.add
        local.tee 2
        local.get 3
        i32.const 9
        i32.add
        i32.lt_u
        br_if 1 (;@1;)
        local.get 2
        i32.const -4
        i32.and
        call $allocate_or_abort_207
        local.tee 2
        i32.const 0
        i32.store8 offset=8
        local.get 2
        i32.const 1
        i32.store offset=4
        local.get 2
        local.get 3
        i32.store
        local.get 2
        i32.const 8
        i32.add
        local.set 4
        local.get 3
        if  ;; label = @3
          local.get 4
          local.get 1
          local.get 3
          memory.copy
        end
        local.get 3
        local.get 4
        i32.add
        i32.const 0
        i32.store8
      end
      block  ;; label = @2
        local.get 2
        local.get 0
        i32.load
        local.tee 1
        i32.eq
        if  ;; label = @3
          local.get 2
          local.set 1
          br 1 (;@2;)
        end
        local.get 0
        local.get 2
        i32.store
      end
      block  ;; label = @2
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 1853300
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        call $free
      end
      return
    end
    call $fn_1138
    unreachable)
  ;; Function 383
  (func $fn_383 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 13
    i32.add
    local.set 3
    local.get 1
    i32.const 0
    i32.lt_s
    if (result i32)  ;; label = @1
      local.get 2
      i32.const 45
      i32.store8 offset=13
      local.get 2
      i32.const 14
      i32.add
      local.set 3
      i32.const 0
      local.get 1
      i32.sub
    else
      local.get 1
    end
    local.set 4
    local.get 2
    i32.const 24
    i32.add
    local.tee 1
    local.tee 5
    block (result i32)  ;; label = @1
      local.get 1
      local.get 3
      i32.sub
      local.tee 6
      i32.const 9
      i32.le_s
      if  ;; label = @2
        i32.const 61
        local.get 6
        i32.const 32
        local.get 4
        i32.const 1
        i32.or
        i32.clz
        i32.sub
        i32.const 1233
        i32.mul
        i32.const 12
        i32.shr_u
        local.tee 7
        local.get 4
        local.get 7
        i32.const 2
        i32.shl
        i32.load offset=907696
        i32.lt_u
        i32.sub
        i32.const 1
        i32.add
        i32.lt_s
        br_if 1 (;@1;)
        drop
      end
      local.get 3
      local.get 4
      call $fn_2138
      local.set 1
      i32.const 0
    end
    i32.store offset=4
    local.get 5
    local.get 1
    i32.store
    local.get 0
    local.get 2
    i32.const 13
    i32.add
    local.get 2
    i32.load offset=24
    call $fn_2699
    local.get 2
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 384
  ;; Public source: CFF::str_encoder_t::encode_num_cs(CFF::number_t const&) | third_party/externals/harfbuzz/src/hb-subset-cff1.cc (shared by several files) | match: exact
  (func $fn_384 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 f64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 1
      f64.load
      local.tee 6
      local.get 6
      i32.trunc_sat_f64_s
      local.tee 1
      i32.extend16_s
      f64.convert_i32_s
      f64.eq
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_942
        br 1 (;@1;)
      end
      local.get 3
      i32.const 255
      i32.store8 offset=11
      local.get 6
      f64.const 0x1p+16 (;=65536;)
      f64.mul
      i32.trunc_sat_f64_s
      local.set 1
      block  ;; label = @2
        local.get 0
        i32.load
        local.tee 2
        i32.load offset=4
        local.tee 4
        local.get 2
        i32.load
        i32.lt_s
        if  ;; label = @3
          local.get 2
          local.get 4
          i32.const 1
          i32.add
          i32.store offset=4
          local.get 2
          i32.load offset=8
          local.get 4
          i32.add
          i32.const 255
          i32.store8
          br 1 (;@2;)
        end
        local.get 2
        local.get 3
        i32.const 11
        i32.add
        call $fn_344
      end
      local.get 3
      local.get 1
      i32.const 24
      i32.shr_u
      local.tee 5
      i32.store8 offset=12
      block  ;; label = @2
        local.get 0
        i32.load
        local.tee 2
        i32.load offset=4
        local.tee 4
        local.get 2
        i32.load
        i32.lt_s
        if  ;; label = @3
          local.get 2
          local.get 4
          i32.const 1
          i32.add
          i32.store offset=4
          local.get 2
          i32.load offset=8
          local.get 4
          i32.add
          local.get 5
          i32.store8
          br 1 (;@2;)
        end
        local.get 2
        local.get 3
        i32.const 12
        i32.add
        call $fn_344
      end
      local.get 3
      local.get 1
      i32.const 16
      i32.shr_u
      local.tee 5
      i32.store8 offset=13
      block  ;; label = @2
        local.get 0
        i32.load
        local.tee 2
        i32.load offset=4
        local.tee 4
        local.get 2
        i32.load
        i32.lt_s
        if  ;; label = @3
          local.get 2
          local.get 4
          i32.const 1
          i32.add
          i32.store offset=4
          local.get 2
          i32.load offset=8
          local.get 4
          i32.add
          local.get 5
          i32.store8
          br 1 (;@2;)
        end
        local.get 2
        local.get 3
        i32.const 13
        i32.add
        call $fn_344
      end
      local.get 3
      local.get 1
      i32.const 8
      i32.shr_u
      local.tee 5
      i32.store8 offset=14
      block  ;; label = @2
        local.get 0
        i32.load
        local.tee 2
        i32.load offset=4
        local.tee 4
        local.get 2
        i32.load
        i32.lt_s
        if  ;; label = @3
          local.get 2
          local.get 4
          i32.const 1
          i32.add
          i32.store offset=4
          local.get 2
          i32.load offset=8
          local.get 4
          i32.add
          local.get 5
          i32.store8
          br 1 (;@2;)
        end
        local.get 2
        local.get 3
        i32.const 14
        i32.add
        call $fn_344
      end
      local.get 3
      local.get 1
      i32.store8 offset=15
      local.get 0
      i32.load
      local.tee 0
      i32.load offset=4
      local.tee 2
      local.get 0
      i32.load
      i32.lt_s
      if  ;; label = @2
        local.get 0
        local.get 2
        i32.const 1
        i32.add
        i32.store offset=4
        local.get 0
        i32.load offset=8
        local.get 2
        i32.add
        local.get 1
        i32.store8
        br 1 (;@1;)
      end
      local.get 0
      local.get 3
      i32.const 15
      i32.add
      call $fn_344
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 385
  (func $fn_385 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.const 0
    i32.le_s
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    i32.load
    local.set 5
    local.get 0
    i32.load offset=8
    local.set 3
    local.get 0
    i32.load offset=4
    local.set 6
    loop  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.const 0
        i32.ge_s
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=12
        local.tee 2
        local.get 0
        i32.load offset=20
        i32.lt_u
        if  ;; label = @3
          local.get 2
          i32.load align=1
          local.set 4
          local.get 0
          local.get 2
          i32.const 3
          i32.add
          i32.store offset=12
          local.get 0
          local.get 5
          i32.const 24
          i32.shl
          local.get 4
          i32.const 8
          i32.shr_u
          i32.const 65280
          i32.and
          local.get 4
          i32.const 24
          i32.shl
          local.get 4
          i32.const 65280
          i32.and
          i32.const 8
          i32.shl
          i32.or
          i32.or
          i32.const 8
          i32.shr_u
          i32.or
          local.tee 5
          i32.store
          local.get 3
          i32.const 24
          i32.add
          local.set 3
          br 1 (;@2;)
        end
        local.get 0
        block (result i32)  ;; label = @3
          local.get 0
          i32.load offset=16
          local.get 2
          i32.gt_u
          if  ;; label = @4
            local.get 0
            local.get 2
            i32.const 1
            i32.add
            i32.store offset=12
            local.get 2
            i32.load8_u
            local.get 5
            i32.const 8
            i32.shl
            i32.or
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=24
          if  ;; label = @4
            i32.const 0
            local.set 3
            br 2 (;@2;)
          end
          local.get 0
          i32.const 1
          i32.store offset=24
          local.get 5
          i32.const 8
          i32.shl
        end
        local.tee 5
        i32.store
        local.get 3
        i32.const 8
        i32.add
        local.set 3
      end
      block (result i32)  ;; label = @2
        local.get 5
        local.get 3
        i32.shr_u
        local.tee 4
        local.get 6
        i32.const 1
        i32.shr_u
        i32.const 16777215
        i32.and
        local.tee 2
        i32.gt_u
        if  ;; label = @3
          local.get 0
          local.get 2
          i32.const -1
          i32.xor
          local.get 3
          i32.shl
          local.get 5
          i32.add
          local.tee 5
          i32.store
          local.get 6
          local.get 2
          i32.sub
          br 1 (;@2;)
        end
        local.get 2
        i32.const 1
        i32.add
      end
      local.set 6
      local.get 2
      local.get 4
      i32.lt_u
      local.get 1
      i32.const 1
      i32.sub
      local.tee 2
      i32.shl
      local.get 7
      i32.or
      local.set 7
      local.get 3
      local.get 6
      i32.clz
      i32.const 24
      i32.xor
      local.tee 4
      i32.sub
      local.set 3
      local.get 6
      local.get 4
      i32.shl
      i32.const 1
      i32.sub
      local.set 6
      local.get 1
      i32.const 1
      i32.gt_u
      local.get 2
      local.set 1
      br_if 0 (;@1;)
    end
    local.get 0
    local.get 3
    i32.store offset=8
    local.get 0
    local.get 6
    i32.store offset=4
    local.get 7)
  ;; Function 386
  ;; Public source: hb_face_builder_add_table | third_party/externals/harfbuzz/src/hb-face-builder.cc | match: close
  (func $fn_386 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 1
    i32.store offset=12
    block  ;; label = @1
      local.get 1
      i32.const -1
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=32
      i32.const 4747
      i32.ne
      br_if 0 (;@1;)
      block (result i32)  ;; label = @2
        i32.const 810032
        local.get 0
        i32.load offset=28
        local.tee 5
        i32.load offset=32
        local.tee 6
        i32.eqz
        br_if 0 (;@2;)
        drop
        i32.const 810032
        local.get 6
        local.get 1
        i32.const 506952113
        i32.mul
        i32.const 1073741823
        i32.and
        local.get 5
        i32.load offset=28
        i32.rem_u
        local.tee 4
        i32.const 4
        i32.shl
        i32.add
        local.tee 0
        i32.load offset=4
        local.tee 7
        i32.const 2
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        drop
        block  ;; label = @3
          local.get 1
          local.get 0
          i32.load
          i32.ne
          if  ;; label = @4
            local.get 5
            i32.load offset=24
            local.set 8
            i32.const 0
            local.set 0
            loop  ;; label = @5
              local.get 6
              local.get 0
              i32.const 1
              i32.add
              local.tee 0
              local.get 4
              i32.add
              local.get 8
              i32.and
              local.tee 4
              i32.const 4
              i32.shl
              i32.add
              local.tee 9
              i32.load offset=4
              local.tee 7
              i32.const 2
              i32.and
              i32.eqz
              br_if 2 (;@3;)
              local.get 9
              i32.load
              local.get 1
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 6
          local.get 4
          i32.const 4
          i32.shl
          i32.add
          i32.const 8
          i32.add
          i32.const 810032
          local.get 7
          i32.const 1
          i32.and
          select
          br 1 (;@2;)
        end
        i32.const 810032
      end
      i32.load
      block  ;; label = @2
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.atomic.load
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const 1
        i32.atomic.rmw.add
        drop
      end
      local.get 3
      i32.const -1
      i32.store offset=8
      local.get 3
      local.get 2
      i32.store offset=4
      local.get 2
      local.get 5
      local.get 3
      i32.const 12
      i32.add
      local.get 1
      i32.const -1640531535
      i32.mul
      local.get 3
      i32.const 4
      i32.add
      call $fn_4622
      local.tee 4
      select
      call $via_font_collection_clear_caches_210
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 387
  (func $fn_387 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=24
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=52
        local.tee 1
        i32.const 2
        i32.lt_u
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=56
        i32.const 4
        i32.const 0
        local.get 1
        select
        i32.add
        local.tee 6
        local.get 1
        i32.const 1
        i32.sub
        local.tee 5
        i32.const 0
        local.get 1
        local.get 5
        i32.ge_u
        select
        i32.const 2
        i32.shl
        i32.add
        local.set 9
        i32.const 810032
        i32.load
        local.set 5
        loop  ;; label = @3
          local.get 6
          i32.load
          local.tee 4
          i32.load offset=12
          local.tee 1
          if  ;; label = @4
            local.get 4
            i32.load offset=16
            local.tee 3
            local.get 1
            i32.const 12
            i32.mul
            i32.add
            local.set 10
            loop  ;; label = @5
              block (result i32)  ;; label = @6
                local.get 3
                i32.load offset=8
                local.tee 1
                local.get 0
                i32.load offset=52
                i32.ge_u
                if  ;; label = @7
                  i32.const 1858944
                  local.get 5
                  i32.store
                  local.get 5
                  br 1 (;@6;)
                end
                local.get 0
                i32.load offset=56
                local.get 1
                i32.const 2
                i32.shl
                i32.add
                i32.load
              end
              local.tee 1
              i32.eqz
              br_if 4 (;@1;)
              i32.const 0
              local.set 2
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 3
                      i32.load
                      local.tee 7
                      i32.const 4
                      i32.shr_u
                      i32.const 3
                      i32.and
                      i32.const 1
                      i32.sub
                      br_table 1 (;@8;) 2 (;@7;) 3 (;@6;) 0 (;@9;)
                    end
                    local.get 1
                    i32.load
                    local.get 4
                    i32.load
                    i32.sub
                    local.set 2
                    br 2 (;@6;)
                  end
                  local.get 1
                  i32.load
                  local.get 4
                  i32.load offset=4
                  i32.sub
                  local.set 2
                  br 1 (;@6;)
                end
                local.get 0
                i32.load offset=4
                local.get 1
                i32.load
                i32.add
                local.get 0
                i32.load
                local.get 0
                i32.load offset=8
                i32.add
                i32.sub
                local.set 2
              end
              local.get 7
              i32.const 7
              i32.and
              local.set 8
              local.get 2
              local.get 7
              i32.const 6
              i32.shr_u
              i32.sub
              local.set 1
              block  ;; label = @6
                local.get 7
                i32.const 8
                i32.and
                if  ;; label = @7
                  local.get 4
                  i32.load
                  local.get 3
                  i32.load offset=4
                  i32.add
                  local.set 2
                  local.get 8
                  i32.const 4
                  i32.eq
                  if  ;; label = @8
                    local.get 2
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
                    i32.store align=1
                    local.get 1
                    i64.extend_i32_s
                    local.get 1
                    i64.extend_i32_u
                    i64.eq
                    br_if 2 (;@6;)
                    local.get 0
                    local.get 0
                    i32.load offset=24
                    i32.const 2
                    i32.or
                    i32.store offset=24
                    br 2 (;@6;)
                  end
                  local.get 2
                  local.get 1
                  i32.const 8
                  i32.shl
                  local.get 1
                  i32.const 65280
                  i32.and
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.store16 align=1
                  local.get 1
                  i64.extend_i32_u
                  local.tee 11
                  i64.extend16_s
                  local.get 11
                  i64.eq
                  br_if 1 (;@6;)
                  local.get 0
                  local.get 0
                  i32.load offset=24
                  i32.const 2
                  i32.or
                  i32.store offset=24
                  br 1 (;@6;)
                end
                local.get 4
                i32.load
                local.get 3
                i32.load offset=4
                i32.add
                local.set 2
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 8
                      i32.const 3
                      i32.sub
                      br_table 1 (;@8;) 0 (;@9;) 2 (;@7;)
                    end
                    local.get 2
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
                    i32.store align=1
                    br 2 (;@6;)
                  end
                  local.get 2
                  local.get 1
                  i32.store8 offset=2
                  local.get 2
                  local.get 1
                  i32.const 8
                  i32.shr_u
                  i32.store8 offset=1
                  local.get 2
                  local.get 1
                  i32.const 16
                  i32.shr_u
                  i32.store8
                  local.get 1
                  i32.const 16777216
                  i32.lt_u
                  br_if 1 (;@6;)
                  local.get 0
                  local.get 0
                  i32.load offset=24
                  i32.const 2
                  i32.or
                  i32.store offset=24
                  br 1 (;@6;)
                end
                local.get 2
                local.get 1
                i32.const 8
                i32.shl
                local.get 1
                i32.const 65280
                i32.and
                i32.const 8
                i32.shr_u
                i32.or
                i32.store16 align=1
                local.get 1
                i32.const 65536
                i32.lt_u
                br_if 0 (;@6;)
                local.get 0
                local.get 0
                i32.load offset=24
                i32.const 2
                i32.or
                i32.store offset=24
              end
              local.get 3
              i32.const 12
              i32.add
              local.tee 3
              local.get 10
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 6
          i32.const 4
          i32.add
          local.tee 6
          local.get 9
          i32.ne
          br_if 0 (;@3;)
        end
      end
      return
    end
    local.get 0
    local.get 0
    i32.load offset=24
    i32.const 1
    i32.or
    i32.store offset=24)
  ;; Function 388
  ;; Public source: hb_vector_t<hb_bit_set_t::page_map_t, true>::alloc(unsigned int, bool) | third_party/externals/harfbuzz/src/hb-aat-layout.cc (shared by several files) | match: exact
  (func $fn_388 (type 5) (param i32 i32 i32) (result i32)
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
        i32.const 536870912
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
              i32.const 3
              i32.shl
              call $fn_229
              local.tee 1
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
            local.get 2
            i32.const 3
            i32.shl
            call $malloc
            local.tee 1
            i32.eqz
            br_if 1 (;@3;)
            local.get 0
            i32.load offset=4
            i32.const 3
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
  ;; Function 389
  ;; Public source: hb_ot_map_builder_t::add_pause(unsigned int, bool (*)(hb_ot_shape_plan_t const*, hb_font_t*, hb_buffer_t*)) | third_party/externals/harfbuzz/src/hb-ot-map.cc | match: exact
  (func $fn_389 (type 2) (param i32 i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.const 76
      i32.add
      local.get 0
      i32.load offset=80
      i32.const 1
      i32.add
      local.tee 2
      i32.const 0
      local.get 2
      i32.const 0
      i32.gt_s
      select
      local.tee 2
      i32.const 0
      call $fn_388
      if  ;; label = @2
        block  ;; label = @3
          local.get 2
          local.get 0
          i32.load offset=80
          local.tee 3
          i32.le_u
          br_if 0 (;@3;)
          local.get 2
          local.get 3
          i32.sub
          i32.const 3
          i32.shl
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=84
          local.get 3
          i32.const 3
          i32.shl
          i32.add
          i32.const 0
          local.get 4
          memory.fill
        end
        local.get 0
        local.get 2
        i32.store offset=80
        local.get 0
        i32.load offset=84
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        i32.const 8
        i32.sub
        local.set 2
        br 1 (;@1;)
      end
      i32.const 1858944
      local.tee 2
      i32.const 810032
      i64.load
      i64.store
    end
    local.get 0
    i32.load offset=56
    local.set 3
    local.get 2
    local.get 1
    i32.store offset=4
    local.get 2
    local.get 3
    i32.store
    local.get 0
    local.get 3
    i32.const 1
    i32.add
    i32.store offset=56)
  ;; Function 390
  (func $fn_390 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 1
    i32.load
    local.set 3
    local.get 1
    i32.const 0
    i32.store
    local.get 0
    i32.load
    local.set 2
    local.get 0
    local.get 3
    i32.store
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      call $free
    end
    local.get 0
    local.get 1
    i64.load offset=4 align=4
    i64.store offset=4 align=4)
  ;; Function 391
  ;; Public source: SkPathBuilder::detach(SkMatrix const*) | src/core/SkPathBuilder.cpp | match: exact
  ;; Direct callers in the API: pencil_contour_measure_get_segment, pencil_paragraph_get_path, pencil_path_builder_detach, pencil_path_make_as_winding, pencil_path_make_dashed, pencil_path_make_from_svg, pencil_path_make_stroked, pencil_path_trim
  (func $fn_391 (type 4) (param i32 i32 i32)
    local.get 0
    local.get 1
    local.get 2
    call $fn_1784
    local.get 1
    i32.const 0
    i32.store8 offset=404
    local.get 1
    i32.const -1
    i32.store offset=400
    local.get 1
    i32.const 0
    i32.store16 offset=388
    local.get 1
    i32.const 0
    i32.store offset=380
    local.get 1
    i32.const 0
    i32.store offset=304
    local.get 1
    i32.const 0
    i32.store offset=260
    local.get 1
    i64.const 4
    i64.store offset=392 align=4)
  ;; Function 392
  ;; Public source: SkPath::Iter::next() | src/core/SkPath.cpp | match: exact
  ;; Direct callers in the API: pencil_path_to_svg
  (func $fn_392 (type 2) (param i32 i32)
    (local i32 i32 i32 f32)
    local.get 1
    local.get 1
    i32.const 32
    i32.add
    local.tee 3
    call $fn_5704
    local.tee 2
    i32.const 6
    i32.eq
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store8
      local.get 0
      i32.const 0
      i32.store8 offset=16
      return
    end
    local.get 2
    i32.const 126508
    i32.add
    i32.load8_u
    local.set 4
    f32.const 0x1p+0 (;=1;)
    local.set 5
    local.get 0
    local.get 2
    i32.const 3
    i32.eq
    if (result f32)  ;; label = @1
      local.get 1
      i32.load offset=12
      f32.load
    else
      f32.const 0x1p+0 (;=1;)
    end
    f32.store offset=12
    local.get 0
    local.get 4
    i32.store offset=8
    local.get 0
    local.get 3
    i32.store offset=4
    local.get 0
    local.get 2
    i32.store8
    local.get 0
    i32.const 1
    i32.store8 offset=16)
  ;; Function 393
  ;; Public source: VP8LPutBitsInternal | third_party/externals/libwebp/src/utils/bit_writer_utils.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  ;; Direct callers in the API: pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_393 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64)
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 0
      i32.load
      local.set 6
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=4
          local.tee 3
          local.get 2
          i32.add
          i32.const 32
          i32.ge_s
          if  ;; label = @4
            local.get 2
            i32.const 32
            local.get 3
            i32.sub
            local.tee 8
            i32.sub
            local.set 2
            local.get 1
            local.get 3
            i32.shl
            local.get 6
            i32.or
            local.set 6
            local.get 1
            local.get 8
            i32.shr_u
            local.set 1
            i32.const 32
            local.set 3
            br 1 (;@3;)
          end
          local.get 3
          i32.const 16
          i32.lt_s
          br_if 1 (;@2;)
        end
        local.get 0
        i32.load offset=16
        local.set 9
        local.get 0
        i32.load offset=12
        local.set 4
        loop  ;; label = @3
          local.get 3
          local.set 8
          block  ;; label = @4
            local.get 4
            i32.const 2
            i32.add
            local.get 9
            i32.le_u
            br_if 0 (;@4;)
            block  ;; label = @5
              block  ;; label = @6
                local.get 9
                local.get 0
                i32.load offset=8
                local.tee 3
                i32.sub
                local.tee 7
                i64.extend_i32_s
                i64.const 32768
                i64.add
                local.tee 11
                i64.const 4294967295
                i64.gt_u
                br_if 0 (;@6;)
                local.get 11
                local.get 4
                local.get 3
                i32.sub
                local.tee 10
                i64.extend_i32_u
                i64.add
                local.tee 11
                i64.const 4294967295
                i64.gt_u
                br_if 0 (;@6;)
                local.get 3
                local.get 9
                i32.ne
                local.get 11
                i32.wrap_i64
                local.tee 5
                local.get 7
                i32.le_u
                i32.and
                br_if 2 (;@4;)
                i64.const 1
                local.get 7
                i32.const 3
                i32.mul
                i32.const 1
                i32.shr_u
                local.tee 7
                local.get 5
                local.get 5
                local.get 7
                i32.lt_u
                select
                i32.const -1024
                i32.and
                i32.const 1024
                i32.add
                local.tee 7
                call $via_image_encode_to_bytes_282
                local.tee 5
                br_if 1 (;@5;)
                local.get 0
                i32.load offset=8
                local.set 3
              end
              local.get 0
              i32.const 1
              i32.store offset=20
              local.get 0
              local.get 3
              i32.store offset=12
              return
            end
            block  ;; label = @5
              local.get 3
              local.get 4
              i32.eq
              br_if 0 (;@5;)
              local.get 10
              i32.eqz
              br_if 0 (;@5;)
              local.get 5
              local.get 0
              i32.load offset=8
              local.get 10
              memory.copy
            end
            local.get 0
            i32.load offset=8
            call $free
            local.get 0
            local.get 5
            local.get 7
            i32.add
            local.tee 9
            i32.store offset=16
            local.get 0
            local.get 5
            i32.store offset=8
            local.get 5
            local.get 10
            i32.add
            local.set 4
          end
          local.get 4
          local.get 6
          i32.store16
          local.get 0
          local.get 4
          i32.const 2
          i32.add
          local.tee 4
          i32.store offset=12
          local.get 8
          i32.const 16
          i32.sub
          local.set 3
          local.get 6
          i32.const 16
          i32.shr_u
          local.set 6
          local.get 8
          i32.const 31
          i32.gt_s
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 2
      local.get 3
      i32.add
      i32.store offset=4
      local.get 0
      local.get 1
      local.get 3
      i32.shl
      local.get 6
      i32.or
      i32.store
    end)
  ;; Function 394
  ;; Public source: skia::textlayout::TextStyle::~TextStyle() | modules/skparagraph/src/Decorations.cpp (shared by several files) | match: close
  ;; Direct callers in the API: pencil_paragraph_builder_make, pencil_paragraph_builder_push_paint_style, pencil_paragraph_style_dispose, pencil_text_style_dispose
  (func $fn_394 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=272
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=260
      local.tee 1
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.store offset=264
        local.get 0
        i32.load offset=268
        drop
        local.get 1
        call $free
      end
      local.get 0
      i32.load offset=244
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.store offset=248
      local.get 0
      i32.load offset=252
      drop
      local.get 1
      call $free
    end
    local.get 0
    i32.load offset=228
    local.tee 3
    if  ;; label = @1
      local.get 3
      local.tee 1
      local.get 0
      i32.load offset=232
      local.tee 4
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          local.get 3
          local.get 4
          i32.const 8
          i32.sub
          call $fn_209
          local.tee 4
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 0
        i32.load offset=228
        local.set 1
      end
      local.get 0
      local.get 3
      i32.store offset=232
      local.get 0
      i32.load offset=236
      drop
      local.get 1
      call $free
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=220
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
    i32.load offset=208
    local.tee 1
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.store offset=212
      local.get 0
      i32.load offset=216
      drop
      local.get 1
      call $free
    end
    local.get 0
    i32.load8_u offset=204
    local.tee 1
    i32.const 255
    i32.ne
    if  ;; label = @1
      local.get 2
      i32.const 943440
      i64.load
      i64.store offset=8
      local.get 2
      i32.const 7
      i32.add
      local.get 0
      i32.const 152
      i32.add
      local.get 2
      i32.const 8
      i32.add
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      i32.load
      call_indirect (type 2)
    end
    local.get 0
    i32.const 255
    i32.store8 offset=204
    local.get 0
    i32.load8_u offset=144
    local.tee 1
    i32.const 255
    i32.ne
    if  ;; label = @1
      local.get 2
      i32.const 943440
      i64.load
      i64.store offset=8
      local.get 2
      i32.const 7
      i32.add
      local.get 0
      i32.const 92
      i32.add
      local.get 2
      i32.const 8
      i32.add
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      i32.load
      call_indirect (type 2)
    end
    local.get 0
    i32.const 255
    i32.store8 offset=144
    local.get 0
    i32.const 68
    i32.add
    call $fn_209
    drop
    local.get 0
    i32.load offset=24
    local.tee 3
    if  ;; label = @1
      local.get 3
      local.tee 1
      local.get 0
      i32.load offset=28
      local.tee 4
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          local.get 3
          local.get 4
          i32.const 4
          i32.sub
          call $fn_209
          local.tee 4
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 0
        i32.load offset=24
        local.set 1
      end
      local.get 0
      local.get 3
      i32.store offset=28
      local.get 0
      i32.load offset=32
      drop
      local.get 1
      call $free
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 395
  ;; Direct callers in the API: pencil_color_filter_make_lerp, pencil_font_mgr_make_from_data, pencil_runtime_effect_make_blender, pencil_runtime_effect_make_color_filter, pencil_runtime_effect_make_shader, pencil_typeface_make_from_data, pencil_typeface_provider_register_font
  (func $fn_395 (type 4) (param i32 i32 i32)
    (local i32 i32)
    local.get 2
    i32.eqz
    if  ;; label = @1
      block  ;; label = @2
        i32.const 1853332
        i32.atomic.load8_u
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        i32.const 1853332
        call $fn_215
        i32.eqz
        br_if 0 (;@2;)
        i32.const 20
        call $allocate_or_abort_207
        local.tee 1
        i32.const 1
        i32.store
        local.get 1
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=4 align=4
        i32.const 1853328
        local.get 1
        i32.store
        i32.const 1853332
        i32.const 257
        i32.store16 align=1
      end
      i32.const 1853328
      i32.load
      local.tee 1
      if  ;; label = @2
        local.get 1
        i32.const 1
        i32.atomic.rmw.add
        drop
      end
      local.get 0
      local.get 1
      i32.store
      return
    end
    local.get 2
    i32.const -20
    i32.lt_u
    if  ;; label = @1
      local.get 2
      i32.const 20
      i32.add
      call $allocate_or_abort_207
      local.tee 3
      local.get 2
      i32.store offset=16
      local.get 3
      i32.const 0
      i32.store offset=8
      local.get 3
      i64.const 1
      i64.store align=4
      local.get 3
      local.get 3
      i32.const 20
      i32.add
      local.tee 4
      i32.store offset=12
      local.get 0
      local.get 3
      i32.store
      block  ;; label = @2
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 1
        local.get 2
        memory.copy
      end
      return
    end
    call $fn_5229
    unreachable)
  ;; Function 396
  ;; Public source: SkDynamicMemoryWStream::write(void const*, unsigned long) | src/core/SkStream.cpp | match: close
  ;; Initial table slot: 49
  ;; Direct callers in the API: pencil_path_to_svg
  (func $fn_396 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    i32.const 1
    local.set 6
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load offset=8
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.load offset=8
        local.tee 3
        local.get 4
        i32.load offset=4
        local.tee 5
        i32.eq
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 2
          local.get 3
          local.get 5
          i32.sub
          local.tee 7
          local.get 2
          local.get 7
          i32.lt_u
          select
          local.tee 3
          i32.const 4
          i32.eq
          if  ;; label = @4
            local.get 5
            local.get 1
            i32.load align=1
            i32.store align=1
            br 1 (;@3;)
          end
          local.get 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          local.get 1
          local.get 3
          memory.copy
        end
        local.get 4
        local.get 4
        i32.load offset=4
        local.get 3
        i32.add
        i32.store offset=4
        local.get 2
        local.get 7
        i32.le_u
        br_if 1 (;@1;)
        local.get 2
        local.get 3
        i32.sub
        local.set 2
        local.get 1
        local.get 3
        i32.add
        local.set 1
      end
      i32.const 0
      local.set 6
      i32.const 4084
      local.get 2
      local.get 2
      i32.const 4084
      i32.le_u
      select
      i32.const 3
      i32.add
      i32.const -4
      i32.and
      local.tee 5
      i32.const 12
      i32.add
      i32.const 0
      call $fn_313
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const 0
      i32.store
      local.get 3
      local.get 3
      i32.const 12
      i32.add
      local.tee 4
      i32.store offset=4
      local.get 3
      local.get 4
      local.get 5
      i32.add
      i32.store offset=8
      block  ;; label = @2
        local.get 2
        i32.const 4
        i32.eq
        if  ;; label = @3
          local.get 4
          local.get 1
          i32.load align=1
          i32.store align=1
          br 1 (;@2;)
        end
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 1
        local.get 2
        memory.copy
      end
      local.get 3
      local.get 2
      local.get 4
      i32.add
      i32.store offset=4
      block  ;; label = @2
        local.get 0
        i32.load offset=8
        local.tee 1
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load offset=12
          local.get 1
          i32.load offset=4
          local.get 1
          i32.sub
          i32.add
          i32.const 12
          i32.sub
          i32.store offset=12
          local.get 1
          local.get 3
          i32.store
          br 1 (;@2;)
        end
        local.get 0
        local.get 3
        i32.store offset=4
      end
      local.get 0
      local.get 3
      i32.store offset=8
      i32.const 1
      local.set 6
    end
    local.get 6)
  ;; Function 397
  (func $fn_397 (type 31) (param i32 f32 f32)
    (local i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load offset=36
    local.tee 4
    i32.const 192
    i32.and
    i32.const 128
    i32.eq
    if  ;; label = @1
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
    block  ;; label = @1
      local.get 4
      i32.const 8
      i32.and
      if  ;; label = @2
        local.get 3
        i32.const 1065353216
        i32.store offset=40
        local.get 3
        i64.const 0
        i64.store offset=32 align=4
        local.get 3
        i64.const 4575657221408423936
        i64.store offset=20 align=4
        local.get 3
        i64.const 1065353216
        i64.store offset=8 align=4
        local.get 3
        local.get 2
        f32.store offset=28
        local.get 3
        local.get 1
        f32.store offset=16
        local.get 3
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
        local.tee 4
        i32.store offset=44
        local.get 4
        i32.const 1
        i32.and
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        local.get 3
        i32.const 8
        i32.add
        local.get 0
        call $fn_406
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      local.get 0
      f32.load offset=8
      f32.add
      local.tee 1
      f32.store offset=8
      local.get 0
      local.get 2
      local.get 0
      f32.load offset=20
      f32.add
      local.tee 2
      f32.store offset=20
      local.get 0
      local.get 4
      i32.const -10
      i32.and
      local.get 1
      f32.const 0x0p+0 (;=0;)
      f32.ne
      local.get 2
      f32.const 0x0p+0 (;=0;)
      f32.ne
      i32.or
      i32.or
      i32.store offset=36
    end
    local.get 3
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 398
  ;; Public source: SkPathBuilder::ensureMove() | src/core/SkPathBuilder.cpp | match: exact
  ;; Direct callers in the API: pencil_path_builder_arc_to_tangent, pencil_path_builder_r_conic_to, pencil_path_builder_r_cubic_to, pencil_path_builder_r_line_to
  (func $fn_398 (type 0) (param i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    i32.const 0
    i32.store8 offset=404
    local.get 0
    i32.const 300
    i32.add
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=304
        local.tee 2
        i32.eqz
        if  ;; label = @3
          local.get 1
          i64.const 0
          i64.store
          local.get 0
          local.get 0
          i32.load offset=260
          i32.store offset=400
          local.get 0
          i32.const 256
          i32.add
          local.get 1
          call $fn_281
          local.get 1
          i32.const 0
          i32.store8 offset=15
          local.get 3
          local.get 1
          i32.const 15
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
          if  ;; label = @4
            local.get 0
            i32.const 0
            i32.store8 offset=404
          end
          local.get 0
          i32.const 4
          i32.store offset=392
          br 1 (;@2;)
        end
        local.get 3
        i32.load
        local.get 2
        i32.add
        i32.const 1
        i32.sub
        i32.load8_u
        i32.const 5
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=400
        local.tee 2
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 2
        local.get 0
        i32.load offset=260
        local.tee 4
        i32.ge_s
        br_if 1 (;@1;)
        local.get 1
        local.get 0
        i32.load offset=256
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        i64.load align=4
        i64.store
        local.get 0
        local.get 4
        i32.store offset=400
        local.get 0
        i32.const 256
        i32.add
        local.get 1
        call $fn_281
        local.get 1
        i32.const 0
        i32.store8 offset=15
        local.get 3
        local.get 1
        i32.const 15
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
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store8 offset=404
        end
        local.get 0
        i32.const 4
        i32.store offset=392
      end
      local.get 1
      i32.const 16
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 399
  ;; Public source: SkPathBuilder::SkPathBuilder() | src/core/SkPathBuilder.cpp | match: exact
  ;; Direct callers in the API: pencil_contour_measure_get_segment, pencil_paragraph_get_path, pencil_path_builder_make, pencil_path_make_as_winding, pencil_path_make_dashed, pencil_path_make_from_svg, pencil_path_make_stroked, pencil_path_trim
  (func $fn_399 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 0
    i32.store8 offset=406
    local.get 0
    i32.const 0
    i32.store16 offset=404
    local.get 0
    i32.const -1
    i32.store offset=400
    local.get 0
    i32.const 0
    i32.store16 offset=388
    local.get 0
    i64.const 137438953472
    i64.store offset=380 align=4
    local.get 0
    i64.const 274877906944
    i64.store offset=304 align=4
    local.get 0
    i64.const 274877906944
    i64.store offset=260 align=4
    local.get 0
    i64.const 4
    i64.store offset=392 align=4
    local.get 0
    local.get 0
    i32.const 312
    i32.add
    i32.store offset=376
    local.get 0
    local.get 0
    i32.const 268
    i32.add
    i32.store offset=300
    local.get 0
    local.get 0
    i32.store offset=256
    local.get 0)

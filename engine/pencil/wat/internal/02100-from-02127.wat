  ;; Function 2127
  ;; Public source: blit_trapezoid_row(AdditiveBlitter*, int, int, int, int, int, int, int, unsigned char, unsigned char*, bool) | src/core/SkScan_AAAPath.cpp | match: exact
  (func $fn_2127 (type 51) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 v128 v128)
    block  ;; label = @1
      local.get 2
      local.get 3
      i32.gt_s
      br_if 0 (;@1;)
      local.get 4
      local.get 5
      i32.gt_s
      if  ;; label = @2
        local.get 2
        local.get 4
        local.get 2
        local.get 4
        i32.lt_s
        select
        local.tee 11
        local.get 3
        local.get 5
        local.get 3
        local.get 5
        i32.lt_s
        select
        local.tee 12
        local.get 11
        local.get 12
        i32.gt_s
        select
        local.get 3
        local.get 5
        local.get 3
        local.get 5
        i32.gt_s
        select
        local.tee 5
        local.get 2
        local.get 4
        local.get 2
        local.get 4
        i32.gt_s
        select
        local.tee 4
        local.get 4
        local.get 5
        i32.gt_s
        select
        i32.add
        i32.const 2
        i32.div_s
        local.tee 4
        local.set 5
      end
      local.get 2
      local.get 3
      i32.eq
      local.get 4
      local.get 5
      i32.eq
      i32.and
      br_if 0 (;@1;)
      local.get 3
      local.get 5
      local.get 3
      local.get 5
      i32.gt_s
      select
      local.set 13
      local.get 2
      local.get 4
      local.get 2
      local.get 4
      i32.lt_s
      select
      local.set 11
      local.get 2
      local.get 4
      local.get 2
      local.get 4
      i32.gt_s
      select
      local.tee 14
      i32.const 65535
      i32.add
      local.tee 15
      i32.const -65536
      i32.and
      local.tee 2
      local.get 3
      local.get 5
      local.get 3
      local.get 5
      i32.lt_s
      select
      local.tee 4
      i32.const -65536
      i32.and
      local.tee 12
      i32.le_s
      if  ;; label = @2
        block  ;; label = @3
          local.get 2
          local.get 11
          i32.le_s
          br_if 0 (;@3;)
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 2
                local.get 11
                i32.sub
                local.tee 3
                i32.const 65535
                i32.add
                i32.const 16
                i32.shr_s
                i32.const 1
                i32.sub
                br_table 0 (;@6;) 1 (;@5;) 2 (;@4;)
              end
              local.get 11
              i32.const 16
              i32.shr_s
              local.set 5
              local.get 8
              i32.const 255
              i32.ne
              local.get 10
              i32.or
              local.set 6
              local.get 2
              local.get 14
              i32.sub
              local.get 3
              i32.add
              i32.const 2
              i32.div_s
              i32.const 8
              i32.shr_u
              local.set 3
              local.get 9
              if  ;; label = @6
                local.get 5
                local.get 9
                i32.add
                local.set 5
                local.get 6
                i32.eqz
                if  ;; label = @7
                  local.get 5
                  local.get 3
                  i32.store8
                  br 4 (;@3;)
                end
                local.get 5
                i32.const 255
                local.get 5
                i32.load8_u
                local.get 3
                i32.const 255
                i32.and
                local.get 8
                i32.mul
                i32.const 8
                i32.shr_u
                i32.add
                local.tee 3
                local.get 3
                i32.const 255
                i32.ge_u
                select
                i32.store8
                br 3 (;@3;)
              end
              local.get 6
              i32.eqz
              if  ;; label = @6
                local.get 0
                i32.const 0
                local.get 0
                i32.load
                i32.load offset=52
                call_indirect (type 3)
                local.tee 6
                local.get 5
                local.get 1
                i32.const 1
                local.get 3
                i32.const 255
                i32.and
                local.get 6
                i32.load
                i32.load offset=16
                call_indirect (type 9)
                br 3 (;@3;)
              end
              local.get 0
              local.get 5
              local.get 1
              local.get 3
              i32.const 255
              i32.and
              local.get 8
              i32.mul
              i32.const 8
              i32.shr_u
              local.get 0
              i32.load
              i32.load offset=60
              call_indirect (type 6)
              br 2 (;@3;)
            end
            local.get 2
            i32.const 65536
            i32.sub
            local.tee 3
            local.get 11
            i32.sub
            i32.const 11
            i32.shr_s
            local.tee 5
            local.get 6
            i32.const 11
            i32.shr_u
            local.tee 6
            i32.mul
            local.get 5
            i32.mul
            i32.const 8
            i32.shr_u
            local.set 5
            local.get 8
            local.get 14
            local.get 3
            i32.sub
            i32.const 11
            i32.shr_s
            local.tee 3
            local.get 6
            i32.mul
            local.get 3
            i32.mul
            i32.const 8
            i32.shr_u
            i32.sub
            local.set 6
            local.get 11
            i32.const 16
            i32.shr_s
            local.set 3
            local.get 9
            if  ;; label = @5
              local.get 3
              local.get 9
              i32.add
              local.tee 3
              i32.const 255
              local.get 3
              i32.load8_u
              local.get 5
              i32.const 255
              i32.and
              i32.add
              local.tee 5
              local.get 5
              i32.const 255
              i32.ge_u
              select
              i32.store8
              local.get 3
              i32.const 255
              local.get 3
              i32.load8_u offset=1
              local.get 6
              i32.const 255
              i32.and
              i32.add
              local.tee 3
              local.get 3
              i32.const 255
              i32.ge_u
              select
              i32.store8 offset=1
              br 2 (;@3;)
            end
            local.get 0
            i32.load
            local.set 11
            block  ;; label = @5
              local.get 8
              i32.const 255
              i32.ne
              br_if 0 (;@5;)
              local.get 10
              br_if 0 (;@5;)
              local.get 0
              i32.const 0
              local.get 11
              i32.load offset=52
              call_indirect (type 3)
              local.tee 11
              local.get 3
              local.get 1
              local.get 5
              i32.const 255
              i32.and
              local.get 6
              i32.const 255
              i32.and
              local.get 11
              i32.load
              i32.load offset=32
              call_indirect (type 9)
              br 2 (;@3;)
            end
            local.get 0
            local.get 3
            local.get 1
            local.get 5
            i32.const 255
            i32.and
            local.get 11
            i32.load offset=60
            call_indirect (type 6)
            local.get 0
            local.get 3
            i32.const 1
            i32.add
            local.get 1
            local.get 6
            i32.const 255
            i32.and
            local.get 0
            i32.load
            i32.load offset=60
            call_indirect (type 6)
            br 1 (;@3;)
          end
          local.get 0
          local.get 1
          local.get 11
          local.get 2
          local.get 14
          local.get 2
          local.get 6
          i32.const 2147483647
          local.get 8
          local.get 9
          local.get 10
          call $fn_3598
        end
        block  ;; label = @3
          local.get 2
          local.get 12
          i32.ge_s
          br_if 0 (;@3;)
          local.get 15
          i32.const 16
          i32.shr_s
          local.set 3
          local.get 4
          local.get 2
          i32.sub
          i32.const 16
          i32.shr_s
          local.set 5
          local.get 9
          if  ;; label = @4
            local.get 5
            i32.const 0
            i32.le_s
            br_if 1 (;@3;)
            local.get 3
            local.get 9
            i32.add
            local.set 6
            i32.const 0
            local.set 3
            local.get 5
            i32.const 16
            i32.ge_u
            if  ;; label = @5
              local.get 5
              i32.const 2147483632
              i32.and
              local.set 3
              local.get 8
              i32x4.splat
              local.set 16
              i32.const 0
              local.set 2
              loop  ;; label = @6
                local.get 2
                local.get 6
                i32.add
                local.tee 11
                local.get 16
                local.get 11
                v128.load align=1
                local.tee 17
                i16x8.extend_low_i8x16_u
                i32x4.extend_low_i16x8_u
                i32x4.add
                v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
                i32x4.min_u
                local.get 16
                local.get 17
                local.get 16
                i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
                i16x8.extend_low_i8x16_u
                i32x4.extend_low_i16x8_u
                i32x4.add
                v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
                i32x4.min_u
                i16x8.narrow_i32x4_u
                local.get 16
                local.get 17
                local.get 16
                i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
                i16x8.extend_low_i8x16_u
                i32x4.extend_low_i16x8_u
                i32x4.add
                v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
                i32x4.min_u
                local.get 16
                local.get 17
                local.get 16
                i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
                i16x8.extend_low_i8x16_u
                i32x4.extend_low_i16x8_u
                i32x4.add
                v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
                i32x4.min_u
                i16x8.narrow_i32x4_u
                i8x16.narrow_i16x8_u
                v128.store align=1
                local.get 2
                i32.const 16
                i32.add
                local.tee 2
                local.get 3
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 3
              local.get 5
              i32.eq
              br_if 2 (;@3;)
            end
            loop  ;; label = @5
              local.get 3
              local.get 6
              i32.add
              local.tee 2
              i32.const 255
              local.get 2
              i32.load8_u
              local.get 8
              i32.add
              local.tee 2
              local.get 2
              i32.const 255
              i32.ge_u
              select
              i32.store8
              local.get 3
              i32.const 1
              i32.add
              local.tee 3
              local.get 5
              i32.ne
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          local.get 0
          i32.load
          local.set 2
          block  ;; label = @4
            local.get 8
            i32.const 255
            i32.ne
            br_if 0 (;@4;)
            local.get 10
            br_if 0 (;@4;)
            local.get 0
            i32.const 0
            local.get 2
            i32.load offset=52
            call_indirect (type 3)
            local.tee 2
            local.get 3
            local.get 1
            local.get 5
            local.get 2
            i32.load
            i32.load offset=8
            call_indirect (type 6)
            br 1 (;@3;)
          end
          local.get 0
          local.get 3
          local.get 1
          local.get 5
          local.get 8
          local.get 2
          i32.load offset=64
          call_indirect (type 9)
        end
        local.get 12
        local.get 13
        i32.ge_s
        br_if 1 (;@1;)
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 13
              local.get 12
              i32.sub
              local.tee 2
              i32.const 65535
              i32.add
              i32.const 16
              i32.shr_s
              i32.const 1
              i32.sub
              br_table 0 (;@5;) 1 (;@4;) 2 (;@3;)
            end
            local.get 4
            i32.const 16
            i32.shr_s
            local.set 3
            local.get 8
            i32.const 255
            i32.ne
            local.get 10
            i32.or
            local.set 5
            local.get 2
            local.get 4
            i32.const 65535
            i32.and
            i32.add
            i32.const 2
            i32.div_s
            i32.const 8
            i32.shr_u
            local.set 2
            local.get 9
            if  ;; label = @5
              local.get 3
              local.get 9
              i32.add
              local.set 0
              local.get 5
              i32.eqz
              if  ;; label = @6
                local.get 0
                local.get 2
                i32.store8
                return
              end
              local.get 0
              i32.const 255
              local.get 0
              i32.load8_u
              local.get 2
              i32.const 255
              i32.and
              local.get 8
              i32.mul
              i32.const 8
              i32.shr_u
              i32.add
              local.tee 0
              local.get 0
              i32.const 255
              i32.ge_u
              select
              i32.store8
              return
            end
            local.get 5
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.const 0
              local.get 0
              i32.load
              i32.load offset=52
              call_indirect (type 3)
              local.tee 0
              local.get 3
              local.get 1
              i32.const 1
              local.get 2
              i32.const 255
              i32.and
              local.get 0
              i32.load
              i32.load offset=16
              call_indirect (type 9)
              return
            end
            local.get 0
            local.get 3
            local.get 1
            local.get 2
            i32.const 255
            i32.and
            local.get 8
            i32.mul
            i32.const 8
            i32.shr_u
            local.get 0
            i32.load
            i32.load offset=60
            call_indirect (type 6)
            return
          end
          local.get 13
          local.get 12
          i32.const 65536
          i32.add
          local.tee 2
          i32.sub
          i32.const 11
          i32.shr_s
          local.tee 3
          local.get 7
          i32.const 11
          i32.shr_u
          local.tee 5
          i32.mul
          local.get 3
          i32.mul
          i32.const 8
          i32.shr_u
          local.set 3
          local.get 8
          local.get 2
          local.get 4
          i32.sub
          i32.const 11
          i32.shr_s
          local.tee 2
          local.get 5
          i32.mul
          local.get 2
          i32.mul
          i32.const 8
          i32.shr_u
          i32.sub
          local.set 5
          local.get 4
          i32.const 16
          i32.shr_s
          local.set 2
          local.get 9
          if  ;; label = @4
            local.get 2
            local.get 9
            i32.add
            local.tee 0
            i32.const 255
            local.get 0
            i32.load8_u
            local.get 5
            i32.const 255
            i32.and
            i32.add
            local.tee 1
            local.get 1
            i32.const 255
            i32.ge_u
            select
            i32.store8
            local.get 0
            i32.const 255
            local.get 0
            i32.load8_u offset=1
            local.get 3
            i32.const 255
            i32.and
            i32.add
            local.tee 0
            local.get 0
            i32.const 255
            i32.ge_u
            select
            i32.store8 offset=1
            return
          end
          local.get 0
          i32.load
          local.set 4
          block  ;; label = @4
            local.get 8
            i32.const 255
            i32.ne
            br_if 0 (;@4;)
            local.get 10
            br_if 0 (;@4;)
            local.get 0
            i32.const 0
            local.get 4
            i32.load offset=52
            call_indirect (type 3)
            local.tee 0
            local.get 2
            local.get 1
            local.get 5
            i32.const 255
            i32.and
            local.get 3
            i32.const 255
            i32.and
            local.get 0
            i32.load
            i32.load offset=32
            call_indirect (type 9)
            return
          end
          local.get 0
          local.get 2
          local.get 1
          local.get 5
          i32.const 255
          i32.and
          local.get 4
          i32.load offset=60
          call_indirect (type 6)
          local.get 0
          local.get 2
          i32.const 1
          i32.add
          local.get 1
          local.get 3
          i32.const 255
          i32.and
          local.get 0
          i32.load
          i32.load offset=60
          call_indirect (type 6)
          return
        end
        local.get 0
        local.get 1
        local.get 12
        local.get 4
        local.get 12
        local.get 13
        i32.const 2147483647
        local.get 7
        local.get 8
        local.get 9
        local.get 10
        call $fn_3598
        return
      end
      local.get 0
      local.get 1
      local.get 11
      local.get 4
      local.get 14
      local.get 13
      local.get 6
      local.get 7
      local.get 8
      local.get 9
      local.get 10
      call $fn_3598
    end)
  ;; Function 2128
  ;; Initial table slot: 1023, 1024, 1025, 3067, 3068
  (func $fn_2128 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 57
    i32.sub
    local.tee 0
    local.get 0
    i32.load
    i32.load
    call_indirect (type 1)
    drop
    local.get 0)
  ;; Function 2129
  ;; Public source: SkRRect::setRectXY(SkRect const&, float, float) | src/core/SkRRect.cpp | match: exact
  (func $fn_2129 (type 30) (param i32 i32 f32 f32)
    (local f32 f32 f32 f32 f32 f32 f32 f32 f32 i32)
    block  ;; label = @1
      local.get 1
      f32.load
      local.tee 5
      local.get 5
      f32.sub
      local.get 1
      f32.load offset=4
      local.tee 4
      f32.mul
      local.get 1
      f32.load offset=8
      local.tee 6
      f32.mul
      local.get 1
      f32.load offset=12
      local.tee 7
      f32.mul
      local.tee 8
      local.get 8
      f32.ne
      if  ;; label = @2
        br 1 (;@1;)
      end
      local.get 0
      local.get 7
      local.get 4
      local.get 4
      local.get 7
      f32.lt
      select
      local.tee 8
      f32.store offset=12
      local.get 0
      local.get 6
      local.get 5
      local.get 5
      local.get 6
      f32.lt
      select
      local.tee 9
      f32.store offset=8
      local.get 0
      local.get 7
      local.get 4
      local.get 4
      local.get 7
      f32.gt
      select
      local.tee 7
      f32.store offset=4
      local.get 0
      local.get 6
      local.get 5
      local.get 5
      local.get 6
      f32.gt
      select
      local.tee 6
      f32.store
      local.get 6
      local.get 9
      f32.lt
      local.get 7
      local.get 8
      f32.lt
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 0
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=16 align=4
        local.get 0
        i32.const 0
        i32.store offset=48
        local.get 0
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=32 align=4
        return
      end
      local.get 3
      f32.const 0x0p+0 (;=0;)
      local.get 2
      local.get 2
      f32.sub
      local.get 3
      f32.mul
      local.tee 3
      local.get 3
      f32.eq
      local.tee 13
      select
      local.tee 3
      local.get 3
      f32.add
      local.set 4
      block  ;; label = @2
        local.get 9
        local.get 6
        f32.sub
        local.tee 10
        local.get 2
        f32.const 0x0p+0 (;=0;)
        local.get 13
        select
        local.tee 2
        local.get 2
        f32.add
        local.tee 11
        f32.lt
        local.get 4
        local.get 8
        local.get 7
        f32.sub
        local.tee 5
        f32.gt
        i32.or
        i32.eqz
        br_if 0 (;@2;)
        local.get 8
        f64.promote_f32
        local.get 7
        f64.promote_f32
        f64.sub
        f64.const 0x1p-1 (;=0.5;)
        f64.mul
        f32.demote_f64
        local.tee 12
        local.get 3
        local.get 5
        local.get 4
        f32.div
        local.tee 5
        local.get 10
        local.get 11
        f32.div
        local.tee 4
        local.get 4
        local.get 5
        f32.gt
        select
        local.tee 4
        f32.mul
        local.tee 5
        local.get 5
        local.get 12
        f32.gt
        select
        local.set 5
        local.get 9
        f64.promote_f32
        local.get 6
        f64.promote_f32
        f64.sub
        f64.const 0x1p-1 (;=0.5;)
        f64.mul
        f32.demote_f64
        local.tee 10
        local.get 2
        local.get 4
        f32.mul
        local.tee 4
        local.get 4
        local.get 10
        f32.gt
        select
        local.set 4
        local.get 2
        local.get 3
        f32.ne
        if  ;; label = @3
          local.get 5
          local.set 3
          local.get 4
          local.set 2
          br 1 (;@2;)
        end
        local.get 5
        local.get 4
        local.get 4
        local.get 5
        f32.gt
        select
        local.tee 3
        local.set 2
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          f32.const 0x0p+0 (;=0;)
          f32.le
          br_if 0 (;@3;)
          local.get 3
          f32.const 0x0p+0 (;=0;)
          f32.le
          br_if 0 (;@3;)
          local.get 0
          i32.const 3
          i32.store offset=48
          local.get 0
          local.get 3
          f32.store offset=44
          local.get 0
          local.get 2
          f32.store offset=40
          local.get 0
          local.get 3
          f32.store offset=36
          local.get 0
          local.get 2
          f32.store offset=32
          local.get 0
          local.get 3
          f32.store offset=28
          local.get 0
          local.get 2
          f32.store offset=24
          local.get 0
          local.get 3
          f32.store offset=20
          local.get 0
          local.get 2
          f32.store offset=16
          local.get 2
          local.get 9
          f64.promote_f32
          local.get 6
          f64.promote_f32
          f64.sub
          f64.const 0x1p-1 (;=0.5;)
          f64.mul
          f32.demote_f64
          f32.ge
          i32.eqz
          br_if 1 (;@2;)
          local.get 3
          local.get 8
          f64.promote_f32
          local.get 7
          f64.promote_f32
          f64.sub
          f64.const 0x1p-1 (;=0.5;)
          f64.mul
          f32.demote_f64
          f32.ge
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          i32.const 2
          i32.store offset=48
          return
        end
        local.get 1
        f32.load
        local.tee 2
        local.get 2
        f32.sub
        local.get 1
        f32.load offset=4
        local.tee 3
        f32.mul
        local.get 1
        f32.load offset=8
        local.tee 5
        f32.mul
        local.get 1
        f32.load offset=12
        local.tee 4
        f32.mul
        local.tee 6
        local.get 6
        f32.ne
        if  ;; label = @3
          br 2 (;@1;)
        end
        local.get 0
        local.get 4
        local.get 3
        local.get 3
        local.get 4
        f32.lt
        select
        local.tee 6
        f32.store offset=12
        local.get 0
        local.get 5
        local.get 2
        local.get 2
        local.get 5
        f32.lt
        select
        local.tee 7
        f32.store offset=8
        local.get 0
        local.get 4
        local.get 3
        local.get 3
        local.get 4
        f32.gt
        select
        local.tee 3
        f32.store offset=4
        local.get 0
        local.get 5
        local.get 2
        local.get 2
        local.get 5
        f32.gt
        select
        local.tee 2
        f32.store
        local.get 0
        i32.const 16
        i32.add
        local.set 1
        local.get 2
        local.get 7
        f32.lt
        local.get 3
        local.get 6
        f32.lt
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 1
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=4
          local.get 1
          i32.const 0
          i32.store offset=32
          local.get 1
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=16 align=4
          return
        end
        local.get 1
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=4
        local.get 1
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=16 align=4
        local.get 0
        i32.const 1
        i32.store offset=48
      end
      return
    end
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 0
    i32.const 0
    i32.store offset=48
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=32 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4)
  ;; Function 2130
  ;; Public source: SkM44::invert(SkM44*) const | src/core/SkM44.cpp | match: exact
  (func $fn_2130 (type 3) (param i32 i32) (result i32)
    (local i32 f32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 2
    global.set 0
    local.get 0
    local.get 2
    call $fn_3620
    local.tee 3
    f32.const 0x0p+0 (;=0;)
    f32.ne
    if  ;; label = @1
      local.get 1
      local.get 2
      v128.load
      v128.store align=4
      local.get 1
      local.get 2
      v128.load offset=48
      v128.store offset=48 align=4
      local.get 1
      local.get 2
      v128.load offset=32
      v128.store offset=32 align=4
      local.get 1
      local.get 2
      v128.load offset=16
      v128.store offset=16 align=4
    end
    local.get 2
    i32.const -64
    i32.sub
    global.set 0
    local.get 3
    f32.const 0x0p+0 (;=0;)
    f32.ne)
  ;; Function 2131
  ;; Direct call path from pencil_image_encode_to_bytes
  ;; Direct callers in the API: pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_2131 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=12
      local.tee 7
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=16
      local.tee 8
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 7
      i32.const 536870911
      i32.gt_u
      br_if 0 (;@1;)
      local.get 8
      i32.const 536870911
      i32.gt_u
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=4
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=8
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=20
      local.tee 7
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=24
      local.tee 8
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 7
      i32.const 536870911
      i32.gt_u
      br_if 0 (;@1;)
      local.get 8
      i32.const 536870911
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      local.get 3
      i32.store offset=32
      local.get 6
      local.get 2
      i32.store offset=28
      local.get 6
      i32.const 36
      i32.add
      local.set 2
      local.get 1
      i32.load
      local.tee 3
      if  ;; label = @2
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
      i64.load offset=4 align=4
      i64.store offset=4 align=4
      local.get 2
      local.set 3
      local.get 1
      i64.load offset=12 align=4
      local.set 10
      local.get 6
      local.get 5
      i32.store offset=60
      local.get 6
      local.get 4
      i32.store offset=56
      local.get 6
      local.get 10
      i64.store offset=48 align=4
      local.get 6
      i32.const 28
      i32.add
      local.get 0
      i32.load offset=20
      local.get 0
      i32.load offset=24
      call $via_image_encode_to_bytes_4901
      if  ;; label = @2
        local.get 0
        i32.load
        local.set 5
        local.get 0
        i32.const 8
        i32.add
        local.tee 1
        local.get 6
        i32.load offset=56
        local.get 6
        i32.load offset=60
        local.get 0
        i32.load offset=4
        call $via_image_encode_to_bytes_1209
        local.set 7
        local.get 6
        i64.load offset=48 align=4
        local.set 10
        local.get 6
        i32.const 8
        i32.add
        local.set 2
        local.get 1
        i32.load
        local.tee 4
        if  ;; label = @3
          local.get 4
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 2
        local.get 4
        i32.store
        local.get 2
        local.get 1
        i64.load offset=4 align=4
        i64.store offset=4 align=4
        local.get 2
        local.get 10
        i64.store offset=12 align=4
        local.get 3
        local.get 6
        i32.load offset=28
        local.get 6
        i32.load offset=32
        local.get 2
        local.get 5
        local.get 7
        i32.add
        local.get 0
        i32.load offset=4
        call $via_image_encode_to_bytes_1143
        local.set 9
        local.get 2
        call $fn_211
        drop
      end
      local.get 3
      call $fn_211
      drop
    end
    local.get 6
    i32.const -64
    i32.sub
    global.set 0
    local.get 9)
  ;; Function 2132
  (func $fn_2132 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const -16777216
    i32.and
    local.get 0
    i32.const 22
    i32.shr_u
    i32.const 1020
    i32.and
    i32.const 130240
    i32.add
    i32.load
    local.tee 1
    local.get 0
    i32.const 16
    i32.shr_u
    i32.const 255
    i32.and
    i32.mul
    i32.const 8388608
    i32.add
    i32.const 24
    i32.shr_u
    i32.or
    local.get 1
    local.get 0
    i32.const 255
    i32.and
    i32.mul
    i32.const 8388608
    i32.add
    i32.const 8
    i32.shr_u
    i32.const 16711680
    i32.and
    i32.or
    local.get 1
    local.get 0
    i32.const 8
    i32.shr_u
    i32.const 255
    i32.and
    i32.mul
    i32.const 8388608
    i32.add
    i32.const 16
    i32.shr_u
    i32.const 65280
    i32.and
    i32.or)
  ;; Function 2133
  (func $fn_2133 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    i32.const 2147483638
    local.get 1
    i32.sub
    local.get 2
    i32.ge_u
    if  ;; label = @1
      i32.const 2147483639
      local.set 8
      local.get 0
      i32.load
      local.get 0
      local.get 0
      i32.load8_s offset=11
      i32.const 0
      i32.lt_s
      select
      local.set 10
      local.get 1
      i32.const 1073741810
      i32.le_u
      if  ;; label = @2
        i32.const 11
        local.get 1
        local.get 2
        i32.add
        local.tee 2
        local.get 1
        i32.const 1
        i32.shl
        local.tee 8
        local.get 2
        local.get 8
        i32.gt_u
        select
        local.tee 2
        i32.const 7
        i32.or
        i32.const 1
        i32.add
        local.get 2
        i32.const 11
        i32.lt_u
        select
        local.set 8
      end
      local.get 8
      call $allocate_or_abort_207
      local.set 2
      block  ;; label = @2
        local.get 4
        i32.eqz
        local.tee 9
        br_if 0 (;@2;)
        local.get 9
        br_if 0 (;@2;)
        local.get 2
        local.get 10
        local.get 4
        memory.copy
      end
      block  ;; label = @2
        local.get 6
        i32.eqz
        local.tee 9
        br_if 0 (;@2;)
        local.get 9
        br_if 0 (;@2;)
        local.get 2
        local.get 4
        i32.add
        local.get 7
        local.get 6
        memory.copy
      end
      local.get 3
      local.get 4
      local.get 5
      i32.add
      local.tee 9
      i32.sub
      local.set 7
      block  ;; label = @2
        local.get 3
        local.get 9
        i32.eq
        br_if 0 (;@2;)
        local.get 7
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.get 4
        i32.add
        local.get 6
        i32.add
        local.get 4
        local.get 10
        i32.add
        local.get 5
        i32.add
        local.get 7
        memory.copy
      end
      local.get 1
      i32.const 10
      i32.ne
      if  ;; label = @2
        local.get 10
        call $free
      end
      local.get 0
      local.get 2
      i32.store
      local.get 0
      local.get 8
      i32.const -2147483648
      i32.or
      i32.store offset=8
      local.get 0
      local.get 4
      local.get 6
      i32.add
      local.get 7
      i32.add
      local.tee 0
      i32.store offset=4
      local.get 0
      local.get 2
      i32.add
      i32.const 0
      i32.store8
      return
    end
    call $fn_237
    unreachable)
  ;; Function 2134
  ;; Public source: std::__2::locale::classic() | match: likely
  (func $fn_2134 (type 19) (result i32)
    (local i32)
    i32.const 1872088
    i32.load8_u
    i32.eqz
    if  ;; label = @1
      i32.const 1871928
      i32.const 899784
      i32.store
      i32.const 1871932
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      i32.const 1872068
      i32.const 0
      i32.store8
      i32.const 1871940
      i32.const 30
      call $fn_5926
      local.tee 0
      i32.store
      i32.const 1871936
      local.get 0
      i32.store
      i32.const 1871944
      local.get 0
      i32.const 120
      i32.add
      i32.store
      i32.const 30
      call $fn_5927
      i32.const 1872072
      i32.const 79487
      call $fn_2142
      i32.const 1873356
      i32.const 902376
      i32.store
      i32.const 1871940
      i32.const 1871936
      i32.load
      i32.store
      i32.const 1873360
      i32.const 0
      i32.store
      i32.const 1873356
      i32.const 1871760
      call $fn_497
      call $fn_513
      i32.const 1873364
      i32.const 902408
      i32.store
      i32.const 1873368
      i32.const 0
      i32.store
      i32.const 1873364
      i32.const 1871768
      call $fn_497
      call $fn_513
      i32.const 1873372
      i32.const 899804
      i32.store
      i32.const 1873380
      i32.const 899856
      i32.store
      i32.const 1873384
      i32.const 0
      i32.store8
      i32.const 1873376
      i32.const 0
      i32.store
      i32.const 1873372
      i32.const 1872112
      call $fn_497
      call $fn_513
      i32.const 1873388
      i32.const 901320
      i32.store
      i32.const 1873392
      i32.const 0
      i32.store
      i32.const 1873388
      i32.const 1872104
      call $fn_497
      call $fn_513
      i32.const 1873396
      i32.const 901472
      i32.store
      i32.const 1873400
      i32.const 0
      i32.store
      i32.const 1873396
      i32.const 1872120
      call $fn_497
      call $fn_513
      i32.const 1873404
      i32.const 900888
      i32.store
      i32.const 1873408
      i32.const 0
      i32.store
      i32.const 1873412
      call $fn_478
      i32.store
      i32.const 1873404
      i32.const 1872128
      call $fn_497
      call $fn_513
      i32.const 1873416
      i32.const 901620
      i32.store
      i32.const 1873420
      i32.const 0
      i32.store
      i32.const 1873416
      i32.const 1872136
      call $fn_497
      call $fn_513
      i32.const 1873424
      i32.const 901852
      i32.store
      i32.const 1873428
      i32.const 0
      i32.store
      i32.const 1873424
      i32.const 1872152
      call $fn_497
      call $fn_513
      i32.const 1873432
      i32.const 901736
      i32.store
      i32.const 1873436
      i32.const 0
      i32.store
      i32.const 1873432
      i32.const 1872144
      call $fn_497
      call $fn_513
      i32.const 1873440
      i32.const 901968
      i32.store
      i32.const 1873444
      i32.const 0
      i32.store
      i32.const 1873440
      i32.const 1872160
      call $fn_497
      call $fn_513
      i32.const 1873460
      i64.const 0
      i64.store align=4
      i32.const 1873456
      i32.const 11310
      i32.store16
      i32.const 1873448
      i32.const 900936
      i32.store
      i32.const 1873452
      i32.const 0
      i32.store
      i32.const 1873468
      i32.const 0
      i32.store
      i32.const 1873448
      i32.const 1872168
      call $fn_497
      call $fn_513
      i32.const 1873488
      i64.const 0
      i64.store align=4
      i32.const 1873484
      i32.const 44
      i32.store
      i32.const 1873472
      i32.const 900976
      i32.store
      i32.const 1873476
      i64.const 197568495616
      i64.store align=4
      i32.const 1873496
      i32.const 0
      i32.store
      i32.const 1873472
      i32.const 1872176
      call $fn_497
      call $fn_513
      i32.const 1873500
      i32.const 902440
      i32.store
      i32.const 1873504
      i32.const 0
      i32.store
      i32.const 1873500
      i32.const 1871776
      call $fn_497
      call $fn_513
      i32.const 1873508
      i32.const 902688
      i32.store
      i32.const 1873512
      i32.const 0
      i32.store
      i32.const 1873508
      i32.const 1871784
      call $fn_497
      call $fn_513
      i32.const 1873516
      i32.const 902900
      i32.store
      i32.const 1873520
      i32.const 0
      i32.store
      i32.const 1873516
      i32.const 1871792
      call $fn_497
      call $fn_513
      i32.const 1873524
      i32.const 903136
      i32.store
      i32.const 1873528
      i32.const 0
      i32.store
      i32.const 1873524
      i32.const 1871800
      call $fn_497
      call $fn_513
      i32.const 1873532
      i32.const 904132
      i32.store
      i32.const 1873536
      i32.const 0
      i32.store
      i32.const 1873532
      i32.const 1871840
      call $fn_497
      call $fn_513
      i32.const 1873540
      i32.const 904280
      i32.store
      i32.const 1873544
      i32.const 0
      i32.store
      i32.const 1873540
      i32.const 1871848
      call $fn_497
      call $fn_513
      i32.const 1873548
      i32.const 904396
      i32.store
      i32.const 1873552
      i32.const 0
      i32.store
      i32.const 1873548
      i32.const 1871856
      call $fn_497
      call $fn_513
      i32.const 1873556
      i32.const 904512
      i32.store
      i32.const 1873560
      i32.const 0
      i32.store
      i32.const 1873556
      i32.const 1871864
      call $fn_497
      call $fn_513
      i32.const 1873564
      i32.const 904628
      i32.store
      i32.const 1873568
      i32.const 0
      i32.store
      i32.const 1873564
      i32.const 1871872
      call $fn_497
      call $fn_513
      i32.const 1873572
      i32.const 904796
      i32.store
      i32.const 1873576
      i32.const 0
      i32.store
      i32.const 1873572
      i32.const 1871880
      call $fn_497
      call $fn_513
      i32.const 1873580
      i32.const 904964
      i32.store
      i32.const 1873584
      i32.const 0
      i32.store
      i32.const 1873580
      i32.const 1871888
      call $fn_497
      call $fn_513
      i32.const 1873588
      i32.const 905132
      i32.store
      i32.const 1873592
      i32.const 0
      i32.store
      i32.const 1873588
      i32.const 1871896
      call $fn_497
      call $fn_513
      i32.const 1873604
      i32.const 903384
      i32.store
      i32.const 1873596
      i32.const 903336
      i32.store
      i32.const 1873600
      i32.const 0
      i32.store
      i32.const 1873596
      i32.const 1871808
      call $fn_497
      call $fn_513
      i32.const 1873616
      i32.const 903652
      i32.store
      i32.const 1873608
      i32.const 903604
      i32.store
      i32.const 1873612
      i32.const 0
      i32.store
      i32.const 1873608
      i32.const 1871816
      call $fn_497
      call $fn_513
      i32.const 1873620
      i32.const 901264
      i32.store
      i32.const 1873624
      i32.const 0
      i32.store
      call $fn_478
      local.set 0
      i32.const 1873620
      i32.const 903844
      i32.store
      i32.const 1873628
      local.get 0
      i32.store
      i32.const 1873620
      i32.const 1871824
      call $fn_497
      call $fn_513
      i32.const 1873632
      i32.const 901264
      i32.store
      i32.const 1873636
      i32.const 0
      i32.store
      call $fn_478
      local.set 0
      i32.const 1873632
      i32.const 904004
      i32.store
      i32.const 1873640
      local.get 0
      i32.store
      i32.const 1873632
      i32.const 1871832
      call $fn_497
      call $fn_513
      i32.const 1873644
      i32.const 905300
      i32.store
      i32.const 1873648
      i32.const 0
      i32.store
      i32.const 1873644
      i32.const 1871904
      call $fn_497
      call $fn_513
      i32.const 1873652
      i32.const 905420
      i32.store
      i32.const 1873656
      i32.const 0
      i32.store
      i32.const 1873652
      i32.const 1871912
      call $fn_497
      call $fn_513
      i32.const 1872088
      i32.const 1
      i32.store8
      i32.const 1872084
      i32.const 1871928
      i32.store
    end
    i32.const 1872084)
  ;; Function 2135
  ;; Initial table slot: 9153, 9161, 9169, 9177, 9185
  (func $fn_2135 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    local.get 4
    local.get 2
    i32.store
    i32.const 3)
  ;; Function 2136
  ;; Public source: SkPathRawShapes::RRect::RRect(SkRRect const&, SkPathDirection, unsigned int) | src/core/SkPathRawShapes.cpp | match: exact
  (func $fn_2136 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 i64 i64)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 0
    i64.const 0
    i64.store offset=32 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=48
            br_table 0 (;@4;) 0 (;@4;) 1 (;@3;) 2 (;@2;)
          end
          local.get 0
          local.get 0
          i32.const 52
          i32.add
          i32.const 13
          local.get 1
          local.get 2
          local.get 3
          i32.const 1
          i32.add
          i32.const 1
          i32.shr_u
          call $fn_6013
          br 2 (;@1;)
        end
        local.get 0
        local.get 0
        i32.const 52
        i32.add
        i32.const 13
        local.get 1
        local.get 2
        local.get 3
        i32.const 1
        i32.shr_u
        call $fn_5956
        br 1 (;@1;)
      end
      local.get 0
      i32.const 4
      i32.store offset=20
      local.get 0
      i32.const 126432
      i32.store offset=16
      local.get 0
      local.get 0
      i32.const 52
      i32.add
      local.tee 11
      i32.store
      local.get 0
      i32.const 10
      i32.const 9
      local.get 2
      i32.eqz
      local.get 3
      i32.xor
      i32.const 1
      i32.and
      local.tee 7
      select
      i32.store offset=12
      local.get 0
      i32.const 126457
      i32.const 126448
      local.get 7
      select
      i32.store offset=8
      local.get 0
      i32.const 13
      i32.const 12
      local.get 7
      select
      i32.store offset=4
      local.get 0
      local.get 1
      v128.load align=4
      v128.store offset=24 align=4
      local.get 0
      i32.const 0
      i32.store8 offset=40
      local.get 2
      local.set 5
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            br_table 2 (;@2;) 1 (;@3;) 0 (;@4;)
          end
          unreachable
        end
        i32.const 1
        local.set 5
      end
      local.get 0
      i32.const 5
      i32.store8 offset=48
      local.get 0
      local.get 5
      i32.store offset=44
      local.get 1
      f32.load offset=12
      local.set 13
      local.get 1
      f32.load offset=8
      local.set 14
      local.get 1
      f32.load offset=16
      local.set 12
      local.get 1
      f32.load
      local.set 15
      local.get 4
      local.get 1
      f32.load offset=4
      local.tee 16
      f32.store offset=44
      local.get 4
      local.get 15
      local.get 12
      f32.add
      f32.store offset=40
      local.get 1
      f32.load offset=24
      local.set 12
      local.get 4
      local.get 16
      f32.store offset=52
      local.get 4
      local.get 14
      local.get 12
      f32.sub
      f32.store offset=48
      local.get 1
      f32.load offset=28
      local.set 12
      local.get 4
      local.get 14
      f32.store offset=56
      local.get 4
      local.get 16
      local.get 12
      f32.add
      f32.store offset=60
      local.get 1
      f32.load offset=36
      local.set 12
      local.get 4
      local.get 14
      f32.store offset=64
      local.get 4
      local.get 13
      local.get 12
      f32.sub
      f32.store offset=68
      local.get 1
      f32.load offset=32
      local.set 12
      local.get 4
      local.get 13
      f32.store offset=76
      local.get 4
      local.get 14
      local.get 12
      f32.sub
      f32.store offset=72
      local.get 1
      f32.load offset=40
      local.set 12
      local.get 4
      local.get 13
      f32.store offset=84
      local.get 4
      local.get 15
      local.get 12
      f32.add
      f32.store offset=80
      local.get 1
      f32.load offset=44
      local.set 12
      local.get 4
      local.get 15
      f32.store offset=88
      local.get 4
      local.get 13
      local.get 12
      f32.sub
      f32.store offset=92
      local.get 1
      f32.load offset=20
      local.set 12
      local.get 4
      local.get 15
      f32.store offset=96
      local.get 4
      local.get 16
      local.get 12
      f32.add
      f32.store offset=100
      local.get 4
      local.get 13
      f32.store offset=28
      local.get 4
      local.get 15
      f32.store offset=24
      local.get 4
      local.get 13
      f32.store offset=20
      local.get 4
      local.get 14
      f32.store offset=16
      local.get 4
      local.get 16
      f32.store offset=12
      local.get 4
      local.get 14
      f32.store offset=8
      local.get 4
      local.get 16
      f32.store offset=4
      local.get 4
      local.get 15
      f32.store
      local.get 0
      local.get 4
      i32.const 40
      i32.add
      local.tee 6
      local.get 3
      i32.const 7
      i32.and
      i32.const 3
      i32.shl
      i32.add
      i64.load align=4
      i64.store offset=52 align=4
      i32.const 3
      i32.const 1
      local.get 2
      select
      local.set 1
      i32.const 7
      i32.const 1
      local.get 2
      select
      local.set 5
      local.get 3
      i32.const 1
      i32.shr_u
      local.get 2
      i32.const 0
      i32.ne
      i32.add
      local.set 9
      i32.const 6
      i32.const 2
      local.get 2
      select
      local.tee 2
      local.get 3
      i32.add
      local.tee 8
      i32.const 7
      i32.and
      i32.const 3
      i32.shl
      local.get 6
      i32.add
      local.set 10
      block (result i32)  ;; label = @2
        local.get 7
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 4
          local.get 1
          local.get 9
          i32.add
          local.tee 7
          i32.const 3
          i32.and
          i32.const 3
          i32.shl
          i32.add
          i64.load align=4
          i64.store offset=60 align=4
          local.get 0
          local.get 3
          local.get 5
          i32.add
          i32.const 7
          i32.and
          i32.const 3
          i32.shl
          local.get 6
          i32.add
          i64.load align=4
          i64.store offset=68 align=4
          local.get 0
          local.get 10
          i64.load align=4
          i64.store offset=76 align=4
          local.get 0
          local.get 4
          local.get 1
          local.get 7
          i32.add
          i32.const 3
          i32.and
          local.tee 7
          i32.const 3
          i32.shl
          i32.add
          i64.load align=4
          i64.store offset=84 align=4
          local.get 0
          local.get 5
          local.get 8
          i32.add
          i32.const 7
          i32.and
          i32.const 3
          i32.shl
          local.get 6
          i32.add
          i64.load align=4
          i64.store offset=92 align=4
          local.get 0
          local.get 2
          local.get 8
          i32.add
          local.tee 3
          i32.const 7
          i32.and
          i32.const 3
          i32.shl
          local.get 6
          i32.add
          i64.load align=4
          i64.store offset=100 align=4
          local.get 0
          local.get 4
          local.get 1
          local.get 7
          i32.add
          local.tee 8
          i32.const 3
          i32.and
          i32.const 3
          i32.shl
          i32.add
          i64.load align=4
          i64.store offset=108 align=4
          local.get 0
          local.get 3
          local.get 5
          i32.add
          i32.const 7
          i32.and
          i32.const 3
          i32.shl
          local.get 6
          i32.add
          i64.load align=4
          i64.store offset=116 align=4
          local.get 2
          local.get 3
          i32.add
          local.tee 3
          local.get 5
          i32.add
          local.set 2
          local.get 4
          local.get 1
          local.get 8
          i32.add
          i32.const 3
          i32.and
          i32.const 3
          i32.shl
          i32.add
          i64.load align=4
          local.set 17
          local.get 4
          i32.const 40
          i32.add
          local.get 3
          i32.const 7
          i32.and
          i32.const 3
          i32.shl
          i32.add
          i64.load align=4
          local.set 18
          i32.const 88
          br 1 (;@2;)
        end
        local.get 0
        local.get 4
        i32.const 40
        i32.add
        local.tee 6
        local.get 3
        local.get 5
        i32.add
        i32.const 7
        i32.and
        i32.const 3
        i32.shl
        i32.add
        i64.load align=4
        i64.store offset=60 align=4
        local.get 0
        local.get 4
        local.get 1
        local.get 9
        i32.add
        local.tee 3
        i32.const 3
        i32.and
        i32.const 3
        i32.shl
        i32.add
        i64.load align=4
        i64.store offset=68 align=4
        local.get 0
        local.get 10
        i64.load align=4
        i64.store offset=76 align=4
        local.get 0
        local.get 5
        local.get 8
        i32.add
        i32.const 7
        i32.and
        i32.const 3
        i32.shl
        local.get 6
        i32.add
        i64.load align=4
        i64.store offset=84 align=4
        local.get 0
        local.get 4
        local.get 1
        local.get 3
        i32.add
        local.tee 7
        i32.const 3
        i32.and
        i32.const 3
        i32.shl
        i32.add
        i64.load align=4
        i64.store offset=92 align=4
        local.get 0
        local.get 2
        local.get 8
        i32.add
        local.tee 3
        i32.const 7
        i32.and
        i32.const 3
        i32.shl
        local.get 6
        i32.add
        i64.load align=4
        i64.store offset=100 align=4
        local.get 0
        local.get 3
        local.get 5
        i32.add
        i32.const 7
        i32.and
        i32.const 3
        i32.shl
        local.get 6
        i32.add
        i64.load align=4
        i64.store offset=108 align=4
        local.get 0
        local.get 4
        local.get 1
        local.get 7
        i32.add
        local.tee 8
        i32.const 3
        i32.and
        i32.const 3
        i32.shl
        i32.add
        i64.load align=4
        i64.store offset=116 align=4
        local.get 2
        local.get 3
        i32.add
        local.tee 3
        local.get 5
        i32.add
        i32.const 7
        i32.and
        i32.const 3
        i32.shl
        local.get 6
        i32.add
        i64.load align=4
        local.set 17
        local.get 3
        i32.const 7
        i32.and
        i32.const 3
        i32.shl
        local.get 6
        i32.add
        i64.load align=4
        local.set 18
        local.get 0
        local.get 4
        local.get 1
        local.get 8
        i32.add
        i32.const 3
        i32.and
        i32.const 3
        i32.shl
        i32.add
        i64.load align=4
        i64.store offset=140 align=4
        local.get 2
        local.get 3
        i32.add
        local.set 2
        i32.const 96
      end
      local.get 0
      local.get 17
      i64.store offset=132 align=4
      local.get 0
      local.get 18
      i64.store offset=124 align=4
      local.get 11
      i32.add
      local.get 4
      i32.const 40
      i32.add
      local.get 2
      i32.const 7
      i32.and
      i32.const 3
      i32.shl
      i32.add
      i64.load align=4
      i64.store align=4
    end
    local.get 4
    i32.const 112
    i32.add
    global.set 0
    local.get 0)
  ;; Function 2137
  ;; Public source: std::__2::basic_string<wchar_t, std::__2::char_traits<wchar_t>, std::__2::allocator<wchar_t>>::__move_assign[abi:nqn230103](std::__2::basic_string<wchar_t, std::__2::char_traits<wchar_t>, std::__2::allocator<wchar_t>>&, std::__2::integral_constant<bool, true>) | match: likely
  (func $fn_2137 (type 2) (param i32 i32)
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
    local.get 0
    local.get 1
    i32.load offset=8
    i32.store offset=8
    local.get 0
    local.get 1
    i64.load align=4
    i64.store align=4
    local.get 1
    i32.const 0
    i32.store8 offset=11
    local.get 1
    i32.const 0
    i32.store)
  ;; Function 2138
  (func $fn_2138 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 1
    i32.const 999999
    i32.le_u
    if  ;; label = @1
      local.get 1
      i32.const 9999
      i32.le_u
      if  ;; label = @2
        local.get 1
        i32.const 99
        i32.le_u
        if  ;; label = @3
          local.get 1
          i32.const 9
          i32.le_u
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.const 48
            i32.or
            i32.store8
            local.get 0
            i32.const 1
            i32.add
            return
          end
          local.get 0
          local.get 1
          i32.const 1
          i32.shl
          i32.load16_u offset=907744
          i32.store16 align=1
          local.get 0
          i32.const 2
          i32.add
          return
        end
        local.get 1
        i32.const 999
        i32.le_u
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.const 65535
          i32.and
          i32.const 100
          i32.div_u
          local.tee 2
          i32.const 48
          i32.or
          i32.store8
          local.get 0
          local.get 2
          i32.const -100
          i32.mul
          local.get 1
          i32.add
          i32.const 65535
          i32.and
          i32.const 1
          i32.shl
          i32.load16_u offset=907744
          i32.store16 offset=1 align=1
          local.get 0
          i32.const 3
          i32.add
          return
        end
        local.get 0
        local.get 1
        call $fn_3633
        return
      end
      local.get 1
      i32.const 99999
      i32.le_u
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 10000
        i32.div_u
        local.tee 2
        i32.const 48
        i32.or
        i32.store8
        local.get 0
        i32.const 1
        i32.add
        local.get 2
        i32.const -10000
        i32.mul
        local.get 1
        i32.add
        call $fn_3633
        return
      end
      local.get 0
      local.get 1
      call $fn_3632
      return
    end
    local.get 1
    i32.const 99999999
    i32.le_u
    if  ;; label = @1
      local.get 1
      i32.const 9999999
      i32.le_u
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 1000000
        i32.div_u
        local.tee 2
        i32.const 48
        i32.add
        i32.store8
        local.get 0
        i32.const 1
        i32.add
        local.get 2
        i32.const -1000000
        i32.mul
        local.get 1
        i32.add
        call $fn_3632
        return
      end
      local.get 0
      local.get 1
      call $fn_2693
      return
    end
    local.get 1
    i32.const 100000000
    i32.div_u
    local.set 2
    local.get 1
    i32.const 999999999
    i32.le_u
    if  ;; label = @1
      local.get 0
      local.get 2
      i32.const 48
      i32.or
      i32.store8
      local.get 0
      i32.const 1
      i32.add
      local.get 2
      i32.const -100000000
      i32.mul
      local.get 1
      i32.add
      call $fn_2693
      return
    end
    local.get 0
    local.get 2
    i32.const 1
    i32.shl
    i32.load16_u offset=907744
    i32.store16 align=1
    local.get 0
    i32.const 2
    i32.add
    local.get 2
    i32.const -100000000
    i32.mul
    local.get 1
    i32.add
    call $fn_2693)
  ;; Function 2139
  (func $fn_2139 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 1
    i32.store offset=12
    local.get 1
    i32.const 1871928
    i32.ne
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.add
      i32.store offset=4
    end
    local.get 2
    local.get 3
    i32.const 12
    i32.add
    i32.const 1872176
    call $fn_350
    local.tee 2
    local.get 2
    i32.load
    i32.load offset=16
    call_indirect (type 1)
    i32.store
    local.get 0
    local.get 2
    local.get 2
    i32.load
    i32.load offset=20
    call_indirect (type 2)
    block  ;; label = @1
      local.get 1
      i32.const 1871928
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load offset=4
      local.tee 0
      i32.const 1
      i32.sub
      i32.store offset=4
      local.get 0
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2140
  ;; Public source: std::__2::__num_get<wchar_t>::__do_widen(std::__2::ios_base&, wchar_t*) const | match: likely
  (func $fn_2140 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 0
    i32.store offset=12
    local.get 0
    i32.const 1871928
    i32.ne
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load offset=4
      i32.const 1
      i32.add
      i32.store offset=4
    end
    local.get 2
    i32.const 12
    i32.add
    i32.const 1872104
    call $fn_350
    local.tee 3
    i32.const 899536
    i32.const 899562
    local.get 1
    local.get 3
    i32.load
    i32.load offset=48
    call_indirect (type 8)
    drop
    block  ;; label = @1
      local.get 0
      i32.const 1871928
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load offset=4
      local.tee 3
      i32.const 1
      i32.sub
      i32.store offset=4
      local.get 3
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
    global.set 0
    local.get 1)
  ;; Function 2141
  (func $fn_2141 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 1
    i32.store offset=12
    local.get 1
    i32.const 1871928
    i32.ne
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.add
      i32.store offset=4
    end
    local.get 2
    local.get 3
    i32.const 12
    i32.add
    i32.const 1872168
    call $fn_350
    local.tee 2
    local.get 2
    i32.load
    i32.load offset=16
    call_indirect (type 1)
    i32.store8
    local.get 0
    local.get 2
    local.get 2
    i32.load
    i32.load offset=20
    call_indirect (type 2)
    block  ;; label = @1
      local.get 1
      i32.const 1871928
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load offset=4
      local.tee 0
      i32.const 1
      i32.sub
      i32.store offset=4
      local.get 0
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2142
  (func $fn_2142 (type 2) (param i32 i32)
    (local i32 i32 i32)
    local.get 1
    call $fn_218
    local.tee 2
    i32.const 2147483639
    i32.lt_u
    if  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.const 11
          i32.ge_u
          if  ;; label = @4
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
            br 1 (;@3;)
          end
          local.get 0
          local.get 2
          i32.store8 offset=11
          local.get 0
          local.set 3
          local.get 2
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 1
        local.get 2
        memory.copy
      end
      local.get 2
      local.get 3
      i32.add
      i32.const 0
      i32.store8
      return
    end
    call $fn_237
    unreachable)
  ;; Function 2143
  ;; Public source: __vfprintf_internal | match: close
  (func $fn_2143 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 208
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 2
    i32.store offset=204
    local.get 5
    i32.const 160
    i32.add
    local.tee 2
    i32.const 0
    i32.const 40
    memory.fill
    local.get 5
    local.get 5
    i32.load offset=204
    i32.store offset=200
    i32.const 0
    local.get 1
    local.get 5
    i32.const 200
    i32.add
    local.get 5
    i32.const 80
    i32.add
    local.get 2
    local.get 3
    local.get 4
    call $fn_5996
    i32.const 0
    i32.lt_s
    if (result i32)  ;; label = @1
      i32.const -1
    else
      local.get 0
      local.get 0
      i32.load
      local.tee 7
      i32.const -33
      i32.and
      i32.store
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=48
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.const 80
              i32.store offset=48
              local.get 0
              i32.const 0
              i32.store offset=28
              local.get 0
              i64.const 0
              i64.store offset=16
              local.get 0
              i32.load offset=44
              local.set 6
              local.get 0
              local.get 5
              i32.store offset=44
              br 1 (;@4;)
            end
            local.get 0
            i32.load offset=16
            br_if 1 (;@3;)
          end
          i32.const -1
          local.get 0
          call $fn_3673
          br_if 1 (;@2;)
          drop
        end
        local.get 0
        local.get 1
        local.get 5
        i32.const 200
        i32.add
        local.get 5
        i32.const 80
        i32.add
        local.get 5
        i32.const 160
        i32.add
        local.get 3
        local.get 4
        call $fn_5996
      end
      local.set 2
      local.get 6
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.const 0
        local.get 0
        i32.load offset=36
        call_indirect (type 5)
        drop
        local.get 0
        i32.const 0
        i32.store offset=48
        local.get 0
        local.get 6
        i32.store offset=44
        local.get 0
        i32.const 0
        i32.store offset=28
        local.get 0
        i32.load offset=20
        local.set 1
        local.get 0
        i64.const 0
        i64.store offset=16
        local.get 2
        i32.const -1
        local.get 1
        select
        local.set 2
      end
      local.get 0
      local.get 0
      i32.load
      local.tee 0
      local.get 7
      i32.const 32
      i32.and
      i32.or
      i32.store
      i32.const -1
      local.get 2
      local.get 0
      i32.const 32
      i32.and
      select
    end
    local.get 5
    i32.const 208
    i32.add
    global.set 0)
  ;; Function 2144
  (func $fn_2144 (type 3) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    i32.const 10
    i64.const 4294967295
    call $fn_1401
    i32.wrap_i64)
  ;; Function 2145
  ;; Public source: strcspn | match: exact
  ;; Direct call path from pencil_make_webgl_gr_context
  (func $via_make_webgl_gr_context_2145 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load8_s
        local.tee 2
        if  ;; label = @3
          local.get 1
          i32.load8_u offset=1
          br_if 1 (;@2;)
        end
        local.get 0
        local.get 2
        call $fn_3656
        local.set 1
        br 1 (;@1;)
      end
      local.get 3
      i32.const 0
      i32.const 32
      call $fn_1404
      local.get 1
      i32.load8_u
      local.tee 2
      if  ;; label = @2
        loop  ;; label = @3
          local.get 3
          local.get 2
          i32.const 3
          i32.shr_u
          i32.const 28
          i32.and
          i32.add
          local.tee 4
          local.get 4
          i32.load
          i32.const 1
          local.get 2
          i32.shl
          i32.or
          i32.store
          local.get 1
          i32.load8_u offset=1
          local.set 2
          local.get 1
          i32.const 1
          i32.add
          local.set 1
          local.get 2
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.tee 1
      i32.load8_u
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 3
        local.get 2
        i32.const 3
        i32.shr_u
        i32.const 28
        i32.and
        i32.add
        i32.load
        local.get 2
        i32.shr_u
        i32.const 1
        i32.and
        br_if 1 (;@1;)
        local.get 1
        i32.load8_u offset=1
        local.set 2
        local.get 1
        i32.const 1
        i32.add
        local.set 1
        local.get 2
        br_if 0 (;@2;)
      end
    end
    local.get 3
    i32.const 32
    i32.add
    global.set 0
    local.get 1
    local.get 0
    i32.sub)
  ;; Function 2146
  ;; Public source: strcat | match: exact
  (func $fn_2146 (type 3) (param i32 i32) (result i32)
    local.get 0
    call $fn_218
    local.get 0
    i32.add
    local.get 1
    call $fn_443
    drop
    local.get 0)
  ;; Function 2147
  ;; Public source: nextafterf | match: exact
  (func $fn_2147 (type 83) (param f32 f32) (result f32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.reinterpret_f32
      i32.const 2147483647
      i32.and
      i32.const 2139095040
      i32.le_u
      if  ;; label = @2
        local.get 1
        i32.reinterpret_f32
        i32.const 2147483647
        i32.and
        i32.const 2139095041
        i32.lt_u
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 1
      f32.add
      return
    end
    local.get 0
    i32.reinterpret_f32
    local.tee 2
    local.get 1
    i32.reinterpret_f32
    local.tee 3
    i32.ne
    if (result f32)  ;; label = @1
      local.get 3
      i32.const 2147483647
      i32.and
      local.set 4
      local.get 2
      i32.const 2147483647
      i32.and
      local.tee 5
      i32.eqz
      if  ;; label = @2
        f32.const 0x1.p-149 (;=1.4013e-45;)
        local.get 1
        f32.copysign
        local.get 1
        local.get 4
        select
        return
      end
      local.get 2
      local.get 3
      i32.xor
      i32.const 0
      i32.ge_s
      local.get 4
      local.get 5
      i32.ge_u
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 1
        i32.sub
        f32.reinterpret_i32
        return
      end
      local.get 2
      i32.const 1
      i32.add
      f32.reinterpret_i32
    else
      local.get 1
    end)
  ;; Function 2148
  ;; Public source: fseek | match: exact
  (func $fn_2148 (type 4) (param i32 i32 i32)
    (local i64)
    local.get 1
    i64.extend_i32_s
    local.set 3
    block  ;; label = @1
      local.get 2
      i32.const 3
      i32.ge_u
      if  ;; label = @2
        i32.const 1870720
        i32.const 28
        i32.store
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 2
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=8
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 1
        local.get 0
        i32.load offset=4
        i32.sub
        i64.extend_i32_s
        i64.sub
        local.set 3
      end
      local.get 0
      i32.load offset=20
      local.get 0
      i32.load offset=28
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.const 0
        local.get 0
        i32.load offset=36
        call_indirect (type 5)
        drop
        local.get 0
        i32.load offset=20
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      i32.const 0
      i32.store offset=28
      local.get 0
      i64.const 0
      i64.store offset=16
      local.get 0
      local.get 3
      local.get 2
      local.get 0
      i32.load offset=40
      call_indirect (type 94)
      i64.const 0
      i64.lt_s
      br_if 0 (;@1;)
      local.get 0
      i64.const 0
      i64.store offset=4 align=4
      local.get 0
      local.get 0
      i32.load
      i32.const -17
      i32.and
      i32.store
    end)
  ;; Function 2149
  ;; Public source: fflush | match: likely
  (func $fn_2149 (type 1) (param i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      if  ;; label = @2
        i32.const 1871332
        i32.load
        local.tee 0
        if  ;; label = @3
          local.get 0
          call $fn_2149
          local.set 1
        end
        i32.const 1853144
        i32.load
        local.tee 0
        if  ;; label = @3
          local.get 0
          call $fn_2149
          local.get 1
          i32.or
          local.set 1
        end
        i32.const 1871400
        i32.load
        local.tee 0
        i32.eqz
        br_if 1 (;@1;)
        loop  ;; label = @3
          local.get 0
          i32.load offset=20
          local.get 0
          i32.load offset=28
          i32.ne
          if  ;; label = @4
            local.get 0
            call $fn_2149
            local.get 1
            i32.or
            local.set 1
          end
          local.get 0
          i32.load offset=56
          local.tee 0
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=20
        local.get 0
        i32.load offset=28
        i32.eq
        br_if 0 (;@2;)
        local.get 0
        i32.const 0
        i32.const 0
        local.get 0
        i32.load offset=36
        call_indirect (type 5)
        drop
        local.get 0
        i32.load offset=20
        br_if 0 (;@2;)
        i32.const -1
        return
      end
      local.get 0
      i32.load offset=4
      local.tee 1
      local.get 0
      i32.load offset=8
      local.tee 2
      i32.ne
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        i32.sub
        i64.extend_i32_s
        i32.const 1
        local.get 0
        i32.load offset=40
        call_indirect (type 94)
        drop
      end
      i32.const 0
      local.set 1
      local.get 0
      i32.const 0
      i32.store offset=28
      local.get 0
      i64.const 0
      i64.store offset=16
      local.get 0
      i64.const 0
      i64.store offset=4 align=4
    end
    local.get 1)
  ;; Function 2150
  ;; Public source: expm1 | match: close
  (func $fn_2150 (type 53) (param f64) (result f64)
    (local i32 f64 f64 f64 f64 i64)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block (result f64)  ;; label = @4
            block  ;; label = @5
              local.get 0
              i64.reinterpret_f64
              local.tee 6
              i64.const 32
              i64.shr_u
              i32.wrap_i64
              i32.const 2147483647
              i32.and
              local.tee 1
              i32.const 1078159482
              i32.ge_u
              if  ;; label = @6
                local.get 6
                i64.const 9223372036854775807
                i64.and
                i64.const 9218868437227405312
                i64.gt_u
                br_if 5 (;@1;)
                local.get 6
                i64.const 0
                i64.lt_s
                if  ;; label = @7
                  f64.const -0x1p+0 (;=-1;)
                  return
                end
                local.get 0
                f64.const 0x1.62e42fefa39efp+9 (;=709.783;)
                f64.gt
                i32.eqz
                br_if 1 (;@5;)
                local.get 0
                f64.const 0x1p+1023 (;=8.98847e+307;)
                f64.mul
                return
              end
              local.get 1
              i32.const 1071001155
              i32.lt_u
              br_if 2 (;@3;)
              local.get 1
              i32.const 1072734897
              i32.gt_u
              br_if 0 (;@5;)
              local.get 6
              i64.const 0
              i64.ge_s
              if  ;; label = @6
                i32.const 1
                local.set 1
                f64.const 0x1.a39ef35793c76p-33 (;=1.90821e-10;)
                local.set 2
                local.get 0
                f64.const -0x1.62e42feep-1 (;=-0.693147;)
                f64.add
                br 2 (;@4;)
              end
              i32.const -1
              local.set 1
              f64.const -0x1.a39ef35793c76p-33 (;=-1.90821e-10;)
              local.set 2
              local.get 0
              f64.const 0x1.62e42feep-1 (;=0.693147;)
              f64.add
              br 1 (;@4;)
            end
            local.get 0
            f64.const 0x1.71547652b82fep+0 (;=1.4427;)
            f64.mul
            f64.const 0x1p-1 (;=0.5;)
            local.get 0
            f64.copysign
            f64.add
            i32.trunc_sat_f64_s
            local.tee 1
            f64.convert_i32_s
            local.tee 3
            f64.const 0x1.a39ef35793c76p-33 (;=1.90821e-10;)
            f64.mul
            local.set 2
            local.get 0
            local.get 3
            f64.const -0x1.62e42feep-1 (;=-0.693147;)
            f64.mul
            f64.add
          end
          local.tee 0
          local.get 0
          local.get 2
          f64.sub
          local.tee 0
          f64.sub
          local.get 2
          f64.sub
          local.set 2
          br 1 (;@2;)
        end
        local.get 1
        i32.const 1016070144
        i32.lt_u
        br_if 1 (;@1;)
        i32.const 0
        local.set 1
      end
      local.get 0
      local.get 0
      f64.const 0x1p-1 (;=0.5;)
      f64.mul
      local.tee 4
      f64.mul
      local.tee 3
      local.get 3
      local.get 3
      local.get 3
      local.get 3
      local.get 3
      f64.const -0x1.afdb76e09c32dp-23 (;=-2.01099e-07;)
      f64.mul
      f64.const 0x1.0cfca86e65239p-18 (;=4.00822e-06;)
      f64.add
      f64.mul
      f64.const -0x1.4ce199eaadbb7p-14 (;=-7.93651e-05;)
      f64.add
      f64.mul
      f64.const 0x1.a01a019fe5585p-10 (;=0.0015873;)
      f64.add
      f64.mul
      f64.const -0x1.11111111110f4p-5 (;=-0.0333333;)
      f64.add
      f64.mul
      f64.const 0x1p+0 (;=1;)
      f64.add
      local.tee 5
      f64.const 0x1.8p+1 (;=3;)
      local.get 5
      local.get 4
      f64.mul
      f64.sub
      local.tee 4
      f64.sub
      f64.const 0x1.8p+2 (;=6;)
      local.get 0
      local.get 4
      f64.mul
      f64.sub
      f64.div
      f64.mul
      local.set 4
      local.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 0
        local.get 4
        f64.mul
        local.get 3
        f64.sub
        f64.sub
        return
      end
      local.get 0
      local.get 4
      local.get 2
      f64.sub
      f64.mul
      local.get 2
      f64.sub
      local.get 3
      f64.sub
      local.set 2
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.const 1
            i32.add
            br_table 0 (;@4;) 2 (;@2;) 1 (;@3;) 2 (;@2;)
          end
          local.get 0
          local.get 2
          f64.sub
          f64.const 0x1p-1 (;=0.5;)
          f64.mul
          f64.const -0x1p-1 (;=-0.5;)
          f64.add
          return
        end
        local.get 0
        f64.const -0x1p-2 (;=-0.25;)
        f64.lt
        if  ;; label = @3
          local.get 2
          local.get 0
          f64.const 0x1p-1 (;=0.5;)
          f64.add
          f64.sub
          f64.const -0x1p+1 (;=-2;)
          f64.mul
          return
        end
        local.get 0
        local.get 2
        f64.sub
        local.tee 0
        local.get 0
        f64.add
        f64.const 0x1p+0 (;=1;)
        f64.add
        return
      end
      local.get 1
      i32.const 1023
      i32.add
      i64.extend_i32_u
      i64.const 52
      i64.shl
      f64.reinterpret_i64
      local.set 3
      local.get 1
      i32.const 57
      i32.ge_u
      if  ;; label = @2
        local.get 0
        local.get 2
        f64.sub
        f64.const 0x1p+0 (;=1;)
        f64.add
        local.tee 0
        local.get 0
        f64.add
        f64.const 0x1p+1023 (;=8.98847e+307;)
        f64.mul
        local.get 0
        local.get 3
        f64.mul
        local.get 1
        i32.const 1024
        i32.eq
        select
        f64.const -0x1p+0 (;=-1;)
        f64.add
        return
      end
      f64.const 0x1p+0 (;=1;)
      local.get 1
      i32.const 1023
      i32.xor
      i64.extend_i32_u
      i64.const 52
      i64.shl
      f64.reinterpret_i64
      local.tee 4
      f64.sub
      local.get 0
      local.get 2
      f64.sub
      f64.add
      local.get 0
      local.get 2
      local.get 4
      f64.add
      f64.sub
      f64.const 0x1p+0 (;=1;)
      f64.add
      local.get 1
      i32.const 19
      i32.le_u
      select
      local.get 3
      f64.mul
      local.set 0
    end
    local.get 0)
  ;; Function 2151
  ;; Public source: __sin | match: exact
  (func $fn_2151 (type 130) (param f64 f64 i32) (result f64)
    (local f64 f64 f64)
    local.get 0
    local.get 0
    f64.mul
    local.tee 3
    local.get 3
    local.get 3
    f64.mul
    f64.mul
    local.get 3
    f64.const 0x1.5d93a5acfd57cp-33 (;=1.58969e-10;)
    f64.mul
    f64.const -0x1.ae5e68a2b9cebp-26 (;=-2.50508e-08;)
    f64.add
    f64.mul
    local.get 3
    local.get 3
    f64.const 0x1.71de357b1fe7dp-19 (;=2.75573e-06;)
    f64.mul
    f64.const -0x1.a01a019c161d5p-13 (;=-0.000198413;)
    f64.add
    f64.mul
    f64.const 0x1.111111110f8a6p-7 (;=0.00833333;)
    f64.add
    f64.add
    local.set 5
    local.get 0
    local.get 3
    f64.mul
    local.set 4
    local.get 2
    i32.eqz
    if  ;; label = @1
      local.get 4
      local.get 3
      local.get 5
      f64.mul
      f64.const -0x1.5555555555549p-3 (;=-0.166667;)
      f64.add
      f64.mul
      local.get 0
      f64.add
      return
    end
    local.get 0
    local.get 3
    local.get 1
    f64.const 0x1p-1 (;=0.5;)
    f64.mul
    local.get 4
    local.get 5
    f64.mul
    f64.sub
    f64.mul
    local.get 1
    f64.sub
    local.get 4
    f64.const 0x1.5555555555549p-3 (;=0.166667;)
    f64.mul
    f64.add
    f64.sub)
  ;; Function 2152
  ;; Public source: __cos | match: exact
  (func $fn_2152 (type 62) (param f64 f64) (result f64)
    (local f64 f64 f64)
    f64.const 0x1p+0 (;=1;)
    local.get 0
    local.get 0
    f64.mul
    local.tee 2
    f64.const 0x1p-1 (;=0.5;)
    f64.mul
    local.tee 3
    f64.sub
    local.tee 4
    f64.const 0x1p+0 (;=1;)
    local.get 4
    f64.sub
    local.get 3
    f64.sub
    local.get 2
    local.get 2
    local.get 2
    local.get 2
    f64.const 0x1.a01a019cb159p-16 (;=2.48016e-05;)
    f64.mul
    f64.const -0x1.6c16c16c15177p-10 (;=-0.00138889;)
    f64.add
    f64.mul
    f64.const 0x1.555555555554cp-5 (;=0.0416667;)
    f64.add
    f64.mul
    local.get 2
    local.get 2
    f64.mul
    local.tee 3
    local.get 3
    f64.mul
    local.get 2
    local.get 2
    f64.const -0x1.8fae9be8838d4p-37 (;=-1.13596e-11;)
    f64.mul
    f64.const 0x1.1ee9ebdb4b1c4p-29 (;=2.08757e-09;)
    f64.add
    f64.mul
    f64.const -0x1.27e4f809c52adp-22 (;=-2.75573e-07;)
    f64.add
    f64.mul
    f64.add
    f64.mul
    local.get 0
    local.get 1
    f64.mul
    f64.sub
    f64.add
    f64.add)
  ;; Function 2153
  ;; Public source: strtod | match: exact
  ;; Direct call path from pencil_path_make_from_svg
  (func $via_path_make_from_svg_2153 (type 92) (param i32 i32) (result f64)
    (local i32 f64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 0
    local.get 1
    i32.const 1
    call $via_path_make_from_svg_3654
    local.get 2
    i64.load
    local.get 2
    i64.load offset=8
    call $fn_3671
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2154
  ;; Public source: atanf | match: close
  (func $fn_2154 (type 52) (param f32) (result f32)
    (local i32 i32 i32 f32 f32 f32)
    local.get 0
    i32.reinterpret_f32
    local.tee 2
    i32.const 2147483647
    i32.and
    local.tee 1
    i32.const 1283457024
    i32.ge_u
    if  ;; label = @1
      local.get 0
      f32.const 0x1.921fb4p+0 (;=1.5708;)
      local.get 0
      f32.copysign
      local.get 2
      i32.const 2147483647
      i32.and
      i32.const 2139095040
      i32.gt_u
      select
      return
    end
    block  ;; label = @1
      block (result i32)  ;; label = @2
        local.get 1
        i32.const 1054867455
        i32.le_u
        if  ;; label = @3
          i32.const -1
          local.get 1
          i32.const 964689920
          i32.ge_u
          br_if 1 (;@2;)
          drop
          br 2 (;@1;)
        end
        local.get 0
        f32.abs
        local.set 0
        local.get 1
        i32.const 1066926079
        i32.le_u
        if  ;; label = @3
          local.get 1
          i32.const 1060110335
          i32.le_u
          if  ;; label = @4
            local.get 0
            local.get 0
            f32.add
            f32.const -0x1p+0 (;=-1;)
            f32.add
            local.get 0
            f32.const 0x1p+1 (;=2;)
            f32.add
            f32.div
            local.set 0
            i32.const 0
            br 2 (;@2;)
          end
          local.get 0
          f32.const -0x1p+0 (;=-1;)
          f32.add
          local.get 0
          f32.const 0x1p+0 (;=1;)
          f32.add
          f32.div
          local.set 0
          i32.const 1
          br 1 (;@2;)
        end
        local.get 1
        i32.const 1075576831
        i32.le_u
        if  ;; label = @3
          local.get 0
          f32.const -0x1.8p+0 (;=-1.5;)
          f32.add
          local.get 0
          f32.const 0x1.8p+0 (;=1.5;)
          f32.mul
          f32.const 0x1p+0 (;=1;)
          f32.add
          f32.div
          local.set 0
          i32.const 2
          br 1 (;@2;)
        end
        f32.const -0x1p+0 (;=-1;)
        local.get 0
        f32.div
        local.set 0
        i32.const 3
      end
      local.get 0
      local.get 0
      f32.mul
      local.tee 5
      local.get 5
      f32.mul
      local.tee 4
      local.get 4
      f32.const -0x1.b4248ep-4 (;=-0.10648;)
      f32.mul
      f32.const -0x1.99953p-3 (;=-0.199992;)
      f32.add
      f32.mul
      local.set 6
      local.get 5
      local.get 4
      local.get 4
      f32.const 0x1.f9584ap-5 (;=0.0616876;)
      f32.mul
      f32.const 0x1.23ea1ap-3 (;=0.142536;)
      f32.add
      f32.mul
      f32.const 0x1.555552p-2 (;=0.333333;)
      f32.add
      f32.mul
      local.set 4
      local.get 1
      i32.const 1054867455
      i32.le_u
      if  ;; label = @2
        local.get 0
        local.get 0
        local.get 6
        local.get 4
        f32.add
        f32.mul
        f32.sub
        return
      end
      i32.const 2
      i32.shl
      local.tee 1
      f32.load offset=893776
      local.get 0
      local.get 6
      local.get 4
      f32.add
      f32.mul
      local.get 1
      f32.load offset=893792
      f32.sub
      local.get 0
      f32.sub
      f32.sub
      local.tee 0
      f32.neg
      local.get 0
      local.get 2
      i32.const 0
      i32.lt_s
      select
      local.set 0
    end
    local.get 0)
  ;; Function 2155
  ;; Public source: acosf | match: exact
  (func $fn_2155 (type 52) (param f32) (result f32)
    (local f32 i32 i32)
    local.get 0
    i32.reinterpret_f32
    local.tee 3
    i32.const 2147483647
    i32.and
    local.tee 2
    i32.const 1065353216
    i32.ge_u
    if  ;; label = @1
      local.get 2
      i32.const 1065353216
      i32.eq
      if  ;; label = @2
        f32.const 0x0p+0 (;=0;)
        f32.const 0x1.921fb4p+1 (;=3.14159;)
        local.get 3
        i32.const 0
        i32.ge_s
        select
        return
      end
      f32.const 0x0p+0 (;=0;)
      local.get 0
      local.get 0
      f32.sub
      f32.div
      return
    end
    block (result f32)  ;; label = @1
      local.get 2
      i32.const 1056964607
      i32.le_u
      if  ;; label = @2
        f32.const 0x1.921fb4p+0 (;=1.5708;)
        local.get 2
        i32.const 847249409
        i32.lt_u
        br_if 1 (;@1;)
        drop
        f32.const 0x1.4442dp-24 (;=7.54979e-08;)
        local.get 0
        local.get 0
        local.get 0
        f32.mul
        local.tee 1
        local.get 1
        local.get 1
        f32.const -0x1.1ba6d6p-7 (;=-0.00865636;)
        f32.mul
        f32.const -0x1.5e2774p-5 (;=-0.0427434;)
        f32.add
        f32.mul
        f32.const 0x1.5554eap-3 (;=0.166666;)
        f32.add
        f32.mul
        local.get 1
        f32.const -0x1.69cb5cp-1 (;=-0.70663;)
        f32.mul
        f32.const 0x1p+0 (;=1;)
        f32.add
        f32.div
        f32.mul
        f32.sub
        local.get 0
        f32.sub
        f32.const 0x1.921fb4p+0 (;=1.5708;)
        f32.add
        return
      end
      local.get 3
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        f32.const 0x1.921fb4p+0 (;=1.5708;)
        local.get 0
        f32.const 0x1p+0 (;=1;)
        f32.add
        f32.const 0x1p-1 (;=0.5;)
        f32.mul
        local.tee 0
        f32.sqrt
        local.tee 1
        local.get 1
        local.get 0
        local.get 0
        local.get 0
        f32.const -0x1.1ba6d6p-7 (;=-0.00865636;)
        f32.mul
        f32.const -0x1.5e2774p-5 (;=-0.0427434;)
        f32.add
        f32.mul
        f32.const 0x1.5554eap-3 (;=0.166666;)
        f32.add
        f32.mul
        local.get 0
        f32.const -0x1.69cb5cp-1 (;=-0.70663;)
        f32.mul
        f32.const 0x1p+0 (;=1;)
        f32.add
        f32.div
        f32.mul
        f32.const -0x1.4442dp-24 (;=-7.54979e-08;)
        f32.add
        f32.add
        f32.sub
        local.tee 0
        local.get 0
        f32.add
        return
      end
      f32.const 0x1p+0 (;=1;)
      local.get 0
      f32.sub
      f32.const 0x1p-1 (;=0.5;)
      f32.mul
      local.tee 0
      f32.sqrt
      local.tee 1
      local.get 0
      local.get 0
      local.get 0
      f32.const -0x1.1ba6d6p-7 (;=-0.00865636;)
      f32.mul
      f32.const -0x1.5e2774p-5 (;=-0.0427434;)
      f32.add
      f32.mul
      f32.const 0x1.5554eap-3 (;=0.166666;)
      f32.add
      f32.mul
      local.get 0
      f32.const -0x1.69cb5cp-1 (;=-0.70663;)
      f32.mul
      f32.const 0x1p+0 (;=1;)
      f32.add
      f32.div
      f32.mul
      local.get 0
      local.get 1
      i32.reinterpret_f32
      i32.const -4096
      i32.and
      f32.reinterpret_i32
      local.tee 0
      local.get 0
      f32.mul
      f32.sub
      local.get 1
      local.get 0
      f32.add
      f32.div
      f32.add
      local.get 0
      f32.add
      local.tee 0
      local.get 0
      f32.add
    end)
  ;; Function 2156
  ;; Public source: R | match: exact
  (func $fn_2156 (type 53) (param f64) (result f64)
    local.get 0
    local.get 0
    local.get 0
    local.get 0
    local.get 0
    local.get 0
    f64.const 0x1.23de10dfdf709p-15 (;=3.47933e-05;)
    f64.mul
    f64.const 0x1.9efe07501b288p-11 (;=0.000791535;)
    f64.add
    f64.mul
    f64.const -0x1.48228b5688f3bp-5 (;=-0.0400555;)
    f64.add
    f64.mul
    f64.const 0x1.9c1550e884455p-3 (;=0.201213;)
    f64.add
    f64.mul
    f64.const -0x1.4d61203eb6f7dp-2 (;=-0.325566;)
    f64.add
    f64.mul
    f64.const 0x1.5555555555555p-3 (;=0.166667;)
    f64.add
    f64.mul
    local.get 0
    local.get 0
    local.get 0
    local.get 0
    f64.const 0x1.3b8c5b12e9282p-4 (;=0.0770382;)
    f64.mul
    f64.const -0x1.6066c1b8d0159p-1 (;=-0.688284;)
    f64.add
    f64.mul
    f64.const 0x1.02ae59c598ac8p+1 (;=2.02095;)
    f64.add
    f64.mul
    f64.const -0x1.33a271c8a2d4bp+1 (;=-2.40339;)
    f64.add
    f64.mul
    f64.const 0x1p+0 (;=1;)
    f64.add
    f64.div)
  ;; Function 2157
  ;; Public source: SkPathRawShapes::Rect::Rect(SkRect const&, SkPathDirection, unsigned int) | src/core/SkPathRawShapes.cpp | match: exact
  (func $fn_2157 (type 8) (param i32 i32 i32 i32) (result i32)
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 0
    i64.const 0
    i64.store offset=32 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 0
    local.get 0
    i32.const 52
    i32.add
    i32.const 4
    local.get 1
    local.get 2
    local.get 3
    call $fn_6013
    local.get 0)
  ;; Function 2158
  ;; Public source: GrGLGpu::bindTexture(int, GrSamplerState, skgpu::Swizzle const&, GrGLTexture*) | src/gpu/ganesh/gl/GrGLGpu.cpp | match: close
  (func $fn_2158 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 i64 i64)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 12
    global.set 0
    local.get 3
    local.get 3
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.load offset=124
    local.set 4
    local.get 3
    call $fn_568
    local.set 11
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
                                      local.get 1
                                      local.get 0
                                      i32.load offset=824
                                      i32.ge_u
                                      br_if 0 (;@17;)
                                      local.get 4
                                      local.get 0
                                      i32.load offset=820
                                      local.get 1
                                      i32.const 24
                                      i32.mul
                                      i32.add
                                      block (result i32)  ;; label = @18
                                        i32.const 0
                                        local.get 11
                                        i32.const 3553
                                        i32.eq
                                        br_if 0 (;@18;)
                                        drop
                                        local.get 11
                                        i32.const 36197
                                        i32.ne
                                        if  ;; label = @19
                                          i32.const 1
                                          local.get 11
                                          i32.const 34037
                                          i32.eq
                                          br_if 1 (;@18;)
                                          drop
                                          local.get 12
                                          i32.const 191
                                          i32.store offset=4
                                          local.get 12
                                          i32.const 43103
                                          i32.store
                                          i32.const 124004
                                          local.get 12
                                          call $fn_231
                                          unreachable
                                        end
                                        i32.const 2
                                      end
                                      i32.const 3
                                      i32.shl
                                      i32.add
                                      i32.load
                                      i32.ne
                                      if  ;; label = @18
                                        local.get 0
                                        i32.load offset=80
                                        local.get 1
                                        i32.ne
                                        if  ;; label = @19
                                          local.get 0
                                          i32.load offset=72
                                          i32.load offset=4
                                          local.tee 7
                                          i32.const 32
                                          i32.add
                                          local.get 1
                                          i32.const 33984
                                          i32.add
                                          local.get 7
                                          i32.load offset=28
                                          call_indirect (type 2)
                                          local.get 0
                                          local.get 1
                                          i32.store offset=80
                                        end
                                        local.get 0
                                        i32.load offset=72
                                        i32.load offset=4
                                        local.tee 7
                                        i32.const 232
                                        i32.add
                                        local.get 11
                                        local.get 3
                                        i32.load offset=20
                                        local.get 7
                                        i32.load offset=228
                                        call_indirect (type 4)
                                        local.get 1
                                        local.get 0
                                        i32.load offset=824
                                        i32.ge_u
                                        br_if 1 (;@17;)
                                        local.get 0
                                        i32.load offset=820
                                        local.get 1
                                        i32.const 24
                                        i32.mul
                                        i32.add
                                        block (result i32)  ;; label = @19
                                          i32.const 0
                                          local.get 11
                                          i32.const 3553
                                          i32.eq
                                          br_if 0 (;@19;)
                                          drop
                                          local.get 11
                                          i32.const 36197
                                          i32.ne
                                          if  ;; label = @20
                                            i32.const 1
                                            local.get 11
                                            i32.const 34037
                                            i32.eq
                                            br_if 1 (;@19;)
                                            drop
                                            local.get 12
                                            i32.const 191
                                            i32.store offset=36
                                            local.get 12
                                            i32.const 43103
                                            i32.store offset=32
                                            i32.const 124004
                                            local.get 12
                                            i32.const 32
                                            i32.add
                                            call $fn_231
                                            unreachable
                                          end
                                          i32.const 2
                                        end
                                        i32.const 3
                                        i32.shl
                                        i32.add
                                        local.tee 7
                                        i32.const 1
                                        i32.store8 offset=4
                                        local.get 7
                                        local.get 4
                                        i32.store
                                      end
                                      block  ;; label = @18
                                        local.get 2
                                        i32.load offset=8
                                        local.tee 7
                                        if  ;; label = @19
                                          local.get 0
                                          i32.load offset=8
                                          i32.load8_u offset=16
                                          i32.const 2
                                          i32.and
                                          if  ;; label = @20
                                            local.get 3
                                            i32.load offset=8
                                            br_if 2 (;@18;)
                                          end
                                          local.get 2
                                          i64.const 4294967296
                                          i64.store offset=8 align=4
                                        end
                                        i32.const 0
                                        local.set 7
                                      end
                                      local.get 0
                                      i64.load offset=960
                                      local.set 28
                                      local.get 3
                                      i32.load offset=16
                                      i64.load offset=48
                                      local.set 29
                                      local.get 12
                                      i32.const -64
                                      i32.sub
                                      local.tee 9
                                      i32.const 0
                                      i32.store8 offset=28
                                      local.get 9
                                      i32.const 1065353216
                                      i32.store offset=24
                                      local.get 9
                                      i64.const 4934256345034129408
                                      i64.store offset=16 align=4
                                      local.get 9
                                      v128.const i32x4 0x00002702 0x00002601 0x00002901 0x00002901
                                      v128.store align=4
                                      local.get 0
                                      i32.load offset=968
                                      local.set 8
                                      local.get 0
                                      i32.load offset=72
                                      i32.load offset=84
                                      i32.load8_u offset=170
                                      i32.const 8
                                      i32.and
                                      if  ;; label = @18
                                        local.get 12
                                        local.get 2
                                        v128.load align=4
                                        v128.store offset=16 align=8
                                        global.get 0
                                        i32.const 16
                                        i32.sub
                                        local.tee 15
                                        global.set 0
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              local.get 1
                                              local.get 8
                                              i32.load offset=36
                                              i32.ge_s
                                              br_if 0 (;@21;)
                                              local.get 12
                                              i32.load8_u offset=16
                                              local.tee 20
                                              local.get 12
                                              i32.load8_u offset=17
                                              local.tee 21
                                              i32.const 2
                                              i32.shl
                                              i32.or
                                              local.get 12
                                              i32.load offset=28
                                              local.tee 22
                                              i32.const 4
                                              i32.shl
                                              i32.or
                                              local.get 12
                                              i32.load offset=20
                                              local.tee 16
                                              i32.const 15
                                              i32.shl
                                              i32.or
                                              local.get 12
                                              i32.load offset=24
                                              local.tee 23
                                              i32.const 16
                                              i32.shl
                                              i32.or
                                              local.set 4
                                              block  ;; label = @22
                                                block  ;; label = @23
                                                  block  ;; label = @24
                                                    block  ;; label = @25
                                                      block  ;; label = @26
                                                        block  ;; label = @27
                                                          block  ;; label = @28
                                                            block  ;; label = @29
                                                              local.get 8
                                                              i32.load offset=8
                                                              local.tee 13
                                                              i32.const 0
                                                              i32.le_s
                                                              br_if 0 (;@29;)
                                                              i32.const 1
                                                              local.get 4
                                                              i32.const 16
                                                              i32.shr_u
                                                              local.get 4
                                                              i32.xor
                                                              i32.const -2048144789
                                                              i32.mul
                                                              local.tee 5
                                                              i32.const 13
                                                              i32.shr_u
                                                              local.get 5
                                                              i32.xor
                                                              i32.const -1028477387
                                                              i32.mul
                                                              local.tee 5
                                                              i32.const 16
                                                              i32.shr_u
                                                              local.get 5
                                                              i32.xor
                                                              local.tee 5
                                                              local.get 5
                                                              i32.const 1
                                                              i32.le_u
                                                              select
                                                              local.tee 17
                                                              local.get 13
                                                              i32.const 1
                                                              i32.sub
                                                              i32.and
                                                              local.set 5
                                                              local.get 8
                                                              i32.load offset=12
                                                              local.set 18
                                                              loop  ;; label = @30
                                                                local.get 18
                                                                local.get 5
                                                                i32.const 3
                                                                i32.shl
                                                                i32.add
                                                                local.tee 6
                                                                i32.load
                                                                local.tee 19
                                                                i32.eqz
                                                                br_if 1 (;@29;)
                                                                local.get 17
                                                                local.get 19
                                                                i32.eq
                                                                if  ;; label = @31
                                                                  local.get 4
                                                                  local.get 6
                                                                  i32.load offset=4
                                                                  local.tee 6
                                                                  i32.load
                                                                  i32.eq
                                                                  br_if 3 (;@28;)
                                                                end
                                                                local.get 5
                                                                local.get 13
                                                                i32.const 0
                                                                local.get 5
                                                                i32.const 0
                                                                i32.le_s
                                                                select
                                                                i32.add
                                                                i32.const 1
                                                                i32.sub
                                                                local.set 5
                                                                local.get 10
                                                                i32.const 1
                                                                i32.add
                                                                local.tee 10
                                                                local.get 13
                                                                i32.ne
                                                                br_if 0 (;@30;)
                                                              end
                                                            end
                                                            local.get 8
                                                            i32.load offset=32
                                                            i32.load offset=72
                                                            i32.load offset=4
                                                            local.tee 5
                                                            i32.const 1492
                                                            i32.add
                                                            i32.const 1
                                                            local.get 15
                                                            i32.const 12
                                                            i32.add
                                                            local.get 5
                                                            i32.load offset=1488
                                                            call_indirect (type 4)
                                                            local.get 15
                                                            i32.load offset=12
                                                            local.tee 6
                                                            i32.eqz
                                                            br_if 7 (;@21;)
                                                            local.get 8
                                                            i32.load offset=32
                                                            i32.load offset=72
                                                            i32.load offset=4
                                                            local.set 10
                                                            i32.const 20
                                                            call $allocate_or_abort_207
                                                            local.tee 5
                                                            i64.const 0
                                                            i64.store offset=12 align=4
                                                            local.get 5
                                                            local.get 10
                                                            i32.store offset=8
                                                            local.get 5
                                                            local.get 6
                                                            i32.store offset=4
                                                            local.get 5
                                                            local.get 4
                                                            i32.store
                                                            i32.const 0
                                                            local.set 18
                                                            local.get 8
                                                            i32.const 4
                                                            i32.add
                                                            local.set 13
                                                            local.get 8
                                                            i32.load offset=8
                                                            local.tee 4
                                                            i32.const 3
                                                            i32.mul
                                                            local.get 8
                                                            i32.load offset=4
                                                            i32.const 2
                                                            i32.shl
                                                            i32.le_s
                                                            if  ;; label = @29
                                                              local.get 13
                                                              i32.const 4
                                                              local.get 4
                                                              i32.const 1
                                                              i32.shl
                                                              local.get 4
                                                              i32.const 0
                                                              i32.le_s
                                                              select
                                                              call $fn_3091
                                                              local.get 8
                                                              i32.load offset=8
                                                              local.set 4
                                                            end
                                                            block  ;; label = @29
                                                              local.get 4
                                                              i32.const 0
                                                              i32.le_s
                                                              br_if 0 (;@29;)
                                                              i32.const 1
                                                              local.get 5
                                                              i32.load
                                                              local.tee 19
                                                              i32.const 16
                                                              i32.shr_u
                                                              local.get 19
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
                                                              local.tee 17
                                                              local.get 4
                                                              i32.const 1
                                                              i32.sub
                                                              i32.and
                                                              local.set 10
                                                              local.get 8
                                                              i32.load offset=12
                                                              local.set 24
                                                              loop  ;; label = @30
                                                                local.get 24
                                                                local.get 10
                                                                i32.const 3
                                                                i32.shl
                                                                i32.add
                                                                local.tee 6
                                                                i32.load
                                                                local.tee 25
                                                                i32.eqz
                                                                if  ;; label = @31
                                                                  local.get 6
                                                                  local.get 17
                                                                  i32.store
                                                                  local.get 6
                                                                  local.get 5
                                                                  i32.store offset=4
                                                                  local.get 13
                                                                  local.get 13
                                                                  i32.load
                                                                  i32.const 1
                                                                  i32.add
                                                                  i32.store
                                                                  br 2 (;@29;)
                                                                end
                                                                block  ;; label = @31
                                                                  local.get 17
                                                                  local.get 25
                                                                  i32.ne
                                                                  br_if 0 (;@31;)
                                                                  local.get 19
                                                                  local.get 6
                                                                  i32.load offset=4
                                                                  i32.load
                                                                  i32.ne
                                                                  br_if 0 (;@31;)
                                                                  local.get 6
                                                                  local.get 17
                                                                  i32.store
                                                                  local.get 6
                                                                  local.get 5
                                                                  i32.store offset=4
                                                                  br 2 (;@29;)
                                                                end
                                                                local.get 10
                                                                local.get 4
                                                                i32.const 0
                                                                local.get 10
                                                                i32.const 0
                                                                i32.le_s
                                                                select
                                                                i32.add
                                                                i32.const 1
                                                                i32.sub
                                                                local.set 10
                                                                local.get 18
                                                                i32.const 1
                                                                i32.add
                                                                local.tee 18
                                                                local.get 4
                                                                i32.ne
                                                                br_if 0 (;@30;)
                                                              end
                                                            end
                                                            local.get 5
                                                            i32.const 0
                                                            i32.store offset=12
                                                            local.get 5
                                                            local.get 8
                                                            i32.load offset=16
                                                            local.tee 4
                                                            i32.store offset=16
                                                            local.get 4
                                                            if  ;; label = @29
                                                              local.get 4
                                                              local.get 5
                                                              i32.store offset=12
                                                            end
                                                            local.get 8
                                                            local.get 5
                                                            i32.store offset=16
                                                            local.get 8
                                                            i32.load offset=20
                                                            i32.eqz
                                                            if  ;; label = @29
                                                              local.get 8
                                                              local.get 5
                                                              i32.store offset=20
                                                            end
                                                            local.get 8
                                                            i32.load offset=4
                                                            local.get 8
                                                            i32.load
                                                            i32.gt_s
                                                            if  ;; label = @29
                                                              loop  ;; label = @30
                                                                i32.const 1
                                                                local.get 8
                                                                i32.load offset=20
                                                                local.tee 13
                                                                i32.load
                                                                local.tee 10
                                                                i32.const 16
                                                                i32.shr_u
                                                                local.get 10
                                                                i32.xor
                                                                i32.const -2048144789
                                                                i32.mul
                                                                local.tee 4
                                                                i32.const 13
                                                                i32.shr_u
                                                                local.get 4
                                                                i32.xor
                                                                i32.const -1028477387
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
                                                                local.tee 17
                                                                local.get 8
                                                                i32.load offset=8
                                                                local.tee 18
                                                                i32.const 1
                                                                i32.sub
                                                                i32.and
                                                                local.set 6
                                                                local.get 8
                                                                i32.load offset=12
                                                                local.set 19
                                                                loop  ;; label = @31
                                                                  block  ;; label = @32
                                                                    local.get 19
                                                                    local.get 6
                                                                    i32.const 3
                                                                    i32.shl
                                                                    i32.add
                                                                    local.tee 4
                                                                    i32.load
                                                                    local.get 17
                                                                    i32.eq
                                                                    if  ;; label = @33
                                                                      local.get 10
                                                                      local.get 4
                                                                      i32.load offset=4
                                                                      local.tee 4
                                                                      i32.load
                                                                      i32.eq
                                                                      br_if 1 (;@32;)
                                                                    end
                                                                    local.get 6
                                                                    local.get 18
                                                                    i32.const 0
                                                                    local.get 6
                                                                    i32.const 0
                                                                    i32.le_s
                                                                    select
                                                                    i32.add
                                                                    i32.const 1
                                                                    i32.sub
                                                                    local.set 6
                                                                    br 1 (;@31;)
                                                                  end
                                                                end
                                                                local.get 8
                                                                i32.const 4
                                                                i32.add
                                                                local.get 13
                                                                call $fn_4588
                                                                local.get 4
                                                                i32.load offset=12
                                                                local.tee 6
                                                                local.get 8
                                                                local.get 6
                                                                select
                                                                local.get 4
                                                                i32.load offset=16
                                                                local.tee 10
                                                                i32.store offset=16
                                                                block  ;; label = @31
                                                                  local.get 10
                                                                  if  ;; label = @32
                                                                    local.get 10
                                                                    local.get 6
                                                                    i32.store offset=12
                                                                    br 1 (;@31;)
                                                                  end
                                                                  local.get 8
                                                                  local.get 6
                                                                  i32.store offset=20
                                                                end
                                                                local.get 4
                                                                i64.const 0
                                                                i64.store offset=12 align=4
                                                                local.get 4
                                                                i32.load offset=4
                                                                if  ;; label = @31
                                                                  local.get 4
                                                                  i32.load offset=8
                                                                  local.tee 6
                                                                  i32.const 832
                                                                  i32.add
                                                                  i32.const 1
                                                                  local.get 4
                                                                  i32.const 4
                                                                  i32.add
                                                                  local.get 6
                                                                  i32.load offset=828
                                                                  call_indirect (type 4)
                                                                end
                                                                local.get 4
                                                                call $free
                                                                local.get 8
                                                                i32.load offset=4
                                                                local.get 8
                                                                i32.load
                                                                i32.gt_s
                                                                br_if 0 (;@30;)
                                                              end
                                                            end
                                                            local.get 5
                                                            i32.const 4
                                                            i32.add
                                                            local.set 5
                                                            local.get 23
                                                            br_table 1 (;@27;) 2 (;@26;) 3 (;@25;) 8 (;@20;)
                                                          end
                                                          block  ;; label = @28
                                                            local.get 6
                                                            local.get 8
                                                            i32.load offset=16
                                                            local.tee 4
                                                            i32.eq
                                                            br_if 0 (;@28;)
                                                            local.get 6
                                                            i32.load offset=16
                                                            local.tee 10
                                                            local.set 5
                                                            local.get 6
                                                            i32.load offset=12
                                                            local.tee 16
                                                            if  ;; label = @29
                                                              local.get 16
                                                              local.get 10
                                                              i32.store offset=16
                                                              local.get 4
                                                              local.set 5
                                                            end
                                                            block  ;; label = @29
                                                              local.get 10
                                                              if  ;; label = @30
                                                                local.get 10
                                                                local.get 16
                                                                i32.store offset=12
                                                                br 1 (;@29;)
                                                              end
                                                              local.get 8
                                                              local.get 16
                                                              i32.store offset=20
                                                            end
                                                            local.get 6
                                                            local.get 5
                                                            i32.store offset=16
                                                            local.get 6
                                                            i32.const 0
                                                            i32.store offset=12
                                                            local.get 5
                                                            if  ;; label = @29
                                                              local.get 5
                                                              local.get 6
                                                              i32.store offset=12
                                                            end
                                                            local.get 8
                                                            local.get 6
                                                            i32.store offset=16
                                                            local.get 8
                                                            i32.load offset=20
                                                            br_if 0 (;@28;)
                                                            local.get 8
                                                            local.get 6
                                                            i32.store offset=20
                                                          end
                                                          local.get 6
                                                          i32.const 4
                                                          i32.add
                                                          local.set 5
                                                          br 5 (;@22;)
                                                        end
                                                        i32.const 9729
                                                        local.set 4
                                                        i32.const 9728
                                                        local.set 6
                                                        i32.const 9729
                                                        local.set 10
                                                        local.get 16
                                                        br_table 2 (;@24;) 3 (;@23;) 6 (;@20;)
                                                      end
                                                      i32.const 9729
                                                      local.set 10
                                                      i32.const 9985
                                                      local.set 4
                                                      i32.const 9984
                                                      local.set 6
                                                      local.get 16
                                                      br_table 1 (;@24;) 2 (;@23;) 5 (;@20;)
                                                    end
                                                    i32.const 9729
                                                    local.set 10
                                                    i32.const 9987
                                                    local.set 4
                                                    i32.const 9986
                                                    local.set 6
                                                    local.get 16
                                                    br_table 0 (;@24;) 1 (;@23;) 4 (;@20;)
                                                  end
                                                  i32.const 9728
                                                  local.set 10
                                                  local.get 6
                                                  local.set 4
                                                end
                                                local.get 20
                                                i32.const 4
                                                i32.ge_u
                                                br_if 2 (;@20;)
                                                local.get 21
                                                i32.const 4
                                                i32.ge_u
                                                br_if 2 (;@20;)
                                                local.get 8
                                                i32.load offset=32
                                                i32.load offset=72
                                                i32.load offset=4
                                                local.tee 6
                                                i32.const 2732
                                                i32.add
                                                local.get 15
                                                i32.load offset=12
                                                i32.const 10241
                                                local.get 4
                                                local.get 6
                                                i32.load offset=2728
                                                call_indirect (type 6)
                                                local.get 8
                                                i32.load offset=32
                                                i32.load offset=72
                                                i32.load offset=4
                                                local.tee 4
                                                i32.const 2732
                                                i32.add
                                                local.get 15
                                                i32.load offset=12
                                                i32.const 10240
                                                local.get 10
                                                local.get 4
                                                i32.load offset=2728
                                                call_indirect (type 6)
                                                local.get 8
                                                i32.load offset=32
                                                i32.load offset=72
                                                i32.load offset=4
                                                local.tee 4
                                                i32.const 2732
                                                i32.add
                                                local.get 15
                                                i32.load offset=12
                                                i32.const 10242
                                                local.get 20
                                                i32.const 2
                                                i32.shl
                                                i32.const 879016
                                                i32.add
                                                i32.load
                                                local.get 4
                                                i32.load offset=2728
                                                call_indirect (type 6)
                                                local.get 8
                                                i32.load offset=32
                                                i32.load offset=72
                                                i32.load offset=4
                                                local.tee 4
                                                i32.const 2732
                                                i32.add
                                                local.get 15
                                                i32.load offset=12
                                                i32.const 10243
                                                local.get 21
                                                i32.const 2
                                                i32.shl
                                                i32.const 879016
                                                i32.add
                                                i32.load
                                                local.get 4
                                                i32.load offset=2728
                                                call_indirect (type 6)
                                                local.get 8
                                                i32.load offset=32
                                                i32.load offset=72
                                                local.tee 4
                                                i32.load offset=84
                                                local.tee 6
                                                i32.load8_u offset=16
                                                i32.const 4
                                                i32.and
                                                i32.eqz
                                                br_if 0 (;@22;)
                                                local.get 4
                                                i32.load offset=4
                                                local.tee 4
                                                i32.const 2712
                                                i32.add
                                                local.get 15
                                                i32.load offset=12
                                                i32.const 34046
                                                local.get 6
                                                f32.load offset=128
                                                local.tee 26
                                                local.get 22
                                                f32.convert_i32_s
                                                local.tee 27
                                                local.get 26
                                                local.get 27
                                                f32.lt
                                                select
                                                local.get 4
                                                i32.load offset=2708
                                                call_indirect (type 55)
                                              end
                                              local.get 5
                                              i32.load
                                              local.set 4
                                              local.get 1
                                              i32.const 3
                                              i32.shl
                                              local.tee 6
                                              local.get 8
                                              i32.load offset=28
                                              i32.add
                                              local.tee 10
                                              i32.load8_u
                                              i32.const 1
                                              i32.eq
                                              if  ;; label = @22
                                                local.get 10
                                                i32.load offset=4
                                                local.get 4
                                                i32.eq
                                                br_if 1 (;@21;)
                                              end
                                              local.get 8
                                              i32.load offset=32
                                              i32.load offset=72
                                              i32.load offset=4
                                              local.tee 10
                                              i32.const 212
                                              i32.add
                                              local.get 1
                                              local.get 4
                                              local.get 10
                                              i32.load offset=208
                                              call_indirect (type 4)
                                              local.get 5
                                              i32.load
                                              local.set 4
                                              local.get 8
                                              i32.load offset=28
                                              local.get 6
                                              i32.add
                                              local.tee 5
                                              i32.const 1
                                              i32.store8
                                              local.get 5
                                              local.get 4
                                              i32.store offset=4
                                            end
                                            local.get 15
                                            i32.const 16
                                            i32.add
                                            global.set 0
                                            br 1 (;@19;)
                                          end
                                          unreachable
                                        end
                                        local.get 0
                                        i32.load offset=72
                                        local.tee 5
                                        i32.load offset=84
                                        i32.load8_u offset=172
                                        i32.const 8
                                        i32.and
                                        i32.eqz
                                        br_if 17 (;@1;)
                                        local.get 7
                                        i32.eqz
                                        br_if 17 (;@1;)
                                        local.get 2
                                        i32.load offset=4
                                        local.set 4
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                local.get 7
                                                i32.const 1
                                                i32.sub
                                                br_table 0 (;@22;) 1 (;@21;) 5 (;@17;)
                                              end
                                              i32.const 9984
                                              local.set 2
                                              local.get 4
                                              br_table 2 (;@19;) 1 (;@20;) 4 (;@17;)
                                            end
                                            i32.const 9986
                                            local.set 2
                                            block  ;; label = @21
                                              local.get 4
                                              br_table 2 (;@19;) 0 (;@21;) 4 (;@17;)
                                            end
                                            i32.const 9987
                                            local.set 2
                                            br 1 (;@19;)
                                          end
                                          i32.const 9985
                                          local.set 2
                                        end
                                        local.get 3
                                        i32.load offset=16
                                        local.set 4
                                        local.get 0
                                        i32.load offset=80
                                        local.get 1
                                        i32.ne
                                        if (result i32)  ;; label = @19
                                          local.get 5
                                          i32.load offset=4
                                          local.tee 7
                                          i32.const 32
                                          i32.add
                                          local.get 1
                                          i32.const 33984
                                          i32.add
                                          local.get 7
                                          i32.load offset=28
                                          call_indirect (type 2)
                                          local.get 0
                                          local.get 1
                                          i32.store offset=80
                                          local.get 0
                                          i32.load offset=72
                                        else
                                          local.get 5
                                        end
                                        i32.load offset=4
                                        local.tee 7
                                        i32.const 3072
                                        i32.add
                                        local.get 11
                                        i32.const 10241
                                        local.get 2
                                        local.get 7
                                        i32.load offset=3068
                                        call_indirect (type 6)
                                        local.get 9
                                        local.get 4
                                        v128.load offset=4 align=4
                                        v128.store align=4
                                        local.get 9
                                        local.get 4
                                        i64.load offset=25 align=1
                                        i64.store offset=21 align=1
                                        local.get 9
                                        local.get 4
                                        i64.load offset=20 align=4
                                        i64.store offset=16 align=4
                                        local.get 9
                                        local.get 2
                                        i32.store
                                        br 16 (;@2;)
                                      end
                                      block  ;; label = @18
                                        local.get 8
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        local.get 1
                                        i32.const 3
                                        i32.shl
                                        local.tee 4
                                        local.get 8
                                        i32.load offset=28
                                        i32.add
                                        local.tee 5
                                        i32.load8_u
                                        i32.const 1
                                        i32.eq
                                        if  ;; label = @19
                                          local.get 5
                                          i32.load offset=4
                                          i32.eqz
                                          br_if 1 (;@18;)
                                        end
                                        local.get 8
                                        i32.load offset=32
                                        i32.load offset=72
                                        i32.load offset=4
                                        local.tee 5
                                        i32.const 212
                                        i32.add
                                        local.get 1
                                        i32.const 0
                                        local.get 5
                                        i32.load offset=208
                                        call_indirect (type 4)
                                        local.get 8
                                        i32.load offset=28
                                        local.get 4
                                        i32.add
                                        local.tee 4
                                        i32.const 1
                                        i32.store8
                                        local.get 4
                                        i32.const 0
                                        i32.store offset=4
                                      end
                                      local.get 2
                                      i32.load offset=4
                                      local.set 14
                                      local.get 3
                                      i32.load offset=16
                                      local.set 6
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                local.get 7
                                                br_table 0 (;@22;) 1 (;@21;) 2 (;@20;) 5 (;@17;)
                                              end
                                              i32.const 9729
                                              local.set 7
                                              i32.const 9728
                                              local.set 4
                                              i32.const 9728
                                              local.set 5
                                              local.get 14
                                              br_table 3 (;@18;) 2 (;@19;) 4 (;@17;)
                                            end
                                            i32.const 9985
                                            local.set 7
                                            i32.const 9728
                                            local.set 5
                                            i32.const 9984
                                            local.set 4
                                            local.get 14
                                            br_table 2 (;@18;) 1 (;@19;) 3 (;@17;)
                                          end
                                          i32.const 9987
                                          local.set 7
                                          i32.const 9728
                                          local.set 5
                                          i32.const 9986
                                          local.set 4
                                          local.get 14
                                          br_table 1 (;@18;) 0 (;@19;) 2 (;@17;)
                                        end
                                        i32.const 9729
                                        local.set 5
                                        local.get 7
                                        local.set 4
                                      end
                                      local.get 9
                                      local.get 5
                                      i32.store offset=4
                                      local.get 9
                                      local.get 4
                                      i32.store
                                      local.get 2
                                      i32.load8_u
                                      local.tee 14
                                      i32.const 4
                                      i32.ge_u
                                      br_if 0 (;@17;)
                                      local.get 0
                                      i32.load offset=72
                                      local.set 7
                                      local.get 9
                                      local.get 14
                                      i32.const 2
                                      i32.shl
                                      i32.const 879016
                                      i32.add
                                      i32.load
                                      i32.store offset=8
                                      local.get 2
                                      i32.load8_u offset=1
                                      local.tee 14
                                      i32.const 4
                                      i32.ge_u
                                      br_if 0 (;@17;)
                                      local.get 9
                                      local.get 14
                                      i32.const 2
                                      i32.shl
                                      i32.const 879016
                                      i32.add
                                      i32.load
                                      i32.store offset=12
                                      local.get 7
                                      i32.load offset=84
                                      f32.load offset=128
                                      local.set 26
                                      local.get 2
                                      i32.load offset=12
                                      local.set 2
                                      local.get 9
                                      i64.const 4934256345034129408
                                      i64.store offset=16 align=4
                                      local.get 9
                                      local.get 26
                                      local.get 2
                                      f32.convert_i32_s
                                      local.tee 27
                                      local.get 26
                                      local.get 27
                                      f32.lt
                                      select
                                      f32.store offset=24
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          local.get 28
                                          local.get 29
                                          i64.gt_u
                                          local.tee 2
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 5
                                            local.get 6
                                            i32.load offset=8
                                            i32.eq
                                            br_if 1 (;@19;)
                                          end
                                          local.get 0
                                          i32.load offset=80
                                          local.get 1
                                          i32.ne
                                          if (result i32)  ;; label = @20
                                            local.get 7
                                            i32.load offset=4
                                            local.tee 4
                                            i32.const 32
                                            i32.add
                                            local.get 1
                                            i32.const 33984
                                            i32.add
                                            local.get 4
                                            i32.load offset=28
                                            call_indirect (type 2)
                                            local.get 0
                                            local.get 1
                                            i32.store offset=80
                                            local.get 9
                                            i32.load offset=4
                                            local.set 5
                                            local.get 0
                                            i32.load offset=72
                                          else
                                            local.get 7
                                          end
                                          i32.load offset=4
                                          local.tee 4
                                          i32.const 3072
                                          i32.add
                                          local.get 11
                                          i32.const 10240
                                          local.get 5
                                          local.get 4
                                          i32.load offset=3068
                                          call_indirect (type 6)
                                          local.get 28
                                          local.get 29
                                          i64.gt_u
                                          if  ;; label = @20
                                            local.get 0
                                            i32.load offset=72
                                            local.set 7
                                            br 2 (;@18;)
                                          end
                                          local.get 0
                                          i32.load offset=72
                                          local.set 7
                                          local.get 9
                                          i32.load
                                          local.set 4
                                        end
                                        local.get 4
                                        local.get 6
                                        i32.load offset=4
                                        i32.eq
                                        br_if 2 (;@16;)
                                      end
                                      local.get 0
                                      i32.load offset=80
                                      local.get 1
                                      i32.ne
                                      if (result i32)  ;; label = @18
                                        local.get 7
                                        i32.load offset=4
                                        local.tee 4
                                        i32.const 32
                                        i32.add
                                        local.get 1
                                        i32.const 33984
                                        i32.add
                                        local.get 4
                                        i32.load offset=28
                                        call_indirect (type 2)
                                        local.get 0
                                        local.get 1
                                        i32.store offset=80
                                        local.get 0
                                        i32.load offset=72
                                      else
                                        local.get 7
                                      end
                                      i32.load offset=4
                                      local.tee 4
                                      i32.const 3072
                                      i32.add
                                      local.get 11
                                      i32.const 10241
                                      local.get 9
                                      i32.load
                                      local.get 4
                                      i32.load offset=3068
                                      call_indirect (type 6)
                                      local.get 0
                                      i32.load offset=72
                                      local.tee 7
                                      i32.load offset=84
                                      i32.load8_u offset=169
                                      i32.const 64
                                      i32.and
                                      i32.eqz
                                      br_if 6 (;@11;)
                                      local.get 2
                                      br_if 3 (;@14;)
                                      br 2 (;@15;)
                                    end
                                    unreachable
                                  end
                                  local.get 7
                                  i32.load offset=84
                                  i32.load8_u offset=169
                                  i32.const 64
                                  i32.and
                                  i32.eqz
                                  br_if 5 (;@10;)
                                end
                                local.get 9
                                f32.load offset=16
                                local.get 6
                                f32.load offset=20
                                f32.eq
                                br_if 1 (;@13;)
                              end
                              local.get 0
                              i32.load offset=80
                              local.get 1
                              i32.ne
                              if (result i32)  ;; label = @14
                                local.get 7
                                i32.load offset=4
                                local.tee 4
                                i32.const 32
                                i32.add
                                local.get 1
                                i32.const 33984
                                i32.add
                                local.get 4
                                i32.load offset=28
                                call_indirect (type 2)
                                local.get 0
                                local.get 1
                                i32.store offset=80
                                local.get 0
                                i32.load offset=72
                              else
                                local.get 7
                              end
                              i32.load offset=4
                              local.tee 4
                              i32.const 3032
                              i32.add
                              local.get 11
                              i32.const 33082
                              local.get 9
                              f32.load offset=16
                              local.get 4
                              i32.load offset=3028
                              call_indirect (type 55)
                              local.get 0
                              i32.load offset=72
                              local.set 7
                              local.get 2
                              br_if 1 (;@12;)
                            end
                            local.get 9
                            f32.load offset=20
                            local.get 6
                            f32.load offset=24
                            f32.eq
                            br_if 2 (;@10;)
                          end
                          local.get 0
                          i32.load offset=80
                          local.get 1
                          i32.ne
                          if (result i32)  ;; label = @12
                            local.get 7
                            i32.load offset=4
                            local.tee 4
                            i32.const 32
                            i32.add
                            local.get 1
                            i32.const 33984
                            i32.add
                            local.get 4
                            i32.load offset=28
                            call_indirect (type 2)
                            local.get 0
                            local.get 1
                            i32.store offset=80
                            local.get 0
                            i32.load offset=72
                          else
                            local.get 7
                          end
                          i32.load offset=4
                          local.tee 4
                          i32.const 3032
                          i32.add
                          local.get 11
                          i32.const 33083
                          local.get 9
                          f32.load offset=20
                          local.get 4
                          i32.load offset=3028
                          call_indirect (type 55)
                          local.get 0
                          i32.load offset=72
                          local.set 7
                        end
                        local.get 2
                        br_if 1 (;@9;)
                      end
                      local.get 9
                      i32.load offset=8
                      local.get 6
                      i32.load offset=12
                      i32.eq
                      br_if 1 (;@8;)
                    end
                    local.get 0
                    i32.load offset=80
                    local.get 1
                    i32.ne
                    if (result i32)  ;; label = @9
                      local.get 7
                      i32.load offset=4
                      local.tee 4
                      i32.const 32
                      i32.add
                      local.get 1
                      i32.const 33984
                      i32.add
                      local.get 4
                      i32.load offset=28
                      call_indirect (type 2)
                      local.get 0
                      local.get 1
                      i32.store offset=80
                      local.get 0
                      i32.load offset=72
                    else
                      local.get 7
                    end
                    i32.load offset=4
                    local.tee 4
                    i32.const 3072
                    i32.add
                    local.get 11
                    i32.const 10242
                    local.get 9
                    i32.load offset=8
                    local.get 4
                    i32.load offset=3068
                    call_indirect (type 6)
                    local.get 0
                    i32.load offset=72
                    local.set 7
                    local.get 2
                    br_if 1 (;@7;)
                  end
                  local.get 9
                  i32.load offset=12
                  local.get 6
                  i32.load offset=16
                  i32.eq
                  br_if 1 (;@6;)
                end
                local.get 0
                i32.load offset=80
                local.get 1
                i32.ne
                if (result i32)  ;; label = @7
                  local.get 7
                  i32.load offset=4
                  local.tee 4
                  i32.const 32
                  i32.add
                  local.get 1
                  i32.const 33984
                  i32.add
                  local.get 4
                  i32.load offset=28
                  call_indirect (type 2)
                  local.get 0
                  local.get 1
                  i32.store offset=80
                  local.get 0
                  i32.load offset=72
                else
                  local.get 7
                end
                i32.load offset=4
                local.tee 4
                i32.const 3072
                i32.add
                local.get 11
                i32.const 10243
                local.get 9
                i32.load offset=12
                local.get 4
                i32.load offset=3068
                call_indirect (type 6)
                local.get 0
                i32.load offset=72
                local.tee 7
                i32.load offset=84
                i32.load8_u offset=19
                i32.const 8
                i32.and
                i32.eqz
                br_if 3 (;@3;)
                local.get 2
                br_if 2 (;@4;)
                br 1 (;@5;)
              end
              local.get 7
              i32.load offset=84
              i32.load8_u offset=19
              i32.const 8
              i32.and
              i32.eqz
              br_if 2 (;@3;)
            end
            local.get 6
            i32.load8_u offset=32
            i32.const 1
            i32.ne
            br_if 1 (;@3;)
          end
          local.get 0
          i32.load offset=80
          local.get 1
          i32.ne
          if (result i32)  ;; label = @4
            local.get 7
            i32.load offset=4
            local.tee 4
            i32.const 32
            i32.add
            local.get 1
            i32.const 33984
            i32.add
            local.get 4
            i32.load offset=28
            call_indirect (type 2)
            local.get 0
            local.get 1
            i32.store offset=80
            local.get 0
            i32.load offset=72
          else
            local.get 7
          end
          i32.load offset=4
          local.tee 4
          i32.const 3052
          i32.add
          local.get 11
          i32.const 4100
          i32.const 878736
          local.get 4
          i32.load offset=3048
          call_indirect (type 6)
        end
        local.get 0
        i32.load offset=8
        i32.load8_u offset=16
        i32.const 4
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 9
        f32.load offset=24
        local.set 26
        local.get 2
        i32.eqz
        if  ;; label = @3
          local.get 6
          f32.load offset=28
          local.get 26
          f32.eq
          br_if 1 (;@2;)
        end
        local.get 0
        i32.load offset=72
        i32.load offset=4
        local.tee 2
        i32.const 3032
        i32.add
        local.get 11
        i32.const 34046
        local.get 26
        local.get 2
        i32.load offset=3028
        call_indirect (type 55)
      end
      local.get 9
      local.set 14
    end
    local.get 12
    i32.const 52
    i32.add
    local.tee 2
    i32.const 1
    i32.store8 offset=8
    local.get 2
    i64.const 4294967296000
    i64.store align=4
    local.get 2
    i32.const 0
    i32.store
    local.get 3
    i32.load offset=12
    local.set 4
    local.get 2
    i32.const 1
    i32.store8 offset=8
    local.get 2
    local.get 4
    i32.store offset=4
    local.get 3
    i32.load offset=16
    local.set 9
    block  ;; label = @1
      local.get 0
      i32.load offset=72
      local.tee 5
      i32.load offset=84
      local.tee 4
      i32.load offset=168
      local.tee 7
      i32.const 1048576
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 28
      local.get 29
      i64.le_u
      if  ;; label = @2
        local.get 9
        i32.load8_u offset=44
        br_if 1 (;@1;)
      end
      local.get 1
      local.get 0
      i32.load offset=80
      i32.eq
      br_if 0 (;@1;)
      local.get 5
      i32.load offset=4
      local.tee 4
      i32.const 32
      i32.add
      local.get 1
      i32.const 33984
      i32.add
      local.get 4
      i32.load offset=28
      call_indirect (type 2)
      local.get 0
      local.get 1
      i32.store offset=80
      local.get 0
      i32.load offset=72
      local.tee 5
      i32.load offset=84
      local.tee 4
      i32.load offset=168
      local.set 7
    end
    block  ;; label = @1
      local.get 7
      i32.const 8192
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=4
      i32.const 3
      i32.eq
      if  ;; label = @2
        local.get 4
        i32.load8_u offset=172
        i32.const 2
        i32.and
        br_if 1 (;@1;)
      end
      local.get 2
      i32.load
      local.tee 7
      local.get 9
      i32.load offset=36
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.load offset=80
        local.get 1
        i32.ne
        if  ;; label = @3
          local.get 5
          i32.load offset=4
          local.tee 4
          i32.const 32
          i32.add
          local.get 1
          i32.const 33984
          i32.add
          local.get 4
          i32.load offset=28
          call_indirect (type 2)
          local.get 0
          local.get 1
          i32.store offset=80
          local.get 0
          i32.load offset=72
          local.set 5
          local.get 2
          i32.load
          local.set 7
        end
        local.get 5
        i32.load offset=4
        local.tee 4
        i32.const 3072
        i32.add
        local.get 11
        i32.const 33084
        local.get 7
        local.get 4
        i32.load offset=3068
        call_indirect (type 6)
      end
      local.get 2
      i32.load offset=4
      local.tee 7
      local.get 9
      i32.load offset=40
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=72
      local.set 4
      local.get 0
      i32.load offset=80
      local.get 1
      i32.ne
      if (result i32)  ;; label = @2
        local.get 4
        i32.load offset=4
        local.tee 4
        i32.const 32
        i32.add
        local.get 1
        i32.const 33984
        i32.add
        local.get 4
        i32.load offset=28
        call_indirect (type 2)
        local.get 0
        local.get 1
        i32.store offset=80
        local.get 2
        i32.load offset=4
        local.set 7
        local.get 0
        i32.load offset=72
      else
        local.get 4
      end
      i32.load offset=4
      local.tee 1
      i32.const 3072
      i32.add
      local.get 11
      i32.const 33085
      local.get 7
      local.get 1
      i32.load offset=3068
      call_indirect (type 6)
    end
    local.get 3
    i32.load offset=16
    local.get 14
    local.get 2
    local.get 0
    i64.load offset=960
    call $fn_1259
    local.get 12
    i32.const 96
    i32.add
    global.set 0)
  ;; Function 2159
  ;; Public source: GrGLRenderTarget::dumpMemoryStatistics(SkTraceMemoryDump*) const | src/gpu/ganesh/gl/GrGLRenderTarget.cpp | match: close
  ;; Initial table slot: 8863
  (func $fn_2159 (type 2) (param i32 i32)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=39
      i32.eqz
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=20
        call_indirect (type 1)
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=40
      local.get 0
      local.get 0
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 2
      local.get 2
      i32.load
      i32.load offset=52
      call_indirect (type 1)
      i32.const 0
      i32.ne
      i32.sub
      local.tee 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 3
      i32.const 24
      i32.add
      local.tee 2
      local.get 0
      local.get 0
      i32.load
      i32.load offset=40
      call_indirect (type 2)
      local.get 3
      local.get 0
      local.get 0
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i64.load offset=140 align=4
      local.tee 5
      i64.store
      local.get 3
      local.get 5
      i64.store offset=16
      local.get 2
      local.get 3
      local.get 4
      i32.const 0
      i32.const 0
      call $fn_769
      local.set 4
      local.get 2
      i32.load8_u offset=80
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 2
        local.get 2
        i32.load
        i32.load
        call_indirect (type 1)
        drop
      end
      local.get 2
      i32.const 0
      i32.store8 offset=80
      local.get 2
      local.get 0
      local.get 0
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      call $fn_6102
      local.get 2
      i32.const 41480
      call $fn_224
      local.get 0
      local.get 0
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.get 1
      local.get 2
      i32.const 31155
      local.get 4
      call $fn_3702
      local.get 3
      i32.const 12
      i32.add
      local.tee 4
      i32.const 1853300
      i32.store
      local.get 4
      local.get 0
      i32.load offset=28
      call $fn_1765
      local.get 1
      local.get 3
      i32.load offset=24
      i32.const 8
      i32.add
      i32.const 41464
      local.get 4
      i32.load
      i32.const 8
      i32.add
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 6)
      local.get 4
      call $fn_209
      drop
      local.get 2
      call $fn_209
      drop
    end
    local.get 3
    i32.const 128
    i32.add
    global.set 0)
  ;; Function 2160
  ;; Public source: GrGLRenderTarget::bindInternal(unsigned int, bool) | src/gpu/ganesh/gl/GrGLRenderTarget.cpp | match: likely
  (func $fn_2160 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 7
    global.set 0
    local.get 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.load offset=112
    local.get 1
    local.get 0
    i32.const 20
    i32.add
    local.get 0
    i32.const 24
    i32.add
    local.get 2
    select
    i32.load
    call $fn_3680
    block  ;; label = @1
      local.get 0
      i32.load offset=24
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=20
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=38
      local.get 2
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 3
      local.get 3
      i32.load
      i32.load offset=48
      call_indirect (type 1)
      local.set 5
      local.get 0
      local.get 0
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i32.load offset=112
      i32.load offset=72
      local.tee 3
      i32.load offset=84
      i32.load8_u offset=173
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 3
        i32.load offset=4
        local.tee 3
        i32.const 1312
        i32.add
        local.get 1
        i32.const 36064
        i32.const 3553
        i32.const 0
        i32.const 0
        local.get 3
        i32.load offset=1308
        call_indirect (type 11)
      end
      block  ;; label = @2
        local.get 2
        if  ;; label = @3
          local.get 0
          i32.load
          local.set 6
          local.get 0
          local.get 0
          i32.load offset=12
          local.tee 4
          i32.const 1
          i32.le_s
          if (result i32)  ;; label = @4
            local.get 0
            local.get 6
            i32.const 12
            i32.sub
            i32.load
            i32.add
            i32.load offset=112
            i32.load offset=8
            local.set 4
            local.get 7
            i32.const 8
            i32.add
            local.tee 3
            local.get 0
            local.get 6
            i32.load offset=40
            call_indirect (type 2)
            local.get 4
            local.get 3
            local.get 4
            i32.load
            i32.load offset=24
            call_indirect (type 3)
            local.tee 6
            local.get 4
            i32.load offset=60
            local.tee 4
            local.get 4
            local.get 6
            i32.gt_s
            select
            local.set 4
            local.get 3
            i32.load8_u offset=80
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 3
              local.get 3
              i32.load
              i32.load
              call_indirect (type 1)
              drop
            end
            local.get 3
            i32.const 0
            i32.store8 offset=80
            local.get 0
            i32.load
          else
            local.get 6
          end
          i32.const 12
          i32.sub
          i32.load
          i32.add
          i32.load offset=112
          i32.load offset=72
          i32.load offset=4
          local.tee 3
          i32.const 1332
          i32.add
          local.get 1
          i32.const 36064
          local.get 5
          call $fn_568
          local.get 5
          i32.load offset=20
          i32.const 0
          local.get 4
          local.get 3
          i32.load offset=1328
          call_indirect (type 13)
          br 1 (;@2;)
        end
        local.get 0
        local.get 0
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.load offset=112
        i32.load offset=72
        i32.load offset=4
        local.tee 3
        i32.const 1312
        i32.add
        local.get 1
        i32.const 36064
        local.get 5
        call $fn_568
        local.get 5
        i32.load offset=20
        i32.const 0
        local.get 3
        i32.load offset=1308
        call_indirect (type 11)
      end
      local.get 0
      local.get 2
      i32.store8 offset=38
      local.get 0
      local.get 2
      i32.add
      i32.const 1
      i32.store8 offset=36
    end
    block  ;; label = @1
      local.get 0
      local.get 2
      i32.add
      local.tee 5
      i32.load8_u offset=36
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.load offset=112
        i32.load offset=72
        i32.load offset=4
        local.set 3
        block  ;; label = @3
          local.get 0
          i32.const 8
          i32.const 4
          local.get 2
          select
          i32.add
          i32.load
          local.tee 2
          if  ;; label = @4
            local.get 3
            i32.const 1292
            i32.add
            local.get 1
            i32.const 36128
            i32.const 36161
            local.get 2
            i32.load offset=196
            local.get 3
            i32.load offset=1288
            call_indirect (type 9)
            local.get 2
            i32.load offset=192
            local.tee 3
            i32.const 27
            i32.ge_u
            if  ;; label = @5
              local.get 3
              i32.const 27
              i32.ne
              br_if 4 (;@1;)
              local.get 0
              local.get 0
              i32.load
              i32.const 12
              i32.sub
              i32.load
              i32.add
              i32.load offset=112
              i32.load offset=72
              i32.load offset=4
              local.tee 0
              i32.const 1292
              i32.add
              local.get 1
              i32.const 36096
              i32.const 36161
              local.get 2
              i32.load offset=196
              local.get 0
              i32.load offset=1288
              call_indirect (type 9)
              br 2 (;@3;)
            end
            local.get 0
            local.get 0
            i32.load
            i32.const 12
            i32.sub
            i32.load
            i32.add
            i32.load offset=112
            i32.load offset=72
            i32.load offset=4
            local.tee 0
            i32.const 1292
            i32.add
            local.get 1
            i32.const 36096
            i32.const 36161
            i32.const 0
            local.get 0
            i32.load offset=1288
            call_indirect (type 9)
            br 1 (;@3;)
          end
          local.get 3
          i32.const 1292
          i32.add
          local.get 1
          i32.const 36128
          i32.const 36161
          i32.const 0
          local.get 3
          i32.load offset=1288
          call_indirect (type 9)
          local.get 0
          local.get 0
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          i32.load offset=112
          i32.load offset=72
          i32.load offset=4
          local.tee 0
          i32.const 1292
          i32.add
          local.get 1
          i32.const 36096
          i32.const 36161
          i32.const 0
          local.get 0
          i32.load offset=1288
          call_indirect (type 9)
        end
        local.get 5
        i32.const 0
        i32.store8 offset=36
      end
      local.get 7
      i32.const 112
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 2161
  ;; Public source: GrGLTexture::dumpMemoryStatistics(SkTraceMemoryDump*) const | src/gpu/ganesh/gl/GrGLTexture.cpp | match: close
  ;; Initial table slot: 8714
  (func $fn_2161 (type 2) (param i32 i32)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=28
      i32.eqz
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=20
        call_indirect (type 1)
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 3
      i32.const 24
      i32.add
      local.tee 2
      local.get 0
      local.get 0
      i32.load
      i32.load offset=36
      call_indirect (type 2)
      local.get 3
      local.get 0
      local.get 0
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i64.load offset=140 align=4
      local.tee 5
      i64.store offset=16
      local.get 0
      i32.load offset=8
      local.set 4
      local.get 3
      local.get 5
      i64.store
      local.get 2
      local.get 3
      i32.const 1
      local.get 4
      i32.const 0
      i32.ne
      i32.const 0
      call $fn_769
      local.set 4
      local.get 2
      i32.load8_u offset=80
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 2
        local.get 2
        i32.load
        i32.load
        call_indirect (type 1)
        drop
      end
      local.get 2
      i32.const 0
      i32.store8 offset=80
      local.get 2
      local.get 0
      local.get 0
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      call $fn_6102
      local.get 2
      i32.const 59261
      call $fn_224
      local.get 0
      local.get 0
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.get 1
      local.get 2
      i32.const 59291
      local.get 4
      call $fn_3702
      local.get 3
      i32.const 12
      i32.add
      local.tee 4
      i32.const 1853300
      i32.store
      local.get 4
      local.get 0
      i32.load offset=20
      call $fn_1765
      local.get 1
      local.get 3
      i32.load offset=24
      i32.const 8
      i32.add
      i32.const 59250
      local.get 4
      i32.load
      i32.const 8
      i32.add
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 6)
      local.get 4
      call $fn_209
      drop
      local.get 2
      call $fn_209
      drop
    end
    local.get 3
    i32.const 128
    i32.add
    global.set 0)
  ;; Function 2162
  ;; Public source: GrThreadSafeCache::add(skgpu::UniqueKey const&, GrSurfaceProxyView const&) | src/gpu/ganesh/GrThreadSafeCache.cpp | match: likely
  (func $fn_2162 (type 6) (param i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 1
    i32.const 1
    i32.atomic.rmw8.xchg_u
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 1
      call $fn_435
    end
    local.get 4
    local.get 1
    local.get 2
    local.get 3
    call $fn_2730
    local.get 4
    i32.load
    local.set 2
    local.get 4
    i32.const 0
    i32.store
    local.get 0
    local.get 2
    i32.store
    local.get 0
    local.get 4
    i32.load offset=4
    i32.store offset=4
    local.get 0
    local.get 4
    i32.load16_u offset=8
    i32.store16 offset=8
    block  ;; label = @1
      local.get 4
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
      local.tee 2
      if  ;; label = @2
        local.get 0
        i32.load offset=12
        local.get 0
        i32.load offset=8
        local.get 2
        call_indirect (type 2)
      end
      local.get 0
      call $free
    end
    block  ;; label = @1
      local.get 4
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
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 1
    i32.const 0
    i32.atomic.store8
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2163
  (func $fn_2163 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.const 1
    i32.atomic.rmw8.xchg_u
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 1
      call $fn_435
    end
    local.get 3
    local.get 1
    local.get 2
    call $fn_2731
    local.get 3
    i32.load
    local.set 2
    local.get 3
    i32.const 0
    i32.store
    local.get 0
    local.get 2
    i32.store
    local.get 0
    local.get 3
    i32.load offset=4
    i32.store offset=4
    local.get 0
    local.get 3
    i32.load16_u offset=8
    i32.store16 offset=8
    block  ;; label = @1
      local.get 3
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
      local.tee 2
      if  ;; label = @2
        local.get 0
        i32.load offset=12
        local.get 0
        i32.load offset=8
        local.get 2
        call_indirect (type 2)
      end
      local.get 0
      call $free
    end
    block  ;; label = @1
      local.get 3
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
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 1
    i32.const 0
    i32.atomic.store8
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2164
  ;; Public source: SkTMultiMap<GrGpuResource, skgpu::ScratchKey, GrResourceCache::ScratchMapTraits>::insert(skgpu::ScratchKey const&, GrGpuResource*) | src/gpu/ganesh/GrResourceCache.cpp | match: exact
  (func $fn_2164 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=4
          local.tee 4
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 1
          i32.load
          local.tee 6
          i32.const 8
          i32.add
          local.set 9
          i32.const 1
          local.get 6
          i32.load
          local.tee 1
          local.get 1
          i32.const 1
          i32.le_u
          select
          local.tee 10
          local.get 4
          i32.const 1
          i32.sub
          i32.and
          local.set 1
          local.get 0
          i32.load offset=8
          local.set 11
          loop  ;; label = @4
            local.get 11
            local.get 1
            i32.const 3
            i32.shl
            i32.add
            local.tee 3
            i32.load
            local.tee 7
            i32.eqz
            br_if 1 (;@3;)
            block  ;; label = @5
              local.get 7
              local.get 10
              i32.ne
              br_if 0 (;@5;)
              local.get 6
              i64.load align=1
              local.get 3
              i32.load offset=4
              local.tee 3
              i32.load
              local.tee 7
              i32.load offset=32
              local.tee 12
              i64.load align=1
              i64.ne
              br_if 0 (;@5;)
              local.get 9
              local.get 12
              i32.const 8
              i32.add
              local.get 6
              i32.load16_u offset=6
              i32.const 2
              i32.shl
              call $fn_219
              i32.eqz
              br_if 3 (;@2;)
            end
            local.get 1
            local.get 4
            i32.const 0
            local.get 1
            i32.const 0
            i32.le_s
            select
            i32.add
            i32.const 1
            i32.sub
            local.set 1
            local.get 8
            i32.const 1
            i32.add
            local.tee 8
            local.get 4
            i32.ne
            br_if 0 (;@4;)
          end
        end
        i32.const 12
        call $allocate_or_abort_207
        local.tee 1
        i64.const 4294967296
        i64.store offset=4 align=4
        local.get 1
        local.get 2
        i32.store
        local.get 5
        local.get 1
        i32.store offset=12
        local.get 4
        i32.const 3
        i32.mul
        local.get 0
        i32.load
        i32.const 2
        i32.shl
        i32.le_s
        if  ;; label = @3
          local.get 0
          i32.const 4
          local.get 4
          i32.const 1
          i32.shl
          local.get 4
          i32.const 0
          i32.le_s
          select
          call $fn_6111
        end
        local.get 0
        local.get 5
        i32.const 12
        i32.add
        call $fn_6110
        br 1 (;@1;)
      end
      i32.const 12
      call $allocate_or_abort_207
      local.tee 1
      i32.const 1
      i32.store offset=8
      local.get 1
      local.get 7
      i32.store
      local.get 1
      local.get 3
      i32.load offset=4
      i32.store offset=4
      local.get 3
      local.get 2
      i32.store
      local.get 3
      local.get 1
      i32.store offset=4
      local.get 3
      local.get 3
      i32.load offset=8
      i32.const 1
      i32.add
      i32.store offset=8
    end
    local.get 0
    local.get 0
    i32.load offset=12
    i32.const 1
    i32.add
    i32.store offset=12
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2165
  ;; Public source: GrResourceCache::findAndRefScratchResource(skgpu::ScratchKey const&) | src/gpu/ganesh/GrResourceCache.cpp | match: exact
  (func $fn_2165 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=48
    local.tee 4
    i32.const 0
    i32.le_s
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    i32.const 44
    i32.add
    local.set 8
    local.get 1
    i32.load
    local.tee 5
    i32.const 8
    i32.add
    local.set 9
    i32.const 1
    local.get 5
    i32.load
    local.tee 2
    local.get 2
    i32.const 1
    i32.le_u
    select
    local.tee 10
    local.get 4
    i32.const 1
    i32.sub
    i32.and
    local.set 2
    local.get 0
    i32.load offset=52
    local.set 11
    block  ;; label = @1
      loop  ;; label = @2
        local.get 11
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        local.tee 3
        i32.load
        local.tee 6
        i32.eqz
        if  ;; label = @3
          i32.const 0
          return
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 6
            local.get 10
            i32.ne
            br_if 0 (;@4;)
            local.get 5
            i64.load align=1
            local.get 3
            i32.load offset=4
            i32.load
            local.tee 3
            i32.load offset=32
            local.tee 6
            i64.load align=1
            i64.ne
            br_if 0 (;@4;)
            local.get 9
            local.get 6
            i32.const 8
            i32.add
            local.get 5
            i32.load16_u offset=6
            i32.const 2
            i32.shl
            call $fn_219
            i32.eqz
            br_if 1 (;@3;)
          end
          i32.const 0
          local.set 3
          local.get 2
          local.get 4
          i32.const 0
          local.get 2
          i32.const 0
          i32.le_s
          select
          i32.add
          i32.const 1
          i32.sub
          local.set 2
          local.get 7
          i32.const 1
          i32.add
          local.tee 7
          local.get 4
          i32.ne
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      local.get 8
      local.get 1
      local.get 3
      call $fn_2167
      local.get 0
      local.get 3
      call $fn_2734
    end
    local.get 3)
  ;; Function 2166
  ;; Public source: skia_private::THashTable<GrGpuResource*, skgpu::UniqueKey, SkTDynamicHash<GrGpuResource, skgpu::UniqueKey, GrResourceCache::UniqueHashTraits>::AdaptedTraits>::removeIfExists(skgpu::UniqueKey const&) | src/gpu/ganesh/GrResourceCache.cpp | match: exact
  (func $fn_2166 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 2
    i32.const 0
    i32.le_s
    if  ;; label = @1
      return
    end
    local.get 1
    i32.load
    local.tee 3
    i32.const 8
    i32.add
    local.set 6
    i32.const 1
    local.get 3
    i32.load
    local.tee 1
    local.get 1
    i32.const 1
    i32.le_u
    select
    local.tee 9
    local.get 2
    i32.const 1
    i32.sub
    i32.and
    local.set 1
    local.get 0
    i32.load offset=8
    local.set 7
    loop  ;; label = @1
      local.get 7
      local.get 1
      i32.const 3
      i32.shl
      i32.add
      local.tee 5
      i32.load
      local.set 4
      local.get 4
      i32.eqz
      if  ;; label = @2
        return
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          local.get 9
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          i64.load align=1
          local.get 5
          i32.load offset=4
          i32.load offset=68
          local.tee 4
          i64.load align=1
          i64.ne
          br_if 0 (;@3;)
          local.get 6
          local.get 4
          i32.const 8
          i32.add
          local.get 3
          i32.load16_u offset=6
          i32.const 2
          i32.shl
          call $fn_219
          br_if 0 (;@3;)
          local.get 0
          local.get 0
          i32.load
          i32.const 1
          i32.sub
          i32.store
          local.get 7
          local.get 1
          local.get 2
          i32.const 0
          local.get 1
          i32.const 0
          i32.le_s
          select
          i32.add
          i32.const 1
          i32.sub
          local.tee 3
          i32.const 3
          i32.shl
          i32.add
          local.set 6
          loop  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 6
                i32.load
                local.tee 8
                if  ;; label = @7
                  local.get 1
                  local.set 4
                  local.get 2
                  i32.const 1
                  i32.sub
                  local.set 9
                  local.get 3
                  local.set 1
                  loop  ;; label = @8
                    local.get 4
                    local.get 8
                    local.get 9
                    i32.and
                    local.tee 3
                    i32.gt_s
                    local.get 1
                    local.get 3
                    i32.le_s
                    local.tee 10
                    i32.and
                    i32.eqz
                    if  ;; label = @9
                      local.get 1
                      local.get 4
                      i32.le_s
                      br_if 3 (;@6;)
                      local.get 3
                      local.get 4
                      i32.lt_s
                      local.get 10
                      i32.or
                      i32.eqz
                      br_if 3 (;@6;)
                    end
                    local.get 7
                    local.get 1
                    local.get 2
                    i32.const 0
                    local.get 1
                    i32.const 0
                    i32.le_s
                    select
                    i32.add
                    i32.const 1
                    i32.sub
                    local.tee 1
                    i32.const 3
                    i32.shl
                    i32.add
                    local.tee 6
                    i32.load
                    local.tee 8
                    br_if 0 (;@8;)
                  end
                end
                local.get 5
                i32.load
                if  ;; label = @7
                  local.get 5
                  i32.const 0
                  i32.store
                end
                local.get 2
                i32.const 5
                i32.ge_s
                br_if 1 (;@5;)
                return
              end
              local.get 1
              local.get 4
              i32.ne
              if  ;; label = @6
                block  ;; label = @7
                  local.get 5
                  i32.load
                  if  ;; label = @8
                    local.get 5
                    local.get 6
                    i32.load offset=4
                    i32.store offset=4
                    local.get 0
                    i32.load offset=8
                    local.set 7
                    br 1 (;@7;)
                  end
                  local.get 5
                  local.get 6
                  i32.load offset=4
                  i32.store offset=4
                end
                local.get 5
                local.get 8
                i32.store
                local.get 0
                i32.load offset=4
                local.set 2
              end
              local.get 7
              local.get 1
              i32.const 3
              i32.shl
              i32.add
              local.set 5
              local.get 7
              local.get 1
              local.get 2
              i32.const 0
              local.get 1
              i32.const 0
              i32.le_s
              select
              i32.add
              i32.const 1
              i32.sub
              local.tee 3
              i32.const 3
              i32.shl
              i32.add
              local.set 6
              br 1 (;@4;)
            end
          end
          local.get 0
          i32.load
          i32.const 2
          i32.shl
          local.get 2
          i32.gt_s
          br_if 1 (;@2;)
          local.get 0
          local.get 2
          i32.const 1
          i32.shr_u
          call $fn_6108
          return
        end
        local.get 1
        local.get 2
        i32.const 0
        local.get 1
        i32.const 0
        i32.le_s
        select
        i32.add
        i32.const 1
        i32.sub
        local.set 1
        local.get 8
        i32.const 1
        i32.add
        local.tee 8
        local.get 2
        i32.ne
        br_if 1 (;@1;)
      end
    end)
  ;; Function 2167
  ;; Public source: SkTMultiMap<GrGpuResource, skgpu::ScratchKey, GrResourceCache::ScratchMapTraits>::remove(skgpu::ScratchKey const&, GrGpuResource const*) | src/gpu/ganesh/GrResourceCache.cpp | match: exact
  (func $fn_2167 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.load
      local.tee 7
      i32.const 8
      i32.add
      local.set 9
      i32.const 1
      local.get 7
      i32.load
      local.tee 5
      local.get 5
      i32.const 1
      i32.le_u
      select
      local.tee 8
      local.get 4
      i32.const 1
      i32.sub
      i32.and
      local.set 5
      local.get 0
      i32.load offset=8
      local.set 10
      loop  ;; label = @2
        local.get 10
        local.get 5
        i32.const 3
        i32.shl
        i32.add
        local.tee 6
        i32.load
        local.tee 11
        i32.eqz
        br_if 1 (;@1;)
        block  ;; label = @3
          block  ;; label = @4
            local.get 8
            local.get 11
            i32.ne
            br_if 0 (;@4;)
            local.get 7
            i64.load align=1
            local.get 6
            i32.load offset=4
            local.tee 6
            i32.load
            i32.load offset=32
            local.tee 11
            i64.load align=1
            i64.ne
            br_if 0 (;@4;)
            local.get 9
            local.get 11
            i32.const 8
            i32.add
            local.get 7
            i32.load16_u offset=6
            i32.const 2
            i32.shl
            call $fn_219
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 5
          local.get 4
          i32.const 0
          local.get 5
          i32.const 0
          i32.le_s
          select
          i32.add
          i32.const 1
          i32.sub
          local.set 5
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          local.get 4
          i32.ne
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      block  ;; label = @2
        local.get 2
        local.get 6
        i32.load
        i32.eq
        if  ;; label = @3
          i32.const 0
          local.set 4
          local.get 6
          local.set 5
          br 1 (;@2;)
        end
        local.get 6
        local.set 5
        loop  ;; label = @3
          local.get 5
          local.tee 4
          i32.load offset=4
          local.tee 5
          i32.eqz
          br_if 2 (;@1;)
          local.get 5
          i32.load
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 6
      local.get 6
      i32.load offset=8
      i32.const 1
      i32.sub
      i32.store offset=8
      block  ;; label = @2
        local.get 5
        i32.load offset=4
        local.tee 3
        if  ;; label = @3
          local.get 5
          local.get 3
          i32.load
          i32.store
          local.get 5
          local.get 3
          i32.load offset=4
          i32.store offset=4
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 4
          if  ;; label = @4
            local.get 4
            i32.const 0
            i32.store offset=4
            br 1 (;@3;)
          end
          i32.const 0
          local.set 7
          block  ;; label = @4
            local.get 0
            i32.load offset=4
            local.tee 3
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 1
            i32.load
            local.tee 2
            i32.const 8
            i32.add
            local.set 6
            i32.const 1
            local.get 2
            i32.load
            local.tee 1
            local.get 1
            i32.const 1
            i32.le_u
            select
            local.tee 8
            local.get 3
            i32.const 1
            i32.sub
            i32.and
            local.set 1
            local.get 0
            i32.load offset=8
            local.set 9
            loop  ;; label = @5
              local.get 9
              local.get 1
              i32.const 3
              i32.shl
              i32.add
              local.tee 4
              i32.load
              local.tee 10
              i32.eqz
              br_if 1 (;@4;)
              block  ;; label = @6
                block  ;; label = @7
                  local.get 8
                  local.get 10
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 2
                  i64.load align=1
                  local.get 4
                  i32.load offset=4
                  i32.load
                  i32.load offset=32
                  local.tee 10
                  i64.load align=1
                  i64.ne
                  br_if 0 (;@7;)
                  local.get 6
                  local.get 10
                  i32.const 8
                  i32.add
                  local.get 2
                  i32.load16_u offset=6
                  i32.const 2
                  i32.shl
                  call $fn_219
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 0
                  i32.load
                  i32.const 1
                  i32.sub
                  i32.store
                  local.get 9
                  local.get 1
                  local.get 3
                  i32.const 0
                  local.get 1
                  i32.const 0
                  i32.le_s
                  select
                  i32.add
                  i32.const 1
                  i32.sub
                  local.tee 6
                  i32.const 3
                  i32.shl
                  i32.add
                  local.set 8
                  loop  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 8
                        i32.load
                        local.tee 7
                        if  ;; label = @11
                          local.get 1
                          local.set 2
                          local.get 3
                          i32.const 1
                          i32.sub
                          local.set 10
                          local.get 6
                          local.set 1
                          loop  ;; label = @12
                            local.get 2
                            local.get 7
                            local.get 10
                            i32.and
                            local.tee 6
                            i32.gt_s
                            local.get 1
                            local.get 6
                            i32.le_s
                            local.tee 11
                            i32.and
                            i32.eqz
                            if  ;; label = @13
                              local.get 1
                              local.get 2
                              i32.le_s
                              br_if 3 (;@10;)
                              local.get 2
                              local.get 6
                              i32.gt_s
                              local.get 11
                              i32.or
                              i32.eqz
                              br_if 3 (;@10;)
                            end
                            local.get 9
                            local.get 1
                            local.get 3
                            i32.const 0
                            local.get 1
                            i32.const 0
                            i32.le_s
                            select
                            i32.add
                            i32.const 1
                            i32.sub
                            local.tee 1
                            i32.const 3
                            i32.shl
                            i32.add
                            local.tee 8
                            i32.load
                            local.tee 7
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 4
                        i32.load
                        if  ;; label = @11
                          local.get 4
                          i32.const 0
                          i32.store
                        end
                        local.get 3
                        i32.const 5
                        i32.ge_s
                        br_if 1 (;@9;)
                        br 6 (;@4;)
                      end
                      local.get 1
                      local.get 2
                      i32.ne
                      if  ;; label = @10
                        block  ;; label = @11
                          local.get 4
                          i32.load
                          if  ;; label = @12
                            local.get 4
                            local.get 8
                            i32.load offset=4
                            i32.store offset=4
                            local.get 0
                            i32.load offset=8
                            local.set 9
                            br 1 (;@11;)
                          end
                          local.get 4
                          local.get 8
                          i32.load offset=4
                          i32.store offset=4
                        end
                        local.get 4
                        local.get 7
                        i32.store
                        local.get 0
                        i32.load offset=4
                        local.set 3
                      end
                      local.get 9
                      local.get 1
                      i32.const 3
                      i32.shl
                      i32.add
                      local.set 4
                      local.get 9
                      local.get 1
                      local.get 3
                      i32.const 0
                      local.get 1
                      i32.const 0
                      i32.le_s
                      select
                      i32.add
                      i32.const 1
                      i32.sub
                      local.tee 6
                      i32.const 3
                      i32.shl
                      i32.add
                      local.set 8
                      br 1 (;@8;)
                    end
                  end
                  local.get 0
                  i32.load
                  i32.const 2
                  i32.shl
                  local.get 3
                  i32.gt_s
                  br_if 1 (;@6;)
                  local.get 0
                  local.get 3
                  i32.const 1
                  i32.shr_u
                  call $fn_6111
                  br 3 (;@4;)
                end
                local.get 1
                local.get 3
                i32.const 0
                local.get 1
                i32.const 0
                i32.le_s
                select
                i32.add
                i32.const 1
                i32.sub
                local.set 1
                local.get 7
                i32.const 1
                i32.add
                local.tee 7
                local.get 3
                i32.ne
                br_if 1 (;@5;)
              end
            end
          end
        end
        local.get 5
        local.set 3
      end
      local.get 3
      call $free
      local.get 0
      local.get 0
      i32.load offset=12
      i32.const 1
      i32.sub
      i32.store offset=12
    end)
  ;; Function 2168
  ;; Public source: GrResourceCache::processFreedGpuResources() | src/gpu/ganesh/GrResourceCache.cpp | match: close
  (func $fn_2168 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    i32.const 132
    i32.add
    local.set 7
    local.get 5
    i32.const 1
    i32.store offset=12
    local.get 0
    i32.const 1
    i32.atomic.rmw.sub offset=132
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 7
      call $fn_253
    end
    global.get 0
    i32.const 16
    i32.sub
    local.tee 9
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.const 120
      i32.add
      local.tee 2
      local.get 5
      i32.const 4
      i32.add
      local.tee 0
      i32.eq
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 2
        i32.load8_u offset=8
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=8
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load
        local.set 1
        local.get 2
        local.get 0
        i32.load
        i32.store
        local.get 0
        local.get 1
        i32.store
        local.get 2
        i32.load offset=4
        local.set 1
        local.get 2
        local.get 0
        i32.load offset=4
        i32.store offset=4
        local.get 0
        local.get 1
        i32.store offset=4
        local.get 2
        local.get 0
        i32.load offset=8
        i32.const -2
        i32.and
        local.get 2
        i32.load offset=8
        local.tee 1
        i32.const 1
        i32.and
        i32.or
        i32.store offset=8
        local.get 0
        local.get 0
        i32.load offset=8
        i32.const 1
        i32.and
        local.get 1
        i32.const -2
        i32.and
        i32.or
        i32.store offset=8
        br 1 (;@1;)
      end
      global.get 0
      i32.const 32
      i32.sub
      local.tee 4
      global.set 0
      local.get 9
      i32.const 4
      i32.add
      local.tee 1
      i64.const 0
      i64.store align=4
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=8
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 0
          i32.load offset=4
          local.set 3
          local.get 1
          local.get 0
          i32.load
          i32.store
          local.get 1
          local.get 3
          i32.const 1
          i32.shl
          i32.const 1
          i32.or
          i32.store offset=8
          local.get 0
          i32.const 1
          i32.store offset=8
          local.get 0
          i32.const 0
          i32.store
          local.get 0
          i32.load offset=4
          local.set 3
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=4
        local.set 3
        local.get 4
        i64.const 536870911
        i64.store offset=24
        local.get 4
        i32.const 8
        i32.store offset=16
        local.get 4
        i32.const 8
        i32.add
        local.get 4
        i32.const 16
        i32.add
        local.get 3
        f64.const 0x1p+0 (;=1;)
        call $fn_220
        local.get 4
        i32.load offset=12
        local.set 6
        local.get 1
        local.get 4
        i32.load offset=8
        local.tee 10
        i32.store
        local.get 1
        local.get 3
        i32.store offset=4
        local.get 1
        local.get 6
        i32.const 2
        i32.shr_u
        i32.const 1
        i32.or
        i32.store offset=8
        local.get 0
        i32.load offset=4
        local.tee 3
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        i32.const 0
        local.set 6
        loop  ;; label = @3
          local.get 6
          i32.const 3
          i32.shl
          local.tee 8
          local.get 0
          i32.load
          i32.add
          local.tee 3
          i32.load
          local.set 11
          local.get 3
          i32.const 0
          i32.store
          local.get 8
          local.get 10
          i32.add
          local.tee 8
          local.get 11
          i32.store
          local.get 8
          local.get 3
          i32.load offset=4
          i32.store offset=4
          block  ;; label = @4
            local.get 3
            i32.load
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 3
            call $fn_241
          end
          local.get 6
          i32.const 1
          i32.add
          local.tee 6
          local.get 0
          i32.load offset=4
          local.tee 3
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      local.get 1
      local.get 3
      i32.store offset=4
      local.get 0
      i32.const 0
      i32.store offset=4
      local.get 4
      i32.const 32
      i32.add
      global.set 0
      local.get 1
      local.set 4
      local.get 0
      local.get 2
      call $fn_6105
      local.get 2
      local.get 1
      call $fn_6105
      local.get 1
      i32.load offset=4
      local.tee 2
      if  ;; label = @2
        local.get 1
        i32.load
        local.tee 0
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        local.set 2
        loop  ;; label = @3
          block  ;; label = @4
            local.get 0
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
            call $fn_241
          end
          local.get 0
          i32.const 8
          i32.add
          local.tee 0
          local.get 2
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 4
      i32.load8_u offset=8
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.load
      call $free_if_nonzero_208
    end
    local.get 9
    i32.const 16
    i32.add
    global.set 0
    local.get 7
    i32.const 1
    i32.atomic.rmw.add
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 7
      i32.const 1
      call $fn_255
    end
    local.get 5
    i32.load offset=8
    local.tee 1
    if  ;; label = @1
      local.get 5
      i32.load offset=4
      local.tee 0
      local.get 1
      i32.const 3
      i32.shl
      i32.add
      local.set 2
      loop  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          call $fn_241
        end
        local.get 0
        i32.const 8
        i32.add
        local.tee 0
        local.get 2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 5
    i32.load8_u offset=12
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 5
      i32.load offset=4
      call $free_if_nonzero_208
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2169
  ;; Public source: GrSurfaceProxyPriv::doLazyInstantiation(GrResourceProvider*) | src/gpu/ganesh/GrSurfaceProxy.cpp | match: close
  (func $fn_2169 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block (result i32)  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load
              local.tee 2
              local.get 2
              i32.load
              i32.load offset=28
              call_indirect (type 1)
              local.tee 2
              i32.load
              i32.load16_u offset=4
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.const 8
              i32.add
              local.get 1
              local.get 2
              call $fn_883
              local.get 3
              i32.load offset=8
              local.tee 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.load
              local.set 2
              i32.const 1
              br 1 (;@4;)
            end
            local.get 3
            i32.const 8
            i32.add
            local.tee 4
            local.get 0
            i32.load
            local.tee 2
            local.get 2
            i32.load
            i32.load offset=40
            call_indirect (type 2)
            local.get 3
            local.get 1
            i32.store offset=60
            local.get 2
            i32.load offset=160
            local.tee 2
            i32.eqz
            br_if 1 (;@3;)
            local.get 3
            i32.const 48
            i32.add
            local.get 2
            local.get 3
            i32.const 60
            i32.add
            local.get 4
            local.get 2
            i32.load
            i32.load offset=24
            call_indirect (type 6)
            local.get 0
            i32.load
            local.set 2
            local.get 3
            i32.load offset=48
            local.tee 4
            i32.eqz
            br_if 2 (;@2;)
            local.get 3
            i32.load8_u offset=56
            local.get 4
            i32.const 0
            i32.ne
            i32.and
            local.set 6
            local.get 3
            i32.load offset=52
            i32.const 1
            i32.eq
          end
          local.set 5
          local.get 2
          i32.load offset=120
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 2
            local.get 4
            i64.load offset=140 align=4
            i64.store offset=120
            local.get 0
            i32.load
            local.set 2
          end
          block  ;; label = @4
            local.get 2
            local.get 2
            i32.load
            i32.load offset=12
            call_indirect (type 1)
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            local.get 5
            i32.store8 offset=12
            local.get 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            local.get 2
            i32.load
            i32.load offset=12
            call_indirect (type 1)
            local.tee 2
            i32.load
            i32.load16_u offset=4
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            local.get 4
            i32.load
            i32.load offset=48
            call_indirect (type 1)
            local.tee 5
            local.get 5
            i32.load
            i32.const 12
            i32.sub
            i32.load
            i32.add
            i32.load offset=68
            i32.load16_u offset=4
            br_if 0 (;@4;)
            local.get 1
            local.get 2
            local.get 4
            call $fn_2810
          end
          local.get 0
          i32.load
          local.tee 2
          i32.load offset=8
          local.set 1
          local.get 2
          local.get 4
          i32.store offset=8
          block  ;; label = @4
            local.get 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            call $fn_241
          end
          i32.const 1
          local.set 5
          local.get 6
          i32.eqz
          br_if 2 (;@1;)
          local.get 0
          i32.load
          local.tee 1
          i32.load offset=160
          local.set 0
          local.get 1
          i32.const 0
          i32.store offset=160
          local.get 0
          local.get 1
          i32.const 144
          i32.add
          local.get 0
          i32.eq
          if (result i32)  ;; label = @4
            i32.const 16
          else
            local.get 0
            i32.eqz
            br_if 3 (;@1;)
            i32.const 20
          end
          local.get 0
          i32.load
          i32.add
          i32.load
          call_indirect (type 0)
          br 2 (;@1;)
        end
        call $fn_237
        unreachable
      end
      local.get 2
      i64.const 0
      i64.store offset=120 align=4
    end
    local.get 3
    i32.const -64
    i32.sub
    global.set 0
    local.get 5)
  ;; Function 2170
  (func $fn_2170 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 8
    global.set 0
    local.get 2
    i32.load
    local.tee 9
    i64.load offset=120
    local.set 10
    local.get 2
    i32.const 0
    i32.store
    local.get 8
    local.get 10
    i64.store32 offset=52
    local.get 8
    i64.const 0
    i64.store offset=44 align=4
    local.get 8
    local.get 9
    i32.store offset=60
    local.get 8
    local.get 10
    i64.const 32
    i64.shr_u
    i64.store32 offset=56
    local.get 6
    i64.load align=4
    local.set 10
    local.get 8
    local.get 8
    i64.load offset=52 align=4
    i64.store offset=24
    local.get 8
    local.get 10
    i64.store offset=32
    local.get 8
    i64.const 0
    i64.store offset=16
    local.get 8
    local.get 10
    i64.store offset=8
    local.get 0
    local.get 1
    local.get 8
    i32.const 60
    i32.add
    local.get 3
    local.get 4
    local.get 8
    i32.const 16
    i32.add
    i32.const 1
    local.get 5
    local.get 8
    i32.const 8
    i32.add
    i32.const 0
    local.get 7
    call $fn_2738
    block  ;; label = @1
      local.get 8
      i32.load offset=60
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
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 8
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 2171
  ;; Public source: skgpu::ganesh::SurfaceFillContext::fillWithFP(std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>) | src/gpu/ganesh/SurfaceContext.cpp | match: exact
  (func $fn_2171 (type 2) (param i32 i32)
    (local i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 0
    i32.load offset=36
    i64.load offset=120
    local.tee 3
    i64.store32 offset=8
    local.get 2
    i64.const 0
    i64.store align=4
    local.get 2
    local.get 3
    i64.const 32
    i64.shr_u
    i64.store32 offset=12
    local.get 0
    local.get 2
    local.get 1
    call $fn_1267
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2172
  (func $fn_2172 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 v128)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=4
        local.tee 7
        local.get 7
        i32.load
        i32.load offset=12
        call_indirect (type 1)
        local.tee 12
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store offset=32
          local.get 0
          i32.const 0
          i32.store offset=8
          local.get 0
          i64.const 0
          i64.store
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 1
          i32.load offset=8
          local.tee 7
          if (result i32)  ;; label = @4
            local.get 7
            local.get 7
            i32.load
            i32.load offset=20
            call_indirect (type 1)
          else
            i32.const 0
          end
          local.tee 7
          i32.eqz
          br_if 0 (;@3;)
          local.get 7
          i32.load8_u offset=6
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.const 0
          i32.store offset=32
          local.get 0
          i32.const 0
          i32.store offset=8
          local.get 0
          i64.const 0
          i64.store
          br 1 (;@2;)
        end
        local.get 5
        i32.const 136
        i32.add
        local.get 1
        i32.load offset=4
        i32.load offset=8
        i32.load offset=120
        local.get 1
        i32.load offset=28
        local.get 1
        i32.load offset=8
        i32.const 16
        i32.add
        local.get 2
        call $fn_2226
        local.get 2
        i32.const 37
        i32.ge_u
        br_if 1 (;@1;)
        local.get 5
        i32.load offset=136
        local.tee 7
        i32.const 37
        i32.ge_u
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=28
        local.tee 4
        i32.const 37
        i32.ge_u
        br_if 1 (;@1;)
        local.get 4
        i32.const 2
        i32.shl
        i32.const 873580
        i32.add
        i32.load
        local.get 2
        i32.const 2
        i32.shl
        i32.const 873580
        i32.add
        i32.load
        local.get 7
        i32.const 2
        i32.shl
        i32.const 873728
        i32.add
        i32.load
        i32.and
        i32.and
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store offset=32
          local.get 0
          i32.const 0
          i32.store offset=8
          local.get 0
          i64.const 0
          i64.store
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 1
          i32.load offset=4
          i32.load offset=8
          i32.load offset=120
          i32.load8_u offset=20
          i32.const 2
          i32.and
          if  ;; label = @4
            local.get 5
            i32.load offset=140
            br_if 1 (;@3;)
          end
          local.get 0
          i32.const 0
          i32.store offset=32
          local.get 0
          i32.const 0
          i32.store offset=8
          local.get 0
          i64.const 0
          i64.store
          br 1 (;@2;)
        end
        i32.const 1
        local.set 6
        block  ;; label = @3
          block (result i32)  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 5
                        i32.load offset=136
                        local.tee 9
                        br_table 7 (;@3;) 5 (;@5;) 0 (;@10;) 0 (;@10;) 0 (;@10;) 1 (;@9;) 1 (;@9;) 1 (;@9;) 0 (;@10;) 1 (;@9;) 1 (;@9;) 1 (;@9;) 1 (;@9;) 1 (;@9;) 2 (;@8;) 5 (;@5;) 0 (;@10;) 0 (;@10;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 3 (;@7;) 0 (;@10;) 1 (;@9;) 1 (;@9;) 2 (;@8;) 1 (;@9;) 3 (;@7;) 1 (;@9;) 1 (;@9;) 4 (;@6;) 5 (;@5;) 0 (;@10;) 0 (;@10;) 0 (;@10;) 0 (;@10;) 0 (;@10;) 9 (;@1;)
                      end
                      i32.const 2
                      br 5 (;@4;)
                    end
                    i32.const 4
                    br 4 (;@4;)
                  end
                  i32.const 8
                  br 3 (;@4;)
                end
                i32.const 16
                br 2 (;@4;)
              end
              i32.const 3
              br 1 (;@4;)
            end
            i32.const 1
          end
          local.set 9
          i32.const 0
          local.set 6
        end
        local.get 3
        i32.load
        local.set 13
        local.get 3
        i32.load offset=8
        local.set 14
        local.get 1
        i32.load offset=4
        i32.load offset=8
        i32.load offset=120
        local.set 4
        block  ;; label = @3
          local.get 6
          if  ;; label = @4
            i32.const 0
            local.set 6
            i32.const 0
            local.set 7
            br 1 (;@3;)
          end
          i32.const 0
          local.set 6
          i32.const 0
          local.set 7
          local.get 4
          i32.load offset=68
          local.tee 8
          i32.eqz
          br_if 0 (;@3;)
          local.get 9
          local.get 8
          local.get 8
          local.get 9
          i32.lt_u
          select
          local.get 9
          local.get 8
          local.get 8
          local.get 9
          i32.gt_u
          select
          local.tee 7
          i32.rem_u
          local.tee 4
          if  ;; label = @4
            local.get 7
            local.get 7
            i32.ctz
            local.tee 10
            i32.shr_u
            local.set 6
            local.get 4
            local.get 4
            i32.ctz
            local.tee 11
            i32.shr_u
            local.set 7
            loop  ;; label = @5
              block  ;; label = @6
                local.get 7
                local.get 6
                local.get 6
                local.get 7
                i32.gt_u
                select
                local.set 4
                local.get 6
                local.get 7
                i32.eq
                br_if 0 (;@6;)
                local.get 6
                local.get 7
                i32.lt_u
                local.set 15
                local.get 6
                local.get 7
                i32.sub
                local.set 16
                local.get 7
                local.get 6
                i32.sub
                local.set 6
                local.get 4
                local.set 7
                local.get 6
                local.get 16
                local.get 15
                select
                local.get 6
                i32.ctz
                i32.shr_u
                local.tee 6
                br_if 1 (;@5;)
              end
            end
            local.get 4
            local.get 10
            local.get 11
            local.get 10
            local.get 11
            i32.lt_u
            select
            i32.shl
            local.set 7
          end
          i32.const 0
          local.set 6
          local.get 9
          local.get 7
          i32.div_u
          i64.extend_i32_u
          local.get 8
          i64.extend_i32_u
          i64.mul
          local.tee 17
          i32.wrap_i64
          local.tee 7
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 7
            br 1 (;@3;)
          end
          local.get 9
          i64.extend_i32_u
          local.get 14
          local.get 13
          i32.sub
          i64.extend_i32_u
          i64.mul
          local.tee 18
          i32.wrap_i64
          local.tee 6
          local.get 7
          i32.add
          i32.const 1
          i32.sub
          local.tee 4
          local.get 4
          local.get 7
          i32.rem_u
          i32.sub
          local.set 7
          local.get 4
          local.get 6
          i32.ge_u
          if (result i32)  ;; label = @4
            local.get 18
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            local.get 17
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            i32.or
          else
            i32.const 1
          end
          i32.eqz
          local.set 6
        end
        block  ;; label = @3
          local.get 6
          if  ;; label = @4
            local.get 7
            i64.extend_i32_u
            local.get 3
            i32.load offset=12
            local.get 3
            i32.load offset=4
            i32.sub
            i64.extend_i32_u
            i64.mul
            local.tee 17
            i64.const 32
            i64.shr_u
            i64.eqz
            br_if 1 (;@3;)
          end
          local.get 0
          i32.const 0
          i32.store offset=32
          local.get 0
          i32.const 0
          i32.store offset=8
          local.get 0
          i64.const 0
          i64.store
          br 1 (;@2;)
        end
        local.get 5
        i32.const 132
        i32.add
        local.get 12
        i32.load offset=68
        local.get 17
        i32.wrap_i64
        i32.const 4
        i32.const 2
        call $fn_2203
        local.get 5
        i32.load offset=132
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store offset=32
          local.get 0
          i32.const 0
          i32.store offset=8
          local.get 0
          i64.const 0
          i64.store
          br 1 (;@2;)
        end
        local.get 5
        local.get 3
        v128.load align=4
        v128.store offset=112 align=8
        local.get 1
        i32.load offset=12
        local.tee 12
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 3
          i32.load offset=12
          local.set 4
          local.get 3
          i32.load offset=4
          local.set 6
          local.get 1
          i32.load offset=8
          local.set 9
          local.get 3
          i32.load
          local.set 8
          local.get 5
          local.get 3
          i32.load offset=8
          i32.store offset=120
          local.get 5
          local.get 8
          i32.store offset=112
          local.get 5
          local.get 9
          i32.load offset=124
          local.tee 9
          local.get 6
          i32.sub
          i32.store offset=124
          local.get 5
          local.get 9
          local.get 4
          i32.sub
          i32.store offset=116
        end
        local.get 0
        i32.const 0
        i32.store offset=32
        local.get 0
        i32.const 0
        i32.store
        local.get 1
        i32.load offset=4
        i32.load offset=36
        local.set 4
        local.get 1
        i32.load offset=8
        local.tee 6
        if  ;; label = @3
          local.get 6
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 5
        local.get 6
        i32.store offset=84
        local.get 1
        i32.load offset=28
        local.set 6
        local.get 5
        i32.load offset=136
        local.set 9
        local.get 5
        i32.load offset=132
        local.tee 8
        if  ;; label = @3
          local.get 8
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 5
        local.get 8
        i32.store offset=108
        global.get 0
        i32.const 16
        i32.sub
        local.tee 10
        global.set 0
        local.get 4
        i32.load offset=32
        local.tee 8
        if  ;; label = @3
          local.get 8
          local.get 4
          i32.load
          call $fn_799
          local.get 4
          i32.const 0
          i32.store offset=32
        end
        i32.const 140
        call $allocate_or_abort_207
        local.get 5
        i32.load offset=84
        local.tee 11
        if  ;; label = @3
          local.get 11
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 5
        i32.load offset=108
        local.set 13
        local.get 5
        i32.const 0
        i32.store offset=108
        call $fn_1611
        local.tee 8
        local.get 11
        i32.store offset=100
        local.get 8
        i32.const 1846364
        i32.store
        local.get 5
        v128.load offset=112 align=4
        local.set 19
        local.get 8
        i32.const 0
        i32.store8 offset=136
        local.get 8
        i32.const 0
        i32.store offset=132
        local.get 8
        local.get 13
        i32.store offset=128
        local.get 8
        local.get 9
        i32.store offset=124
        local.get 8
        local.get 6
        i32.store offset=120
        local.get 8
        local.get 19
        v128.store offset=104 align=4
        local.get 5
        local.get 8
        i32.store
        local.get 8
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
        local.get 10
        local.get 8
        i32.store offset=12
        local.get 4
        local.get 10
        i32.const 12
        i32.add
        call $fn_2173
        drop
        block  ;; label = @3
          local.get 10
          i32.load offset=12
          local.tee 6
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 6
          local.get 6
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 5
        i32.load
        local.tee 6
        local.get 4
        local.get 5
        i32.load offset=84
        i32.const 0
        local.get 4
        local.get 4
        i32.load
        i32.load offset=8
        i32.load offset=120
        call $fn_1610
        local.get 6
        local.get 4
        i32.load
        call $fn_799
        local.get 10
        i32.const 16
        i32.add
        global.set 0
        local.get 5
        i32.load
        local.set 4
        local.get 5
        i32.const 0
        i32.store
        local.get 0
        local.get 4
        i32.store offset=8
        block  ;; label = @3
          local.get 5
          i32.load offset=108
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          call $fn_241
        end
        block  ;; label = @3
          local.get 5
          i32.load offset=84
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          local.get 4
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 5
        i32.load offset=132
        local.set 6
        local.get 5
        i32.const 0
        i32.store offset=132
        local.get 0
        i32.load
        local.set 4
        local.get 0
        local.get 6
        i32.store
        block  ;; label = @3
          local.get 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          call $fn_241
        end
        local.get 1
        i32.load offset=32
        local.set 1
        block  ;; label = @3
          local.get 5
          i32.load offset=136
          local.tee 4
          local.get 2
          i32.eq
          local.get 12
          i32.const 1
          i32.ne
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 3
            i32.load
            local.set 6
            local.get 3
            i32.load offset=8
            local.set 9
            local.get 3
            i32.load offset=4
            local.set 8
            local.get 3
            i32.load offset=12
            local.set 3
            local.get 5
            i32.const 0
            i32.store offset=80
            local.get 5
            i32.const 84
            i32.add
            local.get 4
            local.get 1
            local.get 5
            i32.const 80
            i32.add
            local.get 9
            local.get 6
            i32.sub
            local.tee 4
            local.get 3
            local.get 8
            i32.sub
            local.tee 9
            call $fn_3868
            local.set 6
            block  ;; label = @5
              local.get 5
              i32.load offset=80
              local.tee 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.const -1
              i32.atomic.rmw.add
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 3
              call $free
            end
            local.get 5
            i32.const 0
            i32.store offset=52
            local.get 5
            i32.const 56
            i32.add
            local.get 2
            local.get 1
            local.get 5
            i32.const 52
            i32.add
            local.get 4
            local.get 9
            call $fn_3868
            local.set 3
            block  ;; label = @5
              local.get 5
              i32.load offset=52
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.const -1
              i32.atomic.rmw.add
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 1
              call $free
            end
            local.get 3
            i32.load offset=8
            local.tee 1
            i32.const 37
            i32.ge_u
            if  ;; label = @5
              unreachable
            end
            local.get 0
            local.get 3
            i32.load offset=16
            local.get 1
            i32.const 2
            i32.shl
            i32.const 873876
            i32.add
            i32.load
            i32.mul
            i32.store offset=4
            local.get 5
            local.get 3
            call $fn_347
            local.tee 1
            i32.const 24
            i32.add
            local.get 6
            call $fn_347
            local.get 1
            local.get 7
            i32.store offset=48
            global.get 0
            i32.const 80
            i32.sub
            local.tee 2
            global.set 0
            local.get 2
            i32.const 4
            i32.add
            local.get 1
            call $fn_347
            local.tee 7
            i32.const 24
            i32.add
            local.get 1
            i32.const 24
            i32.add
            call $fn_347
            local.set 9
            local.get 7
            local.get 1
            i32.load offset=48
            i32.store offset=48
            i32.const 56
            call $allocate_or_abort_207
            local.tee 4
            i32.const 1848160
            i32.store
            local.get 4
            i32.const 4
            i32.add
            local.get 7
            call $fn_347
            drop
            local.get 4
            i32.const 28
            i32.add
            local.get 9
            call $fn_347
            drop
            local.get 4
            local.get 7
            i32.load offset=48
            i32.store offset=52
            local.get 2
            local.get 4
            i32.store offset=72
            local.get 2
            i32.const 56
            i32.add
            local.tee 4
            local.get 0
            i32.const 16
            i32.add
            call $fn_6141
            block  ;; label = @5
              local.get 4
              local.get 2
              i32.load offset=72
              local.tee 0
              i32.eq
              if (result i32)  ;; label = @6
                i32.const 16
              else
                local.get 0
                i32.eqz
                br_if 1 (;@5;)
                i32.const 20
              end
              local.set 4
              local.get 0
              local.get 0
              i32.load
              local.get 4
              i32.add
              i32.load
              call_indirect (type 0)
            end
            local.get 9
            call $fn_251
            local.get 7
            call $fn_251
            local.get 2
            i32.const 80
            i32.add
            global.set 0
            call $fn_251
            local.get 1
            call $fn_251
            local.get 3
            call $fn_251
            local.get 6
            call $fn_251
            br 1 (;@3;)
          end
          local.get 0
          local.get 7
          i32.store offset=4
        end
        local.get 5
        i32.load offset=132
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
        call $fn_241
      end
      local.get 5
      i32.const 144
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 2173
  (func $fn_2173 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.load
    local.tee 2
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.load8_u offset=52
        i32.const 16
        i32.and
        if  ;; label = @3
          local.get 0
          i32.load offset=12
          local.set 6
          block  ;; label = @4
            local.get 0
            i32.load offset=24
            local.tee 2
            local.get 0
            i32.load offset=28
            local.tee 3
            i32.lt_u
            if  ;; label = @5
              local.get 2
              local.get 6
              i32.store
              local.get 2
              i32.const 4
              i32.add
              local.set 4
              br 1 (;@4;)
            end
            local.get 2
            local.get 0
            i32.load offset=20
            local.tee 2
            i32.sub
            local.tee 4
            i32.const 2
            i32.shr_s
            local.tee 8
            i32.const 1
            i32.add
            local.tee 5
            i32.const 1073741824
            i32.ge_u
            br_if 2 (;@2;)
            local.get 4
            i32.const 1073741823
            local.get 3
            local.get 2
            i32.sub
            local.tee 3
            i32.const 1
            i32.shr_s
            local.tee 7
            local.get 5
            local.get 5
            local.get 7
            i32.lt_u
            select
            local.get 3
            i32.const 2147483644
            i32.ge_u
            select
            local.tee 5
            if (result i32)  ;; label = @5
              local.get 5
              i32.const 1073741824
              i32.ge_u
              br_if 4 (;@1;)
              local.get 5
              i32.const 2
              i32.shl
              call $allocate_or_abort_207
            else
              i32.const 0
            end
            local.tee 7
            i32.add
            local.tee 3
            local.get 6
            i32.store
            local.get 3
            local.get 8
            i32.const 2
            i32.shl
            i32.sub
            local.set 6
            local.get 4
            if  ;; label = @5
              local.get 6
              local.get 2
              local.get 4
              memory.copy
            end
            local.get 0
            local.get 7
            local.get 5
            i32.const 2
            i32.shl
            i32.add
            i32.store offset=28
            local.get 0
            local.get 3
            i32.const 4
            i32.add
            local.tee 4
            i32.store offset=24
            local.get 0
            local.get 6
            i32.store offset=20
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            call $free
          end
          local.get 0
          local.get 4
          i32.store offset=24
        end
        local.get 0
        i32.const 8
        i32.add
        local.get 1
        call $fn_311
        i32.load
        return
      end
      call $fn_225
      unreachable
    end
    call $fn_237
    unreachable)
  ;; Function 2174
  ;; Public source: (anonymous namespace)::PathGeoBuilder::allocNewBuffers() | src/gpu/ganesh/ops/DefaultPathRenderer.cpp | match: close
  (func $fn_2174 (type 0) (param i32)
    (local i32 i32 i32)
    local.get 0
    local.get 0
    i32.load offset=4
    local.tee 1
    local.get 0
    i32.load offset=8
    i32.const 1026
    i32.const 16384
    local.get 0
    i32.const 12
    i32.add
    local.get 0
    i32.const 16
    i32.add
    local.get 0
    i32.const 20
    i32.add
    local.get 1
    i32.load
    i32.load offset=20
    call_indirect (type 17)
    local.tee 1
    i32.store offset=24
    local.get 1
    i32.eqz
    if  ;; label = @1
      i32.const 117004
      i32.const 0
      call $fn_231
      local.get 0
      i32.const 0
      i32.store8 offset=64
      local.get 0
      i32.const 0
      i32.store16 offset=52
      local.get 0
      i64.const 0
      i64.store offset=44 align=4
      local.get 0
      i32.const 0
      i32.store offset=28
      return
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load8_u
        local.tee 2
        br_table 0 (;@2;) 1 (;@1;) 1 (;@1;) 0 (;@2;) 1 (;@1;)
      end
      i32.const 0
      local.set 1
      local.get 0
      local.get 0
      i32.load offset=4
      local.tee 3
      i32.const 2
      i32.const 0
      i32.const 3
      local.get 2
      select
      local.get 2
      i32.const 3
      i32.eq
      select
      local.tee 2
      i32.const 10
      i32.shl
      local.get 2
      i32.const 14
      i32.shl
      local.get 0
      i32.const 32
      i32.add
      local.get 0
      i32.const 36
      i32.add
      local.get 0
      i32.const 40
      i32.add
      local.get 3
      i32.load
      i32.load offset=24
      call_indirect (type 12)
      local.tee 2
      i32.store offset=44
      local.get 2
      if  ;; label = @2
        local.get 0
        i32.load offset=24
        local.set 1
        br 1 (;@1;)
      end
      i32.const 117081
      i32.const 0
      call $fn_231
      local.get 0
      i32.const 0
      i32.store8 offset=64
      local.get 0
      i32.const 0
      i32.store offset=24
    end
    local.get 0
    local.get 1
    i32.store offset=28
    local.get 0
    i32.const 0
    i32.store16 offset=52
    local.get 0
    local.get 0
    i32.load offset=44
    i32.store offset=48)
  ;; Function 2175
  ;; Public source: GrAAConvexTessellator::lineTo(SkPoint const&, GrAAConvexTessellator::CurveState) | src/gpu/ganesh/geometry/GrAAConvexTessellator.cpp | match: exact
  (func $fn_2175 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 v128)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=12
            local.tee 5
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 1
            f32.load
            local.tee 10
            local.get 0
            i32.load offset=4
            local.get 5
            i32.const 3
            i32.shl
            i32.add
            local.tee 3
            i32.const 8
            i32.sub
            local.tee 6
            f32.load
            f32.sub
            local.tee 8
            local.get 8
            f32.mul
            local.get 1
            f32.load offset=4
            local.tee 8
            local.get 3
            i32.const 4
            i32.sub
            local.tee 7
            f32.load
            f32.sub
            local.tee 9
            local.get 9
            f32.mul
            f32.add
            f32.const 0x1p-8 (;=0.00390625;)
            f32.lt
            br_if 2 (;@2;)
            local.get 5
            i32.const 1
            i32.eq
            br_if 0 (;@4;)
            local.get 3
            i32.const 16
            i32.sub
            local.tee 5
            f32.load
            local.set 9
            local.get 4
            local.get 8
            local.get 3
            i32.const 12
            i32.sub
            local.tee 3
            f32.load
            f32.sub
            local.tee 8
            f32.store offset=8
            local.get 4
            local.get 10
            local.get 9
            f32.sub
            local.tee 10
            f32.neg
            f32.store offset=12
            local.get 4
            i32.const 8
            i32.add
            call $fn_412
            drop
            local.get 0
            f32.load offset=196
            local.get 4
            f32.load offset=8
            local.tee 11
            local.get 6
            f32.load
            local.tee 9
            f32.mul
            local.get 4
            f32.load offset=12
            local.tee 12
            local.get 7
            f32.load
            local.tee 13
            f32.mul
            f32.add
            local.get 11
            local.get 5
            f32.load
            local.tee 11
            f32.mul
            local.get 12
            local.get 3
            f32.load
            local.tee 12
            f32.mul
            f32.add
            f32.sub
            f32.abs
            f32.add
            local.tee 14
            f32.const 0x1p-4 (;=0.0625;)
            f32.ge
            br_if 0 (;@4;)
            local.get 10
            local.get 9
            local.get 11
            f32.sub
            f32.mul
            local.get 8
            local.get 13
            local.get 12
            f32.sub
            f32.mul
            f32.add
            f32.const 0x0p+0 (;=0;)
            f32.le
            br_if 0 (;@4;)
            local.get 10
            local.get 1
            f32.load
            local.get 9
            f32.sub
            f32.mul
            local.get 8
            local.get 1
            f32.load offset=4
            local.get 13
            f32.sub
            f32.mul
            f32.add
            f32.const 0x0p+0 (;=0;)
            f32.le
            br_if 0 (;@4;)
            local.get 0
            local.get 14
            f32.store offset=196
            local.get 0
            local.get 0
            i32.load offset=12
            i32.const 1
            i32.sub
            local.tee 3
            i32.store offset=12
            local.get 0
            local.get 0
            i32.load offset=28
            i32.const 1
            i32.sub
            i32.store offset=28
            local.get 0
            local.get 0
            i32.load offset=44
            i32.const 1
            i32.sub
            i32.store offset=44
            local.get 0
            local.get 0
            i32.load offset=60
            i32.const 1
            i32.sub
            i32.store offset=60
            local.get 3
            i32.eqz
            br_if 3 (;@1;)
            local.get 1
            v128.load64_zero align=4
            local.get 0
            i32.load offset=4
            local.get 3
            i32.const 3
            i32.shl
            i32.add
            i32.const 8
            i32.sub
            v128.load64_zero align=4
            f32x4.sub
            local.tee 15
            local.get 15
            f32x4.mul
            local.tee 15
            f32x4.extract_lane 0
            local.get 15
            f32x4.extract_lane 1
            f32.add
            f32.const 0x1p-8 (;=0.00390625;)
            f32.lt
            i32.eqz
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          local.get 0
          i32.const 0
          i32.store offset=196
        end
        local.get 0
        i32.load offset=184
        local.set 3
        local.get 0
        call $fn_238
        local.get 0
        i32.load offset=4
        local.get 0
        i32.load offset=12
        i32.const 3
        i32.shl
        i32.add
        i32.const 8
        i32.sub
        local.get 1
        i64.load align=4
        i64.store align=4
        local.get 0
        i32.const 16
        i32.add
        call $fn_238
        local.get 0
        i32.load offset=20
        local.get 0
        i32.load offset=28
        i32.const 2
        i32.shl
        i32.add
        i32.const 4
        i32.sub
        f32.const 0x1p-1 (;=0.5;)
        f32.const 0x1p+0 (;=1;)
        local.get 3
        i32.const 1
        i32.eq
        select
        f32.store
        local.get 0
        i32.const 32
        i32.add
        call $fn_238
        local.get 0
        i32.load offset=36
        local.get 0
        i32.load offset=44
        i32.add
        i32.const 1
        i32.sub
        i32.const 0
        i32.store8
        local.get 0
        i32.const 48
        i32.add
        call $fn_238
        local.get 0
        i32.load offset=52
        local.get 0
        i32.load offset=60
        i32.const 2
        i32.shl
        i32.add
        i32.const 4
        i32.sub
        local.get 2
        i32.store
      end
      local.get 4
      i32.const 16
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 2176
  ;; Public source: SkTDStorage::safe_bytes(int) const::'lambda'()::operator()() const | src/core/SkTDArray.cpp | match: likely
  (func $fn_2176 (type 25)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 88
    i32.store offset=4
    local.get 0
    i32.const 71233
    i32.store offset=8
    local.get 0
    i32.const 56028
    i32.store
    i32.const 125774
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 2177
  (func $fn_2177 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 2
      i32.load
      i32.load16_u offset=4
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const 12
      i32.add
      local.get 2
      local.get 0
      i32.load offset=4
      i32.load
      i32.load offset=8
      i32.load offset=116
      call $fn_2741
      local.get 0
      i32.load offset=8
      i32.load
      local.get 3
      local.get 3
      i32.load offset=12
      i32.store offset=8
      local.get 3
      i32.const 0
      i32.store offset=12
      global.get 0
      i32.const 16
      i32.sub
      local.tee 2
      global.set 0
      local.get 3
      i32.load offset=8
      local.set 5
      local.get 3
      i32.const 0
      i32.store offset=8
      local.get 2
      local.get 5
      i32.store offset=12
      i32.const 76
      i32.add
      local.get 2
      i32.const 12
      i32.add
      call $fn_3312
      block  ;; label = @2
        local.get 2
        i32.load offset=12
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
      local.get 2
      i32.const 16
      i32.add
      global.set 0
      block  ;; label = @2
        local.get 3
        i32.load offset=8
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 2
        local.get 2
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=12
      i32.load
      local.get 0
      i32.load
      local.get 1
      i32.load
      local.tee 0
      if (result i32)  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.load offset=12
        call_indirect (type 1)
      else
        i32.const 0
      end
      call $fn_1262
      local.get 3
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
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2178
  (func $fn_2178 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 0
    i32.store offset=12
    local.get 0
    local.get 2
    local.get 3
    local.get 4
    i32.const 12
    i32.add
    call $fn_1806
    local.set 0
    block  ;; label = @1
      local.get 4
      i32.load offset=12
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      local.get 2
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 0
    i32.const 1844988
    i32.store
    local.get 1
    i32.load
    local.set 2
    local.get 1
    i32.const 0
    i32.store
    local.get 0
    local.get 2
    i32.store offset=56
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 2179
  ;; Public source: skgpu::ganesh::ClipStack::getConservativeBounds() const | src/gpu/ganesh/ClipStack.cpp | match: exact
  ;; Initial table slot: 8006
  (func $fn_2179 (type 2) (param i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            i32.const 4
            local.get 1
            i32.load offset=232
            local.tee 2
            local.get 2
            i32.load offset=16
            i32.add
            local.tee 2
            i32.load8_u offset=56
            local.tee 4
            local.get 4
            select
            local.get 4
            local.get 2
            i32.load offset=32
            select
            i32.const 255
            i32.and
            br_table 0 (;@4;) 1 (;@3;) 2 (;@2;)
          end
          local.get 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=4
          br 2 (;@1;)
        end
        local.get 0
        local.get 1
        v128.load offset=508 align=4
        v128.store align=4
        br 1 (;@1;)
      end
      local.get 2
      i32.load offset=52
      i32.eqz
      if  ;; label = @2
        local.get 3
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=8
        local.get 0
        local.get 3
        local.get 1
        i32.const 508
        i32.add
        local.tee 0
        local.get 0
        local.get 2
        local.get 3
        call $fn_1455
        select
        v128.load align=4
        v128.store align=4
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      v128.load offset=16 align=4
      v128.store align=4
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2180
  ;; Public source: skgpu::ganesh::ClipStack::RawElement::RawElement(SkMatrix const&, GrShape const&, GrAA, SkClipOp) | src/gpu/ganesh/ClipStack.cpp | match: exact
  (func $fn_2180 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 v128 v128 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    i32.const 0
    i32.store8 offset=52
    local.get 0
    local.get 2
    call $fn_1218
    local.get 1
    v128.load offset=16 align=4
    local.set 6
    local.get 1
    i64.load offset=32 align=4
    local.set 8
    local.get 1
    v128.load align=4
    local.set 7
    local.get 0
    i64.const 69784829952
    i64.store offset=136 align=4
    local.get 0
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=120 align=4
    local.get 0
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=104 align=4
    local.get 0
    local.get 3
    i32.store8 offset=100
    local.get 0
    local.get 4
    i32.store offset=96
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=144 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=160 align=4
    local.get 0
    i32.const -1
    i32.store offset=176
    local.get 0
    local.get 8
    i64.store offset=88 align=4
    local.get 0
    local.get 6
    v128.store offset=72 align=4
    local.get 0
    local.get 7
    v128.store offset=56 align=4
    local.get 5
    i32.const 4
    i32.add
    local.get 1
    call $fn_303
    block  ;; label = @1
      local.get 5
      i32.load8_u offset=44
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.const 104
        i32.add
        local.tee 1
        local.get 5
        v128.load offset=4 align=4
        v128.store align=4
        local.get 1
        local.get 5
        i64.load offset=36 align=4
        i64.store offset=32 align=4
        local.get 1
        local.get 5
        v128.load offset=20 align=4
        v128.store offset=16 align=4
        br 1 (;@1;)
      end
      local.get 0
      i32.load8_u offset=52
      i32.const 4
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load8_u offset=4
        i32.const 1
        i32.shr_u
        i32.const 1
        i32.and
        i32.store8 offset=55
        local.get 0
        call $fn_217
        drop
      end
      local.get 0
      i32.const 65536
      i32.store offset=52
    end
    local.get 5
    i32.const 48
    i32.add
    global.set 0
    local.get 0)
  ;; Function 2181
  ;; Public source: GrTriangulator::setBottom(GrTriangulator::Edge*, GrTriangulator::Vertex*, GrTriangulator::EdgeList*, GrTriangulator::Vertex**, GrTriangulator::Comparator const&) const | src/gpu/ganesh/geometry/GrTriangulator.cpp | match: exact
  (func $fn_2181 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f64 f64 f64 f64 i64 i64 i64)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.eqz
          br_if 0 (;@3;)
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.load offset=4
              local.tee 8
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.load offset=8
              local.tee 9
              br_if 1 (;@4;)
            end
            local.get 3
            i32.eqz
            br_if 1 (;@3;)
            local.get 1
            i32.load offset=20
            local.set 0
            local.get 1
            i32.load offset=16
            local.tee 2
            br_if 2 (;@2;)
            local.get 0
            i32.eqz
            if  ;; label = @5
              local.get 3
              i32.load
              local.get 1
              i32.ne
              br_if 2 (;@3;)
            end
            local.get 3
            local.get 0
            i32.store
            br 3 (;@1;)
          end
          block  ;; label = @4
            local.get 1
            i32.load offset=24
            local.tee 7
            if  ;; label = @5
              local.get 7
              local.get 1
              i32.load offset=28
              local.tee 7
              i32.store offset=28
              br 1 (;@4;)
            end
            local.get 9
            local.get 1
            i32.load offset=28
            local.tee 7
            i32.store offset=16
          end
          local.get 1
          i32.load offset=24
          local.set 6
          block  ;; label = @4
            local.get 7
            if  ;; label = @5
              local.get 7
              local.get 6
              i32.store offset=24
              br 1 (;@4;)
            end
            local.get 9
            local.get 6
            i32.store offset=20
          end
          local.get 1
          i64.const 0
          i64.store offset=24 align=4
          block (result f64)  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load8_u offset=31
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 8
                i64.load align=4
                local.tee 28
                i64.const 32
                i64.shr_u
                i32.wrap_i64
                local.tee 6
                f32.reinterpret_i32
                local.set 18
                local.get 9
                i64.load align=4
                local.tee 29
                i64.const 32
                i64.shr_u
                i32.wrap_i64
                local.tee 9
                f32.reinterpret_i32
                local.set 20
                local.get 2
                i64.load align=4
                local.set 27
                local.get 1
                i32.load
                local.set 10
                local.get 0
                i32.load offset=12
                local.set 11
                local.get 28
                i32.wrap_i64
                local.tee 12
                f32.reinterpret_i32
                local.tee 19
                local.get 29
                i32.wrap_i64
                local.tee 7
                f32.reinterpret_i32
                local.tee 21
                f32.eq
                local.get 18
                local.get 20
                f32.eq
                i32.and
                br_if 0 (;@6;)
                local.get 19
                local.get 27
                i32.wrap_i64
                local.tee 16
                f32.reinterpret_i32
                local.tee 19
                f32.eq
                local.get 18
                local.get 27
                i64.const 32
                i64.shr_u
                i32.wrap_i64
                local.tee 17
                f32.reinterpret_i32
                local.tee 22
                f32.eq
                i32.and
                br_if 0 (;@6;)
                local.get 10
                i32.eqz
                br_if 0 (;@6;)
                local.get 19
                local.get 21
                f32.eq
                local.get 20
                local.get 22
                f32.eq
                i32.and
                br_if 0 (;@6;)
                block  ;; label = @7
                  local.get 10
                  i32.const 0
                  i32.ge_s
                  if  ;; label = @8
                    local.get 7
                    local.set 14
                    local.get 9
                    local.set 15
                    local.get 6
                    local.set 9
                    local.get 12
                    local.set 7
                    br 1 (;@7;)
                  end
                  i32.const 0
                  local.get 10
                  i32.sub
                  local.set 10
                  local.get 12
                  local.set 14
                  local.get 6
                  local.set 15
                end
                i32.const 0
                local.set 12
                loop  ;; label = @7
                  i32.const 0
                  local.get 11
                  i32.load offset=4
                  local.tee 8
                  i32.sub
                  i32.const 3
                  i32.and
                  local.tee 6
                  i32.const 28
                  i32.or
                  local.get 11
                  i32.load offset=8
                  local.get 8
                  i32.sub
                  i32.gt_u
                  if  ;; label = @8
                    local.get 11
                    i32.const 28
                    i32.const 4
                    call $fn_232
                    i32.const 0
                    local.get 11
                    i32.load offset=4
                    local.tee 8
                    i32.sub
                    i32.const 3
                    i32.and
                    local.set 6
                  end
                  local.get 11
                  local.get 6
                  local.get 8
                  i32.add
                  local.tee 6
                  i32.const 28
                  i32.add
                  i32.store offset=4
                  local.get 6
                  i32.const 0
                  i32.store offset=24
                  local.get 6
                  local.get 17
                  i32.store offset=20
                  local.get 6
                  local.get 16
                  i32.store offset=16
                  local.get 6
                  local.get 15
                  i32.store offset=12
                  local.get 6
                  local.get 14
                  i32.store offset=8
                  local.get 6
                  local.get 9
                  i32.store offset=4
                  local.get 6
                  local.get 7
                  i32.store
                  local.get 0
                  i32.load offset=36
                  local.get 6
                  i32.store
                  local.get 0
                  local.get 6
                  i32.const 24
                  i32.add
                  i32.store offset=36
                  local.get 12
                  i32.const 1
                  i32.add
                  local.tee 12
                  local.get 10
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 0
                local.get 0
                i32.load offset=40
                local.get 10
                i32.add
                i32.store offset=40
                local.get 1
                local.get 2
                i32.store offset=8
                local.get 1
                i32.load offset=4
                local.tee 8
                br_if 1 (;@5;)
                f64.const 0x0p+0 (;=0;)
                br 2 (;@4;)
              end
              local.get 1
              local.get 2
              i32.store offset=8
            end
            local.get 8
            f32.load
            f64.promote_f32
            local.set 23
            local.get 8
            f32.load offset=4
            f64.promote_f32
          end
          local.set 24
          local.get 2
          f32.load offset=4
          local.set 18
          local.get 1
          local.get 23
          local.get 2
          f32.load
          f64.promote_f32
          local.tee 25
          f64.sub
          f64.store offset=80
          local.get 1
          local.get 18
          f64.promote_f32
          local.tee 26
          local.get 24
          f64.sub
          f64.store offset=72
          local.get 1
          local.get 24
          local.get 25
          f64.mul
          local.get 23
          local.get 26
          f64.mul
          f64.sub
          f64.store offset=88
          local.get 1
          local.get 2
          local.get 5
          call $fn_3766
          local.get 1
          local.get 3
          local.get 4
          local.get 5
          call $fn_6287
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          local.get 3
          local.get 4
          local.get 5
          call $fn_2182
          local.set 13
        end
        local.get 13
        return
      end
      local.get 2
      local.get 0
      i32.store offset=20
    end
    local.get 1
    i32.load offset=16
    local.set 2
    block  ;; label = @1
      local.get 0
      if  ;; label = @2
        local.get 0
        local.get 2
        i32.store offset=16
        br 1 (;@1;)
      end
      local.get 3
      local.get 2
      i32.store offset=4
    end
    local.get 1
    i64.const 0
    i64.store offset=16 align=4
    i32.const 0)
  ;; Function 2182
  ;; Public source: GrTriangulator::mergeCollinearEdges(GrTriangulator::Edge*, GrTriangulator::EdgeList*, GrTriangulator::Vertex**, GrTriangulator::Comparator const&) const | src/gpu/ganesh/geometry/GrTriangulator.cpp | match: exact
  (func $fn_2182 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 f32 f32 f32 f32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.load offset=4
                local.tee 9
                if  ;; label = @7
                  local.get 1
                  i32.load offset=8
                  br_if 1 (;@6;)
                end
                local.get 2
                i32.eqz
                br_if 4 (;@2;)
                local.get 1
                i32.load offset=20
                local.set 0
                local.get 1
                i32.load offset=16
                local.tee 3
                br_if 1 (;@5;)
                local.get 0
                i32.eqz
                if  ;; label = @7
                  local.get 2
                  i32.load
                  local.get 1
                  i32.ne
                  br_if 5 (;@2;)
                end
                local.get 2
                local.get 0
                i32.store
                br 3 (;@3;)
              end
              local.get 0
              local.get 0
              i32.load offset=24
              local.tee 6
              i32.const 1
              i32.add
              i32.store offset=24
              local.get 6
              i32.const 63
              i32.gt_s
              br_if 3 (;@2;)
              local.get 1
              i32.load offset=8
              local.tee 6
              i32.eqz
              br_if 1 (;@4;)
              loop  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 1
                    i32.load offset=24
                    local.tee 5
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 5
                    i32.load offset=4
                    local.tee 7
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 5
                    i32.load offset=8
                    local.tee 8
                    i32.eqz
                    br_if 0 (;@8;)
                    block  ;; label = @9
                      local.get 7
                      f32.load
                      local.tee 11
                      local.get 9
                      f32.load
                      local.tee 12
                      f32.eq
                      local.get 9
                      f32.load offset=4
                      local.tee 13
                      local.get 7
                      f32.load offset=4
                      local.tee 14
                      f32.eq
                      i32.and
                      br_if 0 (;@9;)
                      local.get 8
                      f32.load
                      local.get 12
                      f32.eq
                      if  ;; label = @10
                        local.get 13
                        local.get 8
                        f32.load offset=4
                        f32.eq
                        br_if 1 (;@9;)
                      end
                      local.get 5
                      f64.load offset=88
                      local.get 5
                      f64.load offset=72
                      local.get 12
                      f64.promote_f32
                      f64.mul
                      local.get 5
                      f64.load offset=80
                      local.get 13
                      f64.promote_f32
                      f64.mul
                      f64.add
                      f64.add
                      f64.const 0x0p+0 (;=0;)
                      f64.gt
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 6
                      f32.load
                      local.get 11
                      f32.eq
                      if  ;; label = @10
                        local.get 14
                        local.get 6
                        f32.load offset=4
                        f32.eq
                        br_if 1 (;@9;)
                      end
                      local.get 1
                      f64.load offset=88
                      local.get 1
                      f64.load offset=72
                      local.get 11
                      f64.promote_f32
                      f64.mul
                      local.get 1
                      f64.load offset=80
                      local.get 14
                      f64.promote_f32
                      f64.mul
                      f64.add
                      f64.add
                      f64.const 0x0p+0 (;=0;)
                      f64.lt
                      br_if 1 (;@8;)
                    end
                    local.get 0
                    local.get 5
                    local.get 1
                    local.get 2
                    local.get 3
                    local.get 4
                    call $fn_6286
                    i32.eqz
                    br_if 6 (;@2;)
                    br 1 (;@7;)
                  end
                  block  ;; label = @8
                    local.get 1
                    i32.load offset=28
                    local.tee 5
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 5
                    i32.load offset=4
                    local.tee 7
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 5
                    i32.load offset=8
                    local.tee 8
                    i32.eqz
                    br_if 0 (;@8;)
                    block  ;; label = @9
                      local.get 9
                      f32.load
                      local.tee 11
                      local.get 7
                      f32.load
                      local.tee 12
                      f32.eq
                      local.get 7
                      f32.load offset=4
                      local.tee 13
                      local.get 9
                      f32.load offset=4
                      local.tee 14
                      f32.eq
                      i32.and
                      br_if 0 (;@9;)
                      local.get 6
                      f32.load
                      local.get 12
                      f32.eq
                      if  ;; label = @10
                        local.get 13
                        local.get 6
                        f32.load offset=4
                        f32.eq
                        br_if 1 (;@9;)
                      end
                      local.get 1
                      f64.load offset=88
                      local.get 1
                      f64.load offset=72
                      local.get 12
                      f64.promote_f32
                      f64.mul
                      local.get 1
                      f64.load offset=80
                      local.get 13
                      f64.promote_f32
                      f64.mul
                      f64.add
                      f64.add
                      f64.const 0x0p+0 (;=0;)
                      f64.gt
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 8
                      f32.load
                      local.get 11
                      f32.eq
                      if  ;; label = @10
                        local.get 14
                        local.get 8
                        f32.load offset=4
                        f32.eq
                        br_if 1 (;@9;)
                      end
                      local.get 5
                      f64.load offset=88
                      local.get 5
                      f64.load offset=72
                      local.get 11
                      f64.promote_f32
                      f64.mul
                      local.get 5
                      f64.load offset=80
                      local.get 14
                      f64.promote_f32
                      f64.mul
                      f64.add
                      f64.add
                      f64.const 0x0p+0 (;=0;)
                      f64.lt
                      br_if 1 (;@8;)
                    end
                    local.get 0
                    local.get 5
                    local.get 1
                    local.get 2
                    local.get 3
                    local.get 4
                    call $fn_6286
                    i32.eqz
                    br_if 6 (;@2;)
                    br 1 (;@7;)
                  end
                  block  ;; label = @8
                    local.get 1
                    i32.load offset=32
                    local.tee 5
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 5
                    i32.load offset=4
                    local.tee 7
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 5
                    i32.load offset=8
                    local.tee 8
                    i32.eqz
                    br_if 0 (;@8;)
                    block  ;; label = @9
                      local.get 8
                      f32.load
                      local.tee 11
                      local.get 6
                      f32.load
                      local.tee 12
                      f32.eq
                      local.get 6
                      f32.load offset=4
                      local.tee 13
                      local.get 8
                      f32.load offset=4
                      local.tee 14
                      f32.eq
                      i32.and
                      br_if 0 (;@9;)
                      local.get 7
                      f32.load
                      local.get 12
                      f32.eq
                      if  ;; label = @10
                        local.get 13
                        local.get 7
                        f32.load offset=4
                        f32.eq
                        br_if 1 (;@9;)
                      end
                      local.get 5
                      f64.load offset=88
                      local.get 5
                      f64.load offset=72
                      local.get 12
                      f64.promote_f32
                      f64.mul
                      local.get 5
                      f64.load offset=80
                      local.get 13
                      f64.promote_f32
                      f64.mul
                      f64.add
                      f64.add
                      f64.const 0x0p+0 (;=0;)
                      f64.gt
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 9
                      f32.load
                      local.get 11
                      f32.eq
                      if  ;; label = @10
                        local.get 14
                        local.get 9
                        f32.load offset=4
                        f32.eq
                        br_if 1 (;@9;)
                      end
                      local.get 1
                      f64.load offset=88
                      local.get 1
                      f64.load offset=72
                      local.get 11
                      f64.promote_f32
                      f64.mul
                      local.get 1
                      f64.load offset=80
                      local.get 14
                      f64.promote_f32
                      f64.mul
                      f64.add
                      f64.add
                      f64.const 0x0p+0 (;=0;)
                      f64.lt
                      br_if 1 (;@8;)
                    end
                    local.get 0
                    local.get 5
                    local.get 1
                    local.get 2
                    local.get 3
                    local.get 4
                    call $fn_6285
                    i32.eqz
                    br_if 6 (;@2;)
                    br 1 (;@7;)
                  end
                  i32.const 1
                  local.set 7
                  local.get 1
                  i32.load offset=36
                  local.tee 5
                  i32.eqz
                  br_if 6 (;@1;)
                  local.get 5
                  i32.load offset=4
                  local.tee 8
                  i32.eqz
                  br_if 6 (;@1;)
                  local.get 5
                  i32.load offset=8
                  local.tee 10
                  i32.eqz
                  br_if 6 (;@1;)
                  block  ;; label = @8
                    local.get 6
                    f32.load
                    local.tee 11
                    local.get 10
                    f32.load
                    local.tee 12
                    f32.eq
                    local.get 10
                    f32.load offset=4
                    local.tee 13
                    local.get 6
                    f32.load offset=4
                    local.tee 14
                    f32.eq
                    i32.and
                    br_if 0 (;@8;)
                    local.get 9
                    f32.load
                    local.get 12
                    f32.eq
                    if  ;; label = @9
                      local.get 13
                      local.get 9
                      f32.load offset=4
                      f32.eq
                      br_if 1 (;@8;)
                    end
                    local.get 1
                    f64.load offset=88
                    local.get 1
                    f64.load offset=72
                    local.get 12
                    f64.promote_f32
                    f64.mul
                    local.get 1
                    f64.load offset=80
                    local.get 13
                    f64.promote_f32
                    f64.mul
                    f64.add
                    f64.add
                    f64.const 0x0p+0 (;=0;)
                    f64.gt
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 8
                    f32.load
                    local.get 11
                    f32.eq
                    if  ;; label = @9
                      local.get 14
                      local.get 8
                      f32.load offset=4
                      f32.eq
                      br_if 1 (;@8;)
                    end
                    local.get 5
                    f64.load offset=88
                    local.get 5
                    f64.load offset=72
                    local.get 11
                    f64.promote_f32
                    f64.mul
                    local.get 5
                    f64.load offset=80
                    local.get 14
                    f64.promote_f32
                    f64.mul
                    f64.add
                    f64.add
                    f64.const 0x0p+0 (;=0;)
                    f64.lt
                    br_if 7 (;@1;)
                  end
                  local.get 0
                  local.get 5
                  local.get 1
                  local.get 2
                  local.get 3
                  local.get 4
                  call $fn_6285
                  i32.eqz
                  br_if 5 (;@2;)
                end
                local.get 1
                i32.load offset=4
                local.tee 9
                i32.eqz
                br_if 2 (;@4;)
                local.get 1
                i32.load offset=8
                local.tee 6
                br_if 0 (;@6;)
              end
              br 1 (;@4;)
            end
            local.get 3
            local.get 0
            i32.store offset=20
            br 1 (;@3;)
          end
          local.get 2
          i32.eqz
          br_if 1 (;@2;)
          local.get 1
          i32.load offset=20
          local.set 0
          block  ;; label = @4
            local.get 1
            i32.load offset=16
            local.tee 3
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.eqz
              if  ;; label = @6
                local.get 2
                i32.load
                local.get 1
                i32.ne
                br_if 4 (;@2;)
              end
              local.get 2
              local.get 0
              i32.store
              br 1 (;@4;)
            end
            local.get 3
            local.get 0
            i32.store offset=20
          end
          local.get 1
          i32.load offset=16
          local.set 3
          block  ;; label = @4
            local.get 0
            if  ;; label = @5
              local.get 0
              local.get 3
              i32.store offset=16
              br 1 (;@4;)
            end
            local.get 2
            local.get 3
            i32.store offset=4
          end
          local.get 1
          i64.const 0
          i64.store offset=16 align=4
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=16
        local.set 3
        block  ;; label = @3
          local.get 0
          if  ;; label = @4
            local.get 0
            local.get 3
            i32.store offset=16
            br 1 (;@3;)
          end
          local.get 2
          local.get 3
          i32.store offset=4
        end
        local.get 1
        i64.const 0
        i64.store offset=16 align=4
      end
      i32.const 0
      local.set 7
    end
    local.get 7)
  ;; Function 2183
  ;; Public source: skgpu::ganesh::SurfaceDrawContext::drawShape(GrClip const*, GrPaint&&, GrAA, SkMatrix const&, GrStyledShape&&) | src/gpu/ganesh/SurfaceDrawContext.cpp | match: exact
  (func $fn_2183 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 6
      local.get 6
      i32.load
      i32.load offset=32
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      i32.load offset=16
      local.tee 6
      i32.load8_u offset=64
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 6
        i32.const 48
        i32.add
        local.get 7
        i32.const 12
        i32.add
        i32.const 60271
        call $fn_236
        local.tee 6
        call $fn_352
        local.get 6
        call $fn_209
        drop
      end
      local.get 5
      i32.load8_u offset=52
      i32.eqz
      if  ;; label = @2
        local.get 5
        i32.load8_u offset=55
        i32.const 1
        i32.and
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        local.get 1
        local.get 2
        local.get 4
        call $fn_2774
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      local.get 5
      i32.const 1
      call $fn_2184
    end
    local.get 7
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2184
  ;; Public source: skgpu::ganesh::SurfaceDrawContext::drawShapeUsingPathRenderer(GrClip const*, GrPaint&&, GrAA, SkMatrix const&, GrStyledShape&&, bool) | src/gpu/ganesh/SurfaceDrawContext.cpp | match: likely
  (func $fn_2184 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 v128 i64)
    global.get 0
    i32.const 240
    i32.sub
    local.tee 8
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 7
      local.get 7
      i32.load
      i32.load offset=32
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      i32.load offset=16
      local.tee 7
      i32.load8_u offset=64
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 7
        i32.const 48
        i32.add
        local.get 8
        i32.const 55194
        call $fn_236
        local.tee 7
        call $fn_352
        local.get 7
        call $fn_209
        drop
      end
      local.get 4
      f32.load
      local.tee 15
      local.get 15
      f32.sub
      local.get 4
      f32.load offset=4
      f32.mul
      local.get 4
      f32.load offset=8
      f32.mul
      local.get 4
      f32.load offset=12
      f32.mul
      local.get 4
      f32.load offset=16
      f32.mul
      local.get 4
      f32.load offset=20
      f32.mul
      local.get 4
      f32.load offset=24
      f32.mul
      local.get 4
      f32.load offset=28
      f32.mul
      local.get 4
      f32.load offset=32
      f32.mul
      local.tee 15
      local.get 15
      f32.ne
      br_if 0 (;@1;)
      local.get 8
      local.get 5
      call $fn_718
      local.get 8
      f32.load
      local.tee 15
      local.get 15
      f32.sub
      local.get 8
      f32.load offset=4
      f32.mul
      local.get 8
      f32.load offset=8
      f32.mul
      local.get 8
      f32.load offset=12
      f32.mul
      local.tee 15
      local.get 15
      f32.ne
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        if  ;; label = @3
          local.get 8
          i32.const 224
          i32.add
          local.get 1
          local.get 1
          i32.load
          i32.load offset=8
          call_indirect (type 2)
          br 1 (;@2;)
        end
        local.get 8
        local.get 0
        i32.load offset=8
        i64.load offset=120
        local.tee 21
        i64.store32 offset=232
        local.get 8
        i64.const 0
        i64.store offset=224 align=4
        local.get 8
        local.get 21
        i64.const 32
        i64.shr_u
        i64.store32 offset=236
      end
      i32.const 2
      local.set 12
      local.get 0
      i32.load8_u offset=68
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=8
        local.tee 7
        if (result i32)  ;; label = @3
          local.get 7
          local.get 7
          i32.load
          i32.load offset=20
          call_indirect (type 1)
        else
          i32.const 0
        end
        local.set 7
        i32.const 2
        i32.const 2
        local.get 3
        local.get 0
        i32.load8_u offset=68
        i32.const 1
        i32.and
        select
        local.get 7
        i32.load8_s offset=4
        i32.const 1
        i32.gt_s
        select
        local.set 12
      end
      local.get 8
      local.get 0
      i32.load offset=4
      i32.load offset=8
      i32.load offset=120
      i32.store offset=188
      local.get 0
      i32.load offset=8
      local.tee 7
      if (result i32)  ;; label = @2
        local.get 7
        local.get 7
        i32.load
        i32.load offset=20
        call_indirect (type 1)
      else
        i32.const 0
      end
      local.set 7
      local.get 8
      local.get 0
      i32.const 52
      i32.add
      i32.store offset=212
      local.get 8
      local.get 2
      i32.store offset=208
      local.get 8
      local.get 4
      i32.store offset=200
      local.get 8
      local.get 7
      i32.store offset=192
      local.get 8
      i32.const 0
      i32.store8 offset=220
      local.get 8
      local.get 12
      i32.store offset=216
      local.get 8
      local.get 5
      i32.store offset=204
      local.get 8
      local.get 8
      i32.const 224
      i32.add
      i32.store offset=196
      block  ;; label = @2
        block  ;; label = @3
          local.get 5
          i32.const 56
          i32.add
          local.tee 13
          call $fn_263
          i32.const 1
          i32.eq
          br_if 0 (;@3;)
          local.get 5
          i32.load8_u offset=52
          i32.eqz
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 0
            i32.load offset=4
            i32.load offset=36
            local.tee 10
            i32.load offset=44
            local.tee 7
            br_if 0 (;@4;)
            i32.const 52
            call $allocate_or_abort_207
            local.get 10
            i32.load
            local.get 10
            i32.const 36
            i32.add
            call $fn_3733
            local.set 7
            local.get 10
            i32.load offset=44
            local.set 9
            local.get 10
            local.get 7
            i32.store offset=44
            local.get 9
            i32.eqz
            br_if 0 (;@4;)
            local.get 9
            i32.load offset=36
            local.tee 11
            if  ;; label = @5
              local.get 9
              i32.load offset=32
              local.tee 7
              local.get 11
              i32.const 2
              i32.shl
              i32.add
              local.set 14
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 7
                  i32.load
                  local.tee 11
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 11
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 11
                  local.get 11
                  i32.load
                  i32.load offset=8
                  call_indirect (type 0)
                end
                local.get 7
                i32.const 4
                i32.add
                local.tee 7
                local.get 14
                i32.lt_u
                br_if 0 (;@6;)
              end
            end
            local.get 9
            i32.load8_u offset=40
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 9
              i32.load offset=32
              call $free_if_nonzero_208
            end
            local.get 9
            call $free
            local.get 10
            i32.load offset=44
            local.set 7
          end
          local.get 7
          i32.load offset=48
          local.tee 7
          i32.eqz
          br_if 0 (;@3;)
          local.get 7
          local.get 8
          i32.const 188
          i32.add
          local.get 7
          i32.load
          i32.load offset=24
          call_indirect (type 3)
          i32.const 2
          i32.eq
          br_if 1 (;@2;)
        end
        local.get 5
        call $fn_1743
        local.get 5
        i32.load8_u offset=52
        i32.eqz
        if  ;; label = @3
          local.get 5
          i32.load8_u offset=55
          i32.const 1
          i32.and
          i32.eqz
          br_if 2 (;@1;)
        end
        block  ;; label = @3
          local.get 6
          i32.eqz
          if  ;; label = @4
            local.get 5
            i32.load8_u offset=121
            i32.const 1
            i32.and
            i32.eqz
            br_if 1 (;@3;)
          end
          i32.const 0
          local.set 7
          global.get 0
          i32.const 144
          i32.sub
          local.tee 9
          global.set 0
          block  ;; label = @4
            local.get 5
            i32.load offset=72
            br_if 0 (;@4;)
            local.get 5
            i32.const 56
            i32.add
            local.set 6
            local.get 0
            i32.load offset=8
            local.tee 7
            if (result i32)  ;; label = @5
              local.get 7
              local.get 7
              i32.load
              i32.load offset=20
              call_indirect (type 1)
            else
              i32.const 0
            end
            i32.load8_s offset=4
            local.set 7
            local.get 0
            i32.load8_u offset=68
            local.get 9
            i32.const 0
            i32.store offset=120
            local.get 9
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=104 align=8
            local.get 9
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=88 align=8
            local.get 9
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=72 align=8
            local.get 7
            i32.const 1
            i32.gt_s
            i32.or
            local.set 10
            block  ;; label = @5
              block  ;; label = @6
                local.get 5
                local.get 9
                i32.const 128
                i32.add
                local.get 9
                i32.const 71
                i32.add
                call $fn_3347
                i32.eqz
                br_if 0 (;@6;)
                local.get 9
                i32.load8_u offset=71
                i32.const 1
                i32.and
                br_if 0 (;@6;)
                local.get 6
                call $fn_263
                i32.const 2
                i32.ne
                br_if 0 (;@6;)
                local.get 5
                i32.load16_u offset=68
                i32.const 1
                i32.eq
                br_if 0 (;@6;)
                block  ;; label = @7
                  local.get 3
                  i32.const 0
                  local.get 10
                  i32.const 1
                  i32.xor
                  i32.const 1
                  i32.and
                  select
                  i32.eqz
                  if  ;; label = @8
                    local.get 5
                    f32.load offset=60
                    local.get 4
                    local.get 9
                    i32.const 32
                    i32.add
                    call $fn_2634
                    br_if 1 (;@7;)
                  end
                  local.get 0
                  local.get 1
                  local.get 2
                  local.get 3
                  local.get 4
                  local.get 9
                  i32.const 128
                  i32.add
                  local.get 6
                  call $fn_6307
                  br 2 (;@5;)
                end
                i32.const 0
                local.set 7
                br 2 (;@4;)
              end
              block  ;; label = @6
                local.get 5
                local.get 9
                i32.const 72
                i32.add
                local.get 9
                i32.const 71
                i32.add
                call $fn_5246
                i32.eqz
                br_if 0 (;@6;)
                local.get 9
                i32.load8_u offset=71
                i32.const 1
                i32.and
                br_if 0 (;@6;)
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 9
                      i32.load offset=120
                      i32.const 1
                      i32.sub
                      br_table 0 (;@9;) 1 (;@8;) 2 (;@7;)
                    end
                    local.get 0
                    local.get 1
                    local.get 2
                    local.get 3
                    local.get 4
                    local.get 9
                    i32.const 72
                    i32.add
                    local.get 6
                    call $fn_1598
                    br 3 (;@5;)
                  end
                  local.get 0
                  local.get 1
                  local.get 2
                  local.get 3
                  local.get 4
                  local.get 9
                  i32.const 72
                  i32.add
                  local.get 6
                  call $fn_6308
                  br 2 (;@5;)
                end
                local.get 0
                local.get 1
                local.get 2
                local.get 3
                local.get 4
                local.get 9
                i32.const 72
                i32.add
                local.get 6
                call $fn_2185
                br 1 (;@5;)
              end
              i32.const 0
              local.set 7
              local.get 3
              i32.eqz
              br_if 1 (;@4;)
              local.get 10
              i32.const 1
              i32.xor
              i32.const 1
              i32.and
              i32.eqz
              br_if 1 (;@4;)
              local.get 6
              call $fn_263
              i32.const 1
              i32.ne
              br_if 1 (;@4;)
              local.get 5
              i32.load offset=72
              br_if 1 (;@4;)
              local.get 4
              i32.load offset=36
              local.tee 3
              i32.const 128
              i32.and
              if  ;; label = @6
                local.get 4
                local.get 4
                call $fn_252
                local.tee 3
                i32.store offset=36
              end
              local.get 3
              i32.const 16
              i32.and
              i32.eqz
              br_if 1 (;@4;)
              local.get 0
              i32.load offset=4
              i32.load offset=8
              i32.load offset=120
              i32.load offset=12
              i32.load8_u offset=79
              br_if 1 (;@4;)
              local.get 9
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=48
              local.get 9
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=32
              local.get 9
              i32.const 32
              i32.add
              local.set 3
              i32.const 0
              local.set 10
              global.get 0
              i32.const -64
              i32.add
              local.tee 6
              global.set 0
              block  ;; label = @6
                local.get 5
                i32.load8_u offset=52
                i32.const 4
                i32.ne
                br_if 0 (;@6;)
                local.get 5
                i32.load8_u offset=4
                i32.const 2
                i32.and
                br_if 0 (;@6;)
                local.get 6
                i32.const 8
                i32.add
                local.tee 11
                local.get 5
                i32.const 0
                call $fn_1556
                local.get 6
                i32.load8_u offset=60
                i32.eqz
                br_if 0 (;@6;)
                local.get 11
                local.get 3
                local.get 6
                i32.const 6
                i32.add
                call $fn_5868
                i32.eqz
                br_if 0 (;@6;)
                local.get 5
                i32.load8_u offset=4
                i32.eqz
                if  ;; label = @7
                  local.get 6
                  i32.load8_u offset=6
                  local.get 6
                  i32.load8_u offset=7
                  i32.eq
                  br_if 1 (;@6;)
                end
                local.get 3
                v128.load align=4
                local.get 3
                v128.load offset=16 align=4
                f32x4.sub
                f32x4.abs
                local.tee 20
                f32x4.extract_lane 0
                local.tee 15
                local.get 20
                f32x4.extract_lane 3
                f32.sub
                f32.abs
                f32.const 0x1p-12 (;=0.000244141;)
                f32.le
                local.get 15
                local.get 20
                f32x4.extract_lane 2
                f32.sub
                f32.abs
                f32.const 0x1p-12 (;=0.000244141;)
                f32.le
                local.get 15
                local.get 20
                f32x4.extract_lane 1
                f32.sub
                f32.abs
                f32.const 0x1p-12 (;=0.000244141;)
                f32.le
                i32.and
                i32.and
                local.get 20
                v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
                f32x4.ge
                local.get 20
                v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
                f32x4.lt
                v128.not
                i8x16.shuffle 0 1 2 3 20 21 22 23 24 25 26 27 28 29 30 31
                i32x4.all_true
                i32.or
                local.set 10
              end
              local.get 6
              i32.const -64
              i32.sub
              global.set 0
              local.get 10
              i32.const 1
              i32.and
              i32.eqz
              br_if 1 (;@4;)
              local.get 0
              i32.load offset=4
              global.get 0
              i32.const 176
              i32.sub
              local.tee 6
              global.set 0
              local.get 6
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=160 align=8
              local.get 4
              local.get 6
              i32.const 160
              i32.add
              local.tee 11
              local.get 3
              call $fn_259
              drop
              local.get 6
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=144 align=8
              local.get 4
              local.get 6
              i32.const 144
              i32.add
              local.tee 14
              local.get 3
              i32.const 16
              i32.add
              call $fn_259
              drop
              local.get 6
              f32.load offset=152
              local.set 17
              local.get 6
              f32.load offset=168
              local.set 18
              local.get 6
              f32.load offset=156
              local.set 16
              local.get 6
              f32.load offset=172
              local.set 19
              i32.load offset=8
              i32.load offset=120
              i32.load offset=40
              local.set 10
              local.get 6
              i64.const -4647714812233515008
              i64.store offset=128 align=4
              local.get 6
              local.get 10
              f32.convert_i32_s
              f32.const 0x1p+0 (;=1;)
              f32.add
              local.tee 15
              f32.store offset=140
              local.get 6
              local.get 15
              f32.store offset=136
              local.get 6
              local.get 19
              local.get 16
              f32.sub
              local.tee 16
              local.get 15
              f32.add
              f32.store offset=28
              local.get 6
              local.get 18
              local.get 17
              f32.sub
              local.tee 17
              local.get 15
              f32.add
              f32.store offset=24
              local.get 6
              f32.const -0x1p+0 (;=-1;)
              local.get 16
              f32.sub
              f32.store offset=20
              local.get 6
              f32.const -0x1p+0 (;=-1;)
              local.get 17
              f32.sub
              f32.store offset=16
              i32.const 0
              local.set 10
              block  ;; label = @6
                local.get 11
                local.get 6
                i32.const 16
                i32.add
                call $fn_329
                i32.eqz
                br_if 0 (;@6;)
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 6
                    f32.load offset=144
                    local.get 6
                    f32.load offset=152
                    f32.lt
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 6
                    f32.load offset=148
                    local.get 6
                    f32.load offset=156
                    f32.lt
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 14
                    local.get 6
                    i32.const 128
                    i32.add
                    call $fn_329
                    br_if 1 (;@7;)
                  end
                  local.get 6
                  f32.load offset=160
                  local.get 6
                  f32.load offset=168
                  f32.lt
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 6
                  f32.load offset=164
                  local.get 6
                  f32.load offset=172
                  f32.lt
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 6
                  i32.const 16
                  i32.add
                  local.tee 10
                  local.get 3
                  local.get 4
                  call $fn_446
                  local.get 6
                  local.get 3
                  f32.load
                  local.tee 15
                  f32.store offset=72
                  local.get 6
                  local.get 15
                  f32.store offset=68
                  local.get 6
                  local.get 3
                  f32.load offset=8
                  local.tee 15
                  f32.store offset=80
                  local.get 6
                  local.get 15
                  f32.store offset=76
                  local.get 6
                  local.get 3
                  f32.load offset=4
                  local.tee 16
                  f32.store offset=84
                  local.get 3
                  f32.load offset=12
                  local.set 15
                  local.get 6
                  i64.const 64424509440
                  i64.store offset=116 align=4
                  local.get 6
                  v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
                  v128.store offset=100 align=4
                  local.get 6
                  local.get 15
                  f32.store offset=96
                  local.get 6
                  local.get 16
                  f32.store offset=92
                  local.get 6
                  local.get 15
                  f32.store offset=88
                  local.get 2
                  i32.const 1
                  local.get 10
                  i32.const 0
                  call $fn_2187
                  local.set 10
                  br 1 (;@6;)
                end
                local.get 6
                local.get 16
                f32.const 0x1p-1 (;=0.5;)
                f32.mul
                local.tee 15
                f32.store offset=12
                local.get 6
                local.get 17
                f32.const 0x1p-1 (;=0.5;)
                f32.mul
                local.tee 16
                f32.store offset=8
                local.get 4
                i32.load offset=36
                local.tee 3
                i32.const 128
                i32.and
                if  ;; label = @7
                  local.get 4
                  local.get 4
                  call $fn_252
                  local.tee 3
                  i32.store offset=36
                end
                local.get 3
                i32.const 16
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                local.get 16
                local.get 15
                f32.sub
                f32.abs
                f32.const 0x1p-12 (;=0.000244141;)
                f32.le
                i32.eqz
                if  ;; label = @7
                  local.get 15
                  local.get 16
                  local.get 15
                  local.get 16
                  f32.lt
                  select
                  f32.const 0x1p-1 (;=0.5;)
                  f32.ge
                  i32.eqz
                  br_if 1 (;@6;)
                end
                local.get 6
                local.get 2
                v128.load offset=16 align=4
                v128.store offset=16 align=8
                local.get 2
                i32.load8_u offset=12
                i32.const 1
                i32.eq
                if  ;; label = @7
                  i32.const 184
                  call $allocate_or_abort_207
                  i32.const 0
                  local.get 6
                  i32.const 16
                  i32.add
                  local.get 4
                  local.get 6
                  i32.const 160
                  i32.add
                  local.get 6
                  i32.const 144
                  i32.add
                  local.get 6
                  i32.const 8
                  i32.add
                  call $fn_6341
                  local.set 10
                  br 1 (;@6;)
                end
                i32.const 200
                call $allocate_or_abort_207
                local.tee 3
                local.get 3
                i32.const 184
                i32.add
                local.get 2
                call $fn_488
                local.get 6
                i32.const 16
                i32.add
                local.get 4
                local.get 6
                i32.const 160
                i32.add
                local.get 6
                i32.const 144
                i32.add
                local.get 6
                i32.const 8
                i32.add
                call $fn_6341
                local.set 10
              end
              local.get 6
              i32.const 176
              i32.add
              global.set 0
              local.get 10
              i32.eqz
              br_if 1 (;@4;)
              local.get 9
              i32.const 0
              i32.store offset=24
              local.get 0
              local.get 1
              local.get 10
              local.get 9
              i32.const 8
              i32.add
              call $fn_454
            end
            i32.const 1
            local.set 7
          end
          local.get 9
          i32.const 144
          i32.add
          global.set 0
          local.get 7
          br_if 2 (;@1;)
        end
        local.get 0
        i32.load offset=4
        i32.load offset=36
        local.get 8
        i32.const 188
        i32.add
        i32.const 0
        i32.const 0
        call $fn_2750
        local.set 7
      end
      local.get 4
      call $fn_829
      local.tee 15
      f32.const 0x0p+0 (;=0;)
      f32.eq
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 7
        br_if 0 (;@2;)
        local.get 15
        f32.abs
        local.set 15
        local.get 5
        i32.load offset=72
        if  ;; label = @3
          local.get 5
          local.get 8
          local.get 5
          i32.const 0
          local.get 15
          call $fn_2509
          local.tee 3
          call $fn_1744
          local.get 3
          i32.load offset=176
          if  ;; label = @4
            local.get 3
            i32.load offset=136
            local.tee 6
            local.get 3
            i32.const 140
            i32.add
            i32.ne
            if  ;; label = @5
              local.get 6
              call $free_if_nonzero_208
            end
            local.get 3
            i32.const 0
            i32.store offset=176
            local.get 3
            i32.const 0
            i32.store offset=136
          end
          local.get 3
          i32.load8_u offset=132
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 3
            i32.const 124
            i32.add
            call $fn_217
            drop
          end
          local.get 3
          i32.load offset=108
          if  ;; label = @4
            local.get 3
            i32.load offset=84
            local.tee 6
            local.get 3
            i32.const 88
            i32.add
            i32.ne
            if  ;; label = @5
              local.get 6
              call $free_if_nonzero_208
            end
            local.get 3
            i32.const 0
            i32.store offset=108
            local.get 3
            i32.const 0
            i32.store offset=84
          end
          block  ;; label = @4
            local.get 3
            i32.load offset=72
            local.tee 6
            i32.eqz
            br_if 0 (;@4;)
            local.get 6
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 6
            local.get 6
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 3
          i32.load8_u offset=52
          i32.const 4
          i32.eq
          if  ;; label = @4
            local.get 3
            local.get 3
            i32.load8_u offset=4
            i32.const 1
            i32.shr_u
            i32.const 1
            i32.and
            i32.store8 offset=55
            local.get 3
            call $fn_217
            drop
          end
          local.get 5
          i32.load8_u offset=52
          i32.eqz
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=4
          i32.load offset=36
          local.get 8
          i32.const 188
          i32.add
          i32.const 0
          i32.const 0
          call $fn_2750
          local.tee 7
          br_if 1 (;@2;)
        end
        block (result i32)  ;; label = @3
          i32.const 1
          local.get 13
          i32.load offset=16
          br_if 0 (;@3;)
          drop
          i32.const 0
          local.get 13
          call $fn_263
          i32.const 1
          i32.eq
          br_if 0 (;@3;)
          drop
          local.get 13
          call $fn_263
        end
        if  ;; label = @3
          local.get 5
          local.get 8
          local.get 5
          i32.const 1
          local.get 15
          call $fn_2509
          local.tee 3
          call $fn_1744
          local.get 3
          i32.load offset=176
          if  ;; label = @4
            local.get 3
            i32.load offset=136
            local.tee 6
            local.get 3
            i32.const 140
            i32.add
            i32.ne
            if  ;; label = @5
              local.get 6
              call $free_if_nonzero_208
            end
            local.get 3
            i32.const 0
            i32.store offset=176
            local.get 3
            i32.const 0
            i32.store offset=136
          end
          local.get 3
          i32.load8_u offset=132
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 3
            i32.const 124
            i32.add
            call $fn_217
            drop
          end
          local.get 3
          i32.load offset=108
          if  ;; label = @4
            local.get 3
            i32.load offset=84
            local.tee 6
            local.get 3
            i32.const 88
            i32.add
            i32.ne
            if  ;; label = @5
              local.get 6
              call $free_if_nonzero_208
            end
            local.get 3
            i32.const 0
            i32.store offset=108
            local.get 3
            i32.const 0
            i32.store offset=84
          end
          block  ;; label = @4
            local.get 3
            i32.load offset=72
            local.tee 6
            i32.eqz
            br_if 0 (;@4;)
            local.get 6
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 6
            local.get 6
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 3
          i32.load8_u offset=52
          i32.const 4
          i32.eq
          if  ;; label = @4
            local.get 3
            local.get 3
            i32.load8_u offset=4
            i32.const 1
            i32.shr_u
            i32.const 1
            i32.and
            i32.store8 offset=55
            local.get 3
            call $fn_217
            drop
          end
          local.get 3
          i32.const 65536
          i32.store offset=52
          local.get 5
          i32.load8_u offset=52
          i32.eqz
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=4
          i32.load offset=36
          local.get 8
          i32.const 188
          i32.add
          i32.const 0
          i32.const 0
          call $fn_2750
          local.tee 7
          br_if 1 (;@2;)
        end
        local.get 12
        i32.const 2
        i32.ge_u
        if  ;; label = @3
          local.get 8
          i32.const 1
          i32.store offset=216
          i32.const 1
          local.set 12
        end
        local.get 0
        i32.load offset=4
        i32.load offset=36
        local.tee 3
        i32.load offset=48
        local.tee 6
        i32.eqz
        if  ;; label = @3
          i32.const 16
          call $allocate_or_abort_207
          local.set 6
          local.get 3
          i32.load
          i32.load offset=32
          local.set 5
          local.get 6
          local.get 3
          i32.load8_u offset=36
          i32.store8 offset=12
          local.get 6
          local.get 5
          i32.store offset=8
          local.get 6
          i32.const 1848016
          i32.store
          local.get 6
          i32.const 1
          i32.store offset=4
          local.get 3
          local.get 6
          i32.store offset=48
        end
        local.get 6
        local.set 7
      end
      local.get 0
      i32.load offset=4
      i32.load offset=36
      i32.load
      local.set 3
      local.get 8
      local.get 4
      i32.store offset=24
      local.get 8
      local.get 1
      i32.store offset=16
      local.get 8
      local.get 0
      i32.store offset=12
      local.get 8
      i32.const 1838316
      i32.load
      i32.store offset=8
      local.get 8
      local.get 2
      i32.store offset=4
      local.get 8
      local.get 3
      i32.store
      local.get 8
      local.get 12
      i32.store offset=32
      local.get 8
      local.get 8
      i32.load offset=204
      i32.store offset=28
      local.get 8
      local.get 8
      i32.const 224
      i32.add
      i32.store offset=20
      local.get 8
      local.get 0
      i32.const 20
      i32.add
      call $fn_3869
      i32.store8 offset=36
      local.get 7
      local.get 8
      local.get 7
      i32.load
      i32.load offset=20
      call_indirect (type 3)
      drop
    end
    local.get 8
    i32.const 240
    i32.add
    global.set 0)
  ;; Function 2185
  ;; Public source: skgpu::ganesh::SurfaceDrawContext::drawRRect(GrClip const*, GrPaint&&, GrAA, SkMatrix const&, SkRRect const&, GrStyle const&) | src/gpu/ganesh/SurfaceDrawContext.cpp | match: close
  (func $fn_2185 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 v128 v128 v128 i64)
    global.get 0
    i32.const 192
    i32.sub
    local.tee 11
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 7
      local.get 7
      i32.load
      i32.load offset=32
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      i32.load offset=16
      local.tee 7
      i32.load8_u offset=64
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 7
        i32.const 48
        i32.add
        local.get 11
        i32.const 8
        i32.add
        i32.const 31760
        call $fn_236
        local.tee 7
        call $fn_352
        local.get 7
        call $fn_209
        drop
      end
      local.get 6
      call $fn_263
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 5
        i32.load offset=48
        i32.eqz
        br_if 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            local.get 0
            i32.load offset=8
            local.tee 7
            if (result i32)  ;; label = @5
              local.get 7
              local.get 7
              i32.load
              i32.load offset=20
              call_indirect (type 1)
            else
              i32.const 0
            end
            i32.load8_s offset=4
            i32.const 1
            i32.gt_s
            local.get 0
            i32.load8_u offset=68
            i32.or
            local.tee 10
            i32.const 1
            i32.xor
            i32.and
            local.tee 12
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=4
            i32.load offset=8
            i32.load offset=120
            i32.load offset=12
            i32.load8_u offset=79
            br_if 0 (;@4;)
            local.get 5
            i32.load offset=48
            i32.const 3
            i32.ne
            br_if 0 (;@4;)
            local.get 5
            f32.load offset=16
            local.get 5
            f32.load offset=20
            f32.ne
            br_if 0 (;@4;)
            local.get 4
            i32.load offset=36
            local.tee 7
            i32.const 128
            i32.and
            if  ;; label = @5
              local.get 4
              local.get 4
              call $fn_252
              local.tee 7
              i32.store offset=36
            end
            local.get 7
            i32.const 16
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            call $fn_926
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=4
            i32.load offset=8
            i32.load offset=120
            i32.load offset=12
            drop
            global.get 0
            i32.const 32
            i32.sub
            local.tee 7
            global.set 0
            local.get 7
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store align=8
            local.get 4
            local.get 7
            local.get 5
            call $fn_259
            drop
            local.get 7
            f32.load offset=12
            f64.promote_f32
            local.get 7
            f32.load offset=4
            f64.promote_f32
            f64.sub
            f64.const 0x1p-1 (;=0.5;)
            f64.mul
            f32.demote_f64
            local.tee 15
            local.get 7
            f32.load offset=8
            f64.promote_f32
            local.get 7
            f32.load
            f64.promote_f32
            f64.sub
            f64.const 0x1p-1 (;=0.5;)
            f64.mul
            f32.demote_f64
            local.tee 16
            local.get 5
            f32.load offset=16
            local.get 4
            f32.load
            local.get 4
            f32.load offset=12
            f32.add
            f32.mul
            f32.abs
            local.tee 17
            local.get 16
            local.get 17
            f32.lt
            select
            local.tee 16
            local.get 15
            local.get 16
            f32.lt
            select
            local.set 16
            local.get 6
            f32.load offset=4
            local.set 17
            f32.const -0x1p+0 (;=-1;)
            local.set 15
            block  ;; label = @5
              local.get 6
              call $fn_263
              local.tee 9
              i32.const 3
              i32.gt_u
              br_if 0 (;@5;)
              local.get 9
              i32.const 1
              i32.eq
              br_if 0 (;@5;)
              local.get 9
              i32.eqz
              if  ;; label = @6
                f32.const 0x1p+0 (;=1;)
                local.set 15
                br 1 (;@5;)
              end
              local.get 17
              local.get 4
              f32.load
              local.get 4
              f32.load offset=12
              f32.add
              f32.mul
              f32.abs
              local.set 15
            end
            block  ;; label = @5
              block  ;; label = @6
                local.get 16
                f32.const 0x1p-1 (;=0.5;)
                f32.lt
                i32.eqz
                br_if 0 (;@6;)
                local.get 9
                br_table 0 (;@6;) 1 (;@5;) 0 (;@6;) 1 (;@5;)
              end
              local.get 9
              i32.eqz
              local.get 9
              i32.const 2
              i32.eq
              i32.or
              local.set 8
              local.get 7
              local.get 2
              v128.load offset=16 align=4
              v128.store offset=16 align=8
              local.get 2
              i32.load8_u offset=12
              i32.const 1
              i32.eq
              if  ;; label = @6
                i32.const 160
                call $allocate_or_abort_207
                i32.const 0
                local.get 7
                i32.const 16
                i32.add
                local.get 4
                local.get 7
                local.get 16
                local.get 15
                local.get 8
                call $fn_6374
                local.set 8
                br 1 (;@5;)
              end
              i32.const 176
              call $allocate_or_abort_207
              local.tee 9
              local.get 9
              i32.const 160
              i32.add
              local.get 2
              call $fn_488
              local.get 7
              i32.const 16
              i32.add
              local.get 4
              local.get 7
              local.get 16
              local.get 15
              local.get 8
              call $fn_6374
              local.set 8
            end
            local.get 7
            i32.const 32
            i32.add
            global.set 0
            local.get 8
            local.tee 7
            br_if 1 (;@3;)
          end
          i32.const 0
          local.set 7
          block  ;; label = @4
            local.get 6
            call $fn_263
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 6
            i32.load offset=16
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=4
            local.get 11
            i32.const 8
            i32.add
            local.get 0
            i32.load offset=36
            local.tee 7
            local.get 7
            i32.load
            i32.load offset=20
            call_indirect (type 1)
            call $fn_1067
            local.get 11
            i32.load offset=8
            local.tee 7
            i32.const 4
            i32.add
            local.set 8
            block  ;; label = @5
              local.get 7
              i32.eqz
              br_if 0 (;@5;)
              local.get 7
              i32.const -1
              i32.atomic.rmw.add
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 7
              i32.const 20
              i32.add
              call $fn_438
              drop
              local.get 8
              call $fn_280
              drop
              local.get 7
              call $free
            end
            local.get 8
            local.get 2
            local.get 4
            local.get 5
            local.get 5
            local.get 3
            local.get 10
            i32.or
            i32.const 1
            i32.and
            call $fn_3787
            local.set 7
          end
          block  ;; label = @4
            local.get 7
            br_if 0 (;@4;)
            local.get 12
            local.get 0
            i32.load8_u offset=68
            i32.or
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=4
            local.tee 7
            local.set 10
            local.get 7
            i32.load offset=8
            i32.load offset=120
            i32.load offset=12
            local.set 12
            i32.const 0
            local.set 7
            global.get 0
            i32.const -64
            i32.add
            local.tee 9
            global.set 0
            block  ;; label = @5
              local.get 5
              i32.load offset=48
              local.tee 8
              i32.const 2
              i32.eq
              if  ;; label = @6
                local.get 6
                v128.load align=4
                local.set 19
                local.get 9
                i32.const 0
                i32.store offset=52
                local.get 9
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=16 align=8
                local.get 9
                i32.const 0
                i32.store offset=60
                local.get 9
                local.get 19
                v128.store align=8
                local.get 9
                local.get 9
                i32.const 60
                i32.add
                call $fn_754
                block  ;; label = @7
                  local.get 9
                  i32.load offset=60
                  local.tee 8
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 8
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 8
                  local.get 8
                  i32.load
                  i32.load offset=8
                  call_indirect (type 0)
                end
                block  ;; label = @7
                  local.get 9
                  i32.load offset=16
                  br_if 0 (;@7;)
                  local.get 4
                  i32.load offset=36
                  local.tee 8
                  i32.const 128
                  i32.and
                  if  ;; label = @8
                    local.get 4
                    local.get 4
                    call $fn_252
                    local.tee 8
                    i32.store offset=36
                  end
                  local.get 8
                  i32.const 16
                  i32.and
                  if  ;; label = @8
                    local.get 10
                    local.get 2
                    local.get 4
                    local.get 5
                    local.get 9
                    call $fn_6372
                    local.set 7
                    br 1 (;@7;)
                  end
                  local.get 12
                  i32.load8_u offset=11
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 4
                  f32.load
                  local.tee 15
                  local.get 15
                  f32.mul
                  local.get 4
                  f32.load offset=12
                  local.tee 15
                  local.get 15
                  f32.mul
                  f32.add
                  f32.const 0x1p-12 (;=0.000244141;)
                  f32.gt
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 4
                  f32.load offset=16
                  local.tee 15
                  local.get 15
                  f32.mul
                  local.get 4
                  f32.load offset=4
                  local.tee 15
                  local.get 15
                  f32.mul
                  f32.add
                  f32.const 0x1p-12 (;=0.000244141;)
                  f32.gt
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 10
                  local.get 2
                  local.get 4
                  local.get 5
                  local.get 9
                  call $fn_6371
                  local.set 7
                end
                local.get 9
                i32.load offset=52
                if  ;; label = @7
                  local.get 9
                  i32.load offset=28
                  local.tee 8
                  local.get 9
                  i32.const 32
                  i32.add
                  i32.ne
                  if  ;; label = @8
                    local.get 8
                    call $free_if_nonzero_208
                  end
                  local.get 9
                  i32.const 0
                  i32.store offset=52
                  local.get 9
                  i32.const 0
                  i32.store offset=28
                end
                local.get 9
                i32.load offset=16
                local.tee 8
                i32.eqz
                br_if 1 (;@5;)
                local.get 8
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 1 (;@5;)
                local.get 8
                local.get 8
                i32.load
                i32.load offset=8
                call_indirect (type 0)
                br 1 (;@5;)
              end
              local.get 4
              i32.load offset=36
              local.tee 10
              i32.const 128
              i32.and
              if  ;; label = @6
                local.get 4
                local.get 4
                call $fn_252
                local.tee 10
                i32.store offset=36
                local.get 5
                i32.load offset=48
                local.set 8
              end
              local.get 10
              i32.const 16
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 8
              i32.const 3
              i32.ne
              br_if 0 (;@5;)
              global.get 0
              i32.const 32
              i32.sub
              local.tee 7
              global.set 0
              local.get 7
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=16 align=8
              local.get 4
              local.get 7
              i32.const 16
              i32.add
              local.get 5
              call $fn_259
              drop
              local.get 5
              v128.load64_zero offset=16 align=4
              local.tee 19
              local.get 4
              v128.load64_zero align=4
              local.tee 20
              local.get 4
              v128.load64_zero offset=12 align=4
              local.tee 21
              i8x16.shuffle 0 1 2 3 20 21 22 23 0 1 2 3 0 1 2 3
              f32x4.mul
              local.get 19
              local.get 19
              i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
              local.get 21
              local.get 20
              i8x16.shuffle 20 21 22 23 0 1 2 3 0 1 2 3 0 1 2 3
              f32x4.mul
              f32x4.add
              f32x4.abs
              local.get 7
              i32.const 24
              i32.add
              v128.load64_zero
              f64x2.promote_low_f32x4
              local.get 7
              v128.load64_zero offset=16
              f64x2.promote_low_f32x4
              f64x2.sub
              v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
              f64x2.mul
              local.tee 19
              f64x2.extract_lane 0
              f32.demote_f64
              f32x4.splat
              local.get 19
              f64x2.extract_lane 1
              f32.demote_f64
              f32x4.replace_lane 1
              f32x4.pmin
              local.set 19
              f32.const -0x1p+0 (;=-1;)
              local.set 15
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 6
                    call $fn_263
                    local.tee 8
                    i32.const 3
                    i32.gt_u
                    if  ;; label = @9
                      f32.const -0x1p+0 (;=-1;)
                      local.set 16
                      br 1 (;@8;)
                    end
                    f32.const -0x1p+0 (;=-1;)
                    local.set 16
                    local.get 8
                    i32.const 1
                    i32.eq
                    br_if 0 (;@8;)
                    i32.const 0
                    local.set 10
                    block (result f32)  ;; label = @9
                      local.get 8
                      i32.eqz
                      if  ;; label = @10
                        f32.const 0x1p+0 (;=1;)
                        local.set 15
                        f32.const 0x1p+0 (;=1;)
                        br 1 (;@9;)
                      end
                      local.get 6
                      f32.load offset=4
                      local.tee 16
                      local.get 4
                      f32.load offset=12
                      local.get 4
                      f32.load offset=16
                      f32.add
                      f32.mul
                      f32.abs
                      local.set 15
                      local.get 16
                      local.get 4
                      f32.load
                      local.get 4
                      f32.load offset=4
                      f32.add
                      f32.mul
                      f32.abs
                    end
                    local.tee 16
                    f32.const 0x1p-1 (;=0.5;)
                    f32.mul
                    local.get 19
                    f32x4.extract_lane 0
                    f32.gt
                    br_if 2 (;@6;)
                    local.get 15
                    f32.const 0x1p-1 (;=0.5;)
                    f32.mul
                    local.get 19
                    f32x4.extract_lane 1
                    f32.gt
                    br_if 2 (;@6;)
                    local.get 8
                    br_table 1 (;@7;) 0 (;@8;) 1 (;@7;) 0 (;@8;)
                  end
                  i32.const 0
                  local.set 10
                  local.get 19
                  v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
                  f32x4.lt
                  local.tee 20
                  i64x2.extract_lane 0
                  local.get 20
                  i64x2.extend_low_i32x4_s
                  i64x2.extract_lane 1
                  i64.or
                  i32.wrap_i64
                  i32.const 1
                  i32.and
                  br_if 1 (;@6;)
                end
                local.get 7
                local.get 15
                f32.store offset=12
                local.get 7
                local.get 16
                f32.store offset=8
                local.get 7
                local.get 7
                i64.load offset=8 align=4
                i64.store
                local.get 7
                i32.const 16
                i32.add
                local.set 12
                local.get 19
                f32x4.extract_lane 0
                local.set 15
                local.get 19
                f32x4.extract_lane 1
                local.set 16
                local.get 8
                i32.eqz
                local.get 8
                i32.const 2
                i32.eq
                i32.or
                local.set 13
                global.get 0
                i32.const 48
                i32.sub
                local.tee 8
                global.set 0
                block  ;; label = @7
                  local.get 7
                  f32.load
                  local.tee 17
                  f32.const 0x0p+0 (;=0;)
                  f32.gt
                  if  ;; label = @8
                    block (result f32)  ;; label = @9
                      local.get 17
                      local.get 7
                      f32.load offset=4
                      call $fn_330
                      f32.abs
                      f32.const 0x1p-12 (;=0.000244141;)
                      f32.le
                      if  ;; label = @10
                        local.get 7
                        i64.const 4539628425446424576
                        i64.store align=4
                        f32.const 0x1p-1 (;=0.5;)
                        local.set 17
                        f32.const 0x1p-1 (;=0.5;)
                        br 1 (;@9;)
                      end
                      local.get 7
                      f32.load
                      local.set 17
                      local.get 7
                      local.get 7
                      f32.load offset=4
                      f32.const 0x1p-1 (;=0.5;)
                      f32.mul
                      f32.store offset=4
                      local.get 7
                      local.get 17
                      f32.const 0x1p-1 (;=0.5;)
                      f32.mul
                      f32.store
                      local.get 7
                      f32.load
                      local.set 17
                      local.get 7
                      f32.load offset=4
                    end
                    local.set 18
                    local.get 17
                    local.get 18
                    call $fn_330
                    f32.const 0x1p-1 (;=0.5;)
                    f32.gt
                    if  ;; label = @9
                      local.get 15
                      f32.const 0x1p-1 (;=0.5;)
                      f32.mul
                      local.get 16
                      f32.gt
                      br_if 2 (;@7;)
                      local.get 16
                      f32.const 0x1p-1 (;=0.5;)
                      f32.mul
                      local.get 15
                      f32.gt
                      br_if 2 (;@7;)
                    end
                    local.get 16
                    local.get 16
                    f32.mul
                    local.get 7
                    f32.load
                    local.tee 17
                    f32.mul
                    local.get 15
                    local.get 7
                    f32.load offset=4
                    local.tee 18
                    local.get 18
                    f32.mul
                    f32.mul
                    f32.lt
                    br_if 1 (;@7;)
                    local.get 15
                    local.get 15
                    f32.mul
                    local.get 18
                    f32.mul
                    local.get 16
                    local.get 17
                    local.get 17
                    f32.mul
                    f32.mul
                    f32.lt
                    br_if 1 (;@7;)
                  end
                  local.get 8
                  local.get 2
                  v128.load offset=16 align=4
                  v128.store offset=24 align=8
                  local.get 2
                  i32.load8_u offset=12
                  i32.const 1
                  i32.eq
                  if  ;; label = @8
                    i32.const 156
                    call $allocate_or_abort_207
                    local.get 8
                    local.get 7
                    i64.load align=4
                    local.tee 22
                    i64.store offset=8
                    local.get 8
                    local.get 22
                    i64.store offset=40
                    i32.const 0
                    local.get 8
                    i32.const 24
                    i32.add
                    local.get 4
                    local.get 12
                    local.get 15
                    local.get 16
                    local.get 8
                    i32.const 8
                    i32.add
                    local.get 13
                    call $fn_6373
                    local.set 10
                    br 1 (;@7;)
                  end
                  i32.const 172
                  call $allocate_or_abort_207
                  local.tee 10
                  i32.const 156
                  i32.add
                  local.get 2
                  call $fn_488
                  local.set 14
                  local.get 8
                  local.get 7
                  i64.load align=4
                  local.tee 22
                  i64.store offset=16
                  local.get 8
                  local.get 22
                  i64.store offset=40
                  local.get 10
                  local.get 14
                  local.get 8
                  i32.const 24
                  i32.add
                  local.get 4
                  local.get 12
                  local.get 15
                  local.get 16
                  local.get 8
                  i32.const 16
                  i32.add
                  local.get 13
                  call $fn_6373
                  local.set 10
                end
                local.get 8
                i32.const 48
                i32.add
                global.set 0
              end
              local.get 7
              i32.const 32
              i32.add
              global.set 0
              local.get 10
              local.set 7
            end
            local.get 9
            i32.const -64
            i32.sub
            global.set 0
          end
          local.get 7
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 11
        i32.const 0
        i32.store offset=24
        local.get 0
        local.get 1
        local.get 7
        local.get 11
        i32.const 8
        i32.add
        call $fn_454
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      local.get 11
      i32.const 8
      i32.add
      local.get 5
      i32.const 6
      local.get 6
      i32.const 0
      call $fn_2760
      local.tee 0
      i32.const 0
      call $fn_2184
      local.get 0
      i32.load offset=176
      if  ;; label = @2
        local.get 0
        i32.load offset=136
        local.tee 1
        local.get 0
        i32.const 140
        i32.add
        i32.ne
        if  ;; label = @3
          local.get 1
          call $free_if_nonzero_208
        end
        local.get 0
        i32.const 0
        i32.store offset=176
        local.get 0
        i32.const 0
        i32.store offset=136
      end
      local.get 0
      i32.load8_u offset=132
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.const 124
        i32.add
        call $fn_217
        drop
      end
      local.get 0
      i32.load offset=108
      if  ;; label = @2
        local.get 0
        i32.load offset=84
        local.tee 1
        local.get 0
        i32.const 88
        i32.add
        i32.ne
        if  ;; label = @3
          local.get 1
          call $free_if_nonzero_208
        end
        local.get 0
        i32.const 0
        i32.store offset=108
        local.get 0
        i32.const 0
        i32.store offset=84
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=72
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
      local.get 0
      i32.load8_u offset=52
      i32.const 4
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load8_u offset=4
      i32.const 1
      i32.shr_u
      i32.const 1
      i32.and
      i32.store8 offset=55
      local.get 0
      call $fn_217
      drop
    end
    local.get 11
    i32.const 192
    i32.add
    global.set 0)
  ;; Function 2186
  ;; Public source: SkConic::evalAt(float, SkPoint*, SkPoint*) const | src/core/SkGeometry.cpp | match: exact
  (func $fn_2186 (type 48) (param i32 f32 i32 i32)
    (local f32 f32 f32 f32 f32 f32 f32 v128 v128 v128 v128 v128)
    local.get 2
    if  ;; label = @1
      local.get 0
      f32.load
      local.set 7
      local.get 0
      f32.load offset=16
      local.set 8
      local.get 0
      f32.load offset=8
      local.set 9
      local.get 2
      local.get 0
      f32.load offset=4
      local.tee 4
      local.get 1
      local.get 0
      f32.load offset=12
      local.get 0
      f32.load offset=24
      local.tee 5
      f32.mul
      local.tee 6
      local.get 4
      f32.sub
      local.tee 10
      local.get 10
      f32.add
      local.get 1
      local.get 4
      local.get 0
      f32.load offset=20
      local.get 6
      local.get 6
      f32.add
      f32.sub
      f32.add
      f32.mul
      f32.add
      f32.mul
      f32.add
      local.get 1
      local.get 5
      f32.const -0x1p+0 (;=-1;)
      f32.add
      local.tee 4
      local.get 4
      f32.add
      local.tee 4
      local.get 1
      f32.const 0x0p+0 (;=0;)
      local.get 4
      f32.sub
      f32.mul
      f32.add
      f32.mul
      f32.const 0x1p+0 (;=1;)
      f32.add
      local.tee 6
      f32.div
      f32.store offset=4
      local.get 2
      local.get 7
      local.get 1
      local.get 9
      local.get 5
      f32.mul
      local.tee 4
      local.get 7
      f32.sub
      local.tee 5
      local.get 5
      f32.add
      local.get 1
      local.get 7
      local.get 8
      local.get 4
      local.get 4
      f32.add
      f32.sub
      f32.add
      f32.mul
      f32.add
      f32.mul
      f32.add
      local.get 6
      f32.div
      f32.store
    end
    local.get 3
    if  ;; label = @1
      local.get 3
      block (result v128)  ;; label = @2
        block  ;; label = @3
          local.get 1
          f32.const 0x0p+0 (;=0;)
          f32.ne
          br_if 0 (;@3;)
          local.get 0
          v128.load64_zero align=4
          local.tee 11
          local.get 0
          v128.load64_zero offset=8 align=4
          f32x4.eq
          local.tee 12
          i64x2.extract_lane 0
          local.get 12
          i64x2.extend_low_i32x4_s
          i64x2.extract_lane 1
          i64.and
          i32.wrap_i64
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          v128.load64_zero offset=16 align=4
          local.get 11
          f32x4.sub
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 1
          f32.const 0x1p+0 (;=1;)
          f32.ne
          if  ;; label = @4
            local.get 0
            v128.load64_zero offset=16 align=4
            local.set 12
            local.get 0
            v128.load64_zero offset=8 align=4
            local.set 11
            br 1 (;@3;)
          end
          local.get 0
          v128.load64_zero offset=8 align=4
          local.tee 11
          local.get 0
          v128.load64_zero offset=16 align=4
          local.tee 12
          f32x4.eq
          local.tee 13
          i64x2.extract_lane 0
          local.get 13
          i64x2.extend_low_i32x4_s
          i64x2.extract_lane 1
          i64.and
          i32.wrap_i64
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 12
          local.get 0
          v128.load64_zero align=4
          f32x4.sub
          br 1 (;@2;)
        end
        local.get 11
        local.get 0
        v128.load64_zero align=4
        local.tee 13
        f32x4.sub
        local.get 0
        v128.load32_splat offset=24
        local.tee 14
        f32x4.mul
        local.tee 11
        local.get 1
        f32x4.splat
        local.tee 15
        local.get 15
        local.get 14
        local.get 12
        local.get 13
        f32x4.sub
        local.tee 12
        f32x4.mul
        local.get 12
        f32x4.sub
        f32x4.mul
        local.get 12
        local.get 11
        f32x4.sub
        local.get 11
        f32x4.sub
        f32x4.add
        f32x4.mul
        f32x4.add
      end
      local.tee 11
      f32x4.extract_lane 1
      f32.store offset=4
      local.get 3
      local.get 11
      f32x4.extract_lane 0
      f32.store
    end)
  ;; Function 2187
  ;; Public source: (anonymous namespace)::FillRectOpImpl::Make(GrRecordingContext*, GrPaint&&, GrAAType, DrawQuad*, GrUserStencilSettings const*, GrSimpleMeshDrawOpHelper::InputFlags) | src/gpu/ganesh/ops/FillRectOp.cpp | match: exact
  (func $fn_2187 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 4
    global.set 0
    local.get 4
    local.get 1
    i32.store offset=44
    local.get 1
    local.get 2
    i32.load offset=104
    local.get 2
    local.get 4
    i32.const 44
    i32.add
    local.get 2
    i32.const 104
    i32.add
    call $fn_2788
    local.get 4
    i32.load offset=44
    local.set 1
    local.get 4
    local.get 0
    v128.load offset=16 align=4
    v128.store offset=48 align=8
    block (result i32)  ;; label = @1
      local.get 0
      i32.load8_u offset=12
      i32.const 1
      i32.eq
      if  ;; label = @2
        i32.const 100
        call $allocate_or_abort_207
        local.get 4
        local.get 0
        v128.load offset=16 align=4
        v128.store offset=8 align=8
        i32.const 0
        local.get 4
        i32.const 8
        i32.add
        local.get 1
        local.get 2
        local.get 3
        call $fn_6383
        br 1 (;@1;)
      end
      i32.const 116
      call $allocate_or_abort_207
      local.tee 5
      i32.const 100
      i32.add
      local.get 0
      call $fn_488
      local.set 0
      local.get 4
      local.get 4
      v128.load offset=48 align=8
      v128.store offset=24 align=8
      local.get 5
      local.get 0
      local.get 4
      i32.const 24
      i32.add
      local.get 1
      local.get 2
      local.get 3
      call $fn_6383
    end
    local.get 4
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 2188
  ;; Public source: GrSimpleMeshDrawOpHelperWithStencil::fixedFunctionFlags() const | src/gpu/ganesh/ops/GrSimpleMeshDrawOpHelperWithStencil.cpp | match: exact
  (func $fn_2188 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load8_u offset=5
    i32.const 3
    i32.and
    local.tee 1
    i32.const 2
    i32.ge_u
    if (result i32)  ;; label = @1
      local.get 1
      i32.const 3
      i32.eq
      if  ;; label = @2
        unreachable
      end
      i32.const 1
    else
      i32.const 0
    end
    local.tee 1
    local.get 1
    i32.const 2
    i32.or
    local.get 0
    i32.load offset=8
    i32.const 1838316
    i32.load
    i32.eq
    select)
  ;; Function 2189
  ;; Public source: GrSimpleMeshDrawOpHelper::finalizeProcessors(GrCaps const&, GrAppliedClip const*, GrUserStencilSettings const*, GrClampType, GrProcessorAnalysisCoverage, GrProcessorAnalysisColor*) | src/gpu/ganesh/ops/GrSimpleMeshDrawOpHelper.cpp | match: exact
  (func $fn_2189 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 7
    global.set 0
    local.get 0
    i32.const 0
    i32.store
    block (result i32)  ;; label = @1
      local.get 1
      i32.load
      local.tee 8
      if  ;; label = @2
        block  ;; label = @3
          local.get 5
          br_if 0 (;@3;)
          local.get 3
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 5
            br 1 (;@3;)
          end
          local.get 3
          i32.load offset=52
          i32.const 0
          i32.ne
          local.set 5
        end
        local.get 7
        i32.const 12
        i32.add
        local.get 8
        local.get 6
        local.get 5
        local.get 3
        local.get 2
        local.get 4
        local.get 7
        i32.const 16
        i32.add
        call $fn_1269
        local.get 0
        local.get 7
        i32.load16_u offset=12
        local.tee 0
        i32.store16
        local.get 0
        i32.const 768
        i32.and
        i32.const 256
        i32.eq
        if  ;; label = @3
          local.get 6
          i32.const 3
          i32.const 1
          local.get 7
          f32.load offset=28
          f32.const 0x1p+0 (;=1;)
          f32.eq
          select
          i32.store
          local.get 6
          local.get 7
          v128.load offset=16 align=4
          v128.store offset=4 align=4
        end
        local.get 0
        i32.const 2
        i32.shl
        i32.const 12
        i32.and
        br 1 (;@1;)
      end
      local.get 0
      i32.const 34
      i32.store16
      i32.const 8
    end
    local.set 0
    local.get 1
    local.get 0
    local.get 1
    i32.load8_u offset=5
    i32.const 243
    i32.and
    i32.or
    i32.store8 offset=5
    local.get 7
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 2190
  ;; Public source: GrProcessorSet::GrProcessorSet(GrProcessorSet&&) | src/gpu/ganesh/GrProcessorSet.cpp | match: exact
  (func $fn_2190 (type 2) (param i32 i32)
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
    i32.load offset=4
    local.set 2
    local.get 1
    i32.const 0
    i32.store offset=4
    local.get 0
    local.get 2
    i32.store offset=4
    local.get 0
    local.get 1
    i32.load offset=8
    i32.store offset=8
    local.get 1
    i32.const 0
    i32.store offset=8
    local.get 0
    local.get 1
    i32.load8_u offset=12
    i32.store8 offset=12)
  ;; Function 2191
  ;; Public source: GrQuadUtils::TessellationHelper::Vertices::moveAlong(GrQuadUtils::TessellationHelper::EdgeVectors const&, skvx::Vec<4, float> const&) | src/gpu/ganesh/geometry/GrQuadUtils.cpp | match: exact
  (func $fn_2191 (type 4) (param i32 i32 i32)
    (local f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32)
    local.get 1
    f32.load offset=96
    local.set 9
    local.get 2
    f32.load
    local.set 10
    local.get 1
    f32.load offset=32
    local.set 3
    local.get 1
    f32.load offset=100
    local.set 7
    local.get 1
    f32.load offset=40
    local.set 4
    local.get 2
    f32.load offset=8
    local.set 6
    local.get 1
    f32.load offset=104
    local.set 11
    local.get 0
    local.get 1
    f32.load offset=108
    local.tee 13
    local.get 2
    f32.load offset=12
    local.tee 14
    f32.mul
    local.tee 12
    local.get 1
    f32.load offset=36
    local.tee 8
    f32.mul
    local.get 2
    f32.load offset=4
    local.tee 15
    local.get 13
    f32.neg
    f32.mul
    local.tee 13
    local.get 1
    f32.load offset=44
    local.tee 5
    f32.mul
    f32.add
    local.get 0
    f32.load offset=12
    f32.add
    f32.store offset=12
    local.get 0
    local.get 5
    local.get 11
    local.get 6
    f32.mul
    local.tee 5
    f32.mul
    local.get 4
    local.get 14
    local.get 11
    f32.neg
    f32.mul
    local.tee 11
    f32.mul
    f32.add
    local.get 0
    f32.load offset=8
    f32.add
    f32.store offset=8
    local.get 0
    local.get 3
    local.get 7
    local.get 15
    f32.mul
    local.tee 14
    f32.mul
    local.get 8
    local.get 10
    local.get 7
    f32.neg
    f32.mul
    local.tee 7
    f32.mul
    f32.add
    local.get 0
    f32.load offset=4
    f32.add
    f32.store offset=4
    local.get 0
    local.get 4
    local.get 9
    local.get 10
    f32.mul
    local.tee 10
    f32.mul
    local.get 3
    local.get 6
    local.get 9
    f32.neg
    f32.mul
    local.tee 9
    f32.mul
    f32.add
    local.get 0
    f32.load
    f32.add
    f32.store
    local.get 1
    f32.load offset=48
    local.set 3
    local.get 1
    f32.load offset=56
    local.set 4
    local.get 0
    local.get 12
    local.get 1
    f32.load offset=52
    local.tee 6
    f32.mul
    local.get 13
    local.get 1
    f32.load offset=60
    local.tee 8
    f32.mul
    f32.add
    local.get 0
    f32.load offset=28
    f32.add
    f32.store offset=28
    local.get 0
    local.get 5
    local.get 8
    f32.mul
    local.get 11
    local.get 4
    f32.mul
    f32.add
    local.get 0
    f32.load offset=24
    f32.add
    f32.store offset=24
    local.get 0
    local.get 14
    local.get 3
    f32.mul
    local.get 7
    local.get 6
    f32.mul
    f32.add
    local.get 0
    f32.load offset=20
    f32.add
    f32.store offset=20
    local.get 0
    local.get 10
    local.get 4
    f32.mul
    local.get 9
    local.get 3
    f32.mul
    f32.add
    local.get 0
    f32.load offset=16
    f32.add
    f32.store offset=16
    block  ;; label = @1
      local.get 0
      i32.load offset=96
      local.tee 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      f32.load offset=64
      local.set 3
      local.get 1
      f32.load offset=72
      local.set 4
      local.get 0
      local.get 0
      f32.load offset=76
      local.tee 6
      local.get 12
      local.get 1
      f32.load offset=68
      local.tee 16
      f32.mul
      local.tee 12
      local.get 6
      local.get 0
      f32.load offset=68
      local.tee 8
      f32.sub
      local.tee 17
      f32.mul
      local.get 13
      local.get 1
      f32.load offset=76
      local.tee 18
      f32.mul
      local.tee 13
      local.get 0
      f32.load offset=72
      local.tee 15
      local.get 6
      f32.sub
      local.tee 19
      f32.mul
      f32.add
      f32.add
      f32.store offset=76
      local.get 0
      local.get 15
      local.get 5
      local.get 18
      f32.mul
      local.tee 6
      local.get 19
      f32.mul
      local.get 11
      local.get 4
      f32.mul
      local.tee 11
      local.get 0
      f32.load offset=64
      local.tee 5
      local.get 15
      f32.sub
      local.tee 15
      f32.mul
      f32.add
      f32.add
      f32.store offset=72
      local.get 0
      local.get 8
      local.get 7
      local.get 16
      f32.mul
      local.tee 7
      local.get 17
      f32.mul
      local.get 14
      local.get 3
      f32.mul
      local.tee 14
      local.get 8
      local.get 5
      f32.sub
      local.tee 8
      f32.mul
      f32.add
      f32.add
      f32.store offset=68
      local.get 0
      local.get 5
      local.get 9
      local.get 3
      f32.mul
      local.tee 9
      local.get 8
      f32.mul
      local.get 10
      local.get 4
      f32.mul
      local.tee 10
      local.get 15
      f32.mul
      f32.add
      f32.add
      f32.store offset=64
      local.get 0
      local.get 0
      f32.load offset=60
      local.tee 3
      local.get 12
      local.get 3
      local.get 0
      f32.load offset=52
      local.tee 4
      f32.sub
      local.tee 8
      f32.mul
      local.get 13
      local.get 0
      f32.load offset=56
      local.tee 5
      local.get 3
      f32.sub
      local.tee 3
      f32.mul
      f32.add
      f32.add
      f32.store offset=60
      local.get 0
      local.get 5
      local.get 6
      local.get 3
      f32.mul
      local.get 11
      local.get 0
      f32.load offset=48
      local.tee 3
      local.get 5
      f32.sub
      local.tee 5
      f32.mul
      f32.add
      f32.add
      f32.store offset=56
      local.get 0
      local.get 4
      local.get 7
      local.get 8
      f32.mul
      local.get 14
      local.get 4
      local.get 3
      f32.sub
      local.tee 4
      f32.mul
      f32.add
      f32.add
      f32.store offset=52
      local.get 0
      local.get 3
      local.get 9
      local.get 4
      f32.mul
      local.get 10
      local.get 5
      f32.mul
      f32.add
      f32.add
      f32.store offset=48
      local.get 2
      i32.const 3
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      f32.load offset=92
      local.tee 3
      local.get 12
      local.get 3
      local.get 0
      f32.load offset=84
      local.tee 4
      f32.sub
      local.tee 5
      f32.mul
      local.get 13
      local.get 0
      f32.load offset=88
      local.tee 12
      local.get 3
      f32.sub
      local.tee 3
      f32.mul
      f32.add
      f32.add
      f32.store offset=92
      local.get 0
      local.get 12
      local.get 6
      local.get 3
      f32.mul
      local.get 11
      local.get 0
      f32.load offset=80
      local.tee 3
      local.get 12
      f32.sub
      local.tee 6
      f32.mul
      f32.add
      f32.add
      f32.store offset=88
      local.get 0
      local.get 4
      local.get 7
      local.get 5
      f32.mul
      local.get 14
      local.get 4
      local.get 3
      f32.sub
      local.tee 7
      f32.mul
      f32.add
      f32.add
      f32.store offset=84
      local.get 0
      local.get 3
      local.get 9
      local.get 7
      f32.mul
      local.get 10
      local.get 6
      f32.mul
      f32.add
      f32.add
      f32.store offset=80
    end)
  ;; Function 2192
  ;; Public source: GrQuadUtils::WillUseHairline(GrQuad const&, GrAAType, GrQuadAAFlags) | src/gpu/ganesh/geometry/GrQuadUtils.cpp | match: exact
  (func $fn_2192 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 v128)
    global.get 0
    i32.const 336
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.const 15
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=48
      local.tee 2
      i32.eqz
      if  ;; label = @2
        local.get 0
        f32.load offset=28
        local.get 0
        f32.load offset=16
        f32.sub
        f32.abs
        local.tee 5
        local.get 0
        f32.load offset=12
        local.get 0
        f32.load
        f32.sub
        f32.abs
        local.tee 6
        local.get 5
        local.get 6
        f32.lt
        select
        f32.const 0x1p+0 (;=1;)
        f32.lt
        local.set 4
        br 1 (;@1;)
      end
      local.get 3
      i32.const 112
      i32.add
      local.tee 1
      i32.const 0
      i32.const 112
      memory.fill
      local.get 3
      i32.const 0
      i32.store offset=319 align=1
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=304
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=288
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=272
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=240
      local.get 3
      i32.const 0
      i32.store offset=228
      local.get 3
      local.get 2
      i32.store offset=224
      local.get 3
      i32.const 0
      i32.store8 offset=322
      local.get 3
      local.get 0
      v128.load align=4
      v128.store
      local.get 0
      v128.load offset=16 align=4
      local.set 17
      local.get 3
      i32.const -64
      i32.sub
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=80
      local.get 3
      local.get 17
      v128.store offset=16
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=48
      local.get 3
      local.get 0
      v128.load offset=32 align=4
      v128.store offset=32
      local.get 3
      i32.const 0
      i32.store offset=96
      local.get 1
      local.get 3
      local.get 3
      i32.const 16
      i32.add
      local.get 3
      i32.const 32
      i32.add
      local.get 2
      call $fn_6396
      i32.const 1
      local.set 4
      local.get 3
      i32.const 1
      i32.store8 offset=320
      local.get 3
      i32.load offset=224
      i32.const 1
      i32.le_s
      if  ;; label = @2
        local.get 3
        f32.load offset=176
        f32.const 0x1p+0 (;=1;)
        f32.gt
        br_if 1 (;@1;)
        local.get 3
        f32.load offset=180
        f32.const 0x1p+0 (;=1;)
        f32.gt
        br_if 1 (;@1;)
        local.get 3
        f32.load offset=184
        f32.const 0x1p+0 (;=1;)
        f32.gt
        local.get 3
        f32.load offset=188
        f32.const 0x1p+0 (;=1;)
        f32.gt
        i32.or
        local.set 4
        br 1 (;@1;)
      end
      local.get 3
      i32.load8_u offset=322
      i32.eqz
      if  ;; label = @2
        local.get 3
        i32.const 272
        i32.add
        local.get 1
        call $fn_3795
      end
      i32.const 0
      local.set 4
      local.get 3
      f32.load offset=316
      local.tee 5
      local.get 3
      f32.load offset=112
      local.tee 6
      local.get 3
      f32.load offset=284
      local.tee 8
      f32.mul
      local.get 3
      f32.load offset=128
      local.tee 9
      local.get 3
      f32.load offset=300
      local.tee 7
      f32.mul
      f32.add
      f32.add
      local.tee 11
      local.get 3
      f32.load offset=276
      local.tee 12
      local.get 6
      f32.mul
      local.get 3
      f32.load offset=292
      local.tee 6
      local.get 9
      f32.mul
      f32.add
      local.get 3
      f32.load offset=308
      local.tee 9
      f32.add
      local.tee 10
      local.get 10
      local.get 11
      f32.gt
      select
      f32.const 0x1p+0 (;=1;)
      f32.lt
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      local.get 3
      f32.load offset=116
      local.tee 5
      local.get 8
      f32.mul
      local.get 3
      f32.load offset=132
      local.tee 8
      local.get 7
      f32.mul
      f32.add
      f32.add
      local.tee 7
      local.get 3
      f32.load offset=280
      local.tee 11
      local.get 5
      f32.mul
      local.get 3
      f32.load offset=296
      local.tee 5
      local.get 8
      f32.mul
      f32.add
      local.get 3
      f32.load offset=312
      local.tee 8
      f32.add
      local.tee 10
      local.get 7
      local.get 10
      f32.lt
      select
      f32.const 0x1p+0 (;=1;)
      f32.lt
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      f32.load offset=304
      local.tee 7
      local.get 3
      f32.load offset=272
      local.tee 10
      local.get 3
      f32.load offset=120
      local.tee 13
      f32.mul
      local.get 3
      f32.load offset=288
      local.tee 14
      local.get 3
      f32.load offset=136
      local.tee 15
      f32.mul
      f32.add
      f32.add
      local.tee 16
      local.get 9
      local.get 12
      local.get 13
      f32.mul
      local.get 6
      local.get 15
      f32.mul
      f32.add
      f32.add
      local.tee 6
      local.get 6
      local.get 16
      f32.gt
      select
      f32.const 0x1p+0 (;=1;)
      f32.lt
      local.get 7
      local.get 3
      f32.load offset=124
      local.tee 6
      local.get 10
      f32.mul
      local.get 3
      f32.load offset=140
      local.tee 9
      local.get 14
      f32.mul
      f32.add
      f32.add
      local.tee 7
      local.get 8
      local.get 11
      local.get 6
      f32.mul
      local.get 5
      local.get 9
      f32.mul
      f32.add
      f32.add
      local.tee 5
      local.get 5
      local.get 7
      f32.gt
      select
      f32.const 0x1p+0 (;=1;)
      f32.lt
      i32.and
      local.set 4
    end
    local.get 3
    i32.const 336
    i32.add
    global.set 0
    local.get 4)
  ;; Function 2193
  ;; Public source: GrQuad::asRect(SkRect*) const | src/gpu/ganesh/geometry/GrQuad.cpp | match: exact
  (func $fn_2193 (type 3) (param i32 i32) (result i32)
    (local f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=48
      br_if 0 (;@1;)
      local.get 0
      f32.load
      local.set 2
      local.get 0
      f32.load offset=4
      local.set 6
      local.get 0
      f32.load offset=8
      local.set 4
      local.get 0
      f32.load offset=12
      local.set 7
      local.get 1
      local.get 0
      f32.load offset=28
      local.tee 3
      local.get 0
      f32.load offset=24
      local.tee 5
      local.get 3
      local.get 5
      f32.gt
      select
      local.tee 8
      local.get 0
      f32.load offset=20
      local.tee 9
      local.get 0
      f32.load offset=16
      local.tee 10
      local.get 9
      local.get 10
      f32.gt
      select
      local.tee 11
      local.get 8
      local.get 11
      f32.gt
      select
      f32.store offset=12
      local.get 1
      local.get 7
      local.get 4
      local.get 4
      local.get 7
      f32.lt
      select
      local.tee 8
      local.get 6
      local.get 2
      local.get 2
      local.get 6
      f32.lt
      select
      local.tee 11
      local.get 8
      local.get 11
      f32.gt
      select
      f32.store offset=8
      local.get 1
      local.get 3
      local.get 5
      local.get 3
      local.get 5
      f32.lt
      select
      local.tee 3
      local.get 9
      local.get 10
      local.get 9
      local.get 10
      f32.lt
      select
      local.tee 5
      local.get 3
      local.get 5
      f32.lt
      select
      local.tee 3
      f32.store offset=4
      local.get 1
      local.get 7
      local.get 4
      local.get 4
      local.get 7
      f32.gt
      select
      local.tee 4
      local.get 6
      local.get 2
      local.get 2
      local.get 6
      f32.gt
      select
      local.tee 2
      local.get 2
      local.get 4
      f32.gt
      select
      local.tee 2
      f32.store
      local.get 0
      f32.load
      local.get 2
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=16
      local.get 3
      f32.eq
      local.set 12
    end
    local.get 12)
  ;; Function 2194
  (func $fn_2194 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    local.get 0
    i32.load offset=16
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    call $fn_3818)
  ;; Function 2195
  ;; Public source: GrDrawOpAtlas::compact(skgpu::Token) | src/gpu/ganesh/GrDrawOpAtlas.cpp | match: close
  (func $fn_2195 (type 41) (param i32 i64)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 7
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=284
      local.tee 9
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 236
      i32.add
      local.set 8
      local.get 0
      i64.load offset=160
      local.set 15
      loop  ;; label = @2
        local.get 8
        local.get 4
        i32.const 12
        i32.mul
        i32.add
        i32.load
        local.tee 2
        if  ;; label = @3
          loop  ;; label = @4
            block  ;; label = @5
              local.get 2
              i64.load offset=24
              local.tee 16
              local.get 15
              i64.lt_u
              br_if 0 (;@5;)
              local.get 1
              local.get 16
              i64.lt_u
              br_if 0 (;@5;)
              local.get 2
              i32.const 0
              i32.store offset=32
              i32.const 1
              local.set 3
            end
            local.get 2
            i32.load offset=12
            local.tee 2
            br_if 0 (;@4;)
          end
        end
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 9
        i32.ne
        br_if 0 (;@2;)
      end
      block  ;; label = @2
        local.get 3
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store offset=168
          br 1 (;@2;)
        end
        local.get 0
        local.get 0
        i32.load offset=168
        local.tee 3
        i32.const 1
        i32.add
        i32.store offset=168
        local.get 3
        i32.const 128
        i32.lt_s
        br_if 1 (;@1;)
      end
      block (result i32)  ;; label = @2
        local.get 9
        i32.const 1
        i32.sub
        local.tee 11
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 9
          i32.const 0
          local.set 4
          i32.const 0
          br 1 (;@2;)
        end
        i32.const 1
        local.set 5
        i32.const 0
        local.set 4
        i32.const 0
        local.set 9
        loop  ;; label = @3
          local.get 8
          local.get 13
          i32.const 12
          i32.mul
          i32.add
          i32.load
          local.tee 2
          if  ;; label = @4
            loop  ;; label = @5
              local.get 2
              i32.load offset=32
              local.set 3
              local.get 2
              i64.load offset=24
              local.tee 15
              local.get 0
              i64.load offset=160
              i64.ge_u
              local.get 1
              local.get 15
              i64.ge_u
              i32.and
              i32.eqz
              if  ;; label = @6
                local.get 2
                local.get 3
                i32.const 1
                i32.add
                local.tee 3
                i32.store offset=32
              end
              local.get 3
              i32.const 33
              i32.ge_s
              if  ;; label = @6
                block  ;; label = @7
                  local.get 4
                  local.get 5
                  i32.const 1
                  i32.shr_u
                  i32.lt_s
                  if  ;; label = @8
                    local.get 4
                    i32.const 1
                    i32.add
                    local.set 6
                    local.get 9
                    local.set 3
                    br 1 (;@7;)
                  end
                  local.get 4
                  i32.const 1073741823
                  i32.ge_u
                  if  ;; label = @8
                    call $fn_230
                  end
                  local.get 7
                  i64.const 1073741823
                  i64.store offset=40
                  local.get 7
                  i32.const 4
                  i32.store offset=32
                  local.get 7
                  i32.const 24
                  i32.add
                  local.get 7
                  i32.const 32
                  i32.add
                  local.get 4
                  i32.const 1
                  i32.add
                  local.tee 6
                  f64.const 0x1.8p+0 (;=1.5;)
                  call $fn_220
                  local.get 7
                  i32.load offset=28
                  local.get 7
                  i32.load offset=24
                  local.set 3
                  block  ;; label = @8
                    local.get 4
                    i32.const 2
                    i32.shl
                    local.tee 12
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 12
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 3
                    local.get 9
                    local.get 12
                    memory.copy
                  end
                  local.get 5
                  i32.const 1
                  i32.and
                  if  ;; label = @8
                    local.get 9
                    call $free_if_nonzero_208
                  end
                  i32.const 1
                  i32.shr_u
                  i32.const 1
                  i32.or
                  local.set 5
                  local.get 3
                  local.set 9
                end
                local.get 3
                local.get 4
                i32.const 2
                i32.shl
                i32.add
                local.get 2
                i32.store
                local.get 6
                local.set 4
              end
              local.get 2
              i32.load offset=12
              local.tee 2
              br_if 0 (;@5;)
            end
          end
          local.get 13
          i32.const 1
          i32.add
          local.tee 13
          local.get 11
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 5
        i32.const 1
        i32.and
        i32.eqz
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.const 232
          i32.add
          local.tee 12
          local.get 11
          i32.const 12
          i32.mul
          i32.add
          local.tee 8
          i32.load offset=4
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          i32.const 0
          local.set 6
          loop  ;; label = @4
            local.get 3
            i32.load offset=32
            local.set 2
            local.get 3
            i64.load offset=24
            local.tee 15
            local.get 0
            i64.load offset=160
            i64.ge_u
            local.get 1
            local.get 15
            i64.ge_u
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 3
              local.get 2
              i32.const 1
              i32.add
              local.tee 2
              i32.store offset=32
            end
            block  ;; label = @5
              local.get 2
              i32.const 32
              i32.le_s
              if  ;; label = @6
                local.get 6
                i32.const 1
                i32.add
                local.set 6
                br 1 (;@5;)
              end
              local.get 15
              i64.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=172
              local.tee 2
              local.get 0
              i32.load offset=176
              local.tee 11
              i32.ne
              if  ;; label = @6
                local.get 3
                i64.load offset=48
                local.set 15
                loop  ;; label = @7
                  local.get 2
                  i32.load
                  local.set 5
                  local.get 7
                  local.get 15
                  i64.store offset=32
                  local.get 5
                  i32.load
                  i32.load offset=8
                  local.set 10
                  local.get 7
                  local.get 15
                  i64.store offset=16
                  local.get 5
                  local.get 7
                  i32.const 16
                  i32.add
                  local.get 10
                  call_indirect (type 2)
                  local.get 2
                  i32.const 4
                  i32.add
                  local.tee 2
                  local.get 11
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 0
              i32.load offset=144
              local.tee 2
              local.get 2
              i64.load
              local.tee 15
              i64.const 1
              i64.add
              i64.store
              local.get 0
              local.get 15
              i64.store offset=152
              local.get 3
              call $fn_1607
            end
            local.get 3
            i32.load offset=12
            local.tee 3
            br_if 0 (;@4;)
          end
          block  ;; label = @4
            block  ;; label = @5
              local.get 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 6
              i32.eqz
              br_if 0 (;@5;)
              local.get 6
              local.get 0
              i32.load offset=128
              i32.const 2
              i32.shr_u
              i32.gt_u
              br_if 3 (;@2;)
              local.get 8
              i32.load offset=4
              local.tee 3
              i32.eqz
              br_if 3 (;@2;)
              local.get 9
              i32.const 4
              i32.sub
              local.set 11
              loop  ;; label = @6
                local.get 3
                i32.load offset=32
                i32.const 32
                i32.le_s
                if  ;; label = @7
                  local.get 4
                  i32.eqz
                  br_if 3 (;@4;)
                  local.get 0
                  i32.load offset=172
                  local.tee 2
                  local.get 0
                  i32.load offset=176
                  local.tee 8
                  i32.ne
                  if  ;; label = @8
                    local.get 3
                    i64.load offset=48
                    local.set 15
                    loop  ;; label = @9
                      local.get 2
                      i32.load
                      local.set 5
                      local.get 7
                      local.get 15
                      i64.store offset=32
                      local.get 5
                      i32.load
                      i32.load offset=8
                      local.set 10
                      local.get 7
                      local.get 15
                      i64.store offset=8
                      local.get 5
                      local.get 7
                      i32.const 8
                      i32.add
                      local.get 10
                      call_indirect (type 2)
                      local.get 2
                      i32.const 4
                      i32.add
                      local.tee 2
                      local.get 8
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 0
                  i32.load offset=144
                  local.tee 2
                  local.get 2
                  i64.load
                  local.tee 15
                  i64.const 1
                  i64.add
                  i64.store
                  local.get 0
                  local.get 15
                  i64.store offset=152
                  local.get 3
                  call $fn_1607
                  local.get 11
                  local.get 4
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.set 5
                  local.get 0
                  i32.load offset=172
                  local.tee 2
                  local.get 0
                  i32.load offset=176
                  local.tee 10
                  i32.ne
                  if  ;; label = @8
                    local.get 5
                    i64.load offset=48
                    local.set 15
                    loop  ;; label = @9
                      local.get 2
                      i32.load
                      local.set 8
                      local.get 7
                      local.get 15
                      i64.store offset=32
                      local.get 8
                      i32.load
                      i32.load offset=8
                      local.set 14
                      local.get 7
                      local.get 15
                      i64.store
                      local.get 8
                      local.get 7
                      local.get 14
                      call_indirect (type 2)
                      local.get 2
                      i32.const 4
                      i32.add
                      local.tee 2
                      local.get 10
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 0
                  i32.load offset=144
                  local.tee 2
                  local.get 2
                  i64.load
                  local.tee 15
                  i64.const 1
                  i64.add
                  i64.store
                  local.get 0
                  local.get 15
                  i64.store offset=152
                  local.get 5
                  call $fn_1607
                  local.get 6
                  i32.const 1
                  i32.sub
                  local.tee 6
                  i32.eqz
                  br_if 4 (;@3;)
                  local.get 4
                  i32.const 1
                  i32.sub
                  local.tee 4
                  i32.eqz
                  br_if 5 (;@2;)
                end
                local.get 3
                i32.load offset=12
                local.tee 3
                br_if 0 (;@6;)
              end
            end
            local.get 6
            br_if 2 (;@2;)
            br 1 (;@3;)
          end
          local.get 6
          br_if 1 (;@2;)
        end
        local.get 0
        i32.load offset=124
        local.set 3
        local.get 0
        i32.load offset=116
        local.set 4
        local.get 0
        i32.load offset=120
        local.set 6
        local.get 0
        i32.load offset=112
        local.get 12
        local.get 0
        i32.load offset=284
        i32.const 1
        i32.sub
        local.tee 11
        i32.const 12
        i32.mul
        i32.add
        local.tee 2
        i64.const 0
        i64.store offset=4 align=4
        local.get 6
        i32.div_s
        local.set 5
        block  ;; label = @3
          local.get 4
          local.get 3
          i32.div_s
          local.tee 12
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 5
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          i32.const 0
          local.set 6
          loop  ;; label = @4
            local.get 5
            local.get 6
            i32.mul
            i32.const 2
            i32.shl
            local.set 10
            i32.const 0
            local.set 4
            loop  ;; label = @5
              local.get 2
              i32.load
              local.get 10
              i32.add
              local.get 4
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.tee 3
              call $fn_1607
              local.get 3
              i32.const 0
              i32.store offset=8
              local.get 3
              i32.const 0
              i32.store offset=32
              local.get 3
              local.get 2
              i32.load offset=4
              local.tee 8
              i32.store offset=12
              local.get 8
              if  ;; label = @6
                local.get 8
                local.get 3
                i32.store offset=8
              end
              local.get 2
              local.get 3
              i32.store offset=4
              local.get 2
              i32.load offset=8
              i32.eqz
              if  ;; label = @6
                local.get 2
                local.get 3
                i32.store offset=8
              end
              local.get 4
              i32.const 1
              i32.add
              local.tee 4
              local.get 5
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 6
            i32.const 1
            i32.add
            local.tee 6
            local.get 12
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 0
        local.get 11
        i32.const 12
        i32.mul
        i32.add
        i32.load offset=184
        local.tee 4
        i32.load offset=8
        local.set 3
        local.get 4
        i32.const 0
        i32.store offset=8
        block  ;; label = @3
          local.get 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          call $fn_241
        end
        local.get 0
        i32.const 0
        i32.store offset=168
        local.get 0
        local.get 0
        i32.load offset=284
        i32.const 1
        i32.sub
        i32.store offset=284
      end
      br_if 0 (;@1;)
      local.get 9
      call $free_if_nonzero_208
    end
    local.get 0
    local.get 1
    i64.store offset=160
    local.get 7
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 2196
  (func $fn_2196 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.const 76
      i32.add
      local.get 1
      local.get 2
      local.get 6
      i32.const 28
      i32.add
      call $fn_3821
      local.tee 12
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.load16_s offset=28
      local.set 5
      local.get 6
      local.get 6
      i32.load16_s offset=30
      local.tee 9
      i32.store offset=16
      local.get 6
      local.get 5
      i32.store offset=12
      local.get 6
      local.get 2
      local.get 9
      i32.add
      local.tee 10
      i32.extend16_s
      i32.store offset=24
      local.get 6
      local.get 1
      local.get 5
      i32.add
      local.tee 11
      i32.extend16_s
      i32.store offset=20
      local.get 0
      i32.const 120
      i32.add
      local.get 6
      i32.const 12
      i32.add
      call $fn_576
      local.get 0
      i32.load16_u offset=108
      local.set 7
      local.get 4
      local.get 9
      local.get 0
      i32.load16_u offset=110
      local.tee 8
      i32.add
      local.tee 9
      i32.store16 offset=10
      local.get 4
      local.get 8
      local.get 10
      i32.add
      i32.store16 offset=14
      local.get 4
      local.get 5
      local.get 7
      i32.add
      local.tee 8
      local.get 4
      i32.load16_u offset=8
      i32.const 57344
      i32.and
      i32.or
      i32.store16 offset=8
      local.get 4
      local.get 7
      local.get 11
      i32.add
      local.get 4
      i32.load16_u offset=12
      i32.const 57344
      i32.and
      i32.or
      i32.store16 offset=12
      local.get 0
      i32.load offset=56
      local.tee 10
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load offset=64
        local.get 0
        i32.load offset=116
        local.get 0
        i32.load offset=60
        i32.mul
        i32.mul
        i32.const 3
        call $fn_313
        local.tee 10
        i32.store offset=56
      end
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=60
      local.tee 4
      local.get 0
      i32.load offset=116
      local.tee 11
      i32.mul
      local.set 7
      local.get 1
      local.get 11
      i32.mul
      local.set 5
      local.get 10
      local.get 8
      i32.const 8191
      i32.and
      local.get 0
      i32.load16_s offset=108
      i32.sub
      local.get 4
      local.get 9
      i32.const 65535
      i32.and
      local.get 0
      i32.load16_s offset=110
      i32.sub
      i32.mul
      i32.add
      local.get 11
      i32.mul
      i32.add
      local.set 0
      local.get 2
      i32.const 4
      i32.ge_u
      if  ;; label = @2
        local.get 2
        i32.const 2147483644
        i32.and
        local.set 4
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 5
          i32.eqz
          local.tee 8
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 3
            local.get 5
            memory.copy
          end
          local.get 3
          local.get 5
          i32.add
          local.set 3
          local.get 0
          local.get 7
          i32.add
          local.set 0
          local.get 8
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 3
            local.get 5
            memory.copy
          end
          local.get 3
          local.get 5
          i32.add
          local.set 3
          local.get 0
          local.get 7
          i32.add
          local.set 0
          local.get 8
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 3
            local.get 5
            memory.copy
          end
          local.get 3
          local.get 5
          i32.add
          local.set 3
          local.get 0
          local.get 7
          i32.add
          local.set 0
          local.get 8
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 3
            local.get 5
            memory.copy
          end
          local.get 3
          local.get 5
          i32.add
          local.set 3
          local.get 0
          local.get 7
          i32.add
          local.set 0
          local.get 1
          i32.const 4
          i32.add
          local.tee 1
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 2
      i32.const 3
      i32.and
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      i32.const 0
      local.set 2
      loop  ;; label = @2
        local.get 5
        if  ;; label = @3
          local.get 0
          local.get 3
          local.get 5
          memory.copy
        end
        local.get 3
        local.get 5
        i32.add
        local.set 3
        local.get 0
        local.get 7
        i32.add
        local.set 0
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 1
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 6
    i32.const 32
    i32.add
    global.set 0
    local.get 12)
  ;; Function 2197
  ;; Public source: GrOpsRenderPass::drawInstanced(int, int, int, int) | src/gpu/ganesh/GrOpsRenderPass.cpp | match: exact
  (func $fn_2197 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=24
    local.tee 4
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.load offset=28
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.load offset=12
        call_indirect (type 1)
        local.tee 5
        local.get 0
        i32.load offset=8
        local.get 0
        i32.load offset=28
        local.get 5
        i32.load
        i32.load offset=128
        call_indirect (type 4)
      end
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      i32.const 0
      local.get 0
      i32.load
      i32.load offset=48
      call_indirect (type 9)
      local.get 4
      i32.eqz
      return
    end
    local.get 0
    local.get 0
    i32.load
    i32.load offset=12
    call_indirect (type 1)
    drop
    local.get 4
    i32.eqz)
  ;; Function 2198
  ;; Public source: GrOpsRenderPass::draw(int, int) | src/gpu/ganesh/GrOpsRenderPass.cpp | match: exact
  (func $fn_2198 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=24
    local.tee 3
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.load offset=28
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.load offset=12
        call_indirect (type 1)
        local.tee 4
        local.get 0
        i32.load offset=8
        local.get 0
        i32.load offset=28
        local.get 4
        i32.load
        i32.load offset=128
        call_indirect (type 4)
      end
      local.get 0
      local.get 1
      local.get 2
      local.get 0
      i32.load
      i32.load offset=40
      call_indirect (type 4)
      local.get 3
      i32.eqz
      return
    end
    local.get 0
    local.get 0
    i32.load
    i32.load offset=12
    call_indirect (type 1)
    drop
    local.get 3
    i32.eqz)
  ;; Function 2199
  ;; Public source: GrBufferAllocPool::makeSpace(unsigned long, unsigned long, sk_sp<GrBuffer const>*, unsigned long*) | src/gpu/ganesh/GrBufferAllocPool.cpp | match: exact
  (func $fn_2199 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 3
    i32.load
    local.set 5
    local.get 3
    i32.const 0
    i32.store
    local.get 5
    if  ;; label = @1
      local.get 5
      local.get 5
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end
    local.get 4
    i32.const 0
    i32.store
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 0
          i32.load offset=36
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=12
          local.tee 5
          i32.eqz
          br_if 2 (;@1;)
          local.get 2
          local.get 0
          i32.load offset=8
          local.get 5
          i32.const 3
          i32.shl
          i32.add
          local.tee 5
          i32.const 4
          i32.sub
          local.tee 9
          i32.load
          local.tee 6
          local.get 6
          i32.load
          i32.load offset=16
          call_indirect (type 1)
          local.get 5
          i32.const 8
          i32.sub
          local.tee 6
          i32.load
          local.tee 10
          i32.sub
          local.tee 8
          local.get 2
          i32.rem_u
          i32.sub
          local.get 2
          i32.rem_u
          local.tee 2
          local.get 1
          i32.add
          local.tee 5
          local.get 2
          i32.lt_u
          br_if 1 (;@2;)
          local.get 5
          local.get 10
          i32.gt_u
          br_if 0 (;@3;)
          local.get 2
          if  ;; label = @4
            local.get 8
            local.get 0
            i32.load offset=36
            i32.add
            i32.const 0
            local.get 2
            memory.fill
          end
          local.get 4
          local.get 2
          local.get 8
          i32.add
          local.tee 4
          i32.store
          local.get 9
          i32.load
          local.tee 1
          if  ;; label = @4
            local.get 1
            local.get 1
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 3
          i32.load
          local.set 2
          local.get 3
          local.get 1
          i32.store
          local.get 2
          if  ;; label = @4
            local.get 2
            local.get 2
            i32.load
            i32.load offset=12
            call_indirect (type 0)
          end
          local.get 6
          local.get 6
          i32.load
          local.get 5
          i32.sub
          i32.store
          local.get 0
          local.get 0
          i32.load offset=4
          local.get 5
          i32.add
          i32.store offset=4
          local.get 4
          local.get 0
          i32.load offset=36
          i32.add
          return
        end
        local.get 0
        local.get 1
        call $fn_3835
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.const 0
        i32.store
        local.get 0
        i32.load offset=12
        local.tee 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=8
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        local.tee 5
        i32.const 4
        i32.sub
        i32.load
        local.tee 2
        if  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 3
        i32.load
        local.set 4
        local.get 3
        local.get 2
        i32.store
        local.get 4
        if  ;; label = @3
          local.get 4
          local.get 4
          i32.load
          i32.load offset=12
          call_indirect (type 0)
        end
        local.get 5
        i32.const 8
        i32.sub
        local.tee 2
        local.get 2
        i32.load
        local.get 1
        i32.sub
        i32.store
        local.get 0
        local.get 0
        i32.load offset=4
        local.get 1
        i32.add
        i32.store offset=4
        local.get 0
        i32.load offset=36
        local.set 7
      end
      local.get 7
      return
    end
    unreachable)

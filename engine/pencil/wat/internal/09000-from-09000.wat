  ;; Function 9000
  ;; Initial table slot: 4393
  (func $fn_9000 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 1
    local.set 1
    block  ;; label = @1
      i32.const 1
      block (result i32)  ;; label = @2
        local.get 0
        i32.const 55295
        i32.le_u
        if  ;; label = @3
          local.get 0
          i32.const 31
          i32.and
          local.get 0
          i32.const 4
          i32.shr_u
          i32.const 268435454
          i32.and
          i32.const 392704
          i32.add
          i32.load16_u
          i32.const 2
          i32.shl
          i32.add
          br 1 (;@2;)
        end
        local.get 0
        i32.const 65535
        i32.le_u
        if  ;; label = @3
          local.get 0
          i32.const 31
          i32.and
          local.get 0
          i32.const 4
          i32.shr_u
          i32.const 268435454
          i32.and
          i32.const 393344
          i32.const 392704
          local.get 0
          i32.const 56320
          i32.lt_u
          select
          i32.add
          i32.load16_u
          i32.const 2
          i32.shl
          i32.add
          br 1 (;@2;)
        end
        i32.const 4756
        local.get 0
        i32.const 1114111
        i32.gt_u
        br_if 0 (;@2;)
        drop
        local.get 0
        i32.const 31
        i32.and
        local.get 0
        i32.const 4
        i32.shr_u
        i32.const 126
        i32.and
        i32.const 392704
        i32.add
        local.get 0
        i32.const 10
        i32.shr_u
        i32.const 4194302
        i32.and
        i32.const 392704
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
      i32.const 392704
      i32.add
      i32.load16_u
      i32.shl
      i32.const 28672
      i32.and
      if  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.const 160
          i32.eq
          br_if 0 (;@3;)
          local.get 0
          i32.const 8239
          i32.eq
          br_if 0 (;@3;)
          local.get 0
          i32.const 8199
          i32.ne
          br_if 2 (;@1;)
        end
        i32.const 0
        return
      end
      i32.const 0
      local.set 1
      local.get 0
      i32.const 9
      i32.sub
      i32.const 22
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.const 28
      i32.sub
      i32.const -14
      i32.lt_u
      local.set 1
    end
    local.get 1)
  ;; Function 9001
  ;; Initial table slot: 112
  (func $fn_9001 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      local.get 1
      i64.load
      local.tee 31
      i64.const 32
      i64.shr_u
      i64x2.splat
      local.get 31
      i64.const 48
      i64.shr_u
      i64x2.replace_lane 1
      local.tee 5
      local.get 31
      i64x2.splat
      local.tee 6
      i8x16.shuffle 16 17 0 1 0 1 8 9 0 1 0 1 0 1 0 1
      local.get 6
      local.get 31
      i64.const 16
      i64.shr_u
      local.tee 32
      i64x2.replace_lane 1
      i32x4.extract_lane 2
      i16x8.replace_lane 1
      v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
      v128.and
      local.tee 6
      v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
      i16x8.gt_u
      i32x4.extend_low_i16x8_s
      v128.bitselect
      local.get 5
      v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
      i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 8 9 10 11
      local.get 31
      i32.wrap_i64
      i32x4.replace_lane 0
      local.get 32
      i32.wrap_i64
      i32x4.replace_lane 1
      i32.const 16
      i32x4.shl
      v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
      v128.and
      v128.or
      local.get 6
      i32x4.extend_low_i16x8_u
      local.tee 5
      f32x4.convert_i32x4_u
      v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
      f32x4.mul
      local.get 5
      i32.const 13
      i32x4.shl
      v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
      i32x4.add
      local.get 6
      v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
      i16x8.lt_u
      i32x4.extend_low_i16x8_s
      v128.bitselect
      v128.or
      v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      local.get 1
      local.get 2
      i32.add
      local.tee 27
      i64.load
      local.tee 31
      i64.const 32
      i64.shr_u
      i64x2.splat
      local.get 31
      i64.const 48
      i64.shr_u
      i64x2.replace_lane 1
      local.tee 5
      local.get 31
      i64x2.splat
      local.tee 6
      i8x16.shuffle 16 17 0 1 0 1 8 9 0 1 0 1 0 1 0 1
      local.get 6
      local.get 31
      i64.const 16
      i64.shr_u
      local.tee 32
      i64x2.replace_lane 1
      i32x4.extract_lane 2
      i16x8.replace_lane 1
      v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
      v128.and
      local.tee 6
      v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
      i16x8.gt_u
      i32x4.extend_low_i16x8_s
      v128.bitselect
      local.get 5
      v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
      i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 8 9 10 11
      local.get 31
      i32.wrap_i64
      i32x4.replace_lane 0
      local.get 32
      i32.wrap_i64
      i32x4.replace_lane 1
      i32.const 16
      i32x4.shl
      v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
      v128.and
      v128.or
      local.get 6
      i32x4.extend_low_i16x8_u
      local.tee 5
      f32x4.convert_i32x4_u
      v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
      f32x4.mul
      local.get 5
      i32.const 13
      i32x4.shl
      v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
      i32x4.add
      local.get 6
      v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
      i16x8.lt_u
      i32x4.extend_low_i16x8_s
      v128.bitselect
      v128.or
      local.tee 6
      f32x4.add
      local.get 6
      f32x4.add
      v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      local.get 2
      local.get 27
      i32.add
      local.tee 28
      i64.load
      local.tee 31
      i64.const 32
      i64.shr_u
      i64x2.splat
      local.get 31
      i64.const 48
      i64.shr_u
      i64x2.replace_lane 1
      local.tee 5
      local.get 31
      i64x2.splat
      local.tee 6
      i8x16.shuffle 16 17 0 1 0 1 8 9 0 1 0 1 0 1 0 1
      local.get 6
      local.get 31
      i64.const 16
      i64.shr_u
      local.tee 32
      i64x2.replace_lane 1
      i32x4.extract_lane 2
      i16x8.replace_lane 1
      v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
      v128.and
      local.tee 6
      v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
      i16x8.gt_u
      i32x4.extend_low_i16x8_s
      v128.bitselect
      local.get 5
      v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
      i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 8 9 10 11
      local.get 31
      i32.wrap_i64
      i32x4.replace_lane 0
      local.get 32
      i32.wrap_i64
      i32x4.replace_lane 1
      i32.const 16
      i32x4.shl
      v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
      v128.and
      v128.or
      local.get 6
      i32x4.extend_low_i16x8_u
      local.tee 5
      f32x4.convert_i32x4_u
      v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
      f32x4.mul
      local.get 5
      i32.const 13
      i32x4.shl
      v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
      i32x4.add
      local.get 6
      v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
      i16x8.lt_u
      i32x4.extend_low_i16x8_s
      v128.bitselect
      v128.or
      f32x4.add
      local.set 6
      block  ;; label = @2
        local.get 3
        i32.const 1
        i32.eq
        if  ;; label = @3
          br 1 (;@2;)
        end
        local.get 0
        local.get 1
        i32.const 8
        i32.add
        local.tee 25
        local.get 3
        i32.const 4
        i32.shl
        local.tee 24
        i32.add
        local.tee 26
        local.get 2
        i32.const 1
        i32.shl
        local.tee 29
        i32.add
        i32.lt_u
        local.get 0
        local.get 3
        i32.const 3
        i32.shl
        i32.add
        local.tee 23
        local.get 25
        local.get 29
        i32.add
        i32.gt_u
        i32.and
        if  ;; label = @3
          i32.const 0
          local.set 25
          br 1 (;@2;)
        end
        local.get 0
        local.get 2
        local.get 25
        i32.add
        local.tee 2
        local.get 24
        i32.add
        i32.lt_u
        local.get 2
        local.get 23
        i32.lt_u
        i32.and
        if  ;; label = @3
          i32.const 0
          local.set 25
          br 1 (;@2;)
        end
        local.get 0
        local.get 26
        i32.lt_u
        local.get 23
        local.get 25
        i32.gt_u
        i32.and
        if  ;; label = @3
          i32.const 0
          local.set 25
          br 1 (;@2;)
        end
        local.get 28
        i32.const 8
        i32.add
        local.set 26
        local.get 27
        i32.const 8
        i32.add
        local.set 29
        local.get 1
        i32.const 8
        i32.add
        local.set 30
        local.get 6
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
        local.set 9
        local.get 6
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
        local.set 5
        local.get 6
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
        local.set 7
        local.get 27
        local.get 3
        i32.const 2147483646
        i32.and
        local.tee 25
        i32.const 4
        i32.shl
        local.tee 2
        i32.add
        local.set 27
        local.get 2
        local.get 28
        i32.add
        local.set 28
        local.get 1
        local.get 2
        i32.add
        local.set 1
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.const 3
          i32.shl
          i32.add
          local.get 5
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 30
          local.get 2
          i32.const 4
          i32.shl
          local.tee 23
          i32.add
          local.tee 24
          v128.load align=8
          local.tee 8
          local.get 24
          v128.load offset=16 align=8
          local.tee 12
          i8x16.shuffle 8 9 10 11 12 13 14 15 24 25 26 27 28 29 30 31
          local.tee 11
          i32.const 32
          i64x2.shr_u
          local.tee 5
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 13
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 5
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 5
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 5
          i32x4.extract_lane 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 13
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 13
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 23
          local.get 29
          i32.add
          local.tee 24
          v128.load align=8
          local.tee 13
          local.get 24
          v128.load offset=16 align=8
          local.tee 17
          i8x16.shuffle 8 9 10 11 12 13 14 15 24 25 26 27 28 29 30 31
          local.tee 20
          i32.const 32
          i64x2.shr_u
          local.tee 5
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 14
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 5
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 5
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 5
          i32x4.extract_lane 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 14
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 14
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          local.tee 5
          f32x4.add
          local.get 5
          f32x4.add
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 23
          local.get 26
          i32.add
          local.tee 23
          v128.load align=8
          local.tee 14
          local.get 23
          v128.load offset=16 align=8
          local.tee 18
          i8x16.shuffle 8 9 10 11 12 13 14 15 24 25 26 27 28 29 30 31
          local.tee 21
          i32.const 32
          i64x2.shr_u
          local.tee 5
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 4
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 5
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 5
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 5
          i32x4.extract_lane 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 4
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 4
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          f32x4.add
          local.tee 5
          i8x16.shuffle 4 5 6 7 16 17 18 19 0 1 2 3 0 1 2 3
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 8
          local.get 12
          i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
          local.tee 22
          i32.const 32
          i64x2.shr_u
          local.tee 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 15
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 4
          i32x4.extract_lane 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 15
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 15
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 13
          local.get 17
          i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
          local.tee 15
          i32.const 32
          i64x2.shr_u
          local.tee 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 16
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 4
          i32x4.extract_lane 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 16
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 16
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          local.tee 4
          f32x4.add
          local.get 4
          f32x4.add
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 14
          local.get 18
          i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
          local.tee 16
          i32.const 32
          i64x2.shr_u
          local.tee 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 10
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 4
          i32x4.extract_lane 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 10
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 10
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          f32x4.add
          local.tee 4
          local.get 4
          f32x4.add
          f32x4.add
          local.get 5
          f32x4.add
          v128.const i32x4 0x3d800000 0x3d800000 0x3d800000 0x3d800000
          f32x4.mul
          local.tee 19
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
          v128.and
          local.get 7
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 11
          i32.const 48
          i64x2.shr_u
          local.tee 7
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 4
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 7
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 7
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 7
          i32x4.extract_lane 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 4
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 4
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 20
          i32.const 48
          i64x2.shr_u
          local.tee 7
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 4
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 7
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 7
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 7
          i32x4.extract_lane 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 4
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 4
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          local.tee 7
          f32x4.add
          local.get 7
          f32x4.add
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 21
          i32.const 48
          i64x2.shr_u
          local.tee 7
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 4
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 7
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 7
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 7
          i32x4.extract_lane 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 4
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 4
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          f32x4.add
          local.tee 7
          i8x16.shuffle 4 5 6 7 16 17 18 19 0 1 2 3 0 1 2 3
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 22
          i32.const 48
          i64x2.shr_u
          local.tee 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 10
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 4
          i32x4.extract_lane 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 10
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 10
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 15
          i32.const 48
          i64x2.shr_u
          local.tee 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 10
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 4
          i32x4.extract_lane 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 10
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 10
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          local.tee 4
          f32x4.add
          local.get 4
          f32x4.add
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 16
          i32.const 48
          i64x2.shr_u
          local.tee 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 10
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 4
          i32x4.extract_lane 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 10
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 10
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          f32x4.add
          local.tee 4
          local.get 4
          f32x4.add
          f32x4.add
          local.get 7
          f32x4.add
          v128.const i32x4 0x3d800000 0x3d800000 0x3d800000 0x3d800000
          f32x4.mul
          local.tee 4
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 19
          f32x4.abs
          v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
          i32x4.min_u
          local.tee 10
          v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
          f32x4.mul
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.pmax
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.and
          local.tee 19
          i32.const 13
          i32x4.shr_u
          local.get 10
          local.get 19
          f32x4.add
          i32x4.add
          v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
          i32x4.add
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          v128.or
          local.get 4
          f32x4.abs
          v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
          i32x4.min_u
          local.tee 4
          v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
          f32x4.mul
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.pmax
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.and
          local.tee 10
          i32.const 13
          i32x4.shr_u
          local.get 4
          local.get 10
          f32x4.add
          i32x4.add
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x08000000 0x08000000 0x08000000 0x08000000
          i32x4.add
          v128.or
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 0 1 2 3 4 5 6 7 0 1 2 3
          i32.const 32
          i64x2.shl
          local.get 6
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 11
          i32.const 16
          i64x2.shr_u
          local.tee 6
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 4
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 6
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 6
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 6
          i32x4.extract_lane 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 4
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 4
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 20
          i32.const 16
          i64x2.shr_u
          local.tee 6
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 4
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 6
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 6
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 6
          i32x4.extract_lane 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 4
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 4
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          local.tee 6
          f32x4.add
          local.get 6
          f32x4.add
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 21
          i32.const 16
          i64x2.shr_u
          local.tee 6
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 4
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 6
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 6
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 6
          i32x4.extract_lane 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 4
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 4
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          f32x4.add
          local.tee 6
          i8x16.shuffle 4 5 6 7 16 17 18 19 0 1 2 3 0 1 2 3
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 22
          i32.const 16
          i64x2.shr_u
          local.tee 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 11
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 4
          i32x4.extract_lane 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 11
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 11
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 15
          i32.const 16
          i64x2.shr_u
          local.tee 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 11
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 4
          i32x4.extract_lane 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 11
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 11
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          local.tee 4
          f32x4.add
          local.get 4
          f32x4.add
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 16
          i32.const 16
          i64x2.shr_u
          local.tee 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 11
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 4
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 4
          i32x4.extract_lane 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 4
          i32x4.extract_lane 2
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 11
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 11
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          f32x4.add
          local.tee 4
          local.get 4
          f32x4.add
          f32x4.add
          local.get 6
          f32x4.add
          v128.const i32x4 0x3d800000 0x3d800000 0x3d800000 0x3d800000
          f32x4.mul
          local.tee 4
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          local.get 9
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 8
          i64x2.extract_lane 1
          i32.wrap_i64
          local.tee 23
          i16x8.splat
          local.get 12
          i64x2.extract_lane 1
          i32.wrap_i64
          local.tee 24
          i16x8.replace_lane 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 9
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 23
          i32x4.splat
          local.get 24
          i32x4.replace_lane 1
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 23
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 24
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 9
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 9
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 13
          i64x2.extract_lane 1
          i32.wrap_i64
          local.tee 23
          i16x8.splat
          local.get 17
          i64x2.extract_lane 1
          i32.wrap_i64
          local.tee 24
          i16x8.replace_lane 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 9
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 23
          i32x4.splat
          local.get 24
          i32x4.replace_lane 1
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 23
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 24
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 9
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 9
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          local.tee 9
          f32x4.add
          local.get 9
          f32x4.add
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 14
          i64x2.extract_lane 1
          i32.wrap_i64
          local.tee 23
          i16x8.splat
          local.get 18
          i64x2.extract_lane 1
          i32.wrap_i64
          local.tee 24
          i16x8.replace_lane 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 9
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 23
          i32x4.splat
          local.get 24
          i32x4.replace_lane 1
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 23
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 24
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 9
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 9
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          f32x4.add
          local.tee 9
          i8x16.shuffle 4 5 6 7 16 17 18 19 0 1 2 3 0 1 2 3
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 8
          i64x2.extract_lane 0
          i32.wrap_i64
          local.tee 23
          i16x8.splat
          local.get 12
          i64x2.extract_lane 0
          i32.wrap_i64
          local.tee 24
          i16x8.replace_lane 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 8
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 23
          i32x4.splat
          local.get 24
          i32x4.replace_lane 1
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 23
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 24
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 8
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 8
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 13
          i64x2.extract_lane 0
          i32.wrap_i64
          local.tee 23
          i16x8.splat
          local.get 17
          i64x2.extract_lane 0
          i32.wrap_i64
          local.tee 24
          i16x8.replace_lane 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 8
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 23
          i32x4.splat
          local.get 24
          i32x4.replace_lane 1
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 23
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 24
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 8
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 8
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          local.tee 8
          f32x4.add
          local.get 8
          f32x4.add
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 14
          i64x2.extract_lane 0
          i32.wrap_i64
          local.tee 23
          i16x8.splat
          local.get 18
          i64x2.extract_lane 0
          i32.wrap_i64
          local.tee 24
          i16x8.replace_lane 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 8
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 23
          i32x4.splat
          local.get 24
          i32x4.replace_lane 1
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 23
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 24
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 8
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 8
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          f32x4.add
          local.tee 8
          local.get 8
          f32x4.add
          f32x4.add
          local.get 9
          f32x4.add
          v128.const i32x4 0x3d800000 0x3d800000 0x3d800000 0x3d800000
          f32x4.mul
          local.tee 8
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
          v128.and
          v128.or
          local.get 8
          f32x4.abs
          v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
          i32x4.min_u
          local.tee 8
          v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
          f32x4.mul
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.pmax
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.and
          local.tee 12
          i32.const 13
          i32x4.shr_u
          local.get 8
          local.get 12
          f32x4.add
          i32x4.add
          v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
          i32x4.add
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          v128.or
          local.get 4
          f32x4.abs
          v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
          i32x4.min_u
          local.tee 8
          v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
          f32x4.mul
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.pmax
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.and
          local.tee 12
          i32.const 13
          i32x4.shr_u
          local.get 8
          local.get 12
          f32x4.add
          i32x4.add
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x08000000 0x08000000 0x08000000 0x08000000
          i32x4.add
          v128.or
          i64x2.extend_low_i32x4_u
          v128.or
          v128.store align=8
          local.get 2
          i32.const 2
          i32.add
          local.tee 2
          local.get 25
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 25
        i32.eq
        br_if 1 (;@1;)
        local.get 9
        local.get 6
        i8x16.shuffle 4 5 6 7 20 21 22 23 0 1 2 3 0 1 2 3
        local.get 5
        f32x4.extract_lane 1
        f32x4.replace_lane 2
        local.get 7
        f32x4.extract_lane 1
        f32x4.replace_lane 3
        local.set 6
      end
      loop  ;; label = @2
        local.get 0
        local.get 25
        i32.const 3
        i32.shl
        i32.add
        local.get 6
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 1
        i64.load offset=8
        local.tee 32
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.tee 24
        i32.const 32767
        i32.and
        local.tee 2
        i32.const 31743
        i32.gt_u
        select
        i32.const 2139095040
        i32.const 0
        local.get 32
        i64.const 48
        i64.shr_u
        i32.wrap_i64
        local.tee 26
        i32.const 32767
        i32.and
        local.tee 23
        i32.const 31743
        i32.gt_u
        select
        i32x4.replace_lane 1
        local.get 24
        i32.const 16
        i32.shl
        i32.const -2147483648
        i32.and
        i32x4.splat
        local.get 26
        i32.const 16
        i32.shl
        i32.const -2147483648
        i32.and
        i32x4.replace_lane 1
        v128.or
        local.get 2
        f32.convert_i32_u
        f32.const 0x1p-24 (;=5.96046e-08;)
        f32.mul
        f32x4.splat
        local.get 23
        f32.convert_i32_u
        f32.const 0x1p-24 (;=5.96046e-08;)
        f32.mul
        f32x4.replace_lane 1
        local.get 2
        i32.const 13
        i32.shl
        i32.const 939524096
        i32.add
        i32x4.splat
        local.get 23
        i32.const 13
        i32.shl
        i32.const 939524096
        i32.add
        i32x4.replace_lane 1
        local.get 2
        i32.const 1024
        i32.lt_u
        i32x4.splat
        local.get 23
        i32.const 1024
        i32.lt_u
        i32x4.replace_lane 1
        i32.const 31
        i32x4.shl
        i32.const 31
        i32x4.shr_s
        v128.bitselect
        v128.or
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 27
        i64.load offset=8
        local.tee 34
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.tee 24
        i32.const 32767
        i32.and
        local.tee 2
        i32.const 31743
        i32.gt_u
        select
        i32.const 2139095040
        i32.const 0
        local.get 34
        i64.const 48
        i64.shr_u
        i32.wrap_i64
        local.tee 26
        i32.const 32767
        i32.and
        local.tee 23
        i32.const 31743
        i32.gt_u
        select
        i32x4.replace_lane 1
        local.get 24
        i32.const 16
        i32.shl
        i32.const -2147483648
        i32.and
        i32x4.splat
        local.get 26
        i32.const 16
        i32.shl
        i32.const -2147483648
        i32.and
        i32x4.replace_lane 1
        v128.or
        local.get 2
        f32.convert_i32_u
        f32.const 0x1p-24 (;=5.96046e-08;)
        f32.mul
        f32x4.splat
        local.get 23
        f32.convert_i32_u
        f32.const 0x1p-24 (;=5.96046e-08;)
        f32.mul
        f32x4.replace_lane 1
        local.get 2
        i32.const 13
        i32.shl
        i32.const 939524096
        i32.add
        i32x4.splat
        local.get 23
        i32.const 13
        i32.shl
        i32.const 939524096
        i32.add
        i32x4.replace_lane 1
        local.get 2
        i32.const 1024
        i32.lt_u
        i32x4.splat
        local.get 23
        i32.const 1024
        i32.lt_u
        i32x4.replace_lane 1
        i32.const 31
        i32x4.shl
        i32.const 31
        i32x4.shr_s
        v128.bitselect
        v128.or
        local.tee 5
        f32x4.add
        local.get 5
        f32x4.add
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 28
        i64.load offset=8
        local.tee 35
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.tee 2
        i16x8.splat
        local.get 35
        i64.const 48
        i64.shr_u
        i32.wrap_i64
        local.tee 23
        i16x8.replace_lane 1
        local.tee 7
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 5
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 7
        i32x4.extend_low_i16x8_s
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 2
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 23
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 5
        i32x4.extend_low_i16x8_u
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 5
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        f32x4.add
        local.tee 5
        local.get 5
        f32x4.add
        f32x4.add
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 1
        i64.load offset=16
        local.tee 31
        i64.const 32
        i64.shr_u
        i64x2.splat
        local.get 31
        i64.const 48
        i64.shr_u
        i64x2.replace_lane 1
        local.tee 7
        local.get 31
        i64x2.splat
        local.tee 5
        i8x16.shuffle 16 17 0 1 0 1 8 9 0 1 0 1 0 1 0 1
        local.get 5
        local.get 31
        i64.const 16
        i64.shr_u
        local.tee 33
        i64x2.replace_lane 1
        i32x4.extract_lane 2
        i16x8.replace_lane 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 5
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 7
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 8 9 10 11
        local.get 31
        i32.wrap_i64
        i32x4.replace_lane 0
        local.get 33
        i32.wrap_i64
        i32x4.replace_lane 1
        i32.const 16
        i32x4.shl
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 5
        i32x4.extend_low_i16x8_u
        local.tee 7
        f32x4.convert_i32x4_u
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 7
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 5
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 27
        i64.load offset=16
        local.tee 31
        i64.const 32
        i64.shr_u
        i64x2.splat
        local.get 31
        i64.const 48
        i64.shr_u
        i64x2.replace_lane 1
        local.tee 7
        local.get 31
        i64x2.splat
        local.tee 5
        i8x16.shuffle 16 17 0 1 0 1 8 9 0 1 0 1 0 1 0 1
        local.get 5
        local.get 31
        i64.const 16
        i64.shr_u
        local.tee 33
        i64x2.replace_lane 1
        i32x4.extract_lane 2
        i16x8.replace_lane 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 5
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 7
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 8 9 10 11
        local.get 31
        i32.wrap_i64
        i32x4.replace_lane 0
        local.get 33
        i32.wrap_i64
        i32x4.replace_lane 1
        i32.const 16
        i32x4.shl
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 5
        i32x4.extend_low_i16x8_u
        local.tee 7
        f32x4.convert_i32x4_u
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 7
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 5
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        local.tee 5
        f32x4.add
        local.get 5
        f32x4.add
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 28
        i64.load offset=16
        local.tee 31
        i64.const 32
        i64.shr_u
        i64x2.splat
        local.get 31
        i64.const 48
        i64.shr_u
        i64x2.replace_lane 1
        local.tee 7
        local.get 31
        i64x2.splat
        local.tee 5
        i8x16.shuffle 16 17 0 1 0 1 8 9 0 1 0 1 0 1 0 1
        local.get 5
        local.get 31
        i64.const 16
        i64.shr_u
        local.tee 33
        i64x2.replace_lane 1
        i32x4.extract_lane 2
        i16x8.replace_lane 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 5
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 7
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 8 9 10 11
        local.get 31
        i32.wrap_i64
        i32x4.replace_lane 0
        local.get 33
        i32.wrap_i64
        i32x4.replace_lane 1
        i32.const 16
        i32x4.shl
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 5
        i32x4.extend_low_i16x8_u
        local.tee 7
        f32x4.convert_i32x4_u
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 7
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 5
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        f32x4.add
        local.tee 5
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
        f32x4.add
        v128.const i32x4 0x3d800000 0x3d800000 0x3d800000 0x3d800000
        f32x4.mul
        local.tee 7
        i32x4.extract_lane 0
        i32.const 16
        i32.shr_u
        i32.const 32768
        i32.and
        local.get 7
        i32x4.extract_lane 1
        i32.const -2147483648
        i32.and
        i32.or
        local.get 7
        f32x4.abs
        v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
        i32x4.min_u
        local.tee 7
        v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
        f32x4.mul
        v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
        f32x4.pmax
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.and
        local.tee 9
        i32.const 13
        i32x4.shr_u
        local.get 7
        local.get 9
        f32x4.add
        i32x4.add
        v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
        i32x4.add
        local.tee 7
        i32x4.extract_lane 0
        i32.const 65535
        i32.and
        i32.or
        local.get 7
        i32x4.extract_lane 1
        i32.const 16
        i32.shl
        i32.or
        i64.extend_i32_u
        i64.const 32
        i64.shl
        local.get 6
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 32
        i32.wrap_i64
        local.tee 2
        i32.const 32767
        i32.and
        local.tee 23
        i32.const 31743
        i32.gt_u
        select
        i32.const 2139095040
        i32.const 0
        local.get 32
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        local.tee 24
        i32.const 32767
        i32.and
        local.tee 26
        i32.const 31743
        i32.gt_u
        select
        i32x4.replace_lane 1
        local.get 2
        i32.const 16
        i32.shl
        i32.const -2147483648
        i32.and
        i32x4.splat
        local.get 24
        i32.const 16
        i32.shl
        i32.const -2147483648
        i32.and
        i32x4.replace_lane 1
        v128.or
        local.get 23
        f32.convert_i32_u
        f32x4.splat
        local.get 26
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 23
        i32.const 13
        i32.shl
        i32.const 939524096
        i32.add
        i32x4.splat
        local.get 26
        i32.const 13
        i32.shl
        i32.const 939524096
        i32.add
        i32x4.replace_lane 1
        local.get 2
        i16x8.splat
        local.get 24
        i16x8.replace_lane 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 34
        i32.wrap_i64
        local.tee 2
        i32.const 32767
        i32.and
        local.tee 23
        i32.const 31743
        i32.gt_u
        select
        i32.const 2139095040
        i32.const 0
        local.get 34
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        local.tee 24
        i32.const 32767
        i32.and
        local.tee 26
        i32.const 31743
        i32.gt_u
        select
        i32x4.replace_lane 1
        local.get 2
        i32.const 16
        i32.shl
        i32.const -2147483648
        i32.and
        i32x4.splat
        local.get 24
        i32.const 16
        i32.shl
        i32.const -2147483648
        i32.and
        i32x4.replace_lane 1
        v128.or
        local.get 23
        f32.convert_i32_u
        f32x4.splat
        local.get 26
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 23
        i32.const 13
        i32.shl
        i32.const 939524096
        i32.add
        i32x4.splat
        local.get 26
        i32.const 13
        i32.shl
        i32.const 939524096
        i32.add
        i32x4.replace_lane 1
        local.get 2
        i16x8.splat
        local.get 24
        i16x8.replace_lane 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        local.tee 6
        f32x4.add
        local.get 6
        f32x4.add
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 35
        i32.wrap_i64
        local.tee 2
        i16x8.splat
        local.get 35
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        local.tee 23
        i16x8.replace_lane 1
        v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
        v128.and
        local.tee 6
        v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
        i16x8.gt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        local.get 2
        i32x4.splat
        local.get 23
        i32x4.replace_lane 1
        i32.const 16
        i32x4.shl
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        v128.and
        v128.or
        local.get 2
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.splat
        local.get 23
        i32.const 32767
        i32.and
        f32.convert_i32_u
        f32x4.replace_lane 1
        v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
        f32x4.mul
        local.get 6
        i32x4.extend_low_i16x8_u
        i32.const 13
        i32x4.shl
        v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
        i32x4.add
        local.get 6
        v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
        i16x8.lt_u
        i32x4.extend_low_i16x8_s
        v128.bitselect
        v128.or
        f32x4.add
        local.tee 6
        local.get 6
        f32x4.add
        f32x4.add
        local.get 5
        f32x4.add
        v128.const i32x4 0x3d800000 0x3d800000 0x3d800000 0x3d800000
        f32x4.mul
        local.tee 6
        i32x4.extract_lane 1
        i32.const -2147483648
        i32.and
        local.get 6
        i32x4.extract_lane 0
        i32.const 16
        i32.shr_u
        i32.const 32768
        i32.and
        i32.or
        local.get 6
        f32x4.abs
        v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
        i32x4.min_u
        local.tee 6
        v128.const i32x4 0x46000000 0x46000000 0x46000000 0x46000000
        f32x4.mul
        v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
        f32x4.pmax
        v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
        v128.and
        local.tee 7
        i32.const 13
        i32x4.shr_u
        local.get 6
        local.get 7
        f32x4.add
        i32x4.add
        v128.const i32x4 0x00000800 0x00000800 0x00000800 0x00000800
        i32x4.add
        local.tee 6
        i32x4.extract_lane 0
        i32.const 65535
        i32.and
        i32.or
        local.get 6
        i32x4.extract_lane 1
        i32.const 16
        i32.shl
        i32.or
        i64.extend_i32_u
        i64.or
        i64.store
        local.get 28
        i32.const 16
        i32.add
        local.set 28
        local.get 27
        i32.const 16
        i32.add
        local.set 27
        local.get 1
        i32.const 16
        i32.add
        local.set 1
        local.get 5
        local.set 6
        local.get 25
        i32.const 1
        i32.add
        local.tee 25
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 9002
  ;; Initial table slot: 4394
  (func $fn_9002 (type 1) (param i32) (result i32)
    block (result i32)  ;; label = @1
      i32.const 1
      i32.const 1
      block (result i32)  ;; label = @2
        local.get 0
        i32.const 55295
        i32.le_u
        if  ;; label = @3
          local.get 0
          i32.const 31
          i32.and
          local.get 0
          i32.const 4
          i32.shr_u
          i32.const 268435454
          i32.and
          i32.const 392704
          i32.add
          i32.load16_u
          i32.const 2
          i32.shl
          i32.add
          br 1 (;@2;)
        end
        local.get 0
        i32.const 65535
        i32.le_u
        if  ;; label = @3
          local.get 0
          i32.const 31
          i32.and
          local.get 0
          i32.const 4
          i32.shr_u
          i32.const 268435454
          i32.and
          i32.const 393344
          i32.const 392704
          local.get 0
          i32.const 56320
          i32.lt_u
          select
          i32.add
          i32.load16_u
          i32.const 2
          i32.shl
          i32.add
          br 1 (;@2;)
        end
        i32.const 4756
        local.get 0
        i32.const 1114111
        i32.gt_u
        br_if 0 (;@2;)
        drop
        local.get 0
        i32.const 31
        i32.and
        local.get 0
        i32.const 4
        i32.shr_u
        i32.const 126
        i32.and
        i32.const 392704
        i32.add
        local.get 0
        i32.const 10
        i32.shr_u
        i32.const 4194302
        i32.and
        i32.const 392704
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
      i32.const 392704
      i32.add
      i32.load16_u
      i32.shl
      i32.const 28672
      i32.and
      br_if 0 (;@1;)
      drop
      i32.const 0
      local.get 0
      i32.const 159
      i32.gt_s
      br_if 0 (;@1;)
      drop
      local.get 0
      i32.const -4
      i32.and
      i32.const 28
      i32.eq
      local.get 0
      i32.const 133
      i32.eq
      i32.or
      local.get 0
      i32.const 9
      i32.sub
      i32.const 5
      i32.lt_u
      i32.or
    end)
  ;; Function 9003
  ;; Initial table slot: 4395
  (func $fn_9003 (type 1) (param i32) (result i32)
    i32.const 122880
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
        i32.const 392704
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
        i32.const 393344
        i32.const 392704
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
      i32.const 4756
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
      i32.const 392704
      i32.add
      local.get 0
      i32.const 10
      i32.shr_u
      i32.const 4194302
      i32.and
      i32.const 392704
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
    i32.const 392704
    i32.add
    i32.load16_u
    i32.shr_u
    i32.const 1
    i32.and)
  ;; Function 9004
  ;; Public source: void (anonymous namespace)::downsample_1_2<(anonymous namespace)::ColorTypeFilter_8>(void*, void const*, unsigned long, int) | src/core/SkMipmapHQDownSampler.cpp | match: exact
  ;; Initial table slot: 111
  (func $fn_9004 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 v128 v128)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.add
      local.set 4
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 16
          i32.le_u
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          local.get 1
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          i32.const 1
          i32.sub
          local.tee 2
          i32.add
          i32.lt_u
          local.get 4
          local.get 0
          local.get 3
          i32.add
          local.tee 5
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          i32.lt_u
          local.get 1
          local.get 5
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 4
          local.get 3
          local.get 3
          i32.const 15
          i32.and
          local.tee 2
          i32.const 16
          local.get 2
          select
          i32.sub
          local.tee 5
          i32.const 1
          i32.shl
          local.tee 2
          i32.add
          local.get 1
          local.get 2
          i32.add
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 0
            local.get 2
            i32.add
            local.get 4
            local.get 2
            i32.const 1
            i32.shl
            local.tee 8
            i32.add
            local.tee 10
            v128.load align=1
            local.get 10
            v128.load offset=16 align=1
            i8x16.shuffle 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30
            local.tee 11
            local.get 1
            local.get 8
            i32.add
            local.tee 8
            v128.load align=1
            local.get 8
            v128.load offset=16 align=1
            i8x16.shuffle 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30
            local.tee 12
            v128.and
            local.get 11
            local.get 12
            v128.xor
            i32.const 1
            i8x16.shr_u
            i8x16.add
            v128.store align=1
            local.get 2
            i32.const 16
            i32.add
            local.tee 2
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
          local.set 1
          local.set 4
          br 1 (;@2;)
        end
        i32.const 0
        local.set 5
      end
      block  ;; label = @2
        local.get 3
        local.get 5
        i32.sub
        i32.const 3
        i32.and
        local.tee 6
        i32.eqz
        if  ;; label = @3
          local.get 5
          local.set 2
          br 1 (;@2;)
        end
        local.get 5
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.add
          local.get 4
          i32.load8_u
          local.get 1
          i32.load8_u
          i32.add
          i32.const 1
          i32.shr_u
          i32.store8
          local.get 2
          i32.const 1
          i32.add
          local.set 2
          local.get 4
          i32.const 2
          i32.add
          local.set 4
          local.get 1
          i32.const 2
          i32.add
          local.set 1
          local.get 9
          i32.const 1
          i32.add
          local.tee 9
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 5
      local.get 3
      i32.sub
      i32.const -4
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.const 3
      i32.add
      local.set 5
      local.get 0
      i32.const 2
      i32.add
      local.set 6
      local.get 0
      i32.const 1
      i32.add
      local.set 7
      loop  ;; label = @2
        local.get 0
        local.get 2
        i32.add
        local.get 4
        i32.load8_u
        local.get 1
        i32.load8_u
        i32.add
        i32.const 1
        i32.shr_u
        i32.store8
        local.get 2
        local.get 7
        i32.add
        local.get 4
        i32.load8_u offset=2
        local.get 1
        i32.load8_u offset=2
        i32.add
        i32.const 1
        i32.shr_u
        i32.store8
        local.get 2
        local.get 6
        i32.add
        local.get 4
        i32.load8_u offset=4
        local.get 1
        i32.load8_u offset=4
        i32.add
        i32.const 1
        i32.shr_u
        i32.store8
        local.get 2
        local.get 5
        i32.add
        local.get 4
        i32.load8_u offset=6
        local.get 1
        i32.load8_u offset=6
        i32.add
        i32.const 1
        i32.shr_u
        i32.store8
        local.get 4
        i32.const 8
        i32.add
        local.set 4
        local.get 1
        i32.const 8
        i32.add
        local.set 1
        local.get 2
        i32.const 4
        i32.add
        local.tee 2
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 9005
  ;; Public source: charIterTextClose(UText*) | third_party/externals/icu/source/common/utext.cpp | match: exact
  ;; Initial table slot: 3796
  (func $fn_9005 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=72
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.const 0
    i32.store offset=72)
  ;; Function 9006
  ;; Public source: charIterTextExtract(UText*, long long, long long, char16_t*, int, UErrorCode*) | third_party/externals/icu/source/common/utext.cpp | match: exact
  ;; Initial table slot: 3795
  (func $fn_9006 (type 71) (param i32 i64 i64 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64)
    local.get 5
    i32.load
    i32.const 0
    i32.le_s
    if  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          i32.const 0
          i32.lt_s
          br_if 0 (;@3;)
          local.get 1
          local.get 2
          i64.gt_s
          br_if 0 (;@3;)
          local.get 3
          i32.eqz
          local.get 4
          i32.const 0
          i32.ne
          i32.and
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 5
        i32.const 1
        i32.store
        i32.const 0
        return
      end
      local.get 0
      i32.load offset=60
      local.tee 9
      local.get 1
      local.get 0
      i64.load32_s offset=80
      local.tee 14
      local.get 1
      local.get 14
      i64.lt_s
      select
      i32.wrap_i64
      i32.const 0
      local.get 1
      i64.const 0
      i64.ge_s
      select
      local.get 9
      i32.load
      i32.load offset=64
      call_indirect (type 3)
      drop
      block  ;; label = @2
        local.get 9
        i32.load offset=8
        local.tee 7
        local.get 2
        local.get 14
        local.get 2
        local.get 14
        i64.lt_s
        select
        i32.wrap_i64
        i32.const 0
        local.get 2
        i64.const 0
        i64.ge_s
        select
        local.tee 12
        i32.ge_s
        if  ;; label = @3
          local.get 7
          local.set 8
          br 1 (;@2;)
        end
        local.get 7
        local.set 8
        loop  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 4
              i32.const 1
              i32.const 2
              local.get 9
              local.get 9
              i32.load
              i32.load offset=24
              call_indirect (type 1)
              local.tee 10
              i32.const 65536
              i32.lt_u
              select
              local.tee 11
              local.get 6
              i32.add
              local.tee 13
              i32.ge_s
              if  ;; label = @6
                local.get 10
                i32.const 65535
                i32.le_u
                if  ;; label = @7
                  local.get 3
                  local.get 6
                  i32.const 1
                  i32.shl
                  i32.add
                  local.get 10
                  i32.store16
                  local.get 6
                  i32.const 1
                  i32.add
                  local.set 6
                  br 2 (;@5;)
                end
                local.get 3
                local.get 6
                i32.const 1
                i32.shl
                i32.add
                local.tee 8
                local.get 10
                i32.const 10
                i32.shr_u
                i32.const 10304
                i32.sub
                i32.store16
                local.get 8
                local.get 10
                i32.const 1023
                i32.and
                i32.const 56320
                i32.or
                i32.store16 offset=2
                local.get 6
                i32.const 2
                i32.add
                local.set 6
                br 1 (;@5;)
              end
              local.get 5
              i32.const 15
              i32.store
              local.get 7
              local.get 11
              i32.add
              local.set 7
              local.get 13
              local.set 6
              br 1 (;@4;)
            end
            local.get 7
            local.get 11
            i32.add
            local.tee 7
            local.set 8
          end
          local.get 7
          local.get 12
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 8
      i64.extend_i32_s
      i32.const 1
      call $fn_5053
      drop
      local.get 3
      local.get 4
      local.get 6
      local.get 5
      call $fn_781
      drop
    end
    local.get 6)
  ;; Function 9007
  ;; Initial table slot: 3793
  (func $fn_9007 (type 16) (param i32) (result i64)
    local.get 0
    i64.load32_s offset=80)
  ;; Function 9008
  ;; Initial table slot: 3792
  (func $fn_9008 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i64 i64)
    block  ;; label = @1
      local.get 3
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 2
      if  ;; label = @2
        local.get 3
        i32.const 16
        i32.store
        i32.const 0
        return
      end
      local.get 1
      i32.load offset=60
      local.tee 2
      local.get 2
      i32.load
      i32.load offset=32
      call_indirect (type 1)
      local.set 2
      local.get 3
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=12
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 3
        i32.const 16
        i32.store
        i32.const 0
        return
      end
      local.get 0
      i32.const 64
      local.get 3
      call $fn_1485
      local.set 4
      local.get 3
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 4
      local.get 2
      i32.store offset=60
      local.get 4
      i32.const 0
      i32.store offset=8
      local.get 4
      i32.const 943780
      i32.store offset=52
      local.get 2
      i64.load32_s offset=16
      local.set 5
      local.get 4
      local.get 4
      i32.load offset=56
      local.tee 0
      i32.store offset=64
      local.get 4
      local.get 5
      i64.store offset=80
      i64.const -1
      local.set 6
      local.get 4
      i64.const -1
      i64.store offset=88
      local.get 4
      local.get 0
      i32.const 32
      i32.add
      i32.store offset=68
      local.get 4
      local.get 0
      i32.store offset=48
      local.get 4
      i64.const -1
      i64.store offset=32
      local.get 4
      i64.const 1
      i64.store offset=40
      local.get 4
      i64.const 0
      i64.store offset=16
      local.get 4
      i32.const 1
      i32.store offset=28
      block  ;; label = @2
        local.get 1
        i32.load offset=40
        local.tee 0
        local.get 1
        i32.load offset=28
        i32.le_s
        if  ;; label = @3
          local.get 1
          i64.load offset=32
          local.get 0
          i64.extend_i32_s
          i64.add
          local.set 5
          br 1 (;@2;)
        end
        local.get 1
        local.get 1
        i32.load offset=52
        i32.load offset=40
        call_indirect (type 16)
        local.set 5
        local.get 4
        i64.load offset=32
        local.set 6
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 5
          local.get 6
          i64.ge_s
          if  ;; label = @4
            local.get 5
            local.get 4
            i64.load offset=16
            i64.lt_s
            br_if 1 (;@3;)
          end
          local.get 4
          local.get 5
          i32.const 1
          local.get 4
          i32.load offset=52
          i32.load offset=24
          call_indirect (type 35)
          drop
          local.get 4
          i32.load offset=40
          local.set 3
          br 1 (;@2;)
        end
        local.get 5
        local.get 6
        i64.sub
        i32.wrap_i64
        local.tee 3
        local.get 4
        i32.load offset=28
        i32.gt_s
        if  ;; label = @3
          local.get 4
          local.get 5
          local.get 4
          i32.load offset=52
          i32.load offset=44
          call_indirect (type 72)
          local.set 3
        end
        local.get 4
        local.get 3
        i32.store offset=40
      end
      block  ;; label = @2
        local.get 3
        local.get 4
        i32.load offset=44
        i32.ge_s
        br_if 0 (;@2;)
        local.get 4
        i32.load offset=48
        local.get 3
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u
        i32.const 64512
        i32.and
        i32.const 56320
        i32.ne
        br_if 0 (;@2;)
        local.get 3
        i32.eqz
        if  ;; label = @3
          local.get 4
          local.get 4
          i64.load offset=32
          i32.const 0
          local.get 4
          i32.load offset=52
          i32.load offset=24
          call_indirect (type 35)
          drop
          local.get 4
          i32.load offset=40
          local.set 3
        end
        local.get 3
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 4
        i32.load offset=48
        local.get 3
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
        br_if 0 (;@2;)
        local.get 4
        local.get 3
        i32.const 1
        i32.sub
        i32.store offset=40
      end
      local.get 4
      local.get 2
      i32.store offset=72
    end
    local.get 4)
  ;; Function 9009
  ;; Initial table slot: 3790
  (func $fn_9009 (type 71) (param i32 i64 i64 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 5
    i32.load
    i32.const 0
    i32.le_s
    if  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          i32.const 0
          i32.lt_s
          br_if 0 (;@3;)
          local.get 1
          local.get 2
          i64.gt_s
          br_if 0 (;@3;)
          local.get 3
          i32.eqz
          local.get 4
          i32.const 0
          i32.ne
          i32.and
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 5
        i32.const 1
        i32.store
        i32.const 0
        return
      end
      local.get 0
      local.get 1
      i32.const 1
      call $fn_3257
      drop
      local.get 0
      i32.load offset=48
      local.set 10
      block  ;; label = @2
        local.get 0
        i32.load offset=40
        local.tee 7
        block (result i64)  ;; label = @3
          local.get 0
          i64.load offset=80
          local.tee 1
          i32.wrap_i64
          local.tee 11
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            local.get 2
            local.get 1
            i64.const 2147483647
            i64.and
            local.tee 1
            local.get 1
            local.get 2
            i64.gt_u
            select
            br 1 (;@3;)
          end
          i64.const 2147483647
          local.get 2
          local.get 2
          i64.const 2147483647
          i64.ge_u
          select
        end
        i32.wrap_i64
        i32.const 0
        local.get 2
        i64.const 0
        i64.ge_s
        select
        local.tee 12
        i32.ge_s
        br_if 0 (;@2;)
        local.get 12
        local.get 7
        i32.sub
        local.set 9
        block  ;; label = @3
          block  ;; label = @4
            local.get 11
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              loop  ;; label = @6
                local.get 10
                local.get 7
                i32.const 1
                i32.shl
                i32.add
                i32.load16_u
                local.tee 8
                i32.eqz
                br_if 2 (;@4;)
                local.get 4
                local.get 6
                i32.gt_s
                if  ;; label = @7
                  local.get 3
                  local.get 6
                  i32.const 1
                  i32.shl
                  i32.add
                  local.get 8
                  i32.store16
                end
                local.get 7
                i32.const 1
                i32.add
                local.set 7
                local.get 6
                i32.const 1
                i32.add
                local.tee 6
                local.get 9
                i32.ne
                br_if 0 (;@6;)
                br 3 (;@3;)
              end
              unreachable
            end
            block  ;; label = @5
              local.get 12
              local.get 7
              i32.const -1
              i32.xor
              i32.add
              local.tee 8
              local.get 4
              local.get 4
              local.get 8
              i32.gt_u
              select
              local.tee 8
              i32.const 7
              i32.le_u
              br_if 0 (;@5;)
              local.get 3
              local.get 7
              i32.const 1
              i32.shl
              local.tee 13
              local.get 10
              i32.add
              i32.sub
              i32.const 16
              i32.lt_u
              br_if 0 (;@5;)
              local.get 10
              local.get 13
              i32.add
              local.set 13
              local.get 7
              local.get 8
              i32.const 1
              i32.add
              local.tee 6
              local.get 6
              i32.const 7
              i32.and
              local.tee 6
              i32.const 8
              local.get 6
              select
              i32.sub
              local.tee 6
              i32.add
              local.set 7
              i32.const 0
              local.set 8
              loop  ;; label = @6
                local.get 3
                local.get 8
                i32.const 1
                i32.shl
                local.tee 14
                i32.add
                local.get 13
                local.get 14
                i32.add
                v128.load align=2
                v128.store align=2
                local.get 8
                i32.const 8
                i32.add
                local.tee 8
                local.get 6
                i32.ne
                br_if 0 (;@6;)
              end
            end
            loop  ;; label = @5
              local.get 4
              local.get 6
              i32.eq
              br_if 2 (;@3;)
              local.get 3
              local.get 6
              i32.const 1
              i32.shl
              i32.add
              local.get 10
              local.get 7
              i32.const 1
              i32.shl
              i32.add
              i32.load16_u
              i32.store16
              local.get 7
              i32.const 1
              i32.add
              local.set 7
              local.get 6
              i32.const 1
              i32.add
              local.tee 6
              local.get 9
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 9
            local.set 6
            br 2 (;@2;)
          end
          local.get 0
          local.get 7
          i32.store offset=44
          local.get 0
          local.get 7
          i32.store offset=28
          local.get 0
          local.get 7
          i64.extend_i32_s
          local.tee 1
          i64.store offset=16
          local.get 0
          local.get 1
          i64.store offset=80
          local.get 7
          local.set 11
          br 1 (;@2;)
        end
        local.get 9
        local.set 6
        local.get 12
        local.set 7
      end
      block  ;; label = @2
        local.get 7
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 7
        local.get 11
        i32.ge_u
        br_if 0 (;@2;)
        local.get 10
        local.get 7
        i32.const 1
        i32.shl
        i32.add
        local.tee 9
        i32.const 2
        i32.sub
        i32.load16_u
        i32.const -1024
        i32.and
        i32.const 55296
        i32.ne
        br_if 0 (;@2;)
        local.get 9
        i32.load16_u
        local.tee 9
        i32.const 64512
        i32.and
        i32.const 56320
        i32.ne
        br_if 0 (;@2;)
        local.get 4
        local.get 6
        i32.gt_s
        if  ;; label = @3
          local.get 3
          local.get 6
          i32.const 1
          i32.shl
          i32.add
          local.get 9
          i32.store16
          local.get 6
          i32.const 1
          i32.add
          local.set 6
        end
        local.get 7
        i32.const 1
        i32.add
        local.set 7
      end
      block  ;; label = @2
        local.get 7
        i64.extend_i32_s
        local.tee 1
        local.get 0
        i64.load offset=16
        i64.le_s
        if  ;; label = @3
          local.get 0
          local.get 7
          i32.store offset=40
          br 1 (;@2;)
        end
        local.get 0
        local.get 1
        i32.const 1
        call $fn_3257
        drop
      end
      local.get 3
      local.get 4
      local.get 6
      local.get 5
      call $fn_781
      drop
    end
    local.get 6)
  ;; Function 9010
  ;; Public source: void (anonymous namespace)::downsample_1_3<(anonymous namespace)::ColorTypeFilter_8>(void*, void const*, unsigned long, int) | src/core/SkMipmapHQDownSampler.cpp | match: exact
  ;; Initial table slot: 110
  (func $fn_9010 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.add
      local.tee 4
      local.get 2
      i32.add
      local.set 5
      block  ;; label = @2
        local.get 3
        i32.const 16
        i32.le_u
        br_if 0 (;@2;)
        local.get 5
        local.get 0
        local.get 3
        i32.add
        local.tee 7
        i32.lt_u
        if (result i32)  ;; label = @3
          local.get 0
          local.get 1
          local.get 2
          local.get 3
          i32.add
          i32.const 1
          i32.shl
          i32.add
          i32.const 1
          i32.sub
          i32.lt_u
        else
          i32.const 0
        end
        br_if 0 (;@2;)
        local.get 4
        local.get 7
        i32.lt_u
        local.get 0
        local.get 2
        local.get 1
        local.get 3
        i32.const 1
        i32.shl
        i32.add
        i32.const 1
        i32.sub
        local.tee 2
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        i32.lt_u
        local.get 1
        local.get 7
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 4
        local.get 3
        local.get 3
        i32.const 15
        i32.and
        local.tee 2
        i32.const 16
        local.get 2
        select
        i32.sub
        local.tee 6
        i32.const 1
        i32.shl
        local.tee 2
        i32.add
        local.get 2
        local.get 5
        i32.add
        local.get 1
        local.get 2
        i32.add
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.add
          local.get 4
          local.get 2
          i32.const 1
          i32.shl
          local.tee 8
          i32.add
          local.tee 11
          v128.load align=1
          local.get 13
          i8x16.shuffle 0 2 4 6 8 10 12 14 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32.const 1
          i16x8.shl
          local.get 1
          local.get 8
          i32.add
          local.tee 12
          v128.load align=1
          local.get 13
          i8x16.shuffle 0 2 4 6 8 10 12 14 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i16x8.add
          local.get 5
          local.get 8
          i32.add
          local.tee 8
          v128.load align=1
          local.get 13
          i8x16.shuffle 0 2 4 6 8 10 12 14 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i16x8.add
          i32.const 2
          i16x8.shr_u
          v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
          local.tee 13
          v128.and
          local.get 11
          v128.load offset=16 align=1
          v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
          i8x16.shuffle 0 2 4 6 8 10 12 14 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32.const 1
          i16x8.shl
          local.get 12
          v128.load offset=16 align=1
          v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
          i8x16.shuffle 0 2 4 6 8 10 12 14 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i16x8.add
          local.get 8
          v128.load offset=16 align=1
          v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
          i8x16.shuffle 0 2 4 6 8 10 12 14 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i16x8.add
          i32.const 2
          i16x8.shr_u
          v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
          v128.and
          i8x16.narrow_i16x8_u
          v128.store align=1
          local.get 2
          i32.const 16
          i32.add
          local.tee 2
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
        local.set 1
        local.set 5
        local.set 4
      end
      local.get 6
      i32.const 1
      i32.add
      local.set 2
      local.get 3
      local.get 6
      i32.sub
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        local.get 6
        i32.add
        local.get 5
        i32.load8_u
        local.get 1
        i32.load8_u
        local.get 4
        i32.load8_u
        i32.const 1
        i32.shl
        i32.add
        i32.add
        i32.const 2
        i32.shr_u
        i32.store8
        local.get 5
        i32.const 2
        i32.add
        local.set 5
        local.get 4
        i32.const 2
        i32.add
        local.set 4
        local.get 2
        local.set 6
        local.get 1
        i32.const 2
        i32.add
        local.set 1
      end
      local.get 2
      local.get 3
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 0
        local.get 6
        i32.add
        local.get 5
        i32.load8_u
        local.get 1
        i32.load8_u
        local.get 4
        i32.load8_u
        i32.const 1
        i32.shl
        i32.add
        i32.add
        i32.const 2
        i32.shr_u
        i32.store8
        local.get 2
        local.get 6
        i32.add
        local.get 5
        i32.load8_u offset=2
        local.get 1
        i32.load8_u offset=2
        local.get 4
        i32.load8_u offset=2
        i32.const 1
        i32.shl
        i32.add
        i32.add
        i32.const 2
        i32.shr_u
        i32.store8
        local.get 5
        i32.const 4
        i32.add
        local.set 5
        local.get 4
        i32.const 4
        i32.add
        local.set 4
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        local.get 6
        i32.const 2
        i32.add
        local.tee 6
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 9011
  ;; Public source: ucstrTextLength(UText*) | third_party/externals/icu/source/common/utext.cpp | match: exact
  ;; Initial table slot: 3788
  (func $fn_9011 (type 16) (param i32) (result i64)
    (local i64 i32 i32)
    local.get 0
    i64.load offset=80
    local.tee 1
    i64.const 0
    i64.lt_s
    if  ;; label = @1
      local.get 0
      i32.load offset=60
      local.tee 3
      local.get 0
      i64.load offset=16
      local.tee 1
      i32.wrap_i64
      local.tee 2
      i32.const 1
      i32.shl
      i32.add
      i32.load16_u
      if  ;; label = @2
        loop  ;; label = @3
          local.get 3
          local.get 1
          i64.const 1
          i64.add
          local.tee 1
          i32.wrap_i64
          local.tee 2
          i32.const 1
          i32.shl
          i32.add
          i32.load16_u
          br_if 0 (;@3;)
        end
        local.get 0
        local.get 1
        i64.store offset=16
      end
      local.get 0
      local.get 2
      i32.store offset=44
      local.get 0
      local.get 1
      i64.store offset=80
      local.get 0
      local.get 2
      i32.store offset=28
      local.get 0
      local.get 0
      i32.load offset=8
      i32.const -3
      i32.and
      i32.store offset=8
    end
    local.get 1)
  ;; Function 9012
  ;; Public source: ucstrTextClone(UText*, UText const*, signed char, UErrorCode*) | third_party/externals/icu/source/common/utext.cpp | match: exact
  ;; Initial table slot: 3787
  (func $fn_9012 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i64 i64 i64 i64 i64 i64 i32 i32 i32)
    local.get 0
    local.get 1
    local.get 3
    call $fn_3258
    local.set 11
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.load
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        local.get 11
        local.get 11
        i32.load offset=52
        i32.load offset=20
        call_indirect (type 16)
        local.set 6
        local.get 1
        i32.load offset=60
        local.set 12
        local.get 6
        i32.wrap_i64
        local.tee 1
        i32.const 1
        i32.shl
        i32.const 2
        i32.add
        call $fn_228
        local.tee 10
        i32.eqz
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 6
          i64.extend32_s
          local.tee 7
          i64.const 0
          i64.le_s
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 7
            i64.const 8
            i64.lt_u
            br_if 0 (;@4;)
            local.get 10
            local.get 12
            i32.sub
            i32.const 16
            i32.lt_u
            br_if 0 (;@4;)
            local.get 7
            local.get 6
            i64.const 7
            i64.and
            local.tee 8
            i64.sub
            local.set 5
            loop  ;; label = @5
              local.get 10
              local.get 4
              i32.wrap_i64
              i32.const 1
              i32.shl
              local.tee 0
              i32.add
              local.get 0
              local.get 12
              i32.add
              v128.load align=2
              v128.store align=2
              local.get 4
              i64.const 8
              i64.add
              local.tee 4
              local.get 5
              i64.ne
              br_if 0 (;@5;)
            end
            local.get 8
            i64.eqz
            br_if 1 (;@3;)
          end
          local.get 6
          local.get 5
          local.tee 4
          i64.sub
          i64.const 3
          i64.and
          local.tee 8
          i64.const 0
          i64.ne
          if  ;; label = @4
            loop  ;; label = @5
              local.get 10
              local.get 4
              i32.wrap_i64
              i32.const 1
              i32.shl
              local.tee 0
              i32.add
              local.get 0
              local.get 12
              i32.add
              i32.load16_u
              i32.store16
              local.get 4
              i64.const 1
              i64.add
              local.set 4
              local.get 9
              i64.const 1
              i64.add
              local.tee 9
              local.get 8
              i64.ne
              br_if 0 (;@5;)
            end
          end
          local.get 5
          local.get 7
          i64.sub
          i64.const -4
          i64.gt_u
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 10
            local.get 4
            i32.wrap_i64
            i32.const 1
            i32.shl
            local.tee 2
            i32.add
            local.get 2
            local.get 12
            i32.add
            i32.load16_u
            i32.store16
            local.get 10
            local.get 2
            i32.const 2
            i32.add
            local.tee 0
            i32.add
            local.get 0
            local.get 12
            i32.add
            i32.load16_u
            i32.store16
            local.get 10
            local.get 2
            i32.const 4
            i32.add
            local.tee 0
            i32.add
            local.get 0
            local.get 12
            i32.add
            i32.load16_u
            i32.store16
            local.get 10
            local.get 2
            i32.const 6
            i32.add
            local.tee 0
            i32.add
            local.get 0
            local.get 12
            i32.add
            i32.load16_u
            i32.store16
            local.get 4
            i64.const 4
            i64.add
            local.tee 4
            local.get 7
            i64.ne
            br_if 0 (;@4;)
          end
        end
        local.get 10
        local.get 1
        i32.const 1
        i32.shl
        i32.add
        i32.const 0
        i32.store16
        local.get 11
        local.get 10
        i32.store offset=60
        local.get 11
        local.get 11
        i32.load offset=8
        i32.const 32
        i32.or
        i32.store offset=8
      end
      local.get 11
      return
    end
    local.get 3
    i32.const 7
    i32.store
    local.get 11)
  ;; Function 9013
  ;; Public source: repTextClose(UText*) | third_party/externals/icu/source/common/utext.cpp | match: exact
  ;; Initial table slot: 3786
  (func $fn_9013 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load8_u offset=8
    i32.const 32
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=60
      local.tee 1
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 0
      i32.const 0
      i32.store offset=60
    end)
  ;; Function 9014
  ;; Public source: unistrTextCopy(UText*, long long, long long, long long, signed char, UErrorCode*) | third_party/externals/icu/source/common/utext.cpp | match: exact
  ;; Initial table slot: 3785
  (func $fn_9014 (type 259) (param i32 i64 i64 i64 i32 i32)
    (local i32 i32 i32 i32 i64)
    local.get 5
    i32.load
    i32.const 0
    i32.le_s
    if  ;; label = @1
      block  ;; label = @2
        local.get 2
        local.get 0
        i32.load offset=60
        local.tee 7
        i32.load offset=8
        local.get 7
        i32.load16_s offset=4
        local.tee 6
        i32.const 5
        i32.shr_s
        local.get 6
        i32.const 0
        i32.lt_s
        select
        i64.extend_i32_s
        local.tee 10
        local.get 2
        local.get 10
        i64.lt_s
        select
        i32.wrap_i64
        i32.const 0
        local.get 2
        i64.const 0
        i64.ge_s
        select
        local.tee 8
        local.get 1
        local.get 10
        local.get 1
        local.get 10
        i64.lt_s
        select
        i32.wrap_i64
        i32.const 0
        local.get 1
        i64.const 0
        i64.ge_s
        select
        local.tee 6
        i32.ge_s
        if  ;; label = @3
          local.get 6
          local.get 3
          local.get 10
          local.get 3
          local.get 10
          i64.lt_s
          select
          i32.wrap_i64
          i32.const 0
          local.get 3
          i64.const 0
          i64.ge_s
          select
          local.tee 9
          i32.ge_s
          br_if 1 (;@2;)
          local.get 8
          local.get 9
          i32.le_s
          br_if 1 (;@2;)
        end
        local.get 5
        i32.const 8
        i32.store
        return
      end
      block  ;; label = @2
        local.get 4
        if  ;; label = @3
          local.get 7
          local.get 6
          local.get 8
          local.get 9
          local.get 7
          i32.load
          i32.load offset=20
          call_indirect (type 6)
          local.get 8
          local.get 6
          local.get 6
          local.get 9
          i32.gt_s
          select
          local.set 5
          block  ;; label = @4
            local.get 8
            local.get 6
            i32.sub
            local.tee 6
            i32.const 2147483647
            i32.ne
            br_if 0 (;@4;)
            local.get 5
            i32.const 0
            i32.gt_s
            br_if 0 (;@4;)
            local.get 7
            i32.const 2
            local.get 7
            i32.load16_u offset=4
            local.tee 6
            i32.const 30
            i32.and
            local.get 6
            i32.const 1
            i32.and
            select
            i32.store16 offset=4
            br 2 (;@2;)
          end
          local.get 7
          local.get 5
          local.get 6
          i32.const 0
          i32.const 0
          i32.const 0
          call $fn_854
          drop
          br 1 (;@2;)
        end
        local.get 7
        local.get 6
        local.get 8
        local.get 9
        local.get 7
        i32.load
        i32.load offset=20
        call_indirect (type 6)
        local.get 6
        local.set 5
      end
      local.get 0
      block (result i32)  ;; label = @2
        i32.const 0
        local.get 7
        i32.load16_u offset=4
        local.tee 6
        i32.const 17
        i32.and
        br_if 0 (;@2;)
        drop
        local.get 7
        i32.const 6
        i32.add
        local.get 6
        i32.const 2
        i32.and
        br_if 0 (;@2;)
        drop
        local.get 7
        i32.load offset=16
      end
      i32.store offset=48
      local.get 4
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load offset=44
        local.get 8
        local.get 5
        i32.sub
        i32.add
        local.tee 6
        i32.store offset=28
        local.get 0
        local.get 6
        i32.store offset=44
        local.get 0
        local.get 6
        i64.extend_i32_s
        i64.store offset=16
      end
      local.get 0
      local.get 9
      local.get 8
      local.get 9
      i32.add
      local.get 5
      i32.sub
      local.tee 0
      local.get 5
      local.get 9
      i32.lt_s
      select
      local.get 0
      local.get 4
      select
      i32.store offset=40
    end)
  ;; Function 9015
  ;; Public source: unistrTextReplace(UText*, long long, long long, char16_t const*, int, UErrorCode*) | third_party/externals/icu/source/common/utext.cpp | match: exact
  ;; Initial table slot: 3784
  (func $fn_9015 (type 71) (param i32 i64 i64 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 9
    global.set 0
    block  ;; label = @1
      local.get 5
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=60
      local.set 7
      block  ;; label = @2
        local.get 3
        br_if 0 (;@2;)
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.const 1
        i32.store
      end
      local.get 1
      local.get 2
      i64.gt_s
      if  ;; label = @2
        local.get 5
        i32.const 8
        i32.store
        br 1 (;@1;)
      end
      local.get 2
      local.get 7
      i32.load offset=8
      local.get 7
      i32.load16_s offset=4
      local.tee 5
      i32.const 5
      i32.shr_s
      local.get 5
      i32.const 0
      i32.lt_s
      select
      local.tee 8
      i64.extend_i32_s
      local.tee 10
      local.get 2
      local.get 10
      i64.lt_s
      select
      i32.wrap_i64
      i32.const 0
      local.get 2
      i64.const 0
      i64.ge_s
      select
      local.set 5
      local.get 8
      local.get 1
      local.get 10
      local.get 1
      local.get 10
      i64.lt_s
      select
      i32.wrap_i64
      i32.const 0
      local.get 1
      i64.const 0
      i64.ge_s
      select
      local.tee 6
      i32.gt_s
      if  ;; label = @2
        local.get 7
        local.get 6
        call $fn_2451
        local.set 6
      end
      local.get 5
      local.get 8
      i32.lt_s
      if  ;; label = @2
        local.get 7
        local.get 5
        call $fn_2451
        local.set 5
      end
      local.get 7
      local.get 6
      local.get 5
      local.get 6
      i32.sub
      local.get 3
      i32.const 0
      local.get 4
      call $fn_854
      drop
      local.get 9
      local.get 3
      i32.store offset=12
      local.get 7
      i32.load offset=8
      local.get 7
      i32.load16_u offset=4
      local.tee 6
      i32.extend16_s
      local.tee 4
      i32.const 5
      i32.shr_s
      local.get 4
      i32.const 0
      i32.lt_s
      select
      local.set 3
      block (result i32)  ;; label = @2
        i32.const 0
        local.get 6
        i32.const 17
        i32.and
        br_if 0 (;@2;)
        drop
        local.get 7
        i32.const 6
        i32.add
        local.get 4
        i32.const 2
        i32.and
        br_if 0 (;@2;)
        drop
        local.get 7
        i32.load offset=16
      end
      local.set 4
      local.get 0
      local.get 3
      i32.store offset=44
      local.get 0
      local.get 4
      i32.store offset=48
      local.get 0
      local.get 3
      i32.store offset=28
      local.get 0
      local.get 3
      i64.extend_i32_s
      i64.store offset=16
      local.get 0
      local.get 3
      local.get 8
      i32.sub
      local.tee 6
      local.get 5
      i32.add
      i32.store offset=40
    end
    local.get 9
    i32.const 16
    i32.add
    global.set 0
    local.get 6)
  ;; Function 9016
  ;; Initial table slot: 3783
  (func $fn_9016 (type 71) (param i32 i64 i64 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 11
    global.set 0
    block  ;; label = @1
      local.get 5
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=60
      local.tee 6
      i32.load16_s offset=4
      local.set 7
      local.get 6
      i32.load offset=8
      block  ;; label = @2
        local.get 4
        i32.const 0
        i32.ge_s
        if  ;; label = @3
          local.get 3
          br_if 1 (;@2;)
          local.get 4
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 5
        i32.const 1
        i32.store
      end
      local.get 1
      local.get 2
      i64.le_s
      local.get 1
      i64.const 0
      i64.ge_s
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 5
        i32.const 8
        i32.store
        i32.const 0
        local.set 8
        br 1 (;@1;)
      end
      local.get 7
      i32.const 5
      i32.shr_s
      local.get 7
      i32.const 0
      i32.lt_s
      select
      local.tee 8
      local.set 7
      local.get 8
      i64.extend_i32_s
      local.tee 13
      local.get 1
      i64.gt_s
      if  ;; label = @2
        local.get 6
        local.get 1
        i32.wrap_i64
        call $fn_2451
        local.set 7
      end
      local.get 2
      local.get 13
      i64.lt_s
      if (result i32)  ;; label = @2
        local.get 6
        local.get 2
        i32.wrap_i64
        call $fn_2451
      else
        local.get 8
      end
      local.get 7
      i32.sub
      local.set 8
      block  ;; label = @2
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 8
        local.get 4
        local.get 4
        local.get 8
        i32.gt_s
        select
        local.set 9
        block  ;; label = @3
          local.get 3
          local.get 6
          i32.const 6
          i32.add
          local.get 6
          i32.load offset=16
          local.get 6
          i32.load16_u offset=4
          local.tee 10
          i32.const 2
          i32.and
          select
          local.get 7
          local.get 6
          i32.load offset=8
          local.get 10
          i32.extend16_s
          local.tee 6
          i32.const 5
          i32.shr_s
          local.get 6
          i32.const 0
          i32.lt_s
          select
          local.tee 6
          local.get 6
          local.get 7
          i32.gt_s
          select
          i32.const 0
          local.get 7
          i32.const 0
          i32.ge_s
          select
          local.tee 10
          i32.const 1
          i32.shl
          i32.add
          local.tee 12
          i32.eq
          br_if 0 (;@3;)
          local.get 9
          local.get 6
          local.get 10
          i32.sub
          local.tee 6
          local.get 6
          local.get 9
          i32.gt_s
          select
          i32.const 0
          local.get 9
          i32.const 0
          i32.ge_s
          select
          local.tee 6
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 6
          i32.const 1
          i32.shl
          local.tee 6
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          local.get 12
          local.get 6
          memory.copy
        end
        local.get 11
        local.get 3
        i32.store offset=12
        local.get 7
        local.get 9
        i32.add
        local.set 7
      end
      local.get 0
      local.get 7
      i32.store offset=40
      local.get 3
      local.get 4
      local.get 8
      local.get 5
      call $fn_781
      drop
    end
    local.get 11
    i32.const 16
    i32.add
    global.set 0
    local.get 8)
  ;; Function 9017
  ;; Public source: unistrTextAccess(UText*, long long, signed char) | third_party/externals/icu/source/common/utext.cpp | match: exact
  ;; Initial table slot: 3782
  (func $fn_9017 (type 35) (param i32 i64 i32) (result i32)
    (local i64 i64 i32)
    local.get 0
    i32.load offset=44
    local.tee 5
    i64.extend_i32_s
    local.set 4
    block (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i64.const 0
          i64.lt_s
          br_if 0 (;@3;)
          local.get 4
          local.get 1
          local.tee 3
          i64.ge_s
          br_if 0 (;@3;)
          local.get 0
          local.get 5
          i32.store offset=40
          local.get 2
          i32.eqz
          local.set 5
          local.get 4
          local.set 3
          br 1 (;@2;)
        end
        local.get 0
        local.get 3
        i64.store32 offset=40
        local.get 2
        i32.eqz
        local.tee 0
        local.set 5
        local.get 0
        br_if 0 (;@2;)
        i32.const 1
        local.get 3
        local.get 4
        i64.lt_s
        br_if 1 (;@1;)
        drop
      end
      local.get 5
      local.get 3
      i64.const 0
      i64.gt_s
      i32.and
    end)
  ;; Function 9018
  ;; Public source: unistrTextLength(UText*) | third_party/externals/icu/source/common/utext.cpp | match: exact
  ;; Initial table slot: 3781
  (func $fn_9018 (type 16) (param i32) (result i64)
    local.get 0
    i32.load offset=60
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
    i64.extend_i32_s)
  ;; Function 9019
  ;; Public source: unistrTextClone(UText*, UText const*, signed char, UErrorCode*) | third_party/externals/icu/source/common/utext.cpp | match: exact
  ;; Initial table slot: 3780
  (func $fn_9019 (type 8) (param i32 i32 i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 3
    call $fn_3258
    local.set 0
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=60
      local.set 2
      i32.const 64
      call $fn_228
      local.tee 1
      if  ;; label = @2
        local.get 1
        local.get 2
        call $fn_622
        drop
      end
      local.get 0
      local.get 1
      i32.store offset=60
      local.get 0
      local.get 0
      i32.load offset=8
      i32.const 40
      i32.or
      i32.store offset=8
    end
    local.get 0)
  ;; Function 9020
  ;; Public source: void (anonymous namespace)::downsample_2_1<(anonymous namespace)::ColorTypeFilter_8>(void*, void const*, unsigned long, int) | src/core/SkMipmapHQDownSampler.cpp | match: exact
  ;; Initial table slot: 109
  (func $fn_9020 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 v128 v128 v128)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 16
          i32.lt_u
          br_if 0 (;@3;)
          local.get 1
          local.get 0
          local.get 3
          i32.add
          i32.lt_u
          local.get 1
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          local.get 0
          i32.gt_u
          i32.and
          br_if 0 (;@3;)
          local.get 1
          local.get 3
          i32.const 2147483632
          i32.and
          local.tee 5
          i32.const 1
          i32.shl
          i32.add
          local.set 4
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 0
            local.get 2
            i32.add
            local.get 1
            local.get 2
            i32.const 1
            i32.shl
            i32.add
            local.tee 7
            v128.load align=1
            local.tee 8
            local.get 7
            v128.load offset=16 align=1
            local.tee 9
            i8x16.shuffle 1 3 5 7 9 11 13 15 17 19 21 23 25 27 29 31
            local.tee 10
            local.get 8
            local.get 9
            i8x16.shuffle 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30
            local.tee 8
            v128.and
            local.get 10
            local.get 8
            v128.xor
            i32.const 1
            i8x16.shr_u
            i8x16.add
            v128.store align=1
            local.get 2
            i32.const 16
            i32.add
            local.tee 2
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          local.get 5
          i32.eq
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 1
        local.set 4
      end
      block  ;; label = @2
        local.get 3
        i32.const 3
        i32.and
        local.tee 1
        i32.eqz
        if  ;; label = @3
          local.get 5
          local.set 2
          br 1 (;@2;)
        end
        local.get 5
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.add
          local.get 4
          i32.load8_u offset=1
          local.get 4
          i32.load8_u
          i32.add
          i32.const 1
          i32.shr_u
          i32.store8
          local.get 2
          i32.const 1
          i32.add
          local.set 2
          local.get 4
          i32.const 2
          i32.add
          local.set 4
          local.get 6
          i32.const 1
          i32.add
          local.tee 6
          local.get 1
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 5
      local.get 3
      i32.sub
      i32.const -4
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.const 3
      i32.add
      local.set 1
      local.get 0
      i32.const 2
      i32.add
      local.set 5
      local.get 0
      i32.const 1
      i32.add
      local.set 6
      loop  ;; label = @2
        local.get 0
        local.get 2
        i32.add
        local.get 4
        i32.load8_u offset=1
        local.get 4
        i32.load8_u
        i32.add
        i32.const 1
        i32.shr_u
        i32.store8
        local.get 2
        local.get 6
        i32.add
        local.get 4
        i32.load8_u offset=3
        local.get 4
        i32.load8_u offset=2
        i32.add
        i32.const 1
        i32.shr_u
        i32.store8
        local.get 2
        local.get 5
        i32.add
        local.get 4
        i32.load8_u offset=5
        local.get 4
        i32.load8_u offset=4
        i32.add
        i32.const 1
        i32.shr_u
        i32.store8
        local.get 1
        local.get 2
        i32.add
        local.get 4
        i32.load8_u offset=7
        local.get 4
        i32.load8_u offset=6
        i32.add
        i32.const 1
        i32.shr_u
        i32.store8
        local.get 4
        i32.const 8
        i32.add
        local.set 4
        local.get 2
        i32.const 4
        i32.add
        local.tee 2
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 9021
  ;; Public source: utf8TextMapIndexToUTF16(UText const*, long long) | third_party/externals/icu/source/common/utext.cpp | match: exact
  ;; Initial table slot: 3778
  (func $fn_9021 (type 72) (param i32 i64) (result i32)
    local.get 0
    i32.load offset=64
    local.tee 0
    local.get 1
    i32.wrap_i64
    local.get 0
    i32.load offset=20
    i32.sub
    i32.add
    i32.load8_u offset=132
    local.get 0
    i32.load offset=8
    i32.sub)
  ;; Function 9022
  ;; Public source: utf8TextMapOffsetToNative(UText const*) | third_party/externals/icu/source/common/utext.cpp | match: exact
  ;; Initial table slot: 3777
  (func $fn_9022 (type 16) (param i32) (result i64)
    (local i32)
    local.get 0
    i32.load offset=64
    local.tee 1
    i32.load offset=20
    local.get 1
    local.get 1
    i32.load offset=8
    local.get 0
    i32.load offset=40
    i32.add
    i32.add
    i32.load8_u offset=96
    i32.add
    i64.extend_i32_s)
  ;; Function 9023
  ;; Public source: utf8TextExtract(UText*, long long, long long, char16_t*, int, UErrorCode*) | third_party/externals/icu/source/common/utext.cpp | match: exact
  ;; Initial table slot: 3776
  (func $fn_9023 (type 71) (param i32 i64 i64 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 11
    global.set 0
    block  ;; label = @1
      local.get 5
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 4
        i32.const 0
        i32.ge_s
        if  ;; label = @3
          local.get 3
          br_if 1 (;@2;)
          local.get 4
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 5
        i32.const 1
        i32.store
        br 1 (;@1;)
      end
      local.get 1
      local.get 0
      i64.load32_s offset=88
      local.tee 15
      local.get 1
      local.get 15
      i64.lt_s
      select
      i32.wrap_i64
      i32.const 0
      local.get 1
      i64.const 0
      i64.ge_s
      select
      local.tee 8
      local.get 2
      local.get 15
      local.get 2
      local.get 15
      i64.lt_s
      select
      i32.wrap_i64
      i32.const 0
      local.get 2
      i64.const 0
      i64.ge_s
      select
      local.tee 9
      i32.gt_s
      if  ;; label = @2
        local.get 5
        i32.const 8
        i32.store
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=60
      local.set 10
      block  ;; label = @2
        local.get 0
        i64.load offset=16
        local.tee 1
        local.get 8
        i64.extend_i32_s
        i64.le_s
        if  ;; label = @3
          local.get 8
          local.set 7
          br 1 (;@2;)
        end
        local.get 8
        local.get 10
        i32.add
        i32.load8_s
        local.tee 7
        i32.const 0
        i32.ge_s
        if  ;; label = @3
          local.get 8
          local.set 7
          br 1 (;@2;)
        end
        local.get 7
        i32.const 62
        i32.add
        i32.const 255
        i32.and
        i32.const 51
        i32.lt_u
        if  ;; label = @3
          local.get 8
          local.set 7
          br 1 (;@2;)
        end
        local.get 8
        i32.eqz
        if  ;; label = @3
          local.get 8
          local.set 7
          br 1 (;@2;)
        end
        local.get 10
        local.get 8
        i32.const 1
        i32.sub
        local.tee 7
        i32.add
        i32.load8_s
        local.tee 6
        i32.const 0
        i32.ge_s
        br_if 0 (;@2;)
        local.get 6
        i32.const 62
        i32.add
        i32.const 255
        i32.and
        i32.const 51
        i32.lt_u
        br_if 0 (;@2;)
        local.get 7
        i32.eqz
        br_if 0 (;@2;)
        local.get 10
        local.get 8
        i32.const 2
        i32.sub
        local.tee 7
        i32.add
        i32.load8_s
        local.tee 6
        i32.const 0
        i32.ge_s
        br_if 0 (;@2;)
        local.get 7
        local.get 8
        i32.const 3
        i32.sub
        local.get 7
        local.get 7
        select
        local.get 6
        i32.const 62
        i32.add
        i32.const 255
        i32.and
        i32.const 51
        i32.lt_u
        select
        local.set 7
      end
      block  ;; label = @2
        local.get 9
        i64.extend_i32_s
        local.get 1
        i64.ge_s
        if  ;; label = @3
          local.get 9
          local.set 8
          br 1 (;@2;)
        end
        local.get 9
        local.get 10
        i32.add
        i32.load8_s
        local.tee 8
        i32.const 0
        i32.ge_s
        if  ;; label = @3
          local.get 9
          local.set 8
          br 1 (;@2;)
        end
        local.get 8
        i32.const 62
        i32.add
        i32.const 255
        i32.and
        i32.const 51
        i32.lt_u
        if  ;; label = @3
          local.get 9
          local.set 8
          br 1 (;@2;)
        end
        local.get 9
        i32.eqz
        if  ;; label = @3
          local.get 9
          local.set 8
          br 1 (;@2;)
        end
        local.get 10
        local.get 9
        i32.const 1
        i32.sub
        local.tee 8
        i32.add
        i32.load8_s
        local.tee 6
        i32.const 0
        i32.ge_s
        br_if 0 (;@2;)
        local.get 6
        i32.const 62
        i32.add
        i32.const 255
        i32.and
        i32.const 51
        i32.lt_u
        br_if 0 (;@2;)
        local.get 8
        i32.eqz
        br_if 0 (;@2;)
        local.get 10
        local.get 9
        i32.const 2
        i32.sub
        local.tee 8
        i32.add
        i32.load8_s
        local.tee 6
        i32.const 0
        i32.ge_s
        br_if 0 (;@2;)
        local.get 8
        local.get 9
        i32.const 3
        i32.sub
        local.get 8
        local.get 8
        select
        local.get 6
        i32.const 62
        i32.add
        i32.const 255
        i32.and
        i32.const 51
        i32.lt_u
        select
        local.set 8
      end
      i32.const 0
      local.set 6
      local.get 11
      i32.const 0
      i32.store offset=12
      local.get 7
      local.get 10
      i32.add
      local.set 13
      block  ;; label = @2
        block  ;; label = @3
          local.get 8
          local.get 7
          i32.sub
          local.tee 12
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 3
          local.get 3
          local.get 4
          i32.const 1
          i32.shl
          i32.add
          i32.const 0
          local.get 3
          select
          local.tee 14
          i32.ge_u
          br_if 0 (;@3;)
          local.get 3
          local.set 7
          loop  ;; label = @4
            local.get 11
            local.get 6
            i32.const 1
            i32.add
            i32.store offset=12
            block (result i32)  ;; label = @5
              local.get 6
              local.get 13
              i32.add
              i32.load8_u
              local.tee 9
              i32.extend8_s
              local.tee 6
              i32.const 0
              i32.ge_s
              if  ;; label = @6
                local.get 7
                local.get 6
                i32.store16
                local.get 7
                i32.const 2
                i32.add
                br 1 (;@5;)
              end
              local.get 13
              local.get 11
              i32.const 12
              i32.add
              local.get 12
              local.get 9
              i32.const -3
              call $fn_1490
              local.tee 6
              i32.const 65535
              i32.le_u
              if  ;; label = @6
                local.get 7
                local.get 6
                i32.store16
                local.get 7
                i32.const 2
                i32.add
                br 1 (;@5;)
              end
              local.get 7
              local.get 6
              i32.const 10
              i32.shr_u
              i32.const 10304
              i32.sub
              i32.store16
              local.get 14
              local.get 7
              i32.const 2
              i32.add
              local.tee 9
              i32.le_u
              if  ;; label = @6
                i32.const 1
                local.set 10
                local.get 11
                i32.load offset=12
                local.set 6
                local.get 9
                local.set 7
                br 4 (;@2;)
              end
              local.get 7
              local.get 6
              i32.const 1023
              i32.and
              i32.const 56320
              i32.or
              i32.store16 offset=2
              local.get 7
              i32.const 4
              i32.add
            end
            local.set 7
            i32.const 0
            local.set 10
            local.get 11
            i32.load offset=12
            local.tee 6
            local.get 12
            i32.ge_s
            br_if 2 (;@2;)
            local.get 7
            local.get 14
            i32.lt_u
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        i32.const 0
        local.set 10
        local.get 3
        local.set 7
      end
      local.get 6
      local.get 12
      i32.lt_s
      if  ;; label = @2
        loop  ;; label = @3
          local.get 11
          local.get 6
          i32.const 1
          i32.add
          local.tee 9
          i32.store offset=12
          local.get 12
          block (result i32)  ;; label = @4
            local.get 6
            local.get 13
            i32.add
            i32.load8_s
            local.tee 6
            i32.const 0
            i32.ge_s
            if  ;; label = @5
              local.get 10
              i32.const 1
              i32.add
              local.set 10
              local.get 9
              br 1 (;@4;)
            end
            i32.const 1
            i32.const 2
            local.get 13
            local.get 11
            i32.const 12
            i32.add
            local.get 12
            local.get 6
            i32.const 255
            i32.and
            i32.const -3
            call $fn_1490
            i32.const 65536
            i32.lt_u
            select
            local.get 10
            i32.add
            local.set 10
            local.get 11
            i32.load offset=12
          end
          local.tee 6
          i32.gt_s
          br_if 0 (;@3;)
        end
      end
      local.get 3
      local.get 4
      local.get 10
      local.get 7
      local.get 3
      i32.sub
      i32.const 1
      i32.shr_s
      i32.add
      local.tee 6
      local.get 5
      call $fn_781
      drop
      local.get 0
      local.get 8
      i64.extend_i32_s
      i32.const 1
      call $fn_5056
      drop
    end
    local.get 11
    i32.const 16
    i32.add
    global.set 0
    local.get 6)
  ;; Function 9024
  ;; Public source: utf8TextLength(UText*) | third_party/externals/icu/source/common/utext.cpp | match: exact
  ;; Initial table slot: 3774
  (func $fn_9024 (type 16) (param i32) (result i64)
    (local i32)
    local.get 0
    i32.load offset=88
    local.tee 1
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load offset=92
      local.tee 1
      local.get 0
      i32.load offset=60
      i32.add
      call $fn_218
      local.get 1
      i32.add
      local.tee 1
      i32.store offset=88
      local.get 0
      local.get 0
      i32.load offset=8
      i32.const -3
      i32.and
      i32.store offset=8
    end
    local.get 1
    i64.extend_i32_s)
  ;; Function 9025
  ;; Public source: utf8TextClone(UText*, UText const*, signed char, UErrorCode*) | third_party/externals/icu/source/common/utext.cpp | match: exact
  ;; Initial table slot: 3773
  (func $fn_9025 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32)
    local.get 0
    local.get 1
    local.get 3
    call $fn_3258
    local.set 0
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load offset=52
      i32.load offset=20
      call_indirect (type 16)
      i32.wrap_i64
      i32.const 1
      i32.add
      local.tee 2
      call $fn_228
      local.tee 4
      i32.eqz
      if  ;; label = @2
        local.get 3
        i32.const 7
        i32.store
        local.get 0
        return
      end
      local.get 2
      if  ;; label = @2
        local.get 4
        local.get 1
        i32.load offset=60
        local.get 2
        memory.copy
      end
      local.get 0
      local.get 4
      i32.store offset=60
      local.get 0
      local.get 0
      i32.load offset=8
      i32.const 32
      i32.or
      i32.store offset=8
    end
    local.get 0)
  ;; Function 9026
  ;; Public source: utext_openUTF8 | third_party/externals/icu/source/common/utext.cpp | match: exact
  ;; Initial table slot: 4369
  (func $fn_9026 (type 68) (param i32 i32 i64 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 3
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 2
        i64.const 2147483648
        i64.sub
        i64.const -2147483649
        i64.ge_u
        if  ;; label = @3
          local.get 1
          i32.const 364280
          local.get 1
          local.get 2
          i64.eqz
          select
          local.get 1
          select
          local.tee 1
          br_if 1 (;@2;)
        end
        local.get 3
        i32.const 1
        i32.store
        i32.const 0
        return
      end
      local.get 0
      i32.const 480
      local.get 3
      call $fn_1485
      local.set 4
      local.get 3
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 4
      local.get 1
      i32.store offset=60
      local.get 4
      local.get 2
      i32.wrap_i64
      local.tee 0
      i32.store offset=92
      local.get 4
      local.get 0
      i32.store offset=88
      local.get 4
      i32.const 943588
      i32.store offset=52
      local.get 2
      i64.const 0
      i64.lt_s
      if  ;; label = @2
        local.get 4
        i32.const 0
        i32.store offset=92
        local.get 4
        local.get 4
        i32.load offset=8
        i32.const 2
        i32.or
        i32.store offset=8
      end
      local.get 4
      local.get 4
      i32.load offset=56
      local.tee 0
      i32.store offset=64
      local.get 4
      local.get 0
      i32.const 240
      i32.add
      i32.store offset=68
    end
    local.get 4)
  ;; Function 9027
  ;; Public source: void (anonymous namespace)::downsample_2_2<(anonymous namespace)::ColorTypeFilter_8>(void*, void const*, unsigned long, int) | src/core/SkMipmapHQDownSampler.cpp | match: exact
  ;; Initial table slot: 108
  (func $fn_9027 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 v128)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.add
      local.set 6
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 16
          i32.lt_u
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          local.tee 4
          local.get 2
          i32.add
          i32.lt_u
          local.get 6
          local.get 0
          local.get 3
          i32.add
          local.tee 2
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 0
          local.get 4
          i32.lt_u
          local.get 1
          local.get 2
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 6
          local.get 3
          i32.const 2147483632
          i32.and
          local.tee 5
          i32.const 1
          i32.shl
          local.tee 2
          i32.add
          local.set 4
          local.get 1
          local.get 2
          i32.add
          local.set 2
          loop  ;; label = @4
            local.get 0
            local.get 7
            i32.add
            local.get 1
            local.get 7
            i32.const 1
            i32.shl
            local.tee 8
            i32.add
            local.tee 9
            v128.load align=1
            local.tee 10
            local.get 10
            i8x16.shuffle 1 3 5 7 9 11 13 15 0 0 0 0 0 0 0 0
            i16x8.extend_low_i8x16_u
            local.get 10
            local.get 10
            i8x16.shuffle 0 2 4 6 8 10 12 14 0 0 0 0 0 0 0 0
            i16x8.extend_low_i8x16_u
            i16x8.add
            local.get 6
            local.get 8
            i32.add
            local.tee 8
            v128.load align=1
            local.tee 10
            local.get 10
            i8x16.shuffle 0 2 4 6 8 10 12 14 0 0 0 0 0 0 0 0
            i16x8.extend_low_i8x16_u
            i16x8.add
            local.get 10
            local.get 10
            i8x16.shuffle 1 3 5 7 9 11 13 15 0 0 0 0 0 0 0 0
            i16x8.extend_low_i8x16_u
            i16x8.add
            i32.const 2
            i16x8.shr_u
            v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
            v128.and
            local.get 9
            v128.load offset=16 align=1
            local.tee 10
            v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
            i8x16.shuffle 1 3 5 7 9 11 13 15 0 0 0 0 0 0 0 0
            i16x8.extend_low_i8x16_u
            local.get 10
            v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
            i8x16.shuffle 0 2 4 6 8 10 12 14 0 0 0 0 0 0 0 0
            i16x8.extend_low_i8x16_u
            i16x8.add
            local.get 8
            v128.load offset=16 align=1
            local.tee 10
            v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
            i8x16.shuffle 0 2 4 6 8 10 12 14 0 0 0 0 0 0 0 0
            i16x8.extend_low_i8x16_u
            i16x8.add
            local.get 10
            v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
            i8x16.shuffle 1 3 5 7 9 11 13 15 0 0 0 0 0 0 0 0
            i16x8.extend_low_i8x16_u
            i16x8.add
            i32.const 2
            i16x8.shr_u
            v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
            v128.and
            i8x16.narrow_i16x8_u
            v128.store align=1
            local.get 7
            i32.const 16
            i32.add
            local.tee 7
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          local.get 5
          i32.eq
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 1
        local.set 2
        local.get 6
        local.set 4
      end
      local.get 5
      i32.const 1
      i32.or
      local.set 1
      local.get 3
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        local.get 5
        i32.add
        local.get 4
        i32.load8_u offset=1
        local.get 4
        i32.load8_u
        local.get 2
        i32.load8_u offset=1
        local.get 2
        i32.load8_u
        i32.add
        i32.add
        i32.add
        i32.const 2
        i32.shr_u
        i32.store8
        local.get 4
        i32.const 2
        i32.add
        local.set 4
        local.get 1
        local.set 5
        local.get 2
        i32.const 2
        i32.add
        local.set 2
      end
      local.get 1
      local.get 3
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.add
      local.set 1
      loop  ;; label = @2
        local.get 0
        local.get 5
        i32.add
        local.get 4
        i32.load8_u offset=1
        local.get 4
        i32.load8_u
        local.get 2
        i32.load8_u offset=1
        local.get 2
        i32.load8_u
        i32.add
        i32.add
        i32.add
        i32.const 2
        i32.shr_u
        i32.store8
        local.get 1
        local.get 5
        i32.add
        local.get 4
        i32.load8_u offset=3
        local.get 4
        i32.load8_u offset=2
        local.get 2
        i32.load8_u offset=3
        local.get 2
        i32.load8_u offset=2
        i32.add
        i32.add
        i32.add
        i32.const 2
        i32.shr_u
        i32.store8
        local.get 4
        i32.const 4
        i32.add
        local.set 4
        local.get 2
        i32.const 4
        i32.add
        local.set 2
        local.get 5
        i32.const 2
        i32.add
        local.tee 5
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 9028
  ;; Public source: void (anonymous namespace)::downsample_2_3<(anonymous namespace)::ColorTypeFilter_8>(void*, void const*, unsigned long, int) | src/core/SkMipmapHQDownSampler.cpp | match: exact
  ;; Initial table slot: 107
  (func $fn_9028 (type 6) (param i32 i32 i32 i32)
    (local v128 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.add
      local.tee 8
      local.get 2
      i32.add
      local.set 9
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 16
          i32.lt_u
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          local.get 2
          local.get 3
          i32.add
          i32.const 1
          i32.shl
          i32.add
          i32.lt_u
          local.get 9
          local.get 0
          local.get 3
          i32.add
          local.tee 5
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          local.get 1
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          local.tee 2
          i32.add
          i32.lt_u
          local.get 5
          local.get 8
          i32.gt_u
          i32.and
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          i32.lt_u
          local.get 1
          local.get 5
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 8
          local.get 3
          i32.const 2147483632
          i32.and
          local.tee 6
          i32.const 1
          i32.shl
          local.tee 2
          i32.add
          local.set 7
          local.get 2
          local.get 9
          i32.add
          local.set 5
          local.get 1
          local.get 2
          i32.add
          local.set 2
          loop  ;; label = @4
            local.get 0
            local.get 10
            i32.add
            local.get 1
            local.get 10
            i32.const 1
            i32.shl
            local.tee 11
            i32.add
            local.tee 12
            v128.load align=1
            local.tee 4
            local.get 4
            i8x16.shuffle 1 3 5 7 9 11 13 15 0 0 0 0 0 0 0 0
            i16x8.extend_low_i8x16_u
            local.get 4
            local.get 4
            i8x16.shuffle 0 2 4 6 8 10 12 14 0 0 0 0 0 0 0 0
            i16x8.extend_low_i8x16_u
            i16x8.add
            local.get 9
            local.get 11
            i32.add
            local.tee 13
            v128.load align=1
            local.tee 4
            local.get 4
            i8x16.shuffle 0 2 4 6 8 10 12 14 0 0 0 0 0 0 0 0
            i16x8.extend_low_i8x16_u
            i16x8.add
            local.get 4
            local.get 4
            i8x16.shuffle 1 3 5 7 9 11 13 15 0 0 0 0 0 0 0 0
            i16x8.extend_low_i8x16_u
            i16x8.add
            local.get 8
            local.get 11
            i32.add
            local.tee 11
            v128.load align=1
            local.tee 4
            local.get 4
            i8x16.shuffle 1 3 5 7 9 11 13 15 0 0 0 0 0 0 0 0
            i16x8.extend_low_i8x16_u
            local.get 4
            local.get 4
            i8x16.shuffle 0 2 4 6 8 10 12 14 0 0 0 0 0 0 0 0
            i16x8.extend_low_i8x16_u
            i16x8.add
            i32.const 1
            i16x8.shl
            i16x8.add
            i32.const 3
            i16x8.shr_u
            v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
            v128.and
            local.get 12
            v128.load offset=16 align=1
            local.tee 4
            v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
            i8x16.shuffle 1 3 5 7 9 11 13 15 0 0 0 0 0 0 0 0
            i16x8.extend_low_i8x16_u
            local.get 4
            v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
            i8x16.shuffle 0 2 4 6 8 10 12 14 0 0 0 0 0 0 0 0
            i16x8.extend_low_i8x16_u
            i16x8.add
            local.get 13
            v128.load offset=16 align=1
            local.tee 4
            v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
            i8x16.shuffle 0 2 4 6 8 10 12 14 0 0 0 0 0 0 0 0
            i16x8.extend_low_i8x16_u
            i16x8.add
            local.get 4
            v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
            i8x16.shuffle 1 3 5 7 9 11 13 15 0 0 0 0 0 0 0 0
            i16x8.extend_low_i8x16_u
            i16x8.add
            local.get 11
            v128.load offset=16 align=1
            local.tee 4
            v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
            i8x16.shuffle 1 3 5 7 9 11 13 15 0 0 0 0 0 0 0 0
            i16x8.extend_low_i8x16_u
            local.get 4
            v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
            i8x16.shuffle 0 2 4 6 8 10 12 14 0 0 0 0 0 0 0 0
            i16x8.extend_low_i8x16_u
            i16x8.add
            i32.const 1
            i16x8.shl
            i16x8.add
            i32.const 3
            i16x8.shr_u
            v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
            v128.and
            i8x16.narrow_i16x8_u
            v128.store align=1
            local.get 10
            i32.const 16
            i32.add
            local.tee 10
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          local.get 6
          i32.eq
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 1
        local.set 2
        local.get 9
        local.set 5
        local.get 8
        local.set 7
      end
      loop  ;; label = @2
        local.get 0
        local.get 6
        i32.add
        local.get 5
        i32.load8_u offset=1
        local.get 5
        i32.load8_u
        local.get 2
        i32.load8_u offset=1
        local.get 2
        i32.load8_u
        i32.add
        i32.add
        i32.add
        local.get 7
        i32.load8_u offset=1
        local.get 7
        i32.load8_u
        i32.add
        i32.const 1
        i32.shl
        i32.add
        i32.const 3
        i32.shr_u
        i32.store8
        local.get 5
        i32.const 2
        i32.add
        local.set 5
        local.get 7
        i32.const 2
        i32.add
        local.set 7
        local.get 2
        i32.const 2
        i32.add
        local.set 2
        local.get 6
        i32.const 1
        i32.add
        local.tee 6
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 9029
  ;; Public source: uhash_compareUnicodeString | third_party/externals/icu/source/common/unistr.cpp | match: exact
  ;; Initial table slot: 3849
  (func $fn_9029 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load
    local.tee 2
    local.get 1
    i32.load
    local.tee 0
    i32.eq
    if  ;; label = @1
      i32.const 1
      return
    end
    i32.const 0
    local.set 1
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load16_u offset=4
      local.tee 3
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        i32.load8_u offset=4
        i32.const 1
        i32.and
        return
      end
      local.get 0
      i32.load16_u offset=4
      local.tee 4
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=8
      local.get 3
      i32.extend16_s
      local.tee 3
      i32.const 5
      i32.shr_s
      local.get 3
      i32.const 0
      i32.lt_s
      select
      local.tee 5
      local.get 0
      i32.load offset=8
      local.get 4
      i32.extend16_s
      local.tee 4
      i32.const 5
      i32.shr_s
      local.get 4
      i32.const 0
      i32.lt_s
      select
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.const 6
      i32.add
      local.get 2
      i32.load offset=16
      local.get 3
      i32.const 2
      i32.and
      select
      local.get 0
      i32.const 6
      i32.add
      local.get 0
      i32.load offset=16
      local.get 4
      i32.const 2
      i32.and
      select
      local.get 5
      i32.const 1
      i32.shl
      call $fn_219
      i32.eqz
      local.set 1
    end
    local.get 1)
  ;; Function 9030
  ;; Public source: uhash_hashUnicodeString | third_party/externals/icu/source/common/unistr.cpp | match: exact
  ;; Initial table slot: 4091
  (func $fn_9030 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load
    local.tee 0
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    i32.const 1
    local.get 0
    i32.const 6
    i32.add
    local.get 0
    i32.load offset=16
    local.get 0
    i32.load16_s offset=4
    local.tee 1
    i32.const 2
    i32.and
    select
    local.get 0
    i32.load offset=8
    local.get 1
    i32.const 5
    i32.shr_s
    local.get 1
    i32.const 0
    i32.lt_s
    select
    call $fn_2455
    local.tee 0
    local.get 0
    i32.const 1
    i32.le_u
    select)
  ;; Function 9031
  ;; Public source: icu::UnicodeString::copy(int, int, int) | third_party/externals/icu/source/common/unistr.cpp | match: exact
  ;; Initial table slot: 3767
  (func $fn_9031 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      local.get 2
      i32.ge_s
      br_if 0 (;@1;)
      local.get 2
      local.get 1
      i32.sub
      local.tee 8
      i32.const 1
      i32.shl
      call $fn_228
      local.tee 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load16_s offset=4
      local.set 4
      local.get 1
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 1
        local.get 0
        i32.load offset=8
        local.get 4
        i32.const 5
        i32.shr_s
        local.get 4
        i32.const 0
        i32.lt_s
        select
        local.tee 5
        local.get 1
        local.get 5
        i32.lt_s
        select
        local.set 5
      end
      block (result i32)  ;; label = @2
        local.get 2
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 4
          i32.const 5
          i32.shr_s
          local.set 1
          local.get 0
          i32.load offset=8
          local.set 7
          i32.const 0
          br 1 (;@2;)
        end
        local.get 2
        local.get 0
        i32.load offset=8
        local.tee 7
        local.get 4
        i32.const 5
        i32.shr_s
        local.tee 1
        local.get 4
        i32.const 0
        i32.lt_s
        select
        local.tee 9
        local.get 2
        local.get 9
        i32.lt_s
        select
      end
      local.set 2
      block  ;; label = @2
        local.get 5
        local.get 7
        local.get 1
        local.get 4
        i32.const 0
        i32.lt_s
        select
        local.tee 1
        local.get 1
        local.get 5
        i32.gt_s
        select
        i32.const 0
        local.get 5
        i32.const 0
        i32.ge_s
        select
        local.tee 7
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
        local.tee 4
        local.get 6
        i32.eq
        br_if 0 (;@2;)
        local.get 2
        local.get 5
        i32.sub
        local.tee 2
        local.get 1
        local.get 7
        i32.sub
        local.tee 1
        local.get 1
        local.get 2
        i32.gt_s
        select
        i32.const 0
        local.get 2
        i32.const 0
        i32.ge_s
        select
        local.tee 1
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 1
        i32.const 1
        i32.shl
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 6
        local.get 4
        local.get 1
        memory.copy
      end
      local.get 0
      local.get 3
      i32.const 0
      local.get 6
      i32.const 0
      local.get 8
      call $fn_854
      drop
      local.get 6
      call $fn_214
    end)
  ;; Function 9032
  ;; Public source: icu::UnicodeString::handleReplaceBetween(int, int, icu::UnicodeString const&) | third_party/externals/icu/source/common/unistr.cpp | match: exact
  ;; Initial table slot: 3766
  (func $fn_9032 (type 6) (param i32 i32 i32 i32)
    local.get 0
    local.get 1
    local.get 2
    local.get 1
    i32.sub
    local.get 3
    i32.const 6
    i32.add
    local.get 3
    i32.load offset=16
    local.get 3
    i32.load16_u offset=4
    local.tee 0
    i32.const 2
    i32.and
    select
    local.get 3
    i32.load offset=8
    local.get 0
    i32.extend16_s
    local.tee 0
    i32.const 5
    i32.shr_s
    local.get 0
    i32.const 0
    i32.lt_s
    select
    local.tee 0
    i32.const 31
    i32.shr_s
    local.get 0
    i32.and
    local.get 0
    i32.const 0
    local.get 0
    i32.const 0
    i32.gt_s
    select
    call $fn_854
    drop)
  ;; Function 9033
  ;; Public source: void (anonymous namespace)::downsample_3_1<(anonymous namespace)::ColorTypeFilter_8>(void*, void const*, unsigned long, int) | src/core/SkMipmapHQDownSampler.cpp | match: exact
  ;; Initial table slot: 106
  (func $fn_9033 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.load8_u
      local.set 6
      i32.const 0
      local.set 2
      block  ;; label = @2
        local.get 3
        i32.const 16
        i32.lt_u
        br_if 0 (;@2;)
        local.get 1
        i32.const 1
        i32.add
        local.tee 7
        local.get 3
        i32.const 1
        i32.shl
        i32.add
        local.get 0
        i32.gt_u
        local.get 7
        local.get 0
        local.get 3
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 1
        local.get 3
        i32.const 2147483632
        i32.and
        local.tee 2
        i32.const 1
        i32.shl
        i32.add
        local.set 1
        local.get 6
        i32x4.splat
        local.set 4
        i32.const 0
        local.set 6
        loop  ;; label = @3
          local.get 0
          local.get 6
          i32.add
          local.get 7
          local.get 6
          i32.const 1
          i32.shl
          i32.add
          local.tee 8
          v128.load align=1
          local.tee 5
          local.get 5
          i8x16.shuffle 0 2 4 6 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32.const 1
          i32x4.shl
          local.get 4
          local.get 5
          local.get 5
          i8x16.shuffle 1 3 5 7 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 4
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 4
          i32x4.add
          i32.const 2
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 5
          local.get 5
          i8x16.shuffle 8 10 12 14 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32.const 1
          i32x4.shl
          local.get 4
          local.get 5
          local.get 5
          i8x16.shuffle 9 11 13 15 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 5
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 5
          i32x4.add
          i32.const 2
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i16x8.narrow_i32x4_u
          local.get 8
          v128.load offset=16 align=1
          local.tee 4
          local.get 4
          i8x16.shuffle 0 2 4 6 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32.const 1
          i32x4.shl
          local.get 5
          local.get 4
          local.get 4
          i8x16.shuffle 1 3 5 7 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 5
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 5
          i32x4.add
          i32.const 2
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 4
          local.get 4
          i8x16.shuffle 8 10 12 14 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32.const 1
          i32x4.shl
          local.get 5
          local.get 4
          local.get 4
          i8x16.shuffle 9 11 13 15 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 4
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 4
          i32x4.add
          i32.const 2
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i16x8.narrow_i32x4_u
          i8x16.narrow_i16x8_u
          v128.store align=1
          local.get 6
          i32.const 16
          i32.add
          local.tee 6
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 2
        local.get 3
        i32.eq
        br_if 1 (;@1;)
        local.get 4
        i32x4.extract_lane 3
        local.set 6
      end
      local.get 2
      i32.const 1
      i32.or
      local.set 7
      local.get 3
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        local.get 2
        i32.add
        local.get 1
        i32.load8_u offset=1
        i32.const 1
        i32.shl
        local.get 6
        i32.add
        local.get 1
        i32.load8_u offset=2
        local.tee 6
        i32.add
        i32.const 2
        i32.shr_u
        i32.store8
        local.get 7
        local.set 2
        local.get 1
        i32.const 2
        i32.add
        local.set 1
      end
      local.get 3
      local.get 7
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.add
      local.set 7
      loop  ;; label = @2
        local.get 0
        local.get 2
        i32.add
        local.get 1
        i32.load8_u offset=2
        local.tee 8
        local.get 1
        i32.load8_u offset=1
        i32.const 1
        i32.shl
        local.get 6
        i32.add
        i32.add
        i32.const 2
        i32.shr_u
        i32.store8
        local.get 2
        local.get 7
        i32.add
        local.get 1
        i32.load8_u offset=4
        local.tee 6
        local.get 8
        local.get 1
        i32.load8_u offset=3
        i32.const 1
        i32.shl
        i32.add
        i32.add
        i32.const 2
        i32.shr_u
        i32.store8
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        local.get 2
        i32.const 2
        i32.add
        local.tee 2
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 9034
  ;; Public source: icu::UnicodeString::extractBetween(int, int, icu::UnicodeString&) const | third_party/externals/icu/source/common/unistr.cpp | match: exact
  ;; Initial table slot: 3765
  (func $fn_9034 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    local.get 1
    i32.const 0
    i32.ge_s
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=8
      local.get 0
      i32.load16_s offset=4
      local.tee 4
      i32.const 5
      i32.shr_s
      local.get 4
      i32.const 0
      i32.lt_s
      select
      local.tee 4
      local.get 1
      local.get 4
      i32.lt_s
      select
      local.set 4
    end
    local.get 0
    i32.load16_s offset=4
    local.set 1
    block (result i32)  ;; label = @1
      local.get 2
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 1
        i32.const 5
        i32.shr_s
        local.set 5
        local.get 0
        i32.load offset=8
        local.set 6
        i32.const 0
        br 1 (;@1;)
      end
      local.get 2
      local.get 0
      i32.load offset=8
      local.tee 6
      local.get 1
      i32.const 5
      i32.shr_s
      local.tee 5
      local.get 1
      i32.const 0
      i32.lt_s
      select
      local.tee 7
      local.get 2
      local.get 7
      i32.lt_s
      select
    end
    local.set 2
    local.get 3
    i32.const 0
    local.get 3
    i32.load offset=8
    local.get 3
    i32.load16_s offset=4
    local.tee 3
    i32.const 5
    i32.shr_s
    local.get 3
    i32.const 0
    i32.lt_s
    select
    local.get 0
    i32.const 6
    i32.add
    local.get 0
    i32.load offset=16
    local.get 1
    i32.const 2
    i32.and
    select
    local.get 4
    local.get 6
    local.get 5
    local.get 1
    i32.const 0
    i32.lt_s
    select
    local.tee 0
    local.get 0
    local.get 4
    i32.gt_s
    select
    i32.const 0
    local.get 4
    i32.const 0
    i32.ge_s
    select
    local.tee 3
    local.get 2
    local.get 4
    i32.sub
    local.tee 1
    local.get 0
    local.get 3
    i32.sub
    local.tee 0
    local.get 0
    local.get 1
    i32.gt_s
    select
    i32.const 0
    local.get 1
    i32.const 0
    i32.ge_s
    select
    call $fn_854
    drop)
  ;; Function 9035
  ;; Public source: icu::UnicodeString::getCharAt(int) const | third_party/externals/icu/source/common/unistr.cpp | match: exact
  ;; Initial table slot: 3771
  (func $fn_9035 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    i32.const 65535
    local.set 3
    local.get 0
    i32.load offset=8
    local.get 0
    i32.load16_s offset=4
    local.tee 2
    i32.const 5
    i32.shr_s
    local.get 2
    i32.const 0
    i32.lt_s
    select
    local.get 1
    i32.gt_u
    if (result i32)  ;; label = @1
      local.get 1
      i32.const 1
      i32.shl
      local.get 0
      i32.const 6
      i32.add
      local.get 0
      i32.load offset=16
      local.get 2
      i32.const 2
      i32.and
      select
      i32.add
      i32.load16_u
    else
      i32.const 65535
    end)
  ;; Function 9036
  ;; Public source: icu::UnicodeString::getLength() const | third_party/externals/icu/source/common/unistr.cpp | match: exact
  ;; Initial table slot: 3770
  (func $fn_9036 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=8
    local.get 0
    i32.load16_s offset=4
    local.tee 0
    i32.const 5
    i32.shr_s
    local.get 0
    i32.const 0
    i32.lt_s
    select)
  ;; Function 9037
  ;; Public source: void (anonymous namespace)::downsample_3_2<(anonymous namespace)::ColorTypeFilter_8>(void*, void const*, unsigned long, int) | src/core/SkMipmapHQDownSampler.cpp | match: exact
  ;; Initial table slot: 105
  (func $fn_9037 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.add
      local.tee 7
      i32.load8_u
      local.get 1
      i32.load8_u
      i32.add
      local.set 8
      block  ;; label = @2
        local.get 3
        i32.const 16
        i32.lt_u
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        local.get 1
        i32.const 1
        i32.add
        local.tee 2
        i32.add
        local.tee 10
        local.get 3
        i32.const 1
        i32.shl
        local.tee 11
        i32.add
        i32.lt_u
        local.get 10
        local.get 0
        local.get 3
        i32.add
        local.tee 12
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 2
        local.get 12
        i32.lt_u
        local.get 0
        local.get 2
        local.get 11
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 7
        i32.const 1
        i32.add
        local.set 10
        local.get 2
        local.set 11
        local.get 7
        local.get 3
        i32.const 2147483632
        i32.and
        local.tee 9
        i32.const 1
        i32.shl
        local.tee 2
        i32.add
        local.set 7
        local.get 1
        local.get 2
        i32.add
        local.set 1
        local.get 8
        i32x4.splat
        local.set 4
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.add
          local.get 10
          local.get 2
          i32.const 1
          i32.shl
          local.tee 8
          i32.add
          local.tee 12
          v128.load align=1
          local.tee 5
          local.get 5
          i8x16.shuffle 0 2 4 6 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.get 8
          local.get 11
          i32.add
          local.tee 8
          v128.load align=1
          local.tee 6
          local.get 5
          i8x16.shuffle 0 2 4 6 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32x4.add
          i32.const 1
          i32x4.shl
          local.get 4
          local.get 5
          local.get 5
          i8x16.shuffle 1 3 5 7 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.get 6
          local.get 5
          i8x16.shuffle 1 3 5 7 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32x4.add
          local.tee 4
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 4
          i32x4.add
          i32.const 3
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 5
          local.get 5
          i8x16.shuffle 8 10 12 14 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.get 6
          local.get 5
          i8x16.shuffle 8 10 12 14 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32x4.add
          i32.const 1
          i32x4.shl
          local.get 4
          local.get 5
          local.get 5
          i8x16.shuffle 9 11 13 15 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.get 6
          local.get 5
          i8x16.shuffle 9 11 13 15 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32x4.add
          local.tee 6
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 6
          i32x4.add
          i32.const 3
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i16x8.narrow_i32x4_u
          local.get 12
          v128.load offset=16 align=1
          local.tee 4
          local.get 4
          i8x16.shuffle 0 2 4 6 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.get 8
          v128.load offset=16 align=1
          local.tee 5
          local.get 4
          i8x16.shuffle 0 2 4 6 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32x4.add
          i32.const 1
          i32x4.shl
          local.get 6
          local.get 4
          local.get 4
          i8x16.shuffle 1 3 5 7 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.get 5
          local.get 4
          i8x16.shuffle 1 3 5 7 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32x4.add
          local.tee 6
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 6
          i32x4.add
          i32.const 3
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 4
          local.get 4
          i8x16.shuffle 8 10 12 14 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.get 5
          local.get 4
          i8x16.shuffle 8 10 12 14 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32x4.add
          i32.const 1
          i32x4.shl
          local.get 6
          local.get 4
          local.get 4
          i8x16.shuffle 9 11 13 15 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.get 5
          local.get 4
          i8x16.shuffle 9 11 13 15 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32x4.add
          local.tee 4
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 4
          i32x4.add
          i32.const 3
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i16x8.narrow_i32x4_u
          i8x16.narrow_i16x8_u
          v128.store align=1
          local.get 2
          i32.const 16
          i32.add
          local.tee 2
          local.get 9
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 9
        i32.eq
        br_if 1 (;@1;)
        local.get 4
        i32x4.extract_lane 3
        local.set 8
      end
      local.get 9
      i32.const 1
      i32.or
      local.set 10
      block  ;; label = @2
        local.get 3
        i32.const 1
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 8
          local.set 2
          br 1 (;@2;)
        end
        local.get 0
        local.get 9
        i32.add
        local.get 7
        i32.load8_u offset=2
        local.get 1
        i32.load8_u offset=2
        i32.add
        local.tee 2
        local.get 7
        i32.load8_u offset=1
        local.get 1
        i32.load8_u offset=1
        i32.add
        i32.const 1
        i32.shl
        local.get 8
        i32.add
        i32.add
        i32.const 3
        i32.shr_u
        i32.store8
        local.get 7
        i32.const 2
        i32.add
        local.set 7
        local.get 1
        i32.const 2
        i32.add
        local.set 1
        local.get 10
        local.set 9
      end
      local.get 3
      local.get 10
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.add
      local.set 8
      loop  ;; label = @2
        local.get 0
        local.get 9
        i32.add
        local.get 7
        i32.load8_u offset=2
        local.get 1
        i32.load8_u offset=2
        i32.add
        local.tee 10
        local.get 7
        i32.load8_u offset=1
        local.get 1
        i32.load8_u offset=1
        i32.add
        i32.const 1
        i32.shl
        local.get 2
        i32.add
        i32.add
        i32.const 3
        i32.shr_u
        i32.store8
        local.get 8
        local.get 9
        i32.add
        local.get 7
        i32.load8_u offset=4
        local.get 1
        i32.load8_u offset=4
        i32.add
        local.tee 2
        local.get 7
        i32.load8_u offset=3
        local.get 1
        i32.load8_u offset=3
        i32.add
        i32.const 1
        i32.shl
        local.get 10
        i32.add
        i32.add
        i32.const 3
        i32.shr_u
        i32.store8
        local.get 7
        i32.const 4
        i32.add
        local.set 7
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        local.get 9
        i32.const 2
        i32.add
        local.tee 9
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 9038
  ;; Public source: UnicodeString_charAt(int, void*) | third_party/externals/icu/source/common/unistr.cpp | match: exact
  ;; Initial table slot: 3761
  (func $fn_9038 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    i32.const 65535
    local.set 3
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
    local.get 0
    i32.gt_u
    if (result i32)  ;; label = @1
      local.get 0
      i32.const 1
      i32.shl
      local.get 1
      i32.const 6
      i32.add
      local.get 1
      i32.load offset=16
      local.get 2
      i32.const 2
      i32.and
      select
      i32.add
      i32.load16_u
    else
      i32.const 65535
    end)
  ;; Function 9039
  ;; Public source: icu::UnicodeString::~UnicodeString() | match: likely
  ;; Initial table slot: 3763
  (func $fn_9039 (type 0) (param i32)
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
    local.get 0
    call $fn_222)
  ;; Function 9040
  ;; Public source: void (anonymous namespace)::downsample_3_3<(anonymous namespace)::ColorTypeFilter_8>(void*, void const*, unsigned long, int) | src/core/SkMipmapHQDownSampler.cpp | match: exact
  ;; Initial table slot: 104
  (func $fn_9040 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 v128 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.load8_u
      local.get 1
      local.get 2
      i32.add
      local.tee 9
      i32.load8_u
      i32.const 1
      i32.shl
      i32.add
      local.get 2
      local.get 9
      i32.add
      local.tee 10
      i32.load8_u
      i32.add
      local.set 8
      block  ;; label = @2
        local.get 3
        i32.const 16
        i32.lt_u
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.const 1
        i32.add
        local.tee 17
        local.tee 12
        local.get 3
        i32.const 1
        i32.shl
        local.tee 14
        i32.add
        local.tee 15
        local.get 2
        i32.const 1
        i32.shl
        local.tee 16
        i32.add
        i32.lt_u
        local.get 0
        local.get 3
        i32.add
        local.tee 13
        local.get 12
        local.get 16
        i32.add
        i32.gt_u
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        local.get 12
        i32.add
        local.tee 2
        local.get 14
        i32.add
        i32.lt_u
        local.get 2
        local.get 13
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 15
        i32.lt_u
        local.get 12
        local.get 13
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 10
        i32.const 1
        i32.add
        local.set 12
        local.get 9
        i32.const 1
        i32.add
        local.set 13
        local.get 17
        local.set 14
        local.get 10
        local.get 3
        i32.const 2147483632
        i32.and
        local.tee 11
        i32.const 1
        i32.shl
        local.tee 2
        i32.add
        local.set 10
        local.get 2
        local.get 9
        i32.add
        local.set 9
        local.get 1
        local.get 2
        i32.add
        local.set 1
        local.get 8
        i32x4.splat
        local.set 4
        i32.const 0
        local.set 8
        loop  ;; label = @3
          local.get 0
          local.get 8
          i32.add
          local.get 13
          local.get 8
          i32.const 1
          i32.shl
          local.tee 2
          i32.add
          local.tee 15
          v128.load align=1
          local.tee 5
          local.get 5
          i8x16.shuffle 0 2 4 6 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32.const 1
          i32x4.shl
          local.get 2
          local.get 14
          i32.add
          local.tee 16
          v128.load align=1
          local.tee 7
          local.get 5
          i8x16.shuffle 0 2 4 6 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32x4.add
          local.get 2
          local.get 12
          i32.add
          local.tee 2
          v128.load align=1
          local.tee 6
          local.get 5
          i8x16.shuffle 0 2 4 6 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32x4.add
          i32.const 1
          i32x4.shl
          local.get 4
          local.get 5
          local.get 5
          i8x16.shuffle 1 3 5 7 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32.const 1
          i32x4.shl
          local.get 7
          local.get 5
          i8x16.shuffle 1 3 5 7 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32x4.add
          local.get 6
          local.get 5
          i8x16.shuffle 1 3 5 7 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32x4.add
          local.tee 4
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 4
          i32x4.add
          i32.const 4
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 5
          local.get 5
          i8x16.shuffle 8 10 12 14 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32.const 1
          i32x4.shl
          local.get 7
          local.get 5
          i8x16.shuffle 8 10 12 14 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32x4.add
          local.get 6
          local.get 5
          i8x16.shuffle 8 10 12 14 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32x4.add
          i32.const 1
          i32x4.shl
          local.get 4
          local.get 5
          local.get 5
          i8x16.shuffle 9 11 13 15 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32.const 1
          i32x4.shl
          local.get 7
          local.get 5
          i8x16.shuffle 9 11 13 15 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32x4.add
          local.get 6
          local.get 5
          i8x16.shuffle 9 11 13 15 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32x4.add
          local.tee 6
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 6
          i32x4.add
          i32.const 4
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i16x8.narrow_i32x4_u
          local.get 15
          v128.load offset=16 align=1
          local.tee 4
          local.get 4
          i8x16.shuffle 0 2 4 6 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32.const 1
          i32x4.shl
          local.get 16
          v128.load offset=16 align=1
          local.tee 5
          local.get 4
          i8x16.shuffle 0 2 4 6 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32x4.add
          local.get 2
          v128.load offset=16 align=1
          local.tee 7
          local.get 4
          i8x16.shuffle 0 2 4 6 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32x4.add
          i32.const 1
          i32x4.shl
          local.get 6
          local.get 4
          local.get 4
          i8x16.shuffle 1 3 5 7 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32.const 1
          i32x4.shl
          local.get 5
          local.get 4
          i8x16.shuffle 1 3 5 7 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32x4.add
          local.get 7
          local.get 4
          i8x16.shuffle 1 3 5 7 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32x4.add
          local.tee 6
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 6
          i32x4.add
          i32.const 4
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 4
          local.get 4
          i8x16.shuffle 8 10 12 14 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32.const 1
          i32x4.shl
          local.get 5
          local.get 4
          i8x16.shuffle 8 10 12 14 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32x4.add
          local.get 7
          local.get 4
          i8x16.shuffle 8 10 12 14 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32x4.add
          i32.const 1
          i32x4.shl
          local.get 6
          local.get 4
          local.get 4
          i8x16.shuffle 9 11 13 15 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32.const 1
          i32x4.shl
          local.get 5
          local.get 4
          i8x16.shuffle 9 11 13 15 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32x4.add
          local.get 7
          local.get 4
          i8x16.shuffle 9 11 13 15 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32x4.add
          local.tee 4
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 4
          i32x4.add
          i32.const 4
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i16x8.narrow_i32x4_u
          i8x16.narrow_i16x8_u
          v128.store align=1
          local.get 8
          i32.const 16
          i32.add
          local.tee 8
          local.get 11
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 11
        i32.eq
        br_if 1 (;@1;)
        local.get 4
        i32x4.extract_lane 3
        local.set 8
      end
      loop  ;; label = @2
        local.get 0
        local.get 11
        i32.add
        local.get 10
        i32.load8_u offset=2
        local.get 1
        i32.load8_u offset=2
        local.get 9
        i32.load8_u offset=2
        i32.const 1
        i32.shl
        i32.add
        i32.add
        local.tee 2
        local.get 10
        i32.load8_u offset=1
        local.get 1
        i32.load8_u offset=1
        local.get 9
        i32.load8_u offset=1
        i32.const 1
        i32.shl
        i32.add
        i32.add
        i32.const 1
        i32.shl
        local.get 8
        i32.add
        i32.add
        i32.const 4
        i32.shr_u
        i32.store8
        local.get 10
        i32.const 2
        i32.add
        local.set 10
        local.get 9
        i32.const 2
        i32.add
        local.set 9
        local.get 1
        i32.const 2
        i32.add
        local.set 1
        local.get 2
        local.set 8
        local.get 11
        i32.const 1
        i32.add
        local.tee 11
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 9041
  ;; Public source: icu::UnicodeString::clone() const | third_party/externals/icu/source/common/unistr.cpp | match: exact
  ;; Initial table slot: 3769
  (func $fn_9041 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 64
    call $fn_228
    local.tee 1
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 1
    i32.const 2
    i32.store16 offset=4
    local.get 1
    i32.const 943520
    i32.store
    local.get 1
    local.get 0
    i32.const 0
    call $fn_2454
    local.set 0
    local.get 1
    i32.load8_u offset=4
    i32.const 1
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 0
      return
    end
    local.get 0
    local.get 0
    i32.load
    i32.load offset=4
    call_indirect (type 0)
    i32.const 0)
  ;; Function 9042
  ;; Initial table slot: 103
  (func $fn_9042 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 i32 i32 i32 i32 i32 i32)
    local.get 3
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      local.get 2
      i32.add
      local.set 6
      block  ;; label = @2
        local.get 3
        i32.const 8
        i32.le_u
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        local.get 1
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        i32.const 2
        i32.sub
        local.tee 2
        i32.add
        i32.lt_u
        local.get 6
        local.get 0
        local.get 3
        i32.const 1
        i32.shl
        i32.add
        local.tee 8
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        i32.lt_u
        local.get 1
        local.get 8
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 6
        local.get 3
        local.get 3
        i32.const 7
        i32.and
        local.tee 2
        i32.const 8
        local.get 2
        select
        i32.sub
        local.tee 7
        i32.const 2
        i32.shl
        local.tee 2
        i32.add
        local.get 1
        local.get 2
        i32.add
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          local.get 6
          local.get 2
          i32.const 2
          i32.shl
          local.tee 9
          i32.add
          local.tee 11
          v128.load align=2
          local.get 5
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 5
          i32.const 12
          i32x4.shl
          v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
          v128.and
          local.get 5
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          local.tee 5
          v128.and
          v128.or
          local.get 1
          local.get 9
          i32.add
          local.tee 9
          v128.load align=2
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 4
          i32.const 12
          i32x4.shl
          v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
          v128.and
          local.get 4
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          v128.and
          v128.or
          i32x4.add
          local.tee 4
          i32.const 13
          i32x4.shr_u
          v128.const i32x4 0x0000f0f0 0x0000f0f0 0x0000f0f0 0x0000f0f0
          v128.and
          local.get 4
          i32.const 1
          i32x4.shr_u
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          v128.and
          v128.or
          local.get 11
          v128.load offset=16 align=2
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 4
          i32.const 12
          i32x4.shl
          v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
          v128.and
          local.get 4
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          v128.and
          v128.or
          local.get 9
          v128.load offset=16 align=2
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 4
          i32.const 12
          i32x4.shl
          v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
          v128.and
          local.get 4
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          v128.and
          v128.or
          i32x4.add
          local.tee 4
          i32.const 13
          i32x4.shr_u
          v128.const i32x4 0x0000f0f0 0x0000f0f0 0x0000f0f0 0x0000f0f0
          v128.and
          local.get 4
          i32.const 1
          i32x4.shr_u
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          v128.and
          v128.or
          i16x8.narrow_i32x4_u
          v128.store align=2
          local.get 2
          i32.const 8
          i32.add
          local.tee 2
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
        local.set 1
        local.set 6
      end
      loop  ;; label = @2
        local.get 0
        local.get 7
        i32.const 1
        i32.shl
        i32.add
        local.get 6
        i32.load16_u
        local.tee 2
        i32.const 12
        i32.shl
        local.get 2
        i32.or
        i32.const 252645135
        i32.and
        local.get 1
        i32.load16_u
        local.tee 2
        i32.const 12
        i32.shl
        local.get 2
        i32.or
        i32.const 252645135
        i32.and
        i32.add
        local.tee 2
        i32.const 13
        i32.shr_u
        i32.const 61680
        i32.and
        local.get 2
        i32.const 1
        i32.shr_u
        i32.const 3855
        i32.and
        i32.or
        i32.store16
        local.get 6
        i32.const 4
        i32.add
        local.set 6
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        local.get 7
        i32.const 1
        i32.add
        local.tee 7
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 9043
  ;; Public source: icu::UnicodeString::getDynamicClassID() const | third_party/externals/icu/source/common/unistr.cpp | match: exact
  ;; Initial table slot: 3764
  (func $fn_9043 (type 1) (param i32) (result i32)
    i32.const 1856696)
  ;; Function 9044
  ;; Initial table slot: 3760
  (func $fn_9044 (type 19) (result i32)
    (local i32)
    block  ;; label = @1
      i32.const 1856668
      i32.load
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      call $fn_214
    end
    i32.const 1856668
    i32.const 0
    i32.store
    i32.const 1856684
    i32.const 0
    i32.atomic.store
    i32.const 1856672
    i32.load
    local.tee 0
    if  ;; label = @1
      local.get 0
      i32.load8_u offset=8
      if  ;; label = @2
        local.get 0
        i32.load
        call $fn_214
      end
      local.get 0
      call $fn_222
    end
    i32.const 1856672
    i32.const 0
    i32.store
    i32.const 1856660
    i32.const 0
    i32.atomic.store
    block  ;; label = @1
      i32.const 1856676
      i32.load
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1856680
      i32.load8_u
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      call $fn_214
      i32.const 1856680
      i32.const 0
      i32.store8
      i32.const 1856676
      i32.const 0
      i32.store
    end
    i32.const 1)
  ;; Function 9045
  ;; Initial table slot: 102
  (func $fn_9045 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 3
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      local.get 2
      i32.add
      local.tee 6
      local.get 2
      i32.add
      local.set 7
      block  ;; label = @2
        local.get 3
        i32.const 8
        i32.le_u
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        i32.const 2
        i32.sub
        local.tee 9
        local.get 2
        i32.const 1
        i32.shl
        i32.add
        i32.lt_u
        local.get 7
        local.get 0
        local.get 3
        i32.const 1
        i32.shl
        i32.add
        local.tee 10
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 6
        local.get 10
        i32.lt_u
        local.get 0
        local.get 2
        local.get 9
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 9
        i32.lt_u
        local.get 1
        local.get 10
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 6
        local.get 3
        local.get 3
        i32.const 7
        i32.and
        local.tee 2
        i32.const 8
        local.get 2
        select
        i32.sub
        local.tee 8
        i32.const 2
        i32.shl
        local.tee 2
        i32.add
        local.get 2
        local.get 7
        i32.add
        local.get 1
        local.get 2
        i32.add
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          local.get 1
          local.get 2
          i32.const 2
          i32.shl
          local.tee 11
          i32.add
          local.tee 13
          v128.load align=2
          local.get 5
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 4
          i32.const 12
          i32x4.shl
          v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
          v128.and
          local.get 4
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          local.tee 5
          v128.and
          v128.or
          local.get 6
          local.get 11
          i32.add
          local.tee 14
          v128.load align=2
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 4
          i32.const 12
          i32x4.shl
          v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
          v128.and
          local.get 4
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          v128.and
          v128.or
          i32.const 1
          i32x4.shl
          i32x4.add
          local.get 7
          local.get 11
          i32.add
          local.tee 11
          v128.load align=2
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 4
          i32.const 12
          i32x4.shl
          v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
          v128.and
          local.get 4
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          v128.and
          v128.or
          i32x4.add
          local.tee 4
          i32.const 14
          i32x4.shr_u
          v128.const i32x4 0x0000f0f0 0x0000f0f0 0x0000f0f0 0x0000f0f0
          v128.and
          local.get 4
          i32.const 2
          i32x4.shr_u
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          v128.and
          v128.or
          local.get 13
          v128.load offset=16 align=2
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 4
          i32.const 12
          i32x4.shl
          v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
          v128.and
          local.get 4
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          v128.and
          v128.or
          local.get 14
          v128.load offset=16 align=2
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 4
          i32.const 12
          i32x4.shl
          v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
          v128.and
          local.get 4
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          v128.and
          v128.or
          i32.const 1
          i32x4.shl
          i32x4.add
          local.get 11
          v128.load offset=16 align=2
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 4
          i32.const 12
          i32x4.shl
          v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
          v128.and
          local.get 4
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          v128.and
          v128.or
          i32x4.add
          local.tee 4
          i32.const 14
          i32x4.shr_u
          v128.const i32x4 0x0000f0f0 0x0000f0f0 0x0000f0f0 0x0000f0f0
          v128.and
          local.get 4
          i32.const 2
          i32x4.shr_u
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          v128.and
          v128.or
          i16x8.narrow_i32x4_u
          v128.store align=2
          local.get 2
          i32.const 8
          i32.add
          local.tee 2
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
        local.set 1
        local.set 7
        local.set 6
      end
      loop  ;; label = @2
        local.get 0
        local.get 8
        i32.const 1
        i32.shl
        i32.add
        local.get 1
        i32.load16_u
        local.tee 2
        i32.const 12
        i32.shl
        local.get 2
        i32.or
        i32.const 252645135
        i32.and
        local.get 6
        i32.load16_u
        local.tee 2
        i32.const 12
        i32.shl
        local.get 2
        i32.or
        i32.const 252645135
        i32.and
        i32.const 1
        i32.shl
        i32.add
        local.get 7
        i32.load16_u
        local.tee 2
        i32.const 12
        i32.shl
        local.get 2
        i32.or
        i32.const 252645135
        i32.and
        i32.add
        local.tee 2
        i32.const 14
        i32.shr_u
        i32.const 61680
        i32.and
        local.get 2
        i32.const 2
        i32.shr_u
        i32.const 3855
        i32.and
        i32.or
        i32.store16
        local.get 7
        i32.const 4
        i32.add
        local.set 7
        local.get 6
        i32.const 4
        i32.add
        local.set 6
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        local.get 8
        i32.const 1
        i32.add
        local.tee 8
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 9046
  ;; Public source: icu::CharString::cloneData(UErrorCode&) const | third_party/externals/icu/source/common/charstr.cpp | match: exact
  (func $fn_9046 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 1
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=52
      i32.const 1
      i32.add
      call $fn_228
      local.tee 2
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 7
        i32.store
        i32.const 0
        return
      end
      local.get 0
      i32.load offset=52
      i32.const 1
      i32.add
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.load
      local.get 1
      memory.copy
    end
    local.get 2)
  ;; Function 9047
  ;; Initial table slot: 101
  (func $fn_9047 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 3
        i32.const 8
        i32.lt_u
        if  ;; label = @3
          local.get 1
          local.set 2
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 0
          local.get 1
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          i32.ge_u
          br_if 0 (;@3;)
          local.get 1
          local.get 0
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          i32.ge_u
          br_if 0 (;@3;)
          local.get 1
          local.set 2
          br 1 (;@2;)
        end
        local.get 1
        local.get 3
        i32.const 2147483640
        i32.and
        local.tee 7
        i32.const 2
        i32.shl
        i32.add
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 8
          i32.const 1
          i32.shl
          i32.add
          local.get 1
          local.get 8
          i32.const 2
          i32.shl
          i32.add
          local.tee 9
          v128.load align=2
          local.tee 4
          local.get 5
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 5
          i32.const 12
          i32x4.shl
          v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
          v128.and
          local.get 5
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          local.tee 5
          v128.and
          v128.or
          local.get 4
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 4
          i32.const 12
          i32x4.shl
          v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
          v128.and
          local.get 4
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          v128.and
          v128.or
          i32x4.add
          local.tee 4
          i32.const 13
          i32x4.shr_u
          v128.const i32x4 0x0000f0f0 0x0000f0f0 0x0000f0f0 0x0000f0f0
          v128.and
          local.get 4
          i32.const 1
          i32x4.shr_u
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          v128.and
          v128.or
          local.get 9
          v128.load offset=16 align=2
          local.tee 4
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 6
          i32.const 12
          i32x4.shl
          v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
          v128.and
          local.get 6
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          v128.and
          v128.or
          local.get 4
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 4
          i32.const 12
          i32x4.shl
          v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
          v128.and
          local.get 4
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          v128.and
          v128.or
          i32x4.add
          local.tee 4
          i32.const 13
          i32x4.shr_u
          v128.const i32x4 0x0000f0f0 0x0000f0f0 0x0000f0f0 0x0000f0f0
          v128.and
          local.get 4
          i32.const 1
          i32x4.shr_u
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          v128.and
          v128.or
          i16x8.narrow_i32x4_u
          v128.store align=2
          local.get 8
          i32.const 8
          i32.add
          local.tee 8
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 7
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 0
        local.get 7
        i32.const 1
        i32.shl
        i32.add
        local.get 2
        v128.load32_zero align=2
        i32x4.extend_low_i16x8_u
        local.tee 4
        i32.const 12
        i32x4.shl
        v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
        v128.and
        local.get 4
        v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
        v128.and
        v128.or
        local.tee 4
        i32x4.extract_lane 1
        local.get 4
        i32x4.extract_lane 0
        i32.add
        local.tee 1
        i32.const 13
        i32.shr_u
        i32.const 61680
        i32.and
        local.get 1
        i32.const 1
        i32.shr_u
        i32.const 3855
        i32.and
        i32.or
        i32.store16
        local.get 2
        i32.const 4
        i32.add
        local.set 2
        local.get 7
        i32.const 1
        i32.add
        local.tee 7
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 9048
  ;; Initial table slot: 3757
  (func $fn_9048 (type 19) (result i32)
    (local i32 i32)
    i32.const 1856424
    i32.load
    drop
    i32.const 1856432
    i32.load
    drop
    i32.const 1856428
    i32.load
    local.tee 0
    if  ;; label = @1
      loop  ;; label = @2
        local.get 0
        i32.atomic.load offset=24
        drop
        local.get 0
        i32.const 0
        i32.atomic.store offset=24
        local.get 0
        i32.load offset=28
        local.get 0
        i32.const 0
        i32.store offset=28
        local.tee 0
        br_if 0 (;@2;)
      end
    end
    i32.const 1856436
    i32.const 0
    i32.store
    i32.const 1856428
    i32.const 0
    i32.store
    i32.const 1)
  ;; Function 9049
  ;; Initial table slot: 3759
  (func $fn_9049 (type 0) (param i32)
    local.get 0
    i32.load
    i32.load
    call_indirect (type 25))
  ;; Function 9050
  ;; Initial table slot: 3758
  (func $fn_9050 (type 25)
    i32.const 1856440
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    i32.const 1856424
    i32.const 1856440
    i32.store
    i32.const 1856464
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    i32.const 1856432
    i32.const 1856464
    i32.store
    i32.const 1856456
    i64.const 0
    i64.store align=4
    i32.const 1856480
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    i32.const 1856496
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    i32.const 28
    i32.const 3757
    call $fn_490)
  ;; Function 9051
  ;; Initial table slot: 100
  (func $fn_9051 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.add
      local.set 8
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 8
          i32.lt_u
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          local.get 1
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          local.tee 2
          i32.add
          i32.lt_u
          local.get 8
          local.get 0
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          local.tee 7
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          i32.lt_u
          local.get 1
          local.get 7
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 8
          local.get 3
          i32.const 2147483640
          i32.and
          local.tee 9
          i32.const 2
          i32.shl
          local.tee 2
          i32.add
          local.set 7
          local.get 1
          local.get 2
          i32.add
          local.set 2
          loop  ;; label = @4
            local.get 0
            local.get 10
            i32.const 1
            i32.shl
            i32.add
            local.get 1
            local.get 10
            i32.const 2
            i32.shl
            local.tee 11
            i32.add
            local.tee 12
            v128.load align=2
            local.tee 4
            local.get 6
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 5
            v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
            local.tee 6
            v128.and
            local.get 4
            v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
            v128.and
            i32x4.add
            local.get 4
            i32.const 12
            i32x4.shl
            v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
            v128.and
            v128.or
            local.get 5
            i32.const 12
            i32x4.shl
            v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
            v128.and
            i32x4.add
            local.get 8
            local.get 11
            i32.add
            local.tee 11
            v128.load align=2
            local.tee 4
            v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 5
            v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
            v128.and
            i32x4.add
            local.get 5
            i32.const 12
            i32x4.shl
            v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
            v128.and
            i32x4.add
            local.get 4
            v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            i32.const 12
            i32x4.shl
            v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
            v128.and
            local.get 4
            v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
            v128.and
            v128.or
            i32x4.add
            local.tee 4
            i32.const 14
            i32x4.shr_u
            v128.const i32x4 0x0000f0f0 0x0000f0f0 0x0000f0f0 0x0000f0f0
            v128.and
            local.get 4
            i32.const 2
            i32x4.shr_u
            v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
            v128.and
            v128.or
            local.get 12
            v128.load offset=16 align=2
            local.tee 4
            v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 5
            v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
            v128.and
            local.get 4
            v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
            v128.and
            i32x4.add
            local.get 4
            i32.const 12
            i32x4.shl
            v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
            v128.and
            v128.or
            local.get 5
            i32.const 12
            i32x4.shl
            v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
            v128.and
            i32x4.add
            local.get 11
            v128.load offset=16 align=2
            local.tee 4
            v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 5
            v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
            v128.and
            i32x4.add
            local.get 5
            i32.const 12
            i32x4.shl
            v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
            v128.and
            i32x4.add
            local.get 4
            v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            i32.const 12
            i32x4.shl
            v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
            v128.and
            local.get 4
            v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
            v128.and
            v128.or
            i32x4.add
            local.tee 4
            i32.const 14
            i32x4.shr_u
            v128.const i32x4 0x0000f0f0 0x0000f0f0 0x0000f0f0 0x0000f0f0
            v128.and
            local.get 4
            i32.const 2
            i32x4.shr_u
            v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
            v128.and
            v128.or
            i16x8.narrow_i32x4_u
            v128.store align=2
            local.get 10
            i32.const 8
            i32.add
            local.tee 10
            local.get 9
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          local.get 9
          i32.eq
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 1
        local.set 2
        local.get 8
        local.set 7
      end
      loop  ;; label = @2
        local.get 0
        local.get 9
        i32.const 1
        i32.shl
        i32.add
        local.get 2
        i32.load16_u offset=2
        local.tee 1
        i32.const 3855
        i32.and
        local.get 2
        i32.load16_u
        local.tee 8
        i32.const 3855
        i32.and
        i32.add
        local.get 8
        i32.const 12
        i32.shl
        i32.const 252641280
        i32.and
        i32.or
        local.get 1
        i32.const 12
        i32.shl
        i32.const 252641280
        i32.and
        i32.add
        local.get 7
        i32.load16_u
        local.tee 1
        i32.const 3855
        i32.and
        i32.add
        local.get 1
        i32.const 12
        i32.shl
        i32.const 252641280
        i32.and
        i32.add
        local.get 7
        i32.load16_u offset=2
        local.tee 1
        i32.const 12
        i32.shl
        local.get 1
        i32.or
        i32.const 252645135
        i32.and
        i32.add
        local.tee 1
        i32.const 14
        i32.shr_u
        i32.const 61680
        i32.and
        local.get 1
        i32.const 2
        i32.shr_u
        i32.const 3855
        i32.and
        i32.or
        i32.store16
        local.get 7
        i32.const 4
        i32.add
        local.set 7
        local.get 2
        i32.const 4
        i32.add
        local.set 2
        local.get 9
        i32.const 1
        i32.add
        local.tee 9
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 9052
  ;; Initial table slot: 99
  (func $fn_9052 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.add
      local.tee 10
      local.get 2
      i32.add
      local.set 11
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 8
          i32.lt_u
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          local.tee 7
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          i32.lt_u
          local.get 11
          local.get 0
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          local.tee 8
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          local.get 7
          i32.add
          i32.lt_u
          local.get 8
          local.get 10
          i32.gt_u
          i32.and
          br_if 0 (;@3;)
          local.get 0
          local.get 7
          i32.lt_u
          local.get 1
          local.get 8
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 10
          local.get 3
          i32.const 2147483640
          i32.and
          local.tee 9
          i32.const 2
          i32.shl
          local.tee 2
          i32.add
          local.set 7
          local.get 2
          local.get 11
          i32.add
          local.set 8
          local.get 1
          local.get 2
          i32.add
          local.set 2
          loop  ;; label = @4
            local.get 0
            local.get 12
            i32.const 1
            i32.shl
            i32.add
            local.get 1
            local.get 12
            i32.const 2
            i32.shl
            local.tee 13
            i32.add
            local.tee 14
            v128.load align=2
            local.tee 5
            local.get 6
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            i32.const 12
            i32x4.shl
            v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
            v128.and
            local.get 4
            v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
            local.tee 6
            v128.and
            v128.or
            local.get 5
            v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
            v128.and
            i32x4.add
            local.get 4
            i32.const 12
            i32x4.shl
            v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
            v128.and
            i32x4.add
            local.get 11
            local.get 13
            i32.add
            local.tee 15
            v128.load align=2
            local.tee 5
            v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
            v128.and
            i32x4.add
            local.get 4
            i32.const 12
            i32x4.shl
            v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
            v128.and
            i32x4.add
            local.get 5
            v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
            v128.and
            i32x4.add
            local.get 4
            i32.const 12
            i32x4.shl
            v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
            v128.and
            i32x4.add
            local.get 10
            local.get 13
            i32.add
            local.tee 13
            v128.load align=2
            local.tee 5
            v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            i32.const 12
            i32x4.shl
            v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
            v128.and
            local.get 4
            v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
            v128.and
            v128.or
            local.get 5
            v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
            v128.and
            i32x4.add
            local.get 4
            i32.const 12
            i32x4.shl
            v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
            v128.and
            i32x4.add
            i32.const 1
            i32x4.shl
            i32x4.add
            local.tee 4
            i32.const 15
            i32x4.shr_u
            v128.const i32x4 0x0000f0f0 0x0000f0f0 0x0000f0f0 0x0000f0f0
            v128.and
            local.get 4
            i32.const 3
            i32x4.shr_u
            v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
            v128.and
            v128.or
            local.get 14
            v128.load offset=16 align=2
            local.tee 5
            v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            i32.const 12
            i32x4.shl
            v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
            v128.and
            local.get 4
            v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
            v128.and
            v128.or
            local.get 5
            v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
            v128.and
            i32x4.add
            local.get 4
            i32.const 12
            i32x4.shl
            v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
            v128.and
            i32x4.add
            local.get 15
            v128.load offset=16 align=2
            local.tee 5
            v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
            v128.and
            i32x4.add
            local.get 4
            i32.const 12
            i32x4.shl
            v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
            v128.and
            i32x4.add
            local.get 5
            v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
            v128.and
            i32x4.add
            local.get 4
            i32.const 12
            i32x4.shl
            v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
            v128.and
            i32x4.add
            local.get 13
            v128.load offset=16 align=2
            local.tee 5
            v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            i32.const 12
            i32x4.shl
            v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
            v128.and
            local.get 4
            v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
            v128.and
            v128.or
            local.get 5
            v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
            v128.and
            i32x4.add
            local.get 4
            i32.const 12
            i32x4.shl
            v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
            v128.and
            i32x4.add
            i32.const 1
            i32x4.shl
            i32x4.add
            local.tee 4
            i32.const 15
            i32x4.shr_u
            v128.const i32x4 0x0000f0f0 0x0000f0f0 0x0000f0f0 0x0000f0f0
            v128.and
            local.get 4
            i32.const 3
            i32x4.shr_u
            v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
            v128.and
            v128.or
            i16x8.narrow_i32x4_u
            v128.store align=2
            local.get 12
            i32.const 8
            i32.add
            local.tee 12
            local.get 9
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          local.get 9
          i32.eq
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 1
        local.set 2
        local.get 11
        local.set 8
        local.get 10
        local.set 7
      end
      loop  ;; label = @2
        local.get 0
        local.get 9
        i32.const 1
        i32.shl
        i32.add
        local.get 2
        i32.load16_u
        local.tee 1
        i32.const 12
        i32.shl
        local.get 1
        i32.or
        i32.const 252645135
        i32.and
        local.get 2
        i32.load16_u offset=2
        local.tee 1
        i32.const 3855
        i32.and
        i32.add
        local.get 1
        i32.const 12
        i32.shl
        i32.const 252641280
        i32.and
        i32.add
        local.get 8
        i32.load16_u
        local.tee 1
        i32.const 3855
        i32.and
        i32.add
        local.get 1
        i32.const 12
        i32.shl
        i32.const 252641280
        i32.and
        i32.add
        local.get 8
        i32.load16_u offset=2
        local.tee 1
        i32.const 3855
        i32.and
        i32.add
        local.get 1
        i32.const 12
        i32.shl
        i32.const 252641280
        i32.and
        i32.add
        local.get 7
        i32.load16_u
        local.tee 1
        i32.const 12
        i32.shl
        local.get 1
        i32.or
        i32.const 252645135
        i32.and
        local.get 7
        i32.load16_u offset=2
        local.tee 1
        i32.const 3855
        i32.and
        i32.add
        local.get 1
        i32.const 12
        i32.shl
        i32.const 252641280
        i32.and
        i32.add
        i32.const 1
        i32.shl
        i32.add
        local.tee 1
        i32.const 15
        i32.shr_u
        i32.const 61680
        i32.and
        local.get 1
        i32.const 3
        i32.shr_u
        i32.const 3855
        i32.and
        i32.or
        i32.store16
        local.get 8
        i32.const 4
        i32.add
        local.set 8
        local.get 7
        i32.const 4
        i32.add
        local.set 7
        local.get 2
        i32.const 4
        i32.add
        local.set 2
        local.get 9
        i32.const 1
        i32.add
        local.tee 9
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 9053
  ;; Initial table slot: 98
  (func $fn_9053 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 v128 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.load16_u
      local.tee 2
      i32.const 12
      i32.shl
      local.get 2
      i32.or
      i32.const 252645135
      i32.and
      local.set 2
      block  ;; label = @2
        local.get 3
        i32.const 8
        i32.lt_u
        br_if 0 (;@2;)
        local.get 1
        i32.const 2
        i32.add
        local.tee 9
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.get 0
        i32.gt_u
        local.get 9
        local.get 0
        local.get 3
        i32.const 1
        i32.shl
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 1
        local.get 3
        i32.const 2147483640
        i32.and
        local.tee 8
        i32.const 2
        i32.shl
        i32.add
        local.set 1
        local.get 2
        i32x4.splat
        local.set 4
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          local.get 9
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          local.tee 10
          v128.load align=2
          local.tee 5
          local.get 6
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 6
          i32.const 12
          i32x4.shl
          v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
          v128.and
          local.get 6
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          local.tee 6
          v128.and
          v128.or
          i32.const 1
          i32x4.shl
          local.get 4
          local.get 5
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 4
          i32.const 12
          i32x4.shl
          v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
          v128.and
          local.get 4
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          v128.and
          v128.or
          local.tee 4
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 4
          i32x4.add
          local.tee 5
          i32.const 14
          i32x4.shr_u
          v128.const i32x4 0x0000f0f0 0x0000f0f0 0x0000f0f0 0x0000f0f0
          v128.and
          local.get 5
          i32.const 2
          i32x4.shr_u
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          v128.and
          v128.or
          local.get 10
          v128.load offset=16 align=2
          local.tee 5
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 7
          i32.const 12
          i32x4.shl
          v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
          v128.and
          local.get 7
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          v128.and
          v128.or
          i32.const 1
          i32x4.shl
          local.get 4
          local.get 5
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 4
          i32.const 12
          i32x4.shl
          v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
          v128.and
          local.get 4
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          v128.and
          v128.or
          local.tee 4
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 4
          i32x4.add
          local.tee 5
          i32.const 14
          i32x4.shr_u
          v128.const i32x4 0x0000f0f0 0x0000f0f0 0x0000f0f0 0x0000f0f0
          v128.and
          local.get 5
          i32.const 2
          i32x4.shr_u
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          v128.and
          v128.or
          i16x8.narrow_i32x4_u
          v128.store align=2
          local.get 2
          i32.const 8
          i32.add
          local.tee 2
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 8
        i32.eq
        br_if 1 (;@1;)
        local.get 4
        i32x4.extract_lane 3
        local.set 2
      end
      loop  ;; label = @2
        local.get 0
        local.get 8
        i32.const 1
        i32.shl
        i32.add
        local.get 1
        i32.load16_u offset=4
        local.tee 9
        i32.const 12
        i32.shl
        local.get 9
        i32.or
        i32.const 252645135
        i32.and
        local.tee 9
        local.get 2
        local.get 1
        i32.load16_u offset=2
        local.tee 2
        i32.const 12
        i32.shl
        local.get 2
        i32.or
        i32.const 252645135
        i32.and
        i32.const 1
        i32.shl
        i32.add
        i32.add
        local.tee 2
        i32.const 14
        i32.shr_u
        i32.const 61680
        i32.and
        local.get 2
        i32.const 2
        i32.shr_u
        i32.const 3855
        i32.and
        i32.or
        i32.store16
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        local.get 9
        local.set 2
        local.get 8
        i32.const 1
        i32.add
        local.tee 8
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 9054
  ;; Initial table slot: 3753
  (func $fn_9054 (type 2) (param i32 i32)
    local.get 1
    i32.const 943464
    i32.store)
  ;; Function 9055
  ;; Initial table slot: 3752
  (func $fn_9055 (type 1) (param i32) (result i32)
    i32.const 8
    call $allocate_or_abort_207
    local.tee 0
    i32.const 943464
    i32.store
    local.get 0)
  ;; Function 9056
  ;; Public source: decltype(auto) std::__2::__variant_detail::__visitation::__base::__dispatcher<0ul>::__dispatch[abi:nn190106]<void std::__2::__variant_detail::__ctor<std::__2::__variant_detail::__traits<SkPaint, int>>::__generic_construct[abi:nn190106]<std::__2::__variant_detail::__copy_constructor<std::__2::__variant_detail::__traits<SkPaint, int>, (std::__2::__variant_detail::_Trait)1> const&>(std::__2::__variant_detail::__ctor<std::__2::__variant_detail::__traits<SkPaint, int>>&, std::__2::__variant_detail::__copy_constructor<std::__2::__variant_detail::__traits<SkPaint, int>, (std::__2::__variant_detail::_Trait)1> const&)::'lambda'(std::__2::__variant_detail::__copy_constructor<std::__2::__variant_detail::__traits<SkPaint, int>, (std::__2::__variant_detail::_Trait)1> const&)&&, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, SkPaint, int> const&>(std::__2::__variant_detail::__copy_constructor<std::__2::__variant_detail::__traits<SkPaint, int>, (std::__2::__variant_detail::_Trait)1> const&, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, SkPaint, int> const&) | modules/skparagraph/src/Decorations.cpp (shared by several files) | match: exact
  ;; Initial table slot: 3748
  (func $fn_9056 (type 2) (param i32 i32)
    local.get 0
    i32.load
    local.get 1
    call $fn_286
    drop)
  ;; Function 9057
  ;; Initial table slot: 97
  (func $fn_9057 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.load16_u
      local.tee 4
      i32.const 12
      i32.shl
      local.get 4
      i32.or
      i32.const 252645135
      i32.and
      local.get 1
      local.get 2
      i32.add
      local.tee 5
      i32.load16_u
      local.tee 4
      i32.const 3855
      i32.and
      i32.add
      local.get 4
      i32.const 12
      i32.shl
      i32.const 252641280
      i32.and
      i32.add
      local.set 4
      block  ;; label = @2
        local.get 3
        i32.const 8
        i32.lt_u
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        local.get 1
        i32.const 2
        i32.add
        local.tee 10
        local.tee 2
        i32.add
        local.tee 8
        local.get 3
        i32.const 2
        i32.shl
        local.tee 6
        i32.add
        i32.lt_u
        local.get 8
        local.get 0
        local.get 3
        i32.const 1
        i32.shl
        i32.add
        local.tee 9
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 2
        local.get 9
        i32.lt_u
        local.get 0
        local.get 2
        local.get 6
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 5
        i32.const 2
        i32.add
        local.set 2
        local.get 10
        local.set 8
        local.get 5
        local.get 3
        i32.const 2147483640
        i32.and
        local.tee 7
        i32.const 2
        i32.shl
        local.tee 6
        i32.add
        local.set 5
        local.get 1
        local.get 6
        i32.add
        local.set 1
        local.get 4
        i32x4.splat
        local.set 11
        i32.const 0
        local.set 4
        loop  ;; label = @3
          local.get 0
          local.get 4
          i32.const 1
          i32.shl
          i32.add
          local.get 8
          local.get 4
          i32.const 2
          i32.shl
          local.tee 6
          i32.add
          local.tee 9
          v128.load align=2
          local.tee 12
          local.get 14
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 14
          i32.const 12
          i32x4.shl
          v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
          v128.and
          local.get 14
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          local.tee 14
          v128.and
          v128.or
          local.get 2
          local.get 6
          i32.add
          local.tee 6
          v128.load align=2
          local.tee 13
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 15
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          v128.and
          i32x4.add
          local.get 15
          i32.const 12
          i32x4.shl
          v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
          v128.and
          i32x4.add
          i32.const 1
          i32x4.shl
          local.get 11
          local.get 13
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 11
          i32.const 12
          i32x4.shl
          v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
          v128.and
          local.get 11
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          v128.and
          v128.or
          local.get 12
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 11
          i32.const 12
          i32x4.shl
          v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
          v128.and
          local.get 11
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          v128.and
          v128.or
          i32x4.add
          local.tee 11
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 11
          i32x4.add
          local.tee 12
          i32.const 15
          i32x4.shr_u
          v128.const i32x4 0x0000f0f0 0x0000f0f0 0x0000f0f0 0x0000f0f0
          v128.and
          local.get 12
          i32.const 3
          i32x4.shr_u
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          v128.and
          v128.or
          local.get 9
          v128.load offset=16 align=2
          local.tee 12
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 13
          i32.const 12
          i32x4.shl
          v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
          v128.and
          local.get 13
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          v128.and
          v128.or
          local.get 6
          v128.load offset=16 align=2
          local.tee 13
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 15
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          v128.and
          i32x4.add
          local.get 15
          i32.const 12
          i32x4.shl
          v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
          v128.and
          i32x4.add
          i32.const 1
          i32x4.shl
          local.get 11
          local.get 13
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 11
          i32.const 12
          i32x4.shl
          v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
          v128.and
          local.get 11
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          v128.and
          v128.or
          local.get 12
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 11
          i32.const 12
          i32x4.shl
          v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
          v128.and
          local.get 11
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          v128.and
          v128.or
          i32x4.add
          local.tee 11
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 11
          i32x4.add
          local.tee 12
          i32.const 15
          i32x4.shr_u
          v128.const i32x4 0x0000f0f0 0x0000f0f0 0x0000f0f0 0x0000f0f0
          v128.and
          local.get 12
          i32.const 3
          i32x4.shr_u
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          v128.and
          v128.or
          i16x8.narrow_i32x4_u
          v128.store align=2
          local.get 4
          i32.const 8
          i32.add
          local.tee 4
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 7
        i32.eq
        br_if 1 (;@1;)
        local.get 11
        i32x4.extract_lane 3
        local.set 4
      end
      loop  ;; label = @2
        local.get 0
        local.get 7
        i32.const 1
        i32.shl
        i32.add
        local.get 5
        i32.load16_u offset=4
        local.tee 2
        i32.const 12
        i32.shl
        local.get 2
        i32.or
        i32.const 252645135
        i32.and
        local.get 1
        i32.load16_u offset=4
        local.tee 2
        i32.const 12
        i32.shl
        local.get 2
        i32.or
        i32.const 252645135
        i32.and
        i32.add
        local.tee 2
        local.get 4
        local.get 1
        i32.load16_u offset=2
        local.tee 4
        i32.const 12
        i32.shl
        local.get 4
        i32.or
        i32.const 252645135
        i32.and
        local.get 5
        i32.load16_u offset=2
        local.tee 4
        i32.const 3855
        i32.and
        i32.add
        local.get 4
        i32.const 12
        i32.shl
        i32.const 252641280
        i32.and
        i32.add
        i32.const 1
        i32.shl
        i32.add
        i32.add
        local.tee 4
        i32.const 15
        i32.shr_u
        i32.const 61680
        i32.and
        local.get 4
        i32.const 3
        i32.shr_u
        i32.const 3855
        i32.and
        i32.or
        i32.store16
        local.get 5
        i32.const 4
        i32.add
        local.set 5
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        local.get 2
        local.set 4
        local.get 7
        i32.const 1
        i32.add
        local.tee 7
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 9058
  ;; Initial table slot: 96
  (func $fn_9058 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 v128)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.load16_u
      local.tee 4
      i32.const 12
      i32.shl
      local.get 4
      i32.or
      i32.const 252645135
      i32.and
      local.get 1
      local.get 2
      i32.add
      local.tee 5
      local.get 2
      i32.add
      local.tee 6
      i32.load16_u
      local.tee 4
      i32.const 3855
      i32.and
      i32.add
      local.get 4
      i32.const 12
      i32.shl
      i32.const 252641280
      i32.and
      i32.add
      local.get 5
      i32.load16_u
      local.tee 4
      i32.const 12
      i32.shl
      local.get 4
      i32.or
      i32.const 252645135
      i32.and
      i32.const 1
      i32.shl
      i32.add
      local.set 4
      block  ;; label = @2
        local.get 3
        i32.const 8
        i32.lt_u
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.const 2
        i32.add
        local.tee 13
        local.tee 8
        local.get 3
        i32.const 2
        i32.shl
        local.tee 10
        i32.add
        local.tee 11
        local.get 2
        i32.const 1
        i32.shl
        local.tee 12
        i32.add
        i32.lt_u
        local.get 0
        local.get 3
        i32.const 1
        i32.shl
        i32.add
        local.tee 9
        local.get 8
        local.get 12
        i32.add
        i32.gt_u
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        local.get 8
        i32.add
        local.tee 2
        local.get 10
        i32.add
        i32.lt_u
        local.get 2
        local.get 9
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 11
        i32.lt_u
        local.get 8
        local.get 9
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 6
        i32.const 2
        i32.add
        local.set 8
        local.get 5
        i32.const 2
        i32.add
        local.set 9
        local.get 13
        local.set 10
        local.get 6
        local.get 3
        i32.const 2147483640
        i32.and
        local.tee 7
        i32.const 2
        i32.shl
        local.tee 2
        i32.add
        local.set 6
        local.get 2
        local.get 5
        i32.add
        local.set 5
        local.get 1
        local.get 2
        i32.add
        local.set 1
        local.get 4
        i32x4.splat
        local.set 14
        i32.const 0
        local.set 4
        loop  ;; label = @3
          local.get 0
          local.get 4
          i32.const 1
          i32.shl
          i32.add
          local.get 9
          local.get 4
          i32.const 2
          i32.shl
          local.tee 2
          i32.add
          local.tee 11
          v128.load align=2
          local.tee 15
          local.get 18
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 18
          i32.const 12
          i32x4.shl
          v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
          v128.and
          local.get 18
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          local.tee 18
          v128.and
          v128.or
          i32.const 2
          i32x4.shl
          local.get 2
          local.get 10
          i32.add
          local.tee 12
          v128.load align=2
          local.tee 17
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 16
          i32.const 12
          i32x4.shl
          v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
          v128.and
          local.get 16
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          v128.and
          v128.or
          local.get 2
          local.get 8
          i32.add
          local.tee 2
          v128.load align=2
          local.tee 16
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 19
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          v128.and
          i32x4.add
          local.get 19
          i32.const 12
          i32x4.shl
          v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
          v128.and
          i32x4.add
          i32.const 1
          i32x4.shl
          i32x4.add
          local.get 14
          local.get 17
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 14
          i32.const 12
          i32x4.shl
          v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
          v128.and
          local.get 14
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          v128.and
          v128.or
          local.get 15
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 14
          i32.const 12
          i32x4.shl
          v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
          v128.and
          local.get 14
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          v128.and
          v128.or
          i32.const 1
          i32x4.shl
          i32x4.add
          local.get 16
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 14
          i32.const 12
          i32x4.shl
          v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
          v128.and
          local.get 14
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          v128.and
          v128.or
          i32x4.add
          local.tee 14
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 14
          i32x4.add
          local.tee 15
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x0000f0f0 0x0000f0f0 0x0000f0f0 0x0000f0f0
          v128.and
          local.get 15
          i32.const 4
          i32x4.shr_u
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          v128.and
          v128.or
          local.get 11
          v128.load offset=16 align=2
          local.tee 15
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 17
          i32.const 12
          i32x4.shl
          v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
          v128.and
          local.get 17
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          v128.and
          v128.or
          i32.const 2
          i32x4.shl
          local.get 12
          v128.load offset=16 align=2
          local.tee 17
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 16
          i32.const 12
          i32x4.shl
          v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
          v128.and
          local.get 16
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          v128.and
          v128.or
          local.get 2
          v128.load offset=16 align=2
          local.tee 16
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 19
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          v128.and
          i32x4.add
          local.get 19
          i32.const 12
          i32x4.shl
          v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
          v128.and
          i32x4.add
          i32.const 1
          i32x4.shl
          i32x4.add
          local.get 14
          local.get 17
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 14
          i32.const 12
          i32x4.shl
          v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
          v128.and
          local.get 14
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          v128.and
          v128.or
          local.get 15
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 14
          i32.const 12
          i32x4.shl
          v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
          v128.and
          local.get 14
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          v128.and
          v128.or
          i32.const 1
          i32x4.shl
          i32x4.add
          local.get 16
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 14
          i32.const 12
          i32x4.shl
          v128.const i32x4 0x0f0f0000 0x0f0f0000 0x0f0f0000 0x0f0f0000
          v128.and
          local.get 14
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          v128.and
          v128.or
          i32x4.add
          local.tee 14
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 14
          i32x4.add
          local.tee 15
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x0000f0f0 0x0000f0f0 0x0000f0f0 0x0000f0f0
          v128.and
          local.get 15
          i32.const 4
          i32x4.shr_u
          v128.const i32x4 0x00000f0f 0x00000f0f 0x00000f0f 0x00000f0f
          v128.and
          v128.or
          i16x8.narrow_i32x4_u
          v128.store align=2
          local.get 4
          i32.const 8
          i32.add
          local.tee 4
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 7
        i32.eq
        br_if 1 (;@1;)
        local.get 14
        i32x4.extract_lane 3
        local.set 4
      end
      loop  ;; label = @2
        local.get 0
        local.get 7
        i32.const 1
        i32.shl
        i32.add
        local.get 1
        i32.load16_u offset=4
        local.tee 2
        i32.const 12
        i32.shl
        local.get 2
        i32.or
        i32.const 252645135
        i32.and
        local.get 5
        i32.load16_u offset=4
        local.tee 2
        i32.const 12
        i32.shl
        local.get 2
        i32.or
        i32.const 252645135
        i32.and
        i32.const 1
        i32.shl
        i32.add
        local.get 6
        i32.load16_u offset=4
        local.tee 2
        i32.const 12
        i32.shl
        local.get 2
        i32.or
        i32.const 252645135
        i32.and
        i32.add
        local.tee 2
        local.get 4
        local.get 5
        i32.load16_u offset=2
        local.tee 4
        i32.const 12
        i32.shl
        local.get 4
        i32.or
        i32.const 252645135
        i32.and
        i32.const 2
        i32.shl
        local.get 1
        i32.load16_u offset=2
        local.tee 4
        i32.const 12
        i32.shl
        local.get 4
        i32.or
        i32.const 252645135
        i32.and
        local.get 6
        i32.load16_u offset=2
        local.tee 4
        i32.const 3855
        i32.and
        i32.add
        local.get 4
        i32.const 12
        i32.shl
        i32.const 252641280
        i32.and
        i32.add
        i32.const 1
        i32.shl
        i32.add
        i32.add
        i32.add
        local.tee 4
        i32.const 16
        i32.shr_u
        i32.const 61680
        i32.and
        local.get 4
        i32.const 4
        i32.shr_u
        i32.const 3855
        i32.and
        i32.or
        i32.store16
        local.get 6
        i32.const 4
        i32.add
        local.set 6
        local.get 5
        i32.const 4
        i32.add
        local.set 5
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        local.get 2
        local.set 4
        local.get 7
        i32.const 1
        i32.add
        local.tee 7
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 9059
  ;; Public source: decltype(auto) std::__2::__variant_detail::__visitation::__base::__dispatcher<1ul, 1ul>::__dispatch[abi:nn190106]<std::__2::__variant_detail::__visitation::__variant::__value_visitor<std::__2::__convert_to_bool<std::__2::equal_to<void>>>&&, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, SkPaint, int> const&, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, SkPaint, int> const&>(std::__2::__variant_detail::__visitation::__variant::__value_visitor<std::__2::__convert_to_bool<std::__2::equal_to<void>>>&&, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, SkPaint, int> const&, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, SkPaint, int> const&) | modules/skparagraph/src/TextStyle.cpp | match: exact
  ;; Initial table slot: 3747
  (func $fn_9059 (type 5) (param i32 i32 i32) (result i32)
    local.get 1
    i32.load
    local.get 2
    i32.load
    i32.eq)
  ;; Function 9060
  ;; Public source: decltype(auto) std::__2::__variant_detail::__visitation::__base::__dispatcher<0ul, 0ul>::__dispatch[abi:nn190106]<std::__2::__variant_detail::__visitation::__variant::__value_visitor<std::__2::__convert_to_bool<std::__2::equal_to<void>>>&&, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, SkPaint, int> const&, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, SkPaint, int> const&>(std::__2::__variant_detail::__visitation::__variant::__value_visitor<std::__2::__convert_to_bool<std::__2::equal_to<void>>>&&, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, SkPaint, int> const&, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, SkPaint, int> const&) | modules/skparagraph/src/TextStyle.cpp | match: exact
  ;; Initial table slot: 3746
  (func $fn_9060 (type 5) (param i32 i32 i32) (result i32)
    local.get 1
    local.get 2
    call $fn_5189)
  ;; Function 9061
  ;; Public source: decltype(auto) std::__2::__variant_detail::__visitation::__base::__dispatcher<1ul, 1ul>::__dispatch[abi:nn190106]<std::__2::__variant_detail::__visitation::__variant::__value_visitor<std::__2::__convert_to_bool<std::__2::not_equal_to<void>>>&&, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, SkPaint, int> const&, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, SkPaint, int> const&>(std::__2::__variant_detail::__visitation::__variant::__value_visitor<std::__2::__convert_to_bool<std::__2::not_equal_to<void>>>&&, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, SkPaint, int> const&, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, SkPaint, int> const&) | modules/skparagraph/src/TextStyle.cpp | match: exact
  ;; Initial table slot: 3745
  (func $fn_9061 (type 5) (param i32 i32 i32) (result i32)
    local.get 1
    i32.load
    local.get 2
    i32.load
    i32.ne)
  ;; Function 9062
  ;; Public source: decltype(auto) std::__2::__variant_detail::__visitation::__base::__dispatcher<0ul, 0ul>::__dispatch[abi:nn190106]<std::__2::__variant_detail::__visitation::__variant::__value_visitor<std::__2::__convert_to_bool<std::__2::not_equal_to<void>>>&&, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, SkPaint, int> const&, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, SkPaint, int> const&>(std::__2::__variant_detail::__visitation::__variant::__value_visitor<std::__2::__convert_to_bool<std::__2::not_equal_to<void>>>&&, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, SkPaint, int> const&, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, SkPaint, int> const&) | modules/skparagraph/src/TextStyle.cpp | match: exact
  ;; Initial table slot: 3744
  (func $fn_9062 (type 5) (param i32 i32 i32) (result i32)
    local.get 1
    local.get 2
    call $fn_5189
    i32.const 1
    i32.xor)
  ;; Function 9063
  ;; Initial table slot: 95
  (func $fn_9063 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 i32 i32 i32 i32 i32 i32)
    local.get 3
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      local.get 2
      i32.add
      local.set 6
      block  ;; label = @2
        local.get 3
        i32.const 8
        i32.le_u
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        local.get 1
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        i32.const 2
        i32.sub
        local.tee 2
        i32.add
        i32.lt_u
        local.get 6
        local.get 0
        local.get 3
        i32.const 1
        i32.shl
        i32.add
        local.tee 8
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        i32.lt_u
        local.get 1
        local.get 8
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 6
        local.get 3
        local.get 3
        i32.const 7
        i32.and
        local.tee 2
        i32.const 8
        local.get 2
        select
        i32.sub
        local.tee 7
        i32.const 2
        i32.shl
        local.tee 2
        i32.add
        local.get 1
        local.get 2
        i32.add
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          local.get 6
          local.get 2
          i32.const 2
          i32.shl
          local.tee 9
          i32.add
          local.tee 11
          v128.load align=2
          local.get 5
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 5
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
          v128.and
          local.get 5
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          local.tee 5
          v128.and
          v128.or
          local.get 1
          local.get 9
          i32.add
          local.tee 9
          v128.load align=2
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 4
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
          v128.and
          local.get 4
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          v128.and
          v128.or
          i32x4.add
          local.tee 4
          i32.const 17
          i32x4.shr_u
          v128.const i32x4 0x000007e0 0x000007e0 0x000007e0 0x000007e0
          v128.and
          local.get 4
          i32.const 1
          i32x4.shr_u
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          v128.and
          v128.or
          local.get 11
          v128.load offset=16 align=2
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 4
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
          v128.and
          local.get 4
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          v128.and
          v128.or
          local.get 9
          v128.load offset=16 align=2
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 4
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
          v128.and
          local.get 4
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          v128.and
          v128.or
          i32x4.add
          local.tee 4
          i32.const 17
          i32x4.shr_u
          v128.const i32x4 0x000007e0 0x000007e0 0x000007e0 0x000007e0
          v128.and
          local.get 4
          i32.const 1
          i32x4.shr_u
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          v128.and
          v128.or
          i16x8.narrow_i32x4_u
          v128.store align=2
          local.get 2
          i32.const 8
          i32.add
          local.tee 2
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
        local.set 1
        local.set 6
      end
      loop  ;; label = @2
        local.get 0
        local.get 7
        i32.const 1
        i32.shl
        i32.add
        local.get 6
        i32.load16_u
        local.tee 2
        i32.const 16
        i32.shl
        local.get 2
        i32.or
        i32.const 132184095
        i32.and
        local.get 1
        i32.load16_u
        local.tee 2
        i32.const 16
        i32.shl
        local.get 2
        i32.or
        i32.const 132184095
        i32.and
        i32.add
        local.tee 2
        i32.const 17
        i32.shr_u
        i32.const 2016
        i32.and
        local.get 2
        i32.const 1
        i32.shr_u
        i32.const 63519
        i32.and
        i32.or
        i32.store16
        local.get 6
        i32.const 4
        i32.add
        local.set 6
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        local.get 7
        i32.const 1
        i32.add
        local.tee 7
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 9064
  ;; Public source: decltype(auto) std::__2::__variant_detail::__visitation::__base::__dispatcher<1ul, 1ul>::__dispatch[abi:nn190106]<void std::__2::__variant_detail::__assignment<std::__2::__variant_detail::__traits<SkPaint, int>>::__generic_assign[abi:nn190106]<std::__2::__variant_detail::__copy_assignment<std::__2::__variant_detail::__traits<SkPaint, int>, (std::__2::__variant_detail::_Trait)1> const&>(std::__2::__variant_detail::__copy_assignment<std::__2::__variant_detail::__traits<SkPaint, int>, (std::__2::__variant_detail::_Trait)1> const&)::'lambda'(std::__2::__variant_detail::__copy_assignment<std::__2::__variant_detail::__traits<SkPaint, int>, (std::__2::__variant_detail::_Trait)1> const&, auto&&)&&, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, SkPaint, int>&, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, SkPaint, int> const&>(std::__2::__variant_detail::__copy_assignment<std::__2::__variant_detail::__traits<SkPaint, int>, (std::__2::__variant_detail::_Trait)1> const&, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, SkPaint, int>&, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, SkPaint, int> const&) | modules/skparagraph/src/OneLineShaper.cpp (shared by several files) | match: exact
  ;; Initial table slot: 3743
  (func $fn_9064 (type 4) (param i32 i32 i32)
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
        i32.const 943408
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
  ;; Function 9065
  ;; Public source: decltype(auto) std::__2::__variant_detail::__visitation::__base::__dispatcher<0ul, 0ul>::__dispatch[abi:nn190106]<void std::__2::__variant_detail::__assignment<std::__2::__variant_detail::__traits<SkPaint, int>>::__generic_assign[abi:nn190106]<std::__2::__variant_detail::__copy_assignment<std::__2::__variant_detail::__traits<SkPaint, int>, (std::__2::__variant_detail::_Trait)1> const&>(std::__2::__variant_detail::__copy_assignment<std::__2::__variant_detail::__traits<SkPaint, int>, (std::__2::__variant_detail::_Trait)1> const&)::'lambda'(std::__2::__variant_detail::__copy_assignment<std::__2::__variant_detail::__traits<SkPaint, int>, (std::__2::__variant_detail::_Trait)1> const&, auto&&)&&, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, SkPaint, int>&, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, SkPaint, int> const&>(std::__2::__variant_detail::__copy_assignment<std::__2::__variant_detail::__traits<SkPaint, int>, (std::__2::__variant_detail::_Trait)1> const&, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, SkPaint, int>&, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, SkPaint, int> const&) | modules/skparagraph/src/OneLineShaper.cpp (shared by several files) | match: close
  ;; Initial table slot: 3742
  (func $fn_9065 (type 4) (param i32 i32 i32)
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
          call $fn_1212
          br 2 (;@1;)
        end
        local.get 3
        i32.const 943408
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
      call $fn_286
      drop
      local.get 0
      i32.const 0
      i32.store8 offset=52
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 9066
  ;; Initial table slot: 94
  (func $fn_9066 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 3
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      local.get 2
      i32.add
      local.tee 6
      local.get 2
      i32.add
      local.set 7
      block  ;; label = @2
        local.get 3
        i32.const 8
        i32.le_u
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        i32.const 2
        i32.sub
        local.tee 9
        local.get 2
        i32.const 1
        i32.shl
        i32.add
        i32.lt_u
        local.get 7
        local.get 0
        local.get 3
        i32.const 1
        i32.shl
        i32.add
        local.tee 10
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 6
        local.get 10
        i32.lt_u
        local.get 0
        local.get 2
        local.get 9
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 9
        i32.lt_u
        local.get 1
        local.get 10
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 6
        local.get 3
        local.get 3
        i32.const 7
        i32.and
        local.tee 2
        i32.const 8
        local.get 2
        select
        i32.sub
        local.tee 8
        i32.const 2
        i32.shl
        local.tee 2
        i32.add
        local.get 2
        local.get 7
        i32.add
        local.get 1
        local.get 2
        i32.add
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          local.get 1
          local.get 2
          i32.const 2
          i32.shl
          local.tee 11
          i32.add
          local.tee 13
          v128.load align=2
          local.get 5
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 4
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
          v128.and
          local.get 4
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          local.tee 5
          v128.and
          v128.or
          local.get 6
          local.get 11
          i32.add
          local.tee 14
          v128.load align=2
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 4
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
          v128.and
          local.get 4
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          v128.and
          v128.or
          i32.const 1
          i32x4.shl
          i32x4.add
          local.get 7
          local.get 11
          i32.add
          local.tee 11
          v128.load align=2
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 4
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
          v128.and
          local.get 4
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          v128.and
          v128.or
          i32x4.add
          local.tee 4
          i32.const 18
          i32x4.shr_u
          v128.const i32x4 0x000007e0 0x000007e0 0x000007e0 0x000007e0
          v128.and
          local.get 4
          i32.const 2
          i32x4.shr_u
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          v128.and
          v128.or
          local.get 13
          v128.load offset=16 align=2
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 4
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
          v128.and
          local.get 4
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          v128.and
          v128.or
          local.get 14
          v128.load offset=16 align=2
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 4
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
          v128.and
          local.get 4
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          v128.and
          v128.or
          i32.const 1
          i32x4.shl
          i32x4.add
          local.get 11
          v128.load offset=16 align=2
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 4
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
          v128.and
          local.get 4
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          v128.and
          v128.or
          i32x4.add
          local.tee 4
          i32.const 18
          i32x4.shr_u
          v128.const i32x4 0x000007e0 0x000007e0 0x000007e0 0x000007e0
          v128.and
          local.get 4
          i32.const 2
          i32x4.shr_u
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          v128.and
          v128.or
          i16x8.narrow_i32x4_u
          v128.store align=2
          local.get 2
          i32.const 8
          i32.add
          local.tee 2
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
        local.set 1
        local.set 7
        local.set 6
      end
      loop  ;; label = @2
        local.get 0
        local.get 8
        i32.const 1
        i32.shl
        i32.add
        local.get 1
        i32.load16_u
        local.tee 2
        i32.const 16
        i32.shl
        local.get 2
        i32.or
        i32.const 132184095
        i32.and
        local.get 6
        i32.load16_u
        local.tee 2
        i32.const 16
        i32.shl
        local.get 2
        i32.or
        i32.const 132184095
        i32.and
        i32.const 1
        i32.shl
        i32.add
        local.get 7
        i32.load16_u
        local.tee 2
        i32.const 16
        i32.shl
        local.get 2
        i32.or
        i32.const 132184095
        i32.and
        i32.add
        local.tee 2
        i32.const 18
        i32.shr_u
        i32.const 2016
        i32.and
        local.get 2
        i32.const 2
        i32.shr_u
        i32.const 63519
        i32.and
        i32.or
        i32.store16
        local.get 7
        i32.const 4
        i32.add
        local.set 7
        local.get 6
        i32.const 4
        i32.add
        local.set 6
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        local.get 8
        i32.const 1
        i32.add
        local.tee 8
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 9067
  ;; Initial table slot: 3736
  (func $fn_9067 (type 2) (param i32 i32)
    local.get 1
    i32.load offset=8
    local.set 1
    local.get 0
    i32.const 1
    i32.store8 offset=4
    local.get 0
    local.get 1
    i32.store)
  ;; Function 9068
  ;; Public source: SkBlendModeBlender::getTypeName() const | src/core/SkBlendModeBlender.cpp | match: exact
  ;; Initial table slot: 3734
  (func $fn_9068 (type 1) (param i32) (result i32)
    i32.const 41739)
  ;; Function 9069
  ;; Initial table slot: 3733
  (func $fn_9069 (type 1) (param i32) (result i32)
    i32.const 3563)
  ;; Function 9070
  ;; Initial table slot: 3737
  (func $fn_9070 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load offset=8
    local.get 1
    i32.load
    call $fn_2488
    i32.const 1)
  ;; Function 9071
  ;; Initial table slot: 3735
  (func $fn_9071 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    i32.load offset=8
    local.get 1
    i32.load
    i32.load offset=28
    call_indirect (type 2))
  ;; Function 9072
  ;; Initial table slot: 93
  (func $fn_9072 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 3
        i32.const 8
        i32.lt_u
        if  ;; label = @3
          local.get 1
          local.set 2
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 0
          local.get 1
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          i32.ge_u
          br_if 0 (;@3;)
          local.get 1
          local.get 0
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          i32.ge_u
          br_if 0 (;@3;)
          local.get 1
          local.set 2
          br 1 (;@2;)
        end
        local.get 1
        local.get 3
        i32.const 2147483640
        i32.and
        local.tee 7
        i32.const 2
        i32.shl
        i32.add
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 8
          i32.const 1
          i32.shl
          i32.add
          local.get 1
          local.get 8
          i32.const 2
          i32.shl
          i32.add
          local.tee 9
          v128.load align=2
          local.tee 4
          local.get 5
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 5
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
          v128.and
          local.get 5
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          local.tee 5
          v128.and
          v128.or
          local.get 4
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 4
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
          v128.and
          local.get 4
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          v128.and
          v128.or
          i32x4.add
          local.tee 4
          i32.const 17
          i32x4.shr_u
          v128.const i32x4 0x000007e0 0x000007e0 0x000007e0 0x000007e0
          v128.and
          local.get 4
          i32.const 1
          i32x4.shr_u
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          v128.and
          v128.or
          local.get 9
          v128.load offset=16 align=2
          local.tee 4
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 6
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
          v128.and
          local.get 6
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          v128.and
          v128.or
          local.get 4
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 4
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
          v128.and
          local.get 4
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          v128.and
          v128.or
          i32x4.add
          local.tee 4
          i32.const 17
          i32x4.shr_u
          v128.const i32x4 0x000007e0 0x000007e0 0x000007e0 0x000007e0
          v128.and
          local.get 4
          i32.const 1
          i32x4.shr_u
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          v128.and
          v128.or
          i16x8.narrow_i32x4_u
          v128.store align=2
          local.get 8
          i32.const 8
          i32.add
          local.tee 8
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 7
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 0
        local.get 7
        i32.const 1
        i32.shl
        i32.add
        local.get 2
        v128.load32_zero align=2
        i32x4.extend_low_i16x8_u
        local.tee 4
        i32.const 16
        i32x4.shl
        v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
        v128.and
        local.get 4
        v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
        v128.and
        v128.or
        local.tee 4
        i32x4.extract_lane 1
        local.get 4
        i32x4.extract_lane 0
        i32.add
        local.tee 1
        i32.const 17
        i32.shr_u
        i32.const 2016
        i32.and
        local.get 1
        i32.const 1
        i32.shr_u
        i32.const 63519
        i32.and
        i32.or
        i32.store16
        local.get 2
        i32.const 4
        i32.add
        local.set 2
        local.get 7
        i32.const 1
        i32.add
        local.tee 7
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 9073
  ;; Initial table slot: 3563
  (func $fn_9073 (type 2) (param i32 i32)
    (local i32)
    local.get 1
    call $fn_269
    local.tee 2
    i32.const 29
    i32.ge_u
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
    i32.const 0
    local.get 2
    local.get 1
    i32.load8_u offset=97
    select
    call $fn_5093
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 0
    local.get 1
    i32.store)
  ;; Function 9074
  ;; Public source: SkImageGenerator::~SkImageGenerator() | src/codec/SkCodecImageGenerator.cpp (shared by several files) | match: exact
  ;; Initial table slot: 3722
  (func $fn_9074 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 943316
    i32.store
    local.get 0
    i32.const 4
    i32.add
    call $fn_211
    drop
    local.get 0)
  ;; Function 9075
  ;; Initial table slot: 92
  (func $fn_9075 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.add
      local.set 8
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 8
          i32.lt_u
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          local.get 1
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          local.tee 2
          i32.add
          i32.lt_u
          local.get 8
          local.get 0
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          local.tee 7
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          i32.lt_u
          local.get 1
          local.get 7
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 8
          local.get 3
          i32.const 2147483640
          i32.and
          local.tee 9
          i32.const 2
          i32.shl
          local.tee 2
          i32.add
          local.set 7
          local.get 1
          local.get 2
          i32.add
          local.set 2
          loop  ;; label = @4
            local.get 0
            local.get 10
            i32.const 1
            i32.shl
            i32.add
            local.get 1
            local.get 10
            i32.const 2
            i32.shl
            local.tee 11
            i32.add
            local.tee 12
            v128.load align=2
            local.tee 4
            local.get 6
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 5
            v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
            local.tee 6
            v128.and
            local.get 4
            v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
            v128.and
            i32x4.add
            local.get 4
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
            v128.and
            v128.or
            local.get 5
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
            v128.and
            i32x4.add
            local.get 8
            local.get 11
            i32.add
            local.tee 11
            v128.load align=2
            local.tee 4
            v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 5
            v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
            v128.and
            i32x4.add
            local.get 5
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
            v128.and
            i32x4.add
            local.get 4
            v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
            v128.and
            local.get 4
            v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
            v128.and
            v128.or
            i32x4.add
            local.tee 4
            i32.const 18
            i32x4.shr_u
            v128.const i32x4 0x000007e0 0x000007e0 0x000007e0 0x000007e0
            v128.and
            local.get 4
            i32.const 2
            i32x4.shr_u
            v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
            v128.and
            v128.or
            local.get 12
            v128.load offset=16 align=2
            local.tee 4
            v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 5
            v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
            v128.and
            local.get 4
            v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
            v128.and
            i32x4.add
            local.get 4
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
            v128.and
            v128.or
            local.get 5
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
            v128.and
            i32x4.add
            local.get 11
            v128.load offset=16 align=2
            local.tee 4
            v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 5
            v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
            v128.and
            i32x4.add
            local.get 5
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
            v128.and
            i32x4.add
            local.get 4
            v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
            v128.and
            local.get 4
            v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
            v128.and
            v128.or
            i32x4.add
            local.tee 4
            i32.const 18
            i32x4.shr_u
            v128.const i32x4 0x000007e0 0x000007e0 0x000007e0 0x000007e0
            v128.and
            local.get 4
            i32.const 2
            i32x4.shr_u
            v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
            v128.and
            v128.or
            i16x8.narrow_i32x4_u
            v128.store align=2
            local.get 10
            i32.const 8
            i32.add
            local.tee 10
            local.get 9
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          local.get 9
          i32.eq
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 1
        local.set 2
        local.get 8
        local.set 7
      end
      loop  ;; label = @2
        local.get 0
        local.get 9
        i32.const 1
        i32.shl
        i32.add
        local.get 2
        i32.load16_u offset=2
        local.tee 1
        i32.const 63519
        i32.and
        local.get 2
        i32.load16_u
        local.tee 8
        i32.const 63519
        i32.and
        i32.add
        local.get 8
        i32.const 16
        i32.shl
        i32.const 132120576
        i32.and
        i32.or
        local.get 1
        i32.const 16
        i32.shl
        i32.const 132120576
        i32.and
        i32.add
        local.get 7
        i32.load16_u
        local.tee 1
        i32.const 63519
        i32.and
        i32.add
        local.get 1
        i32.const 16
        i32.shl
        i32.const 132120576
        i32.and
        i32.add
        local.get 7
        i32.load16_u offset=2
        local.tee 1
        i32.const 16
        i32.shl
        local.get 1
        i32.or
        i32.const 132184095
        i32.and
        i32.add
        local.tee 1
        i32.const 18
        i32.shr_u
        i32.const 2016
        i32.and
        local.get 1
        i32.const 2
        i32.shr_u
        i32.const 63519
        i32.and
        i32.or
        i32.store16
        local.get 7
        i32.const 4
        i32.add
        local.set 7
        local.get 2
        i32.const 4
        i32.add
        local.set 2
        local.get 9
        i32.const 1
        i32.add
        local.tee 9
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 9076
  ;; Initial table slot: 91
  (func $fn_9076 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.add
      local.tee 10
      local.get 2
      i32.add
      local.set 11
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 8
          i32.lt_u
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          local.tee 7
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          i32.lt_u
          local.get 11
          local.get 0
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          local.tee 8
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          local.get 7
          i32.add
          i32.lt_u
          local.get 8
          local.get 10
          i32.gt_u
          i32.and
          br_if 0 (;@3;)
          local.get 0
          local.get 7
          i32.lt_u
          local.get 1
          local.get 8
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 10
          local.get 3
          i32.const 2147483640
          i32.and
          local.tee 9
          i32.const 2
          i32.shl
          local.tee 2
          i32.add
          local.set 7
          local.get 2
          local.get 11
          i32.add
          local.set 8
          local.get 1
          local.get 2
          i32.add
          local.set 2
          loop  ;; label = @4
            local.get 0
            local.get 12
            i32.const 1
            i32.shl
            i32.add
            local.get 1
            local.get 12
            i32.const 2
            i32.shl
            local.tee 13
            i32.add
            local.tee 14
            v128.load align=2
            local.tee 5
            local.get 6
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
            v128.and
            local.get 4
            v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
            local.tee 6
            v128.and
            v128.or
            local.get 5
            v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
            v128.and
            i32x4.add
            local.get 4
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
            v128.and
            i32x4.add
            local.get 11
            local.get 13
            i32.add
            local.tee 15
            v128.load align=2
            local.tee 5
            v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
            v128.and
            i32x4.add
            local.get 4
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
            v128.and
            i32x4.add
            local.get 5
            v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
            v128.and
            i32x4.add
            local.get 4
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
            v128.and
            i32x4.add
            local.get 10
            local.get 13
            i32.add
            local.tee 13
            v128.load align=2
            local.tee 5
            v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
            v128.and
            local.get 4
            v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
            v128.and
            v128.or
            local.get 5
            v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
            v128.and
            i32x4.add
            local.get 4
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
            v128.and
            i32x4.add
            i32.const 1
            i32x4.shl
            i32x4.add
            local.tee 4
            i32.const 19
            i32x4.shr_u
            v128.const i32x4 0x000007e0 0x000007e0 0x000007e0 0x000007e0
            v128.and
            local.get 4
            i32.const 3
            i32x4.shr_u
            v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
            v128.and
            v128.or
            local.get 14
            v128.load offset=16 align=2
            local.tee 5
            v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
            v128.and
            local.get 4
            v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
            v128.and
            v128.or
            local.get 5
            v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
            v128.and
            i32x4.add
            local.get 4
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
            v128.and
            i32x4.add
            local.get 15
            v128.load offset=16 align=2
            local.tee 5
            v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
            v128.and
            i32x4.add
            local.get 4
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
            v128.and
            i32x4.add
            local.get 5
            v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
            v128.and
            i32x4.add
            local.get 4
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
            v128.and
            i32x4.add
            local.get 13
            v128.load offset=16 align=2
            local.tee 5
            v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
            v128.and
            local.get 4
            v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
            v128.and
            v128.or
            local.get 5
            v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
            i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
            i32x4.extend_low_i16x8_u
            local.tee 4
            v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
            v128.and
            i32x4.add
            local.get 4
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
            v128.and
            i32x4.add
            i32.const 1
            i32x4.shl
            i32x4.add
            local.tee 4
            i32.const 19
            i32x4.shr_u
            v128.const i32x4 0x000007e0 0x000007e0 0x000007e0 0x000007e0
            v128.and
            local.get 4
            i32.const 3
            i32x4.shr_u
            v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
            v128.and
            v128.or
            i16x8.narrow_i32x4_u
            v128.store align=2
            local.get 12
            i32.const 8
            i32.add
            local.tee 12
            local.get 9
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          local.get 9
          i32.eq
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 1
        local.set 2
        local.get 11
        local.set 8
        local.get 10
        local.set 7
      end
      loop  ;; label = @2
        local.get 0
        local.get 9
        i32.const 1
        i32.shl
        i32.add
        local.get 2
        i32.load16_u
        local.tee 1
        i32.const 16
        i32.shl
        local.get 1
        i32.or
        i32.const 132184095
        i32.and
        local.get 2
        i32.load16_u offset=2
        local.tee 1
        i32.const 63519
        i32.and
        i32.add
        local.get 1
        i32.const 16
        i32.shl
        i32.const 132120576
        i32.and
        i32.add
        local.get 8
        i32.load16_u
        local.tee 1
        i32.const 63519
        i32.and
        i32.add
        local.get 1
        i32.const 16
        i32.shl
        i32.const 132120576
        i32.and
        i32.add
        local.get 8
        i32.load16_u offset=2
        local.tee 1
        i32.const 63519
        i32.and
        i32.add
        local.get 1
        i32.const 16
        i32.shl
        i32.const 132120576
        i32.and
        i32.add
        local.get 7
        i32.load16_u
        local.tee 1
        i32.const 16
        i32.shl
        local.get 1
        i32.or
        i32.const 132184095
        i32.and
        local.get 7
        i32.load16_u offset=2
        local.tee 1
        i32.const 63519
        i32.and
        i32.add
        local.get 1
        i32.const 16
        i32.shl
        i32.const 132120576
        i32.and
        i32.add
        i32.const 1
        i32.shl
        i32.add
        local.tee 1
        i32.const 19
        i32.shr_u
        i32.const 2016
        i32.and
        local.get 1
        i32.const 3
        i32.shr_u
        i32.const 63519
        i32.and
        i32.or
        i32.store16
        local.get 8
        i32.const 4
        i32.add
        local.set 8
        local.get 7
        i32.const 4
        i32.add
        local.set 7
        local.get 2
        i32.const 4
        i32.add
        local.set 2
        local.get 9
        i32.const 1
        i32.add
        local.tee 9
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 9077
  ;; Initial table slot: 90
  (func $fn_9077 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 v128 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.load16_u
      local.tee 2
      i32.const 16
      i32.shl
      local.get 2
      i32.or
      i32.const 132184095
      i32.and
      local.set 2
      block  ;; label = @2
        local.get 3
        i32.const 8
        i32.lt_u
        br_if 0 (;@2;)
        local.get 1
        i32.const 2
        i32.add
        local.tee 9
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.get 0
        i32.gt_u
        local.get 9
        local.get 0
        local.get 3
        i32.const 1
        i32.shl
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 1
        local.get 3
        i32.const 2147483640
        i32.and
        local.tee 8
        i32.const 2
        i32.shl
        i32.add
        local.set 1
        local.get 2
        i32x4.splat
        local.set 4
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          local.get 9
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          local.tee 10
          v128.load align=2
          local.tee 5
          local.get 6
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 6
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
          v128.and
          local.get 6
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          local.tee 6
          v128.and
          v128.or
          i32.const 1
          i32x4.shl
          local.get 4
          local.get 5
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 4
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
          v128.and
          local.get 4
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          v128.and
          v128.or
          local.tee 4
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 4
          i32x4.add
          local.tee 5
          i32.const 18
          i32x4.shr_u
          v128.const i32x4 0x000007e0 0x000007e0 0x000007e0 0x000007e0
          v128.and
          local.get 5
          i32.const 2
          i32x4.shr_u
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          v128.and
          v128.or
          local.get 10
          v128.load offset=16 align=2
          local.tee 5
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 7
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
          v128.and
          local.get 7
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          v128.and
          v128.or
          i32.const 1
          i32x4.shl
          local.get 4
          local.get 5
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 4
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
          v128.and
          local.get 4
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          v128.and
          v128.or
          local.tee 4
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 4
          i32x4.add
          local.tee 5
          i32.const 18
          i32x4.shr_u
          v128.const i32x4 0x000007e0 0x000007e0 0x000007e0 0x000007e0
          v128.and
          local.get 5
          i32.const 2
          i32x4.shr_u
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          v128.and
          v128.or
          i16x8.narrow_i32x4_u
          v128.store align=2
          local.get 2
          i32.const 8
          i32.add
          local.tee 2
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 8
        i32.eq
        br_if 1 (;@1;)
        local.get 4
        i32x4.extract_lane 3
        local.set 2
      end
      loop  ;; label = @2
        local.get 0
        local.get 8
        i32.const 1
        i32.shl
        i32.add
        local.get 1
        i32.load16_u offset=4
        local.tee 9
        i32.const 16
        i32.shl
        local.get 9
        i32.or
        i32.const 132184095
        i32.and
        local.tee 9
        local.get 2
        local.get 1
        i32.load16_u offset=2
        local.tee 2
        i32.const 16
        i32.shl
        local.get 2
        i32.or
        i32.const 132184095
        i32.and
        i32.const 1
        i32.shl
        i32.add
        i32.add
        local.tee 2
        i32.const 18
        i32.shr_u
        i32.const 2016
        i32.and
        local.get 2
        i32.const 2
        i32.shr_u
        i32.const 63519
        i32.and
        i32.or
        i32.store16
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        local.get 9
        local.set 2
        local.get 8
        i32.const 1
        i32.add
        local.tee 8
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 9078
  ;; Initial table slot: 3708
  (func $fn_9078 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 943136
    i32.store
    local.get 0
    i32.const 76
    i32.add
    call $fn_962
    block  ;; label = @1
      local.get 0
      i32.load offset=72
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
    i32.const 60
    i32.add
    call $fn_339
    drop
    block  ;; label = @1
      local.get 0
      i32.load offset=56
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
      i32.const 8
      i32.add
      call $fn_339
      drop
      local.get 1
      i32.load offset=4
      local.set 2
      local.get 1
      i32.const 0
      i32.store offset=4
      local.get 2
      if  ;; label = @2
        local.get 2
        local.get 2
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 1
      call $free
    end
    local.get 0
    call $fn_1563)
  ;; Function 9079
  ;; Initial table slot: 3720
  (func $fn_9079 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i64)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 48
    i32.add
    local.tee 5
    i32.const 0
    i32.store offset=8
    local.get 5
    i64.const 0
    i64.store align=4
    local.get 5
    i64.const 0
    i64.store offset=16 align=4
    local.get 5
    i32.const 0
    i32.store offset=12
    local.get 5
    i64.const 0
    i64.store offset=24 align=4
    local.get 2
    i32.load
    local.set 3
    local.get 2
    i32.const 0
    i32.store
    local.get 4
    local.get 3
    i32.store offset=44
    local.get 4
    i32.const 16
    i32.add
    local.tee 2
    local.get 1
    i32.const 8
    i32.add
    local.get 4
    i32.const 44
    i32.add
    call $fn_1343
    local.get 2
    i32.load offset=4
    local.tee 3
    i32.const 30
    i32.ge_u
    if  ;; label = @1
      unreachable
    end
    local.get 5
    local.get 2
    local.get 4
    i64.load32_s offset=28
    local.get 3
    i32.const 2
    i32.shl
    i32.const 129996
    i32.add
    i64.load32_s
    i64.mul
    local.tee 7
    i32.wrap_i64
    i32.const 0
    local.get 7
    i64.const 2147483648
    i64.lt_u
    select
    call $via_image_encode_to_bytes_623
    local.set 3
    local.get 2
    call $fn_211
    drop
    block  ;; label = @1
      local.get 4
      i32.load offset=44
      local.tee 2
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
    block  ;; label = @1
      local.get 3
      if  ;; label = @2
        local.get 4
        local.get 5
        i64.load offset=4 align=4
        i64.store offset=16
        local.get 5
        i32.load offset=12
        local.tee 3
        if  ;; label = @3
          local.get 3
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 4
        i32.const 24
        i32.add
        local.tee 2
        local.get 3
        i32.store
        local.get 2
        local.get 5
        i64.load offset=16 align=4
        i64.store offset=4 align=4
        local.get 4
        local.get 5
        i64.load offset=24 align=4
        i64.store offset=36 align=4
        local.get 4
        i32.const 12
        i32.add
        local.set 6
        local.get 1
        i32.load offset=8
        local.tee 3
        if  ;; label = @3
          local.get 3
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 6
        local.get 3
        i32.store
        local.get 4
        i32.const 16
        i32.add
        local.get 6
        call $fn_2684
        block  ;; label = @3
          local.get 4
          i32.load offset=12
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          call $free
        end
        local.get 1
        i32.load offset=56
        local.tee 6
        i32.const 8
        i32.add
        local.set 3
        local.get 6
        i32.const 1
        i32.atomic.rmw.sub offset=8
        i32.const 0
        i32.le_s
        if  ;; label = @3
          local.get 3
          call $fn_253
        end
        local.get 1
        i32.load offset=56
        i32.load offset=4
        local.get 2
        local.get 4
        i32.load offset=16
        local.get 4
        i32.load offset=20
        call $fn_3279
        local.get 3
        i32.const 1
        i32.atomic.rmw.add
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 3
          i32.const 1
          call $fn_255
        end
        if  ;; label = @3
          local.get 5
          i32.load
          local.tee 1
          if  ;; label = @4
            local.get 1
            i32.const 2
            i32.store8 offset=85
          end
          local.get 0
          local.get 5
          call $fn_873
          local.get 2
          call $fn_211
          drop
          br 2 (;@1;)
        end
        local.get 2
        call $fn_211
        drop
      end
      local.get 0
      i32.const 0
      i32.store
    end
    local.get 5
    call $fn_246
    local.get 4
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 9080
  ;; Initial table slot: 3711
  (func $fn_9080 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 3
    i32.store offset=40
    local.get 1
    i32.const 60
    i32.add
    local.set 6
    local.get 1
    i32.const 1
    i32.atomic.rmw.sub offset=60
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 6
      call $fn_253
    end
    local.get 1
    i32.const 72
    i32.add
    local.set 5
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=72
        local.tee 7
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 7
        i32.load offset=12
        i32.ne
        br_if 0 (;@2;)
        local.get 4
        i32.load
        local.get 5
        i32.load
        i32.load offset=8
        call $via_image_reinterpret_color_space_1028
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.load
        local.tee 1
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 0
        local.get 1
        i32.store
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=56
      local.tee 1
      if  ;; label = @2
        local.get 1
        i32.const 1
        i32.atomic.rmw.add
        drop
      end
      local.get 2
      local.get 1
      i32.store offset=4
      block  ;; label = @2
        local.get 4
        i32.load
        local.tee 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          i32.const 0
          i32.store
          local.get 2
          i32.const 8
          i32.add
          local.get 2
          i32.const 4
          i32.add
          local.get 2
          i32.const 40
          i32.add
          local.get 2
          call $fn_2465
          drop
          br 1 (;@2;)
        end
        local.get 1
        i32.const 1
        i32.atomic.rmw.add
        drop
        local.get 2
        local.get 1
        i32.store
        local.get 2
        i32.const 8
        i32.add
        local.get 2
        i32.const 4
        i32.add
        local.get 2
        i32.const 40
        i32.add
        local.get 2
        call $fn_2465
        drop
        local.get 1
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        call $free
      end
      block  ;; label = @2
        local.get 2
        i32.load offset=4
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
        i32.const 8
        i32.add
        call $fn_339
        drop
        local.get 1
        i32.load offset=4
        local.set 3
        local.get 1
        i32.const 0
        i32.store offset=4
        local.get 3
        if  ;; label = @3
          local.get 3
          local.get 3
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 1
        call $free
      end
      block  ;; label = @2
        local.get 2
        i32.load offset=8
        if  ;; label = @3
          i32.const 108
          call $allocate_or_abort_207
          local.get 2
          i32.const 0
          i32.store offset=44
          local.get 2
          i32.const 12
          i32.add
          local.get 2
          i32.load offset=36
          local.get 2
          i32.const 44
          i32.add
          call $fn_1806
          local.set 1
          block  ;; label = @4
            local.get 2
            i32.load offset=44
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
            local.get 3
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 1
          i32.const 943136
          i32.store
          local.get 2
          i32.load offset=8
          local.set 3
          local.get 2
          i32.const 0
          i32.store offset=8
          local.get 1
          i64.const 0
          i64.store offset=68 align=4
          local.get 1
          i32.const 0
          i32.store8 offset=64
          local.get 1
          i32.const 1
          i32.store offset=60
          local.get 1
          local.get 3
          i32.store offset=56
          local.get 1
          i32.const 76
          i32.add
          local.tee 3
          i32.const 0
          i32.store offset=8
          local.get 3
          i32.const 0
          i32.store8 offset=4
          local.get 3
          i32.const 1
          i32.store
          local.get 3
          i64.const 17179869184
          i64.store offset=24 align=4
          local.get 3
          local.get 3
          i32.const 12
          i32.add
          i32.store offset=20
          local.get 0
          local.get 1
          i32.store
          local.get 0
          local.get 5
          i32.eq
          br_if 1 (;@2;)
          local.get 1
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
          local.get 5
          i32.load
          local.set 0
          local.get 5
          local.get 1
          i32.store
          local.get 0
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 1 (;@2;)
          local.get 0
          local.get 0
          i32.load
          i32.load offset=8
          call_indirect (type 0)
          br 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store
      end
      block  ;; label = @2
        local.get 2
        i32.load offset=32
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
        call $free
      end
      local.get 2
      i32.const 12
      i32.add
      call $fn_211
      drop
      local.get 2
      i32.load offset=8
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
    local.get 6
    i32.const 1
    i32.atomic.rmw.add
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 6
      i32.const 1
      call $fn_255
    end
    local.get 2
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 9081
  ;; Initial table slot: 3716
  (func $fn_9081 (type 9) (param i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 4
    i32.const 1
    i32.and
    i32.store8 offset=15
    local.get 2
    i32.const 8
    i32.add
    local.get 1
    call $fn_5822
    block  ;; label = @1
      local.get 2
      i32.load offset=8
      local.tee 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      i32.const 0
      local.get 3
      local.get 2
      i32.load8_u offset=15
      local.get 1
      i32.load
      i32.load offset=24
      call_indirect (type 9)
      local.get 2
      i32.load offset=8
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
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 9082
  ;; Initial table slot: 3710
  (func $fn_9082 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=56
    local.tee 3
    i32.const 8
    i32.add
    local.set 2
    local.get 3
    i32.const 1
    i32.atomic.rmw.sub offset=8
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 2
      call $fn_253
    end
    local.get 0
    i32.load offset=56
    i32.load offset=4
    local.tee 0
    local.get 1
    local.get 0
    i32.load
    i32.load offset=20
    call_indirect (type 3)
    local.get 2
    i32.const 1
    i32.atomic.rmw.add
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 2
      i32.const 1
      call $fn_255
    end)
  ;; Function 9083
  ;; Initial table slot: 89
  (func $fn_9083 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.load16_u
      local.tee 4
      i32.const 16
      i32.shl
      local.get 4
      i32.or
      i32.const 132184095
      i32.and
      local.get 1
      local.get 2
      i32.add
      local.tee 5
      i32.load16_u
      local.tee 4
      i32.const 63519
      i32.and
      i32.add
      local.get 4
      i32.const 16
      i32.shl
      i32.const 132120576
      i32.and
      i32.add
      local.set 4
      block  ;; label = @2
        local.get 3
        i32.const 8
        i32.lt_u
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        local.get 1
        i32.const 2
        i32.add
        local.tee 10
        local.tee 2
        i32.add
        local.tee 8
        local.get 3
        i32.const 2
        i32.shl
        local.tee 6
        i32.add
        i32.lt_u
        local.get 8
        local.get 0
        local.get 3
        i32.const 1
        i32.shl
        i32.add
        local.tee 9
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 2
        local.get 9
        i32.lt_u
        local.get 0
        local.get 2
        local.get 6
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 5
        i32.const 2
        i32.add
        local.set 2
        local.get 10
        local.set 8
        local.get 5
        local.get 3
        i32.const 2147483640
        i32.and
        local.tee 7
        i32.const 2
        i32.shl
        local.tee 6
        i32.add
        local.set 5
        local.get 1
        local.get 6
        i32.add
        local.set 1
        local.get 4
        i32x4.splat
        local.set 11
        i32.const 0
        local.set 4
        loop  ;; label = @3
          local.get 0
          local.get 4
          i32.const 1
          i32.shl
          i32.add
          local.get 8
          local.get 4
          i32.const 2
          i32.shl
          local.tee 6
          i32.add
          local.tee 9
          v128.load align=2
          local.tee 12
          local.get 14
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 14
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
          v128.and
          local.get 14
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          local.tee 14
          v128.and
          v128.or
          local.get 2
          local.get 6
          i32.add
          local.tee 6
          v128.load align=2
          local.tee 13
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 15
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          v128.and
          i32x4.add
          local.get 15
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
          v128.and
          i32x4.add
          i32.const 1
          i32x4.shl
          local.get 11
          local.get 13
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 11
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
          v128.and
          local.get 11
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          v128.and
          v128.or
          local.get 12
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 11
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
          v128.and
          local.get 11
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          v128.and
          v128.or
          i32x4.add
          local.tee 11
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 11
          i32x4.add
          local.tee 12
          i32.const 19
          i32x4.shr_u
          v128.const i32x4 0x000007e0 0x000007e0 0x000007e0 0x000007e0
          v128.and
          local.get 12
          i32.const 3
          i32x4.shr_u
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          v128.and
          v128.or
          local.get 9
          v128.load offset=16 align=2
          local.tee 12
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 13
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
          v128.and
          local.get 13
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          v128.and
          v128.or
          local.get 6
          v128.load offset=16 align=2
          local.tee 13
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 15
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          v128.and
          i32x4.add
          local.get 15
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
          v128.and
          i32x4.add
          i32.const 1
          i32x4.shl
          local.get 11
          local.get 13
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 11
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
          v128.and
          local.get 11
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          v128.and
          v128.or
          local.get 12
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 11
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
          v128.and
          local.get 11
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          v128.and
          v128.or
          i32x4.add
          local.tee 11
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 11
          i32x4.add
          local.tee 12
          i32.const 19
          i32x4.shr_u
          v128.const i32x4 0x000007e0 0x000007e0 0x000007e0 0x000007e0
          v128.and
          local.get 12
          i32.const 3
          i32x4.shr_u
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          v128.and
          v128.or
          i16x8.narrow_i32x4_u
          v128.store align=2
          local.get 4
          i32.const 8
          i32.add
          local.tee 4
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 7
        i32.eq
        br_if 1 (;@1;)
        local.get 11
        i32x4.extract_lane 3
        local.set 4
      end
      loop  ;; label = @2
        local.get 0
        local.get 7
        i32.const 1
        i32.shl
        i32.add
        local.get 5
        i32.load16_u offset=4
        local.tee 2
        i32.const 16
        i32.shl
        local.get 2
        i32.or
        i32.const 132184095
        i32.and
        local.get 1
        i32.load16_u offset=4
        local.tee 2
        i32.const 16
        i32.shl
        local.get 2
        i32.or
        i32.const 132184095
        i32.and
        i32.add
        local.tee 2
        local.get 4
        local.get 1
        i32.load16_u offset=2
        local.tee 4
        i32.const 16
        i32.shl
        local.get 4
        i32.or
        i32.const 132184095
        i32.and
        local.get 5
        i32.load16_u offset=2
        local.tee 4
        i32.const 63519
        i32.and
        i32.add
        local.get 4
        i32.const 16
        i32.shl
        i32.const 132120576
        i32.and
        i32.add
        i32.const 1
        i32.shl
        i32.add
        i32.add
        local.tee 4
        i32.const 19
        i32.shr_u
        i32.const 2016
        i32.and
        local.get 4
        i32.const 3
        i32.shr_u
        i32.const 63519
        i32.and
        i32.or
        i32.store16
        local.get 5
        i32.const 4
        i32.add
        local.set 5
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        local.get 2
        local.set 4
        local.get 7
        i32.const 1
        i32.add
        local.tee 7
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 9084
  ;; Initial table slot: 3717
  (func $fn_9084 (type 2) (param i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 1
      i32.load offset=56
      local.tee 3
      i32.load offset=4
      i32.load offset=24
      local.get 1
      i32.load offset=28
      i32.eq
      if  ;; label = @2
        local.get 3
        i32.const 8
        i32.add
        local.set 2
        local.get 3
        i32.const 1
        i32.atomic.rmw.sub offset=8
        i32.const 0
        i32.le_s
        if  ;; label = @3
          local.get 2
          call $fn_253
        end
        local.get 0
        local.get 1
        i32.load offset=56
        i32.load offset=4
        local.tee 0
        local.get 0
        i32.load
        i32.load offset=12
        call_indirect (type 2)
        local.get 2
        i32.const 1
        i32.atomic.rmw.add
        i32.const 0
        i32.ge_s
        br_if 1 (;@1;)
        local.get 2
        i32.const 1
        call $fn_255
        return
      end
      local.get 0
      i32.const 0
      i32.store
    end)
  ;; Function 9085
  ;; Initial table slot: 3712
  (func $fn_9085 (type 15) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 8
    global.set 0
    local.get 8
    i32.const 0
    i32.store offset=8
    local.get 8
    i64.const 0
    i64.store align=4
    local.get 8
    i64.const 0
    i64.store offset=16 align=4
    local.get 8
    i32.const 0
    i32.store offset=12
    local.get 8
    i64.const 0
    i64.store offset=24 align=4
    local.get 0
    local.get 1
    local.get 8
    local.tee 1
    local.get 7
    local.get 0
    i32.load
    i32.load offset=88
    call_indirect (type 8)
    if  ;; label = @1
      local.get 8
      local.get 2
      local.get 3
      local.get 4
      local.get 5
      local.get 6
      call $fn_3283
      local.set 9
    end
    local.get 1
    call $fn_246
    local.get 8
    i32.const 32
    i32.add
    global.set 0
    local.get 9)
  ;; Function 9086
  ;; Initial table slot: 3714
  (func $fn_9086 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=56
    local.tee 2
    i32.const 8
    i32.add
    local.set 1
    local.get 2
    i32.const 1
    i32.atomic.rmw.sub offset=8
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 1
      call $fn_253
    end
    local.get 0
    i32.load offset=56
    i32.load offset=4
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=24
    call_indirect (type 1)
    local.get 1
    i32.const 1
    i32.atomic.rmw.add
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 1
      i32.const 1
      call $fn_255
    end)
  ;; Function 9087
  ;; Initial table slot: 3715
  (func $fn_9087 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 v128 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    i32.const 20
    i32.add
    local.get 0
    v128.load32_zero offset=28
    v128.load32_lane 3
    local.set 9
    local.get 5
    i32.const 28
    i32.add
    local.tee 4
    local.get 0
    i32.load offset=24
    i32.store offset=16
    local.get 4
    local.get 9
    v128.store align=4
    block  ;; label = @1
      local.get 4
      local.get 2
      call $fn_5115
      if  ;; label = @2
        i32.const 1
        local.set 3
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.eqz
          if  ;; label = @4
            local.get 5
            i64.const 0
            i64.store align=4
            i32.const 0
            local.set 3
            local.get 5
            i32.const 8
            i32.add
            local.tee 6
            local.tee 4
            i64.const 0
            i64.store offset=4 align=4
            local.get 4
            i32.const 0
            i32.store
            local.get 4
            i64.const 0
            i64.store offset=12 align=4
            local.get 5
            i32.const 28
            i32.add
            local.get 0
            i32.const 8
            i32.add
            local.get 5
            call $fn_5116
            local.tee 4
            i32.eqz
            br_if 2 (;@2;)
            local.get 0
            i32.load offset=56
            local.tee 7
            i32.const 8
            i32.add
            local.set 8
            local.get 7
            i32.const 1
            i32.atomic.rmw.sub offset=8
            i32.const 0
            i32.le_s
            if  ;; label = @5
              local.get 8
              call $fn_253
            end
            local.get 0
            i32.load offset=56
            i32.load offset=4
            local.get 6
            local.get 5
            i32.load
            local.get 5
            i32.load offset=4
            call $fn_3279
            local.get 8
            i32.const 1
            i32.atomic.rmw.add
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 8
              i32.const 1
              call $fn_255
            end
            i32.eqz
            if  ;; label = @5
              local.get 0
              local.get 1
              local.get 5
              local.get 0
              i32.load
              i32.load offset=124
              call_indirect (type 5)
              i32.eqz
              br_if 2 (;@3;)
            end
            local.get 4
            local.get 2
            call $fn_1206
            local.get 0
            local.get 0
            i32.load
            i32.load offset=112
            call_indirect (type 0)
            local.get 6
            call $fn_211
            drop
            i32.const 1
            local.set 3
            br 3 (;@1;)
          end
          i32.const 0
          local.set 3
          local.get 0
          i32.load offset=12
          local.tee 4
          i32.const 30
          i32.ge_u
          if  ;; label = @4
            unreachable
          end
          local.get 2
          local.get 0
          i32.const 8
          i32.add
          local.get 0
          i64.load32_s offset=20
          local.get 4
          i32.const 2
          i32.shl
          i32.const 129996
          i32.add
          i64.load32_s
          i64.mul
          local.tee 10
          i32.wrap_i64
          i32.const 0
          local.get 10
          i64.const 2147483648
          i64.lt_u
          select
          call $via_image_encode_to_bytes_623
          i32.eqz
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=56
          local.tee 4
          i32.const 8
          i32.add
          local.set 3
          local.get 4
          i32.const 1
          i32.atomic.rmw.sub offset=8
          i32.const 0
          i32.le_s
          if  ;; label = @4
            local.get 3
            call $fn_253
          end
          local.get 0
          i32.load offset=56
          i32.load offset=4
          local.get 2
          i32.const 12
          i32.add
          local.get 2
          i32.load offset=4
          local.get 2
          i32.load offset=8
          call $fn_3279
          local.set 4
          local.get 3
          i32.const 1
          i32.atomic.rmw.add
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 3
            i32.const 1
            call $fn_255
          end
          block  ;; label = @4
            local.get 4
            br_if 0 (;@4;)
            local.get 0
            local.get 1
            local.get 2
            i32.const 4
            i32.add
            local.get 0
            i32.load
            i32.load offset=124
            call_indirect (type 5)
            br_if 0 (;@4;)
            i32.const 0
            local.set 3
            br 3 (;@1;)
          end
          local.get 2
          i32.load
          local.tee 0
          if  ;; label = @4
            local.get 0
            i32.const 2
            i32.store8 offset=85
          end
          i32.const 1
          local.set 3
          br 2 (;@1;)
        end
        local.get 4
        if  ;; label = @3
          local.get 4
          local.get 4
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
      end
      local.get 6
      call $fn_211
      drop
    end
    local.get 5
    i32.const 48
    i32.add
    global.set 0
    local.get 3)
  ;; Function 9088
  ;; Initial table slot: 3707
  (func $fn_9088 (type 1) (param i32) (result i32)
    i32.const 0
    local.get 0
    i32.load offset=188
    local.tee 0
    i32.load offset=16
    local.get 0
    i32.load8_u offset=20
    select)
  ;; Function 9089
  ;; Initial table slot: 3706
  (func $fn_9089 (type 1) (param i32) (result i32)
    i32.const 36065)
  ;; Function 9090
  ;; Initial table slot: 3705
  (func $fn_9090 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=188
    i32.load offset=28
    i32.const 192
    i32.add)
  ;; Function 9091
  ;; Initial table slot: 3703
  (func $fn_9091 (type 0) (param i32)
    local.get 0
    call $fn_5100
    call $free)
  ;; Function 9092
  ;; Initial table slot: 88
  (func $fn_9092 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 v128)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.load16_u
      local.tee 4
      i32.const 16
      i32.shl
      local.get 4
      i32.or
      i32.const 132184095
      i32.and
      local.get 1
      local.get 2
      i32.add
      local.tee 5
      local.get 2
      i32.add
      local.tee 6
      i32.load16_u
      local.tee 4
      i32.const 63519
      i32.and
      i32.add
      local.get 4
      i32.const 16
      i32.shl
      i32.const 132120576
      i32.and
      i32.add
      local.get 5
      i32.load16_u
      local.tee 4
      i32.const 16
      i32.shl
      local.get 4
      i32.or
      i32.const 132184095
      i32.and
      i32.const 1
      i32.shl
      i32.add
      local.set 4
      block  ;; label = @2
        local.get 3
        i32.const 8
        i32.lt_u
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.const 2
        i32.add
        local.tee 13
        local.tee 8
        local.get 3
        i32.const 2
        i32.shl
        local.tee 10
        i32.add
        local.tee 11
        local.get 2
        i32.const 1
        i32.shl
        local.tee 12
        i32.add
        i32.lt_u
        local.get 0
        local.get 3
        i32.const 1
        i32.shl
        i32.add
        local.tee 9
        local.get 8
        local.get 12
        i32.add
        i32.gt_u
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        local.get 8
        i32.add
        local.tee 2
        local.get 10
        i32.add
        i32.lt_u
        local.get 2
        local.get 9
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 11
        i32.lt_u
        local.get 8
        local.get 9
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 6
        i32.const 2
        i32.add
        local.set 8
        local.get 5
        i32.const 2
        i32.add
        local.set 9
        local.get 13
        local.set 10
        local.get 6
        local.get 3
        i32.const 2147483640
        i32.and
        local.tee 7
        i32.const 2
        i32.shl
        local.tee 2
        i32.add
        local.set 6
        local.get 2
        local.get 5
        i32.add
        local.set 5
        local.get 1
        local.get 2
        i32.add
        local.set 1
        local.get 4
        i32x4.splat
        local.set 14
        i32.const 0
        local.set 4
        loop  ;; label = @3
          local.get 0
          local.get 4
          i32.const 1
          i32.shl
          i32.add
          local.get 9
          local.get 4
          i32.const 2
          i32.shl
          local.tee 2
          i32.add
          local.tee 11
          v128.load align=2
          local.tee 15
          local.get 18
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 18
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
          v128.and
          local.get 18
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          local.tee 18
          v128.and
          v128.or
          i32.const 2
          i32x4.shl
          local.get 2
          local.get 10
          i32.add
          local.tee 12
          v128.load align=2
          local.tee 17
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 16
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
          v128.and
          local.get 16
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          v128.and
          v128.or
          local.get 2
          local.get 8
          i32.add
          local.tee 2
          v128.load align=2
          local.tee 16
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 19
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          v128.and
          i32x4.add
          local.get 19
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
          v128.and
          i32x4.add
          i32.const 1
          i32x4.shl
          i32x4.add
          local.get 14
          local.get 17
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 14
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
          v128.and
          local.get 14
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          v128.and
          v128.or
          local.get 15
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 14
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
          v128.and
          local.get 14
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          v128.and
          v128.or
          i32.const 1
          i32x4.shl
          i32x4.add
          local.get 16
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 14
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
          v128.and
          local.get 14
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          v128.and
          v128.or
          i32x4.add
          local.tee 14
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 14
          i32x4.add
          local.tee 15
          i32.const 20
          i32x4.shr_u
          v128.const i32x4 0x000007e0 0x000007e0 0x000007e0 0x000007e0
          v128.and
          local.get 15
          i32.const 4
          i32x4.shr_u
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          v128.and
          v128.or
          local.get 11
          v128.load offset=16 align=2
          local.tee 15
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 17
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
          v128.and
          local.get 17
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          v128.and
          v128.or
          i32.const 2
          i32x4.shl
          local.get 12
          v128.load offset=16 align=2
          local.tee 17
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 16
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
          v128.and
          local.get 16
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          v128.and
          v128.or
          local.get 2
          v128.load offset=16 align=2
          local.tee 16
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 19
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          v128.and
          i32x4.add
          local.get 19
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
          v128.and
          i32x4.add
          i32.const 1
          i32x4.shl
          i32x4.add
          local.get 14
          local.get 17
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 14
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
          v128.and
          local.get 14
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          v128.and
          v128.or
          local.get 15
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 14
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
          v128.and
          local.get 14
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          v128.and
          v128.or
          i32.const 1
          i32x4.shl
          i32x4.add
          local.get 16
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
          i32x4.extend_low_i16x8_u
          local.tee 14
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x07e00000 0x07e00000 0x07e00000 0x07e00000
          v128.and
          local.get 14
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          v128.and
          v128.or
          i32x4.add
          local.tee 14
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 14
          i32x4.add
          local.tee 15
          i32.const 20
          i32x4.shr_u
          v128.const i32x4 0x000007e0 0x000007e0 0x000007e0 0x000007e0
          v128.and
          local.get 15
          i32.const 4
          i32x4.shr_u
          v128.const i32x4 0x0000f81f 0x0000f81f 0x0000f81f 0x0000f81f
          v128.and
          v128.or
          i16x8.narrow_i32x4_u
          v128.store align=2
          local.get 4
          i32.const 8
          i32.add
          local.tee 4
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 7
        i32.eq
        br_if 1 (;@1;)
        local.get 14
        i32x4.extract_lane 3
        local.set 4
      end
      loop  ;; label = @2
        local.get 0
        local.get 7
        i32.const 1
        i32.shl
        i32.add
        local.get 1
        i32.load16_u offset=4
        local.tee 2
        i32.const 16
        i32.shl
        local.get 2
        i32.or
        i32.const 132184095
        i32.and
        local.get 5
        i32.load16_u offset=4
        local.tee 2
        i32.const 16
        i32.shl
        local.get 2
        i32.or
        i32.const 132184095
        i32.and
        i32.const 1
        i32.shl
        i32.add
        local.get 6
        i32.load16_u offset=4
        local.tee 2
        i32.const 16
        i32.shl
        local.get 2
        i32.or
        i32.const 132184095
        i32.and
        i32.add
        local.tee 2
        local.get 4
        local.get 5
        i32.load16_u offset=2
        local.tee 4
        i32.const 16
        i32.shl
        local.get 4
        i32.or
        i32.const 132184095
        i32.and
        i32.const 2
        i32.shl
        local.get 1
        i32.load16_u offset=2
        local.tee 4
        i32.const 16
        i32.shl
        local.get 4
        i32.or
        i32.const 132184095
        i32.and
        local.get 6
        i32.load16_u offset=2
        local.tee 4
        i32.const 63519
        i32.and
        i32.add
        local.get 4
        i32.const 16
        i32.shl
        i32.const 132120576
        i32.and
        i32.add
        i32.const 1
        i32.shl
        i32.add
        i32.add
        i32.add
        local.tee 4
        i32.const 20
        i32.shr_u
        i32.const 2016
        i32.and
        local.get 4
        i32.const 4
        i32.shr_u
        i32.const 63519
        i32.and
        i32.or
        i32.store16
        local.get 6
        i32.const 4
        i32.add
        local.set 6
        local.get 5
        i32.const 4
        i32.add
        local.set 5
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        local.get 2
        local.set 4
        local.get 7
        i32.const 1
        i32.add
        local.tee 7
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 9093
  ;; Public source: (anonymous namespace)::YUVPlanesRec::Visitor(SkResourceCache::Rec const&, void*) | src/core/SkYUVPlanesCache.cpp | match: exact
  ;; Initial table slot: 3701
  (func $fn_9093 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=188
    local.tee 2
    i32.const 0
    call $fn_468
    block  ;; label = @1
      local.get 2
      i32.load offset=24
      local.tee 3
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 0
        call $via_image_make_copy_with_default_mipmaps_287
        br 1 (;@1;)
      end
      local.get 1
      local.get 2
      i32.store offset=152
      local.get 1
      local.get 0
      i32.const 36
      i32.add
      call $fn_2464
    end
    local.get 3
    i32.const 0
    i32.ne)
  ;; Function 9094
  ;; Initial table slot: 3700
  (func $fn_9094 (type 4) (param i32 i32 i32)
    local.get 0
    local.get 2
    i32.store offset=44)
  ;; Function 9095
  ;; Initial table slot: 87
  (func $fn_9095 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128)
    local.get 3
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      local.get 2
      i32.add
      local.set 4
      block  ;; label = @2
        local.get 3
        i32.const 8
        i32.le_u
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        local.get 1
        local.get 3
        i32.const 3
        i32.shl
        i32.add
        i32.const 4
        i32.sub
        local.tee 2
        i32.add
        i32.lt_u
        local.get 4
        local.get 0
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.tee 5
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        i32.lt_u
        local.get 1
        local.get 5
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 4
        local.get 3
        local.get 3
        i32.const 3
        i32.and
        local.tee 2
        i32.const 4
        local.get 2
        select
        i32.sub
        local.tee 6
        i32.const 3
        i32.shl
        local.tee 2
        i32.add
        local.get 1
        local.get 2
        i32.add
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          local.get 4
          local.get 2
          i32.const 3
          i32.shl
          local.tee 7
          i32.add
          local.tee 9
          v128.load align=4
          local.tee 12
          local.get 9
          v128.load offset=16 align=4
          local.tee 13
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          local.tee 10
          i32.const 24
          i32x4.shr_u
          local.get 1
          local.get 7
          i32.add
          local.tee 7
          v128.load align=4
          local.tee 14
          local.get 7
          v128.load offset=16 align=4
          local.tee 15
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          local.tee 11
          i32.const 24
          i32x4.shr_u
          i32x4.add
          local.get 16
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32.const 7
          i16x8.shl
          v128.const i32x4 0xff00ff00 0xff00ff00 0xff00ff00 0xff00ff00
          v128.and
          local.get 10
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          local.tee 16
          v128.and
          local.get 11
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i32x4.add
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32.const 1
          i16x8.shr_u
          v128.or
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 0 1 0 1 2 3 0 1 4 5 0 1 6 7 0 1
          i32.const 16
          i32x4.shl
          local.get 12
          local.get 13
          i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
          i32.const 8
          i16x8.shr_u
          local.get 14
          local.get 15
          i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
          i32.const 8
          i16x8.shr_u
          i16x8.add
          i32.const 7
          i16x8.shl
          v128.const i32x4 0xff00ff00 0xff00ff00 0xff00ff00 0xff00ff00
          v128.and
          local.get 10
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 11
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i32x4.add
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32.const 1
          i16x8.shr_u
          v128.or
          i32x4.extend_low_i16x8_u
          v128.or
          v128.store align=4
          local.get 2
          i32.const 4
          i32.add
          local.tee 2
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
        local.set 1
        local.set 4
      end
      loop  ;; label = @2
        local.get 0
        local.get 6
        i32.const 2
        i32.shl
        i32.add
        local.get 4
        i32.load
        local.tee 2
        i32.const 24
        i32.shr_u
        local.get 1
        i32.load
        local.tee 5
        i32.const 24
        i32.shr_u
        i32.add
        i32.const 7
        i32.shl
        i32.const 65280
        i32.and
        local.get 2
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        local.get 5
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        i32.add
        i32.const 1
        i32.shr_u
        i32.or
        i32.const 16
        i32.shl
        local.get 2
        i32.const 65280
        i32.and
        i32.const 8
        i32.shr_u
        local.get 5
        i32.const 65280
        i32.and
        i32.const 8
        i32.shr_u
        i32.add
        i32.const 7
        i32.shl
        i32.const 65280
        i32.and
        local.get 2
        i32.const 255
        i32.and
        local.get 5
        i32.const 255
        i32.and
        i32.add
        i32.const 1
        i32.shr_u
        i32.or
        i32.or
        i32.store
        local.get 4
        i32.const 8
        i32.add
        local.set 4
        local.get 1
        i32.const 8
        i32.add
        local.set 1
        local.get 6
        i32.const 1
        i32.add
        local.tee 6
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 9096
  ;; Initial table slot: 3699
  (func $fn_9096 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 943076
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=40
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
    call $fn_3293
    call $free)
  ;; Function 9097
  ;; Initial table slot: 3698
  (func $fn_9097 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 943076
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=40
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
    call $fn_3293)
  ;; Function 9098
  ;; Initial table slot: 86
  (func $fn_9098 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 3
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      local.get 2
      i32.add
      local.tee 6
      local.get 2
      i32.add
      local.set 7
      block  ;; label = @2
        local.get 3
        i32.const 8
        i32.le_u
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        local.get 3
        i32.const 3
        i32.shl
        i32.add
        i32.const 4
        i32.sub
        local.tee 4
        local.get 2
        i32.const 1
        i32.shl
        i32.add
        i32.lt_u
        local.get 7
        local.get 0
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.tee 5
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        local.get 4
        i32.add
        i32.lt_u
        local.get 5
        local.get 6
        i32.gt_u
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 4
        i32.lt_u
        local.get 1
        local.get 5
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 6
        local.get 3
        local.get 3
        i32.const 3
        i32.and
        local.tee 2
        i32.const 4
        local.get 2
        select
        i32.sub
        local.tee 8
        i32.const 3
        i32.shl
        local.tee 2
        i32.add
        local.get 2
        local.get 7
        i32.add
        local.get 1
        local.get 2
        i32.add
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          local.get 6
          local.get 2
          i32.const 3
          i32.shl
          local.tee 10
          i32.add
          local.tee 9
          v128.load align=4
          local.tee 15
          local.get 9
          v128.load offset=16 align=4
          local.tee 16
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          local.tee 12
          i32.const 23
          i32x4.shr_u
          v128.const i32x4 0x000001fe 0x000001fe 0x000001fe 0x000001fe
          v128.and
          local.get 1
          local.get 10
          i32.add
          local.tee 9
          v128.load align=4
          local.tee 17
          local.get 9
          v128.load offset=16 align=4
          local.tee 18
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          local.tee 13
          i32.const 24
          i32x4.shr_u
          i32x4.add
          local.get 7
          local.get 10
          i32.add
          local.tee 9
          v128.load align=4
          local.tee 19
          local.get 9
          v128.load offset=16 align=4
          local.tee 20
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          local.tee 14
          i32.const 24
          i32x4.shr_u
          i32x4.add
          i32.const 6
          i32x4.shl
          v128.const i32x4 0x0000ff00 0x0000ff00 0x0000ff00 0x0000ff00
          v128.and
          local.get 12
          i32.const 15
          i32x4.shr_u
          v128.const i32x4 0x000001fe 0x000001fe 0x000001fe 0x000001fe
          v128.and
          local.get 13
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i32x4.add
          local.get 14
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i32x4.add
          i32.const 2
          i32x4.shr_u
          v128.or
          i32.const 16
          i32x4.shl
          local.get 15
          local.get 16
          i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
          i32.const 7
          i16x8.shr_u
          v128.const i32x4 0x01fe01fe 0x01fe01fe 0x01fe01fe 0x01fe01fe
          v128.and
          local.get 17
          local.get 18
          i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
          i32.const 8
          i16x8.shr_u
          i16x8.add
          local.get 19
          local.get 20
          i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
          i32.const 8
          i16x8.shr_u
          i16x8.add
          i32.const 6
          i16x8.shl
          v128.const i32x4 0xff00ff00 0xff00ff00 0xff00ff00 0xff00ff00
          v128.and
          local.get 12
          i32.const 1
          i32x4.shl
          v128.const i32x4 0x000001fe 0x000001fe 0x000001fe 0x000001fe
          v128.and
          local.get 13
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i32x4.add
          local.get 14
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i32x4.add
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32.const 2
          i16x8.shr_u
          v128.or
          i32x4.extend_low_i16x8_u
          v128.or
          v128.store align=4
          local.get 2
          i32.const 4
          i32.add
          local.tee 2
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
        local.set 1
        local.set 7
        local.set 6
      end
      loop  ;; label = @2
        local.get 0
        local.get 8
        i32.const 2
        i32.shl
        i32.add
        local.get 6
        i32.load
        local.tee 4
        i32.const 23
        i32.shr_u
        i32.const 510
        i32.and
        local.get 1
        i32.load
        local.tee 5
        i32.const 24
        i32.shr_u
        i32.add
        local.get 7
        i32.load
        local.tee 2
        i32.const 24
        i32.shr_u
        i32.add
        i32.const 6
        i32.shl
        i32.const 65280
        i32.and
        local.get 4
        i32.const 15
        i32.shr_u
        i32.const 510
        i32.and
        local.get 5
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        i32.add
        local.get 2
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        i32.add
        i32.const 2
        i32.shr_u
        i32.or
        i32.const 16
        i32.shl
        local.get 4
        i32.const 7
        i32.shr_u
        i32.const 510
        i32.and
        local.get 5
        i32.const 65280
        i32.and
        i32.const 8
        i32.shr_u
        i32.add
        local.get 2
        i32.const 65280
        i32.and
        i32.const 8
        i32.shr_u
        i32.add
        i32.const 6
        i32.shl
        i32.const 65280
        i32.and
        local.get 4
        i32.const 1
        i32.shl
        i32.const 510
        i32.and
        local.get 5
        i32.const 255
        i32.and
        i32.add
        local.get 2
        i32.const 255
        i32.and
        i32.add
        i32.const 2
        i32.shr_u
        i32.or
        i32.or
        i32.store
        local.get 7
        i32.const 8
        i32.add
        local.set 7
        local.get 6
        i32.const 8
        i32.add
        local.set 6
        local.get 1
        i32.const 8
        i32.add
        local.set 1
        local.get 8
        i32.const 1
        i32.add
        local.tee 8
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 9099
  ;; Initial table slot: 85
  (func $fn_9099 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 v128 v128 v128 v128)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 3
        i32.const 4
        i32.lt_u
        if  ;; label = @3
          local.get 1
          local.set 2
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 0
          local.get 1
          local.get 3
          i32.const 3
          i32.shl
          i32.add
          i32.ge_u
          br_if 0 (;@3;)
          local.get 1
          local.get 0
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          i32.ge_u
          br_if 0 (;@3;)
          local.get 1
          local.set 2
          br 1 (;@2;)
        end
        local.get 1
        local.get 3
        i32.const 2147483644
        i32.and
        local.tee 5
        i32.const 3
        i32.shl
        i32.add
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          local.get 1
          local.get 4
          i32.const 3
          i32.shl
          i32.add
          local.tee 6
          v128.load align=4
          local.tee 7
          local.get 6
          v128.load offset=16 align=4
          local.tee 8
          i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
          local.tee 9
          i32.const 24
          i32x4.shr_u
          local.get 7
          local.get 8
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          local.tee 10
          i32.const 24
          i32x4.shr_u
          i32x4.add
          local.get 7
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32.const 7
          i16x8.shl
          v128.const i32x4 0xff00ff00 0xff00ff00 0xff00ff00 0xff00ff00
          v128.and
          local.get 9
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 10
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i32x4.add
          local.get 7
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32.const 1
          i16x8.shr_u
          v128.or
          local.get 7
          i8x16.shuffle 0 1 0 1 2 3 0 1 4 5 0 1 6 7 0 1
          i32.const 16
          i32x4.shl
          local.get 7
          local.get 8
          i8x16.shuffle 4 5 12 13 20 21 28 29 0 1 0 1 0 1 0 1
          i32.const 8
          i16x8.shr_u
          local.get 7
          local.get 8
          i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
          i32.const 8
          i16x8.shr_u
          i16x8.add
          i32.const 7
          i16x8.shl
          v128.const i32x4 0xff00ff00 0xff00ff00 0xff00ff00 0xff00ff00
          v128.and
          local.get 9
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 10
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i32x4.add
          local.get 7
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32.const 1
          i16x8.shr_u
          v128.or
          i32x4.extend_low_i16x8_u
          v128.or
          v128.store align=4
          local.get 4
          i32.const 4
          i32.add
          local.tee 4
          local.get 5
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 5
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 0
        local.get 5
        i32.const 2
        i32.shl
        i32.add
        local.get 2
        i32.load offset=4
        local.tee 1
        i32.const 24
        i32.shr_u
        local.get 2
        i32.load
        local.tee 4
        i32.const 24
        i32.shr_u
        i32.add
        i32.const 7
        i32.shl
        i32.const 65280
        i32.and
        local.get 1
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        local.get 4
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        i32.add
        i32.const 1
        i32.shr_u
        i32.or
        i32.const 16
        i32.shl
        local.get 1
        i32.const 65280
        i32.and
        i32.const 8
        i32.shr_u
        local.get 4
        i32.const 65280
        i32.and
        i32.const 8
        i32.shr_u
        i32.add
        i32.const 7
        i32.shl
        i32.const 65280
        i32.and
        local.get 1
        i32.const 255
        i32.and
        local.get 4
        i32.const 255
        i32.and
        i32.add
        i32.const 1
        i32.shr_u
        i32.or
        i32.or
        i32.store
        local.get 2
        i32.const 8
        i32.add
        local.set 2
        local.get 5
        i32.const 1
        i32.add
        local.tee 5
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)

  ;; Function 11229
  ;; Public source: portable::lowp::gradient(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 825
  (func $fn_11229 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128)
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.set 6
    block (result v128)  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        local.tee 12
        i32.load
        local.tee 14
        i32.const 2
        i32.ge_u
        if  ;; label = @3
          local.get 12
          i32.load offset=36
          local.set 11
          i32.const 1
          local.set 13
          loop  ;; label = @4
            local.get 23
            local.get 4
            local.get 11
            local.get 13
            i32.const 2
            i32.shl
            i32.add
            v128.load32_splat
            local.tee 5
            f32x4.ge
            i32x4.sub
            local.set 23
            local.get 6
            local.get 3
            local.get 5
            f32x4.ge
            i32x4.sub
            local.set 6
            local.get 13
            i32.const 1
            i32.add
            local.tee 13
            local.get 14
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 14
          i32.const 8
          i32.gt_u
          br_if 1 (;@2;)
        end
        local.get 12
        i32.load offset=32
        local.tee 11
        v128.load offset=16 align=1
        local.tee 25
        local.get 6
        v128.const i32x4 0x04040404 0x04040404 0x04040404 0x04040404
        i32x4.mul
        v128.const i32x4 0x03020100 0x03020100 0x03020100 0x03020100
        i32x4.add
        local.tee 24
        v128.const i32x4 0xf0f0f0f0 0xf0f0f0f0 0xf0f0f0f0 0xf0f0f0f0
        i8x16.add
        local.tee 5
        i8x16.swizzle
        local.get 11
        v128.load align=1
        local.tee 26
        local.get 24
        i8x16.swizzle
        v128.or
        local.set 33
        local.get 12
        i32.load offset=28
        local.tee 11
        v128.load offset=16 align=1
        local.tee 40
        local.get 5
        i8x16.swizzle
        local.get 11
        v128.load align=1
        local.tee 27
        local.get 24
        i8x16.swizzle
        v128.or
        local.set 34
        local.get 12
        i32.load offset=24
        local.tee 11
        v128.load offset=16 align=1
        local.tee 41
        local.get 5
        i8x16.swizzle
        local.get 11
        v128.load align=1
        local.tee 28
        local.get 24
        i8x16.swizzle
        v128.or
        local.set 35
        local.get 12
        i32.load offset=20
        local.tee 11
        v128.load offset=16 align=1
        local.tee 42
        local.get 5
        i8x16.swizzle
        local.get 11
        v128.load align=1
        local.tee 29
        local.get 24
        i8x16.swizzle
        v128.or
        local.set 36
        local.get 12
        i32.load offset=16
        local.tee 11
        v128.load offset=16 align=1
        local.tee 43
        local.get 5
        i8x16.swizzle
        local.get 11
        v128.load align=1
        local.tee 30
        local.get 24
        i8x16.swizzle
        v128.or
        local.set 37
        local.get 12
        i32.load offset=12
        local.tee 11
        v128.load offset=16 align=1
        local.tee 44
        local.get 5
        i8x16.swizzle
        local.get 11
        v128.load align=1
        local.tee 31
        local.get 24
        i8x16.swizzle
        v128.or
        local.set 38
        local.get 12
        i32.load offset=8
        local.tee 11
        v128.load offset=16 align=1
        local.tee 45
        local.get 5
        i8x16.swizzle
        local.get 11
        v128.load align=1
        local.tee 32
        local.get 24
        i8x16.swizzle
        v128.or
        local.set 39
        local.get 12
        i32.load offset=4
        local.tee 11
        v128.load offset=16 align=1
        local.tee 6
        local.get 5
        i8x16.swizzle
        local.get 11
        v128.load align=1
        local.tee 5
        local.get 24
        i8x16.swizzle
        v128.or
        local.set 24
        local.get 25
        local.get 23
        v128.const i32x4 0x04040404 0x04040404 0x04040404 0x04040404
        i32x4.mul
        v128.const i32x4 0x03020100 0x03020100 0x03020100 0x03020100
        i32x4.add
        local.tee 23
        v128.const i32x4 0xf0f0f0f0 0xf0f0f0f0 0xf0f0f0f0 0xf0f0f0f0
        i8x16.add
        local.tee 25
        i8x16.swizzle
        local.get 26
        local.get 23
        i8x16.swizzle
        v128.or
        local.set 26
        local.get 40
        local.get 25
        i8x16.swizzle
        local.get 27
        local.get 23
        i8x16.swizzle
        v128.or
        local.set 27
        local.get 41
        local.get 25
        i8x16.swizzle
        local.get 28
        local.get 23
        i8x16.swizzle
        v128.or
        local.set 28
        local.get 42
        local.get 25
        i8x16.swizzle
        local.get 29
        local.get 23
        i8x16.swizzle
        v128.or
        local.set 29
        local.get 43
        local.get 25
        i8x16.swizzle
        local.get 30
        local.get 23
        i8x16.swizzle
        v128.or
        local.set 30
        local.get 44
        local.get 25
        i8x16.swizzle
        local.get 31
        local.get 23
        i8x16.swizzle
        v128.or
        local.set 31
        local.get 45
        local.get 25
        i8x16.swizzle
        local.get 32
        local.get 23
        i8x16.swizzle
        v128.or
        local.set 32
        local.get 6
        local.get 25
        i8x16.swizzle
        local.get 5
        local.get 23
        i8x16.swizzle
        v128.or
        br 1 (;@1;)
      end
      local.get 12
      i32.load offset=32
      local.tee 16
      local.get 6
      i32x4.extract_lane 3
      i32.const 2
      i32.shl
      local.tee 15
      i32.add
      local.get 16
      local.get 6
      i32x4.extract_lane 2
      i32.const 2
      i32.shl
      local.tee 13
      i32.add
      local.get 16
      local.get 6
      i32x4.extract_lane 1
      i32.const 2
      i32.shl
      local.tee 14
      i32.add
      local.get 16
      local.get 6
      i32x4.extract_lane 0
      i32.const 2
      i32.shl
      local.tee 11
      i32.add
      v128.load32_zero
      v128.load32_lane 1
      v128.load32_lane 2
      v128.load32_lane 3
      local.set 33
      local.get 12
      i32.load offset=28
      local.tee 17
      local.get 15
      i32.add
      local.get 13
      local.get 17
      i32.add
      local.get 14
      local.get 17
      i32.add
      local.get 11
      local.get 17
      i32.add
      v128.load32_zero
      v128.load32_lane 1
      v128.load32_lane 2
      v128.load32_lane 3
      local.set 34
      local.get 12
      i32.load offset=24
      local.tee 18
      local.get 15
      i32.add
      local.get 13
      local.get 18
      i32.add
      local.get 14
      local.get 18
      i32.add
      local.get 11
      local.get 18
      i32.add
      v128.load32_zero
      v128.load32_lane 1
      v128.load32_lane 2
      v128.load32_lane 3
      local.set 35
      local.get 12
      i32.load offset=20
      local.tee 19
      local.get 15
      i32.add
      local.get 13
      local.get 19
      i32.add
      local.get 14
      local.get 19
      i32.add
      local.get 11
      local.get 19
      i32.add
      v128.load32_zero
      v128.load32_lane 1
      v128.load32_lane 2
      v128.load32_lane 3
      local.set 36
      local.get 12
      i32.load offset=16
      local.tee 20
      local.get 15
      i32.add
      local.get 13
      local.get 20
      i32.add
      local.get 14
      local.get 20
      i32.add
      local.get 11
      local.get 20
      i32.add
      v128.load32_zero
      v128.load32_lane 1
      v128.load32_lane 2
      v128.load32_lane 3
      local.set 37
      local.get 12
      i32.load offset=12
      local.tee 21
      local.get 15
      i32.add
      local.get 13
      local.get 21
      i32.add
      local.get 14
      local.get 21
      i32.add
      local.get 11
      local.get 21
      i32.add
      v128.load32_zero
      v128.load32_lane 1
      v128.load32_lane 2
      v128.load32_lane 3
      local.set 38
      local.get 12
      i32.load offset=8
      local.tee 22
      local.get 15
      i32.add
      local.get 13
      local.get 22
      i32.add
      local.get 14
      local.get 22
      i32.add
      local.get 11
      local.get 22
      i32.add
      v128.load32_zero
      v128.load32_lane 1
      v128.load32_lane 2
      v128.load32_lane 3
      local.set 39
      local.get 12
      i32.load offset=4
      local.tee 12
      local.get 15
      i32.add
      local.get 12
      local.get 13
      i32.add
      local.get 12
      local.get 14
      i32.add
      local.get 11
      local.get 12
      i32.add
      v128.load32_zero
      v128.load32_lane 1
      v128.load32_lane 2
      v128.load32_lane 3
      local.set 24
      local.get 16
      local.get 23
      i32x4.extract_lane 3
      i32.const 2
      i32.shl
      local.tee 15
      i32.add
      local.get 16
      local.get 23
      i32x4.extract_lane 2
      i32.const 2
      i32.shl
      local.tee 13
      i32.add
      local.get 16
      local.get 23
      i32x4.extract_lane 1
      i32.const 2
      i32.shl
      local.tee 14
      i32.add
      local.get 16
      local.get 23
      i32x4.extract_lane 0
      i32.const 2
      i32.shl
      local.tee 11
      i32.add
      v128.load32_zero
      v128.load32_lane 1
      v128.load32_lane 2
      v128.load32_lane 3
      local.set 26
      local.get 15
      local.get 17
      i32.add
      local.get 13
      local.get 17
      i32.add
      local.get 14
      local.get 17
      i32.add
      local.get 11
      local.get 17
      i32.add
      v128.load32_zero
      v128.load32_lane 1
      v128.load32_lane 2
      v128.load32_lane 3
      local.set 27
      local.get 15
      local.get 18
      i32.add
      local.get 13
      local.get 18
      i32.add
      local.get 14
      local.get 18
      i32.add
      local.get 11
      local.get 18
      i32.add
      v128.load32_zero
      v128.load32_lane 1
      v128.load32_lane 2
      v128.load32_lane 3
      local.set 28
      local.get 15
      local.get 19
      i32.add
      local.get 13
      local.get 19
      i32.add
      local.get 14
      local.get 19
      i32.add
      local.get 11
      local.get 19
      i32.add
      v128.load32_zero
      v128.load32_lane 1
      v128.load32_lane 2
      v128.load32_lane 3
      local.set 29
      local.get 15
      local.get 20
      i32.add
      local.get 13
      local.get 20
      i32.add
      local.get 14
      local.get 20
      i32.add
      local.get 11
      local.get 20
      i32.add
      v128.load32_zero
      v128.load32_lane 1
      v128.load32_lane 2
      v128.load32_lane 3
      local.set 30
      local.get 15
      local.get 21
      i32.add
      local.get 13
      local.get 21
      i32.add
      local.get 14
      local.get 21
      i32.add
      local.get 11
      local.get 21
      i32.add
      v128.load32_zero
      v128.load32_lane 1
      v128.load32_lane 2
      v128.load32_lane 3
      local.set 31
      local.get 15
      local.get 22
      i32.add
      local.get 13
      local.get 22
      i32.add
      local.get 14
      local.get 22
      i32.add
      local.get 11
      local.get 22
      i32.add
      v128.load32_zero
      v128.load32_lane 1
      v128.load32_lane 2
      v128.load32_lane 3
      local.set 32
      local.get 12
      local.get 15
      i32.add
      local.get 12
      local.get 13
      i32.add
      local.get 12
      local.get 14
      i32.add
      local.get 11
      local.get 12
      i32.add
      v128.load32_zero
      v128.load32_lane 1
      v128.load32_lane 2
      v128.load32_lane 3
    end
    local.set 6
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 3
    local.get 24
    f32x4.mul
    local.get 36
    f32x4.add
    f32x4.pmax
    local.tee 5
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    f32x4.mul
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    f32x4.add
    v128.const i32x4 0x437f8000 0x437f8000 0x437f8000 0x437f8000
    local.get 5
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_s
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 4
    local.get 6
    f32x4.mul
    local.get 29
    f32x4.add
    f32x4.pmax
    local.tee 5
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    f32x4.mul
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    f32x4.add
    v128.const i32x4 0x437f8000 0x437f8000 0x437f8000 0x437f8000
    local.get 5
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_s
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 3
    local.get 39
    f32x4.mul
    local.get 35
    f32x4.add
    f32x4.pmax
    local.tee 5
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    f32x4.mul
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    f32x4.add
    v128.const i32x4 0x437f8000 0x437f8000 0x437f8000 0x437f8000
    local.get 5
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_s
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 4
    local.get 32
    f32x4.mul
    local.get 28
    f32x4.add
    f32x4.pmax
    local.tee 5
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    f32x4.mul
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    f32x4.add
    v128.const i32x4 0x437f8000 0x437f8000 0x437f8000 0x437f8000
    local.get 5
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_s
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 3
    local.get 38
    f32x4.mul
    local.get 34
    f32x4.add
    f32x4.pmax
    local.tee 5
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    f32x4.mul
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    f32x4.add
    v128.const i32x4 0x437f8000 0x437f8000 0x437f8000 0x437f8000
    local.get 5
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_s
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 4
    local.get 31
    f32x4.mul
    local.get 27
    f32x4.add
    f32x4.pmax
    local.tee 5
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    f32x4.mul
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    f32x4.add
    v128.const i32x4 0x437f8000 0x437f8000 0x437f8000 0x437f8000
    local.get 5
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_s
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    local.get 3
    local.get 37
    f32x4.mul
    local.get 33
    f32x4.add
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    f32x4.mul
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    f32x4.add
    i32x4.trunc_sat_f32x4_s
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    local.get 4
    local.get 30
    f32x4.mul
    local.get 26
    f32x4.add
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    f32x4.mul
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    f32x4.add
    i32x4.trunc_sat_f32x4_s
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))

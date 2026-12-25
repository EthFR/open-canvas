  ;; Function 10200
  ;; Initial table slot: 2017
  (func $fn_10200 (type 2) (param i32 i32)
    (local i32 i32 f32 i64)
    global.get 0
    i32.const 448
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i64.const 137438953472
    i64.store offset=364 align=4
    local.get 2
    i64.const 137438953472
    i64.store offset=440 align=4
    local.get 2
    local.get 2
    i32.const 372
    i32.add
    i32.store offset=436
    local.get 2
    local.get 2
    i32.const 104
    i32.add
    local.tee 3
    i32.store offset=360
    local.get 2
    i64.const 69784829952
    i64.store offset=96
    local.get 2
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=80
    local.get 2
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=64
    local.get 2
    i32.const 32
    i32.add
    local.get 3
    local.get 1
    local.get 2
    i32.const -64
    i32.sub
    call $fn_2585
    block  ;; label = @1
      local.get 2
      i32.load8_u offset=60
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 2
      i32.load offset=100
      local.tee 3
      i32.const 128
      i32.and
      if  ;; label = @2
        local.get 2
        local.get 2
        i32.const -64
        i32.sub
        call $fn_252
        local.tee 3
        i32.store offset=100
      end
      local.get 1
      local.get 2
      i32.const 24
      i32.add
      call $fn_1109
      local.get 1
      call $fn_293
      local.set 4
      local.get 2
      local.get 2
      i64.load offset=24
      local.tee 5
      i64.store offset=8
      local.get 2
      local.get 5
      i64.store
      local.get 2
      i32.const 20
      i32.add
      local.get 2
      local.get 4
      local.get 2
      i32.const 32
      i32.add
      local.get 2
      i32.const -64
      i32.sub
      i32.const 0
      local.get 3
      i32.const 15
      i32.and
      select
      call $fn_2578
      local.get 0
      local.get 2
      i32.load offset=20
      i32.store
      local.get 2
      i32.load8_u offset=60
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=48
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
    local.get 2
    i32.load8_u offset=444
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 2
      i32.load offset=436
      call $free_if_nonzero_208
    end
    local.get 2
    i32.load8_u offset=368
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 2
      i32.load offset=360
      call $free_if_nonzero_208
    end
    local.get 2
    i32.const 448
    i32.add
    global.set 0)
  ;; Function 10201
  ;; Public source: SkRadialGradient::asGradient(SkShaderBase::GradientInfo*, SkMatrix*) const | src/shaders/gradients/SkRadialGradient.cpp | match: exact
  ;; Initial table slot: 2022
  (func $fn_10201 (type 5) (param i32 i32 i32) (result i32)
    local.get 1
    if  ;; label = @1
      local.get 0
      local.get 1
      call $fn_2583
      local.get 1
      local.get 0
      i64.load offset=196 align=4
      i64.store offset=12 align=4
      local.get 1
      local.get 0
      f32.load offset=204
      f32.store offset=28
    end
    local.get 2
    if  ;; label = @1
      local.get 2
      i32.const 908636
      v128.load align=4
      v128.store align=4
      local.get 2
      i32.const 908668
      i64.load align=4
      i64.store offset=32 align=4
      local.get 2
      i32.const 908652
      v128.load align=4
      v128.store offset=16 align=4
    end
    i32.const 3)
  ;; Function 10202
  ;; Public source: SkSweepGradient::getTypeName() const | src/shaders/gradients/SkSweepGradient.cpp | match: exact
  ;; Initial table slot: 2013
  (func $fn_10202 (type 1) (param i32) (result i32)
    i32.const 29941)
  ;; Function 10203
  ;; Initial table slot: 2012
  (func $fn_10203 (type 1) (param i32) (result i32)
    i32.const 2010)
  ;; Function 10204
  ;; Initial table slot: 2016
  (func $fn_10204 (type 6) (param i32 i32 i32 i32)
    (local f32 i32)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 3
    global.set 0
    local.get 2
    i32.const 96
    i32.const 0
    call $via_image_encode_to_bytes_227
    local.get 0
    f32.load offset=208
    local.set 4
    local.get 3
    i64.const 69784829952
    i64.store offset=80
    local.get 3
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=64
    local.get 3
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=48
    local.get 3
    i32.const 48
    i32.add
    local.tee 5
    local.get 4
    f32.const 0x1p+0 (;=1;)
    call $fn_462
    local.get 0
    f32.load offset=204
    local.set 4
    local.get 3
    i64.const 69784829952
    i64.store offset=32
    local.get 3
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=16
    local.get 3
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store
    local.get 3
    local.get 4
    f32.const 0x0p+0 (;=0;)
    call $fn_292
    local.get 3
    i64.const 69784829952
    i64.store offset=128
    local.get 3
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=112
    local.get 3
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=96
    local.get 3
    i32.const 96
    i32.add
    local.tee 0
    local.get 5
    local.get 3
    call $fn_406
    local.get 2
    local.get 1
    local.get 0
    call $fn_2696
    local.get 3
    i32.const 144
    i32.add
    global.set 0)
  ;; Function 10205
  ;; Public source: SkSweepGradient::flatten(SkWriteBuffer&) const | src/shaders/gradients/SkSweepGradient.cpp | match: exact
  ;; Initial table slot: 2014
  (func $fn_10205 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    call $fn_2067
    local.get 1
    local.get 0
    i32.const 196
    i32.add
    local.get 1
    i32.load
    i32.load offset=64
    call_indirect (type 2)
    local.get 1
    local.get 0
    f32.load offset=204
    local.get 1
    i32.load
    i32.load offset=20
    call_indirect (type 20)
    local.get 1
    local.get 0
    f32.load offset=208
    local.get 1
    i32.load
    i32.load offset=20
    call_indirect (type 20))
  ;; Function 10206
  ;; Initial table slot: 2010
  (func $fn_10206 (type 2) (param i32 i32)
    (local i32 i32 f32 f32 i64)
    global.get 0
    i32.const 448
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i64.const 137438953472
    i64.store offset=364 align=4
    local.get 2
    i64.const 137438953472
    i64.store offset=440 align=4
    local.get 2
    local.get 2
    i32.const 372
    i32.add
    i32.store offset=436
    local.get 2
    local.get 2
    i32.const 104
    i32.add
    local.tee 3
    i32.store offset=360
    local.get 2
    i64.const 69784829952
    i64.store offset=96
    local.get 2
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=80
    local.get 2
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=64
    local.get 2
    i32.const 32
    i32.add
    local.get 3
    local.get 1
    local.get 2
    i32.const -64
    i32.sub
    call $fn_2585
    block  ;; label = @1
      local.get 2
      i32.load8_u offset=60
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 2
      i32.load offset=100
      local.tee 3
      i32.const 128
      i32.and
      if  ;; label = @2
        local.get 2
        local.get 2
        i32.const -64
        i32.sub
        call $fn_252
        local.tee 3
        i32.store offset=100
      end
      local.get 1
      local.get 2
      i32.const 24
      i32.add
      call $fn_1109
      local.get 1
      call $fn_293
      local.set 4
      local.get 1
      call $fn_293
      local.set 5
      local.get 2
      local.get 2
      i64.load offset=24
      local.tee 6
      i64.store offset=8
      local.get 2
      local.get 6
      i64.store
      local.get 2
      i32.const 20
      i32.add
      local.get 2
      local.get 4
      f32.const -0x1.68p+8 (;=-360;)
      f32.mul
      f32.const 0x1p+0 (;=1;)
      local.get 5
      f32.div
      local.get 4
      f32.sub
      f32.const 0x1.68p+8 (;=360;)
      f32.mul
      local.get 2
      i32.const 32
      i32.add
      local.get 2
      i32.const -64
      i32.sub
      i32.const 0
      local.get 3
      i32.const 15
      i32.and
      select
      call $via_shader_make_sweep_gradient_2579
      local.get 0
      local.get 2
      i32.load offset=20
      i32.store
      local.get 2
      i32.load8_u offset=60
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=48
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
    local.get 2
    i32.load8_u offset=444
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 2
      i32.load offset=436
      call $free_if_nonzero_208
    end
    local.get 2
    i32.load8_u offset=368
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 2
      i32.load offset=360
      call $free_if_nonzero_208
    end
    local.get 2
    i32.const 448
    i32.add
    global.set 0)
  ;; Function 10207
  ;; Public source: SkSweepGradient::asGradient(SkShaderBase::GradientInfo*, SkMatrix*) const | src/shaders/gradients/SkSweepGradient.cpp | match: exact
  ;; Initial table slot: 2015
  (func $fn_10207 (type 5) (param i32 i32 i32) (result i32)
    local.get 1
    if  ;; label = @1
      local.get 0
      local.get 1
      call $fn_2583
      local.get 1
      local.get 0
      i64.load offset=196 align=4
      i64.store offset=12 align=4
      local.get 1
      local.get 0
      f32.load offset=208
      f32.store offset=20
      local.get 1
      local.get 0
      f32.load offset=204
      f32.store offset=24
    end
    local.get 2
    if  ;; label = @1
      local.get 2
      i32.const 908636
      v128.load align=4
      v128.store align=4
      local.get 2
      i32.const 908668
      i64.load align=4
      i64.store offset=32 align=4
      local.get 2
      i32.const 908652
      v128.load align=4
      v128.store offset=16 align=4
    end
    i32.const 4)
  ;; Function 10208
  ;; Public source: SkLinearGradient::getTypeName() const | src/shaders/gradients/SkLinearGradient.cpp | match: exact
  ;; Initial table slot: 2006
  (func $fn_10208 (type 1) (param i32) (result i32)
    i32.const 29924)
  ;; Function 10209
  ;; Initial table slot: 2005
  (func $fn_10209 (type 1) (param i32) (result i32)
    i32.const 2003)
  ;; Function 10210
  ;; Public source: SkLinearGradient::asGradient(SkShaderBase::GradientInfo*, SkMatrix*) const | src/shaders/gradients/SkLinearGradient.cpp | match: exact
  ;; Initial table slot: 2008
  (func $fn_10210 (type 5) (param i32 i32 i32) (result i32)
    local.get 1
    if  ;; label = @1
      local.get 0
      local.get 1
      call $fn_2583
      local.get 1
      local.get 0
      i64.load offset=196 align=4
      i64.store offset=12 align=4
      local.get 1
      local.get 0
      i64.load offset=204 align=4
      i64.store offset=20 align=4
    end
    local.get 2
    if  ;; label = @1
      local.get 2
      i32.const 908636
      v128.load align=4
      v128.store align=4
      local.get 2
      i32.const 908668
      i64.load align=4
      i64.store offset=32 align=4
      local.get 2
      i32.const 908652
      v128.load align=4
      v128.store offset=16 align=4
    end
    i32.const 2)
  ;; Function 10211
  ;; Public source: SkLinearGradient::flatten(SkWriteBuffer&) const | src/shaders/gradients/SkLinearGradient.cpp | match: exact
  ;; Initial table slot: 2007
  (func $fn_10211 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    call $fn_2067
    local.get 1
    local.get 0
    i32.const 196
    i32.add
    local.get 1
    i32.load
    i32.load offset=64
    call_indirect (type 2)
    local.get 1
    local.get 0
    i32.const 204
    i32.add
    local.get 1
    i32.load
    i32.load offset=64
    call_indirect (type 2))
  ;; Function 10212
  ;; Initial table slot: 2003
  (func $fn_10212 (type 2) (param i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 448
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i64.const 137438953472
    i64.store offset=364 align=4
    local.get 2
    i64.const 137438953472
    i64.store offset=440 align=4
    local.get 2
    local.get 2
    i32.const 372
    i32.add
    i32.store offset=436
    local.get 2
    local.get 2
    i32.const 104
    i32.add
    local.tee 3
    i32.store offset=360
    local.get 2
    i64.const 69784829952
    i64.store offset=96
    local.get 2
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=80
    local.get 2
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=64
    local.get 2
    i32.const 32
    i32.add
    local.get 3
    local.get 1
    local.get 2
    i32.const -64
    i32.sub
    call $fn_2585
    block  ;; label = @1
      local.get 2
      i32.load8_u offset=60
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 2
      i32.load offset=100
      local.tee 3
      i32.const 128
      i32.and
      if  ;; label = @2
        local.get 2
        local.get 2
        i32.const -64
        i32.sub
        call $fn_252
        local.tee 3
        i32.store offset=100
      end
      local.get 1
      local.get 2
      i32.const 16
      i32.add
      local.tee 4
      call $fn_1109
      local.get 1
      local.get 2
      i32.const 8
      i32.add
      local.tee 1
      call $fn_1109
      local.get 2
      local.get 2
      i64.load offset=8
      i64.store offset=24
      local.get 1
      local.get 4
      local.get 2
      i32.const 32
      i32.add
      local.get 2
      i32.const -64
      i32.sub
      i32.const 0
      local.get 3
      i32.const 15
      i32.and
      select
      call $via_shader_make_linear_gradient_3449
      local.get 0
      local.get 2
      i32.load offset=8
      i32.store
      local.get 2
      i32.load8_u offset=60
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=48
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
    local.get 2
    i32.load8_u offset=444
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 2
      i32.load offset=436
      call $free_if_nonzero_208
    end
    local.get 2
    i32.load8_u offset=368
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 2
      i32.load offset=360
      call $free_if_nonzero_208
    end
    local.get 2
    i32.const 448
    i32.add
    global.set 0)
  ;; Function 10213
  ;; Public source: premul_polar(SkRGBA4f<(SkAlphaType)2>) | src/shaders/gradients/SkGradientBaseShader.cpp | match: exact
  ;; Initial table slot: 1995
  (func $fn_10213 (type 2) (param i32 i32)
    (local f32 f32)
    local.get 0
    local.get 1
    f32.load
    f32.store
    local.get 0
    local.get 1
    f32.load offset=4
    local.get 1
    f32.load offset=12
    local.tee 2
    f32.mul
    f32.store offset=4
    local.get 1
    f32.load offset=8
    local.set 3
    local.get 0
    local.get 2
    f32.store offset=12
    local.get 0
    local.get 2
    local.get 3
    f32.mul
    f32.store offset=8)
  ;; Function 10214
  ;; Public source: premul_rgb(SkRGBA4f<(SkAlphaType)2>) | src/shaders/gradients/SkGradientBaseShader.cpp | match: exact
  ;; Initial table slot: 1994
  (func $fn_10214 (type 2) (param i32 i32)
    (local f32 f32)
    local.get 0
    local.get 1
    f32.load
    local.get 1
    f32.load offset=12
    local.tee 2
    f32.mul
    f32.store
    local.get 0
    local.get 2
    local.get 1
    f32.load offset=4
    f32.mul
    f32.store offset=4
    local.get 1
    f32.load offset=8
    local.set 3
    local.get 0
    local.get 2
    f32.store offset=12
    local.get 0
    local.get 2
    local.get 3
    f32.mul
    f32.store offset=8)
  ;; Function 10215
  ;; Public source: lin_srgb_to_okhcl(SkRGBA4f<(SkAlphaType)2>, bool*) | src/shaders/gradients/SkGradientBaseShader.cpp | match: exact
  ;; Initial table slot: 1993
  (func $fn_10215 (type 4) (param i32 i32 i32)
    (local f32 f32 f32 f32 f32 f32)
    local.get 1
    f32.load
    local.tee 3
    f32.const 0x1.a61d62p-2 (;=0.412221;)
    f32.mul
    local.get 1
    f32.load offset=4
    local.tee 4
    f32.const 0x1.129a2ep-1 (;=0.536333;)
    f32.mul
    f32.add
    local.get 1
    f32.load offset=8
    local.tee 5
    f32.const 0x1.a57212p-5 (;=0.051446;)
    f32.mul
    f32.add
    call $fn_877
    local.tee 6
    f32.const 0x1.fa5e1cp+0 (;=1.978;)
    f32.mul
    local.get 3
    f32.const 0x1.b1fa76p-3 (;=0.211903;)
    f32.mul
    local.get 4
    f32.const 0x1.5c84a6p-1 (;=0.6807;)
    f32.mul
    f32.add
    local.get 5
    f32.const 0x1.b7e5ep-4 (;=0.107397;)
    f32.mul
    f32.add
    call $fn_877
    local.tee 7
    f32.const -0x1.36dc1cp+1 (;=-2.42859;)
    f32.mul
    f32.add
    local.get 3
    f32.const 0x1.69afd8p-4 (;=0.0883025;)
    f32.mul
    local.get 4
    f32.const 0x1.207ae8p-2 (;=0.281719;)
    f32.mul
    f32.add
    local.get 5
    f32.const 0x1.428c92p-1 (;=0.629979;)
    f32.mul
    f32.add
    call $fn_877
    local.tee 3
    f32.const 0x1.cd687p-2 (;=0.450594;)
    f32.mul
    f32.add
    local.tee 4
    local.get 4
    f32.mul
    local.get 6
    f32.const 0x1.a86968p-6 (;=0.025904;)
    f32.mul
    local.get 7
    f32.const 0x1.90c776p-1 (;=0.782772;)
    f32.mul
    f32.add
    local.get 3
    f32.const -0x1.9e0acp-1 (;=-0.808676;)
    f32.mul
    f32.add
    local.tee 5
    local.get 5
    f32.mul
    f32.add
    f32.sqrt
    local.tee 8
    f32.const 0x1.0c6f7ap-20 (;=1e-06;)
    f32.le
    if  ;; label = @1
      local.get 2
      i32.const 1
      i32.store8
    end
    local.get 0
    local.get 8
    f32.store offset=4
    local.get 0
    local.get 6
    f32.const 0x1.af02a4p-3 (;=0.210454;)
    f32.mul
    local.get 7
    f32.const 0x1.965512p-1 (;=0.793618;)
    f32.mul
    f32.add
    local.get 3
    f32.const -0x1.0add9cp-8 (;=-0.00407205;)
    f32.mul
    f32.add
    f32.store offset=8
    local.get 0
    local.get 5
    local.get 4
    call $fn_1402
    f32.const 0x1.ca5dcp+5 (;=57.2958;)
    f32.mul
    local.tee 3
    local.get 3
    f32.const 0x1.68p+8 (;=360;)
    f32.add
    local.get 3
    f32.const 0x0p+0 (;=0;)
    f32.ge
    select
    f32.store
    local.get 0
    local.get 1
    f32.load offset=12
    f32.store offset=12)
  ;; Function 10216
  ;; Public source: lin_srgb_to_oklab(SkRGBA4f<(SkAlphaType)2>, bool*) | src/shaders/gradients/SkGradientBaseShader.cpp | match: exact
  ;; Initial table slot: 1992
  (func $fn_10216 (type 4) (param i32 i32 i32)
    (local f32 f32 f32 f32 f32)
    local.get 0
    local.get 1
    f32.load
    local.tee 3
    f32.const 0x1.a61d62p-2 (;=0.412221;)
    f32.mul
    local.get 1
    f32.load offset=4
    local.tee 4
    f32.const 0x1.129a2ep-1 (;=0.536333;)
    f32.mul
    f32.add
    local.get 1
    f32.load offset=8
    local.tee 5
    f32.const 0x1.a57212p-5 (;=0.051446;)
    f32.mul
    f32.add
    call $fn_877
    local.tee 6
    f32.const 0x1.a86968p-6 (;=0.025904;)
    f32.mul
    local.get 3
    f32.const 0x1.b1fa76p-3 (;=0.211903;)
    f32.mul
    local.get 4
    f32.const 0x1.5c84a6p-1 (;=0.6807;)
    f32.mul
    f32.add
    local.get 5
    f32.const 0x1.b7e5ep-4 (;=0.107397;)
    f32.mul
    f32.add
    call $fn_877
    local.tee 7
    f32.const 0x1.90c776p-1 (;=0.782772;)
    f32.mul
    f32.add
    local.get 3
    f32.const 0x1.69afd8p-4 (;=0.0883025;)
    f32.mul
    local.get 4
    f32.const 0x1.207ae8p-2 (;=0.281719;)
    f32.mul
    f32.add
    local.get 5
    f32.const 0x1.428c92p-1 (;=0.629979;)
    f32.mul
    f32.add
    call $fn_877
    local.tee 3
    f32.const -0x1.9e0acp-1 (;=-0.808676;)
    f32.mul
    f32.add
    f32.store offset=8
    local.get 0
    local.get 6
    f32.const 0x1.fa5e1cp+0 (;=1.978;)
    f32.mul
    local.get 7
    f32.const -0x1.36dc1cp+1 (;=-2.42859;)
    f32.mul
    f32.add
    local.get 3
    f32.const 0x1.cd687p-2 (;=0.450594;)
    f32.mul
    f32.add
    f32.store offset=4
    local.get 0
    local.get 6
    f32.const 0x1.af02a4p-3 (;=0.210454;)
    f32.mul
    local.get 7
    f32.const 0x1.965512p-1 (;=0.793618;)
    f32.mul
    f32.add
    local.get 3
    f32.const -0x1.0add9cp-8 (;=-0.00407205;)
    f32.mul
    f32.add
    f32.store
    local.get 0
    local.get 1
    f32.load offset=12
    f32.store offset=12)
  ;; Function 10217
  ;; Public source: xyzd50_to_hcl(SkRGBA4f<(SkAlphaType)2>, bool*) | src/shaders/gradients/SkGradientBaseShader.cpp | match: exact
  ;; Initial table slot: 1991
  (func $fn_10217 (type 4) (param i32 i32 i32)
    (local f32 f32 f32 f32)
    local.get 1
    f32.load offset=8
    local.set 4
    local.get 1
    f32.load offset=4
    local.set 3
    block (result f32)  ;; label = @1
      local.get 1
      f32.load
      f32.const 0x1.edb828p-1 (;=0.964296;)
      f32.div
      local.tee 5
      f32.const 0x1.22354ep-7 (;=0.00885645;)
      f32.gt
      if  ;; label = @2
        local.get 5
        call $fn_877
        br 1 (;@1;)
      end
      local.get 5
      f32.const 0x1.c3a5eep+9 (;=903.296;)
      f32.mul
      f32.const 0x1p+4 (;=16;)
      f32.add
      f32.const 0x1.dp+6 (;=116;)
      f32.div
    end
    local.get 3
    f32.const 0x1.22354ep-7 (;=0.00885645;)
    f32.gt
    if (result f32)  ;; label = @1
      local.get 3
      call $fn_877
    else
      local.get 3
      f32.const 0x1.c3a5eep+9 (;=903.296;)
      f32.mul
      f32.const 0x1p+4 (;=16;)
      f32.add
      f32.const 0x1.dp+6 (;=116;)
      f32.div
    end
    local.tee 3
    f32.sub
    f32.const 0x1.f4p+8 (;=500;)
    f32.mul
    local.tee 5
    local.get 5
    f32.mul
    local.get 3
    block (result f32)  ;; label = @1
      local.get 4
      f32.const 0x1.a6741ap-1 (;=0.825105;)
      f32.div
      local.tee 4
      f32.const 0x1.22354ep-7 (;=0.00885645;)
      f32.gt
      i32.eqz
      if  ;; label = @2
        local.get 4
        f32.const 0x1.c3a5eep+9 (;=903.296;)
        f32.mul
        f32.const 0x1p+4 (;=16;)
        f32.add
        f32.const 0x1.dp+6 (;=116;)
        f32.div
        br 1 (;@1;)
      end
      local.get 4
      call $fn_877
    end
    f32.sub
    f32.const 0x1.9p+7 (;=200;)
    f32.mul
    local.tee 4
    local.get 4
    f32.mul
    f32.add
    f32.sqrt
    local.tee 6
    f32.const 0x1.47ae14p-7 (;=0.01;)
    f32.le
    if  ;; label = @1
      local.get 2
      i32.const 1
      i32.store8
    end
    local.get 0
    local.get 6
    f32.store offset=4
    local.get 0
    local.get 3
    f32.const 0x1.dp+6 (;=116;)
    f32.mul
    f32.const -0x1p+4 (;=-16;)
    f32.add
    f32.store offset=8
    local.get 0
    local.get 4
    local.get 5
    call $fn_1402
    f32.const 0x1.ca5dcp+5 (;=57.2958;)
    f32.mul
    local.tee 3
    local.get 3
    f32.const 0x1.68p+8 (;=360;)
    f32.add
    local.get 3
    f32.const 0x0p+0 (;=0;)
    f32.ge
    select
    f32.store
    local.get 0
    local.get 1
    f32.load offset=12
    f32.store offset=12)
  ;; Function 10218
  ;; Public source: xyzd50_to_lab(SkRGBA4f<(SkAlphaType)2>, bool*) | src/shaders/gradients/SkGradientBaseShader.cpp | match: exact
  ;; Initial table slot: 1990
  (func $fn_10218 (type 4) (param i32 i32 i32)
    (local f32 f32 f32)
    block (result f32)  ;; label = @1
      local.get 1
      f32.load
      f32.const 0x1.edb828p-1 (;=0.964296;)
      f32.div
      local.tee 3
      f32.const 0x1.22354ep-7 (;=0.00885645;)
      f32.gt
      if  ;; label = @2
        local.get 3
        call $fn_877
        br 1 (;@1;)
      end
      local.get 3
      f32.const 0x1.c3a5eep+9 (;=903.296;)
      f32.mul
      f32.const 0x1p+4 (;=16;)
      f32.add
      f32.const 0x1.dp+6 (;=116;)
      f32.div
    end
    local.set 5
    local.get 0
    block (result f32)  ;; label = @1
      local.get 1
      f32.load offset=4
      local.tee 3
      f32.const 0x1.22354ep-7 (;=0.00885645;)
      f32.gt
      i32.eqz
      if  ;; label = @2
        local.get 3
        f32.const 0x1.c3a5eep+9 (;=903.296;)
        f32.mul
        f32.const 0x1p+4 (;=16;)
        f32.add
        f32.const 0x1.dp+6 (;=116;)
        f32.div
        br 1 (;@1;)
      end
      local.get 3
      call $fn_877
    end
    local.tee 3
    block (result f32)  ;; label = @1
      local.get 1
      f32.load offset=8
      f32.const 0x1.a6741ap-1 (;=0.825105;)
      f32.div
      local.tee 4
      f32.const 0x1.22354ep-7 (;=0.00885645;)
      f32.gt
      i32.eqz
      if  ;; label = @2
        local.get 4
        f32.const 0x1.c3a5eep+9 (;=903.296;)
        f32.mul
        f32.const 0x1p+4 (;=16;)
        f32.add
        f32.const 0x1.dp+6 (;=116;)
        f32.div
        br 1 (;@1;)
      end
      local.get 4
      call $fn_877
    end
    f32.sub
    f32.const 0x1.9p+7 (;=200;)
    f32.mul
    f32.store offset=8
    local.get 0
    local.get 5
    local.get 3
    f32.sub
    f32.const 0x1.f4p+8 (;=500;)
    f32.mul
    f32.store offset=4
    local.get 0
    local.get 3
    f32.const 0x1.dp+6 (;=116;)
    f32.mul
    f32.const -0x1p+4 (;=-16;)
    f32.add
    f32.store
    local.get 0
    local.get 1
    f32.load offset=12
    f32.store offset=12)
  ;; Function 10219
  ;; Public source: srgb_to_hwb(SkRGBA4f<(SkAlphaType)2>, bool*) | src/shaders/gradients/SkGradientBaseShader.cpp | match: exact
  ;; Initial table slot: 1989
  (func $fn_10219 (type 4) (param i32 i32 i32)
    (local f32 f32 f32 f32 f32 f32 f32 f32 i32)
    block  ;; label = @1
      local.get 1
      f32.load offset=8
      local.tee 6
      local.get 1
      f32.load offset=4
      local.tee 4
      local.get 1
      f32.load
      local.tee 7
      local.get 4
      local.get 7
      f32.gt
      select
      local.tee 5
      local.get 5
      local.get 6
      f32.lt
      select
      local.tee 5
      local.get 6
      local.get 4
      local.get 7
      local.get 4
      local.get 7
      f32.lt
      select
      local.tee 8
      local.get 6
      local.get 8
      f32.lt
      select
      local.tee 9
      f32.sub
      local.tee 8
      f32.const 0x0p+0 (;=0;)
      f32.ne
      if  ;; label = @2
        i32.const 1
        local.set 11
        block  ;; label = @3
          local.get 5
          local.get 9
          f32.add
          f32.const 0x1p-1 (;=0.5;)
          f32.mul
          local.tee 3
          f32.const 0x0p+0 (;=0;)
          f32.eq
          br_if 0 (;@3;)
          local.get 3
          f32.const 0x1p+0 (;=1;)
          f32.eq
          br_if 0 (;@3;)
          local.get 5
          local.get 3
          f32.sub
          f32.const 0x1p+0 (;=1;)
          local.get 3
          f32.sub
          local.tee 10
          local.get 3
          local.get 3
          local.get 10
          f32.gt
          select
          f32.div
          f32.const 0x0p+0 (;=0;)
          f32.eq
          local.set 11
        end
        block (result f32)  ;; label = @3
          f32.const 0x1.8p+2 (;=6;)
          f32.const 0x0p+0 (;=0;)
          local.get 4
          local.get 6
          f32.lt
          select
          local.get 4
          local.get 6
          f32.sub
          local.get 8
          f32.div
          f32.add
          local.get 5
          local.get 7
          f32.eq
          br_if 0 (;@3;)
          drop
          local.get 6
          local.get 7
          f32.sub
          local.get 8
          f32.div
          f32.const 0x1p+1 (;=2;)
          f32.add
          local.get 4
          local.get 5
          f32.eq
          br_if 0 (;@3;)
          drop
          local.get 7
          local.get 4
          f32.sub
          local.get 8
          f32.div
          f32.const 0x1p+2 (;=4;)
          f32.add
        end
        f32.const 0x1.ep+5 (;=60;)
        f32.mul
        local.set 3
        local.get 11
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 2
      i32.const 1
      i32.store8
    end
    local.get 0
    local.get 3
    f32.store
    local.get 0
    local.get 9
    f32.const 0x1.9p+6 (;=100;)
    f32.mul
    f32.store offset=4
    local.get 0
    f32.const 0x1p+0 (;=1;)
    local.get 5
    f32.sub
    f32.const 0x1.9p+6 (;=100;)
    f32.mul
    f32.store offset=8
    local.get 0
    local.get 1
    f32.load offset=12
    f32.store offset=12)
  ;; Function 10220
  ;; Public source: srgb_to_hsl(SkRGBA4f<(SkAlphaType)2>, bool*) | src/shaders/gradients/SkGradientBaseShader.cpp | match: exact
  ;; Initial table slot: 1988
  (func $fn_10220 (type 4) (param i32 i32 i32)
    (local f32 f32 f32 f32 f32 f32 f32 f32)
    local.get 1
    f32.load offset=8
    local.tee 5
    local.get 1
    f32.load offset=4
    local.tee 4
    local.get 1
    f32.load
    local.tee 6
    local.get 4
    local.get 6
    f32.gt
    select
    local.tee 3
    local.get 3
    local.get 5
    f32.lt
    select
    local.tee 9
    local.get 5
    local.get 4
    local.get 6
    local.get 4
    local.get 6
    f32.lt
    select
    local.tee 3
    local.get 3
    local.get 5
    f32.gt
    select
    local.tee 8
    f32.add
    f32.const 0x1p-1 (;=0.5;)
    f32.mul
    local.set 3
    block  ;; label = @1
      local.get 9
      local.get 8
      f32.sub
      local.tee 8
      f32.const 0x0p+0 (;=0;)
      f32.ne
      if  ;; label = @2
        block  ;; label = @3
          local.get 3
          f32.const 0x0p+0 (;=0;)
          f32.eq
          br_if 0 (;@3;)
          local.get 3
          f32.const 0x1p+0 (;=1;)
          f32.eq
          br_if 0 (;@3;)
          local.get 9
          local.get 3
          f32.sub
          f32.const 0x1p+0 (;=1;)
          local.get 3
          f32.sub
          local.tee 7
          local.get 3
          local.get 3
          local.get 7
          f32.gt
          select
          f32.div
          local.set 7
        end
        block (result f32)  ;; label = @3
          f32.const 0x1.8p+2 (;=6;)
          f32.const 0x0p+0 (;=0;)
          local.get 4
          local.get 5
          f32.lt
          select
          local.get 4
          local.get 5
          f32.sub
          local.get 8
          f32.div
          f32.add
          local.get 6
          local.get 9
          f32.eq
          br_if 0 (;@3;)
          drop
          local.get 5
          local.get 6
          f32.sub
          local.get 8
          f32.div
          f32.const 0x1p+1 (;=2;)
          f32.add
          local.get 4
          local.get 9
          f32.eq
          br_if 0 (;@3;)
          drop
          local.get 6
          local.get 4
          f32.sub
          local.get 8
          f32.div
          f32.const 0x1p+2 (;=4;)
          f32.add
        end
        f32.const 0x1.ep+5 (;=60;)
        f32.mul
        local.set 10
        local.get 7
        f32.const 0x0p+0 (;=0;)
        f32.ne
        br_if 1 (;@1;)
      end
      local.get 2
      i32.const 1
      i32.store8
    end
    local.get 0
    local.get 10
    f32.store
    local.get 0
    local.get 3
    f32.const 0x1.9p+6 (;=100;)
    f32.mul
    f32.store offset=8
    local.get 0
    local.get 7
    f32.const 0x1.9p+6 (;=100;)
    f32.mul
    f32.store offset=4
    local.get 0
    local.get 1
    f32.load offset=12
    f32.store offset=12)
  ;; Function 10221
  ;; Initial table slot: 2002
  (func $fn_10221 (type 3) (param i32 i32) (result i32)
    (local f32 f32 f32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=152
      local.tee 6
      i32.eqz
      if  ;; label = @2
        br 1 (;@1;)
      end
      local.get 6
      i32.const 1
      i32.and
      local.get 0
      i32.load offset=136
      local.set 7
      block  ;; label = @2
        local.get 6
        i32.const 1
        i32.eq
        if  ;; label = @3
          i32.const 0
          local.set 0
          br 1 (;@2;)
        end
        local.get 6
        i32.const -2
        i32.and
        local.set 10
        i32.const 0
        local.set 0
        loop  ;; label = @3
          local.get 2
          local.get 7
          local.get 0
          i32.const 4
          i32.shl
          i32.add
          local.tee 5
          f32.load offset=8
          f32.add
          local.get 5
          f32.load offset=24
          f32.add
          local.set 2
          local.get 3
          local.get 5
          f32.load offset=4
          f32.add
          local.get 5
          f32.load offset=20
          f32.add
          local.set 3
          local.get 4
          local.get 5
          f32.load
          f32.add
          local.get 5
          f32.load offset=16
          f32.add
          local.set 4
          local.get 0
          i32.const 2
          i32.add
          local.set 0
          local.get 8
          i32.const 2
          i32.add
          local.tee 8
          local.get 10
          i32.ne
          br_if 0 (;@3;)
        end
      end
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 7
      local.get 0
      i32.const 4
      i32.shl
      i32.add
      local.tee 0
      f32.load offset=8
      f32.add
      local.set 2
      local.get 3
      local.get 0
      f32.load offset=4
      f32.add
      local.set 3
      local.get 4
      local.get 0
      f32.load
      f32.add
      local.set 4
    end
    local.get 1
    i32.const 1065353216
    i32.store offset=12
    local.get 1
    local.get 2
    f32.const 0x1p+0 (;=1;)
    local.get 6
    f32.convert_i32_u
    f32.div
    local.tee 2
    f32.mul
    f32.store offset=8
    local.get 1
    local.get 3
    local.get 2
    f32.mul
    f32.store offset=4
    local.get 1
    local.get 4
    local.get 2
    f32.mul
    f32.store
    i32.const 1)
  ;; Function 10222
  ;; Initial table slot: 1999
  (func $fn_10222 (type 1) (param i32) (result i32)
    local.get 0
    i32.load8_u offset=192
    local.get 0
    i32.load offset=48
    i32.const 3
    i32.ne
    i32.and)
  ;; Function 10223
  ;; Initial table slot: 2001
  (func $fn_10223 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 576
    i32.sub
    local.tee 5
    global.set 0
    local.get 1
    i32.load offset=4
    local.set 3
    local.get 1
    i32.load
    local.set 6
    local.get 5
    i32.const 448
    i32.add
    local.get 2
    local.get 1
    local.get 0
    i32.const 8
    i32.add
    call $fn_1737
    block  ;; label = @1
      local.get 5
      i32.load8_u offset=572
      local.tee 9
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 5
      i32.const 120
      i32.add
      local.tee 4
      local.get 5
      i32.const 432
      i32.add
      local.tee 2
      i32.store
      local.get 4
      i64.const 17179869184
      i64.store offset=48 align=4
      local.get 4
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=4 align=4
      local.get 4
      local.get 4
      i32.const 20
      i32.add
      i32.store offset=44
      local.get 2
      local.get 5
      i32.const 176
      i32.add
      i32.const 256
      i32.const 256
      call $fn_375
      local.get 0
      local.get 3
      local.get 6
      local.get 4
      local.get 0
      i32.load
      i32.load offset=64
      call_indirect (type 6)
      i32.const 90
      local.set 8
      i32.const 0
      local.set 2
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load offset=48
                br_table 2 (;@4;) 0 (;@6;) 3 (;@3;) 1 (;@5;) 4 (;@2;)
              end
              i32.const 91
              local.set 8
              br 2 (;@3;)
            end
            i32.const 0
            local.get 3
            i32.load offset=4
            local.tee 2
            i32.sub
            i32.const 3
            i32.and
            local.tee 7
            i32.const 80
            i32.or
            local.get 3
            i32.load offset=8
            local.get 2
            i32.sub
            i32.gt_u
            if  ;; label = @5
              local.get 3
              i32.const 80
              i32.const 4
              call $fn_232
              i32.const 0
              local.get 3
              i32.load offset=4
              local.tee 2
              i32.sub
              i32.const 3
              i32.and
              local.set 7
            end
            local.get 3
            local.get 2
            local.get 7
            i32.add
            local.tee 2
            i32.const 80
            i32.add
            i32.store offset=4
            local.get 2
            i32.const 0
            i32.const 80
            memory.fill
            local.get 2
            i32.const 1065353217
            i32.store offset=64
            local.get 6
            i32.const 85
            local.get 2
            call $via_image_encode_to_bytes_227
          end
          local.get 0
          i32.load offset=140
          if  ;; label = @4
            local.get 2
            local.set 7
            br 2 (;@2;)
          end
          i32.const 89
          local.set 8
        end
        local.get 6
        local.get 8
        i32.const 0
        call $via_image_encode_to_bytes_227
        local.get 2
        local.set 7
      end
      local.get 6
      local.get 3
      local.get 5
      i32.const 8
      i32.add
      local.get 0
      local.get 1
      i32.load offset=12
      i32.const 0
      call $fn_5526
      local.tee 2
      i32.load offset=64
      local.get 2
      i32.load offset=104
      local.get 2
      i32.load offset=68
      call $fn_5527
      local.get 6
      local.get 3
      local.get 0
      i32.load8_u offset=192
      local.get 0
      i32.const 148
      i32.add
      local.get 2
      i32.load offset=108
      local.get 1
      i32.load offset=12
      call $fn_3450
      local.get 7
      if  ;; label = @2
        local.get 6
        i32.const 88
        local.get 7
        call $via_image_encode_to_bytes_227
      end
      local.get 6
      local.get 4
      call $fn_763
      block  ;; label = @2
        local.get 2
        i32.load offset=108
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
      i32.load8_u offset=100
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 2
        i32.load offset=92
        call $free_if_nonzero_208
      end
      local.get 2
      i32.load8_u offset=72
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 2
        i32.load offset=64
        call $free_if_nonzero_208
      end
      call $fn_280
      drop
      local.get 4
      i32.load8_u offset=52
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.load offset=44
      call $free_if_nonzero_208
    end
    local.get 5
    i32.const 576
    i32.add
    global.set 0
    local.get 9)
  ;; Function 10224
  ;; Initial table slot: 1987
  (func $fn_10224 (type 3) (param i32 i32) (result i32)
    local.get 1
    local.get 0
    v128.load offset=8 align=4
    v128.store align=4
    i32.const 1)
  ;; Function 10225
  ;; Initial table slot: 1984
  (func $fn_10225 (type 3) (param i32 i32) (result i32)
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 0
      v128.load offset=8 align=4
      v128.store align=4
    end
    i32.const 1)
  ;; Function 10226
  ;; Initial table slot: 1983
  (func $fn_10226 (type 1) (param i32) (result i32)
    local.get 0
    f32.load offset=20
    f32.const 0x1p+0 (;=1;)
    f32.eq)
  ;; Function 10227
  ;; Public source: SkColorShader::getTypeName() const | src/shaders/SkColorShader.cpp | match: exact
  ;; Initial table slot: 1981
  (func $fn_10227 (type 1) (param i32) (result i32)
    i32.const 41911)
  ;; Function 10228
  ;; Initial table slot: 1980
  (func $fn_10228 (type 1) (param i32) (result i32)
    i32.const 1977)
  ;; Function 10229
  ;; Initial table slot: 1978
  (func $fn_10229 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 176
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    i32.load offset=24
    i32.const 1
    i32.sub
    i32.const 106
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
    block  ;; label = @1
      local.get 1
      i32.load8_u offset=97
      i32.eqz
      if  ;; label = @2
        local.get 1
        local.get 2
        i32.const 12
        i32.add
        call $fn_518
        block  ;; label = @3
          local.get 1
          call $fn_541
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const 28
          i32.add
          local.get 1
          call $fn_905
          local.get 2
          i32.load offset=28
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const 160
          i32.add
          local.get 1
          i32.load offset=12
          local.get 1
          i32.load offset=16
          call $fn_1735
          local.get 2
          i32.load offset=160
          local.set 4
          local.get 2
          i32.load offset=28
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
          i32.load offset=4
          local.tee 1
          if  ;; label = @4
            local.get 3
            i32.load offset=12
            local.get 3
            i32.load offset=8
            local.get 1
            call_indirect (type 2)
          end
          local.get 3
          call $free
        end
        local.get 2
        f32.load offset=12
        local.tee 7
        local.get 7
        f32.sub
        local.get 2
        f32.load offset=16
        local.tee 8
        f32.mul
        local.get 2
        f32.load offset=20
        local.tee 9
        f32.mul
        local.get 2
        f32.load offset=24
        local.tee 6
        f32.mul
        local.tee 10
        local.get 10
        f32.eq
        if  ;; label = @3
          local.get 2
          local.get 9
          f32.store offset=168
          local.get 2
          local.get 8
          f32.store offset=164
          local.get 2
          local.get 7
          f32.store offset=160
          local.get 2
          f32.const 0x1p+0 (;=1;)
          local.get 6
          f32.const 0x0p+0 (;=0;)
          local.get 6
          f32.const 0x0p+0 (;=0;)
          f32.gt
          select
          local.get 6
          f32.const 0x1p+0 (;=1;)
          f32.gt
          select
          f32.store offset=172
          local.get 2
          i32.const 28
          i32.add
          local.get 4
          i32.const 3
          call $fn_508
          i32.const 3
          call $fn_428
          local.get 2
          i32.const 160
          i32.add
          call $fn_629
          i32.const 24
          call $allocate_or_abort_207
          local.tee 5
          i32.const 1
          i32.store offset=4
          local.get 5
          i32.const 939912
          i32.store
          local.get 5
          i32.const 924520
          i32.store
          local.get 5
          local.get 2
          v128.load offset=160 align=4
          v128.store offset=8 align=4
        end
        local.get 0
        local.get 5
        i32.store
        local.get 4
        i32.eqz
        br_if 1 (;@1;)
        local.get 4
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
        local.get 4
        call $free
        br 1 (;@1;)
      end
      local.get 0
      i32.const 0
      i32.store
    end
    local.get 2
    i32.const 176
    i32.add
    global.set 0)
  ;; Function 10230
  ;; Public source: SkColorShader::appendStages(SkStageRec const&, SkShaders::MatrixRec const&) const | src/shaders/SkColorShader.cpp | match: exact
  ;; Initial table slot: 1986
  (func $fn_10230 (type 5) (param i32 i32 i32) (result i32)
    global.get 0
    i32.const 160
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 0
    v128.load offset=8 align=4
    v128.store offset=144 align=8
    local.get 2
    i32.const 12
    i32.add
    call $fn_508
    i32.const 3
    local.get 1
    i32.load offset=12
    i32.const 2
    call $fn_428
    local.get 2
    i32.const 144
    i32.add
    local.tee 0
    call $fn_629
    local.get 1
    i32.load
    local.get 1
    i32.load offset=4
    local.get 0
    call $fn_1397
    local.get 2
    i32.const 160
    i32.add
    global.set 0
    i32.const 1)
  ;; Function 10231
  ;; Initial table slot: 1982
  (func $fn_10231 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    i32.load
    i32.load offset=56
    call_indirect (type 2))
  ;; Function 10232
  ;; Initial table slot: 1977
  (func $fn_10232 (type 2) (param i32 i32)
    (local i32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 176
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=24
      i32.const 1
      i32.sub
      i32.const 105
      i32.le_u
      if  ;; label = @2
        local.get 2
        i32.const 28
        i32.add
        local.get 1
        call $fn_269
        call $via_shader_make_blend_1540
        local.get 0
        local.get 2
        i32.load offset=28
        i32.store
        br 1 (;@1;)
      end
      local.get 1
      local.get 2
      i32.const 12
      i32.add
      call $fn_518
      local.get 2
      i32.const 8
      i32.add
      call $fn_414
      block  ;; label = @2
        local.get 2
        f32.load offset=12
        local.tee 4
        local.get 4
        f32.sub
        local.get 2
        f32.load offset=16
        local.tee 5
        f32.mul
        local.get 2
        f32.load offset=20
        local.tee 6
        f32.mul
        local.get 2
        f32.load offset=24
        local.tee 3
        f32.mul
        local.tee 7
        local.get 7
        f32.ne
        if  ;; label = @3
          i32.const 0
          local.set 1
          br 1 (;@2;)
        end
        local.get 2
        local.get 6
        f32.store offset=168
        local.get 2
        local.get 5
        f32.store offset=164
        local.get 2
        local.get 4
        f32.store offset=160
        local.get 2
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
        f32.store offset=172
        local.get 2
        i32.const 28
        i32.add
        local.get 2
        i32.load offset=8
        i32.const 3
        call $fn_508
        i32.const 3
        call $fn_428
        local.get 2
        i32.const 160
        i32.add
        call $fn_629
        i32.const 24
        call $allocate_or_abort_207
        local.tee 1
        i32.const 1
        i32.store offset=4
        local.get 1
        i32.const 939912
        i32.store
        local.get 1
        i32.const 924520
        i32.store
        local.get 1
        local.get 2
        v128.load offset=160 align=4
        v128.store offset=8 align=4
      end
      local.get 0
      local.get 1
      i32.store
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
      call $free
    end
    local.get 2
    i32.const 176
    i32.add
    global.set 0)
  ;; Function 10233
  ;; Public source: Horizontal_Sweep_Span | third_party/externals/freetype/src/raster/raster.c | match: exact
  ;; Initial table slot: 1964
  (func $fn_10233 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32)
    local.get 3
    i32.const 0
    local.get 0
    i32.load offset=4
    local.tee 4
    i32.sub
    local.tee 5
    i32.and
    local.set 6
    block  ;; label = @1
      local.get 2
      local.get 2
      local.get 4
      i32.add
      i32.const 1
      i32.sub
      local.get 5
      i32.and
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.load
      i32.shr_s
      local.tee 2
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.load offset=104
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=116
      local.get 1
      i32.const 3
      i32.shr_s
      i32.add
      local.get 2
      local.get 0
      i32.load offset=112
      i32.mul
      i32.sub
      local.tee 2
      local.get 2
      i32.load8_u
      i32.const 128
      local.get 1
      i32.const 7
      i32.and
      i32.shr_u
      i32.or
      i32.store8
    end
    block  ;; label = @1
      local.get 3
      local.get 6
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load
      i32.shr_s
      local.tee 2
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.load offset=104
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=116
      local.get 1
      i32.const 3
      i32.shr_s
      i32.add
      local.get 2
      local.get 0
      i32.load offset=112
      i32.mul
      i32.sub
      local.tee 0
      local.get 0
      i32.load8_u
      i32.const 128
      local.get 1
      i32.const 7
      i32.and
      i32.shr_u
      i32.or
      i32.store8
    end)
  ;; Function 10234
  ;; Public source: Horizontal_Sweep_Drop | third_party/externals/freetype/src/raster/raster.c | match: exact
  ;; Initial table slot: 1963
  (func $fn_10234 (type 6) (param i32 i32 i32 i32)
    (local i32)
    local.get 3
    local.get 0
    i32.load
    local.tee 3
    i32.shr_s
    local.set 4
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          local.get 3
          i32.shr_s
          local.tee 3
          i32.const 0
          i32.lt_s
          br_if 0 (;@3;)
          local.get 3
          local.get 0
          i32.load offset=104
          local.tee 2
          i32.gt_s
          br_if 0 (;@3;)
          local.get 4
          i32.const 0
          i32.lt_s
          br_if 1 (;@2;)
          local.get 2
          local.get 4
          i32.lt_s
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=116
          local.get 1
          i32.const 3
          i32.shr_s
          i32.add
          local.get 4
          local.get 0
          i32.load offset=112
          i32.mul
          i32.sub
          i32.load8_u
          local.get 1
          i32.const 7
          i32.and
          i32.shl
          i32.const 128
          i32.and
          i32.eqz
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 4
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=104
        local.set 2
        local.get 4
        local.set 3
      end
      local.get 2
      local.get 3
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=116
      local.get 1
      i32.const 3
      i32.shr_s
      i32.add
      local.get 3
      local.get 0
      i32.load offset=112
      i32.mul
      i32.sub
      local.tee 0
      local.get 0
      i32.load8_u
      i32.const 128
      local.get 1
      i32.const 7
      i32.and
      i32.shr_u
      i32.or
      i32.store8
    end)
  ;; Function 10235
  ;; Initial table slot: 1961
  (func $fn_10235 (type 4) (param i32 i32 i32)
    local.get 0
    local.get 0
    i32.load offset=116
    local.get 1
    local.get 0
    i32.load offset=112
    i32.mul
    i32.sub
    i32.store offset=120)
  ;; Function 10236
  ;; Public source: Vertical_Sweep_Span | third_party/externals/freetype/src/raster/raster.c | match: exact
  ;; Initial table slot: 1960
  (func $fn_10236 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      local.get 0
      i32.load offset=4
      local.tee 1
      i32.sub
      local.tee 5
      i32.and
      local.get 0
      i32.load
      local.tee 4
      i32.shr_s
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.add
      i32.const 1
      i32.sub
      local.get 5
      i32.and
      local.get 4
      i32.shr_s
      local.tee 1
      local.get 0
      i32.load offset=108
      local.tee 2
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=120
      local.tee 5
      local.get 1
      i32.const 0
      local.get 1
      i32.const 0
      i32.gt_s
      select
      local.tee 4
      i32.const 3
      i32.shr_u
      local.tee 0
      i32.add
      local.set 1
      i32.const -128
      local.get 3
      local.get 2
      local.get 2
      local.get 3
      i32.gt_s
      select
      local.tee 6
      i32.const 7
      i32.and
      i32.shr_s
      local.set 3
      i32.const 255
      local.get 4
      i32.const 7
      i32.and
      i32.shr_u
      local.set 2
      local.get 6
      i32.const 3
      i32.shr_s
      local.tee 4
      local.get 0
      i32.sub
      local.tee 6
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load8_u
        local.get 2
        i32.or
        i32.store8
        block  ;; label = @3
          local.get 6
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 0
            local.set 2
            br 1 (;@3;)
          end
          local.get 4
          i32.const 1
          i32.sub
          local.tee 2
          local.get 0
          i32.sub
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const 1
          i32.add
          i32.const 255
          local.get 0
          memory.fill
        end
        local.get 2
        local.get 5
        i32.add
        local.tee 0
        local.get 0
        i32.load8_u offset=1
        local.get 3
        i32.or
        i32.store8 offset=1
        return
      end
      local.get 1
      local.get 1
      i32.load8_u
      local.get 2
      local.get 3
      i32.and
      i32.or
      i32.store8
    end)
  ;; Function 10237
  ;; Public source: Vertical_Sweep_Drop | third_party/externals/freetype/src/raster/raster.c | match: exact
  ;; Initial table slot: 1959
  (func $fn_10237 (type 6) (param i32 i32 i32 i32)
    local.get 3
    local.get 0
    i32.load
    local.tee 3
    i32.shr_s
    local.set 1
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          local.get 3
          i32.shr_s
          local.tee 3
          i32.const 0
          i32.lt_s
          br_if 0 (;@3;)
          local.get 3
          local.get 0
          i32.load offset=108
          local.tee 2
          i32.gt_s
          br_if 0 (;@3;)
          local.get 1
          i32.const 0
          i32.lt_s
          br_if 1 (;@2;)
          local.get 1
          local.get 2
          i32.gt_s
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=120
          local.get 1
          i32.const 3
          i32.shr_u
          i32.add
          i32.load8_u
          local.get 1
          i32.const 7
          i32.and
          i32.shl
          i32.const 128
          i32.and
          i32.eqz
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 1
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=108
        local.set 2
        local.get 1
        local.set 3
      end
      local.get 2
      local.get 3
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=120
      local.get 3
      i32.const 3
      i32.shr_u
      i32.add
      local.tee 0
      local.get 0
      i32.load8_u
      i32.const 128
      local.get 3
      i32.const 7
      i32.and
      i32.shr_u
      i32.or
      i32.store8
    end)
  ;; Function 10238
  ;; Initial table slot: 1958
  (func $fn_10238 (type 0) (param i32)
    local.get 0
    local.get 0
    i32.load offset=120
    local.get 0
    i32.load offset=112
    i32.sub
    i32.store offset=120)
  ;; Function 10239
  ;; Public source: ft_raster1_render | third_party/externals/freetype/src/raster/raster.c | match: exact
  ;; Initial table slot: 1973
  (func $fn_10239 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 4
    global.set 0
    local.get 4
    i32.const 0
    i32.store offset=60
    local.get 1
    i32.const 108
    i32.add
    local.set 7
    local.get 0
    i32.load offset=8
    local.set 6
    block (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 4
            local.get 1
            i32.load offset=72
            local.get 0
            i32.load offset=16
            i32.ne
            if (result i32)  ;; label = @5
              i32.const 6
            else
              i32.const 19
              local.get 2
              i32.const 2
              i32.ne
              br_if 4 (;@1;)
              drop
              local.get 1
              i32.load offset=156
              i32.load8_u offset=4
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 1
                i32.load offset=88
                local.tee 2
                if  ;; label = @7
                  local.get 6
                  local.get 2
                  local.get 6
                  i32.load offset=8
                  call_indirect (type 2)
                end
                local.get 1
                i32.const 0
                i32.store offset=88
                local.get 1
                i32.load offset=156
                local.tee 2
                local.get 2
                i32.load offset=4
                i32.const -2
                i32.and
                i32.store offset=4
              end
              local.get 1
              i32.const 2
              local.get 3
              call $fn_3531
              i32.eqz
              br_if 1 (;@4;)
              i32.const 98
            end
            i32.store offset=60
            i32.const 0
            local.set 2
            br 1 (;@3;)
          end
          local.get 1
          local.get 6
          local.get 1
          i32.load offset=84
          i32.const 0
          local.get 1
          i32.load offset=76
          i32.const 0
          local.get 4
          i32.const 60
          i32.add
          call $fn_365
          i32.store offset=88
          i32.const 0
          local.set 2
          local.get 4
          i32.load offset=60
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=156
          local.tee 2
          local.get 2
          i32.load offset=4
          i32.const 1
          i32.or
          i32.store offset=4
          local.get 1
          i32.load offset=76
          local.get 1
          i32.load offset=104
          i32.sub
          i32.const 6
          i32.shl
          local.set 5
          i32.const 0
          local.get 1
          i32.load offset=100
          i32.const 6
          i32.shl
          i32.sub
          local.set 2
          local.get 3
          if  ;; label = @4
            local.get 3
            i32.load offset=4
            local.get 5
            i32.add
            local.set 5
            local.get 3
            i32.load
            local.get 2
            i32.add
            local.set 2
          end
          local.get 2
          local.get 5
          i32.or
          if  ;; label = @4
            local.get 7
            local.get 2
            local.get 5
            call $fn_669
          end
          local.get 4
          i32.const 0
          i32.store offset=20
          local.get 4
          local.get 7
          i32.store offset=16
          local.get 4
          local.get 1
          i32.const 76
          i32.add
          i32.store offset=12
          local.get 4
          local.get 0
          i32.load offset=52
          local.get 4
          i32.const 12
          i32.add
          local.get 0
          i32.load offset=56
          call_indirect (type 3)
          local.tee 0
          i32.store offset=60
          local.get 0
          br_if 0 (;@3;)
          local.get 1
          i32.const 1651078259
          i32.store offset=72
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=156
        i32.load8_u offset=4
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=88
        local.tee 0
        if  ;; label = @3
          local.get 6
          local.get 0
          local.get 6
          i32.load offset=8
          call_indirect (type 2)
        end
        local.get 1
        i32.const 0
        i32.store offset=88
        local.get 1
        i32.load offset=156
        local.tee 0
        local.get 0
        i32.load offset=4
        i32.const -2
        i32.and
        i32.store offset=4
      end
      local.get 2
      local.get 5
      i32.or
      if  ;; label = @2
        local.get 7
        i32.const 0
        local.get 2
        i32.sub
        i32.const 0
        local.get 5
        i32.sub
        call $fn_669
      end
      local.get 4
      i32.load offset=60
    end
    local.get 4
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 10240
  ;; Public source: ft_raster1_init | third_party/externals/freetype/src/raster/raster.c | match: exact
  ;; Initial table slot: 1972
  (func $fn_10240 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=52
    i32.const 0
    i32.const 0
    local.get 0
    i32.load offset=12
    i32.load offset=56
    i32.load offset=8
    call_indirect (type 4)
    i32.const 0)
  ;; Function 10241
  ;; Initial table slot: 1970
  (func $fn_10241 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16528
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.eqz
      if  ;; label = @2
        i32.const 96
        local.set 3
        br 1 (;@1;)
      end
      i32.const 20
      local.set 3
      local.get 1
      i32.load offset=4
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.load16_u offset=2
      local.tee 5
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 3
        br 1 (;@1;)
      end
      local.get 4
      i32.load16_u
      local.tee 6
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 3
        br 1 (;@1;)
      end
      local.get 4
      i32.load offset=12
      local.tee 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.load offset=4
      i32.eqz
      br_if 0 (;@1;)
      local.get 7
      local.get 6
      i32.const 1
      i32.shl
      i32.add
      i32.const 2
      i32.sub
      i32.load16_u
      i32.const 1
      i32.add
      local.get 5
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.load8_u offset=8
      i32.const 3
      i32.and
      if  ;; label = @2
        i32.const 19
        local.set 3
        br 1 (;@1;)
      end
      i32.const 6
      local.set 3
      local.get 1
      i32.load
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=4
      local.tee 5
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 3
        br 1 (;@1;)
      end
      i32.const 0
      local.set 3
      local.get 1
      i32.load
      local.tee 6
      i32.eqz
      br_if 0 (;@1;)
      i32.const 6
      local.set 3
      local.get 1
      i32.load offset=12
      local.tee 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 16484
      i32.add
      local.get 4
      i32.load offset=16
      i32.store
      local.get 2
      local.get 4
      v128.load align=4
      v128.store offset=16468 align=4
      local.get 2
      local.get 5
      i32.const 1
      i32.sub
      local.tee 4
      i32.store offset=16492
      local.get 2
      local.get 6
      i32.const 1
      i32.sub
      local.tee 3
      i32.store offset=16488
      local.get 2
      local.get 1
      i32.load offset=8
      local.tee 1
      i32.store offset=16496
      local.get 2
      local.get 7
      local.get 1
      local.get 3
      i32.mul
      i32.const 0
      local.get 1
      i32.const 0
      i32.gt_s
      select
      i32.add
      i32.store offset=16500
      local.get 3
      local.get 4
      i32.add
      i32.const 3
      i32.shl
      i32.const 640
      i32.add
      local.tee 1
      i32.const 4097
      i32.ge_u
      if  ;; label = @2
        local.get 2
        local.get 0
        i32.load
        local.tee 0
        i32.const 4
        i32.const 0
        local.get 1
        i32.const 0
        local.get 2
        call $fn_276
        local.tee 4
        i32.store offset=16404
        local.get 2
        i32.load
        local.tee 3
        br_if 1 (;@1;)
        local.get 2
        local.get 4
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        i32.store offset=16408
        local.get 2
        i32.const 16384
        i32.add
        call $fn_5538
        local.set 3
        local.get 2
        i32.load offset=16404
        local.tee 1
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 0
          i32.load offset=8
          call_indirect (type 2)
        end
        br 1 (;@1;)
      end
      local.get 2
      local.get 2
      i32.const 16384
      i32.add
      local.tee 0
      i32.store offset=16408
      local.get 2
      local.get 2
      i32.store offset=16404
      local.get 0
      call $fn_5538
      local.set 3
    end
    local.get 2
    i32.const 16528
    i32.add
    global.set 0
    local.get 3)
  ;; Function 10242
  ;; Public source: ft_smooth_lcd_spans | third_party/externals/freetype/src/smooth/smooth.c | match: exact
  ;; Initial table slot: 1943
  (func $fn_10242 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    local.get 1
    if  ;; label = @1
      local.get 3
      i32.load
      local.get 0
      local.get 3
      i32.load offset=4
      i32.mul
      i32.sub
      local.set 7
      loop  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load16_u offset=2
          local.tee 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 7
          local.get 2
          i32.load16_u
          i32.const 3
          i32.mul
          i32.add
          local.set 3
          local.get 2
          i32.load8_u offset=4
          local.set 4
          i32.const 0
          local.set 6
          local.get 5
          local.tee 0
          i32.const 7
          i32.and
          local.tee 8
          if  ;; label = @4
            loop  ;; label = @5
              local.get 3
              local.get 4
              i32.store8
              local.get 3
              i32.const 3
              i32.add
              local.set 3
              local.get 0
              i32.const 1
              i32.sub
              local.set 0
              local.get 6
              i32.const 1
              i32.add
              local.tee 6
              i32.const 65535
              i32.and
              local.get 8
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 5
          i32.const 8
          i32.lt_u
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 3
            local.get 4
            i32.store8 offset=21
            local.get 3
            local.get 4
            i32.store8 offset=18
            local.get 3
            local.get 4
            i32.store8 offset=15
            local.get 3
            local.get 4
            i32.store8 offset=12
            local.get 3
            local.get 4
            i32.store8 offset=9
            local.get 3
            local.get 4
            i32.store8 offset=6
            local.get 3
            local.get 4
            i32.store8 offset=3
            local.get 3
            local.get 4
            i32.store8
            local.get 3
            i32.const 24
            i32.add
            local.set 3
            local.get 0
            i32.const 8
            i32.sub
            local.tee 0
            i32.const 65535
            i32.and
            br_if 0 (;@4;)
          end
        end
        local.get 2
        i32.const 6
        i32.add
        local.set 2
        local.get 1
        i32.const 1
        i32.sub
        local.tee 1
        br_if 0 (;@2;)
      end
    end)
  ;; Function 10243
  ;; Public source: ft_smooth_overlap_spans | third_party/externals/freetype/src/smooth/smooth.c | match: exact
  ;; Initial table slot: 1942
  (func $fn_10243 (type 6) (param i32 i32 i32 i32)
    (local i32 i32)
    local.get 1
    if  ;; label = @1
      local.get 3
      i32.load
      local.get 3
      i32.load offset=4
      local.get 0
      i32.const -4
      i32.div_s
      i32.mul
      i32.add
      local.set 0
      loop  ;; label = @2
        local.get 2
        i32.load16_u offset=2
        if  ;; label = @3
          local.get 2
          i32.load8_u offset=4
          i32.const 8
          i32.add
          i32.const 4
          i32.shr_u
          local.set 5
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 0
            local.get 3
            local.get 2
            i32.load16_u
            i32.add
            i32.const 2
            i32.shr_u
            i32.add
            local.tee 4
            local.get 5
            local.get 4
            i32.load8_u
            i32.add
            local.tee 4
            local.get 4
            i32.const 8
            i32.shr_u
            i32.sub
            i32.store8
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            local.get 2
            i32.load16_u offset=2
            i32.lt_u
            br_if 0 (;@4;)
          end
        end
        local.get 2
        i32.const 6
        i32.add
        local.set 2
        local.get 1
        i32.const 1
        i32.sub
        local.tee 1
        br_if 0 (;@2;)
      end
    end)
  ;; Function 10244
  ;; Public source: gray_cubic_to | third_party/externals/freetype/src/smooth/smooth.c | match: exact
  ;; Initial table slot: 1957
  (func $fn_10244 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 400
    i32.sub
    local.tee 6
    global.set 0
    local.get 2
    i32.load offset=4
    local.set 4
    local.get 1
    i32.load offset=4
    local.set 7
    local.get 2
    i32.load
    local.set 2
    local.get 1
    i32.load
    local.set 1
    local.get 0
    i32.load
    local.set 5
    local.get 6
    local.get 0
    i32.load offset=4
    local.tee 0
    i32.const 2
    i32.shl
    i32.store offset=20
    local.get 6
    local.get 5
    i32.const 2
    i32.shl
    i32.store offset=16
    local.get 6
    local.get 7
    i32.const 2
    i32.shl
    i32.store offset=12
    local.get 6
    local.get 1
    i32.const 2
    i32.shl
    local.tee 8
    i32.store offset=8
    local.get 6
    local.get 4
    i32.const 2
    i32.shl
    local.tee 10
    i32.store offset=4
    local.get 6
    local.get 2
    i32.const 2
    i32.shl
    local.tee 5
    i32.store
    local.get 6
    local.get 3
    i32.load offset=40
    local.tee 1
    i32.store offset=24
    local.get 6
    local.get 3
    i32.load offset=44
    local.tee 2
    i32.store offset=28
    local.get 0
    i32.const 6
    i32.shr_s
    local.set 9
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 4
            i32.const 6
            i32.shr_s
            local.tee 11
            local.get 3
            i32.load offset=12
            local.tee 0
            i32.ge_s
            local.get 0
            local.get 7
            i32.const 6
            i32.shr_s
            local.tee 7
            i32.le_s
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 2
              i32.const 8
              i32.shr_s
              local.set 4
              br 1 (;@4;)
            end
            local.get 2
            i32.const 8
            i32.shr_s
            local.set 4
            local.get 0
            local.get 9
            i32.gt_s
            br_if 0 (;@4;)
            local.get 0
            local.get 4
            i32.le_s
            br_if 1 (;@3;)
          end
          local.get 6
          local.set 2
          local.get 11
          local.get 3
          i32.load offset=4
          local.tee 0
          i32.ge_s
          br_if 1 (;@2;)
          local.get 0
          local.get 7
          i32.le_s
          br_if 1 (;@2;)
          local.get 0
          local.get 9
          i32.le_s
          br_if 1 (;@2;)
          local.get 0
          local.get 4
          i32.le_s
          br_if 1 (;@2;)
        end
        local.get 3
        local.get 10
        i32.store offset=44
        local.get 3
        local.get 5
        i32.store offset=40
        br 1 (;@1;)
      end
      loop  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 8
            i32.const -3
            i32.mul
            local.get 1
            i32.add
            local.get 5
            i32.const 1
            i32.shl
            i32.add
            local.tee 0
            local.get 0
            i32.const 31
            i32.shr_s
            local.tee 0
            i32.xor
            local.get 0
            i32.sub
            i32.const 129
            i32.ge_u
            if  ;; label = @5
              local.get 2
              i32.load offset=12
              local.set 9
              local.get 2
              i32.load offset=4
              local.set 7
              local.get 2
              i32.load offset=28
              local.set 4
              br 1 (;@4;)
            end
            local.get 2
            i32.load offset=28
            local.tee 4
            local.get 2
            i32.load offset=12
            local.tee 9
            i32.const -3
            i32.mul
            local.get 2
            i32.load offset=4
            local.tee 7
            i32.const 1
            i32.shl
            i32.add
            i32.add
            local.tee 0
            local.get 0
            i32.const 31
            i32.shr_s
            local.tee 0
            i32.xor
            local.get 0
            i32.sub
            i32.const 128
            i32.gt_u
            br_if 0 (;@4;)
            local.get 5
            local.get 1
            i32.const 1
            i32.shl
            i32.add
            local.get 2
            i32.load offset=16
            i32.const -3
            i32.mul
            i32.add
            local.tee 0
            local.get 0
            i32.const 31
            i32.shr_s
            local.tee 0
            i32.xor
            local.get 0
            i32.sub
            i32.const 128
            i32.gt_u
            br_if 0 (;@4;)
            local.get 4
            i32.const 1
            i32.shl
            local.get 7
            i32.add
            local.get 2
            i32.load offset=20
            i32.const -3
            i32.mul
            i32.add
            local.tee 0
            local.get 0
            i32.const 31
            i32.shr_s
            local.tee 0
            i32.xor
            local.get 0
            i32.sub
            i32.const 128
            i32.gt_u
            br_if 0 (;@4;)
            local.get 3
            local.get 5
            local.get 7
            call $fn_2587
            local.get 2
            local.get 6
            i32.eq
            br_if 3 (;@1;)
            local.get 2
            i32.const 24
            i32.sub
            local.tee 0
            i32.load
            local.set 5
            br 1 (;@3;)
          end
          local.get 2
          i32.const 24
          i32.add
          local.set 0
          local.get 2
          local.get 1
          i32.store offset=48
          local.get 2
          local.get 4
          i32.store offset=52
          local.get 2
          local.get 5
          local.get 8
          i32.add
          local.tee 5
          i32.const 1
          i32.shr_s
          i32.store offset=8
          local.get 2
          local.get 7
          local.get 9
          i32.add
          local.tee 7
          i32.const 1
          i32.shr_s
          i32.store offset=12
          local.get 2
          local.get 1
          local.get 2
          i32.load offset=16
          local.tee 1
          i32.add
          local.tee 10
          i32.const 1
          i32.shr_s
          i32.store offset=40
          local.get 2
          local.get 4
          local.get 2
          i32.load offset=20
          local.tee 4
          i32.add
          local.tee 11
          i32.const 1
          i32.shr_s
          i32.store offset=44
          local.get 2
          local.get 1
          local.get 8
          i32.add
          local.tee 1
          local.get 5
          i32.add
          local.tee 5
          i32.const 2
          i32.shr_s
          i32.store offset=16
          local.get 2
          local.get 1
          local.get 10
          i32.add
          local.tee 1
          i32.const 2
          i32.shr_s
          i32.store offset=32
          local.get 2
          local.get 4
          local.get 9
          i32.add
          local.tee 4
          local.get 7
          i32.add
          local.tee 8
          i32.const 2
          i32.shr_s
          i32.store offset=20
          local.get 2
          local.get 4
          local.get 11
          i32.add
          local.tee 4
          i32.const 2
          i32.shr_s
          i32.store offset=36
          local.get 2
          local.get 1
          local.get 5
          i32.add
          i32.const 3
          i32.shr_s
          local.tee 5
          i32.store offset=24
          local.get 2
          local.get 4
          local.get 8
          i32.add
          i32.const 3
          i32.shr_s
          i32.store offset=28
        end
        local.get 0
        i32.load offset=24
        local.set 1
        local.get 0
        i32.load offset=8
        local.set 8
        local.get 0
        local.set 2
        br 0 (;@2;)
      end
      unreachable
    end
    local.get 3
    i32.load offset=16
    local.get 6
    i32.const 400
    i32.add
    global.set 0)
  ;; Function 10245
  ;; Public source: gray_conic_to | third_party/externals/freetype/src/smooth/smooth.c | match: exact
  ;; Initial table slot: 1956
  (func $fn_10245 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 i64)
    local.get 1
    i32.load
    i32.const 2
    i32.shl
    local.set 5
    local.get 0
    i32.load
    local.set 8
    local.get 1
    i32.load offset=4
    local.tee 7
    i32.const 6
    i32.shr_s
    local.set 1
    local.get 0
    i32.load offset=4
    local.tee 9
    i32.const 6
    i32.shr_s
    local.set 6
    local.get 7
    i32.const 2
    i32.shl
    local.set 0
    local.get 2
    i32.load offset=40
    local.set 7
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load offset=44
          local.tee 10
          i32.const 8
          i32.shr_s
          local.tee 4
          local.get 2
          i32.load offset=12
          local.tee 3
          i32.lt_s
          br_if 0 (;@3;)
          local.get 3
          local.get 6
          i32.gt_s
          br_if 0 (;@3;)
          local.get 1
          local.get 3
          i32.ge_s
          br_if 1 (;@2;)
        end
        local.get 4
        local.get 2
        i32.load offset=4
        local.tee 3
        i32.ge_s
        br_if 1 (;@1;)
        local.get 3
        local.get 6
        i32.le_s
        br_if 1 (;@1;)
        local.get 1
        local.get 3
        i32.ge_s
        br_if 1 (;@1;)
      end
      local.get 2
      local.get 0
      i32.store offset=44
      local.get 2
      local.get 5
      i32.store offset=40
      local.get 2
      i32.load offset=16
      return
    end
    local.get 5
    local.get 8
    i32.const 2
    i32.shl
    local.tee 1
    local.get 1
    local.get 7
    i32.sub
    local.tee 8
    i32.add
    i32.sub
    local.tee 6
    local.get 6
    i32.const 31
    i32.shr_s
    local.tee 1
    i32.xor
    local.get 1
    i32.sub
    local.tee 1
    local.get 0
    local.get 9
    i32.const 2
    i32.shl
    local.tee 3
    local.get 3
    local.get 10
    i32.sub
    local.tee 9
    i32.add
    i32.sub
    local.tee 3
    local.get 3
    i32.const 31
    i32.shr_s
    local.tee 4
    i32.xor
    local.get 4
    i32.sub
    local.tee 4
    local.get 1
    local.get 4
    i32.gt_u
    select
    local.tee 1
    i32.const 64
    i32.gt_u
    if  ;; label = @1
      i32.const 16
      local.set 0
      loop  ;; label = @2
        local.get 0
        local.tee 5
        i32.const 1
        i32.sub
        local.set 0
        local.get 1
        i32.const 259
        i32.gt_u
        local.get 1
        i32.const 2
        i32.shr_u
        local.set 1
        br_if 0 (;@2;)
      end
      local.get 3
      i64.extend_i32_s
      local.get 0
      i32.const 1
      i32.shl
      i64.extend_i32_u
      local.tee 11
      i64.shl
      local.tee 13
      local.get 9
      i64.extend_i32_s
      local.get 5
      i32.const 16
      i32.add
      i64.extend_i32_u
      local.tee 12
      i64.shl
      i64.add
      local.set 14
      local.get 6
      i64.extend_i32_s
      local.get 11
      i64.shl
      local.tee 15
      local.get 8
      i64.extend_i32_s
      local.get 12
      i64.shl
      i64.add
      local.set 11
      i32.const 65536
      local.get 0
      i32.shr_u
      local.set 1
      local.get 10
      i64.extend_i32_u
      i64.const 32
      i64.shl
      local.set 12
      local.get 7
      i64.extend_i32_u
      i64.const 32
      i64.shl
      local.set 16
      local.get 13
      i64.const 1
      i64.shl
      local.set 13
      local.get 15
      i64.const 1
      i64.shl
      local.set 15
      loop  ;; label = @2
        local.get 2
        local.get 11
        local.get 16
        i64.add
        local.tee 16
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.get 12
        local.get 14
        i64.add
        local.tee 12
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        call $fn_2587
        local.get 13
        local.get 14
        i64.add
        local.set 14
        local.get 11
        local.get 15
        i64.add
        local.set 11
        local.get 1
        i32.const 1
        i32.sub
        local.tee 1
        br_if 0 (;@2;)
      end
      local.get 2
      i32.load offset=16
      return
    end
    local.get 2
    local.get 5
    local.get 0
    call $fn_2587
    local.get 2
    i32.load offset=16)
  ;; Function 10246
  ;; Public source: gray_line_to | third_party/externals/freetype/src/smooth/smooth.c | match: exact
  ;; Initial table slot: 1955
  (func $fn_10246 (type 3) (param i32 i32) (result i32)
    local.get 1
    local.get 0
    i32.load
    i32.const 2
    i32.shl
    local.get 0
    i32.load offset=4
    i32.const 2
    i32.shl
    call $fn_2587
    local.get 1
    i32.load offset=16)
  ;; Function 10247
  ;; Public source: gray_move_to | third_party/externals/freetype/src/smooth/smooth.c | match: exact
  ;; Initial table slot: 1954
  (func $fn_10247 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load
    local.set 5
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=4
          local.tee 7
          i32.const 6
          i32.shr_s
          local.tee 0
          local.get 1
          i32.load offset=4
          local.tee 3
          i32.lt_s
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          i32.load offset=12
          i32.ge_s
          br_if 0 (;@3;)
          local.get 5
          i32.const 6
          i32.shr_s
          local.tee 2
          local.get 1
          i32.load offset=8
          i32.lt_s
          br_if 1 (;@2;)
        end
        local.get 1
        i32.load offset=24
        local.set 0
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=36
      local.get 0
      local.get 3
      i32.sub
      i32.const 2
      i32.shl
      i32.add
      local.tee 4
      i32.load
      local.tee 3
      i32.load
      local.tee 6
      local.get 1
      i32.load
      local.tee 0
      i32.const 1
      i32.sub
      local.get 2
      local.get 0
      local.get 2
      i32.gt_s
      select
      local.tee 2
      i32.le_s
      if  ;; label = @2
        loop  ;; label = @3
          local.get 3
          local.set 0
          local.get 2
          local.get 6
          i32.eq
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=12
          local.tee 3
          i32.load
          local.tee 6
          local.get 2
          i32.le_s
          br_if 0 (;@3;)
        end
        local.get 0
        i32.const 12
        i32.add
        local.set 4
      end
      local.get 1
      i32.load offset=32
      local.tee 0
      local.get 1
      i32.load offset=24
      i32.eq
      if  ;; label = @2
        local.get 1
        i32.const 98
        i32.store offset=16
        br 1 (;@1;)
      end
      local.get 1
      local.get 0
      i32.const 16
      i32.add
      i32.store offset=32
      local.get 0
      local.get 2
      i32.store
      local.get 0
      i64.const 0
      i64.store offset=4 align=4
      local.get 0
      local.get 4
      i32.load
      i32.store offset=12
      local.get 4
      local.get 0
      i32.store
    end
    local.get 1
    local.get 0
    i32.store offset=28
    local.get 1
    local.get 7
    i32.const 2
    i32.shl
    i32.store offset=44
    local.get 1
    local.get 5
    i32.const 2
    i32.shl
    i32.store offset=40
    local.get 1
    i32.load offset=16)
  ;; Function 10248
  ;; Initial table slot: 1950
  (func $fn_10248 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 9
    global.set 0
    local.get 9
    i32.const 0
    i32.store offset=60
    local.get 1
    i32.const 108
    i32.add
    local.set 8
    local.get 0
    i32.load offset=8
    local.set 13
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=72
            local.get 0
            i32.load offset=16
            i32.ne
            if  ;; label = @5
              i32.const 6
              local.set 11
              br 1 (;@4;)
            end
            i32.const 19
            local.set 11
            local.get 2
            i32.const 4
            i32.gt_u
            br_if 0 (;@4;)
            local.get 2
            i32.const 2
            i32.eq
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=156
            i32.load8_u offset=4
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 1
              i32.load offset=88
              local.tee 6
              if  ;; label = @6
                local.get 13
                local.get 6
                local.get 13
                i32.load offset=8
                call_indirect (type 2)
              end
              local.get 1
              i32.const 0
              i32.store offset=88
              local.get 1
              i32.load offset=156
              local.tee 6
              local.get 6
              i32.load offset=4
              i32.const -2
              i32.and
              i32.store offset=4
            end
            local.get 1
            local.get 2
            local.get 3
            call $fn_3531
            i32.eqz
            br_if 1 (;@3;)
            i32.const 98
            local.set 11
          end
          local.get 9
          local.get 11
          i32.store offset=60
          i32.const 0
          local.set 11
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 1
          i32.const 76
          i32.add
          local.tee 3
          i32.load
          local.tee 4
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 11
            br 1 (;@3;)
          end
          i32.const 0
          local.set 11
          local.get 1
          i32.load offset=84
          local.tee 6
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          local.get 13
          local.get 6
          i32.const 0
          local.get 4
          i32.const 0
          local.get 9
          i32.const 60
          i32.add
          call $fn_365
          i32.store offset=88
          local.get 9
          i32.load offset=60
          br_if 1 (;@2;)
          local.get 1
          i32.load offset=156
          local.tee 6
          local.get 6
          i32.load offset=4
          i32.const 1
          i32.or
          i32.store offset=4
          i32.const 0
          local.get 1
          i32.load offset=100
          i32.const 6
          i32.shl
          i32.sub
          local.tee 11
          local.get 1
          i32.load offset=76
          i32.const 6
          i32.shl
          local.tee 6
          i32.const 3
          i32.div_s
          local.get 6
          local.get 1
          i32.load8_u offset=94
          i32.const 6
          i32.eq
          select
          local.get 1
          i32.load offset=104
          i32.const 6
          i32.shl
          i32.sub
          local.tee 14
          i32.or
          if  ;; label = @4
            local.get 8
            local.get 11
            local.get 14
            call $fn_669
          end
          block  ;; label = @4
            local.get 9
            block (result i32)  ;; label = @5
              local.get 2
              i32.const 1
              i32.le_u
              if  ;; label = @6
                local.get 1
                i32.load8_u offset=124
                i32.const 64
                i32.and
                if  ;; label = @7
                  global.get 0
                  i32.const -64
                  i32.add
                  local.tee 7
                  global.set 0
                  local.get 8
                  i32.load offset=4
                  local.tee 6
                  if (result i32)  ;; label = @8
                    local.get 6
                    local.get 8
                    i32.load16_u offset=2
                    i32.const 3
                    i32.shl
                    i32.add
                  else
                    i32.const 0
                  end
                  local.set 5
                  i32.const 98
                  local.set 4
                  block  ;; label = @8
                    local.get 3
                    i32.load offset=4
                    local.tee 2
                    i32.const 1073733632
                    i32.and
                    br_if 0 (;@8;)
                    local.get 7
                    i64.const 0
                    i64.store offset=48 align=4
                    local.get 7
                    i32.const 3
                    i32.store offset=24
                    local.get 7
                    local.get 8
                    i32.store offset=20
                    local.get 7
                    local.get 2
                    i32.const 2
                    i32.shl
                    i32.store offset=56
                    local.get 7
                    i32.const 1942
                    i32.store offset=28
                    local.get 7
                    local.get 7
                    i32.store offset=44
                    local.get 7
                    local.get 3
                    i32.load
                    local.tee 4
                    i32.const 2
                    i32.shl
                    i32.store offset=60
                    local.get 3
                    i32.load offset=12
                    local.set 2
                    local.get 7
                    local.get 3
                    i32.load offset=8
                    local.tee 3
                    i32.store offset=4
                    local.get 7
                    local.get 2
                    local.get 3
                    local.get 4
                    i32.const 1
                    i32.sub
                    i32.mul
                    i32.const 0
                    local.get 3
                    i32.const 0
                    i32.ge_s
                    select
                    i32.add
                    i32.store
                    local.get 5
                    local.get 6
                    i32.gt_u
                    if  ;; label = @9
                      local.get 6
                      local.set 2
                      loop  ;; label = @10
                        local.get 2
                        local.get 2
                        i32.load
                        i32.const 2
                        i32.shl
                        i32.store
                        local.get 2
                        local.get 2
                        i32.load offset=4
                        i32.const 2
                        i32.shl
                        i32.store offset=4
                        local.get 2
                        i32.const 8
                        i32.add
                        local.tee 2
                        local.get 5
                        i32.lt_u
                        br_if 0 (;@10;)
                      end
                      local.get 0
                      i32.load offset=52
                      local.get 7
                      i32.const 16
                      i32.add
                      local.get 0
                      i32.load offset=56
                      call_indirect (type 3)
                      local.set 4
                      loop  ;; label = @10
                        local.get 6
                        local.get 6
                        i32.load
                        i32.const 4
                        i32.div_s
                        i32.store
                        local.get 6
                        local.get 6
                        i32.load offset=4
                        i32.const 4
                        i32.div_s
                        i32.store offset=4
                        local.get 6
                        i32.const 8
                        i32.add
                        local.tee 6
                        local.get 5
                        i32.lt_u
                        br_if 0 (;@10;)
                      end
                      br 1 (;@8;)
                    end
                    local.get 0
                    i32.load offset=52
                    local.get 7
                    i32.const 16
                    i32.add
                    local.get 0
                    i32.load offset=56
                    call_indirect (type 3)
                    local.set 4
                  end
                  local.get 7
                  i32.const -64
                  i32.sub
                  global.set 0
                  local.get 4
                  br 2 (;@5;)
                end
                local.get 9
                i32.const 1
                i32.store offset=20
                local.get 9
                local.get 8
                i32.store offset=16
                local.get 9
                local.get 3
                i32.store offset=12
                local.get 0
                i32.load offset=52
                local.get 9
                i32.const 12
                i32.add
                local.get 0
                i32.load offset=56
                call_indirect (type 3)
                br 1 (;@5;)
              end
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    i32.const 3
                    i32.sub
                    br_table 1 (;@7;) 2 (;@6;) 0 (;@8;)
                  end
                  local.get 9
                  i32.load offset=60
                  local.set 0
                  br 3 (;@4;)
                end
                global.get 0
                i32.const -64
                i32.add
                local.tee 5
                global.set 0
                local.get 0
                i32.load offset=4
                local.set 4
                local.get 5
                i32.const 1943
                i32.store offset=28
                local.get 5
                local.get 8
                i32.store offset=20
                local.get 5
                local.get 5
                i32.store offset=44
                local.get 5
                i32.const 3
                i32.store offset=24
                local.get 5
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                local.get 3
                i32.load offset=4
                i32.const 3
                i32.div_u
                i32x4.replace_lane 2
                local.get 3
                i32.load
                local.tee 6
                i32x4.replace_lane 3
                v128.store offset=48 align=4
                local.get 3
                i32.load offset=12
                local.set 2
                local.get 5
                local.get 3
                i32.load offset=8
                local.tee 3
                i32.store offset=4
                local.get 5
                local.get 2
                local.get 3
                local.get 6
                i32.const 1
                i32.sub
                i32.mul
                i32.const 0
                local.get 3
                i32.const 0
                i32.ge_s
                select
                i32.add
                i32.store
                local.get 8
                i32.const 0
                local.get 4
                i32.load offset=180
                i32.sub
                i32.const 0
                local.get 4
                i32.load offset=184
                i32.sub
                call $fn_669
                local.get 8
                block (result i32)  ;; label = @7
                  local.get 0
                  i32.load offset=52
                  local.get 5
                  i32.const 16
                  i32.add
                  local.get 0
                  i32.load offset=56
                  call_indirect (type 3)
                  local.tee 3
                  if  ;; label = @8
                    local.get 4
                    i32.const 184
                    i32.add
                    local.set 2
                    local.get 4
                    i32.const 180
                    i32.add
                    br 1 (;@7;)
                  end
                  local.get 5
                  local.get 5
                  i32.load
                  i32.const 1
                  i32.add
                  i32.store
                  local.get 8
                  local.get 4
                  i32.load offset=180
                  local.get 4
                  i32.load offset=188
                  i32.sub
                  local.get 4
                  i32.load offset=184
                  local.get 4
                  i32.load offset=192
                  i32.sub
                  call $fn_669
                  local.get 0
                  i32.load offset=52
                  local.get 5
                  i32.const 16
                  i32.add
                  local.get 0
                  i32.load offset=56
                  call_indirect (type 3)
                  local.tee 3
                  if  ;; label = @8
                    local.get 4
                    i32.const 192
                    i32.add
                    local.set 2
                    local.get 4
                    i32.const 188
                    i32.add
                    br 1 (;@7;)
                  end
                  local.get 5
                  local.get 5
                  i32.load
                  i32.const 1
                  i32.add
                  i32.store
                  local.get 8
                  local.get 4
                  i32.load offset=188
                  local.get 4
                  i32.load offset=196
                  i32.sub
                  local.get 4
                  i32.load offset=192
                  local.get 4
                  i32.load offset=200
                  i32.sub
                  call $fn_669
                  local.get 4
                  i32.const 200
                  i32.add
                  local.set 2
                  local.get 0
                  i32.load offset=52
                  local.get 5
                  i32.const 16
                  i32.add
                  local.get 0
                  i32.load offset=56
                  call_indirect (type 3)
                  local.set 3
                  local.get 4
                  i32.const 196
                  i32.add
                end
                i32.load
                local.get 2
                i32.load
                call $fn_669
                local.get 5
                i32.const -64
                i32.sub
                global.set 0
                local.get 3
                br 1 (;@5;)
              end
              global.get 0
              i32.const 48
              i32.sub
              local.tee 12
              global.set 0
              local.get 0
              i32.load offset=4
              local.set 10
              local.get 3
              i32.load offset=8
              local.set 2
              local.get 12
              i32.const 1
              i32.store offset=8
              local.get 12
              local.get 8
              i32.store offset=4
              local.get 12
              local.get 3
              i32.store
              local.get 3
              local.get 2
              i32.const 3
              i32.mul
              i32.store offset=8
              local.get 3
              local.get 3
              i32.load
              i32.const 3
              i32.div_u
              i32.store
              local.get 8
              i32.const 0
              local.get 10
              i32.load offset=184
              i32.sub
              local.get 10
              i32.load offset=180
              call $fn_669
              local.get 0
              i32.load offset=52
              local.get 12
              local.get 0
              i32.load offset=56
              call_indirect (type 3)
              local.set 7
              local.get 10
              i32.load offset=180
              local.set 5
              local.get 10
              i32.load offset=184
              local.set 4
              block  ;; label = @6
                local.get 7
                br_if 0 (;@6;)
                local.get 3
                local.get 3
                i32.load offset=12
                local.get 2
                i32.add
                i32.store offset=12
                local.get 8
                local.get 4
                local.get 10
                i32.load offset=192
                i32.sub
                local.get 10
                i32.load offset=188
                local.get 5
                i32.sub
                call $fn_669
                local.get 0
                i32.load offset=52
                local.get 12
                local.get 0
                i32.load offset=56
                call_indirect (type 3)
                local.set 7
                local.get 10
                i32.load offset=188
                local.set 5
                local.get 10
                i32.load offset=192
                local.set 4
                local.get 3
                local.get 3
                i32.load offset=12
                local.get 2
                i32.sub
                local.tee 6
                i32.store offset=12
                local.get 7
                br_if 0 (;@6;)
                local.get 3
                local.get 6
                local.get 2
                i32.const 1
                i32.shl
                local.tee 2
                i32.add
                i32.store offset=12
                local.get 8
                local.get 4
                local.get 10
                i32.load offset=200
                i32.sub
                local.get 10
                i32.load offset=196
                local.get 5
                i32.sub
                call $fn_669
                local.get 0
                i32.load offset=52
                local.get 12
                local.get 0
                i32.load offset=56
                call_indirect (type 3)
                local.set 7
                local.get 10
                i32.load offset=196
                local.set 5
                local.get 10
                i32.load offset=200
                local.set 4
                local.get 3
                local.get 3
                i32.load offset=12
                local.get 2
                i32.sub
                i32.store offset=12
              end
              local.get 8
              local.get 4
              i32.const 0
              local.get 5
              i32.sub
              call $fn_669
              local.get 3
              local.get 3
              i32.load offset=8
              i32.const 3
              i32.div_s
              i32.store offset=8
              local.get 3
              local.get 3
              i32.load
              i32.const 3
              i32.mul
              i32.store
              local.get 12
              i32.const 48
              i32.add
              global.set 0
              local.get 7
            end
            local.tee 0
            i32.store offset=60
          end
          local.get 0
          br_if 1 (;@2;)
        end
        local.get 1
        i32.const 1651078259
        i32.store offset=72
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=156
      i32.load8_u offset=4
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=88
      local.tee 0
      if  ;; label = @2
        local.get 13
        local.get 0
        local.get 13
        i32.load offset=8
        call_indirect (type 2)
      end
      local.get 1
      i32.const 0
      i32.store offset=88
      local.get 1
      i32.load offset=156
      local.tee 0
      local.get 0
      i32.load offset=4
      i32.const -2
      i32.and
      i32.store offset=4
    end
    local.get 11
    local.get 14
    i32.or
    if  ;; label = @1
      local.get 8
      i32.const 0
      local.get 11
      i32.sub
      i32.const 0
      local.get 14
      i32.sub
      call $fn_669
    end
    local.get 9
    i32.load offset=60
    local.get 9
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 10249
  ;; Public source: ft_smooth_init | third_party/externals/freetype/src/smooth/smooth.c | match: exact
  ;; Initial table slot: 1949
  (func $fn_10249 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 1
    i64.const 21
    i64.store offset=196 align=4
    local.get 1
    v128.const i32x4 0xffffffeb 0x00000000 0x00000000 0x00000000
    v128.store offset=180 align=4
    local.get 0
    i32.load offset=52
    i32.const 0
    i32.const 0
    local.get 0
    i32.load offset=12
    i32.load offset=56
    i32.load offset=8
    call_indirect (type 4)
    i32.const 0)
  ;; Function 10250
  ;; Initial table slot: 1947
  (func $fn_10250 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16480
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.eqz
      if  ;; label = @2
        i32.const 6
        local.set 3
        br 1 (;@1;)
      end
      i32.const 19
      local.set 3
      local.get 1
      i32.load offset=8
      local.tee 6
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      i32.const 20
      local.set 3
      local.get 1
      i32.load offset=4
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.load16_u offset=2
      local.tee 5
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 3
        br 1 (;@1;)
      end
      local.get 4
      i32.load16_u
      local.tee 7
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 3
        br 1 (;@1;)
      end
      local.get 4
      i32.load offset=12
      local.tee 8
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.load offset=4
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      local.get 7
      i32.const 1
      i32.shl
      i32.add
      i32.const 2
      i32.sub
      i32.load16_u
      i32.const 1
      i32.add
      local.get 5
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.load
      local.set 5
      local.get 2
      i32.const 16448
      i32.add
      local.get 4
      i32.load offset=16
      i32.store
      local.get 2
      local.get 4
      v128.load align=4
      v128.store offset=16432
      block  ;; label = @2
        local.get 6
        i32.const 2
        i32.and
        if  ;; label = @3
          local.get 1
          i32.load offset=12
          local.tee 3
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 3
            br 3 (;@1;)
          end
          local.get 2
          local.get 3
          i32.store offset=16460
          local.get 2
          local.get 1
          i32.load offset=28
          i32.store offset=16464
          local.get 2
          local.get 1
          i32.load offset=32
          local.tee 5
          i32.store offset=16384
          local.get 2
          local.get 1
          i32.load offset=36
          local.tee 6
          i32.store offset=16388
          local.get 2
          local.get 1
          i32.load offset=40
          local.tee 4
          i32.store offset=16392
          local.get 1
          i32.load offset=44
          local.set 1
          br 1 (;@2;)
        end
        local.get 5
        i32.eqz
        if  ;; label = @3
          i32.const 6
          local.set 3
          br 2 (;@1;)
        end
        local.get 5
        i32.load offset=4
        local.tee 4
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 3
          br 2 (;@1;)
        end
        local.get 5
        i32.load
        local.tee 1
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 3
          br 2 (;@1;)
        end
        i32.const 6
        local.set 3
        local.get 5
        i32.load offset=12
        local.tee 7
        i32.eqz
        br_if 1 (;@1;)
        local.get 5
        i32.load offset=8
        local.set 3
        local.get 2
        i64.const 0
        i64.store offset=16460 align=4
        local.get 2
        local.get 3
        i32.store offset=16456
        local.get 2
        local.get 4
        i32.store offset=16392
        local.get 2
        i64.const 0
        i64.store offset=16384
        i32.const 0
        local.set 6
        local.get 2
        local.get 7
        local.get 3
        local.get 1
        i32.const 1
        i32.sub
        i32.mul
        i32.const 0
        local.get 3
        i32.const 0
        i32.ge_s
        select
        i32.add
        i32.store offset=16452
        i32.const 0
        local.set 5
      end
      local.get 2
      local.get 1
      i32.store offset=16396
      local.get 4
      local.get 5
      i32.le_s
      if  ;; label = @2
        i32.const 0
        local.set 3
        br 1 (;@1;)
      end
      i32.const 0
      local.set 3
      local.get 1
      local.get 6
      i32.le_s
      br_if 0 (;@1;)
      local.get 4
      local.get 5
      local.get 6
      i32.add
      i32.sub
      local.get 1
      i32.add
      i32.const 10
      i32.mul
      local.tee 1
      i32.const 1025
      i32.ge_u
      if  ;; label = @2
        local.get 2
        local.get 0
        i32.load
        local.tee 0
        i32.const 16
        i32.const 0
        local.get 1
        i32.const 0
        local.get 2
        call $fn_276
        local.tee 4
        i32.store offset=16404
        local.get 2
        i32.load
        local.tee 3
        br_if 1 (;@1;)
        local.get 2
        local.get 4
        local.get 1
        i32.const 4
        i32.shl
        i32.add
        i32.const 16
        i32.sub
        i32.store offset=16408
        local.get 2
        i32.const 16384
        i32.add
        call $fn_5543
        local.set 3
        local.get 2
        i32.load offset=16404
        local.tee 1
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 0
          i32.load offset=8
          call_indirect (type 2)
        end
        br 1 (;@1;)
      end
      local.get 2
      local.get 2
      i32.const 16368
      i32.add
      i32.store offset=16408
      local.get 2
      local.get 2
      i32.store offset=16404
      local.get 2
      i32.const 16384
      i32.add
      call $fn_5543
      local.set 3
    end
    local.get 2
    i32.const 16480
    i32.add
    global.set 0
    local.get 3)
  ;; Function 10251
  ;; Public source: tt_get_cmap_info | third_party/externals/freetype/src/sfnt/sfnt.c | match: exact
  ;; Initial table slot: 1941
  (func $fn_10251 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=12
    i32.load offset=48
    local.tee 2
    i32.eqz
    if  ;; label = @1
      i32.const 150
      return
    end
    local.get 0
    local.get 1
    local.get 2
    call_indirect (type 3))
  ;; Function 10252
  ;; Public source: sfnt_get_charset_id | third_party/externals/freetype/src/sfnt/sfnt.c | match: exact
  ;; Initial table slot: 1939
  (func $fn_10252 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.const 70550
      local.get 3
      call $fn_3455
      local.tee 4
      br_if 0 (;@1;)
      local.get 0
      i32.const 77486
      local.get 3
      i32.const 8
      i32.add
      call $fn_3455
      local.tee 4
      br_if 0 (;@1;)
      i32.const 6
      local.set 4
      local.get 3
      i32.load
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=8
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 3
      i32.load offset=12
      i32.store
      local.get 2
      local.get 3
      i32.load offset=4
      i32.store
      i32.const 0
      local.set 4
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 10253
  ;; Public source: sfnt_get_name_index | third_party/externals/freetype/src/sfnt/sfnt.c | match: exact
  ;; Initial table slot: 1938
  (func $fn_10253 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=16
      local.tee 4
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        loop  ;; label = @3
          local.get 0
          local.get 2
          local.get 3
          i32.const 12
          i32.add
          call $fn_2589
          i32.eqz
          if  ;; label = @4
            local.get 1
            local.get 3
            i32.load offset=12
            call $fn_235
            i32.eqz
            br_if 3 (;@1;)
          end
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      i32.const 0
      local.set 2
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 10254
  ;; Public source: sfnt_get_glyph_name | third_party/externals/freetype/src/sfnt/sfnt.c | match: exact
  ;; Initial table slot: 1937
  (func $fn_10254 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    local.get 1
    local.get 4
    i32.const 12
    i32.add
    call $fn_2589
    local.tee 0
    i32.eqz
    if  ;; label = @1
      local.get 2
      local.get 4
      i32.load offset=12
      local.get 3
      call $fn_5698
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 10255
  ;; Public source: sfnt_is_postscript | third_party/externals/freetype/src/sfnt/sfnt.c | match: exact
  ;; Initial table slot: 1825
  (func $fn_10255 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 127
    i32.le_u
    if (result i32)  ;; label = @1
      local.get 0
      i32.const 3
      i32.shr_u
      i32.const 315632
      i32.add
      i32.load8_u
      i32.const 1
      local.get 0
      i32.const 7
      i32.and
      i32.shl
      i32.and
    else
      i32.const 0
    end)
  ;; Function 10256
  ;; Public source: sfnt_is_alphanumeric | third_party/externals/freetype/src/sfnt/sfnt.c | match: exact
  ;; Initial table slot: 1824
  (func $fn_10256 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 48
    i32.sub
    i32.const 10
    i32.lt_u
    local.get 0
    i32.const -33
    i32.and
    i32.const 65
    i32.sub
    i32.const 26
    i32.lt_u
    i32.or)
  ;; Function 10257
  ;; Initial table slot: 1936
  (func $fn_10257 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=760
      local.tee 8
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=776
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load16_u offset=6
            i32.const 32767
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.load8_u offset=9
              i32.const 128
              i32.and
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 0
            i32.load offset=588
            local.set 6
            local.get 0
            i32.load offset=100
            local.set 3
            local.get 0
            i32.load offset=784
            i32.eqz
            if  ;; label = @5
              local.get 5
              i32.const -1
              i32.store offset=16
              local.get 5
              i32.const -1
              i32.store offset=20
              local.get 0
              i32.load16_u offset=358
              local.tee 8
              i32.eqz
              if  ;; label = @6
                i32.const 0
                local.set 8
                br 4 (;@2;)
              end
              local.get 0
              i32.load offset=372
              local.set 4
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 4
                  local.get 2
                  i32.const 20
                  i32.mul
                  i32.add
                  local.tee 1
                  i32.load16_u offset=6
                  i32.const 25
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 1
                  i32.load16_u offset=8
                  i32.eqz
                  br_if 0 (;@7;)
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 1
                        i32.load16_u
                        i32.const 1
                        i32.sub
                        br_table 1 (;@9;) 3 (;@7;) 0 (;@10;) 3 (;@7;)
                      end
                      local.get 1
                      i32.load16_u offset=2
                      i32.const 1
                      i32.gt_u
                      br_if 2 (;@7;)
                      local.get 5
                      i32.const 20
                      i32.add
                      local.set 7
                      local.get 1
                      i32.load16_u offset=4
                      i32.const 1033
                      i32.eq
                      br_if 1 (;@8;)
                      local.get 5
                      i32.load offset=20
                      i32.const -1
                      i32.eq
                      br_if 1 (;@8;)
                      br 2 (;@7;)
                    end
                    local.get 1
                    i32.load16_u offset=2
                    br_if 1 (;@7;)
                    local.get 5
                    i32.const 16
                    i32.add
                    local.set 7
                    local.get 1
                    i32.load16_u offset=4
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 5
                    i32.load offset=16
                    i32.const -1
                    i32.ne
                    br_if 1 (;@7;)
                  end
                  local.get 7
                  local.get 2
                  i32.store
                end
                local.get 2
                i32.const 1
                i32.add
                local.tee 2
                local.get 8
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 5
              i32.load offset=16
              local.set 1
              block  ;; label = @6
                block (result i32)  ;; label = @7
                  block  ;; label = @8
                    local.get 5
                    i32.load offset=20
                    local.tee 2
                    i32.const 0
                    i32.ge_s
                    br_if 0 (;@8;)
                    block  ;; label = @9
                      local.get 1
                      i32.const 0
                      i32.ge_s
                      br_if 0 (;@9;)
                      local.get 5
                      i32.const -1
                      i32.store offset=16
                      local.get 5
                      i32.const -1
                      i32.store offset=20
                      i32.const 0
                      local.set 2
                      loop  ;; label = @10
                        block  ;; label = @11
                          local.get 4
                          local.get 2
                          i32.const 20
                          i32.mul
                          i32.add
                          local.tee 1
                          i32.load16_u offset=6
                          i32.const 16
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 1
                          i32.load16_u offset=8
                          i32.eqz
                          br_if 0 (;@11;)
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 1
                                i32.load16_u
                                i32.const 1
                                i32.sub
                                br_table 1 (;@13;) 3 (;@11;) 0 (;@14;) 3 (;@11;)
                              end
                              local.get 1
                              i32.load16_u offset=2
                              i32.const 1
                              i32.gt_u
                              br_if 2 (;@11;)
                              local.get 5
                              i32.const 20
                              i32.add
                              local.set 7
                              local.get 1
                              i32.load16_u offset=4
                              i32.const 1033
                              i32.eq
                              br_if 1 (;@12;)
                              local.get 5
                              i32.load offset=20
                              i32.const -1
                              i32.eq
                              br_if 1 (;@12;)
                              br 2 (;@11;)
                            end
                            local.get 1
                            i32.load16_u offset=2
                            br_if 1 (;@11;)
                            local.get 5
                            i32.const 16
                            i32.add
                            local.set 7
                            local.get 1
                            i32.load16_u offset=4
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 5
                            i32.load offset=16
                            i32.const -1
                            i32.ne
                            br_if 1 (;@11;)
                          end
                          local.get 7
                          local.get 2
                          i32.store
                        end
                        local.get 2
                        i32.const 1
                        i32.add
                        local.tee 2
                        local.get 8
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      local.get 5
                      i32.load offset=16
                      local.set 1
                      local.get 5
                      i32.load offset=20
                      local.tee 2
                      i32.const 0
                      i32.ge_s
                      br_if 1 (;@8;)
                      local.get 1
                      i32.const 0
                      i32.ge_s
                      br_if 0 (;@9;)
                      local.get 5
                      i32.const -1
                      i32.store offset=16
                      local.get 5
                      i32.const -1
                      i32.store offset=20
                      i32.const 0
                      local.set 2
                      loop  ;; label = @10
                        block  ;; label = @11
                          local.get 4
                          local.get 2
                          i32.const 20
                          i32.mul
                          i32.add
                          local.tee 1
                          i32.load16_u offset=6
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 1
                          i32.load16_u offset=8
                          i32.eqz
                          br_if 0 (;@11;)
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 1
                                i32.load16_u
                                i32.const 1
                                i32.sub
                                br_table 1 (;@13;) 3 (;@11;) 0 (;@14;) 3 (;@11;)
                              end
                              local.get 1
                              i32.load16_u offset=2
                              i32.const 1
                              i32.gt_u
                              br_if 2 (;@11;)
                              local.get 5
                              i32.const 20
                              i32.add
                              local.set 7
                              local.get 1
                              i32.load16_u offset=4
                              i32.const 1033
                              i32.eq
                              br_if 1 (;@12;)
                              local.get 5
                              i32.load offset=20
                              i32.const -1
                              i32.eq
                              br_if 1 (;@12;)
                              br 2 (;@11;)
                            end
                            local.get 1
                            i32.load16_u offset=2
                            br_if 1 (;@11;)
                            local.get 5
                            i32.const 16
                            i32.add
                            local.set 7
                            local.get 1
                            i32.load16_u offset=4
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 5
                            i32.load offset=16
                            i32.const -1
                            i32.ne
                            br_if 1 (;@11;)
                          end
                          local.get 7
                          local.get 2
                          i32.store
                        end
                        local.get 2
                        i32.const 1
                        i32.add
                        local.tee 2
                        local.get 8
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      local.get 5
                      i32.load offset=16
                      local.set 1
                      local.get 5
                      i32.load offset=20
                      local.tee 2
                      i32.const 0
                      i32.ge_s
                      br_if 1 (;@8;)
                      i32.const 0
                      local.set 8
                      local.get 1
                      i32.const 0
                      i32.lt_s
                      br_if 7 (;@2;)
                    end
                    local.get 2
                    i32.const -1
                    i32.ne
                    br_if 0 (;@8;)
                    i32.const 0
                    br 1 (;@7;)
                  end
                  local.get 3
                  local.get 0
                  i32.load offset=384
                  local.get 4
                  local.get 2
                  i32.const 20
                  i32.mul
                  i32.add
                  i32.const 1824
                  call $fn_5547
                end
                local.tee 2
                br_if 0 (;@6;)
                local.get 1
                i32.const -1
                i32.eq
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=100
                local.get 0
                i32.load offset=384
                local.get 0
                i32.load offset=372
                local.get 1
                i32.const 20
                i32.mul
                i32.add
                i32.const 1824
                call $fn_5546
                local.set 2
              end
              local.get 2
              i32.eqz
              if  ;; label = @6
                i32.const 0
                local.set 8
                br 4 (;@2;)
              end
              local.get 0
              local.get 2
              call $fn_218
              local.tee 1
              i32.const 92
              i32.ge_u
              if (result i32)  ;; label = @6
                local.get 2
                i32.const 0
                i32.store8 offset=91
                i32.const 91
              else
                local.get 1
              end
              i32.store offset=788
              local.get 0
              local.get 2
              i32.store offset=784
            end
            i32.const 0
            local.set 8
            local.get 0
            local.get 5
            i32.const 32
            i32.add
            local.get 5
            i32.const 28
            i32.add
            i32.const 0
            local.get 5
            i32.const 24
            i32.add
            local.get 6
            i32.load offset=68
            call_indirect (type 10)
            drop
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load offset=4
                i32.const 2147418112
                i32.and
                local.tee 1
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                i32.load8_u offset=9
                i32.const 128
                i32.and
                br_if 0 (;@6;)
                local.get 5
                i32.load offset=24
                i32.load offset=16
                local.tee 6
                local.get 1
                i32.const 16
                i32.shr_u
                local.tee 9
                i32.const 12
                i32.mul
                i32.add
                i32.const 4
                i32.sub
                i32.load
                local.set 1
                local.get 0
                i32.load offset=580
                local.set 4
                local.get 5
                i32.const 0
                i32.store offset=40
                local.get 0
                local.get 1
                i32.const 6
                i32.ne
                local.get 1
                i32.const 256
                i32.sub
                i32.const 32511
                i32.gt_u
                i32.and
                if (result i32)  ;; label = @7
                  local.get 6
                else
                  local.get 0
                  local.get 1
                  local.get 5
                  i32.const 40
                  i32.add
                  local.get 4
                  i32.load offset=172
                  call_indirect (type 5)
                  drop
                  local.get 5
                  i32.load offset=40
                  local.tee 1
                  br_if 2 (;@5;)
                  local.get 5
                  i32.load offset=24
                  i32.load offset=16
                end
                local.get 9
                i32.const 1
                i32.sub
                i32.const 12
                i32.mul
                i32.add
                i32.load16_u offset=4
                local.get 5
                i32.const 12
                i32.add
                local.get 4
                i32.load offset=172
                call_indirect (type 5)
                drop
                local.get 5
                i32.load offset=12
                local.tee 1
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                local.get 0
                i32.load offset=788
                local.get 1
                call $fn_218
                i32.add
                i32.const 2
                i32.add
                local.get 5
                i32.const 36
                i32.add
                call $fn_565
                local.get 5
                i32.load offset=36
                br_if 4 (;@2;)
                local.get 0
                i32.load offset=784
                call $fn_443
                local.tee 8
                local.get 0
                i32.load offset=788
                i32.add
                local.tee 1
                i32.const 45
                i32.store8
                local.get 1
                i32.const 1
                i32.add
                local.set 6
                local.get 5
                i32.load offset=12
                local.tee 1
                i32.load8_u
                local.tee 2
                if  ;; label = @7
                  loop  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 2
                        i32.extend8_s
                        local.tee 4
                        i32.const 48
                        i32.sub
                        i32.const 10
                        i32.lt_u
                        br_if 0 (;@10;)
                        local.get 4
                        i32.const 65
                        i32.sub
                        i32.const 26
                        i32.lt_u
                        br_if 0 (;@10;)
                        local.get 4
                        i32.const 97
                        i32.sub
                        i32.const 25
                        i32.gt_u
                        br_if 1 (;@9;)
                      end
                      local.get 6
                      local.get 2
                      i32.store8
                      local.get 6
                      i32.const 1
                      i32.add
                      local.set 6
                    end
                    local.get 1
                    i32.load8_u offset=1
                    local.set 2
                    local.get 1
                    i32.const 1
                    i32.add
                    local.set 1
                    local.get 2
                    br_if 0 (;@8;)
                  end
                end
                local.get 6
                i32.const 0
                i32.store8
                local.get 5
                i32.load offset=12
                local.tee 1
                if  ;; label = @7
                  local.get 3
                  local.get 1
                  local.get 3
                  i32.load offset=8
                  call_indirect (type 2)
                end
                local.get 6
                i32.const 1
                i32.add
                local.set 2
                br 3 (;@3;)
              end
              local.get 5
              i32.load offset=24
              i32.load offset=12
              local.set 7
              local.get 3
              local.get 0
              i32.load offset=788
              local.get 5
              i32.load offset=32
              i32.const 17
              i32.mul
              i32.add
              i32.const 1
              i32.add
              local.get 5
              i32.const 36
              i32.add
              call $fn_565
              local.get 5
              i32.load offset=36
              br_if 3 (;@2;)
              local.get 0
              i32.load offset=784
              call $fn_443
              local.tee 8
              local.get 0
              i32.load offset=788
              i32.add
              local.set 1
              local.get 5
              i32.load offset=32
              if  ;; label = @6
                local.get 5
                i32.load offset=28
                local.set 2
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    i32.load
                    local.get 7
                    i32.load offset=8
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 1
                    i32.const 95
                    i32.store8
                    block  ;; label = @9
                      local.get 5
                      i32.load offset=28
                      i32.load
                      local.tee 2
                      i32.eqz
                      if  ;; label = @10
                        local.get 1
                        i32.const 48
                        i32.store8 offset=1
                        local.get 1
                        i32.const 2
                        i32.add
                        local.set 1
                        br 1 (;@9;)
                      end
                      local.get 2
                      i32.const 0
                      i32.ge_s
                      if (result i32)  ;; label = @10
                        local.get 1
                        i32.const 1
                        i32.add
                      else
                        local.get 1
                        i32.const 45
                        i32.store8 offset=1
                        i32.const 0
                        local.get 2
                        i32.sub
                        local.set 2
                        local.get 1
                        i32.const 2
                        i32.add
                      end
                      local.set 3
                      local.get 2
                      i32.const 65535
                      i32.and
                      local.set 11
                      block  ;; label = @10
                        local.get 2
                        i32.const 65536
                        i32.lt_u
                        if  ;; label = @11
                          local.get 3
                          local.set 1
                          br 1 (;@10;)
                        end
                        local.get 2
                        i32.const 16
                        i32.shr_u
                        local.set 1
                        local.get 5
                        i32.const 40
                        i32.add
                        local.set 2
                        i32.const 0
                        local.set 4
                        loop  ;; label = @11
                          local.get 2
                          local.get 1
                          local.get 1
                          i32.const 10
                          i32.div_u
                          local.tee 9
                          i32.const 10
                          i32.mul
                          i32.sub
                          i32.const 48
                          i32.or
                          i32.store8
                          local.get 4
                          local.tee 6
                          i32.const 1
                          i32.add
                          local.set 4
                          local.get 2
                          i32.const 1
                          i32.add
                          local.set 2
                          local.get 1
                          i32.const 10
                          i32.lt_u
                          local.get 9
                          local.set 1
                          i32.eqz
                          br_if 0 (;@11;)
                        end
                        local.get 5
                        i32.const 40
                        i32.add
                        local.get 2
                        i32.ge_u
                        if  ;; label = @11
                          local.get 3
                          local.set 1
                          br 1 (;@10;)
                        end
                        block  ;; label = @11
                          local.get 6
                          i32.const 1
                          i32.add
                          local.tee 9
                          i32.const 16
                          i32.lt_u
                          if  ;; label = @12
                            local.get 3
                            local.set 1
                            br 1 (;@11;)
                          end
                          block  ;; label = @12
                            local.get 2
                            local.get 3
                            i32.le_u
                            br_if 0 (;@12;)
                            local.get 5
                            i32.const 40
                            i32.add
                            local.get 3
                            local.get 6
                            i32.add
                            i32.const 1
                            i32.add
                            i32.ge_u
                            br_if 0 (;@12;)
                            local.get 3
                            local.set 1
                            br 1 (;@11;)
                          end
                          local.get 2
                          i32.const 16
                          i32.sub
                          local.set 10
                          local.get 3
                          local.get 9
                          i32.const -16
                          i32.and
                          local.tee 6
                          i32.add
                          local.set 1
                          local.get 2
                          local.get 6
                          i32.sub
                          local.set 2
                          i32.const 0
                          local.set 4
                          loop  ;; label = @12
                            local.get 3
                            local.get 4
                            i32.add
                            local.get 10
                            local.get 4
                            i32.sub
                            v128.load align=1
                            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                            i8x16.shuffle 15 14 13 12 11 10 9 8 7 6 5 4 3 2 1 0
                            v128.store align=1
                            local.get 4
                            i32.const 16
                            i32.add
                            local.tee 4
                            local.get 6
                            i32.ne
                            br_if 0 (;@12;)
                          end
                          local.get 6
                          local.get 9
                          i32.eq
                          br_if 1 (;@10;)
                        end
                        loop  ;; label = @11
                          local.get 1
                          local.get 2
                          i32.const 1
                          i32.sub
                          local.tee 2
                          i32.load8_u
                          i32.store8
                          local.get 1
                          i32.const 1
                          i32.add
                          local.set 1
                          local.get 2
                          local.get 5
                          i32.const 40
                          i32.add
                          i32.gt_u
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 11
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 1
                      i32.const 46
                      i32.store8
                      local.get 1
                      local.get 11
                      i32.const 10
                      i32.mul
                      i32.const 5
                      i32.add
                      local.tee 3
                      i32.const 16
                      i32.shr_u
                      i32.const 48
                      i32.add
                      i32.store8 offset=1
                      local.get 1
                      local.get 3
                      i32.const 65535
                      i32.and
                      i32.const 10
                      i32.mul
                      local.tee 3
                      i32.const 16
                      i32.shr_u
                      i32.const 48
                      i32.or
                      i32.store8 offset=2
                      local.get 1
                      local.get 3
                      i32.const 65534
                      i32.and
                      i32.const 10
                      i32.mul
                      local.tee 3
                      i32.const 16
                      i32.shr_u
                      i32.const 48
                      i32.or
                      local.tee 4
                      i32.store8 offset=3
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block (result i32)  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    local.get 3
                                    i32.const 65532
                                    i32.and
                                    local.tee 3
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 1
                                      i32.const 3
                                      i32.add
                                      local.set 2
                                      br 1 (;@16;)
                                    end
                                    local.get 1
                                    local.get 3
                                    i32.const 10
                                    i32.mul
                                    local.tee 3
                                    i32.const 16
                                    i32.shr_u
                                    i32.const 48
                                    i32.or
                                    local.tee 4
                                    i32.store8 offset=4
                                    local.get 3
                                    i32.const 65528
                                    i32.and
                                    local.tee 3
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 1
                                      i32.const 4
                                      i32.add
                                      local.set 2
                                      br 1 (;@16;)
                                    end
                                    local.get 1
                                    local.get 3
                                    i32.const 10
                                    i32.mul
                                    local.tee 6
                                    i32.const 16
                                    i32.shr_u
                                    local.tee 3
                                    i32.const 48
                                    i32.or
                                    local.tee 4
                                    i32.store8 offset=5
                                    local.get 1
                                    i32.const 5
                                    i32.add
                                    local.set 2
                                    local.get 6
                                    i32.const 65520
                                    i32.and
                                    local.tee 6
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    local.get 6
                                    i32.const 34480
                                    i32.ge_u
                                    br_if 4 (;@12;)
                                    local.get 3
                                    i32.const 1
                                    i32.eq
                                    br_if 1 (;@15;)
                                    local.get 6
                                    i32.const 17232
                                    i32.eq
                                    if  ;; label = @17
                                      local.get 3
                                      i32.const 1
                                      i32.and
                                      i32.eqz
                                      br_if 5 (;@12;)
                                      local.get 3
                                      i32.const 47
                                      i32.add
                                      br 4 (;@13;)
                                    end
                                    local.get 6
                                    i32.const 17231
                                    i32.gt_u
                                    br_if 4 (;@12;)
                                    br 2 (;@14;)
                                  end
                                  local.get 2
                                  local.get 1
                                  i32.sub
                                  i32.const 5
                                  i32.ne
                                  br_if 3 (;@12;)
                                  local.get 4
                                  i32.const 49
                                  i32.ne
                                  br_if 1 (;@14;)
                                end
                                local.get 2
                                i32.const 48
                                i32.store8
                                br 3 (;@11;)
                              end
                              local.get 4
                              i32.const 48
                              i32.eq
                              br_if 2 (;@11;)
                              local.get 4
                              i32.const 1
                              i32.sub
                            end
                            local.set 4
                            local.get 2
                            local.get 4
                            i32.store8
                          end
                          local.get 4
                          i32.const 48
                          i32.ne
                          br_if 1 (;@10;)
                        end
                        loop  ;; label = @11
                          local.get 2
                          i32.const 0
                          i32.store8
                          local.get 2
                          i32.const 1
                          i32.sub
                          local.tee 2
                          i32.load8_u
                          i32.const 48
                          i32.eq
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 2
                      i32.const 1
                      i32.add
                      local.set 1
                    end
                    block  ;; label = @9
                      local.get 7
                      i32.load offset=16
                      local.tee 2
                      i32.const 24
                      i32.shr_s
                      local.tee 3
                      i32.const 32
                      i32.eq
                      br_if 0 (;@9;)
                      block  ;; label = @10
                        local.get 3
                        i32.const 48
                        i32.sub
                        i32.const 10
                        i32.lt_u
                        br_if 0 (;@10;)
                        local.get 3
                        i32.const 65
                        i32.sub
                        i32.const 26
                        i32.lt_u
                        br_if 0 (;@10;)
                        local.get 3
                        i32.const 97
                        i32.sub
                        i32.const 25
                        i32.gt_u
                        br_if 1 (;@9;)
                      end
                      local.get 1
                      local.get 2
                      i32.const 24
                      i32.shr_u
                      i32.store8
                      local.get 1
                      i32.const 1
                      i32.add
                      local.set 1
                      local.get 7
                      i32.load offset=16
                      local.set 2
                    end
                    block  ;; label = @9
                      local.get 2
                      i32.const 16
                      i32.shr_u
                      local.tee 4
                      i32.const 24
                      i32.shl
                      local.tee 3
                      i32.const 536870912
                      i32.eq
                      br_if 0 (;@9;)
                      block  ;; label = @10
                        local.get 3
                        i32.const 24
                        i32.shr_s
                        local.tee 3
                        i32.const 48
                        i32.sub
                        i32.const 10
                        i32.lt_u
                        br_if 0 (;@10;)
                        local.get 3
                        i32.const 65
                        i32.sub
                        i32.const 26
                        i32.lt_u
                        br_if 0 (;@10;)
                        local.get 3
                        i32.const 97
                        i32.sub
                        i32.const 25
                        i32.gt_u
                        br_if 1 (;@9;)
                      end
                      local.get 1
                      local.get 4
                      i32.store8
                      local.get 1
                      i32.const 1
                      i32.add
                      local.set 1
                      local.get 7
                      i32.load offset=16
                      local.set 2
                    end
                    block  ;; label = @9
                      local.get 2
                      i32.const 8
                      i32.shr_u
                      local.tee 4
                      i32.const 24
                      i32.shl
                      local.tee 3
                      i32.const 536870912
                      i32.eq
                      br_if 0 (;@9;)
                      block  ;; label = @10
                        local.get 3
                        i32.const 24
                        i32.shr_s
                        local.tee 3
                        i32.const 48
                        i32.sub
                        i32.const 10
                        i32.lt_u
                        br_if 0 (;@10;)
                        local.get 3
                        i32.const 65
                        i32.sub
                        i32.const 26
                        i32.lt_u
                        br_if 0 (;@10;)
                        local.get 3
                        i32.const 97
                        i32.sub
                        i32.const 25
                        i32.gt_u
                        br_if 1 (;@9;)
                      end
                      local.get 1
                      local.get 4
                      i32.store8
                      local.get 1
                      i32.const 1
                      i32.add
                      local.set 1
                      local.get 7
                      i32.load offset=16
                      local.set 2
                    end
                    local.get 2
                    i32.const 24
                    i32.shl
                    local.tee 3
                    i32.const 536870912
                    i32.eq
                    br_if 0 (;@8;)
                    block  ;; label = @9
                      local.get 3
                      i32.const 24
                      i32.shr_s
                      local.tee 3
                      i32.const 48
                      i32.sub
                      i32.const 10
                      i32.lt_u
                      br_if 0 (;@9;)
                      local.get 3
                      i32.const 65
                      i32.sub
                      i32.const 26
                      i32.lt_u
                      br_if 0 (;@9;)
                      local.get 3
                      i32.const 97
                      i32.sub
                      i32.const 25
                      i32.gt_u
                      br_if 1 (;@8;)
                    end
                    local.get 1
                    local.get 2
                    i32.store8
                    local.get 1
                    i32.const 1
                    i32.add
                    local.set 1
                  end
                  local.get 5
                  local.get 5
                  i32.load offset=28
                  i32.const 4
                  i32.add
                  local.tee 2
                  i32.store offset=28
                  local.get 7
                  i32.const 24
                  i32.add
                  local.set 7
                  local.get 12
                  i32.const 1
                  i32.add
                  local.tee 12
                  local.get 5
                  i32.load offset=32
                  i32.lt_u
                  br_if 0 (;@7;)
                end
              end
              local.get 1
              i32.const 0
              i32.store8
              local.get 1
              i32.const 1
              i32.add
              local.set 2
              br 2 (;@3;)
            end
            local.get 1
            call $fn_218
            local.get 1
            i32.add
            i32.const 1
            i32.add
            local.set 2
            local.get 1
            local.set 8
            br 1 (;@3;)
          end
          local.get 5
          i32.const -1
          i32.store offset=36
          local.get 5
          i32.const -1
          i32.store offset=40
          local.get 0
          i32.load16_u offset=358
          local.tee 3
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 8
            br 3 (;@1;)
          end
          local.get 0
          i32.load offset=372
          local.set 4
          loop  ;; label = @4
            block  ;; label = @5
              local.get 4
              local.get 2
              i32.const 20
              i32.mul
              i32.add
              local.tee 1
              i32.load16_u offset=6
              i32.const 6
              i32.ne
              br_if 0 (;@5;)
              local.get 1
              i32.load16_u offset=8
              i32.eqz
              br_if 0 (;@5;)
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 1
                    i32.load16_u
                    i32.const 1
                    i32.sub
                    br_table 1 (;@7;) 3 (;@5;) 0 (;@8;) 3 (;@5;)
                  end
                  local.get 1
                  i32.load16_u offset=2
                  i32.const 1
                  i32.gt_u
                  br_if 2 (;@5;)
                  local.get 5
                  i32.const 40
                  i32.add
                  local.set 9
                  local.get 1
                  i32.load16_u offset=4
                  i32.const 1033
                  i32.eq
                  br_if 1 (;@6;)
                  local.get 5
                  i32.load offset=40
                  i32.const -1
                  i32.eq
                  br_if 1 (;@6;)
                  br 2 (;@5;)
                end
                local.get 1
                i32.load16_u offset=2
                br_if 1 (;@5;)
                local.get 5
                i32.const 36
                i32.add
                local.set 9
                local.get 1
                i32.load16_u offset=4
                i32.eqz
                br_if 0 (;@6;)
                local.get 5
                i32.load offset=36
                i32.const -1
                i32.ne
                br_if 1 (;@5;)
              end
              local.get 9
              local.get 2
              i32.store
            end
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            local.get 3
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 5
          i32.load offset=36
          local.set 1
          block (result i32)  ;; label = @4
            block  ;; label = @5
              local.get 5
              i32.load offset=40
              local.tee 3
              i32.const 0
              i32.ge_s
              br_if 0 (;@5;)
              i32.const 0
              local.set 8
              local.get 1
              i32.const 0
              i32.lt_s
              br_if 4 (;@1;)
              local.get 3
              i32.const -1
              i32.ne
              br_if 0 (;@5;)
              i32.const 0
              br 1 (;@4;)
            end
            local.get 0
            i32.load offset=100
            local.get 0
            i32.load offset=384
            local.get 0
            i32.load offset=372
            local.get 3
            i32.const 20
            i32.mul
            i32.add
            i32.const 1825
            call $fn_5547
          end
          local.tee 8
          br_if 1 (;@2;)
          local.get 1
          i32.const -1
          i32.eq
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=100
          local.get 0
          i32.load offset=384
          local.get 0
          i32.load offset=372
          local.get 1
          i32.const 20
          i32.mul
          i32.add
          i32.const 1825
          call $fn_5546
          local.set 8
          br 1 (;@2;)
        end
        local.get 2
        local.get 8
        i32.sub
        local.tee 11
        i32.const 128
        i32.lt_s
        br_if 0 (;@2;)
        i32.const 0
        local.get 11
        i32.const 4
        i32.shr_u
        i32.sub
        local.set 4
        local.get 8
        local.get 11
        i32.const 2147483632
        i32.and
        i32.add
        local.set 3
        i32.const 123456789
        local.set 10
        i32.const 123456789
        local.set 1
        i32.const 123456789
        local.set 6
        i32.const 123456789
        local.set 9
        loop  ;; label = @3
          local.get 3
          local.get 4
          i32.const 4
          i32.shl
          i32.add
          local.tee 2
          i32.load
          local.tee 7
          i32.const 597399067
          i32.mul
          i32.const 17
          i32.shr_u
          local.get 7
          i32.const -888307712
          i32.mul
          i32.or
          i32.const -1425107063
          i32.mul
          local.get 10
          i32.xor
          i32.const 19
          i32.rotl
          local.get 1
          i32.add
          local.get 1
          local.get 2
          i32.load offset=4
          local.tee 7
          i32.const -1425107063
          i32.mul
          i32.const 16
          i32.shr_u
          local.get 7
          i32.const -1752629248
          i32.mul
          i32.or
          i32.const 951274213
          i32.mul
          i32.xor
          i32.const 17
          i32.rotl
          local.get 6
          i32.add
          i32.const 5
          i32.mul
          i32.const 197830471
          i32.add
          local.set 1
          local.get 6
          local.get 2
          i32.load offset=8
          local.tee 7
          i32.const 951274213
          i32.mul
          i32.const 15
          i32.shr_u
          local.get 7
          i32.const -1781923840
          i32.mul
          i32.or
          i32.const -1578923117
          i32.mul
          i32.xor
          i32.const 15
          i32.rotl
          local.get 9
          i32.add
          i32.const 5
          i32.mul
          i32.const 1764942795
          i32.sub
          local.tee 7
          local.set 6
          i32.const 5
          i32.mul
          i32.const 1444728091
          i32.add
          local.tee 10
          local.get 9
          local.get 2
          i32.load offset=12
          local.tee 2
          i32.const -1578923117
          i32.mul
          i32.const 14
          i32.shr_u
          local.get 2
          i32.const 776732672
          i32.mul
          i32.or
          i32.const 597399067
          i32.mul
          i32.xor
          i32.const 13
          i32.rotl
          i32.add
          i32.const 5
          i32.mul
          i32.const 850148119
          i32.add
          local.set 9
          local.get 4
          i32.const 1
          i32.add
          local.tee 4
          br_if 0 (;@3;)
        end
        i32.const 0
        local.set 2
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
                                        local.get 11
                                        i32.const 15
                                        i32.and
                                        i32.const 1
                                        i32.sub
                                        br_table 14 (;@4;) 13 (;@5;) 12 (;@6;) 11 (;@7;) 10 (;@8;) 9 (;@9;) 8 (;@10;) 7 (;@11;) 6 (;@12;) 5 (;@13;) 4 (;@14;) 3 (;@15;) 2 (;@16;) 1 (;@17;) 0 (;@18;) 15 (;@3;)
                                      end
                                      local.get 3
                                      i32.load8_u offset=14
                                      i32.const 16
                                      i32.shl
                                      local.set 2
                                    end
                                    local.get 3
                                    i32.load8_u offset=13
                                    i32.const 8
                                    i32.shl
                                    local.get 2
                                    i32.or
                                    local.set 2
                                  end
                                  local.get 9
                                  local.get 2
                                  local.get 3
                                  i32.load8_u offset=12
                                  i32.xor
                                  local.tee 4
                                  i32.const -1578923117
                                  i32.mul
                                  i32.const 14
                                  i32.shr_u
                                  local.get 4
                                  i32.const 776732672
                                  i32.mul
                                  i32.or
                                  i32.const 597399067
                                  i32.mul
                                  i32.xor
                                  local.set 9
                                end
                                local.get 3
                                i32.load8_u offset=11
                                i32.const 24
                                i32.shl
                                local.set 2
                              end
                              local.get 3
                              i32.load8_u offset=10
                              i32.const 16
                              i32.shl
                              local.get 2
                              i32.or
                              local.set 2
                            end
                            local.get 3
                            i32.load8_u offset=9
                            i32.const 8
                            i32.shl
                            local.get 2
                            i32.xor
                            local.set 2
                          end
                          local.get 2
                          local.get 3
                          i32.load8_u offset=8
                          i32.xor
                          local.tee 4
                          i32.const 951274213
                          i32.mul
                          i32.const 15
                          i32.shr_u
                          local.get 4
                          i32.const -1781923840
                          i32.mul
                          i32.or
                          i32.const -1578923117
                          i32.mul
                          local.get 7
                          i32.xor
                          local.set 7
                        end
                        local.get 3
                        i32.load8_u offset=7
                        i32.const 24
                        i32.shl
                        local.set 2
                      end
                      local.get 3
                      i32.load8_u offset=6
                      i32.const 16
                      i32.shl
                      local.get 2
                      i32.or
                      local.set 2
                    end
                    local.get 3
                    i32.load8_u offset=5
                    i32.const 8
                    i32.shl
                    local.get 2
                    i32.xor
                    local.set 2
                  end
                  local.get 1
                  local.get 2
                  local.get 3
                  i32.load8_u offset=4
                  i32.xor
                  local.tee 4
                  i32.const -1425107063
                  i32.mul
                  i32.const 16
                  i32.shr_u
                  local.get 4
                  i32.const -1752629248
                  i32.mul
                  i32.or
                  i32.const 951274213
                  i32.mul
                  i32.xor
                  local.set 1
                end
                local.get 3
                i32.load8_u offset=3
                i32.const 24
                i32.shl
                local.set 2
              end
              local.get 3
              i32.load8_u offset=2
              i32.const 16
              i32.shl
              local.get 2
              i32.or
              local.set 2
            end
            local.get 3
            i32.load8_u offset=1
            i32.const 8
            i32.shl
            local.get 2
            i32.xor
            local.set 2
          end
          local.get 2
          local.get 3
          i32.load8_u
          i32.xor
          local.tee 3
          i32.const 597399067
          i32.mul
          i32.const 17
          i32.shr_u
          local.get 3
          i32.const -888307712
          i32.mul
          i32.or
          i32.const -1425107063
          i32.mul
          local.get 10
          i32.xor
          local.set 10
        end
        local.get 8
        local.get 0
        i32.load offset=788
        i32.add
        local.tee 3
        i32.const 45
        i32.store8
        local.get 3
        i32.const 3026478
        i32.store offset=33 align=1
        local.get 3
        local.get 1
        local.get 11
        i32.xor
        local.tee 4
        local.get 7
        local.get 11
        i32.xor
        local.tee 6
        local.get 9
        local.get 11
        i32.xor
        local.tee 9
        i32.add
        i32.add
        local.get 10
        local.get 11
        i32.xor
        i32.add
        local.tee 1
        local.get 4
        i32.add
        local.tee 4
        i32.const 16
        i32.shr_u
        local.get 4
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
        local.tee 2
        local.get 1
        i32.const 16
        i32.shr_u
        local.get 1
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
        i32.add
        local.get 1
        local.get 6
        i32.add
        local.tee 4
        i32.const 16
        i32.shr_u
        local.get 4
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
        local.tee 6
        i32.add
        local.get 1
        local.get 9
        i32.add
        local.tee 1
        i32.const 16
        i32.shr_u
        local.get 1
        i32.xor
        i32.const -2048144789
        i32.mul
        local.tee 1
        i32.const 13
        i32.shr_u
        local.get 1
        i32.xor
        i32.const -1028477387
        i32.mul
        local.tee 1
        i32.const 16
        i32.shr_u
        local.get 1
        i32.xor
        local.tee 4
        i32.add
        local.tee 1
        local.get 4
        i32.add
        local.tee 4
        i32.const 15
        i32.and
        i32.const 315616
        i32.add
        i32.load8_u
        i32.store8 offset=32
        local.get 3
        local.get 4
        i32.const 28
        i32.shr_u
        i32.const 315616
        i32.add
        i32.load8_u
        i32.store8 offset=25
        local.get 3
        local.get 1
        local.get 6
        i32.add
        local.tee 6
        i32.const 15
        i32.and
        i32.const 315616
        i32.add
        i32.load8_u
        i32.store8 offset=24
        local.get 3
        local.get 4
        i32.const 4
        i32.shr_u
        i32.const 15
        i32.and
        i32.const 315616
        i32.add
        i32.load8_u
        i32.store8 offset=31
        local.get 3
        local.get 4
        i32.const 8
        i32.shr_u
        i32.const 15
        i32.and
        i32.const 315616
        i32.add
        i32.load8_u
        i32.store8 offset=30
        local.get 3
        local.get 4
        i32.const 12
        i32.shr_u
        i32.const 15
        i32.and
        i32.const 315616
        i32.add
        i32.load8_u
        i32.store8 offset=29
        local.get 3
        local.get 4
        i32.const 16
        i32.shr_u
        i32.const 15
        i32.and
        i32.const 315616
        i32.add
        i32.load8_u
        i32.store8 offset=28
        local.get 3
        local.get 4
        i32.const 20
        i32.shr_u
        i32.const 15
        i32.and
        i32.const 315616
        i32.add
        i32.load8_u
        i32.store8 offset=27
        local.get 3
        local.get 4
        i32.const 24
        i32.shr_u
        i32.const 15
        i32.and
        i32.const 315616
        i32.add
        i32.load8_u
        i32.store8 offset=26
        local.get 3
        local.get 6
        i32.const 4
        i32.shr_u
        i32.const 15
        i32.and
        i32.const 315616
        i32.add
        i32.load8_u
        i32.store8 offset=23
        local.get 3
        local.get 6
        i32.const 8
        i32.shr_u
        i32.const 15
        i32.and
        i32.const 315616
        i32.add
        i32.load8_u
        i32.store8 offset=22
        local.get 3
        local.get 6
        i32.const 12
        i32.shr_u
        i32.const 15
        i32.and
        i32.const 315616
        i32.add
        i32.load8_u
        i32.store8 offset=21
        local.get 3
        local.get 6
        i32.const 16
        i32.shr_u
        i32.const 15
        i32.and
        i32.const 315616
        i32.add
        i32.load8_u
        i32.store8 offset=20
        local.get 3
        local.get 6
        i32.const 20
        i32.shr_u
        i32.const 15
        i32.and
        i32.const 315616
        i32.add
        i32.load8_u
        i32.store8 offset=19
        local.get 3
        local.get 6
        i32.const 24
        i32.shr_u
        i32.const 15
        i32.and
        i32.const 315616
        i32.add
        i32.load8_u
        i32.store8 offset=18
        local.get 3
        local.get 1
        local.get 2
        i32.add
        local.tee 4
        i32.const 15
        i32.and
        i32.const 315616
        i32.add
        i32.load8_u
        i32.store8 offset=16
        local.get 3
        local.get 6
        i32.const 28
        i32.shr_u
        i32.const 315616
        i32.add
        i32.load8_u
        i32.store8 offset=17
        local.get 3
        local.get 4
        i32.const 4
        i32.shr_u
        i32.const 15
        i32.and
        i32.const 315616
        i32.add
        i32.load8_u
        i32.store8 offset=15
        local.get 3
        local.get 4
        i32.const 8
        i32.shr_u
        i32.const 15
        i32.and
        i32.const 315616
        i32.add
        i32.load8_u
        i32.store8 offset=14
        local.get 3
        local.get 4
        i32.const 12
        i32.shr_u
        i32.const 15
        i32.and
        i32.const 315616
        i32.add
        i32.load8_u
        i32.store8 offset=13
        local.get 3
        local.get 4
        i32.const 16
        i32.shr_u
        i32.const 15
        i32.and
        i32.const 315616
        i32.add
        i32.load8_u
        i32.store8 offset=12
        local.get 3
        local.get 4
        i32.const 20
        i32.shr_u
        i32.const 15
        i32.and
        i32.const 315616
        i32.add
        i32.load8_u
        i32.store8 offset=11
        local.get 3
        local.get 4
        i32.const 24
        i32.shr_u
        i32.const 15
        i32.and
        i32.const 315616
        i32.add
        i32.load8_u
        i32.store8 offset=10
        local.get 3
        local.get 4
        i32.const 28
        i32.shr_u
        i32.const 315616
        i32.add
        i32.load8_u
        i32.store8 offset=9
        local.get 3
        local.get 1
        i32.const 15
        i32.and
        i32.const 315616
        i32.add
        i32.load8_u
        i32.store8 offset=8
        local.get 3
        local.get 1
        i32.const 4
        i32.shr_u
        i32.const 15
        i32.and
        i32.const 315616
        i32.add
        i32.load8_u
        i32.store8 offset=7
        local.get 3
        local.get 1
        i32.const 8
        i32.shr_u
        i32.const 15
        i32.and
        i32.const 315616
        i32.add
        i32.load8_u
        i32.store8 offset=6
        local.get 3
        local.get 1
        i32.const 12
        i32.shr_u
        i32.const 15
        i32.and
        i32.const 315616
        i32.add
        i32.load8_u
        i32.store8 offset=5
        local.get 3
        local.get 1
        i32.const 16
        i32.shr_u
        i32.const 15
        i32.and
        i32.const 315616
        i32.add
        i32.load8_u
        i32.store8 offset=4
        local.get 3
        local.get 1
        i32.const 20
        i32.shr_u
        i32.const 15
        i32.and
        i32.const 315616
        i32.add
        i32.load8_u
        i32.store8 offset=3
        local.get 3
        local.get 1
        i32.const 24
        i32.shr_u
        i32.const 15
        i32.and
        i32.const 315616
        i32.add
        i32.load8_u
        i32.store8 offset=2
        local.get 3
        local.get 1
        i32.const 28
        i32.shr_u
        i32.const 315616
        i32.add
        i32.load8_u
        i32.store8 offset=1
      end
      local.get 0
      local.get 8
      i32.store offset=760
    end
    local.get 5
    i32.const 48
    i32.add
    global.set 0
    local.get 8)
  ;; Function 10258
  ;; Public source: sfnt_table_info | third_party/externals/freetype/src/sfnt/sfnt.c | match: exact
  ;; Initial table slot: 1935
  (func $fn_10258 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    i32.const 6
    local.set 5
    block  ;; label = @1
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load16_u offset=152
      local.set 6
      local.get 4
      local.get 2
      if (result i32)  ;; label = @2
        i32.const 142
        local.set 5
        local.get 1
        local.get 6
        i32.ge_u
        br_if 1 (;@1;)
        local.get 2
        local.get 0
        i32.load offset=156
        local.get 1
        i32.const 4
        i32.shl
        i32.add
        local.tee 0
        i32.load
        i32.store
        local.get 3
        local.get 0
        i32.load offset=8
        i32.store
        local.get 0
        i32.load offset=12
      else
        local.get 6
      end
      i32.store
      i32.const 0
      local.set 5
    end
    local.get 5)
  ;; Function 10259
  ;; Public source: get_sfnt_table | third_party/externals/freetype/src/sfnt/sfnt.c | match: exact
  ;; Initial table slot: 1934
  (func $fn_10259 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 1
                    br_table 0 (;@8;) 5 (;@3;) 3 (;@5;) 1 (;@7;) 2 (;@6;) 4 (;@4;) 6 (;@2;) 7 (;@1;)
                  end
                  local.get 0
                  i32.const 160
                  i32.add
                  return
                end
                local.get 0
                i32.const 216
                i32.add
                return
              end
              local.get 0
              i32.const 308
              i32.add
              i32.const 0
              local.get 0
              i32.load8_u offset=305
              select
              return
            end
            local.get 0
            i32.const 388
            i32.add
            i32.const 0
            local.get 0
            i32.load16_u offset=388
            i32.const 65535
            i32.ne
            select
            return
          end
          local.get 0
          i32.const 492
          i32.add
          return
        end
        local.get 0
        i32.const 268
        i32.add
        return
      end
      local.get 0
      i32.const 612
      i32.add
      i32.const 0
      local.get 0
      i32.load offset=612
      select
      local.set 2
    end
    local.get 2)
  ;; Function 10260
  ;; Public source: premultiply_data | third_party/externals/freetype/src/sfnt/sfnt.c | match: exact
  ;; Initial table slot: 1810
  (func $fn_10260 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    local.get 1
    i32.load offset=4
    local.tee 7
    if  ;; label = @1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 2
          local.get 6
          i32.add
          local.tee 0
          i32.load8_u offset=3
          local.tee 1
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.const 0
            i32.store align=1
            br 1 (;@3;)
          end
          local.get 0
          i32.load8_u offset=2
          local.set 5
          local.get 0
          i32.load8_u offset=1
          local.set 3
          local.get 0
          i32.load8_u
          local.set 4
          local.get 1
          i32.const 255
          i32.ne
          if  ;; label = @4
            local.get 1
            local.get 4
            i32.mul
            i32.const 128
            i32.add
            local.tee 4
            i32.const 8
            i32.shr_u
            local.get 4
            i32.add
            i32.const 8
            i32.shr_u
            local.set 4
            local.get 1
            local.get 3
            i32.mul
            i32.const 128
            i32.add
            local.tee 3
            i32.const 8
            i32.shr_u
            local.get 3
            i32.add
            i32.const 8
            i32.shr_u
            local.set 3
            local.get 1
            local.get 5
            i32.mul
            i32.const 128
            i32.add
            local.tee 1
            i32.const 8
            i32.shr_u
            local.get 1
            i32.add
            i32.const 8
            i32.shr_u
            local.set 5
          end
          local.get 0
          local.get 4
          i32.store8 offset=2
          local.get 0
          local.get 3
          i32.store8 offset=1
          local.get 0
          local.get 5
          i32.store8
        end
        local.get 6
        i32.const 4
        i32.add
        local.tee 6
        local.get 7
        i32.lt_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 10261
  ;; Public source: convert_bytes_to_data | third_party/externals/freetype/src/sfnt/sfnt.c | match: exact
  ;; Initial table slot: 1809
  (func $fn_10261 (type 4) (param i32 i32 i32)
    (local i32 i32)
    local.get 1
    i32.load offset=4
    if  ;; label = @1
      loop  ;; label = @2
        local.get 2
        local.get 3
        i32.add
        local.tee 0
        i32.const 255
        i32.store8 offset=3
        local.get 0
        i32.load8_u offset=2
        local.set 4
        local.get 0
        local.get 0
        i32.load8_u
        i32.store8 offset=2
        local.get 0
        local.get 4
        i32.store8
        local.get 3
        i32.const 4
        i32.add
        local.tee 3
        local.get 1
        i32.load offset=4
        i32.lt_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 10262
  ;; Public source: read_data_from_FT_Stream | third_party/externals/freetype/src/sfnt/sfnt.c | match: exact
  ;; Initial table slot: 1795
  (func $fn_10262 (type 4) (param i32 i32 i32)
    (local i32)
    local.get 0
    if (result i32)  ;; label = @1
      local.get 0
      i32.load offset=188
    else
      i32.const 0
    end
    local.tee 3
    local.get 2
    call $fn_453
    i32.eqz
    if  ;; label = @1
      local.get 2
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.load offset=32
        local.get 2
        memory.copy
      end
      local.get 3
      call $fn_379
      return
    end
    local.get 0
    if (result i32)  ;; label = @1
      local.get 0
      i32.load offset=176
    else
      i32.const 0
    end
    i32.const 84
    i32.store
    local.get 0
    i32.const 0
    call $fn_284
    unreachable)
  ;; Function 10263
  ;; Initial table slot: 1789
  (func $fn_10263 (type 2) (param i32 i32)
    local.get 0
    if (result i32)  ;; label = @1
      local.get 0
      i32.load offset=176
    else
      i32.const 0
    end
    i32.const 64
    i32.store
    local.get 0
    i32.const 1735
    i32.const 156
    call $fn_1782
    i32.const 1
    call $via_image_encode_to_bytes_484
    unreachable)
  ;; Function 10264
  ;; Initial table slot: 1823
  (func $fn_10264 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32)
    i32.const 3
    local.set 6
    block  ;; label = @1
      local.get 2
      local.get 1
      i32.sub
      i32.const 4
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      i32.load align=1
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
      local.get 2
      local.get 1
      i32.const 4
      i32.add
      local.tee 1
      i32.sub
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load
      i32.load offset=84
      local.get 3
      local.get 4
      local.get 0
      i32.load8_u offset=18
      local.get 0
      i32.load offset=12
      local.get 0
      i32.load offset=4
      i32.load offset=28
      local.get 1
      local.get 5
      i32.const 0
      i32.const 0
      call $fn_5553
      local.set 6
    end
    local.get 6)
  ;; Function 10265
  ;; Public source: tt_sbit_decoder_load_compound | third_party/externals/freetype/src/sfnt/sfnt.c | match: exact
  ;; Initial table slot: 1822
  (func $fn_10265 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    i32.const 3
    local.set 7
    block  ;; label = @1
      local.get 1
      i32.const 2
      i32.add
      local.tee 6
      local.get 2
      i32.gt_u
      br_if 0 (;@1;)
      local.get 2
      local.get 6
      local.get 1
      i32.load8_u offset=1
      local.get 1
      i32.load8_u
      i32.const 8
      i32.shl
      i32.or
      local.tee 2
      i32.const 2
      i32.shl
      i32.add
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.tee 1
      i32.load8_u offset=14
      local.set 8
      local.get 1
      i32.load16_u offset=12
      local.set 9
      local.get 1
      i32.load16_u offset=10
      local.set 10
      local.get 1
      i32.load8_u offset=8
      local.set 11
      local.get 1
      i32.load16_u offset=6
      local.set 12
      local.get 1
      i32.load16_u offset=4
      local.set 13
      block  ;; label = @2
        local.get 2
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 7
          br 1 (;@2;)
        end
        local.get 5
        i32.const 1
        i32.add
        local.set 5
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 0
          local.get 6
          i32.load8_u offset=1
          local.get 6
          i32.load8_u
          i32.const 8
          i32.shl
          i32.or
          local.get 3
          local.get 6
          i32.load8_s offset=2
          i32.add
          local.get 4
          local.get 6
          i32.load8_s offset=3
          i32.add
          local.get 5
          i32.const 0
          call $fn_5554
          local.tee 7
          i32.eqz
          if  ;; label = @4
            local.get 6
            i32.const 4
            i32.add
            local.set 6
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            local.get 2
            i32.ne
            br_if 1 (;@3;)
          end
        end
        local.get 0
        i32.load offset=12
        local.set 1
      end
      local.get 1
      local.get 8
      i32.store16 offset=14
      local.get 1
      local.get 11
      i32.store16 offset=8
      local.get 1
      local.get 9
      i32.extend8_s
      i32.store16 offset=12
      local.get 1
      local.get 10
      i32.extend8_s
      i32.store16 offset=10
      local.get 1
      local.get 12
      i32.extend8_s
      i32.store16 offset=6
      local.get 1
      local.get 13
      i32.extend8_s
      i32.store16 offset=4
      local.get 1
      local.get 0
      i32.load offset=8
      local.tee 0
      i32.load8_u offset=4
      i32.store16 offset=2
      local.get 1
      local.get 0
      i32.load8_u
      i32.store16
    end
    local.get 7)
  ;; Function 10266
  ;; Initial table slot: 1821
  (func $fn_10266 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    i32.const 3
    local.set 5
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 4
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      local.tee 6
      i32.load offset=4
      local.get 3
      local.get 0
      i32.load offset=12
      local.tee 7
      i32.load16_u offset=2
      local.tee 8
      i32.add
      i32.lt_u
      br_if 0 (;@1;)
      local.get 6
      i32.load
      local.get 4
      local.get 7
      i32.load16_u
      local.tee 10
      i32.add
      i32.lt_u
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load8_u offset=18
      local.get 8
      i32.mul
      local.tee 8
      local.get 10
      i32.mul
      i32.const 7
      i32.add
      i32.const 3
      i32.shr_u
      i32.add
      local.get 2
      i32.gt_u
      br_if 0 (;@1;)
      i32.const 0
      local.set 5
      local.get 8
      i32.eqz
      br_if 0 (;@1;)
      local.get 10
      i32.eqz
      br_if 0 (;@1;)
      i32.const 255
      local.get 8
      i32.const 8
      local.get 3
      i32.const 7
      i32.and
      local.tee 11
      i32.sub
      local.tee 0
      local.get 0
      local.get 8
      i32.gt_u
      select
      local.tee 9
      i32.shl
      i32.const -1
      i32.xor
      i32.const 8
      local.get 9
      local.get 11
      i32.add
      i32.sub
      i32.shl
      local.set 13
      local.get 6
      i32.load offset=12
      local.get 6
      i32.load offset=8
      local.tee 14
      local.get 4
      i32.mul
      i32.add
      local.get 3
      i32.const 3
      i32.shr_u
      i32.add
      local.set 7
      local.get 8
      local.get 9
      i32.sub
      local.set 15
      i32.const 0
      local.set 0
      i32.const 0
      local.set 4
      local.get 10
      local.set 3
      loop  ;; label = @2
        local.get 3
        local.set 12
        block  ;; label = @3
          block (result i32)  ;; label = @4
            local.get 11
            i32.eqz
            if  ;; label = @5
              local.get 1
              local.set 5
              local.get 7
              local.set 3
              local.get 8
              br 1 (;@4;)
            end
            block (result i32)  ;; label = @5
              local.get 10
              local.get 12
              i32.eq
              if  ;; label = @6
                local.get 1
                i32.const 1
                i32.add
                local.set 5
                local.get 1
                i32.load8_u
                local.set 0
                local.get 11
                br 1 (;@5;)
              end
              local.get 4
              local.get 9
              i32.lt_s
              if  ;; label = @6
                local.get 1
                local.get 2
                i32.ge_u
                if (result i32)  ;; label = @7
                  local.get 1
                else
                  local.get 0
                  local.get 1
                  i32.load8_u
                  i32.or
                  local.set 0
                  local.get 1
                  i32.const 1
                  i32.add
                end
                local.set 5
                local.get 4
                local.get 9
                i32.sub
                i32.const 8
                i32.add
                br 1 (;@5;)
              end
              local.get 0
              i32.const 65280
              i32.and
              i32.const 8
              i32.shr_u
              local.set 0
              local.get 1
              local.set 5
              local.get 4
              local.get 9
              i32.sub
            end
            local.set 4
            local.get 7
            local.get 7
            i32.load8_u
            local.get 0
            i32.const 65535
            i32.and
            local.get 4
            i32.shr_u
            local.get 13
            i32.and
            i32.or
            i32.store8
            local.get 0
            i32.const 8
            i32.shl
            local.set 0
            local.get 7
            i32.const 1
            i32.add
            local.set 3
            local.get 15
          end
          local.tee 1
          i32.const 8
          i32.lt_s
          if  ;; label = @4
            local.get 1
            local.set 6
            br 1 (;@3;)
          end
          local.get 1
          i32.const 8
          i32.sub
          local.tee 6
          i32.const 8
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 3
            local.get 3
            i32.load8_u
            local.get 0
            local.get 5
            i32.load8_u
            i32.or
            local.tee 0
            i32.const 65535
            i32.and
            local.get 4
            i32.shr_u
            i32.or
            i32.store8
            local.get 3
            i32.const 1
            i32.add
            local.set 3
            local.get 5
            i32.const 1
            i32.add
            local.set 5
            local.get 6
            local.set 1
            local.get 0
            i32.const 8
            i32.shl
            local.set 0
          end
          local.get 6
          i32.const 8
          i32.lt_u
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 3
            local.get 3
            i32.load8_u
            local.get 0
            local.get 5
            i32.load8_u
            i32.or
            local.tee 0
            i32.const 65535
            i32.and
            local.get 4
            i32.shr_u
            i32.or
            i32.store8
            local.get 3
            local.get 3
            i32.load8_u offset=1
            local.get 5
            i32.load8_u offset=1
            local.tee 6
            local.get 0
            i32.const 8
            i32.shl
            i32.or
            i32.const 65535
            i32.and
            local.get 4
            i32.shr_u
            i32.or
            i32.store8 offset=1
            local.get 3
            i32.const 2
            i32.add
            local.set 3
            local.get 5
            i32.const 2
            i32.add
            local.set 5
            local.get 6
            i32.const 8
            i32.shl
            local.set 0
            local.get 1
            i32.const 24
            i32.sub
            local.get 1
            i32.const 16
            i32.sub
            local.tee 6
            local.set 1
            i32.const -16
            i32.lt_u
            br_if 0 (;@4;)
          end
        end
        block  ;; label = @3
          local.get 6
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            local.get 4
            local.get 6
            i32.lt_s
            if  ;; label = @5
              local.get 2
              local.get 5
              i32.le_u
              if (result i32)  ;; label = @6
                local.get 5
              else
                local.get 0
                local.get 5
                i32.load8_u
                i32.or
                local.set 0
                local.get 5
                i32.const 1
                i32.add
              end
              local.set 1
              local.get 3
              local.get 3
              i32.load8_u
              local.get 0
              i32.const 65535
              i32.and
              local.get 4
              i32.shr_u
              i32.const 65280
              local.get 6
              i32.shr_u
              i32.and
              i32.or
              i32.store8
              local.get 0
              i32.const 8
              i32.shl
              local.set 0
              local.get 4
              local.get 6
              i32.sub
              i32.const 8
              i32.add
              local.set 4
              br 2 (;@3;)
            end
            local.get 3
            local.get 3
            i32.load8_u
            i32.const 65280
            local.get 6
            i32.shr_u
            local.get 0
            i32.const 65535
            i32.and
            local.get 4
            i32.shr_u
            i32.and
            i32.or
            i32.store8
            local.get 4
            local.get 6
            i32.sub
            local.set 4
          end
          local.get 5
          local.set 1
        end
        local.get 7
        local.get 14
        i32.add
        local.set 7
        local.get 12
        i32.const 1
        i32.sub
        local.set 3
        local.get 12
        i32.const 1
        i32.gt_s
        br_if 0 (;@2;)
      end
      i32.const 0
      local.set 5
    end
    local.get 5)
  ;; Function 10267
  ;; Initial table slot: 1820
  (func $fn_10267 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=8
    local.tee 9
    i32.load offset=12
    local.tee 11
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    i32.const 3
    local.set 6
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 4
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 9
      i32.load offset=4
      local.get 3
      local.get 0
      i32.load offset=12
      local.tee 5
      i32.load16_u offset=2
      local.tee 10
      i32.add
      i32.lt_u
      br_if 0 (;@1;)
      local.get 4
      local.get 5
      i32.load16_u
      local.tee 5
      i32.add
      local.tee 14
      local.get 9
      i32.load
      i32.gt_u
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load8_u offset=18
      local.get 10
      i32.mul
      local.tee 10
      i32.const 7
      i32.add
      i32.const 3
      i32.shr_u
      local.get 5
      i32.mul
      i32.add
      local.get 2
      i32.gt_u
      br_if 0 (;@1;)
      local.get 3
      i32.const 3
      i32.shr_u
      local.tee 12
      local.get 11
      local.get 9
      i32.load offset=8
      local.tee 8
      local.get 4
      i32.mul
      i32.add
      i32.add
      local.set 2
      local.get 3
      i32.const 7
      i32.and
      local.tee 7
      if  ;; label = @2
        i32.const 0
        local.set 6
        local.get 5
        i32.eqz
        br_if 1 (;@1;)
        i32.const 8
        local.get 7
        i32.sub
        local.set 13
        local.get 10
        i32.const 8
        i32.ge_u
        if  ;; label = @3
          loop  ;; label = @4
            local.get 10
            local.set 4
            local.get 2
            local.set 3
            loop  ;; label = @5
              local.get 3
              local.tee 0
              local.get 3
              i32.load8_u
              local.get 6
              local.get 1
              local.tee 9
              i32.load8_u
              i32.or
              local.tee 6
              local.get 7
              i32.shr_u
              i32.or
              i32.store8
              local.get 4
              local.tee 11
              i32.const 8
              i32.sub
              local.set 4
              local.get 3
              i32.const 1
              i32.add
              local.set 3
              local.get 1
              i32.const 1
              i32.add
              local.set 1
              local.get 6
              i32.const 8
              i32.shl
              local.set 6
              local.get 11
              i32.const 15
              i32.gt_s
              br_if 0 (;@5;)
            end
            local.get 11
            i32.const 8
            i32.gt_s
            if  ;; label = @5
              local.get 9
              i32.load8_u offset=1
              i32.const 65280
              local.get 4
              i32.shr_u
              i32.and
              local.get 6
              i32.or
              local.set 6
              local.get 9
              i32.const 2
              i32.add
              local.set 1
            end
            local.get 3
            local.get 3
            i32.load8_u
            local.get 6
            local.get 7
            i32.shr_u
            i32.or
            i32.store8
            local.get 4
            local.get 13
            i32.gt_s
            if  ;; label = @5
              local.get 0
              local.get 0
              i32.load8_u offset=2
              local.get 6
              i32.const 8
              i32.shl
              local.get 7
              i32.shr_u
              i32.or
              i32.store8 offset=2
            end
            local.get 2
            local.get 8
            i32.add
            local.set 2
            local.get 5
            local.tee 0
            i32.const 1
            i32.sub
            local.set 5
            i32.const 0
            local.set 6
            local.get 0
            i32.const 1
            i32.gt_s
            br_if 0 (;@4;)
            br 3 (;@1;)
          end
          unreachable
        end
        i32.const 65280
        local.get 10
        i32.shr_u
        local.set 0
        local.get 10
        local.get 13
        i32.gt_u
        if  ;; label = @3
          local.get 8
          i32.const 1
          i32.ne
          if  ;; label = @4
            local.get 5
            i32.const 1
            i32.and
            if (result i32)  ;; label = @5
              local.get 2
              local.get 2
              i32.load8_u
              local.get 0
              local.get 1
              i32.load8_u
              i32.and
              local.tee 3
              local.get 7
              i32.shr_u
              i32.or
              i32.store8
              local.get 2
              local.get 2
              i32.load8_u offset=1
              local.get 3
              i32.const 8
              i32.shl
              local.get 7
              i32.shr_u
              i32.or
              i32.store8 offset=1
              local.get 2
              local.get 8
              i32.add
              local.set 2
              local.get 1
              i32.const 1
              i32.add
              local.set 1
              local.get 5
              i32.const 1
              i32.sub
            else
              local.get 5
            end
            local.set 4
            local.get 5
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            loop  ;; label = @5
              local.get 2
              local.get 2
              i32.load8_u
              local.get 0
              local.get 1
              i32.load8_u
              i32.and
              local.tee 3
              local.get 7
              i32.shr_u
              i32.or
              i32.store8
              local.get 2
              local.get 2
              i32.load8_u offset=1
              local.get 3
              i32.const 8
              i32.shl
              local.get 7
              i32.shr_u
              i32.or
              i32.store8 offset=1
              local.get 2
              local.get 8
              i32.add
              local.tee 2
              local.get 2
              i32.load8_u
              local.get 0
              local.get 1
              i32.load8_u offset=1
              i32.and
              local.tee 3
              local.get 7
              i32.shr_u
              i32.or
              i32.store8
              local.get 2
              local.get 2
              i32.load8_u offset=1
              local.get 3
              i32.const 8
              i32.shl
              local.get 7
              i32.shr_u
              i32.or
              i32.store8 offset=1
              local.get 1
              i32.const 2
              i32.add
              local.set 1
              local.get 2
              local.get 8
              i32.add
              local.set 2
              local.get 4
              i32.const 3
              i32.sub
              local.get 4
              i32.const 2
              i32.sub
              local.set 4
              i32.const -2
              i32.lt_u
              br_if 0 (;@5;)
            end
            br 3 (;@1;)
          end
          local.get 4
          local.get 11
          i32.add
          local.get 12
          i32.add
          i32.load8_u
          local.set 9
          local.get 5
          i32.const 1
          i32.and
          if (result i32)  ;; label = @4
            local.get 2
            local.get 9
            local.get 0
            local.get 1
            i32.load8_u
            i32.and
            local.tee 3
            local.get 7
            i32.shr_u
            i32.or
            i32.store8
            local.get 2
            local.get 2
            i32.load8_u offset=1
            local.get 3
            i32.const 8
            i32.shl
            local.get 7
            i32.shr_u
            i32.or
            local.tee 9
            i32.store8 offset=1
            local.get 2
            local.get 8
            i32.add
            local.set 2
            local.get 1
            i32.const 1
            i32.add
            local.set 1
            local.get 5
            i32.const 1
            i32.sub
          else
            local.get 5
          end
          local.set 4
          local.get 5
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          loop  ;; label = @4
            local.get 2
            local.get 9
            local.get 0
            local.get 1
            i32.load8_u
            i32.and
            local.tee 3
            local.get 7
            i32.shr_u
            i32.or
            i32.store8
            local.get 2
            local.get 2
            i32.load8_u offset=1
            local.get 3
            i32.const 8
            i32.shl
            local.get 7
            i32.shr_u
            i32.or
            local.tee 3
            i32.store8 offset=1
            local.get 2
            local.get 8
            i32.add
            local.tee 2
            local.get 3
            local.get 0
            local.get 1
            i32.load8_u offset=1
            i32.and
            local.tee 5
            local.get 7
            i32.shr_u
            i32.or
            i32.store8
            local.get 2
            local.get 2
            i32.load8_u offset=1
            local.get 5
            i32.const 8
            i32.shl
            local.get 7
            i32.shr_u
            i32.or
            local.tee 9
            i32.store8 offset=1
            local.get 1
            i32.const 2
            i32.add
            local.set 1
            local.get 2
            local.get 8
            i32.add
            local.set 2
            local.get 4
            i32.const 3
            i32.sub
            local.get 4
            i32.const 2
            i32.sub
            local.set 4
            i32.const -2
            i32.lt_u
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        local.get 10
        i32.eqz
        br_if 1 (;@1;)
        local.get 5
        i32.const 1
        i32.and
        if (result i32)  ;; label = @3
          local.get 2
          local.get 2
          i32.load8_u
          local.get 0
          local.get 1
          i32.load8_u
          i32.and
          local.get 7
          i32.shr_u
          i32.or
          i32.store8
          local.get 2
          local.get 8
          i32.add
          local.set 2
          local.get 1
          i32.const 1
          i32.add
          local.set 1
          local.get 5
          i32.const 1
          i32.sub
        else
          local.get 5
        end
        local.set 3
        local.get 5
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        loop  ;; label = @3
          local.get 2
          local.get 2
          i32.load8_u
          local.get 0
          local.get 1
          i32.load8_u
          i32.and
          local.get 7
          i32.shr_u
          i32.or
          i32.store8
          local.get 2
          local.get 8
          i32.add
          local.tee 2
          local.get 2
          i32.load8_u
          local.get 0
          local.get 1
          i32.load8_u offset=1
          i32.and
          local.get 7
          i32.shr_u
          i32.or
          i32.store8
          local.get 1
          i32.const 2
          i32.add
          local.set 1
          local.get 2
          local.get 8
          i32.add
          local.set 2
          local.get 3
          i32.const 3
          i32.sub
          local.get 3
          i32.const 2
          i32.sub
          local.set 3
          i32.const -2
          i32.lt_u
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      i32.const 0
      local.set 6
      local.get 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 10
      i32.const 8
      i32.ge_u
      if  ;; label = @2
        local.get 10
        i32.const 15
        local.get 10
        local.get 10
        i32.const 15
        i32.ge_s
        select
        i32.sub
        i32.const 7
        i32.add
        local.tee 0
        i32.const 3
        i32.shr_u
        local.tee 13
        local.get 11
        local.get 12
        i32.add
        i32.add
        local.get 8
        local.get 14
        i32.const 1
        i32.sub
        i32.mul
        i32.add
        i32.const 1
        i32.add
        local.set 14
        local.get 10
        local.get 13
        i32.const 1
        i32.add
        local.tee 15
        i32.const 1073741808
        i32.and
        local.tee 12
        i32.const 3
        i32.shl
        i32.sub
        local.tee 11
        i32.const 8
        i32.add
        local.set 7
        local.get 0
        i32.const 120
        i32.lt_u
        local.set 16
        local.get 8
        i32.const 0
        i32.lt_s
        local.set 17
        local.get 2
        local.set 9
        loop  ;; label = @3
          block  ;; label = @4
            block (result i32)  ;; label = @5
              block  ;; label = @6
                local.get 16
                br_if 0 (;@6;)
                local.get 1
                local.get 14
                i32.lt_u
                local.get 2
                local.get 1
                local.get 13
                i32.add
                i32.const 1
                i32.add
                i32.lt_u
                i32.and
                br_if 0 (;@6;)
                local.get 17
                br_if 0 (;@6;)
                local.get 1
                local.get 12
                i32.add
                local.set 6
                local.get 9
                local.get 12
                i32.add
                local.set 0
                i32.const 0
                local.set 3
                loop  ;; label = @7
                  local.get 3
                  local.get 9
                  i32.add
                  local.tee 4
                  local.get 1
                  local.get 3
                  i32.add
                  v128.load align=1
                  local.get 4
                  v128.load align=1
                  v128.or
                  v128.store align=1
                  local.get 3
                  i32.const 16
                  i32.add
                  local.tee 3
                  local.get 12
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 11
                local.get 12
                local.get 15
                i32.ne
                br_if 1 (;@5;)
                drop
                local.get 6
                i32.const 1
                i32.sub
                local.set 4
                local.get 7
                local.set 1
                local.get 11
                local.set 3
                br 2 (;@4;)
              end
              local.get 9
              local.set 0
              local.get 1
              local.set 6
              local.get 10
            end
            local.set 3
            loop  ;; label = @5
              local.get 0
              local.get 6
              local.tee 4
              i32.load8_u
              local.get 0
              i32.load8_u
              i32.or
              i32.store8
              local.get 3
              local.tee 1
              i32.const 8
              i32.sub
              local.set 3
              local.get 0
              i32.const 1
              i32.add
              local.set 0
              local.get 4
              i32.const 1
              i32.add
              local.set 6
              local.get 1
              i32.const 15
              i32.gt_s
              br_if 0 (;@5;)
            end
          end
          block (result i32)  ;; label = @4
            local.get 1
            i32.const 8
            i32.gt_s
            if  ;; label = @5
              local.get 0
              local.get 0
              i32.load8_u
              local.get 6
              i32.load8_u
              i32.const 65280
              local.get 3
              i32.shr_u
              i32.and
              i32.or
              i32.store8
              local.get 4
              i32.const 2
              i32.add
              br 1 (;@4;)
            end
            local.get 6
          end
          local.set 1
          local.get 8
          local.get 9
          i32.add
          local.set 9
          local.get 5
          i32.const 1
          i32.gt_s
          i32.const 0
          local.set 6
          local.get 5
          i32.const 1
          i32.sub
          local.set 5
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 10
      i32.eqz
      br_if 0 (;@1;)
      i32.const 65280
      local.get 10
      i32.shr_u
      local.set 3
      block  ;; label = @2
        local.get 5
        i32.const 3
        i32.and
        local.tee 4
        i32.eqz
        if  ;; label = @3
          local.get 5
          local.set 0
          br 1 (;@2;)
        end
        local.get 5
        local.set 0
        loop  ;; label = @3
          local.get 2
          local.get 2
          i32.load8_u
          local.get 1
          i32.load8_u
          local.get 3
          i32.and
          i32.or
          i32.store8
          local.get 2
          local.get 8
          i32.add
          local.set 2
          local.get 0
          i32.const 1
          i32.sub
          local.set 0
          local.get 1
          i32.const 1
          i32.add
          local.set 1
          local.get 6
          i32.const 1
          i32.add
          local.tee 6
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      i32.const 0
      local.set 6
      local.get 5
      i32.const 4
      i32.lt_u
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 2
        local.get 2
        i32.load8_u
        local.get 1
        i32.load8_u
        local.get 3
        i32.and
        i32.or
        i32.store8
        local.get 2
        local.get 8
        i32.add
        local.tee 2
        local.get 2
        i32.load8_u
        local.get 1
        i32.load8_u offset=1
        local.get 3
        i32.and
        i32.or
        i32.store8
        local.get 2
        local.get 8
        i32.add
        local.tee 2
        local.get 2
        i32.load8_u
        local.get 1
        i32.load8_u offset=2
        local.get 3
        i32.and
        i32.or
        i32.store8
        local.get 2
        local.get 8
        i32.add
        local.tee 2
        local.get 2
        i32.load8_u
        local.get 1
        i32.load8_u offset=3
        local.get 3
        i32.and
        i32.or
        i32.store8
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        local.get 2
        local.get 8
        i32.add
        local.set 2
        local.get 0
        i32.const 5
        i32.sub
        local.get 0
        i32.const 4
        i32.sub
        local.set 0
        i32.const -2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 6)
  ;; Function 10268
  ;; Initial table slot: 1871
  (func $fn_10268 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 7
      i32.load offset=924
      local.tee 8
      i32.load16_u offset=2
      local.tee 3
      i32.eqz
      if  ;; label = @2
        i32.const 8
        local.set 3
        br 1 (;@1;)
      end
      local.get 8
      i32.load offset=4
      local.tee 2
      i32.load8_u offset=2
      i32.const 8
      i32.shl
      local.get 2
      i32.load8_u offset=3
      i32.or
      local.get 1
      i32.gt_u
      if  ;; label = @2
        i32.const 16
        local.set 3
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=152
      local.set 5
      local.get 7
      i32.load offset=100
      local.set 9
      block  ;; label = @2
        local.get 1
        local.get 2
        i32.const 2
        i32.add
        local.tee 15
        local.get 3
        i32.const 1
        i32.sub
        local.tee 4
        i32.const 12
        i32.mul
        i32.add
        local.tee 3
        i32.load8_u
        i32.const 8
        i32.shl
        local.get 3
        i32.load8_u offset=1
        i32.or
        i32.lt_u
        br_if 0 (;@2;)
        local.get 1
        local.get 3
        i32.load8_u offset=3
        local.get 3
        i32.load8_u offset=2
        i32.const 8
        i32.shl
        i32.or
        i32.le_u
        br_if 0 (;@2;)
        i32.const 16
        local.set 3
        br 1 (;@1;)
      end
      block  ;; label = @2
        loop  ;; label = @3
          i32.const 8
          local.set 3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                i32.const -1
                local.get 1
                local.get 15
                local.get 4
                local.get 13
                i32.add
                i32.const 1
                i32.shr_u
                local.tee 14
                i32.const 12
                i32.mul
                i32.add
                local.tee 10
                i32.load16_u offset=2 align=1
                local.tee 11
                i32.const 8
                i32.shl
                local.get 11
                i32.const 8
                i32.shr_u
                i32.or
                local.tee 11
                i32.const 65535
                i32.and
                i32.gt_u
                local.get 1
                local.get 10
                i32.load16_u align=1
                local.tee 12
                i32.const 8
                i32.shl
                local.get 12
                i32.const 8
                i32.shr_u
                i32.or
                local.tee 12
                i32.const 65535
                i32.and
                i32.lt_u
                select
                i32.const 1
                i32.add
                br_table 1 (;@5;) 4 (;@2;) 0 (;@6;) 4 (;@2;)
              end
              local.get 14
              i32.const 1
              i32.add
              local.set 13
              br 1 (;@4;)
            end
            local.get 14
            i32.const 1
            i32.sub
            local.set 4
          end
          local.get 4
          local.get 13
          i32.ge_u
          br_if 0 (;@3;)
        end
        i32.const 16
        local.set 3
        br 1 (;@1;)
      end
      local.get 10
      i32.load offset=4 align=1
      local.set 1
      local.get 10
      i32.load offset=8 align=1
      local.set 4
      local.get 6
      i32.const 0
      i32.store offset=12
      local.get 8
      i32.load offset=12
      local.get 8
      i32.load offset=8
      local.get 2
      i32.sub
      i32.add
      local.tee 8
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
      local.tee 1
      i32.lt_u
      br_if 0 (;@1;)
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
      local.tee 4
      local.get 8
      local.get 1
      i32.sub
      i32.gt_u
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.add
      local.set 2
      block  ;; label = @2
        local.get 4
        i32.const 7
        i32.lt_u
        if  ;; label = @3
          local.get 2
          local.set 1
          br 1 (;@2;)
        end
        local.get 2
        i32.load8_u
        i32.const 31
        i32.ne
        if  ;; label = @3
          local.get 2
          local.set 1
          br 1 (;@2;)
        end
        local.get 2
        i32.load8_u offset=1
        i32.const 139
        i32.ne
        if  ;; label = @3
          local.get 2
          local.set 1
          br 1 (;@2;)
        end
        local.get 2
        i32.load8_u offset=2
        i32.const 8
        i32.ne
        if  ;; label = @3
          local.get 2
          local.set 1
          br 1 (;@2;)
        end
        local.get 6
        local.get 2
        local.get 4
        i32.add
        local.tee 1
        i32.const 2
        i32.sub
        i32.load8_u
        i32.const 16
        i32.shl
        local.get 1
        i32.const 1
        i32.sub
        i32.load8_u
        local.tee 7
        i32.const 24
        i32.shl
        i32.or
        local.get 1
        i32.const 4
        i32.sub
        i32.load8_u
        i32.or
        local.get 1
        i32.const 3
        i32.sub
        i32.load8_u
        i32.const 8
        i32.shl
        i32.or
        local.tee 1
        i32.store offset=8
        i32.const 10
        local.set 3
        local.get 7
        i32.const 3
        i32.gt_u
        br_if 1 (;@1;)
        local.get 9
        local.get 1
        local.get 6
        i32.const 12
        i32.add
        call $fn_565
        local.set 1
        local.get 6
        i32.load offset=12
        local.tee 3
        br_if 1 (;@1;)
        local.get 6
        local.get 9
        local.get 1
        local.get 6
        i32.const 8
        i32.add
        local.get 2
        local.get 4
        call $fn_5620
        local.tee 2
        i32.store offset=12
        local.get 2
        if  ;; label = @3
          local.get 1
          if  ;; label = @4
            local.get 9
            local.get 1
            local.get 9
            i32.load offset=8
            call_indirect (type 2)
          end
          i32.const 8
          local.set 3
          br 2 (;@1;)
        end
        local.get 0
        i32.load offset=156
        local.tee 2
        local.get 2
        i32.load offset=4
        i32.const 2
        i32.or
        i32.store offset=4
        local.get 6
        i32.load offset=8
        local.set 4
        local.get 0
        i32.load offset=4
        local.set 7
      end
      local.get 5
      local.get 4
      i32.store offset=4
      local.get 5
      local.get 1
      i32.store
      local.get 5
      local.get 7
      i32.load offset=88
      local.tee 1
      v128.load offset=12 align=4
      v128.store offset=8 align=4
      local.get 5
      local.get 1
      i32.load offset=36
      i32.store offset=32
      local.get 5
      local.get 1
      i64.load offset=28 align=4
      i64.store offset=24 align=4
      local.get 0
      i32.load offset=4
      i32.load16_u offset=68
      local.set 1
      local.get 5
      i64.const 0
      i64.store offset=60 align=4
      local.get 5
      v128.const i32x4 0x00010000 0x00000000 0x00000000 0x00010000
      v128.store offset=44 align=4
      local.get 5
      local.get 11
      i32.store16 offset=40
      local.get 5
      local.get 12
      i32.store16 offset=38
      local.get 5
      local.get 1
      i32.store16 offset=36
      local.get 0
      local.get 5
      i32.store offset=152
      i32.const 0
      local.set 3
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0
    local.get 3)
  ;; Function 10269
  ;; Public source: tt_face_free_svg | third_party/externals/freetype/src/sfnt/sfnt.c | match: exact
  ;; Initial table slot: 1870
  (func $fn_10269 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.load offset=924
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=100
      local.set 2
      local.get 0
      i32.load offset=104
      local.get 1
      i32.const 8
      i32.add
      call $fn_512
      local.get 1
      if  ;; label = @2
        local.get 2
        local.get 1
        local.get 2
        i32.load offset=8
        call_indirect (type 2)
      end
    end)
  ;; Function 10270
  ;; Initial table slot: 1869
  (func $fn_10270 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.load offset=100
    local.set 7
    local.get 2
    i32.const 0
    i32.store offset=4
    local.get 2
    local.get 0
    i32.const 1398163232
    local.get 1
    local.get 2
    i32.const 8
    i32.add
    local.get 0
    i32.load offset=556
    call_indirect (type 8)
    local.tee 3
    i32.store offset=12
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 3
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 2
          i32.load offset=8
          local.tee 3
          i32.const 24
          i32.lt_u
          br_if 0 (;@3;)
          local.get 2
          local.get 1
          local.get 3
          local.get 2
          i32.const 4
          i32.add
          call $fn_726
          local.tee 3
          i32.store offset=12
          local.get 3
          br_if 1 (;@2;)
          local.get 7
          i32.const 16
          local.get 2
          i32.const 12
          i32.add
          call $fn_610
          local.set 5
          local.get 2
          i32.load offset=12
          br_if 1 (;@2;)
          local.get 5
          local.get 2
          i32.load offset=4
          local.tee 3
          i32.load16_u align=1
          local.tee 4
          i32.const 8
          i32.shl
          local.get 4
          i32.const 8
          i32.shr_u
          i32.or
          i32.store16
          local.get 3
          i32.load offset=2 align=1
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
          local.tee 4
          i32.const 10
          i32.lt_u
          br_if 0 (;@3;)
          local.get 4
          local.get 2
          i32.load offset=8
          local.tee 8
          i32.const 14
          i32.sub
          i32.gt_u
          br_if 0 (;@3;)
          local.get 5
          local.get 3
          local.get 4
          i32.add
          local.tee 6
          i32.store offset=4
          local.get 5
          local.get 6
          i32.load16_u align=1
          local.tee 6
          i32.const 8
          i32.shl
          local.get 6
          i32.const 8
          i32.shr_u
          i32.or
          local.tee 6
          i32.store16 offset=2
          local.get 4
          local.get 6
          i32.const 65535
          i32.and
          i32.const 12
          i32.mul
          i32.add
          i32.const 2
          i32.add
          local.get 8
          i32.gt_u
          br_if 0 (;@3;)
          local.get 5
          local.get 8
          i32.store offset=12
          local.get 5
          local.get 3
          i32.store offset=8
          local.get 0
          local.get 5
          i32.store offset=924
          local.get 0
          local.get 0
          i32.load offset=8
          i32.const 65536
          i32.or
          i32.store offset=8
          i32.const 0
          br 2 (;@1;)
        end
        local.get 2
        i32.const 8
        i32.store offset=12
      end
      local.get 1
      local.get 2
      i32.const 4
      i32.add
      call $fn_512
      local.get 5
      if  ;; label = @2
        local.get 7
        local.get 5
        local.get 7
        i32.load offset=8
        call_indirect (type 2)
      end
      local.get 0
      i32.const 0
      i32.store offset=924
      local.get 2
      i32.load offset=12
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10271
  ;; Public source: sfnt_get_name_id | third_party/externals/freetype/src/sfnt/sfnt.c | match: exact
  ;; Initial table slot: 1868
  (func $fn_10271 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 2
    i32.const -1
    i32.store
    local.get 3
    i32.const -1
    i32.store
    local.get 0
    i32.load16_u offset=358
    local.tee 6
    if  ;; label = @1
      local.get 0
      i32.load offset=372
      local.set 7
      i32.const 0
      local.set 0
      loop  ;; label = @2
        block  ;; label = @3
          local.get 7
          local.get 0
          i32.const 20
          i32.mul
          i32.add
          local.tee 4
          i32.load16_u offset=6
          local.get 1
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          i32.load16_u offset=8
          i32.eqz
          br_if 0 (;@3;)
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 4
                i32.load16_u
                i32.const 1
                i32.sub
                br_table 1 (;@5;) 3 (;@3;) 0 (;@6;) 3 (;@3;)
              end
              local.get 4
              i32.load16_u offset=2
              i32.const 1
              i32.gt_u
              br_if 2 (;@3;)
              local.get 2
              local.set 5
              local.get 4
              i32.load16_u offset=4
              i32.const 1033
              i32.eq
              br_if 1 (;@4;)
              local.get 2
              i32.load
              i32.const -1
              i32.eq
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
            local.get 4
            i32.load16_u offset=2
            br_if 1 (;@3;)
            local.get 3
            local.set 5
            local.get 4
            i32.load16_u offset=4
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.load
            i32.const -1
            i32.ne
            br_if 1 (;@3;)
          end
          local.get 5
          local.get 0
          i32.store
        end
        local.get 0
        i32.const 1
        i32.add
        local.tee 0
        local.get 6
        i32.ne
        br_if 0 (;@2;)
      end
    end
    i32.const 1
    local.set 0
    local.get 2
    i32.load
    i32.const 0
    i32.lt_s
    if (result i32)  ;; label = @1
      local.get 3
      i32.load
      i32.const 0
      i32.ge_s
    else
      i32.const 1
    end)
  ;; Function 10272
  ;; Public source: tt_name_ascii_from_utf16 | third_party/externals/freetype/src/sfnt/sfnt.c | match: exact
  ;; Initial table slot: 1786
  (func $fn_10272 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.load offset=16
    local.set 3
    local.get 1
    i32.const 1
    i32.const 0
    local.get 0
    i32.load16_u offset=8
    local.tee 5
    i32.const 1
    i32.shr_u
    local.tee 6
    i32.const 1
    i32.add
    i32.const 0
    local.get 4
    i32.const 12
    i32.add
    call $fn_276
    local.set 1
    local.get 4
    i32.load offset=12
    i32.eqz
    if  ;; label = @1
      i32.const 0
      local.set 0
      block  ;; label = @2
        local.get 5
        i32.const 2
        i32.lt_u
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 3
          i32.load8_u offset=1
          local.tee 2
          local.get 3
          i32.load8_u
          i32.const 8
          i32.shl
          i32.or
          local.tee 5
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          local.get 1
          i32.add
          i32.const 63
          local.get 2
          local.get 5
          i32.const 128
          i32.sub
          i32.const -96
          i32.lt_u
          select
          i32.store8
          local.get 3
          i32.const 2
          i32.add
          local.set 3
          local.get 0
          i32.const 1
          i32.add
          local.tee 0
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 6
        local.set 0
      end
      local.get 0
      local.get 1
      i32.add
      i32.const 0
      i32.store8
      local.get 1
      local.set 2
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 10273
  ;; Public source: tt_name_ascii_from_other | third_party/externals/freetype/src/sfnt/sfnt.c | match: exact
  ;; Initial table slot: 1785
  (func $fn_10273 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load offset=16
    local.set 4
    local.get 1
    i32.const 1
    i32.const 0
    local.get 0
    i32.load16_u offset=8
    local.tee 1
    i32.const 1
    i32.add
    i32.const 0
    local.get 3
    i32.const 12
    i32.add
    call $fn_276
    local.set 5
    local.get 3
    i32.load offset=12
    i32.eqz
    if  ;; label = @1
      i32.const 0
      local.set 0
      block  ;; label = @2
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 4
          i32.load8_s
          local.tee 2
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          local.get 5
          i32.add
          i32.const 63
          local.get 2
          local.get 2
          i32.const 32
          i32.lt_s
          select
          i32.store8
          local.get 4
          i32.const 1
          i32.add
          local.set 4
          local.get 0
          i32.const 1
          i32.add
          local.tee 0
          local.get 1
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 1
        local.set 0
      end
      local.get 0
      local.get 5
      i32.add
      i32.const 0
      i32.store8
      local.get 5
      local.set 2
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 10274
  ;; Public source: tt_face_colr_blend_layer | third_party/externals/freetype/src/sfnt/sfnt.c | match: exact
  ;; Initial table slot: 1865
  (func $fn_10274 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 14
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.load offset=88
        i32.eqz
        if  ;; label = @3
          local.get 2
          local.get 3
          i32.load offset=100
          i32.store offset=100
          local.get 2
          local.get 3
          i32.load offset=104
          i32.store offset=104
          local.get 2
          local.get 3
          i32.load offset=80
          local.tee 4
          i32.store offset=80
          local.get 3
          i32.load offset=76
          local.set 7
          local.get 2
          i32.const 7
          i32.store8 offset=94
          local.get 2
          local.get 7
          i32.store offset=76
          local.get 2
          i32.const 256
          i32.store16 offset=92
          local.get 2
          local.get 4
          i32.const 2
          i32.shl
          i32.store offset=84
          local.get 14
          local.get 2
          call $fn_3530
          local.tee 8
          i32.store offset=12
          local.get 8
          i32.eqz
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 3
        i32.load offset=104
        local.tee 4
        local.get 3
        i32.load offset=76
        i32.sub
        local.set 7
        local.get 2
        i32.load offset=104
        local.tee 5
        local.get 2
        i32.load offset=76
        i32.sub
        local.set 11
        local.get 3
        i32.load offset=100
        local.tee 9
        local.get 3
        i32.load offset=80
        i32.add
        local.set 6
        local.get 2
        i32.load offset=100
        local.tee 8
        local.get 2
        i32.load offset=80
        i32.add
        local.set 10
        block  ;; label = @3
          local.get 8
          local.get 9
          i32.gt_s
          br_if 0 (;@3;)
          local.get 6
          local.get 10
          i32.gt_s
          br_if 0 (;@3;)
          local.get 4
          local.get 5
          i32.gt_s
          br_if 0 (;@3;)
          local.get 7
          local.get 11
          i32.ge_s
          br_if 1 (;@2;)
        end
        local.get 0
        i32.load offset=100
        local.get 10
        local.get 6
        local.get 6
        local.get 10
        i32.lt_s
        select
        local.get 8
        local.get 9
        local.get 8
        local.get 9
        i32.lt_s
        select
        local.tee 10
        i32.sub
        local.tee 13
        i32.const 2
        i32.shl
        local.tee 9
        i32.const 0
        local.get 5
        local.get 4
        local.get 4
        local.get 5
        i32.lt_s
        select
        local.tee 12
        local.get 11
        local.get 7
        local.get 7
        local.get 11
        i32.gt_s
        select
        i32.sub
        local.tee 11
        i32.const 0
        local.get 14
        i32.const 12
        i32.add
        call $fn_365
        local.set 7
        local.get 14
        i32.load offset=12
        local.tee 8
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=76
        if  ;; label = @3
          local.get 7
          local.get 12
          local.get 2
          i32.load offset=104
          i32.sub
          local.get 9
          i32.mul
          i32.add
          local.get 2
          i32.load offset=100
          local.get 10
          i32.sub
          i32.const 2
          i32.shl
          i32.add
          local.set 4
          local.get 2
          i32.load offset=88
          local.set 5
          i32.const 0
          local.set 6
          loop  ;; label = @4
            local.get 2
            i32.load offset=80
            i32.const 2
            i32.shl
            local.tee 8
            if  ;; label = @5
              local.get 4
              local.get 5
              local.get 8
              memory.copy
            end
            local.get 4
            local.get 9
            i32.add
            local.set 4
            local.get 5
            local.get 2
            i32.load offset=84
            i32.add
            local.set 5
            local.get 6
            i32.const 1
            i32.add
            local.tee 6
            local.get 2
            i32.load offset=76
            i32.lt_u
            br_if 0 (;@4;)
          end
        end
        local.get 2
        local.get 7
        call $fn_5719
        local.get 2
        local.get 10
        i32.store offset=100
        local.get 2
        local.get 12
        i32.store offset=104
        local.get 2
        local.get 13
        i32.store offset=80
        local.get 2
        local.get 9
        i32.store offset=84
        local.get 2
        local.get 11
        i32.store offset=76
        local.get 2
        i32.load offset=156
        local.tee 4
        local.get 4
        i32.load offset=4
        i32.const 1
        i32.or
        i32.store offset=4
        local.get 2
        i32.const 1651078259
        i32.store offset=72
      end
      block (result i32)  ;; label = @2
        local.get 1
        i32.const 65535
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.load8_u offset=720
          if  ;; label = @4
            local.get 0
            i32.load8_u offset=724
            local.set 7
            local.get 0
            i32.load8_u offset=723
            local.set 5
            local.get 0
            i32.load8_u offset=722
            local.set 6
            local.get 0
            i32.load8_u offset=721
            br 2 (;@2;)
          end
          local.get 0
          i32.load offset=700
          local.tee 1
          if  ;; label = @4
            i32.const 255
            local.set 7
            i32.const 255
            local.set 5
            i32.const 255
            local.set 6
            i32.const 255
            local.get 1
            local.get 0
            i32.load16_u offset=712
            i32.const 1
            i32.shl
            i32.add
            i32.load8_u
            i32.const 2
            i32.and
            br_if 2 (;@2;)
            drop
          end
          i32.const 0
          local.set 5
          i32.const 255
          local.set 7
          i32.const 0
          local.set 6
          i32.const 0
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=716
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.tee 0
        i32.load8_u offset=3
        local.set 7
        local.get 0
        i32.load8_u offset=2
        local.set 5
        local.get 0
        i32.load8_u offset=1
        local.set 6
        local.get 0
        i32.load8_u
      end
      local.set 4
      local.get 2
      i32.load offset=88
      local.get 2
      i32.load offset=84
      local.tee 1
      local.get 2
      i32.load offset=104
      local.get 3
      i32.load offset=104
      i32.sub
      i32.mul
      i32.add
      local.get 3
      i32.load offset=100
      local.get 2
      i32.load offset=100
      i32.sub
      i32.const 2
      i32.shl
      i32.add
      local.set 0
      local.get 3
      i32.load offset=88
      local.set 10
      i32.const 18
      local.set 8
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.load8_u offset=94
          i32.const 1
          i32.sub
          br_table 1 (;@2;) 0 (;@3;) 2 (;@1;)
        end
        local.get 3
        i32.load offset=76
        local.tee 11
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 8
          br 2 (;@1;)
        end
        i32.const 0
        local.set 12
        local.get 3
        i32.load offset=80
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 8
          br 2 (;@1;)
        end
        local.get 5
        i32.const 255
        i32.and
        local.set 9
        local.get 6
        i32.const 255
        i32.and
        local.set 13
        local.get 4
        i32.const 255
        i32.and
        local.set 15
        i32.const 1
        local.set 5
        loop  ;; label = @3
          i32.const 0
          local.set 8
          i32.const 0
          local.set 6
          i32.const 0
          local.set 4
          local.get 5
          if  ;; label = @4
            loop  ;; label = @5
              local.get 0
              local.get 6
              i32.const 2
              i32.shl
              i32.add
              local.tee 1
              i32.const 255
              local.get 6
              local.get 10
              i32.add
              i32.load8_u
              local.get 7
              i32.mul
              i32.const 255
              i32.div_u
              local.tee 4
              i32.sub
              local.tee 5
              local.get 1
              i32.load8_u offset=3
              i32.mul
              i32.const 255
              i32.div_u
              local.get 4
              i32.add
              i32.store8 offset=3
              local.get 1
              local.get 5
              local.get 1
              i32.load8_u offset=2
              i32.mul
              i32.const 255
              i32.div_u
              local.get 4
              local.get 9
              i32.mul
              i32.const 65535
              i32.and
              i32.const 255
              i32.div_u
              i32.add
              i32.store8 offset=2
              local.get 1
              local.get 5
              local.get 1
              i32.load8_u offset=1
              i32.mul
              i32.const 255
              i32.div_u
              local.get 4
              local.get 13
              i32.mul
              i32.const 65535
              i32.and
              i32.const 255
              i32.div_u
              i32.add
              i32.store8 offset=1
              local.get 1
              local.get 5
              local.get 1
              i32.load8_u
              i32.mul
              i32.const 255
              i32.div_u
              local.get 4
              local.get 15
              i32.mul
              i32.const 65535
              i32.and
              i32.const 255
              i32.div_u
              i32.add
              i32.store8
              local.get 6
              i32.const 1
              i32.add
              local.tee 6
              local.get 3
              i32.load offset=80
              local.tee 4
              i32.lt_u
              br_if 0 (;@5;)
            end
            local.get 3
            i32.load offset=76
            local.set 11
            local.get 2
            i32.load offset=84
            local.set 1
          end
          local.get 0
          local.get 1
          i32.add
          local.set 0
          local.get 10
          local.get 3
          i32.load offset=84
          i32.add
          local.set 10
          local.get 4
          local.set 5
          local.get 12
          i32.const 1
          i32.add
          local.tee 12
          local.get 11
          i32.lt_u
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 7
      local.tee 9
      local.get 5
      i32.const 255
      i32.and
      i32.mul
      i32.const 255
      i32.div_u
      local.set 15
      local.get 3
      i32.load offset=76
      local.tee 13
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 8
        br 1 (;@1;)
      end
      local.get 4
      i32.const 255
      i32.and
      local.get 9
      i32.mul
      i32.const 255
      i32.div_u
      local.set 16
      i32.const 0
      local.set 12
      local.get 3
      i32.load offset=80
      local.tee 4
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 8
        br 1 (;@1;)
      end
      local.get 6
      i32.const 255
      i32.and
      local.get 9
      i32.mul
      i32.const 255
      i32.div_u
      local.set 17
      local.get 9
      i32.const 255
      i32.xor
      local.set 6
      i32.const 1
      local.set 11
      loop  ;; label = @2
        i32.const 0
        local.set 8
        i32.const 0
        local.set 5
        i32.const 0
        local.set 7
        local.get 11
        if  ;; label = @3
          loop  ;; label = @4
            local.get 10
            local.get 5
            i32.const 3
            i32.shr_u
            i32.add
            i32.load8_u
            local.get 5
            i32.const 7
            i32.and
            i32.shl
            i32.const 128
            i32.and
            if  ;; label = @5
              local.get 0
              local.get 5
              i32.const 2
              i32.shl
              i32.add
              local.tee 1
              local.get 9
              local.get 6
              local.get 1
              i32.load8_u offset=3
              i32.mul
              i32.const 255
              i32.div_u
              i32.add
              i32.store8 offset=3
              local.get 1
              local.get 6
              local.get 1
              i32.load8_u offset=2
              i32.mul
              i32.const 255
              i32.div_u
              local.get 15
              i32.add
              i32.store8 offset=2
              local.get 1
              local.get 6
              local.get 1
              i32.load8_u offset=1
              i32.mul
              i32.const 255
              i32.div_u
              local.get 17
              i32.add
              i32.store8 offset=1
              local.get 1
              local.get 6
              local.get 1
              i32.load8_u
              i32.mul
              i32.const 255
              i32.div_u
              local.get 16
              i32.add
              i32.store8
              local.get 3
              i32.load offset=80
              local.set 4
            end
            local.get 5
            i32.const 1
            i32.add
            local.tee 5
            local.get 4
            i32.lt_u
            br_if 0 (;@4;)
          end
          local.get 3
          i32.load offset=76
          local.set 13
          local.get 4
          local.set 7
          local.get 2
          i32.load offset=84
          local.set 1
        end
        local.get 0
        local.get 1
        i32.add
        local.set 0
        local.get 10
        local.get 3
        i32.load offset=84
        i32.add
        local.set 10
        local.get 7
        local.set 11
        local.get 12
        i32.const 1
        i32.add
        local.tee 12
        local.get 13
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 14
    i32.const 16
    i32.add
    global.set 0
    local.get 8)
  ;; Function 10275
  ;; Initial table slot: 1864
  (func $fn_10275 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 v128 i64 i64 i64 i64 i64 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=920
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.load offset=20
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.load offset=80
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=4
        if  ;; label = @3
          local.get 2
          i32.const 12
          i32.store
          local.get 1
          i32.load
          local.set 1
          local.get 2
          i32.const 0
          i32.store8 offset=8
          local.get 2
          local.get 1
          i32.store offset=4
          local.get 0
          i32.load offset=88
          local.tee 1
          i32.load offset=16
          local.set 4
          local.get 5
          i64.const 0
          i64.store offset=4 align=4
          local.get 5
          local.get 4
          i32.const 32
          i32.add
          i32.const 6
          i32.shr_s
          local.tee 4
          i32.store
          local.get 5
          local.get 1
          i32.load offset=20
          i32.const 32
          i32.add
          i32.const 6
          i32.shr_s
          local.tee 6
          i32.store offset=12
          i32.const 0
          local.set 3
          local.get 2
          local.get 0
          i32.load offset=128
          local.tee 1
          i32.load8_u offset=24
          i32.const 1
          i32.and
          if (result i32)  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 5
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i64.load32_s offset=4
              local.set 11
              local.get 1
              i64.load32_s
              local.set 16
              local.get 5
              local.get 1
              i64.load32_s offset=12
              local.tee 12
              local.get 5
              i64.load32_s offset=12
              local.tee 13
              i64.mul
              local.tee 14
              local.get 14
              i64.const 63
              i64.shr_s
              i64.add
              i64.const 32768
              i64.add
              i64.const 16
              i64.shr_u
              i32.wrap_i64
              local.get 1
              i64.load32_s offset=8
              local.tee 14
              local.get 5
              i64.load32_s offset=4
              local.tee 17
              i64.mul
              local.tee 15
              local.get 15
              i64.const 63
              i64.shr_s
              i64.add
              i64.const 32768
              i64.add
              i64.const 16
              i64.shr_u
              i32.wrap_i64
              i32.add
              i32.store offset=12
              local.get 5
              local.get 12
              local.get 5
              i64.load32_s offset=8
              local.tee 15
              i64.mul
              local.tee 12
              local.get 12
              i64.const 63
              i64.shr_s
              i64.add
              i64.const 32768
              i64.add
              i64.const 16
              i64.shr_u
              i32.wrap_i64
              local.get 14
              local.get 5
              i64.load32_s
              local.tee 12
              i64.mul
              local.tee 14
              local.get 14
              i64.const 63
              i64.shr_s
              i64.add
              i64.const 32768
              i64.add
              i64.const 16
              i64.shr_u
              i32.wrap_i64
              i32.add
              i32.store offset=8
              local.get 5
              local.get 11
              local.get 13
              i64.mul
              local.tee 13
              local.get 13
              i64.const 63
              i64.shr_s
              i64.add
              i64.const 32768
              i64.add
              i64.const 16
              i64.shr_u
              i32.wrap_i64
              local.get 16
              local.get 17
              i64.mul
              local.tee 13
              local.get 13
              i64.const 63
              i64.shr_s
              i64.add
              i64.const 32768
              i64.add
              i64.const 16
              i64.shr_u
              i32.wrap_i64
              i32.add
              i32.store offset=4
              local.get 5
              local.get 11
              local.get 15
              i64.mul
              local.tee 11
              local.get 11
              i64.const 63
              i64.shr_s
              i64.add
              i64.const 32768
              i64.add
              i64.const 16
              i64.shr_u
              i32.wrap_i64
              local.get 12
              local.get 16
              i64.mul
              local.tee 11
              local.get 11
              i64.const 63
              i64.shr_s
              i64.add
              i64.const 32768
              i64.add
              i64.const 16
              i64.shr_u
              i32.wrap_i64
              i32.add
              i32.store
            end
            local.get 5
            i32.load offset=8
            local.set 8
            local.get 5
            i32.load offset=4
            local.set 3
            local.get 5
            i32.load
            local.set 4
            local.get 5
            i32.load offset=12
          else
            local.get 6
          end
          i32.store offset=28
          local.get 2
          local.get 8
          i32.store offset=24
          local.get 2
          local.get 3
          i32.store offset=16
          local.get 2
          local.get 4
          i32.store offset=12
          local.get 0
          i32.load offset=128
          local.tee 1
          i32.load8_u offset=24
          i32.const 2
          i32.and
          if  ;; label = @4
            local.get 2
            local.get 1
            i32.load offset=16
            i32.const 10
            i32.shl
            i32.store offset=20
            local.get 2
            local.get 0
            i32.load offset=128
            i32.load offset=20
            i32.const 10
            i32.shl
            i32.store offset=32
            br 2 (;@2;)
          end
          local.get 2
          i32.const 0
          i32.store offset=32
          local.get 2
          i32.const 0
          i32.store offset=20
          br 1 (;@2;)
        end
        local.get 1
        i32.load
        local.set 1
        local.get 5
        i32.const 0
        i32.store offset=24
        local.get 5
        i64.const 0
        i64.store offset=16
        local.get 5
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        local.get 4
        i32.load offset=36
        i32.lt_u
        br_if 1 (;@1;)
        local.get 1
        local.get 3
        local.get 4
        i32.load offset=84
        i32.add
        local.tee 7
        i32.const 2
        i32.sub
        local.tee 9
        i32.gt_u
        br_if 1 (;@1;)
        local.get 5
        local.get 1
        i32.const 1
        i32.add
        local.tee 3
        i32.store offset=28
        local.get 2
        local.get 1
        i32.load8_u
        local.tee 6
        i32.store
        local.get 6
        i32.const 33
        i32.gt_u
        br_if 1 (;@1;)
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 6
                i32.const 1
                i32.sub
                br_table 0 (;@6;) 1 (;@5;) 1 (;@5;) 3 (;@3;) 3 (;@3;) 3 (;@3;) 3 (;@3;) 3 (;@3;) 3 (;@3;) 3 (;@3;) 2 (;@4;) 3 (;@3;)
              end
              local.get 3
              local.get 7
              i32.const 5
              i32.sub
              i32.gt_u
              br_if 4 (;@1;)
              local.get 4
              i32.load offset=24
              local.tee 6
              local.get 3
              i32.load8_u
              local.tee 3
              i32.lt_u
              br_if 4 (;@1;)
              local.get 6
              local.get 1
              i32.load offset=2 align=1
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
              local.get 3
              i32.add
              i32.lt_u
              br_if 4 (;@1;)
              local.get 2
              i32.const 0
              i32.store offset=8
              local.get 2
              local.get 3
              i32.store offset=4
              local.get 2
              local.get 4
              i32.load offset=28
              local.get 0
              i32.const 2
              i32.shl
              i32.add
              i32.const 4
              i32.add
              i32.store offset=12
              br 3 (;@2;)
            end
            local.get 3
            local.get 7
            i32.const 4
            i32.sub
            i32.gt_u
            br_if 3 (;@1;)
            local.get 2
            local.get 1
            i32.load16_u offset=1 align=1
            local.tee 3
            i32.const 8
            i32.shl
            local.get 3
            i32.const 8
            i32.shr_u
            i32.or
            i32.store16 offset=4
            local.get 2
            local.get 1
            i32.load16_u offset=3 align=1
            local.tee 3
            i32.const 8
            i32.shl
            local.get 3
            i32.const 8
            i32.shr_u
            i32.or
            i32.store16 offset=6
            local.get 6
            i32.const 3
            i32.eq
            if  ;; label = @5
              local.get 1
              i32.const 5
              i32.add
              local.tee 3
              local.get 4
              i32.load offset=36
              i32.lt_u
              br_if 4 (;@1;)
              local.get 3
              local.get 4
              i32.load offset=80
              local.get 4
              i32.load offset=84
              i32.add
              i32.const 4
              i32.sub
              i32.gt_u
              br_if 4 (;@1;)
              local.get 0
              local.get 4
              local.get 1
              i32.load offset=5 align=1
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
              i32.const 1
              local.get 5
              call $fn_866
              local.get 2
              local.get 2
              i32.load16_u offset=6
              local.get 5
              i32.load16_u
              i32.add
              i32.store16 offset=6
            end
            local.get 2
            i32.const 2
            i32.store
            br 2 (;@2;)
          end
          local.get 3
          local.get 9
          i32.gt_u
          br_if 2 (;@1;)
          local.get 2
          local.get 1
          i32.load8_u offset=2
          local.get 1
          i32.load8_u offset=1
          i32.const 8
          i32.shl
          i32.or
          i32.store offset=4
          br 1 (;@2;)
        end
        local.get 4
        local.get 1
        local.get 5
        i32.const 28
        i32.add
        local.get 5
        i32.const 24
        i32.add
        call $fn_3458
        i32.eqz
        br_if 1 (;@1;)
        i32.const 0
        local.set 3
        block  ;; label = @3
          local.get 2
          i32.load
          local.tee 6
          i32.const 4
          i32.ne
          if  ;; label = @4
            i32.const 1
            local.set 3
            local.get 6
            i32.const 5
            i32.ne
            br_if 1 (;@3;)
          end
          local.get 4
          local.get 5
          i32.load offset=24
          local.get 2
          i32.const 4
          i32.add
          local.get 3
          call $fn_3457
          i32.eqz
          br_if 2 (;@1;)
          local.get 5
          i32.load offset=28
          local.tee 1
          local.get 4
          i32.load offset=36
          i32.lt_u
          br_if 2 (;@1;)
          local.get 1
          local.get 4
          i32.load offset=80
          local.get 4
          i32.load offset=84
          i32.add
          i32.const 12
          i32.sub
          i32.gt_u
          br_if 2 (;@1;)
          local.get 2
          local.get 1
          i32.load16_u align=1
          local.tee 3
          i32.const 24
          i32.shl
          local.get 3
          i32.const 8
          i32.shl
          i32.const 16711680
          i32.and
          i32.or
          i32.store offset=24
          local.get 2
          local.get 1
          i32.load16_u offset=2 align=1
          local.tee 3
          i32.const 24
          i32.shl
          local.get 3
          i32.const 8
          i32.shl
          i32.const 16711680
          i32.and
          i32.or
          i32.store offset=28
          local.get 2
          local.get 1
          i32.load16_u offset=4 align=1
          local.tee 3
          i32.const 24
          i32.shl
          local.get 3
          i32.const 8
          i32.shl
          i32.const 16711680
          i32.and
          i32.or
          i32.store offset=32
          local.get 2
          local.get 1
          i32.load16_u offset=6 align=1
          local.tee 3
          i32.const 24
          i32.shl
          local.get 3
          i32.const 8
          i32.shl
          i32.const 16711680
          i32.and
          i32.or
          i32.store offset=36
          local.get 2
          local.get 1
          i32.load16_u offset=8 align=1
          local.tee 3
          i32.const 24
          i32.shl
          local.get 3
          i32.const 8
          i32.shl
          i32.const 16711680
          i32.and
          i32.or
          i32.store offset=40
          local.get 2
          local.get 1
          i32.load16_u offset=10 align=1
          local.tee 3
          i32.const 24
          i32.shl
          local.get 3
          i32.const 8
          i32.shl
          i32.const 16711680
          i32.and
          i32.or
          i32.store offset=44
          local.get 6
          i32.const 4
          i32.ne
          if  ;; label = @4
            local.get 1
            i32.const 12
            i32.add
            local.tee 3
            local.get 4
            i32.load offset=36
            i32.lt_u
            br_if 3 (;@1;)
            local.get 3
            local.get 4
            i32.load offset=80
            local.get 4
            i32.load offset=84
            i32.add
            i32.const 4
            i32.sub
            i32.gt_u
            br_if 3 (;@1;)
            local.get 0
            local.get 4
            local.get 1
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
            i32.const 6
            local.get 5
            call $fn_866
            local.get 2
            local.get 2
            v128.load offset=24 align=4
            local.get 5
            v128.load
            i32.const 16
            i32x4.shl
            i32x4.add
            v128.store offset=24 align=4
            local.get 2
            local.get 2
            i32.load offset=40
            local.get 5
            i32.load offset=16
            i32.const 16
            i32.shl
            i32.add
            i32.store offset=40
            local.get 2
            local.get 2
            i32.load offset=44
            local.get 5
            i32.load offset=20
            i32.const 16
            i32.shl
            i32.add
            i32.store offset=44
          end
          local.get 2
          i32.const 4
          i32.store
          br 1 (;@2;)
        end
        i32.const 0
        local.set 3
        block  ;; label = @3
          local.get 6
          i32.const 6
          i32.ne
          if  ;; label = @4
            i32.const 1
            local.set 3
            local.get 6
            i32.const 7
            i32.ne
            br_if 1 (;@3;)
          end
          local.get 4
          local.get 5
          i32.load offset=24
          local.get 2
          i32.const 4
          i32.add
          local.get 3
          call $fn_3457
          i32.eqz
          br_if 2 (;@1;)
          local.get 5
          i32.load offset=28
          local.tee 1
          local.get 4
          i32.load offset=36
          i32.lt_u
          br_if 2 (;@1;)
          local.get 1
          local.get 4
          i32.load offset=80
          local.get 4
          i32.load offset=84
          i32.add
          i32.const 12
          i32.sub
          i32.gt_u
          br_if 2 (;@1;)
          local.get 2
          local.get 1
          i32.load16_u align=1
          local.tee 3
          i32.const 24
          i32.shl
          local.get 3
          i32.const 8
          i32.shl
          i32.const 16711680
          i32.and
          i32.or
          i32.store offset=24
          local.get 2
          local.get 1
          i32.load16_u offset=2 align=1
          local.tee 3
          i32.const 24
          i32.shl
          local.get 3
          i32.const 8
          i32.shl
          i32.const 16711680
          i32.and
          i32.or
          i32.store offset=28
          local.get 2
          i32.const 2147483647
          local.get 1
          i32.load16_u offset=4 align=1
          local.tee 3
          i32.const 24
          i32.shl
          local.get 3
          i32.const 8
          i32.shl
          i32.const 16711680
          i32.and
          i32.or
          local.tee 3
          local.get 3
          i32.const 2147483647
          i32.ge_u
          select
          i32.store offset=32
          local.get 2
          local.get 1
          i32.load16_u offset=6 align=1
          local.tee 3
          i32.const 24
          i32.shl
          local.get 3
          i32.const 8
          i32.shl
          i32.const 16711680
          i32.and
          i32.or
          i32.store offset=36
          local.get 2
          local.get 1
          i32.load16_u offset=8 align=1
          local.tee 3
          i32.const 24
          i32.shl
          local.get 3
          i32.const 8
          i32.shl
          i32.const 16711680
          i32.and
          i32.or
          i32.store offset=40
          local.get 2
          i32.const 2147483647
          local.get 1
          i32.load16_u offset=10 align=1
          local.tee 3
          i32.const 24
          i32.shl
          local.get 3
          i32.const 8
          i32.shl
          i32.const 16711680
          i32.and
          i32.or
          local.tee 3
          local.get 3
          i32.const 2147483647
          i32.ge_u
          select
          i32.store offset=44
          local.get 6
          i32.const 6
          i32.ne
          if  ;; label = @4
            local.get 1
            i32.const 12
            i32.add
            local.tee 3
            local.get 4
            i32.load offset=36
            i32.lt_u
            br_if 3 (;@1;)
            local.get 3
            local.get 4
            i32.load offset=80
            local.get 4
            i32.load offset=84
            i32.add
            i32.const 4
            i32.sub
            i32.gt_u
            br_if 3 (;@1;)
            local.get 0
            local.get 4
            local.get 1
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
            i32.const 6
            local.get 5
            call $fn_866
            local.get 2
            local.get 2
            v128.load offset=24 align=4
            local.get 5
            v128.load
            i32.const 16
            i32x4.shl
            i32x4.add
            v128.store offset=24 align=4
            local.get 2
            local.get 2
            i32.load offset=40
            local.get 5
            i32.load offset=16
            i32.const 16
            i32.shl
            i32.add
            i32.store offset=40
            local.get 2
            local.get 2
            i32.load offset=44
            local.get 5
            i32.load offset=20
            i32.const 16
            i32.shl
            i32.add
            i32.store offset=44
          end
          local.get 2
          i32.const 6
          i32.store
          br 1 (;@2;)
        end
        i32.const 0
        local.set 3
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 6
                  i32.const 8
                  i32.eq
                  br_if 0 (;@7;)
                  i32.const 1
                  local.set 3
                  local.get 6
                  i32.const 9
                  i32.sub
                  br_table 0 (;@7;) 1 (;@6;) 4 (;@3;) 2 (;@5;) 2 (;@5;) 3 (;@4;) 3 (;@4;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 1 (;@6;) 4 (;@3;)
                end
                local.get 4
                local.get 5
                i32.load offset=24
                local.get 2
                i32.const 4
                i32.add
                local.get 3
                call $fn_3457
                i32.eqz
                br_if 5 (;@1;)
                local.get 5
                i32.load offset=28
                local.tee 1
                local.get 4
                i32.load offset=36
                i32.lt_u
                br_if 5 (;@1;)
                local.get 1
                local.get 4
                i32.load offset=80
                local.get 4
                i32.load offset=84
                i32.add
                i32.const 8
                i32.sub
                i32.gt_u
                br_if 5 (;@1;)
                local.get 2
                local.get 1
                i32.load16_u align=1
                local.tee 3
                i32.const 24
                i32.shl
                local.get 3
                i32.const 8
                i32.shl
                i32.const 16711680
                i32.and
                i32.or
                i32.store offset=24
                local.get 2
                local.get 1
                i32.load16_u offset=2 align=1
                local.tee 3
                i32.const 24
                i32.shl
                local.get 3
                i32.const 8
                i32.shl
                i32.const 16711680
                i32.and
                i32.or
                i32.store offset=28
                local.get 2
                local.get 1
                i32.load16_u offset=4 align=1
                local.tee 3
                i32.const 8
                i32.shl
                local.get 3
                i32.const 8
                i32.shr_u
                i32.or
                i32.extend16_s
                i32.const 2
                i32.shl
                i32.store offset=32
                local.get 2
                local.get 1
                i32.load16_u offset=6 align=1
                local.tee 3
                i32.const 8
                i32.shl
                local.get 3
                i32.const 8
                i32.shr_u
                i32.or
                i32.extend16_s
                i32.const 2
                i32.shl
                i32.store offset=36
                local.get 6
                i32.const 8
                i32.ne
                if  ;; label = @7
                  local.get 1
                  i32.const 8
                  i32.add
                  local.tee 3
                  local.get 4
                  i32.load offset=36
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 3
                  local.get 4
                  i32.load offset=80
                  local.get 4
                  i32.load offset=84
                  i32.add
                  i32.const 4
                  i32.sub
                  i32.gt_u
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 4
                  local.get 1
                  i32.load offset=8 align=1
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
                  i32.const 4
                  local.get 5
                  call $fn_866
                  local.get 2
                  local.get 2
                  v128.load offset=24 align=4
                  local.get 5
                  v128.load
                  local.tee 10
                  i32x4.extract_lane 0
                  i32.const 16
                  i32.shl
                  i32x4.splat
                  local.get 10
                  i32x4.extract_lane 1
                  i32.const 16
                  i32.shl
                  i32x4.replace_lane 1
                  local.get 10
                  i32x4.extract_lane 2
                  i32.const 2
                  i32.shl
                  i32x4.replace_lane 2
                  local.get 10
                  i32x4.extract_lane 3
                  i32.const 2
                  i32.shl
                  i32x4.replace_lane 3
                  i32x4.add
                  v128.store offset=24 align=4
                end
                local.get 2
                i32.const 8
                i32.store
                br 4 (;@2;)
              end
              local.get 5
              i32.load offset=28
              local.tee 0
              local.get 4
              i32.load offset=36
              i32.lt_u
              br_if 4 (;@1;)
              local.get 0
              local.get 4
              i32.load offset=80
              local.get 4
              i32.load offset=84
              i32.add
              i32.const -3
              i32.const -2
              local.get 6
              i32.const 33
              i32.eq
              local.tee 3
              select
              i32.add
              i32.gt_u
              br_if 4 (;@1;)
              local.get 5
              i32.load offset=24
              local.set 1
              local.get 2
              i32.const 0
              i32.store8 offset=8
              local.get 2
              local.get 1
              i32.store offset=4
              local.get 0
              i32.load8_u offset=1
              local.set 1
              local.get 0
              i32.load8_u
              local.set 4
              block (result i32)  ;; label = @6
                local.get 3
                if  ;; label = @7
                  local.get 0
                  i32.load8_u offset=2
                  local.get 1
                  i32.const 8
                  i32.shl
                  local.get 4
                  i32.const 16
                  i32.shl
                  i32.or
                  i32.or
                  br 1 (;@6;)
                end
                local.get 4
                i32.const 8
                i32.shl
                local.get 1
                i32.or
              end
              local.set 0
              local.get 2
              i32.const 10
              i32.store
              local.get 2
              local.get 0
              i32.store offset=12
              br 3 (;@2;)
            end
            local.get 5
            i32.load offset=24
            local.set 3
            local.get 2
            i32.const 0
            i32.store8 offset=8
            local.get 2
            local.get 3
            i32.store offset=4
            local.get 4
            local.get 1
            local.get 5
            i32.const 28
            i32.add
            local.get 5
            i32.const 24
            i32.add
            call $fn_3458
            i32.eqz
            br_if 3 (;@1;)
            local.get 5
            i32.load offset=24
            local.tee 1
            local.get 4
            i32.load offset=36
            i32.lt_u
            br_if 3 (;@1;)
            local.get 1
            local.get 4
            i32.load offset=80
            local.get 4
            i32.load offset=84
            i32.add
            i32.const 24
            i32.sub
            i32.gt_u
            br_if 3 (;@1;)
            local.get 2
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
            i32.store offset=12
            local.get 2
            local.get 1
            i32.load offset=4 align=1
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
            i32.store offset=24
            local.get 2
            local.get 1
            i32.load offset=8 align=1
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
            i32.store offset=16
            local.get 2
            local.get 1
            i32.load offset=12 align=1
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
            i32.store offset=28
            local.get 2
            local.get 1
            i32.load offset=16 align=1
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
            i32.store offset=20
            local.get 2
            local.get 1
            i32.load offset=20 align=1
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
            i32.store offset=32
            local.get 2
            i32.load
            i32.const 13
            i32.eq
            if  ;; label = @5
              local.get 1
              i32.const 24
              i32.add
              local.tee 3
              local.get 4
              i32.load offset=36
              i32.lt_u
              br_if 4 (;@1;)
              local.get 3
              local.get 4
              i32.load offset=80
              local.get 4
              i32.load offset=84
              i32.add
              i32.const 4
              i32.sub
              i32.gt_u
              br_if 4 (;@1;)
              local.get 0
              local.get 4
              local.get 1
              i32.load offset=24 align=1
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
              i32.const 6
              local.get 5
              call $fn_866
              local.get 5
              i32.load offset=8
              local.set 0
              local.get 2
              local.get 2
              i32.load offset=28
              local.get 5
              i32.load offset=12
              i32.add
              i32.store offset=28
              local.get 2
              local.get 2
              v128.load offset=12 align=4
              local.get 5
              i32.const 16
              i32.add
              local.get 5
              v128.load
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              i8x16.shuffle 0 1 2 3 4 5 6 7 0 1 2 3 4 5 6 7
              local.get 0
              i32x4.replace_lane 1
              v128.load32_lane 2
              i32x4.add
              v128.store offset=12 align=4
              local.get 2
              local.get 2
              i32.load offset=32
              local.get 5
              i32.load offset=20
              i32.add
              i32.store offset=32
            end
            local.get 2
            i32.const 12
            i32.store
            br 2 (;@2;)
          end
          local.get 5
          i32.load offset=24
          local.set 1
          local.get 2
          i32.const 0
          i32.store8 offset=8
          local.get 2
          local.get 1
          i32.store offset=4
          local.get 5
          i32.load offset=28
          local.tee 1
          local.get 4
          i32.load offset=36
          i32.lt_u
          br_if 2 (;@1;)
          local.get 1
          local.get 4
          i32.load offset=80
          local.get 4
          i32.load offset=84
          i32.add
          i32.const 4
          i32.sub
          i32.gt_u
          br_if 2 (;@1;)
          local.get 2
          local.get 1
          i32.load16_u align=1
          local.tee 3
          i32.const 24
          i32.shl
          local.get 3
          i32.const 8
          i32.shl
          i32.const 16711680
          i32.and
          i32.or
          i32.store offset=12
          local.get 2
          local.get 1
          i32.load16_u offset=2 align=1
          local.tee 3
          i32.const 24
          i32.shl
          local.get 3
          i32.const 8
          i32.shl
          i32.const 16711680
          i32.and
          i32.or
          i32.store offset=16
          local.get 6
          i32.const 15
          i32.eq
          if  ;; label = @4
            local.get 1
            i32.const 4
            i32.add
            local.tee 3
            local.get 4
            i32.load offset=36
            i32.lt_u
            br_if 3 (;@1;)
            local.get 3
            local.get 4
            i32.load offset=80
            local.get 4
            i32.load offset=84
            i32.add
            i32.const 4
            i32.sub
            i32.gt_u
            br_if 3 (;@1;)
            local.get 0
            local.get 4
            local.get 1
            i32.load offset=4 align=1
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
            i32.const 2
            local.get 5
            call $fn_866
            local.get 2
            local.get 2
            i32.load offset=12
            local.get 5
            i32.load
            i32.const 16
            i32.shl
            i32.add
            i32.store offset=12
            local.get 2
            local.get 2
            i32.load offset=16
            local.get 5
            i32.load offset=4
            i32.const 16
            i32.shl
            i32.add
            i32.store offset=16
          end
          local.get 2
          i32.const 14
          i32.store
          br 1 (;@2;)
        end
        local.get 6
        i32.const -8
        i32.and
        i32.const 16
        i32.eq
        if  ;; label = @3
          local.get 5
          i32.load offset=24
          local.set 1
          local.get 2
          i32.const 0
          i32.store8 offset=8
          local.get 2
          local.get 1
          i32.store offset=4
          local.get 5
          i32.load offset=28
          local.tee 1
          local.get 4
          i32.load offset=36
          i32.lt_u
          br_if 2 (;@1;)
          local.get 1
          local.get 4
          i32.load offset=80
          local.get 4
          i32.load offset=84
          i32.add
          i32.const 2
          i32.sub
          i32.gt_u
          br_if 2 (;@1;)
          local.get 2
          local.get 1
          i32.load16_u align=1
          local.tee 3
          i32.const 8
          i32.shl
          local.get 3
          i32.const 8
          i32.shr_u
          i32.or
          i32.extend16_s
          i32.const 2
          i32.shl
          local.tee 7
          i32.store offset=12
          local.get 1
          i32.const 2
          i32.add
          local.set 3
          local.get 2
          local.get 6
          i32.const 20
          i32.and
          i32.const 16
          i32.eq
          if (result i32)  ;; label = @4
            local.get 3
            local.get 4
            i32.load offset=36
            i32.lt_u
            br_if 3 (;@1;)
            local.get 3
            local.get 4
            i32.load offset=80
            local.get 4
            i32.load offset=84
            i32.add
            i32.const 2
            i32.sub
            i32.gt_u
            br_if 3 (;@1;)
            local.get 1
            i32.const 4
            i32.add
            local.set 3
            local.get 1
            i32.load16_u offset=2 align=1
            local.tee 1
            i32.const 8
            i32.shl
            local.get 1
            i32.const 8
            i32.shr_u
            i32.or
            i32.extend16_s
            i32.const 2
            i32.shl
          else
            local.get 7
          end
          i32.store offset=16
          block  ;; label = @4
            block  ;; label = @5
              local.get 6
              i32.const 23
              i32.gt_u
              br_if 0 (;@5;)
              i32.const 1
              local.get 6
              i32.shl
              i32.const 13369344
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              local.get 4
              i32.load offset=36
              i32.lt_u
              br_if 4 (;@1;)
              local.get 3
              local.get 4
              i32.load offset=80
              local.get 4
              i32.load offset=84
              i32.add
              i32.const 4
              i32.sub
              i32.gt_u
              br_if 4 (;@1;)
              local.get 2
              local.get 3
              i32.load16_u align=1
              local.tee 1
              i32.const 24
              i32.shl
              local.get 1
              i32.const 8
              i32.shl
              i32.const 16711680
              i32.and
              i32.or
              i32.store offset=20
              local.get 3
              i32.load16_u offset=2 align=1
              local.tee 1
              i32.const 24
              i32.shl
              local.get 1
              i32.const 8
              i32.shl
              i32.const 16711680
              i32.and
              i32.or
              local.set 1
              local.get 3
              i32.const 4
              i32.add
              local.set 3
              br 1 (;@4;)
            end
            i32.const 0
            local.set 1
            local.get 2
            i32.const 0
            i32.store offset=20
          end
          local.get 2
          local.get 1
          i32.store offset=24
          block  ;; label = @4
            local.get 6
            i32.const 23
            i32.gt_u
            br_if 0 (;@4;)
            i32.const 1
            local.get 6
            i32.shl
            i32.const 11141120
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            local.get 4
            i32.load offset=36
            i32.lt_u
            br_if 3 (;@1;)
            local.get 3
            local.get 4
            i32.load offset=80
            local.get 4
            i32.load offset=84
            i32.add
            i32.const 4
            i32.sub
            i32.gt_u
            br_if 3 (;@1;)
            local.get 5
            local.get 3
            i32.const 4
            i32.add
            i32.store offset=28
            local.get 3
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
            local.get 6
            i32.const 17
            i32.eq
            if  ;; label = @5
              local.get 0
              local.get 4
              local.get 1
              i32.const 2
              local.get 5
              call $fn_866
              local.get 2
              local.get 2
              i32.load offset=12
              local.get 5
              i32.load
              i32.const 2
              i32.shl
              i32.add
              i32.store offset=12
              local.get 2
              local.get 2
              i32.load offset=16
              local.get 5
              i32.load offset=4
              i32.const 2
              i32.shl
              i32.add
              i32.store offset=16
              local.get 2
              i32.load
              local.set 6
            end
            local.get 6
            i32.const 19
            i32.eq
            if  ;; label = @5
              local.get 0
              local.get 4
              local.get 1
              i32.const 4
              local.get 5
              call $fn_866
              local.get 2
              local.get 2
              v128.load offset=12 align=4
              local.get 5
              v128.load
              local.tee 10
              i32x4.extract_lane 0
              i32.const 2
              i32.shl
              i32x4.splat
              local.get 10
              i32x4.extract_lane 1
              i32.const 2
              i32.shl
              i32x4.replace_lane 1
              local.get 10
              i32x4.extract_lane 2
              i32.const 16
              i32.shl
              i32x4.replace_lane 2
              local.get 10
              i32x4.extract_lane 3
              i32.const 16
              i32.shl
              i32x4.replace_lane 3
              i32x4.add
              v128.store offset=12 align=4
              local.get 2
              i32.load
              local.set 6
            end
            local.get 6
            i32.const 21
            i32.eq
            if (result i32)  ;; label = @5
              local.get 0
              local.get 4
              local.get 1
              i32.const 1
              local.get 5
              call $fn_866
              local.get 2
              local.get 5
              i32.load
              i32.const 2
              i32.shl
              local.tee 3
              local.get 2
              i32.load offset=12
              i32.add
              i32.store offset=12
              local.get 2
              local.get 2
              i32.load offset=16
              local.get 3
              i32.add
              i32.store offset=16
              local.get 2
              i32.load
            else
              local.get 6
            end
            i32.const 23
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            local.get 4
            local.get 1
            i32.const 3
            local.get 5
            call $fn_866
            local.get 2
            local.get 5
            i32.load
            i32.const 2
            i32.shl
            local.tee 0
            local.get 2
            i32.load offset=12
            i32.add
            i32.store offset=12
            local.get 2
            local.get 2
            i32.load offset=16
            local.get 0
            i32.add
            i32.store offset=16
            local.get 2
            local.get 2
            i32.load offset=20
            local.get 5
            i32.load offset=4
            i32.const 16
            i32.shl
            i32.add
            i32.store offset=20
            local.get 2
            local.get 2
            i32.load offset=24
            local.get 5
            i32.load offset=8
            i32.const 16
            i32.shl
            i32.add
            i32.store offset=24
          end
          local.get 2
          i32.const 16
          i32.store
          br 1 (;@2;)
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 6
              i32.const 24
              i32.sub
              br_table 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 2 (;@3;) 4 (;@1;)
            end
            local.get 5
            i32.load offset=24
            local.set 1
            local.get 2
            i32.const 0
            i32.store8 offset=8
            local.get 2
            local.get 1
            i32.store offset=4
            local.get 5
            i32.load offset=28
            local.tee 1
            local.get 4
            i32.load offset=36
            i32.lt_u
            br_if 3 (;@1;)
            local.get 1
            local.get 4
            i32.load offset=80
            local.get 4
            i32.load offset=84
            i32.add
            i32.const 2
            i32.sub
            i32.gt_u
            br_if 3 (;@1;)
            local.get 2
            local.get 1
            i32.load16_u align=1
            local.tee 3
            i32.const 8
            i32.shl
            local.get 3
            i32.const 8
            i32.shr_u
            i32.or
            i32.extend16_s
            i32.const 2
            i32.shl
            i32.store offset=12
            local.get 1
            i32.const 2
            i32.add
            local.set 3
            local.get 2
            block (result i32)  ;; label = @5
              local.get 6
              i32.const -2
              i32.and
              i32.const 26
              i32.eq
              if  ;; label = @6
                local.get 3
                local.get 4
                i32.load offset=36
                i32.lt_u
                br_if 5 (;@1;)
                local.get 3
                local.get 4
                i32.load offset=80
                local.get 4
                i32.load offset=84
                i32.add
                i32.const 4
                i32.sub
                i32.gt_u
                br_if 5 (;@1;)
                local.get 2
                local.get 1
                i32.load16_u offset=2 align=1
                local.tee 3
                i32.const 24
                i32.shl
                local.get 3
                i32.const 8
                i32.shl
                i32.const 16711680
                i32.and
                i32.or
                i32.store offset=16
                local.get 1
                i32.const 6
                i32.add
                local.set 3
                local.get 1
                i32.load16_u offset=4 align=1
                local.tee 1
                i32.const 24
                i32.shl
                local.get 1
                i32.const 8
                i32.shl
                i32.const 16711680
                i32.and
                i32.or
                br 1 (;@5;)
              end
              local.get 2
              i32.const 0
              i32.store offset=16
              i32.const 0
            end
            i32.store offset=20
            block  ;; label = @5
              block  ;; label = @6
                local.get 6
                i32.const 25
                i32.sub
                br_table 0 (;@6;) 1 (;@5;) 0 (;@6;) 1 (;@5;)
              end
              local.get 3
              local.get 4
              i32.load offset=36
              i32.lt_u
              br_if 4 (;@1;)
              local.get 3
              local.get 4
              i32.load offset=80
              local.get 4
              i32.load offset=84
              i32.add
              i32.const 4
              i32.sub
              i32.gt_u
              br_if 4 (;@1;)
              i32.const 1
              i32.const 3
              i32.const 0
              local.get 6
              i32.const 27
              i32.eq
              select
              local.get 6
              i32.const 25
              i32.eq
              select
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              local.get 4
              local.get 3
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
              local.get 1
              local.get 5
              call $fn_866
              local.get 2
              local.get 2
              i32.load offset=12
              local.get 5
              i32.load
              i32.const 2
              i32.shl
              i32.add
              i32.store offset=12
              local.get 6
              i32.const 27
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              local.get 2
              i32.load offset=16
              local.get 5
              i32.load offset=4
              i32.const 16
              i32.shl
              i32.add
              i32.store offset=16
              local.get 2
              local.get 2
              i32.load offset=20
              local.get 5
              i32.load offset=8
              i32.const 16
              i32.shl
              i32.add
              i32.store offset=20
            end
            local.get 2
            i32.const 24
            i32.store
            br 2 (;@2;)
          end
          local.get 5
          i32.load offset=24
          local.set 1
          local.get 2
          i32.const 0
          i32.store8 offset=8
          local.get 2
          local.get 1
          i32.store offset=4
          local.get 5
          i32.load offset=28
          local.tee 1
          local.get 4
          i32.load offset=36
          i32.lt_u
          br_if 2 (;@1;)
          local.get 1
          local.get 4
          i32.load offset=80
          local.get 4
          i32.load offset=84
          i32.add
          i32.const 4
          i32.sub
          i32.gt_u
          br_if 2 (;@1;)
          local.get 2
          local.get 1
          i32.load16_u align=1
          local.tee 3
          i32.const 8
          i32.shl
          local.get 3
          i32.const 8
          i32.shr_u
          i32.or
          i32.extend16_s
          i32.const 2
          i32.shl
          i32.store offset=12
          local.get 2
          local.get 1
          i32.load16_u offset=2 align=1
          local.tee 3
          i32.const 8
          i32.shl
          local.get 3
          i32.const 8
          i32.shr_u
          i32.or
          i32.extend16_s
          i32.const 2
          i32.shl
          i32.store offset=16
          local.get 1
          i32.const 4
          i32.add
          local.set 3
          local.get 2
          block (result i32)  ;; label = @4
            local.get 6
            i32.const -2
            i32.and
            i32.const 30
            i32.eq
            if  ;; label = @5
              local.get 3
              local.get 4
              i32.load offset=36
              i32.lt_u
              br_if 4 (;@1;)
              local.get 3
              local.get 4
              i32.load offset=80
              local.get 4
              i32.load offset=84
              i32.add
              i32.const 4
              i32.sub
              i32.gt_u
              br_if 4 (;@1;)
              local.get 2
              local.get 1
              i32.load16_u offset=4 align=1
              local.tee 3
              i32.const 24
              i32.shl
              local.get 3
              i32.const 8
              i32.shl
              i32.const 16711680
              i32.and
              i32.or
              i32.store offset=20
              local.get 1
              i32.const 8
              i32.add
              local.set 3
              local.get 1
              i32.load16_u offset=6 align=1
              local.tee 1
              i32.const 24
              i32.shl
              local.get 1
              i32.const 8
              i32.shl
              i32.const 16711680
              i32.and
              i32.or
              br 1 (;@4;)
            end
            local.get 2
            i32.const 0
            i32.store offset=20
            i32.const 0
          end
          i32.store offset=24
          block  ;; label = @4
            block  ;; label = @5
              local.get 6
              i32.const 29
              i32.sub
              br_table 0 (;@5;) 1 (;@4;) 0 (;@5;) 1 (;@4;)
            end
            local.get 3
            local.get 4
            i32.load offset=36
            i32.lt_u
            br_if 3 (;@1;)
            local.get 3
            local.get 4
            i32.load offset=80
            local.get 4
            i32.load offset=84
            i32.add
            i32.const 4
            i32.sub
            i32.gt_u
            br_if 3 (;@1;)
            local.get 3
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
            local.get 6
            i32.const 29
            i32.eq
            if (result i32)  ;; label = @5
              local.get 0
              local.get 4
              local.get 1
              i32.const 2
              local.get 5
              call $fn_866
              local.get 2
              local.get 2
              i32.load offset=12
              local.get 5
              i32.load
              i32.const 2
              i32.shl
              i32.add
              i32.store offset=12
              local.get 2
              local.get 2
              i32.load offset=16
              local.get 5
              i32.load offset=4
              i32.const 2
              i32.shl
              i32.add
              i32.store offset=16
              local.get 2
              i32.load
            else
              local.get 6
            end
            i32.const 31
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            local.get 4
            local.get 1
            i32.const 4
            local.get 5
            call $fn_866
            local.get 2
            local.get 2
            v128.load offset=12 align=4
            local.get 5
            v128.load
            local.tee 10
            i32x4.extract_lane 0
            i32.const 2
            i32.shl
            i32x4.splat
            local.get 10
            i32x4.extract_lane 1
            i32.const 2
            i32.shl
            i32x4.replace_lane 1
            local.get 10
            i32x4.extract_lane 2
            i32.const 16
            i32.shl
            i32x4.replace_lane 2
            local.get 10
            i32x4.extract_lane 3
            i32.const 16
            i32.shl
            i32x4.replace_lane 3
            i32x4.add
            v128.store offset=12 align=4
          end
          local.get 2
          i32.const 28
          i32.store
          br 1 (;@2;)
        end
        local.get 5
        i32.load offset=24
        local.set 0
        local.get 2
        i32.const 0
        i32.store8 offset=8
        local.get 2
        local.get 0
        i32.store offset=4
        local.get 5
        i32.load offset=28
        local.tee 0
        local.get 4
        i32.load offset=36
        i32.lt_u
        br_if 1 (;@1;)
        local.get 0
        local.get 4
        i32.load offset=80
        local.get 4
        i32.load offset=84
        i32.add
        i32.const 1
        i32.sub
        i32.gt_u
        br_if 1 (;@1;)
        local.get 5
        local.get 0
        i32.const 1
        i32.add
        i32.store offset=28
        local.get 0
        i32.load8_u
        local.tee 0
        i32.const 27
        i32.gt_u
        br_if 1 (;@1;)
        local.get 2
        local.get 0
        i32.store offset=12
        local.get 4
        local.get 1
        local.get 5
        i32.const 28
        i32.add
        local.get 5
        i32.const 24
        i32.add
        call $fn_3458
        i32.eqz
        br_if 1 (;@1;)
        local.get 5
        i32.load offset=24
        local.set 0
        local.get 2
        i32.const 0
        i32.store8 offset=20
        local.get 2
        local.get 0
        i32.store offset=16
      end
      i32.const 1
      local.set 8
    end
    local.get 5
    i32.const 32
    i32.add
    global.set 0
    local.get 8)
  ;; Function 10276
  ;; Initial table slot: 1863
  (func $fn_10276 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=920
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.load offset=80
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=4
      local.tee 6
      local.get 2
      i32.load
      local.tee 8
      i32.ge_u
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=8
      local.tee 9
      local.get 4
      i32.load offset=36
      i32.lt_u
      br_if 0 (;@1;)
      local.get 9
      local.get 8
      local.get 6
      i32.const -1
      i32.xor
      i32.add
      i32.const 10
      i32.const 6
      local.get 2
      i32.load8_u offset=12
      local.tee 8
      select
      i32.mul
      i32.add
      local.get 5
      local.get 4
      i32.load offset=84
      i32.add
      i32.const -10
      i32.const -6
      local.get 8
      select
      i32.add
      i32.gt_u
      br_if 0 (;@1;)
      local.get 1
      local.get 9
      i32.load16_u align=1
      local.tee 3
      i32.const 8
      i32.shl
      local.get 3
      i32.const 8
      i32.shr_u
      i32.or
      i32.extend16_s
      i32.const 2
      i32.shl
      local.tee 7
      i32.store
      local.get 1
      local.get 9
      i32.load16_u offset=2 align=1
      local.tee 3
      i32.const 8
      i32.shl
      local.get 3
      i32.const 8
      i32.shr_u
      i32.or
      i32.store16 offset=4
      local.get 1
      local.get 9
      i32.load16_u offset=4 align=1
      local.tee 3
      i32.const 8
      i32.shl
      local.get 3
      i32.const 8
      i32.shr_u
      i32.or
      local.tee 5
      i32.store16 offset=6
      local.get 2
      local.get 8
      if (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 9
          i32.load offset=6 align=1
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
          local.tee 3
          i32.const -1
          i32.eq
          if  ;; label = @4
            i32.const 0
            local.set 3
            i32.const 0
            local.set 4
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=588
          local.set 8
          i32.const 0
          local.set 5
          i32.const 0
          local.set 7
          local.get 3
          local.set 6
          local.get 4
          i32.load offset=76
          local.tee 10
          if  ;; label = @4
            local.get 10
            local.get 3
            local.get 4
            i32.load offset=68
            local.tee 6
            i32.const 1
            i32.sub
            local.get 3
            local.get 6
            i32.lt_u
            select
            i32.const 2
            i32.shl
            local.tee 7
            i32.add
            i32.load
            local.set 6
            local.get 4
            i32.load offset=72
            local.get 7
            i32.add
            i32.load
            local.set 7
          end
          local.get 3
          i32.const 1
          i32.add
          local.set 3
          local.get 0
          local.get 4
          i32.const 40
          i32.add
          local.tee 10
          local.get 7
          local.get 6
          local.get 8
          i32.load offset=56
          call_indirect (type 8)
          local.get 4
          i32.load offset=76
          local.tee 7
          if  ;; label = @4
            local.get 7
            local.get 3
            local.get 4
            i32.load offset=68
            local.tee 5
            i32.const 1
            i32.sub
            local.get 3
            local.get 5
            i32.lt_u
            select
            i32.const 2
            i32.shl
            local.tee 5
            i32.add
            i32.load
            local.set 3
            local.get 4
            i32.load offset=72
            local.get 5
            i32.add
            i32.load
            local.set 5
          end
          i32.const 2
          i32.shl
          local.set 4
          local.get 0
          local.get 10
          local.get 5
          local.get 3
          local.get 8
          i32.load offset=56
          call_indirect (type 8)
          local.set 3
          local.get 2
          i32.load offset=4
          local.set 6
          local.get 1
          i32.load16_u offset=6
          local.set 5
          local.get 1
          i32.load
          local.set 7
        end
        local.get 1
        local.get 3
        local.get 5
        i32.add
        i32.store16 offset=6
        local.get 1
        local.get 4
        local.get 7
        i32.add
        i32.store
        local.get 9
        i32.const 10
        i32.add
      else
        local.get 9
        i32.const 6
        i32.add
      end
      i32.store offset=8
      i32.const 1
      local.set 3
      local.get 2
      local.get 6
      i32.const 1
      i32.add
      i32.store offset=4
    end
    local.get 3)
  ;; Function 10277
  ;; Public source: tt_face_get_paint_layers | third_party/externals/freetype/src/sfnt/sfnt.c | match: exact
  ;; Initial table slot: 1862
  (func $fn_10277 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.load offset=4
      local.tee 7
      local.get 1
      i32.load
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=920
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=8
      local.tee 0
      local.get 7
      i32.const 2
      i32.shl
      i32.sub
      i32.const 4
      i32.sub
      local.tee 6
      local.get 4
      i32.load offset=28
      local.tee 3
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      local.get 3
      i32.lt_u
      br_if 0 (;@1;)
      local.get 6
      local.get 3
      local.get 4
      i32.load offset=24
      i32.const 2
      i32.shl
      i32.add
      i32.const 4
      i32.add
      i32.ge_u
      br_if 0 (;@1;)
      local.get 0
      local.get 4
      i32.load offset=80
      local.get 4
      i32.load offset=84
      i32.add
      local.tee 6
      i32.const 4
      i32.sub
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=3
      local.get 0
      i32.load8_u offset=2
      local.set 9
      local.get 0
      i32.load8_u
      local.set 10
      local.get 0
      i32.load8_u offset=1
      local.set 11
      local.get 2
      i32.const 0
      i32.store8 offset=4
      local.get 3
      local.get 10
      i32.const 24
      i32.shl
      i32.add
      local.get 11
      i32.const 16
      i32.shl
      i32.add
      local.get 9
      i32.const 8
      i32.shl
      i32.add
      i32.add
      local.tee 3
      local.get 4
      i32.load offset=36
      i32.lt_u
      br_if 0 (;@1;)
      local.get 3
      local.get 6
      i32.ge_u
      br_if 0 (;@1;)
      local.get 2
      local.get 3
      i32.store
      i32.const 1
      local.set 5
      local.get 1
      local.get 7
      i32.const 1
      i32.add
      i32.store offset=4
      local.get 1
      local.get 0
      i32.const 4
      i32.add
      i32.store offset=8
    end
    local.get 5)
  ;; Function 10278
  ;; Initial table slot: 1861
  (func $fn_10278 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=920
      local.tee 9
      i32.eqz
      br_if 0 (;@1;)
      local.get 9
      i32.load offset=32
      local.tee 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      local.get 9
      i32.load offset=84
      local.tee 5
      local.get 9
      i32.load offset=80
      i32.add
      local.tee 10
      i32.const 5
      i32.sub
      i32.gt_u
      br_if 0 (;@1;)
      local.get 6
      i32.load8_u
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 6
      i32.load offset=1 align=1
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
      local.tee 7
      local.get 5
      i32.const 7
      i32.div_u
      i32.gt_u
      br_if 0 (;@1;)
      local.get 6
      i32.const 5
      i32.add
      local.tee 4
      local.get 10
      local.get 7
      i32.const -7
      i32.mul
      i32.add
      i32.gt_u
      br_if 0 (;@1;)
      local.get 7
      i32.eqz
      br_if 0 (;@1;)
      i32.const 0
      local.set 5
      loop  ;; label = @2
        block  ;; label = @3
          local.get 1
          local.get 4
          i32.load8_u offset=1
          local.get 4
          i32.load8_u
          i32.const 8
          i32.shl
          i32.or
          i32.lt_u
          br_if 0 (;@3;)
          local.get 1
          local.get 4
          i32.load8_u offset=3
          local.get 4
          i32.load8_u offset=2
          i32.const 8
          i32.shl
          i32.or
          i32.gt_u
          br_if 0 (;@3;)
          local.get 4
          i32.load8_u offset=6
          local.get 6
          local.get 4
          i32.load8_u offset=4
          i32.const 16
          i32.shl
          i32.add
          local.get 4
          i32.load8_u offset=5
          i32.const 8
          i32.shl
          i32.add
          i32.add
          local.tee 1
          local.get 10
          i32.const 1
          i32.sub
          i32.gt_u
          br_if 2 (;@1;)
          local.get 1
          i32.load8_u
          local.tee 11
          i32.const 2
          i32.gt_u
          br_if 2 (;@1;)
          local.get 1
          i32.const 1
          i32.add
          local.get 10
          i32.const 8
          i32.sub
          i32.gt_u
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=88
          local.tee 5
          i64.load32_s offset=20
          local.tee 12
          local.get 1
          i32.load16_u offset=7 align=1
          local.tee 4
          i32.const 8
          i32.shl
          local.get 4
          i32.const 8
          i32.shr_u
          i32.or
          i64.extend_i32_u
          i64.extend16_s
          i64.mul
          local.tee 13
          local.get 13
          i64.const 63
          i64.shr_s
          i64.add
          i64.const 32768
          i64.add
          i64.const 16
          i64.shr_u
          i32.wrap_i64
          local.set 4
          local.get 5
          i64.load32_s offset=16
          local.tee 13
          local.get 1
          i32.load16_u offset=5 align=1
          local.tee 5
          i32.const 8
          i32.shl
          local.get 5
          i32.const 8
          i32.shr_u
          i32.or
          i64.extend_i32_u
          i64.extend16_s
          i64.mul
          local.tee 14
          local.get 14
          i64.const 63
          i64.shr_s
          i64.add
          i64.const 32768
          i64.add
          i64.const 16
          i64.shr_u
          i32.wrap_i64
          local.set 5
          local.get 1
          i32.load16_u offset=3 align=1
          local.tee 6
          i32.const 8
          i32.shl
          local.get 6
          i32.const 8
          i32.shr_u
          i32.or
          i64.extend_i32_u
          i64.extend16_s
          local.get 12
          i64.mul
          local.tee 12
          local.get 12
          i64.const 63
          i64.shr_s
          i64.add
          i64.const 32768
          i64.add
          i64.const 16
          i64.shr_u
          i32.wrap_i64
          local.set 6
          local.get 13
          local.get 1
          i32.load16_u offset=1 align=1
          local.tee 7
          i32.const 8
          i32.shl
          local.get 7
          i32.const 8
          i32.shr_u
          i32.or
          i64.extend_i32_u
          i64.extend16_s
          i64.mul
          local.tee 12
          local.get 12
          i64.const 63
          i64.shr_s
          i64.add
          i64.const 32768
          i64.add
          i64.const 16
          i64.shr_u
          i32.wrap_i64
          local.set 7
          local.get 11
          i32.const 2
          i32.eq
          if  ;; label = @4
            local.get 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store
            local.get 1
            i32.const 9
            i32.add
            local.get 10
            i32.const 4
            i32.sub
            i32.gt_u
            br_if 3 (;@1;)
            local.get 0
            local.get 9
            local.get 1
            i32.load offset=9 align=1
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
            i32.const 4
            local.get 3
            call $fn_866
            local.get 0
            i32.load offset=88
            local.tee 1
            i64.load32_s offset=20
            local.tee 12
            local.get 3
            i64.load32_s offset=12
            i64.mul
            local.tee 13
            local.get 13
            i64.const 63
            i64.shr_s
            i64.add
            i64.const 32768
            i64.add
            i64.const 16
            i64.shr_u
            i32.wrap_i64
            local.get 4
            i32.add
            local.set 4
            local.get 1
            i64.load32_s offset=16
            local.tee 13
            local.get 3
            i64.load32_s offset=8
            i64.mul
            local.tee 14
            local.get 14
            i64.const 63
            i64.shr_s
            i64.add
            i64.const 32768
            i64.add
            i64.const 16
            i64.shr_u
            i32.wrap_i64
            local.get 5
            i32.add
            local.set 5
            local.get 12
            local.get 3
            i64.load32_s offset=4
            i64.mul
            local.tee 12
            local.get 12
            i64.const 63
            i64.shr_s
            i64.add
            i64.const 32768
            i64.add
            i64.const 16
            i64.shr_u
            i32.wrap_i64
            local.get 6
            i32.add
            local.set 6
            local.get 13
            local.get 3
            i64.load32_s
            i64.mul
            local.tee 12
            local.get 12
            i64.const 63
            i64.shr_s
            i64.add
            i64.const 32768
            i64.add
            i64.const 16
            i64.shr_u
            i32.wrap_i64
            local.get 7
            i32.add
            local.set 7
          end
          local.get 3
          local.get 5
          i32.store offset=24
          local.get 3
          local.get 5
          i32.store offset=16
          local.get 3
          local.get 7
          i32.store offset=8
          local.get 3
          local.get 7
          i32.store
          local.get 3
          local.get 6
          i32.store offset=28
          local.get 3
          local.get 4
          i32.store offset=20
          local.get 3
          local.get 4
          i32.store offset=12
          local.get 3
          local.get 6
          i32.store offset=4
          local.get 0
          i32.load offset=128
          local.tee 4
          i32.load offset=24
          local.tee 1
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 3
            local.get 4
            call $fn_1050
            local.get 0
            i32.load offset=128
            local.tee 4
            i32.load offset=24
            local.set 1
          end
          local.get 1
          i32.const 2
          i32.and
          local.tee 8
          if  ;; label = @4
            local.get 3
            local.get 3
            i32.load
            local.get 4
            i32.load offset=16
            i32.add
            i32.store
            local.get 3
            local.get 3
            i32.load offset=4
            local.get 4
            i32.load offset=20
            i32.add
            i32.store offset=4
          end
          local.get 1
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 3
            i32.const 8
            i32.or
            local.get 4
            call $fn_1050
            local.get 0
            i32.load offset=128
            local.tee 4
            i32.load offset=24
            local.tee 1
            i32.const 2
            i32.and
            local.set 8
          end
          local.get 8
          if  ;; label = @4
            local.get 3
            local.get 3
            i32.load offset=8
            local.get 4
            i32.load offset=16
            i32.add
            i32.store offset=8
            local.get 3
            local.get 3
            i32.load offset=12
            local.get 4
            i32.load offset=20
            i32.add
            i32.store offset=12
          end
          local.get 1
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 3
            i32.const 16
            i32.add
            local.get 4
            call $fn_1050
            local.get 0
            i32.load offset=128
            local.tee 4
            i32.load offset=24
            local.tee 1
            i32.const 2
            i32.and
            local.set 8
          end
          local.get 8
          if  ;; label = @4
            local.get 3
            local.get 3
            i32.load offset=16
            local.get 4
            i32.load offset=16
            i32.add
            i32.store offset=16
            local.get 3
            local.get 3
            i32.load offset=20
            local.get 4
            i32.load offset=20
            i32.add
            i32.store offset=20
          end
          local.get 1
          i32.const 1
          i32.and
          if (result i32)  ;; label = @4
            local.get 3
            i32.const 24
            i32.add
            local.get 4
            call $fn_1050
            local.get 0
            i32.load offset=128
            local.tee 4
            i32.load offset=24
            i32.const 2
            i32.and
          else
            local.get 8
          end
          if  ;; label = @4
            local.get 3
            local.get 3
            i32.load offset=24
            local.get 4
            i32.load offset=16
            i32.add
            i32.store offset=24
            local.get 3
            local.get 3
            i32.load offset=28
            local.get 4
            i32.load offset=20
            i32.add
            i32.store offset=28
          end
          local.get 2
          local.get 3
          v128.load
          v128.store align=4
          local.get 2
          local.get 3
          v128.load offset=16
          v128.store offset=16 align=4
          i32.const 1
          local.set 8
          br 2 (;@1;)
        end
        local.get 4
        i32.const 7
        i32.add
        local.set 4
        local.get 5
        i32.const 1
        i32.add
        local.tee 5
        local.get 7
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 3
    i32.const 32
    i32.add
    global.set 0
    local.get 8)
  ;; Function 10279
  ;; Initial table slot: 1860
  (func $fn_10279 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=920
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.load offset=80
      local.tee 9
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.load16_u
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.load offset=16
      local.tee 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.load offset=20
      local.tee 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.load
      br_if 0 (;@1;)
      local.get 7
      i32.const 4
      i32.add
      local.set 10
      i32.const 0
      local.set 0
      loop  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 10
            local.get 6
            local.get 0
            i32.sub
            i32.const 1
            i32.shr_u
            local.get 0
            i32.add
            local.tee 4
            i32.const 6
            i32.mul
            i32.add
            local.tee 8
            i32.load8_u
            i32.const 8
            i32.shl
            local.get 8
            i32.load8_u offset=1
            i32.or
            local.tee 11
            local.get 1
            i32.lt_u
            if  ;; label = @5
              local.get 4
              i32.const 1
              i32.add
              local.set 0
              br 1 (;@4;)
            end
            local.get 4
            local.set 6
            local.get 1
            local.get 11
            i32.ge_u
            br_if 1 (;@3;)
          end
          i32.const 0
          local.set 4
          local.get 0
          local.get 6
          i32.lt_u
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      i32.const 0
      local.set 4
      local.get 8
      i32.load offset=2 align=1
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
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 5
      i32.load offset=84
      local.tee 1
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      local.get 7
      i32.add
      local.tee 0
      local.get 1
      local.get 9
      i32.add
      i32.ge_u
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.store
      local.get 3
      local.get 2
      i32.eqz
      i32.store8 offset=4
      i32.const 1
      local.set 4
    end
    local.get 4)
  ;; Function 10280
  ;; Public source: tt_face_get_colr_layer | third_party/externals/freetype/src/sfnt/sfnt.c | match: exact
  ;; Initial table slot: 1859
  (func $fn_10280 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      block (result i32)  ;; label = @2
        local.get 4
        i32.load offset=8
        local.tee 5
        if  ;; label = @3
          local.get 4
          i32.load
          local.set 6
          local.get 4
          i32.load offset=4
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=920
        local.tee 8
        i32.eqz
        br_if 1 (;@1;)
        local.get 8
        i32.load16_u offset=2
        local.tee 6
        i32.eqz
        br_if 1 (;@1;)
        local.get 8
        i32.load offset=8
        local.set 10
        i32.const 0
        local.set 5
        block  ;; label = @3
          loop  ;; label = @4
            block  ;; label = @5
              local.get 10
              local.get 6
              local.get 5
              i32.sub
              i32.const 1
              i32.shr_u
              local.get 5
              i32.add
              local.tee 7
              i32.const 6
              i32.mul
              i32.add
              local.tee 9
              i32.load8_u
              i32.const 8
              i32.shl
              local.get 9
              i32.load8_u offset=1
              i32.or
              local.tee 11
              local.get 1
              i32.lt_u
              if  ;; label = @6
                local.get 7
                i32.const 1
                i32.add
                local.set 5
                br 1 (;@5;)
              end
              local.get 7
              local.set 6
              local.get 1
              local.get 11
              i32.ge_u
              br_if 2 (;@3;)
            end
            local.get 5
            local.get 6
            i32.lt_u
            br_if 0 (;@4;)
          end
          i32.const 0
          return
        end
        i32.const 0
        local.set 7
        local.get 9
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
        local.tee 6
        i32.eqz
        br_if 1 (;@1;)
        local.get 8
        i32.load16_u offset=4
        local.get 9
        i32.load8_u offset=3
        local.get 9
        i32.load8_u offset=2
        i32.const 8
        i32.shl
        i32.or
        local.tee 5
        local.get 6
        i32.add
        i32.lt_u
        br_if 1 (;@1;)
        local.get 4
        i32.const 0
        i32.store offset=4
        local.get 4
        local.get 6
        i32.store
        local.get 4
        local.get 8
        i32.load offset=12
        local.get 5
        i32.const 2
        i32.shl
        i32.add
        local.tee 5
        i32.store offset=8
        i32.const 0
      end
      local.get 6
      i32.ge_u
      br_if 0 (;@1;)
      local.get 4
      local.get 5
      i32.const 2
      i32.add
      i32.store offset=8
      local.get 2
      local.get 5
      i32.load8_u offset=1
      local.get 5
      i32.load8_u
      i32.const 8
      i32.shl
      i32.or
      i32.store
      local.get 4
      local.get 5
      i32.const 4
      i32.add
      i32.store offset=8
      local.get 3
      local.get 5
      i32.load8_u offset=3
      local.get 5
      i32.load8_u offset=2
      i32.const 8
      i32.shl
      i32.or
      local.tee 1
      i32.store
      local.get 2
      i32.load
      local.get 0
      i32.load offset=16
      i32.ge_u
      br_if 0 (;@1;)
      local.get 1
      i32.const 65535
      i32.ne
      if  ;; label = @2
        local.get 1
        local.get 0
        i32.load16_u offset=704
        i32.ge_u
        br_if 1 (;@1;)
      end
      i32.const 1
      local.set 7
      local.get 4
      local.get 4
      i32.load offset=4
      i32.const 1
      i32.add
      i32.store offset=4
    end
    local.get 7)
  ;; Function 10281
  ;; Public source: tt_face_free_colr | third_party/externals/freetype/src/sfnt/sfnt.c | match: exact
  ;; Initial table slot: 1857
  (func $fn_10281 (type 0) (param i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=920
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=100
      local.set 2
      local.get 0
      i32.load offset=104
      local.get 0
      local.get 1
      i32.const 68
      i32.add
      local.get 0
      i32.load offset=588
      local.tee 4
      i32.load offset=64
      call_indirect (type 2)
      local.get 0
      local.get 1
      i32.const 40
      i32.add
      local.get 4
      i32.load offset=60
      call_indirect (type 2)
      local.get 1
      i32.const 80
      i32.add
      call $fn_512
      local.get 1
      if  ;; label = @2
        local.get 2
        local.get 1
        local.get 2
        i32.load offset=8
        call_indirect (type 2)
      end
    end)
  ;; Function 10282
  ;; Public source: tt_face_free_cpal | third_party/externals/freetype/src/sfnt/sfnt.c | match: exact
  ;; Initial table slot: 1856
  (func $fn_10282 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.load offset=916
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=100
      local.set 2
      local.get 0
      i32.load offset=104
      local.get 1
      i32.const 12
      i32.add
      call $fn_512
      local.get 1
      if  ;; label = @2
        local.get 2
        local.get 1
        local.get 2
        i32.load offset=8
        call_indirect (type 2)
      end
    end)
  ;; Function 10283
  ;; Initial table slot: 1855
  (func $fn_10283 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    i32.load offset=100
    local.set 11
    local.get 5
    i32.const 0
    i32.store offset=8
    block (result i32)  ;; label = @1
      i32.const 3
      local.get 0
      i32.load offset=916
      i32.eqz
      br_if 0 (;@1;)
      drop
      local.get 5
      local.get 0
      i32.const 1129270354
      local.get 1
      local.get 5
      i32.const 4
      i32.add
      local.get 0
      i32.load offset=556
      call_indirect (type 8)
      local.tee 3
      i32.store offset=12
      block  ;; label = @2
        local.get 3
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=8
        local.set 12
        local.get 5
        i32.load offset=4
        local.tee 3
        i32.const 14
        i32.lt_u
        br_if 0 (;@2;)
        local.get 5
        local.get 1
        local.get 3
        local.get 5
        i32.const 8
        i32.add
        call $fn_726
        local.tee 3
        i32.store offset=12
        local.get 3
        br_if 0 (;@2;)
        local.get 5
        i32.load offset=8
        local.set 6
        local.get 11
        i32.const 88
        local.get 5
        i32.const 12
        i32.add
        call $fn_610
        local.set 4
        local.get 5
        i32.load offset=12
        br_if 0 (;@2;)
        local.get 4
        local.get 6
        i32.load16_u align=1
        local.tee 3
        i32.const 8
        i32.shl
        local.get 3
        i32.const 8
        i32.shr_u
        i32.or
        local.tee 3
        i32.store16
        block  ;; label = @3
          local.get 3
          i32.const 65535
          i32.and
          local.tee 7
          i32.const 1
          i32.gt_u
          br_if 0 (;@3;)
          local.get 4
          local.get 6
          i32.load16_u offset=2 align=1
          local.tee 3
          i32.const 8
          i32.shl
          local.get 3
          i32.const 8
          i32.shr_u
          i32.or
          local.tee 8
          i32.store16 offset=2
          local.get 5
          i32.load offset=4
          local.tee 3
          local.get 6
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
          local.tee 13
          i32.le_u
          br_if 0 (;@3;)
          local.get 3
          local.get 13
          i32.sub
          i32.const 6
          i32.div_u
          local.get 8
          i32.const 65535
          i32.and
          i32.lt_u
          br_if 0 (;@3;)
          local.get 6
          i32.load offset=8 align=1
          local.set 2
          local.get 4
          local.get 6
          i32.load16_u offset=12 align=1
          local.tee 8
          i32.const 8
          i32.shl
          local.get 8
          i32.const 8
          i32.shr_u
          i32.or
          local.tee 8
          i32.store16 offset=4
          local.get 3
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
          local.tee 14
          i32.le_u
          br_if 0 (;@3;)
          local.get 8
          i32.const 65535
          i32.and
          local.get 3
          local.get 14
          i32.sub
          i32.const 2
          i32.shr_u
          i32.gt_u
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 7
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 3
            i32.const 34
            i32.lt_u
            br_if 1 (;@3;)
            local.get 3
            i32.const 4
            i32.sub
            local.tee 9
            local.get 6
            i32.load offset=14 align=1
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
            local.tee 10
            i32.le_u
            br_if 1 (;@3;)
            local.get 5
            i32.load offset=8
            local.tee 15
            local.get 10
            i32.add
            local.tee 7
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
            local.tee 8
            local.get 9
            local.get 10
            i32.sub
            i32.const 6
            i32.div_u
            i32.gt_u
            br_if 1 (;@3;)
            local.get 4
            local.get 7
            i32.store offset=20
            local.get 4
            local.get 8
            i32.store offset=16
            local.get 3
            local.get 6
            i32.load offset=18 align=1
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
            local.tee 2
            i32.le_u
            br_if 1 (;@3;)
            local.get 4
            block (result i32)  ;; label = @5
              local.get 2
              if  ;; label = @6
                local.get 2
                local.get 9
                i32.ge_u
                br_if 3 (;@3;)
                local.get 2
                local.get 15
                i32.add
                local.tee 10
                i32.load align=1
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
                local.tee 9
                local.get 3
                local.get 2
                i32.sub
                i32.const 2
                i32.shr_u
                i32.gt_u
                br_if 3 (;@3;)
                local.get 4
                local.get 10
                i32.store offset=28
                local.get 4
                local.get 9
                i32.store offset=24
                local.get 7
                local.get 8
                i32.const 6
                i32.mul
                i32.add
                local.tee 2
                local.get 10
                local.get 9
                i32.const 2
                i32.shl
                i32.add
                local.tee 7
                local.get 2
                local.get 7
                i32.lt_u
                select
                br 1 (;@5;)
              end
              local.get 4
              i64.const 0
              i64.store offset=24 align=4
              local.get 7
              local.get 8
              i32.const 6
              i32.mul
              i32.add
            end
            i32.store offset=36
            local.get 3
            local.get 6
            i32.load offset=22 align=1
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
            local.tee 2
            i32.le_u
            br_if 1 (;@3;)
            local.get 4
            i32.const 0
            i32.store offset=76
            local.get 4
            i64.const 0
            i64.store offset=68 align=4
            local.get 4
            i64.const 0
            i64.store offset=52 align=4
            local.get 4
            i32.const 0
            i32.store16 offset=48
            local.get 4
            i64.const 0
            i64.store offset=40 align=4
            local.get 4
            local.get 2
            local.get 15
            i32.add
            i32.const 0
            local.get 2
            select
            i32.store offset=32
            local.get 0
            i32.load8_u offset=780
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 6
            i32.load offset=26 align=1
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
            local.tee 2
            local.get 3
            i32.ge_u
            br_if 1 (;@3;)
            local.get 3
            local.get 6
            i32.load offset=30 align=1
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
            local.tee 7
            i32.le_u
            br_if 1 (;@3;)
            local.get 7
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=588
            local.set 6
            local.get 0
            i32.load offset=776
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.const 0
              local.get 6
              i32.load offset=16
              call_indirect (type 3)
              br_if 2 (;@3;)
            end
            local.get 5
            local.get 0
            local.get 7
            local.get 12
            i32.add
            local.get 4
            i32.const 40
            i32.add
            local.tee 7
            local.get 6
            i32.load offset=52
            call_indirect (type 5)
            local.tee 3
            i32.store offset=12
            local.get 3
            br_if 1 (;@3;)
            local.get 5
            i32.load offset=4
            local.set 3
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            i32.load16_u offset=48
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            local.get 0
            local.get 2
            local.get 12
            i32.add
            local.get 4
            i32.const 68
            i32.add
            local.get 7
            local.get 3
            local.get 6
            i32.load offset=48
            call_indirect (type 10)
            local.tee 3
            i32.store offset=12
            local.get 3
            br_if 1 (;@3;)
            local.get 5
            i32.load offset=4
            local.set 3
          end
          local.get 5
          i32.load offset=8
          local.set 1
          local.get 4
          local.get 3
          i32.store offset=84
          local.get 4
          local.get 1
          i32.store offset=80
          local.get 4
          local.get 1
          local.get 14
          i32.add
          i32.store offset=12
          local.get 4
          local.get 1
          local.get 13
          i32.add
          i32.store offset=8
          local.get 0
          local.get 4
          i32.store offset=920
          i32.const 0
          br 2 (;@1;)
        end
        local.get 0
        local.get 4
        i32.const 68
        i32.add
        local.get 0
        i32.load offset=588
        local.tee 3
        i32.load offset=64
        call_indirect (type 2)
        local.get 0
        local.get 4
        i32.const 40
        i32.add
        local.get 3
        i32.load offset=60
        call_indirect (type 2)
        local.get 5
        i32.const 8
        i32.store offset=12
      end
      local.get 1
      local.get 5
      i32.const 8
      i32.add
      call $fn_512
      local.get 4
      if  ;; label = @2
        local.get 11
        local.get 4
        local.get 11
        i32.load offset=8
        call_indirect (type 2)
      end
      local.get 5
      i32.load offset=12
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10284
  ;; Initial table slot: 1854
  (func $fn_10284 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    i32.load offset=100
    local.set 14
    local.get 5
    i32.const 0
    i32.store offset=8
    local.get 5
    local.get 0
    i32.const 1129333068
    local.get 1
    local.get 5
    i32.const 4
    i32.add
    local.get 0
    i32.load offset=556
    call_indirect (type 8)
    local.tee 2
    i32.store offset=12
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 5
          i32.load offset=4
          local.tee 2
          i32.const 12
          i32.lt_u
          br_if 0 (;@3;)
          local.get 5
          local.get 1
          local.get 2
          local.get 5
          i32.const 8
          i32.add
          call $fn_726
          local.tee 2
          i32.store offset=12
          local.get 2
          br_if 1 (;@2;)
          local.get 5
          i32.load offset=8
          local.set 3
          local.get 14
          i32.const 20
          local.get 5
          i32.const 12
          i32.add
          local.tee 6
          call $fn_610
          local.set 12
          local.get 5
          i32.load offset=12
          br_if 1 (;@2;)
          local.get 12
          local.get 3
          i32.load16_u align=1
          local.tee 2
          i32.const 8
          i32.shl
          local.get 2
          i32.const 8
          i32.shr_u
          i32.or
          local.tee 2
          i32.store16
          local.get 2
          i32.const 65535
          i32.and
          local.tee 13
          i32.const 1
          i32.gt_u
          br_if 0 (;@3;)
          local.get 0
          local.get 3
          i32.load16_u offset=2 align=1
          local.tee 2
          i32.const 8
          i32.shl
          local.get 2
          i32.const 8
          i32.shr_u
          i32.or
          local.tee 10
          i32.store16 offset=704
          local.get 0
          local.get 3
          i32.load16_u offset=4 align=1
          local.tee 2
          i32.const 8
          i32.shl
          local.get 2
          i32.const 8
          i32.shr_u
          i32.or
          local.tee 4
          i32.store16 offset=692
          local.get 12
          local.get 3
          i32.load16_u offset=6 align=1
          local.tee 2
          i32.const 8
          i32.shl
          local.get 2
          i32.const 8
          i32.shr_u
          i32.or
          local.tee 8
          i32.store16 offset=2
          local.get 5
          i32.load offset=4
          local.tee 2
          local.get 4
          i32.const 65535
          i32.and
          local.tee 11
          i32.const 1
          i32.shl
          local.tee 4
          i32.const 12
          i32.add
          i32.lt_u
          br_if 0 (;@3;)
          local.get 2
          local.get 3
          i32.load offset=8 align=1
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
          local.tee 7
          i32.le_u
          br_if 0 (;@3;)
          local.get 2
          local.get 7
          i32.sub
          local.get 8
          i32.const 65535
          i32.and
          local.tee 8
          i32.const 2
          i32.shl
          i32.lt_u
          br_if 0 (;@3;)
          local.get 10
          i32.const 65535
          i32.and
          local.get 8
          i32.gt_u
          br_if 0 (;@3;)
          local.get 12
          local.get 3
          i32.const 12
          i32.add
          local.tee 3
          i32.store offset=8
          local.get 12
          local.get 5
          i32.load offset=8
          local.tee 10
          local.get 7
          i32.add
          i32.store offset=4
          block  ;; label = @4
            local.get 13
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 4
            i32.const 24
            i32.add
            local.get 2
            i32.gt_u
            br_if 1 (;@3;)
            local.get 3
            local.get 4
            i32.add
            local.tee 3
            i32.load8_u offset=8
            local.set 18
            local.get 3
            i32.load8_u offset=9
            local.get 3
            i32.load8_u offset=10
            local.set 20
            local.get 3
            i32.load8_u offset=11
            local.set 13
            local.get 3
            i32.load8_u offset=4
            local.set 15
            local.get 3
            i32.load8_u offset=5
            local.get 3
            i32.load8_u offset=6
            local.set 22
            local.get 3
            i32.load8_u offset=7
            local.set 8
            local.get 3
            i32.load8_u offset=1
            i32.const 16
            i32.shl
            local.get 3
            i32.load8_u
            i32.const 24
            i32.shl
            i32.or
            local.get 3
            i32.load8_u offset=2
            i32.const 8
            i32.shl
            i32.or
            local.tee 9
            local.get 3
            i32.load8_u offset=3
            local.tee 16
            i32.or
            local.tee 3
            if  ;; label = @5
              local.get 2
              local.get 3
              i32.le_u
              br_if 2 (;@3;)
              local.get 4
              local.get 2
              local.get 3
              i32.sub
              i32.gt_u
              br_if 2 (;@3;)
              local.get 14
              i32.const 2
              i32.const 0
              local.get 11
              i32.const 0
              local.get 6
              call $fn_276
              local.set 4
              local.get 5
              i32.load offset=12
              br_if 3 (;@2;)
              local.get 5
              i32.load offset=8
              local.set 10
              block  ;; label = @6
                local.get 0
                i32.load16_u offset=692
                local.tee 2
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                local.get 10
                i32.add
                local.set 7
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 4
                    i32.const -1
                    i32.xor
                    local.tee 3
                    local.get 4
                    local.get 2
                    i32.const 1
                    i32.shl
                    local.tee 6
                    i32.add
                    local.tee 11
                    local.get 4
                    i32.const 2
                    i32.add
                    local.tee 2
                    local.get 2
                    local.get 11
                    i32.lt_u
                    select
                    i32.add
                    local.tee 17
                    i32.const 62
                    i32.lt_u
                    br_if 0 (;@8;)
                    local.get 9
                    local.get 10
                    i32.add
                    local.get 16
                    i32.add
                    local.tee 9
                    local.get 3
                    local.get 4
                    local.get 6
                    i32.add
                    local.tee 6
                    local.get 2
                    local.get 2
                    local.get 6
                    i32.lt_u
                    select
                    i32.add
                    i32.const -2
                    i32.and
                    local.tee 3
                    i32.add
                    i32.const 2
                    i32.add
                    local.get 4
                    i32.gt_u
                    local.get 9
                    local.get 2
                    local.get 3
                    i32.add
                    i32.lt_u
                    i32.and
                    br_if 0 (;@8;)
                    local.get 7
                    local.get 17
                    i32.const 1
                    i32.shr_u
                    i32.const 1
                    i32.add
                    local.tee 16
                    i32.const -8
                    i32.and
                    local.tee 9
                    i32.const 1
                    i32.shl
                    local.tee 2
                    i32.add
                    local.set 3
                    local.get 2
                    local.get 4
                    i32.add
                    local.set 2
                    i32.const 0
                    local.set 6
                    loop  ;; label = @9
                      local.get 4
                      local.get 6
                      i32.const 1
                      i32.shl
                      local.tee 17
                      i32.add
                      local.get 7
                      local.get 17
                      i32.add
                      v128.load align=1
                      local.tee 23
                      i32.const 8
                      i16x8.shl
                      local.get 23
                      local.get 23
                      i8x16.shuffle 1 3 5 7 9 11 13 15 0 0 0 0 0 0 0 0
                      i16x8.extend_low_i8x16_u
                      v128.or
                      v128.store align=2
                      local.get 6
                      i32.const 8
                      i32.add
                      local.tee 6
                      local.get 9
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 9
                    local.get 16
                    i32.eq
                    br_if 2 (;@6;)
                    br 1 (;@7;)
                  end
                  local.get 4
                  local.set 2
                  local.get 7
                  local.set 3
                end
                loop  ;; label = @7
                  local.get 2
                  local.get 3
                  i32.load16_u align=1
                  local.tee 7
                  i32.const 8
                  i32.shl
                  local.get 7
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.store16
                  local.get 3
                  i32.const 2
                  i32.add
                  local.set 3
                  local.get 2
                  i32.const 2
                  i32.add
                  local.tee 2
                  local.get 11
                  i32.lt_u
                  br_if 0 (;@7;)
                end
              end
              local.get 0
              local.get 4
              i32.store offset=700
              local.get 5
              i32.load offset=4
              local.set 2
            end
            i32.const 16
            i32.shl
            local.get 15
            i32.const 24
            i32.shl
            i32.or
            local.get 22
            i32.const 8
            i32.shl
            i32.or
            local.tee 6
            local.get 8
            i32.or
            local.tee 3
            if  ;; label = @5
              local.get 2
              local.get 3
              i32.le_u
              br_if 2 (;@3;)
              local.get 2
              local.get 3
              i32.sub
              local.get 0
              i32.load16_u offset=692
              local.tee 2
              i32.const 1
              i32.shl
              i32.lt_u
              br_if 2 (;@3;)
              local.get 14
              i32.const 2
              i32.const 0
              local.get 2
              i32.const 0
              local.get 5
              i32.const 12
              i32.add
              call $fn_276
              local.set 4
              local.get 5
              i32.load offset=12
              br_if 3 (;@2;)
              local.get 5
              i32.load offset=8
              local.set 10
              block  ;; label = @6
                local.get 0
                i32.load16_u offset=692
                local.tee 2
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                local.get 10
                i32.add
                local.set 7
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 4
                    i32.const -1
                    i32.xor
                    local.tee 3
                    local.get 4
                    local.get 2
                    i32.const 1
                    i32.shl
                    local.tee 9
                    i32.add
                    local.tee 11
                    local.get 4
                    i32.const 2
                    i32.add
                    local.tee 2
                    local.get 2
                    local.get 11
                    i32.lt_u
                    select
                    i32.add
                    local.tee 15
                    i32.const 62
                    i32.lt_u
                    br_if 0 (;@8;)
                    local.get 6
                    local.get 10
                    i32.add
                    local.get 8
                    i32.add
                    local.tee 6
                    local.get 3
                    local.get 4
                    local.get 9
                    i32.add
                    local.tee 8
                    local.get 2
                    local.get 2
                    local.get 8
                    i32.lt_u
                    select
                    i32.add
                    i32.const -2
                    i32.and
                    local.tee 3
                    i32.add
                    i32.const 2
                    i32.add
                    local.get 4
                    i32.gt_u
                    local.get 6
                    local.get 2
                    local.get 3
                    i32.add
                    i32.lt_u
                    i32.and
                    br_if 0 (;@8;)
                    local.get 7
                    local.get 15
                    i32.const 1
                    i32.shr_u
                    i32.const 1
                    i32.add
                    local.tee 9
                    i32.const -8
                    i32.and
                    local.tee 8
                    i32.const 1
                    i32.shl
                    local.tee 2
                    i32.add
                    local.set 3
                    local.get 2
                    local.get 4
                    i32.add
                    local.set 2
                    i32.const 0
                    local.set 6
                    loop  ;; label = @9
                      local.get 4
                      local.get 6
                      i32.const 1
                      i32.shl
                      local.tee 15
                      i32.add
                      local.get 7
                      local.get 15
                      i32.add
                      v128.load align=1
                      local.tee 23
                      i32.const 8
                      i16x8.shl
                      local.get 23
                      local.get 23
                      i8x16.shuffle 1 3 5 7 9 11 13 15 0 0 0 0 0 0 0 0
                      i16x8.extend_low_i8x16_u
                      v128.or
                      v128.store align=2
                      local.get 6
                      i32.const 8
                      i32.add
                      local.tee 6
                      local.get 8
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 8
                    local.get 9
                    i32.eq
                    br_if 2 (;@6;)
                    br 1 (;@7;)
                  end
                  local.get 4
                  local.set 2
                  local.get 7
                  local.set 3
                end
                loop  ;; label = @7
                  local.get 2
                  local.get 3
                  i32.load16_u align=1
                  local.tee 7
                  i32.const 8
                  i32.shl
                  local.get 7
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.store16
                  local.get 3
                  i32.const 2
                  i32.add
                  local.set 3
                  local.get 2
                  i32.const 2
                  i32.add
                  local.tee 2
                  local.get 11
                  i32.lt_u
                  br_if 0 (;@7;)
                end
              end
              local.get 0
              local.get 4
              i32.store offset=696
              local.get 5
              i32.load offset=4
              local.set 2
            end
            i32.const 16
            i32.shl
            local.get 18
            i32.const 24
            i32.shl
            i32.or
            local.get 20
            i32.const 8
            i32.shl
            i32.or
            local.tee 6
            local.get 13
            i32.or
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            local.get 3
            i32.le_u
            br_if 1 (;@3;)
            local.get 2
            local.get 3
            i32.sub
            local.get 0
            i32.load16_u offset=704
            local.tee 2
            i32.const 1
            i32.shl
            i32.lt_u
            br_if 1 (;@3;)
            local.get 14
            i32.const 2
            i32.const 0
            local.get 2
            i32.const 0
            local.get 5
            i32.const 12
            i32.add
            call $fn_276
            local.set 4
            local.get 5
            i32.load offset=12
            br_if 2 (;@2;)
            local.get 5
            i32.load offset=8
            local.set 10
            block  ;; label = @5
              local.get 0
              i32.load16_u offset=704
              local.tee 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              local.get 10
              i32.add
              local.set 7
              block  ;; label = @6
                block  ;; label = @7
                  local.get 4
                  i32.const -1
                  i32.xor
                  local.tee 3
                  local.get 4
                  local.get 2
                  i32.const 1
                  i32.shl
                  local.tee 11
                  i32.add
                  local.tee 8
                  local.get 4
                  i32.const 2
                  i32.add
                  local.tee 2
                  local.get 2
                  local.get 8
                  i32.lt_u
                  select
                  i32.add
                  local.tee 9
                  i32.const 62
                  i32.lt_u
                  br_if 0 (;@7;)
                  local.get 6
                  local.get 10
                  i32.add
                  local.get 13
                  i32.add
                  local.tee 6
                  local.get 3
                  local.get 4
                  local.get 11
                  i32.add
                  local.tee 13
                  local.get 2
                  local.get 2
                  local.get 13
                  i32.lt_u
                  select
                  i32.add
                  i32.const -2
                  i32.and
                  local.tee 3
                  i32.add
                  i32.const 2
                  i32.add
                  local.get 4
                  i32.gt_u
                  local.get 6
                  local.get 2
                  local.get 3
                  i32.add
                  i32.lt_u
                  i32.and
                  br_if 0 (;@7;)
                  local.get 7
                  local.get 9
                  i32.const 1
                  i32.shr_u
                  i32.const 1
                  i32.add
                  local.tee 11
                  i32.const -8
                  i32.and
                  local.tee 13
                  i32.const 1
                  i32.shl
                  local.tee 3
                  i32.add
                  local.set 2
                  local.get 3
                  local.get 4
                  i32.add
                  local.set 3
                  i32.const 0
                  local.set 6
                  loop  ;; label = @8
                    local.get 4
                    local.get 6
                    i32.const 1
                    i32.shl
                    local.tee 9
                    i32.add
                    local.get 7
                    local.get 9
                    i32.add
                    v128.load align=1
                    local.tee 23
                    i32.const 8
                    i16x8.shl
                    local.get 23
                    local.get 23
                    i8x16.shuffle 1 3 5 7 9 11 13 15 0 0 0 0 0 0 0 0
                    i16x8.extend_low_i8x16_u
                    v128.or
                    v128.store align=2
                    local.get 6
                    i32.const 8
                    i32.add
                    local.tee 6
                    local.get 13
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  local.get 11
                  local.get 13
                  i32.eq
                  br_if 2 (;@5;)
                  br 1 (;@6;)
                end
                local.get 4
                local.set 3
                local.get 7
                local.set 2
              end
              loop  ;; label = @6
                local.get 3
                local.get 2
                i32.load16_u align=1
                local.tee 7
                i32.const 8
                i32.shl
                local.get 7
                i32.const 8
                i32.shr_u
                i32.or
                i32.store16
                local.get 2
                i32.const 2
                i32.add
                local.set 2
                local.get 3
                i32.const 2
                i32.add
                local.tee 3
                local.get 8
                i32.lt_u
                br_if 0 (;@6;)
              end
            end
            local.get 0
            local.get 4
            i32.store offset=708
            local.get 5
            i32.load offset=4
            local.set 2
          end
          local.get 12
          local.get 2
          i32.store offset=16
          local.get 12
          local.get 10
          i32.store offset=12
          local.get 0
          local.get 12
          i32.store offset=916
          i32.const 0
          local.set 2
          local.get 0
          local.get 14
          i32.const 4
          i32.const 0
          local.get 0
          i32.load16_u offset=704
          i32.const 0
          local.get 5
          i32.const 12
          i32.add
          call $fn_365
          i32.store offset=716
          local.get 5
          i32.load offset=12
          br_if 1 (;@2;)
          local.get 0
          i32.const 0
          call $fn_5552
          i32.eqz
          br_if 2 (;@1;)
        end
        local.get 5
        i32.const 8
        i32.store offset=12
      end
      local.get 1
      local.get 5
      i32.const 8
      i32.add
      call $fn_512
      local.get 12
      if  ;; label = @2
        local.get 14
        local.get 12
        local.get 14
        i32.load offset=8
        call_indirect (type 2)
      end
      local.get 0
      i32.const 0
      i32.store offset=916
      local.get 5
      i32.load offset=12
      local.set 2
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 10285
  ;; Initial table slot: 1853
  (func $fn_10285 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=852
        local.tee 3
        if  ;; label = @3
          local.get 1
          local.get 0
          i32.load offset=28
          i32.lt_u
          br_if 1 (;@2;)
          i32.const 6
          return
        end
        local.get 1
        local.get 0
        i32.load offset=848
        i32.lt_u
        br_if 1 (;@1;)
        i32.const 6
        return
      end
      local.get 3
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      i32.load
      local.set 1
    end
    i32.const 2
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=844
            i32.const 1
            i32.sub
            br_table 0 (;@4;) 0 (;@4;) 1 (;@3;) 3 (;@1;)
          end
          local.get 2
          local.get 0
          i32.load offset=836
          local.get 1
          i32.const 48
          i32.mul
          i32.add
          local.tee 1
          i32.load8_u offset=52
          local.tee 8
          i32.store16
          local.get 2
          local.get 1
          i32.load8_u offset=53
          local.tee 6
          i32.store16 offset=2
          local.get 2
          local.get 1
          i32.load8_s offset=24
          local.tee 9
          i32.const 6
          i32.shl
          local.tee 4
          i32.store offset=12
          local.get 2
          local.get 1
          i32.load8_s offset=25
          local.tee 7
          i32.const 6
          i32.shl
          local.tee 3
          i32.store offset=16
          local.get 1
          i32.load8_s offset=33
          local.set 5
          block  ;; label = @4
            local.get 2
            block (result i32)  ;; label = @5
              local.get 7
              i32.const 0
              i32.gt_s
              if  ;; label = @6
                local.get 5
                i32.const 0
                i32.ge_s
                br_if 2 (;@4;)
                i32.const 0
                local.get 3
                i32.sub
                br 1 (;@5;)
              end
              local.get 7
              local.get 9
              i32.or
              i32.const 255
              i32.and
              br_if 1 (;@4;)
              local.get 1
              i32.load8_s offset=32
              local.tee 3
              local.get 5
              i32.or
              i32.const 255
              i32.and
              if  ;; label = @6
                local.get 2
                local.get 3
                i32.const 6
                i32.shl
                local.tee 4
                i32.store offset=12
                local.get 5
                i32.const 6
                i32.shl
                br 1 (;@5;)
              end
              local.get 2
              local.get 6
              i32.const 6
              i32.shl
              local.tee 4
              i32.store offset=12
              i32.const 0
            end
            local.tee 3
            i32.store offset=16
          end
          local.get 2
          local.get 4
          local.get 3
          i32.sub
          i32.store offset=20
          local.get 3
          local.get 4
          i32.eq
          if  ;; label = @4
            local.get 2
            local.get 6
            i32.const 6
            i32.shl
            local.tee 4
            i32.store offset=20
            local.get 2
            local.get 3
            local.get 4
            i32.sub
            i32.store offset=16
          end
          local.get 2
          local.get 1
          i32.load8_s offset=31
          local.get 1
          i32.load8_u offset=26
          local.get 1
          i32.load8_s offset=30
          i32.add
          i32.add
          i32.const 6
          i32.shl
          i32.store offset=24
          local.get 2
          local.get 8
          i32.const 6
          i32.shl
          local.get 0
          i32.load16_u offset=178
          call $fn_295
          i32.store offset=4
          local.get 2
          i32.load16_u offset=2
          i32.const 6
          i32.shl
          local.get 0
          i32.load16_u offset=178
          call $fn_295
          local.set 1
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=912
        local.get 0
        i32.load offset=836
        local.get 1
        i32.const 2
        i32.shl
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
        local.tee 3
        i32.const 4
        i32.add
        i32.lt_u
        if  ;; label = @3
          i32.const 3
          return
        end
        local.get 0
        i32.load offset=104
        local.tee 1
        local.get 0
        i32.load offset=908
        local.get 3
        i32.add
        call $fn_312
        local.tee 3
        br_if 1 (;@1;)
        local.get 1
        i32.const 4
        call $fn_453
        local.tee 3
        br_if 1 (;@1;)
        local.get 1
        call $fn_511
        local.set 3
        local.get 1
        call $fn_511
        drop
        local.get 1
        call $fn_379
        local.get 2
        local.get 3
        i32.store16 offset=2
        local.get 2
        local.get 3
        i32.store16
        local.get 3
        i32.const 6
        i32.shl
        local.get 0
        i32.load16_u offset=178
        call $fn_295
        local.set 1
        local.get 2
        local.get 0
        i64.load16_s offset=220
        local.tee 10
        local.get 1
        i64.extend_i32_s
        local.tee 11
        i64.mul
        local.tee 12
        local.get 12
        i64.const 63
        i64.shr_s
        i64.add
        i64.const 32768
        i64.add
        i64.const 16
        i64.shr_u
        i64.store32 offset=12
        local.get 2
        local.get 0
        i64.load16_s offset=222
        local.tee 12
        local.get 11
        i64.mul
        local.tee 13
        local.get 13
        i64.const 63
        i64.shr_s
        i64.add
        i64.const 32768
        i64.add
        i64.const 16
        i64.shr_u
        i64.store32 offset=16
        local.get 2
        local.get 0
        i64.load16_s offset=224
        local.get 10
        local.get 12
        i64.sub
        i64.add
        local.get 11
        i64.mul
        local.tee 10
        local.get 10
        i64.const 63
        i64.shr_s
        i64.add
        i64.const 32768
        i64.add
        i64.const 16
        i64.shr_u
        i64.store32 offset=20
        local.get 0
        i64.load16_u offset=226
        local.set 10
        local.get 2
        local.get 1
        i32.store offset=4
        local.get 2
        local.get 10
        local.get 11
        i64.mul
        local.tee 11
        local.get 11
        i64.const 63
        i64.shr_s
        i64.add
        i64.const 32768
        i64.add
        i64.const 16
        i64.shr_u
        i64.store32 offset=24
      end
      local.get 2
      local.get 1
      i32.store offset=8
      i32.const 0
      local.set 3
    end
    local.get 3)
  ;; Function 10286
  ;; Initial table slot: 1852
  (func $fn_10286 (type 5) (param i32 i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 2
    call $fn_5713)
  ;; Function 10287
  ;; Public source: tt_face_free_sbit | third_party/externals/freetype/src/sfnt/sfnt.c | match: exact
  ;; Initial table slot: 1851
  (func $fn_10287 (type 0) (param i32)
    local.get 0
    i32.load offset=104
    local.get 0
    i32.const 836
    i32.add
    call $fn_512
    local.get 0
    i32.const 0
    i32.store offset=848
    local.get 0
    i64.const 0
    i64.store offset=840 align=4)
  ;; Function 10288
  ;; Public source: tt_face_load_sbit | third_party/externals/freetype/src/sfnt/sfnt.c | match: exact
  ;; Initial table slot: 1850
  (func $fn_10288 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=836 align=4
    local.get 0
    i32.const 836
    i32.add
    local.set 6
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.const 1128418371
          local.get 1
          local.get 4
          i32.const 12
          i32.add
          local.get 0
          i32.load offset=556
          call_indirect (type 8)
          i32.eqz
          if  ;; label = @4
            i32.const 2
            local.set 2
            br 1 (;@3;)
          end
          i32.const 1
          local.set 2
          local.get 0
          i32.const 1161972803
          local.get 1
          local.get 4
          i32.const 12
          i32.add
          local.tee 3
          local.get 0
          i32.load offset=556
          call_indirect (type 8)
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.const 1651273571
          local.get 1
          local.get 3
          local.get 0
          i32.load offset=556
          call_indirect (type 8)
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.const 1935829368
          local.get 1
          local.get 3
          local.get 0
          i32.load offset=556
          call_indirect (type 8)
          local.tee 2
          br_if 1 (;@2;)
          i32.const 3
          local.set 2
        end
        local.get 0
        local.get 2
        i32.store offset=844
        i32.const 3
        local.set 2
        local.get 4
        i32.load offset=12
        i32.const 8
        i32.lt_u
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=8
        local.set 7
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.load offset=844
                  local.tee 2
                  i32.const 1
                  i32.sub
                  br_table 0 (;@7;) 0 (;@7;) 1 (;@6;) 3 (;@4;)
                end
                local.get 1
                local.get 4
                i32.load offset=12
                local.get 6
                call $fn_726
                local.tee 2
                br_if 4 (;@2;)
                local.get 0
                local.get 4
                i32.load offset=12
                local.tee 3
                i32.store offset=840
                local.get 0
                i32.load offset=836
                local.tee 2
                i32.load8_u offset=4
                local.set 5
                local.get 2
                i32.load8_u offset=5
                local.get 2
                i32.load8_u offset=6
                local.set 9
                local.get 2
                i32.load8_u offset=7
                local.set 10
                local.get 2
                i32.load8_u offset=1
                i32.const 16
                i32.shl
                local.get 2
                i32.load8_u
                i32.const 24
                i32.shl
                i32.or
                i32.const 65536
                i32.or
                i32.const 196608
                i32.ne
                if  ;; label = @7
                  local.get 2
                  i32.load16_u offset=2 align=1
                  local.tee 2
                  i32.const 8
                  i32.shl
                  local.get 2
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.const 256
                  i32.or
                  i32.const 65535
                  i32.and
                  i32.const 768
                  i32.ne
                  br_if 4 (;@3;)
                end
                i32.const 3
                local.set 2
                i32.const 16
                i32.shl
                local.get 5
                i32.const 24
                i32.shl
                i32.or
                local.tee 5
                br_if 4 (;@2;)
                local.get 3
                local.get 9
                i32.const 8
                i32.shl
                local.get 10
                i32.or
                local.tee 2
                i32.const 48
                i32.mul
                i32.const 8
                i32.or
                i32.ge_u
                if  ;; label = @7
                  local.get 2
                  local.get 5
                  i32.or
                  local.set 3
                  br 2 (;@5;)
                end
                local.get 3
                i32.const 8
                i32.sub
                i32.const 48
                i32.div_u
                local.set 3
                br 1 (;@5;)
              end
              local.get 1
              i32.const 8
              call $fn_453
              local.tee 2
              br_if 3 (;@2;)
              local.get 1
              call $fn_511
              local.get 1
              call $fn_511
              local.set 3
              local.get 1
              call $fn_650
              local.set 5
              local.get 1
              call $fn_379
              i32.eqz
              br_if 2 (;@3;)
              i32.const 3
              local.set 2
              local.get 3
              i32.const 1
              i32.ne
              local.get 3
              i32.const 3
              i32.ne
              i32.and
              br_if 3 (;@2;)
              local.get 5
              i32.const 65535
              i32.gt_u
              br_if 3 (;@2;)
              local.get 3
              i32.const 3
              i32.eq
              if  ;; label = @6
                local.get 0
                local.get 0
                i32.load offset=8
                i32.const 262144
                i32.or
                i32.store offset=8
              end
              local.get 4
              i32.load offset=12
              local.set 3
              local.get 1
              local.get 1
              i32.load offset=8
              i32.const 8
              i32.sub
              call $fn_312
              local.tee 2
              br_if 3 (;@2;)
              local.get 0
              local.get 3
              i32.const 8
              i32.sub
              i32.const 2
              i32.shr_u
              local.get 5
              local.get 5
              i32.const 2
              i32.shl
              i32.const 8
              i32.add
              local.get 3
              i32.gt_u
              select
              local.tee 3
              i32.const 2
              i32.shl
              i32.const 8
              i32.add
              local.tee 2
              i32.store offset=840
              local.get 1
              local.get 2
              local.get 6
              call $fn_726
              local.tee 2
              br_if 3 (;@2;)
            end
            local.get 0
            local.get 3
            i32.store offset=848
            local.get 0
            i32.load offset=844
            local.set 2
          end
          local.get 0
          i64.const 0
          i64.store offset=908 align=4
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              block (result i32)  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    br_table 4 (;@4;) 1 (;@7;) 1 (;@7;) 0 (;@8;) 1 (;@7;)
                  end
                  local.get 0
                  local.get 7
                  i32.store offset=908
                  local.get 4
                  i32.load offset=12
                  br 1 (;@6;)
                end
                block  ;; label = @7
                  local.get 0
                  i32.const 1128416340
                  local.get 1
                  local.get 4
                  i32.const 8
                  i32.add
                  local.tee 2
                  local.get 0
                  i32.load offset=556
                  call_indirect (type 8)
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.const 1161970772
                  local.get 1
                  local.get 2
                  local.get 0
                  i32.load offset=556
                  call_indirect (type 8)
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.const 1650745716
                  local.get 1
                  local.get 2
                  local.get 0
                  i32.load offset=556
                  call_indirect (type 8)
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load offset=912
                  local.set 1
                  br 2 (;@5;)
                end
                local.get 0
                local.get 1
                i32.load offset=8
                i32.store offset=908
                local.get 4
                i32.load offset=8
              end
              local.tee 1
              i32.store offset=912
            end
            i32.const 0
            local.set 2
            local.get 1
            br_if 3 (;@1;)
          end
          i32.const 0
          local.set 2
          local.get 0
          i32.const 0
          i32.store offset=848
          br 2 (;@1;)
        end
        i32.const 2
        local.set 2
      end
      local.get 6
      i32.load
      if  ;; label = @2
        local.get 1
        local.get 6
        call $fn_512
      end
      local.get 0
      i64.const 0
      i64.store offset=840 align=4
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 10289
  ;; Public source: tt_face_load_hmtx | third_party/externals/freetype/src/sfnt/sfnt.c | match: exact
  ;; Initial table slot: 1849
  (func $fn_10289 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    block (result i32)  ;; label = @1
      local.get 2
      if  ;; label = @2
        i32.const 804
        local.set 2
        i32.const 904
        local.set 4
        i32.const 1447908440
        i32.const 1986884728
        local.get 0
        i32.load8_u offset=356
        select
        br 1 (;@1;)
      end
      i32.const 800
      local.set 2
      i32.const 900
      local.set 4
      i32.const 1213027416
      i32.const 1752003704
      local.get 0
      i32.load8_u offset=264
      select
    end
    local.get 1
    local.get 3
    i32.const 12
    i32.add
    local.get 0
    i32.load offset=556
    call_indirect (type 8)
    local.tee 5
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 2
      i32.add
      local.get 3
      i32.load offset=12
      i32.store
      local.get 0
      local.get 4
      i32.add
      local.get 1
      i32.load offset=8
      i32.store
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 5)
  ;; Function 10290
  ;; Public source: tt_face_load_font_dir | third_party/externals/freetype/src/sfnt/sfnt.c | match: exact
  ;; Initial table slot: 1848
  (func $fn_10290 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.load offset=28
    local.set 9
    local.get 3
    local.get 1
    i32.load offset=8
    i32.store offset=24
    local.get 3
    local.get 1
    local.get 3
    i32.const 8
    i32.add
    call $fn_496
    i32.store offset=12
    block  ;; label = @1
      local.get 3
      i32.load offset=8
      local.tee 2
      br_if 0 (;@1;)
      local.get 3
      local.get 1
      i32.const 315552
      local.get 3
      i32.const 12
      i32.add
      call $fn_609
      local.tee 2
      i32.store offset=8
      local.get 2
      br_if 0 (;@1;)
      i32.const 1330926671
      local.set 2
      block  ;; label = @2
        local.get 3
        i32.load offset=12
        i32.const 1330926671
        i32.ne
        if  ;; label = @3
          local.get 3
          local.get 1
          local.get 3
          i32.load offset=24
          local.tee 5
          i32.const 12
          i32.add
          call $fn_312
          local.tee 2
          i32.store offset=44
          local.get 2
          br_if 2 (;@1;)
          i32.const 2
          local.set 2
          local.get 3
          i32.load16_u offset=16
          i32.eqz
          br_if 2 (;@1;)
          local.get 5
          i32.const 28
          i32.add
          local.set 10
          i32.const 0
          local.set 5
          loop  ;; label = @4
            block  ;; label = @5
              local.get 3
              local.get 1
              i32.const 315584
              local.get 3
              i32.const 28
              i32.add
              call $fn_609
              local.tee 2
              i32.store offset=44
              local.get 2
              if  ;; label = @6
                local.get 3
                local.get 5
                i32.store16 offset=16
                br 1 (;@5;)
              end
              block  ;; label = @6
                local.get 1
                i32.load offset=4
                local.tee 11
                local.get 3
                i32.load offset=36
                local.tee 7
                i32.lt_u
                br_if 0 (;@6;)
                local.get 3
                i32.load offset=28
                local.set 2
                block  ;; label = @7
                  local.get 3
                  i32.load offset=40
                  local.tee 12
                  local.get 11
                  local.get 7
                  i32.sub
                  i32.le_u
                  br_if 0 (;@7;)
                  local.get 2
                  i32.const 1752003703
                  i32.le_s
                  if  ;; label = @8
                    local.get 2
                    i32.const 1213027416
                    i32.eq
                    br_if 1 (;@7;)
                    local.get 2
                    i32.const 1447908440
                    i32.eq
                    br_if 1 (;@7;)
                    br 2 (;@6;)
                  end
                  local.get 2
                  i32.const 1986884728
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 2
                  i32.const 1752003704
                  i32.ne
                  br_if 1 (;@6;)
                end
                local.get 4
                i32.const 1
                i32.add
                local.set 4
                block  ;; label = @7
                  local.get 2
                  i32.const 1651008867
                  i32.le_s
                  if  ;; label = @8
                    local.get 2
                    i32.const 1296389185
                    i32.eq
                    br_if 1 (;@7;)
                    local.get 2
                    i32.const 1397313095
                    i32.ne
                    br_if 2 (;@6;)
                    i32.const 1
                    local.set 13
                    br 2 (;@6;)
                  end
                  local.get 2
                  i32.const 1751474532
                  i32.ne
                  local.get 2
                  i32.const 1651008868
                  i32.ne
                  i32.and
                  br_if 1 (;@6;)
                  local.get 12
                  i32.const 54
                  i32.lt_u
                  if  ;; label = @8
                    i32.const 142
                    local.set 2
                    br 7 (;@1;)
                  end
                  local.get 3
                  local.get 1
                  local.get 7
                  i32.const 12
                  i32.add
                  call $fn_312
                  local.tee 2
                  i32.store offset=44
                  local.get 2
                  br_if 6 (;@1;)
                  local.get 1
                  local.get 3
                  i32.const 44
                  i32.add
                  call $fn_496
                  drop
                  local.get 3
                  i32.load offset=44
                  local.tee 2
                  br_if 6 (;@1;)
                  local.get 3
                  local.get 1
                  local.get 10
                  local.get 5
                  i32.const 4
                  i32.shl
                  i32.add
                  call $fn_312
                  local.tee 2
                  i32.store offset=44
                  i32.const 1
                  local.set 8
                  local.get 2
                  i32.eqz
                  br_if 1 (;@6;)
                  br 6 (;@1;)
                end
                i32.const 1
                local.set 6
              end
              local.get 5
              i32.const 1
              i32.add
              local.tee 5
              local.get 3
              i32.load16_u offset=16
              i32.lt_u
              br_if 1 (;@4;)
            end
          end
          i32.const 2
          local.set 2
          local.get 4
          i32.const 65535
          i32.and
          i32.eqz
          br_if 2 (;@1;)
          local.get 8
          i32.eqz
          if  ;; label = @4
            i32.const 142
            local.set 2
            local.get 13
            i32.eqz
            br_if 3 (;@1;)
            local.get 6
            i32.eqz
            br_if 3 (;@1;)
          end
          local.get 3
          i32.const 0
          i32.store offset=8
          local.get 3
          i32.load offset=12
          local.set 2
          br 1 (;@2;)
        end
        local.get 3
        i32.load16_u offset=16
        local.tee 4
        br_if 0 (;@2;)
        i32.const 2
        local.set 2
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      i32.store offset=148
      local.get 0
      local.get 4
      i32.store16 offset=152
      local.get 0
      local.get 9
      i32.const 16
      i32.const 0
      local.get 4
      i32.const 65535
      i32.and
      i32.const 0
      local.get 3
      i32.const 8
      i32.add
      call $fn_276
      i32.store offset=156
      local.get 3
      i32.load offset=8
      local.tee 2
      br_if 0 (;@1;)
      local.get 3
      local.get 1
      local.get 3
      i32.load offset=24
      i32.const 12
      i32.add
      call $fn_312
      local.tee 2
      i32.store offset=8
      local.get 2
      br_if 0 (;@1;)
      local.get 3
      local.get 1
      local.get 3
      i32.load16_u offset=16
      i32.const 4
      i32.shl
      call $fn_453
      local.tee 2
      i32.store offset=8
      local.get 2
      br_if 0 (;@1;)
      local.get 3
      i32.load16_u offset=16
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store16 offset=152
        local.get 1
        call $fn_379
        i32.const 2
        local.set 2
        br 1 (;@1;)
      end
      i32.const 0
      local.set 9
      i32.const 0
      local.set 6
      loop  ;; label = @2
        local.get 1
        call $fn_650
        local.set 4
        local.get 1
        call $fn_650
        local.set 11
        local.get 1
        call $fn_650
        local.set 7
        local.get 1
        call $fn_650
        local.set 8
        block  ;; label = @3
          local.get 1
          i32.load offset=4
          local.tee 2
          local.get 7
          i32.lt_u
          br_if 0 (;@3;)
          local.get 2
          local.get 7
          i32.sub
          local.tee 2
          local.get 8
          i32.lt_u
          if  ;; label = @4
            block  ;; label = @5
              local.get 4
              i32.const 1752003703
              i32.le_s
              if  ;; label = @6
                local.get 4
                i32.const 1213027416
                i32.eq
                br_if 1 (;@5;)
                local.get 4
                i32.const 1447908440
                i32.eq
                br_if 1 (;@5;)
                br 3 (;@3;)
              end
              local.get 4
              i32.const 1986884728
              i32.eq
              br_if 0 (;@5;)
              local.get 4
              i32.const 1752003704
              i32.ne
              br_if 2 (;@3;)
            end
            local.get 2
            i32.const -4
            i32.and
            local.set 8
          end
          local.get 0
          i32.load offset=156
          local.set 10
          block  ;; label = @4
            local.get 6
            i32.const 65535
            i32.and
            local.tee 5
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 5
              br 1 (;@4;)
            end
            i32.const 0
            local.set 2
            loop  ;; label = @5
              local.get 10
              local.get 2
              i32.const 4
              i32.shl
              i32.add
              i32.load
              local.get 4
              i32.eq
              br_if 2 (;@3;)
              local.get 2
              i32.const 1
              i32.add
              local.tee 2
              local.get 5
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 10
          local.get 5
          i32.const 4
          i32.shl
          i32.add
          local.tee 2
          local.get 8
          i32.store offset=12
          local.get 2
          local.get 7
          i32.store offset=8
          local.get 2
          local.get 11
          i32.store offset=4
          local.get 2
          local.get 4
          i32.store
          local.get 6
          i32.const 1
          i32.add
          local.set 6
        end
        local.get 3
        i32.load16_u offset=16
        local.get 9
        i32.const 1
        i32.add
        local.tee 9
        i32.const 65535
        i32.and
        i32.gt_u
        br_if 0 (;@2;)
      end
      local.get 0
      local.get 6
      i32.store16 offset=152
      local.get 1
      call $fn_379
      local.get 3
      i32.load offset=8
      i32.const 2
      local.get 6
      i32.const 65535
      i32.and
      select
      local.set 2
    end
    local.get 3
    i32.const 48
    i32.add
    global.set 0
    local.get 2)
  ;; Function 10291
  ;; Initial table slot: 1847
  (func $fn_10291 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=856
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=864
      local.tee 11
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=860
      local.tee 7
      i32.const 10
      i32.lt_u
      br_if 0 (;@1;)
      local.get 4
      local.get 7
      i32.add
      local.set 9
      local.get 4
      i32.const 4
      i32.add
      local.set 3
      local.get 4
      i32.const 10
      i32.add
      local.set 5
      local.get 1
      i32.const 16
      i32.shl
      local.get 2
      i32.or
      local.set 10
      local.get 0
      i32.load offset=868
      local.set 13
      i32.const 1
      local.set 8
      loop  ;; label = @2
        local.get 9
        local.get 3
        i32.load8_u offset=3
        local.get 3
        local.get 3
        i32.load8_u offset=2
        i32.const 8
        i32.shl
        i32.add
        i32.add
        local.tee 1
        local.get 1
        local.get 9
        i32.gt_u
        select
        local.set 7
        block  ;; label = @3
          local.get 8
          local.get 13
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.load8_u offset=4
          br_if 0 (;@3;)
          local.get 3
          i32.load8_u offset=5
          local.set 14
          local.get 7
          local.get 3
          i32.const 14
          i32.add
          local.tee 2
          i32.sub
          local.tee 4
          i32.const 6
          i32.div_s
          local.get 3
          i32.load8_u offset=7
          local.get 5
          i32.load8_u
          i32.const 8
          i32.shl
          i32.or
          local.tee 1
          local.get 4
          local.get 1
          i32.const 6
          i32.mul
          i32.lt_s
          select
          local.set 3
          block  ;; label = @4
            local.get 0
            i32.load offset=872
            local.get 8
            i32.and
            if  ;; label = @5
              i32.const 0
              local.set 5
              local.get 3
              i32.eqz
              br_if 2 (;@3;)
              loop  ;; label = @6
                local.get 2
                local.get 3
                local.get 5
                i32.add
                i32.const 1
                i32.shr_u
                local.tee 12
                i32.const 6
                i32.mul
                i32.add
                local.tee 1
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
                local.tee 4
                local.get 10
                i32.eq
                br_if 2 (;@4;)
                local.get 12
                i32.const 1
                i32.add
                local.get 5
                local.get 4
                local.get 10
                i32.lt_u
                local.tee 1
                select
                local.tee 5
                local.get 3
                local.get 12
                local.get 1
                select
                local.tee 3
                i32.lt_u
                br_if 0 (;@6;)
              end
              br 2 (;@3;)
            end
            local.get 3
            i32.eqz
            br_if 1 (;@3;)
            loop  ;; label = @5
              local.get 10
              local.get 2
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
              i32.eq
              if  ;; label = @6
                local.get 2
                local.set 1
                br 2 (;@4;)
              end
              local.get 2
              i32.const 6
              i32.add
              local.set 2
              local.get 3
              i32.const 1
              i32.sub
              local.tee 3
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          local.get 1
          i32.load16_u offset=4 align=1
          local.tee 1
          i32.const 8
          i32.shl
          local.get 1
          i32.const 8
          i32.shr_u
          i32.or
          i32.extend16_s
          i32.const 0
          local.get 6
          local.get 14
          i32.const 8
          i32.and
          select
          i32.add
          local.set 6
        end
        local.get 11
        i32.const 1
        i32.sub
        local.tee 11
        i32.eqz
        br_if 1 (;@1;)
        local.get 8
        i32.const 1
        i32.shl
        local.set 8
        local.get 7
        local.tee 3
        i32.const 6
        i32.add
        local.tee 5
        local.get 9
        i32.le_u
        br_if 0 (;@2;)
      end
    end
    local.get 6)
  ;; Function 10292
  ;; Public source: tt_face_free_ps_names | third_party/externals/freetype/src/sfnt/sfnt.c | match: exact
  ;; Initial table slot: 1846
  (func $fn_10292 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.load offset=100
    local.set 1
    local.get 0
    i32.load16_u offset=678
    if  ;; label = @1
      local.get 0
      i32.load offset=684
      local.tee 2
      if  ;; label = @2
        local.get 1
        local.get 2
        local.get 1
        i32.load offset=8
        call_indirect (type 2)
      end
      local.get 0
      i32.const 0
      i32.store16 offset=678
      local.get 0
      i32.const 0
      i32.store offset=684
    end
    local.get 0
    i32.load16_u offset=680
    if  ;; label = @1
      local.get 0
      i32.load offset=688
      local.tee 2
      if  ;; label = @2
        local.get 1
        local.get 2
        local.get 1
        i32.load offset=8
        call_indirect (type 2)
      end
      local.get 0
      i32.const 0
      i32.store16 offset=680
      local.get 0
      i32.const 0
      i32.store offset=688
    end
    local.get 0
    i32.const 0
    i32.store8 offset=676)
  ;; Function 10293
  ;; Initial table slot: 1844
  (func $fn_10293 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 8
    global.set 0
    i32.const 2
    local.set 7
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=844
            i32.const 1
            i32.sub
            br_table 0 (;@4;) 0 (;@4;) 1 (;@3;) 3 (;@1;)
          end
          local.get 0
          i32.load offset=912
          i32.eqz
          if  ;; label = @4
            i32.const 142
            local.set 7
            br 3 (;@1;)
          end
          local.get 0
          i32.load offset=852
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.get 0
          i32.load offset=104
          local.tee 1
          local.get 0
          i32.load offset=908
          call $fn_312
          local.tee 7
          br_if 2 (;@1;)
          local.get 8
          local.get 1
          i32.store offset=4
          local.get 8
          local.get 0
          i32.store
          local.get 0
          i32.load offset=84
          local.set 1
          local.get 8
          i32.const 0
          i32.store16 offset=16
          local.get 8
          local.get 6
          i32.store offset=12
          local.get 8
          local.get 1
          i32.const 76
          i32.add
          i32.store offset=8
          local.get 8
          local.get 0
          i32.load offset=908
          i32.store offset=20
          local.get 8
          local.get 0
          i32.load offset=912
          i32.store offset=24
          local.get 8
          local.get 0
          i32.load offset=836
          local.tee 4
          i32.store offset=36
          local.get 8
          local.get 4
          local.get 0
          i32.load offset=840
          local.tee 1
          i32.add
          i32.store offset=40
          i32.const 3
          local.set 7
          i32.const 48
          i32.mul
          local.tee 6
          i32.const 55
          i32.add
          local.get 1
          i32.gt_u
          br_if 2 (;@1;)
          local.get 8
          local.get 4
          local.get 6
          i32.add
          local.tee 6
          i32.load offset=8 align=1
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
          local.tee 10
          i32.store offset=28
          local.get 8
          local.get 6
          i32.load offset=16 align=1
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
          local.tee 4
          i32.store offset=32
          local.get 8
          local.get 6
          i32.load8_u offset=54
          i32.store8 offset=18
          local.get 1
          local.get 10
          i32.lt_u
          br_if 2 (;@1;)
          local.get 4
          local.get 1
          local.get 10
          i32.sub
          i32.const 3
          i32.shr_u
          i32.gt_u
          br_if 2 (;@1;)
          local.get 8
          local.get 2
          i32.const 0
          i32.const 0
          i32.const 0
          local.get 3
          i32.const 22
          i32.shr_u
          i32.const 1
          i32.and
          call $fn_5554
          local.tee 7
          i32.eqz
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 0
        i32.load offset=852
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.set 1
        local.get 6
        i32.const 0
        i32.store align=2
        local.get 0
        i32.load offset=16
        local.get 2
        i32.lt_u
        if  ;; label = @3
          i32.const 6
          local.set 7
          br 2 (;@1;)
        end
        local.get 3
        i32.const 22
        i32.shr_u
        i32.const 1
        i32.and
        local.set 12
        local.get 0
        i32.load offset=836
        local.get 1
        i32.const 2
        i32.shl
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
        local.tee 10
        i32.const 4
        i32.add
        local.set 17
        block (result i32)  ;; label = @3
          block  ;; label = @4
            loop  ;; label = @5
              local.get 10
              local.get 0
              i32.load offset=912
              local.tee 1
              i32.ge_u
              if  ;; label = @6
                i32.const 3
                local.set 7
                br 5 (;@1;)
              end
              local.get 2
              i32.const 2
              i32.shl
              local.tee 7
              i32.const 12
              i32.add
              local.get 1
              local.get 10
              i32.sub
              i32.gt_u
              if  ;; label = @6
                i32.const 3
                local.set 7
                br 5 (;@1;)
              end
              local.get 4
              local.get 0
              i32.load offset=908
              local.get 7
              local.get 17
              i32.add
              i32.add
              call $fn_312
              local.tee 7
              br_if 4 (;@1;)
              local.get 4
              i32.const 8
              call $fn_453
              local.tee 7
              br_if 4 (;@1;)
              local.get 4
              call $fn_650
              local.set 1
              local.get 4
              call $fn_650
              local.set 9
              local.get 4
              call $fn_379
              local.get 1
              local.get 9
              i32.eq
              if  ;; label = @6
                i32.const 157
                local.set 7
                br 5 (;@1;)
              end
              local.get 1
              local.get 9
              i32.gt_u
              if  ;; label = @6
                i32.const 3
                local.set 7
                br 5 (;@1;)
              end
              local.get 9
              local.get 1
              i32.sub
              local.tee 13
              i32.const 8
              i32.lt_u
              if  ;; label = @6
                i32.const 3
                local.set 7
                br 5 (;@1;)
              end
              i32.const 3
              local.set 7
              local.get 0
              i32.load offset=912
              local.get 10
              i32.sub
              local.get 9
              i32.lt_u
              br_if 4 (;@1;)
              local.get 4
              local.get 0
              i32.load offset=908
              local.get 1
              local.get 10
              i32.add
              i32.add
              call $fn_312
              local.tee 7
              br_if 4 (;@1;)
              local.get 4
              local.get 13
              call $fn_453
              local.tee 7
              br_if 4 (;@1;)
              local.get 4
              call $fn_511
              local.set 14
              local.get 4
              call $fn_511
              local.set 15
              i32.const 7
              local.set 9
              block  ;; label = @6
                local.get 4
                call $fn_650
                local.tee 1
                i32.const 1718380911
                i32.le_s
                if  ;; label = @7
                  local.get 1
                  i32.const 1685418085
                  i32.ne
                  br_if 3 (;@4;)
                  br 1 (;@6;)
                end
                local.get 1
                i32.const 1785751327
                i32.le_s
                if  ;; label = @7
                  local.get 1
                  i32.const 1718380912
                  i32.ne
                  br_if 3 (;@4;)
                  local.get 16
                  i32.const 1
                  i32.xor
                  local.set 16
                  br 1 (;@6;)
                end
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 1
                    i32.const 1919378027
                    i32.le_s
                    if  ;; label = @9
                      i32.const 2
                      local.get 1
                      i32.const 1785751328
                      i32.eq
                      br_if 6 (;@3;)
                      drop
                      local.get 1
                      i32.const 1886283552
                      i32.ne
                      br_if 5 (;@4;)
                      local.get 0
                      i32.load offset=84
                      i32.const 0
                      i32.const 0
                      i32.const 32
                      local.get 6
                      local.get 4
                      i32.load offset=28
                      local.get 4
                      i32.load offset=32
                      local.get 13
                      i32.const 8
                      i32.sub
                      i32.const 1
                      local.get 12
                      call $fn_5553
                      local.set 7
                      local.get 12
                      br_if 1 (;@8;)
                      local.get 16
                      i32.const 255
                      i32.and
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 7
                      br_if 1 (;@8;)
                      local.get 5
                      i32.load
                      local.tee 9
                      if  ;; label = @10
                        local.get 5
                        i32.load offset=12
                        local.set 7
                        i32.const 0
                        local.set 11
                        local.get 5
                        i32.load offset=4
                        i32.const 2
                        i32.shl
                        local.set 12
                        loop  ;; label = @11
                          local.get 7
                          local.get 12
                          i32.add
                          local.tee 10
                          i32.const 4
                          i32.sub
                          local.tee 1
                          local.get 7
                          i32.gt_u
                          if  ;; label = @12
                            loop  ;; label = @13
                              local.get 1
                              i32.load
                              local.set 9
                              local.get 1
                              local.get 7
                              i32.load
                              i32.store
                              local.get 7
                              local.get 9
                              i32.store
                              local.get 7
                              i32.const 4
                              i32.add
                              local.tee 7
                              local.get 1
                              i32.const 4
                              i32.sub
                              local.tee 1
                              i32.lt_u
                              br_if 0 (;@13;)
                            end
                            local.get 5
                            i32.load
                            local.set 9
                          end
                          local.get 10
                          local.set 7
                          local.get 11
                          i32.const 1
                          i32.add
                          local.tee 11
                          local.get 9
                          i32.lt_u
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 4
                      call $fn_379
                      br 2 (;@7;)
                    end
                    local.get 1
                    i32.const 1919378028
                    i32.eq
                    if  ;; label = @9
                      i32.const 2
                      local.set 7
                      local.get 4
                      call $fn_379
                      br 8 (;@1;)
                    end
                    i32.const 2
                    local.get 1
                    i32.const 1953064550
                    i32.eq
                    br_if 5 (;@3;)
                    drop
                    br 4 (;@4;)
                  end
                  local.get 4
                  call $fn_379
                  local.get 7
                  br_if 6 (;@1;)
                end
                local.get 0
                i32.const 0
                local.get 2
                local.get 8
                local.get 8
                i32.const 46
                i32.add
                local.tee 1
                call $fn_3459
                local.get 6
                local.get 14
                i32.store16 offset=10
                local.get 6
                local.get 14
                i32.store16 offset=4
                local.get 6
                local.get 15
                i32.store16 offset=12
                local.get 6
                local.get 6
                i32.load16_u
                local.get 15
                i32.add
                i32.store16 offset=6
                local.get 6
                local.get 8
                i32.load16_u offset=46
                local.get 0
                i32.load offset=88
                i32.load16_u offset=12
                local.get 0
                i32.load16_u offset=178
                call $fn_400
                i32.store16 offset=8
                local.get 6
                block (result i32)  ;; label = @7
                  local.get 0
                  i32.load8_u offset=305
                  if  ;; label = @8
                    local.get 0
                    i32.const 1
                    local.get 2
                    local.get 8
                    local.get 1
                    call $fn_3459
                    local.get 8
                    i32.load16_u offset=46
                    br 1 (;@7;)
                  end
                  local.get 0
                  i32.load16_u offset=388
                  i32.const 65535
                  i32.ne
                  if  ;; label = @8
                    local.get 0
                    i32.load16_s offset=458
                    local.get 0
                    i32.load16_s offset=460
                    i32.sub
                    local.tee 1
                    local.get 1
                    i32.const 31
                    i32.shr_s
                    local.tee 1
                    i32.xor
                    local.get 1
                    i32.sub
                    br 1 (;@7;)
                  end
                  local.get 0
                  i32.load16_s offset=220
                  local.get 0
                  i32.load16_s offset=222
                  i32.sub
                  local.tee 1
                  local.get 1
                  i32.const 31
                  i32.shr_s
                  local.tee 1
                  i32.xor
                  local.get 1
                  i32.sub
                end
                i32.const 65535
                i32.and
                local.get 0
                i32.load offset=88
                i32.load16_u offset=12
                local.get 0
                i32.load16_u offset=178
                call $fn_400
                i32.store16 offset=14
                br 4 (;@2;)
              end
              local.get 11
              i32.const 4
              i32.eq
              if  ;; label = @6
                i32.const 3
                local.set 9
                br 2 (;@4;)
              end
              local.get 4
              call $fn_511
              local.set 2
              local.get 4
              call $fn_379
              local.get 11
              i32.const 1
              i32.add
              local.set 11
              local.get 0
              i32.load offset=16
              local.get 2
              i32.ge_u
              br_if 0 (;@5;)
            end
            i32.const 6
            local.set 7
            br 3 (;@1;)
          end
          local.get 9
        end
        local.set 7
        local.get 4
        call $fn_379
        br 1 (;@1;)
      end
      i32.const 0
      local.set 7
      local.get 3
      i32.const 5242880
      i32.and
      br_if 0 (;@1;)
      local.get 5
      i32.load8_u offset=18
      i32.const 7
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      i32.load
      local.set 1
      local.get 8
      if  ;; label = @2
        local.get 8
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=4
        local.get 8
        i64.const 0
        i64.store offset=16 align=4
      end
      local.get 1
      local.get 5
      local.get 8
      call $fn_5610
      local.tee 7
      if  ;; label = @2
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 8
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        i32.load
        local.set 0
        local.get 8
        i32.load offset=12
        local.tee 1
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 0
          i32.load offset=8
          call_indirect (type 2)
        end
        local.get 8
        i64.const 0
        i64.store offset=16 align=4
        local.get 8
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=4
        br 1 (;@1;)
      end
      local.get 5
      local.get 8
      i32.load8_u offset=18
      i32.store8 offset=18
      local.get 5
      local.get 8
      i32.load offset=8
      i32.store offset=8
      local.get 5
      local.get 8
      i32.load16_u offset=16
      i32.store16 offset=16
      local.get 0
      i32.load offset=84
      local.get 8
      i32.load offset=12
      call $fn_5719
      local.get 0
      i32.load offset=84
      i32.load offset=156
      local.tee 0
      local.get 0
      i32.load offset=4
      i32.const 1
      i32.or
      i32.store offset=4
    end
    local.get 8
    i32.const 48
    i32.add
    global.set 0
    local.get 7)
  ;; Function 10294
  ;; Public source: tt_face_load_bhed | third_party/externals/freetype/src/sfnt/sfnt.c | match: exact
  ;; Initial table slot: 1843
  (func $fn_10294 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1651008868
    local.get 1
    i32.const 0
    local.get 0
    i32.load offset=556
    call_indirect (type 8)
    local.tee 2
    if (result i32)  ;; label = @1
      local.get 2
    else
      local.get 1
      i32.const 314848
      local.get 0
      i32.const 160
      i32.add
      call $fn_609
    end)
  ;; Function 10295
  ;; Public source: tt_face_load_pclt | third_party/externals/freetype/src/sfnt/sfnt.c | match: exact
  ;; Initial table slot: 1842
  (func $fn_10295 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1346587732
    local.get 1
    i32.const 0
    local.get 0
    i32.load offset=556
    call_indirect (type 8)
    local.tee 2
    if (result i32)  ;; label = @1
      local.get 2
    else
      local.get 1
      i32.const 315472
      local.get 0
      i32.const 612
      i32.add
      call $fn_609
    end)
  ;; Function 10296
  ;; Public source: tt_face_load_gasp | third_party/externals/freetype/src/sfnt/sfnt.c | match: exact
  ;; Initial table slot: 1841
  (func $fn_10296 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.load offset=28
    local.set 6
    local.get 3
    local.get 0
    i32.const 1734439792
    local.get 1
    i32.const 0
    local.get 0
    i32.load offset=556
    call_indirect (type 8)
    local.tee 2
    i32.store offset=12
    block  ;; label = @1
      local.get 2
      br_if 0 (;@1;)
      local.get 3
      local.get 1
      i32.const 4
      call $fn_453
      local.tee 2
      i32.store offset=12
      local.get 2
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      call $fn_511
      i32.store16 offset=604
      local.get 1
      call $fn_511
      local.set 2
      local.get 1
      call $fn_379
      local.get 0
      i32.load16_u offset=604
      i32.const 2
      i32.ge_u
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store16 offset=606
        local.get 3
        i32.const 8
        i32.store offset=12
        br 1 (;@1;)
      end
      local.get 6
      i32.const 4
      i32.const 0
      local.get 2
      i32.const 0
      local.get 3
      i32.const 12
      i32.add
      call $fn_276
      local.set 4
      local.get 3
      i32.load offset=12
      br_if 0 (;@1;)
      local.get 3
      local.get 1
      local.get 2
      i32.const 2
      i32.shl
      call $fn_453
      local.tee 5
      i32.store offset=12
      local.get 5
      br_if 0 (;@1;)
      local.get 2
      if  ;; label = @2
        i32.const 0
        local.set 5
        loop  ;; label = @3
          local.get 4
          local.get 5
          i32.const 2
          i32.shl
          i32.add
          local.tee 7
          local.get 1
          call $fn_511
          i32.store16
          local.get 7
          local.get 1
          call $fn_511
          i32.store16 offset=2
          local.get 5
          i32.const 1
          i32.add
          local.tee 5
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 2
      i32.store16 offset=606
      local.get 0
      local.get 4
      i32.store offset=608
      local.get 1
      call $fn_379
      i32.const 0
      local.set 4
    end
    local.get 4
    if  ;; label = @1
      local.get 6
      local.get 4
      local.get 6
      i32.load offset=8
      call_indirect (type 2)
    end
    local.get 3
    i32.load offset=12
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10297
  ;; Initial table slot: 1840
  (func $fn_10297 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.const 1801810542
      local.get 1
      local.get 5
      i32.const 12
      i32.add
      local.get 0
      i32.load offset=556
      call_indirect (type 8)
      local.tee 6
      br_if 0 (;@1;)
      i32.const 142
      local.set 6
      local.get 5
      i32.load offset=12
      local.tee 4
      i32.const 4
      i32.lt_u
      br_if 0 (;@1;)
      local.get 1
      local.get 4
      local.get 0
      i32.const 856
      i32.add
      call $fn_726
      local.tee 6
      br_if 0 (;@1;)
      local.get 0
      local.get 5
      i32.load offset=12
      local.tee 7
      i32.store offset=860
      i32.const 0
      local.set 6
      i32.const 0
      local.set 4
      block  ;; label = @2
        local.get 0
        i32.load offset=856
        local.tee 1
        i32.load8_u offset=2
        i32.const 8
        i32.shl
        local.get 1
        i32.load8_u offset=3
        i32.or
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 7
        i32.add
        local.set 11
        i32.const 32
        local.get 3
        local.get 3
        i32.const 32
        i32.ge_u
        select
        local.set 7
        local.get 1
        i32.const 4
        i32.add
        local.set 3
        loop  ;; label = @3
          local.get 3
          local.tee 1
          i32.const 6
          i32.add
          local.get 11
          i32.gt_u
          br_if 1 (;@2;)
          local.get 1
          i32.load8_u offset=3
          local.get 1
          i32.load8_u offset=2
          i32.const 8
          i32.shl
          i32.or
          local.tee 3
          i32.const 15
          i32.lt_u
          br_if 1 (;@2;)
          local.get 11
          local.get 1
          local.get 3
          i32.add
          local.tee 3
          local.get 3
          local.get 11
          i32.gt_u
          select
          local.set 3
          block  ;; label = @4
            local.get 1
            i32.load8_u offset=4
            br_if 0 (;@4;)
            local.get 1
            i32.load8_u offset=5
            i32.const 3
            i32.and
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            i32.const 14
            i32.add
            local.tee 2
            local.get 3
            i32.gt_u
            br_if 0 (;@4;)
            i32.const 1
            local.get 4
            i32.shl
            local.tee 12
            local.get 9
            i32.or
            local.set 9
            local.get 3
            local.get 2
            i32.sub
            local.tee 2
            i32.const 6
            i32.div_s
            local.get 1
            i32.load8_u offset=7
            local.get 1
            i32.load8_u offset=6
            i32.const 8
            i32.shl
            i32.or
            local.tee 10
            local.get 2
            local.get 10
            i32.const 6
            i32.mul
            i32.lt_s
            select
            local.tee 10
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=14 align=1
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
            local.get 1
            i32.const 20
            i32.add
            local.set 1
            loop  ;; label = @5
              local.get 10
              i32.const 1
              i32.sub
              local.tee 10
              if  ;; label = @6
                local.get 2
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
                local.tee 2
                i32.gt_u
                local.get 1
                i32.const 6
                i32.add
                local.set 1
                i32.eqz
                br_if 1 (;@5;)
                br 2 (;@4;)
              end
            end
            local.get 8
            local.get 12
            i32.or
            local.set 8
          end
          local.get 4
          i32.const 1
          i32.add
          local.tee 4
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 7
        local.set 4
      end
      local.get 0
      local.get 8
      i32.store offset=872
      local.get 0
      local.get 9
      i32.store offset=868
      local.get 0
      local.get 4
      i32.store offset=864
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 6)
  ;; Function 10298
  ;; Public source: tt_face_free_name | third_party/externals/freetype/src/sfnt/sfnt.c | match: exact
  ;; Initial table slot: 1839
  (func $fn_10298 (type 0) (param i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=100
    local.set 2
    local.get 0
    i32.load offset=372
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=364
      local.tee 3
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.const 20
        i32.mul
        i32.add
        local.set 3
        loop  ;; label = @3
          local.get 1
          i32.load offset=16
          local.tee 4
          if  ;; label = @4
            local.get 2
            local.get 4
            local.get 2
            i32.load offset=8
            call_indirect (type 2)
          end
          local.get 1
          i32.const 0
          i32.store offset=16
          local.get 1
          i32.const 20
          i32.add
          local.tee 1
          local.get 3
          i32.lt_u
          br_if 0 (;@3;)
        end
        local.get 0
        i32.load offset=372
        local.set 1
      end
      local.get 1
      if  ;; label = @2
        local.get 2
        local.get 1
        local.get 2
        i32.load offset=8
        call_indirect (type 2)
      end
      local.get 0
      i32.const 0
      i32.store offset=372
    end
    local.get 0
    i32.load offset=380
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=376
      local.tee 3
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.const 12
        i32.mul
        i32.add
        local.set 3
        loop  ;; label = @3
          local.get 1
          i32.load offset=8
          local.tee 4
          if  ;; label = @4
            local.get 2
            local.get 4
            local.get 2
            i32.load offset=8
            call_indirect (type 2)
          end
          local.get 1
          i32.const 0
          i32.store offset=8
          local.get 1
          i32.const 12
          i32.add
          local.tee 1
          local.get 3
          i32.lt_u
          br_if 0 (;@3;)
        end
        local.get 0
        i32.load offset=380
        local.set 1
      end
      local.get 1
      if  ;; label = @2
        local.get 2
        local.get 1
        local.get 2
        i32.load offset=8
        call_indirect (type 2)
      end
      local.get 0
      i32.const 0
      i32.store offset=380
    end
    local.get 0
    i32.const 0
    i32.store offset=376
    local.get 0
    i64.const 0
    i64.store offset=364 align=4
    local.get 0
    i32.const 0
    i32.store16 offset=360)
  ;; Function 10299
  ;; Initial table slot: 1838
  (func $fn_10299 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    i32.load offset=28
    local.set 8
    local.get 0
    local.get 1
    i32.store offset=384
    local.get 2
    local.get 0
    i32.const 1851878757
    local.get 1
    local.get 2
    i32.const 8
    i32.add
    local.get 0
    i32.load offset=556
    call_indirect (type 8)
    local.tee 3
    i32.store offset=12
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=8
        local.set 11
        local.get 2
        local.get 1
        i32.const 315392
        local.get 0
        i32.const 360
        i32.add
        call $fn_609
        local.tee 3
        i32.store offset=12
        local.get 3
        br_if 0 (;@2;)
        local.get 11
        i32.const 6
        i32.add
        local.tee 9
        local.get 0
        i32.load offset=364
        local.tee 6
        i32.const 12
        i32.mul
        i32.add
        local.tee 10
        local.get 2
        i32.load offset=8
        local.get 11
        i32.add
        local.tee 12
        i32.gt_u
        if  ;; label = @3
          local.get 2
          i32.const 145
          i32.store offset=12
          br 1 (;@2;)
        end
        local.get 0
        i32.load16_u offset=360
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 2
          local.get 1
          local.get 10
          call $fn_312
          local.tee 3
          i32.store offset=12
          local.get 3
          br_if 1 (;@2;)
          local.get 0
          local.get 1
          local.get 2
          i32.const 12
          i32.add
          local.tee 6
          call $fn_332
          local.tee 3
          i32.store offset=376
          local.get 2
          i32.load offset=12
          br_if 2 (;@1;)
          local.get 8
          i32.const 12
          i32.const 0
          local.get 3
          i32.const 0
          local.get 6
          call $fn_276
          local.set 4
          local.get 2
          i32.load offset=12
          br_if 2 (;@1;)
          local.get 2
          local.get 1
          local.get 0
          i32.load offset=376
          i32.const 2
          i32.shl
          call $fn_453
          local.tee 6
          i32.store offset=12
          local.get 6
          br_if 2 (;@1;)
          local.get 10
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          i32.const 2
          i32.add
          local.set 10
          block  ;; label = @4
            local.get 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=376
            local.tee 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            local.get 5
            i32.const 12
            i32.mul
            i32.add
            local.set 6
            local.get 4
            local.set 5
            loop  ;; label = @5
              local.get 2
              local.get 1
              i32.const 315452
              local.get 5
              call $fn_609
              i32.store offset=12
              local.get 5
              local.get 5
              i32.load offset=4
              local.get 0
              i32.load offset=368
              local.get 11
              i32.add
              i32.add
              local.tee 3
              i32.store offset=4
              block  ;; label = @6
                local.get 3
                local.get 10
                i32.ge_u
                if  ;; label = @7
                  local.get 3
                  local.get 5
                  i32.load16_u
                  i32.add
                  local.get 12
                  i32.le_u
                  br_if 1 (;@6;)
                end
                local.get 5
                i32.const 0
                i32.store16
              end
              local.get 5
              i32.const 0
              i32.store offset=8
              local.get 5
              i32.const 12
              i32.add
              local.tee 5
              local.get 6
              i32.lt_u
              br_if 0 (;@5;)
            end
          end
          local.get 0
          local.get 4
          i32.store offset=380
          local.get 1
          call $fn_379
          local.get 2
          local.get 1
          local.get 9
          call $fn_312
          i32.store offset=12
          local.get 0
          i32.load offset=364
          local.set 6
        end
        i32.const 0
        local.set 4
        local.get 8
        i32.const 20
        i32.const 0
        local.get 6
        i32.const 0
        local.get 2
        i32.const 12
        i32.add
        call $fn_276
        local.set 3
        local.get 2
        i32.load offset=12
        if  ;; label = @3
          local.get 3
          local.set 5
          br 2 (;@1;)
        end
        local.get 2
        local.get 1
        local.get 0
        i32.load offset=364
        i32.const 12
        i32.mul
        call $fn_453
        local.tee 5
        i32.store offset=12
        local.get 5
        if  ;; label = @3
          local.get 3
          local.set 5
          br 2 (;@1;)
        end
        i32.const 0
        local.set 5
        i32.const 0
        local.set 9
        local.get 8
        i32.const 20
        local.get 0
        i32.load offset=364
        local.tee 6
        if (result i32)  ;; label = @3
          local.get 3
          local.set 4
          loop  ;; label = @4
            local.get 2
            local.get 1
            i32.const 315424
            local.get 4
            call $fn_609
            local.tee 7
            i32.store offset=12
            block  ;; label = @5
              local.get 7
              br_if 0 (;@5;)
              local.get 4
              i32.load16_u offset=8
              local.tee 13
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              local.get 4
              i32.load offset=12
              local.get 0
              i32.load offset=368
              local.get 11
              i32.add
              i32.add
              local.tee 7
              i32.store offset=12
              local.get 7
              local.get 10
              i32.lt_u
              br_if 0 (;@5;)
              local.get 7
              local.get 13
              i32.add
              local.get 12
              i32.gt_u
              br_if 0 (;@5;)
              block  ;; label = @6
                local.get 0
                i32.load16_u offset=360
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 4
                i32.load16_s offset=4
                local.tee 7
                i32.const 0
                i32.ge_s
                br_if 0 (;@6;)
                local.get 7
                i32.const 65535
                i32.and
                i32.const 32768
                i32.sub
                local.tee 7
                local.get 0
                i32.load offset=376
                i32.ge_u
                br_if 1 (;@5;)
                local.get 0
                i32.load offset=380
                local.get 7
                i32.const 12
                i32.mul
                i32.add
                i32.load16_u
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 4
              i32.const 0
              i32.store offset=16
              local.get 4
              i32.const 20
              i32.add
              local.set 4
              local.get 9
              i32.const 1
              i32.add
              local.set 9
            end
            local.get 6
            i32.const 1
            i32.sub
            local.tee 6
            br_if 0 (;@4;)
          end
          local.get 0
          i32.load offset=364
        else
          i32.const 0
        end
        local.get 9
        local.get 3
        local.get 2
        i32.const 12
        i32.add
        call $fn_276
        local.set 3
        local.get 0
        local.get 9
        i32.store offset=364
        local.get 0
        local.get 3
        i32.store offset=372
        local.get 1
        call $fn_379
        local.get 0
        local.get 0
        i32.load offset=364
        i32.store16 offset=358
      end
      i32.const 0
      local.set 4
    end
    local.get 5
    if  ;; label = @1
      local.get 8
      local.get 5
      local.get 8
      i32.load offset=8
      call_indirect (type 2)
    end
    local.get 4
    if  ;; label = @1
      local.get 8
      local.get 4
      local.get 8
      i32.load offset=8
      call_indirect (type 2)
    end
    local.get 2
    i32.load offset=12
    local.get 2
    i32.const 16
    i32.add
    global.set 0)

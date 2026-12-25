  ;; Function 11547
  ;; Exports: Re = pencil_image_filter_get_output_bounds
  (func $pencil_image_filter_get_output_bounds (type 6) (param i32 i32 i32 i32)
    (local i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 v128)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get 1
    f32.load
    f32.floor
    local.tee 6
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    local.get 6
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    f32.lt
    select
    local.tee 6
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    local.get 6
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    f32.gt
    select
    f32x4.splat
    local.get 1
    f32.load offset=4
    f32.floor
    local.tee 6
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    local.get 6
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    f32.lt
    select
    local.tee 6
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    local.get 6
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    f32.gt
    select
    f32x4.replace_lane 1
    local.get 1
    f32.load offset=8
    f32.ceil
    local.tee 6
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    local.get 6
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    f32.lt
    select
    local.tee 6
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    local.get 6
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    f32.gt
    select
    f32x4.replace_lane 2
    local.get 1
    f32.load offset=12
    f32.ceil
    local.tee 6
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    local.get 6
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    f32.lt
    select
    local.tee 6
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    local.get 6
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    f32.gt
    select
    f32x4.replace_lane 3
    i32x4.trunc_sat_f32x4_s
    v128.store offset=64
    local.get 4
    i32.const 908668
    i64.load align=4
    i64.store offset=48
    local.get 4
    i32.const 908652
    v128.load align=4
    v128.store offset=32
    local.get 4
    i32.const 908636
    v128.load align=4
    v128.store offset=16
    local.get 2
    if  ;; label = @1
      local.get 2
      f32.load offset=32
      local.set 6
      local.get 4
      local.get 2
      v128.load align=4
      v128.store offset=16
      local.get 2
      v128.load offset=16 align=4
      local.set 15
      local.get 4
      i32.const 128
      i32.store offset=52
      local.get 4
      local.get 6
      f32.store offset=48
      local.get 4
      local.get 15
      v128.store offset=32
    end
    global.get 0
    i32.const 320
    i32.sub
    local.tee 1
    global.set 0
    local.get 4
    f32.load offset=16
    local.set 6
    local.get 4
    f32.load offset=28
    local.set 7
    local.get 4
    f32.load offset=40
    local.set 8
    local.get 4
    f32.load offset=20
    local.set 9
    local.get 4
    f32.load offset=32
    local.set 10
    local.get 4
    f32.load offset=44
    local.set 11
    local.get 4
    f32.load offset=24
    local.set 12
    local.get 4
    f32.load offset=36
    local.set 13
    local.get 4
    f32.load offset=48
    local.set 14
    local.get 1
    i32.const 361856
    v128.load align=4
    v128.store offset=176 align=8
    local.get 1
    i32.const 361840
    v128.load align=4
    v128.store offset=160 align=8
    local.get 1
    i32.const 361824
    v128.load align=4
    v128.store offset=144 align=8
    local.get 1
    local.get 14
    f32.store offset=252
    local.get 1
    i32.const 0
    i32.store offset=248
    local.get 1
    local.get 13
    f32.store offset=244
    local.get 1
    local.get 12
    f32.store offset=240
    local.get 1
    v128.const i32x4 0x00000000 0x00000000 0x3f800000 0x00000000
    v128.store offset=224 align=8
    local.get 1
    local.get 11
    f32.store offset=220
    local.get 1
    i32.const 0
    i32.store offset=216
    local.get 1
    local.get 10
    f32.store offset=212
    local.get 1
    local.get 9
    f32.store offset=208
    local.get 1
    local.get 8
    f32.store offset=204
    local.get 1
    i32.const 0
    i32.store offset=200
    local.get 1
    local.get 7
    f32.store offset=196
    local.get 1
    local.get 6
    f32.store offset=192
    local.get 1
    i32.const 361808
    v128.load align=4
    v128.store offset=128 align=8
    local.get 1
    i32.const 361856
    v128.load align=4
    v128.store offset=304 align=8
    local.get 1
    i32.const 361840
    v128.load align=4
    v128.store offset=288 align=8
    local.get 1
    i32.const 361824
    v128.load align=4
    v128.store offset=272 align=8
    local.get 1
    i32.const 361808
    v128.load align=4
    v128.store offset=256 align=8
    local.get 4
    i32.const -64
    i32.sub
    v128.load align=4
    local.set 15
    local.get 1
    i32.const -64
    i32.sub
    local.tee 2
    i32.const 1
    i32.store8
    local.get 1
    local.get 15
    v128.store offset=48 align=8
    local.get 0
    i32.load
    i32.load offset=56
    local.set 5
    local.get 1
    local.get 2
    i32.load
    i32.store offset=40
    local.get 1
    local.get 15
    v128.store offset=24 align=8
    local.get 1
    i32.const 72
    i32.add
    local.get 0
    local.get 1
    i32.const 128
    i32.add
    local.get 1
    i32.const 24
    i32.add
    local.get 5
    call_indirect (type 6)
    block  ;; label = @1
      local.get 1
      i32.load8_u offset=88
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 4
        local.get 1
        v128.load offset=72 align=4
        v128.store align=4
        br 1 (;@1;)
      end
      local.get 4
      v128.const i32x4 0xe0000000 0xe0000000 0x20000000 0x20000000
      v128.store align=4
    end
    local.get 1
    i32.const 320
    i32.add
    global.set 0
    local.get 3
    local.get 4
    v128.load
    v128.store align=4
    local.get 4
    i32.const 80
    i32.add
    global.set 0)

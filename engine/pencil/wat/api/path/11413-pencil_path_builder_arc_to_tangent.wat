  ;; Function 11413
  ;; Exports: Zh = pencil_path_builder_arc_to_tangent
  (func $pencil_path_builder_arc_to_tangent (type 119) (param $builder i32) (param $x1 f32) (param $y1 f32) (param $x2 f32) (param $y2 f32) (param $radius f32)
    (local i32 i32 i32 i32 f64 f64 f64 f64 f64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 7
    global.set 0
    local.get 7
    local.get $y1
    f32.store offset=28
    local.get 7
    local.get $x1
    f32.store offset=24
    local.get 7
    local.get $y2
    f32.store offset=20
    local.get 7
    local.get $x2
    f32.store offset=16
    local.get 7
    local.get 7
    i64.load offset=24 align=4
    i64.store offset=8
    local.get 7
    local.get 7
    i64.load offset=16 align=4
    i64.store
    global.get 0
    i32.const -64
    i32.add
    local.tee 6
    global.set 0
    local.get $builder
    call $fn_398
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get $radius
          f32.const 0x0p+0 (;=0;)
          f32.eq
          if  ;; label = @4
            local.get 6
            local.get 7
            i64.load offset=8 align=4
            i64.store offset=48
            local.get $builder
            call $fn_398
            local.get $builder
            i32.const 256
            i32.add
            local.get 6
            i32.const 48
            i32.add
            call $fn_281
            local.get 6
            i32.const 1
            i32.store8 offset=40
            local.get $builder
            i32.const 300
            i32.add
            local.get 6
            i32.const 40
            i32.add
            call $fn_333
            local.get $builder
            local.get $builder
            i32.load offset=396
            i32.const 1
            i32.or
            i32.store offset=396
            br 1 (;@3;)
          end
          local.get $builder
          i32.load offset=260
          local.tee 8
          i32.eqz
          br_if 1 (;@2;)
          block  ;; label = @4
            block  ;; label = @5
              local.get 7
              f32.load offset=8
              local.tee $y1
              local.get $builder
              i32.const 256
              i32.add
              local.tee 9
              i32.load
              local.get 8
              i32.const 3
              i32.shl
              i32.add
              local.tee 8
              i32.const 8
              i32.sub
              f32.load
              f32.sub
              f64.promote_f32
              local.tee 12
              local.get 12
              local.get 12
              f64.mul
              local.get 7
              f32.load offset=12
              local.tee $x1
              local.get 8
              i32.const 4
              i32.sub
              f32.load
              f32.sub
              f64.promote_f32
              local.tee 11
              local.get 11
              f64.mul
              f64.add
              f64.sqrt
              local.tee 10
              f64.div
              local.tee 12
              i64.reinterpret_f64
              i64.const 9223372036854775807
              i64.and
              i64.const 9218868437227405311
              i64.gt_u
              br_if 0 (;@5;)
              local.get 11
              local.get 10
              f64.div
              local.tee 11
              i64.reinterpret_f64
              i64.const 9223372036854775807
              i64.and
              i64.const 9218868437227405312
              i64.ge_u
              br_if 0 (;@5;)
              local.get 7
              f32.load
              local.get $y1
              f32.sub
              f64.promote_f32
              local.tee 10
              local.get 10
              local.get 10
              f64.mul
              local.get 7
              f32.load offset=4
              local.get $x1
              f32.sub
              f64.promote_f32
              local.tee 13
              local.get 13
              f64.mul
              f64.add
              f64.sqrt
              local.tee 14
              f64.div
              local.tee 10
              i64.reinterpret_f64
              i64.const 9223372036854775807
              i64.and
              i64.const 9218868437227405311
              i64.gt_u
              br_if 0 (;@5;)
              local.get 13
              local.get 14
              f64.div
              local.tee 13
              i64.reinterpret_f64
              i64.const 9223372036854775807
              i64.and
              i64.const 9218868437227405312
              i64.ge_u
              br_if 0 (;@5;)
              local.get 12
              local.get 13
              f64.mul
              local.get 11
              local.get 10
              f64.mul
              f64.sub
              local.tee 14
              f32.demote_f64
              f32.abs
              f32.const 0x1p-12 (;=0.000244141;)
              f32.le
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 6
            local.get 7
            i64.load offset=8 align=4
            i64.store offset=48
            local.get $builder
            call $fn_398
            local.get 9
            local.get 6
            i32.const 48
            i32.add
            call $fn_281
            local.get 6
            i32.const 1
            i32.store8 offset=40
            local.get $builder
            i32.const 300
            i32.add
            local.get 6
            i32.const 40
            i32.add
            call $fn_333
            local.get $builder
            local.get $builder
            i32.load offset=396
            i32.const 1
            i32.or
            i32.store offset=396
            br 1 (;@3;)
          end
          local.get 6
          local.get 13
          f32.demote_f64
          f32.store offset=44
          local.get 6
          local.get 10
          f32.demote_f64
          f32.store offset=40
          local.get 6
          i32.const 40
          i32.add
          f64.const 0x1p+0 (;=1;)
          local.get 12
          local.get 10
          f64.mul
          local.get 11
          local.get 13
          f64.mul
          f64.add
          local.tee 10
          f64.sub
          local.get $radius
          f64.promote_f32
          f64.mul
          local.get 14
          f64.div
          f32.demote_f64
          f32.abs
          local.tee $x2
          call $fn_636
          drop
          local.get 6
          local.get $x1
          f64.promote_f32
          local.get 11
          local.get $x2
          f64.promote_f32
          local.tee 11
          f64.mul
          f64.sub
          f32.demote_f64
          f32.store offset=52
          local.get 6
          local.get $y1
          f64.promote_f32
          local.get 12
          local.get 11
          f64.mul
          f64.sub
          f32.demote_f64
          f32.store offset=48
          local.get $builder
          call $fn_398
          local.get 9
          local.get 6
          i32.const 48
          i32.add
          call $fn_281
          local.get 6
          i32.const 1
          i32.store8 offset=63
          local.get $builder
          i32.const 300
          i32.add
          local.get 6
          i32.const 63
          i32.add
          call $fn_333
          local.get $builder
          local.get $builder
          i32.load offset=396
          i32.const 1
          i32.or
          i32.store offset=396
          local.get 7
          i64.load offset=8 align=4
          local.set 15
          local.get 6
          local.get $x1
          local.get 6
          f32.load offset=44
          f32.add
          f32.store offset=28
          local.get 6
          local.get 6
          f32.load offset=40
          local.get 15
          i32.wrap_i64
          f32.reinterpret_i32
          f32.add
          f32.store offset=24
          local.get 6
          local.get 15
          i64.store offset=32
          local.get 6
          local.get 15
          i64.store offset=16
          local.get 6
          local.get 6
          i64.load offset=24 align=4
          i64.store offset=8
          local.get $builder
          local.get 6
          i32.const 16
          i32.add
          local.get 6
          i32.const 8
          i32.add
          local.get 10
          f64.const 0x1p-1 (;=0.5;)
          f64.mul
          f64.const 0x1p-1 (;=0.5;)
          f64.add
          f32.demote_f64
          f32.sqrt
          call $fn_607
        end
        local.get 6
        i32.const -64
        i32.sub
        global.set 0
        br 1 (;@1;)
      end
      unreachable
    end
    local.get 7
    i32.const 32
    i32.add
    global.set 0)

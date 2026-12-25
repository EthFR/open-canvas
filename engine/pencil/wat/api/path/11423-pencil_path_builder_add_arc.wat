  ;; Function 11423
  ;; Exports: bh = pencil_path_builder_add_arc
  (func $pencil_path_builder_add_arc (type 30) (param $builder i32) (param $bounds i32) (param $startAngle f32) (param $sweepAngle f32)
    (local i32 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get $bounds
    v128.load align=4
    v128.store
    block  ;; label = @1
      local.get $sweepAngle
      f32.const 0x0p+0 (;=0;)
      f32.eq
      br_if 0 (;@1;)
      local.get 4
      f32.load
      local.get 4
      f32.load offset=8
      f32.lt
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      f32.load offset=4
      local.get 4
      f32.load offset=12
      f32.lt
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get $sweepAngle
        f32.abs
        f32.const 0x1.68p+8 (;=360;)
        f32.ge
        i32.eqz
        br_if 0 (;@2;)
        local.get $startAngle
        f32.const 0x1.68p+6 (;=90;)
        f32.div
        local.tee 5
        local.get 5
        f64.promote_f32
        f64.const 0x1p-1 (;=0.5;)
        f64.add
        f64.floor
        f32.demote_f64
        local.tee 5
        f32.sub
        f32.abs
        f32.const 0x1p-12 (;=0.000244141;)
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        local.get $builder
        local.get 4
        local.get $sweepAngle
        f32.const 0x0p+0 (;=0;)
        f32.gt
        i32.eqz
        local.get 5
        f32.const 0x1p+0 (;=1;)
        f32.add
        local.tee $startAngle
        local.get $startAngle
        f32.const 0x1p-2 (;=0.25;)
        f32.mul
        f32.trunc
        f32.const 0x1p+2 (;=4;)
        f32.mul
        f32.sub
        local.get $startAngle
        f32.copysign
        local.tee $startAngle
        f32.const 0x1p+2 (;=4;)
        f32.add
        local.get $startAngle
        local.get $startAngle
        f32.const 0x0p+0 (;=0;)
        f32.lt
        select
        i32.trunc_sat_f32_u
        call $fn_2074
        br 1 (;@1;)
      end
      local.get $builder
      local.get 4
      local.get $startAngle
      local.get $sweepAngle
      i32.const 1
      call $fn_1046
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0)

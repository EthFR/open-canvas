  ;; Function 11613
  ;; Exports: Qd = pencil_canvas_draw_shadow
  (func $pencil_canvas_draw_shadow (type 275) (param $canvas i32) (param $path i32) (param $planeX f32) (param $planeY f32) (param $planeZ f32) (param $lightX f32) (param $lightY f32) (param $lightZ f32) (param $lightRadius f32) (param $ambientR f32) (param $ambientG f32) (param $ambientB f32) (param $ambientA f32) (param $spotR f32) (param $spotG f32) (param $spotB f32) (param $spotA f32) (param $flags i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 19
    global.set 0
    local.get 19
    local.get $planeZ
    f32.store offset=60
    local.get 19
    local.get $planeY
    f32.store offset=56
    local.get 19
    local.get $planeX
    f32.store offset=52
    local.get 19
    local.get $lightZ
    f32.store offset=48
    local.get 19
    local.get $lightY
    f32.store offset=44
    local.get 19
    local.get $lightX
    f32.store offset=40
    local.get 19
    local.get $ambientA
    f32.store offset=36
    local.get 19
    local.get $ambientB
    f32.store offset=32
    local.get 19
    local.get $ambientG
    f32.store offset=28
    local.get 19
    local.get $ambientR
    f32.store offset=24
    local.get 19
    i32.const 24
    i32.add
    call $fn_853
    local.set 23
    local.get 19
    local.get $spotA
    f32.store offset=20
    local.get 19
    local.get $spotB
    f32.store offset=16
    local.get 19
    local.get $spotG
    f32.store offset=12
    local.get 19
    local.get $spotR
    f32.store offset=8
    local.get 19
    i32.const 8
    i32.add
    call $fn_853
    local.set 24
    global.get 0
    i32.const 80
    i32.sub
    local.tee 21
    global.set 0
    local.get 21
    local.get $canvas
    call $fn_2478
    local.get 21
    i32.const 40
    i32.add
    local.set 20
    global.get 0
    i32.const 112
    i32.sub
    local.tee 18
    global.set 0
    local.get 19
    f32.load offset=44
    local.set $planeX
    local.get 19
    f32.load offset=40
    local.set $planeZ
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get $flags
        i32.const 4
        i32.and
        if  ;; label = @3
          local.get $planeX
          local.set $planeY
          br 1 (;@2;)
        end
        local.get 18
        i32.const -64
        i32.sub
        local.get 21
        call $fn_303
        block  ;; label = @3
          local.get 18
          i32.load8_u offset=104
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 18
            local.get 18
            i64.load offset=96 align=4
            i64.store offset=56
            local.get 18
            local.get 18
            v128.load offset=80 align=4
            v128.store offset=40 align=8
            local.get 18
            local.get 18
            v128.load offset=64 align=4
            v128.store offset=24 align=8
            local.get 18
            i32.load offset=60
            local.tee 22
            i32.const 192
            i32.and
            i32.const 128
            i32.eq
            if  ;; label = @5
              local.get 18
              i32.const 15
              i32.const 15
              i32.const 15
              i32.const 192
              local.get 18
              f32.load offset=56
              f32.const 0x1p+0 (;=1;)
              f32.ne
              select
              local.get 18
              f32.load offset=52
              f32.const 0x0p+0 (;=0;)
              f32.ne
              select
              local.get 18
              f32.load offset=48
              f32.const 0x0p+0 (;=0;)
              f32.ne
              select
              local.tee 22
              i32.store offset=60
            end
            local.get 22
            i32.const 8
            i32.and
            i32.eqz
            br_if 1 (;@3;)
            local.get 18
            local.get $planeZ
            i32.reinterpret_f32
            i64.extend_i32_u
            local.get $planeX
            i32.reinterpret_f32
            i64.extend_i32_u
            i64.const 32
            i64.shl
            i64.or
            local.tee 25
            i64.store offset=8
            local.get 18
            local.get 25
            i64.store offset=64
            local.get 18
            i32.const 16
            i32.add
            local.get 18
            i32.const 24
            i32.add
            local.get 18
            i32.const 8
            i32.add
            call $fn_377
            local.get 18
            f32.load offset=20
            local.set $planeY
            local.get 18
            f32.load offset=16
            local.set $planeZ
            br 2 (;@2;)
          end
          i32.const 0
          br 2 (;@1;)
        end
        local.get 18
        f32.load offset=44
        local.get $planeZ
        local.get 18
        f32.load offset=36
        f32.mul
        local.get $planeX
        local.get 18
        f32.load offset=40
        f32.mul
        f32.add
        f32.add
        local.set $planeY
        local.get 18
        f32.load offset=32
        local.get $planeZ
        local.get 18
        f32.load offset=24
        f32.mul
        local.get $planeX
        local.get 18
        f32.load offset=28
        f32.mul
        f32.add
        f32.add
        local.set $planeZ
      end
      local.get 20
      local.get 19
      i64.load offset=52 align=4
      i64.store align=4
      local.get 20
      local.get 19
      i32.load offset=60
      i32.store offset=8
      local.get 19
      f32.load offset=48
      local.set $planeX
      local.get 20
      local.get $planeZ
      f32.store offset=12
      local.get 20
      local.get $planeY
      f32.store offset=16
      local.get 20
      local.get $lightRadius
      f32.store offset=24
      local.get 20
      local.get 23
      i32.store offset=28
      local.get 20
      local.get 24
      i32.store offset=32
      local.get 20
      local.get $flags
      i32.store offset=36
      local.get 20
      local.get $planeX
      f32.store offset=20
      i32.const 1
    end
    local.get 18
    i32.const 112
    i32.add
    global.set 0
    if  ;; label = @1
      local.get $canvas
      local.get $path
      local.get 20
      local.get $canvas
      i32.load
      i32.load offset=172
      call_indirect (type 4)
    end
    local.get 21
    i32.const 80
    i32.add
    global.set 0
    local.get 19
    i32.const -64
    i32.sub
    global.set 0)

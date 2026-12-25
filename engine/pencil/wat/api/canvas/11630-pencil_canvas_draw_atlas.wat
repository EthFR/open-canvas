  ;; Function 11630
  ;; Exports: Pd = pencil_canvas_draw_atlas
  (func $pencil_canvas_draw_atlas (type 36) (param $canvas i32) (param $image i32) (param $transforms i32) (param $textureRects i32) (param $colors i32) (param $count i32) (param $blendMode i32) (param $filterMode i32) (param $mipmapMode i32) (param $paint i32)
    (local i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 10
    global.set 0
    local.get 10
    local.get $mipmapMode
    i32.store offset=76
    local.get 10
    local.get $filterMode
    i32.store offset=72
    local.get 10
    i64.const 0
    i64.store offset=64 align=4
    local.get 10
    i32.const 0
    i32.store8 offset=60
    local.get 10
    i32.const 0
    i32.store offset=56
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get $transforms
          i32.eqz
          if  ;; label = @4
            local.get $count
            i32.eqz
            br_if 1 (;@3;)
            call $fn_631
            unreachable
          end
          local.get $count
          i32.const 268435455
          i32.ge_u
          br_if 1 (;@2;)
          local.get $textureRects
          br_if 0 (;@3;)
          local.get $count
          br_if 2 (;@1;)
        end
        local.get 10
        local.get $count
        i32.store offset=52
        local.get 10
        local.get $transforms
        i32.store offset=48
        local.get 10
        local.get $count
        i32.store offset=44
        local.get 10
        local.get $textureRects
        i32.store offset=40
        local.get 10
        local.get $colors
        i32.store offset=32
        local.get 10
        local.get $count
        i32.const 0
        local.get $colors
        select
        i32.store offset=36
        local.get 10
        local.get 10
        i64.load offset=48 align=4
        i64.store offset=24
        local.get 10
        local.get 10
        i64.load offset=40 align=4
        i64.store offset=16
        local.get 10
        local.get 10
        i64.load offset=32 align=4
        i64.store offset=8
        local.get $canvas
        local.get $image
        local.get 10
        i32.const 24
        i32.add
        local.get 10
        i32.const 16
        i32.add
        local.get 10
        i32.const 8
        i32.add
        local.get $blendMode
        local.get 10
        i32.const 56
        i32.add
        i32.const 0
        local.get $paint
        call $fn_3295
        local.get 10
        i32.const 80
        i32.add
        global.set 0
        return
      end
      call $fn_613
      unreachable
    end
    call $fn_631
    unreachable)

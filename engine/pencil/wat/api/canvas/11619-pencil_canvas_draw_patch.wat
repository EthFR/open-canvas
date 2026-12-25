  ;; Function 11619
  ;; Exports: Od = pencil_canvas_draw_patch
  (func $pencil_canvas_draw_patch (type 11) (param $canvas i32) (param $cubics i32) (param $colors i32) (param $texCoords i32) (param $blendMode i32) (param $paint i32)
    (local i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get $paint
      if  ;; label = @2
        local.get 6
        i32.const 12
        i32.add
        local.get $paint
        call $fn_286
        drop
        br 1 (;@1;)
      end
      local.get 6
      i32.const 12
      i32.add
      local.tee $paint
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      local.get $paint
      i32.const 0
      i32.store offset=48
      local.get $paint
      i64.const 4647714815446351872
      i64.store offset=40 align=4
      local.get $paint
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=16 align=4
      local.get $paint
      i64.const 4575657221408423936
      i64.store offset=32 align=4
    end
    local.get 6
    i32.const 12
    i32.add
    local.set $paint
    local.get $cubics
    if  ;; label = @1
      local.get $canvas
      local.get $cubics
      local.get $colors
      local.get $texCoords
      local.get $blendMode
      local.get $paint
      local.get $canvas
      i32.load
      i32.load offset=132
      call_indirect (type 11)
    end
    local.get $paint
    call $fn_249
    drop
    local.get 6
    i32.const -64
    i32.sub
    global.set 0)

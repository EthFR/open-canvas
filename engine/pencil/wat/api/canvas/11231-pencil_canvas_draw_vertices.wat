  ;; Function 11231
  ;; Exports: ok = pencil_canvas_draw_vertices
  (func $pencil_canvas_draw_vertices (type 6) (param $canvas i32) (param $vertices i32) (param $blendMode i32) (param $paint i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get $vertices
    if  ;; label = @1
      local.get $vertices
      local.get $vertices
      i32.load
      i32.const 1
      i32.add
      i32.store
    end
    local.get 4
    local.get $vertices
    i32.store offset=12
    local.get 4
    i32.load offset=12
    local.tee $vertices
    if  ;; label = @1
      local.get $canvas
      local.get $vertices
      local.get $blendMode
      local.get $paint
      local.get $canvas
      i32.load
      i32.load offset=160
      call_indirect (type 6)
    end
    block  ;; label = @1
      local.get 4
      i32.load offset=12
      local.tee $canvas
      i32.eqz
      br_if 0 (;@1;)
      local.get $canvas
      local.get $canvas
      i32.load
      local.tee $vertices
      i32.const 1
      i32.sub
      i32.store
      local.get $vertices
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get $canvas
      i32.const 1
      i32.store
      local.get $canvas
      call $free
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0)

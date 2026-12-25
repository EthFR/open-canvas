  ;; Function 11230
  ;; Exports: lk = pencil_vertices_dispose
  (func $pencil_vertices_dispose (type 0) (param $vertices i32)
    (local i32)
    local.get $vertices
    local.get $vertices
    i32.load
    local.tee 1
    i32.const 1
    i32.sub
    i32.store
    local.get 1
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get $vertices
      i32.const 1
      i32.store
      local.get $vertices
      call $free
    end)

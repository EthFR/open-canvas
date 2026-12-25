  ;; Function 3575
  ;; Initial table slot: 1257, 6495
  ;; Exports: nk = pencil_vertices_unique_id
  (func $pencil_vertices_unique_id (type 1) (param $vertices i32) (result i32)
    local.get $vertices
    i32.load offset=4)

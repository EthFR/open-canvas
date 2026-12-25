  ;; Function 11228
  ;; Exports: kk = pencil_vertices_make
  (func $pencil_vertices_make (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    local.get 7
    i32.const 12
    i32.add
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    call $via_vertices_make_2663
    local.get 7
    i32.load offset=12
    local.get 7
    i32.const 16
    i32.add
    global.set 0)

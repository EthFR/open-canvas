  ;; Function 1340
  ;; Initial table slot: 3850, 3865, 4159, 4384, 4805, 6533
  ;; Exports: Xf = pencil_paragraph_dispose, yg = pencil_paragraph_builder_dispose
  (func $shared_1340_pencil_paragraph_dispose (type 0) (param i32)
    local.get 0
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end)

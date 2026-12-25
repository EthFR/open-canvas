  ;; Function 1204
  ;; Initial table slot: 83
  (func $fn_1204 (type 1) (param i32 i32 i32) (result i32)
    local.get 1
    i32.load
    i32.load offset=8
    local.tee 1
    local.get 0
    i32.load
    i32.load offset=8
    local.tee 0
    i32.gt_u
    local.get 0
    local.get 1
    i32.gt_u
    i32.sub)

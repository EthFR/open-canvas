  ;; Function 1099
  ;; Initial table slot: 61
  (func $fn_1099 (type 0) (param i32 i32)
    (local i32 i32)
    local.get 1
    local.get 1
    i32.load
    local.tee 2
    i32.const 1
    i32.add
    i32.store
    local.get 2
    i32.eqz
    if  ;; label = @1
      local.get 1
      i32.load offset=8
      local.tee 2
      local.get 1
      i32.load offset=12
      local.tee 3
      i32.store offset=4
      local.get 3
      local.get 2
      i32.store
      local.get 1
      i32.const 0
      i32.store offset=8
      local.get 0
      i32.load offset=80
      local.tee 2
      local.get 1
      i32.const 8
      i32.add
      local.tee 3
      i32.store offset=4
      local.get 1
      local.get 0
      i32.const 80
      i32.add
      i32.store offset=12
      local.get 1
      local.get 2
      i32.store offset=8
      local.get 0
      local.get 3
      i32.store offset=80
      local.get 1
      local.get 1
      i32.load8_u offset=4
      i32.const 239
      i32.and
      i32.store8 offset=4
    end)

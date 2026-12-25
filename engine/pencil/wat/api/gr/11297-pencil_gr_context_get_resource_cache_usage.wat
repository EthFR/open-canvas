  ;; Function 11297
  ;; Exports: Ui = pencil_gr_context_get_resource_cache_usage
  (func $pencil_gr_context_get_resource_cache_usage (type 2) (param i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 0
    i32.store offset=12
    local.get 2
    i32.const 0
    i32.store offset=8
    local.get 2
    i32.const 8
    i32.add
    local.set 3
    local.get 2
    i32.const 12
    i32.add
    local.tee 4
    if  ;; label = @1
      local.get 4
      local.get 0
      i32.load offset=64
      i32.load offset=80
      i32.store
    end
    local.get 3
    if  ;; label = @1
      local.get 3
      local.get 0
      i32.load offset=64
      i32.load offset=84
      i32.store
    end
    local.get 1
    local.get 2
    i32.load offset=12
    i32.store
    local.get 1
    local.get 2
    i32.load offset=8
    i32.store offset=4
    local.get 2
    i32.const 16
    i32.add
    global.set 0)

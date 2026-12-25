  ;; Function 11325
  ;; Exports: wi = pencil_picture_serialize
  (func $pencil_picture_serialize (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 0
    i32.store offset=12
    local.get 2
    i64.const 0
    i64.store offset=4 align=4
    local.get 2
    i32.const 908872
    i32.store
    local.get 0
    local.get 2
    i32.const 0
    i32.const 0
    i32.const 0
    call $via_picture_serialize_3568
    local.get 3
    i32.const 12
    i32.add
    local.get 2
    call $fn_492
    local.get 2
    call $fn_341
    drop
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    block  ;; label = @1
      local.get 3
      i32.load offset=12
      local.tee 0
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=16
      local.tee 2
      call $malloc
      local.set 4
      local.get 2
      if  ;; label = @2
        local.get 4
        local.get 0
        i32.load offset=12
        local.get 2
        memory.copy
      end
      local.get 1
      local.get 2
      i32.store
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 1
      i32.sub
      i32.store
      local.get 1
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.store
      local.get 0
      i32.load offset=4
      local.tee 1
      if  ;; label = @2
        local.get 0
        i32.load offset=12
        local.get 0
        i32.load offset=8
        local.get 1
        call_indirect (type 2)
      end
      local.get 0
      call $free
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 4)

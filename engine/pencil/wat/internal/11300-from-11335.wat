  ;; Function 11335
  ;; Initial table slot: 9028
  (func $fn_11335 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load
    local.tee 0
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.const 1
      i32.add
      i32.store
    end
    local.get 3
    local.get 0
    i32.store offset=12
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    block  ;; label = @1
      local.get 3
      i32.load offset=12
      local.tee 1
      i32.eqz
      if  ;; label = @2
        br 1 (;@1;)
      end
      local.get 3
      i32.const 0
      i32.store offset=12
      local.get 0
      local.get 1
      i32.store offset=8
      local.get 0
      i32.const 8
      i32.add
      call $via_images_deferred_from_encoded_data_1223
      local.get 0
      i32.const 12
      i32.add
      call $fn_3016
      local.set 2
      local.get 0
      i32.load offset=8
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=4
      local.tee 4
      if  ;; label = @2
        local.get 1
        i32.load offset=12
        local.get 1
        i32.load offset=8
        local.get 4
        call_indirect (type 2)
      end
      local.get 1
      call $free
    end
    local.get 0
    i32.const 16
    i32.add
    global.set 0
    local.get 2
    block  ;; label = @1
      local.get 3
      i32.load offset=12
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      local.tee 2
      i32.const 1
      i32.sub
      i32.store
      local.get 2
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.store
      local.get 0
      i32.load offset=4
      local.tee 2
      if  ;; label = @2
        local.get 0
        i32.load offset=12
        local.get 0
        i32.load offset=8
        local.get 2
        call_indirect (type 2)
      end
      local.get 0
      call $free
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 11336
  ;; Initial table slot: 9027
  (func $fn_11336 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 0
    i32.store8 offset=28
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=8 align=4
    local.get 3
    i32.const 0
    i32.store8 offset=24
    local.get 3
    local.get 2
    i32.store offset=4
    local.get 0
    local.get 1
    local.get 3
    i32.const 4
    i32.add
    call $via_image_encode_to_bytes_4541
    local.tee 0
    if (result i32)  ;; label = @1
      local.get 0
      local.get 1
      i32.load offset=24
      call $via_image_encode_to_bytes_2357
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    else
      i32.const 0
    end
    local.get 3
    i32.const 32
    i32.add
    global.set 0)

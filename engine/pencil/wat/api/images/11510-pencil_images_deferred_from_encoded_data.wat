  ;; Function 11510
  ;; Exports: qf = pencil_images_deferred_from_encoded_data
  (func $pencil_images_deferred_from_encoded_data (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.le_s
      if  ;; label = @2
        local.get 0
        call $free
        br 1 (;@1;)
      end
      local.get 3
      i32.const 44
      i32.add
      local.get 0
      local.get 1
      call $fn_3338
      local.get 3
      i32.const 6
      i32.store offset=36
      local.get 3
      i32.const 893024
      i32.store offset=32
      local.get 3
      local.get 3
      i32.load offset=44
      i32.store offset=40
      local.get 3
      i32.const 0
      i32.store offset=44
      local.get 3
      local.get 3
      i64.load offset=32 align=4
      i64.store offset=8
      global.get 0
      i32.const 32
      i32.sub
      local.tee 0
      global.set 0
      block  ;; label = @2
        local.get 3
        i32.load offset=40
        local.tee 1
        i32.eqz
        if  ;; label = @3
          br 1 (;@2;)
        end
        local.get 3
        i32.const 0
        i32.store offset=40
        local.get 0
        local.get 1
        i32.store offset=28
        local.get 0
        i32.const 28
        i32.add
        call $via_images_deferred_from_encoded_data_1223
        local.get 0
        local.get 3
        i64.load offset=8 align=4
        local.tee 6
        i64.store offset=8
        local.get 0
        local.get 6
        i64.store offset=16
        local.get 0
        i32.const 8
        i32.add
        i32.const 0
        call $via_images_deferred_from_encoded_data_4384
        local.set 4
        local.get 0
        i32.load offset=28
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=4
        local.tee 5
        if  ;; label = @3
          local.get 1
          i32.load offset=12
          local.get 1
          i32.load offset=8
          local.get 5
          call_indirect (type 2)
        end
        local.get 1
        call $free
      end
      local.get 0
      i32.const 32
      i32.add
      global.set 0
      local.get 4
      local.set 1
      block  ;; label = @2
        local.get 3
        i32.load offset=40
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        local.tee 4
        i32.const 1
        i32.sub
        i32.store
        local.get 4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.const 1
        i32.store
        local.get 0
        i32.load offset=4
        local.tee 4
        if  ;; label = @3
          local.get 0
          i32.load offset=12
          local.get 0
          i32.load offset=8
          local.get 4
          call_indirect (type 2)
        end
        local.get 0
        call $free
      end
      local.get 3
      local.get 2
      i64.extend_i32_u
      i64.const 4294967296
      i64.const 0
      local.get 2
      select
      i64.or
      local.tee 6
      i64.store offset=16
      local.get 3
      local.get 6
      i64.store
      local.get 3
      i32.const 28
      i32.add
      local.get 1
      local.get 3
      call $via_images_deferred_from_encoded_data_3008
      local.get 3
      i32.load offset=28
      local.set 4
      local.get 3
      i32.load offset=44
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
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
    i32.const 48
    i32.add
    global.set 0
    local.get 4)

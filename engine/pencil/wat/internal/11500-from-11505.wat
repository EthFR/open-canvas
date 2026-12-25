  ;; Function 11505
  ;; Initial table slot: 9050
  (func $fn_11505 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=12
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=4
      local.get 0
      i32.load offset=8
      local.get 1
      call $host_p
      local.get 0
      i32.const 0
      i32.store offset=12
    end)
  ;; Function 11506
  ;; Initial table slot: 9049
  (func $fn_11506 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 2
    if  ;; label = @1
      local.get 0
      i32.load offset=12
      local.set 4
      loop  ;; label = @2
        local.get 4
        i32.const 1048576
        i32.eq
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load
          i32.load offset=12
          call_indirect (type 0)
          local.get 0
          i32.load offset=12
          local.set 4
        end
        i32.const 1048576
        local.get 4
        i32.sub
        local.tee 3
        local.get 2
        local.get 2
        local.get 3
        i32.gt_u
        select
        local.tee 3
        if  ;; label = @3
          local.get 0
          i32.load offset=8
          local.get 4
          i32.add
          local.get 1
          local.get 3
          memory.copy
        end
        local.get 0
        local.get 0
        i32.load offset=12
        local.get 3
        i32.add
        local.tee 4
        i32.store offset=12
        local.get 0
        local.get 0
        i32.load offset=16
        local.get 3
        i32.add
        i32.store offset=16
        local.get 1
        local.get 3
        i32.add
        local.set 1
        local.get 2
        local.get 3
        i32.sub
        local.tee 2
        br_if 0 (;@2;)
      end
    end
    i32.const 1)
  ;; Function 11507
  ;; Initial table slot: 9048
  (func $fn_11507 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 893264
    i32.store
    local.get 0
    i32.load offset=8
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=8
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free
    end
    local.get 0
    call $free)
  ;; Function 11508
  ;; Initial table slot: 9047
  (func $fn_11508 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 893264
    i32.store
    local.get 0
    i32.load offset=8
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=8
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free
    end
    local.get 0)

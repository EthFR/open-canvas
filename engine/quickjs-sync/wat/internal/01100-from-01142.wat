  ;; Function 1142
  ;; Initial table slot: 48
  (func $fn_1142 (type 15) (param i32 i64 i32 i32 i32 i32) (result i64)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get 1
    i64.store offset=8
    block  ;; label = @1
      local.get 5
      i64.load
      local.tee 1
      i64.const -4294967296
      i64.lt_u
      br_if 0 (;@1;)
      i32.const 88756
      i32.load
      local.get 1
      i32.wrap_i64
      local.tee 5
      i32.load16_u offset=6
      i32.ne
      br_if 0 (;@1;)
      local.get 5
      i32.load offset=32
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.load
      local.set 6
    end
    block  ;; label = @1
      local.get 0
      local.get 4
      i32.const 8
      i32.add
      local.get 2
      local.get 3
      local.get 6
      call $host_s
      local.tee 0
      i32.eqz
      if  ;; label = @2
        i64.const 12884901888
        local.set 1
        br 1 (;@1;)
      end
      local.get 0
      i64.load
      local.set 1
      local.get 0
      call $free
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 1)

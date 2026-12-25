  ;; Function 1194
  ;; Initial table slot: 92
  (func $fn_1194 (type 6) (param i32 i32 i32)
    local.get 0
    i32.load16_u
    local.set 2
    local.get 0
    local.get 1
    i32.load16_u
    i32.store16
    local.get 1
    local.get 2
    i32.store16)
  ;; Function 1195
  ;; Initial table slot: 91
  (func $fn_1195 (type 6) (param i32 i32 i32)
    (local i32)
    local.get 2
    i32.const 2
    i32.shr_u
    local.set 2
    loop  ;; label = @1
      local.get 2
      if  ;; label = @2
        local.get 0
        i32.load
        local.set 3
        local.get 0
        local.get 1
        i32.load
        i32.store
        local.get 1
        local.get 3
        i32.store
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        local.get 0
        i32.const 4
        i32.add
        local.set 0
        local.get 2
        i32.const 1
        i32.sub
        local.set 2
        br 1 (;@1;)
      end
    end)
  ;; Function 1196
  ;; Initial table slot: 90
  (func $fn_1196 (type 6) (param i32 i32 i32)
    local.get 0
    i32.load
    local.set 2
    local.get 0
    local.get 1
    i32.load
    i32.store
    local.get 1
    local.get 2
    i32.store)
  ;; Function 1197
  ;; Initial table slot: 89
  (func $fn_1197 (type 6) (param i32 i32 i32)
    (local i64)
    local.get 2
    i32.const 3
    i32.shr_u
    local.set 2
    loop  ;; label = @1
      local.get 2
      if  ;; label = @2
        local.get 0
        i64.load
        local.set 3
        local.get 0
        local.get 1
        i64.load
        i64.store
        local.get 1
        local.get 3
        i64.store
        local.get 1
        i32.const 8
        i32.add
        local.set 1
        local.get 0
        i32.const 8
        i32.add
        local.set 0
        local.get 2
        i32.const 1
        i32.sub
        local.set 2
        br 1 (;@1;)
      end
    end)
  ;; Function 1198
  ;; Initial table slot: 88
  (func $fn_1198 (type 6) (param i32 i32 i32)
    (local i64)
    local.get 0
    i64.load
    local.set 3
    local.get 0
    local.get 1
    i64.load
    i64.store
    local.get 1
    local.get 3
    i64.store)
  ;; Function 1199
  ;; Initial table slot: 87
  (func $fn_1199 (type 6) (param i32 i32 i32)
    (local i64 i64)
    local.get 2
    i32.const 4
    i32.shr_u
    local.set 2
    loop  ;; label = @1
      local.get 2
      if  ;; label = @2
        local.get 0
        i64.load
        local.set 3
        local.get 0
        local.get 1
        i64.load
        i64.store
        local.get 0
        i64.load offset=8
        local.set 4
        local.get 0
        local.get 1
        i64.load offset=8
        i64.store offset=8
        local.get 1
        local.get 4
        i64.store offset=8
        local.get 1
        local.get 3
        i64.store
        local.get 1
        i32.const 16
        i32.add
        local.set 1
        local.get 0
        i32.const 16
        i32.add
        local.set 0
        local.get 2
        i32.const 1
        i32.sub
        local.set 2
        br 1 (;@1;)
      end
    end)

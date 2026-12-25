  ;; Function 1113
  ;; Initial table slot: 174
  (func $fn_1113 (type 28) (param i32 i32 i32 i32) (result i64)
    (local i64)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.load8_u offset=5
              local.tee 1
              br_table 3 (;@2;) 2 (;@3;) 2 (;@3;) 0 (;@5;) 1 (;@4;)
            end
            local.get 0
            local.get 3
            i32.load offset=8
            call $fn_139
            local.tee 1
            i32.eqz
            if  ;; label = @5
              i64.const 25769803776
              return
            end
            local.get 0
            local.get 1
            call $fn_51
            local.get 0
            local.get 1
            call $fn_25
            return
          end
          local.get 1
          i32.const 8
          i32.eq
          br_if 2 (;@1;)
        end
        call $fn_46
        unreachable
      end
      local.get 0
      local.get 3
      i32.load offset=12
      local.get 3
      i32.load
      local.get 3
      i32.load8_u offset=8
      local.get 3
      i32.load8_u offset=9
      local.get 3
      i32.load16_s offset=6
      call $via_QTS_NewContext_403
      return
    end
    i64.const 8589934592
    local.set 4
    local.get 0
    local.get 2
    i32.const 236
    i32.ne
    if (result i64)  ;; label = @1
      local.get 0
      i32.load offset=56
      i64.load offset=8
    else
      i64.const 8589934592
    end
    local.get 3
    i32.load offset=8
    local.get 3
    i32.load offset=12
    call $via_QTS_NewContext_146)
  ;; Function 1114
  ;; Initial table slot: 173
  (func $fn_1114 (type 28) (param i32 i32 i32 i32) (result i64)
    (local i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    block (result i64)  ;; label = @1
      local.get 0
      local.get 1
      i32.const 8
      i32.add
      local.get 1
      i32.const 12
      i32.add
      local.get 3
      local.get 2
      call $fn_405
      local.tee 4
      if  ;; label = @2
        local.get 0
        local.get 4
        local.get 3
        local.get 2
        call $fn_404
        i64.const 25769803776
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=12
      local.tee 2
      i32.load offset=12
      i32.const 129
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.load offset=8
        i32.load offset=28
        local.get 2
        i32.load
        i32.const 4
        i32.shl
        i32.add
        i32.load offset=4
        call $fn_256
        br 1 (;@1;)
      end
      local.get 2
      i32.load offset=4
      local.tee 0
      if (result i32)  ;; label = @2
        local.get 0
      else
        local.get 1
        i32.load offset=8
        i32.load offset=88
        i32.load offset=36
        local.get 2
        i32.load
        i32.const 2
        i32.shl
        i32.add
        i32.load
      end
      i64.extend_i32_u
      i64.const -30064771072
      i64.or
    end
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1115
  ;; Initial table slot: 172
  (func $fn_1115 (type 28) (param i32 i32 i32 i32) (result i64)
    (local i64)
    local.get 0
    call $fn_103
    local.tee 4
    i64.const 25769803776
    i64.ne
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.const 1
      i32.add
      i32.store
      local.get 0
      local.get 4
      i32.const 64
      local.get 1
      i64.extend_i32_u
      i64.const -4294967296
      i64.or
      i32.const 3
      call $fn_30
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 4
        return
      end
      local.get 0
      local.get 4
      call $fn_19
    end
    i64.const 25769803776)

  ;; Function 1108
  ;; Initial table slot: 64
  (func $fn_1108 (type 22) (param i32 i32 i32) (result i64)
    (local i64 i64 i64 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 1
    i32.const 5
    i32.eq
    if  ;; label = @1
      local.get 2
      i64.load offset=16
      local.set 4
      local.get 0
      local.get 2
      i64.load offset=24
      call $fn_274
      local.set 1
      local.get 6
      local.get 2
      i64.load offset=32
      local.tee 3
      i64.store offset=8
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 4
            i64.const -4294967296
            i64.and
            i64.const 12884901888
            i64.eq
            if  ;; label = @5
              local.get 1
              if  ;; label = @6
                local.get 3
                i64.const -38654705664
                i64.ge_u
                if  ;; label = @7
                  local.get 3
                  i32.wrap_i64
                  local.tee 1
                  local.get 1
                  i32.load
                  i32.const 1
                  i32.add
                  i32.store
                end
                local.get 0
                local.get 3
                call $fn_138
                br 3 (;@3;)
              end
              local.get 3
              i64.const -38654705664
              i64.lt_u
              br_if 1 (;@4;)
              local.get 3
              i32.wrap_i64
              local.tee 1
              local.get 1
              i32.load
              i32.const 1
              i32.add
              i32.store
              br 1 (;@4;)
            end
            local.get 0
            local.get 4
            i64.const 12884901888
            i32.const 1
            local.get 6
            i32.const 8
            i32.add
            call $fn_28
            local.set 3
          end
          local.get 6
          local.get 3
          i64.store
          i32.const 0
          local.get 3
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.ne
          br_if 1 (;@2;)
          drop
        end
        local.get 0
        i32.load offset=16
        local.tee 1
        i64.load offset=136
        local.set 3
        local.get 1
        i64.const 17179869184
        i64.store offset=136
        local.get 6
        local.get 3
        i64.store
        i32.const 1
      end
      local.set 1
      i64.const 12884901888
      local.set 4
      local.get 0
      local.get 2
      local.get 1
      i32.const 3
      i32.shl
      i32.add
      i64.load
      local.tee 5
      i64.const -4294967296
      i64.and
      i64.const 12884901888
      i64.ne
      if (result i64)  ;; label = @2
        local.get 0
        local.get 5
        i64.const 12884901888
        i32.const 1
        local.get 6
        call $fn_28
        local.set 4
        local.get 6
        i64.load
      else
        local.get 3
      end
      call $fn_19
      local.get 6
      i32.const 16
      i32.add
      global.set 0
      local.get 4
      return
    end
    i32.const 21565
    i32.const 18527
    i32.const 52362
    i32.const 18692
    call $host_b
    unreachable)
  ;; Function 1109
  ;; Initial table slot: 63
  (func $fn_1109 (type 15) (param i32 i64 i32 i32 i32 i32) (result i64)
    (local i64 i32)
    i32.const 0
    local.set 2
    i64.const 12884901888
    local.set 1
    loop  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 2
        i32.ne
        if (result i64)  ;; label = @3
          local.get 5
          local.get 2
          i32.const 3
          i32.shl
          local.tee 4
          i32.add
          local.tee 7
          i64.load32_u offset=4
          i64.const 32
          i64.shl
          i64.const 12884901888
          i64.eq
          br_if 1 (;@2;)
          local.get 0
          i32.const 6290
          i32.const 0
          call $fn_22
          i64.const 25769803776
        else
          i64.const 12884901888
        end
        return
      end
      local.get 3
      local.get 4
      i32.add
      i64.load
      local.tee 6
      i64.const -38654705664
      i64.ge_u
      if  ;; label = @2
        local.get 6
        i32.wrap_i64
        local.tee 4
        local.get 4
        i32.load
        i32.const 1
        i32.add
        i32.store
      end
      local.get 7
      local.get 6
      i64.store
      local.get 2
      i32.const 1
      i32.add
      local.set 2
      br 0 (;@1;)
    end
    unreachable)

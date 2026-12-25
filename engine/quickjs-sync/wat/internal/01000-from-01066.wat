  ;; Function 1066
  ;; Initial table slot: 127
  (func $fn_1066 (type 10) (param i32 i64)
    (local i32 i32)
    local.get 1
    i32.wrap_i64
    i32.load offset=32
    local.tee 2
    if  ;; label = @1
      block  ;; label = @2
        local.get 2
        i64.load
        local.tee 1
        i64.const -4294967296
        i64.lt_u
        br_if 0 (;@2;)
        local.get 1
        i32.wrap_i64
        i32.load8_u offset=5
        i32.const 2
        i32.and
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=12
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 3
        call $fn_501
        local.get 2
        i64.load
        local.set 1
      end
      local.get 0
      local.get 1
      call $fn_34
      local.get 0
      i32.const 16
      i32.add
      local.get 2
      local.get 0
      i32.load offset=4
      call_indirect (type 0)
    end)
  ;; Function 1067
  ;; Initial table slot: 124
  (func $fn_1067 (type 18) (param i32 i64 i32)
    (local i32)
    block  ;; label = @1
      local.get 1
      i32.wrap_i64
      i32.load offset=32
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i64.load
      local.tee 1
      i64.const -12884901888
      i64.ge_u
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.wrap_i64
        local.get 2
        call_indirect (type 0)
      end
      local.get 3
      i64.load offset=16
      local.tee 1
      i64.const -12884901888
      i64.ge_u
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.wrap_i64
        local.get 2
        call_indirect (type 0)
      end
      local.get 3
      i64.load offset=8
      local.tee 1
      i64.const -12884901888
      i64.ge_u
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.wrap_i64
        local.get 2
        call_indirect (type 0)
      end
      local.get 3
      i64.load offset=24
      local.tee 1
      i64.const -12884901888
      i64.lt_u
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.wrap_i64
      local.get 2
      call_indirect (type 0)
    end)
  ;; Function 1068
  ;; Initial table slot: 123
  (func $fn_1068 (type 10) (param i32 i64)
    (local i32)
    local.get 1
    i32.wrap_i64
    i32.load offset=32
    local.tee 2
    if  ;; label = @1
      local.get 0
      local.get 2
      i64.load
      call $fn_34
      local.get 0
      local.get 2
      i64.load offset=16
      call $fn_34
      local.get 0
      local.get 2
      i64.load offset=8
      call $fn_34
      local.get 0
      local.get 2
      i64.load offset=24
      call $fn_34
      local.get 0
      i32.const 16
      i32.add
      local.get 2
      local.get 0
      i32.load offset=4
      call_indirect (type 0)
    end)
  ;; Function 1069
  ;; Initial table slot: 122
  (func $fn_1069 (type 18) (param i32 i64 i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.wrap_i64
      i32.load offset=32
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i64.load offset=16
      local.tee 1
      i64.const -12884901888
      i64.ge_u
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.wrap_i64
        local.get 2
        call_indirect (type 0)
      end
      local.get 3
      i64.load offset=24
      local.tee 1
      i64.const -12884901888
      i64.ge_u
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.wrap_i64
        local.get 2
        call_indirect (type 0)
      end
      local.get 3
      i32.const 32
      i32.add
      local.set 5
      local.get 3
      i32.load
      local.set 4
      loop  ;; label = @2
        local.get 4
        local.get 3
        i32.load offset=4
        i32.ge_s
        br_if 1 (;@1;)
        local.get 5
        local.get 4
        i32.const 3
        i32.shl
        i32.add
        i64.load
        local.tee 1
        i64.const -12884901888
        i64.ge_u
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.wrap_i64
          local.get 2
          call_indirect (type 0)
        end
        local.get 4
        i32.const 1
        i32.add
        local.set 4
        br 0 (;@2;)
      end
      unreachable
    end)
  ;; Function 1070
  ;; Initial table slot: 121
  (func $fn_1070 (type 10) (param i32 i64)
    (local i32 i32 i32)
    local.get 1
    i32.wrap_i64
    i32.load offset=32
    local.tee 2
    if  ;; label = @1
      local.get 0
      local.get 2
      i64.load offset=16
      call $fn_34
      local.get 0
      local.get 2
      i64.load offset=24
      call $fn_34
      local.get 2
      i32.const 32
      i32.add
      local.set 4
      local.get 2
      i32.load
      local.set 3
      loop  ;; label = @2
        local.get 2
        i32.load offset=4
        local.get 3
        i32.le_s
        if  ;; label = @3
          local.get 0
          i32.const 16
          i32.add
          local.get 2
          local.get 0
          i32.load offset=4
          call_indirect (type 0)
        else
          local.get 0
          local.get 4
          local.get 3
          i32.const 3
          i32.shl
          i32.add
          i64.load
          call $fn_34
          local.get 3
          i32.const 1
          i32.add
          local.set 3
          br 1 (;@2;)
        end
      end
    end)
  ;; Function 1071
  ;; Initial table slot: 120
  (func $fn_1071 (type 18) (param i32 i64 i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.wrap_i64
      i32.load offset=32
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const 8
      i32.add
      local.set 3
      local.get 4
      i32.const 4
      i32.add
      local.set 5
      loop  ;; label = @2
        local.get 3
        i32.load
        local.tee 3
        local.get 5
        i32.eq
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 4
          i32.load
          br_if 0 (;@3;)
          local.get 3
          i64.load offset=16
          local.tee 1
          i64.const -12884901888
          i64.lt_u
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          i32.wrap_i64
          local.get 2
          call_indirect (type 0)
        end
        local.get 3
        i64.load offset=24
        local.tee 1
        i64.const -12884901888
        i64.ge_u
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.wrap_i64
          local.get 2
          call_indirect (type 0)
        end
        local.get 3
        i32.const 4
        i32.add
        local.set 3
        br 0 (;@2;)
      end
      unreachable
    end)
  ;; Function 1072
  ;; Initial table slot: 119
  (func $fn_1072 (type 10) (param i32 i64)
    (local i32 i32 i32 i32 i32)
    local.get 1
    i32.wrap_i64
    i32.load offset=32
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.const 16
      i32.add
      local.set 4
      local.get 2
      i32.const 4
      i32.add
      local.set 6
      local.get 2
      i32.load offset=8
      local.set 3
      loop  ;; label = @2
        local.get 3
        local.get 6
        i32.ne
        if  ;; label = @3
          local.get 3
          i32.load offset=4
          local.get 3
          i32.const 4
          i32.sub
          i32.load8_u
          i32.eqz
          if  ;; label = @4
            local.get 3
            i64.load offset=16
            local.set 1
            block  ;; label = @5
              local.get 2
              i32.load
              if  ;; label = @6
                local.get 0
                local.get 1
                call $fn_155
                br 1 (;@5;)
              end
              local.get 0
              local.get 1
              call $fn_34
            end
            local.get 0
            local.get 3
            i64.load offset=24
            call $fn_34
          end
          local.get 4
          local.get 3
          i32.const 8
          i32.sub
          local.get 0
          i32.load offset=4
          call_indirect (type 0)
          local.set 3
          br 1 (;@2;)
        end
      end
      local.get 4
      local.get 2
      i32.load offset=16
      local.get 0
      i32.load offset=4
      call_indirect (type 0)
      local.get 2
      i32.load
      if  ;; label = @2
        local.get 2
        i32.load offset=32
        local.tee 3
        local.get 2
        i32.load offset=36
        local.tee 5
        i32.store offset=4
        local.get 5
        local.get 3
        i32.store
        local.get 2
        i64.const 0
        i64.store offset=32 align=4
      end
      local.get 4
      local.get 2
      local.get 0
      i32.load offset=4
      call_indirect (type 0)
    end)
  ;; Function 1073
  ;; Initial table slot: 118
  (func $fn_1073 (type 18) (param i32 i64 i32)
    (local i32)
    local.get 1
    i32.wrap_i64
    i32.load offset=32
    local.tee 3
    if  ;; label = @1
      local.get 0
      local.get 3
      i32.load offset=12
      local.get 2
      call_indirect (type 0)
    end)

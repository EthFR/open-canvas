  ;; Function 1160
  ;; Exports: la = QTS_GetOwnPropertyNames
  (func $QTS_GetOwnPropertyNames (type 16) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    block (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i64.load
          local.tee 13
          i64.const -4294967297
          i64.le_u
          if  ;; label = @4
            local.get 0
            call $fn_37
            br 1 (;@3;)
          end
          local.get 0
          local.get 7
          i32.const 12
          i32.add
          local.get 7
          i32.const 8
          i32.add
          local.get 13
          i32.wrap_i64
          local.get 4
          local.get 4
          i32.const 192
          i32.and
          local.tee 5
          i32.const 64
          i32.eq
          i32.or
          call $fn_119
          local.get 7
          i32.load offset=12
          local.set 8
          i32.const 0
          i32.ge_s
          br_if 1 (;@2;)
          local.get 8
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=16
          local.tee 1
          i32.const 16
          i32.add
          local.get 8
          local.get 1
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 0
        i32.load offset=16
        local.tee 0
        i64.load offset=136
        local.get 0
        i64.const 17179869184
        i64.store offset=136
        call $fn_47
        br 1 (;@1;)
      end
      local.get 1
      local.get 7
      i32.load offset=8
      local.tee 9
      i32.const 3
      i32.shl
      call $malloc
      i32.store
      i32.const 0
      local.set 3
      local.get 5
      i32.const 64
      i32.ne
      local.set 10
      local.get 4
      i32.const 129
      i32.and
      i32.const 129
      i32.ne
      local.set 11
      i32.const 0
      local.set 5
      loop (result i32)  ;; label = @2
        local.get 3
        local.get 9
        i32.eq
        if (result i32)  ;; label = @3
          local.get 0
          i32.load offset=16
          local.tee 0
          i32.const 16
          i32.add
          local.get 8
          local.get 0
          i32.load offset=4
          call_indirect (type 0)
          local.get 2
          local.get 5
          i32.store
          i32.const 0
        else
          block  ;; label = @4
            local.get 8
            local.get 3
            i32.const 3
            i32.shl
            i32.add
            i32.load offset=4
            local.tee 6
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              block  ;; label = @6
                local.get 10
                if (result i64)  ;; label = @7
                  local.get 11
                  br_if 1 (;@6;)
                  local.get 0
                  local.get 6
                  call $fn_87
                else
                  local.get 6
                  i32.const 2147483647
                  i32.and
                  i64.extend_i32_u
                end
                call $fn_47
                local.set 12
                local.get 1
                i32.load
                local.get 5
                i32.const 2
                i32.shl
                i32.add
                local.get 12
                i32.store
                local.get 5
                i32.const 1
                i32.add
                local.set 5
              end
              local.get 0
              local.get 6
              call $fn_25
              br 1 (;@4;)
            end
            local.get 0
            local.get 6
            call $fn_87
            local.set 13
            local.get 0
            local.get 6
            call $fn_25
            local.get 13
            i64.const 32
            i64.shr_u
            i64.const 4294967291
            i64.sub
            i64.const -2
            i64.ge_u
            if  ;; label = @5
              block  ;; label = @6
                local.get 4
                i32.const 1
                i32.and
                if  ;; label = @7
                  br 1 (;@6;)
                end
                local.get 0
                local.get 13
                call $fn_19
                br 2 (;@4;)
              end
            end
            local.get 13
            call $fn_47
            local.set 6
            local.get 1
            i32.load
            local.get 5
            i32.const 2
            i32.shl
            i32.add
            local.get 6
            i32.store
            local.get 5
            i32.const 1
            i32.add
            local.set 5
          end
          local.get 3
          i32.const 1
          i32.add
          local.set 3
          br 1 (;@2;)
        end
      end
    end
    local.get 7
    i32.const 16
    i32.add
    global.set 0)

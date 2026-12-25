  ;; Function 1132
  ;; Exports: Ja = QTS_bjson_encode
  (func $QTS_bjson_encode (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    i64.load
    local.set 7
    local.get 2
    i64.const 0
    i64.store offset=60 align=4
    local.get 2
    i64.const 0
    i64.store offset=52 align=4
    local.get 2
    i64.const 0
    i64.store offset=44 align=4
    local.get 2
    i64.const 0
    i64.store offset=36 align=4
    local.get 2
    i64.const 4295032832
    i64.store offset=28 align=4
    local.get 2
    local.get 0
    i32.store
    local.get 0
    i32.load offset=16
    local.set 1
    local.get 2
    i64.const 0
    i64.store offset=12 align=4
    local.get 2
    i64.const 0
    i64.store offset=4 align=4
    local.get 2
    local.get 1
    i32.store offset=24
    local.get 2
    i64.const 0
    i64.store offset=68 align=4
    local.get 2
    i32.const 52
    i32.store offset=20
    local.get 2
    i64.const 0
    i64.store offset=76 align=4
    i32.const 0
    local.set 1
    local.get 2
    i32.const 0
    i32.store offset=84
    local.get 2
    i32.const 68
    i32.add
    local.set 6
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            local.get 7
            call $via_QTS_bjson_encode_118
            br_if 0 (;@4;)
            local.get 2
            i32.load
            i32.load offset=16
            local.set 4
            local.get 2
            local.get 2
            i32.const 4
            i32.add
            local.tee 3
            i64.load offset=16 align=4
            i64.store offset=104
            local.get 2
            local.get 3
            i64.load offset=8 align=4
            i64.store offset=96
            local.get 2
            local.get 3
            i64.load align=4
            i64.store offset=88
            local.get 3
            i64.const 0
            i64.store align=4
            local.get 3
            i64.const 0
            i64.store offset=8 align=4
            local.get 2
            i32.const 52
            i32.store offset=20
            local.get 2
            local.get 4
            i32.store offset=24
            local.get 3
            i32.const 5
            call $fn_21
            local.get 3
            local.get 2
            i32.load offset=48
            call $via_QTS_bjson_encode_42
            loop  ;; label = @5
              local.get 1
              local.get 2
              i32.load offset=48
              i32.ge_s
              i32.eqz
              if  ;; label = @6
                local.get 2
                local.get 4
                i32.load offset=56
                local.get 2
                i32.load offset=44
                local.get 1
                i32.const 2
                i32.shl
                i32.add
                i32.load
                i32.const 2
                i32.shl
                i32.add
                i32.load
                call $via_QTS_bjson_encode_774
                local.get 1
                i32.const 1
                i32.add
                local.set 1
                br 1 (;@5;)
              end
            end
            local.get 2
            i32.const 88
            i32.add
            local.get 2
            i32.load offset=8
            local.tee 4
            call $fn_203
            local.get 2
            i32.load offset=88
            local.set 1
            i32.eqz
            br_if 1 (;@3;)
            local.get 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.load offset=108
            local.get 1
            i32.const 0
            local.get 2
            i32.load offset=104
            call_indirect (type 1)
            drop
          end
          local.get 0
          local.get 6
          call $via_QTS_bjson_encode_773
          local.get 0
          i32.load offset=16
          local.tee 1
          i32.const 16
          i32.add
          local.get 2
          i32.load offset=36
          local.get 1
          i32.load offset=4
          call_indirect (type 0)
          local.get 0
          i32.load offset=16
          local.tee 0
          i32.const 16
          i32.add
          local.get 2
          i32.load offset=44
          local.get 0
          i32.load offset=4
          call_indirect (type 0)
          local.get 2
          i32.load offset=4
          local.tee 0
          i32.eqz
          br_if 1 (;@2;)
          local.get 2
          i32.load offset=24
          local.get 0
          i32.const 0
          local.get 2
          i32.load offset=20
          call_indirect (type 1)
          drop
          br 1 (;@2;)
        end
        local.get 2
        i32.load offset=92
        local.tee 5
        if  ;; label = @3
          local.get 1
          local.get 4
          i32.add
          local.get 1
          local.get 5
          memory.copy
        end
        local.get 4
        if  ;; label = @3
          local.get 1
          local.get 2
          i32.load offset=4
          local.get 4
          memory.copy
        end
        local.get 2
        local.get 4
        local.get 5
        i32.add
        i32.store offset=92
        local.get 2
        i32.load offset=4
        local.tee 1
        if  ;; label = @3
          local.get 2
          i32.load offset=24
          local.get 1
          i32.const 0
          local.get 2
          i32.load offset=20
          call_indirect (type 1)
          drop
        end
        local.get 3
        local.get 2
        i64.load offset=104
        i64.store offset=16 align=4
        local.get 3
        local.get 2
        i64.load offset=96
        i64.store offset=8 align=4
        local.get 3
        local.get 2
        i64.load offset=88
        i64.store align=4
        local.get 0
        local.get 6
        call $via_QTS_bjson_encode_773
        local.get 0
        i32.load offset=16
        local.tee 1
        i32.const 16
        i32.add
        local.get 2
        i32.load offset=36
        local.get 1
        i32.load offset=4
        call_indirect (type 0)
        local.get 0
        i32.load offset=16
        local.tee 1
        i32.const 16
        i32.add
        local.get 2
        i32.load offset=44
        local.get 1
        i32.load offset=4
        call_indirect (type 0)
        local.get 2
        i32.load offset=4
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i64.const 12884901888
        local.get 2
        i64.load32_u offset=8
        i32.const 0
        i32.const 19
        local.get 1
        i32.const 44
        i32.const 1
        call $fn_298
        local.set 7
        local.get 0
        i32.load offset=16
        local.tee 0
        i32.const 16
        i32.add
        local.get 1
        local.get 0
        i32.load offset=4
        call_indirect (type 0)
        br 1 (;@1;)
      end
      i64.const 25769803776
      local.set 7
    end
    local.get 7
    call $fn_47
    local.get 2
    i32.const 112
    i32.add
    global.set 0)

  ;; Function 1129
  ;; Exports: Ka = QTS_bjson_decode
  (func $QTS_bjson_decode (type 3) (param i32 i32) (result i32)
    (local i32 i32 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      local.get 2
      i32.const 8
      i32.add
      local.get 1
      i64.load
      call $fn_579
      local.tee 1
      i32.eqz
      if  ;; label = @2
        i64.const 25769803776
        local.set 4
        br 1 (;@1;)
      end
      local.get 2
      i32.load offset=8
      local.set 3
      local.get 0
      local.get 0
      i32.load16_u offset=28
      i32.const 1
      i32.add
      i32.store16 offset=28
      local.get 0
      local.get 3
      local.get 0
      i32.load offset=32
      i32.add
      i32.store offset=32
      local.get 2
      i32.const 0
      i32.store offset=56
      local.get 2
      i64.const 0
      i64.store offset=48 align=4
      local.get 2
      i64.const 0
      i64.store offset=40 align=4
      local.get 2
      i64.const 0
      i64.store offset=32 align=4
      local.get 2
      local.get 1
      local.get 3
      i32.add
      i32.store offset=24
      local.get 2
      local.get 1
      i32.store offset=16
      local.get 2
      local.get 0
      i32.store offset=12
      local.get 2
      i32.const 1
      i32.store offset=28
      local.get 2
      local.get 1
      i32.store offset=20
      block (result i64)  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.const 12
          i32.add
          local.get 2
          i32.const 63
          i32.add
          call $via_QTS_bjson_decode_202
          br_if 0 (;@3;)
          local.get 2
          i32.load8_u offset=63
          local.tee 0
          i32.const 5
          i32.ne
          if  ;; label = @4
            local.get 2
            local.get 0
            i32.store
            local.get 2
            i32.const 5
            i32.store offset=4
            local.get 2
            i32.load offset=12
            i32.const 22870
            local.get 2
            call $fn_149
            br 1 (;@3;)
          end
          local.get 2
          i32.const 12
          i32.add
          local.get 2
          i32.const 32
          i32.add
          call $via_QTS_bjson_decode_62
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 2
            i32.load offset=32
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            local.get 2
            i32.load offset=12
            local.get 1
            i32.const 2
            i32.shl
            call $fn_63
            local.tee 0
            i32.store offset=36
            local.get 0
            br_if 0 (;@4;)
            local.get 2
            i32.const -1
            i32.store offset=40
            br 1 (;@3;)
          end
          i32.const 0
          local.set 0
          loop  ;; label = @4
            local.get 0
            local.get 1
            i32.lt_u
            if  ;; label = @5
              local.get 2
              i32.const 12
              i32.add
              call $via_QTS_bjson_decode_771
              local.tee 1
              i32.eqz
              br_if 2 (;@3;)
              local.get 2
              i32.load offset=12
              i32.load offset=16
              local.get 1
              call $fn_435
              local.tee 1
              if  ;; label = @6
                local.get 2
                i32.load offset=36
                local.get 0
                i32.const 2
                i32.shl
                i32.add
                local.get 1
                i32.store
                block  ;; label = @7
                  local.get 2
                  i32.load offset=44
                  local.tee 3
                  i32.const 16711680
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 1
                  local.get 2
                  i32.load offset=28
                  local.get 0
                  i32.add
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 2
                  local.get 3
                  i32.const -16711681
                  i32.and
                  i32.store offset=44
                end
                local.get 0
                i32.const 1
                i32.add
                local.set 0
                local.get 2
                i32.load offset=32
                local.set 1
                br 2 (;@4;)
              else
                local.get 2
                i32.const -1
                i32.store offset=40
                br 3 (;@3;)
              end
              unreachable
            end
          end
          local.get 2
          i32.const 12
          i32.add
          call $via_QTS_bjson_decode_182
          br 1 (;@2;)
        end
        i64.const 25769803776
      end
      local.set 4
      local.get 2
      i32.load offset=36
      local.tee 1
      if  ;; label = @2
        i32.const 0
        local.set 0
        loop  ;; label = @3
          local.get 2
          i32.load offset=12
          local.set 3
          local.get 0
          local.get 2
          i32.load offset=32
          i32.ge_u
          i32.eqz
          if  ;; label = @4
            local.get 3
            local.get 1
            local.get 0
            i32.const 2
            i32.shl
            i32.add
            i32.load
            call $fn_25
            local.get 0
            i32.const 1
            i32.add
            local.set 0
            local.get 2
            i32.load offset=36
            local.set 1
            br 1 (;@3;)
          end
        end
        local.get 3
        i32.load offset=16
        local.tee 0
        i32.const 16
        i32.add
        local.get 1
        local.get 0
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 2
      i32.load offset=12
      i32.load offset=16
      local.tee 0
      i32.const 16
      i32.add
      local.get 2
      i32.load offset=48
      local.get 0
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 4
    call $fn_47
    local.get 2
    i32.const -64
    i32.sub
    global.set 0)

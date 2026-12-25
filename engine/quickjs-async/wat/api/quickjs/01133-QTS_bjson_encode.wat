  ;; Function 1133
  ;; Exports: Ka = QTS_bjson_encode
  (func $QTS_bjson_encode (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 36
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=8
      local.set 2
      local.get 4
      i32.load offset=12
      local.set 3
      local.get 4
      i32.load offset=16
      local.set 5
      local.get 4
      i32.load offset=20
      local.set 6
      local.get 4
      i64.load offset=24 align=4
      local.set 9
      local.get 4
      i32.load offset=32
      local.set 8
      local.get 4
      i32.load offset=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 112
        i32.sub
        local.tee 2
        global.set 0
        local.get 1
        i64.load
        local.set 9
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
        local.get 2
        i32.const 0
        i32.store offset=84
        local.get 2
        i32.const 68
        i32.add
        local.set 8
        i32.const 0
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 2
        local.get 9
        call $via_QTS_bjson_encode_119
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 3
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 3
                br_if 1 (;@5;)
                local.get 2
                i32.load
                i32.load offset=16
                local.set 5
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
                local.tee 9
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
                local.get 5
                i32.store offset=24
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 1
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 3
                i32.const 5
                call $fn_22
                i32.const 1
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                i32.load offset=48
                local.set 6
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 3
                local.get 6
                call $via_QTS_bjson_encode_43
                i32.const 2
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              loop  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  local.get 2
                  i32.load offset=48
                  i32.lt_s
                  local.set 6
                end
                local.get 6
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 5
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
                    local.set 6
                  end
                  global.get 1
                  i32.eqz
                  local.get 7
                  i32.const 3
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 2
                    local.get 6
                    call $via_QTS_bjson_encode_774
                    i32.const 3
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 1
                    i32.const 1
                    i32.add
                    local.set 1
                    br 2 (;@6;)
                  end
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                i32.load offset=8
                local.set 5
                local.get 2
                i32.const 88
                i32.add
                local.set 1
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 4
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 1
                local.get 5
                call $fn_204
                i32.const 4
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 6
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                i32.load offset=88
                local.set 1
                local.get 6
                i32.eqz
                local.tee 6
                br_if 2 (;@4;)
                local.get 1
                i32.eqz
                local.tee 3
                br_if 1 (;@5;)
                local.get 2
                i32.load offset=104
                local.set 5
                local.get 2
                i32.load offset=108
                local.set 3
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 5
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 3
                local.get 1
                i32.const 0
                local.get 5
                call_indirect (type 1)
                i32.const 5
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 1
              end
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 6
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 8
              call $via_QTS_bjson_encode_773
              i32.const 6
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.load offset=16
              local.tee 1
              i32.const 16
              i32.add
              local.set 3
              local.get 2
              i32.load offset=36
              local.set 5
              local.get 1
              i32.load offset=4
              local.set 1
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 7
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 3
              local.get 5
              local.get 1
              call_indirect (type 0)
              i32.const 7
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.load offset=16
              local.tee 0
              i32.const 16
              i32.add
              local.set 1
              local.get 2
              i32.load offset=44
              local.set 3
              local.get 0
              i32.load offset=4
              local.set 0
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 8
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 1
              local.get 3
              local.get 0
              call_indirect (type 0)
              i32.const 8
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              i32.load offset=4
              local.tee 0
              i32.eqz
              br_if 2 (;@3;)
              local.get 2
              i32.load offset=20
              local.set 3
              local.get 2
              i32.load offset=24
              local.set 1
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 9
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 1
              local.get 0
              i32.const 0
              local.get 3
              call_indirect (type 1)
              i32.const 9
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 0
            end
            global.get 1
            i32.eqz
            br_if 1 (;@3;)
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.load offset=92
            local.tee 6
            if  ;; label = @5
              local.get 1
              local.get 5
              i32.add
              local.get 1
              local.get 6
              memory.copy
            end
            local.get 5
            if  ;; label = @5
              local.get 1
              local.get 2
              i32.load offset=4
              local.get 5
              memory.copy
            end
            local.get 2
            local.get 5
            local.get 6
            i32.add
            i32.store offset=92
            local.get 2
            i32.load offset=4
            local.set 1
          end
          local.get 1
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              i32.load offset=24
              local.set 5
              local.get 2
              i32.load offset=20
              local.set 6
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 10
            i32.eq
            i32.or
            if (result i32)  ;; label = @5
              local.get 5
              local.get 1
              i32.const 0
              local.get 6
              call_indirect (type 1)
              i32.const 10
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            else
              local.get 1
            end
            local.set 1
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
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
            local.tee 9
            i64.store align=4
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 11
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 8
            call $via_QTS_bjson_encode_773
            i32.const 11
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.load offset=16
            local.tee 1
            i32.const 16
            i32.add
            local.set 3
            local.get 2
            i32.load offset=36
            local.set 5
            local.get 1
            i32.load offset=4
            local.set 1
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 12
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 3
            local.get 5
            local.get 1
            call_indirect (type 0)
            i32.const 12
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.load offset=16
            local.tee 1
            i32.const 16
            i32.add
            local.set 3
            local.get 2
            i32.load offset=44
            local.set 5
            local.get 1
            i32.load offset=4
            local.set 1
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 13
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 3
            local.get 5
            local.get 1
            call_indirect (type 0)
            i32.const 13
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.load offset=4
            local.tee 1
            i32.eqz
            local.tee 3
            br_if 1 (;@3;)
            local.get 2
            i64.load32_u offset=8
            local.set 9
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 14
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i64.const 12884901888
            local.get 9
            i32.const 0
            i32.const 19
            local.get 1
            i32.const 44
            i32.const 1
            call $fn_299
            i32.const 14
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 9
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.load offset=16
            local.tee 0
            i32.const 16
            i32.add
            local.set 3
            local.get 0
            i32.load offset=4
            local.set 0
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 15
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 3
            local.get 1
            local.get 0
            call_indirect (type 0)
            i32.const 15
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 9
        i64.const 25769803776
        global.get 1
        select
        local.set 9
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 9
        call $fn_48
        local.get 2
        i32.const 112
        i32.add
        global.set 0
        return
      end
      unreachable
    end
    local.set 4
    global.get 2
    i32.load
    local.get 4
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 4
    local.get 0
    i32.store
    local.get 4
    local.get 1
    i32.store offset=4
    local.get 4
    local.get 2
    i32.store offset=8
    local.get 4
    local.get 3
    i32.store offset=12
    local.get 4
    local.get 5
    i32.store offset=16
    local.get 4
    local.get 6
    i32.store offset=20
    local.get 4
    local.get 9
    i64.store offset=24 align=4
    local.get 4
    local.get 8
    i32.store offset=32
    global.get 2
    global.get 2
    i32.load
    i32.const 36
    i32.add
    i32.store
    i32.const 0)

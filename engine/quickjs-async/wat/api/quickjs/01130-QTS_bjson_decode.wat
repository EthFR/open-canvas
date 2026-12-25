  ;; Function 1130
  ;; Exports: La = QTS_bjson_decode
  (func $QTS_bjson_decode (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 28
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
      i64.load offset=16 align=4
      local.set 7
      local.get 4
      i32.load offset=24
      local.set 6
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
        local.set 5
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const -64
        i32.add
        local.tee 2
        global.set 0
        local.get 2
        i32.const 8
        i32.add
        local.set 3
        local.get 1
        i64.load
        local.set 7
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 3
        local.get 7
        call $fn_580
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 1
      end
      local.get 3
      local.get 1
      i32.eqz
      global.get 1
      select
      local.set 3
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 3
          if  ;; label = @4
            i64.const 25769803776
            local.set 7
            br 2 (;@2;)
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
          local.get 0
          i32.load offset=32
          local.get 3
          i32.add
          local.tee 6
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
          local.tee 3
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
          local.get 2
          i32.const 63
          i32.add
          local.set 1
          local.get 2
          i32.const 12
          i32.add
          local.set 0
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $via_QTS_bjson_decode_203
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 0
        end
        block  ;; label = @3
          block  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 0
              br_if 1 (;@4;)
              local.get 2
              i32.load8_u offset=63
              local.tee 0
              i32.const 5
              i32.ne
              local.set 1
            end
            local.get 1
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                local.get 0
                i32.store
                local.get 2
                i32.const 5
                i32.store offset=4
                local.get 2
                i32.load offset=12
                local.set 0
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                i32.const 22870
                local.get 2
                call $fn_150
                i32.const 2
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              br_if 1 (;@4;)
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              i32.const 32
              i32.add
              local.set 1
              local.get 2
              i32.const 12
              i32.add
              local.set 0
            end
            global.get 1
            i32.eqz
            local.get 5
            i32.const 3
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              call $via_QTS_bjson_decode_63
              i32.const 3
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 0
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 0
              br_if 1 (;@4;)
              local.get 2
              i32.load offset=32
              local.tee 1
              i32.eqz
              local.set 0
            end
            block  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 0
                br_if 1 (;@5;)
                local.get 1
                i32.const 2
                i32.shl
                local.set 3
                local.get 2
                i32.load offset=12
                local.set 0
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.const 4
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 3
                call $fn_64
                i32.const 4
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 0
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                local.get 0
                i32.store offset=36
                local.get 0
                br_if 1 (;@5;)
                local.get 2
                i32.const -1
                i32.store offset=40
                br 2 (;@4;)
              end
            end
            local.get 0
            i32.const 0
            global.get 1
            select
            local.set 0
            loop  ;; label = @5
              local.get 1
              local.get 0
              local.get 1
              i32.lt_u
              global.get 1
              select
              local.tee 1
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 1
                local.get 2
                i32.const 12
                i32.add
                global.get 1
                select
                local.set 1
                global.get 1
                i32.eqz
                local.get 5
                i32.const 5
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 1
                  call $via_QTS_bjson_decode_771
                  i32.const 5
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 1
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i32.eqz
                  local.tee 3
                  br_if 3 (;@4;)
                  local.get 2
                  i32.load offset=12
                  i32.load offset=16
                  local.set 3
                end
                global.get 1
                i32.eqz
                local.get 5
                i32.const 6
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 3
                  local.get 1
                  call $fn_435
                  i32.const 6
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 1
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  if  ;; label = @8
                    local.get 2
                    i32.load offset=36
                    local.get 0
                    i32.const 2
                    i32.shl
                    i32.add
                    local.get 1
                    i32.store
                    block  ;; label = @9
                      local.get 2
                      i32.load offset=44
                      local.tee 3
                      i32.const 16711680
                      i32.and
                      i32.eqz
                      local.tee 6
                      br_if 0 (;@9;)
                      local.get 2
                      i32.load offset=28
                      local.get 0
                      i32.add
                      local.tee 6
                      local.get 1
                      i32.eq
                      br_if 0 (;@9;)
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
                    br 3 (;@5;)
                  else
                    local.get 2
                    i32.const -1
                    i32.store offset=40
                    br 4 (;@4;)
                  end
                  unreachable
                end
              end
            end
            local.get 0
            local.get 2
            i32.const 12
            i32.add
            global.get 1
            select
            local.set 0
            global.get 1
            i32.eqz
            local.get 5
            i32.const 7
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              call $via_QTS_bjson_decode_183
              i32.const 7
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 7
            end
            global.get 1
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 7
          i64.const 25769803776
          global.get 1
          select
          local.set 7
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          i32.load offset=36
          local.set 1
        end
        local.get 1
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          i32.const 0
          global.get 1
          select
          local.set 0
          loop  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 0
              local.get 2
              i32.load offset=32
              i32.lt_u
              local.set 6
              local.get 2
              i32.load offset=12
              local.set 3
            end
            local.get 6
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 0
                i32.const 2
                i32.shl
                local.tee 6
                local.get 1
                i32.add
                i32.load
                local.set 1
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.const 8
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 3
                local.get 1
                call $fn_26
                i32.const 8
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 0
                i32.const 1
                i32.add
                local.set 0
                local.get 2
                i32.load offset=36
                local.set 1
                br 2 (;@4;)
              end
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 3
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
          local.get 5
          i32.const 9
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 3
            local.get 1
            local.get 0
            call_indirect (type 0)
            i32.const 9
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          i32.load offset=12
          i32.load offset=16
          local.tee 0
          i32.const 16
          i32.add
          local.set 1
          local.get 2
          i32.load offset=48
          local.set 3
          local.get 0
          i32.load offset=4
          local.set 0
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 10
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 1
          local.get 3
          local.get 0
          call_indirect (type 0)
          i32.const 10
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 7
        call $fn_48
        local.get 2
        i32.const -64
        i32.sub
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
    local.get 7
    i64.store offset=16 align=4
    local.get 4
    local.get 6
    i32.store offset=24
    global.get 2
    global.get 2
    i32.load
    i32.const 28
    i32.add
    i32.store
    i32.const 0)

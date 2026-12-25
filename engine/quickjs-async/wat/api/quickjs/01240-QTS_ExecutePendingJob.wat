  ;; Function 1240
  ;; Exports: ha = QTS_ExecutePendingJob
  (func $QTS_ExecutePendingJob (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 60
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=4
      local.set 1
      local.get 4
      i32.load offset=8
      local.set 2
      local.get 4
      i32.load offset=12
      local.set 5
      local.get 4
      i32.load offset=16
      local.set 7
      local.get 4
      i32.load offset=20
      local.set 6
      local.get 4
      i64.load offset=24 align=4
      local.set 12
      local.get 4
      i32.load offset=32
      local.set 8
      local.get 4
      i32.load offset=36
      local.set 9
      local.get 4
      i32.load offset=40
      local.set 10
      local.get 4
      i32.load offset=44
      local.set 11
      local.get 4
      i64.load offset=48 align=4
      local.set 13
      local.get 4
      i32.load offset=56
      local.set 4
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
        local.set 3
      end
      local.get 11
      local.get 0
      i32.const 168
      i32.add
      global.get 1
      select
      local.set 11
      block  ;; label = @2
        loop  ;; label = @3
          block  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 1
              local.get 10
              i32.eq
              br_if 1 (;@4;)
              local.get 11
              local.get 0
              i32.load offset=172
              local.tee 5
              i32.eq
              br_if 1 (;@4;)
              local.get 5
              i32.load
              local.tee 7
              local.get 5
              i32.load offset=4
              local.tee 6
              i32.store offset=4
              local.get 6
              local.get 7
              i32.store
              local.get 5
              i64.const 0
              i64.store align=4
              i32.const 0
              local.set 6
              local.get 5
              i32.load offset=16
              local.set 8
              local.get 5
              i32.const 24
              i32.add
              local.set 9
              local.get 5
              i32.load offset=8
              local.set 7
              local.get 5
              i32.load offset=12
              local.set 4
            end
            global.get 1
            i32.eqz
            local.get 3
            i32.eqz
            i32.or
            if  ;; label = @5
              local.get 7
              local.get 8
              local.get 9
              local.get 4
              call_indirect (type 22)
              i32.const 0
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 12
            end
            loop  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 6
                local.get 5
                i32.load offset=16
                i32.lt_s
                local.set 8
              end
              local.get 8
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 9
                  local.get 6
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 8
                  i64.load
                  local.set 13
                end
                global.get 1
                i32.eqz
                local.get 3
                i32.const 1
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 7
                  local.get 13
                  call $fn_20
                  i32.const 1
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 6
                  i32.const 1
                  i32.add
                  local.set 6
                  br 2 (;@5;)
                end
              end
            end
            global.get 1
            i32.eqz
            local.get 3
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 7
              local.get 12
              call $fn_20
              i32.const 2
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 7
              i32.load offset=16
              local.tee 6
              i32.const 16
              i32.add
              local.set 9
              local.get 6
              i32.load offset=4
              local.set 6
            end
            global.get 1
            i32.eqz
            local.get 3
            i32.const 3
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 9
              local.get 5
              local.get 6
              call_indirect (type 0)
              i32.const 3
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 7
              i32.load
              local.set 5
            end
            global.get 1
            i32.eqz
            local.get 3
            i32.const 4
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 7
              call $fn_192
              i32.const 4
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
              local.get 7
              i32.const 0
              local.get 5
              i32.const 1
              i32.gt_s
              select
              i32.store
              local.get 12
              i64.const -4294967296
              i64.and
              local.tee 12
              i64.const 25769803776
              i64.eq
              local.tee 5
              if  ;; label = @6
                local.get 7
                i32.load offset=16
                local.tee 0
                i64.load offset=136
                local.set 12
                local.get 0
                i64.const 17179869184
                i64.store offset=136
                br 4 (;@2;)
              else
                local.get 10
                i32.const 1
                i32.add
                local.set 10
                br 3 (;@3;)
              end
              unreachable
            end
          end
        end
        local.get 12
        local.get 10
        i64.extend_i32_u
        global.get 1
        select
        local.set 12
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 12
        call $fn_48
        return
      end
      unreachable
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i32.store offset=4
    local.get 3
    local.get 2
    i32.store offset=8
    local.get 3
    local.get 5
    i32.store offset=12
    local.get 3
    local.get 7
    i32.store offset=16
    local.get 3
    local.get 6
    i32.store offset=20
    local.get 3
    local.get 12
    i64.store offset=24 align=4
    local.get 3
    local.get 8
    i32.store offset=32
    local.get 3
    local.get 9
    i32.store offset=36
    local.get 3
    local.get 10
    i32.store offset=40
    local.get 3
    local.get 11
    i32.store offset=44
    local.get 3
    local.get 13
    i64.store offset=48 align=4
    local.get 3
    local.get 4
    i32.store offset=56
    global.get 2
    global.get 2
    i32.load
    i32.const 60
    i32.add
    i32.store
    i32.const 0)

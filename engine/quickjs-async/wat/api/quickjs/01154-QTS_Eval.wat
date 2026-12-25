  ;; Function 1154
  ;; Exports: qa = QTS_Eval
  (func $QTS_Eval (type 26) (param $context i32) (param $source i32) (param $byteLength i32) (param $filename i32) (param $detectModule i32) (param $flags i32) (result i32)
    (local i32 i32 i32 i64 i64 i64 i64 i64)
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
      local.tee 6
      i32.load
      local.set $context
      local.get 6
      i32.load offset=8
      local.set $byteLength
      local.get 6
      i32.load offset=12
      local.set $filename
      local.get 6
      i32.load offset=16
      local.set $detectModule
      local.get 6
      i32.load offset=20
      local.set $flags
      local.get 6
      i64.load offset=24 align=4
      local.set 9
      local.get 6
      i32.load offset=32
      local.set 8
      local.get 6
      i64.load offset=36 align=4
      local.set 11
      local.get 6
      i64.load offset=44 align=4
      local.set 12
      local.get 6
      i64.load offset=52 align=4
      local.set 13
      local.get 6
      i32.load offset=4
      local.set $source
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
        i32.const 16
        i32.sub
        local.tee 8
        global.set 0
        local.get $detectModule
        if  ;; label = @3
          local.get 8
          local.get $source
          i32.store offset=8
          local.get 8
          i32.const 8
          i32.add
          local.tee 6
          local.get $source
          local.get $byteLength
          i32.add
          call $via_QTS_Eval_778
          i32.const 1
          local.set $detectModule
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 6
                i32.const 0
                call $via_QTS_Eval_558
                i32.const 53
                i32.add
                br_table 2 (;@4;) 1 (;@5;) 0 (;@6;) 1 (;@5;)
              end
              local.get 8
              i32.const 8
              i32.add
              i32.const 0
              call $via_QTS_Eval_558
              local.tee $detectModule
              i32.const 46
              i32.ne
              local.get $detectModule
              i32.const 40
              i32.ne
              i32.and
              local.set $detectModule
              br 1 (;@4;)
            end
            i32.const 0
            local.set $detectModule
          end
          local.get $detectModule
          local.get $flags
          i32.or
          local.set $flags
        end
        local.get $flags
        i32.const 33
        i32.and
        i32.const 1
        i32.eq
        local.set $detectModule
      end
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get $detectModule
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get $detectModule
            local.get $flags
            i32.const 32
            i32.or
            global.get 1
            select
            local.set $detectModule
            global.get 1
            i32.eqz
            local.get 7
            i32.eqz
            i32.or
            if  ;; label = @5
              local.get $context
              local.get $source
              local.get $byteLength
              local.get $filename
              local.get $detectModule
              call $via_QTS_Eval_557
              i32.const 0
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 9
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 9
              i64.const -4294967296
              i64.and
              local.tee 12
              i64.const -12884901888
              i64.ne
              local.set $source
            end
            local.get $source
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 12
                i64.const 25769803776
                i64.eq
                local.tee $source
                if  ;; label = @7
                  local.get 9
                  call $fn_48
                  br 5 (;@2;)
                end
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 1
              i32.eq
              i32.or
              if  ;; label = @6
                local.get $context
                local.get 9
                call $fn_20
                i32.const 1
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get $context
                i32.const 6806
                i32.const 0
                call $fn_55
                i32.const 2
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                i64.const 25769803776
                call $fn_48
                br 4 (;@2;)
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 9
              i32.wrap_i64
              local.tee $source
              i32.eqz
              local.set $byteLength
            end
            local.get $byteLength
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              local.get 7
              i32.const 3
              i32.eq
              i32.or
              if  ;; label = @6
                local.get $context
                local.get 9
                call $fn_20
                i32.const 3
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 4
              i32.eq
              i32.or
              if  ;; label = @6
                local.get $context
                i32.const 12179
                i32.const 0
                call $fn_55
                i32.const 4
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                i64.const 25769803776
                call $fn_48
                br 4 (;@2;)
              end
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 5
            i32.eq
            i32.or
            if  ;; label = @5
              local.get $context
              local.get 9
              call $via_QTS_Eval_777
              i32.const 5
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 9
            end
            global.get 1
            i32.eqz
            br_if 1 (;@3;)
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 6
          i32.eq
          i32.or
          if  ;; label = @4
            local.get $context
            local.get $source
            local.get $byteLength
            local.get $filename
            local.get $flags
            call $via_QTS_Eval_557
            i32.const 6
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 9
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get $flags
          i32.const 1
          i32.and
          i32.eqz
          local.get 9
          i64.const -4294967296
          i64.and
          local.tee 11
          i64.const 25769803776
          i64.eq
          i32.or
          local.set $byteLength
        end
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get $byteLength
            br_if 1 (;@3;)
            local.get 9
            call $fn_556
            i32.const 1
            i32.add
            local.set $byteLength
          end
          block  ;; label = @4
            block  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                block  ;; label = @7
                  local.get $byteLength
                  br_table 0 (;@7;) 3 (;@4;) 0 (;@7;) 2 (;@5;) 4 (;@3;)
                end
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 7
              i32.eq
              i32.or
              if  ;; label = @6
                local.get $context
                local.get 9
                call $fn_20
                i32.const 7
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 8
              i32.eq
              i32.or
              if  ;; label = @6
                local.get $context
                local.get $source
                call $fn_257
                i32.const 8
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 9
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 9
                call $fn_48
                br 4 (;@2;)
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 9
              call $fn_555
              local.set 11
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 9
            i32.eq
            i32.or
            if  ;; label = @5
              local.get $context
              local.get 11
              call $fn_139
              i32.const 9
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 10
            i32.eq
            i32.or
            if  ;; label = @5
              local.get $context
              local.get 9
              call $fn_20
              i32.const 10
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              i64.const 25769803776
              call $fn_48
              br 3 (;@2;)
            end
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 11
          i32.eq
          i32.or
          if  ;; label = @4
            local.get $context
            local.get $source
            call $fn_257
            i32.const 11
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 12
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 8
            local.get 12
            i64.store offset=8
            local.get 12
            i64.const -4294967296
            i64.and
            local.tee 11
            i64.const 25769803776
            i64.eq
            local.set $source
          end
          local.get $source
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            local.get 7
            i32.const 12
            i32.eq
            i32.or
            if  ;; label = @5
              local.get $context
              local.get 9
              call $fn_20
              i32.const 12
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 12
              call $fn_48
              br 3 (;@2;)
            end
          end
          local.get $source
          local.get 8
          i32.const 8
          i32.add
          global.get 1
          select
          local.set $source
          global.get 1
          i32.eqz
          local.get 7
          i32.const 13
          i32.eq
          i32.or
          if  ;; label = @4
            local.get $context
            i32.const 46
            i32.const 0
            i32.const 0
            i32.const 1
            local.get $source
            call $fn_112
            i32.const 13
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 13
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 8
            local.get 13
            i64.store
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 14
          i32.eq
          i32.or
          if  ;; label = @4
            local.get $context
            local.get 12
            call $fn_20
            i32.const 14
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          local.get $source
          local.get 13
          i64.const 25769803776
          i64.ne
          global.get 1
          select
          local.tee $source
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            local.get 7
            i32.const 15
            i32.eq
            i32.or
            if  ;; label = @5
              local.get $context
              i32.const 11871
              call $fn_140
              i32.const 15
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set $source
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 16
            i32.eq
            i32.or
            if  ;; label = @5
              local.get $context
              local.get 9
              local.get $source
              i32.const 1
              local.get 8
              call $via_QTS_Eval_289
              i32.const 16
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 13
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 17
            i32.eq
            i32.or
            if  ;; label = @5
              local.get $context
              local.get $source
              call $fn_26
              i32.const 17
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 8
              i64.load
              local.set 11
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 18
            i32.eq
            i32.or
            if  ;; label = @5
              local.get $context
              local.get 11
              call $fn_20
              i32.const 18
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 19
          i32.eq
          i32.or
          if  ;; label = @4
            local.get $context
            local.get 9
            call $fn_20
            i32.const 19
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 13
            call $fn_48
            br 2 (;@2;)
          end
        end
        global.get 1
        if (result i32)  ;; label = @3
          local.get $flags
        else
          local.get 9
          call $fn_48
        end
      end
      local.set $flags
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 8
        i32.const 16
        i32.add
        global.set 0
        local.get $flags
        return
      end
      unreachable
    end
    local.set 6
    global.get 2
    i32.load
    local.get 6
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 6
    local.get $context
    i32.store
    local.get 6
    local.get $source
    i32.store offset=4
    local.get 6
    local.get $byteLength
    i32.store offset=8
    local.get 6
    local.get $filename
    i32.store offset=12
    local.get 6
    local.get $detectModule
    i32.store offset=16
    local.get 6
    local.get $flags
    i32.store offset=20
    local.get 6
    local.get 9
    i64.store offset=24 align=4
    local.get 6
    local.get 8
    i32.store offset=32
    local.get 6
    local.get 11
    i64.store offset=36 align=4
    local.get 6
    local.get 12
    i64.store offset=44 align=4
    local.get 6
    local.get 13
    i64.store offset=52 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 60
    i32.add
    i32.store
    i32.const 0)

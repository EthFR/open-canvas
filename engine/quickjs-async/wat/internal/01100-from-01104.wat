  ;; Function 1104
  ;; Initial table slot: 67
  (func $fn_1104 (type 1) (param i32 i32 i32) (result i32)
    (local i64 i64)
    local.get 0
    i32.load
    i64.load offset=136
    local.tee 3
    local.get 1
    i32.load
    i64.load offset=136
    local.tee 4
    i64.gt_s
    local.get 3
    local.get 4
    i64.lt_s
    i32.sub)
  ;; Function 1105
  ;; Initial table slot: 65
  (func $fn_1105 (type 15) (param i32 i64 i32 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 44
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 6
      i32.load
      local.set 0
      local.get 6
      i32.load offset=12
      local.set 2
      local.get 6
      i32.load offset=16
      local.set 3
      local.get 6
      i32.load offset=20
      local.set 4
      local.get 6
      i32.load offset=24
      local.set 5
      local.get 6
      i32.load offset=28
      local.set 8
      local.get 6
      i32.load offset=32
      local.set 9
      local.get 6
      i32.load offset=36
      local.set 10
      local.get 6
      i32.load offset=40
      local.set 11
      local.get 6
      i64.load offset=4 align=4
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
        i32.const 32
        i32.sub
        local.tee 2
        global.set 0
        local.get 5
        i32.load
        local.tee 3
        i32.load8_u offset=103
        i32.const 4
        i32.sub
        local.set 4
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 4
                br_table 2 (;@4;) 0 (;@6;) 1 (;@5;)
              end
              i64.const 12884901888
              local.set 1
              local.get 3
              i32.load8_u offset=176
              br_if 3 (;@2;)
              i32.const 10781
              i32.const 18527
              i32.const 30716
              i32.const 18268
              call $host_b
              unreachable
            end
            i32.const 21287
            i32.const 18527
            i32.const 30719
            i32.const 18268
            call $host_b
            unreachable
          end
          local.get 3
          i32.load8_u offset=176
          i32.eqz
          local.set 4
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 4
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 3
                i32.load offset=132
                i32.eqz
                local.tee 4
                br_if 2 (;@4;)
                local.get 3
                i32.const 0
                i32.store offset=132
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.eqz
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 3
                call $fn_678
                i32.const 0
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
                i32.const 0
                i32.store offset=28
                local.get 2
                i64.const 0
                i64.store offset=20 align=4
                local.get 2
                i32.const 20
                i32.add
                local.set 4
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 1
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 3
                local.get 4
                call $fn_677
                i32.const 1
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 3
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                i32.load offset=20
                local.set 4
                local.get 3
                i32.const 0
                i32.lt_s
                local.tee 3
                if  ;; label = @7
                  i64.const 25769803776
                  local.set 1
                  br 4 (;@3;)
                end
                local.get 2
                i32.load offset=24
                local.set 3
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 4
                local.get 3
                i32.const 4
                i32.const 67
                i32.const 0
                call $fn_218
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
                local.get 3
                i32.const 0
                local.get 3
                i32.const 0
                i32.gt_s
                select
                local.set 11
                i32.const 0
                local.set 5
              end
              loop  ;; label = @6
                i32.const 0
                local.get 10
                local.get 3
                local.get 5
                local.get 11
                i32.eq
                global.get 1
                select
                local.tee 3
                global.get 1
                select
                local.tee 10
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                global.get 1
                select
                if  ;; label = @7
                  i64.const 12884901888
                  local.set 1
                  br 4 (;@3;)
                end
                local.get 10
                i32.eqz
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 4
                    local.get 5
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    local.tee 3
                    i32.load offset=100
                    local.tee 8
                    i32.const -16777216
                    i32.and
                    i32.const 83886080
                    i32.eq
                    local.set 9
                  end
                  block  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 9
                      if  ;; label = @10
                        local.get 3
                        i32.load8_u offset=176
                        local.tee 3
                        br_if 2 (;@8;)
                        i32.const 10758
                        i32.const 18527
                        i32.const 30744
                        i32.const 18268
                        call $host_b
                        unreachable
                      end
                      local.get 8
                      i32.const 255
                      i32.and
                      local.set 8
                    end
                    local.get 8
                    global.get 1
                    i32.const 2
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      global.get 1
                      i32.eqz
                      local.get 7
                      i32.const 3
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 3
                        call $via_QTS_Eval_681
                        i32.const 3
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                      global.get 1
                      i32.eqz
                      br_if 1 (;@8;)
                    end
                    local.get 8
                    local.get 2
                    i32.const 8
                    i32.add
                    global.get 1
                    select
                    local.set 8
                    global.get 1
                    i32.eqz
                    local.get 7
                    i32.const 4
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 3
                      local.get 8
                      call $via_QTS_Eval_680
                      i32.const 4
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 9
                    end
                    local.get 9
                    local.get 9
                    i32.const 0
                    i32.lt_s
                    global.get 1
                    select
                    local.tee 9
                    global.get 1
                    i32.const 2
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 3
                        local.get 3
                        i32.load
                        i32.const 1
                        i32.add
                        local.tee 9
                        i32.store
                        local.get 2
                        local.get 3
                        i64.extend_i32_u
                        i64.const -12884901888
                        i64.or
                        local.tee 1
                        i64.store
                      end
                      global.get 1
                      i32.eqz
                      local.get 7
                      i32.const 5
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 1
                        local.get 5
                        local.get 8
                        local.get 5
                        local.get 2
                        call $fn_506
                        drop
                        i32.const 5
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                      global.get 1
                      i32.eqz
                      local.get 7
                      i32.const 6
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 1
                        call $fn_20
                        i32.const 6
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 2
                        i64.load offset=8
                        local.set 1
                      end
                      global.get 1
                      i32.eqz
                      local.get 7
                      i32.const 7
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 1
                        call $fn_20
                        i32.const 7
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                      global.get 1
                      i32.eqz
                      br_if 1 (;@8;)
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 3
                      i32.const 0
                      i32.store offset=132
                    end
                    global.get 1
                    i32.eqz
                    local.get 7
                    i32.const 8
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 3
                      call $fn_678
                      i32.const 8
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 5
                    i32.const 1
                    i32.add
                    local.set 5
                    br 2 (;@6;)
                  end
                end
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              i32.const 10780
              i32.const 18527
              i32.const 30720
              i32.const 18268
              call $host_b
              unreachable
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i32.const 11119
            i32.const 18527
            i32.const 30721
            i32.const 18268
            call $host_b
            unreachable
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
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
        i32.const 9
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 3
          local.get 4
          local.get 0
          call_indirect (type 0)
          i32.const 9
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
        local.get 2
        i32.const 32
        i32.add
        global.set 0
        local.get 1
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
    local.get 0
    i32.store
    local.get 6
    local.get 1
    i64.store offset=4 align=4
    local.get 6
    local.get 2
    i32.store offset=12
    local.get 6
    local.get 3
    i32.store offset=16
    local.get 6
    local.get 4
    i32.store offset=20
    local.get 6
    local.get 5
    i32.store offset=24
    local.get 6
    local.get 8
    i32.store offset=28
    local.get 6
    local.get 9
    i32.store offset=32
    local.get 6
    local.get 10
    i32.store offset=36
    local.get 6
    local.get 11
    i32.store offset=40
    global.get 2
    global.get 2
    i32.load
    i32.const 44
    i32.add
    i32.store
    i64.const 0)

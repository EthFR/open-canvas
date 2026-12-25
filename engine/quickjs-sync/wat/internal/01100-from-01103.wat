  ;; Function 1103
  ;; Initial table slot: 67
  (func $fn_1103 (type 1) (param i32 i32 i32) (result i32)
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
  ;; Function 1104
  ;; Initial table slot: 65
  (func $fn_1104 (type 15) (param i32 i64 i32 i32 i32 i32) (result i64)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 5
            i32.load
            local.tee 3
            i32.load8_u offset=103
            i32.const 4
            i32.sub
            br_table 2 (;@2;) 0 (;@4;) 1 (;@3;)
          end
          i64.const 12884901888
          local.set 1
          local.get 3
          i32.load8_u offset=176
          br_if 2 (;@1;)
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
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.load8_u offset=176
          i32.eqz
          if  ;; label = @4
            local.get 3
            i32.load offset=132
            i32.eqz
            br_if 1 (;@3;)
            local.get 3
            i32.const 0
            i32.store offset=132
            local.get 0
            local.get 3
            call $fn_678
            local.get 2
            i32.const 0
            i32.store offset=28
            local.get 2
            i64.const 0
            i64.store offset=20 align=4
            local.get 0
            local.get 3
            local.get 2
            i32.const 20
            i32.add
            call $fn_677
            local.get 2
            i32.load offset=20
            local.set 4
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              i64.const 25769803776
              local.set 1
              br 3 (;@2;)
            end
            local.get 4
            local.get 2
            i32.load offset=24
            local.tee 3
            i32.const 4
            i32.const 67
            i32.const 0
            call $fn_217
            local.get 3
            i32.const 0
            local.get 3
            i32.const 0
            i32.gt_s
            select
            local.set 7
            i32.const 0
            local.set 5
            loop  ;; label = @5
              local.get 5
              local.get 7
              i32.eq
              if  ;; label = @6
                i64.const 12884901888
                local.set 1
                br 4 (;@2;)
              else
                block  ;; label = @7
                  local.get 4
                  local.get 5
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.tee 3
                  i32.load offset=100
                  local.tee 6
                  i32.const -16777216
                  i32.and
                  i32.const 83886080
                  i32.eq
                  if  ;; label = @8
                    local.get 3
                    i32.load8_u offset=176
                    br_if 1 (;@7;)
                    i32.const 10758
                    i32.const 18527
                    i32.const 30744
                    i32.const 18268
                    call $host_b
                    unreachable
                  end
                  local.get 6
                  i32.const 255
                  i32.and
                  if  ;; label = @8
                    local.get 0
                    local.get 3
                    call $via_QTS_Eval_681
                    br 1 (;@7;)
                  end
                  local.get 0
                  local.get 3
                  local.get 2
                  i32.const 8
                  i32.add
                  local.tee 6
                  call $via_QTS_Eval_680
                  i32.const 0
                  i32.lt_s
                  if  ;; label = @8
                    local.get 3
                    local.get 3
                    i32.load
                    i32.const 1
                    i32.add
                    i32.store
                    local.get 2
                    local.get 3
                    i64.extend_i32_u
                    i64.const -12884901888
                    i64.or
                    local.tee 1
                    i64.store
                    local.get 0
                    local.get 1
                    local.get 5
                    local.get 6
                    local.get 5
                    local.get 2
                    call $fn_506
                    drop
                    local.get 0
                    local.get 1
                    call $fn_19
                    local.get 0
                    local.get 2
                    i64.load offset=8
                    call $fn_19
                    br 1 (;@7;)
                  end
                  local.get 3
                  i32.const 0
                  i32.store offset=132
                  local.get 0
                  local.get 3
                  call $fn_678
                end
                local.get 5
                i32.const 1
                i32.add
                local.set 5
                br 1 (;@5;)
              end
              unreachable
            end
            unreachable
          end
          i32.const 10780
          i32.const 18527
          i32.const 30720
          i32.const 18268
          call $host_b
          unreachable
        end
        i32.const 11119
        i32.const 18527
        i32.const 30721
        i32.const 18268
        call $host_b
        unreachable
      end
      local.get 0
      i32.load offset=16
      local.tee 0
      i32.const 16
      i32.add
      local.get 4
      local.get 0
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0
    local.get 1)

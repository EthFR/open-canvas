  ;; Function 1013
  ;; Initial table slot: 32
  (func $fn_1013 (type 2) (param i32 i64 i32 i32) (result i64)
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    i32.const 20
    call $fn_641)
  ;; Function 1014
  ;; Initial table slot: 31
  (func $fn_1014 (type 2) (param i32 i64 i32 i32) (result i64)
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    i32.const 19
    call $fn_641)
  ;; Function 1015
  ;; Initial table slot: 28
  (func $fn_1015 (type 23) (param i32 i64 i64 i32 i32 i32) (result i64)
    (local i32 i64 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 5
          i32.const 1
          i32.and
          if  ;; label = @4
            i64.const 25769803776
            local.set 7
            local.get 0
            local.get 6
            i32.const 24
            i32.add
            local.get 1
            i32.const 98
            call $fn_130
            local.tee 5
            i32.eqz
            br_if 3 (;@1;)
            block  ;; label = @5
              local.get 5
              i64.load
              local.tee 1
              i64.const -4294967296
              i64.ge_u
              if  ;; label = @6
                local.get 1
                i32.wrap_i64
                i32.load8_u offset=5
                i32.const 16
                i32.and
                br_if 1 (;@5;)
              end
              local.get 0
              local.get 1
              call $fn_278
              br 4 (;@1;)
            end
            local.get 6
            i64.load offset=24
            local.tee 8
            i64.const -4294967296
            i64.and
            i64.const 12884901888
            i64.eq
            if  ;; label = @5
              local.get 0
              local.get 1
              local.get 2
              local.get 3
              local.get 4
              call $fn_338
              local.set 7
              br 4 (;@1;)
            end
            local.get 0
            local.get 3
            local.get 4
            call $fn_339
            local.tee 9
            i64.const 25769803776
            i64.eq
            br_if 2 (;@2;)
            local.get 5
            i64.load
            local.set 1
            local.get 6
            local.get 2
            i64.store offset=16
            local.get 6
            local.get 9
            i64.store offset=8
            local.get 6
            local.get 1
            i64.store
            local.get 0
            local.get 8
            local.get 5
            i64.load offset=8
            i32.const 3
            local.get 6
            call $fn_28
            local.tee 1
            i64.const -4294967297
            i64.gt_u
            br_if 1 (;@3;)
            local.get 1
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 1 (;@3;)
            local.get 0
            local.get 1
            call $fn_19
            local.get 0
            call $fn_37
            br 2 (;@2;)
          end
          i64.const 25769803776
          local.set 7
          local.get 0
          local.get 6
          i32.const 24
          i32.add
          local.get 1
          i32.const 94
          call $fn_130
          local.tee 5
          i32.eqz
          br_if 2 (;@1;)
          local.get 6
          i64.load offset=24
          local.set 1
          local.get 5
          i32.load8_u offset=16
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 1
            call $fn_19
            local.get 0
            i32.const 10953
            i32.const 0
            call $fn_22
            br 3 (;@1;)
          end
          local.get 1
          i64.const -4294967296
          i64.and
          i64.const 12884901888
          i64.eq
          if  ;; label = @4
            local.get 0
            local.get 5
            i64.load
            local.get 2
            local.get 3
            local.get 4
            call $fn_28
            local.set 7
            br 3 (;@1;)
          end
          local.get 0
          local.get 3
          local.get 4
          call $fn_339
          local.tee 8
          i64.const 25769803776
          i64.eq
          if  ;; label = @4
            local.get 0
            local.get 1
            call $fn_19
            br 3 (;@1;)
          end
          local.get 5
          i64.load
          local.set 7
          local.get 6
          local.get 8
          i64.store offset=16
          local.get 6
          local.get 2
          i64.store offset=8
          local.get 6
          local.get 7
          i64.store
          local.get 0
          local.get 1
          local.get 5
          i64.load offset=8
          i32.const 3
          local.get 6
          call $fn_28
          local.set 7
          local.get 0
          local.get 1
          call $fn_19
          local.get 0
          local.get 8
          call $fn_19
          br 2 (;@1;)
        end
        local.get 1
        local.set 7
      end
      local.get 0
      local.get 8
      call $fn_19
      local.get 0
      local.get 9
      call $fn_19
    end
    local.get 6
    i32.const 32
    i32.add
    global.set 0
    local.get 7)
  ;; Function 1016
  ;; Initial table slot: 27
  (func $fn_1016 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64 i64)
    local.get 3
    i64.load offset=8
    local.set 5
    i64.const 25769803776
    local.set 6
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.get 3
          i64.load
          local.tee 4
          call $fn_470
          local.tee 2
          i32.const 0
          i32.ge_s
          if (result i64)  ;; label = @4
            block  ;; label = @5
              local.get 1
              i64.const -4294967296
              i64.and
              i64.const 12884901888
              i64.ne
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=16
              i32.load offset=148
              i64.load offset=8
              local.set 1
              local.get 2
              i32.eqz
              local.get 5
              i64.const -4294967296
              i64.and
              i64.const 12884901888
              i64.ne
              i32.or
              br_if 0 (;@5;)
              local.get 0
              local.get 4
              i32.const 64
              local.get 4
              i32.const 0
              call $fn_24
              local.tee 6
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.eq
              if  ;; label = @6
                local.get 6
                return
              end
              local.get 0
              local.get 6
              local.get 1
              call $fn_69
              local.get 0
              local.get 6
              call $fn_19
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              i64.const -38654705664
              i64.lt_u
              br_if 4 (;@1;)
              local.get 4
              i32.wrap_i64
              local.tee 0
              local.get 0
              i32.load
              i32.const 1
              i32.add
              i32.store
              br 4 (;@1;)
            end
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 4
                  i64.const -4294967296
                  i64.lt_u
                  br_if 0 (;@7;)
                  local.get 4
                  i32.wrap_i64
                  local.tee 3
                  i32.load16_u offset=6
                  i32.const 18
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 3
                  i32.load offset=32
                  local.tee 2
                  local.get 2
                  i32.load
                  i32.const 1
                  i32.add
                  i32.store
                  local.get 2
                  i64.extend_i32_u
                  i64.const -30064771072
                  i64.or
                  local.set 4
                  local.get 5
                  i64.const -4294967296
                  i64.and
                  i64.const 12884901888
                  i64.eq
                  if  ;; label = @8
                    local.get 3
                    i32.load offset=36
                    local.tee 2
                    local.get 2
                    i32.load
                    i32.const 1
                    i32.add
                    i32.store
                    local.get 0
                    local.get 1
                    i32.const 18
                    call $fn_86
                    local.tee 7
                    i64.const -4294967296
                    i64.and
                    i64.const 25769803776
                    i64.eq
                    if  ;; label = @9
                      i64.const 12884901888
                      local.set 5
                      br 6 (;@3;)
                    end
                    local.get 2
                    i64.extend_i32_u
                    i64.const -30064771072
                    i64.or
                    local.set 1
                    br 3 (;@5;)
                  end
                  local.get 5
                  i64.const -38654705664
                  i64.lt_u
                  br_if 1 (;@6;)
                  local.get 5
                  i32.wrap_i64
                  local.tee 2
                  local.get 2
                  i32.load
                  i32.const 1
                  i32.add
                  i32.store
                  br 1 (;@6;)
                end
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      if  ;; label = @10
                        i64.const 12884901888
                        local.set 7
                        local.get 0
                        local.get 4
                        i32.const 112
                        local.get 4
                        i32.const 0
                        call $fn_24
                        local.tee 6
                        i64.const -4294967296
                        i64.and
                        i64.const 25769803776
                        i64.eq
                        if  ;; label = @11
                          i64.const 12884901888
                          local.set 5
                          br 9 (;@2;)
                        end
                        local.get 5
                        i64.const -4294967296
                        i64.and
                        i64.const 12884901888
                        i64.eq
                        if  ;; label = @11
                          local.get 0
                          local.get 4
                          i32.const 113
                          local.get 4
                          i32.const 0
                          call $fn_24
                          local.tee 5
                          i64.const -4294967296
                          i64.and
                          i64.const 25769803776
                          i64.ne
                          br_if 4 (;@7;)
                          br 9 (;@2;)
                        end
                        local.get 6
                        local.set 4
                        local.get 5
                        i64.const -38654705665
                        i64.gt_u
                        br_if 1 (;@9;)
                        br 3 (;@7;)
                      end
                      local.get 4
                      i64.const -38654705664
                      i64.ge_u
                      if  ;; label = @10
                        local.get 4
                        i32.wrap_i64
                        local.tee 2
                        local.get 2
                        i32.load
                        i32.const 1
                        i32.add
                        i32.store
                      end
                      local.get 5
                      i64.const -38654705664
                      i64.lt_u
                      br_if 1 (;@8;)
                    end
                    local.get 5
                    i32.wrap_i64
                    local.tee 2
                    local.get 2
                    i32.load
                    i32.const 1
                    i32.add
                    i32.store
                  end
                  local.get 4
                  local.set 6
                end
                i64.const 12884901888
                local.set 7
                local.get 6
                i64.const -4294967296
                i64.and
                i64.const 12884901888
                i64.eq
                if  ;; label = @7
                  local.get 0
                  i32.const 47
                  call $fn_51
                  local.set 4
                  br 1 (;@6;)
                end
                local.get 0
                local.get 6
                call $fn_40
                local.set 4
                local.get 0
                local.get 6
                call $fn_19
                local.get 4
                local.set 6
                local.get 4
                i64.const -4294967296
                i64.and
                i64.const 25769803776
                i64.eq
                br_if 4 (;@2;)
              end
              local.get 0
              local.get 1
              i32.const 18
              call $fn_86
              local.tee 7
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.eq
              br_if 2 (;@3;)
              local.get 0
              local.get 4
              local.get 5
              call $fn_475
              local.tee 1
              i64.const 25769803776
              i64.eq
              br_if 2 (;@3;)
              local.get 0
              local.get 5
              call $fn_19
            end
            local.get 1
            i64.const -4294967296
            i64.and
            i64.const -30064771072
            i64.eq
            local.get 4
            i64.const -4294967296
            i64.and
            i64.const -30064771072
            i64.eq
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.const 17728
              i32.const 0
              call $fn_22
              local.get 0
              local.get 7
              call $fn_19
              local.get 0
              local.get 1
              call $fn_19
              local.get 0
              local.get 4
              call $fn_19
              i64.const 25769803776
              return
            end
            local.get 7
            i32.wrap_i64
            local.tee 2
            local.get 1
            i64.store32 offset=36
            local.get 2
            local.get 4
            i64.store32 offset=32
            local.get 0
            local.get 7
            i32.const 89
            i64.const 0
            i32.const 2
            call $fn_30
            drop
            local.get 7
          else
            i64.const 25769803776
          end
          return
        end
        local.get 4
        local.set 6
      end
      local.get 0
      local.get 6
      call $fn_19
      local.get 0
      local.get 5
      call $fn_19
      local.get 0
      local.get 7
      call $fn_19
      i64.const 25769803776
      return
    end
    local.get 4)

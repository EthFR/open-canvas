  ;; Function 900
  ;; Initial table slot: 151
  (func $fn_900 (type 35) (param i32 i64 i32 i64 i64 i64 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64 i64 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 7
    global.set 0
    i32.const -1
    local.set 9
    block  ;; label = @1
      local.get 0
      local.get 7
      i32.const 56
      i32.add
      local.get 1
      i32.const 105
      call $fn_130
      local.tee 8
      i32.eqz
      br_if 0 (;@1;)
      local.get 7
      i64.load offset=56
      local.tee 14
      i64.const -4294967296
      i64.and
      i64.const 12884901888
      i64.eq
      if  ;; label = @2
        local.get 0
        local.get 8
        i64.load
        local.get 2
        local.get 3
        local.get 4
        local.get 5
        local.get 6
        call $fn_120
        local.set 9
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      call $fn_87
      local.tee 15
      i64.const 25769803776
      i64.ne
      if  ;; label = @2
        local.get 0
        call $fn_103
        local.tee 1
        i64.const 25769803776
        i64.ne
        if  ;; label = @3
          local.get 6
          i32.const 2048
          i32.and
          local.tee 13
          if  ;; label = @4
            local.get 4
            i64.const -38654705664
            i64.ge_u
            if  ;; label = @5
              local.get 4
              i32.wrap_i64
              local.tee 10
              local.get 10
              i32.load
              i32.const 1
              i32.add
              i32.store
            end
            local.get 0
            local.get 1
            i32.const 69
            local.get 4
            i32.const 7
            call $fn_30
            drop
          end
          local.get 6
          i32.const 4096
          i32.and
          local.tee 10
          if  ;; label = @4
            local.get 5
            i64.const -38654705664
            i64.ge_u
            if  ;; label = @5
              local.get 5
              i32.wrap_i64
              local.tee 11
              local.get 11
              i32.load
              i32.const 1
              i32.add
              i32.store
            end
            local.get 0
            local.get 1
            i32.const 70
            local.get 5
            i32.const 7
            call $fn_30
            drop
          end
          local.get 6
          i32.const 8192
          i32.and
          local.tee 11
          if  ;; label = @4
            local.get 3
            i64.const -38654705664
            i64.ge_u
            if  ;; label = @5
              local.get 3
              i32.wrap_i64
              local.tee 12
              local.get 12
              i32.load
              i32.const 1
              i32.add
              i32.store
            end
            local.get 0
            local.get 1
            i32.const 68
            local.get 3
            i32.const 7
            call $fn_30
            drop
          end
          local.get 6
          i32.const 512
          i32.and
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.const 66
            local.get 6
            i32.const 1
            i32.shr_u
            i32.const 1
            i32.and
            i64.extend_i32_u
            i64.const 4294967296
            i64.or
            i32.const 7
            call $fn_30
            drop
          end
          local.get 6
          i32.const 1024
          i32.and
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.const 67
            local.get 6
            i32.const 2
            i32.shr_u
            i32.const 1
            i32.and
            i64.extend_i32_u
            i64.const 4294967296
            i64.or
            i32.const 7
            call $fn_30
            drop
          end
          local.get 6
          i32.const 256
          i32.and
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.const 65
            local.get 6
            i32.const 1
            i32.and
            i64.extend_i32_u
            i64.const 4294967296
            i64.or
            i32.const 7
            call $fn_30
            drop
          end
          local.get 8
          i64.load
          local.set 16
          local.get 7
          local.get 1
          i64.store offset=48
          local.get 7
          local.get 15
          i64.store offset=40
          local.get 7
          local.get 16
          i64.store offset=32
          local.get 0
          local.get 14
          local.get 8
          i64.load offset=8
          i32.const 3
          local.get 7
          i32.const 32
          i32.add
          call $fn_61
          local.set 14
          local.get 0
          local.get 15
          call $fn_19
          local.get 0
          local.get 1
          call $fn_19
          local.get 14
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 2 (;@1;)
          local.get 0
          local.get 14
          call $fn_45
          i32.eqz
          if  ;; label = @4
            local.get 6
            i32.const 16384
            i32.and
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 9
              br 4 (;@1;)
            end
            local.get 0
            i32.const 10808
            i32.const 0
            call $fn_22
            br 3 (;@1;)
          end
          local.get 0
          local.get 7
          local.get 8
          i32.load
          local.tee 12
          local.get 2
          call $fn_74
          local.tee 2
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 6
          i32.const 257
          i32.and
          local.set 8
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 2
                i32.eqz
                if  ;; label = @7
                  local.get 8
                  i32.const 256
                  i32.eq
                  br_if 1 (;@6;)
                  local.get 12
                  i32.load16_u offset=4
                  i32.const 256
                  i32.and
                  i32.eqz
                  br_if 1 (;@6;)
                  br 3 (;@4;)
                end
                block  ;; label = @7
                  local.get 7
                  i32.load
                  local.tee 2
                  local.get 6
                  call $fn_415
                  i32.eqz
                  br_if 0 (;@7;)
                  block  ;; label = @8
                    local.get 2
                    i32.const 1
                    i32.and
                    br_if 0 (;@8;)
                    local.get 2
                    i32.const 48
                    i32.and
                    i32.const 16
                    i32.eq
                    if  ;; label = @9
                      local.get 13
                      if  ;; label = @10
                        local.get 0
                        local.get 4
                        local.get 7
                        i64.load offset=16
                        call $fn_69
                        i32.eqz
                        br_if 3 (;@7;)
                      end
                      local.get 10
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 0
                      local.get 5
                      local.get 7
                      i64.load offset=24
                      call $fn_69
                      br_if 1 (;@8;)
                      br 2 (;@7;)
                    end
                    local.get 11
                    i32.eqz
                    local.get 2
                    i32.const 2
                    i32.and
                    i32.or
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 3
                    local.get 7
                    i64.load offset=8
                    call $fn_69
                    i32.eqz
                    br_if 1 (;@7;)
                  end
                  local.get 7
                  i32.load
                  local.tee 2
                  i32.const 1
                  i32.and
                  local.get 8
                  i32.const 256
                  i32.eq
                  i32.and
                  br_if 0 (;@7;)
                  local.get 2
                  i32.const 48
                  i32.and
                  i32.const 16
                  i32.eq
                  local.get 6
                  i32.const 514
                  i32.and
                  i32.const 512
                  i32.ne
                  i32.or
                  local.get 2
                  i32.const 3
                  i32.and
                  i32.const 2
                  i32.ne
                  i32.or
                  br_if 2 (;@5;)
                end
                local.get 0
                local.get 7
                call $fn_78
              end
              local.get 0
              i32.const 3604
              i32.const 0
              call $fn_22
              br 4 (;@1;)
            end
            local.get 0
            local.get 7
            call $fn_78
          end
          i32.const 1
          local.set 9
          br 2 (;@1;)
        end
        local.get 0
        local.get 15
        call $fn_19
      end
      local.get 0
      local.get 14
      call $fn_19
    end
    local.get 7
    i32.const -64
    i32.sub
    global.set 0
    local.get 9)
  ;; Function 901
  ;; Initial table slot: 150
  (func $fn_901 (type 20) (param i32 i64 i32) (result i32)
    (local i32 i32 i32 i64 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 3
    global.set 0
    i32.const -1
    local.set 4
    block  ;; label = @1
      local.get 0
      local.get 3
      i32.const 56
      i32.add
      local.get 1
      i32.const 104
      call $fn_130
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i64.load offset=56
      local.tee 1
      i64.const -4294967296
      i64.and
      i64.const 12884901888
      i64.eq
      if  ;; label = @2
        local.get 0
        local.get 5
        i64.load
        local.get 2
        i32.const 0
        call $fn_218
        local.set 4
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      call $fn_87
      local.tee 6
      i64.const 25769803776
      i64.eq
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_19
        br 1 (;@1;)
      end
      local.get 5
      i64.load
      local.set 7
      local.get 3
      local.get 6
      i64.store offset=40
      local.get 3
      local.get 7
      i64.store offset=32
      local.get 0
      local.get 1
      local.get 5
      i64.load offset=8
      i32.const 2
      local.get 3
      i32.const 32
      i32.add
      call $fn_61
      local.set 1
      local.get 0
      local.get 6
      call $fn_19
      local.get 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      call $fn_45
      local.tee 4
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 4
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 0
        local.get 3
        local.get 5
        i32.load
        local.get 2
        call $fn_74
        local.tee 2
        i32.const 0
        i32.ge_s
        if  ;; label = @3
          local.get 2
          i32.eqz
          br_if 2 (;@1;)
          block  ;; label = @4
            local.get 3
            i32.load8_u
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 0
              local.get 5
              i64.load
              call $fn_156
              local.tee 2
              i32.const 0
              i32.lt_s
              br_if 1 (;@4;)
              local.get 2
              br_if 3 (;@2;)
            end
            local.get 0
            i32.const 3569
            i32.const 0
            call $fn_22
          end
          local.get 0
          local.get 3
          call $fn_78
        end
        i32.const -1
        local.set 4
        br 1 (;@1;)
      end
      local.get 0
      local.get 3
      call $fn_78
    end
    local.get 3
    i32.const -64
    i32.sub
    global.set 0
    local.get 4)
  ;; Function 902
  ;; Initial table slot: 149
  (func $fn_902 (type 39) (param i32 i32 i32 i64) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 5
    global.set 0
    i32.const -1
    local.set 11
    block  ;; label = @1
      local.get 0
      local.get 5
      i32.const 56
      i32.add
      local.get 3
      i32.const 107
      call $fn_130
      local.tee 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i64.load offset=56
      local.tee 3
      i64.const -4294967296
      i64.and
      i64.const 12884901888
      i64.eq
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        local.get 7
        i32.load
        i32.const 3
        call $fn_119
        local.set 11
        br 1 (;@1;)
      end
      local.get 0
      local.get 3
      local.get 7
      i64.load offset=8
      i32.const 1
      local.get 7
      call $fn_61
      local.tee 3
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      local.get 5
      i32.const 0
      i32.store offset=44
      local.get 5
      i32.const 0
      i32.store offset=52
      local.get 5
      i32.const 0
      i32.store offset=48
      local.get 0
      local.get 5
      i32.const 52
      i32.add
      local.get 3
      call $fn_219
      local.set 6
      local.get 5
      i32.load offset=52
      local.set 10
      block  ;; label = @2
        local.get 6
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 10
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          local.get 10
          i32.const 3
          i32.shl
          call $fn_63
          local.tee 9
          br_if 0 (;@3;)
          i32.const 0
          local.set 9
          br 1 (;@2;)
        end
        block (result i32)  ;; label = @3
          block  ;; label = @4
            loop  ;; label = @5
              block  ;; label = @6
                local.get 4
                local.get 10
                i32.eq
                if  ;; label = @7
                  i32.const 1
                  local.get 10
                  local.get 10
                  i32.const 1
                  i32.le_u
                  select
                  local.set 8
                  i32.const 1
                  local.set 4
                  loop  ;; label = @8
                    local.get 4
                    local.get 8
                    i32.eq
                    br_if 2 (;@6;)
                    local.get 9
                    local.get 4
                    local.get 9
                    local.get 4
                    i32.const 3
                    i32.shl
                    i32.add
                    i32.load offset=4
                    call $fn_627
                    local.get 4
                    i32.const 1
                    i32.add
                    local.set 4
                    i32.const 0
                    i32.lt_s
                    br_if 0 (;@8;)
                  end
                  local.get 0
                  i32.const 3528
                  i32.const 0
                  call $fn_22
                  i32.const 0
                  br 4 (;@3;)
                end
                local.get 0
                local.get 3
                local.get 4
                call $fn_163
                local.tee 16
                i64.const -4294967296
                i64.and
                local.tee 17
                i64.const 25769803776
                i64.eq
                br_if 2 (;@4;)
                local.get 17
                i64.const -34359738368
                i64.eq
                local.get 16
                i64.const 32
                i64.shr_u
                i64.const 4294967289
                i64.sub
                i64.const 2
                i64.lt_u
                i32.or
                i32.eqz
                if  ;; label = @7
                  local.get 0
                  local.get 16
                  call $fn_19
                  local.get 0
                  i32.const 7812
                  i32.const 0
                  call $fn_22
                  i32.const 0
                  br 4 (;@3;)
                end
                local.get 0
                local.get 16
                call $fn_49
                local.set 8
                local.get 0
                local.get 16
                call $fn_19
                local.get 8
                i32.eqz
                br_if 2 (;@4;)
                local.get 9
                local.get 4
                i32.const 3
                i32.shl
                i32.add
                local.tee 6
                i32.const 0
                i32.store
                local.get 6
                local.get 8
                i32.store offset=4
                local.get 4
                i32.const 1
                i32.add
                local.set 4
                br 1 (;@5;)
              end
            end
            i32.const 0
            local.get 0
            local.get 7
            i64.load
            call $fn_156
            local.tee 12
            i32.const 0
            i32.lt_s
            br_if 1 (;@3;)
            drop
            local.get 7
            i32.load8_u offset=17
            if  ;; label = @5
              local.get 0
              call $fn_322
              br 1 (;@4;)
            end
            local.get 0
            local.get 5
            i32.const 44
            i32.add
            local.get 5
            i32.const 48
            i32.add
            local.get 7
            i32.load
            i32.const 3
            call $fn_119
            local.get 5
            i32.load offset=48
            local.set 4
            local.get 5
            i32.load offset=44
            local.set 8
            br_if 2 (;@2;)
            i32.const 0
            local.set 6
            loop  ;; label = @5
              local.get 4
              local.get 6
              i32.ne
              if  ;; label = @6
                local.get 7
                i32.load8_u offset=17
                if  ;; label = @7
                  local.get 0
                  call $fn_322
                  br 5 (;@2;)
                end
                local.get 0
                local.get 5
                i32.const 8
                i32.add
                local.tee 14
                local.get 7
                i32.load
                local.get 8
                local.get 6
                i32.const 3
                i32.shl
                i32.add
                local.tee 13
                i32.load offset=4
                call $fn_74
                local.tee 15
                i32.const 0
                i32.lt_s
                br_if 4 (;@2;)
                block  ;; label = @7
                  local.get 15
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 14
                  call $fn_78
                  local.get 12
                  if  ;; label = @8
                    local.get 5
                    i32.load offset=8
                    i32.const 1
                    i32.and
                    br_if 1 (;@7;)
                  end
                  local.get 9
                  local.get 10
                  local.get 13
                  i32.load offset=4
                  call $fn_627
                  local.tee 13
                  i32.const 0
                  i32.lt_s
                  if  ;; label = @8
                    local.get 0
                    i32.const 6962
                    i32.const 0
                    call $fn_22
                    br 6 (;@2;)
                  end
                  local.get 12
                  br_if 0 (;@7;)
                  local.get 9
                  local.get 13
                  i32.const 3
                  i32.shl
                  i32.add
                  i32.const 1
                  i32.store
                end
                local.get 6
                i32.const 1
                i32.add
                local.set 6
                br 1 (;@5;)
              end
            end
            block  ;; label = @5
              local.get 12
              br_if 0 (;@5;)
              i32.const 0
              local.set 7
              loop  ;; label = @6
                local.get 7
                local.get 10
                i32.eq
                br_if 1 (;@5;)
                local.get 7
                i32.const 3
                i32.shl
                local.get 7
                i32.const 1
                i32.add
                local.set 7
                local.get 9
                i32.add
                i32.load
                br_if 0 (;@6;)
              end
              local.get 0
              i32.const 3285
              i32.const 0
              call $fn_22
              br 3 (;@2;)
            end
            local.get 0
            local.get 8
            local.get 4
            call $fn_88
            local.get 0
            local.get 3
            call $fn_19
            local.get 1
            local.get 9
            i32.store
            local.get 2
            local.get 10
            i32.store
            i32.const 0
            local.set 11
            br 3 (;@1;)
          end
          i32.const 0
        end
        local.set 4
        i32.const 0
        local.set 8
      end
      local.get 0
      local.get 8
      local.get 4
      call $fn_88
      local.get 0
      local.get 9
      local.get 10
      call $fn_88
      local.get 0
      local.get 3
      call $fn_19
    end
    local.get 5
    i32.const -64
    i32.sub
    global.set 0
    local.get 11)
  ;; Function 903
  ;; Initial table slot: 148
  (func $fn_903 (type 24) (param i32 i32 i64 i32) (result i32)
    (local i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 4
    global.set 0
    i32.const -1
    local.set 5
    block  ;; label = @1
      local.get 0
      local.get 4
      i32.const 88
      i32.add
      local.get 2
      i32.const 106
      call $fn_130
      local.tee 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.load
      local.set 7
      local.get 4
      i64.load offset=88
      local.tee 2
      i64.const -4294967296
      i64.and
      i64.const 12884901888
      i64.eq
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 7
        local.get 3
        call $fn_74
        local.set 5
        br 1 (;@1;)
      end
      local.get 0
      local.get 3
      call $fn_87
      local.tee 9
      i64.const 25769803776
      i64.eq
      if  ;; label = @2
        local.get 0
        local.get 2
        call $fn_19
        br 1 (;@1;)
      end
      local.get 6
      i64.load
      local.set 10
      local.get 4
      local.get 9
      i64.store offset=72
      local.get 4
      local.get 10
      i64.store offset=64
      local.get 0
      local.get 2
      local.get 6
      i64.load offset=8
      i32.const 2
      local.get 4
      i32.const -64
      i32.sub
      call $fn_61
      local.set 2
      local.get 0
      local.get 9
      call $fn_19
      local.get 2
      i64.const -4294967296
      i64.and
      local.tee 9
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 9
              i64.const 12884901888
              i64.eq
              local.get 2
              i64.const -4294967297
              i64.gt_u
              i32.or
              i32.eqz
              if  ;; label = @6
                local.get 0
                local.get 2
                call $fn_19
                br 1 (;@5;)
              end
              local.get 0
              local.get 4
              local.get 7
              local.get 3
              call $fn_74
              local.tee 8
              i32.const 0
              i32.lt_s
              br_if 3 (;@2;)
              block  ;; label = @6
                local.get 8
                i32.eqz
                if  ;; label = @7
                  local.get 9
                  i64.const 12884901888
                  i64.ne
                  br_if 1 (;@6;)
                  br 4 (;@3;)
                end
                local.get 0
                local.get 4
                call $fn_78
                local.get 9
                i64.const 12884901888
                i64.ne
                br_if 0 (;@6;)
                local.get 4
                i32.load8_u
                i32.const 1
                i32.and
                i32.eqz
                br_if 1 (;@5;)
                local.get 7
                i32.load8_u offset=5
                i32.const 1
                i32.and
                br_if 3 (;@3;)
                br 1 (;@5;)
              end
              local.get 0
              local.get 6
              i64.load
              call $fn_156
              local.tee 6
              i32.const 0
              i32.lt_s
              br_if 3 (;@2;)
              local.get 0
              local.get 4
              i32.const 32
              i32.add
              local.get 2
              call $fn_628
              local.get 0
              local.get 2
              call $fn_19
              i32.const 0
              i32.lt_s
              br_if 4 (;@1;)
              local.get 4
              local.get 4
              i32.load offset=32
              local.tee 3
              i32.const 16
              i32.or
              local.get 3
              local.get 3
              i32.const 6144
              i32.and
              select
              local.tee 3
              i32.const 55
              i32.and
              local.tee 7
              i32.store offset=32
              block  ;; label = @6
                local.get 8
                if  ;; label = @7
                  local.get 4
                  i32.load
                  local.tee 5
                  i32.const 7424
                  i32.const 9984
                  local.get 3
                  i32.const 16
                  i32.and
                  select
                  local.get 7
                  i32.or
                  call $fn_415
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 3
                  i32.const 1
                  i32.and
                  br_if 3 (;@4;)
                  local.get 5
                  i32.const 1
                  i32.and
                  br_if 1 (;@6;)
                  local.get 3
                  i32.const 18
                  i32.and
                  br_if 3 (;@4;)
                  local.get 5
                  i32.const 2
                  i32.and
                  br_if 1 (;@6;)
                  br 3 (;@4;)
                end
                local.get 6
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                i32.const 1
                i32.and
                br_if 2 (;@4;)
              end
              local.get 0
              local.get 4
              i32.const 32
              i32.add
              call $fn_78
            end
            local.get 0
            i32.const 8604
            i32.const 0
            call $fn_22
            i32.const -1
            local.set 5
            br 3 (;@1;)
          end
          block  ;; label = @4
            local.get 1
            if  ;; label = @5
              local.get 1
              local.get 4
              i64.load offset=56
              i64.store offset=24
              local.get 1
              local.get 4
              i64.load offset=48
              i64.store offset=16
              local.get 1
              local.get 4
              i64.load offset=40
              i64.store offset=8
              local.get 1
              local.get 4
              i64.load offset=32
              i64.store
              br 1 (;@4;)
            end
            local.get 0
            local.get 4
            i32.const 32
            i32.add
            call $fn_78
          end
          i32.const 1
          local.set 5
          br 2 (;@1;)
        end
        i32.const 0
        local.set 5
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      call $fn_19
    end
    local.get 4
    i32.const 96
    i32.add
    global.set 0
    local.get 5)
  ;; Function 904
  ;; Initial table slot: 79
  (func $fn_904 (type 15) (param i32 i64 i32 i32 i32 i32) (result i64)
    block  ;; label = @1
      local.get 5
      i64.load
      local.tee 1
      i64.const -4294967296
      i64.lt_u
      br_if 0 (;@1;)
      local.get 1
      i32.wrap_i64
      local.tee 2
      i32.load16_u offset=6
      i32.const 50
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=32
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 1
      i32.store8 offset=17
      local.get 0
      local.get 1
      call $fn_19
      local.get 5
      i64.const 8589934592
      i64.store
    end
    i64.const 12884901888)
  ;; Function 905
  ;; Initial table slot: 191
  (func $fn_905 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    i64.const 25769803776
    local.set 5
    block  ;; label = @1
      block  ;; label = @2
        block (result i64)  ;; label = @3
          i64.const 12884901888
          local.get 0
          i64.const 12884901888
          local.get 0
          local.get 3
          call $fn_651
          local.tee 4
          i64.const 25769803776
          i64.eq
          br_if 0 (;@3;)
          drop
          local.get 2
          local.get 4
          i64.store offset=8
          i64.const 25769803776
          local.get 0
          i32.const 79
          i32.const 0
          i32.const 0
          i32.const 1
          local.get 2
          i32.const 8
          i32.add
          call $fn_111
          local.tee 6
          i64.const 25769803776
          i64.eq
          br_if 0 (;@3;)
          drop
          local.get 0
          call $fn_103
          local.tee 1
          i64.const 25769803776
          i64.ne
          br_if 1 (;@2;)
          local.get 6
        end
        local.set 1
        local.get 0
        local.get 4
        call $fn_19
        local.get 0
        local.get 1
        call $fn_19
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      i32.const 135
      local.get 4
      i32.const 7
      call $fn_30
      drop
      local.get 0
      local.get 1
      i32.const 136
      local.get 6
      i32.const 7
      call $fn_30
      drop
      local.get 1
      local.set 5
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 5)
  ;; Function 906
  ;; Initial table slot: 208
  (func $fn_906 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64 i64 i64 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    i64.const 25769803776
    local.set 6
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.const 36
      call $via_QTS_Eval_44
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 3
      i64.load
      local.get 2
      i32.const 16
      i32.add
      local.get 2
      i32.const 32
      i32.add
      local.get 2
      i32.const 24
      i32.add
      call $fn_237
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      i64.load offset=32
      call $fn_19
      i64.const 12884901888
      local.set 4
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.get 2
          i64.load offset=24
          local.tee 9
          local.get 3
          i64.load
          i32.const 0
          i32.const 0
          call $fn_28
          local.tee 5
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          if  ;; label = @4
            i64.const 12884901888
            local.set 7
            br 1 (;@3;)
          end
          local.get 0
          local.get 5
          i32.const 110
          local.get 5
          i32.const 0
          call $fn_24
          local.tee 7
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          call $fn_476
          local.tee 4
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 2
            local.get 0
            local.get 5
            local.get 7
            local.get 2
            i32.const 12
            i32.add
            call $fn_57
            local.tee 1
            i64.store offset=40
            local.get 1
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 1 (;@3;)
            local.get 2
            i32.load offset=12
            if  ;; label = @5
              local.get 4
              local.set 6
              br 3 (;@2;)
            end
            local.get 0
            local.get 4
            local.get 0
            local.get 2
            i32.const 40
            i32.add
            i32.const 1
            call $fn_478
            local.set 8
            local.get 0
            local.get 1
            call $fn_19
            local.get 8
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 1 (;@3;)
            local.get 0
            local.get 8
            call $fn_19
            br 0 (;@4;)
          end
          unreachable
        end
        local.get 0
        local.get 4
        call $fn_19
      end
      local.get 0
      local.get 7
      call $fn_19
      local.get 0
      local.get 5
      call $fn_19
      local.get 0
      local.get 9
      call $fn_19
    end
    local.get 2
    i32.const 48
    i32.add
    global.set 0
    local.get 6)
  ;; Function 907
  ;; Initial table slot: 207
  (func $fn_907 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64 i64 i64 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    i64.const 25769803776
    local.set 6
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.const 36
      call $via_QTS_Eval_44
      local.tee 10
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 3
      i64.load
      local.get 2
      i32.const 8
      i32.add
      local.get 2
      i32.const 24
      i32.add
      local.get 2
      i32.const 16
      i32.add
      call $fn_237
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      i64.load offset=24
      call $fn_19
      i64.const 12884901888
      local.set 4
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.get 2
          i64.load offset=16
          local.tee 8
          local.get 3
          i64.load
          i32.const 0
          i32.const 0
          call $fn_28
          local.tee 5
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          if  ;; label = @4
            i64.const 12884901888
            local.set 7
            br 1 (;@3;)
          end
          local.get 0
          local.get 5
          i32.const 110
          local.get 5
          i32.const 0
          call $fn_24
          local.tee 7
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          call $fn_476
          local.tee 4
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 0 (;@3;)
          i32.const 0
          local.set 3
          block  ;; label = @4
            local.get 4
            i64.const -4294967296
            i64.lt_u
            br_if 0 (;@4;)
            local.get 4
            i32.wrap_i64
            local.tee 9
            i32.load16_u offset=6
            i32.const 36
            i32.ne
            br_if 0 (;@4;)
            local.get 9
            i32.load offset=32
            local.set 3
          end
          loop  ;; label = @4
            local.get 0
            local.get 5
            local.get 7
            local.get 2
            i32.const 4
            i32.add
            call $fn_57
            local.tee 1
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 1 (;@3;)
            local.get 2
            i32.load offset=4
            if  ;; label = @5
              local.get 4
              local.set 6
              br 3 (;@2;)
            end
            local.get 0
            local.get 10
            local.get 1
            i64.const 0
            local.get 1
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            i32.const 8
            i32.sub
            i32.const -17
            i32.ge_u
            select
            local.get 1
            local.get 1
            i64.const 9223372036854775807
            i64.and
            i64.const 2251756864012288
            i64.eq
            select
            local.tee 1
            call $fn_153
            local.set 9
            local.get 0
            local.get 3
            local.get 1
            call $fn_153
            local.set 11
            block  ;; label = @5
              local.get 9
              if  ;; label = @6
                local.get 0
                local.get 3
                local.get 1
                call $fn_313
                drop
                br 1 (;@5;)
              end
              local.get 11
              br_if 0 (;@5;)
              local.get 0
              local.get 3
              local.get 1
              call $fn_382
              local.get 0
              local.get 1
              call $fn_19
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
            local.get 0
            local.get 1
            call $fn_19
            br 0 (;@4;)
          end
          unreachable
        end
        local.get 0
        local.get 4
        call $fn_19
      end
      local.get 0
      local.get 7
      call $fn_19
      local.get 0
      local.get 5
      call $fn_19
      local.get 0
      local.get 8
      call $fn_19
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0
    local.get 6)
  ;; Function 908
  ;; Initial table slot: 206
  (func $fn_908 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64 i64 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.const 36
      call $via_QTS_Eval_44
      local.tee 8
      i32.eqz
      if  ;; label = @2
        i64.const 25769803776
        local.set 1
        br 1 (;@1;)
      end
      i64.const 12884901888
      local.set 5
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.get 3
          i64.load
          local.get 2
          i32.const 16
          i32.add
          local.get 2
          i32.const 24
          i32.add
          local.get 2
          i32.const 32
          i32.add
          call $fn_237
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            i64.const 12884901888
            local.set 4
            i64.const 12884901888
            local.set 1
            br 1 (;@3;)
          end
          local.get 0
          local.get 1
          call $fn_476
          local.tee 1
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          if  ;; label = @4
            i64.const 12884901888
            local.set 4
            br 1 (;@3;)
          end
          block  ;; label = @4
            local.get 1
            i64.const -4294967296
            i64.lt_u
            br_if 0 (;@4;)
            local.get 1
            i32.wrap_i64
            local.tee 10
            i32.load16_u offset=6
            i32.const 36
            i32.ne
            br_if 0 (;@4;)
            local.get 10
            i32.load offset=32
            local.set 9
          end
          local.get 2
          i64.load offset=16
          local.get 8
          i64.load32_u offset=12
          i64.ge_s
          if  ;; label = @4
            local.get 0
            local.get 1
            local.get 0
            local.get 0
            i32.const 1
            call $fn_312
            local.tee 4
            i64.const 25769803776
            i64.eq
            if  ;; label = @5
              i64.const 25769803776
              local.set 4
              br 2 (;@3;)
            end
            local.get 2
            i64.load offset=24
            local.set 6
            loop  ;; label = @5
              local.get 2
              local.get 0
              local.get 4
              local.get 0
              local.get 0
              local.get 2
              i32.const 12
              i32.add
              i32.const 1
              call $fn_314
              local.tee 7
              i64.store offset=40
              local.get 7
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.eq
              br_if 2 (;@3;)
              local.get 2
              i32.load offset=12
              if  ;; label = @6
                br 4 (;@2;)
              end
              local.get 0
              local.get 0
              local.get 6
              local.get 3
              i64.load
              i32.const 1
              local.get 2
              i32.const 40
              i32.add
              call $fn_28
              call $fn_45
              local.tee 8
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 0
                local.get 2
                i64.load offset=40
                call $fn_19
                br 3 (;@3;)
              end
              local.get 8
              if  ;; label = @6
                local.get 0
                local.get 9
                local.get 2
                i64.load offset=40
                call $fn_313
                drop
              end
              local.get 0
              local.get 2
              i64.load offset=40
              call $fn_19
              br 0 (;@5;)
            end
            unreachable
          end
          local.get 0
          local.get 2
          i64.load offset=32
          local.get 3
          i64.load
          i32.const 0
          i32.const 0
          call $fn_28
          local.tee 4
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 0 (;@3;)
          local.get 0
          local.get 4
          i32.const 110
          local.get 4
          i32.const 0
          call $fn_24
          local.tee 5
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 2
            local.get 0
            local.get 4
            local.get 5
            local.get 2
            i32.const 12
            i32.add
            call $fn_57
            local.tee 6
            i64.store offset=40
            local.get 6
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 1 (;@3;)
            local.get 2
            i32.load offset=12
            br_if 2 (;@2;)
            local.get 0
            local.get 9
            local.get 6
            call $fn_313
            drop
            local.get 0
            local.get 6
            call $fn_19
            br 0 (;@4;)
          end
          unreachable
        end
        local.get 0
        local.get 1
        call $fn_19
        i64.const 25769803776
        local.set 1
      end
      local.get 0
      local.get 2
      i64.load offset=24
      call $fn_19
      local.get 0
      local.get 2
      i64.load offset=32
      call $fn_19
      local.get 0
      local.get 4
      call $fn_19
      local.get 0
      local.get 5
      call $fn_19
    end
    local.get 2
    i32.const 48
    i32.add
    global.set 0
    local.get 1)
  ;; Function 909
  ;; Initial table slot: 205
  (func $fn_909 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64 i64 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.const 36
      call $via_QTS_Eval_44
      local.tee 9
      i32.eqz
      if  ;; label = @2
        i64.const 25769803776
        local.set 5
        br 1 (;@1;)
      end
      i64.const 12884901888
      local.set 5
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.get 3
          i64.load
          local.get 2
          i32.const 16
          i32.add
          local.get 2
          i32.const 24
          i32.add
          local.get 2
          i32.const 32
          i32.add
          call $fn_237
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            i64.const 12884901888
            local.set 6
            i64.const 12884901888
            local.set 4
            br 1 (;@3;)
          end
          local.get 2
          i64.load offset=16
          local.get 9
          i64.load32_u offset=12
          i64.lt_s
          if  ;; label = @4
            local.get 0
            local.get 2
            i64.load offset=32
            local.get 3
            i64.load
            i32.const 0
            i32.const 0
            call $fn_28
            local.tee 4
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            if  ;; label = @5
              i64.const 12884901888
              local.set 6
              br 2 (;@3;)
            end
            local.get 0
            local.get 4
            i32.const 110
            local.get 4
            i32.const 0
            call $fn_24
            local.tee 6
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 1 (;@3;)
            i32.const 0
            local.set 3
            local.get 0
            i64.const 12884901888
            i32.const 0
            i32.const 0
            i32.const 1
            call $fn_316
            local.tee 5
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 1 (;@3;)
            block  ;; label = @5
              local.get 5
              i64.const -4294967296
              i64.lt_u
              br_if 0 (;@5;)
              local.get 5
              i32.wrap_i64
              local.tee 8
              i32.load16_u offset=6
              i32.const 36
              i32.ne
              br_if 0 (;@5;)
              local.get 8
              i32.load offset=32
              local.set 3
            end
            loop  ;; label = @5
              local.get 2
              local.get 0
              local.get 4
              local.get 6
              local.get 2
              i32.const 12
              i32.add
              call $fn_57
              local.tee 1
              i64.store offset=40
              local.get 1
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.eq
              br_if 2 (;@3;)
              local.get 2
              i32.load offset=12
              br_if 3 (;@2;)
              local.get 2
              local.get 1
              i64.const 0
              local.get 1
              i64.const 32
              i64.shr_u
              i32.wrap_i64
              i32.const 8
              i32.sub
              i32.const -17
              i32.ge_u
              select
              local.get 1
              local.get 1
              i64.const 9223372036854775807
              i64.and
              i64.const 2251756864012288
              i64.eq
              select
              local.tee 1
              i64.store offset=40
              block  ;; label = @6
                local.get 0
                local.get 9
                local.get 1
                call $fn_153
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                local.get 3
                local.get 1
                call $fn_153
                br_if 0 (;@6;)
                local.get 0
                local.get 3
                local.get 1
                call $fn_382
                local.get 0
                local.get 1
                call $fn_19
                br_if 1 (;@5;)
                br 3 (;@3;)
              end
              local.get 0
              local.get 1
              call $fn_19
              br 0 (;@5;)
            end
            unreachable
          end
          i64.const 25769803776
          local.set 4
          i64.const 12884901888
          local.set 6
          local.get 0
          local.get 1
          local.get 2
          local.get 2
          i32.const 1
          call $fn_312
          local.tee 1
          i64.const 25769803776
          i64.eq
          br_if 0 (;@3;)
          i32.const 0
          local.set 9
          block  ;; label = @4
            local.get 0
            i64.const 12884901888
            i32.const 0
            i32.const 0
            i32.const 1
            call $fn_316
            local.tee 5
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 0 (;@4;)
            block  ;; label = @5
              local.get 5
              i64.const -4294967296
              i64.lt_u
              br_if 0 (;@5;)
              local.get 5
              i32.wrap_i64
              local.tee 8
              i32.load16_u offset=6
              i32.const 36
              i32.ne
              br_if 0 (;@5;)
              local.get 8
              i32.load offset=32
              local.set 9
            end
            local.get 2
            i64.load offset=24
            local.set 7
            loop  ;; label = @5
              local.get 2
              local.get 0
              local.get 1
              local.get 2
              local.get 2
              local.get 2
              i32.const 12
              i32.add
              i32.const 1
              call $fn_314
              local.tee 4
              i64.store offset=40
              local.get 4
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.eq
              br_if 1 (;@4;)
              local.get 2
              i32.load offset=12
              if  ;; label = @6
                local.get 1
                local.set 4
                br 4 (;@2;)
              end
              local.get 0
              local.get 0
              local.get 7
              local.get 3
              i64.load
              i32.const 1
              local.get 2
              i32.const 40
              i32.add
              call $fn_28
              call $fn_45
              local.set 8
              local.get 2
              i64.load offset=40
              local.set 4
              block  ;; label = @6
                local.get 8
                i32.const 0
                i32.gt_s
                if  ;; label = @7
                  local.get 2
                  local.get 4
                  i64.const 0
                  local.get 4
                  i64.const 32
                  i64.shr_u
                  i32.wrap_i64
                  i32.const 8
                  i32.sub
                  i32.const -17
                  i32.ge_u
                  select
                  local.get 4
                  local.get 4
                  i64.const 9223372036854775807
                  i64.and
                  i64.const 2251756864012288
                  i64.eq
                  select
                  local.tee 4
                  i64.store offset=40
                  local.get 0
                  local.get 9
                  local.get 4
                  call $fn_153
                  local.get 2
                  i64.load offset=40
                  local.set 4
                  if  ;; label = @8
                    local.get 0
                    local.get 4
                    call $fn_19
                    br 3 (;@5;)
                  end
                  local.get 0
                  local.get 9
                  local.get 4
                  call $fn_382
                  local.get 0
                  local.get 2
                  i64.load offset=40
                  call $fn_19
                  br_if 2 (;@5;)
                  br 1 (;@6;)
                end
                local.get 0
                local.get 4
                call $fn_19
                local.get 8
                i32.const 0
                i32.ge_s
                br_if 1 (;@5;)
              end
            end
          end
          local.get 1
          local.set 4
        end
        local.get 0
        local.get 5
        call $fn_19
        i64.const 25769803776
        local.set 5
      end
      local.get 0
      local.get 2
      i64.load offset=24
      call $fn_19
      local.get 0
      local.get 2
      i64.load offset=32
      call $fn_19
      local.get 0
      local.get 4
      call $fn_19
      local.get 0
      local.get 6
      call $fn_19
    end
    local.get 2
    i32.const 48
    i32.add
    global.set 0
    local.get 5)
  ;; Function 910
  ;; Initial table slot: 204
  (func $fn_910 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64 i64 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.const 36
      call $via_QTS_Eval_44
      local.tee 8
      i32.eqz
      if  ;; label = @2
        i64.const 25769803776
        local.set 5
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 0
        local.get 3
        i64.load
        local.get 2
        local.get 2
        i32.const 16
        i32.add
        local.get 2
        i32.const 24
        i32.add
        call $fn_237
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          i64.const 25769803776
          local.set 5
          i64.const 12884901888
          local.set 1
          local.get 2
          i64.load offset=24
          local.set 7
          i64.const 12884901888
          local.set 6
          br 1 (;@2;)
        end
        i64.const 4294967296
        local.set 5
        i64.const 12884901888
        local.set 6
        local.get 2
        i64.load offset=24
        local.set 7
        local.get 2
        i64.load
        local.get 8
        i64.load32_u offset=12
        i64.gt_s
        if  ;; label = @3
          i64.const 12884901888
          local.set 1
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 0
          local.get 7
          local.get 3
          i64.load
          i32.const 0
          i32.const 0
          call $fn_28
          local.tee 1
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          i32.const 110
          local.get 1
          i32.const 0
          call $fn_24
          local.tee 6
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 0
            local.get 1
            local.get 6
            local.get 2
            i32.const 12
            i32.add
            call $fn_57
            local.tee 4
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 1 (;@3;)
            local.get 2
            i32.load offset=12
            if  ;; label = @5
              i64.const 4294967297
              local.set 5
              br 3 (;@2;)
            end
            local.get 0
            local.get 8
            local.get 4
            i64.const 0
            local.get 4
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            i32.const 8
            i32.sub
            i32.const -17
            i32.ge_u
            select
            local.get 4
            local.get 4
            i64.const 9223372036854775807
            i64.and
            i64.const 2251756864012288
            i64.eq
            select
            local.tee 4
            call $fn_153
            local.get 0
            local.get 4
            call $fn_19
            br_if 0 (;@4;)
          end
          local.get 0
          local.get 1
          i32.const 0
          call $fn_68
          drop
          br 1 (;@2;)
        end
        i64.const 25769803776
        local.set 5
      end
      local.get 0
      local.get 2
      i64.load offset=16
      call $fn_19
      local.get 0
      local.get 7
      call $fn_19
      local.get 0
      local.get 1
      call $fn_19
      local.get 0
      local.get 6
      call $fn_19
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0
    local.get 5)
  ;; Function 911
  ;; Initial table slot: 203
  (func $fn_911 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.const 36
      call $via_QTS_Eval_44
      local.tee 7
      i32.eqz
      if  ;; label = @2
        i64.const 25769803776
        local.set 4
        br 1 (;@1;)
      end
      i64.const 12884901888
      local.set 5
      block  ;; label = @2
        local.get 0
        local.get 3
        i64.load
        local.get 2
        i32.const 16
        i32.add
        local.get 2
        i32.const 24
        i32.add
        local.get 2
        i32.const 32
        i32.add
        call $fn_237
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          i64.const 25769803776
          local.set 4
          br 1 (;@2;)
        end
        local.get 2
        i64.load offset=16
        local.get 7
        i64.load32_u offset=12
        i64.lt_s
        if  ;; label = @3
          i64.const 4294967296
          local.set 4
          br 1 (;@2;)
        end
        i64.const 25769803776
        local.set 4
        i64.const 25769803776
        local.set 5
        local.get 0
        local.get 1
        local.get 2
        local.get 2
        i32.const 1
        call $fn_312
        local.tee 1
        i64.const 25769803776
        i64.eq
        br_if 0 (;@2;)
        local.get 2
        i64.load offset=24
        local.set 5
        block  ;; label = @3
          loop  ;; label = @4
            local.get 2
            local.get 0
            local.get 1
            local.get 2
            local.get 2
            local.get 2
            i32.const 12
            i32.add
            i32.const 1
            call $fn_314
            local.tee 6
            i64.store offset=40
            local.get 6
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 1 (;@3;)
            local.get 2
            i32.load offset=12
            if  ;; label = @5
              i64.const 4294967297
              local.set 4
              br 2 (;@3;)
            end
            local.get 0
            local.get 5
            local.get 3
            i64.load
            i32.const 1
            local.get 2
            i32.const 40
            i32.add
            call $fn_28
            local.set 6
            local.get 0
            local.get 2
            i64.load offset=40
            call $fn_19
            local.get 0
            local.get 6
            call $fn_45
            local.tee 7
            i32.const 0
            i32.lt_s
            br_if 1 (;@3;)
            local.get 7
            br_if 0 (;@4;)
          end
          i64.const 4294967296
          local.set 4
        end
        local.get 1
        local.set 5
      end
      local.get 0
      local.get 2
      i64.load offset=24
      call $fn_19
      local.get 0
      local.get 2
      i64.load offset=32
      call $fn_19
      local.get 0
      local.get 5
      call $fn_19
    end
    local.get 2
    i32.const 48
    i32.add
    global.set 0
    local.get 4)
  ;; Function 912
  ;; Initial table slot: 202
  (func $fn_912 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64 i64 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.const 36
      call $via_QTS_Eval_44
      local.tee 8
      i32.eqz
      if  ;; label = @2
        i64.const 25769803776
        local.set 4
        br 1 (;@1;)
      end
      i64.const 12884901888
      local.set 6
      block  ;; label = @2
        local.get 0
        local.get 3
        i64.load
        local.get 2
        i32.const 8
        i32.add
        local.get 2
        i32.const 24
        i32.add
        local.get 2
        i32.const 32
        i32.add
        call $fn_237
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          i64.const 25769803776
          local.set 4
          i64.const 12884901888
          local.set 1
          br 1 (;@2;)
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i64.load offset=8
            local.get 8
            i64.load32_u offset=12
            i64.ge_s
            if  ;; label = @5
              i64.const 25769803776
              local.set 4
              local.get 0
              local.get 1
              local.get 2
              local.get 2
              i32.const 1
              call $fn_312
              local.tee 1
              i64.const 25769803776
              i64.eq
              if  ;; label = @6
                i64.const 25769803776
                local.set 1
                br 4 (;@2;)
              end
              local.get 2
              i64.load offset=24
              local.set 5
              loop  ;; label = @6
                local.get 2
                local.get 0
                local.get 1
                local.get 2
                local.get 2
                local.get 2
                i32.const 20
                i32.add
                i32.const 1
                call $fn_314
                local.tee 7
                i64.store offset=40
                local.get 7
                i64.const -4294967296
                i64.and
                i64.const 25769803776
                i64.eq
                br_if 4 (;@2;)
                local.get 2
                i32.load offset=20
                br_if 3 (;@3;)
                local.get 0
                local.get 5
                local.get 3
                i64.load
                i32.const 1
                local.get 2
                i32.const 40
                i32.add
                call $fn_28
                local.set 7
                local.get 0
                local.get 2
                i64.load offset=40
                call $fn_19
                local.get 0
                local.get 7
                call $fn_45
                local.tee 8
                i32.const 0
                i32.lt_s
                br_if 4 (;@2;)
                local.get 8
                i32.eqz
                br_if 0 (;@6;)
              end
              br 1 (;@4;)
            end
            i64.const 25769803776
            local.set 4
            local.get 0
            local.get 2
            i64.load offset=32
            local.get 3
            i64.load
            i32.const 0
            i32.const 0
            call $fn_28
            local.tee 1
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 2 (;@2;)
            local.get 0
            local.get 1
            i32.const 110
            local.get 1
            i32.const 0
            call $fn_24
            local.tee 6
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 2 (;@2;)
            loop  ;; label = @5
              local.get 2
              local.get 0
              local.get 1
              local.get 6
              local.get 2
              i32.const 20
              i32.add
              call $fn_57
              local.tee 5
              i64.store offset=40
              i64.const 25769803776
              local.set 4
              local.get 5
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.eq
              br_if 3 (;@2;)
              local.get 2
              i32.load offset=20
              br_if 2 (;@3;)
              local.get 2
              local.get 5
              i64.const 0
              local.get 5
              i64.const 32
              i64.shr_u
              i32.wrap_i64
              i32.const 8
              i32.sub
              i32.const -17
              i32.ge_u
              select
              local.get 5
              local.get 5
              i64.const 9223372036854775807
              i64.and
              i64.const 2251756864012288
              i64.eq
              select
              local.tee 4
              i64.store offset=40
              local.get 0
              local.get 8
              local.get 4
              call $fn_153
              local.get 0
              local.get 4
              call $fn_19
              i32.eqz
              br_if 0 (;@5;)
            end
            local.get 0
            local.get 1
            i32.const 0
            call $fn_68
            drop
          end
          i64.const 4294967296
          local.set 4
          br 1 (;@2;)
        end
        i64.const 4294967297
        local.set 4
      end
      local.get 0
      local.get 2
      i64.load offset=24
      call $fn_19
      local.get 0
      local.get 2
      i64.load offset=32
      call $fn_19
      local.get 0
      local.get 1
      call $fn_19
      local.get 0
      local.get 6
      call $fn_19
    end
    local.get 2
    i32.const 48
    i32.add
    global.set 0
    local.get 4)
  ;; Function 913
  ;; Initial table slot: 11
  (func $fn_913 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i32)
    local.get 1
    i64.const -4294967296
    i64.and
    i64.const 12884901888
    i64.eq
    if  ;; label = @1
      local.get 0
      i32.const 23298
      i32.const 0
      call $fn_22
      i64.const 25769803776
      return
    end
    local.get 0
    local.get 3
    i64.load
    local.tee 4
    call $fn_48
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.const 10993
      i32.const 0
      call $fn_22
      i64.const 25769803776
      return
    end
    i64.const 25769803776
    local.set 5
    local.get 0
    local.get 1
    i32.const 61
    call $fn_86
    local.tee 1
    i64.const -4294967296
    i64.and
    i64.const 25769803776
    i64.ne
    if (result i64)  ;; label = @1
      local.get 0
      i32.const 32
      call $fn_63
      local.tee 2
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_19
        i64.const 25769803776
        return
      end
      local.get 2
      i32.const 2
      i32.store offset=8
      local.get 0
      i32.load offset=16
      local.tee 3
      i32.load offset=112
      local.tee 6
      local.get 2
      i32.store offset=4
      local.get 2
      local.get 3
      i32.const 112
      i32.add
      i32.store offset=4
      local.get 2
      local.get 6
      i32.store
      local.get 3
      local.get 2
      i32.store offset=112
      local.get 2
      local.get 2
      i32.const 12
      i32.add
      local.tee 3
      i32.store offset=16
      local.get 2
      local.get 3
      i32.store offset=12
      local.get 0
      local.get 0
      i32.load
      i32.const 1
      i32.add
      i32.store
      local.get 2
      local.get 0
      i32.store offset=20
      local.get 4
      i64.const -38654705664
      i64.ge_u
      if  ;; label = @2
        local.get 4
        i32.wrap_i64
        local.tee 0
        local.get 0
        i32.load
        i32.const 1
        i32.add
        i32.store
      end
      local.get 2
      local.get 4
      i64.store offset=24
      local.get 1
      i64.const -4294967296
      i64.ge_u
      if  ;; label = @2
        local.get 1
        i32.wrap_i64
        local.get 2
        i32.store offset=32
      end
      local.get 1
    else
      i64.const 25769803776
    end)
  ;; Function 914
  ;; Initial table slot: 200
  (func $fn_914 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i64 i64 i64 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 8
    global.set 0
    i64.const 25769803776
    local.set 5
    block  ;; label = @1
      local.get 0
      local.get 1
      local.get 4
      i32.const 35
      i32.add
      call $via_QTS_Eval_44
      local.tee 9
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i64.load
      local.set 7
      i64.const 12884901888
      local.set 6
      local.get 2
      i32.const 2
      i32.ge_s
      if  ;; label = @2
        local.get 3
        i64.load offset=8
        local.set 6
      end
      local.get 0
      local.get 7
      call $fn_79
      br_if 0 (;@1;)
      local.get 9
      i32.const 4
      i32.add
      local.set 10
      local.get 9
      i32.load offset=8
      local.set 3
      loop  ;; label = @2
        local.get 3
        local.get 10
        i32.eq
        if  ;; label = @3
          i64.const 12884901888
          local.set 5
          br 2 (;@1;)
        end
        local.get 3
        i32.const 4
        i32.sub
        i32.load8_u
        if  ;; label = @3
          local.get 3
          i32.load offset=4
          local.set 3
        else
          local.get 3
          i32.const 8
          i32.sub
          local.tee 2
          local.get 2
          i32.load
          i32.const 1
          i32.add
          i32.store
          local.get 3
          i64.load offset=16
          local.tee 5
          i64.const -38654705664
          i64.ge_u
          if  ;; label = @4
            local.get 5
            i32.wrap_i64
            local.tee 9
            local.get 9
            i32.load
            i32.const 1
            i32.add
            i32.store
          end
          local.get 8
          local.get 5
          i64.store offset=8
          block  ;; label = @4
            local.get 4
            br_if 0 (;@4;)
            local.get 3
            i64.load offset=24
            local.tee 5
            i64.const -38654705664
            i64.lt_u
            br_if 0 (;@4;)
            local.get 5
            i32.wrap_i64
            local.tee 9
            local.get 9
            i32.load
            i32.const 1
            i32.add
            i32.store
          end
          local.get 8
          local.get 1
          i64.store offset=16
          local.get 8
          local.get 5
          i64.store
          local.get 0
          local.get 7
          local.get 6
          i32.const 3
          local.get 8
          call $fn_28
          local.set 5
          local.get 0
          local.get 8
          i64.load
          call $fn_19
          local.get 4
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 8
            i64.load offset=8
            call $fn_19
          end
          local.get 3
          i32.load offset=4
          local.set 3
          local.get 0
          i32.load offset=16
          local.get 2
          call $fn_501
          local.get 5
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 2 (;@1;)
          local.get 0
          local.get 5
          call $fn_19
        end
        br 0 (;@2;)
      end
      unreachable
    end
    local.get 8
    i32.const 32
    i32.add
    global.set 0
    local.get 5)
  ;; Function 915
  ;; Initial table slot: 199
  (func $fn_915 (type 17) (param i32 i64 i32) (result i64)
    local.get 0
    local.get 1
    local.get 2
    i32.const 35
    i32.add
    call $via_QTS_Eval_44
    local.tee 0
    i32.eqz
    if  ;; label = @1
      i64.const 25769803776
      return
    end
    local.get 0
    i32.load offset=12
    local.tee 0
    i32.const 0
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i64.extend_i32_u
      return
    end
    i64.const -42949672960
    local.get 0
    f64.convert_i32_u
    i64.reinterpret_f64
    local.tee 1
    i64.const 9221120279990763520
    i64.sub
    local.get 1
    i64.const 9218868437227405312
    i64.gt_u
    select)
  ;; Function 916
  ;; Initial table slot: 198
  (func $fn_916 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32)
    local.get 0
    local.get 1
    local.get 4
    i32.const 35
    i32.add
    call $via_QTS_Eval_44
    local.tee 2
    i32.eqz
    if  ;; label = @1
      i64.const 25769803776
      return
    end
    local.get 2
    i32.load offset=24
    i32.const 2
    i32.shl
    local.tee 3
    if  ;; label = @1
      local.get 2
      i32.load offset=16
      i32.const 0
      local.get 3
      memory.fill
    end
    local.get 2
    i32.const 4
    i32.add
    local.set 3
    local.get 2
    i32.load offset=8
    local.set 4
    loop (result i64)  ;; label = @1
      local.get 3
      local.get 4
      i32.eq
      if (result i64)  ;; label = @2
        i64.const 12884901888
      else
        local.get 4
        i32.const 8
        i32.sub
        local.set 5
        local.get 4
        i32.load offset=4
        local.set 4
        local.get 0
        i32.load offset=16
        local.get 2
        local.get 5
        call $fn_504
        br 1 (;@1;)
      end
    end)
  ;; Function 917
  ;; Initial table slot: 195
  (func $fn_917 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i64 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block (result i64)  ;; label = @1
      i64.const 25769803776
      local.get 0
      local.get 1
      local.get 4
      i32.const 1
      i32.shr_s
      call $via_QTS_Eval_44
      local.tee 6
      i32.eqz
      br_if 0 (;@1;)
      drop
      block  ;; label = @2
        local.get 4
        i32.const 1
        i32.and
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 3
        i64.load offset=8
        call $fn_48
        br_if 0 (;@2;)
        local.get 0
        i32.const 10953
        i32.const 0
        call $fn_22
        i64.const 25769803776
        br 1 (;@1;)
      end
      local.get 2
      local.get 3
      i64.load
      local.tee 1
      i64.const 0
      local.get 1
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      i32.const 8
      i32.sub
      i32.const -17
      i32.ge_u
      select
      local.get 1
      local.get 1
      i64.const 9223372036854775807
      i64.and
      i64.const 2251756864012288
      i64.eq
      select
      local.tee 5
      i64.store offset=8
      block  ;; label = @2
        local.get 6
        i32.load
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        call $fn_267
        br_if 0 (;@2;)
        local.get 0
        i32.const 3868
        i32.const 0
        call $fn_22
        i64.const 25769803776
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 0
        local.get 6
        local.get 5
        call $fn_153
        local.tee 7
        if  ;; label = @3
          local.get 7
          i64.load offset=32
          local.set 1
          br 1 (;@2;)
        end
        local.get 3
        i64.load offset=8
        local.set 1
        block  ;; label = @3
          local.get 4
          if  ;; label = @4
            i64.const 25769803776
            local.get 0
            local.get 1
            i64.const 12884901888
            i32.const 1
            local.get 2
            i32.const 8
            i32.add
            call $fn_28
            local.tee 1
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 3 (;@1;)
            drop
            local.get 0
            local.get 6
            local.get 2
            i64.load offset=8
            call $fn_313
            drop
            local.get 2
            i64.load offset=8
            local.set 5
            br 1 (;@3;)
          end
          local.get 1
          i64.const -38654705664
          i64.lt_u
          br_if 0 (;@3;)
          local.get 1
          i32.wrap_i64
          local.tee 3
          local.get 3
          i32.load
          i32.const 1
          i32.add
          i32.store
        end
        local.get 0
        local.get 6
        local.get 5
        call $fn_477
        local.tee 3
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_19
          i64.const 25769803776
          br 2 (;@1;)
        end
        local.get 3
        local.get 1
        i64.store offset=32
      end
      local.get 1
      i64.const -38654705664
      i64.ge_u
      if  ;; label = @2
        local.get 1
        i32.wrap_i64
        local.tee 0
        local.get 0
        i32.load
        i32.const 1
        i32.add
        i32.store
      end
      local.get 1
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 918
  ;; Initial table slot: 197
  (func $fn_918 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    local.get 0
    local.get 1
    local.get 4
    i32.const 35
    i32.add
    call $via_QTS_Eval_44
    local.tee 2
    i32.eqz
    if  ;; label = @1
      i64.const 25769803776
      return
    end
    local.get 0
    local.get 2
    local.get 3
    i64.load
    call $fn_313)
  ;; Function 919
  ;; Initial table slot: 196
  (func $fn_919 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    local.get 0
    local.get 1
    local.get 4
    i32.const 35
    i32.add
    call $via_QTS_Eval_44
    local.tee 2
    i32.eqz
    if  ;; label = @1
      i64.const 25769803776
      return
    end
    local.get 0
    local.get 2
    local.get 3
    i64.load
    local.tee 1
    i64.const 0
    local.get 1
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    i32.const 8
    i32.sub
    i32.const -17
    i32.ge_u
    select
    local.get 1
    local.get 1
    i64.const 9223372036854775807
    i64.and
    i64.const 2251756864012288
    i64.eq
    select
    call $fn_153
    i32.const 0
    i32.ne
    i64.extend_i32_u
    i64.const 4294967296
    i64.or)
  ;; Function 920
  ;; Initial table slot: 192
  (func $fn_920 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i64 i64 i64 i64 i64 i64 i64 i64 i64 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    i64.const 25769803776
    local.set 9
    block  ;; label = @1
      local.get 0
      local.get 3
      i64.load offset=8
      local.tee 13
      call $fn_79
      br_if 0 (;@1;)
      local.get 0
      local.get 3
      i64.load
      i32.const 0
      call $fn_197
      local.tee 8
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      i64.const 12884901888
      local.set 5
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            local.get 8
            i32.const 110
            local.get 8
            i32.const 0
            call $fn_24
            local.tee 12
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            if  ;; label = @5
              i64.const 12884901888
              local.set 7
              i64.const 12884901888
              local.set 6
              br 1 (;@4;)
            end
            block (result i64)  ;; label = @5
              local.get 4
              if  ;; label = @6
                local.get 0
                i64.const 12884901888
                i32.const 0
                i32.const 0
                i32.const 0
                call $fn_316
                br 1 (;@5;)
              end
              local.get 0
              i64.const 8589934592
              call $fn_144
            end
            local.tee 6
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            if  ;; label = @5
              i64.const 12884901888
              local.set 7
              br 1 (;@4;)
            end
            loop  ;; label = @5
              block  ;; label = @6
                local.get 10
                i64.const 9007199254740991
                i64.eq
                if  ;; label = @7
                  local.get 0
                  i32.const 7175
                  i32.const 0
                  call $fn_22
                  i64.const 12884901888
                  local.set 5
                  i64.const 12884901888
                  local.set 7
                  br 1 (;@6;)
                end
                local.get 2
                local.get 0
                local.get 8
                local.get 12
                local.get 2
                i32.const 12
                i32.add
                call $fn_57
                local.tee 7
                i64.store offset=16
                local.get 7
                i64.const -4294967296
                i64.and
                i64.const 25769803776
                i64.eq
                if  ;; label = @7
                  i32.const 0
                  local.set 14
                  i64.const 12884901888
                  local.set 5
                  br 3 (;@4;)
                end
                local.get 2
                i32.load offset=12
                if  ;; label = @7
                  local.get 6
                  local.set 9
                  br 5 (;@2;)
                end
                local.get 2
                local.get 7
                i64.store offset=32
                local.get 2
                local.get 10
                local.tee 1
                i64.const 2147483648
                i64.ge_u
                if (result i64)  ;; label = @7
                  i64.const -42949672960
                  local.get 1
                  f64.convert_i64_u
                  i64.reinterpret_f64
                  local.tee 1
                  i64.const 9221120279990763520
                  i64.sub
                  local.get 1
                  i64.const 9218868437227405312
                  i64.gt_u
                  select
                else
                  local.get 1
                end
                i64.store offset=40
                local.get 2
                local.get 0
                local.get 13
                local.get 0
                i64.load offset=208
                i32.const 2
                local.get 2
                i32.const 32
                i32.add
                call $fn_28
                local.tee 5
                i64.store offset=24
                local.get 5
                i64.const -4294967296
                i64.and
                i64.const 25769803776
                i64.eq
                br_if 0 (;@6;)
                block  ;; label = @7
                  block (result i64)  ;; label = @8
                    local.get 4
                    if  ;; label = @9
                      i32.const 0
                      local.set 14
                      local.get 0
                      local.get 6
                      local.get 0
                      local.get 2
                      i32.const 24
                      i32.add
                      i32.const 0
                      call $fn_629
                      br 1 (;@8;)
                    end
                    local.get 0
                    local.get 5
                    call $fn_49
                    local.set 14
                    local.get 0
                    local.get 5
                    call $fn_19
                    i64.const 12884901888
                    local.set 5
                    local.get 14
                    i32.eqz
                    br_if 2 (;@6;)
                    local.get 0
                    local.get 6
                    local.get 14
                    local.get 6
                    i32.const 0
                    call $fn_24
                  end
                  local.tee 1
                  i64.const -4294967296
                  i64.and
                  local.tee 11
                  i64.const 12884901888
                  i64.ne
                  if  ;; label = @8
                    local.get 11
                    i64.const 25769803776
                    i64.eq
                    br_if 5 (;@3;)
                    br 1 (;@7;)
                  end
                  local.get 0
                  call $fn_66
                  local.tee 1
                  i64.const 25769803776
                  i64.eq
                  if  ;; label = @8
                    i64.const 25769803776
                    local.set 1
                    br 5 (;@3;)
                  end
                  local.get 4
                  if  ;; label = @8
                    local.get 2
                    local.get 1
                    i64.store offset=40
                    local.get 2
                    local.get 5
                    i64.store offset=32
                    local.get 0
                    local.get 6
                    local.get 0
                    local.get 2
                    i32.const 32
                    i32.add
                    i32.const 0
                    call $fn_478
                    local.tee 11
                    i64.const -4294967296
                    i64.and
                    i64.const 25769803776
                    i64.eq
                    br_if 5 (;@3;)
                    local.get 0
                    local.get 11
                    call $fn_19
                    br 1 (;@7;)
                  end
                  local.get 1
                  i64.const -38654705664
                  i64.ge_u
                  if  ;; label = @8
                    local.get 1
                    i32.wrap_i64
                    local.tee 3
                    local.get 3
                    i32.load
                    i32.const 1
                    i32.add
                    i32.store
                  end
                  local.get 0
                  local.get 6
                  local.get 14
                  local.get 1
                  i32.const 7
                  call $fn_30
                  i32.const 0
                  i32.lt_s
                  br_if 4 (;@3;)
                end
                local.get 0
                local.get 1
                i32.const 1
                local.get 2
                i32.const 16
                i32.add
                i32.const 0
                call $via_QTS_Dump_495
                i64.const -4294967296
                i64.and
                i64.const 25769803776
                i64.eq
                br_if 3 (;@3;)
                local.get 0
                local.get 1
                call $fn_19
                local.get 0
                local.get 5
                call $fn_19
                local.get 0
                local.get 14
                call $fn_25
                local.get 0
                local.get 7
                call $fn_19
                local.get 2
                i64.const 12884901888
                i64.store offset=16
                local.get 2
                i64.const 12884901888
                i64.store offset=24
                local.get 10
                i64.const 1
                i64.add
                local.set 10
                br 1 (;@5;)
              end
            end
            local.get 0
            local.get 8
            i32.const 1
            call $fn_68
            drop
            i32.const 0
            local.set 14
          end
          i64.const 12884901888
          local.set 1
        end
        local.get 0
        local.get 14
        call $fn_25
        local.get 0
        local.get 1
        call $fn_19
        local.get 0
        local.get 5
        call $fn_19
        local.get 0
        local.get 7
        call $fn_19
        local.get 0
        local.get 6
        call $fn_19
      end
      local.get 0
      local.get 8
      call $fn_19
      local.get 0
      local.get 12
      call $fn_19
    end
    local.get 2
    i32.const 48
    i32.add
    global.set 0
    local.get 9)
  ;; Function 921
  ;; Initial table slot: 404
  (func $fn_921 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64)
    i64.const 4294967296
    local.set 1
    local.get 3
    i64.load
    local.tee 4
    i64.const -4294967296
    i64.ge_u
    if (result i64)  ;; label = @1
      local.get 4
      i32.wrap_i64
      i32.load16_u offset=6
      i32.const 21
      i32.sub
      i32.const 65535
      i32.and
      i32.const 13
      i32.lt_u
      i64.extend_i32_u
      i64.const 4294967296
      i64.or
    else
      i64.const 4294967296
    end)
  ;; Function 922
  ;; Initial table slot: 411
  (func $fn_922 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i64 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    i64.const 25769803776
    local.set 11
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.const 19
      call $via_QTS_Eval_44
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.load8_u offset=9
      if  ;; label = @2
        local.get 0
        i32.const 9940
        i32.const 0
        call $fn_22
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            local.get 3
            i64.load
            local.tee 10
            i64.const -4294967296
            i64.and
            i64.const 12884901888
            i64.ne
            br_if 1 (;@3;)
          end
          local.get 6
          local.get 5
          i64.load32_s
          i64.store offset=8
          br 1 (;@2;)
        end
        local.get 0
        local.get 6
        i32.const 8
        i32.add
        local.get 10
        call $via_QTS_bjson_decode_172
        br_if 1 (;@1;)
      end
      local.get 5
      i32.load8_u offset=8
      if  ;; label = @2
        local.get 0
        call $fn_131
        br 1 (;@1;)
      end
      block (result i32)  ;; label = @2
        local.get 4
        if  ;; label = @3
          local.get 6
          i64.load offset=8
          local.set 10
          i32.const 0
          br 1 (;@2;)
        end
        local.get 6
        i64.load offset=8
        local.set 10
        i32.const 0
        local.get 5
        i32.load offset=4
        local.tee 3
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        drop
        local.get 6
        local.get 3
        i64.extend_i32_u
        local.tee 12
        i64.store
        local.get 10
        local.get 12
        i64.gt_u
        if  ;; label = @3
          local.get 0
          i32.const 12916
          i32.const 0
          call $fn_22
          br 2 (;@1;)
        end
        local.get 6
        i32.const 0
        local.get 5
        i32.load offset=28
        i32.const 44
        i32.eq
        select
      end
      local.set 2
      local.get 10
      i64.eqz
      if  ;; label = @2
        block  ;; label = @3
          local.get 1
          i64.const -4294967296
          i64.lt_u
          br_if 0 (;@3;)
          local.get 1
          i32.wrap_i64
          local.tee 3
          i32.load16_u offset=6
          i32.const 19
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          i32.load offset=32
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.load8_u offset=8
          br_if 0 (;@3;)
          local.get 3
          i32.load offset=28
          local.tee 4
          if  ;; label = @4
            local.get 0
            i32.load offset=16
            local.get 3
            i32.load offset=24
            local.get 3
            i32.load offset=12
            local.get 4
            call_indirect (type 6)
          end
          local.get 3
          i32.const 1
          i32.store8 offset=8
          local.get 3
          i32.const 0
          i32.store
          local.get 3
          i32.const 0
          i32.store offset=12
          local.get 3
          call $fn_479
        end
        local.get 0
        i64.const 12884901888
        i64.const 0
        local.get 2
        i32.const 19
        call $via_QTS_bjson_decode_387
        local.set 11
        br 1 (;@1;)
      end
      local.get 5
      i32.load offset=28
      local.set 3
      local.get 5
      i32.load offset=12
      local.set 7
      block  ;; label = @2
        local.get 5
        i32.load
        local.tee 9
        i64.extend_i32_s
        local.tee 1
        local.get 10
        i64.eq
        if  ;; label = @3
          local.get 7
          local.set 4
          br 1 (;@2;)
        end
        local.get 10
        i64.const 2147483648
        i64.ge_u
        if  ;; label = @3
          local.get 0
          i32.const 12916
          i32.const 0
          call $fn_50
          br 2 (;@1;)
        end
        local.get 10
        i32.wrap_i64
        local.set 8
        local.get 3
        i32.const 44
        i32.ne
        if  ;; label = @3
          local.get 0
          local.get 8
          call $fn_63
          local.tee 4
          i32.eqz
          br_if 2 (;@1;)
          local.get 9
          local.get 8
          local.get 8
          local.get 9
          i32.gt_s
          select
          local.tee 3
          if  ;; label = @4
            local.get 4
            local.get 7
            local.get 3
            memory.copy
          end
          local.get 0
          i32.load offset=16
          local.get 5
          i32.load offset=24
          local.get 7
          local.get 5
          i32.load offset=28
          call_indirect (type 6)
          i32.const 44
          local.set 3
          br 1 (;@2;)
        end
        local.get 0
        local.get 7
        local.get 8
        call $fn_180
        local.tee 4
        i32.eqz
        br_if 1 (;@1;)
        i32.const 44
        local.set 3
        local.get 1
        local.get 10
        i64.ge_u
        br_if 0 (;@2;)
        local.get 8
        local.get 9
        i32.sub
        local.tee 7
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 9
        i32.add
        i32.const 0
        local.get 7
        memory.fill
      end
      local.get 5
      i32.const 1
      i32.store8 offset=8
      local.get 5
      i32.const 0
      i32.store
      local.get 5
      i32.const 0
      i32.store offset=12
      local.get 5
      call $fn_479
      local.get 0
      i64.const 12884901888
      local.get 10
      local.get 2
      i32.const 19
      local.get 4
      local.get 3
      i32.const 0
      call $fn_298
      local.set 11
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0
    local.get 11)
  ;; Function 923
  ;; Initial table slot: 408
  (func $fn_923 (type 7) (param i32 i64) (result i64)
    (local i32 i64)
    i64.const 25769803776
    local.set 3
    local.get 0
    local.get 1
    i32.const 19
    call $via_QTS_Eval_44
    local.tee 2
    if (result i64)  ;; label = @1
      local.get 2
      i32.load8_u offset=9
      if  ;; label = @2
        local.get 0
        i32.const 9903
        i32.const 0
        call $fn_22
        i64.const 25769803776
        return
      end
      local.get 2
      i32.load8_u offset=8
      i32.const 0
      i32.ne
      i64.extend_i32_u
      i64.const 4294967296
      i64.or
    else
      i64.const 25769803776
    end)
  ;; Function 924
  ;; Initial table slot: 410
  (func $fn_924 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i64 i64 i64 i64 i64 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 10
    global.set 0
    i64.const 25769803776
    local.set 5
    block  ;; label = @1
      local.get 0
      local.get 1
      local.get 4
      call $via_QTS_Eval_44
      local.tee 11
      i32.eqz
      br_if 0 (;@1;)
      local.get 11
      i32.load8_u offset=8
      if  ;; label = @2
        local.get 0
        call $fn_131
        br 1 (;@1;)
      end
      local.get 0
      local.get 10
      i32.const 24
      i32.add
      local.get 3
      i64.load
      i64.const 0
      local.get 11
      i64.load32_s
      local.tee 6
      local.get 6
      call $fn_101
      br_if 0 (;@1;)
      local.get 10
      local.get 6
      i64.store offset=16
      local.get 3
      i64.load offset=8
      local.tee 8
      i64.const -4294967296
      i64.and
      i64.const 12884901888
      i64.ne
      if  ;; label = @2
        local.get 0
        local.get 10
        i32.const 16
        i32.add
        local.get 8
        i64.const 0
        local.get 6
        local.get 6
        call $fn_101
        br_if 1 (;@1;)
        local.get 10
        i64.load offset=16
        local.set 6
      end
      local.get 10
      i64.load offset=24
      local.set 9
      local.get 0
      local.get 1
      i64.const 12884901888
      call $via_QTS_Eval_275
      local.tee 8
      i64.const -4294967296
      i64.and
      local.tee 5
      i64.const 25769803776
      i64.eq
      if  ;; label = @2
        local.get 8
        local.set 5
        br 1 (;@1;)
      end
      local.get 6
      local.get 9
      i64.sub
      local.tee 6
      i64.const 0
      local.get 6
      i64.const 0
      i64.gt_s
      select
      local.set 7
      block  ;; label = @2
        local.get 5
        i64.const 12884901888
        i64.eq
        if  ;; label = @3
          local.get 0
          i64.const 12884901888
          local.get 7
          i32.const 0
          local.get 4
          call $via_QTS_bjson_decode_387
          local.set 5
          br 1 (;@2;)
        end
        local.get 10
        local.get 6
        i64.const 2147483647
        i64.le_s
        if (result i64)  ;; label = @3
          local.get 7
          i64.const 4294967295
          i64.and
        else
          i64.const -42949672960
          local.get 7
          f64.convert_i64_u
          i64.reinterpret_f64
          local.tee 5
          i64.const 9221120279990763520
          i64.sub
          local.get 5
          i64.const 9218868437227405312
          i64.gt_u
          select
        end
        i64.store offset=8
        local.get 0
        local.get 8
        i32.const 1
        local.get 10
        i32.const 8
        i32.add
        call $fn_175
        local.set 5
        local.get 0
        local.get 8
        call $fn_19
        local.get 0
        local.get 10
        i64.load offset=8
        call $fn_19
      end
      local.get 5
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        local.get 5
        local.get 4
        call $via_QTS_Eval_44
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 5
        local.get 1
        call $fn_69
        if  ;; label = @3
          local.get 0
          i32.const 9976
          i32.const 0
          call $fn_22
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 2
          i32.load8_u offset=8
          br_if 0 (;@3;)
          local.get 2
          i64.load32_s
          local.get 7
          i64.lt_s
          if  ;; label = @4
            local.get 0
            i32.const 12280
            i32.const 0
            call $fn_22
            br 2 (;@2;)
          end
          local.get 11
          i32.load8_u offset=8
          br_if 0 (;@3;)
          local.get 11
          i64.load32_s
          local.get 7
          local.get 9
          i64.add
          i64.lt_s
          br_if 0 (;@3;)
          local.get 7
          i32.wrap_i64
          local.tee 0
          i32.eqz
          br_if 2 (;@1;)
          local.get 2
          i32.load offset=12
          local.get 11
          i32.load offset=12
          local.get 9
          i32.wrap_i64
          i32.add
          local.get 0
          memory.copy
          br 2 (;@1;)
        end
        local.get 0
        call $fn_131
      end
      local.get 0
      local.get 5
      call $fn_19
      i64.const 25769803776
      local.set 5
    end
    local.get 10
    i32.const 32
    i32.add
    global.set 0
    local.get 5)
  ;; Function 925
  ;; Initial table slot: 409
  (func $fn_925 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    i64.const 25769803776
    local.set 7
    block  ;; label = @1
      local.get 0
      local.get 1
      local.get 4
      call $via_QTS_Eval_44
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i64.load
      local.tee 1
      i64.const -38654705664
      i64.ge_u
      if  ;; label = @2
        local.get 1
        i32.wrap_i64
        local.tee 3
        local.get 3
        i32.load
        i32.const 1
        i32.add
        i32.store
      end
      local.get 0
      local.get 5
      i32.const 8
      i32.add
      local.get 1
      call $fn_480
      br_if 0 (;@1;)
      local.get 2
      i32.load8_u offset=8
      if  ;; label = @2
        local.get 0
        call $fn_131
        br 1 (;@1;)
      end
      local.get 2
      i32.load offset=4
      local.tee 3
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 0
        i32.const 15523
        i32.const 0
        call $fn_22
        br 1 (;@1;)
      end
      local.get 2
      i32.load offset=28
      i32.const 44
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.const 15514
        i32.const 0
        call $fn_22
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 5
        i64.load offset=8
        local.tee 1
        local.get 3
        i64.extend_i32_u
        i64.gt_u
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 2
          i32.load8_u offset=9
          if  ;; label = @4
            local.get 1
            local.get 2
            i64.load32_s
            i64.lt_s
            br_if 2 (;@2;)
            local.get 2
            local.get 1
            i64.store32
            br 1 (;@3;)
          end
          local.get 0
          local.get 2
          i32.load offset=12
          i32.const 1
          local.get 1
          i32.wrap_i64
          local.tee 0
          local.get 1
          i64.const 1
          i64.le_u
          select
          call $fn_180
          local.tee 3
          i32.eqz
          br_if 2 (;@1;)
          block  ;; label = @4
            local.get 1
            local.get 2
            i32.load
            local.tee 4
            i64.extend_i32_s
            i64.le_s
            br_if 0 (;@4;)
            local.get 0
            local.get 4
            i32.sub
            local.tee 6
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            local.get 4
            i32.add
            i32.const 0
            local.get 6
            memory.fill
          end
          local.get 2
          local.get 3
          i32.store offset=12
          local.get 2
          local.get 0
          i32.store
        end
        local.get 2
        call $fn_479
        i64.const 12884901888
        local.set 7
        br 1 (;@1;)
      end
      local.get 0
      i32.const 12916
      i32.const 0
      call $fn_50
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 7)
  ;; Function 926
  ;; Initial table slot: 10
  (func $fn_926 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64)
    local.get 1
    i64.const -4294967296
    i64.and
    i64.const 12884901888
    i64.eq
    if  ;; label = @1
      local.get 0
      i32.const 23298
      i32.const 0
      call $fn_22
      i64.const 25769803776
      return
    end
    local.get 3
    i64.load
    local.tee 5
    call $fn_267
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.const 6440
      i32.const 0
      call $fn_22
      i64.const 25769803776
      return
    end
    i64.const 25769803776
    local.set 4
    local.get 0
    local.get 1
    i32.const 60
    call $fn_86
    local.tee 1
    i64.const -4294967296
    i64.and
    i64.const 25769803776
    i64.ne
    if (result i64)  ;; label = @1
      local.get 0
      i32.const 24
      call $fn_63
      local.tee 2
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_19
        i64.const 25769803776
        return
      end
      local.get 5
      call $fn_384
      local.set 4
      local.get 2
      i32.const 1
      i32.store offset=8
      local.get 2
      local.get 4
      i64.store offset=16
      local.get 0
      i32.load offset=16
      local.tee 0
      i32.load offset=112
      local.tee 3
      local.get 2
      i32.store offset=4
      local.get 2
      local.get 0
      i32.const 112
      i32.add
      i32.store offset=4
      local.get 2
      local.get 3
      i32.store
      local.get 0
      local.get 2
      i32.store offset=112
      local.get 1
      i64.const -4294967296
      i64.ge_u
      if  ;; label = @2
        local.get 1
        i32.wrap_i64
        local.get 2
        i32.store offset=32
      end
      local.get 1
    else
      i64.const 25769803776
    end)
  ;; Function 927
  ;; Initial table slot: 407
  (func $fn_927 (type 17) (param i32 i64 i32) (result i64)
    local.get 0
    local.get 1
    local.get 2
    call $via_QTS_Eval_44
    local.tee 0
    i32.eqz
    if  ;; label = @1
      i64.const 25769803776
      return
    end
    local.get 0
    i32.load offset=4
    i32.const 0
    i32.ge_s
    i64.extend_i32_u
    i64.const 4294967296
    i64.or)
  ;; Function 928
  ;; Initial table slot: 406
  (func $fn_928 (type 17) (param i32 i64 i32) (result i64)
    local.get 0
    local.get 1
    local.get 2
    call $via_QTS_Eval_44
    local.tee 0
    i32.eqz
    if  ;; label = @1
      i64.const 25769803776
      return
    end
    local.get 0
    i32.load offset=4
    local.tee 2
    i32.const 0
    i32.ge_s
    if  ;; label = @1
      local.get 2
      i64.extend_i32_u
      return
    end
    local.get 0
    i32.load
    local.tee 0
    i32.const 0
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i64.extend_i32_u
      return
    end
    i64.const -42949672960
    local.get 0
    f64.convert_i32_u
    i64.reinterpret_f64
    local.tee 1
    i64.const 9221120279990763520
    i64.sub
    local.get 1
    i64.const 9218868437227405312
    i64.gt_u
    select)
  ;; Function 929
  ;; Initial table slot: 405
  (func $fn_929 (type 17) (param i32 i64 i32) (result i64)
    local.get 0
    local.get 1
    local.get 2
    call $via_QTS_Eval_44
    local.tee 0
    i32.eqz
    if  ;; label = @1
      i64.const 25769803776
      return
    end
    local.get 0
    i32.load
    local.tee 0
    i32.const 0
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i64.extend_i32_u
      return
    end
    i64.const -42949672960
    local.get 0
    f64.convert_i32_u
    i64.reinterpret_f64
    local.tee 1
    i64.const 9221120279990763520
    i64.sub
    local.get 1
    i64.const 9218868437227405312
    i64.gt_u
    select)
  ;; Function 930
  ;; Initial table slot: 413
  (func $fn_930 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 2
    i64.extend_i32_u
    i64.store offset=8
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.const 1
      local.get 5
      i32.const 8
      i32.add
      call $fn_492
      local.tee 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      local.get 2
      i32.const 0
      local.get 2
      i32.const 0
      i32.gt_s
      select
      local.set 2
      loop  ;; label = @2
        local.get 2
        local.get 4
        i32.eq
        br_if 1 (;@1;)
        local.get 3
        local.get 4
        i32.const 3
        i32.shl
        i32.add
        i64.load
        local.tee 7
        i64.const -38654705664
        i64.ge_u
        if  ;; label = @3
          local.get 7
          i32.wrap_i64
          local.tee 6
          local.get 6
          i32.load
          i32.const 1
          i32.add
          i32.store
        end
        local.get 0
        local.get 1
        local.get 4
        local.get 7
        call $via_QTS_bjson_decode_273
        local.get 4
        i32.const 1
        i32.add
        local.set 4
        i32.const 0
        i32.ge_s
        br_if 0 (;@2;)
      end
      local.get 0
      local.get 1
      call $fn_19
      i64.const 25769803776
      local.set 1
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 931
  ;; Initial table slot: 412
  (func $fn_931 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64 i64 i64 i64 i64 i64 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 12
    global.set 0
    local.get 3
    i64.load
    local.set 6
    i32.const 1
    local.set 13
    block  ;; label = @1
      block  ;; label = @2
        block (result i64)  ;; label = @3
          local.get 2
          i32.const 2
          i32.lt_s
          if  ;; label = @4
            i64.const 12884901888
            local.set 10
            i64.const 12884901888
            br 1 (;@3;)
          end
          i64.const 12884901888
          local.get 3
          i64.load offset=8
          local.tee 10
          i64.const -4294967296
          i64.and
          i64.const 12884901888
          i64.eq
          br_if 0 (;@3;)
          drop
          i64.const 12884901888
          local.set 9
          i64.const 12884901888
          local.set 4
          i64.const 12884901888
          local.set 8
          local.get 0
          local.get 10
          call $fn_79
          br_if 1 (;@2;)
          i32.const 0
          local.set 13
          i64.const 12884901888
          local.get 2
          i32.const 2
          i32.eq
          br_if 0 (;@3;)
          drop
          local.get 3
          i64.load offset=16
        end
        local.set 11
        block (result i64)  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 12
              block (result i64)  ;; label = @6
                block (result i64)  ;; label = @7
                  local.get 0
                  local.get 6
                  i32.const 226
                  local.get 6
                  i32.const 0
                  call $fn_24
                  local.tee 9
                  i64.const -4294967296
                  i64.and
                  local.tee 5
                  i64.const 8589934592
                  i64.eq
                  local.get 5
                  i64.const 12884901888
                  i64.eq
                  i32.or
                  i32.eqz
                  if  ;; label = @8
                    local.get 5
                    i64.const 25769803776
                    i64.eq
                    br_if 4 (;@4;)
                    local.get 0
                    local.get 9
                    call $fn_48
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.const 15695
                      i32.const 0
                      call $fn_22
                      br 5 (;@4;)
                    end
                    i64.const 25769803776
                    local.get 0
                    local.get 12
                    i32.const 16
                    i32.add
                    local.get 6
                    local.get 9
                    call $via_QTS_bjson_decode_661
                    local.tee 5
                    i64.const 25769803776
                    i64.eq
                    br_if 5 (;@3;)
                    drop
                    local.get 12
                    i64.load32_u offset=16
                    br 1 (;@7;)
                  end
                  local.get 0
                  local.get 6
                  call $fn_38
                  local.tee 5
                  i64.const -4294967296
                  i64.and
                  i64.const 25769803776
                  i64.eq
                  br_if 2 (;@5;)
                  local.get 0
                  local.get 12
                  i32.const 8
                  i32.add
                  local.get 5
                  call $fn_56
                  i32.const 0
                  i32.lt_s
                  br_if 2 (;@5;)
                  local.get 12
                  i64.load offset=8
                end
                local.tee 4
                i64.const 2147483648
                i64.add
                i64.const 4294967295
                i64.le_u
                if  ;; label = @7
                  local.get 4
                  i64.const 4294967295
                  i64.and
                  br 1 (;@6;)
                end
                i64.const -42949672960
                local.get 4
                f64.convert_i64_s
                i64.reinterpret_f64
                local.tee 6
                i64.const 9221120279990763520
                i64.sub
                local.get 6
                i64.const 9223372036854775807
                i64.and
                i64.const 9218868437227405312
                i64.gt_u
                select
              end
              local.tee 7
              i64.store offset=16
              local.get 0
              local.get 1
              i32.const 1
              local.get 12
              i32.const 16
              i32.add
              call $fn_492
              local.set 8
              local.get 0
              local.get 7
              call $fn_19
              block  ;; label = @6
                local.get 8
                i64.const -4294967296
                i64.and
                i64.const 25769803776
                i64.eq
                br_if 0 (;@6;)
                i64.const 0
                local.set 7
                local.get 4
                i64.const 0
                local.get 4
                i64.const 0
                i64.gt_s
                select
                local.set 6
                loop  ;; label = @7
                  local.get 6
                  local.get 7
                  i64.eq
                  if  ;; label = @8
                    local.get 5
                    local.set 4
                    br 7 (;@1;)
                  end
                  local.get 0
                  local.get 5
                  local.get 7
                  call $via_QTS_Dump_114
                  local.tee 4
                  i64.const -4294967296
                  i64.and
                  i64.const 25769803776
                  i64.eq
                  br_if 1 (;@6;)
                  block  ;; label = @8
                    local.get 13
                    if  ;; label = @9
                      local.get 4
                      local.set 1
                      br 1 (;@8;)
                    end
                    local.get 12
                    local.get 4
                    i64.store offset=16
                    local.get 12
                    local.get 7
                    i64.const 4294967295
                    i64.and
                    i64.store offset=24
                    local.get 0
                    local.get 10
                    local.get 11
                    i32.const 2
                    local.get 12
                    i32.const 16
                    i32.add
                    call $fn_28
                    local.set 1
                    local.get 0
                    local.get 4
                    call $fn_19
                    local.get 1
                    i64.const -4294967296
                    i64.and
                    i64.const 25769803776
                    i64.eq
                    br_if 2 (;@6;)
                  end
                  local.get 0
                  local.get 8
                  local.get 7
                  local.get 1
                  call $via_QTS_Dump_154
                  local.get 7
                  i64.const 1
                  i64.add
                  local.set 7
                  i32.const 0
                  i32.ge_s
                  br_if 0 (;@7;)
                end
              end
              local.get 5
              local.set 4
              br 3 (;@2;)
            end
            local.get 5
            br 1 (;@3;)
          end
          i64.const 12884901888
        end
        local.set 4
        i64.const 12884901888
        local.set 8
      end
      local.get 0
      local.get 8
      call $fn_19
      i64.const 25769803776
      local.set 8
    end
    local.get 0
    local.get 4
    call $fn_19
    local.get 0
    local.get 9
    call $fn_19
    local.get 12
    i32.const 32
    i32.add
    global.set 0
    local.get 8)
  ;; Function 932
  ;; Initial table slot: 452
  (func $fn_932 (type 13) (param i32 i32) (result i64)
    (local i64)
    i64.const -42949672960
    local.get 1
    i64.load
    local.tee 2
    i64.const 9221120279990763520
    i64.sub
    local.get 2
    i64.const 9223372036854775807
    i64.and
    i64.const 9218868437227405312
    i64.gt_u
    select)
  ;; Function 933
  ;; Initial table slot: 451
  (func $fn_933 (type 13) (param i32 i32) (result i64)
    (local i64)
    i64.const -42949672960
    local.get 1
    f32.load
    f64.promote_f32
    i64.reinterpret_f64
    local.tee 2
    i64.const 9221120279990763520
    i64.sub
    local.get 2
    i64.const 9223372036854775807
    i64.and
    i64.const 9218868437227405312
    i64.gt_u
    select)
  ;; Function 934
  ;; Initial table slot: 450
  (func $fn_934 (type 13) (param i32 i32) (result i64)
    (local i64)
    i64.const -42949672960
    local.get 1
    i32.load16_u
    call $fn_245
    i64.reinterpret_f64
    local.tee 2
    i64.const 9221120279990763520
    i64.sub
    local.get 2
    i64.const 9223372036854775807
    i64.and
    i64.const 9218868437227405312
    i64.gt_u
    select)
  ;; Function 935
  ;; Initial table slot: 449
  (func $fn_935 (type 13) (param i32 i32) (result i64)
    local.get 0
    local.get 1
    i64.load
    call $fn_521)
  ;; Function 936
  ;; Initial table slot: 448
  (func $fn_936 (type 13) (param i32 i32) (result i64)
    local.get 0
    local.get 1
    i64.load
    call $fn_412)
  ;; Function 937
  ;; Initial table slot: 447
  (func $fn_937 (type 13) (param i32 i32) (result i64)
    (local i64)
    local.get 1
    i32.load
    local.tee 0
    i32.const 0
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i64.extend_i32_u
      return
    end
    i64.const -42949672960
    local.get 0
    f64.convert_i32_u
    i64.reinterpret_f64
    local.tee 2
    i64.const 9221120279990763520
    i64.sub
    local.get 2
    i64.const 9218868437227405312
    i64.gt_u
    select)
  ;; Function 938
  ;; Initial table slot: 446
  (func $fn_938 (type 13) (param i32 i32) (result i64)
    local.get 1
    i64.load32_u)
  ;; Function 939
  ;; Initial table slot: 445
  (func $fn_939 (type 13) (param i32 i32) (result i64)
    local.get 1
    i64.load16_u)
  ;; Function 940
  ;; Initial table slot: 444
  (func $fn_940 (type 13) (param i32 i32) (result i64)
    local.get 1
    i64.load16_s
    i64.const 4294967295
    i64.and)
  ;; Function 941
  ;; Initial table slot: 443
  (func $fn_941 (type 13) (param i32 i32) (result i64)
    local.get 1
    i64.load8_s
    i64.const 4294967295
    i64.and)
  ;; Function 942
  ;; Initial table slot: 442
  (func $fn_942 (type 13) (param i32 i32) (result i64)
    local.get 1
    i64.load8_u)
  ;; Function 943
  ;; Initial table slot: 463
  (func $fn_943 (type 1) (param i32 i32 i32) (result i32)
    local.get 0
    f64.load
    local.get 1
    f64.load
    call $fn_481)
  ;; Function 944
  ;; Initial table slot: 462
  (func $fn_944 (type 1) (param i32 i32 i32) (result i32)
    local.get 0
    f32.load
    f64.promote_f32
    local.get 1
    f32.load
    f64.promote_f32
    call $fn_481)
  ;; Function 945
  ;; Initial table slot: 461
  (func $fn_945 (type 1) (param i32 i32 i32) (result i32)
    local.get 0
    i32.load16_u
    call $fn_245
    local.get 1
    i32.load16_u
    call $fn_245
    call $fn_481)
  ;; Function 946
  ;; Initial table slot: 460
  (func $fn_946 (type 1) (param i32 i32 i32) (result i32)
    (local i64 i64)
    local.get 0
    i64.load
    local.tee 3
    local.get 1
    i64.load
    local.tee 4
    i64.gt_u
    local.get 3
    local.get 4
    i64.lt_u
    i32.sub)
  ;; Function 947
  ;; Initial table slot: 459
  (func $fn_947 (type 1) (param i32 i32 i32) (result i32)
    (local i64 i64)
    local.get 0
    i64.load
    local.tee 3
    local.get 1
    i64.load
    local.tee 4
    i64.gt_s
    local.get 3
    local.get 4
    i64.lt_s
    i32.sub)
  ;; Function 948
  ;; Initial table slot: 457
  (func $fn_948 (type 1) (param i32 i32 i32) (result i32)
    local.get 0
    i32.load
    local.tee 0
    local.get 1
    i32.load
    local.tee 1
    i32.gt_s
    local.get 0
    local.get 1
    i32.lt_s
    i32.sub)
  ;; Function 949
  ;; Initial table slot: 456
  (func $fn_949 (type 1) (param i32 i32 i32) (result i32)
    local.get 0
    i32.load16_u
    local.get 1
    i32.load16_u
    i32.sub)
  ;; Function 950
  ;; Initial table slot: 455
  (func $fn_950 (type 1) (param i32 i32 i32) (result i32)
    local.get 0
    i32.load16_s
    local.get 1
    i32.load16_s
    i32.sub)
  ;; Function 951
  ;; Initial table slot: 454
  (func $fn_951 (type 1) (param i32 i32 i32) (result i32)
    local.get 0
    i32.load8_s
    local.get 1
    i32.load8_s
    i32.sub)
  ;; Function 952
  ;; Initial table slot: 453
  (func $fn_952 (type 1) (param i32 i32 i32) (result i32)
    local.get 0
    i32.load8_u
    local.get 1
    i32.load8_u
    i32.sub)
  ;; Function 953
  ;; Initial table slot: 433
  (func $fn_953 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i32 f64 i64 f32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 6
    global.set 0
    i64.const 25769803776
    local.set 14
    block  ;; label = @1
      local.get 0
      local.get 1
      call $fn_91
      local.tee 8
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      call $via_QTS_bjson_decode_93
      if  ;; label = @2
        local.get 0
        call $via_QTS_bjson_decode_147
        br 1 (;@1;)
      end
      i32.const -1
      local.set 5
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 8
            i32.load offset=40
            local.tee 7
            i32.eqz
            br_if 0 (;@4;)
            i32.const 1
            local.set 9
            block  ;; label = @5
              local.get 4
              i32.const 1
              i32.eq
              if  ;; label = @6
                i32.const -1
                local.set 9
                local.get 6
                local.get 7
                i32.const 1
                i32.sub
                local.tee 5
                i32.store offset=28
                i32.const -1
                local.set 10
                local.get 2
                i32.const 2
                i32.lt_s
                br_if 1 (;@5;)
                local.get 0
                local.get 6
                local.get 3
                i64.load offset=8
                i64.const -1
                local.get 5
                i64.extend_i32_s
                local.get 7
                i64.extend_i32_s
                call $fn_101
                br_if 5 (;@1;)
                local.get 6
                local.get 6
                i32.load
                local.tee 2
                i32.store offset=28
                i32.const -1
                local.set 5
                local.get 2
                i32.const 0
                i32.ge_s
                br_if 1 (;@5;)
                br 4 (;@2;)
              end
              local.get 6
              i32.const 0
              i32.store offset=28
              local.get 2
              i32.const 2
              i32.lt_s
              if  ;; label = @6
                local.get 7
                local.set 10
                br 1 (;@5;)
              end
              local.get 7
              local.set 10
              local.get 0
              local.get 6
              i32.const 28
              i32.add
              local.get 3
              i64.load offset=8
              local.get 7
              local.get 7
              call $via_QTS_Dump_90
              br_if 4 (;@1;)
            end
            block  ;; label = @5
              local.get 4
              i32.const -1
              i32.ne
              local.get 8
              i32.load offset=40
              local.tee 2
              local.get 7
              i32.ge_u
              i32.or
              br_if 0 (;@5;)
              local.get 3
              i64.load32_u offset=4
              i64.const 32
              i64.shl
              i64.const 12884901888
              i64.ne
              br_if 0 (;@5;)
              i32.const 0
              local.set 5
              local.get 6
              i32.load offset=28
              local.get 7
              i32.lt_s
              br_if 2 (;@3;)
            end
            block  ;; label = @5
              local.get 7
              local.get 2
              local.get 2
              local.get 7
              i32.gt_s
              select
              local.tee 11
              i32.eqz
              br_if 0 (;@5;)
              local.get 6
              i64.const 0
              i64.store offset=16
              local.get 6
              i32.load offset=28
              local.set 12
              block (result i32)  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block (result i32)  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          i32.const 8
                          local.get 3
                          i64.load
                          local.tee 1
                          i64.const 32
                          i64.shr_u
                          i32.wrap_i64
                          local.tee 2
                          local.get 2
                          i32.const 8
                          i32.sub
                          i32.const -17
                          i32.lt_u
                          select
                          local.tee 2
                          i32.const 7
                          i32.sub
                          br_table 3 (;@8;) 1 (;@10;) 0 (;@11;)
                        end
                        local.get 2
                        i32.const -9
                        i32.eq
                        br_if 2 (;@8;)
                        local.get 2
                        br_if 5 (;@5;)
                        local.get 6
                        local.get 1
                        i64.extend32_s
                        local.tee 1
                        i64.store offset=16
                        local.get 1
                        f64.convert_i64_s
                        local.set 13
                        i32.const 0
                        br 1 (;@9;)
                      end
                      local.get 1
                      i64.const 9221120279990763520
                      i64.add
                      f64.reinterpret_i64
                      local.tee 13
                      f64.const -0x1p+63 (;=-9.22337e+18;)
                      f64.ge
                      i32.eqz
                      local.get 13
                      f64.const 0x1p+63 (;=9.22337e+18;)
                      f64.lt
                      i32.eqz
                      i32.or
                      br_if 2 (;@7;)
                      local.get 6
                      local.get 13
                      i64.trunc_sat_f64_s
                      i64.store offset=16
                      local.get 13
                      local.get 13
                      f64.trunc
                      f64.ne
                    end
                    local.set 3
                    i32.const 1
                    br 2 (;@6;)
                  end
                  local.get 1
                  i32.wrap_i64
                  local.set 5
                  local.get 2
                  i32.const 7
                  i32.eq
                  if  ;; label = @8
                    local.get 6
                    local.get 5
                    i32.store offset=8
                    local.get 6
                    i64.const 4294967296
                    i64.store align=4
                    local.get 6
                    local.set 5
                  end
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 8
                        i32.load16_u offset=6
                        i32.const 28
                        i32.sub
                        br_table 1 (;@9;) 0 (;@10;) 5 (;@5;)
                      end
                      local.get 5
                      i32.const 4
                      i32.add
                      local.get 5
                      i32.load offset=4
                      local.tee 2
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      i32.const 0
                      i32.lt_s
                      br_if 4 (;@5;)
                      local.get 2
                      i32.const 3
                      i32.lt_u
                      br_if 1 (;@8;)
                      local.get 2
                      i32.const 3
                      i32.ne
                      br_if 4 (;@5;)
                      local.get 5
                      i32.load offset=16
                      br_if 4 (;@5;)
                      br 1 (;@8;)
                    end
                    local.get 5
                    i32.load offset=4
                    i32.const 2
                    i32.gt_u
                    br_if 3 (;@5;)
                  end
                  local.get 0
                  local.get 6
                  i32.const 16
                  i32.add
                  local.get 1
                  call $fn_483
                  br_if 6 (;@1;)
                  i32.const 1
                  local.set 3
                  i32.const 0
                  br 1 (;@6;)
                end
                i32.const 1
                local.set 3
                i32.const 1
              end
              local.set 7
              local.get 12
              local.get 11
              local.get 4
              i32.const 1
              i32.eq
              i32.sub
              local.tee 0
              local.get 0
              local.get 12
              i32.gt_s
              select
              local.set 0
              local.get 10
              local.get 11
              local.get 10
              local.get 11
              i32.lt_s
              select
              local.set 2
              i32.const -1
              local.set 5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          local.get 8
                                          i32.load16_u offset=6
                                          i32.const 21
                                          i32.sub
                                          br_table 1 (;@18;) 0 (;@19;) 1 (;@18;) 3 (;@16;) 4 (;@15;) 6 (;@13;) 7 (;@12;) 12 (;@7;) 12 (;@7;) 9 (;@10;) 10 (;@9;) 11 (;@8;) 15 (;@4;)
                                        end
                                        local.get 3
                                        br_if 13 (;@5;)
                                        local.get 6
                                        i64.load offset=16
                                        local.tee 14
                                        i64.const 128
                                        i64.add
                                        i64.const 256
                                        i64.ge_u
                                        br_if 13 (;@5;)
                                        br 1 (;@17;)
                                      end
                                      local.get 3
                                      local.get 6
                                      i64.load offset=16
                                      local.tee 14
                                      i64.const 255
                                      i64.gt_u
                                      i32.or
                                      br_if 12 (;@5;)
                                    end
                                    local.get 14
                                    i32.wrap_i64
                                    local.set 7
                                    local.get 8
                                    i32.load offset=36
                                    local.set 3
                                    local.get 4
                                    i32.const 1
                                    i32.eq
                                    if  ;; label = @17
                                      local.get 7
                                      i32.const 65535
                                      i32.and
                                      local.set 5
                                      loop  ;; label = @18
                                        local.get 0
                                        local.get 2
                                        i32.eq
                                        br_if 13 (;@5;)
                                        local.get 5
                                        local.get 0
                                        local.get 3
                                        i32.add
                                        i32.load8_u
                                        i32.eq
                                        br_if 12 (;@6;)
                                        local.get 0
                                        local.get 9
                                        i32.add
                                        local.set 0
                                        br 0 (;@18;)
                                      end
                                      unreachable
                                    end
                                    local.get 3
                                    i32.eqz
                                    br_if 11 (;@5;)
                                    local.get 0
                                    local.get 3
                                    i32.add
                                    local.get 7
                                    i32.const 65535
                                    i32.and
                                    local.get 11
                                    local.get 0
                                    i32.sub
                                    call $fn_238
                                    local.tee 0
                                    i32.eqz
                                    br_if 12 (;@4;)
                                    local.get 0
                                    local.get 3
                                    i32.sub
                                    local.set 5
                                    br 12 (;@4;)
                                  end
                                  local.get 3
                                  br_if 10 (;@5;)
                                  local.get 6
                                  i64.load offset=16
                                  local.tee 14
                                  i64.const 32768
                                  i64.add
                                  i64.const 65536
                                  i64.ge_u
                                  br_if 10 (;@5;)
                                  br 1 (;@14;)
                                end
                                local.get 3
                                local.get 6
                                i64.load offset=16
                                local.tee 14
                                i64.const 65535
                                i64.gt_u
                                i32.or
                                br_if 9 (;@5;)
                              end
                              local.get 8
                              i32.load offset=36
                              local.set 3
                              local.get 14
                              i32.wrap_i64
                              i32.const 65535
                              i32.and
                              local.set 5
                              loop  ;; label = @14
                                local.get 0
                                local.get 2
                                i32.eq
                                br_if 9 (;@5;)
                                local.get 3
                                local.get 0
                                i32.const 1
                                i32.shl
                                i32.add
                                i32.load16_u
                                local.get 5
                                i32.eq
                                br_if 8 (;@6;)
                                local.get 0
                                local.get 9
                                i32.add
                                local.set 0
                                br 0 (;@14;)
                              end
                              unreachable
                            end
                            local.get 3
                            br_if 7 (;@5;)
                            local.get 6
                            i64.load offset=16
                            local.tee 14
                            i64.const 2147483648
                            i64.add
                            i64.const 4294967296
                            i64.ge_u
                            br_if 7 (;@5;)
                            br 1 (;@11;)
                          end
                          local.get 3
                          local.get 6
                          i64.load offset=16
                          local.tee 14
                          i64.const 4294967295
                          i64.gt_u
                          i32.or
                          br_if 6 (;@5;)
                        end
                        local.get 14
                        i32.wrap_i64
                        local.set 3
                        local.get 8
                        i32.load offset=36
                        local.set 5
                        loop  ;; label = @11
                          local.get 0
                          local.get 2
                          i32.eq
                          br_if 6 (;@5;)
                          local.get 5
                          local.get 0
                          i32.const 2
                          i32.shl
                          i32.add
                          i32.load
                          local.get 3
                          i32.eq
                          br_if 5 (;@6;)
                          local.get 0
                          local.get 9
                          i32.add
                          local.set 0
                          br 0 (;@11;)
                        end
                        unreachable
                      end
                      local.get 7
                      i32.eqz
                      br_if 4 (;@5;)
                      local.get 13
                      i64.reinterpret_f64
                      i64.const 9223372036854775807
                      i64.and
                      i64.const 9218868437227405313
                      i64.ge_u
                      if  ;; label = @10
                        local.get 4
                        i32.const -1
                        i32.ne
                        br_if 8 (;@2;)
                        local.get 8
                        i32.load offset=36
                        local.set 3
                        loop  ;; label = @11
                          local.get 0
                          local.get 2
                          i32.eq
                          br_if 6 (;@5;)
                          local.get 3
                          local.get 0
                          i32.const 1
                          i32.shl
                          i32.add
                          i32.load16_u
                          i32.const 32767
                          i32.and
                          i32.const 31744
                          i32.gt_u
                          br_if 5 (;@6;)
                          local.get 0
                          local.get 9
                          i32.add
                          local.set 0
                          br 0 (;@11;)
                        end
                        unreachable
                      end
                      local.get 13
                      f64.const 0x0p+0 (;=0;)
                      f64.eq
                      if  ;; label = @10
                        local.get 8
                        i32.load offset=36
                        local.set 3
                        loop  ;; label = @11
                          local.get 0
                          local.get 2
                          i32.eq
                          br_if 6 (;@5;)
                          local.get 3
                          local.get 0
                          i32.const 1
                          i32.shl
                          i32.add
                          i32.load16_u
                          i32.const 32767
                          i32.and
                          i32.eqz
                          br_if 5 (;@6;)
                          local.get 0
                          local.get 9
                          i32.add
                          local.set 0
                          br 0 (;@11;)
                        end
                        unreachable
                      end
                      local.get 13
                      call $fn_330
                      local.tee 3
                      call $fn_245
                      local.get 13
                      f64.ne
                      br_if 4 (;@5;)
                      local.get 8
                      i32.load offset=36
                      local.set 5
                      loop  ;; label = @10
                        local.get 0
                        local.get 2
                        i32.eq
                        br_if 5 (;@5;)
                        local.get 5
                        local.get 0
                        i32.const 1
                        i32.shl
                        i32.add
                        i32.load16_u
                        local.get 3
                        i32.eq
                        br_if 4 (;@6;)
                        local.get 0
                        local.get 9
                        i32.add
                        local.set 0
                        br 0 (;@10;)
                      end
                      unreachable
                    end
                    local.get 7
                    i32.eqz
                    br_if 3 (;@5;)
                    local.get 13
                    i64.reinterpret_f64
                    i64.const 9223372036854775807
                    i64.and
                    i64.const 9218868437227405313
                    i64.ge_u
                    if  ;; label = @9
                      local.get 4
                      i32.const -1
                      i32.ne
                      br_if 7 (;@2;)
                      local.get 8
                      i32.load offset=36
                      local.set 3
                      loop  ;; label = @10
                        local.get 0
                        local.get 2
                        i32.eq
                        br_if 5 (;@5;)
                        local.get 3
                        local.get 0
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.load
                        i32.const 2147483647
                        i32.and
                        i32.const 2139095040
                        i32.gt_u
                        br_if 4 (;@6;)
                        local.get 0
                        local.get 9
                        i32.add
                        local.set 0
                        br 0 (;@10;)
                      end
                      unreachable
                    end
                    local.get 13
                    local.get 13
                    f32.demote_f64
                    local.tee 15
                    f64.promote_f32
                    f64.ne
                    br_if 3 (;@5;)
                    local.get 8
                    i32.load offset=36
                    local.set 3
                    loop  ;; label = @9
                      local.get 0
                      local.get 2
                      i32.eq
                      br_if 4 (;@5;)
                      local.get 3
                      local.get 0
                      i32.const 2
                      i32.shl
                      i32.add
                      f32.load
                      local.get 15
                      f32.eq
                      br_if 3 (;@6;)
                      local.get 0
                      local.get 9
                      i32.add
                      local.set 0
                      br 0 (;@9;)
                    end
                    unreachable
                  end
                  local.get 7
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 8
                  i32.load offset=36
                  local.set 3
                  local.get 13
                  i64.reinterpret_f64
                  i64.const 9223372036854775807
                  i64.and
                  i64.const 9218868437227405313
                  i64.lt_u
                  if  ;; label = @8
                    loop  ;; label = @9
                      local.get 0
                      local.get 2
                      i32.eq
                      br_if 4 (;@5;)
                      local.get 3
                      local.get 0
                      i32.const 3
                      i32.shl
                      i32.add
                      f64.load
                      local.get 13
                      f64.eq
                      br_if 3 (;@6;)
                      local.get 0
                      local.get 9
                      i32.add
                      local.set 0
                      br 0 (;@9;)
                    end
                    unreachable
                  end
                  local.get 4
                  i32.const -1
                  i32.ne
                  br_if 5 (;@2;)
                  loop  ;; label = @8
                    local.get 0
                    local.get 2
                    i32.eq
                    br_if 3 (;@5;)
                    local.get 3
                    local.get 0
                    i32.const 3
                    i32.shl
                    i32.add
                    i64.load
                    i64.const 9223372036854775807
                    i64.and
                    i64.const 9218868437227405312
                    i64.gt_u
                    br_if 2 (;@6;)
                    local.get 0
                    local.get 9
                    i32.add
                    local.set 0
                    br 0 (;@8;)
                  end
                  unreachable
                end
                local.get 7
                br_if 1 (;@5;)
                local.get 8
                i32.load offset=36
                local.set 3
                local.get 6
                i64.load offset=16
                local.set 1
                loop  ;; label = @7
                  local.get 0
                  local.get 2
                  i32.eq
                  br_if 2 (;@5;)
                  local.get 3
                  local.get 0
                  i32.const 3
                  i32.shl
                  i32.add
                  i64.load
                  local.get 1
                  i64.eq
                  br_if 1 (;@6;)
                  local.get 0
                  local.get 9
                  i32.add
                  local.set 0
                  br 0 (;@7;)
                end
                unreachable
              end
              local.get 0
              local.set 5
              br 1 (;@4;)
            end
            i32.const -1
            local.set 5
          end
          local.get 4
          i32.const -1
          i32.ne
          br_if 1 (;@2;)
        end
        local.get 5
        i32.const 0
        i32.ge_s
        i64.extend_i32_u
        i64.const 4294967296
        i64.or
        local.set 14
        br 1 (;@1;)
      end
      local.get 5
      i64.extend_i32_u
      local.set 14
    end
    local.get 6
    i32.const 32
    i32.add
    global.set 0
    local.get 14)
  ;; Function 954
  ;; Initial table slot: 432
  (func $fn_954 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i64 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    i64.const 25769803776
    local.set 11
    block  ;; label = @1
      local.get 0
      local.get 1
      call $fn_91
      local.tee 10
      i32.eqz
      br_if 0 (;@1;)
      local.get 10
      call $via_QTS_bjson_decode_93
      if  ;; label = @2
        local.get 0
        call $via_QTS_bjson_decode_147
        br 1 (;@1;)
      end
      local.get 10
      i32.load offset=40
      local.set 8
      i32.const 44
      local.set 6
      block  ;; label = @2
        local.get 2
        i32.const 0
        i32.le_s
        local.get 4
        i32.or
        i32.eqz
        if  ;; label = @3
          i64.const 12884901888
          local.set 12
          local.get 8
          local.tee 2
          local.set 9
          local.get 3
          i64.load
          local.tee 13
          i64.const -4294967296
          i64.and
          i64.const 12884901888
          i64.eq
          br_if 1 (;@2;)
          local.get 0
          local.get 13
          call $fn_40
          local.tee 12
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 2 (;@1;)
          i32.const -1
          local.set 6
          local.get 12
          i32.wrap_i64
          local.tee 7
          i32.load offset=4
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 7
            i32.load8_u offset=16
            local.set 6
          end
          local.get 8
          local.get 10
          i32.load offset=40
          local.tee 9
          local.get 8
          local.get 9
          i32.lt_s
          select
          local.set 2
          br 1 (;@2;)
        end
        i64.const 12884901888
        local.set 12
        local.get 8
        local.tee 2
        local.set 9
      end
      local.get 0
      local.get 5
      i32.const 8
      i32.add
      i32.const 0
      call $fn_67
      drop
      local.get 2
      i32.const 0
      local.get 2
      i32.const 0
      i32.gt_s
      select
      local.set 3
      i32.const 0
      local.set 2
      block  ;; label = @2
        loop  ;; label = @3
          local.get 2
          local.get 3
          i32.ne
          if  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 6
              i32.const 0
              i32.ge_s
              if  ;; label = @6
                local.get 5
                i32.const 8
                i32.add
                local.get 6
                call $fn_53
                i32.eqz
                br_if 1 (;@5;)
                br 4 (;@2;)
              end
              local.get 5
              i32.const 8
              i32.add
              local.get 7
              i32.const 0
              local.get 7
              i32.load offset=4
              i32.const 2147483647
              i32.and
              call $fn_76
              br_if 3 (;@2;)
            end
            local.get 0
            local.get 1
            local.get 2
            call $fn_163
            local.tee 11
            i64.const -4294967296
            i64.and
            local.tee 13
            i64.const 8589934592
            i64.eq
            local.get 13
            i64.const 12884901888
            i64.eq
            i32.or
            i32.eqz
            if  ;; label = @5
              local.get 13
              i64.const 25769803776
              i64.eq
              br_if 3 (;@2;)
              local.get 5
              i32.const 8
              i32.add
              local.get 4
              if (result i64)  ;; label = @6
                local.get 0
                local.get 11
                call $fn_667
              else
                local.get 11
              end
              call $via_QTS_Dump_173
              br_if 3 (;@2;)
            end
            local.get 2
            i32.const 1
            i32.add
            local.set 2
            br 1 (;@3;)
          end
        end
        i32.const 1
        local.get 9
        local.get 9
        i32.const 1
        i32.le_s
        select
        local.set 2
        local.get 6
        i32.const 0
        i32.lt_s
        local.set 3
        loop  ;; label = @3
          local.get 2
          local.get 8
          i32.lt_s
          if  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.eqz
              if  ;; label = @6
                local.get 5
                i32.const 8
                i32.add
                local.get 6
                call $fn_53
                br_if 4 (;@2;)
                br 1 (;@5;)
              end
              local.get 5
              i32.const 8
              i32.add
              local.get 7
              i32.const 0
              local.get 7
              i32.load offset=4
              i32.const 2147483647
              i32.and
              call $fn_76
              br_if 3 (;@2;)
            end
            local.get 2
            i32.const 1
            i32.add
            local.set 2
            br 1 (;@3;)
          end
        end
        local.get 0
        local.get 12
        call $fn_19
        local.get 5
        i32.const 8
        i32.add
        call $fn_60
        local.set 11
        br 1 (;@1;)
      end
      local.get 5
      i32.load offset=8
      i32.load offset=16
      local.tee 2
      i32.const 16
      i32.add
      local.get 5
      i32.load offset=12
      local.get 2
      i32.load offset=4
      call_indirect (type 0)
      local.get 0
      local.get 12
      call $fn_19
      i64.const 25769803776
      local.set 11
    end
    local.get 5
    i32.const 32
    i32.add
    global.set 0
    local.get 11)
  ;; Function 955
  ;; Initial table slot: 431
  (func $fn_955 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64)
    local.get 0
    local.get 1
    call $fn_91
    local.tee 2
    i32.eqz
    if  ;; label = @1
      i64.const 25769803776
      return
    end
    i64.const 25769803776
    local.set 4
    local.get 0
    i64.const 12884901888
    local.get 1
    local.get 2
    i32.load16_u offset=6
    local.get 2
    i32.load offset=40
    call $via_QTS_bjson_decode_388
    local.tee 1
    i64.const -4294967296
    i64.and
    i64.const 25769803776
    i64.ne
    if  ;; label = @1
      local.get 0
      local.get 1
      local.get 0
      local.get 3
      call $fn_634
      local.set 4
      local.get 0
      local.get 1
      call $fn_19
    end
    local.get 4)
  ;; Function 956
  ;; Initial table slot: 78
  (func $fn_956 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i64 f64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 2
      i32.load offset=4
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load
        local.tee 5
        local.get 2
        i32.load offset=8
        local.tee 6
        i32.load offset=40
        local.tee 0
        i32.lt_u
        if  ;; label = @3
          local.get 1
          i32.load
          local.tee 1
          local.get 0
          i32.lt_u
          br_if 1 (;@2;)
        end
        local.get 2
        i32.const 2
        i32.store offset=4
        br 1 (;@1;)
      end
      local.get 3
      local.get 2
      i32.load
      local.tee 0
      local.get 6
      i32.load offset=36
      local.get 2
      i32.load offset=28
      local.get 5
      i32.mul
      i32.add
      local.get 2
      i32.load offset=24
      call_indirect (type 13)
      i64.store offset=16
      local.get 3
      local.get 0
      local.get 6
      i32.load offset=36
      local.get 2
      i32.load offset=28
      local.get 1
      i32.mul
      i32.add
      local.get 2
      i32.load offset=24
      call_indirect (type 13)
      i64.store offset=24
      block  ;; label = @2
        local.get 0
        local.get 2
        i64.load offset=16
        i64.const 12884901888
        i32.const 2
        local.get 3
        i32.const 16
        i32.add
        call $fn_28
        local.tee 7
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        if  ;; label = @3
          local.get 2
          i32.const 1
          i32.store offset=4
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 7
          i64.const 4294967295
          i64.le_u
          if (result i32)  ;; label = @4
            local.get 7
            i32.wrap_i64
            i32.const 31
            i32.shr_s
            local.get 7
            i64.const 0
            i64.ne
            i32.or
          else
            local.get 0
            local.get 3
            i32.const 8
            i32.add
            local.get 7
            call $fn_104
            i32.const 0
            i32.lt_s
            br_if 1 (;@3;)
            local.get 3
            f64.load offset=8
            local.tee 8
            f64.const 0x0p+0 (;=0;)
            f64.gt
            local.get 8
            f64.const 0x0p+0 (;=0;)
            f64.lt
            i32.sub
          end
          local.tee 4
          br_if 1 (;@2;)
          local.get 1
          local.get 5
          i32.lt_u
          local.get 1
          local.get 5
          i32.gt_u
          i32.sub
          local.set 4
          br 1 (;@2;)
        end
        local.get 2
        i32.const 1
        i32.store offset=4
      end
      local.get 0
      local.get 3
      i64.load offset=16
      call $fn_19
      local.get 0
      local.get 3
      i64.load offset=24
      call $fn_19
    end
    local.get 3
    i32.const 32
    i32.add
    global.set 0
    local.get 4)
  ;; Function 957
  ;; Initial table slot: 429
  (func $fn_957 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    i64.const 25769803776
    local.set 10
    block  ;; label = @1
      local.get 0
      local.get 1
      call $fn_91
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      i32.const 12
      i32.add
      local.get 3
      i64.load
      local.get 4
      i32.load offset=40
      local.tee 5
      local.get 5
      call $via_QTS_Dump_90
      br_if 0 (;@1;)
      local.get 4
      i32.load offset=32
      local.tee 6
      i32.load offset=16
      local.set 7
      local.get 4
      i32.load16_u offset=6
      local.get 2
      local.get 5
      i32.store offset=8
      i32.const 25639
      i32.add
      i32.load8_u
      local.set 8
      local.get 2
      i32.load offset=12
      local.set 4
      block (result i32)  ;; label = @2
        local.get 3
        i64.load offset=8
        local.tee 9
        i64.const -4294967296
        i64.and
        i64.const 12884901888
        i64.eq
        if  ;; label = @3
          i32.const 3
          i32.const 4
          local.get 6
          i32.load offset=24
          select
          br 1 (;@2;)
        end
        local.get 0
        local.get 2
        i32.const 8
        i32.add
        local.get 9
        local.get 5
        local.get 5
        call $via_QTS_Dump_90
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=8
        local.set 5
        i32.const 4
      end
      local.set 3
      local.get 0
      local.get 1
      call $fn_637
      local.tee 9
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      local.get 2
      local.get 9
      i64.store offset=24
      local.get 2
      local.get 1
      i64.store offset=16
      local.get 2
      local.get 4
      local.get 8
      i32.shl
      local.get 7
      i32.add
      i64.extend_i32_u
      i64.store offset=32
      local.get 2
      local.get 5
      local.get 4
      i32.sub
      local.tee 5
      i32.const 0
      local.get 5
      i32.const 0
      i32.gt_s
      select
      i64.extend_i32_u
      i64.store offset=40
      local.get 0
      local.get 3
      local.get 2
      i32.const 16
      i32.add
      call $fn_391
      local.set 10
      local.get 0
      local.get 9
      call $fn_19
    end
    local.get 2
    i32.const 48
    i32.add
    global.set 0
    local.get 10)
  ;; Function 958
  ;; Initial table slot: 428
  (func $fn_958 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i64 i64 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    i64.const 12884901888
    local.set 9
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.get 1
          call $fn_91
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          call $via_QTS_bjson_decode_93
          if  ;; label = @4
            local.get 0
            call $via_QTS_bjson_decode_147
            br 2 (;@2;)
          end
          local.get 0
          local.get 2
          i32.const 12
          i32.add
          local.get 3
          i64.load
          local.get 4
          i32.load offset=40
          local.tee 5
          local.get 5
          call $via_QTS_Dump_90
          br_if 0 (;@3;)
          local.get 2
          local.get 5
          i32.store offset=8
          local.get 3
          i64.load offset=8
          local.tee 10
          i64.const -4294967296
          i64.and
          i64.const 12884901888
          i64.ne
          if  ;; label = @4
            local.get 0
            local.get 2
            i32.const 8
            i32.add
            local.get 10
            local.get 5
            local.get 5
            call $via_QTS_Dump_90
            br_if 1 (;@3;)
            local.get 2
            i32.load offset=8
            local.set 5
          end
          local.get 4
          i32.load16_u offset=6
          local.get 2
          local.get 1
          i64.store offset=16
          local.get 2
          local.get 5
          local.get 2
          i32.load offset=12
          local.tee 3
          i32.sub
          local.tee 5
          i32.const 0
          local.get 5
          i32.const 0
          i32.gt_s
          select
          local.tee 6
          i64.extend_i32_u
          i64.store offset=24
          local.get 0
          i32.const 2
          local.get 2
          i32.const 16
          i32.add
          call $fn_391
          local.tee 9
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 0 (;@3;)
          local.get 5
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          i32.const 25639
          i32.add
          i32.load8_u
          local.set 7
          local.get 0
          local.get 1
          call $fn_482
          br_if 0 (;@3;)
          local.get 0
          local.get 9
          call $fn_482
          br_if 0 (;@3;)
          local.get 0
          local.get 9
          call $fn_91
          local.set 5
          local.get 6
          local.get 4
          i32.load offset=40
          local.get 3
          i32.sub
          local.tee 8
          i32.const 0
          local.get 8
          i32.const 0
          i32.gt_s
          select
          local.tee 8
          local.get 6
          local.get 8
          i32.lt_u
          select
          local.set 6
          block  ;; label = @4
            local.get 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            i32.load16_u offset=6
            local.get 5
            i32.load16_u offset=6
            i32.ne
            br_if 0 (;@4;)
            local.get 4
            i32.load offset=36
            local.get 3
            local.get 7
            i32.shl
            i32.add
            local.tee 4
            local.get 5
            i32.load offset=36
            local.tee 3
            local.get 6
            local.get 7
            i32.shl
            local.tee 0
            i32.add
            i32.ge_u
            local.get 3
            local.get 0
            local.get 4
            i32.add
            i32.ge_u
            i32.or
            i32.eqz
            if  ;; label = @5
              loop  ;; label = @6
                local.get 0
                i32.eqz
                br_if 5 (;@1;)
                local.get 3
                local.get 4
                i32.load8_u
                i32.store8
                local.get 3
                i32.const 1
                i32.add
                local.set 3
                local.get 4
                i32.const 1
                i32.add
                local.set 4
                local.get 0
                i32.const 1
                i32.sub
                local.set 0
                br 0 (;@6;)
              end
              unreachable
            end
            local.get 0
            i32.eqz
            br_if 3 (;@1;)
            local.get 3
            local.get 4
            local.get 0
            memory.copy
            br 3 (;@1;)
          end
          local.get 6
          i64.extend_i32_u
          local.set 11
          i64.const 0
          local.set 10
          loop  ;; label = @4
            local.get 10
            local.get 11
            i64.eq
            br_if 3 (;@1;)
            local.get 0
            local.get 1
            local.get 3
            local.get 10
            i32.wrap_i64
            i32.add
            i64.extend_i32_u
            call $fn_80
            local.tee 12
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 1 (;@3;)
            local.get 0
            local.get 9
            local.get 10
            local.get 12
            i32.const 16384
            call $fn_248
            local.get 10
            i64.const 1
            i64.add
            local.set 10
            i32.const 0
            i32.ge_s
            br_if 0 (;@4;)
          end
        end
        local.get 0
        local.get 9
        call $fn_19
      end
      i64.const 25769803776
      local.set 9
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0
    local.get 9)
  ;; Function 959
  ;; Initial table slot: 427
  (func $fn_959 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64)
    local.get 0
    local.get 1
    call $fn_91
    local.tee 2
    i32.eqz
    if  ;; label = @1
      i64.const 25769803776
      return
    end
    i64.const 25769803776
    local.set 4
    local.get 0
    i64.const 12884901888
    local.get 1
    local.get 2
    i32.load16_u offset=6
    local.get 2
    i32.load offset=40
    call $via_QTS_bjson_decode_388
    local.tee 1
    i64.const -4294967296
    i64.and
    i64.const 25769803776
    i64.ne
    if  ;; label = @1
      local.get 0
      local.get 1
      local.get 0
      local.get 0
      call $fn_635
      local.set 4
      local.get 0
      local.get 1
      call $fn_19
    end
    local.get 4)
  ;; Function 960
  ;; Initial table slot: 425
  (func $fn_960 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i64 i64 i64 i64 i64 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 10
    global.set 0
    i64.const 12884901888
    local.set 5
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.get 1
        call $fn_272
        local.tee 11
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        local.get 0
        local.get 3
        i64.load
        local.tee 8
        call $fn_79
        br_if 0 (;@2;)
        i64.const 12884901888
        local.set 6
        local.get 2
        i32.const 2
        i32.ge_s
        if  ;; label = @3
          local.get 3
          i64.load offset=8
          local.set 6
        end
        local.get 11
        i32.const 1
        i32.sub
        i32.const 0
        local.get 4
        i32.const -2
        i32.and
        i32.const 2
        i32.eq
        local.tee 2
        select
        local.set 3
        i32.const -1
        i32.const 1
        local.get 2
        select
        local.set 12
        i32.const -1
        local.get 11
        local.get 2
        select
        local.set 2
        loop  ;; label = @3
          local.get 2
          local.get 3
          i32.ne
          if  ;; label = @4
            local.get 0
            local.get 1
            local.get 3
            i64.extend_i32_u
            local.tee 7
            call $fn_80
            local.tee 5
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 2 (;@2;)
            local.get 10
            local.get 1
            i64.store offset=16
            local.get 10
            local.get 7
            i64.store offset=8
            local.get 10
            local.get 5
            i64.store
            local.get 0
            local.get 8
            local.get 6
            i32.const 3
            local.get 10
            call $fn_28
            local.tee 9
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 2 (;@2;)
            local.get 0
            local.get 9
            call $fn_45
            if  ;; label = @5
              block  ;; label = @6
                local.get 4
                i32.const 1
                i32.sub
                br_table 0 (;@6;) 5 (;@1;) 0 (;@6;) 5 (;@1;)
              end
              local.get 0
              local.get 5
              call $fn_19
              local.get 7
              local.set 5
              br 4 (;@1;)
            else
              local.get 0
              local.get 5
              call $fn_19
              local.get 3
              local.get 12
              i32.add
              local.set 3
              br 2 (;@3;)
            end
            unreachable
          end
        end
        i64.const 12884901888
        i64.const 4294967295
        local.get 4
        i32.const 1
        i32.sub
        i32.const -3
        i32.and
        select
        local.set 5
        br 1 (;@1;)
      end
      local.get 0
      local.get 5
      call $fn_19
      i64.const 25769803776
      local.set 5
    end
    local.get 10
    i32.const 32
    i32.add
    global.set 0
    local.get 5)
  ;; Function 961
  ;; Initial table slot: 424
  (func $fn_961 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    i64.const 25769803776
    local.set 8
    block  ;; label = @1
      local.get 0
      local.get 1
      call $fn_91
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 5
        call $via_QTS_bjson_decode_93
        br_if 0 (;@2;)
        local.get 5
        i32.load offset=40
        local.set 6
        block  ;; label = @3
          local.get 5
          i32.load16_u offset=6
          local.tee 7
          i32.const 21
          i32.eq
          if  ;; label = @4
            local.get 3
            i64.load
            local.tee 9
            i64.const -38654705664
            i64.ge_u
            if  ;; label = @5
              local.get 9
              i32.wrap_i64
              local.tee 7
              local.get 7
              i32.load
              i32.const 1
              i32.add
              i32.store
            end
            local.get 0
            local.get 4
            i32.const 8
            i32.add
            local.get 9
            call $fn_718
            br_if 3 (;@1;)
            local.get 4
            local.get 4
            i64.load32_s offset=8
            i64.store offset=16
            br 1 (;@3;)
          end
          local.get 7
          i32.const 27
          i32.le_u
          if  ;; label = @4
            local.get 0
            local.get 4
            i32.const 8
            i32.add
            local.get 3
            i64.load
            call $fn_128
            br_if 3 (;@1;)
            local.get 4
            local.get 4
            i64.load32_u offset=8
            i64.store offset=16
            br 1 (;@3;)
          end
          local.get 7
          i32.const 29
          i32.le_u
          if  ;; label = @4
            local.get 0
            local.get 4
            i32.const 16
            i32.add
            local.get 3
            i64.load
            call $fn_483
            br_if 3 (;@1;)
            br 1 (;@3;)
          end
          local.get 0
          local.get 4
          i32.const 8
          i32.add
          local.get 3
          i64.load
          call $fn_72
          br_if 2 (;@1;)
          local.get 4
          block (result i64)  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 5
                  i32.load16_u offset=6
                  i32.const 30
                  i32.sub
                  br_table 0 (;@7;) 1 (;@6;) 2 (;@5;)
                end
                local.get 4
                f64.load offset=8
                call $fn_330
                i64.extend_i32_u
                br 2 (;@4;)
              end
              local.get 4
              f64.load offset=8
              f32.demote_f64
              i32.reinterpret_f32
              i64.extend_i32_u
              br 1 (;@4;)
            end
            local.get 4
            i64.load offset=8
          end
          i64.store offset=16
        end
        local.get 4
        i32.const 0
        i32.store offset=8
        block  ;; label = @3
          local.get 2
          i32.const 1
          i32.le_s
          if  ;; label = @4
            local.get 4
            local.get 6
            i32.store offset=28
            br 1 (;@3;)
          end
          local.get 0
          local.get 4
          i32.const 8
          i32.add
          local.get 3
          i64.load offset=8
          local.get 6
          local.get 6
          call $via_QTS_Dump_90
          br_if 2 (;@1;)
          local.get 4
          local.get 6
          i32.store offset=28
          local.get 2
          i32.const 2
          i32.eq
          br_if 0 (;@3;)
          local.get 3
          i64.load offset=16
          local.tee 9
          i64.const -4294967296
          i64.and
          i64.const 12884901888
          i64.eq
          br_if 0 (;@3;)
          local.get 0
          local.get 4
          i32.const 28
          i32.add
          local.get 9
          local.get 6
          local.get 6
          call $via_QTS_Dump_90
          br_if 2 (;@1;)
        end
        local.get 5
        call $via_QTS_bjson_decode_93
        br_if 0 (;@2;)
        local.get 4
        i32.load offset=28
        local.tee 0
        local.get 5
        i32.load offset=40
        local.tee 2
        local.get 0
        local.get 2
        i32.lt_s
        select
        local.set 2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 5
                    i32.load16_u offset=6
                    i32.const 25639
                    i32.add
                    i32.load8_u
                    br_table 0 (;@8;) 1 (;@7;) 2 (;@6;) 3 (;@5;) 4 (;@4;)
                  end
                  local.get 2
                  local.get 4
                  i32.load offset=8
                  local.tee 0
                  i32.le_s
                  br_if 4 (;@3;)
                  local.get 2
                  local.get 0
                  i32.sub
                  local.tee 2
                  i32.eqz
                  br_if 4 (;@3;)
                  local.get 5
                  i32.load offset=36
                  local.get 0
                  i32.add
                  local.get 4
                  i32.load8_u offset=16
                  local.get 2
                  memory.fill
                  br 4 (;@3;)
                end
                local.get 4
                i32.load offset=8
                local.tee 0
                local.get 2
                local.get 0
                local.get 2
                i32.gt_s
                select
                local.set 2
                local.get 4
                i32.load16_u offset=16
                local.set 3
                loop  ;; label = @7
                  local.get 0
                  local.get 2
                  i32.eq
                  br_if 4 (;@3;)
                  local.get 5
                  i32.load offset=36
                  local.get 0
                  i32.const 1
                  i32.shl
                  i32.add
                  local.get 3
                  i32.store16
                  local.get 0
                  i32.const 1
                  i32.add
                  local.set 0
                  br 0 (;@7;)
                end
                unreachable
              end
              local.get 4
              i32.load offset=8
              local.tee 0
              local.get 2
              local.get 0
              local.get 2
              i32.gt_s
              select
              local.set 2
              local.get 4
              i32.load offset=16
              local.set 3
              loop  ;; label = @6
                local.get 0
                local.get 2
                i32.eq
                br_if 3 (;@3;)
                local.get 5
                i32.load offset=36
                local.get 0
                i32.const 2
                i32.shl
                i32.add
                local.get 3
                i32.store
                local.get 0
                i32.const 1
                i32.add
                local.set 0
                br 0 (;@6;)
              end
              unreachable
            end
            local.get 4
            i32.load offset=8
            local.tee 0
            local.get 2
            local.get 0
            local.get 2
            i32.gt_s
            select
            local.set 2
            local.get 4
            i64.load offset=16
            local.set 8
            loop  ;; label = @5
              local.get 0
              local.get 2
              i32.eq
              br_if 2 (;@3;)
              local.get 5
              i32.load offset=36
              local.get 0
              i32.const 3
              i32.shl
              i32.add
              local.get 8
              i64.store
              local.get 0
              i32.const 1
              i32.add
              local.set 0
              br 0 (;@5;)
            end
            unreachable
          end
          call $fn_46
          unreachable
        end
        local.get 1
        i64.const -38654705664
        i64.ge_u
        if  ;; label = @3
          local.get 1
          i32.wrap_i64
          local.tee 0
          local.get 0
          i32.load
          i32.const 1
          i32.add
          i32.store
        end
        local.get 1
        local.set 8
        br 1 (;@1;)
      end
      local.get 0
      call $via_QTS_bjson_decode_147
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0
    local.get 8)
  ;; Function 962
  ;; Initial table slot: 423
  (func $fn_962 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    i64.const 25769803776
    local.set 7
    block  ;; label = @1
      local.get 0
      local.get 1
      call $fn_91
      local.tee 6
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 6
        call $via_QTS_bjson_decode_93
        br_if 0 (;@2;)
        local.get 0
        local.get 5
        i32.const 12
        i32.add
        local.get 3
        i64.load
        local.get 6
        i32.load offset=40
        local.tee 4
        local.get 4
        call $via_QTS_Dump_90
        br_if 1 (;@1;)
        local.get 0
        local.get 5
        i32.const 8
        i32.add
        local.get 3
        i64.load offset=8
        local.get 4
        local.get 4
        call $via_QTS_Dump_90
        br_if 1 (;@1;)
        local.get 5
        local.get 4
        i32.store offset=4
        block  ;; label = @3
          local.get 2
          i32.const 3
          i32.lt_s
          br_if 0 (;@3;)
          local.get 3
          i64.load offset=16
          local.tee 8
          i64.const -4294967296
          i64.and
          i64.const 12884901888
          i64.eq
          br_if 0 (;@3;)
          local.get 0
          local.get 5
          i32.const 4
          i32.add
          local.get 8
          local.get 4
          local.get 4
          call $via_QTS_Dump_90
          br_if 2 (;@1;)
        end
        local.get 6
        call $via_QTS_bjson_decode_93
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 5
          i32.load offset=4
          local.get 5
          i32.load offset=8
          local.tee 0
          i32.sub
          local.tee 3
          local.get 4
          local.get 5
          i32.load offset=12
          local.tee 2
          i32.sub
          local.tee 4
          local.get 3
          local.get 4
          i32.lt_s
          select
          local.tee 3
          local.get 6
          i32.load offset=40
          local.get 2
          local.get 0
          local.get 0
          local.get 2
          i32.lt_s
          select
          i32.sub
          local.tee 4
          local.get 3
          local.get 4
          i32.lt_s
          select
          local.tee 3
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 3
          local.get 6
          i32.load16_u offset=6
          i32.const 25639
          i32.add
          i32.load8_u
          local.tee 3
          i32.shl
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          i32.load offset=36
          local.tee 6
          local.get 2
          local.get 3
          i32.shl
          i32.add
          local.get 6
          local.get 0
          local.get 3
          i32.shl
          i32.add
          local.get 4
          memory.copy
        end
        local.get 1
        i64.const -38654705664
        i64.ge_u
        if  ;; label = @3
          local.get 1
          i32.wrap_i64
          local.tee 0
          local.get 0
          i32.load
          i32.const 1
          i32.add
          i32.store
        end
        local.get 1
        local.set 7
        br 1 (;@1;)
      end
      local.get 0
      call $via_QTS_bjson_decode_147
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 7)
  ;; Function 963
  ;; Initial table slot: 422
  (func $fn_963 (type 7) (param i32 i64) (result i64)
    (local i64 i32)
    i64.const 12884901888
    local.set 2
    block  ;; label = @1
      local.get 1
      i64.const -4294967296
      i64.lt_u
      br_if 0 (;@1;)
      local.get 1
      i32.wrap_i64
      i32.load16_u offset=6
      local.tee 3
      i32.const 21
      i32.sub
      i32.const 65535
      i32.and
      i32.const 11
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load offset=16
      i32.load offset=68
      local.get 3
      i32.const 24
      i32.mul
      i32.add
      i32.load offset=4
      call $fn_51
      local.set 2
    end
    local.get 2)
  ;; Function 964
  ;; Initial table slot: 421
  (func $fn_964 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i64)
    i64.const 25769803776
    local.set 5
    local.get 0
    local.get 1
    call $fn_482
    if (result i64)  ;; label = @1
      i64.const 25769803776
    else
      local.get 0
      local.get 1
      local.get 0
      local.get 0
      local.get 4
      call $fn_740
    end)
  ;; Function 965
  ;; Initial table slot: 420
  (func $fn_965 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64 i64 i64 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 9
    global.set 0
    i64.const 12884901888
    local.set 5
    i64.const 12884901888
    local.set 4
    local.get 2
    i32.const 2
    i32.ge_s
    if  ;; label = @1
      local.get 3
      i64.load offset=8
      local.set 4
    end
    local.get 3
    i64.load
    local.set 7
    i64.const 25769803776
    local.set 8
    block  ;; label = @1
      local.get 0
      local.get 1
      call $fn_91
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 9
      local.get 4
      call $via_QTS_bjson_decode_240
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 9
                i64.load
                local.tee 4
                i64.const 0
                i64.lt_s
                br_if 0 (;@6;)
                local.get 2
                call $via_QTS_bjson_decode_93
                br_if 4 (;@2;)
                local.get 2
                i64.load32_u offset=40
                local.set 6
                local.get 0
                local.get 7
                call $fn_38
                local.tee 5
                i64.const -4294967296
                i64.and
                i64.const 25769803776
                i64.eq
                br_if 3 (;@3;)
                local.get 5
                i32.wrap_i64
                local.tee 3
                i32.load16_u offset=6
                i32.const 21
                i32.sub
                i32.const 65535
                i32.and
                i32.const 11
                i32.le_u
                if  ;; label = @7
                  local.get 2
                  i32.load16_u offset=6
                  i32.const 25639
                  i32.add
                  i64.load8_u
                  local.set 7
                  local.get 3
                  i32.load offset=32
                  local.tee 10
                  i32.load offset=12
                  i32.load offset=32
                  local.set 11
                  local.get 2
                  i32.load offset=32
                  local.tee 12
                  i32.load offset=12
                  i32.load offset=32
                  local.set 13
                  local.get 3
                  call $via_QTS_bjson_decode_93
                  br_if 5 (;@2;)
                  local.get 4
                  local.get 6
                  local.get 3
                  i64.load32_u offset=40
                  local.tee 6
                  i64.sub
                  i64.gt_s
                  br_if 1 (;@6;)
                  local.get 3
                  i32.load16_u offset=6
                  local.get 2
                  i32.load16_u offset=6
                  i32.ne
                  br_if 2 (;@5;)
                  local.get 6
                  local.get 7
                  i64.shl
                  i32.wrap_i64
                  local.tee 2
                  i32.eqz
                  br_if 3 (;@4;)
                  local.get 4
                  local.get 7
                  i64.shl
                  i32.wrap_i64
                  local.get 13
                  i32.load offset=12
                  local.get 12
                  i32.load offset=16
                  i32.add
                  i32.add
                  local.get 11
                  i32.load offset=12
                  local.get 10
                  i32.load offset=16
                  i32.add
                  local.get 2
                  memory.copy
                  br 3 (;@4;)
                end
                local.get 0
                local.get 9
                i32.const 8
                i32.add
                local.get 5
                call $fn_56
                br_if 3 (;@3;)
                local.get 4
                local.get 6
                local.get 9
                i64.load offset=8
                local.tee 6
                i64.sub
                i64.le_s
                br_if 1 (;@5;)
              end
              local.get 0
              i32.const 12831
              i32.const 0
              call $fn_50
              br 4 (;@1;)
            end
            local.get 4
            i32.wrap_i64
            local.set 2
            i32.const 0
            local.set 3
            loop  ;; label = @5
              local.get 6
              local.get 3
              i64.extend_i32_u
              i64.le_s
              br_if 1 (;@4;)
              local.get 0
              local.get 5
              local.get 3
              call $fn_163
              local.tee 4
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.eq
              br_if 4 (;@1;)
              local.get 2
              local.get 3
              i32.add
              local.set 10
              local.get 3
              i32.const 1
              i32.add
              local.set 3
              local.get 0
              local.get 1
              local.get 10
              local.get 4
              call $via_QTS_bjson_decode_273
              i32.const 0
              i32.ge_s
              br_if 0 (;@5;)
            end
            br 3 (;@1;)
          end
          i64.const 12884901888
          local.set 8
          br 2 (;@1;)
        end
        br 1 (;@1;)
      end
      local.get 0
      call $via_QTS_bjson_decode_147
    end
    local.get 0
    local.get 5
    call $fn_19
    local.get 9
    i32.const 16
    i32.add
    global.set 0
    local.get 8)
  ;; Function 966
  ;; Initial table slot: 419
  (func $fn_966 (type 7) (param i32 i64) (result i64)
    local.get 0
    local.get 1
    call $fn_91
    local.tee 0
    i32.eqz
    if  ;; label = @1
      i64.const 25769803776
      return
    end
    local.get 0
    call $via_QTS_bjson_decode_93
    if  ;; label = @1
      i64.const 0
      return
    end
    local.get 0
    i32.load offset=32
    i32.load offset=16
    local.tee 0
    i32.const 0
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i64.extend_i32_u
      return
    end
    i64.const -42949672960
    local.get 0
    f64.convert_i32_u
    i64.reinterpret_f64
    local.tee 1
    i64.const 9221120279990763520
    i64.sub
    local.get 1
    i64.const 9218868437227405312
    i64.gt_u
    select)
  ;; Function 967
  ;; Initial table slot: 418
  (func $fn_967 (type 7) (param i32 i64) (result i64)
    (local i32)
    local.get 0
    local.get 1
    call $fn_91
    local.tee 0
    i32.eqz
    if  ;; label = @1
      i64.const 25769803776
      return
    end
    local.get 0
    call $via_QTS_bjson_decode_93
    if  ;; label = @1
      i64.const 0
      return
    end
    local.get 0
    i32.load offset=32
    local.tee 2
    i32.load offset=24
    i32.eqz
    if  ;; label = @1
      local.get 2
      i32.load offset=20
      local.tee 0
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 0
        i64.extend_i32_u
        return
      end
      i64.const -42949672960
      local.get 0
      f64.convert_i32_u
      i64.reinterpret_f64
      local.tee 1
      i64.const 9221120279990763520
      i64.sub
      local.get 1
      i64.const 9218868437227405312
      i64.gt_u
      select
      return
    end
    local.get 0
    i64.load32_u offset=40
    local.get 0
    i32.load16_u offset=6
    i32.const 25639
    i32.add
    i64.load8_u
    i64.shl
    local.tee 1
    i64.const 2147483648
    i64.add
    i64.const 4294967295
    i64.le_u
    if  ;; label = @1
      local.get 1
      i64.const 4294967295
      i64.and
      return
    end
    i64.const -42949672960
    local.get 1
    f64.convert_i64_s
    i64.reinterpret_f64
    local.tee 1
    i64.const 9221120279990763520
    i64.sub
    local.get 1
    i64.const 9223372036854775807
    i64.and
    i64.const 9218868437227405312
    i64.gt_u
    select)
  ;; Function 968
  ;; Initial table slot: 416
  (func $fn_968 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    i64.const 25769803776
    local.set 4
    block  ;; label = @1
      local.get 0
      local.get 1
      call $fn_91
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      call $via_QTS_bjson_decode_93
      if  ;; label = @2
        local.get 0
        call $fn_131
        br 1 (;@1;)
      end
      local.get 2
      i32.load offset=40
      local.set 8
      local.get 0
      local.get 7
      i32.const 8
      i32.add
      local.get 3
      i64.load
      call $via_QTS_bjson_decode_240
      br_if 0 (;@1;)
      local.get 7
      i64.load offset=8
      local.set 5
      local.get 0
      local.get 3
      i64.load offset=8
      i32.const 1
      call $fn_345
      local.tee 6
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          call $via_QTS_bjson_decode_93
          br_if 0 (;@3;)
          local.get 5
          local.get 8
          i64.extend_i32_u
          local.get 5
          i64.const 63
          i64.shr_s
          i64.and
          i64.add
          local.tee 5
          i64.const 0
          i64.lt_s
          br_if 0 (;@3;)
          local.get 5
          local.get 2
          i64.load32_u offset=40
          i64.lt_u
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 4226
        i32.const 0
        call $fn_50
        br 1 (;@1;)
      end
      local.get 0
      i64.const 12884901888
      local.get 1
      local.get 2
      i32.load16_u offset=6
      local.get 8
      call $via_QTS_bjson_decode_388
      local.tee 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      if  ;; label = @2
        local.get 0
        local.get 6
        call $fn_19
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      local.get 5
      local.get 6
      call $via_QTS_Dump_154
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 1
        local.set 4
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      call $fn_19
    end
    local.get 7
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 969
  ;; Initial table slot: 415
  (func $fn_969 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    i64.const 25769803776
    local.set 4
    block  ;; label = @1
      local.get 0
      local.get 1
      call $fn_91
      local.tee 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      call $via_QTS_bjson_decode_93
      if  ;; label = @2
        local.get 0
        call $fn_131
        br 1 (;@1;)
      end
      local.get 6
      i64.load32_u offset=40
      local.set 5
      local.get 0
      local.get 2
      i32.const 8
      i32.add
      local.get 3
      i64.load
      call $via_QTS_bjson_decode_240
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 2
        i64.load offset=8
        local.tee 4
        i64.const 0
        i64.lt_s
        if  ;; label = @3
          local.get 4
          local.get 5
          i64.add
          local.tee 4
          i64.const 0
          i64.lt_s
          br_if 1 (;@2;)
        end
        local.get 4
        local.get 6
        i64.load32_u offset=40
        i64.ge_u
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        local.get 4
        call $via_QTS_Dump_114
        local.set 4
        br 1 (;@1;)
      end
      i64.const 12884901888
      local.set 4
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 970
  ;; Initial table slot: 414
  (func $fn_970 (type 7) (param i32 i64) (result i64)
    local.get 0
    local.get 1
    call $fn_91
    local.tee 0
    i32.eqz
    if  ;; label = @1
      i64.const 25769803776
      return
    end
    local.get 0
    i64.load32_u offset=40)
  ;; Function 971
  ;; Initial table slot: 438
  (func $fn_971 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    i64.const 25769803776
    local.set 9
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.const 33
      call $via_QTS_Eval_44
      local.tee 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const 25639
      i32.add
      i32.load8_u
      local.set 8
      local.get 0
      local.get 5
      i32.const 8
      i32.add
      local.get 3
      i64.load
      call $via_QTS_bjson_decode_172
      br_if 0 (;@1;)
      local.get 3
      i64.load offset=8
      local.set 1
      local.get 5
      i64.const 0
      i64.store offset=24
      local.get 5
      i32.const 0
      i32.store offset=20
      block  ;; label = @2
        local.get 4
        i32.const 27
        i32.le_s
        if  ;; label = @3
          local.get 0
          local.get 5
          i32.const 20
          i32.add
          local.get 1
          call $fn_128
          i32.eqz
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 4
        i32.const 29
        i32.le_u
        if  ;; label = @3
          local.get 0
          local.get 5
          i32.const 24
          i32.add
          local.get 1
          call $fn_483
          i32.eqz
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 0
        local.get 5
        local.get 1
        call $fn_72
        br_if 1 (;@1;)
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 4
              i32.const 30
              i32.sub
              br_table 0 (;@5;) 1 (;@4;) 2 (;@3;)
            end
            local.get 5
            local.get 5
            f64.load
            call $fn_330
            i32.store offset=20
            br 2 (;@2;)
          end
          local.get 5
          local.get 5
          f64.load
          f32.demote_f64
          f32.store offset=20
          br 1 (;@2;)
        end
        local.get 5
        local.get 5
        i64.load
        i64.store offset=24
      end
      local.get 2
      i32.const 3
      i32.ge_s
      if  ;; label = @2
        local.get 0
        local.get 3
        i64.load offset=16
        call $fn_274
        i32.const 0
        i32.ne
        local.set 6
      end
      local.get 7
      i32.load offset=12
      i32.load offset=32
      local.tee 2
      i32.load8_u offset=8
      if  ;; label = @2
        local.get 0
        call $fn_131
        br 1 (;@1;)
      end
      local.get 7
      i64.load32_u offset=20
      local.tee 1
      local.get 5
      i64.load offset=8
      local.tee 10
      i32.const 1
      local.get 8
      i32.shl
      i64.extend_i32_s
      i64.add
      i64.lt_u
      if  ;; label = @2
        local.get 0
        i32.const 16997
        i32.const 0
        call $fn_50
        br 1 (;@1;)
      end
      local.get 2
      i64.load32_s
      local.get 7
      i32.load offset=16
      local.tee 3
      i64.extend_i32_u
      local.get 1
      i64.add
      i64.lt_s
      if  ;; label = @2
        local.get 0
        i32.const 16997
        i32.const 0
        call $fn_22
        br 1 (;@1;)
      end
      local.get 10
      i32.wrap_i64
      local.get 2
      i32.load offset=12
      local.get 3
      i32.add
      i32.add
      local.set 0
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 4
                i32.const 22
                i32.sub
                br_table 0 (;@6;) 0 (;@6;) 1 (;@5;) 1 (;@5;) 2 (;@4;) 2 (;@4;) 3 (;@3;) 3 (;@3;) 1 (;@5;) 2 (;@4;) 3 (;@3;) 4 (;@2;)
              end
              local.get 0
              local.get 5
              i32.load offset=20
              i32.store8
              i64.const 12884901888
              local.set 9
              br 4 (;@1;)
            end
            local.get 5
            i32.load offset=20
            local.set 4
            local.get 0
            local.get 4
            local.get 4
            i32.const 8
            i32.shl
            local.get 4
            i32.const 65280
            i32.and
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            local.get 6
            select
            i32.store16 align=1
            i64.const 12884901888
            local.set 9
            br 3 (;@1;)
          end
          local.get 0
          local.get 5
          i32.load offset=20
          local.tee 0
          local.get 0
          i32.const 24
          i32.rotr
          i32.const 16711935
          i32.and
          local.get 0
          i32.const 16711935
          i32.and
          i32.const 8
          i32.rotr
          i32.or
          local.get 6
          select
          i32.store align=1
          i64.const 12884901888
          local.set 9
          br 2 (;@1;)
        end
        local.get 0
        local.get 5
        i64.load offset=24
        local.tee 1
        local.get 1
        i64.const 56
        i64.shl
        local.get 1
        i64.const 65280
        i64.and
        i64.const 40
        i64.shl
        i64.or
        local.get 1
        i64.const 16711680
        i64.and
        i64.const 24
        i64.shl
        local.get 1
        i64.const 4278190080
        i64.and
        i64.const 8
        i64.shl
        i64.or
        i64.or
        local.get 1
        i64.const 8
        i64.shr_u
        i64.const 4278190080
        i64.and
        local.get 1
        i64.const 24
        i64.shr_u
        i64.const 16711680
        i64.and
        i64.or
        local.get 1
        i64.const 40
        i64.shr_u
        i64.const 65280
        i64.and
        local.get 1
        i64.const 56
        i64.shr_u
        i64.or
        i64.or
        i64.or
        local.get 6
        select
        i64.store align=1
        i64.const 12884901888
        local.set 9
        br 1 (;@1;)
      end
      call $fn_46
      unreachable
    end
    local.get 5
    i32.const 32
    i32.add
    global.set 0
    local.get 9)
  ;; Function 972
  ;; Initial table slot: 437
  (func $fn_972 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i64 i64 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 8
    global.set 0
    i64.const 25769803776
    local.set 5
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.const 33
      call $via_QTS_Eval_44
      local.tee 9
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const 25639
      i32.add
      i32.load8_u
      local.set 10
      local.get 0
      local.get 8
      i32.const 8
      i32.add
      local.get 3
      i64.load
      call $via_QTS_bjson_decode_172
      br_if 0 (;@1;)
      local.get 2
      i32.const 2
      i32.ge_s
      if  ;; label = @2
        local.get 0
        local.get 3
        i64.load offset=8
        call $fn_274
        i32.const 0
        i32.ne
        local.set 7
      end
      local.get 9
      i32.load offset=12
      i32.load offset=32
      local.tee 2
      i32.load8_u offset=8
      if  ;; label = @2
        local.get 0
        call $fn_131
        br 1 (;@1;)
      end
      local.get 9
      i64.load32_u offset=20
      local.tee 1
      local.get 8
      i64.load offset=8
      local.tee 6
      i32.const 1
      local.get 10
      i32.shl
      i64.extend_i32_s
      i64.add
      i64.lt_u
      if  ;; label = @2
        local.get 0
        i32.const 16997
        i32.const 0
        call $fn_50
        br 1 (;@1;)
      end
      local.get 2
      i64.load32_s
      local.get 9
      i32.load offset=16
      local.tee 3
      i64.extend_i32_u
      local.get 1
      i64.add
      i64.lt_s
      if  ;; label = @2
        local.get 0
        i32.const 16997
        i32.const 0
        call $fn_22
        br 1 (;@1;)
      end
      local.get 6
      i32.wrap_i64
      local.get 2
      i32.load offset=12
      local.get 3
      i32.add
      i32.add
      local.set 2
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 4
                              i32.const 22
                              i32.sub
                              br_table 11 (;@2;) 0 (;@13;) 1 (;@12;) 2 (;@11;) 3 (;@10;) 4 (;@9;) 5 (;@8;) 6 (;@7;) 7 (;@6;) 8 (;@5;) 9 (;@4;) 10 (;@3;)
                            end
                            local.get 2
                            i64.load8_u
                            local.set 5
                            br 11 (;@1;)
                          end
                          local.get 2
                          i32.load16_u align=1
                          local.tee 0
                          local.get 0
                          i32.const 8
                          i32.shl
                          local.get 0
                          i32.const 8
                          i32.shr_u
                          i32.or
                          local.get 7
                          select
                          i64.extend_i32_u
                          i64.extend16_s
                          i64.const 4294967295
                          i64.and
                          local.set 5
                          br 10 (;@1;)
                        end
                        local.get 2
                        i32.load16_u align=1
                        local.tee 0
                        local.get 0
                        i32.const 8
                        i32.shl
                        local.get 0
                        i32.const 8
                        i32.shr_u
                        i32.or
                        local.get 7
                        select
                        i64.extend_i32_u
                        i64.const 65535
                        i64.and
                        local.set 5
                        br 9 (;@1;)
                      end
                      local.get 2
                      i32.load align=1
                      local.tee 0
                      local.get 0
                      i32.const 24
                      i32.rotr
                      i32.const 16711935
                      i32.and
                      local.get 0
                      i32.const 16711935
                      i32.and
                      i32.const 8
                      i32.rotr
                      i32.or
                      local.get 7
                      select
                      i64.extend_i32_u
                      local.set 5
                      br 8 (;@1;)
                    end
                    local.get 2
                    i32.load align=1
                    local.tee 0
                    local.get 0
                    i32.const 24
                    i32.rotr
                    i32.const 16711935
                    i32.and
                    local.get 0
                    i32.const 16711935
                    i32.and
                    i32.const 8
                    i32.rotr
                    i32.or
                    local.get 7
                    select
                    local.tee 0
                    i32.const 0
                    i32.ge_s
                    if  ;; label = @9
                      local.get 0
                      i64.extend_i32_u
                      local.set 5
                      br 8 (;@1;)
                    end
                    i64.const -42949672960
                    local.get 0
                    f64.convert_i32_u
                    i64.reinterpret_f64
                    local.tee 1
                    i64.const 9221120279990763520
                    i64.sub
                    local.get 1
                    i64.const 9218868437227405312
                    i64.gt_u
                    select
                    local.set 5
                    br 7 (;@1;)
                  end
                  local.get 0
                  local.get 2
                  i64.load align=1
                  local.tee 1
                  local.get 1
                  i64.const 56
                  i64.shl
                  local.get 1
                  i64.const 65280
                  i64.and
                  i64.const 40
                  i64.shl
                  i64.or
                  local.get 1
                  i64.const 16711680
                  i64.and
                  i64.const 24
                  i64.shl
                  local.get 1
                  i64.const 4278190080
                  i64.and
                  i64.const 8
                  i64.shl
                  i64.or
                  i64.or
                  local.get 1
                  i64.const 8
                  i64.shr_u
                  i64.const 4278190080
                  i64.and
                  local.get 1
                  i64.const 24
                  i64.shr_u
                  i64.const 16711680
                  i64.and
                  i64.or
                  local.get 1
                  i64.const 40
                  i64.shr_u
                  i64.const 65280
                  i64.and
                  local.get 1
                  i64.const 56
                  i64.shr_u
                  i64.or
                  i64.or
                  i64.or
                  local.get 7
                  select
                  call $fn_412
                  local.set 5
                  br 6 (;@1;)
                end
                local.get 0
                local.get 2
                i64.load align=1
                local.tee 1
                local.get 1
                i64.const 56
                i64.shl
                local.get 1
                i64.const 65280
                i64.and
                i64.const 40
                i64.shl
                i64.or
                local.get 1
                i64.const 16711680
                i64.and
                i64.const 24
                i64.shl
                local.get 1
                i64.const 4278190080
                i64.and
                i64.const 8
                i64.shl
                i64.or
                i64.or
                local.get 1
                i64.const 8
                i64.shr_u
                i64.const 4278190080
                i64.and
                local.get 1
                i64.const 24
                i64.shr_u
                i64.const 16711680
                i64.and
                i64.or
                local.get 1
                i64.const 40
                i64.shr_u
                i64.const 65280
                i64.and
                local.get 1
                i64.const 56
                i64.shr_u
                i64.or
                i64.or
                i64.or
                local.get 7
                select
                call $fn_521
                local.set 5
                br 5 (;@1;)
              end
              i64.const -42949672960
              local.get 2
              i32.load16_u align=1
              local.tee 0
              local.get 0
              i32.const 8
              i32.shl
              local.get 0
              i32.const 8
              i32.shr_u
              i32.or
              local.get 7
              select
              i32.const 65535
              i32.and
              call $fn_245
              i64.reinterpret_f64
              local.tee 1
              i64.const 9221120279990763520
              i64.sub
              local.get 1
              i64.const 9223372036854775807
              i64.and
              i64.const 9218868437227405312
              i64.gt_u
              select
              local.set 5
              br 4 (;@1;)
            end
            i64.const -42949672960
            local.get 2
            i32.load align=1
            local.tee 0
            local.get 0
            i32.const 24
            i32.rotr
            i32.const 16711935
            i32.and
            local.get 0
            i32.const 16711935
            i32.and
            i32.const 8
            i32.rotr
            i32.or
            local.get 7
            select
            f32.reinterpret_i32
            f64.promote_f32
            i64.reinterpret_f64
            local.tee 1
            i64.const 9221120279990763520
            i64.sub
            local.get 1
            i64.const 9223372036854775807
            i64.and
            i64.const 9218868437227405312
            i64.gt_u
            select
            local.set 5
            br 3 (;@1;)
          end
          i64.const -42949672960
          local.get 2
          i64.load align=1
          local.tee 1
          local.get 1
          i64.const 56
          i64.shl
          local.get 1
          i64.const 65280
          i64.and
          i64.const 40
          i64.shl
          i64.or
          local.get 1
          i64.const 16711680
          i64.and
          i64.const 24
          i64.shl
          local.get 1
          i64.const 4278190080
          i64.and
          i64.const 8
          i64.shl
          i64.or
          i64.or
          local.get 1
          i64.const 8
          i64.shr_u
          i64.const 4278190080
          i64.and
          local.get 1
          i64.const 24
          i64.shr_u
          i64.const 16711680
          i64.and
          i64.or
          local.get 1
          i64.const 40
          i64.shr_u
          i64.const 65280
          i64.and
          local.get 1
          i64.const 56
          i64.shr_u
          i64.or
          i64.or
          i64.or
          local.get 7
          select
          local.tee 1
          i64.const 9221120279990763520
          i64.sub
          local.get 1
          i64.const 9223372036854775807
          i64.and
          i64.const 9218868437227405312
          i64.gt_u
          select
          local.set 5
          br 2 (;@1;)
        end
        call $fn_46
        unreachable
      end
      local.get 2
      i64.load8_s
      i64.const 4294967295
      i64.and
      local.set 5
    end
    local.get 8
    i32.const 16
    i32.add
    global.set 0
    local.get 5)
  ;; Function 973
  ;; Initial table slot: 436
  (func $fn_973 (type 7) (param i32 i64) (result i64)
    (local i32 i64)
    i64.const 25769803776
    local.set 3
    local.get 0
    local.get 1
    call $fn_484
    local.tee 2
    if (result i64)  ;; label = @1
      local.get 2
      call $fn_639
      if  ;; label = @2
        local.get 0
        call $via_QTS_bjson_decode_147
        i64.const 25769803776
        return
      end
      local.get 2
      i32.load offset=32
      i32.load offset=16
      local.tee 0
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 0
        i64.extend_i32_u
        return
      end
      i64.const -42949672960
      local.get 0
      f64.convert_i32_u
      i64.reinterpret_f64
      local.tee 1
      i64.const 9221120279990763520
      i64.sub
      local.get 1
      i64.const 9218868437227405312
      i64.gt_u
      select
    else
      i64.const 25769803776
    end)
  ;; Function 974
  ;; Initial table slot: 435
  (func $fn_974 (type 7) (param i32 i64) (result i64)
    (local i32 i64)
    i64.const 25769803776
    local.set 3
    local.get 0
    local.get 1
    call $fn_484
    local.tee 2
    if (result i64)  ;; label = @1
      local.get 2
      call $fn_639
      if  ;; label = @2
        local.get 0
        call $via_QTS_bjson_decode_147
        i64.const 25769803776
        return
      end
      local.get 2
      i32.load offset=32
      local.tee 0
      i32.load offset=24
      if  ;; label = @2
        local.get 0
        i32.load offset=12
        i32.load offset=32
        i32.load
        local.get 0
        i32.load offset=16
        i32.sub
        local.tee 0
        i32.const 0
        i32.ge_s
        if  ;; label = @3
          local.get 0
          i64.extend_i32_u
          return
        end
        i64.const -42949672960
        local.get 0
        f64.convert_i32_u
        i64.reinterpret_f64
        local.tee 1
        i64.const 9221120279990763520
        i64.sub
        local.get 1
        i64.const 9218868437227405312
        i64.gt_u
        select
        return
      end
      local.get 0
      i32.load offset=20
      local.tee 0
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 0
        i64.extend_i32_u
        return
      end
      i64.const -42949672960
      local.get 0
      f64.convert_i32_u
      i64.reinterpret_f64
      local.tee 1
      i64.const 9221120279990763520
      i64.sub
      local.get 1
      i64.const 9218868437227405312
      i64.gt_u
      select
    else
      i64.const 25769803776
    end)
  ;; Function 975
  ;; Initial table slot: 434
  (func $fn_975 (type 7) (param i32 i64) (result i64)
    local.get 0
    local.get 1
    call $fn_484
    local.tee 0
    i32.eqz
    if  ;; label = @1
      i64.const 25769803776
      return
    end
    local.get 0
    i32.load offset=32
    i32.load offset=12
    local.tee 0
    local.get 0
    i32.load
    i32.const 1
    i32.add
    i32.store
    local.get 0
    i64.extend_i32_u
    i64.const -4294967296
    i64.or)
  ;; Function 976
  ;; Initial table slot: 168
  (func $fn_976 (type 18) (param i32 i64 i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i64.const -4294967296
      i64.lt_u
      br_if 0 (;@1;)
      local.get 1
      i32.wrap_i64
      local.tee 3
      i32.load16_u offset=6
      i32.const 59
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=32
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const 16
      i32.add
      local.set 3
      local.get 4
      i32.const 12
      i32.add
      local.set 5
      loop  ;; label = @2
        local.get 5
        local.get 3
        i32.load
        local.tee 3
        i32.ne
        if  ;; label = @3
          local.get 3
          i64.load offset=16
          local.tee 1
          i64.const -12884901888
          i64.ge_u
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.wrap_i64
            local.get 2
            call_indirect (type 0)
          end
          local.get 3
          i64.load offset=24
          local.tee 1
          i64.const -12884901888
          i64.ge_u
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.wrap_i64
            local.get 2
            call_indirect (type 0)
          end
          local.get 3
          i64.load offset=32
          local.tee 1
          i64.const -12884901888
          i64.ge_u
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.wrap_i64
            local.get 2
            call_indirect (type 0)
          end
          local.get 3
          i64.load offset=40
          local.tee 1
          i64.const -12884901888
          i64.ge_u
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.wrap_i64
            local.get 2
            call_indirect (type 0)
          end
          local.get 3
          i32.const 4
          i32.add
          local.set 3
          br 1 (;@2;)
        end
      end
      local.get 4
      i32.load offset=8
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 3
      local.get 2
      call_indirect (type 0)
    end)
  ;; Function 977
  ;; Initial table slot: 167
  (func $fn_977 (type 10) (param i32 i64)
    (local i32)
    block  ;; label = @1
      local.get 1
      i64.const -4294967296
      i64.lt_u
      br_if 0 (;@1;)
      local.get 1
      i32.wrap_i64
      local.tee 2
      i32.load16_u offset=6
      i32.const 59
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=32
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      call $fn_648
    end)
  ;; Function 978
  ;; Initial table slot: 166
  (func $fn_978 (type 18) (param i32 i64 i32)
    local.get 0
    local.get 1
    local.get 2
    i32.const 57
    call $fn_781)
  ;; Function 979
  ;; Initial table slot: 165
  (func $fn_979 (type 10) (param i32 i64)
    local.get 0
    local.get 1
    i32.const 57
    call $fn_782)
  ;; Function 980
  ;; Initial table slot: 163
  (func $fn_980 (type 10) (param i32 i64)
    (local i32)
    local.get 1
    i32.wrap_i64
    i32.load offset=32
    local.tee 2
    if  ;; label = @1
      local.get 0
      local.get 2
      call $fn_252
    end)
  ;; Function 981
  ;; Initial table slot: 161
  (func $fn_981 (type 10) (param i32 i64)
    (local i32)
    local.get 1
    i32.wrap_i64
    i32.load offset=32
    local.tee 2
    if  ;; label = @1
      local.get 0
      local.get 2
      i32.load offset=8
      call $fn_685
      local.get 0
      local.get 2
      i64.load
      call $fn_34
      local.get 0
      i32.const 16
      i32.add
      local.get 2
      local.get 0
      i32.load offset=4
      call_indirect (type 0)
    end)
  ;; Function 982
  ;; Initial table slot: 160
  (func $fn_982 (type 18) (param i32 i64 i32)
    (local i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i64.const -4294967296
      i64.lt_u
      br_if 0 (;@1;)
      local.get 1
      i32.wrap_i64
      local.tee 3
      i32.load16_u offset=6
      i32.const 51
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=32
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.const 4
      i32.add
      local.set 6
      loop  ;; label = @2
        local.get 4
        i32.const 2
        i32.eq
        i32.eqz
        if  ;; label = @3
          local.get 6
          local.get 4
          i32.const 3
          i32.shl
          i32.add
          local.tee 7
          local.set 3
          loop  ;; label = @4
            local.get 7
            local.get 3
            i32.load offset=4
            local.tee 3
            i32.ne
            if  ;; label = @5
              local.get 3
              i64.load offset=8
              local.tee 1
              i64.const -12884901888
              i64.ge_u
              if  ;; label = @6
                local.get 0
                local.get 1
                i32.wrap_i64
                local.get 2
                call_indirect (type 0)
              end
              local.get 3
              i64.load offset=16
              local.tee 1
              i64.const -12884901888
              i64.ge_u
              if  ;; label = @6
                local.get 0
                local.get 1
                i32.wrap_i64
                local.get 2
                call_indirect (type 0)
              end
              local.get 3
              i64.load offset=24
              local.tee 1
              i64.const -12884901888
              i64.lt_u
              br_if 1 (;@4;)
              local.get 0
              local.get 1
              i32.wrap_i64
              local.get 2
              call_indirect (type 0)
              br 1 (;@4;)
            end
          end
          local.get 4
          i32.const 1
          i32.add
          local.set 4
          br 1 (;@2;)
        end
      end
      local.get 5
      i64.load offset=24
      local.tee 1
      i64.const -12884901888
      i64.lt_u
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.wrap_i64
      local.get 2
      call_indirect (type 0)
    end)
  ;; Function 983
  ;; Initial table slot: 159
  (func $fn_983 (type 10) (param i32 i64)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i64.const -4294967296
      i64.lt_u
      br_if 0 (;@1;)
      local.get 1
      i32.wrap_i64
      local.tee 2
      i32.load16_u offset=6
      i32.const 51
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=32
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const 4
      i32.add
      local.set 5
      loop  ;; label = @2
        local.get 3
        i32.const 2
        i32.eq
        i32.eqz
        if  ;; label = @3
          local.get 5
          local.get 3
          i32.const 3
          i32.shl
          i32.add
          local.tee 6
          i32.load offset=4
          local.set 2
          loop  ;; label = @4
            local.get 2
            local.get 6
            i32.eq
            i32.eqz
            if  ;; label = @5
              local.get 2
              i32.load offset=4
              local.get 0
              local.get 2
              call $via_QTS_Eval_323
              local.set 2
              br 1 (;@4;)
            end
          end
          local.get 3
          i32.const 1
          i32.add
          local.set 3
          br 1 (;@2;)
        end
      end
      local.get 0
      local.get 4
      i64.load offset=24
      call $fn_34
      local.get 0
      i32.const 16
      i32.add
      local.get 4
      local.get 0
      i32.load offset=4
      call_indirect (type 0)
    end)
  ;; Function 984
  ;; Initial table slot: 214
  (func $fn_984 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i64.const -4294967297
        i64.le_u
        if  ;; label = @3
          local.get 0
          call $fn_37
          br 1 (;@2;)
        end
        local.get 0
        local.get 2
        local.get 1
        call $fn_246
        local.tee 1
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 0
          call $fn_103
          local.tee 4
          i64.const 25769803776
          i64.eq
          if  ;; label = @4
            local.get 2
            i64.load
            local.set 5
            br 1 (;@3;)
          end
          local.get 0
          local.get 4
          i32.const 134
          local.get 1
          i32.const 7
          call $fn_30
          local.get 2
          i64.load
          local.set 5
          i32.const 0
          i32.lt_s
          br_if 0 (;@3;)
          local.get 0
          local.get 4
          i32.const 132
          local.get 5
          i32.const 7
          call $fn_30
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            i64.const 12884901888
            local.set 1
            br 1 (;@3;)
          end
          local.get 0
          local.get 4
          i32.const 133
          local.get 2
          i64.load offset=8
          i32.const 7
          call $fn_30
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            local.get 4
            local.set 1
            br 3 (;@1;)
          end
          i64.const 12884901888
          local.set 1
          i64.const 12884901888
          local.set 5
        end
        local.get 0
        local.get 5
        call $fn_19
        local.get 0
        local.get 2
        i64.load offset=8
        call $fn_19
        local.get 0
        local.get 1
        call $fn_19
        local.get 0
        local.get 4
        call $fn_19
      end
      i64.const 25769803776
      local.set 1
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 985
  ;; Initial table slot: 213
  (func $fn_985 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64 i64 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 1
      i64.const -4294967297
      i64.le_u
      if  ;; label = @2
        local.get 0
        call $fn_37
        i64.const 25769803776
        local.set 5
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      i32.const 32
      i32.add
      local.get 1
      call $fn_246
      local.tee 5
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      i64.const 12884901888
      local.set 6
      i64.const 12884901888
      local.set 4
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.get 1
          i32.const 132
          local.get 1
          i32.const 0
          call $fn_24
          local.tee 8
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 0 (;@3;)
          local.get 0
          local.get 8
          call $fn_79
          br_if 0 (;@3;)
          local.get 0
          local.get 3
          i64.load
          i32.const 0
          call $fn_197
          local.tee 4
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          if  ;; label = @4
            br 1 (;@3;)
          end
          local.get 0
          local.get 4
          i32.const 110
          local.get 4
          i32.const 0
          call $fn_24
          local.tee 6
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 2
            local.get 0
            local.get 4
            local.get 6
            local.get 2
            i32.const 20
            i32.add
            call $fn_57
            local.tee 7
            i64.store offset=24
            local.get 7
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 1 (;@3;)
            local.get 2
            i32.load offset=20
            br_if 2 (;@2;)
            local.get 0
            local.get 8
            local.get 1
            i32.const 1
            local.get 2
            i32.const 24
            i32.add
            call $fn_28
            local.set 7
            local.get 0
            local.get 2
            i64.load offset=24
            call $fn_19
            local.get 7
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.ne
            if  ;; label = @5
              local.get 0
              local.get 0
              local.get 7
              i32.const 131
              i32.const 2
              local.get 2
              i32.const 32
              i32.add
              call $fn_317
              call $via_QTS_Dump_271
              i32.eqz
              br_if 1 (;@4;)
            end
          end
          local.get 0
          local.get 4
          i32.const 1
          call $fn_68
          drop
        end
        local.get 0
        i32.load offset=16
        local.tee 3
        i64.load offset=136
        local.set 1
        local.get 3
        i64.const 17179869184
        i64.store offset=136
        local.get 2
        local.get 1
        i64.store offset=8
        local.get 0
        local.get 2
        i64.load offset=40
        i64.const 12884901888
        i32.const 1
        local.get 2
        i32.const 8
        i32.add
        call $fn_28
        local.set 1
        local.get 0
        local.get 2
        i64.load offset=8
        call $fn_19
        local.get 0
        local.get 5
        local.get 1
        local.get 1
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        local.tee 3
        select
        call $fn_19
        i64.const 25769803776
        local.get 5
        local.get 3
        select
        local.set 5
      end
      local.get 0
      local.get 8
      call $fn_19
      local.get 0
      local.get 6
      call $fn_19
      local.get 0
      local.get 4
      call $fn_19
      local.get 0
      local.get 2
      i64.load offset=32
      call $fn_19
      local.get 0
      local.get 2
      i64.load offset=40
      call $fn_19
    end
    local.get 2
    i32.const 48
    i32.add
    global.set 0
    local.get 5)
  ;; Function 986
  ;; Initial table slot: 212
  (func $fn_986 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 1
      i64.const -4294967297
      i64.le_u
      if  ;; label = @2
        local.get 0
        call $fn_37
        i64.const 25769803776
        local.set 1
        br 1 (;@1;)
      end
      local.get 0
      local.get 4
      i32.const 16
      i32.add
      local.tee 5
      local.get 1
      call $fn_246
      local.tee 6
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.ne
      if  ;; label = @2
        local.get 4
        local.get 0
        local.get 3
        i64.load
        i64.const 12884901888
        local.get 2
        i32.const 1
        i32.sub
        local.get 3
        i32.const 8
        i32.add
        call $fn_28
        local.tee 1
        i64.store offset=8
        local.get 5
        local.set 3
        local.get 0
        local.get 1
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        if (result i32)  ;; label = @3
          local.get 0
          i32.load offset=16
          local.tee 2
          i64.load offset=136
          local.set 1
          local.get 2
          i64.const 17179869184
          i64.store offset=136
          local.get 4
          local.get 1
          i64.store offset=8
          local.get 3
          i32.const 8
          i32.or
        else
          local.get 3
        end
        i64.load
        i64.const 12884901888
        i32.const 1
        local.get 4
        i32.const 8
        i32.add
        call $fn_28
        local.set 1
        local.get 0
        local.get 4
        i64.load offset=16
        call $fn_19
        local.get 0
        local.get 4
        i64.load offset=24
        call $fn_19
        local.get 0
        local.get 4
        i64.load offset=8
        call $fn_19
        local.get 1
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        if  ;; label = @3
          local.get 0
          local.get 6
          call $fn_19
          br 2 (;@1;)
        end
        local.get 0
        local.get 1
        call $fn_19
      end
      local.get 6
      local.set 1
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0
    local.get 1)
  ;; Function 987
  ;; Initial table slot: 77
  (func $fn_987 (type 15) (param i32 i64 i32 i32 i32 i32) (result i64)
    (local i64 i64 i64 i64 i64 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    local.get 5
    i64.load
    call $fn_274
    local.set 11
    local.get 2
    local.get 5
    i64.load offset=16
    local.tee 8
    i64.store offset=24
    local.get 5
    i64.load offset=32
    local.set 10
    local.get 5
    i64.load offset=24
    local.set 9
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.get 2
        i32.const 20
        i32.add
        local.get 5
        i64.load offset=8
        call $fn_128
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 11
          br_if 0 (;@3;)
          local.get 5
          i64.const 4294967297
          i64.store
          block  ;; label = @4
            local.get 4
            i32.const 3
            i32.and
            local.tee 5
            i32.const 1
            i32.eq
            if  ;; label = @5
              i64.const 25769803776
              local.set 1
              local.get 0
              call $fn_103
              local.tee 6
              i64.const 25769803776
              i64.eq
              br_if 4 (;@1;)
              block  ;; label = @6
                local.get 0
                i32.const 17851
                i32.const 18294
                local.get 4
                i32.const 4
                i32.and
                local.tee 4
                select
                call $fn_200
                local.tee 7
                i64.const 25769803776
                i64.eq
                br_if 0 (;@6;)
                local.get 0
                local.get 6
                i32.const 141
                local.get 7
                i32.const 7
                call $fn_30
                i32.const 0
                i32.lt_s
                br_if 0 (;@6;)
                local.get 3
                i64.load
                local.tee 7
                i64.const -38654705664
                i64.ge_u
                if  ;; label = @7
                  local.get 7
                  i32.wrap_i64
                  local.tee 3
                  local.get 3
                  i32.load
                  i32.const 1
                  i32.add
                  i32.store
                end
                local.get 0
                local.get 6
                i32.const 142
                i32.const 68
                local.get 4
                select
                local.get 7
                i32.const 7
                call $fn_30
                i32.const 0
                i32.ge_s
                br_if 2 (;@4;)
              end
              local.get 0
              local.get 6
              call $fn_19
              br 4 (;@1;)
            end
            local.get 3
            i64.load
            local.tee 6
            i64.const -38654705664
            i64.lt_u
            br_if 0 (;@4;)
            local.get 6
            i32.wrap_i64
            local.tee 3
            local.get 3
            i32.load
            i32.const 1
            i32.add
            i32.store
          end
          local.get 0
          local.get 8
          local.get 2
          i32.load offset=20
          local.get 6
          i32.const 7
          call $fn_196
          i32.const 0
          i32.lt_s
          br_if 1 (;@2;)
          i64.const 25769803776
          local.set 1
          local.get 0
          local.get 10
          i32.const -1
          call $fn_486
          local.tee 3
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 3
          i32.eqz
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 5
            i32.const 2
            i32.eq
            if  ;; label = @5
              local.get 2
              local.get 0
              local.get 8
              call $fn_643
              local.tee 6
              i64.store offset=8
              local.get 6
              i64.const 25769803776
              i64.eq
              br_if 4 (;@1;)
              local.get 0
              local.get 9
              i64.const 12884901888
              i32.const 1
              local.get 2
              i32.const 8
              i32.add
              call $fn_28
              local.set 1
              local.get 0
              local.get 2
              i64.load offset=8
              call $fn_19
              br 1 (;@4;)
            end
            local.get 0
            local.get 9
            i64.const 12884901888
            i32.const 1
            local.get 2
            i32.const 24
            i32.add
            call $fn_28
            local.set 1
          end
          local.get 1
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 2 (;@1;)
          local.get 0
          local.get 1
          call $fn_19
        end
        i64.const 12884901888
        local.set 1
        br 1 (;@1;)
      end
      i64.const 25769803776
      local.set 1
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0
    local.get 1)
  ;; Function 988
  ;; Initial table slot: 211
  (func $fn_988 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i64.const 12884901888
    i64.store offset=80
    block  ;; label = @1
      local.get 1
      i64.const -4294967297
      i64.le_u
      if  ;; label = @2
        local.get 0
        call $fn_37
        i64.const 25769803776
        local.set 9
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      i32.const 96
      i32.add
      local.get 1
      call $fn_246
      local.tee 9
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      i64.const 12884901888
      local.set 10
      i64.const 12884901888
      local.set 5
      i64.const 12884901888
      local.set 7
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.get 1
          i32.const 132
          local.get 1
          i32.const 0
          call $fn_24
          local.tee 17
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 0 (;@3;)
          local.get 0
          local.get 17
          call $fn_79
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 0
            local.get 3
            i64.load
            i32.const 0
            call $fn_197
            local.tee 7
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            if  ;; label = @5
              br 1 (;@4;)
            end
            local.get 0
            local.get 7
            i32.const 110
            local.get 7
            i32.const 0
            call $fn_24
            local.tee 10
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 0 (;@4;)
            local.get 2
            local.get 0
            call $fn_66
            local.tee 11
            i64.store offset=80
            local.get 11
            i64.const 25769803776
            i64.eq
            br_if 0 (;@4;)
            local.get 0
            call $fn_66
            local.tee 5
            i64.const 25769803776
            i64.eq
            if  ;; label = @5
              i64.const 25769803776
              local.set 5
              br 2 (;@3;)
            end
            local.get 0
            local.get 5
            i64.const 0
            i64.const 1
            i32.const 7
            call $fn_160
            i32.const 0
            i32.lt_s
            br_if 1 (;@3;)
            local.get 2
            i64.load offset=104
            local.tee 15
            local.get 2
            i64.load offset=96
            local.tee 12
            local.get 4
            i32.const 2
            i32.eq
            select
            local.set 18
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  loop  ;; label = @8
                    local.get 2
                    local.get 0
                    local.get 7
                    local.get 10
                    local.get 2
                    i32.const 12
                    i32.add
                    call $fn_57
                    local.tee 8
                    i64.store offset=88
                    local.get 8
                    i64.const -4294967296
                    i64.and
                    i64.const 25769803776
                    i64.eq
                    br_if 5 (;@3;)
                    local.get 2
                    i32.load offset=12
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      local.get 17
                      local.get 1
                      i32.const 1
                      local.get 2
                      i32.const 88
                      i32.add
                      call $fn_28
                      local.set 16
                      local.get 0
                      local.get 2
                      i64.load offset=88
                      call $fn_19
                      local.get 16
                      i64.const -4294967296
                      i64.and
                      i64.const 25769803776
                      i64.eq
                      br_if 4 (;@5;)
                      local.get 2
                      local.get 5
                      i64.store offset=48
                      local.get 2
                      local.get 18
                      i64.store offset=40
                      local.get 2
                      local.get 11
                      i64.store offset=32
                      local.get 2
                      local.get 14
                      i64.store offset=24
                      local.get 2
                      i64.const 4294967296
                      i64.store offset=16
                      local.get 0
                      i32.const 77
                      i32.const 1
                      local.get 4
                      i32.const 5
                      local.get 2
                      i32.const 16
                      i32.add
                      local.tee 3
                      call $fn_111
                      local.tee 6
                      i64.const 25769803776
                      i64.eq
                      br_if 2 (;@7;)
                      block  ;; label = @10
                        local.get 4
                        i32.const 1
                        i32.eq
                        if  ;; label = @11
                          local.get 6
                          local.set 13
                          local.get 0
                          i32.const 77
                          i32.const 1
                          i32.const 5
                          i32.const 5
                          local.get 3
                          call $fn_111
                          local.tee 6
                          i64.const 25769803776
                          i64.eq
                          br_if 4 (;@7;)
                          br 1 (;@10;)
                        end
                        block  ;; label = @11
                          local.get 4
                          i32.const 2
                          i32.eq
                          if  ;; label = @12
                            local.get 0
                            local.get 11
                            local.get 14
                            i32.wrap_i64
                            i64.const 12884901888
                            i32.const 7
                            call $fn_196
                            i32.const 0
                            i32.lt_s
                            br_if 7 (;@5;)
                            local.get 12
                            local.tee 8
                            local.set 13
                            local.get 12
                            i64.const -38654705665
                            i64.gt_u
                            br_if 1 (;@11;)
                            br 2 (;@10;)
                          end
                          local.get 6
                          local.set 13
                          local.get 15
                          local.tee 8
                          local.tee 6
                          i64.const -38654705664
                          i64.lt_u
                          br_if 1 (;@10;)
                        end
                        local.get 8
                        i32.wrap_i64
                        local.tee 3
                        local.get 3
                        i32.load
                        i32.const 1
                        i32.add
                        i32.store
                      end
                      local.get 0
                      local.get 5
                      i32.const 1
                      call $fn_486
                      i32.const 0
                      i32.lt_s
                      if  ;; label = @10
                        local.get 0
                        local.get 16
                        call $fn_19
                        local.get 0
                        local.get 13
                        call $fn_19
                        br 4 (;@6;)
                      end
                      local.get 2
                      local.get 6
                      i64.store offset=72
                      local.get 2
                      local.get 13
                      i64.store offset=64
                      local.get 0
                      local.get 16
                      i32.const 131
                      i32.const 2
                      local.get 2
                      i32.const -64
                      i32.sub
                      call $fn_317
                      local.set 8
                      local.get 0
                      local.get 13
                      call $fn_19
                      local.get 0
                      local.get 6
                      call $fn_19
                      local.get 14
                      i64.const 1
                      i64.add
                      local.set 14
                      local.get 0
                      local.get 8
                      call $via_QTS_Dump_271
                      i32.eqz
                      br_if 1 (;@8;)
                      br 4 (;@5;)
                    end
                  end
                  local.get 0
                  local.get 5
                  i32.const -1
                  call $fn_486
                  local.tee 3
                  i32.const 0
                  i32.lt_s
                  br_if 4 (;@3;)
                  local.get 3
                  i32.eqz
                  br_if 5 (;@2;)
                  local.get 12
                  local.set 1
                  local.get 0
                  local.get 0
                  local.get 4
                  i32.const 2
                  i32.eq
                  if (result i64)  ;; label = @8
                    local.get 0
                    local.get 11
                    call $fn_643
                    local.tee 1
                    i64.const 25769803776
                    i64.eq
                    br_if 5 (;@3;)
                    local.get 0
                    local.get 11
                    call $fn_19
                    local.get 2
                    local.get 1
                    i64.store offset=80
                    local.get 15
                  else
                    local.get 1
                  end
                  i64.const 12884901888
                  i32.const 1
                  local.get 2
                  i32.const 80
                  i32.add
                  call $fn_28
                  call $via_QTS_Dump_271
                  br_if 4 (;@3;)
                  br 5 (;@2;)
                end
                local.get 16
                local.set 6
              end
              local.get 0
              local.get 6
              call $fn_19
            end
            local.get 0
            local.get 7
            i32.const 1
            call $fn_68
            drop
            br 1 (;@3;)
          end
        end
        local.get 0
        i32.load offset=16
        local.tee 3
        i64.load offset=136
        local.set 1
        local.get 3
        i64.const 17179869184
        i64.store offset=136
        local.get 2
        local.get 1
        i64.store
        local.get 0
        local.get 2
        i64.load offset=104
        local.tee 15
        i64.const 12884901888
        i32.const 1
        local.get 2
        call $fn_28
        local.set 1
        local.get 0
        local.get 2
        i64.load
        call $fn_19
        local.get 0
        local.get 9
        local.get 1
        local.get 1
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        local.tee 3
        select
        call $fn_19
        i64.const 25769803776
        local.get 9
        local.get 3
        select
        local.set 9
        local.get 2
        i64.load offset=96
        local.set 12
      end
      local.get 0
      local.get 17
      call $fn_19
      local.get 0
      local.get 5
      call $fn_19
      local.get 0
      local.get 2
      i64.load offset=80
      call $fn_19
      local.get 0
      local.get 10
      call $fn_19
      local.get 0
      local.get 7
      call $fn_19
      local.get 0
      local.get 12
      call $fn_19
      local.get 0
      local.get 15
      call $fn_19
    end
    local.get 2
    i32.const 112
    i32.add
    global.set 0
    local.get 9)
  ;; Function 989
  ;; Initial table slot: 75
  (func $fn_989 (type 15) (param i32 i64 i32 i32 i32 i32) (result i64)
    local.get 5
    i64.load
    local.tee 1
    i64.const -38654705664
    i64.ge_u
    if  ;; label = @1
      local.get 1
      i32.wrap_i64
      local.tee 2
      local.get 2
      i32.load
      i32.const 1
      i32.add
      i32.store
    end
    local.get 0
    local.get 1
    call $fn_138
    i64.const 25769803776)
  ;; Function 990
  ;; Initial table slot: 74
  (func $fn_990 (type 15) (param i32 i64 i32 i32 i32 i32) (result i64)
    (local i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 5
    i64.load
    local.set 6
    local.get 2
    local.get 0
    local.get 5
    i64.load offset=8
    i64.const 12884901888
    i32.const 0
    i32.const 0
    call $fn_28
    local.tee 1
    i64.store offset=8
    block  ;; label = @1
      local.get 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      local.get 0
      local.get 6
      local.get 2
      local.get 2
      i32.const 8
      i32.add
      i32.const 0
      call $via_QTS_Eval_241
      local.set 6
      local.get 0
      local.get 2
      i64.load offset=8
      call $fn_19
      local.get 6
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      if  ;; label = @2
        local.get 6
        local.set 1
        br 1 (;@1;)
      end
      local.get 2
      local.get 0
      i32.const 75
      i32.const 76
      local.get 4
      select
      i32.const 0
      i32.const 0
      i32.const 1
      local.get 3
      call $fn_111
      local.tee 7
      i64.store
      i64.const 25769803776
      local.set 1
      local.get 0
      local.get 7
      i64.const 25769803776
      i64.ne
      if (result i64)  ;; label = @2
        local.get 0
        local.get 6
        i32.const 131
        i32.const 1
        local.get 2
        call $fn_317
        local.set 1
        local.get 2
        i64.load
      else
        local.get 6
      end
      call $fn_19
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 991
  ;; Initial table slot: 217
  (func $fn_991 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 3
    i64.load
    local.set 4
    block  ;; label = @1
      local.get 0
      local.get 1
      i64.const 12884901888
      call $via_QTS_Eval_275
      local.tee 5
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        local.get 4
        call $fn_48
        i32.eqz
        if  ;; label = @3
          local.get 4
          i64.const -38654705664
          i64.ge_u
          if  ;; label = @4
            local.get 4
            i32.wrap_i64
            local.tee 3
            local.get 3
            i32.load
            i32.const 2
            i32.add
            i32.store
          end
          local.get 2
          local.get 4
          i64.store offset=24
          local.get 2
          local.get 4
          i64.store offset=16
          br 1 (;@2;)
        end
        local.get 2
        local.get 4
        i64.store offset=8
        local.get 2
        local.get 5
        i64.store
        i32.const 0
        local.set 3
        loop  ;; label = @3
          local.get 3
          i32.const 2
          i32.eq
          br_if 1 (;@2;)
          local.get 2
          i32.const 16
          i32.add
          local.get 3
          i32.const 3
          i32.shl
          i32.add
          local.get 0
          i32.const 74
          i32.const 1
          local.get 3
          i32.const 2
          local.get 2
          call $fn_111
          local.tee 4
          i64.store
          local.get 4
          i64.const 25769803776
          i64.eq
          if  ;; label = @4
            local.get 3
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 0
              local.get 2
              i64.load offset=16
              call $fn_19
            end
            local.get 0
            local.get 5
            call $fn_19
            i64.const 25769803776
            local.set 5
            br 3 (;@1;)
          else
            local.get 3
            i32.const 1
            i32.add
            local.set 3
            br 1 (;@3;)
          end
          unreachable
        end
        unreachable
      end
      local.get 0
      local.get 5
      call $fn_19
      local.get 0
      local.get 1
      i32.const 131
      i32.const 2
      local.get 2
      i32.const 16
      i32.add
      call $via_QTS_Eval_288
      local.set 5
      local.get 0
      local.get 2
      i64.load offset=16
      call $fn_19
      local.get 0
      local.get 2
      i64.load offset=24
      call $fn_19
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0
    local.get 5)
  ;; Function 992
  ;; Initial table slot: 9
  (func $fn_992 (type 50) (param i32 i64 i32 i32 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 7
    global.set 0
    local.get 7
    i32.const 24
    i32.add
    i32.const 0
    i32.const 72
    memory.fill
    local.get 7
    local.get 2
    i32.store offset=52
    local.get 7
    local.get 4
    i32.store offset=12
    local.get 7
    local.get 0
    i32.store offset=8
    local.get 7
    local.get 2
    local.get 3
    i32.add
    local.tee 3
    i32.store offset=56
    local.get 7
    local.get 2
    i32.store offset=48
    local.get 7
    local.get 2
    i32.store offset=88
    local.get 7
    local.get 2
    i32.store offset=76
    local.get 7
    local.get 2
    i32.store offset=20
    local.get 7
    i32.const 32
    i32.store offset=16
    local.get 7
    i32.const 52
    i32.add
    local.get 3
    call $via_QTS_Eval_778
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 5
                            i32.const 3
                            i32.and
                            local.tee 8
                            i32.const 2
                            i32.eq
                            if  ;; label = @13
                              local.get 0
                              i32.load offset=16
                              i32.load offset=148
                              local.tee 11
                              i32.eqz
                              br_if 4 (;@9;)
                              local.get 11
                              i64.load offset=8
                              local.tee 14
                              i64.const -4294967297
                              i64.le_u
                              br_if 3 (;@10;)
                              local.get 14
                              i32.wrap_i64
                              local.tee 2
                              i32.load16_u offset=6
                              call $fn_255
                              i32.eqz
                              br_if 2 (;@11;)
                              local.get 2
                              i32.load offset=36
                              local.set 12
                              local.get 2
                              i32.load offset=32
                              local.tee 2
                              i32.load8_u offset=16
                              local.set 3
                              br 1 (;@12;)
                            end
                            local.get 8
                            i32.const 1
                            i32.ne
                            if  ;; label = @13
                              local.get 5
                              i32.const 3
                              i32.shr_u
                              i32.const 1
                              i32.and
                              local.set 3
                              i32.const 0
                              local.set 2
                              br 1 (;@12;)
                            end
                            i64.const 25769803776
                            local.set 14
                            local.get 0
                            local.get 4
                            call $fn_139
                            local.tee 9
                            i32.eqz
                            br_if 11 (;@1;)
                            i32.const 1
                            local.set 3
                            i32.const 0
                            local.set 2
                            local.get 0
                            local.get 9
                            call $via_QTS_bjson_decode_657
                            local.tee 9
                            i32.eqz
                            br_if 11 (;@1;)
                          end
                          local.get 0
                          i32.const 0
                          i32.const 1
                          i32.const 0
                          local.get 4
                          local.get 7
                          i32.load offset=48
                          local.get 7
                          i32.const 76
                          i32.add
                          call $fn_386
                          local.tee 4
                          i32.eqz
                          br_if 7 (;@4;)
                          local.get 7
                          local.get 4
                          i32.store offset=60
                          local.get 4
                          local.get 8
                          i32.const 2
                          i32.ne
                          local.tee 10
                          i32.store offset=76
                          local.get 4
                          local.get 8
                          i32.store offset=36
                          block  ;; label = @12
                            local.get 10
                            i32.eqz
                            if  ;; label = @13
                              local.get 4
                              local.get 2
                              i32.load16_u offset=17 align=1
                              i32.const 6
                              i32.shr_u
                              i32.const 1
                              i32.and
                              i32.store offset=80
                              local.get 4
                              local.get 2
                              i32.load16_u offset=17 align=1
                              i32.const 7
                              i32.shr_u
                              i32.const 1
                              i32.and
                              i32.store offset=84
                              local.get 4
                              local.get 2
                              i32.load8_u offset=18
                              i32.const 1
                              i32.and
                              i32.store offset=88
                              local.get 2
                              i32.load16_u offset=17 align=1
                              local.set 8
                              local.get 4
                              i32.const 84
                              i32.store offset=108
                              local.get 4
                              local.get 3
                              i32.store8 offset=106
                              local.get 4
                              local.get 8
                              i32.const 9
                              i32.shr_u
                              i32.const 1
                              i32.and
                              i32.store offset=92
                              br 1 (;@12;)
                            end
                            local.get 4
                            i32.const 84
                            i32.store offset=108
                            local.get 4
                            local.get 3
                            i32.store8 offset=106
                            local.get 4
                            i64.const 4294967296
                            i64.store offset=88 align=4
                            local.get 4
                            i64.const 0
                            i64.store offset=80 align=4
                            local.get 2
                            i32.eqz
                            br_if 5 (;@7;)
                          end
                          local.get 2
                          i32.load offset=64
                          local.set 3
                          local.get 2
                          i32.load16_u offset=42
                          local.set 8
                          local.get 2
                          i32.load16_u offset=40
                          local.set 10
                          local.get 4
                          i32.const 0
                          i32.store offset=320
                          local.get 4
                          i32.const 0
                          i32.store offset=328
                          local.get 4
                          local.get 3
                          local.get 8
                          local.get 10
                          i32.add
                          i32.add
                          local.tee 3
                          i32.store offset=324
                          local.get 3
                          i32.eqz
                          br_if 4 (;@7;)
                          local.get 4
                          local.get 0
                          local.get 3
                          i32.const 3
                          i32.shl
                          call $fn_39
                          local.tee 3
                          i32.store offset=328
                          local.get 3
                          i32.eqz
                          br_if 5 (;@6;)
                          loop  ;; label = @12
                            local.get 6
                            i32.const 0
                            i32.ge_s
                            if  ;; label = @13
                              local.get 2
                              i32.load offset=32
                              local.get 6
                              i32.const 12
                              i32.mul
                              i32.add
                              local.get 2
                              i32.load16_u offset=40
                              i32.const 12
                              i32.mul
                              i32.add
                              local.tee 3
                              i32.load8_u offset=8
                              i32.const 8
                              i32.and
                              if  ;; label = @14
                                local.get 4
                                local.get 4
                                i32.load offset=320
                                local.tee 8
                                i32.const 1
                                i32.add
                                i32.store offset=320
                                local.get 0
                                local.get 4
                                i32.load offset=328
                                local.get 8
                                i32.const 3
                                i32.shl
                                i32.add
                                local.get 3
                                local.get 6
                                call $fn_489
                              end
                              local.get 3
                              i32.load offset=4
                              local.set 6
                              br 1 (;@12;)
                            end
                          end
                          i32.const 0
                          local.set 3
                          local.get 6
                          i32.const -2
                          i32.eq
                          if  ;; label = @12
                            loop  ;; label = @13
                              local.get 3
                              local.get 2
                              i32.load16_u offset=42
                              i32.ge_u
                              br_if 5 (;@8;)
                              block  ;; label = @14
                                local.get 2
                                i32.load offset=32
                                local.get 3
                                i32.const 12
                                i32.mul
                                i32.add
                                local.get 2
                                i32.load16_u offset=40
                                i32.const 12
                                i32.mul
                                i32.add
                                local.tee 6
                                i32.load8_u offset=8
                                local.tee 8
                                i32.const 8
                                i32.and
                                br_if 0 (;@14;)
                                local.get 6
                                i32.load
                                local.get 8
                                i32.const 4
                                i32.shr_u
                                call $fn_655
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 4
                                local.get 4
                                i32.load offset=320
                                local.tee 8
                                i32.const 1
                                i32.add
                                i32.store offset=320
                                local.get 0
                                local.get 4
                                i32.load offset=328
                                local.get 8
                                i32.const 3
                                i32.shl
                                i32.add
                                local.get 6
                                local.get 3
                                call $fn_489
                              end
                              local.get 3
                              i32.const 1
                              i32.add
                              local.set 3
                              br 0 (;@13;)
                            end
                            unreachable
                          end
                          loop  ;; label = @12
                            local.get 2
                            i32.load16_u offset=40
                            local.get 3
                            i32.le_u
                            if  ;; label = @13
                              i32.const 0
                              local.set 3
                              loop  ;; label = @14
                                local.get 3
                                local.get 2
                                i32.load16_u offset=42
                                i32.ge_u
                                br_if 6 (;@8;)
                                block  ;; label = @15
                                  local.get 2
                                  i32.load offset=32
                                  local.get 3
                                  i32.const 12
                                  i32.mul
                                  i32.add
                                  local.get 2
                                  i32.load16_u offset=40
                                  i32.const 12
                                  i32.mul
                                  i32.add
                                  local.tee 6
                                  i32.load8_u offset=8
                                  i32.const 8
                                  i32.and
                                  br_if 0 (;@15;)
                                  local.get 6
                                  i32.load
                                  i32.const 85
                                  i32.eq
                                  br_if 0 (;@15;)
                                  local.get 4
                                  local.get 4
                                  i32.load offset=320
                                  local.tee 8
                                  i32.const 1
                                  i32.add
                                  i32.store offset=320
                                  local.get 0
                                  local.get 4
                                  i32.load offset=328
                                  local.get 8
                                  i32.const 3
                                  i32.shl
                                  i32.add
                                  local.get 6
                                  local.get 3
                                  call $fn_489
                                end
                                local.get 3
                                i32.const 1
                                i32.add
                                local.set 3
                                br 0 (;@14;)
                              end
                              unreachable
                            else
                              local.get 4
                              local.get 4
                              i32.load offset=320
                              local.tee 6
                              i32.const 1
                              i32.add
                              i32.store offset=320
                              local.get 2
                              i32.load offset=32
                              local.set 8
                              local.get 4
                              i32.load offset=328
                              local.get 6
                              i32.const 3
                              i32.shl
                              i32.add
                              local.tee 6
                              local.get 3
                              i32.store16 offset=2
                              local.get 6
                              local.get 6
                              i32.load16_u
                              i32.const 61664
                              i32.and
                              i32.const 1
                              i32.or
                              i32.store16
                              local.get 6
                              local.get 0
                              local.get 8
                              local.get 3
                              i32.const 12
                              i32.mul
                              i32.add
                              i32.load
                              call $fn_32
                              i32.store offset=4
                              local.get 3
                              i32.const 1
                              i32.add
                              local.set 3
                              br 1 (;@12;)
                            end
                            unreachable
                          end
                          unreachable
                        end
                        i32.const 22781
                        i32.const 18527
                        i32.const 36613
                        i32.const 12610
                        call $host_b
                        unreachable
                      end
                      i32.const 19490
                      i32.const 18527
                      i32.const 36611
                      i32.const 12610
                      call $host_b
                      unreachable
                    end
                    i32.const 19943
                    i32.const 18527
                    i32.const 36610
                    i32.const 12610
                    call $host_b
                    unreachable
                  end
                  i32.const 0
                  local.set 3
                  loop  ;; label = @8
                    local.get 3
                    local.get 2
                    i32.load offset=64
                    i32.ge_s
                    br_if 1 (;@7;)
                    local.get 2
                    i32.load offset=36
                    local.get 3
                    i32.const 3
                    i32.shl
                    i32.add
                    local.tee 8
                    i32.load16_u
                    i32.const 7
                    i32.and
                    i32.const 3
                    i32.sub
                    i32.const 3
                    i32.ge_u
                    if  ;; label = @9
                      local.get 4
                      local.get 4
                      i32.load offset=320
                      local.tee 6
                      i32.const 1
                      i32.add
                      i32.store offset=320
                      local.get 4
                      i32.load offset=328
                      local.get 6
                      i32.const 3
                      i32.shl
                      i32.add
                      local.tee 6
                      local.get 6
                      i32.load16_u
                      i32.const -8
                      i32.and
                      i32.const 2
                      i32.or
                      local.tee 10
                      i32.store16
                      local.get 6
                      local.get 10
                      i32.const -22
                      i32.and
                      local.get 8
                      i32.load16_u
                      i32.const 16
                      i32.and
                      i32.or
                      local.tee 10
                      i32.store16
                      local.get 6
                      local.get 10
                      i32.const -14
                      i32.and
                      local.get 8
                      i32.load16_u
                      i32.const 8
                      i32.and
                      i32.or
                      local.tee 10
                      i32.store16
                      local.get 8
                      i32.load16_u
                      local.set 13
                      local.get 6
                      local.get 3
                      i32.store16 offset=2
                      local.get 6
                      local.get 10
                      i32.const 61690
                      i32.and
                      local.get 13
                      i32.const 3840
                      i32.and
                      i32.or
                      i32.store16
                      local.get 6
                      local.get 0
                      local.get 8
                      i32.load offset=4
                      call $fn_32
                      i32.store offset=4
                    end
                    local.get 3
                    i32.const 1
                    i32.add
                    local.set 3
                    br 0 (;@8;)
                  end
                  unreachable
                end
                local.get 4
                local.get 9
                i32.store offset=412
                local.get 9
                i32.eqz
                local.set 2
                local.get 5
                i32.const 128
                i32.and
                local.get 9
                i32.or
                if  ;; label = @7
                  local.get 4
                  i32.const 2
                  i32.store8 offset=104
                  local.get 4
                  i32.const 1
                  i32.store offset=100
                end
                local.get 7
                local.get 2
                i32.store offset=68
                local.get 7
                local.get 9
                i32.const 0
                i32.ne
                i32.store offset=64
                local.get 7
                i32.const 8
                i32.add
                local.tee 3
                call $fn_113
                drop
                local.get 4
                local.get 4
                i32.load offset=188
                i32.store offset=240
                local.get 7
                i32.load offset=60
                local.set 2
                local.get 3
                call $fn_23
                br_if 0 (;@6;)
                local.get 3
                call $fn_654
                br_if 0 (;@6;)
                i32.const 1
                local.set 3
                local.get 2
                local.get 2
                i32.load offset=36
                i32.const 2
                i32.ge_u
                if (result i32)  ;; label = @7
                  local.get 2
                  i32.load8_u offset=106
                  i32.const -1
                  i32.xor
                  i32.const 1
                  i32.and
                else
                  i32.const 1
                end
                i32.store offset=40
                local.get 7
                i32.load offset=64
                i32.eqz
                if  ;; label = @7
                  local.get 2
                  local.get 7
                  i32.load offset=8
                  local.get 2
                  i32.const 85
                  call $fn_83
                  local.tee 3
                  i32.store offset=164
                  local.get 3
                  i32.const 0
                  i32.lt_s
                  br_if 1 (;@6;)
                end
                loop  ;; label = @7
                  local.get 7
                  i32.load offset=16
                  i32.const -86
                  i32.eq
                  br_if 2 (;@5;)
                  local.get 7
                  i32.const 8
                  i32.add
                  call $fn_653
                  i32.eqz
                  br_if 0 (;@7;)
                end
              end
              local.get 7
              i32.const 8
              i32.add
              local.get 7
              i32.const 16
              i32.add
              call $via_QTS_Dump_269
              local.get 0
              local.get 4
              call $fn_385
              br 1 (;@4;)
            end
            i32.const 0
            local.set 3
            local.get 7
            i32.const 8
            i32.add
            local.get 7
            i32.load offset=64
            if (result i32)  ;; label = @5
              i32.const 0
            else
              local.get 7
              i32.load offset=60
              local.set 3
              block  ;; label = @6
                local.get 2
                i32.load8_u offset=104
                i32.const 2
                i32.eq
                if  ;; label = @7
                  local.get 3
                  i32.const 11
                  call $fn_20
                  local.get 7
                  i32.load offset=60
                  i32.const 17
                  call $fn_20
                  local.get 7
                  i32.load offset=60
                  i32.const 85
                  call $fn_20
                  local.get 7
                  i32.load offset=60
                  i32.const 256
                  i32.add
                  local.get 2
                  i32.load16_u offset=164
                  call $via_QTS_bjson_encode_26
                  local.get 7
                  i32.load offset=60
                  i32.const 63
                  call $fn_20
                  local.get 7
                  i32.const 8
                  i32.add
                  i32.const 68
                  call $fn_29
                  br 1 (;@6;)
                end
                local.get 3
                i32.const 85
                call $fn_20
                local.get 7
                i32.load offset=60
                i32.const 256
                i32.add
                local.get 2
                i32.load16_u offset=164
                call $via_QTS_bjson_encode_26
              end
              i32.const 1
            end
            call $fn_268
            local.get 9
            if  ;; label = @5
              local.get 9
              local.get 4
              i32.load offset=416
              i32.store8 offset=100
            end
            local.get 0
            local.get 4
            call $fn_652
            local.tee 14
            i64.const 25769803776
            i64.eq
            br_if 0 (;@4;)
            local.get 9
            if  ;; label = @5
              local.get 9
              local.get 14
              i64.store offset=88
              local.get 0
              local.get 9
              call $fn_527
              i32.const 0
              i32.lt_s
              br_if 2 (;@3;)
              local.get 9
              local.get 9
              i32.load
              i32.const 1
              i32.add
              i32.store
              local.get 9
              i64.extend_i32_u
              i64.const -12884901888
              i64.or
              local.set 14
            end
            local.get 5
            i32.const 32
            i32.and
            br_if 3 (;@1;)
            local.get 0
            local.get 14
            local.get 1
            local.get 12
            local.get 11
            call $via_QTS_Eval_688
            local.set 14
            br 3 (;@1;)
          end
          local.get 9
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 0
        local.get 9
        i64.extend_i32_u
        i64.const -12884901888
        i64.or
        call $fn_19
      end
      i64.const 25769803776
      local.set 14
    end
    local.get 7
    i32.const 96
    i32.add
    global.set 0
    local.get 14)
  ;; Function 993
  ;; Initial table slot: 216
  (func $fn_993 (type 2) (param i32 i64 i32 i32) (result i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i64.const 12884901888
    i64.store
    local.get 2
    local.get 3
    i64.load
    i64.store offset=8
    local.get 0
    local.get 1
    i32.const 131
    i32.const 2
    local.get 2
    call $via_QTS_Eval_288
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 994
  ;; Initial table slot: 218
  (func $fn_994 (type 2) (param i32 i64 i32 i32) (result i64)
    local.get 1
    i64.const -38654705664
    i64.ge_u
    if  ;; label = @1
      local.get 1
      i32.wrap_i64
      local.tee 0
      local.get 0
      i32.load
      i32.const 1
      i32.add
      i32.store
    end
    local.get 1)
  ;; Function 995
  ;; Initial table slot: 73
  (func $fn_995 (type 15) (param i32 i64 i32 i32 i32 i32) (result i64)
    local.get 3
    i64.load
    local.tee 1
    i64.const -38654705664
    i64.ge_u
    if  ;; label = @1
      local.get 1
      i32.wrap_i64
      local.tee 2
      local.get 2
      i32.load
      i32.const 1
      i32.add
      i32.store
    end
    local.get 0
    local.get 1
    call $fn_138
    local.get 0
    local.get 5
    i64.load
    i32.const 1
    call $fn_68
    drop
    i64.const 25769803776)
  ;; Function 996
  ;; Initial table slot: 72
  (func $fn_996 (type 15) (param i32 i64 i32 i32 i32 i32) (result i64)
    local.get 3
    i64.load
    local.tee 1
    i64.const -38654705664
    i64.ge_u
    if  ;; label = @1
      local.get 1
      i32.wrap_i64
      local.tee 2
      local.get 2
      i32.load
      i32.const 1
      i32.add
      i32.store
    end
    local.get 0
    local.get 1
    local.get 0
    local.get 5
    i64.load
    call $fn_274
    call $fn_395)
  ;; Function 997
  ;; Initial table slot: 219
  (func $fn_997 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i64 i64 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 5
    global.set 0
    block (result i64)  ;; label = @1
      i64.const 25769803776
      local.get 0
      local.get 5
      i32.const 32
      i32.add
      call $fn_287
      local.tee 10
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      drop
      block  ;; label = @2
        block  ;; label = @3
          block (result i32)  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  i64.const -4294967296
                  i64.lt_u
                  br_if 0 (;@7;)
                  local.get 1
                  i32.wrap_i64
                  local.tee 6
                  i32.load16_u offset=6
                  i32.const 57
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 6
                  i32.load offset=32
                  local.tee 6
                  br_if 1 (;@6;)
                end
                local.get 0
                i32.const 8885
                i32.const 0
                call $fn_22
                br 1 (;@5;)
              end
              block  ;; label = @6
                local.get 4
                i32.eqz
                if  ;; label = @7
                  local.get 6
                  i64.load offset=8
                  local.tee 8
                  i64.const -38654705664
                  i64.lt_u
                  br_if 1 (;@6;)
                  local.get 8
                  i32.wrap_i64
                  local.tee 7
                  local.get 7
                  i32.load
                  i32.const 1
                  i32.add
                  i32.store
                  br 1 (;@6;)
                end
                local.get 0
                local.get 6
                i64.load
                local.tee 1
                i32.const 6
                i32.const 23
                local.get 4
                i32.const 1
                i32.eq
                select
                local.get 1
                i32.const 0
                call $fn_24
                local.tee 8
                i64.const -4294967296
                i64.and
                local.tee 1
                i64.const 8589934592
                i64.ne
                if  ;; label = @7
                  local.get 1
                  i64.const 25769803776
                  i64.eq
                  br_if 2 (;@5;)
                  local.get 1
                  i64.const 12884901888
                  i64.ne
                  br_if 1 (;@6;)
                end
                local.get 4
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 3
                  i64.load
                  local.tee 1
                  i64.const -38654705664
                  i64.ge_u
                  if  ;; label = @8
                    local.get 1
                    i32.wrap_i64
                    local.tee 2
                    local.get 2
                    i32.load
                    i32.const 1
                    i32.add
                    i32.store
                  end
                  local.get 0
                  local.get 1
                  i32.const 1
                  call $fn_395
                  local.set 8
                  local.get 5
                  i32.const 32
                  i32.add
                  br 3 (;@4;)
                end
                local.get 0
                local.get 6
                i64.load
                i32.const 0
                call $fn_68
                br_if 1 (;@5;)
                local.get 0
                i32.const 16894
                i32.const 0
                call $fn_22
                br 1 (;@5;)
              end
              local.get 5
              local.get 0
              local.get 6
              i64.load
              local.get 8
              local.get 2
              i32.const 0
              i32.gt_s
              local.get 3
              local.get 5
              i32.const 20
              i32.add
              local.tee 2
              call $fn_416
              local.tee 1
              i64.store offset=24
              local.get 0
              local.get 8
              call $fn_19
              local.get 1
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.eq
              br_if 0 (;@5;)
              local.get 5
              i32.load offset=20
              i32.const 2
              i32.eq
              if  ;; label = @6
                local.get 5
                local.get 0
                local.get 1
                local.get 2
                call $fn_745
                local.tee 8
                i64.store offset=24
                local.get 0
                local.get 1
                call $fn_19
                local.get 8
                i64.const 25769803776
                i64.eq
                br_if 1 (;@5;)
              end
              local.get 0
              local.get 0
              i64.load offset=96
              local.get 5
              local.get 5
              i32.const 24
              i32.add
              i32.const 0
              call $via_QTS_Eval_241
              local.tee 1
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.ne
              br_if 2 (;@3;)
              local.get 0
              local.get 5
              i64.load offset=24
              call $fn_19
              local.get 4
              i32.const 1
              i32.eq
              br_if 0 (;@5;)
              local.get 5
              i32.load offset=20
              br_if 0 (;@5;)
              local.get 0
              local.get 6
              i64.load
              i32.const 1
              call $fn_68
              drop
            end
            local.get 0
            i32.load offset=16
            local.tee 2
            i64.load offset=136
            local.set 8
            local.get 2
            i64.const 17179869184
            i64.store offset=136
            local.get 5
            i32.const 32
            i32.add
            i32.const 8
            i32.or
          end
          local.set 4
          local.get 5
          local.get 8
          i64.store offset=56
          local.get 0
          local.get 4
          i64.load
          i64.const 12884901888
          i32.const 1
          local.get 5
          i32.const 56
          i32.add
          call $fn_28
          local.set 1
          local.get 0
          local.get 5
          i64.load offset=56
          call $fn_19
          local.get 0
          local.get 1
          call $fn_19
          local.get 0
          local.get 5
          i64.load offset=32
          call $fn_19
          local.get 5
          i64.load offset=40
          local.set 1
          local.get 10
          local.set 9
          br 1 (;@2;)
        end
        local.get 5
        local.get 5
        i32.load offset=20
        i32.const 0
        i32.ne
        i64.extend_i32_u
        i64.const 4294967296
        i64.or
        i64.store offset=56
        local.get 5
        local.get 0
        i32.const 72
        i32.const 1
        i32.const 0
        i32.const 1
        local.get 5
        i32.const 56
        i32.add
        call $fn_111
        local.tee 8
        i64.store
        block  ;; label = @3
          block  ;; label = @4
            local.get 8
            i64.const 25769803776
            i64.eq
            if  ;; label = @5
              local.get 1
              local.set 8
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 4
              i32.const 1
              i32.ne
              if  ;; label = @6
                local.get 5
                i32.load offset=20
                i32.eqz
                br_if 1 (;@5;)
              end
              i64.const 12884901888
              local.set 9
              local.get 5
              i64.const 12884901888
              i64.store offset=8
              br 2 (;@3;)
            end
            local.get 5
            local.get 6
            i64.load
            i64.store offset=56
            local.get 5
            local.get 0
            i32.const 73
            i32.const 1
            i32.const 0
            i32.const 1
            local.get 5
            i32.const 56
            i32.add
            call $fn_111
            local.tee 9
            i64.store offset=8
            local.get 9
            i64.const 25769803776
            i64.ne
            br_if 1 (;@3;)
            local.get 0
            local.get 1
            call $fn_19
          end
          local.get 0
          local.get 8
          call $fn_19
          local.get 0
          local.get 5
          i64.load offset=24
          call $fn_19
          local.get 0
          local.get 5
          i64.load offset=32
          call $fn_19
          local.get 0
          local.get 5
          i64.load offset=40
          call $fn_19
          i64.const 25769803776
          local.set 9
          local.get 10
          local.set 1
          br 1 (;@2;)
        end
        local.get 0
        local.get 5
        i64.load offset=24
        call $fn_19
        local.get 0
        local.get 1
        local.get 5
        local.get 5
        i32.const 32
        i32.add
        call $via_QTS_Eval_324
        local.set 2
        local.get 0
        local.get 8
        call $fn_19
        local.get 0
        local.get 9
        call $fn_19
        local.get 0
        local.get 1
        call $fn_19
        local.get 0
        local.get 5
        i64.load offset=32
        call $fn_19
        local.get 0
        local.get 5
        i64.load offset=40
        call $fn_19
        i64.const 25769803776
        local.set 9
        local.get 10
        local.tee 1
        local.get 2
        i32.eqz
        br_if 1 (;@1;)
        drop
      end
      local.get 0
      local.get 1
      call $fn_19
      local.get 9
    end
    local.get 5
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 998
  ;; Initial table slot: 71
  (func $fn_998 (type 15) (param i32 i64 i32 i32 i32 i32) (result i64)
    (local i32)
    i32.const 0
    local.set 2
    block  ;; label = @1
      local.get 5
      i64.load
      local.tee 1
      i64.const -4294967296
      i64.lt_u
      br_if 0 (;@1;)
      local.get 1
      i32.wrap_i64
      local.tee 5
      i32.load16_u offset=6
      i32.const 59
      i32.ne
      br_if 0 (;@1;)
      local.get 5
      i32.load offset=32
      local.set 2
    end
    local.get 4
    i32.const 1
    i32.and
    local.set 5
    local.get 2
    i32.load offset=4
    local.set 6
    local.get 3
    i64.load
    local.set 1
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          i32.const 2
          i32.ge_s
          if  ;; label = @4
            local.get 6
            i32.const -2
            i32.and
            i32.const 4
            i32.ne
            br_if 2 (;@2;)
            local.get 2
            i32.const 5
            i32.store offset=4
            local.get 5
            if  ;; label = @5
              local.get 0
              local.get 2
              i32.load offset=16
              local.get 1
              call $fn_487
              br 2 (;@3;)
            end
            local.get 0
            local.get 2
            local.get 1
            i32.const 1
            call $fn_383
            br 1 (;@3;)
          end
          local.get 6
          i32.const 3
          i32.ne
          br_if 2 (;@1;)
          local.get 2
          i32.load offset=8
          local.tee 3
          local.get 5
          i32.store offset=28
          block  ;; label = @4
            local.get 5
            if  ;; label = @5
              local.get 1
              i64.const -38654705664
              i64.ge_u
              if  ;; label = @6
                local.get 1
                i32.wrap_i64
                local.tee 3
                local.get 3
                i32.load
                i32.const 1
                i32.add
                i32.store
              end
              local.get 0
              local.get 1
              call $fn_138
              br 1 (;@4;)
            end
            local.get 1
            i64.const -38654705664
            i64.ge_u
            if  ;; label = @5
              local.get 1
              i32.wrap_i64
              local.tee 4
              local.get 4
              i32.load
              i32.const 1
              i32.add
              i32.store
            end
            local.get 3
            i32.load offset=96
            i32.const 8
            i32.sub
            local.get 1
            i64.store
          end
          local.get 0
          local.get 2
          call $fn_647
        end
        i64.const 12884901888
        return
      end
      i32.const 20573
      i32.const 18527
      i32.const 21096
      i32.const 10840
      call $host_b
      unreachable
    end
    i32.const 20074
    i32.const 18527
    i32.const 21105
    i32.const 10840
    call $host_b
    unreachable)
  ;; Function 999
  ;; Initial table slot: 220
  (func $fn_999 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 1
      i64.const -4294967296
      i64.lt_u
      br_if 0 (;@1;)
      local.get 1
      i32.wrap_i64
      local.tee 5
      i32.load16_u offset=6
      i32.const 59
      i32.ne
      br_if 0 (;@1;)
      local.get 5
      i32.load offset=32
      local.set 6
    end
    block  ;; label = @1
      local.get 0
      local.get 2
      i32.const 16
      i32.add
      call $fn_287
      local.tee 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.ne
      if  ;; label = @2
        local.get 6
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 6576
          i32.const 0
          call $fn_22
          local.get 0
          i32.load offset=16
          local.tee 3
          i64.load offset=136
          local.set 7
          local.get 3
          i64.const 17179869184
          i64.store offset=136
          local.get 2
          local.get 7
          i64.store offset=8
          local.get 0
          local.get 2
          i64.load offset=24
          local.tee 7
          i64.const 12884901888
          i32.const 1
          local.get 2
          i32.const 8
          i32.add
          call $fn_28
          local.set 8
          local.get 0
          local.get 2
          i64.load offset=8
          call $fn_19
          local.get 0
          local.get 8
          call $fn_19
          local.get 0
          local.get 2
          i64.load offset=16
          call $fn_19
          local.get 0
          local.get 7
          call $fn_19
          br 2 (;@1;)
        end
        local.get 0
        i32.const 48
        call $fn_63
        local.tee 5
        if  ;; label = @3
          local.get 5
          local.get 4
          i32.store offset=8
          local.get 3
          i64.load
          local.tee 7
          i64.const -38654705664
          i64.ge_u
          if  ;; label = @4
            local.get 7
            i32.wrap_i64
            local.tee 3
            local.get 3
            i32.load
            i32.const 1
            i32.add
            i32.store
          end
          local.get 5
          local.get 7
          i64.store offset=16
          local.get 1
          i64.const -38654705664
          i64.ge_u
          if  ;; label = @4
            local.get 1
            i32.wrap_i64
            local.tee 3
            local.get 3
            i32.load
            i32.const 1
            i32.add
            i32.store
          end
          local.get 5
          local.get 1
          i64.store offset=24
          local.get 5
          local.get 2
          i64.load offset=16
          i64.store offset=32
          local.get 5
          local.get 2
          i64.load offset=24
          i64.store offset=40
          local.get 6
          i32.load offset=12
          local.tee 3
          local.get 5
          i32.store offset=4
          local.get 5
          local.get 6
          i32.const 12
          i32.add
          i32.store offset=4
          local.get 5
          local.get 3
          i32.store
          local.get 6
          local.get 5
          i32.store offset=12
          local.get 6
          i32.load offset=4
          i32.const 3
          i32.eq
          br_if 2 (;@1;)
          local.get 0
          local.get 6
          call $fn_647
          br 2 (;@1;)
        end
        local.get 0
        local.get 2
        i64.load offset=16
        call $fn_19
        local.get 0
        local.get 2
        i64.load offset=24
        call $fn_19
        local.get 0
        local.get 1
        call $fn_19
      end
      i64.const 25769803776
      local.set 1
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0
    local.get 1)

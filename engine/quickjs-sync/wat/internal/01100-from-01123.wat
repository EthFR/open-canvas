  ;; Function 1123
  ;; Initial table slot: 56
  (func $fn_1123 (type 15) (param i32 i64 i32 i32 i32 i32) (result i64)
    (local i64 i64 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.get 1
        i32.const 45
        call $via_QTS_Eval_44
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        i64.const 12884901888
        local.set 1
        block  ;; label = @3
          local.get 2
          i64.load
          local.tee 6
          i64.const -4294967296
          i64.and
          i64.const 12884901888
          i64.ne
          if  ;; label = @4
            block (result i32)  ;; label = @5
              block  ;; label = @6
                local.get 6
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
                  local.get 3
                  call $via_QTS_bjson_decode_93
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 0
                  call $via_QTS_bjson_decode_147
                  br 5 (;@2;)
                end
                local.get 0
                local.get 5
                i32.const 28
                i32.add
                local.tee 3
                local.get 6
                call $fn_219
                br_if 4 (;@2;)
                local.get 3
                br 1 (;@5;)
              end
              local.get 3
              i32.const 40
              i32.add
            end
            local.set 8
            local.get 2
            i32.load offset=12
            local.tee 3
            local.get 8
            i32.load
            i32.lt_u
            br_if 1 (;@3;)
            local.get 0
            local.get 2
            i64.load
            call $fn_19
            local.get 2
            i64.const 12884901888
            i64.store
          end
          local.get 4
          i32.const 1
          i32.store
          br 2 (;@1;)
        end
        local.get 2
        local.get 3
        i32.const 1
        i32.add
        i32.store offset=12
        local.get 4
        i32.const 0
        i32.store
        local.get 2
        i32.load offset=8
        i32.eqz
        if  ;; label = @3
          local.get 3
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            local.get 3
            i64.extend_i32_u
            local.set 1
            br 3 (;@1;)
          end
          i64.const -42949672960
          local.get 3
          f64.convert_i32_u
          i64.reinterpret_f64
          local.tee 1
          i64.const 9221120279990763520
          i64.sub
          local.get 1
          i64.const 9218868437227405312
          i64.gt_u
          select
          local.set 1
          br 2 (;@1;)
        end
        i64.const 25769803776
        local.set 1
        local.get 0
        local.get 2
        i64.load
        local.get 3
        call $fn_163
        local.tee 6
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=8
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 6
          local.set 1
          br 2 (;@1;)
        end
        local.get 5
        local.get 6
        i64.store offset=8
        local.get 5
        local.get 3
        i32.const 0
        i32.ge_s
        if (result i64)  ;; label = @3
          local.get 3
          i64.extend_i32_u
        else
          i64.const -42949672960
          local.get 3
          f64.convert_i32_u
          i64.reinterpret_f64
          local.tee 1
          i64.const 9221120279990763520
          i64.sub
          local.get 1
          i64.const 9218868437227405312
          i64.gt_u
          select
        end
        local.tee 7
        i64.store
        local.get 0
        i32.const 2
        local.get 5
        call $fn_339
        local.set 1
        local.get 0
        local.get 6
        call $fn_19
        local.get 0
        local.get 7
        call $fn_19
        br 1 (;@1;)
      end
      local.get 4
      i32.const 0
      i32.store
      i64.const 25769803776
      local.set 1
    end
    local.get 5
    i32.const 32
    i32.add
    global.set 0
    local.get 1)
  ;; Function 1124
  ;; Initial table slot: 54
  (func $fn_1124 (type 22) (param i32 i32 i32) (result i64)
    (local i32 i32 i32 i64 i64 i64 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 1
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i64.load offset=16
        local.tee 6
        i64.const 32
        i64.shr_u
        i64.const 4294967291
        i64.sub
        i64.const -3
        i64.le_u
        if  ;; label = @3
          local.get 0
          i32.const 23205
          i32.const 0
          call $fn_22
          br 1 (;@2;)
        end
        local.get 2
        i64.load offset=32
        local.set 8
        local.get 2
        i64.load offset=24
        local.set 7
        local.get 0
        local.get 6
        call $fn_206
        local.tee 4
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 4
          br 1 (;@2;)
        end
        local.get 0
        local.get 7
        call $fn_206
        local.tee 5
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              local.get 4
              local.get 5
              local.get 8
              call $fn_728
              local.tee 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              local.get 3
              call $fn_527
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 0
                i32.const 1
                call $fn_762
                br 1 (;@5;)
              end
              local.get 3
              local.get 3
              i32.load
              i32.const 1
              i32.add
              i32.store
              local.get 0
              local.get 3
              i64.extend_i32_u
              i64.const -12884901888
              i64.or
              local.tee 6
              call $via_QTS_Eval_777
              local.tee 8
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.ne
              br_if 1 (;@4;)
            end
            local.get 0
            i32.load offset=16
            local.tee 3
            i64.load offset=136
            local.set 6
            local.get 3
            i64.const 17179869184
            i64.store offset=136
            local.get 1
            local.get 6
            i64.store
            local.get 0
            local.get 0
            local.get 2
            i64.load offset=8
            i64.const 12884901888
            i32.const 1
            local.get 1
            call $fn_28
            call $fn_19
            local.get 0
            local.get 1
            i64.load
            call $fn_19
            br 1 (;@3;)
          end
          local.get 3
          local.get 3
          i32.load
          i32.const 1
          i32.add
          i32.store
          local.get 1
          local.get 2
          i64.load
          i64.store
          local.get 2
          i64.load offset=8
          local.set 7
          local.get 1
          local.get 6
          i64.store offset=16
          local.get 1
          local.get 7
          i64.store offset=8
          local.get 1
          local.get 0
          i32.const 57
          i32.const 0
          i32.const 0
          i32.const 3
          local.get 1
          call $fn_111
          local.tee 7
          i64.store offset=32
          local.get 1
          local.get 0
          i32.const 58
          i32.const 0
          i32.const 0
          i32.const 3
          local.get 1
          call $fn_111
          local.tee 9
          i64.store offset=40
          local.get 0
          local.get 6
          call $fn_19
          local.get 0
          local.get 0
          local.get 8
          local.get 0
          local.get 1
          i32.const 32
          i32.add
          call $via_QTS_Eval_526
          call $fn_19
          local.get 0
          local.get 7
          call $fn_19
          local.get 0
          local.get 9
          call $fn_19
          local.get 0
          local.get 8
          call $fn_19
        end
        local.get 0
        local.get 5
        call $fn_81
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=16
      local.tee 3
      i64.load offset=136
      local.set 6
      local.get 3
      i64.const 17179869184
      i64.store offset=136
      local.get 1
      local.get 6
      i64.store
      local.get 0
      local.get 0
      local.get 2
      i64.load offset=8
      i64.const 12884901888
      i32.const 1
      local.get 1
      call $fn_28
      call $fn_19
      local.get 0
      local.get 1
      i64.load
      call $fn_19
    end
    local.get 0
    local.get 4
    call $fn_81
    local.get 1
    i32.const 48
    i32.add
    global.set 0
    i64.const 12884901888)

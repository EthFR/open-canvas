  ;; Function 1152
  ;; Exports: pa = QTS_Eval
  (func $QTS_Eval (type 26) (param $context i32) (param $source i32) (param $byteLength i32) (param $filename i32) (param $detectModule i32) (param $flags i32) (result i32)
    (local i64 i64 i64 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 9
    global.set 0
    block (result i32)  ;; label = @1
      block (result i64)  ;; label = @2
        local.get $detectModule
        if  ;; label = @3
          local.get 9
          local.get $source
          i32.store offset=8
          local.get 9
          i32.const 8
          i32.add
          local.tee 10
          local.get $source
          local.get $byteLength
          i32.add
          call $via_QTS_Eval_778
          i32.const 1
          local.set $detectModule
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 10
                i32.const 0
                call $via_QTS_Eval_557
                i32.const 53
                i32.add
                br_table 2 (;@4;) 1 (;@5;) 0 (;@6;) 1 (;@5;)
              end
              local.get 9
              i32.const 8
              i32.add
              i32.const 0
              call $via_QTS_Eval_557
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
        if  ;; label = @3
          local.get $context
          local.get $source
          local.get $byteLength
          local.get $filename
          local.get $flags
          i32.const 32
          i32.or
          call $via_QTS_Eval_556
          local.tee 6
          i64.const -4294967296
          i64.and
          local.tee 7
          i64.const -12884901888
          i64.ne
          if  ;; label = @4
            local.get 7
            i64.const 25769803776
            i64.eq
            if  ;; label = @5
              local.get 6
              call $fn_47
              br 4 (;@1;)
            end
            local.get $context
            local.get 6
            call $fn_19
            local.get $context
            i32.const 6806
            i32.const 0
            call $fn_54
            i64.const 25769803776
            call $fn_47
            br 3 (;@1;)
          end
          local.get 6
          i32.wrap_i64
          local.tee $source
          i32.eqz
          if  ;; label = @4
            local.get $context
            local.get 6
            call $fn_19
            local.get $context
            i32.const 12179
            i32.const 0
            call $fn_54
            i64.const 25769803776
            call $fn_47
            br 3 (;@1;)
          end
          local.get $context
          local.get 6
          call $via_QTS_Eval_777
          br 1 (;@2;)
        end
        local.get $context
        local.get $source
        local.get $byteLength
        local.get $filename
        local.get $flags
        call $via_QTS_Eval_556
      end
      local.set 6
      block  ;; label = @2
        local.get $flags
        i32.const 1
        i32.and
        i32.eqz
        local.get 6
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        i32.or
        br_if 0 (;@2;)
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 6
              call $fn_555
              i32.const 1
              i32.add
              br_table 0 (;@5;) 2 (;@3;) 0 (;@5;) 1 (;@4;) 3 (;@2;)
            end
            local.get $context
            local.get 6
            call $fn_19
            local.get $context
            local.get $source
            call $fn_256
            call $fn_47
            br 3 (;@1;)
          end
          local.get $context
          local.get 6
          call $fn_554
          call $fn_138
          local.get $context
          local.get 6
          call $fn_19
          i64.const 25769803776
          call $fn_47
          br 2 (;@1;)
        end
        local.get 9
        local.get $context
        local.get $source
        call $fn_256
        local.tee 7
        i64.store offset=8
        local.get 7
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        if  ;; label = @3
          local.get $context
          local.get 6
          call $fn_19
          local.get 7
          call $fn_47
          br 2 (;@1;)
        end
        local.get 9
        local.get $context
        i32.const 46
        i32.const 0
        i32.const 0
        i32.const 1
        local.get 9
        i32.const 8
        i32.add
        call $fn_111
        local.tee 8
        i64.store
        local.get $context
        local.get 7
        call $fn_19
        local.get 8
        i64.const 25769803776
        i64.ne
        if  ;; label = @3
          local.get $context
          local.get 6
          local.get $context
          i32.const 11871
          call $fn_139
          local.tee $source
          i32.const 1
          local.get 9
          call $via_QTS_Eval_288
          local.set 8
          local.get $context
          local.get $source
          call $fn_25
          local.get $context
          local.get 9
          i64.load
          call $fn_19
        end
        local.get $context
        local.get 6
        call $fn_19
        local.get 8
        call $fn_47
        br 1 (;@1;)
      end
      local.get 6
      call $fn_47
    end
    local.get 9
    i32.const 16
    i32.add
    global.set 0)

  ;; Function 1203
  ;; Exports: ga = QTS_ExecutePendingJob
  (func $QTS_ExecutePendingJob (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i64)
    local.get 0
    i32.const 168
    i32.add
    local.set 7
    block  ;; label = @1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 1
          local.get 6
          i32.eq
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=172
          local.tee 3
          local.get 7
          i32.eq
          br_if 0 (;@3;)
          local.get 3
          i32.load
          local.tee 4
          local.get 3
          i32.load offset=4
          local.tee 5
          i32.store offset=4
          local.get 5
          local.get 4
          i32.store
          local.get 3
          i64.const 0
          i64.store align=4
          i32.const 0
          local.set 5
          local.get 3
          i32.load offset=8
          local.tee 4
          local.get 3
          i32.load offset=16
          local.get 3
          i32.const 24
          i32.add
          local.tee 8
          local.get 3
          i32.load offset=12
          call_indirect (type 22)
          local.set 9
          loop  ;; label = @4
            local.get 5
            local.get 3
            i32.load offset=16
            i32.ge_s
            i32.eqz
            if  ;; label = @5
              local.get 4
              local.get 8
              local.get 5
              i32.const 3
              i32.shl
              i32.add
              i64.load
              call $fn_19
              local.get 5
              i32.const 1
              i32.add
              local.set 5
              br 1 (;@4;)
            end
          end
          local.get 4
          local.get 9
          call $fn_19
          local.get 4
          i32.load offset=16
          local.tee 5
          i32.const 16
          i32.add
          local.get 3
          local.get 5
          i32.load offset=4
          call_indirect (type 0)
          local.get 4
          i32.load
          local.set 3
          local.get 4
          call $fn_191
          local.get 2
          local.get 4
          i32.const 0
          local.get 3
          i32.const 1
          i32.gt_s
          select
          i32.store
          local.get 9
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          if  ;; label = @4
            local.get 4
            i32.load offset=16
            local.tee 0
            i64.load offset=136
            local.set 9
            local.get 0
            i64.const 17179869184
            i64.store offset=136
            br 3 (;@1;)
          else
            local.get 6
            i32.const 1
            i32.add
            local.set 6
            br 2 (;@2;)
          end
          unreachable
        end
      end
      local.get 6
      i64.extend_i32_u
      local.set 9
    end
    local.get 9
    call $fn_47)

  ;; Function 400
  (func $fn_400 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i64)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.eqz
          if  ;; label = @4
            br 1 (;@3;)
          end
          local.get 1
          i32.load8_s
          i32.const 58
          i32.sub
          i32.const -11
          i32.gt_u
          br_if 1 (;@2;)
          local.get 2
          local.set 3
          local.get 1
          local.get 2
          call $fn_696
          local.get 2
          i32.ne
          br_if 1 (;@2;)
        end
        local.get 0
        i32.load offset=16
        local.get 1
        local.get 3
        call $fn_626
        local.tee 3
        br_if 1 (;@1;)
      end
      i32.const 0
      local.set 3
      local.get 0
      local.get 1
      local.get 2
      call $fn_361
      local.tee 4
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      local.get 4
      i32.wrap_i64
      call $fn_435
      local.set 3
    end
    local.get 3)

  ;; Function 1150
  ;; Exports: ra = QTS_Typeof
  (func $QTS_Typeof (type 3) (param i32 i32) (result i32)
    (local i32 i64 i64 i64)
    i32.const 10171
    local.set 2
    block  ;; label = @1
      local.get 1
      i64.load
      local.tee 3
      i64.const 32
      i64.shr_u
      local.tee 4
      i64.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.wrap_i64
      local.tee 1
      i32.const 9
      i32.add
      i32.const 16
      i32.gt_u
      br_if 0 (;@1;)
      i32.const 5861
      local.set 2
      local.get 1
      i32.const -9
      i32.eq
      local.get 1
      i32.const 7
      i32.eq
      i32.or
      br_if 0 (;@1;)
      local.get 0
      local.get 3
      call $fn_48
      if  ;; label = @2
        i32.const 11012
        local.set 2
        br 1 (;@1;)
      end
      local.get 3
      i64.const 4294967296
      i64.sub
      local.tee 5
      i64.const 17179869184
      i64.ge_u
      if  ;; label = @2
        local.get 4
        i64.const 4294967291
        i64.sub
        i64.const -3
        i64.gt_u
        if  ;; label = @3
          i32.const 13327
          local.set 2
          br 2 (;@1;)
        end
        local.get 3
        i64.const -4294967296
        i64.and
        i64.const -34359738368
        i64.eq
        if  ;; label = @3
          i32.const 12073
          local.set 2
          br 2 (;@1;)
        end
        i32.const 10665
        i32.const 6854
        local.get 3
        i64.const -4294967296
        i64.lt_u
        select
        local.set 2
        br 1 (;@1;)
      end
      local.get 5
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      i32.const 2
      i32.shl
      i32.load offset=24672
      local.set 2
    end
    local.get 2
    call $fn_65
    i32.const 1
    i32.add
    local.tee 0
    call $malloc
    local.tee 1
    if (result i32)  ;; label = @1
      local.get 1
      local.get 2
      local.get 0
      call $fn_212
    else
      i32.const 0
    end)

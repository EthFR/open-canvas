  ;; Function 1065
  ;; Exports: K = QTS_NewRuntime
  (func $QTS_NewRuntime (type 30) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i64.const 0
    i64.store
    local.get 2
    i64.const 4294967295
    i64.store offset=8
    block  ;; label = @1
      local.get 2
      i32.const 256
      call $via_QTS_NewRuntime_499
      local.tee 0
      i32.eqz
      if  ;; label = @2
        br 1 (;@1;)
      end
      local.get 0
      i32.const 32
      i32.add
      i32.const 0
      i32.const 224
      memory.fill
      local.get 0
      i32.const 25416
      i64.load align=4
      i64.store offset=8 align=4
      local.get 0
      i32.const 25408
      i64.load align=4
      i64.store align=4
      local.get 2
      i64.load offset=8
      local.set 7
      local.get 2
      i64.load
      local.set 8
      local.get 0
      i32.const 262144
      i32.store offset=108
      local.get 0
      local.get 0
      i32.const 168
      i32.add
      local.tee 1
      i32.store offset=172
      local.get 0
      local.get 1
      i32.store offset=168
      local.get 0
      local.get 0
      i32.const 112
      i32.add
      local.tee 1
      i32.store offset=116
      local.get 0
      local.get 1
      i32.store offset=112
      local.get 0
      i32.const 0
      i32.store8 offset=104
      local.get 0
      local.get 0
      i32.const 88
      i32.add
      local.tee 1
      i32.store offset=92
      local.get 0
      local.get 1
      i32.store offset=88
      local.get 0
      local.get 0
      i32.const 80
      i32.add
      local.tee 1
      i32.store offset=84
      local.get 0
      local.get 1
      i32.store offset=80
      local.get 0
      local.get 0
      i32.const 72
      i32.add
      local.tee 1
      i32.store offset=76
      local.get 0
      local.get 1
      i32.store offset=72
      local.get 0
      local.get 8
      i64.store offset=16
      local.get 0
      local.get 7
      i64.store offset=24
      local.get 0
      i32.const 0
      i32.store offset=36
      local.get 0
      i32.const 0
      i32.store offset=52
      local.get 0
      i32.const 0
      i32.store offset=60
      local.get 0
      i64.const 0
      i64.store offset=40
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.const 512
          call $fn_669
          br_if 0 (;@3;)
          local.get 0
          i32.const 16
          i32.add
          i32.const 25696
          local.set 3
          i32.const 1
          local.set 1
          loop  ;; label = @4
            local.get 1
            i32.const 238
            i32.ne
            if  ;; label = @5
              local.get 0
              local.get 3
              local.get 3
              call $fn_65
              local.tee 6
              i32.const 4
              i32.const 3
              i32.const 1
              local.get 1
              i32.const 224
              i32.gt_u
              select
              local.get 1
              i32.const 224
              i32.eq
              select
              call $fn_668
              i32.eqz
              br_if 2 (;@3;)
              local.get 1
              i32.const 1
              i32.add
              local.set 1
              local.get 3
              local.get 6
              i32.add
              i32.const 1
              i32.add
              local.set 3
              br 1 (;@4;)
            end
          end
          local.get 0
          i32.const 24688
          i32.const 1
          i32.const 49
          call $fn_318
          i32.const 0
          i32.lt_s
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=68
          local.tee 1
          i32.const 25276
          i32.store offset=236
          local.get 1
          i32.const 25276
          i32.store offset=212
          local.get 1
          i32.const 5
          i32.store offset=376
          local.get 1
          i32.const 6
          i32.store offset=304
          local.get 1
          i32.const 25364
          i32.store offset=284
          local.get 1
          i32.const 25320
          i32.store offset=140
          local.get 1
          i32.const 7
          i32.store offset=400
          local.get 1
          i32.const 8
          i32.store offset=352
          local.get 0
          i32.const 0
          i32.store offset=240
          local.get 0
          i64.const 68719476740
          i64.store offset=232
          i32.const 64
          local.get 0
          i32.load
          call_indirect (type 3)
          local.tee 1
          br_if 1 (;@2;)
          local.get 0
          i32.const 0
          i32.store offset=244
        end
        local.get 0
        call $fn_656
        br 1 (;@1;)
      end
      local.get 1
      i32.const 0
      i32.const 64
      memory.fill
      local.get 0
      i64.const 17179869184
      i64.store offset=136
      local.get 0
      local.get 2
      i32.const -1048576
      i32.add
      i32.store offset=128
      local.get 0
      local.get 2
      i32.store offset=124
      local.get 0
      i32.const 1048576
      i32.store offset=120
      local.get 0
      local.get 1
      i32.store offset=244
      local.get 0
      local.set 4
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 4)

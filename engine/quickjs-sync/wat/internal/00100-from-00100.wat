  ;; Function 100
  (func $fn_100 (type 56) (param i32 i64 i64 i64) (result i32)
    local.get 0
    local.get 1
    local.get 2
    i64.const 2147483648
    i64.add
    i64.const 4294967295
    i64.le_u
    if (result i64)  ;; label = @1
      local.get 2
      i64.const 4294967295
      i64.and
    else
      i64.const -42949672960
      local.get 2
      f64.convert_i64_s
      i64.reinterpret_f64
      local.tee 2
      i64.const 9221120279990763520
      i64.sub
      local.get 2
      i64.const 9223372036854775807
      i64.and
      i64.const 9218868437227405312
      i64.gt_u
      select
    end
    local.get 3
    i32.const 16391
    call $fn_160)
  ;; Function 101
  (func $fn_101 (type 78) (param i32 i32 i64 i64 i64 i64) (result i32)
    (local i32)
    local.get 2
    i64.const -38654705664
    i64.ge_u
    if  ;; label = @1
      local.get 2
      i32.wrap_i64
      local.tee 6
      local.get 6
      i32.load
      i32.const 1
      i32.add
      i32.store
    end
    block  ;; label = @1
      local.get 0
      local.get 1
      local.get 2
      call $fn_676
      local.tee 0
      br_if 0 (;@1;)
      local.get 1
      i64.load
      local.tee 2
      i64.const 0
      i64.lt_s
      if  ;; label = @2
        local.get 1
        local.get 2
        local.get 5
        i64.add
        local.tee 2
        i64.store
      end
      local.get 2
      local.get 3
      i64.ge_s
      if  ;; label = @2
        local.get 4
        local.tee 3
        local.get 2
        i64.ge_s
        br_if 1 (;@1;)
      end
      local.get 1
      local.get 3
      i64.store
    end
    local.get 0)
  ;; Function 102
  (func $fn_102 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get 3
    i32.store offset=12
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    call $fn_349
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 103
  ;; Direct callers in the API: QTS_NewObject, QTS_RuntimeComputeMemoryUsage
  (func $fn_103 (type 34) (param i32) (result i64)
    local.get 0
    local.get 0
    i32.load offset=56
    i64.load offset=8
    i32.const 1
    call $fn_105)
  ;; Function 104
  (func $fn_104 (type 14) (param i32 i32 i64) (result i32)
    (local f64)
    local.get 2
    i64.const 12884901887
    i64.le_u
    if  ;; label = @1
      local.get 1
      local.get 2
      i32.wrap_i64
      f64.convert_i32_s
      f64.store
      i32.const 0
      return
    end
    local.get 2
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    i32.const 8
    i32.sub
    i32.const -18
    i32.le_u
    if  ;; label = @1
      local.get 1
      local.get 2
      i64.const 9221120279990763520
      i64.add
      i64.store
      i32.const 0
      return
    end
    block (result i32)  ;; label = @1
      local.get 0
      local.get 2
      call $fn_134
      local.tee 2
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      if  ;; label = @2
        f64.const nan (;=nan;)
        local.set 3
        i32.const -1
        br 1 (;@1;)
      end
      block (result f64)  ;; label = @2
        i32.const 8
        local.get 2
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.tee 0
        local.get 0
        i32.const 8
        i32.sub
        i32.const -17
        i32.lt_u
        select
        local.tee 0
        i32.const 8
        i32.ne
        if  ;; label = @3
          local.get 2
          i32.wrap_i64
          f64.convert_i32_s
          local.get 0
          i32.eqz
          br_if 1 (;@2;)
          drop
          call $fn_46
          unreachable
        end
        local.get 2
        i64.const 9221120279990763520
        i64.add
        f64.reinterpret_i64
      end
      local.set 3
      i32.const 0
    end
    local.get 1
    local.get 3
    f64.store)
  ;; Function 105
  (func $fn_105 (type 17) (param i32 i64 i32) (result i64)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=16
    local.tee 3
    i32.load offset=244
    local.get 1
    i32.wrap_i64
    i32.const 0
    local.get 1
    i64.const -4294967297
    i64.gt_u
    select
    local.tee 4
    i32.const -1640562687
    i32.mul
    i32.const 1640562687
    i32.sub
    local.tee 5
    i32.const 32
    local.get 3
    i32.load offset=232
    i32.sub
    i32.shr_u
    i32.const 2
    i32.shl
    i32.add
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        loop  ;; label = @3
          local.get 3
          i32.load
          local.tee 3
          if  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.load offset=20
              local.get 5
              i32.ne
              br_if 0 (;@5;)
              local.get 3
              i32.load offset=44
              local.get 4
              i32.ne
              br_if 0 (;@5;)
              local.get 3
              i32.load offset=32
              i32.eqz
              br_if 3 (;@2;)
            end
            local.get 3
            i32.const 40
            i32.add
            local.set 3
            br 1 (;@3;)
          end
        end
        local.get 0
        local.get 4
        i32.const 2
        call $fn_285
        local.tee 3
        br_if 1 (;@1;)
        i64.const 25769803776
        return
      end
      local.get 3
      local.get 3
      i32.load
      i32.const 1
      i32.add
      i32.store
    end
    local.get 0
    local.get 3
    local.get 2
    i32.const 0
    call $fn_254)
  ;; Function 106
  (func $fn_106 (type 1) (param i32 i32 i32) (result i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        local.get 1
        local.get 0
        i32.load offset=300
        i32.ge_s
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=292
        local.get 1
        i32.const 20
        i32.mul
        i32.add
        local.tee 0
        local.get 0
        i32.load
        local.get 2
        i32.add
        local.tee 0
        i32.store
        local.get 0
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 0
        return
      end
      i32.const 5494
      i32.const 18527
      i32.const 23299
      i32.const 12384
      call $host_b
      unreachable
    end
    i32.const 22217
    i32.const 18527
    i32.const 23302
    i32.const 12384
    call $host_b
    unreachable)
  ;; Function 107
  (func $fn_107 (type 57) (param i32 i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 1
    i32.load offset=4
    local.tee 9
    local.get 2
    i32.ne
    if  ;; label = @1
      local.get 0
      local.get 9
      local.get 2
      local.get 3
      local.get 4
      local.get 5
      local.get 6
      local.get 7
      local.get 8
      call $fn_107
      local.tee 4
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        i32.const -1
        return
      end
      i32.const 3
      i32.const 2
      local.get 3
      i32.const 3
      i32.eq
      select
      local.set 3
    end
    i32.const 0
    local.set 2
    local.get 1
    i32.load offset=320
    local.tee 9
    i32.const 0
    local.get 9
    i32.const 0
    i32.gt_s
    select
    local.set 9
    block  ;; label = @1
      loop  ;; label = @2
        local.get 2
        local.get 9
        i32.ne
        if  ;; label = @3
          local.get 1
          i32.load offset=328
          local.get 2
          i32.const 3
          i32.shl
          i32.add
          local.tee 10
          i32.load16_u offset=2
          local.get 4
          i32.eq
          if  ;; label = @4
            local.get 3
            local.get 10
            i32.load16_u
            i32.const 7
            i32.and
            i32.eq
            br_if 3 (;@1;)
          end
          local.get 2
          i32.const 1
          i32.add
          local.set 2
          br 1 (;@2;)
        end
      end
      local.get 0
      local.get 1
      local.get 3
      local.get 4
      local.get 5
      local.get 6
      local.get 7
      local.get 8
      call $fn_372
      local.set 2
    end
    local.get 2)
  ;; Function 108
  (func $fn_108 (type 0) (param i32 i32)
    (local i32)
    local.get 1
    i32.load8_u offset=12
    local.tee 2
    i32.const 4
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 1
      local.get 2
      i32.const 4
      i32.or
      i32.store8 offset=12
      local.get 0
      local.get 0
      i32.load offset=140
      local.tee 0
      i32.const 1
      i32.add
      i32.store offset=140
      local.get 1
      local.get 0
      i32.store16 offset=14
    end)
  ;; Function 109
  (func $fn_109 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 4
    i32.const 2147483647
    i32.and
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        local.get 4
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 2
          local.get 3
          local.get 2
          local.get 3
          i32.gt_s
          select
          local.set 3
          local.get 0
          i32.const 16
          i32.add
          local.set 0
          loop  ;; label = @4
            local.get 2
            local.get 3
            i32.eq
            br_if 2 (;@2;)
            local.get 1
            local.get 0
            local.get 2
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
            i32.eq
            br_if 3 (;@1;)
            local.get 2
            i32.const 1
            i32.add
            local.set 2
            br 0 (;@4;)
          end
          unreachable
        end
        local.get 1
        i32.const 255
        i32.gt_u
        br_if 0 (;@2;)
        local.get 2
        local.get 3
        local.get 2
        local.get 3
        i32.gt_s
        select
        local.set 3
        local.get 0
        i32.const 16
        i32.add
        local.set 0
        loop  ;; label = @3
          local.get 2
          local.get 3
          i32.eq
          br_if 1 (;@2;)
          local.get 1
          local.get 0
          local.get 2
          i32.add
          i32.load8_u
          i32.eq
          br_if 2 (;@1;)
          local.get 2
          i32.const 1
          i32.add
          local.set 2
          br 0 (;@3;)
        end
        unreachable
      end
      i32.const -1
      local.set 2
    end
    local.get 2)
  ;; Function 110
  (func $fn_110 (type 7) (param i32 i64) (result i64)
    local.get 0
    local.get 1
    i32.const 1
    call $fn_706)
  ;; Function 111
  ;; Direct callers in the API: QTS_Eval, QTS_NewFunction
  (func $fn_111 (type 58) (param i32 i32 i32 i32 i32 i32) (result i64)
    (local i32 i32 i32 i64 i64)
    block  ;; label = @1
      local.get 0
      local.get 0
      i64.load offset=64
      i32.const 15
      call $fn_105
      local.tee 9
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      local.get 0
      local.get 4
      i32.const 3
      i32.shl
      i32.const 8
      i32.add
      call $fn_39
      local.tee 6
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 9
        call $fn_19
        br 1 (;@1;)
      end
      local.get 6
      local.get 3
      i32.store16 offset=6
      local.get 6
      local.get 4
      i32.store8 offset=5
      local.get 6
      local.get 2
      i32.store8 offset=4
      local.get 6
      local.get 1
      i32.store
      local.get 6
      i32.const 8
      i32.add
      local.set 1
      i32.const 0
      local.set 3
      loop  ;; label = @2
        local.get 3
        local.get 4
        i32.ne
        if  ;; label = @3
          local.get 5
          local.get 3
          i32.const 3
          i32.shl
          local.tee 7
          i32.add
          i64.load
          local.tee 10
          i64.const -38654705664
          i64.ge_u
          if  ;; label = @4
            local.get 10
            i32.wrap_i64
            local.tee 8
            local.get 8
            i32.load
            i32.const 1
            i32.add
            i32.store
          end
          local.get 1
          local.get 7
          i32.add
          local.get 10
          i64.store
          local.get 3
          i32.const 1
          i32.add
          local.set 3
          br 1 (;@2;)
        end
      end
      local.get 9
      i64.const -4294967296
      i64.ge_u
      if  ;; label = @2
        local.get 9
        i32.wrap_i64
        local.get 6
        i32.store offset=32
      end
      local.get 0
      local.get 9
      i32.const 47
      local.get 2
      call $fn_420
      local.get 9
      return
    end
    i64.const 25769803776)
  ;; Function 112
  (func $fn_112 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32)
    block (result i32)  ;; label = @1
      local.get 0
      i32.load
      local.tee 3
      i32.const 2
      i32.add
      local.tee 4
      local.get 0
      i32.load offset=4
      i32.gt_s
      if  ;; label = @2
        i32.const -1
        local.get 0
        local.get 4
        call $fn_291
        br_if 1 (;@1;)
        drop
        local.get 0
        i32.load
        local.set 3
      end
      local.get 0
      local.get 3
      i32.const 1
      i32.add
      i32.store
      local.get 0
      i32.load offset=8
      local.tee 4
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      local.get 1
      i32.store
      local.get 0
      local.get 0
      i32.load
      local.tee 0
      i32.const 1
      i32.add
      i32.store
      local.get 4
      local.get 0
      i32.const 2
      i32.shl
      i32.add
      local.get 2
      i32.store
      i32.const 0
    end)
  ;; Function 113
  (func $fn_113 (type 4) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=52
      local.tee 1
      i32.eqz
      if  ;; label = @2
        br 1 (;@1;)
      end
      block  ;; label = @2
        block (result i32)  ;; label = @3
          local.get 1
          i32.load offset=200
          local.tee 4
          local.get 1
          i32.load offset=196
          local.tee 2
          i32.lt_s
          if  ;; label = @4
            local.get 1
            i32.load offset=204
            local.set 5
            local.get 4
            local.set 3
            local.get 1
            br 1 (;@3;)
          end
          local.get 4
          i32.const 1
          i32.add
          local.tee 3
          local.get 2
          i32.const 3
          i32.mul
          i32.const 2
          i32.div_s
          local.tee 2
          local.get 2
          local.get 3
          i32.lt_s
          select
          local.tee 7
          i32.const 3
          i32.shl
          local.set 2
          local.get 0
          i32.load
          local.set 3
          block  ;; label = @4
            local.get 1
            i32.load offset=204
            local.tee 5
            local.get 1
            i32.const 208
            i32.add
            i32.eq
            if  ;; label = @5
              local.get 3
              i32.const 0
              local.get 2
              local.get 6
              i32.const 12
              i32.add
              call $fn_195
              local.tee 5
              i32.eqz
              br_if 3 (;@2;)
              local.get 1
              i32.load offset=200
              i32.const 3
              i32.shl
              local.tee 2
              i32.eqz
              br_if 1 (;@4;)
              local.get 5
              local.get 1
              i32.load offset=204
              local.get 2
              memory.copy
              br 1 (;@4;)
            end
            local.get 3
            local.get 5
            local.get 2
            local.get 6
            i32.const 12
            i32.add
            call $fn_195
            local.tee 5
            i32.eqz
            br_if 2 (;@2;)
          end
          local.get 6
          i32.load offset=12
          local.set 2
          local.get 1
          local.get 5
          i32.store offset=204
          local.get 1
          local.get 2
          i32.const 3
          i32.shr_u
          local.get 7
          i32.add
          i32.store offset=196
          local.get 1
          i32.load offset=200
          local.set 3
          local.get 0
          i32.load offset=52
        end
        local.get 1
        local.get 3
        i32.const 1
        i32.add
        i32.store offset=200
        local.get 5
        local.get 4
        i32.const 3
        i32.shl
        i32.add
        local.tee 3
        local.get 1
        i32.load offset=188
        i32.store
        local.get 3
        local.get 1
        i32.load offset=192
        i32.store offset=4
        i32.const 178
        call $fn_20
        local.get 0
        i32.load offset=52
        i32.const 256
        i32.add
        local.get 4
        i32.const 65535
        i32.and
        call $via_QTS_bjson_encode_26
        local.get 1
        local.get 4
        i32.store offset=188
        br 1 (;@1;)
      end
      i32.const -1
      local.set 4
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 114
  ;; Direct call path from QTS_Dump
  (func $via_QTS_Dump_114 (type 21) (param i32 i64 i64) (result i64)
    (local i32)
    local.get 2
    i64.const 2147483647
    i64.le_u
    if  ;; label = @1
      local.get 0
      local.get 1
      local.get 2
      call $fn_80
      return
    end
    local.get 0
    local.get 2
    call $via_QTS_Dump_389
    local.tee 3
    i32.eqz
    if  ;; label = @1
      i64.const 25769803776
      return
    end
    local.get 0
    local.get 1
    local.get 3
    local.get 1
    i32.const 0
    call $fn_24
    local.get 0
    local.get 3
    call $fn_25)
  ;; Function 115
  (func $fn_115 (type 4) (param i32) (result i32)
    local.get 0
    i32.const 26
    i32.const 36
    i32.const 25
    call $fn_783)
  ;; Function 116
  (func $fn_116 (type 9) (param i32)
    local.get 0
    i32.const 4474
    i32.const 0
    call $fn_54)
  ;; Function 117
  (func $fn_117 (type 22) (param i32 i32 i32) (result i64)
    (local i32)
    local.get 2
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 0
      i32.const 47
      call $fn_51
      return
    end
    local.get 0
    local.get 2
    i32.const 0
    call $fn_224
    local.tee 0
    i32.eqz
    if  ;; label = @1
      i64.const 25769803776
      return
    end
    local.get 0
    i32.const 16
    i32.add
    local.set 3
    local.get 2
    if  ;; label = @1
      local.get 3
      local.get 1
      local.get 2
      memory.copy
    end
    local.get 2
    local.get 3
    i32.add
    i32.const 0
    i32.store8
    local.get 0
    i64.extend_i32_u
    i64.const -30064771072
    i64.or)
  ;; Function 118
  ;; Direct call path from QTS_bjson_encode
  ;; Direct callers in the API: QTS_bjson_encode
  (func $via_QTS_bjson_encode_118 (type 11) (param i32 i64) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 10
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load
        local.tee 6
        i32.load offset=16
        i32.load offset=128
        local.get 10
        i32.gt_u
        if  ;; label = @3
          local.get 6
          call $fn_116
          br 1 (;@2;)
        end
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
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                block  ;; label = @23
                                                  block  ;; label = @24
                                                    block  ;; label = @25
                                                      block  ;; label = @26
                                                        i32.const 8
                                                        local.get 1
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
                                                        local.tee 11
                                                        i32.const 9
                                                        i32.add
                                                        br_table 9 (;@17;) 14 (;@12;) 4 (;@22;) 5 (;@21;) 14 (;@12;) 14 (;@12;) 7 (;@19;) 6 (;@20;) 8 (;@18;) 2 (;@24;) 1 (;@25;) 10 (;@16;) 0 (;@26;) 14 (;@12;) 14 (;@12;) 14 (;@12;) 9 (;@17;) 3 (;@23;) 14 (;@12;)
                                                      end
                                                      local.get 0
                                                      i32.const 4
                                                      i32.add
                                                      i32.const 2
                                                      call $fn_21
                                                      br 22 (;@3;)
                                                    end
                                                    local.get 0
                                                    i32.const 4
                                                    i32.add
                                                    local.get 1
                                                    i32.wrap_i64
                                                    i32.const 3
                                                    i32.add
                                                    i32.const 255
                                                    i32.and
                                                    call $fn_21
                                                    br 21 (;@3;)
                                                  end
                                                  local.get 0
                                                  i32.const 4
                                                  i32.add
                                                  local.tee 0
                                                  i32.const 5
                                                  call $fn_21
                                                  local.get 0
                                                  local.get 1
                                                  i32.wrap_i64
                                                  call $via_QTS_bjson_encode_455
                                                  br 20 (;@3;)
                                                end
                                                local.get 0
                                                i32.const 4
                                                i32.add
                                                i32.const 6
                                                call $fn_21
                                                local.get 0
                                                local.get 1
                                                i64.const 9221120279990763520
                                                i64.add
                                                call $via_QTS_bjson_encode_823
                                                br 19 (;@3;)
                                              end
                                              local.get 0
                                              i32.const 4
                                              i32.add
                                              i32.const 7
                                              call $fn_21
                                              local.get 0
                                              local.get 1
                                              i32.wrap_i64
                                              call $via_QTS_bjson_encode_774
                                              br 18 (;@3;)
                                            end
                                            local.get 6
                                            local.get 1
                                            call $fn_40
                                            local.tee 1
                                            i64.const -4294967296
                                            i64.and
                                            i64.const 25769803776
                                            i64.eq
                                            br_if 18 (;@2;)
                                            local.get 0
                                            local.get 1
                                            call $via_QTS_bjson_encode_118
                                            drop
                                            local.get 0
                                            i32.load
                                            local.get 1
                                            call $fn_19
                                            br 17 (;@3;)
                                          end
                                          local.get 0
                                          i32.load8_u offset=28
                                          i32.eqz
                                          br_if 7 (;@12;)
                                          local.get 0
                                          i32.const 4
                                          i32.add
                                          local.tee 3
                                          i32.const 12
                                          call $fn_21
                                          local.get 3
                                          local.get 1
                                          i32.wrap_i64
                                          local.tee 2
                                          i32.load16_u offset=17 align=1
                                          local.tee 4
                                          i32.const 1
                                          i32.shr_u
                                          i32.const 2048
                                          i32.and
                                          local.get 4
                                          i32.const 2047
                                          i32.and
                                          i32.or
                                          call $via_QTS_bjson_encode_26
                                          local.get 3
                                          local.get 2
                                          i32.load8_u offset=16
                                          call $fn_21
                                          local.get 0
                                          local.get 2
                                          i32.load offset=28
                                          call $via_QTS_bjson_encode_184
                                          local.get 3
                                          local.get 2
                                          i32.load16_u offset=40
                                          call $via_QTS_bjson_encode_42
                                          local.get 3
                                          local.get 2
                                          i32.load16_u offset=42
                                          call $via_QTS_bjson_encode_42
                                          local.get 3
                                          local.get 2
                                          i32.load16_u offset=44
                                          call $via_QTS_bjson_encode_42
                                          local.get 3
                                          local.get 2
                                          i32.load16_u offset=46
                                          call $via_QTS_bjson_encode_42
                                          local.get 3
                                          local.get 2
                                          i32.load16_u offset=48
                                          call $via_QTS_bjson_encode_42
                                          local.get 3
                                          local.get 2
                                          i32.load offset=64
                                          call $via_QTS_bjson_encode_42
                                          local.get 3
                                          local.get 2
                                          i32.load offset=60
                                          call $via_QTS_bjson_encode_42
                                          local.get 3
                                          local.get 2
                                          i32.load offset=24
                                          call $via_QTS_bjson_encode_42
                                          block  ;; label = @20
                                            local.get 2
                                            i32.load offset=32
                                            if  ;; label = @21
                                              local.get 3
                                              local.get 2
                                              i32.load16_u offset=42
                                              local.get 2
                                              i32.load16_u offset=40
                                              i32.add
                                              call $via_QTS_bjson_encode_42
                                              i32.const 0
                                              local.set 4
                                              loop  ;; label = @22
                                                local.get 4
                                                local.get 2
                                                i32.load16_u offset=42
                                                local.get 2
                                                i32.load16_u offset=40
                                                i32.add
                                                i32.ge_u
                                                br_if 2 (;@20;)
                                                local.get 0
                                                local.get 2
                                                i32.load offset=32
                                                local.get 4
                                                i32.const 12
                                                i32.mul
                                                i32.add
                                                local.tee 5
                                                i32.load
                                                call $via_QTS_bjson_encode_184
                                                local.get 3
                                                local.get 5
                                                i32.load offset=4
                                                i32.const 1
                                                i32.add
                                                call $via_QTS_bjson_encode_42
                                                local.get 3
                                                local.get 5
                                                i32.load16_u offset=10
                                                call $via_QTS_bjson_encode_42
                                                local.get 3
                                                local.get 5
                                                i32.load8_u offset=8
                                                local.tee 5
                                                i32.const 4
                                                i32.shl
                                                local.get 5
                                                i32.const 4
                                                i32.shr_u
                                                i32.or
                                                i32.const 255
                                                i32.and
                                                call $fn_21
                                                local.get 4
                                                i32.const 1
                                                i32.add
                                                local.set 4
                                                br 0 (;@22;)
                                              end
                                              unreachable
                                            end
                                            local.get 3
                                            i32.const 0
                                            call $via_QTS_bjson_encode_42
                                          end
                                          i32.const 0
                                          local.set 4
                                          loop  ;; label = @20
                                            local.get 4
                                            local.get 2
                                            i32.load offset=64
                                            i32.ge_s
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 0
                                              local.get 2
                                              i32.load offset=36
                                              local.get 4
                                              i32.const 3
                                              i32.shl
                                              i32.add
                                              local.tee 5
                                              i32.load offset=4
                                              call $via_QTS_bjson_encode_184
                                              local.get 3
                                              local.get 5
                                              i32.load16_u offset=2
                                              call $via_QTS_bjson_encode_42
                                              local.get 3
                                              local.get 5
                                              i32.load16_u
                                              local.tee 5
                                              i32.const 1
                                              i32.shr_u
                                              i32.const 8
                                              i32.and
                                              local.get 5
                                              i32.const 7
                                              i32.and
                                              i32.or
                                              local.get 5
                                              i32.const 1
                                              i32.shl
                                              i32.const 16
                                              i32.and
                                              i32.or
                                              local.get 5
                                              i32.const 3
                                              i32.shr_u
                                              i32.const 480
                                              i32.and
                                              i32.or
                                              call $via_QTS_bjson_encode_26
                                              local.get 4
                                              i32.const 1
                                              i32.add
                                              local.set 4
                                              br 1 (;@20;)
                                            end
                                          end
                                          local.get 2
                                          i32.load offset=20
                                          local.set 6
                                          local.get 0
                                          i32.load
                                          local.get 2
                                          i32.load offset=24
                                          local.tee 5
                                          call $fn_39
                                          local.tee 4
                                          i32.eqz
                                          br_if 17 (;@2;)
                                          local.get 5
                                          if  ;; label = @20
                                            local.get 4
                                            local.get 6
                                            local.get 5
                                            memory.copy
                                          end
                                          block  ;; label = @20
                                            loop  ;; label = @21
                                              local.get 5
                                              local.get 8
                                              i32.gt_s
                                              if  ;; label = @22
                                                local.get 4
                                                local.get 8
                                                i32.add
                                                local.tee 6
                                                i32.load8_u
                                                local.tee 7
                                                i32.const 19
                                                i32.add
                                                local.get 7
                                                local.get 7
                                                i32.const 177
                                                i32.gt_u
                                                select
                                                i32.const 2
                                                i32.shl
                                                local.tee 7
                                                i32.load8_u offset=27968
                                                local.set 9
                                                local.get 7
                                                i32.load8_u offset=27971
                                                i32.const 23
                                                i32.sub
                                                i32.const 255
                                                i32.and
                                                i32.const 4
                                                i32.le_u
                                                if  ;; label = @23
                                                  local.get 0
                                                  local.get 10
                                                  i32.const 16
                                                  i32.add
                                                  local.get 6
                                                  i32.load offset=1 align=1
                                                  call $via_QTS_bjson_encode_822
                                                  br_if 3 (;@20;)
                                                  local.get 6
                                                  local.get 10
                                                  i32.load offset=16
                                                  i32.store offset=1 align=1
                                                end
                                                local.get 8
                                                local.get 9
                                                i32.add
                                                local.set 8
                                                br 1 (;@21;)
                                              end
                                            end
                                            local.get 3
                                            local.get 4
                                            local.get 5
                                            call $fn_96
                                            drop
                                          end
                                          local.get 0
                                          i32.load
                                          i32.load offset=16
                                          local.tee 6
                                          i32.const 16
                                          i32.add
                                          local.get 4
                                          local.get 6
                                          i32.load offset=4
                                          call_indirect (type 0)
                                          i32.const -1
                                          local.set 4
                                          local.get 5
                                          local.get 8
                                          i32.gt_s
                                          br_if 18 (;@1;)
                                          block  ;; label = @20
                                            local.get 2
                                            i32.load8_u offset=18
                                            i32.const 4
                                            i32.and
                                            i32.eqz
                                            br_if 0 (;@20;)
                                            local.get 0
                                            local.get 2
                                            i32.load offset=68
                                            call $via_QTS_bjson_encode_184
                                            local.get 3
                                            local.get 2
                                            i32.load offset=76
                                            call $via_QTS_bjson_encode_42
                                            local.get 3
                                            local.get 2
                                            i32.load offset=80
                                            local.get 2
                                            i32.load offset=76
                                            call $fn_96
                                            drop
                                            local.get 2
                                            i32.load offset=84
                                            if  ;; label = @21
                                              local.get 3
                                              local.get 2
                                              i32.load offset=72
                                              call $via_QTS_bjson_encode_42
                                              local.get 3
                                              local.get 2
                                              i32.load offset=84
                                              local.get 2
                                              i32.load offset=72
                                              call $fn_96
                                              drop
                                              br 1 (;@20;)
                                            end
                                            local.get 3
                                            i32.const 0
                                            call $via_QTS_bjson_encode_42
                                          end
                                          i32.const 0
                                          local.set 6
                                          loop  ;; label = @20
                                            local.get 6
                                            local.get 2
                                            i32.load offset=60
                                            i32.ge_s
                                            br_if 17 (;@3;)
                                            local.get 6
                                            i32.const 3
                                            i32.shl
                                            local.set 3
                                            local.get 6
                                            i32.const 1
                                            i32.add
                                            local.set 6
                                            local.get 0
                                            local.get 3
                                            local.get 2
                                            i32.load offset=56
                                            i32.add
                                            i64.load
                                            call $via_QTS_bjson_encode_118
                                            i32.eqz
                                            br_if 0 (;@20;)
                                          end
                                          br 18 (;@1;)
                                        end
                                        local.get 0
                                        i32.load8_u offset=28
                                        i32.eqz
                                        br_if 6 (;@12;)
                                        local.get 0
                                        i32.const 4
                                        i32.add
                                        local.tee 3
                                        i32.const 13
                                        call $fn_21
                                        local.get 0
                                        local.get 1
                                        i32.wrap_i64
                                        local.tee 2
                                        i32.load offset=16
                                        call $via_QTS_bjson_encode_184
                                        local.get 3
                                        local.get 2
                                        i32.load offset=32
                                        call $via_QTS_bjson_encode_42
                                        loop  ;; label = @19
                                          local.get 2
                                          i32.load offset=32
                                          local.get 4
                                          i32.gt_s
                                          if  ;; label = @20
                                            local.get 0
                                            local.get 2
                                            i32.load offset=28
                                            local.get 4
                                            i32.const 4
                                            i32.shl
                                            i32.add
                                            local.tee 5
                                            i32.load
                                            call $via_QTS_bjson_encode_184
                                            local.get 4
                                            i32.const 1
                                            i32.add
                                            local.set 4
                                            local.get 0
                                            local.get 5
                                            i64.load offset=8
                                            call $via_QTS_bjson_encode_118
                                            i32.eqz
                                            br_if 1 (;@19;)
                                            br 18 (;@2;)
                                          end
                                        end
                                        local.get 3
                                        local.get 2
                                        i32.load offset=44
                                        call $via_QTS_bjson_encode_42
                                        loop  ;; label = @19
                                          local.get 2
                                          i32.load offset=44
                                          local.get 8
                                          i32.gt_s
                                          if  ;; label = @20
                                            local.get 3
                                            local.get 2
                                            i32.load offset=40
                                            local.get 8
                                            i32.const 20
                                            i32.mul
                                            i32.add
                                            local.tee 4
                                            i32.load8_u offset=8
                                            call $fn_21
                                            local.get 4
                                            i32.load offset=8
                                            local.get 3
                                            local.get 4
                                            i32.load
                                            call $via_QTS_bjson_encode_42
                                            if  ;; label = @21
                                              local.get 0
                                              local.get 4
                                              i32.load offset=12
                                              call $via_QTS_bjson_encode_184
                                            end
                                            local.get 0
                                            local.get 4
                                            i32.load offset=16
                                            call $via_QTS_bjson_encode_184
                                            local.get 8
                                            i32.const 1
                                            i32.add
                                            local.set 8
                                            br 1 (;@19;)
                                          end
                                        end
                                        local.get 3
                                        local.get 2
                                        i32.load offset=56
                                        call $via_QTS_bjson_encode_42
                                        i32.const 0
                                        local.set 4
                                        loop  ;; label = @19
                                          local.get 4
                                          local.get 2
                                          i32.load offset=56
                                          i32.ge_s
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 3
                                            local.get 2
                                            i32.load offset=52
                                            local.get 4
                                            i32.const 2
                                            i32.shl
                                            i32.add
                                            i32.load
                                            call $via_QTS_bjson_encode_42
                                            local.get 4
                                            i32.const 1
                                            i32.add
                                            local.set 4
                                            br 1 (;@19;)
                                          end
                                        end
                                        local.get 3
                                        local.get 2
                                        i32.load offset=68
                                        call $via_QTS_bjson_encode_42
                                        i32.const 0
                                        local.set 4
                                        loop  ;; label = @19
                                          local.get 4
                                          local.get 2
                                          i32.load offset=68
                                          i32.ge_s
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 3
                                            local.get 2
                                            i32.load offset=64
                                            local.get 4
                                            i32.const 4
                                            i32.shl
                                            i32.add
                                            local.tee 5
                                            i32.load
                                            call $via_QTS_bjson_encode_42
                                            local.get 3
                                            local.get 5
                                            i32.load8_u offset=4
                                            call $fn_21
                                            local.get 0
                                            local.get 5
                                            i32.load offset=8
                                            call $via_QTS_bjson_encode_184
                                            local.get 3
                                            local.get 5
                                            i32.load offset=12
                                            call $via_QTS_bjson_encode_42
                                            local.get 4
                                            i32.const 1
                                            i32.add
                                            local.set 4
                                            br 1 (;@19;)
                                          end
                                        end
                                        local.get 3
                                        local.get 2
                                        i32.load8_u offset=100
                                        call $fn_21
                                        i32.const -1
                                        i32.const 0
                                        local.get 0
                                        local.get 2
                                        i64.load offset=88
                                        call $via_QTS_bjson_encode_118
                                        select
                                        local.set 4
                                        br 17 (;@1;)
                                      end
                                      local.get 1
                                      i32.wrap_i64
                                      local.set 7
                                      local.get 0
                                      i32.load8_u offset=30
                                      i32.eqz
                                      br_if 2 (;@15;)
                                      local.get 0
                                      i32.const 68
                                      i32.add
                                      local.set 3
                                      block  ;; label = @18
                                        local.get 0
                                        i32.load offset=72
                                        local.tee 5
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        local.get 0
                                        i32.load offset=80
                                        local.get 0
                                        i32.load offset=84
                                        i32.const 1
                                        i32.sub
                                        local.get 7
                                        i32.const 3163
                                        i32.mul
                                        i32.and
                                        i32.const 2
                                        i32.shl
                                        i32.add
                                        local.set 4
                                        loop  ;; label = @19
                                          local.get 4
                                          i32.load
                                          local.tee 2
                                          i32.const -1
                                          i32.eq
                                          br_if 1 (;@18;)
                                          local.get 3
                                          i32.load
                                          local.get 2
                                          i32.const 3
                                          i32.shl
                                          i32.add
                                          local.tee 8
                                          i32.const 4
                                          i32.add
                                          local.set 4
                                          local.get 8
                                          i32.load
                                          local.get 7
                                          i32.ne
                                          br_if 0 (;@19;)
                                        end
                                        local.get 2
                                        i32.const 0
                                        i32.lt_s
                                        br_if 0 (;@18;)
                                        local.get 0
                                        i32.const 4
                                        i32.add
                                        local.tee 0
                                        i32.const 19
                                        call $fn_21
                                        local.get 0
                                        local.get 2
                                        call $via_QTS_bjson_encode_42
                                        br 15 (;@3;)
                                      end
                                      i32.const -1
                                      local.set 4
                                      local.get 6
                                      local.get 3
                                      i32.const 8
                                      local.get 0
                                      i32.const 76
                                      i32.add
                                      local.get 5
                                      i32.const 1
                                      i32.add
                                      call $fn_84
                                      br_if 16 (;@1;)
                                      local.get 0
                                      i32.load offset=72
                                      local.tee 8
                                      i32.const 1
                                      i32.add
                                      local.tee 9
                                      local.get 0
                                      i32.load offset=84
                                      local.tee 3
                                      i32.lt_u
                                      if  ;; label = @18
                                        local.get 0
                                        i32.load offset=80
                                        local.set 5
                                        br 4 (;@14;)
                                      end
                                      i32.const 4
                                      local.get 3
                                      local.get 3
                                      i32.const 4
                                      i32.le_u
                                      select
                                      local.set 5
                                      loop  ;; label = @18
                                        local.get 5
                                        local.tee 3
                                        i32.const 1
                                        i32.shl
                                        local.set 5
                                        local.get 3
                                        local.get 8
                                        i32.le_u
                                        br_if 0 (;@18;)
                                      end
                                      local.get 6
                                      local.get 3
                                      i32.const 2
                                      i32.shl
                                      call $fn_39
                                      local.tee 5
                                      i32.eqz
                                      br_if 16 (;@1;)
                                      local.get 6
                                      i32.load offset=16
                                      local.tee 2
                                      i32.const 16
                                      i32.add
                                      local.get 0
                                      i32.load offset=80
                                      local.get 2
                                      i32.load offset=4
                                      call_indirect (type 0)
                                      local.get 0
                                      local.get 3
                                      i32.store offset=84
                                      local.get 0
                                      local.get 5
                                      i32.store offset=80
                                      i32.const 0
                                      local.set 6
                                      i32.const 0
                                      local.set 4
                                      loop  ;; label = @18
                                        local.get 3
                                        local.get 4
                                        i32.le_u
                                        if  ;; label = @19
                                          loop  ;; label = @20
                                            local.get 6
                                            local.get 0
                                            i32.load offset=72
                                            local.tee 8
                                            i32.ge_u
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 0
                                              i32.load offset=68
                                              local.get 6
                                              i32.const 3
                                              i32.shl
                                              i32.add
                                              local.tee 2
                                              local.get 5
                                              local.get 0
                                              i32.load offset=84
                                              i32.const 1
                                              i32.sub
                                              local.get 2
                                              i32.load
                                              i32.const 3163
                                              i32.mul
                                              i32.and
                                              i32.const 2
                                              i32.shl
                                              i32.add
                                              local.tee 2
                                              i32.load
                                              i32.store offset=4
                                              local.get 2
                                              local.get 6
                                              i32.store
                                              local.get 6
                                              i32.const 1
                                              i32.add
                                              local.set 6
                                              br 1 (;@20;)
                                            end
                                          end
                                          local.get 8
                                          i32.const 1
                                          i32.add
                                          local.set 9
                                          local.get 0
                                          i32.load offset=84
                                          local.set 3
                                          br 5 (;@14;)
                                        else
                                          local.get 5
                                          local.get 4
                                          i32.const 2
                                          i32.shl
                                          i32.add
                                          i32.const -1
                                          i32.store
                                          local.get 4
                                          i32.const 1
                                          i32.add
                                          local.set 4
                                          local.get 0
                                          i32.load offset=84
                                          local.set 3
                                          br 1 (;@18;)
                                        end
                                        unreachable
                                      end
                                      unreachable
                                    end
                                    local.get 0
                                    i32.const 4
                                    i32.add
                                    local.tee 5
                                    i32.const 10
                                    call $fn_21
                                    local.get 1
                                    i32.wrap_i64
                                    local.set 2
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              local.get 1
                                              i64.const -4294967296
                                              i64.and
                                              i64.const 30064771072
                                              i64.eq
                                              if  ;; label = @22
                                                local.get 10
                                                local.get 2
                                                i32.store offset=24
                                                local.get 10
                                                i64.const 4294967296
                                                i64.store offset=16 align=4
                                                local.get 10
                                                i32.const 20
                                                i32.add
                                                local.set 6
                                                local.get 10
                                                i32.const 16
                                                i32.add
                                                local.set 0
                                                br 1 (;@21;)
                                              end
                                              local.get 2
                                              i32.const 4
                                              i32.add
                                              local.set 6
                                              local.get 2
                                              i32.load offset=4
                                              local.tee 4
                                              i32.const 1
                                              i32.ne
                                              br_if 1 (;@20;)
                                              local.get 2
                                              local.tee 0
                                              i32.load offset=8
                                              local.set 2
                                            end
                                            i32.const 1
                                            local.set 4
                                            local.get 2
                                            i32.eqz
                                            br_if 1 (;@19;)
                                            local.get 0
                                            local.set 2
                                          end
                                          local.get 4
                                          i32.const 2
                                          i32.shl
                                          local.tee 4
                                          i32.const 3
                                          i32.sub
                                          local.set 3
                                          local.get 4
                                          local.get 6
                                          i32.add
                                          i32.load
                                          local.set 7
                                          i32.const 24
                                          local.set 0
                                          loop  ;; label = @20
                                            local.get 0
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 2
                                              local.set 0
                                              br 4 (;@17;)
                                            end
                                            local.get 7
                                            local.get 0
                                            i32.shr_u
                                            local.tee 8
                                            i32.const 255
                                            i32.and
                                            i32.const 1
                                            i32.sub
                                            i32.const 254
                                            i32.lt_u
                                            local.get 7
                                            local.get 0
                                            i32.const 1
                                            i32.sub
                                            i32.shr_u
                                            local.get 8
                                            i32.xor
                                            i32.const 1
                                            i32.and
                                            i32.or
                                            br_if 2 (;@18;)
                                            local.get 4
                                            i32.const 1
                                            i32.sub
                                            local.set 4
                                            local.get 0
                                            i32.const 8
                                            i32.sub
                                            local.set 0
                                            br 0 (;@20;)
                                          end
                                          unreachable
                                        end
                                        br 1 (;@17;)
                                      end
                                      local.get 2
                                      local.set 0
                                      local.get 4
                                      local.set 3
                                    end
                                    local.get 5
                                    local.get 3
                                    call $via_QTS_bjson_encode_42
                                    local.get 3
                                    i32.eqz
                                    br_if 13 (;@3;)
                                    local.get 0
                                    i32.const 8
                                    i32.add
                                    local.set 2
                                    local.get 3
                                    i32.const 2
                                    i32.shr_u
                                    local.set 4
                                    i32.const 0
                                    local.set 0
                                    loop  ;; label = @17
                                      local.get 0
                                      local.get 4
                                      i32.eq
                                      if  ;; label = @18
                                        local.get 3
                                        i32.const 3
                                        i32.and
                                        local.set 2
                                        i32.const 0
                                        local.set 0
                                        loop  ;; label = @19
                                          local.get 0
                                          local.get 2
                                          i32.eq
                                          br_if 16 (;@3;)
                                          local.get 5
                                          local.get 6
                                          local.get 6
                                          i32.load
                                          i32.const 2
                                          i32.shl
                                          i32.add
                                          i32.load
                                          local.get 0
                                          i32.const 3
                                          i32.shl
                                          i32.shr_u
                                          i32.const 255
                                          i32.and
                                          call $fn_21
                                          local.get 0
                                          i32.const 1
                                          i32.add
                                          local.set 0
                                          br 0 (;@19;)
                                        end
                                        unreachable
                                      else
                                        local.get 5
                                        local.get 2
                                        local.get 0
                                        i32.const 2
                                        i32.shl
                                        i32.add
                                        i32.load
                                        call $via_QTS_bjson_encode_31
                                        local.get 0
                                        i32.const 1
                                        i32.add
                                        local.set 0
                                        br 1 (;@17;)
                                      end
                                      unreachable
                                    end
                                    unreachable
                                  end
                                  local.get 0
                                  i32.const 4
                                  i32.add
                                  i32.const 1
                                  call $fn_21
                                  br 12 (;@3;)
                                end
                                local.get 7
                                i32.load16_u offset=4
                                local.tee 2
                                i32.const 16384
                                i32.and
                                if  ;; label = @15
                                  local.get 6
                                  i32.const 16695
                                  i32.const 0
                                  call $fn_22
                                  br 13 (;@2;)
                                end
                                local.get 7
                                local.get 2
                                i32.const 16384
                                i32.or
                                i32.store16 offset=4
                                br 1 (;@13;)
                              end
                              local.get 0
                              local.get 9
                              i32.store offset=72
                              local.get 0
                              i32.load offset=68
                              local.get 8
                              i32.const 3
                              i32.shl
                              i32.add
                              local.tee 2
                              local.get 7
                              i32.store
                              local.get 2
                              local.get 5
                              local.get 3
                              i32.const 1
                              i32.sub
                              local.get 7
                              i32.const 3163
                              i32.mul
                              i32.and
                              i32.const 2
                              i32.shl
                              i32.add
                              local.tee 2
                              i32.load
                              i32.store offset=4
                              local.get 2
                              local.get 8
                              i32.store
                            end
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        local.get 7
                                        i32.load16_u offset=6
                                        local.tee 2
                                        i32.const 1
                                        i32.sub
                                        br_table 9 (;@9;) 0 (;@18;) 2 (;@16;) 3 (;@15;) 3 (;@15;) 3 (;@15;) 2 (;@16;) 2 (;@16;) 2 (;@16;) 4 (;@14;) 2 (;@16;) 2 (;@16;) 2 (;@16;) 2 (;@16;) 2 (;@16;) 2 (;@16;) 2 (;@16;) 2 (;@16;) 8 (;@10;) 5 (;@13;) 1 (;@17;)
                                      end
                                      local.get 0
                                      i32.load
                                      local.set 3
                                      local.get 0
                                      i32.const 4
                                      i32.add
                                      local.tee 4
                                      block (result i32)  ;; label = @18
                                        block  ;; label = @19
                                          local.get 0
                                          i32.load8_u offset=28
                                          i32.eqz
                                          br_if 0 (;@19;)
                                          local.get 7
                                          i32.load8_u offset=5
                                          i32.const 1
                                          i32.and
                                          br_if 0 (;@19;)
                                          i32.const 0
                                          local.set 11
                                          i32.const 11
                                          br 1 (;@18;)
                                        end
                                        i32.const 1
                                        local.set 11
                                        i32.const 9
                                      end
                                      call $fn_21
                                      local.get 3
                                      local.get 10
                                      i32.const 16
                                      i32.add
                                      local.get 1
                                      call $fn_219
                                      br_if 12 (;@5;)
                                      local.get 4
                                      local.get 10
                                      i32.load offset=16
                                      local.tee 4
                                      call $via_QTS_bjson_encode_42
                                      local.get 7
                                      i32.load8_u offset=5
                                      i32.const 8
                                      i32.and
                                      i32.eqz
                                      br_if 9 (;@8;)
                                      i32.const 0
                                      local.set 2
                                      loop  ;; label = @18
                                        local.get 7
                                        i32.load offset=40
                                        local.tee 6
                                        local.get 2
                                        i32.le_u
                                        if  ;; label = @19
                                          local.get 6
                                          local.get 4
                                          local.get 4
                                          local.get 6
                                          i32.lt_u
                                          select
                                          local.set 2
                                          loop  ;; label = @20
                                            local.get 2
                                            local.get 6
                                            i32.eq
                                            br_if 13 (;@7;)
                                            local.get 6
                                            i32.const 1
                                            i32.add
                                            local.set 6
                                            local.get 0
                                            i64.const 12884901888
                                            call $via_QTS_bjson_encode_118
                                            i32.eqz
                                            br_if 0 (;@20;)
                                          end
                                          br 14 (;@5;)
                                        end
                                        local.get 2
                                        i32.const 3
                                        i32.shl
                                        local.set 5
                                        local.get 2
                                        i32.const 1
                                        i32.add
                                        local.set 2
                                        local.get 0
                                        local.get 5
                                        local.get 7
                                        i32.load offset=36
                                        i32.add
                                        i64.load
                                        call $via_QTS_bjson_encode_118
                                        i32.eqz
                                        br_if 0 (;@18;)
                                      end
                                      br 12 (;@5;)
                                    end
                                    local.get 2
                                    i32.const 34
                                    i32.eq
                                    br_if 1 (;@15;)
                                  end
                                  local.get 2
                                  i32.const 21
                                  i32.sub
                                  i32.const 65535
                                  i32.and
                                  i32.const 11
                                  i32.le_u
                                  if  ;; label = @16
                                    local.get 7
                                    i32.load offset=32
                                    local.set 3
                                    local.get 0
                                    i32.const 4
                                    i32.add
                                    local.tee 2
                                    i32.const 14
                                    call $fn_21
                                    local.get 2
                                    local.get 7
                                    i32.load8_u offset=6
                                    i32.const 21
                                    i32.sub
                                    i32.const 255
                                    i32.and
                                    call $fn_21
                                    local.get 2
                                    local.get 7
                                    i32.load offset=40
                                    call $via_QTS_bjson_encode_42
                                    local.get 2
                                    local.get 3
                                    i32.load offset=16
                                    call $via_QTS_bjson_encode_42
                                    i32.const -1
                                    i32.const 0
                                    local.get 0
                                    local.get 3
                                    i64.load32_u offset=12
                                    i64.const -4294967296
                                    i64.or
                                    call $via_QTS_bjson_encode_118
                                    select
                                    local.set 9
                                    br 12 (;@4;)
                                  end
                                  local.get 0
                                  i32.load
                                  i32.const 7354
                                  i32.const 0
                                  call $fn_22
                                  br 10 (;@5;)
                                end
                                local.get 0
                                i32.const 4
                                i32.add
                                i32.const 18
                                call $fn_21
                                local.get 0
                                local.get 7
                                i64.load offset=32
                                call $via_QTS_bjson_encode_118
                                local.set 9
                                br 10 (;@4;)
                              end
                              local.get 0
                              i32.const 4
                              i32.add
                              i32.const 17
                              call $fn_21
                              local.get 0
                              local.get 7
                              i64.load offset=32
                              call $via_QTS_bjson_encode_118
                              local.set 9
                              br 9 (;@4;)
                            end
                            local.get 0
                            i32.load8_u offset=29
                            br_if 1 (;@11;)
                            local.get 0
                            i32.load
                            local.set 6
                          end
                          local.get 10
                          local.get 11
                          i32.store
                          local.get 6
                          i32.const 23147
                          local.get 10
                          call $fn_54
                          br 9 (;@2;)
                        end
                        local.get 7
                        i32.load offset=32
                        local.tee 2
                        i32.load8_u offset=8
                        i32.eqz
                        if  ;; label = @11
                          local.get 0
                          i32.const 4
                          i32.add
                          local.tee 3
                          i32.const 16
                          call $fn_21
                          local.get 3
                          local.get 2
                          i32.load
                          call $via_QTS_bjson_encode_42
                          local.get 3
                          local.get 2
                          i32.load offset=4
                          call $via_QTS_bjson_encode_42
                          local.get 0
                          local.get 2
                          i64.load32_u offset=12
                          call $via_QTS_bjson_encode_823
                          local.get 0
                          i32.load
                          local.get 0
                          i32.const 56
                          i32.add
                          i32.const 4
                          local.get 0
                          i32.const -64
                          i32.sub
                          local.get 0
                          i32.load offset=60
                          i32.const 1
                          i32.add
                          call $fn_84
                          br_if 6 (;@5;)
                          local.get 2
                          i32.load offset=12
                          local.set 2
                          local.get 0
                          local.get 0
                          i32.load offset=60
                          local.tee 3
                          i32.const 1
                          i32.add
                          i32.store offset=60
                          local.get 0
                          i32.load offset=56
                          local.get 3
                          i32.const 2
                          i32.shl
                          i32.add
                          local.get 2
                          i32.store
                          i32.const 0
                          local.set 9
                          br 7 (;@4;)
                        end
                        i32.const 18345
                        i32.const 18527
                        i32.const 37521
                        i32.const 9877
                        call $host_b
                        unreachable
                      end
                      local.get 7
                      i32.load offset=32
                      local.tee 2
                      i32.load8_u offset=8
                      if  ;; label = @10
                        local.get 0
                        i32.load
                        call $fn_131
                        br 5 (;@5;)
                      end
                      local.get 0
                      i32.const 4
                      i32.add
                      local.tee 0
                      i32.const 15
                      call $fn_21
                      local.get 0
                      local.get 2
                      i32.load
                      call $via_QTS_bjson_encode_42
                      local.get 0
                      local.get 2
                      i32.load offset=4
                      call $via_QTS_bjson_encode_42
                      local.get 0
                      local.get 2
                      i32.load offset=12
                      local.get 2
                      i32.load
                      call $fn_96
                      drop
                      i32.const 0
                      local.set 9
                      br 5 (;@4;)
                    end
                    local.get 0
                    i32.const 4
                    i32.add
                    local.tee 8
                    i32.const 8
                    call $fn_21
                    local.get 7
                    i32.load offset=20
                    local.tee 12
                    i32.const 48
                    i32.add
                    local.set 4
                    i32.const 0
                    local.set 9
                    i32.const 0
                    local.set 11
                    i32.const 0
                    local.set 3
                    loop  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 3
                          i32.const 1
                          i32.sub
                          br_table 0 (;@11;) 7 (;@4;) 1 (;@10;)
                        end
                        local.get 8
                        local.get 11
                        call $via_QTS_bjson_encode_42
                      end
                      i32.const 0
                      local.set 6
                      local.get 4
                      local.set 2
                      loop  ;; label = @10
                        local.get 12
                        i32.load offset=32
                        local.get 6
                        i32.gt_u
                        if  ;; label = @11
                          block  ;; label = @12
                            local.get 2
                            i32.load offset=4
                            local.tee 5
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 0
                            i32.load
                            local.get 5
                            call $fn_332
                            br_if 0 (;@12;)
                            local.get 2
                            i32.load
                            local.tee 13
                            i32.const 268435456
                            i32.and
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 13
                            i32.const 1073741824
                            i32.ge_u
                            if  ;; label = @13
                              local.get 0
                              i32.load
                              i32.const 17588
                              i32.const 0
                              call $fn_22
                              br 8 (;@5;)
                            end
                            local.get 3
                            i32.eqz
                            if  ;; label = @13
                              local.get 11
                              i32.const 1
                              i32.add
                              local.set 11
                              br 1 (;@12;)
                            end
                            local.get 0
                            local.get 5
                            call $via_QTS_bjson_encode_184
                            local.get 0
                            local.get 7
                            i32.load offset=24
                            local.get 6
                            i32.const 3
                            i32.shl
                            i32.add
                            i64.load
                            call $via_QTS_bjson_encode_118
                            br_if 7 (;@5;)
                          end
                          local.get 2
                          i32.const 8
                          i32.add
                          local.set 2
                          local.get 6
                          i32.const 1
                          i32.add
                          local.set 6
                          br 1 (;@10;)
                        end
                      end
                      local.get 3
                      i32.const 1
                      i32.add
                      local.set 3
                      br 0 (;@9;)
                    end
                    unreachable
                  end
                  i32.const 0
                  local.set 2
                  loop  ;; label = @8
                    local.get 2
                    local.get 4
                    i32.eq
                    br_if 1 (;@7;)
                    local.get 3
                    local.get 2
                    call $fn_508
                    local.tee 6
                    i32.eqz
                    br_if 3 (;@5;)
                    local.get 7
                    i32.load offset=20
                    local.tee 5
                    i32.const 48
                    i32.add
                    local.set 9
                    local.get 5
                    local.get 5
                    i32.load offset=24
                    local.get 6
                    i32.and
                    i32.const -1
                    i32.xor
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    local.set 8
                    loop  ;; label = @9
                      block  ;; label = @10
                        block (result i32)  ;; label = @11
                          local.get 8
                          i32.eqz
                          if  ;; label = @12
                            i32.const 0
                            local.set 8
                            i32.const 0
                            br 1 (;@11;)
                          end
                          local.get 9
                          local.get 8
                          i32.const 1
                          i32.sub
                          i32.const 3
                          i32.shl
                          local.tee 5
                          i32.add
                          local.tee 8
                          i32.load offset=4
                          local.get 6
                          i32.ne
                          br_if 1 (;@10;)
                          local.get 7
                          i32.load offset=24
                          local.get 5
                          i32.add
                        end
                        local.set 5
                        local.get 3
                        local.get 6
                        call $fn_25
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 8
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 8
                            i32.load
                            local.tee 6
                            i32.const 268435456
                            i32.and
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 6
                            i32.const 1073741823
                            i32.gt_u
                            br_if 6 (;@6;)
                            local.get 0
                            local.get 5
                            i64.load
                            call $via_QTS_bjson_encode_118
                            i32.eqz
                            br_if 1 (;@11;)
                            br 7 (;@5;)
                          end
                          local.get 0
                          i64.const 12884901888
                          call $via_QTS_bjson_encode_118
                          br_if 6 (;@5;)
                        end
                        local.get 2
                        i32.const 1
                        i32.add
                        local.set 2
                        br 2 (;@8;)
                      end
                      local.get 8
                      i32.load
                      i32.const 67108863
                      i32.and
                      local.set 8
                      br 0 (;@9;)
                    end
                    unreachable
                  end
                  unreachable
                end
                i32.const 0
                local.set 9
                local.get 11
                br_if 2 (;@4;)
                local.get 7
                i32.load offset=20
                local.tee 2
                i32.const 48
                i32.add
                local.set 4
                local.get 2
                local.get 2
                i32.load offset=24
                i32.const -1
                i32.xor
                i32.const 2
                i32.shl
                i32.const -468
                i32.or
                i32.add
                i32.load
                local.set 2
                block  ;; label = @7
                  loop  ;; label = @8
                    local.get 2
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 4
                    local.get 2
                    i32.const 1
                    i32.sub
                    local.tee 5
                    i32.const 3
                    i32.shl
                    i32.add
                    local.tee 6
                    i32.load
                    local.set 2
                    local.get 6
                    i32.load offset=4
                    i32.const 116
                    i32.ne
                    if  ;; label = @9
                      local.get 2
                      i32.const 67108863
                      i32.and
                      local.set 2
                      br 1 (;@8;)
                    end
                  end
                  local.get 2
                  i32.const 1073741823
                  i32.gt_u
                  br_if 1 (;@6;)
                  local.get 0
                  local.get 7
                  i32.load offset=24
                  local.get 5
                  i32.const 3
                  i32.shl
                  i32.add
                  i64.load
                  call $via_QTS_bjson_encode_118
                  br_if 2 (;@5;)
                  br 3 (;@4;)
                end
                local.get 0
                i64.const 12884901888
                call $via_QTS_bjson_encode_118
                br_if 1 (;@5;)
                br 2 (;@4;)
              end
              local.get 3
              i32.const 17588
              i32.const 0
              call $fn_22
            end
            i32.const -1
            local.set 9
          end
          local.get 7
          local.get 7
          i32.load16_u offset=4
          i32.const 49151
          i32.and
          i32.store16 offset=4
          local.get 9
          br_if 1 (;@2;)
        end
        i32.const 0
        local.set 4
        br 1 (;@1;)
      end
      i32.const -1
      local.set 4
    end
    local.get 10
    i32.const 32
    i32.add
    global.set 0
    local.get 4)
  ;; Function 119
  ;; Direct callers in the API: QTS_GetOwnPropertyNames
  (func $fn_119 (type 16) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 7
    global.set 0
    local.get 1
    i32.const 0
    i32.store
    local.get 2
    i32.const 0
    i32.store
    local.get 7
    i32.const 0
    i32.store offset=44
    local.get 7
    i32.const 0
    i32.store offset=40
    local.get 4
    i32.const 48
    i32.and
    local.set 11
    local.get 4
    i32.const 16
    i32.and
    local.set 17
    local.get 3
    i32.load offset=20
    local.tee 13
    i32.const 48
    i32.add
    local.set 5
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            loop  ;; label = @5
              local.get 13
              i32.load offset=32
              local.get 10
              i32.gt_s
              if  ;; label = @6
                block  ;; label = @7
                  local.get 5
                  i32.load offset=4
                  local.tee 9
                  i32.eqz
                  br_if 0 (;@7;)
                  i32.const 0
                  local.get 17
                  local.get 5
                  i32.load
                  i32.const 268435456
                  i32.and
                  select
                  local.get 4
                  local.get 0
                  local.get 9
                  call $fn_332
                  local.tee 6
                  i32.shr_u
                  i32.const 1
                  i32.and
                  i32.eqz
                  i32.or
                  br_if 0 (;@7;)
                  block  ;; label = @8
                    local.get 11
                    i32.eqz
                    local.get 5
                    i32.load
                    i32.const -1073741825
                    i32.gt_s
                    i32.or
                    br_if 0 (;@8;)
                    local.get 3
                    i32.load offset=24
                    local.get 10
                    i32.const 3
                    i32.shl
                    i32.add
                    i32.load
                    i32.load offset=16
                    i64.load32_u offset=4
                    i64.const 32
                    i64.shl
                    i64.const 17179869184
                    i64.ne
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 5
                    i32.load offset=4
                    call $fn_222
                    i32.const -1
                    local.set 5
                    br 4 (;@4;)
                  end
                  local.get 0
                  local.get 7
                  i32.const 36
                  i32.add
                  local.get 9
                  call $fn_177
                  if  ;; label = @8
                    local.get 12
                    i32.const 1
                    i32.add
                    local.set 12
                    br 1 (;@7;)
                  end
                  local.get 6
                  i32.eqz
                  if  ;; label = @8
                    local.get 8
                    i32.const 1
                    i32.add
                    local.set 8
                    br 1 (;@7;)
                  end
                  local.get 14
                  i32.const 1
                  i32.add
                  local.set 14
                end
                local.get 5
                i32.const 8
                i32.add
                local.set 5
                local.get 10
                i32.const 1
                i32.add
                local.set 10
                br 1 (;@5;)
              end
            end
            i32.const 0
            local.set 10
            block  ;; label = @5
              local.get 3
              i32.load16_u offset=4
              local.tee 9
              i32.const 1024
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 9
              i32.const 2048
              i32.and
              if  ;; label = @6
                local.get 4
                i32.const 1
                i32.and
                i32.eqz
                br_if 1 (;@5;)
                local.get 3
                i32.load offset=40
                local.get 12
                i32.add
                local.set 12
                br 1 (;@5;)
              end
              local.get 3
              i32.load16_u offset=6
              local.tee 9
              i32.const 5
              i32.eq
              if  ;; label = @6
                local.get 4
                i32.const 1
                i32.and
                i32.eqz
                br_if 1 (;@5;)
                i32.const 0
                local.set 5
                local.get 3
                i64.load offset=32
                local.tee 23
                i64.const -4294967296
                i64.and
                i64.const -30064771072
                i64.eq
                if (result i32)  ;; label = @7
                  local.get 23
                  i32.wrap_i64
                  i32.load offset=4
                  i32.const 2147483647
                  i32.and
                else
                  i32.const 0
                end
                local.get 12
                i32.add
                local.set 12
                br 1 (;@5;)
              end
              local.get 0
              i32.load offset=16
              i32.load offset=68
              local.get 9
              i32.const 24
              i32.mul
              i32.add
              i32.load offset=20
              local.tee 9
              i32.eqz
              br_if 0 (;@5;)
              local.get 9
              i32.load offset=4
              local.tee 9
              i32.eqz
              br_if 0 (;@5;)
              i32.const -1
              local.set 5
              local.get 0
              local.get 7
              i32.const 44
              i32.add
              local.get 7
              i32.const 40
              i32.add
              local.get 3
              i64.extend_i32_u
              i64.const -4294967296
              i64.or
              local.get 9
              call_indirect (type 39)
              br_if 1 (;@4;)
              i32.const 0
              local.set 13
              loop  ;; label = @6
                local.get 13
                local.get 7
                i32.load offset=40
                i32.ge_u
                br_if 1 (;@5;)
                block  ;; label = @7
                  local.get 4
                  local.get 0
                  local.get 13
                  i32.const 3
                  i32.shl
                  local.tee 9
                  local.get 7
                  i32.load offset=44
                  i32.add
                  i32.load offset=4
                  local.tee 6
                  call $fn_332
                  i32.shr_u
                  i32.const 1
                  i32.and
                  if  ;; label = @8
                    block  ;; label = @9
                      local.get 11
                      i32.eqz
                      if  ;; label = @10
                        i32.const 0
                        local.set 6
                        br 1 (;@9;)
                      end
                      local.get 0
                      local.get 7
                      local.get 3
                      local.get 6
                      call $fn_74
                      local.tee 6
                      i32.const 0
                      i32.lt_s
                      br_if 2 (;@7;)
                      local.get 6
                      if (result i32)  ;; label = @10
                        local.get 7
                        i32.load
                        local.get 0
                        local.get 7
                        call $fn_78
                        i32.const 2
                        i32.shr_u
                        i32.const 1
                        i32.and
                      else
                        i32.const 0
                      end
                      local.set 6
                      local.get 7
                      i32.load offset=44
                      local.get 9
                      i32.add
                      local.get 6
                      i32.store
                    end
                    local.get 10
                    local.get 17
                    i32.eqz
                    local.get 6
                    i32.or
                    i32.const 1
                    i32.and
                    i32.add
                    local.set 10
                  end
                  local.get 13
                  i32.const 1
                  i32.add
                  local.set 13
                  br 1 (;@6;)
                end
              end
              local.get 0
              local.get 7
              i32.load offset=44
              local.get 7
              i32.load offset=40
              call $fn_88
              br 1 (;@4;)
            end
            block  ;; label = @5
              block  ;; label = @6
                local.get 8
                local.get 12
                i32.add
                local.tee 18
                local.get 12
                i32.lt_u
                br_if 0 (;@6;)
                local.get 14
                local.get 18
                i32.add
                local.tee 8
                local.get 18
                i32.lt_u
                br_if 0 (;@6;)
                local.get 8
                local.get 10
                i32.add
                local.tee 15
                local.get 8
                i32.lt_u
                br_if 0 (;@6;)
                local.get 15
                i32.const 0
                i32.ge_s
                br_if 1 (;@5;)
              end
              local.get 0
              call $fn_201
              local.get 0
              local.get 7
              i32.load offset=44
              local.get 7
              i32.load offset=40
              call $fn_88
              i32.const -1
              local.set 5
              br 1 (;@4;)
            end
            local.get 0
            i32.const 1
            local.get 15
            local.get 15
            i32.const 1
            i32.le_u
            select
            i32.const 3
            i32.shl
            call $fn_39
            local.tee 16
            i32.eqz
            if  ;; label = @5
              local.get 0
              local.get 7
              i32.load offset=44
              local.get 7
              i32.load offset=40
              call $fn_88
              i32.const -1
              local.set 5
              br 1 (;@4;)
            end
            local.get 3
            i32.load offset=20
            local.tee 21
            i32.const 48
            i32.add
            local.set 5
            i32.const 0
            local.set 8
            local.get 12
            local.set 9
            local.get 18
            local.set 11
            i32.const 1
            local.set 20
            i32.const 0
            local.set 10
            loop  ;; label = @5
              local.get 10
              local.get 21
              i32.load offset=32
              i32.ge_s
              i32.eqz
              if  ;; label = @6
                block  ;; label = @7
                  local.get 5
                  i32.load offset=4
                  local.tee 19
                  i32.eqz
                  br_if 0 (;@7;)
                  i32.const 0
                  local.get 17
                  local.get 5
                  i32.load
                  i32.const 268435456
                  i32.and
                  local.tee 6
                  select
                  local.get 4
                  local.get 0
                  local.get 19
                  call $fn_332
                  local.tee 14
                  i32.shr_u
                  i32.const 1
                  i32.and
                  i32.eqz
                  i32.or
                  br_if 0 (;@7;)
                  local.get 6
                  i32.const 28
                  i32.shr_u
                  local.set 22
                  block (result i32)  ;; label = @8
                    local.get 0
                    local.get 7
                    i32.const 36
                    i32.add
                    local.get 19
                    call $fn_177
                    if  ;; label = @9
                      local.get 8
                      i32.const 1
                      i32.add
                      local.set 6
                      i32.const 0
                      local.set 20
                      local.get 9
                      local.set 13
                      local.get 11
                      br 1 (;@8;)
                    end
                    local.get 14
                    i32.eqz
                    if  ;; label = @9
                      local.get 9
                      i32.const 1
                      i32.add
                      local.set 13
                      local.get 8
                      local.set 6
                      local.get 9
                      local.set 8
                      local.get 11
                      br 1 (;@8;)
                    end
                    local.get 8
                    local.set 6
                    local.get 9
                    local.set 13
                    local.get 11
                    local.tee 8
                    i32.const 1
                    i32.add
                  end
                  local.get 0
                  local.get 19
                  call $fn_32
                  local.set 11
                  local.get 16
                  local.get 8
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 8
                  local.get 22
                  i32.store
                  local.get 8
                  local.get 11
                  i32.store offset=4
                  local.get 6
                  local.set 8
                  local.get 13
                  local.set 9
                  local.set 11
                end
                local.get 5
                i32.const 8
                i32.add
                local.set 5
                local.get 10
                i32.const 1
                i32.add
                local.set 10
                br 1 (;@5;)
              end
            end
            block  ;; label = @5
              local.get 3
              i32.load16_u offset=4
              local.tee 6
              i32.const 1024
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              block (result i32)  ;; label = @6
                local.get 6
                i32.const 2048
                i32.and
                if  ;; label = @7
                  local.get 4
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 3
                  i32.load offset=40
                  local.tee 3
                  i32.const 0
                  local.get 3
                  i32.const 0
                  i32.gt_s
                  select
                  br 1 (;@6;)
                end
                local.get 3
                i32.load16_u offset=6
                i32.const 5
                i32.ne
                if  ;; label = @7
                  i32.const 0
                  local.set 5
                  loop  ;; label = @8
                    local.get 7
                    i32.load offset=44
                    local.set 3
                    local.get 5
                    local.get 7
                    i32.load offset=40
                    i32.ge_u
                    i32.eqz
                    if  ;; label = @9
                      block  ;; label = @10
                        i32.const 0
                        local.get 17
                        local.get 3
                        local.get 5
                        i32.const 3
                        i32.shl
                        i32.add
                        local.tee 6
                        i32.load
                        local.tee 3
                        select
                        local.get 4
                        local.get 0
                        local.get 6
                        i32.load offset=4
                        local.tee 6
                        call $fn_332
                        i32.shr_u
                        i32.const 1
                        i32.and
                        i32.eqz
                        i32.or
                        i32.eqz
                        if  ;; label = @11
                          local.get 16
                          local.get 11
                          i32.const 3
                          i32.shl
                          i32.add
                          local.tee 14
                          local.get 3
                          i32.store
                          local.get 14
                          local.get 6
                          i32.store offset=4
                          local.get 11
                          i32.const 1
                          i32.add
                          local.set 11
                          br 1 (;@10;)
                        end
                        local.get 0
                        local.get 6
                        call $fn_25
                      end
                      local.get 5
                      i32.const 1
                      i32.add
                      local.set 5
                      br 1 (;@8;)
                    end
                  end
                  local.get 0
                  i32.load offset=16
                  local.tee 4
                  i32.const 16
                  i32.add
                  local.get 3
                  local.get 4
                  i32.load offset=4
                  call_indirect (type 0)
                  br 2 (;@5;)
                end
                local.get 4
                i32.const 1
                i32.and
                i32.eqz
                br_if 1 (;@5;)
                i32.const 0
                local.get 3
                i64.load offset=32
                local.tee 23
                i64.const -4294967296
                i64.and
                i64.const -30064771072
                i64.ne
                br_if 0 (;@6;)
                drop
                local.get 23
                i32.wrap_i64
                i32.load offset=4
                i32.const 2147483647
                i32.and
              end
              local.set 13
              i32.const 0
              local.set 5
              loop  ;; label = @6
                local.get 5
                local.get 13
                i32.eq
                br_if 1 (;@5;)
                local.get 16
                local.get 8
                i32.const 3
                i32.shl
                i32.add
                local.tee 3
                i32.const 1
                i32.store
                local.get 3
                local.get 5
                i32.const -2147483648
                i32.or
                i32.store offset=4
                local.get 5
                i32.const 1
                i32.add
                local.set 5
                local.get 8
                i32.const 1
                i32.add
                local.set 8
                br 0 (;@6;)
              end
              unreachable
            end
            local.get 8
            local.get 12
            i32.ne
            br_if 1 (;@3;)
            local.get 9
            local.get 18
            i32.ne
            br_if 2 (;@2;)
            local.get 11
            local.get 15
            i32.ne
            br_if 3 (;@1;)
            local.get 12
            i32.eqz
            local.get 20
            i32.or
            i32.eqz
            if  ;; label = @5
              local.get 16
              local.get 12
              i32.const 8
              i32.const 45
              local.get 0
              call $fn_217
            end
            local.get 1
            local.get 16
            i32.store
            local.get 2
            local.get 15
            i32.store
            i32.const 0
            local.set 5
          end
          local.get 7
          i32.const 48
          i32.add
          global.set 0
          local.get 5
          return
        end
        i32.const 5398
        i32.const 18527
        i32.const 8374
        i32.const 12579
        call $host_b
        unreachable
      end
      i32.const 5353
      i32.const 18527
      i32.const 8375
      i32.const 12579
      call $host_b
      unreachable
    end
    i32.const 5470
    i32.const 18527
    i32.const 8376
    i32.const 12579
    call $host_b
    unreachable)
  ;; Function 120
  ;; Direct callers in the API: QTS_DefineProp
  (func $fn_120 (type 35) (param i32 i64 i32 i64 i64 i64 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 10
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
        local.get 6
        i32.const 6144
        i32.and
        local.tee 14
        i32.eqz
        local.get 6
        i32.const 8
        i32.shr_u
        local.tee 16
        local.get 6
        i32.const -1
        i32.xor
        i32.and
        i32.const -1
        i32.xor
        i32.const 7
        i32.and
        local.tee 17
        i32.const 7
        i32.eq
        i32.and
        local.set 18
        local.get 6
        i32.const 8192
        i32.and
        local.set 12
        local.get 2
        i32.const 2147483647
        i32.and
        local.set 13
        local.get 1
        i32.wrap_i64
        local.set 8
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                loop  ;; label = @7
                  local.get 8
                  i32.load offset=20
                  local.tee 7
                  i32.const 48
                  i32.add
                  local.set 9
                  local.get 7
                  local.get 7
                  i32.load offset=24
                  local.get 2
                  i32.and
                  i32.const -1
                  i32.xor
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.set 7
                  block  ;; label = @8
                    loop  ;; label = @9
                      local.get 7
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 2
                      local.get 9
                      local.get 7
                      i32.const 1
                      i32.sub
                      i32.const 3
                      i32.shl
                      local.tee 11
                      i32.add
                      local.tee 7
                      i32.load offset=4
                      i32.ne
                      if  ;; label = @10
                        local.get 7
                        i32.load
                        i32.const 67108863
                        i32.and
                        local.set 7
                        br 1 (;@9;)
                      end
                    end
                    local.get 8
                    i32.load offset=24
                    local.get 11
                    i32.add
                    local.set 9
                    local.get 10
                    local.get 7
                    i32.store offset=12
                    local.get 12
                    i32.eqz
                    local.get 7
                    i32.load
                    local.tee 11
                    i32.const 536870912
                    i32.and
                    i32.eqz
                    i32.or
                    i32.eqz
                    if  ;; label = @9
                      local.get 3
                      i64.const -38654705664
                      i64.ge_u
                      if  ;; label = @10
                        local.get 3
                        i32.wrap_i64
                        local.tee 7
                        local.get 7
                        i32.load
                        i32.const 1
                        i32.add
                        i32.store
                      end
                      local.get 0
                      local.get 10
                      i32.const 8
                      i32.add
                      local.get 3
                      i32.const 0
                      call $fn_331
                      br_if 7 (;@2;)
                      block (result i64)  ;; label = @10
                        local.get 10
                        i32.load offset=8
                        local.tee 7
                        i32.const 0
                        i32.ge_s
                        if  ;; label = @11
                          local.get 7
                          i64.extend_i32_u
                          br 1 (;@10;)
                        end
                        i64.const -42949672960
                        local.get 7
                        f64.convert_i32_u
                        i64.reinterpret_f64
                        local.tee 3
                        i64.const 9221120279990763520
                        i64.sub
                        local.get 3
                        i64.const 9218868437227405312
                        i64.gt_u
                        select
                      end
                      local.set 3
                      local.get 8
                      i32.load offset=20
                      local.tee 7
                      i32.const 48
                      i32.add
                      local.set 9
                      local.get 7
                      local.get 7
                      i32.load offset=24
                      local.get 2
                      i32.and
                      i32.const -1
                      i32.xor
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      local.set 7
                      block  ;; label = @10
                        loop  ;; label = @11
                          local.get 7
                          if  ;; label = @12
                            local.get 9
                            local.get 7
                            i32.const 1
                            i32.sub
                            i32.const 3
                            i32.shl
                            local.tee 11
                            i32.add
                            local.tee 7
                            i32.load offset=4
                            local.get 2
                            i32.eq
                            br_if 2 (;@10;)
                            local.get 7
                            i32.load
                            i32.const 67108863
                            i32.and
                            local.set 7
                            br 1 (;@11;)
                          end
                        end
                        i32.const 19912
                        i32.const 18527
                        i32.const 9958
                        i32.const 3639
                        call $host_b
                        unreachable
                      end
                      local.get 8
                      i32.load offset=24
                      local.get 11
                      i32.add
                      local.set 9
                      local.get 10
                      local.get 7
                      i32.store offset=12
                      local.get 7
                      i32.load
                      local.set 11
                    end
                    local.get 11
                    i32.const 26
                    i32.shr_u
                    local.tee 15
                    local.get 6
                    call $fn_415
                    i32.eqz
                    br_if 5 (;@3;)
                    local.get 15
                    i32.const 48
                    i32.and
                    local.tee 15
                    i32.const 48
                    i32.eq
                    if  ;; label = @9
                      local.get 0
                      local.get 8
                      local.get 2
                      local.get 9
                      local.get 7
                      call $fn_250
                      i32.eqz
                      br_if 2 (;@7;)
                      br 7 (;@2;)
                    end
                    block  ;; label = @9
                      local.get 6
                      i32.const 14848
                      i32.and
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 14
                      if  ;; label = @10
                        local.get 4
                        i32.wrap_i64
                        local.tee 13
                        i32.const 0
                        local.get 0
                        local.get 4
                        call $fn_48
                        select
                        local.set 2
                        local.get 5
                        i32.wrap_i64
                        local.tee 14
                        i32.const 0
                        local.get 0
                        local.get 5
                        call $fn_48
                        select
                        local.set 12
                        block  ;; label = @11
                          local.get 11
                          i32.const -1073741824
                          i32.and
                          i32.const 1073741824
                          i32.ne
                          if  ;; label = @12
                            i32.const -1
                            local.set 7
                            local.get 0
                            local.get 8
                            local.get 10
                            i32.const 12
                            i32.add
                            call $fn_216
                            br_if 11 (;@1;)
                            block  ;; label = @13
                              local.get 10
                              i32.load offset=12
                              local.tee 11
                              i32.load
                              i32.const -1073741825
                              i32.le_s
                              if  ;; label = @14
                                local.get 8
                                i32.load16_u offset=6
                                i32.const 49
                                i32.eq
                                if  ;; label = @15
                                  local.get 0
                                  local.get 8
                                  local.get 11
                                  local.get 9
                                  call $fn_723
                                  br_if 14 (;@1;)
                                end
                                local.get 0
                                i32.load offset=16
                                local.get 9
                                i32.load
                                call $fn_141
                                br 1 (;@13;)
                              end
                              local.get 0
                              local.get 9
                              i64.load
                              call $fn_19
                            end
                            local.get 10
                            i32.load offset=12
                            local.tee 7
                            local.get 7
                            i32.load
                            i32.const 402653183
                            i32.and
                            i32.const 1073741824
                            i32.or
                            i32.store
                            local.get 9
                            i64.const 0
                            i64.store
                            br 1 (;@11;)
                          end
                          local.get 11
                          i32.const 67108864
                          i32.and
                          br_if 0 (;@11;)
                          local.get 6
                          i32.const 2048
                          i32.and
                          if  ;; label = @12
                            local.get 2
                            local.get 9
                            i32.load
                            i32.ne
                            br_if 9 (;@3;)
                          end
                          local.get 6
                          i32.const 4096
                          i32.and
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 12
                          local.get 9
                          i32.load offset=4
                          i32.ne
                          br_if 8 (;@3;)
                        end
                        local.get 6
                        i32.const 2048
                        i32.and
                        if  ;; label = @11
                          local.get 9
                          i32.load
                          local.tee 7
                          if  ;; label = @12
                            local.get 0
                            local.get 7
                            i64.extend_i32_u
                            i64.const -4294967296
                            i64.or
                            call $fn_19
                          end
                          local.get 2
                          i32.eqz
                          local.get 4
                          i64.const -38654705664
                          i64.lt_u
                          i32.or
                          i32.eqz
                          if  ;; label = @12
                            local.get 13
                            local.get 13
                            i32.load
                            i32.const 1
                            i32.add
                            i32.store
                          end
                          local.get 9
                          local.get 2
                          i32.store
                        end
                        local.get 6
                        i32.const 4096
                        i32.and
                        i32.eqz
                        br_if 1 (;@9;)
                        local.get 9
                        i32.load offset=4
                        local.tee 2
                        if  ;; label = @11
                          local.get 0
                          local.get 2
                          i64.extend_i32_u
                          i64.const -4294967296
                          i64.or
                          call $fn_19
                        end
                        local.get 12
                        i32.eqz
                        local.get 5
                        i64.const -38654705664
                        i64.lt_u
                        i32.or
                        i32.eqz
                        if  ;; label = @11
                          local.get 14
                          local.get 14
                          i32.load
                          i32.const 1
                          i32.add
                          i32.store
                        end
                        local.get 9
                        local.get 12
                        i32.store offset=4
                        br 1 (;@9;)
                      end
                      block  ;; label = @10
                        local.get 15
                        i32.const 32
                        i32.eq
                        br_if 0 (;@10;)
                        block  ;; label = @11
                          local.get 15
                          i32.const 16
                          i32.eq
                          if  ;; label = @12
                            i32.const 0
                            local.set 11
                            local.get 8
                            i32.load16_u offset=6
                            i32.const 49
                            i32.eq
                            if  ;; label = @13
                              local.get 0
                              local.get 8
                              i64.load offset=32
                              local.get 2
                              i32.const 0
                              call $fn_722
                              local.tee 11
                              i32.eqz
                              br_if 11 (;@2;)
                            end
                            local.get 0
                            local.get 8
                            local.get 10
                            i32.const 12
                            i32.add
                            call $fn_216
                            if  ;; label = @13
                              i32.const -1
                              local.set 7
                              local.get 11
                              i32.eqz
                              br_if 12 (;@1;)
                              local.get 0
                              i32.load offset=16
                              local.get 11
                              call $fn_141
                              br 12 (;@1;)
                            end
                            local.get 9
                            i32.load
                            local.tee 2
                            if  ;; label = @13
                              local.get 0
                              local.get 2
                              i64.extend_i32_u
                              i64.const -4294967296
                              i64.or
                              call $fn_19
                            end
                            local.get 9
                            i32.load offset=4
                            local.tee 2
                            if  ;; label = @13
                              local.get 0
                              local.get 2
                              i64.extend_i32_u
                              i64.const -4294967296
                              i64.or
                              call $fn_19
                            end
                            local.get 10
                            i32.load offset=12
                            local.tee 2
                            i32.load
                            i32.const 939524095
                            i32.and
                            local.set 7
                            local.get 11
                            i32.eqz
                            br_if 1 (;@11;)
                            local.get 2
                            local.get 7
                            i32.const -2013265920
                            i32.or
                            i32.store
                            local.get 9
                            local.get 11
                            i32.store
                            br 2 (;@10;)
                          end
                          local.get 12
                          i32.eqz
                          local.get 11
                          i32.const 201326592
                          i32.and
                          i32.or
                          br_if 1 (;@10;)
                          local.get 0
                          local.get 3
                          local.get 9
                          i64.load
                          call $fn_69
                          i32.eqz
                          br_if 8 (;@3;)
                          br 7 (;@4;)
                        end
                        local.get 2
                        local.get 7
                        i32.store
                        local.get 9
                        i64.const 12884901888
                        i64.store
                      end
                      local.get 10
                      i32.load offset=12
                      i32.load
                      local.tee 2
                      i32.const -1073741825
                      i32.le_s
                      if  ;; label = @10
                        block  ;; label = @11
                          local.get 12
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 9
                          i32.load
                          i32.load offset=16
                          local.set 2
                          local.get 8
                          i32.load16_u offset=6
                          i32.const 11
                          i32.eq
                          if  ;; label = @12
                            local.get 0
                            local.get 3
                            local.get 2
                            i64.load
                            call $fn_69
                            i32.eqz
                            br_if 9 (;@3;)
                            br 1 (;@11;)
                          end
                          local.get 3
                          i64.const -38654705664
                          i64.ge_u
                          if  ;; label = @12
                            local.get 3
                            i32.wrap_i64
                            local.tee 7
                            local.get 7
                            i32.load
                            i32.const 1
                            i32.add
                            i32.store
                          end
                          local.get 0
                          local.get 2
                          local.get 3
                          call $fn_33
                        end
                        local.get 6
                        i32.const 514
                        i32.and
                        i32.const 512
                        i32.ne
                        br_if 1 (;@9;)
                        local.get 8
                        i32.load16_u offset=6
                        i32.const 11
                        i32.eq
                        if  ;; label = @11
                          local.get 0
                          local.get 6
                          i32.const 14540
                          call $fn_135
                          local.set 7
                          br 10 (;@1;)
                        end
                        local.get 0
                        local.get 8
                        local.get 10
                        i32.const 12
                        i32.add
                        call $fn_216
                        br_if 8 (;@2;)
                        local.get 9
                        i32.load
                        local.set 7
                        local.get 8
                        i32.load16_u offset=6
                        i32.const 49
                        i32.eq
                        if  ;; label = @11
                          local.get 7
                          i32.const 1
                          i32.store8 offset=7
                          local.get 10
                          i32.load offset=12
                          local.tee 2
                          local.get 2
                          i32.load
                          i32.const -134217729
                          i32.and
                          i32.store
                          br 2 (;@9;)
                        end
                        local.get 7
                        i32.load offset=16
                        i64.load
                        local.tee 1
                        i64.const -38654705664
                        i64.ge_u
                        if  ;; label = @11
                          local.get 1
                          i32.wrap_i64
                          local.tee 2
                          local.get 2
                          i32.load
                          i32.const 1
                          i32.add
                          i32.store
                          local.get 9
                          i32.load
                          local.set 7
                        end
                        local.get 0
                        i32.load offset=16
                        local.get 7
                        call $fn_141
                        local.get 9
                        local.get 1
                        i64.store
                        local.get 10
                        i32.load offset=12
                        local.tee 2
                        local.get 2
                        i32.load
                        i32.const 939524095
                        i32.and
                        i32.store
                        br 1 (;@9;)
                      end
                      local.get 2
                      i32.const 536870912
                      i32.and
                      if  ;; label = @10
                        i32.const 1
                        local.set 7
                        local.get 12
                        if  ;; label = @11
                          local.get 3
                          i64.const -38654705664
                          i64.ge_u
                          if  ;; label = @12
                            local.get 3
                            i32.wrap_i64
                            local.tee 2
                            local.get 2
                            i32.load
                            i32.const 1
                            i32.add
                            i32.store
                          end
                          local.get 0
                          local.get 8
                          local.get 3
                          local.get 6
                          call $fn_726
                          local.set 7
                        end
                        local.get 6
                        i32.const 514
                        i32.and
                        i32.const 512
                        i32.ne
                        br_if 9 (;@1;)
                        local.get 10
                        local.get 8
                        i32.load offset=20
                        local.tee 2
                        i32.const 48
                        i32.add
                        i32.store offset=12
                        local.get 0
                        local.get 8
                        local.get 10
                        i32.const 12
                        i32.add
                        local.get 2
                        i32.load offset=48
                        i32.const 26
                        i32.shr_u
                        i32.const 61
                        i32.and
                        call $fn_414
                        br_if 8 (;@2;)
                        br 9 (;@1;)
                      end
                      local.get 12
                      if  ;; label = @10
                        local.get 0
                        local.get 9
                        i64.load
                        call $fn_19
                        local.get 3
                        i64.const -38654705664
                        i64.ge_u
                        if  ;; label = @11
                          local.get 3
                          i32.wrap_i64
                          local.tee 2
                          local.get 2
                          i32.load
                          i32.const 1
                          i32.add
                          i32.store
                        end
                        local.get 9
                        local.get 3
                        i64.store
                      end
                      local.get 6
                      i32.const 512
                      i32.and
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      local.get 8
                      local.get 10
                      i32.const 12
                      i32.add
                      local.get 10
                      i32.load offset=12
                      i32.load
                      i32.const 26
                      i32.shr_u
                      i32.const 61
                      i32.and
                      local.get 6
                      i32.const 2
                      i32.and
                      i32.or
                      call $fn_414
                      br_if 7 (;@2;)
                    end
                    i32.const -1
                    i32.const 1
                    local.get 0
                    local.get 8
                    local.get 10
                    i32.const 12
                    i32.add
                    local.get 16
                    local.get 6
                    local.get 10
                    i32.load offset=12
                    i32.load
                    i32.const 26
                    i32.shr_u
                    local.tee 0
                    i32.xor
                    i32.and
                    i32.const 5
                    i32.and
                    local.get 0
                    i32.xor
                    call $fn_414
                    select
                    local.set 7
                    br 7 (;@1;)
                  end
                  local.get 10
                  i32.const 0
                  i32.store offset=12
                  local.get 8
                  i32.load8_u offset=5
                  i32.const 8
                  i32.and
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 8
                  i32.load16_u offset=6
                  local.tee 7
                  i32.const 2
                  i32.ne
                  br_if 1 (;@6;)
                  local.get 2
                  i32.const 0
                  i32.ge_s
                  br_if 2 (;@5;)
                  local.get 13
                  local.get 8
                  i32.load offset=40
                  i32.ge_u
                  br_if 2 (;@5;)
                  local.get 18
                  i32.eqz
                  if  ;; label = @8
                    local.get 0
                    local.get 8
                    call $fn_413
                    i32.eqz
                    br_if 1 (;@7;)
                    br 6 (;@2;)
                  end
                end
                i32.const 1
                local.set 7
                local.get 12
                i32.eqz
                br_if 5 (;@1;)
                local.get 8
                i32.load offset=36
                local.get 13
                i32.const 3
                i32.shl
                i32.add
                local.set 2
                local.get 3
                i64.const -38654705664
                i64.ge_u
                if  ;; label = @7
                  local.get 3
                  i32.wrap_i64
                  local.tee 6
                  local.get 6
                  i32.load
                  i32.const 1
                  i32.add
                  i32.store
                end
                local.get 0
                local.get 2
                local.get 3
                call $fn_33
                br 5 (;@1;)
              end
              local.get 7
              i32.const 21
              i32.sub
              i32.const 65535
              i32.and
              i32.const 11
              i32.gt_u
              br_if 0 (;@5;)
              block  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  i32.const 0
                  i32.ge_s
                  if  ;; label = @8
                    local.get 0
                    local.get 2
                    call $fn_721
                    local.tee 1
                    i64.const -4294967296
                    i64.and
                    local.tee 19
                    i64.const 12884901888
                    i64.eq
                    br_if 3 (;@5;)
                    local.get 19
                    i64.const 25769803776
                    i64.eq
                    br_if 6 (;@2;)
                    i32.const -1
                    local.set 7
                    local.get 0
                    local.get 1
                    call $fn_720
                    local.tee 2
                    i32.const 0
                    i32.lt_s
                    if  ;; label = @9
                      local.get 0
                      local.get 1
                      call $fn_19
                      br 8 (;@1;)
                    end
                    local.get 2
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      local.get 1
                      call $fn_19
                      local.get 0
                      local.get 6
                      i32.const 3942
                      call $fn_135
                      local.set 7
                      br 8 (;@1;)
                    end
                    block (result i32)  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              i32.const 8
                              local.get 1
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
                              br_table 2 (;@11;) 1 (;@12;) 0 (;@13;)
                            end
                            local.get 2
                            i32.const -9
                            i32.eq
                            br_if 2 (;@10;)
                            i32.const 0
                            local.get 2
                            br_if 3 (;@9;)
                            drop
                            local.get 1
                            i64.const 2147483648
                            i64.and
                            i64.const 31
                            i64.shr_u
                            i32.wrap_i64
                            br 3 (;@9;)
                          end
                          local.get 1
                          i64.const 9221120279990763520
                          i64.add
                          i64.const 63
                          i64.shr_u
                          i32.wrap_i64
                          br 2 (;@9;)
                        end
                        local.get 1
                        i64.const 2147483648
                        i64.and
                        i64.const 31
                        i64.shr_u
                        i32.wrap_i64
                        br 1 (;@9;)
                      end
                      local.get 1
                      i32.wrap_i64
                      local.tee 2
                      i32.const 4
                      i32.add
                      local.get 2
                      i32.load offset=4
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      i32.const 31
                      i32.shr_u
                    end
                    local.get 0
                    local.get 1
                    call $fn_19
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 0
                    local.get 6
                    i32.const 3975
                    call $fn_135
                    local.set 7
                    br 7 (;@1;)
                  end
                  local.get 13
                  local.get 8
                  i32.load offset=40
                  i32.lt_u
                  br_if 1 (;@6;)
                end
                local.get 0
                local.get 6
                i32.const 4005
                call $fn_135
                local.set 7
                br 5 (;@1;)
              end
              local.get 14
              i32.eqz
              local.get 17
              i32.const 7
              i32.eq
              i32.and
              i32.eqz
              if  ;; label = @6
                local.get 0
                local.get 6
                i32.const 7965
                call $fn_135
                local.set 7
                br 5 (;@1;)
              end
              local.get 12
              i32.eqz
              br_if 1 (;@4;)
              local.get 3
              i64.const -38654705664
              i64.ge_u
              if  ;; label = @6
                local.get 3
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
              local.get 13
              i64.extend_i32_u
              local.get 3
              local.get 6
              call $fn_248
              local.set 7
              br 4 (;@1;)
            end
            local.get 0
            local.get 8
            local.get 2
            local.get 3
            local.get 4
            local.get 5
            local.get 6
            call $fn_725
            local.set 7
            br 3 (;@1;)
          end
          i32.const 1
          local.set 7
          br 2 (;@1;)
        end
        local.get 0
        local.get 6
        i32.const 15666
        call $fn_135
        local.set 7
        br 1 (;@1;)
      end
      i32.const -1
      local.set 7
    end
    local.get 10
    i32.const 16
    i32.add
    global.set 0
    local.get 7)
  ;; Function 121
  (func $fn_121 (type 9) (param i32)
    (local i32 i32 i32 i32)
    loop  ;; label = @1
      local.get 2
      local.get 0
      i32.load offset=24
      i32.ge_u
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=32
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.set 1
        loop  ;; label = @3
          local.get 1
          if  ;; label = @4
            local.get 1
            i32.load
            local.get 0
            i32.load offset=12
            i32.load offset=16
            local.tee 4
            i32.const 16
            i32.add
            local.get 1
            i32.const 0
            local.get 4
            i32.load offset=8
            call_indirect (type 1)
            drop
            local.set 1
            br 1 (;@3;)
          end
        end
        local.get 2
        i32.const 1
        i32.add
        local.set 2
        br 1 (;@1;)
      end
    end
    local.get 0
    i32.load offset=12
    i32.load offset=16
    local.tee 1
    i32.const 16
    i32.add
    local.get 0
    i32.load offset=32
    i32.const 0
    local.get 1
    i32.load offset=8
    call_indirect (type 1)
    drop
    local.get 0
    i32.load offset=12
    local.get 0
    i32.load offset=8
    i32.const 0
    local.get 0
    i32.load offset=16
    call_indirect (type 1)
    drop)
  ;; Function 122
  ;; Direct call path from QTS_Dump
  (func $via_QTS_Dump_122 (type 19) (param i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get 3
    i32.store offset=12
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    call $via_QTS_Dump_621
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 123
  ;; Direct callers in the API: QTS_NewContext
  (func $fn_123 (type 0) (param i32 i32)
    local.get 1
    i32.const 238
    i32.ge_s
    if  ;; label = @1
      local.get 0
      local.get 1
      call $fn_763
    end)
  ;; Function 124
  ;; Direct call path from QTS_Dump
  (func $via_QTS_Dump_124 (type 3) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 1
    call $fn_65
    call $fn_277)
  ;; Function 125
  (func $fn_125 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 0
        i32.load8_u
        local.tee 4
        local.get 1
        i32.load8_u
        local.tee 5
        i32.eq
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.add
          local.set 1
          local.get 0
          i32.const 1
          i32.add
          local.set 0
          local.get 2
          i32.const 1
          i32.sub
          local.tee 2
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      local.get 4
      local.get 5
      i32.sub
      local.set 3
    end
    local.get 3)
  ;; Function 126
  (func $fn_126 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.ge_s
      br_if 0 (;@1;)
      local.get 1
      i32.load16_u offset=4
      local.tee 4
      i32.const 128
      i32.and
      if  ;; label = @2
        local.get 1
        local.get 4
        i32.const 65407
        i32.and
        i32.store16 offset=4
        br 1 (;@1;)
      end
      local.get 4
      i32.const 8192
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      local.tee 4
      i32.const 72
      i32.add
      local.set 6
      local.get 4
      i32.const 76
      i32.add
      local.set 4
      loop  ;; label = @2
        local.get 4
        i32.load
        local.tee 5
        local.get 6
        i32.eq
        br_if 1 (;@1;)
        local.get 5
        i32.const 4
        i32.add
        local.set 4
        local.get 5
        i32.load offset=36
        local.tee 5
        i64.load offset=8
        local.tee 15
        i64.const -4294967296
        i64.lt_u
        local.get 1
        local.get 15
        i32.wrap_i64
        i32.ne
        i32.or
        br_if 0 (;@2;)
      end
      local.get 5
      i64.load offset=16
      local.tee 15
      i64.const -4294967296
      i64.lt_u
      br_if 0 (;@1;)
      local.get 15
      i32.wrap_i64
      local.tee 4
      local.get 4
      i32.load16_u offset=4
      i32.const 65407
      i32.and
      i32.store16 offset=4
    end
    local.get 1
    i32.const 20
    i32.add
    local.set 8
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load offset=20
          local.tee 4
          i32.load8_u offset=16
          if  ;; label = @4
            local.get 0
            i32.load offset=16
            local.tee 7
            i32.load offset=244
            local.get 4
            i32.load offset=20
            local.get 2
            i32.add
            i32.const -1640562687
            i32.mul
            local.get 3
            i32.add
            i32.const -1640562687
            i32.mul
            local.tee 12
            i32.const 32
            local.get 7
            i32.load offset=232
            i32.sub
            i32.shr_u
            i32.const 2
            i32.shl
            i32.add
            local.set 6
            local.get 4
            i32.const 48
            i32.add
            local.set 13
            block  ;; label = @5
              loop  ;; label = @6
                local.get 6
                i32.load
                local.tee 5
                i32.eqz
                br_if 1 (;@5;)
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 5
                    i32.load offset=20
                    local.get 12
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 5
                    i32.load offset=44
                    local.get 4
                    i32.load offset=44
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 5
                    i32.load offset=32
                    local.get 4
                    i32.load offset=32
                    local.tee 10
                    i32.const 1
                    i32.add
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 5
                    i32.const 48
                    i32.add
                    local.set 11
                    i32.const 0
                    local.set 6
                    loop  ;; label = @9
                      local.get 6
                      local.get 10
                      i32.ne
                      if  ;; label = @10
                        local.get 11
                        local.get 6
                        i32.const 3
                        i32.shl
                        local.tee 9
                        i32.add
                        local.tee 14
                        i32.load offset=4
                        local.get 9
                        local.get 13
                        i32.add
                        local.tee 9
                        i32.load offset=4
                        i32.ne
                        br_if 2 (;@8;)
                        local.get 6
                        i32.const 1
                        i32.add
                        local.set 6
                        local.get 9
                        i32.load
                        local.get 14
                        i32.load
                        i32.xor
                        i32.const 67108864
                        i32.lt_u
                        br_if 1 (;@9;)
                        br 2 (;@8;)
                      end
                    end
                    local.get 11
                    local.get 10
                    i32.const 3
                    i32.shl
                    i32.add
                    local.tee 6
                    i32.load offset=4
                    local.get 2
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 6
                    i32.load
                    i32.const 26
                    i32.shr_u
                    local.get 3
                    i32.eq
                    br_if 1 (;@7;)
                  end
                  local.get 5
                  i32.const 40
                  i32.add
                  local.set 6
                  br 1 (;@6;)
                end
              end
              local.get 5
              i32.load offset=28
              local.tee 2
              local.get 4
              i32.load offset=28
              i32.ne
              if  ;; label = @6
                local.get 0
                local.get 1
                i32.load offset=24
                local.get 2
                i32.const 3
                i32.shl
                call $fn_180
                local.tee 2
                i32.eqz
                br_if 5 (;@1;)
                local.get 1
                local.get 2
                i32.store offset=24
                local.get 0
                i32.load offset=16
                local.set 7
              end
              local.get 5
              local.get 5
              i32.load
              i32.const 1
              i32.add
              i32.store
              local.get 1
              local.get 5
              i32.store offset=20
              local.get 7
              local.get 4
              call $fn_284
              local.get 1
              i32.load offset=24
              local.get 5
              i32.load offset=32
              i32.const 3
              i32.shl
              i32.add
              i32.const 8
              i32.sub
              return
            end
            local.get 4
            i32.load
            i32.const 1
            i32.eq
            br_if 1 (;@3;)
            local.get 0
            local.get 4
            call $fn_730
            local.tee 4
            i32.eqz
            br_if 3 (;@1;)
            local.get 4
            i32.const 1
            i32.store8 offset=16
            local.get 0
            i32.load offset=16
            local.get 4
            call $fn_418
            local.get 0
            i32.load offset=16
            local.get 8
            i32.load
            call $fn_284
            local.get 8
            local.get 4
            i32.store
          end
          local.get 4
          i32.load
          i32.const 1
          i32.ne
          br_if 1 (;@2;)
        end
        local.get 0
        local.get 8
        local.get 1
        local.get 2
        local.get 3
        call $fn_137
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=24
        local.get 1
        i32.load offset=20
        i32.load offset=32
        i32.const 3
        i32.shl
        i32.add
        i32.const 8
        i32.sub
        return
      end
      i32.const 21988
      i32.const 18527
      i32.const 8819
      i32.const 3381
      call $host_b
      unreachable
    end
    i32.const 0)
  ;; Function 127
  (func $fn_127 (type 4) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    local.get 0
    i32.load offset=232
    local.tee 1
    i32.const 1
    i32.sub
    i32.store offset=232
    local.get 1
    i32.const 1
    i32.le_s
    if (result i32)  ;; label = @1
      i32.const 0
      local.set 1
      local.get 0
      i32.const 10000
      i32.store offset=232
      block  ;; label = @2
        local.get 0
        i32.load offset=16
        local.tee 2
        i32.load offset=152
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.get 2
        i32.load offset=156
        local.get 3
        call_indirect (type 3)
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        call $fn_502
        i32.const -1
        local.set 1
      end
      local.get 1
    else
      i32.const 0
    end)
  ;; Function 128
  ;; Direct callers in the API: QTS_GetLength
  (func $fn_128 (type 14) (param i32 i32 i64) (result i32)
    (local i32)
    local.get 2
    i64.const -38654705664
    i64.ge_u
    if  ;; label = @1
      local.get 2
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
    local.get 2
    call $fn_158)
  ;; Function 129
  (func $fn_129 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get 1
    i32.store offset=92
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
                        loop  ;; label = @11
                          local.get 4
                          local.get 3
                          i32.const 20
                          i32.mul
                          i32.add
                          local.tee 1
                          i32.const 20
                          i32.sub
                          local.set 5
                          loop  ;; label = @12
                            block  ;; label = @13
                              local.get 4
                              local.get 4
                              i32.load offset=92
                              local.tee 2
                              i32.const 4
                              i32.add
                              i32.store offset=92
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          local.get 2
                                          i32.load
                                          local.tee 6
                                          br_table 0 (;@19;) 1 (;@18;) 2 (;@17;) 4 (;@15;) 4 (;@15;) 4 (;@15;) 5 (;@14;) 9 (;@10;) 6 (;@13;)
                                        end
                                        local.get 3
                                        i32.const 4
                                        i32.ge_s
                                        br_if 9 (;@9;)
                                        local.get 4
                                        local.get 2
                                        i32.const 8
                                        i32.add
                                        i32.store offset=92
                                        local.get 2
                                        i32.load offset=4
                                        local.set 5
                                        local.get 0
                                        i32.load offset=16
                                        local.set 2
                                        local.get 1
                                        local.get 0
                                        i32.load offset=12
                                        i32.store offset=12
                                        local.get 1
                                        i32.const 0
                                        i32.store offset=8
                                        local.get 1
                                        i64.const 0
                                        i64.store align=4
                                        local.get 1
                                        local.get 2
                                        i32.const 84
                                        local.get 2
                                        select
                                        i32.store offset=16
                                        local.get 3
                                        i32.const 1
                                        i32.add
                                        local.set 3
                                        local.get 1
                                        local.get 5
                                        call $fn_795
                                        i32.eqz
                                        br_if 7 (;@11;)
                                        br 2 (;@16;)
                                      end
                                      local.get 3
                                      i32.const 4
                                      i32.ge_s
                                      br_if 9 (;@8;)
                                      local.get 4
                                      local.get 2
                                      i32.const 8
                                      i32.add
                                      i32.store offset=92
                                      local.get 2
                                      i32.load offset=4
                                      local.set 5
                                      local.get 0
                                      i32.load offset=16
                                      local.set 2
                                      local.get 1
                                      local.get 0
                                      i32.load offset=12
                                      i32.store offset=12
                                      local.get 1
                                      i32.const 0
                                      i32.store offset=8
                                      local.get 1
                                      i64.const 0
                                      i64.store align=4
                                      local.get 1
                                      local.get 2
                                      i32.const 84
                                      local.get 2
                                      select
                                      i32.store offset=16
                                      local.get 3
                                      i32.const 1
                                      i32.add
                                      local.set 3
                                      local.get 1
                                      local.get 5
                                      call $fn_257
                                      i32.eqz
                                      br_if 6 (;@11;)
                                      br 1 (;@16;)
                                    end
                                    local.get 3
                                    i32.const 4
                                    i32.ge_s
                                    br_if 9 (;@7;)
                                    local.get 4
                                    local.get 2
                                    i32.const 8
                                    i32.add
                                    i32.store offset=92
                                    local.get 2
                                    i32.load offset=4
                                    local.set 5
                                    local.get 0
                                    i32.load offset=16
                                    local.set 2
                                    local.get 1
                                    local.get 0
                                    i32.load offset=12
                                    i32.store offset=12
                                    local.get 1
                                    i32.const 0
                                    i32.store offset=8
                                    local.get 1
                                    i64.const 0
                                    i64.store align=4
                                    local.get 1
                                    local.get 2
                                    i32.const 84
                                    local.get 2
                                    select
                                    i32.store offset=16
                                    local.get 3
                                    i32.const 1
                                    i32.add
                                    local.set 3
                                    local.get 1
                                    local.get 5
                                    call $fn_356
                                    i32.eqz
                                    br_if 5 (;@11;)
                                  end
                                  local.get 3
                                  i32.const 0
                                  local.get 3
                                  i32.const 0
                                  i32.gt_s
                                  select
                                  local.set 3
                                  br 13 (;@2;)
                                end
                                local.get 3
                                i32.const 1
                                i32.le_s
                                br_if 8 (;@6;)
                                local.get 3
                                i32.const 4
                                i32.ge_u
                                br_if 9 (;@5;)
                                local.get 0
                                i32.load offset=16
                                local.set 2
                                local.get 1
                                local.get 0
                                i32.load offset=12
                                i32.store offset=12
                                local.get 1
                                i32.const 0
                                i32.store offset=8
                                local.get 1
                                i64.const 0
                                i64.store align=4
                                local.get 1
                                local.get 2
                                i32.const 84
                                local.get 2
                                select
                                i32.store offset=16
                                local.get 1
                                local.get 1
                                i32.const 32
                                i32.sub
                                local.tee 7
                                i32.load
                                local.get 1
                                i32.const 40
                                i32.sub
                                local.tee 2
                                i32.load
                                local.get 1
                                i32.const 12
                                i32.sub
                                local.tee 8
                                i32.load
                                local.get 5
                                i32.load
                                local.get 6
                                i32.const 3
                                i32.sub
                                call $fn_258
                                i32.eqz
                                if  ;; label = @15
                                  local.get 1
                                  i32.const 28
                                  i32.sub
                                  i32.load
                                  local.get 7
                                  i32.load
                                  i32.const 0
                                  local.get 1
                                  i32.const 24
                                  i32.sub
                                  i32.load
                                  call_indirect (type 1)
                                  drop
                                  local.get 1
                                  i32.const 8
                                  i32.sub
                                  i32.load
                                  local.get 8
                                  i32.load
                                  i32.const 0
                                  local.get 1
                                  i32.const 4
                                  i32.sub
                                  i32.load
                                  call_indirect (type 1)
                                  drop
                                  local.get 2
                                  local.get 1
                                  i32.load offset=16
                                  i32.store offset=16
                                  local.get 2
                                  local.get 1
                                  i64.load offset=8 align=4
                                  i64.store offset=8 align=4
                                  local.get 2
                                  local.get 1
                                  i64.load align=4
                                  i64.store align=4
                                  local.get 3
                                  i32.const 1
                                  i32.sub
                                  local.set 3
                                  br 4 (;@11;)
                                end
                                local.get 3
                                i32.const 1
                                i32.add
                                local.set 3
                                br 12 (;@2;)
                              end
                              local.get 3
                              i32.const 0
                              i32.le_s
                              br_if 9 (;@4;)
                              local.get 5
                              call $fn_259
                              i32.eqz
                              br_if 1 (;@12;)
                              br 11 (;@2;)
                            end
                          end
                        end
                        call $fn_46
                        unreachable
                      end
                      local.get 3
                      i32.const 1
                      i32.ne
                      br_if 6 (;@3;)
                      i32.const -1
                      local.set 1
                      local.get 4
                      i32.load offset=8
                      local.set 3
                      local.get 0
                      local.get 4
                      i32.load
                      local.tee 2
                      call $fn_291
                      i32.eqz
                      if  ;; label = @10
                        local.get 2
                        i32.const 2
                        i32.shl
                        local.tee 1
                        if  ;; label = @11
                          local.get 0
                          i32.load offset=8
                          local.get 3
                          local.get 1
                          memory.copy
                        end
                        local.get 0
                        local.get 2
                        i32.store
                        i32.const 0
                        local.set 1
                      end
                      local.get 4
                      i32.load offset=12
                      local.get 3
                      i32.const 0
                      local.get 4
                      i32.load offset=16
                      call_indirect (type 1)
                      drop
                      br 8 (;@1;)
                    end
                    i32.const 19261
                    i32.const 18591
                    i32.const 1531
                    i32.const 7606
                    call $host_b
                    unreachable
                  end
                  i32.const 19261
                  i32.const 18591
                  i32.const 1538
                  i32.const 7606
                  call $host_b
                  unreachable
                end
                i32.const 19261
                i32.const 18591
                i32.const 1545
                i32.const 7606
                call $host_b
                unreachable
              end
              i32.const 21752
              i32.const 18591
              i32.const 1556
              i32.const 7606
              call $host_b
              unreachable
            end
            i32.const 19261
            i32.const 18591
            i32.const 1557
            i32.const 7606
            call $host_b
            unreachable
          end
          i32.const 21960
          i32.const 18591
          i32.const 1573
          i32.const 7606
          call $host_b
          unreachable
        end
        i32.const 22045
        i32.const 18591
        i32.const 1584
        i32.const 7606
        call $host_b
        unreachable
      end
      i32.const 0
      local.set 1
      loop (result i32)  ;; label = @2
        local.get 1
        local.get 3
        i32.eq
        if (result i32)  ;; label = @3
          i32.const -1
        else
          local.get 4
          local.get 1
          i32.const 20
          i32.mul
          i32.add
          local.tee 0
          i32.load offset=12
          local.get 0
          i32.load offset=8
          i32.const 0
          local.get 0
          i32.load offset=16
          call_indirect (type 1)
          drop
          local.get 1
          i32.const 1
          i32.add
          local.set 1
          br 1 (;@2;)
        end
      end
      local.set 1
    end
    local.get 4
    i32.const 96
    i32.add
    global.set 0
    local.get 1)
  ;; Function 130
  (func $fn_130 (type 24) (param i32 i32 i64 i32) (result i32)
    (local i32 i32 i32 i64)
    global.get 0
    local.set 6
    block  ;; label = @1
      local.get 2
      i64.const -4294967296
      i64.lt_u
      br_if 0 (;@1;)
      local.get 2
      i32.wrap_i64
      local.tee 5
      i32.load16_u offset=6
      i32.const 50
      i32.ne
      br_if 0 (;@1;)
      local.get 5
      i32.load offset=32
      local.set 4
    end
    block (result i32)  ;; label = @1
      local.get 6
      local.get 0
      i32.load offset=16
      i32.load offset=128
      i32.lt_u
      if  ;; label = @2
        local.get 0
        call $fn_116
        i32.const 0
        br 1 (;@1;)
      end
      local.get 4
      i32.load8_u offset=17
      if  ;; label = @2
        local.get 0
        call $fn_322
        i32.const 0
        br 1 (;@1;)
      end
      i32.const 0
      local.get 0
      local.get 4
      i64.load offset=8
      local.tee 2
      local.get 3
      local.get 2
      i32.const 0
      call $fn_24
      local.tee 7
      i64.const -4294967296
      i64.and
      local.tee 2
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      drop
      local.get 1
      i64.const 12884901888
      local.get 7
      local.get 2
      i64.const 8589934592
      i64.eq
      select
      i64.store
      local.get 4
    end
    local.get 6
    global.set 0)
  ;; Function 131
  (func $fn_131 (type 9) (param i32)
    local.get 0
    i32.const 18361
    i32.const 0
    call $fn_22)
  ;; Function 132
  (func $fn_132 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 2
      local.get 0
      i32.load offset=12
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      if  ;; label = @2
        local.get 0
        local.get 2
        i32.const 1
        i32.add
        i32.store offset=8
        local.get 0
        i32.load offset=4
        local.get 2
        i32.const 1
        i32.shl
        i32.add
        local.get 1
        i32.store16 offset=16
        i32.const 0
        return
      end
      local.get 1
      i32.const 255
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      i32.const 1
      i32.add
      i32.store offset=8
      local.get 0
      i32.load offset=4
      local.get 2
      i32.add
      local.get 1
      i32.store8 offset=16
      i32.const 0
      return
    end
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=8
        local.tee 2
        local.get 0
        i32.load offset=12
        i32.ge_s
        if  ;; label = @3
          local.get 0
          local.get 2
          i32.const 1
          i32.add
          local.get 1
          call $fn_325
          br_if 1 (;@2;)
        end
        block  ;; label = @3
          local.get 0
          i32.load offset=16
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load offset=8
            local.tee 2
            i32.const 1
            i32.add
            i32.store offset=8
            local.get 0
            i32.load offset=4
            local.get 2
            i32.const 1
            i32.shl
            i32.add
            local.get 1
            i32.store16 offset=16
            br 1 (;@3;)
          end
          local.get 1
          i32.const 255
          i32.le_u
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load offset=8
            local.tee 2
            i32.const 1
            i32.add
            i32.store offset=8
            local.get 2
            local.get 0
            i32.load offset=4
            i32.add
            local.get 1
            i32.store8 offset=16
            br 1 (;@3;)
          end
          local.get 0
          local.get 0
          i32.load offset=12
          call $fn_509
          br_if 1 (;@2;)
          local.get 0
          local.get 0
          i32.load offset=8
          local.tee 2
          i32.const 1
          i32.add
          i32.store offset=8
          local.get 0
          i32.load offset=4
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          local.get 1
          i32.store16 offset=16
        end
        i32.const 0
        br 1 (;@1;)
      end
      i32.const -1
    end)
  ;; Function 133
  ;; Direct callers in the API: QTS_NewContext, QTS_RuntimeDumpMemoryUsage
  (func $fn_133 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 6
              local.get 2
              i32.const 2147483647
              i32.and
              i32.store
              local.get 1
              i32.const 64
              i32.const 4554
              local.get 6
              call $fn_102
              drop
              br 1 (;@4;)
            end
            local.get 2
            local.get 0
            i32.load offset=44
            i32.ge_u
            br_if 2 (;@2;)
            local.get 2
            i32.eqz
            if  ;; label = @5
              local.get 1
              i32.const 21375
              i32.load align=1
              i32.store offset=3 align=1
              local.get 1
              i32.const 21372
              i32.load align=1
              i32.store align=1
              br 1 (;@4;)
            end
            local.get 0
            i32.load offset=56
            local.get 2
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.tee 4
            i32.const 1
            i32.and
            br_if 3 (;@1;)
            local.get 1
            local.set 2
            block  ;; label = @5
              local.get 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              i32.load offset=4
              local.tee 0
              i32.const 0
              i32.ge_s
              if  ;; label = @6
                local.get 4
                i32.const 16
                i32.add
                local.set 3
                i32.const 0
                local.set 2
                loop  ;; label = @7
                  local.get 0
                  local.get 2
                  i32.eq
                  i32.eqz
                  if  ;; label = @8
                    local.get 7
                    local.get 2
                    local.get 3
                    i32.add
                    i32.load8_u
                    i32.or
                    local.set 7
                    local.get 2
                    i32.const 1
                    i32.add
                    local.set 2
                    br 1 (;@7;)
                  end
                end
                local.get 7
                i32.const 128
                i32.lt_s
                br_if 3 (;@3;)
              end
              local.get 4
              i32.const 16
              i32.add
              local.set 3
              local.get 1
              local.set 2
              loop  ;; label = @6
                local.get 5
                local.get 0
                i32.const 2147483647
                i32.and
                i32.ge_u
                br_if 1 (;@5;)
                block (result i32)  ;; label = @7
                  local.get 0
                  i32.const 0
                  i32.lt_s
                  if  ;; label = @8
                    local.get 3
                    local.get 5
                    i32.const 1
                    i32.shl
                    i32.add
                    i32.load16_u
                    br 1 (;@7;)
                  end
                  local.get 3
                  local.get 5
                  i32.add
                  i32.load8_u
                end
                local.set 0
                local.get 2
                local.get 1
                i32.sub
                i32.const 57
                i32.gt_s
                br_if 1 (;@5;)
                block (result i32)  ;; label = @7
                  local.get 0
                  i32.const 127
                  i32.le_u
                  if  ;; label = @8
                    local.get 2
                    local.get 0
                    i32.store8
                    local.get 2
                    i32.const 1
                    i32.add
                    br 1 (;@7;)
                  end
                  local.get 2
                  local.get 0
                  call $fn_431
                  local.get 2
                  i32.add
                end
                local.set 2
                local.get 5
                i32.const 1
                i32.add
                local.set 5
                local.get 4
                i32.load offset=4
                local.set 0
                br 0 (;@6;)
              end
              unreachable
            end
            local.get 2
            i32.const 0
            i32.store8
          end
          local.get 1
          local.set 3
        end
        local.get 6
        i32.const 16
        i32.add
        global.set 0
        local.get 3
        return
      end
      i32.const 13990
      i32.const 18527
      i32.const 3123
      i32.const 19336
      call $host_b
      unreachable
    end
    i32.const 22727
    i32.const 18527
    i32.const 3133
    i32.const 19336
    call $host_b
    unreachable)
  ;; Function 134
  (func $fn_134 (type 7) (param i32 i64) (result i64)
    local.get 0
    local.get 1
    i32.const 0
    call $fn_706)
  ;; Function 135
  (func $fn_135 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.const 16384
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 32768
        i32.and
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=16
        i32.load offset=148
        local.tee 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        i32.load8_u offset=36
        i32.const 1
        i32.and
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 3
      i32.const 0
      i32.store offset=12
      local.get 0
      i32.const 4
      local.get 2
      i32.const 0
      call $fn_551
      i32.const -1
      local.set 4
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 136
  ;; Direct callers in the API: QTS_NewError
  (func $fn_136 (type 13) (param i32 i32) (result i64)
    local.get 0
    local.get 0
    i32.load offset=56
    local.get 1
    i32.const 3
    i32.shl
    i32.add
    i64.load
    local.get 1
    call $fn_105)
  ;; Function 137
  ;; Direct callers in the API: QTS_NewContext
  (func $fn_137 (type 16) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=16
    local.set 6
    local.get 1
    i32.load
    local.tee 5
    i32.load8_u offset=16
    if (result i32)  ;; label = @1
      local.get 6
      local.get 5
      call $fn_548
      local.get 5
      i32.load offset=20
      local.get 3
      i32.add
      i32.const -1640562687
      i32.mul
      local.get 4
      i32.add
      i32.const -1640562687
      i32.mul
    else
      i32.const 0
    end
    local.set 7
    block (result i32)  ;; label = @1
      local.get 5
      i32.load offset=32
      local.tee 8
      local.get 5
      i32.load offset=28
      i32.ge_s
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        local.get 8
        i32.const 1
        i32.add
        call $fn_711
        if  ;; label = @3
          i32.const -1
          local.get 5
          i32.load8_u offset=16
          i32.eqz
          br_if 2 (;@1;)
          drop
          local.get 6
          local.get 5
          call $fn_418
          i32.const -1
          return
        end
        local.get 1
        i32.load
        local.set 5
      end
      local.get 5
      i32.load8_u offset=16
      if  ;; label = @2
        local.get 5
        local.get 7
        i32.store offset=20
        local.get 6
        local.get 5
        call $fn_418
      end
      local.get 5
      local.get 5
      i32.load offset=32
      local.tee 1
      i32.const 1
      i32.add
      i32.store offset=32
      local.get 5
      local.get 1
      i32.const 3
      i32.shl
      i32.add
      local.tee 1
      local.get 0
      local.get 3
      call $fn_32
      local.tee 0
      i32.store offset=52
      local.get 1
      local.get 4
      i32.const 26
      i32.shl
      local.tee 2
      local.get 1
      i32.load offset=48
      i32.const 67108863
      i32.and
      i32.or
      i32.store offset=48
      local.get 1
      local.get 5
      local.get 0
      local.get 5
      i32.load offset=24
      i32.and
      i32.const -1
      i32.xor
      i32.const 2
      i32.shl
      i32.add
      local.tee 0
      i32.load
      i32.const 67108863
      i32.and
      local.get 2
      i32.or
      i32.store offset=48
      local.get 0
      local.get 5
      i32.load offset=32
      i32.store
      i32.const 0
    end)
  ;; Function 138
  ;; Direct callers in the API: QTS_Eval, QTS_Throw
  (func $fn_138 (type 10) (param i32 i64)
    local.get 0
    local.get 0
    i32.load offset=16
    local.tee 0
    i64.load offset=136
    call $fn_19
    local.get 0
    local.get 1
    i64.store offset=136
    local.get 0
    local.get 0
    i32.load8_u offset=145
    i32.const 8
    i32.shl
    i32.store16 offset=144)
  ;; Function 139
  ;; Direct callers in the API: QTS_Eval, QTS_GetLength
  (func $fn_139 (type 3) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 1
    call $fn_65
    call $fn_400)
  ;; Function 140
  (func $fn_140 (type 11) (param i32 i64) (result i32)
    (local i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        loop  ;; label = @3
          i32.const -1
          local.set 2
          local.get 0
          i32.load offset=20
          br_if 2 (;@1;)
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i64.const 32
              i64.shr_u
              i32.wrap_i64
              i32.const 7
              i32.add
              br_table 3 (;@2;) 0 (;@5;) 1 (;@4;)
            end
            local.get 0
            local.get 1
            i32.wrap_i64
            local.tee 3
            i64.load offset=16
            call $fn_140
            br_if 3 (;@1;)
            local.get 3
            i64.load offset=24
            local.set 1
            br 1 (;@3;)
          end
        end
        local.get 0
        i32.load
        local.get 1
        call $fn_40
        local.tee 1
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        if  ;; label = @3
          local.get 0
          call $fn_430
          i32.const -1
          return
        end
        local.get 0
        local.get 1
        i32.wrap_i64
        local.tee 2
        i32.const 0
        local.get 2
        i32.load offset=4
        i32.const 2147483647
        i32.and
        call $fn_76
        local.get 0
        i32.load
        local.get 1
        call $fn_19
        return
      end
      local.get 0
      local.get 1
      i32.wrap_i64
      local.tee 0
      i32.const 0
      local.get 0
      i32.load offset=4
      i32.const 2147483647
      i32.and
      call $fn_76
      local.set 2
    end
    local.get 2)
  ;; Function 141
  (func $fn_141 (type 0) (param i32 i32)
    (local i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load
          local.tee 2
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          local.get 1
          local.get 2
          i32.const 1
          i32.sub
          local.tee 2
          i32.store
          local.get 2
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 1
            i32.load8_u offset=5
            if  ;; label = @5
              local.get 0
              local.get 1
              i64.load offset=24
              call $fn_34
              br 1 (;@4;)
            end
            local.get 1
            i32.load offset=28
            local.tee 2
            i32.load offset=24
            local.get 1
            i32.load16_u offset=24
            i32.const 2
            i32.shl
            i32.add
            local.tee 3
            i32.load
            local.get 1
            i32.ne
            br_if 3 (;@1;)
            local.get 3
            i32.const 0
            i32.store
            local.get 2
            i32.load8_u offset=36
            i32.const 4
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            local.get 2
            i32.const 56
            i32.sub
            call $fn_252
          end
          local.get 1
          i32.load offset=8
          local.tee 2
          local.get 1
          i32.load offset=12
          local.tee 3
          i32.store offset=4
          local.get 3
          local.get 2
          i32.store
          local.get 1
          i64.const 0
          i64.store offset=8 align=4
          local.get 0
          i32.const 16
          i32.add
          local.get 1
          local.get 0
          i32.load offset=4
          call_indirect (type 0)
        end
        return
      end
      i32.const 22103
      i32.const 18527
      i32.const 5751
      i32.const 13703
      call $host_b
      unreachable
    end
    i32.const 13716
    i32.const 18527
    i32.const 5757
    i32.const 13703
    call $host_b
    unreachable)

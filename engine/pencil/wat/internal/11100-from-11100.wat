  ;; Function 11100
  ;; Initial table slot: 9270
  (func $fn_11100 (type 1) (param i32) (result i32)
    i32.const 1872292
    i32.load8_u
    i32.eqz
    if  ;; label = @1
      i32.const 1872280
      i32.const 901124
      call $fn_1813
      i32.const 1872292
      i32.const 1
      i32.store8
    end
    i32.const 1872280)
  ;; Function 11101
  ;; Public source: std::__2::__time_get_c_storage<wchar_t>::__am_pm() const | match: exact
  ;; Initial table slot: 9269
  (func $fn_11101 (type 1) (param i32) (result i32)
    i32.const 1872228
    i32.load8_u
    if  ;; label = @1
      i32.const 1872224
      i32.load
      return
    end
    i32.const 1873352
    i32.load8_u
    i32.eqz
    if  ;; label = @1
      i32.const 1873352
      i32.const 1
      i32.store8
    end
    i32.const 1873328
    i32.const 906360
    call $fn_425
    i32.const 1873340
    i32.const 906372
    call $fn_425
    i32.const 1872228
    i32.const 1
    i32.store8
    i32.const 1872224
    i32.const 1873328
    i32.store
    i32.const 1873328)
  ;; Function 11102
  ;; Public source: std::__2::__function::__func<SkRasterPipeline::compile() const::$_1, std::__2::allocator<SkRasterPipeline::compile() const::$_1>, void (unsigned long, unsigned long, unsigned long, unsigned long)>::__clone() const | src/core/SkRasterPipeline.cpp | match: likely
  ;; Initial table slot: 851
  (func $fn_11102 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 24
    call $allocate_or_abort_207
    local.tee 1
    i32.const 912476
    i32.store
    local.get 1
    local.get 0
    v128.load offset=4 align=4
    v128.store offset=4 align=4
    local.get 1
    local.get 0
    i32.load offset=20
    i32.store offset=20
    local.get 1)
  ;; Function 11103
  ;; Public source: std::__2::__time_get_c_storage<wchar_t>::__months() const | match: exact
  ;; Initial table slot: 9268
  (func $fn_11103 (type 1) (param i32) (result i32)
    i32.const 1872212
    i32.load8_u
    if  ;; label = @1
      i32.const 1872208
      i32.load
      return
    end
    i32.const 1873280
    i32.load8_u
    i32.eqz
    if  ;; label = @1
      i32.const 1873280
      i32.const 1
      i32.store8
    end
    i32.const 1872992
    i32.const 905840
    call $fn_425
    i32.const 1873004
    i32.const 905872
    call $fn_425
    i32.const 1873016
    i32.const 905908
    call $fn_425
    i32.const 1873028
    i32.const 905932
    call $fn_425
    i32.const 1873040
    i32.const 905956
    call $fn_425
    i32.const 1873052
    i32.const 905972
    call $fn_425
    i32.const 1873064
    i32.const 905992
    call $fn_425
    i32.const 1873076
    i32.const 906012
    call $fn_425
    i32.const 1873088
    i32.const 906040
    call $fn_425
    i32.const 1873100
    i32.const 906080
    call $fn_425
    i32.const 1873112
    i32.const 906112
    call $fn_425
    i32.const 1873124
    i32.const 906148
    call $fn_425
    i32.const 1873136
    i32.const 906184
    call $fn_425
    i32.const 1873148
    i32.const 906200
    call $fn_425
    i32.const 1873160
    i32.const 906216
    call $fn_425
    i32.const 1873172
    i32.const 906232
    call $fn_425
    i32.const 1873184
    i32.const 905956
    call $fn_425
    i32.const 1873196
    i32.const 906248
    call $fn_425
    i32.const 1873208
    i32.const 906264
    call $fn_425
    i32.const 1873220
    i32.const 906280
    call $fn_425
    i32.const 1873232
    i32.const 906296
    call $fn_425
    i32.const 1873244
    i32.const 906312
    call $fn_425
    i32.const 1873256
    i32.const 906328
    call $fn_425
    i32.const 1873268
    i32.const 906344
    call $fn_425
    i32.const 1872212
    i32.const 1
    i32.store8
    i32.const 1872208
    i32.const 1872992
    i32.store
    i32.const 1872992)
  ;; Function 11104
  ;; Public source: std::__2::__time_get_c_storage<wchar_t>::__weeks() const | match: exact
  ;; Initial table slot: 9267
  (func $fn_11104 (type 1) (param i32) (result i32)
    i32.const 1872196
    i32.load8_u
    if  ;; label = @1
      i32.const 1872192
      i32.load
      return
    end
    i32.const 1872680
    i32.load8_u
    i32.eqz
    if  ;; label = @1
      i32.const 1872680
      i32.const 1
      i32.store8
    end
    i32.const 1872512
    i32.const 905500
    call $fn_425
    i32.const 1872524
    i32.const 905528
    call $fn_425
    i32.const 1872536
    i32.const 905556
    call $fn_425
    i32.const 1872548
    i32.const 905588
    call $fn_425
    i32.const 1872560
    i32.const 905628
    call $fn_425
    i32.const 1872572
    i32.const 905664
    call $fn_425
    i32.const 1872584
    i32.const 905692
    call $fn_425
    i32.const 1872596
    i32.const 905728
    call $fn_425
    i32.const 1872608
    i32.const 905744
    call $fn_425
    i32.const 1872620
    i32.const 905760
    call $fn_425
    i32.const 1872632
    i32.const 905776
    call $fn_425
    i32.const 1872644
    i32.const 905792
    call $fn_425
    i32.const 1872656
    i32.const 905808
    call $fn_425
    i32.const 1872668
    i32.const 905824
    call $fn_425
    i32.const 1872196
    i32.const 1
    i32.store8
    i32.const 1872192
    i32.const 1872512
    i32.store
    i32.const 1872512)
  ;; Function 11105
  ;; Initial table slot: 9338
  (func $fn_11105 (type 11) (param i32 i32 i32 i32 i32 i32)
    local.get 5
    i32.load8_s offset=11
    i32.const 0
    i32.ge_s
    if  ;; label = @1
      local.get 0
      local.get 5
      i32.load offset=8
      i32.store offset=8
      local.get 0
      local.get 5
      i64.load align=4
      i64.store align=4
      return
    end
    local.get 5
    i32.load
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 5
          i32.load offset=4
          local.tee 2
          i32.const 1
          i32.le_u
          if  ;; label = @4
            local.get 0
            local.get 2
            i32.store8 offset=11
            br 1 (;@3;)
          end
          local.get 2
          i32.const 1073741815
          i32.ge_u
          br_if 1 (;@2;)
          local.get 2
          i32.const 1
          i32.or
          local.tee 4
          i32.const 1
          i32.add
          call $fn_1573
          local.set 1
          local.get 0
          local.get 4
          i32.const 2147483647
          i32.sub
          i32.store offset=8
          local.get 0
          local.get 1
          i32.store
          local.get 0
          local.get 2
          i32.store offset=4
          local.get 1
          local.set 0
        end
        local.get 2
        i32.const 2
        i32.shl
        i32.const 4
        i32.add
        local.tee 1
        if  ;; label = @3
          local.get 0
          local.get 3
          local.get 1
          memory.copy
        end
        br 1 (;@1;)
      end
      call $fn_237
      unreachable
    end)
  ;; Function 11106
  ;; Initial table slot: 9334
  (func $fn_11106 (type 11) (param i32 i32 i32 i32 i32 i32)
    local.get 0
    local.get 5
    call $fn_2687)
  ;; Function 11107
  ;; Initial table slot: 9331
  (func $fn_11107 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 496
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    local.get 3
    i32.load offset=28
    local.tee 7
    i32.store offset=492
    local.get 7
    i32.const 1871928
    i32.ne
    if  ;; label = @1
      local.get 7
      local.get 7
      i32.load offset=4
      i32.const 1
      i32.add
      i32.store offset=4
    end
    local.get 0
    i32.const 492
    i32.add
    i32.const 1872104
    call $fn_350
    local.set 8
    local.get 5
    i32.load offset=4
    local.get 5
    i32.load8_s offset=11
    local.tee 6
    local.get 6
    i32.const 0
    i32.lt_s
    local.tee 6
    select
    if  ;; label = @1
      local.get 5
      i32.load
      local.get 5
      local.get 6
      select
      i32.load
      local.get 8
      i32.const 45
      local.get 8
      i32.load
      i32.load offset=44
      call_indirect (type 3)
      i32.eq
      local.set 10
    end
    local.get 0
    i32.const 0
    i32.store offset=472
    local.get 0
    i64.const 0
    i64.store offset=464
    local.get 0
    i32.const 0
    i32.store offset=456
    local.get 0
    i64.const 0
    i64.store offset=448
    local.get 0
    i32.const 0
    i32.store offset=440
    local.get 0
    i64.const 0
    i64.store offset=432
    local.get 2
    local.get 10
    local.get 0
    i32.const 492
    i32.add
    local.get 0
    i32.const 488
    i32.add
    local.get 0
    i32.const 484
    i32.add
    local.get 0
    i32.const 480
    i32.add
    local.get 0
    i32.const 464
    i32.add
    local.get 0
    i32.const 448
    i32.add
    local.get 0
    i32.const 432
    i32.add
    local.get 0
    i32.const 428
    i32.add
    call $fn_5929
    block  ;; label = @1
      block (result i32)  ;; label = @2
        block (result i32)  ;; label = @3
          local.get 5
          i32.load offset=4
          local.tee 11
          local.get 5
          i32.load8_s offset=11
          local.tee 6
          local.get 6
          i32.const 0
          i32.lt_s
          select
          local.tee 2
          local.get 0
          i32.load offset=428
          local.tee 9
          i32.gt_s
          if  ;; label = @4
            local.get 9
            local.get 2
            local.get 9
            i32.sub
            i32.const 1
            i32.shl
            i32.add
            local.get 0
            i32.load offset=436
            local.get 0
            i32.load8_s offset=443
            local.tee 2
            local.get 2
            i32.const 0
            i32.lt_s
            select
            i32.add
            local.get 0
            i32.load offset=452
            local.get 0
            i32.load8_s offset=459
            local.tee 2
            local.get 2
            i32.const 0
            i32.lt_s
            select
            i32.add
            i32.const 1
            i32.add
            br 1 (;@3;)
          end
          local.get 9
          local.get 0
          i32.load offset=436
          local.get 0
          i32.load8_s offset=443
          local.tee 2
          local.get 2
          i32.const 0
          i32.lt_s
          select
          i32.add
          local.get 0
          i32.load offset=452
          local.get 0
          i32.load8_s offset=459
          local.tee 2
          local.get 2
          i32.const 0
          i32.lt_s
          select
          i32.add
          i32.const 2
          i32.add
        end
        local.tee 2
        i32.const 101
        i32.lt_u
        if  ;; label = @3
          i32.const 0
          local.set 2
          local.get 0
          i32.const 16
          i32.add
          br 1 (;@2;)
        end
        local.get 2
        i32.const 2
        i32.shl
        call $malloc
        local.tee 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 5
        i32.load8_u offset=11
        local.set 6
        local.get 5
        i32.load offset=4
        local.set 11
        local.get 2
      end
      local.tee 12
      local.get 0
      i32.const 12
      i32.add
      local.get 0
      i32.const 8
      i32.add
      local.get 3
      i32.load offset=4
      local.get 5
      i32.load
      local.get 5
      local.get 6
      i32.extend8_s
      i32.const 0
      i32.lt_s
      local.tee 5
      select
      local.tee 13
      local.get 13
      local.get 11
      local.get 6
      local.get 5
      select
      i32.const 2
      i32.shl
      i32.add
      local.get 8
      local.get 10
      local.get 0
      i32.const 488
      i32.add
      local.get 0
      i32.load offset=484
      local.get 0
      i32.load offset=480
      local.get 0
      i32.const 464
      i32.add
      local.tee 5
      local.get 0
      i32.const 448
      i32.add
      local.tee 6
      local.get 0
      i32.const 432
      i32.add
      local.tee 8
      local.get 9
      call $fn_5928
      local.get 1
      local.get 12
      local.get 0
      i32.load offset=12
      local.get 0
      i32.load offset=8
      local.get 3
      local.get 4
      call $fn_1394
      local.get 2
      call $free
      local.get 8
      call $fn_296
      drop
      local.get 6
      call $fn_296
      drop
      local.get 5
      call $fn_296
      drop
      block  ;; label = @2
        local.get 7
        i32.const 1871928
        i32.eq
        br_if 0 (;@2;)
        local.get 7
        local.get 7
        i32.load offset=4
        local.tee 2
        i32.const 1
        i32.sub
        i32.store offset=4
        local.get 2
        br_if 0 (;@2;)
        local.get 7
        local.get 7
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 0
      i32.const 496
      i32.add
      global.set 0
      return
    end
    call $fn_237
    unreachable)
  ;; Function 11108
  ;; Initial table slot: 9330
  (func $fn_11108 (type 156) (param i32 i32 i32 i32 i32 i64 i64) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 1056
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    local.get 5
    i64.store offset=16
    local.get 0
    local.get 6
    i64.store offset=24
    local.get 0
    local.get 0
    i32.const 944
    i32.add
    local.tee 7
    i32.store offset=940
    block  ;; label = @1
      block  ;; label = @2
        local.get 7
        i32.const 100
        i32.const 57941
        local.get 0
        i32.const 16
        i32.add
        call $via_path_to_svg_796
        local.tee 8
        i32.const 100
        i32.lt_u
        if  ;; label = @3
          local.get 0
          i32.const 528
          i32.add
          local.set 10
          br 1 (;@2;)
        end
        call $fn_478
        local.set 7
        local.get 0
        local.get 5
        i64.store
        local.get 0
        local.get 6
        i64.store offset=8
        local.get 0
        i32.const 940
        i32.add
        local.get 7
        i32.const 57941
        local.get 0
        call $fn_1146
        local.tee 8
        i32.const -1
        i32.eq
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=940
        local.tee 7
        local.set 15
        local.get 8
        i32.const 2
        i32.shl
        call $malloc
        local.tee 12
        local.set 10
        local.get 12
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 3
      i32.load offset=28
      local.tee 9
      i32.store offset=524
      local.get 9
      i32.const 1871928
      i32.ne
      if  ;; label = @2
        local.get 9
        local.get 9
        i32.load offset=4
        i32.const 1
        i32.add
        i32.store offset=4
      end
      local.get 0
      i32.const 524
      i32.add
      i32.const 1872104
      call $fn_350
      local.tee 13
      local.get 7
      local.get 7
      local.get 8
      i32.add
      local.get 10
      local.get 13
      i32.load
      i32.load offset=48
      call_indirect (type 8)
      drop
      i32.const 0
      local.set 7
      local.get 8
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 0
        i32.load offset=940
        i32.load8_u
        i32.const 45
        i32.eq
        local.set 7
      end
      local.get 0
      i32.const 0
      i32.store offset=504
      local.get 0
      i64.const 0
      i64.store offset=496
      local.get 0
      i32.const 0
      i32.store offset=488
      local.get 0
      i64.const 0
      i64.store offset=480
      local.get 0
      i32.const 0
      i32.store offset=472
      local.get 0
      i64.const 0
      i64.store offset=464
      local.get 2
      local.get 7
      local.get 0
      i32.const 524
      i32.add
      local.get 0
      i32.const 520
      i32.add
      local.get 0
      i32.const 516
      i32.add
      local.get 0
      i32.const 512
      i32.add
      local.get 0
      i32.const 496
      i32.add
      local.get 0
      i32.const 480
      i32.add
      local.get 0
      i32.const 464
      i32.add
      local.get 0
      i32.const 460
      i32.add
      call $fn_5929
      block  ;; label = @2
        block (result i32)  ;; label = @3
          local.get 0
          i32.load offset=460
          local.tee 11
          local.get 8
          i32.lt_s
          if  ;; label = @4
            local.get 11
            local.get 8
            local.get 11
            i32.sub
            i32.const 1
            i32.shl
            i32.add
            local.get 0
            i32.load offset=468
            local.get 0
            i32.load8_s offset=475
            local.tee 2
            local.get 2
            i32.const 0
            i32.lt_s
            select
            i32.add
            local.get 0
            i32.load offset=484
            local.get 0
            i32.load8_s offset=491
            local.tee 2
            local.get 2
            i32.const 0
            i32.lt_s
            select
            i32.add
            i32.const 1
            i32.add
            br 1 (;@3;)
          end
          local.get 11
          local.get 0
          i32.load offset=468
          local.get 0
          i32.load8_s offset=475
          local.tee 2
          local.get 2
          i32.const 0
          i32.lt_s
          select
          i32.add
          local.get 0
          i32.load offset=484
          local.get 0
          i32.load8_s offset=491
          local.tee 2
          local.get 2
          i32.const 0
          i32.lt_s
          select
          i32.add
          i32.const 2
          i32.add
        end
        local.tee 2
        i32.const 101
        i32.lt_u
        if  ;; label = @3
          local.get 0
          i32.const 48
          i32.add
          local.set 2
          br 1 (;@2;)
        end
        local.get 2
        i32.const 2
        i32.shl
        call $malloc
        local.tee 14
        local.set 2
        local.get 14
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 2
      local.get 0
      i32.const 44
      i32.add
      local.get 0
      i32.const 40
      i32.add
      local.get 3
      i32.load offset=4
      local.get 10
      local.get 10
      local.get 8
      i32.const 2
      i32.shl
      i32.add
      local.get 13
      local.get 7
      local.get 0
      i32.const 520
      i32.add
      local.get 0
      i32.load offset=516
      local.get 0
      i32.load offset=512
      local.get 0
      i32.const 496
      i32.add
      local.tee 7
      local.get 0
      i32.const 480
      i32.add
      local.tee 8
      local.get 0
      i32.const 464
      i32.add
      local.tee 10
      local.get 11
      call $fn_5928
      local.get 1
      local.get 2
      local.get 0
      i32.load offset=44
      local.get 0
      i32.load offset=40
      local.get 3
      local.get 4
      call $fn_1394
      local.get 14
      call $free
      local.get 10
      call $fn_296
      drop
      local.get 8
      call $fn_296
      drop
      local.get 7
      call $fn_296
      drop
      block  ;; label = @2
        local.get 9
        i32.const 1871928
        i32.eq
        br_if 0 (;@2;)
        local.get 9
        local.get 9
        i32.load offset=4
        local.tee 2
        i32.const 1
        i32.sub
        i32.store offset=4
        local.get 2
        br_if 0 (;@2;)
        local.get 9
        local.get 9
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 12
      call $free
      local.get 15
      call $free
      local.get 0
      i32.const 1056
      i32.add
      global.set 0
      return
    end
    call $fn_237
    unreachable)
  ;; Function 11109
  ;; Initial table slot: 9328
  (func $fn_11109 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 176
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    local.get 3
    i32.load offset=28
    local.tee 7
    i32.store offset=172
    local.get 7
    i32.const 1871928
    i32.ne
    if  ;; label = @1
      local.get 7
      local.get 7
      i32.load offset=4
      i32.const 1
      i32.add
      i32.store offset=4
    end
    local.get 0
    i32.const 172
    i32.add
    i32.const 1872112
    call $fn_350
    local.set 8
    local.get 5
    i32.load offset=4
    local.get 5
    i32.load8_s offset=11
    local.tee 6
    local.get 6
    i32.const 0
    i32.lt_s
    local.tee 6
    select
    if  ;; label = @1
      local.get 5
      i32.load
      local.get 5
      local.get 6
      select
      i32.load8_u
      local.get 8
      i32.const 45
      local.get 8
      i32.load
      i32.load offset=28
      call_indirect (type 3)
      i32.const 255
      i32.and
      i32.eq
      local.set 10
    end
    local.get 0
    i32.const 0
    i32.store offset=160
    local.get 0
    i64.const 0
    i64.store offset=152
    local.get 0
    i32.const 0
    i32.store offset=144
    local.get 0
    i64.const 0
    i64.store offset=136
    local.get 0
    i32.const 0
    i32.store offset=128
    local.get 0
    i64.const 0
    i64.store offset=120
    local.get 2
    local.get 10
    local.get 0
    i32.const 172
    i32.add
    local.get 0
    i32.const 168
    i32.add
    local.get 0
    i32.const 167
    i32.add
    local.get 0
    i32.const 166
    i32.add
    local.get 0
    i32.const 152
    i32.add
    local.get 0
    i32.const 136
    i32.add
    local.get 0
    i32.const 120
    i32.add
    local.get 0
    i32.const 116
    i32.add
    call $fn_5931
    block  ;; label = @1
      block (result i32)  ;; label = @2
        block (result i32)  ;; label = @3
          local.get 5
          i32.load offset=4
          local.tee 11
          local.get 5
          i32.load8_s offset=11
          local.tee 6
          local.get 6
          i32.const 0
          i32.lt_s
          select
          local.tee 2
          local.get 0
          i32.load offset=116
          local.tee 9
          i32.gt_s
          if  ;; label = @4
            local.get 9
            local.get 2
            local.get 9
            i32.sub
            i32.const 1
            i32.shl
            i32.add
            local.get 0
            i32.load offset=124
            local.get 0
            i32.load8_s offset=131
            local.tee 2
            local.get 2
            i32.const 0
            i32.lt_s
            select
            i32.add
            local.get 0
            i32.load offset=140
            local.get 0
            i32.load8_s offset=147
            local.tee 2
            local.get 2
            i32.const 0
            i32.lt_s
            select
            i32.add
            i32.const 1
            i32.add
            br 1 (;@3;)
          end
          local.get 9
          local.get 0
          i32.load offset=124
          local.get 0
          i32.load8_s offset=131
          local.tee 2
          local.get 2
          i32.const 0
          i32.lt_s
          select
          i32.add
          local.get 0
          i32.load offset=140
          local.get 0
          i32.load8_s offset=147
          local.tee 2
          local.get 2
          i32.const 0
          i32.lt_s
          select
          i32.add
          i32.const 2
          i32.add
        end
        local.tee 2
        i32.const 101
        i32.lt_u
        if  ;; label = @3
          i32.const 0
          local.set 2
          local.get 0
          i32.const 16
          i32.add
          br 1 (;@2;)
        end
        local.get 2
        call $malloc
        local.tee 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 5
        i32.load8_u offset=11
        local.set 6
        local.get 5
        i32.load offset=4
        local.set 11
        local.get 2
      end
      local.tee 12
      local.get 0
      i32.const 12
      i32.add
      local.get 0
      i32.const 8
      i32.add
      local.get 3
      i32.load offset=4
      local.get 5
      i32.load
      local.get 5
      local.get 6
      i32.extend8_s
      i32.const 0
      i32.lt_s
      local.tee 5
      select
      local.tee 13
      local.get 13
      local.get 11
      local.get 6
      local.get 5
      select
      i32.add
      local.get 8
      local.get 10
      local.get 0
      i32.const 168
      i32.add
      local.get 0
      i32.load8_s offset=167
      local.get 0
      i32.load8_s offset=166
      local.get 0
      i32.const 152
      i32.add
      local.tee 5
      local.get 0
      i32.const 136
      i32.add
      local.tee 6
      local.get 0
      i32.const 120
      i32.add
      local.tee 8
      local.get 9
      call $fn_5930
      local.get 1
      local.get 12
      local.get 0
      i32.load offset=12
      local.get 0
      i32.load offset=8
      local.get 3
      local.get 4
      call $fn_1396
      local.get 2
      call $free
      local.get 8
      call $fn_296
      drop
      local.get 6
      call $fn_296
      drop
      local.get 5
      call $fn_296
      drop
      block  ;; label = @2
        local.get 7
        i32.const 1871928
        i32.eq
        br_if 0 (;@2;)
        local.get 7
        local.get 7
        i32.load offset=4
        local.tee 2
        i32.const 1
        i32.sub
        i32.store offset=4
        local.get 2
        br_if 0 (;@2;)
        local.get 7
        local.get 7
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 0
      i32.const 176
      i32.add
      global.set 0
      return
    end
    call $fn_237
    unreachable)
  ;; Function 11110
  ;; Initial table slot: 9327
  (func $fn_11110 (type 156) (param i32 i32 i32 i32 i32 i64 i64) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 432
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    local.get 5
    i64.store offset=16
    local.get 0
    local.get 6
    i64.store offset=24
    local.get 0
    local.get 0
    i32.const 320
    i32.add
    local.tee 7
    i32.store offset=316
    block  ;; label = @1
      block  ;; label = @2
        local.get 7
        i32.const 100
        i32.const 57941
        local.get 0
        i32.const 16
        i32.add
        call $via_path_to_svg_796
        local.tee 8
        i32.const 100
        i32.lt_u
        if  ;; label = @3
          local.get 0
          i32.const 208
          i32.add
          local.set 10
          br 1 (;@2;)
        end
        call $fn_478
        local.set 7
        local.get 0
        local.get 5
        i64.store
        local.get 0
        local.get 6
        i64.store offset=8
        local.get 0
        i32.const 316
        i32.add
        local.get 7
        i32.const 57941
        local.get 0
        call $fn_1146
        local.tee 8
        i32.const -1
        i32.eq
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=316
        local.tee 7
        local.set 15
        local.get 8
        call $malloc
        local.tee 12
        local.set 10
        local.get 12
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 3
      i32.load offset=28
      local.tee 9
      i32.store offset=204
      local.get 9
      i32.const 1871928
      i32.ne
      if  ;; label = @2
        local.get 9
        local.get 9
        i32.load offset=4
        i32.const 1
        i32.add
        i32.store offset=4
      end
      local.get 0
      i32.const 204
      i32.add
      i32.const 1872112
      call $fn_350
      local.tee 13
      local.get 7
      local.get 7
      local.get 8
      i32.add
      local.get 10
      local.get 13
      i32.load
      i32.load offset=32
      call_indirect (type 8)
      drop
      i32.const 0
      local.set 7
      local.get 8
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 0
        i32.load offset=316
        i32.load8_u
        i32.const 45
        i32.eq
        local.set 7
      end
      local.get 0
      i32.const 0
      i32.store offset=192
      local.get 0
      i64.const 0
      i64.store offset=184
      local.get 0
      i32.const 0
      i32.store offset=176
      local.get 0
      i64.const 0
      i64.store offset=168
      local.get 0
      i32.const 0
      i32.store offset=160
      local.get 0
      i64.const 0
      i64.store offset=152
      local.get 2
      local.get 7
      local.get 0
      i32.const 204
      i32.add
      local.get 0
      i32.const 200
      i32.add
      local.get 0
      i32.const 199
      i32.add
      local.get 0
      i32.const 198
      i32.add
      local.get 0
      i32.const 184
      i32.add
      local.get 0
      i32.const 168
      i32.add
      local.get 0
      i32.const 152
      i32.add
      local.get 0
      i32.const 148
      i32.add
      call $fn_5931
      block  ;; label = @2
        block (result i32)  ;; label = @3
          local.get 0
          i32.load offset=148
          local.tee 11
          local.get 8
          i32.lt_s
          if  ;; label = @4
            local.get 11
            local.get 8
            local.get 11
            i32.sub
            i32.const 1
            i32.shl
            i32.add
            local.get 0
            i32.load offset=156
            local.get 0
            i32.load8_s offset=163
            local.tee 2
            local.get 2
            i32.const 0
            i32.lt_s
            select
            i32.add
            local.get 0
            i32.load offset=172
            local.get 0
            i32.load8_s offset=179
            local.tee 2
            local.get 2
            i32.const 0
            i32.lt_s
            select
            i32.add
            i32.const 1
            i32.add
            br 1 (;@3;)
          end
          local.get 11
          local.get 0
          i32.load offset=156
          local.get 0
          i32.load8_s offset=163
          local.tee 2
          local.get 2
          i32.const 0
          i32.lt_s
          select
          i32.add
          local.get 0
          i32.load offset=172
          local.get 0
          i32.load8_s offset=179
          local.tee 2
          local.get 2
          i32.const 0
          i32.lt_s
          select
          i32.add
          i32.const 2
          i32.add
        end
        local.tee 2
        i32.const 101
        i32.lt_u
        if  ;; label = @3
          local.get 0
          i32.const 48
          i32.add
          local.set 2
          br 1 (;@2;)
        end
        local.get 2
        call $malloc
        local.tee 14
        local.set 2
        local.get 14
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 2
      local.get 0
      i32.const 44
      i32.add
      local.get 0
      i32.const 40
      i32.add
      local.get 3
      i32.load offset=4
      local.get 10
      local.get 8
      local.get 10
      i32.add
      local.get 13
      local.get 7
      local.get 0
      i32.const 200
      i32.add
      local.get 0
      i32.load8_s offset=199
      local.get 0
      i32.load8_s offset=198
      local.get 0
      i32.const 184
      i32.add
      local.tee 7
      local.get 0
      i32.const 168
      i32.add
      local.tee 8
      local.get 0
      i32.const 152
      i32.add
      local.tee 10
      local.get 11
      call $fn_5930
      local.get 1
      local.get 2
      local.get 0
      i32.load offset=44
      local.get 0
      i32.load offset=40
      local.get 3
      local.get 4
      call $fn_1396
      local.get 14
      call $free
      local.get 10
      call $fn_296
      drop
      local.get 8
      call $fn_296
      drop
      local.get 7
      call $fn_296
      drop
      block  ;; label = @2
        local.get 9
        i32.const 1871928
        i32.eq
        br_if 0 (;@2;)
        local.get 9
        local.get 9
        i32.load offset=4
        local.tee 2
        i32.const 1
        i32.sub
        i32.store offset=4
        local.get 2
        br_if 0 (;@2;)
        local.get 9
        local.get 9
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 12
      call $free
      local.get 15
      call $free
      local.get 0
      i32.const 432
      i32.add
      global.set 0
      return
    end
    call $fn_237
    unreachable)
  ;; Function 11111
  ;; Public source: std::__2::__function::__func<SkRasterPipeline::compile() const::$_0, std::__2::allocator<SkRasterPipeline::compile() const::$_0>, void (unsigned long, unsigned long, unsigned long, unsigned long)>::__clone(std::__2::__function::__base<void (unsigned long, unsigned long, unsigned long, unsigned long)>*) const | src/core/SkRasterPipeline.cpp | match: likely
  ;; Initial table slot: 846
  (func $fn_11111 (type 2) (param i32 i32)
    local.get 1
    i32.const 912440
    i32.store)
  ;; Function 11112
  ;; Initial table slot: 9325
  (func $fn_11112 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 464
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    local.get 2
    i32.store offset=444
    local.get 0
    local.get 1
    i32.store offset=448
    local.get 0
    i32.const 9038
    i32.store offset=28
    local.get 0
    local.get 0
    i32.const 32
    i32.add
    i32.store offset=24
    local.get 0
    local.get 4
    i32.load offset=28
    local.tee 9
    i32.store offset=16
    local.get 9
    i32.const 1871928
    i32.ne
    if  ;; label = @1
      local.get 9
      local.get 9
      i32.load offset=4
      i32.const 1
      i32.add
      i32.store offset=4
    end
    local.get 0
    i32.const 16
    i32.add
    local.tee 7
    i32.const 1872104
    call $fn_350
    local.set 1
    local.get 0
    i32.const 0
    i32.store8 offset=15
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.const 448
        i32.add
        local.get 2
        local.get 3
        local.get 7
        local.get 4
        i32.load offset=4
        local.get 5
        local.get 0
        i32.const 15
        i32.add
        local.get 1
        local.get 0
        i32.const 24
        i32.add
        local.get 0
        i32.const 20
        i32.add
        local.get 0
        i32.const 432
        i32.add
        call $fn_5935
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 6
          i32.load8_s offset=11
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 6
            i32.load
            i32.const 0
            i32.store
            local.get 6
            i32.const 0
            i32.store offset=4
            br 1 (;@3;)
          end
          local.get 6
          i32.const 0
          i32.store8 offset=11
          local.get 6
          i32.const 0
          i32.store
        end
        local.get 0
        i32.load8_u offset=15
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 6
          local.get 1
          i32.const 45
          local.get 1
          i32.load
          i32.load offset=44
          call_indirect (type 3)
          call $fn_5934
        end
        local.get 1
        i32.const 48
        local.get 1
        i32.load
        i32.load offset=44
        call_indirect (type 3)
        local.set 2
        local.get 0
        i32.load offset=20
        local.tee 3
        i32.const 4
        i32.sub
        local.set 4
        local.get 0
        i32.load offset=24
        local.set 1
        loop  ;; label = @3
          block  ;; label = @4
            local.get 1
            local.get 4
            i32.ge_u
            br_if 0 (;@4;)
            local.get 1
            i32.load
            local.get 2
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            i32.const 4
            i32.add
            local.set 1
            br 1 (;@3;)
          end
        end
        local.get 1
        local.get 3
        i32.eq
        br_if 0 (;@2;)
        local.get 6
        i32.load8_s offset=11
        local.set 8
        local.get 6
        i32.load offset=8
        local.tee 11
        i32.const 2147483647
        i32.and
        i32.const 1
        i32.sub
        local.set 10
        local.get 6
        i32.load offset=4
        local.set 7
        local.get 11
        i32.const 24
        i32.shr_u
        local.set 2
        local.get 3
        local.get 1
        i32.sub
        local.tee 4
        i32.const 2
        i32.shr_s
        local.set 3
        block  ;; label = @3
          local.get 6
          i32.load
          local.tee 12
          local.get 6
          local.get 11
          i32.const 0
          i32.lt_s
          local.tee 11
          select
          local.tee 13
          local.get 1
          i32.le_u
          if  ;; label = @4
            local.get 1
            local.get 13
            local.get 7
            local.get 2
            local.get 11
            select
            i32.const 2
            i32.shl
            i32.add
            i32.const 4
            i32.add
            i32.lt_u
            br_if 1 (;@3;)
          end
          local.get 7
          local.get 8
          local.get 8
          i32.const 0
          i32.lt_s
          local.tee 11
          select
          local.tee 7
          local.get 3
          i32.add
          local.set 8
          local.get 3
          local.get 10
          i32.const 1
          local.get 11
          select
          local.tee 10
          local.get 7
          i32.sub
          i32.gt_u
          if  ;; label = @4
            local.get 6
            local.get 10
            local.get 8
            local.get 10
            i32.sub
            local.get 7
            local.get 7
            call $fn_5933
            local.get 6
            i32.load
            local.set 12
            local.get 6
            i32.load8_u offset=11
            local.set 2
          end
          local.get 7
          i32.const 2
          i32.shl
          local.get 12
          local.get 6
          local.get 2
          i32.extend8_s
          i32.const 0
          i32.lt_s
          select
          i32.add
          local.set 2
          local.get 4
          if  ;; label = @4
            local.get 2
            local.get 1
            local.get 4
            memory.copy
          end
          local.get 2
          local.get 4
          i32.add
          i32.const 0
          i32.store
          local.get 6
          i32.load8_s offset=11
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 6
            local.get 8
            i32.store offset=4
            br 2 (;@2;)
          end
          local.get 6
          local.get 8
          i32.const 127
          i32.and
          i32.store8 offset=11
          br 1 (;@2;)
        end
        local.get 3
        i32.const 1073741815
        i32.ge_u
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 3
          i32.const 1
          i32.le_u
          if  ;; label = @4
            local.get 0
            local.get 3
            i32.store8 offset=463
            local.get 0
            i32.const 452
            i32.add
            local.set 8
            br 1 (;@3;)
          end
          local.get 3
          i32.const 1
          i32.or
          local.tee 2
          i32.const 1
          i32.add
          call $fn_1573
          local.set 8
          local.get 0
          local.get 2
          i32.const 2147483647
          i32.sub
          i32.store offset=460
          local.get 0
          local.get 8
          i32.store offset=452
          local.get 0
          local.get 3
          i32.store offset=456
          local.get 6
          i32.load offset=8
          i32.const 2147483647
          i32.and
          i32.const 1
          i32.sub
          local.set 10
          local.get 6
          i32.load8_u offset=11
          local.set 2
          local.get 6
          i32.load offset=4
          local.set 7
        end
        local.get 4
        if  ;; label = @3
          local.get 8
          local.get 1
          local.get 4
          memory.copy
        end
        local.get 4
        local.get 8
        i32.add
        i32.const 0
        i32.store
        local.get 0
        i32.load offset=452
        local.get 0
        i32.const 452
        i32.add
        local.get 0
        i32.load8_s offset=463
        local.tee 1
        i32.const 0
        i32.lt_s
        local.tee 4
        select
        local.set 3
        block  ;; label = @3
          local.get 0
          i32.load offset=456
          local.get 1
          local.get 4
          select
          local.tee 1
          local.get 10
          i32.const 1
          local.get 2
          i32.extend8_s
          local.tee 8
          i32.const 0
          i32.lt_s
          local.tee 10
          select
          local.tee 4
          local.get 7
          local.get 2
          local.get 10
          select
          local.tee 2
          i32.sub
          i32.le_u
          if  ;; label = @4
            local.get 1
            i32.eqz
            br_if 1 (;@3;)
            local.get 6
            i32.load
            local.get 6
            local.get 8
            i32.const 0
            i32.lt_s
            select
            local.set 4
            local.get 1
            i32.const 2
            i32.shl
            local.tee 7
            if  ;; label = @5
              local.get 4
              local.get 2
              i32.const 2
              i32.shl
              i32.add
              local.get 3
              local.get 7
              memory.copy
            end
            local.get 1
            local.get 2
            i32.add
            local.set 1
            block  ;; label = @5
              local.get 6
              i32.load8_s offset=11
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 6
                local.get 1
                i32.store offset=4
                br 1 (;@5;)
              end
              local.get 6
              local.get 1
              i32.const 127
              i32.and
              i32.store8 offset=11
            end
            local.get 4
            local.get 1
            i32.const 2
            i32.shl
            i32.add
            i32.const 0
            i32.store
            br 1 (;@3;)
          end
          local.get 6
          local.get 4
          local.get 1
          local.get 2
          i32.add
          local.get 4
          i32.sub
          local.get 2
          local.get 2
          i32.const 0
          local.get 1
          local.get 3
          call $fn_5932
        end
        local.get 0
        i32.const 452
        i32.add
        call $fn_296
        drop
      end
      local.get 0
      i32.const 448
      i32.add
      local.get 0
      i32.const 444
      i32.add
      call $fn_426
      if  ;; label = @2
        local.get 5
        local.get 5
        i32.load
        i32.const 2
        i32.or
        i32.store
      end
      local.get 0
      i32.load offset=448
      block  ;; label = @2
        local.get 9
        i32.const 1871928
        i32.eq
        br_if 0 (;@2;)
        local.get 9
        local.get 9
        i32.load offset=4
        local.tee 2
        i32.const 1
        i32.sub
        i32.store offset=4
        local.get 2
        br_if 0 (;@2;)
        local.get 9
        local.get 9
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=24
      local.tee 2
      if  ;; label = @2
        local.get 2
        local.get 0
        i32.load offset=28
        call_indirect (type 0)
      end
      local.get 0
      i32.const 464
      i32.add
      global.set 0
      return
    end
    call $fn_237
    unreachable)
  ;; Function 11113
  ;; Initial table slot: 9324
  (func $fn_11113 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 624
    i32.sub
    local.tee 7
    global.set 0
    local.get 7
    local.get 2
    i32.store offset=616
    local.get 7
    local.get 1
    i32.store offset=620
    local.get 7
    i32.const 9038
    i32.store offset=204
    local.get 7
    local.get 7
    i32.const 208
    i32.add
    i32.store offset=200
    local.get 7
    local.get 4
    i32.load offset=28
    local.tee 8
    i32.store offset=192
    local.get 8
    i32.const 1871928
    i32.ne
    if  ;; label = @1
      local.get 8
      local.get 8
      i32.load offset=4
      i32.const 1
      i32.add
      i32.store offset=4
    end
    local.get 7
    i32.const 192
    i32.add
    local.tee 1
    i32.const 1872104
    call $fn_350
    local.set 0
    local.get 7
    i32.const 0
    i32.store8 offset=191
    block  ;; label = @1
      local.get 7
      i32.const 620
      i32.add
      local.get 2
      local.get 3
      local.get 1
      local.get 4
      i32.load offset=4
      local.get 5
      local.get 7
      i32.const 191
      i32.add
      local.get 0
      local.get 7
      i32.const 200
      i32.add
      local.get 7
      i32.const 196
      i32.add
      local.get 7
      i32.const 608
      i32.add
      call $fn_5935
      i32.eqz
      br_if 0 (;@1;)
      local.get 7
      i32.const 104933
      i32.load align=1
      i32.store offset=183 align=1
      local.get 7
      i32.const 104926
      i64.load align=1
      i64.store offset=176
      local.get 0
      local.get 7
      i32.const 176
      i32.add
      local.get 7
      i32.const 186
      i32.add
      local.get 7
      i32.const 128
      i32.add
      local.get 0
      i32.load
      i32.load offset=48
      call_indirect (type 8)
      drop
      local.get 7
      i32.const 16
      i32.add
      local.set 0
      block  ;; label = @2
        local.get 7
        i32.load offset=196
        local.tee 1
        local.get 7
        i32.load offset=200
        local.tee 2
        i32.sub
        local.tee 3
        i32.const 393
        i32.ge_s
        if  ;; label = @3
          local.get 3
          i32.const 2
          i32.shr_u
          i32.const 2
          i32.add
          call $malloc
          local.tee 0
          local.set 9
          local.get 0
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 0
        local.set 4
        local.get 7
        i32.load8_u offset=191
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 4
          i32.const 45
          i32.store8
          local.get 4
          i32.const 1
          i32.add
          local.set 4
        end
        local.get 7
        i32.const 168
        i32.add
        local.set 3
        loop  ;; label = @3
          local.get 1
          local.get 2
          i32.le_u
          if  ;; label = @4
            block  ;; label = @5
              local.get 4
              i32.const 0
              i32.store8
              local.get 7
              local.get 6
              i32.store
              local.get 0
              i32.const 57947
              local.get 7
              call $via_make_webgl_gr_context_464
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 9
              call $free
              br 4 (;@1;)
            end
          else
            local.get 4
            local.get 7
            i32.const 176
            i32.add
            local.get 7
            i32.const 128
            i32.add
            local.tee 1
            local.get 3
            local.get 2
            i32.load
            call $fn_3637
            local.get 1
            i32.sub
            i32.const 2
            i32.shr_s
            i32.add
            i32.load8_u
            i32.store8
            local.get 4
            i32.const 1
            i32.add
            local.set 4
            local.get 2
            i32.const 4
            i32.add
            local.set 2
            local.get 7
            i32.load offset=196
            local.set 1
            br 1 (;@3;)
          end
        end
        call $fn_237
        unreachable
      end
      call $fn_237
      unreachable
    end
    local.get 7
    i32.const 620
    i32.add
    local.get 7
    i32.const 616
    i32.add
    call $fn_426
    if  ;; label = @1
      local.get 5
      local.get 5
      i32.load
      i32.const 2
      i32.or
      i32.store
    end
    local.get 7
    i32.load offset=620
    block  ;; label = @1
      local.get 8
      i32.const 1871928
      i32.eq
      br_if 0 (;@1;)
      local.get 8
      local.get 8
      i32.load offset=4
      local.tee 1
      i32.const 1
      i32.sub
      i32.store offset=4
      local.get 1
      br_if 0 (;@1;)
      local.get 8
      local.get 8
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 7
    i32.load offset=200
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 7
      i32.load offset=204
      call_indirect (type 0)
    end
    local.get 7
    i32.const 624
    i32.add
    global.set 0)
  ;; Function 11114
  ;; Initial table slot: 9322
  (func $fn_11114 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 160
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    local.get 2
    i32.store offset=140
    local.get 0
    local.get 1
    i32.store offset=144
    local.get 0
    i32.const 9038
    i32.store offset=28
    local.get 0
    local.get 0
    i32.const 32
    i32.add
    i32.store offset=24
    local.get 0
    local.get 4
    i32.load offset=28
    local.tee 7
    i32.store offset=16
    local.get 7
    i32.const 1871928
    i32.ne
    if  ;; label = @1
      local.get 7
      local.get 7
      i32.load offset=4
      i32.const 1
      i32.add
      i32.store offset=4
    end
    local.get 0
    i32.const 16
    i32.add
    local.tee 8
    i32.const 1872112
    call $fn_350
    local.set 1
    local.get 0
    i32.const 0
    i32.store8 offset=15
    block  ;; label = @1
      local.get 0
      i32.const 144
      i32.add
      local.get 2
      local.get 3
      local.get 8
      local.get 4
      i32.load offset=4
      local.get 5
      local.get 0
      i32.const 15
      i32.add
      local.get 1
      local.get 0
      i32.const 24
      i32.add
      local.get 0
      i32.const 20
      i32.add
      local.get 0
      i32.const 132
      i32.add
      call $fn_5937
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 6
        i32.load8_s offset=11
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 6
          i32.load
          i32.const 0
          i32.store8
          local.get 6
          i32.const 0
          i32.store offset=4
          br 1 (;@2;)
        end
        local.get 6
        i32.const 0
        i32.store8 offset=11
        local.get 6
        i32.const 0
        i32.store8
      end
      local.get 0
      i32.load8_u offset=15
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 6
        local.get 1
        i32.const 45
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        call $fn_442
      end
      local.get 1
      i32.const 48
      local.get 1
      i32.load
      i32.load offset=28
      call_indirect (type 3)
      local.get 0
      i32.load offset=20
      local.tee 3
      i32.const 1
      i32.sub
      local.set 4
      local.get 0
      i32.load offset=24
      local.set 1
      i32.const 255
      i32.and
      local.set 2
      loop  ;; label = @2
        block  ;; label = @3
          local.get 1
          local.get 4
          i32.ge_u
          br_if 0 (;@3;)
          local.get 1
          i32.load8_u
          local.get 2
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          i32.const 1
          i32.add
          local.set 1
          br 1 (;@2;)
        end
      end
      local.get 1
      local.get 3
      i32.eq
      br_if 0 (;@1;)
      local.get 6
      i32.load8_s offset=11
      local.set 2
      local.get 6
      i32.load offset=4
      local.set 8
      local.get 6
      i32.load offset=8
      local.tee 9
      i32.const 24
      i32.shr_u
      local.set 4
      block  ;; label = @2
        local.get 6
        i32.load
        local.tee 11
        local.get 6
        local.get 9
        i32.const 0
        i32.lt_s
        local.tee 10
        select
        local.tee 12
        local.get 1
        i32.le_u
        if  ;; label = @3
          local.get 1
          local.get 12
          local.get 8
          local.get 4
          local.get 10
          select
          i32.add
          i32.const 1
          i32.add
          i32.lt_u
          br_if 1 (;@2;)
        end
        local.get 8
        local.get 2
        local.get 2
        i32.const 0
        i32.lt_s
        local.tee 10
        select
        local.tee 2
        local.get 3
        local.get 1
        i32.sub
        local.tee 3
        i32.add
        local.set 8
        local.get 3
        local.get 9
        i32.const 2147483647
        i32.and
        i32.const 1
        i32.sub
        i32.const 10
        local.get 10
        select
        local.tee 9
        local.get 2
        i32.sub
        i32.gt_u
        if  ;; label = @3
          local.get 6
          local.get 9
          local.get 8
          local.get 9
          i32.sub
          local.get 2
          local.get 2
          call $fn_3645
          local.get 6
          i32.load
          local.set 11
          local.get 6
          i32.load8_u offset=11
          local.set 4
        end
        local.get 11
        local.get 6
        local.get 4
        i32.extend8_s
        i32.const 0
        i32.lt_s
        select
        local.get 2
        i32.add
        local.set 2
        local.get 3
        if  ;; label = @3
          local.get 2
          local.get 1
          local.get 3
          memory.copy
        end
        local.get 2
        local.get 3
        i32.add
        i32.const 0
        i32.store8
        local.get 6
        i32.load8_s offset=11
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 6
          local.get 8
          i32.store offset=4
          br 2 (;@1;)
        end
        local.get 6
        local.get 8
        i32.const 127
        i32.and
        i32.store8 offset=11
        br 1 (;@1;)
      end
      local.get 0
      i32.const 148
      i32.add
      local.tee 2
      local.get 1
      local.get 3
      call $fn_2699
      local.get 6
      local.get 0
      i32.load offset=148
      local.get 2
      local.get 0
      i32.load8_s offset=159
      local.tee 1
      i32.const 0
      i32.lt_s
      local.tee 3
      select
      local.get 0
      i32.load offset=152
      local.get 1
      local.get 3
      select
      call $fn_212
      drop
      local.get 2
      call $fn_296
      drop
    end
    local.get 0
    i32.const 144
    i32.add
    local.get 0
    i32.const 140
    i32.add
    call $fn_411
    if  ;; label = @1
      local.get 5
      local.get 5
      i32.load
      i32.const 2
      i32.or
      i32.store
    end
    local.get 0
    i32.load offset=144
    block  ;; label = @1
      local.get 7
      i32.const 1871928
      i32.eq
      br_if 0 (;@1;)
      local.get 7
      local.get 7
      i32.load offset=4
      local.tee 2
      i32.const 1
      i32.sub
      i32.store offset=4
      local.get 2
      br_if 0 (;@1;)
      local.get 7
      local.get 7
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=24
    local.tee 2
    if  ;; label = @1
      local.get 2
      local.get 0
      i32.load offset=28
      call_indirect (type 0)
    end
    local.get 0
    i32.const 160
    i32.add
    global.set 0)
  ;; Function 11115
  ;; Public source: std::__2::__function::__func<SkRasterPipeline::compile() const::$_0, std::__2::allocator<SkRasterPipeline::compile() const::$_0>, void (unsigned long, unsigned long, unsigned long, unsigned long)>::__clone() const | src/core/SkRasterPipeline.cpp | match: likely
  ;; Initial table slot: 845
  (func $fn_11115 (type 1) (param i32) (result i32)
    i32.const 8
    call $allocate_or_abort_207
    local.tee 0
    i32.const 912440
    i32.store
    local.get 0)
  ;; Function 11116
  ;; Initial table slot: 9321
  (func $fn_11116 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 272
    i32.sub
    local.tee 7
    global.set 0
    local.get 7
    local.get 2
    i32.store offset=264
    local.get 7
    local.get 1
    i32.store offset=268
    local.get 7
    i32.const 9038
    i32.store offset=156
    local.get 7
    local.get 7
    i32.const 160
    i32.add
    i32.store offset=152
    local.get 7
    local.get 4
    i32.load offset=28
    local.tee 8
    i32.store offset=144
    local.get 8
    i32.const 1871928
    i32.ne
    if  ;; label = @1
      local.get 8
      local.get 8
      i32.load offset=4
      i32.const 1
      i32.add
      i32.store offset=4
    end
    local.get 7
    i32.const 144
    i32.add
    local.tee 1
    i32.const 1872112
    call $fn_350
    local.set 0
    local.get 7
    i32.const 0
    i32.store8 offset=143
    block  ;; label = @1
      local.get 7
      i32.const 268
      i32.add
      local.get 2
      local.get 3
      local.get 1
      local.get 4
      i32.load offset=4
      local.get 5
      local.get 7
      i32.const 143
      i32.add
      local.get 0
      local.get 7
      i32.const 152
      i32.add
      local.get 7
      i32.const 148
      i32.add
      local.get 7
      i32.const 260
      i32.add
      call $fn_5937
      i32.eqz
      br_if 0 (;@1;)
      local.get 7
      i32.const 104933
      i32.load align=1
      i32.store offset=135 align=1
      local.get 7
      i32.const 104926
      i64.load align=1
      i64.store offset=128
      local.get 0
      local.get 7
      i32.const 128
      i32.add
      local.get 7
      i32.const 138
      i32.add
      local.get 7
      i32.const 118
      i32.add
      local.get 0
      i32.load
      i32.load offset=32
      call_indirect (type 8)
      drop
      local.get 7
      i32.const 16
      i32.add
      local.set 0
      block  ;; label = @2
        local.get 7
        i32.load offset=148
        local.tee 1
        local.get 7
        i32.load offset=152
        local.tee 2
        i32.sub
        local.tee 3
        i32.const 99
        i32.ge_s
        if  ;; label = @3
          local.get 3
          i32.const 2
          i32.add
          call $malloc
          local.tee 0
          local.set 9
          local.get 0
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 0
        local.set 4
        local.get 7
        i32.load8_u offset=143
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 4
          i32.const 45
          i32.store8
          local.get 4
          i32.const 1
          i32.add
          local.set 4
        end
        local.get 7
        i32.const 128
        i32.add
        local.set 3
        loop  ;; label = @3
          local.get 1
          local.get 2
          i32.le_u
          if  ;; label = @4
            block  ;; label = @5
              local.get 4
              i32.const 0
              i32.store8
              local.get 7
              local.get 6
              i32.store
              local.get 0
              i32.const 57947
              local.get 7
              call $via_make_webgl_gr_context_464
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 9
              call $free
              br 4 (;@1;)
            end
          else
            local.get 4
            local.get 7
            i32.const 118
            i32.add
            local.get 3
            local.get 2
            i32.load8_u
            call $fn_3640
            local.get 7
            i32.sub
            local.get 7
            i32.add
            i32.load8_u offset=10
            i32.store8
            local.get 4
            i32.const 1
            i32.add
            local.set 4
            local.get 2
            i32.const 1
            i32.add
            local.set 2
            local.get 7
            i32.load offset=148
            local.set 1
            br 1 (;@3;)
          end
        end
        call $fn_237
        unreachable
      end
      call $fn_237
      unreachable
    end
    local.get 7
    i32.const 268
    i32.add
    local.get 7
    i32.const 264
    i32.add
    call $fn_411
    if  ;; label = @1
      local.get 5
      local.get 5
      i32.load
      i32.const 2
      i32.or
      i32.store
    end
    local.get 7
    i32.load offset=268
    block  ;; label = @1
      local.get 8
      i32.const 1871928
      i32.eq
      br_if 0 (;@1;)
      local.get 8
      local.get 8
      i32.load offset=4
      local.tee 1
      i32.const 1
      i32.sub
      i32.store offset=4
      local.get 1
      br_if 0 (;@1;)
      local.get 8
      local.get 8
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 7
    i32.load offset=152
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 7
      i32.load offset=156
      call_indirect (type 0)
    end
    local.get 7
    i32.const 272
    i32.add
    global.set 0)
  ;; Function 11117
  ;; Initial table slot: 9279
  (func $fn_11117 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    global.get 0
    i32.const 544
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 2
    i32.const 532
    i32.add
    i32.store offset=428
    local.get 2
    i32.const 432
    i32.add
    local.tee 3
    local.get 2
    i32.const 428
    i32.add
    local.get 4
    local.get 5
    local.get 6
    call $fn_5942
    local.get 2
    i64.const 0
    i64.store offset=416
    local.get 2
    local.get 3
    i32.store offset=412
    i32.const 1853172
    i32.load
    local.set 3
    local.get 0
    i32.load offset=8
    local.tee 0
    if  ;; label = @1
      i32.const 1853172
      i32.const 1871736
      local.get 0
      local.get 0
      i32.const -1
      i32.eq
      select
      i32.store
    end
    i32.const -1
    local.get 3
    local.get 3
    i32.const 1871736
    i32.eq
    select
    local.set 0
    local.get 2
    local.get 2
    i32.const 412
    i32.add
    i32.const 100
    local.get 2
    i32.const 416
    i32.add
    call $fn_5940
    local.set 3
    local.get 0
    if  ;; label = @1
      i32.const 1853172
      i32.load
      drop
      local.get 0
      if  ;; label = @2
        i32.const 1853172
        i32.const 1871736
        local.get 0
        local.get 0
        i32.const -1
        i32.eq
        select
        i32.store
      end
    end
    local.get 3
    i32.const -1
    i32.ne
    if  ;; label = @1
      local.get 2
      local.get 1
      i32.store offset=432
      local.get 2
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      local.set 0
      local.get 2
      local.set 6
      loop  ;; label = @2
        local.get 0
        local.get 6
        i32.ne
        if  ;; label = @3
          local.get 2
          i32.const 432
          i32.add
          local.get 6
          i32.load
          call $fn_5975
          local.get 6
          i32.const 4
          i32.add
          local.set 6
          br 1 (;@2;)
        end
      end
      local.get 2
      i32.load offset=432
      local.get 2
      i32.const 544
      i32.add
      global.set 0
      return
    end
    call $fn_237
    unreachable)
  ;; Function 11118
  ;; Initial table slot: 9276
  (func $fn_11118 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    local.get 0
    i32.const 116
    i32.add
    i32.store offset=12
    local.get 0
    i32.const 16
    i32.add
    local.tee 3
    local.get 0
    i32.const 12
    i32.add
    local.get 4
    local.get 5
    local.get 6
    call $fn_5942
    local.get 0
    i32.load offset=12
    local.set 2
    local.get 0
    local.get 1
    i32.store offset=124
    local.get 3
    local.set 6
    loop  ;; label = @1
      local.get 2
      local.get 6
      i32.eq
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 124
        i32.add
        local.get 6
        i32.load8_s
        call $fn_5976
        local.get 6
        i32.const 1
        i32.add
        local.set 6
        br 1 (;@1;)
      end
    end
    local.get 0
    i32.load offset=124
    local.get 0
    i32.const 128
    i32.add
    global.set 0)
  ;; Function 11119
  ;; Initial table slot: 9266
  (func $fn_11119 (type 15) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 7
    global.set 0
    local.get 7
    local.get 1
    i32.store offset=44
    local.get 4
    i32.const 0
    i32.store
    local.get 7
    local.get 3
    i32.load offset=28
    local.tee 9
    i32.store
    local.get 9
    i32.const 1871928
    i32.ne
    if  ;; label = @1
      local.get 9
      local.get 9
      i32.load offset=4
      i32.const 1
      i32.add
      i32.store offset=4
    end
    local.get 7
    i32.const 1872104
    call $fn_350
    local.set 8
    block  ;; label = @1
      local.get 9
      i32.const 1871928
      i32.eq
      br_if 0 (;@1;)
      local.get 9
      local.get 9
      i32.load offset=4
      local.tee 10
      i32.const 1
      i32.sub
      i32.store offset=4
      local.get 10
      br_if 0 (;@1;)
      local.get 9
      local.get 9
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    block (result i32)  ;; label = @1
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
                                                        block  ;; label = @27
                                                          local.get 6
                                                          i32.const 65
                                                          i32.sub
                                                          br_table 0 (;@27;) 1 (;@26;) 23 (;@4;) 4 (;@23;) 23 (;@4;) 5 (;@22;) 23 (;@4;) 6 (;@21;) 7 (;@20;) 23 (;@4;) 23 (;@4;) 23 (;@4;) 10 (;@17;) 23 (;@4;) 23 (;@4;) 23 (;@4;) 23 (;@4;) 14 (;@13;) 15 (;@12;) 16 (;@11;) 23 (;@4;) 23 (;@4;) 23 (;@4;) 19 (;@8;) 21 (;@6;) 23 (;@4;) 23 (;@4;) 23 (;@4;) 23 (;@4;) 23 (;@4;) 23 (;@4;) 23 (;@4;) 0 (;@27;) 1 (;@26;) 2 (;@25;) 3 (;@24;) 3 (;@24;) 23 (;@4;) 23 (;@4;) 1 (;@26;) 23 (;@4;) 8 (;@19;) 23 (;@4;) 23 (;@4;) 9 (;@18;) 11 (;@16;) 23 (;@4;) 12 (;@15;) 23 (;@4;) 13 (;@14;) 23 (;@4;) 11 (;@16;) 23 (;@4;) 23 (;@4;) 17 (;@10;) 18 (;@9;) 20 (;@7;) 22 (;@5;)
                                                        end
                                                        local.get 0
                                                        local.get 5
                                                        i32.const 24
                                                        i32.add
                                                        local.get 7
                                                        i32.const 44
                                                        i32.add
                                                        local.get 2
                                                        local.get 4
                                                        local.get 8
                                                        call $fn_5945
                                                        br 24 (;@2;)
                                                      end
                                                      local.get 0
                                                      local.get 5
                                                      i32.const 16
                                                      i32.add
                                                      local.get 7
                                                      i32.const 44
                                                      i32.add
                                                      local.get 2
                                                      local.get 4
                                                      local.get 8
                                                      call $fn_5944
                                                      br 23 (;@2;)
                                                    end
                                                    local.get 7
                                                    local.get 0
                                                    local.get 1
                                                    local.get 2
                                                    local.get 3
                                                    local.get 4
                                                    local.get 5
                                                    local.get 0
                                                    i32.const 8
                                                    i32.add
                                                    local.get 0
                                                    i32.load offset=8
                                                    i32.load offset=12
                                                    call_indirect (type 1)
                                                    local.tee 0
                                                    i32.load
                                                    local.get 0
                                                    local.get 0
                                                    i32.load8_s offset=11
                                                    local.tee 1
                                                    i32.const 0
                                                    i32.lt_s
                                                    local.tee 2
                                                    select
                                                    local.tee 3
                                                    local.get 3
                                                    local.get 0
                                                    i32.load offset=4
                                                    local.get 1
                                                    local.get 2
                                                    select
                                                    i32.const 2
                                                    i32.shl
                                                    i32.add
                                                    call $fn_1250
                                                    i32.store offset=44
                                                    br 22 (;@2;)
                                                  end
                                                  local.get 7
                                                  i32.const 44
                                                  i32.add
                                                  local.get 2
                                                  local.get 4
                                                  local.get 8
                                                  i32.const 2
                                                  call $fn_1144
                                                  local.set 0
                                                  local.get 4
                                                  i32.load
                                                  local.set 1
                                                  block  ;; label = @24
                                                    local.get 0
                                                    i32.const 1
                                                    i32.sub
                                                    i32.const 30
                                                    i32.gt_u
                                                    br_if 0 (;@24;)
                                                    local.get 1
                                                    i32.const 4
                                                    i32.and
                                                    br_if 0 (;@24;)
                                                    local.get 5
                                                    local.get 0
                                                    i32.store offset=12
                                                    br 22 (;@2;)
                                                  end
                                                  local.get 4
                                                  local.get 1
                                                  i32.const 4
                                                  i32.or
                                                  i32.store
                                                  br 21 (;@2;)
                                                end
                                                local.get 7
                                                i32.const 899616
                                                v128.load
                                                v128.store offset=16
                                                local.get 7
                                                i32.const 899600
                                                v128.load
                                                v128.store
                                                local.get 7
                                                local.get 0
                                                local.get 1
                                                local.get 2
                                                local.get 3
                                                local.get 4
                                                local.get 5
                                                local.get 7
                                                local.get 7
                                                i32.const 32
                                                i32.add
                                                call $fn_1250
                                                i32.store offset=44
                                                br 20 (;@2;)
                                              end
                                              local.get 7
                                              i32.const 899648
                                              v128.load
                                              v128.store offset=16
                                              local.get 7
                                              i32.const 899632
                                              v128.load
                                              v128.store
                                              local.get 7
                                              local.get 0
                                              local.get 1
                                              local.get 2
                                              local.get 3
                                              local.get 4
                                              local.get 5
                                              local.get 7
                                              local.get 7
                                              i32.const 32
                                              i32.add
                                              call $fn_1250
                                              i32.store offset=44
                                              br 19 (;@2;)
                                            end
                                            local.get 7
                                            i32.const 44
                                            i32.add
                                            local.get 2
                                            local.get 4
                                            local.get 8
                                            i32.const 2
                                            call $fn_1144
                                            local.set 0
                                            local.get 4
                                            i32.load
                                            local.set 1
                                            block  ;; label = @21
                                              local.get 0
                                              i32.const 23
                                              i32.gt_s
                                              br_if 0 (;@21;)
                                              local.get 1
                                              i32.const 4
                                              i32.and
                                              br_if 0 (;@21;)
                                              local.get 5
                                              local.get 0
                                              i32.store offset=8
                                              br 19 (;@2;)
                                            end
                                            local.get 4
                                            local.get 1
                                            i32.const 4
                                            i32.or
                                            i32.store
                                            br 18 (;@2;)
                                          end
                                          local.get 7
                                          i32.const 44
                                          i32.add
                                          local.get 2
                                          local.get 4
                                          local.get 8
                                          i32.const 2
                                          call $fn_1144
                                          local.set 0
                                          local.get 4
                                          i32.load
                                          local.set 1
                                          block  ;; label = @20
                                            local.get 0
                                            i32.const 1
                                            i32.sub
                                            i32.const 11
                                            i32.gt_u
                                            br_if 0 (;@20;)
                                            local.get 1
                                            i32.const 4
                                            i32.and
                                            br_if 0 (;@20;)
                                            local.get 5
                                            local.get 0
                                            i32.store offset=8
                                            br 18 (;@2;)
                                          end
                                          local.get 4
                                          local.get 1
                                          i32.const 4
                                          i32.or
                                          i32.store
                                          br 17 (;@2;)
                                        end
                                        local.get 7
                                        i32.const 44
                                        i32.add
                                        local.get 2
                                        local.get 4
                                        local.get 8
                                        i32.const 3
                                        call $fn_1144
                                        local.set 0
                                        local.get 4
                                        i32.load
                                        local.set 1
                                        block  ;; label = @19
                                          local.get 0
                                          i32.const 365
                                          i32.gt_s
                                          br_if 0 (;@19;)
                                          local.get 1
                                          i32.const 4
                                          i32.and
                                          br_if 0 (;@19;)
                                          local.get 5
                                          local.get 0
                                          i32.store offset=28
                                          br 17 (;@2;)
                                        end
                                        local.get 4
                                        local.get 1
                                        i32.const 4
                                        i32.or
                                        i32.store
                                        br 16 (;@2;)
                                      end
                                      local.get 7
                                      i32.const 44
                                      i32.add
                                      local.get 2
                                      local.get 4
                                      local.get 8
                                      i32.const 2
                                      call $fn_1144
                                      local.set 1
                                      local.get 4
                                      i32.load
                                      local.set 0
                                      block  ;; label = @18
                                        local.get 1
                                        i32.const 1
                                        i32.sub
                                        local.tee 1
                                        i32.const 11
                                        i32.gt_u
                                        br_if 0 (;@18;)
                                        local.get 0
                                        i32.const 4
                                        i32.and
                                        br_if 0 (;@18;)
                                        local.get 5
                                        local.get 1
                                        i32.store offset=16
                                        br 16 (;@2;)
                                      end
                                      local.get 4
                                      local.get 0
                                      i32.const 4
                                      i32.or
                                      i32.store
                                      br 15 (;@2;)
                                    end
                                    local.get 7
                                    i32.const 44
                                    i32.add
                                    local.get 2
                                    local.get 4
                                    local.get 8
                                    i32.const 2
                                    call $fn_1144
                                    local.set 0
                                    local.get 4
                                    i32.load
                                    local.set 1
                                    block  ;; label = @17
                                      local.get 0
                                      i32.const 59
                                      i32.gt_s
                                      br_if 0 (;@17;)
                                      local.get 1
                                      i32.const 4
                                      i32.and
                                      br_if 0 (;@17;)
                                      local.get 5
                                      local.get 0
                                      i32.store offset=4
                                      br 15 (;@2;)
                                    end
                                    local.get 4
                                    local.get 1
                                    i32.const 4
                                    i32.or
                                    i32.store
                                    br 14 (;@2;)
                                  end
                                  local.get 7
                                  local.get 2
                                  i32.store
                                  loop  ;; label = @16
                                    block  ;; label = @17
                                      local.get 7
                                      i32.const 44
                                      i32.add
                                      local.get 7
                                      call $fn_426
                                      br_if 0 (;@17;)
                                      local.get 8
                                      i32.const 1
                                      block (result i32)  ;; label = @18
                                        local.get 7
                                        i32.load offset=44
                                        local.tee 0
                                        i32.load offset=12
                                        local.tee 1
                                        local.get 0
                                        i32.load offset=16
                                        i32.eq
                                        if  ;; label = @19
                                          local.get 0
                                          local.get 0
                                          i32.load
                                          i32.load offset=36
                                          call_indirect (type 1)
                                          br 1 (;@18;)
                                        end
                                        local.get 1
                                        i32.load
                                      end
                                      local.get 8
                                      i32.load
                                      i32.load offset=12
                                      call_indirect (type 5)
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      local.get 0
                                      call $fn_835
                                      drop
                                      br 1 (;@16;)
                                    end
                                  end
                                  local.get 7
                                  i32.const 44
                                  i32.add
                                  local.get 7
                                  call $fn_426
                                  i32.eqz
                                  br_if 13 (;@2;)
                                  local.get 4
                                  local.get 4
                                  i32.load
                                  i32.const 2
                                  i32.or
                                  i32.store
                                  br 13 (;@2;)
                                end
                                local.get 0
                                i32.const 8
                                i32.add
                                local.get 0
                                i32.load offset=8
                                i32.load offset=8
                                call_indirect (type 1)
                                local.tee 0
                                i32.load offset=4
                                local.get 0
                                i32.load8_s offset=11
                                local.tee 1
                                local.get 1
                                i32.const 0
                                i32.lt_s
                                select
                                i32.const 0
                                local.get 0
                                i32.load offset=16
                                local.get 0
                                i32.load8_s offset=23
                                local.tee 1
                                local.get 1
                                i32.const 0
                                i32.lt_s
                                select
                                i32.sub
                                i32.eq
                                if  ;; label = @15
                                  local.get 4
                                  local.get 4
                                  i32.load
                                  i32.const 4
                                  i32.or
                                  i32.store
                                  br 13 (;@2;)
                                end
                                local.get 7
                                i32.const 44
                                i32.add
                                local.get 2
                                local.get 0
                                local.get 0
                                i32.const 24
                                i32.add
                                local.get 8
                                local.get 4
                                i32.const 0
                                call $fn_2697
                                local.set 2
                                local.get 5
                                i32.load offset=8
                                local.set 1
                                block  ;; label = @15
                                  local.get 0
                                  local.get 2
                                  i32.ne
                                  br_if 0 (;@15;)
                                  local.get 1
                                  i32.const 12
                                  i32.ne
                                  br_if 0 (;@15;)
                                  local.get 5
                                  i32.const 0
                                  i32.store offset=8
                                  br 13 (;@2;)
                                end
                                local.get 2
                                local.get 0
                                i32.sub
                                i32.const 12
                                i32.ne
                                br_if 12 (;@2;)
                                local.get 1
                                i32.const 11
                                i32.gt_s
                                br_if 12 (;@2;)
                                local.get 5
                                local.get 1
                                i32.const 12
                                i32.add
                                i32.store offset=8
                                br 12 (;@2;)
                              end
                              local.get 7
                              i32.const 899664
                              i32.const 44
                              memory.copy
                              local.get 7
                              local.get 0
                              local.get 1
                              local.get 2
                              local.get 3
                              local.get 4
                              local.get 5
                              local.get 7
                              local.get 7
                              i32.const 44
                              i32.add
                              call $fn_1250
                              i32.store offset=44
                              br 11 (;@2;)
                            end
                            local.get 7
                            i32.const 899728
                            i32.load
                            i32.store offset=16
                            local.get 7
                            i32.const 899712
                            v128.load
                            v128.store
                            local.get 7
                            local.get 0
                            local.get 1
                            local.get 2
                            local.get 3
                            local.get 4
                            local.get 5
                            local.get 7
                            local.get 7
                            i32.const 20
                            i32.add
                            call $fn_1250
                            i32.store offset=44
                            br 10 (;@2;)
                          end
                          local.get 7
                          i32.const 44
                          i32.add
                          local.get 2
                          local.get 4
                          local.get 8
                          i32.const 2
                          call $fn_1144
                          local.set 0
                          local.get 4
                          i32.load
                          local.set 1
                          block  ;; label = @12
                            local.get 0
                            i32.const 60
                            i32.gt_s
                            br_if 0 (;@12;)
                            local.get 1
                            i32.const 4
                            i32.and
                            br_if 0 (;@12;)
                            local.get 5
                            local.get 0
                            i32.store
                            br 10 (;@2;)
                          end
                          local.get 4
                          local.get 1
                          i32.const 4
                          i32.or
                          i32.store
                          br 9 (;@2;)
                        end
                        local.get 7
                        i32.const 899760
                        v128.load
                        v128.store offset=16
                        local.get 7
                        i32.const 899744
                        v128.load
                        v128.store
                        local.get 7
                        local.get 0
                        local.get 1
                        local.get 2
                        local.get 3
                        local.get 4
                        local.get 5
                        local.get 7
                        local.get 7
                        i32.const 32
                        i32.add
                        call $fn_1250
                        i32.store offset=44
                        br 8 (;@2;)
                      end
                      local.get 7
                      i32.const 44
                      i32.add
                      local.get 2
                      local.get 4
                      local.get 8
                      i32.const 1
                      call $fn_1144
                      local.set 0
                      local.get 4
                      i32.load
                      local.set 1
                      block  ;; label = @10
                        local.get 0
                        i32.const 6
                        i32.gt_s
                        br_if 0 (;@10;)
                        local.get 1
                        i32.const 4
                        i32.and
                        br_if 0 (;@10;)
                        local.get 5
                        local.get 0
                        i32.store offset=24
                        br 8 (;@2;)
                      end
                      local.get 4
                      local.get 1
                      i32.const 4
                      i32.or
                      i32.store
                      br 7 (;@2;)
                    end
                    local.get 0
                    local.get 1
                    local.get 2
                    local.get 3
                    local.get 4
                    local.get 5
                    local.get 0
                    i32.load
                    i32.load offset=20
                    call_indirect (type 12)
                    br 7 (;@1;)
                  end
                  local.get 7
                  local.get 0
                  local.get 1
                  local.get 2
                  local.get 3
                  local.get 4
                  local.get 5
                  local.get 0
                  i32.const 8
                  i32.add
                  local.get 0
                  i32.load offset=8
                  i32.load offset=24
                  call_indirect (type 1)
                  local.tee 0
                  i32.load
                  local.get 0
                  local.get 0
                  i32.load8_s offset=11
                  local.tee 1
                  i32.const 0
                  i32.lt_s
                  local.tee 2
                  select
                  local.tee 3
                  local.get 3
                  local.get 0
                  i32.load offset=4
                  local.get 1
                  local.get 2
                  select
                  i32.const 2
                  i32.shl
                  i32.add
                  call $fn_1250
                  i32.store offset=44
                  br 5 (;@2;)
                end
                local.get 5
                i32.const 20
                i32.add
                local.get 7
                i32.const 44
                i32.add
                local.get 2
                local.get 4
                local.get 8
                call $fn_5943
                br 4 (;@2;)
              end
              local.get 7
              i32.const 44
              i32.add
              local.get 2
              local.get 4
              local.get 8
              i32.const 4
              call $fn_1144
              local.set 0
              local.get 4
              i32.load8_u
              i32.const 4
              i32.and
              br_if 3 (;@2;)
              local.get 5
              local.get 0
              i32.const 1900
              i32.sub
              i32.store offset=20
              br 3 (;@2;)
            end
            local.get 6
            i32.const 37
            i32.eq
            br_if 1 (;@3;)
          end
          local.get 4
          local.get 4
          i32.load
          i32.const 4
          i32.or
          i32.store
          br 1 (;@2;)
        end
        local.get 7
        local.get 2
        i32.store
        local.get 4
        block (result i32)  ;; label = @3
          i32.const 6
          local.get 7
          i32.const 44
          i32.add
          local.get 7
          call $fn_426
          br_if 0 (;@3;)
          drop
          i32.const 4
          local.get 8
          block (result i32)  ;; label = @4
            local.get 7
            i32.load offset=44
            local.tee 0
            i32.load offset=12
            local.tee 1
            local.get 0
            i32.load offset=16
            i32.eq
            if  ;; label = @5
              local.get 0
              local.get 0
              i32.load
              i32.load offset=36
              call_indirect (type 1)
              br 1 (;@4;)
            end
            local.get 1
            i32.load
          end
          i32.const 0
          local.get 8
          i32.load
          i32.load offset=52
          call_indirect (type 5)
          i32.const 37
          i32.ne
          br_if 0 (;@3;)
          drop
          local.get 0
          call $fn_835
          drop
          local.get 7
          i32.const 44
          i32.add
          local.get 7
          call $fn_426
          i32.eqz
          br_if 1 (;@2;)
          i32.const 2
        end
        local.get 4
        i32.load
        i32.or
        i32.store
      end
      local.get 7
      i32.load offset=44
    end
    local.get 7
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 11120
  ;; Initial table slot: 9265
  (func $fn_11120 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    local.get 1
    i32.store offset=12
    local.get 0
    local.get 3
    i32.load offset=28
    local.tee 1
    i32.store offset=8
    local.get 1
    i32.const 1871928
    i32.ne
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.add
      i32.store offset=4
    end
    local.get 0
    i32.const 8
    i32.add
    i32.const 1872104
    call $fn_350
    local.set 3
    block  ;; label = @1
      local.get 1
      i32.const 1871928
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load offset=4
      local.tee 6
      i32.const 1
      i32.sub
      i32.store offset=4
      local.get 6
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 5
    i32.const 20
    i32.add
    local.get 0
    i32.const 12
    i32.add
    local.get 2
    local.get 4
    local.get 3
    call $fn_5943
    local.get 0
    i32.load offset=12
    local.get 0
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 11121
  ;; Initial table slot: 9264
  (func $fn_11121 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    local.get 1
    i32.store offset=12
    local.get 6
    local.get 3
    i32.load offset=28
    local.tee 1
    i32.store offset=8
    local.get 1
    i32.const 1871928
    i32.ne
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.add
      i32.store offset=4
    end
    local.get 6
    i32.const 8
    i32.add
    i32.const 1872104
    call $fn_350
    local.set 3
    block  ;; label = @1
      local.get 1
      i32.const 1871928
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load offset=4
      local.tee 7
      i32.const 1
      i32.sub
      i32.store offset=4
      local.get 7
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 0
    local.get 5
    i32.const 16
    i32.add
    local.get 6
    i32.const 12
    i32.add
    local.get 2
    local.get 4
    local.get 3
    call $fn_5944
    local.get 6
    i32.load offset=12
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 11122
  ;; Initial table slot: 9263
  (func $fn_11122 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    local.get 1
    i32.store offset=12
    local.get 6
    local.get 3
    i32.load offset=28
    local.tee 1
    i32.store offset=8
    local.get 1
    i32.const 1871928
    i32.ne
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.add
      i32.store offset=4
    end
    local.get 6
    i32.const 8
    i32.add
    i32.const 1872104
    call $fn_350
    local.set 3
    block  ;; label = @1
      local.get 1
      i32.const 1871928
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load offset=4
      local.tee 7
      i32.const 1
      i32.sub
      i32.store offset=4
      local.get 7
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 0
    local.get 5
    i32.const 24
    i32.add
    local.get 6
    i32.const 12
    i32.add
    local.get 2
    local.get 4
    local.get 3
    call $fn_5945
    local.get 6
    i32.load offset=12
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 11123
  ;; Public source: std::__2::time_get<wchar_t, std::__2::istreambuf_iterator<wchar_t, std::__2::char_traits<wchar_t>>>::do_get_date(std::__2::istreambuf_iterator<wchar_t, std::__2::char_traits<wchar_t>>, std::__2::istreambuf_iterator<wchar_t, std::__2::char_traits<wchar_t>>, std::__2::ios_base&, unsigned int&, tm*) const | match: exact
  ;; Initial table slot: 9262
  (func $fn_11123 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 0
    i32.const 8
    i32.add
    local.get 0
    i32.load offset=8
    i32.load offset=20
    call_indirect (type 1)
    local.tee 0
    i32.load
    local.get 0
    local.get 0
    i32.load8_s offset=11
    local.tee 1
    i32.const 0
    i32.lt_s
    local.tee 2
    select
    local.tee 3
    local.get 3
    local.get 0
    i32.load offset=4
    local.get 1
    local.get 2
    select
    i32.const 2
    i32.shl
    i32.add
    call $fn_1250)
  ;; Function 11124
  ;; Initial table slot: 9261
  (func $fn_11124 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    i32.const 899760
    v128.load
    v128.store offset=16
    local.get 6
    i32.const 899744
    v128.load
    v128.store
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 6
    i32.const 32
    i32.add
    local.tee 1
    call $fn_1250
    local.get 1
    global.set 0)
  ;; Function 11125
  ;; Initial table slot: 9250
  (func $fn_11125 (type 15) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    local.get 7
    local.get 1
    i32.store offset=12
    local.get 4
    i32.const 0
    i32.store
    local.get 7
    local.get 3
    i32.load offset=28
    local.tee 9
    i32.store
    local.get 9
    i32.const 1871928
    i32.ne
    if  ;; label = @1
      local.get 9
      local.get 9
      i32.load offset=4
      i32.const 1
      i32.add
      i32.store offset=4
    end
    local.get 7
    i32.const 1872112
    call $fn_350
    local.set 8
    block  ;; label = @1
      local.get 9
      i32.const 1871928
      i32.eq
      br_if 0 (;@1;)
      local.get 9
      local.get 9
      i32.load offset=4
      local.tee 10
      i32.const 1
      i32.sub
      i32.store offset=4
      local.get 10
      br_if 0 (;@1;)
      local.get 9
      local.get 9
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    block (result i32)  ;; label = @1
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
                                                        block  ;; label = @27
                                                          local.get 6
                                                          i32.const 65
                                                          i32.sub
                                                          br_table 0 (;@27;) 1 (;@26;) 23 (;@4;) 4 (;@23;) 23 (;@4;) 5 (;@22;) 23 (;@4;) 6 (;@21;) 7 (;@20;) 23 (;@4;) 23 (;@4;) 23 (;@4;) 10 (;@17;) 23 (;@4;) 23 (;@4;) 23 (;@4;) 23 (;@4;) 14 (;@13;) 15 (;@12;) 16 (;@11;) 23 (;@4;) 23 (;@4;) 23 (;@4;) 19 (;@8;) 21 (;@6;) 23 (;@4;) 23 (;@4;) 23 (;@4;) 23 (;@4;) 23 (;@4;) 23 (;@4;) 23 (;@4;) 0 (;@27;) 1 (;@26;) 2 (;@25;) 3 (;@24;) 3 (;@24;) 23 (;@4;) 23 (;@4;) 1 (;@26;) 23 (;@4;) 8 (;@19;) 23 (;@4;) 23 (;@4;) 9 (;@18;) 11 (;@16;) 23 (;@4;) 12 (;@15;) 23 (;@4;) 13 (;@14;) 23 (;@4;) 11 (;@16;) 23 (;@4;) 23 (;@4;) 17 (;@10;) 18 (;@9;) 20 (;@7;) 22 (;@5;)
                                                        end
                                                        local.get 0
                                                        local.get 5
                                                        i32.const 24
                                                        i32.add
                                                        local.get 7
                                                        i32.const 12
                                                        i32.add
                                                        local.get 2
                                                        local.get 4
                                                        local.get 8
                                                        call $fn_5948
                                                        br 24 (;@2;)
                                                      end
                                                      local.get 0
                                                      local.get 5
                                                      i32.const 16
                                                      i32.add
                                                      local.get 7
                                                      i32.const 12
                                                      i32.add
                                                      local.get 2
                                                      local.get 4
                                                      local.get 8
                                                      call $fn_5947
                                                      br 23 (;@2;)
                                                    end
                                                    local.get 7
                                                    local.get 0
                                                    local.get 1
                                                    local.get 2
                                                    local.get 3
                                                    local.get 4
                                                    local.get 5
                                                    local.get 0
                                                    i32.const 8
                                                    i32.add
                                                    local.get 0
                                                    i32.load offset=8
                                                    i32.load offset=12
                                                    call_indirect (type 1)
                                                    local.tee 0
                                                    i32.load
                                                    local.get 0
                                                    local.get 0
                                                    i32.load8_s offset=11
                                                    local.tee 1
                                                    i32.const 0
                                                    i32.lt_s
                                                    local.tee 2
                                                    select
                                                    local.tee 3
                                                    local.get 3
                                                    local.get 0
                                                    i32.load offset=4
                                                    local.get 1
                                                    local.get 2
                                                    select
                                                    i32.add
                                                    call $fn_1251
                                                    i32.store offset=12
                                                    br 22 (;@2;)
                                                  end
                                                  local.get 7
                                                  i32.const 12
                                                  i32.add
                                                  local.get 2
                                                  local.get 4
                                                  local.get 8
                                                  i32.const 2
                                                  call $fn_1145
                                                  local.set 0
                                                  local.get 4
                                                  i32.load
                                                  local.set 1
                                                  block  ;; label = @24
                                                    local.get 0
                                                    i32.const 1
                                                    i32.sub
                                                    i32.const 30
                                                    i32.gt_u
                                                    br_if 0 (;@24;)
                                                    local.get 1
                                                    i32.const 4
                                                    i32.and
                                                    br_if 0 (;@24;)
                                                    local.get 5
                                                    local.get 0
                                                    i32.store offset=12
                                                    br 22 (;@2;)
                                                  end
                                                  local.get 4
                                                  local.get 1
                                                  i32.const 4
                                                  i32.or
                                                  i32.store
                                                  br 21 (;@2;)
                                                end
                                                local.get 7
                                                i64.const 8729435559894674725
                                                i64.store
                                                local.get 7
                                                local.get 0
                                                local.get 1
                                                local.get 2
                                                local.get 3
                                                local.get 4
                                                local.get 5
                                                local.get 7
                                                local.get 7
                                                i32.const 8
                                                i32.add
                                                call $fn_1251
                                                i32.store offset=12
                                                br 20 (;@2;)
                                              end
                                              local.get 7
                                              i64.const 7216223924729501989
                                              i64.store
                                              local.get 7
                                              local.get 0
                                              local.get 1
                                              local.get 2
                                              local.get 3
                                              local.get 4
                                              local.get 5
                                              local.get 7
                                              local.get 7
                                              i32.const 8
                                              i32.add
                                              call $fn_1251
                                              i32.store offset=12
                                              br 19 (;@2;)
                                            end
                                            local.get 7
                                            i32.const 12
                                            i32.add
                                            local.get 2
                                            local.get 4
                                            local.get 8
                                            i32.const 2
                                            call $fn_1145
                                            local.set 0
                                            local.get 4
                                            i32.load
                                            local.set 1
                                            block  ;; label = @21
                                              local.get 0
                                              i32.const 23
                                              i32.gt_s
                                              br_if 0 (;@21;)
                                              local.get 1
                                              i32.const 4
                                              i32.and
                                              br_if 0 (;@21;)
                                              local.get 5
                                              local.get 0
                                              i32.store offset=8
                                              br 19 (;@2;)
                                            end
                                            local.get 4
                                            local.get 1
                                            i32.const 4
                                            i32.or
                                            i32.store
                                            br 18 (;@2;)
                                          end
                                          local.get 7
                                          i32.const 12
                                          i32.add
                                          local.get 2
                                          local.get 4
                                          local.get 8
                                          i32.const 2
                                          call $fn_1145
                                          local.set 0
                                          local.get 4
                                          i32.load
                                          local.set 1
                                          block  ;; label = @20
                                            local.get 0
                                            i32.const 1
                                            i32.sub
                                            i32.const 11
                                            i32.gt_u
                                            br_if 0 (;@20;)
                                            local.get 1
                                            i32.const 4
                                            i32.and
                                            br_if 0 (;@20;)
                                            local.get 5
                                            local.get 0
                                            i32.store offset=8
                                            br 18 (;@2;)
                                          end
                                          local.get 4
                                          local.get 1
                                          i32.const 4
                                          i32.or
                                          i32.store
                                          br 17 (;@2;)
                                        end
                                        local.get 7
                                        i32.const 12
                                        i32.add
                                        local.get 2
                                        local.get 4
                                        local.get 8
                                        i32.const 3
                                        call $fn_1145
                                        local.set 0
                                        local.get 4
                                        i32.load
                                        local.set 1
                                        block  ;; label = @19
                                          local.get 0
                                          i32.const 365
                                          i32.gt_s
                                          br_if 0 (;@19;)
                                          local.get 1
                                          i32.const 4
                                          i32.and
                                          br_if 0 (;@19;)
                                          local.get 5
                                          local.get 0
                                          i32.store offset=28
                                          br 17 (;@2;)
                                        end
                                        local.get 4
                                        local.get 1
                                        i32.const 4
                                        i32.or
                                        i32.store
                                        br 16 (;@2;)
                                      end
                                      local.get 7
                                      i32.const 12
                                      i32.add
                                      local.get 2
                                      local.get 4
                                      local.get 8
                                      i32.const 2
                                      call $fn_1145
                                      local.set 1
                                      local.get 4
                                      i32.load
                                      local.set 0
                                      block  ;; label = @18
                                        local.get 1
                                        i32.const 1
                                        i32.sub
                                        local.tee 1
                                        i32.const 11
                                        i32.gt_u
                                        br_if 0 (;@18;)
                                        local.get 0
                                        i32.const 4
                                        i32.and
                                        br_if 0 (;@18;)
                                        local.get 5
                                        local.get 1
                                        i32.store offset=16
                                        br 16 (;@2;)
                                      end
                                      local.get 4
                                      local.get 0
                                      i32.const 4
                                      i32.or
                                      i32.store
                                      br 15 (;@2;)
                                    end
                                    local.get 7
                                    i32.const 12
                                    i32.add
                                    local.get 2
                                    local.get 4
                                    local.get 8
                                    i32.const 2
                                    call $fn_1145
                                    local.set 0
                                    local.get 4
                                    i32.load
                                    local.set 1
                                    block  ;; label = @17
                                      local.get 0
                                      i32.const 59
                                      i32.gt_s
                                      br_if 0 (;@17;)
                                      local.get 1
                                      i32.const 4
                                      i32.and
                                      br_if 0 (;@17;)
                                      local.get 5
                                      local.get 0
                                      i32.store offset=4
                                      br 15 (;@2;)
                                    end
                                    local.get 4
                                    local.get 1
                                    i32.const 4
                                    i32.or
                                    i32.store
                                    br 14 (;@2;)
                                  end
                                  local.get 7
                                  local.get 2
                                  i32.store
                                  loop  ;; label = @16
                                    block  ;; label = @17
                                      local.get 7
                                      i32.const 12
                                      i32.add
                                      local.get 7
                                      call $fn_411
                                      br_if 0 (;@17;)
                                      block (result i32)  ;; label = @18
                                        local.get 7
                                        i32.load offset=12
                                        local.tee 0
                                        i32.load offset=12
                                        local.tee 1
                                        local.get 0
                                        i32.load offset=16
                                        i32.eq
                                        if  ;; label = @19
                                          local.get 0
                                          local.get 0
                                          i32.load
                                          i32.load offset=36
                                          call_indirect (type 1)
                                          br 1 (;@18;)
                                        end
                                        local.get 1
                                        i32.load8_u
                                      end
                                      local.tee 1
                                      i32.const 128
                                      i32.and
                                      br_if 0 (;@17;)
                                      local.get 8
                                      i32.load offset=8
                                      local.get 1
                                      i32.const 127
                                      i32.and
                                      i32.const 2
                                      i32.shl
                                      i32.add
                                      i32.load8_u
                                      i32.const 1
                                      i32.and
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      local.get 0
                                      call $fn_794
                                      drop
                                      br 1 (;@16;)
                                    end
                                  end
                                  local.get 7
                                  i32.const 12
                                  i32.add
                                  local.get 7
                                  call $fn_411
                                  i32.eqz
                                  br_if 13 (;@2;)
                                  local.get 4
                                  local.get 4
                                  i32.load
                                  i32.const 2
                                  i32.or
                                  i32.store
                                  br 13 (;@2;)
                                end
                                local.get 0
                                i32.const 8
                                i32.add
                                local.get 0
                                i32.load offset=8
                                i32.load offset=8
                                call_indirect (type 1)
                                local.tee 0
                                i32.load offset=4
                                local.get 0
                                i32.load8_s offset=11
                                local.tee 1
                                local.get 1
                                i32.const 0
                                i32.lt_s
                                select
                                i32.const 0
                                local.get 0
                                i32.load offset=16
                                local.get 0
                                i32.load8_s offset=23
                                local.tee 1
                                local.get 1
                                i32.const 0
                                i32.lt_s
                                select
                                i32.sub
                                i32.eq
                                if  ;; label = @15
                                  local.get 4
                                  local.get 4
                                  i32.load
                                  i32.const 4
                                  i32.or
                                  i32.store
                                  br 13 (;@2;)
                                end
                                local.get 7
                                i32.const 12
                                i32.add
                                local.get 2
                                local.get 0
                                local.get 0
                                i32.const 24
                                i32.add
                                local.get 8
                                local.get 4
                                i32.const 0
                                call $fn_2698
                                local.set 2
                                local.get 5
                                i32.load offset=8
                                local.set 1
                                block  ;; label = @15
                                  local.get 0
                                  local.get 2
                                  i32.ne
                                  br_if 0 (;@15;)
                                  local.get 1
                                  i32.const 12
                                  i32.ne
                                  br_if 0 (;@15;)
                                  local.get 5
                                  i32.const 0
                                  i32.store offset=8
                                  br 13 (;@2;)
                                end
                                local.get 2
                                local.get 0
                                i32.sub
                                i32.const 12
                                i32.ne
                                br_if 12 (;@2;)
                                local.get 1
                                i32.const 11
                                i32.gt_s
                                br_if 12 (;@2;)
                                local.get 5
                                local.get 1
                                i32.const 12
                                i32.add
                                i32.store offset=8
                                br 12 (;@2;)
                              end
                              local.get 7
                              i32.const 899576
                              i32.load align=1
                              i32.store offset=7 align=1
                              local.get 7
                              i32.const 899569
                              i64.load align=1
                              i64.store
                              local.get 7
                              local.get 0
                              local.get 1
                              local.get 2
                              local.get 3
                              local.get 4
                              local.get 5
                              local.get 7
                              local.get 7
                              i32.const 11
                              i32.add
                              call $fn_1251
                              i32.store offset=12
                              br 11 (;@2;)
                            end
                            local.get 7
                            i32.const 899584
                            i32.load8_u
                            i32.store8 offset=4
                            local.get 7
                            i32.const 899580
                            i32.load align=1
                            i32.store
                            local.get 7
                            local.get 0
                            local.get 1
                            local.get 2
                            local.get 3
                            local.get 4
                            local.get 5
                            local.get 7
                            local.get 7
                            i32.const 5
                            i32.add
                            call $fn_1251
                            i32.store offset=12
                            br 10 (;@2;)
                          end
                          local.get 7
                          i32.const 12
                          i32.add
                          local.get 2
                          local.get 4
                          local.get 8
                          i32.const 2
                          call $fn_1145
                          local.set 0
                          local.get 4
                          i32.load
                          local.set 1
                          block  ;; label = @12
                            local.get 0
                            i32.const 60
                            i32.gt_s
                            br_if 0 (;@12;)
                            local.get 1
                            i32.const 4
                            i32.and
                            br_if 0 (;@12;)
                            local.get 5
                            local.get 0
                            i32.store
                            br 10 (;@2;)
                          end
                          local.get 4
                          local.get 1
                          i32.const 4
                          i32.or
                          i32.store
                          br 9 (;@2;)
                        end
                        local.get 7
                        i64.const 5991258982297782309
                        i64.store
                        local.get 7
                        local.get 0
                        local.get 1
                        local.get 2
                        local.get 3
                        local.get 4
                        local.get 5
                        local.get 7
                        local.get 7
                        i32.const 8
                        i32.add
                        call $fn_1251
                        i32.store offset=12
                        br 8 (;@2;)
                      end
                      local.get 7
                      i32.const 12
                      i32.add
                      local.get 2
                      local.get 4
                      local.get 8
                      i32.const 1
                      call $fn_1145
                      local.set 0
                      local.get 4
                      i32.load
                      local.set 1
                      block  ;; label = @10
                        local.get 0
                        i32.const 6
                        i32.gt_s
                        br_if 0 (;@10;)
                        local.get 1
                        i32.const 4
                        i32.and
                        br_if 0 (;@10;)
                        local.get 5
                        local.get 0
                        i32.store offset=24
                        br 8 (;@2;)
                      end
                      local.get 4
                      local.get 1
                      i32.const 4
                      i32.or
                      i32.store
                      br 7 (;@2;)
                    end
                    local.get 0
                    local.get 1
                    local.get 2
                    local.get 3
                    local.get 4
                    local.get 5
                    local.get 0
                    i32.load
                    i32.load offset=20
                    call_indirect (type 12)
                    br 7 (;@1;)
                  end
                  local.get 7
                  local.get 0
                  local.get 1
                  local.get 2
                  local.get 3
                  local.get 4
                  local.get 5
                  local.get 0
                  i32.const 8
                  i32.add
                  local.get 0
                  i32.load offset=8
                  i32.load offset=24
                  call_indirect (type 1)
                  local.tee 0
                  i32.load
                  local.get 0
                  local.get 0
                  i32.load8_s offset=11
                  local.tee 1
                  i32.const 0
                  i32.lt_s
                  local.tee 2
                  select
                  local.tee 3
                  local.get 3
                  local.get 0
                  i32.load offset=4
                  local.get 1
                  local.get 2
                  select
                  i32.add
                  call $fn_1251
                  i32.store offset=12
                  br 5 (;@2;)
                end
                local.get 5
                i32.const 20
                i32.add
                local.get 7
                i32.const 12
                i32.add
                local.get 2
                local.get 4
                local.get 8
                call $fn_5946
                br 4 (;@2;)
              end
              local.get 7
              i32.const 12
              i32.add
              local.get 2
              local.get 4
              local.get 8
              i32.const 4
              call $fn_1145
              local.set 0
              local.get 4
              i32.load8_u
              i32.const 4
              i32.and
              br_if 3 (;@2;)
              local.get 5
              local.get 0
              i32.const 1900
              i32.sub
              i32.store offset=20
              br 3 (;@2;)
            end
            local.get 6
            i32.const 37
            i32.eq
            br_if 1 (;@3;)
          end
          local.get 4
          local.get 4
          i32.load
          i32.const 4
          i32.or
          i32.store
          br 1 (;@2;)
        end
        local.get 7
        local.get 2
        i32.store
        local.get 4
        block (result i32)  ;; label = @3
          i32.const 6
          local.get 7
          i32.const 12
          i32.add
          local.get 7
          call $fn_411
          br_if 0 (;@3;)
          drop
          i32.const 4
          local.get 8
          block (result i32)  ;; label = @4
            local.get 7
            i32.load offset=12
            local.tee 0
            i32.load offset=12
            local.tee 1
            local.get 0
            i32.load offset=16
            i32.eq
            if  ;; label = @5
              local.get 0
              local.get 0
              i32.load
              i32.load offset=36
              call_indirect (type 1)
              br 1 (;@4;)
            end
            local.get 1
            i32.load8_u
          end
          i32.extend8_s
          i32.const 0
          local.get 8
          i32.load
          i32.load offset=36
          call_indirect (type 5)
          i32.const 37
          i32.ne
          br_if 0 (;@3;)
          drop
          local.get 0
          call $fn_794
          drop
          local.get 7
          i32.const 12
          i32.add
          local.get 7
          call $fn_411
          i32.eqz
          br_if 1 (;@2;)
          i32.const 2
        end
        local.get 4
        i32.load
        i32.or
        i32.store
      end
      local.get 7
      i32.load offset=12
    end
    local.get 7
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 11126
  ;; Initial table slot: 9249
  (func $fn_11126 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    local.get 1
    i32.store offset=12
    local.get 0
    local.get 3
    i32.load offset=28
    local.tee 1
    i32.store offset=8
    local.get 1
    i32.const 1871928
    i32.ne
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.add
      i32.store offset=4
    end
    local.get 0
    i32.const 8
    i32.add
    i32.const 1872112
    call $fn_350
    local.set 3
    block  ;; label = @1
      local.get 1
      i32.const 1871928
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load offset=4
      local.tee 6
      i32.const 1
      i32.sub
      i32.store offset=4
      local.get 6
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 5
    i32.const 20
    i32.add
    local.get 0
    i32.const 12
    i32.add
    local.get 2
    local.get 4
    local.get 3
    call $fn_5946
    local.get 0
    i32.load offset=12
    local.get 0
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 11127
  ;; Initial table slot: 9248
  (func $fn_11127 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    local.get 1
    i32.store offset=12
    local.get 6
    local.get 3
    i32.load offset=28
    local.tee 1
    i32.store offset=8
    local.get 1
    i32.const 1871928
    i32.ne
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.add
      i32.store offset=4
    end
    local.get 6
    i32.const 8
    i32.add
    i32.const 1872112
    call $fn_350
    local.set 3
    block  ;; label = @1
      local.get 1
      i32.const 1871928
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load offset=4
      local.tee 7
      i32.const 1
      i32.sub
      i32.store offset=4
      local.get 7
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 0
    local.get 5
    i32.const 16
    i32.add
    local.get 6
    i32.const 12
    i32.add
    local.get 2
    local.get 4
    local.get 3
    call $fn_5947
    local.get 6
    i32.load offset=12
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 11128
  ;; Initial table slot: 9247
  (func $fn_11128 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    local.get 1
    i32.store offset=12
    local.get 6
    local.get 3
    i32.load offset=28
    local.tee 1
    i32.store offset=8
    local.get 1
    i32.const 1871928
    i32.ne
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.add
      i32.store offset=4
    end
    local.get 6
    i32.const 8
    i32.add
    i32.const 1872112
    call $fn_350
    local.set 3
    block  ;; label = @1
      local.get 1
      i32.const 1871928
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load offset=4
      local.tee 7
      i32.const 1
      i32.sub
      i32.store offset=4
      local.get 7
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 0
    local.get 5
    i32.const 24
    i32.add
    local.get 6
    i32.const 12
    i32.add
    local.get 2
    local.get 4
    local.get 3
    call $fn_5948
    local.get 6
    i32.load offset=12
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 11129
  ;; Public source: std::__2::time_get<char, std::__2::istreambuf_iterator<char, std::__2::char_traits<char>>>::do_get_date(std::__2::istreambuf_iterator<char, std::__2::char_traits<char>>, std::__2::istreambuf_iterator<char, std::__2::char_traits<char>>, std::__2::ios_base&, unsigned int&, tm*) const | match: exact
  ;; Initial table slot: 9246
  (func $fn_11129 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 0
    i32.const 8
    i32.add
    local.get 0
    i32.load offset=8
    i32.load offset=20
    call_indirect (type 1)
    local.tee 0
    i32.load
    local.get 0
    local.get 0
    i32.load8_s offset=11
    local.tee 1
    i32.const 0
    i32.lt_s
    local.tee 2
    select
    local.tee 3
    local.get 3
    local.get 0
    i32.load offset=4
    local.get 1
    local.get 2
    select
    i32.add
    call $fn_1251)
  ;; Function 11130
  ;; Public source: std::__2::time_get<char, std::__2::istreambuf_iterator<char, std::__2::char_traits<char>>>::do_get_time(std::__2::istreambuf_iterator<char, std::__2::char_traits<char>>, std::__2::istreambuf_iterator<char, std::__2::char_traits<char>>, std::__2::ios_base&, unsigned int&, tm*) const | match: exact
  ;; Initial table slot: 9245
  (func $fn_11130 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    i64.const 5991258982297782309
    i64.store offset=8
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    i32.const 8
    i32.add
    local.get 6
    i32.const 16
    i32.add
    local.tee 1
    call $fn_1251
    local.get 1
    global.set 0)
  ;; Function 11131
  ;; Initial table slot: 9241
  (func $fn_11131 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    local.get 2
    local.get 2
    i32.load offset=4
    local.tee 0
    i32.const -16971
    i32.and
    i32.const 520
    i32.or
    i32.store offset=4
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    call $fn_5950
    local.get 2
    local.get 0
    i32.store offset=4)
  ;; Function 11132
  ;; Initial table slot: 9240
  (func $fn_11132 (type 157) (param i32 i32 i32 i32 i64 i64) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 400
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i64.const 37
    i64.store offset=392
    local.get 0
    i32.const 392
    i32.add
    local.tee 9
    i32.const 1
    i32.or
    i32.const 76442
    local.get 2
    i32.load offset=4
    call $fn_2691
    local.set 8
    local.get 0
    local.get 0
    i32.const 352
    i32.add
    local.tee 7
    i32.store offset=348
    call $fn_478
    local.set 6
    block  ;; label = @1
      block (result i32)  ;; label = @2
        block (result i32)  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 8
              if  ;; label = @6
                local.get 2
                i32.load offset=8
                local.set 8
                local.get 0
                local.get 5
                i64.store offset=48
                local.get 0
                local.get 4
                i64.store offset=40
                local.get 0
                local.get 8
                i32.store offset=32
                local.get 7
                local.get 6
                local.get 9
                local.get 0
                i32.const 32
                i32.add
                call $fn_1395
                local.tee 6
                i32.const 29
                i32.gt_s
                br_if 1 (;@5;)
                i32.const 0
                br 4 (;@2;)
              end
              local.get 0
              local.get 4
              i64.store offset=80
              local.get 0
              local.get 5
              i64.store offset=88
              local.get 0
              i32.const 352
              i32.add
              local.tee 7
              local.get 6
              local.get 0
              i32.const 392
              i32.add
              local.get 0
              i32.const 80
              i32.add
              call $fn_1395
              local.tee 6
              i32.const 29
              i32.gt_s
              br_if 1 (;@4;)
              i32.const 0
              br 3 (;@2;)
            end
            call $fn_478
            local.set 7
            local.get 2
            i32.load offset=8
            local.set 6
            local.get 0
            local.get 5
            i64.store offset=16
            local.get 0
            local.get 4
            i64.store offset=8
            local.get 0
            local.get 6
            i32.store
            local.get 0
            i32.const 348
            i32.add
            local.get 7
            local.get 0
            i32.const 392
            i32.add
            local.get 0
            call $fn_1146
            br 1 (;@3;)
          end
          call $fn_478
          local.set 7
          local.get 0
          local.get 4
          i64.store offset=64
          local.get 0
          local.get 5
          i64.store offset=72
          local.get 0
          i32.const 348
          i32.add
          local.get 7
          local.get 0
          i32.const 392
          i32.add
          local.get 0
          i32.const -64
          i32.sub
          call $fn_1146
        end
        local.tee 6
        i32.const -1
        i32.eq
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=348
        local.tee 7
      end
      local.get 7
      local.get 6
      local.get 7
      i32.add
      local.tee 11
      local.get 2
      i32.load offset=4
      call $fn_985
      local.set 12
      block  ;; label = @2
        local.get 0
        i32.const 352
        i32.add
        local.get 7
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.const 112
          i32.add
          local.set 9
          i32.const 0
          local.set 8
          br 1 (;@2;)
        end
        local.get 6
        i32.const 3
        i32.shl
        call $malloc
        local.tee 8
        local.set 9
        local.get 8
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 2
      i32.load offset=28
      local.tee 6
      i32.store offset=100
      local.get 6
      i32.const 1871928
      i32.ne
      if  ;; label = @2
        local.get 6
        local.get 6
        i32.load offset=4
        i32.const 1
        i32.add
        i32.store offset=4
      end
      local.get 7
      local.get 12
      local.get 11
      local.get 9
      local.get 0
      i32.const 108
      i32.add
      local.get 0
      i32.const 104
      i32.add
      local.get 0
      i32.const 100
      i32.add
      call $fn_5949
      block  ;; label = @2
        local.get 6
        i32.const 1871928
        i32.eq
        br_if 0 (;@2;)
        local.get 6
        local.get 6
        i32.load offset=4
        local.tee 7
        i32.const 1
        i32.sub
        i32.store offset=4
        local.get 7
        br_if 0 (;@2;)
        local.get 6
        local.get 6
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 1
      local.get 9
      local.get 0
      i32.load offset=108
      local.get 0
      i32.load offset=104
      local.get 2
      local.get 3
      call $fn_1394
      local.set 1
      local.get 8
      call $free
      call $free
      local.get 0
      i32.const 400
      i32.add
      global.set 0
      local.get 1
      return
    end
    call $fn_237
    unreachable)
  ;; Function 11133
  ;; Initial table slot: 9239
  (func $fn_11133 (type 116) (param i32 i32 i32 i32 f64) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 368
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i64.const 37
    i64.store offset=360
    local.get 0
    i32.const 360
    i32.add
    local.tee 8
    i32.const 1
    i32.or
    i32.const 126303
    local.get 2
    i32.load offset=4
    call $fn_2691
    local.set 7
    local.get 0
    local.get 0
    i32.const 320
    i32.add
    local.tee 6
    i32.store offset=316
    call $fn_478
    local.set 5
    block  ;; label = @1
      block (result i32)  ;; label = @2
        block (result i32)  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 7
              if  ;; label = @6
                local.get 2
                i32.load offset=8
                local.set 7
                local.get 0
                local.get 4
                f64.store offset=24
                local.get 0
                local.get 7
                i32.store offset=16
                local.get 6
                local.get 5
                local.get 8
                local.get 0
                i32.const 16
                i32.add
                call $fn_1395
                local.tee 5
                i32.const 29
                i32.gt_s
                br_if 1 (;@5;)
                i32.const 0
                br 4 (;@2;)
              end
              local.get 0
              local.get 4
              f64.store offset=48
              local.get 0
              i32.const 320
              i32.add
              local.tee 6
              local.get 5
              local.get 0
              i32.const 360
              i32.add
              local.get 0
              i32.const 48
              i32.add
              call $fn_1395
              local.tee 5
              i32.const 29
              i32.gt_s
              br_if 1 (;@4;)
              i32.const 0
              br 3 (;@2;)
            end
            call $fn_478
            local.set 6
            local.get 2
            i32.load offset=8
            local.set 5
            local.get 0
            local.get 4
            f64.store offset=8
            local.get 0
            local.get 5
            i32.store
            local.get 0
            i32.const 316
            i32.add
            local.get 6
            local.get 0
            i32.const 360
            i32.add
            local.get 0
            call $fn_1146
            br 1 (;@3;)
          end
          call $fn_478
          local.set 6
          local.get 0
          local.get 4
          f64.store offset=32
          local.get 0
          i32.const 316
          i32.add
          local.get 6
          local.get 0
          i32.const 360
          i32.add
          local.get 0
          i32.const 32
          i32.add
          call $fn_1146
        end
        local.tee 5
        i32.const -1
        i32.eq
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=316
        local.tee 6
      end
      local.get 6
      local.get 5
      local.get 6
      i32.add
      local.tee 10
      local.get 2
      i32.load offset=4
      call $fn_985
      local.set 11
      block  ;; label = @2
        local.get 0
        i32.const 320
        i32.add
        local.get 6
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.const 80
          i32.add
          local.set 8
          i32.const 0
          local.set 7
          br 1 (;@2;)
        end
        local.get 5
        i32.const 3
        i32.shl
        call $malloc
        local.tee 7
        local.set 8
        local.get 7
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 2
      i32.load offset=28
      local.tee 5
      i32.store offset=68
      local.get 5
      i32.const 1871928
      i32.ne
      if  ;; label = @2
        local.get 5
        local.get 5
        i32.load offset=4
        i32.const 1
        i32.add
        i32.store offset=4
      end
      local.get 6
      local.get 11
      local.get 10
      local.get 8
      local.get 0
      i32.const 76
      i32.add
      local.get 0
      i32.const 72
      i32.add
      local.get 0
      i32.const 68
      i32.add
      call $fn_5949
      block  ;; label = @2
        local.get 5
        i32.const 1871928
        i32.eq
        br_if 0 (;@2;)
        local.get 5
        local.get 5
        i32.load offset=4
        local.tee 6
        i32.const 1
        i32.sub
        i32.store offset=4
        local.get 6
        br_if 0 (;@2;)
        local.get 5
        local.get 5
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 1
      local.get 8
      local.get 0
      i32.load offset=76
      local.get 0
      i32.load offset=72
      local.get 2
      local.get 3
      call $fn_1394
      local.set 1
      local.get 7
      call $free
      call $free
      local.get 0
      i32.const 368
      i32.add
      global.set 0
      local.get 1
      return
    end
    call $fn_237
    unreachable)
  ;; Function 11134
  ;; Initial table slot: 9238
  (func $fn_11134 (type 97) (param i32 i32 i32 i32 i64) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 240
    i32.sub
    local.tee 0
    global.set 0
    i32.const 8
    i32.const 16
    i32.const 10
    local.get 2
    i32.load offset=4
    local.tee 6
    i32.const 74
    i32.and
    local.tee 7
    i32.const 8
    i32.eq
    select
    local.get 7
    i32.const 64
    i32.eq
    local.tee 8
    select
    local.set 9
    local.get 0
    i32.const 208
    i32.add
    local.set 5
    block  ;; label = @1
      local.get 4
      i64.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.const 512
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      if  ;; label = @2
        local.get 0
        i32.const 48
        i32.store8 offset=208
        local.get 5
        i32.const 1
        i32.or
        local.set 5
        br 1 (;@1;)
      end
      local.get 7
      i32.const 8
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const 48
      i32.store8 offset=208
      local.get 0
      i32.const 88
      i32.const 120
      local.get 6
      i32.const 16384
      i32.and
      select
      i32.store8 offset=209
      local.get 0
      i32.const 208
      i32.add
      i32.const 2
      i32.or
      local.set 5
    end
    local.get 0
    i32.const 200
    i32.add
    local.get 5
    local.get 0
    i32.const 232
    i32.add
    local.get 4
    local.get 9
    call $fn_2692
    local.get 0
    i32.load offset=200
    local.set 7
    block  ;; label = @1
      local.get 6
      i32.const 16392
      i32.and
      i32.const 16392
      i32.ne
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 5
        local.get 7
        i32.eq
        br_if 1 (;@1;)
        local.get 5
        local.get 5
        i32.load8_u
        local.tee 6
        i32.const 32
        i32.sub
        local.get 6
        local.get 6
        i32.const 97
        i32.sub
        i32.const 255
        i32.and
        i32.const 6
        i32.lt_u
        select
        i32.store8
        local.get 5
        i32.const 1
        i32.add
        local.set 5
        br 0 (;@2;)
      end
      unreachable
    end
    local.get 0
    i32.const 208
    i32.add
    local.get 7
    local.get 2
    i32.load offset=4
    call $fn_985
    local.set 6
    local.get 0
    local.get 2
    i32.load offset=28
    local.tee 5
    i32.store offset=4
    local.get 5
    i32.const 1871928
    i32.ne
    if  ;; label = @1
      local.get 5
      local.get 5
      i32.load offset=4
      i32.const 1
      i32.add
      i32.store offset=4
    end
    local.get 0
    i32.const 208
    i32.add
    local.get 6
    local.get 7
    local.get 0
    i32.const 16
    i32.add
    local.tee 6
    local.get 0
    i32.const 12
    i32.add
    local.get 0
    i32.const 8
    i32.add
    local.get 0
    i32.const 4
    i32.add
    call $fn_2690
    block  ;; label = @1
      local.get 5
      i32.const 1871928
      i32.eq
      br_if 0 (;@1;)
      local.get 5
      local.get 5
      i32.load offset=4
      local.tee 7
      i32.const 1
      i32.sub
      i32.store offset=4
      local.get 7
      br_if 0 (;@1;)
      local.get 5
      local.get 5
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 1
    local.get 6
    local.get 0
    i32.load offset=12
    local.get 0
    i32.load offset=8
    local.get 2
    local.get 3
    call $fn_1394
    local.get 0
    i32.const 240
    i32.add
    global.set 0)
  ;; Function 11135
  ;; Initial table slot: 9237
  (func $fn_11135 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    call $fn_5950)
  ;; Function 11136
  ;; Initial table slot: 9236
  (func $fn_11136 (type 97) (param i32 i32 i32 i32 i64) (result i32)
    (local i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 240
    i32.sub
    local.tee 0
    global.set 0
    local.get 2
    i32.load offset=4
    local.tee 6
    i32.const 74
    i32.and
    local.tee 7
    i32.const 8
    i32.eq
    local.set 8
    local.get 0
    i32.const 208
    i32.add
    local.set 5
    block (result i64)  ;; label = @1
      block  ;; label = @2
        local.get 4
        i64.const 0
        i64.ge_s
        br_if 0 (;@2;)
        local.get 8
        br_if 0 (;@2;)
        local.get 4
        local.get 7
        i32.const 64
        i32.eq
        br_if 1 (;@1;)
        drop
        local.get 0
        i32.const 45
        i32.store8 offset=208
        local.get 5
        i32.const 1
        i32.or
        local.set 5
        i64.const 0
        local.get 4
        i64.sub
        br 1 (;@1;)
      end
      local.get 4
    end
    local.set 11
    i32.const 16
    i32.const 10
    local.get 8
    select
    local.set 10
    local.get 7
    i32.const 64
    i32.eq
    local.set 9
    block  ;; label = @1
      local.get 8
      br_if 0 (;@1;)
      local.get 9
      br_if 0 (;@1;)
      local.get 4
      i64.const 0
      i64.lt_s
      br_if 0 (;@1;)
      local.get 6
      i32.const 2048
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.const 43
      i32.store8
      local.get 5
      i32.const 1
      i32.add
      local.set 5
    end
    i32.const 8
    local.get 10
    local.get 9
    select
    local.set 8
    block  ;; label = @1
      local.get 4
      i64.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.const 512
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 7
      i32.const 64
      i32.eq
      if  ;; label = @2
        local.get 5
        i32.const 48
        i32.store8
        local.get 5
        i32.const 1
        i32.add
        local.set 5
        br 1 (;@1;)
      end
      local.get 7
      i32.const 8
      i32.ne
      br_if 0 (;@1;)
      local.get 5
      i32.const 48
      i32.store8
      local.get 5
      i32.const 88
      i32.const 120
      local.get 6
      i32.const 16384
      i32.and
      select
      i32.store8 offset=1
      local.get 5
      i32.const 2
      i32.add
      local.set 5
    end
    local.get 0
    i32.const 200
    i32.add
    local.get 5
    local.get 0
    i32.const 232
    i32.add
    local.get 11
    local.get 8
    call $fn_2692
    block  ;; label = @1
      local.get 6
      i32.const 16392
      i32.and
      i32.const 16392
      i32.eq
      if  ;; label = @2
        loop  ;; label = @3
          local.get 5
          local.get 0
          i32.load offset=200
          local.tee 6
          i32.eq
          br_if 2 (;@1;)
          local.get 5
          local.get 5
          i32.load8_u
          local.tee 6
          i32.const 32
          i32.sub
          local.get 6
          local.get 6
          i32.const 97
          i32.sub
          i32.const 255
          i32.and
          i32.const 6
          i32.lt_u
          select
          i32.store8
          local.get 5
          i32.const 1
          i32.add
          local.set 5
          br 0 (;@3;)
        end
        unreachable
      end
      local.get 0
      i32.load offset=200
      local.set 6
    end
    local.get 0
    i32.const 208
    i32.add
    local.get 6
    local.get 2
    i32.load offset=4
    call $fn_985
    local.set 7
    local.get 0
    local.get 2
    i32.load offset=28
    local.tee 5
    i32.store offset=4
    local.get 5
    i32.const 1871928
    i32.ne
    if  ;; label = @1
      local.get 5
      local.get 5
      i32.load offset=4
      i32.const 1
      i32.add
      i32.store offset=4
    end
    local.get 0
    i32.const 208
    i32.add
    local.get 7
    local.get 6
    local.get 0
    i32.const 16
    i32.add
    local.tee 6
    local.get 0
    i32.const 12
    i32.add
    local.get 0
    i32.const 8
    i32.add
    local.get 0
    i32.const 4
    i32.add
    call $fn_2690
    block  ;; label = @1
      local.get 5
      i32.const 1871928
      i32.eq
      br_if 0 (;@1;)
      local.get 5
      local.get 5
      i32.load offset=4
      local.tee 7
      i32.const 1
      i32.sub
      i32.store offset=4
      local.get 7
      br_if 0 (;@1;)
      local.get 5
      local.get 5
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 1
    local.get 6
    local.get 0
    i32.load offset=12
    local.get 0
    i32.load offset=8
    local.get 2
    local.get 3
    call $fn_1394
    local.get 0
    i32.const 240
    i32.add
    global.set 0)
  ;; Function 11137
  ;; Initial table slot: 9235
  (func $fn_11137 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 0
    global.set 0
    local.get 2
    i32.load offset=4
    local.tee 6
    i32.const 74
    i32.and
    local.tee 8
    i32.const 8
    i32.eq
    local.set 7
    local.get 0
    i32.const 131
    i32.add
    local.set 5
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 4
        i32.const 0
        i32.ge_s
        br_if 0 (;@2;)
        local.get 7
        br_if 0 (;@2;)
        local.get 4
        local.get 8
        i32.const 64
        i32.eq
        br_if 1 (;@1;)
        drop
        local.get 0
        i32.const 45
        i32.store8 offset=131
        local.get 0
        i32.const 132
        i32.add
        local.set 5
        i32.const 0
        local.get 4
        i32.sub
        br 1 (;@1;)
      end
      local.get 4
    end
    local.set 10
    i32.const 16
    i32.const 10
    local.get 7
    select
    local.set 11
    local.get 8
    i32.const 64
    i32.eq
    local.set 9
    block  ;; label = @1
      local.get 7
      br_if 0 (;@1;)
      local.get 9
      br_if 0 (;@1;)
      local.get 4
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 6
      i32.const 2048
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.const 43
      i32.store8
      local.get 5
      i32.const 1
      i32.add
      local.set 5
    end
    i32.const 8
    local.get 11
    local.get 9
    select
    local.set 7
    block  ;; label = @1
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.const 512
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      i32.const 64
      i32.eq
      if  ;; label = @2
        local.get 5
        i32.const 48
        i32.store8
        local.get 5
        i32.const 1
        i32.add
        local.set 5
        br 1 (;@1;)
      end
      local.get 8
      i32.const 8
      i32.ne
      br_if 0 (;@1;)
      local.get 5
      i32.const 48
      i32.store8
      local.get 5
      i32.const 88
      i32.const 120
      local.get 6
      i32.const 16384
      i32.and
      select
      i32.store8 offset=1
      local.get 5
      i32.const 2
      i32.add
      local.set 5
    end
    local.get 0
    i32.const 120
    i32.add
    local.get 5
    local.get 0
    i32.const 144
    i32.add
    local.get 10
    local.get 7
    call $fn_2695
    block  ;; label = @1
      local.get 6
      i32.const 16392
      i32.and
      i32.const 16392
      i32.eq
      if  ;; label = @2
        loop  ;; label = @3
          local.get 5
          local.get 0
          i32.load offset=120
          local.tee 4
          i32.eq
          br_if 2 (;@1;)
          local.get 5
          local.get 5
          i32.load8_u
          local.tee 4
          i32.const 32
          i32.sub
          local.get 4
          local.get 4
          i32.const 97
          i32.sub
          i32.const 255
          i32.and
          i32.const 6
          i32.lt_u
          select
          i32.store8
          local.get 5
          i32.const 1
          i32.add
          local.set 5
          br 0 (;@3;)
        end
        unreachable
      end
      local.get 0
      i32.load offset=120
      local.set 4
    end
    local.get 0
    i32.const 131
    i32.add
    local.get 4
    local.get 2
    i32.load offset=4
    call $fn_985
    local.set 6
    local.get 0
    local.get 2
    i32.load offset=28
    local.tee 5
    i32.store offset=4
    local.get 5
    i32.const 1871928
    i32.ne
    if  ;; label = @1
      local.get 5
      local.get 5
      i32.load offset=4
      i32.const 1
      i32.add
      i32.store offset=4
    end
    local.get 0
    i32.const 131
    i32.add
    local.get 6
    local.get 4
    local.get 0
    i32.const 16
    i32.add
    local.tee 4
    local.get 0
    i32.const 12
    i32.add
    local.get 0
    i32.const 8
    i32.add
    local.get 0
    i32.const 4
    i32.add
    call $fn_2690
    block  ;; label = @1
      local.get 5
      i32.const 1871928
      i32.eq
      br_if 0 (;@1;)
      local.get 5
      local.get 5
      i32.load offset=4
      local.tee 6
      i32.const 1
      i32.sub
      i32.store offset=4
      local.get 6
      br_if 0 (;@1;)
      local.get 5
      local.get 5
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 1
    local.get 4
    local.get 0
    i32.load offset=12
    local.get 0
    i32.load offset=8
    local.get 2
    local.get 3
    call $fn_1394
    local.get 0
    i32.const 144
    i32.add
    global.set 0)
  ;; Function 11138
  ;; Initial table slot: 9234
  (func $fn_11138 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 1
    i32.store offset=12
    block  ;; label = @1
      local.get 2
      i32.load8_u offset=4
      i32.const 1
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        local.get 3
        local.get 4
        local.get 0
        i32.load
        i32.load offset=24
        call_indirect (type 10)
        local.set 2
        br 1 (;@1;)
      end
      local.get 5
      local.get 2
      i32.load offset=28
      local.tee 0
      i32.store
      local.get 0
      i32.const 1871928
      i32.ne
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load offset=4
        i32.const 1
        i32.add
        i32.store offset=4
      end
      local.get 5
      i32.const 1872176
      call $fn_350
      local.set 1
      block  ;; label = @2
        local.get 0
        i32.const 1871928
        i32.eq
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load offset=4
        local.tee 2
        i32.const 1
        i32.sub
        i32.store offset=4
        local.get 2
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 5
      local.get 1
      local.get 1
      i32.load
      i32.const 24
      i32.const 28
      local.get 4
      select
      i32.add
      i32.load
      call_indirect (type 2)
      local.get 5
      i32.load
      local.tee 4
      local.get 5
      local.get 5
      i32.load8_s offset=11
      local.tee 1
      i32.const 0
      i32.lt_s
      select
      local.set 2
      loop  ;; label = @2
        local.get 4
        local.get 5
        local.get 1
        i32.extend8_s
        i32.const 0
        i32.lt_s
        local.tee 0
        select
        local.get 5
        i32.load offset=4
        local.get 1
        i32.const 255
        i32.and
        local.get 0
        select
        i32.const 2
        i32.shl
        i32.add
        local.get 2
        i32.eq
        if  ;; label = @3
          local.get 5
          i32.load offset=12
          local.set 2
          local.get 5
          call $fn_296
          drop
        else
          local.get 5
          i32.const 12
          i32.add
          local.get 2
          i32.load
          call $fn_5975
          local.get 2
          i32.const 4
          i32.add
          local.set 2
          local.get 5
          i32.load
          local.set 4
          local.get 5
          i32.load8_u offset=11
          local.set 1
          br 1 (;@2;)
        end
      end
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 11139
  ;; Initial table slot: 9232
  (func $fn_11139 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    local.get 2
    local.get 2
    i32.load offset=4
    local.tee 0
    i32.const -16971
    i32.and
    i32.const 520
    i32.or
    i32.store offset=4
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    call $fn_5953
    local.get 2
    local.get 0
    i32.store offset=4)
  ;; Function 11140
  ;; Initial table slot: 9231
  (func $fn_11140 (type 157) (param i32 i32 i32 i32 i64 i64) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 224
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i64.const 37
    i64.store offset=216
    local.get 0
    i32.const 216
    i32.add
    local.tee 9
    i32.const 1
    i32.or
    i32.const 76442
    local.get 2
    i32.load offset=4
    call $fn_2691
    local.set 8
    local.get 0
    local.get 0
    i32.const 176
    i32.add
    local.tee 7
    i32.store offset=172
    call $fn_478
    local.set 6
    block  ;; label = @1
      block (result i32)  ;; label = @2
        block (result i32)  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 8
              if  ;; label = @6
                local.get 2
                i32.load offset=8
                local.set 8
                local.get 0
                local.get 5
                i64.store offset=48
                local.get 0
                local.get 4
                i64.store offset=40
                local.get 0
                local.get 8
                i32.store offset=32
                local.get 7
                local.get 6
                local.get 9
                local.get 0
                i32.const 32
                i32.add
                call $fn_1395
                local.tee 6
                i32.const 29
                i32.gt_s
                br_if 1 (;@5;)
                i32.const 0
                br 4 (;@2;)
              end
              local.get 0
              local.get 4
              i64.store offset=80
              local.get 0
              local.get 5
              i64.store offset=88
              local.get 0
              i32.const 176
              i32.add
              local.tee 7
              local.get 6
              local.get 0
              i32.const 216
              i32.add
              local.get 0
              i32.const 80
              i32.add
              call $fn_1395
              local.tee 6
              i32.const 29
              i32.gt_s
              br_if 1 (;@4;)
              i32.const 0
              br 3 (;@2;)
            end
            call $fn_478
            local.set 7
            local.get 2
            i32.load offset=8
            local.set 6
            local.get 0
            local.get 5
            i64.store offset=16
            local.get 0
            local.get 4
            i64.store offset=8
            local.get 0
            local.get 6
            i32.store
            local.get 0
            i32.const 172
            i32.add
            local.get 7
            local.get 0
            i32.const 216
            i32.add
            local.get 0
            call $fn_1146
            br 1 (;@3;)
          end
          call $fn_478
          local.set 7
          local.get 0
          local.get 4
          i64.store offset=64
          local.get 0
          local.get 5
          i64.store offset=72
          local.get 0
          i32.const 172
          i32.add
          local.get 7
          local.get 0
          i32.const 216
          i32.add
          local.get 0
          i32.const -64
          i32.sub
          call $fn_1146
        end
        local.tee 6
        i32.const -1
        i32.eq
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=172
        local.tee 7
      end
      local.get 7
      local.get 6
      local.get 7
      i32.add
      local.tee 11
      local.get 2
      i32.load offset=4
      call $fn_985
      local.set 12
      block  ;; label = @2
        local.get 0
        i32.const 176
        i32.add
        local.get 7
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.const 112
          i32.add
          local.set 9
          i32.const 0
          local.set 8
          br 1 (;@2;)
        end
        local.get 6
        i32.const 1
        i32.shl
        call $malloc
        local.tee 8
        local.set 9
        local.get 8
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 2
      i32.load offset=28
      local.tee 6
      i32.store offset=100
      local.get 6
      i32.const 1871928
      i32.ne
      if  ;; label = @2
        local.get 6
        local.get 6
        i32.load offset=4
        i32.const 1
        i32.add
        i32.store offset=4
      end
      local.get 7
      local.get 12
      local.get 11
      local.get 9
      local.get 0
      i32.const 108
      i32.add
      local.get 0
      i32.const 104
      i32.add
      local.get 0
      i32.const 100
      i32.add
      call $fn_5952
      block  ;; label = @2
        local.get 6
        i32.const 1871928
        i32.eq
        br_if 0 (;@2;)
        local.get 6
        local.get 6
        i32.load offset=4
        local.tee 7
        i32.const 1
        i32.sub
        i32.store offset=4
        local.get 7
        br_if 0 (;@2;)
        local.get 6
        local.get 6
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 1
      local.get 9
      local.get 0
      i32.load offset=108
      local.get 0
      i32.load offset=104
      local.get 2
      local.get 3
      call $fn_1396
      local.set 1
      local.get 8
      call $free
      call $free
      local.get 0
      i32.const 224
      i32.add
      global.set 0
      local.get 1
      return
    end
    call $fn_237
    unreachable)
  ;; Function 11141
  ;; Initial table slot: 9230
  (func $fn_11141 (type 116) (param i32 i32 i32 i32 f64) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 192
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i64.const 37
    i64.store offset=184
    local.get 0
    i32.const 184
    i32.add
    local.tee 8
    i32.const 1
    i32.or
    i32.const 126303
    local.get 2
    i32.load offset=4
    call $fn_2691
    local.set 7
    local.get 0
    local.get 0
    i32.const 144
    i32.add
    local.tee 6
    i32.store offset=140
    call $fn_478
    local.set 5
    block  ;; label = @1
      block (result i32)  ;; label = @2
        block (result i32)  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 7
              if  ;; label = @6
                local.get 2
                i32.load offset=8
                local.set 7
                local.get 0
                local.get 4
                f64.store offset=24
                local.get 0
                local.get 7
                i32.store offset=16
                local.get 6
                local.get 5
                local.get 8
                local.get 0
                i32.const 16
                i32.add
                call $fn_1395
                local.tee 5
                i32.const 29
                i32.gt_s
                br_if 1 (;@5;)
                i32.const 0
                br 4 (;@2;)
              end
              local.get 0
              local.get 4
              f64.store offset=48
              local.get 0
              i32.const 144
              i32.add
              local.tee 6
              local.get 5
              local.get 0
              i32.const 184
              i32.add
              local.get 0
              i32.const 48
              i32.add
              call $fn_1395
              local.tee 5
              i32.const 29
              i32.gt_s
              br_if 1 (;@4;)
              i32.const 0
              br 3 (;@2;)
            end
            call $fn_478
            local.set 6
            local.get 2
            i32.load offset=8
            local.set 5
            local.get 0
            local.get 4
            f64.store offset=8
            local.get 0
            local.get 5
            i32.store
            local.get 0
            i32.const 140
            i32.add
            local.get 6
            local.get 0
            i32.const 184
            i32.add
            local.get 0
            call $fn_1146
            br 1 (;@3;)
          end
          call $fn_478
          local.set 6
          local.get 0
          local.get 4
          f64.store offset=32
          local.get 0
          i32.const 140
          i32.add
          local.get 6
          local.get 0
          i32.const 184
          i32.add
          local.get 0
          i32.const 32
          i32.add
          call $fn_1146
        end
        local.tee 5
        i32.const -1
        i32.eq
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=140
        local.tee 6
      end
      local.get 6
      local.get 5
      local.get 6
      i32.add
      local.tee 10
      local.get 2
      i32.load offset=4
      call $fn_985
      local.set 11
      block  ;; label = @2
        local.get 0
        i32.const 144
        i32.add
        local.get 6
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.const 80
          i32.add
          local.set 8
          i32.const 0
          local.set 7
          br 1 (;@2;)
        end
        local.get 5
        i32.const 1
        i32.shl
        call $malloc
        local.tee 7
        local.set 8
        local.get 7
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 2
      i32.load offset=28
      local.tee 5
      i32.store offset=68
      local.get 5
      i32.const 1871928
      i32.ne
      if  ;; label = @2
        local.get 5
        local.get 5
        i32.load offset=4
        i32.const 1
        i32.add
        i32.store offset=4
      end
      local.get 6
      local.get 11
      local.get 10
      local.get 8
      local.get 0
      i32.const 76
      i32.add
      local.get 0
      i32.const 72
      i32.add
      local.get 0
      i32.const 68
      i32.add
      call $fn_5952
      block  ;; label = @2
        local.get 5
        i32.const 1871928
        i32.eq
        br_if 0 (;@2;)
        local.get 5
        local.get 5
        i32.load offset=4
        local.tee 6
        i32.const 1
        i32.sub
        i32.store offset=4
        local.get 6
        br_if 0 (;@2;)
        local.get 5
        local.get 5
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 1
      local.get 8
      local.get 0
      i32.load offset=76
      local.get 0
      i32.load offset=72
      local.get 2
      local.get 3
      call $fn_1396
      local.set 1
      local.get 7
      call $free
      call $free
      local.get 0
      i32.const 192
      i32.add
      global.set 0
      local.get 1
      return
    end
    call $fn_237
    unreachable)
  ;; Function 11142
  ;; Initial table slot: 9229
  (func $fn_11142 (type 97) (param i32 i32 i32 i32 i64) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 0
    global.set 0
    i32.const 8
    i32.const 16
    i32.const 10
    local.get 2
    i32.load offset=4
    local.tee 6
    i32.const 74
    i32.and
    local.tee 7
    i32.const 8
    i32.eq
    select
    local.get 7
    i32.const 64
    i32.eq
    local.tee 8
    select
    local.set 9
    local.get 0
    i32.const 80
    i32.add
    local.set 5
    block  ;; label = @1
      local.get 4
      i64.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.const 512
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      if  ;; label = @2
        local.get 0
        i32.const 48
        i32.store8 offset=80
        local.get 5
        i32.const 1
        i32.or
        local.set 5
        br 1 (;@1;)
      end
      local.get 7
      i32.const 8
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const 48
      i32.store8 offset=80
      local.get 0
      i32.const 88
      i32.const 120
      local.get 6
      i32.const 16384
      i32.and
      select
      i32.store8 offset=81
      local.get 0
      i32.const 80
      i32.add
      i32.const 2
      i32.or
      local.set 5
    end
    local.get 0
    i32.const 72
    i32.add
    local.get 5
    local.get 0
    i32.const 104
    i32.add
    local.get 4
    local.get 9
    call $fn_2692
    local.get 0
    i32.load offset=72
    local.set 7
    block  ;; label = @1
      local.get 6
      i32.const 16392
      i32.and
      i32.const 16392
      i32.ne
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 5
        local.get 7
        i32.eq
        br_if 1 (;@1;)
        local.get 5
        local.get 5
        i32.load8_u
        local.tee 6
        i32.const 32
        i32.sub
        local.get 6
        local.get 6
        i32.const 97
        i32.sub
        i32.const 255
        i32.and
        i32.const 6
        i32.lt_u
        select
        i32.store8
        local.get 5
        i32.const 1
        i32.add
        local.set 5
        br 0 (;@2;)
      end
      unreachable
    end
    local.get 0
    i32.const 80
    i32.add
    local.get 7
    local.get 2
    i32.load offset=4
    call $fn_985
    local.set 6
    local.get 0
    local.get 2
    i32.load offset=28
    local.tee 5
    i32.store offset=4
    local.get 5
    i32.const 1871928
    i32.ne
    if  ;; label = @1
      local.get 5
      local.get 5
      i32.load offset=4
      i32.const 1
      i32.add
      i32.store offset=4
    end
    local.get 0
    i32.const 80
    i32.add
    local.get 6
    local.get 7
    local.get 0
    i32.const 16
    i32.add
    local.tee 6
    local.get 0
    i32.const 12
    i32.add
    local.get 0
    i32.const 8
    i32.add
    local.get 0
    i32.const 4
    i32.add
    call $fn_2694
    block  ;; label = @1
      local.get 5
      i32.const 1871928
      i32.eq
      br_if 0 (;@1;)
      local.get 5
      local.get 5
      i32.load offset=4
      local.tee 7
      i32.const 1
      i32.sub
      i32.store offset=4
      local.get 7
      br_if 0 (;@1;)
      local.get 5
      local.get 5
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 1
    local.get 6
    local.get 0
    i32.load offset=12
    local.get 0
    i32.load offset=8
    local.get 2
    local.get 3
    call $fn_1396
    local.get 0
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 11143
  ;; Initial table slot: 9228
  (func $fn_11143 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    call $fn_5953)
  ;; Function 11144
  ;; Initial table slot: 9227
  (func $fn_11144 (type 97) (param i32 i32 i32 i32 i64) (result i32)
    (local i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 0
    global.set 0
    local.get 2
    i32.load offset=4
    local.tee 6
    i32.const 74
    i32.and
    local.tee 7
    i32.const 8
    i32.eq
    local.set 8
    local.get 0
    i32.const 80
    i32.add
    local.set 5
    block (result i64)  ;; label = @1
      block  ;; label = @2
        local.get 4
        i64.const 0
        i64.ge_s
        br_if 0 (;@2;)
        local.get 8
        br_if 0 (;@2;)
        local.get 4
        local.get 7
        i32.const 64
        i32.eq
        br_if 1 (;@1;)
        drop
        local.get 0
        i32.const 45
        i32.store8 offset=80
        local.get 5
        i32.const 1
        i32.or
        local.set 5
        i64.const 0
        local.get 4
        i64.sub
        br 1 (;@1;)
      end
      local.get 4
    end
    local.set 11
    i32.const 16
    i32.const 10
    local.get 8
    select
    local.set 10
    local.get 7
    i32.const 64
    i32.eq
    local.set 9
    block  ;; label = @1
      local.get 8
      br_if 0 (;@1;)
      local.get 9
      br_if 0 (;@1;)
      local.get 4
      i64.const 0
      i64.lt_s
      br_if 0 (;@1;)
      local.get 6
      i32.const 2048
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.const 43
      i32.store8
      local.get 5
      i32.const 1
      i32.add
      local.set 5
    end
    i32.const 8
    local.get 10
    local.get 9
    select
    local.set 8
    block  ;; label = @1
      local.get 4
      i64.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.const 512
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 7
      i32.const 64
      i32.eq
      if  ;; label = @2
        local.get 5
        i32.const 48
        i32.store8
        local.get 5
        i32.const 1
        i32.add
        local.set 5
        br 1 (;@1;)
      end
      local.get 7
      i32.const 8
      i32.ne
      br_if 0 (;@1;)
      local.get 5
      i32.const 48
      i32.store8
      local.get 5
      i32.const 88
      i32.const 120
      local.get 6
      i32.const 16384
      i32.and
      select
      i32.store8 offset=1
      local.get 5
      i32.const 2
      i32.add
      local.set 5
    end
    local.get 0
    i32.const 72
    i32.add
    local.get 5
    local.get 0
    i32.const 104
    i32.add
    local.get 11
    local.get 8
    call $fn_2692
    block  ;; label = @1
      local.get 6
      i32.const 16392
      i32.and
      i32.const 16392
      i32.eq
      if  ;; label = @2
        loop  ;; label = @3
          local.get 5
          local.get 0
          i32.load offset=72
          local.tee 6
          i32.eq
          br_if 2 (;@1;)
          local.get 5
          local.get 5
          i32.load8_u
          local.tee 6
          i32.const 32
          i32.sub
          local.get 6
          local.get 6
          i32.const 97
          i32.sub
          i32.const 255
          i32.and
          i32.const 6
          i32.lt_u
          select
          i32.store8
          local.get 5
          i32.const 1
          i32.add
          local.set 5
          br 0 (;@3;)
        end
        unreachable
      end
      local.get 0
      i32.load offset=72
      local.set 6
    end
    local.get 0
    i32.const 80
    i32.add
    local.get 6
    local.get 2
    i32.load offset=4
    call $fn_985
    local.set 7
    local.get 0
    local.get 2
    i32.load offset=28
    local.tee 5
    i32.store offset=4
    local.get 5
    i32.const 1871928
    i32.ne
    if  ;; label = @1
      local.get 5
      local.get 5
      i32.load offset=4
      i32.const 1
      i32.add
      i32.store offset=4
    end
    local.get 0
    i32.const 80
    i32.add
    local.get 7
    local.get 6
    local.get 0
    i32.const 16
    i32.add
    local.tee 6
    local.get 0
    i32.const 12
    i32.add
    local.get 0
    i32.const 8
    i32.add
    local.get 0
    i32.const 4
    i32.add
    call $fn_2694
    block  ;; label = @1
      local.get 5
      i32.const 1871928
      i32.eq
      br_if 0 (;@1;)
      local.get 5
      local.get 5
      i32.load offset=4
      local.tee 7
      i32.const 1
      i32.sub
      i32.store offset=4
      local.get 7
      br_if 0 (;@1;)
      local.get 5
      local.get 5
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 1
    local.get 6
    local.get 0
    i32.load offset=12
    local.get 0
    i32.load offset=8
    local.get 2
    local.get 3
    call $fn_1396
    local.get 0
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 11145
  ;; Initial table slot: 9226
  (func $fn_11145 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 0
    global.set 0
    local.get 2
    i32.load offset=4
    local.tee 6
    i32.const 74
    i32.and
    local.tee 8
    i32.const 8
    i32.eq
    local.set 7
    local.get 0
    i32.const 51
    i32.add
    local.set 5
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 4
        i32.const 0
        i32.ge_s
        br_if 0 (;@2;)
        local.get 7
        br_if 0 (;@2;)
        local.get 4
        local.get 8
        i32.const 64
        i32.eq
        br_if 1 (;@1;)
        drop
        local.get 0
        i32.const 45
        i32.store8 offset=51
        local.get 0
        i32.const 52
        i32.add
        local.set 5
        i32.const 0
        local.get 4
        i32.sub
        br 1 (;@1;)
      end
      local.get 4
    end
    local.set 10
    i32.const 16
    i32.const 10
    local.get 7
    select
    local.set 11
    local.get 8
    i32.const 64
    i32.eq
    local.set 9
    block  ;; label = @1
      local.get 7
      br_if 0 (;@1;)
      local.get 9
      br_if 0 (;@1;)
      local.get 4
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 6
      i32.const 2048
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.const 43
      i32.store8
      local.get 5
      i32.const 1
      i32.add
      local.set 5
    end
    i32.const 8
    local.get 11
    local.get 9
    select
    local.set 7
    block  ;; label = @1
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.const 512
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      i32.const 64
      i32.eq
      if  ;; label = @2
        local.get 5
        i32.const 48
        i32.store8
        local.get 5
        i32.const 1
        i32.add
        local.set 5
        br 1 (;@1;)
      end
      local.get 8
      i32.const 8
      i32.ne
      br_if 0 (;@1;)
      local.get 5
      i32.const 48
      i32.store8
      local.get 5
      i32.const 88
      i32.const 120
      local.get 6
      i32.const 16384
      i32.and
      select
      i32.store8 offset=1
      local.get 5
      i32.const 2
      i32.add
      local.set 5
    end
    local.get 0
    i32.const 40
    i32.add
    local.get 5
    local.get 0
    i32.const -64
    i32.sub
    local.get 10
    local.get 7
    call $fn_2695
    block  ;; label = @1
      local.get 6
      i32.const 16392
      i32.and
      i32.const 16392
      i32.eq
      if  ;; label = @2
        loop  ;; label = @3
          local.get 5
          local.get 0
          i32.load offset=40
          local.tee 4
          i32.eq
          br_if 2 (;@1;)
          local.get 5
          local.get 5
          i32.load8_u
          local.tee 4
          i32.const 32
          i32.sub
          local.get 4
          local.get 4
          i32.const 97
          i32.sub
          i32.const 255
          i32.and
          i32.const 6
          i32.lt_u
          select
          i32.store8
          local.get 5
          i32.const 1
          i32.add
          local.set 5
          br 0 (;@3;)
        end
        unreachable
      end
      local.get 0
      i32.load offset=40
      local.set 4
    end
    local.get 0
    i32.const 51
    i32.add
    local.get 4
    local.get 2
    i32.load offset=4
    call $fn_985
    local.set 6
    local.get 0
    local.get 2
    i32.load offset=28
    local.tee 5
    i32.store offset=4
    local.get 5
    i32.const 1871928
    i32.ne
    if  ;; label = @1
      local.get 5
      local.get 5
      i32.load offset=4
      i32.const 1
      i32.add
      i32.store offset=4
    end
    local.get 0
    i32.const 51
    i32.add
    local.get 6
    local.get 4
    local.get 0
    i32.const 16
    i32.add
    local.tee 4
    local.get 0
    i32.const 12
    i32.add
    local.get 0
    i32.const 8
    i32.add
    local.get 0
    i32.const 4
    i32.add
    call $fn_2694
    block  ;; label = @1
      local.get 5
      i32.const 1871928
      i32.eq
      br_if 0 (;@1;)
      local.get 5
      local.get 5
      i32.load offset=4
      local.tee 6
      i32.const 1
      i32.sub
      i32.store offset=4
      local.get 6
      br_if 0 (;@1;)
      local.get 5
      local.get 5
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 1
    local.get 4
    local.get 0
    i32.load offset=12
    local.get 0
    i32.load offset=8
    local.get 2
    local.get 3
    call $fn_1396
    local.get 0
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 11146
  ;; Initial table slot: 9225
  (func $fn_11146 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 1
    i32.store offset=12
    block  ;; label = @1
      local.get 2
      i32.load8_u offset=4
      i32.const 1
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        local.get 3
        local.get 4
        local.get 0
        i32.load
        i32.load offset=24
        call_indirect (type 10)
        local.set 2
        br 1 (;@1;)
      end
      local.get 5
      local.get 2
      i32.load offset=28
      local.tee 0
      i32.store
      local.get 0
      i32.const 1871928
      i32.ne
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load offset=4
        i32.const 1
        i32.add
        i32.store offset=4
      end
      local.get 5
      i32.const 1872168
      call $fn_350
      local.set 1
      block  ;; label = @2
        local.get 0
        i32.const 1871928
        i32.eq
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load offset=4
        local.tee 2
        i32.const 1
        i32.sub
        i32.store offset=4
        local.get 2
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 5
      local.get 1
      local.get 1
      i32.load
      i32.const 24
      i32.const 28
      local.get 4
      select
      i32.add
      i32.load
      call_indirect (type 2)
      local.get 5
      i32.load
      local.tee 4
      local.get 5
      local.get 5
      i32.load8_s offset=11
      local.tee 1
      i32.const 0
      i32.lt_s
      select
      local.set 2
      loop  ;; label = @2
        local.get 4
        local.get 5
        local.get 1
        i32.extend8_s
        i32.const 0
        i32.lt_s
        local.tee 0
        select
        local.get 5
        i32.load offset=4
        local.get 1
        i32.const 255
        i32.and
        local.get 0
        select
        i32.add
        local.get 2
        i32.eq
        if  ;; label = @3
          local.get 5
          i32.load offset=12
          local.set 2
          local.get 5
          call $fn_296
          drop
        else
          local.get 5
          i32.const 12
          i32.add
          local.get 2
          i32.load8_s
          call $fn_5976
          local.get 2
          i32.const 1
          i32.add
          local.set 2
          local.get 5
          i32.load
          local.set 4
          local.get 5
          i32.load8_u offset=11
          local.set 1
          br 1 (;@2;)
        end
      end
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 11147
  ;; Initial table slot: 9223
  (func $fn_11147 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 336
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    local.get 2
    i32.store offset=328
    local.get 0
    local.get 1
    i32.store offset=332
    local.get 0
    i32.const 0
    i32.store offset=216
    local.get 0
    i64.const 0
    i64.store offset=208
    local.get 0
    local.get 3
    i32.load offset=28
    local.tee 1
    i32.store offset=16
    local.get 1
    i32.const 1871928
    i32.ne
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.add
      i32.store offset=4
    end
    local.get 0
    i32.const 16
    i32.add
    local.tee 2
    i32.const 1872104
    call $fn_350
    local.tee 3
    i32.const 899536
    i32.const 899562
    local.get 0
    i32.const 224
    i32.add
    local.get 3
    i32.load
    i32.load offset=48
    call_indirect (type 8)
    drop
    block  ;; label = @1
      local.get 1
      i32.const 1871928
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load offset=4
      local.tee 3
      i32.const 1
      i32.sub
      i32.store offset=4
      local.get 3
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 0
    i32.const 0
    i32.store offset=200
    local.get 0
    i64.const 0
    i64.store offset=192
    local.get 0
    i32.const 192
    i32.add
    local.tee 1
    i32.const 10
    call $fn_346
    local.get 0
    local.get 0
    i32.load offset=192
    local.get 1
    local.get 0
    i32.load8_s offset=203
    i32.const 0
    i32.lt_s
    select
    local.tee 1
    i32.store offset=188
    local.get 0
    local.get 2
    i32.store offset=12
    local.get 0
    i32.const 0
    i32.store offset=8
    local.get 1
    local.set 2
    loop  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.const 332
        i32.add
        local.get 0
        i32.const 328
        i32.add
        call $fn_426
        i32.eqz
        if  ;; label = @3
          local.get 1
          local.get 2
          local.get 0
          i32.load offset=196
          local.get 0
          i32.load8_s offset=203
          local.tee 3
          local.get 3
          i32.const 0
          i32.lt_s
          select
          local.tee 3
          i32.add
          i32.eq
          if  ;; label = @4
            local.get 0
            i32.const 192
            i32.add
            local.tee 1
            local.get 3
            i32.const 1
            i32.shl
            call $fn_346
            local.get 1
            i32.const 10
            local.get 0
            i32.load offset=200
            i32.const 2147483647
            i32.and
            i32.const 1
            i32.sub
            local.get 0
            i32.load8_s offset=203
            i32.const 0
            i32.ge_s
            select
            call $fn_346
            local.get 0
            local.get 0
            i32.load offset=192
            local.get 1
            local.get 0
            i32.load8_s offset=203
            i32.const 0
            i32.lt_s
            select
            local.tee 2
            local.get 3
            i32.add
            i32.store offset=188
          end
          block (result i32)  ;; label = @4
            local.get 0
            i32.load offset=332
            local.tee 1
            i32.load offset=12
            local.tee 3
            local.get 1
            i32.load offset=16
            i32.eq
            if  ;; label = @5
              local.get 1
              local.get 1
              i32.load
              i32.load offset=36
              call_indirect (type 1)
              br 1 (;@4;)
            end
            local.get 3
            i32.load
          end
          i32.const 16
          local.get 2
          local.get 0
          i32.const 188
          i32.add
          local.get 0
          i32.const 8
          i32.add
          i32.const 0
          local.get 0
          i32.load offset=212
          local.get 0
          i32.load8_u offset=219
          local.get 0
          i32.const 16
          i32.add
          local.get 0
          i32.const 12
          i32.add
          local.get 0
          i32.const 224
          i32.add
          call $fn_1817
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=188
          local.set 1
        end
        local.get 0
        i32.const 192
        i32.add
        local.tee 3
        local.get 1
        local.get 2
        i32.sub
        call $fn_346
        local.get 0
        i32.load offset=192
        local.get 0
        i32.load8_s offset=203
        local.set 2
        call $fn_478
        local.set 6
        local.get 0
        local.get 5
        i32.store
        local.get 3
        local.get 2
        i32.const 0
        i32.lt_s
        select
        local.get 6
        local.get 0
        call $fn_5958
        i32.const 1
        i32.ne
        if  ;; label = @3
          local.get 4
          i32.const 4
          i32.store
        end
        local.get 0
        i32.const 332
        i32.add
        local.get 0
        i32.const 328
        i32.add
        call $fn_426
        if  ;; label = @3
          local.get 4
          local.get 4
          i32.load
          i32.const 2
          i32.or
          i32.store
        end
        local.get 0
        i32.load offset=332
        local.get 0
        i32.const 192
        i32.add
        call $fn_296
        drop
        local.get 0
        i32.const 208
        i32.add
        call $fn_296
        drop
        local.get 0
        i32.const 336
        i32.add
        global.set 0
        return
      end
      local.get 0
      i32.load offset=332
      call $fn_835
      drop
      local.get 0
      i32.load offset=188
      local.set 1
      br 0 (;@1;)
    end
    unreachable)
  ;; Function 11148
  ;; Initial table slot: 9222
  (func $fn_11148 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 368
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    local.get 1
    i32.store offset=364
    local.get 0
    local.get 2
    i32.store offset=360
    local.get 0
    i32.const 220
    i32.add
    local.get 3
    i32.load offset=28
    local.get 0
    i32.const 240
    i32.add
    local.get 0
    i32.const 236
    i32.add
    local.get 0
    i32.const 232
    i32.add
    call $fn_3636
    local.get 0
    i32.const 0
    i32.store offset=216
    local.get 0
    i64.const 0
    i64.store offset=208
    local.get 0
    i32.const 208
    i32.add
    local.tee 1
    i32.const 10
    call $fn_346
    local.get 0
    local.get 0
    i32.load offset=208
    local.get 1
    local.get 0
    i32.load8_s offset=219
    i32.const 0
    i32.lt_s
    select
    local.tee 1
    i32.store offset=204
    local.get 0
    local.get 0
    i32.const 32
    i32.add
    i32.store offset=28
    local.get 0
    i32.const 0
    i32.store offset=24
    local.get 0
    i32.const 1
    i32.store8 offset=23
    local.get 0
    i32.const 69
    i32.store8 offset=22
    local.get 0
    i32.load offset=232
    local.set 7
    local.get 0
    i32.load offset=236
    local.set 8
    i32.const 0
    local.set 2
    loop  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.const 364
            i32.add
            local.get 0
            i32.const 360
            i32.add
            call $fn_426
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=204
            local.get 1
            local.get 0
            i32.load offset=212
            local.get 0
            i32.load8_s offset=219
            local.tee 3
            local.get 3
            i32.const 0
            i32.lt_s
            select
            local.tee 3
            i32.add
            i32.eq
            if  ;; label = @5
              local.get 0
              i32.const 208
              i32.add
              local.tee 1
              local.get 3
              i32.const 1
              i32.shl
              call $fn_346
              local.get 1
              i32.const 10
              local.get 0
              i32.load offset=216
              i32.const 2147483647
              i32.and
              i32.const 1
              i32.sub
              local.get 0
              i32.load8_s offset=219
              i32.const 0
              i32.ge_s
              select
              call $fn_346
              local.get 0
              local.get 0
              i32.load offset=208
              local.get 1
              local.get 0
              i32.load8_s offset=219
              i32.const 0
              i32.lt_s
              select
              local.tee 1
              local.get 3
              i32.add
              i32.store offset=204
            end
            block (result i32)  ;; label = @5
              local.get 0
              i32.load offset=364
              local.tee 9
              local.tee 3
              i32.load offset=12
              local.tee 6
              local.get 3
              i32.load offset=16
              i32.eq
              if  ;; label = @6
                local.get 3
                local.get 3
                i32.load
                i32.load offset=36
                call_indirect (type 1)
                br 1 (;@5;)
              end
              local.get 6
              i32.load
            end
            local.get 0
            i32.const 23
            i32.add
            local.get 0
            i32.const 22
            i32.add
            local.get 1
            local.get 0
            i32.const 204
            i32.add
            local.get 8
            local.get 7
            local.get 0
            i32.const 220
            i32.add
            local.get 0
            i32.const 32
            i32.add
            local.get 0
            i32.const 28
            i32.add
            local.get 0
            i32.const 24
            i32.add
            local.get 0
            i32.const 240
            i32.add
            call $fn_3635
            br_if 0 (;@4;)
            local.get 2
            i32.const 1
            i32.and
            br_if 1 (;@3;)
            i32.const 0
            local.set 2
            local.get 0
            i32.load offset=204
            local.get 1
            i32.sub
            local.tee 6
            i32.const 0
            i32.le_s
            br_if 2 (;@2;)
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.load8_u
                local.tee 3
                i32.const 43
                i32.sub
                local.tee 10
                br_table 1 (;@5;) 0 (;@6;) 1 (;@5;) 0 (;@6;)
              end
              local.get 3
              i32.const 46
              i32.eq
              br_if 2 (;@3;)
              i32.const 1
              local.set 2
              local.get 3
              i32.const 48
              i32.sub
              i32.const 255
              i32.and
              i32.const 10
              i32.lt_u
              br_if 3 (;@2;)
              br 1 (;@4;)
            end
            local.get 6
            i32.const 1
            i32.eq
            br_if 2 (;@2;)
            block  ;; label = @5
              local.get 10
              br_table 0 (;@5;) 3 (;@2;) 0 (;@5;) 3 (;@2;)
            end
            local.get 1
            i32.load8_u offset=1
            local.tee 3
            i32.const 46
            i32.eq
            br_if 1 (;@3;)
            i32.const 1
            local.set 2
            local.get 3
            i32.const 48
            i32.sub
            i32.const 255
            i32.and
            i32.const 9
            i32.le_u
            br_if 2 (;@2;)
          end
          block  ;; label = @4
            local.get 0
            i32.load offset=224
            local.get 0
            i32.load8_s offset=231
            local.tee 2
            local.get 2
            i32.const 0
            i32.lt_s
            select
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load8_u offset=23
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=28
            local.tee 2
            local.get 0
            i32.const 32
            i32.add
            i32.sub
            i32.const 159
            i32.gt_s
            br_if 0 (;@4;)
            local.get 0
            local.get 2
            i32.const 4
            i32.add
            i32.store offset=28
            local.get 2
            local.get 0
            i32.load offset=24
            i32.store
          end
          local.get 0
          local.get 1
          local.get 0
          i32.load offset=204
          local.get 4
          call $fn_5959
          local.get 5
          local.get 0
          v128.load align=8
          v128.store align=8
          local.get 0
          i32.const 220
          i32.add
          local.get 0
          i32.const 32
          i32.add
          local.get 0
          i32.load offset=28
          local.get 4
          call $fn_736
          local.get 0
          i32.const 364
          i32.add
          local.get 0
          i32.const 360
          i32.add
          call $fn_426
          if  ;; label = @4
            local.get 4
            local.get 4
            i32.load
            i32.const 2
            i32.or
            i32.store
          end
          local.get 0
          i32.load offset=364
          local.get 0
          i32.const 208
          i32.add
          call $fn_296
          drop
          local.get 0
          i32.const 220
          i32.add
          call $fn_296
          drop
          local.get 0
          i32.const 368
          i32.add
          global.set 0
          return
        end
        i32.const 1
        local.set 2
      end
      local.get 9
      call $fn_835
      drop
      br 0 (;@1;)
    end
    unreachable)
  ;; Function 11149
  ;; Initial table slot: 9221
  (func $fn_11149 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 352
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    local.get 1
    i32.store offset=348
    local.get 0
    local.get 2
    i32.store offset=344
    local.get 0
    i32.const 204
    i32.add
    local.get 3
    i32.load offset=28
    local.get 0
    i32.const 224
    i32.add
    local.get 0
    i32.const 220
    i32.add
    local.get 0
    i32.const 216
    i32.add
    call $fn_3636
    local.get 0
    i32.const 0
    i32.store offset=200
    local.get 0
    i64.const 0
    i64.store offset=192
    local.get 0
    i32.const 192
    i32.add
    local.tee 1
    i32.const 10
    call $fn_346
    local.get 0
    local.get 0
    i32.load offset=192
    local.get 1
    local.get 0
    i32.load8_s offset=203
    i32.const 0
    i32.lt_s
    select
    local.tee 1
    i32.store offset=188
    local.get 0
    local.get 0
    i32.const 16
    i32.add
    i32.store offset=12
    local.get 0
    i32.const 0
    i32.store offset=8
    local.get 0
    i32.const 1
    i32.store8 offset=7
    local.get 0
    i32.const 69
    i32.store8 offset=6
    local.get 0
    i32.load offset=216
    local.set 7
    local.get 0
    i32.load offset=220
    local.set 8
    i32.const 0
    local.set 2
    loop  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.const 348
            i32.add
            local.get 0
            i32.const 344
            i32.add
            call $fn_426
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=188
            local.get 1
            local.get 0
            i32.load offset=196
            local.get 0
            i32.load8_s offset=203
            local.tee 3
            local.get 3
            i32.const 0
            i32.lt_s
            select
            local.tee 3
            i32.add
            i32.eq
            if  ;; label = @5
              local.get 0
              i32.const 192
              i32.add
              local.tee 1
              local.get 3
              i32.const 1
              i32.shl
              call $fn_346
              local.get 1
              i32.const 10
              local.get 0
              i32.load offset=200
              i32.const 2147483647
              i32.and
              i32.const 1
              i32.sub
              local.get 0
              i32.load8_s offset=203
              i32.const 0
              i32.ge_s
              select
              call $fn_346
              local.get 0
              local.get 0
              i32.load offset=192
              local.get 1
              local.get 0
              i32.load8_s offset=203
              i32.const 0
              i32.lt_s
              select
              local.tee 1
              local.get 3
              i32.add
              i32.store offset=188
            end
            block (result i32)  ;; label = @5
              local.get 0
              i32.load offset=348
              local.tee 9
              local.tee 3
              i32.load offset=12
              local.tee 6
              local.get 3
              i32.load offset=16
              i32.eq
              if  ;; label = @6
                local.get 3
                local.get 3
                i32.load
                i32.load offset=36
                call_indirect (type 1)
                br 1 (;@5;)
              end
              local.get 6
              i32.load
            end
            local.get 0
            i32.const 7
            i32.add
            local.get 0
            i32.const 6
            i32.add
            local.get 1
            local.get 0
            i32.const 188
            i32.add
            local.get 8
            local.get 7
            local.get 0
            i32.const 204
            i32.add
            local.get 0
            i32.const 16
            i32.add
            local.get 0
            i32.const 12
            i32.add
            local.get 0
            i32.const 8
            i32.add
            local.get 0
            i32.const 224
            i32.add
            call $fn_3635
            br_if 0 (;@4;)
            local.get 2
            i32.const 1
            i32.and
            br_if 1 (;@3;)
            i32.const 0
            local.set 2
            local.get 0
            i32.load offset=188
            local.get 1
            i32.sub
            local.tee 6
            i32.const 0
            i32.le_s
            br_if 2 (;@2;)
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.load8_u
                local.tee 3
                i32.const 43
                i32.sub
                local.tee 10
                br_table 1 (;@5;) 0 (;@6;) 1 (;@5;) 0 (;@6;)
              end
              local.get 3
              i32.const 46
              i32.eq
              br_if 2 (;@3;)
              i32.const 1
              local.set 2
              local.get 3
              i32.const 48
              i32.sub
              i32.const 255
              i32.and
              i32.const 10
              i32.lt_u
              br_if 3 (;@2;)
              br 1 (;@4;)
            end
            local.get 6
            i32.const 1
            i32.eq
            br_if 2 (;@2;)
            block  ;; label = @5
              local.get 10
              br_table 0 (;@5;) 3 (;@2;) 0 (;@5;) 3 (;@2;)
            end
            local.get 1
            i32.load8_u offset=1
            local.tee 3
            i32.const 46
            i32.eq
            br_if 1 (;@3;)
            i32.const 1
            local.set 2
            local.get 3
            i32.const 48
            i32.sub
            i32.const 255
            i32.and
            i32.const 9
            i32.le_u
            br_if 2 (;@2;)
          end
          block  ;; label = @4
            local.get 0
            i32.load offset=208
            local.get 0
            i32.load8_s offset=215
            local.tee 2
            local.get 2
            i32.const 0
            i32.lt_s
            select
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load8_u offset=7
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=12
            local.tee 2
            local.get 0
            i32.const 16
            i32.add
            i32.sub
            i32.const 159
            i32.gt_s
            br_if 0 (;@4;)
            local.get 0
            local.get 2
            i32.const 4
            i32.add
            i32.store offset=12
            local.get 2
            local.get 0
            i32.load offset=8
            i32.store
          end
          local.get 5
          local.get 1
          local.get 0
          i32.load offset=188
          local.get 4
          call $fn_5960
          f64.store
          local.get 0
          i32.const 204
          i32.add
          local.get 0
          i32.const 16
          i32.add
          local.get 0
          i32.load offset=12
          local.get 4
          call $fn_736
          local.get 0
          i32.const 348
          i32.add
          local.get 0
          i32.const 344
          i32.add
          call $fn_426
          if  ;; label = @4
            local.get 4
            local.get 4
            i32.load
            i32.const 2
            i32.or
            i32.store
          end
          local.get 0
          i32.load offset=348
          local.get 0
          i32.const 192
          i32.add
          call $fn_296
          drop
          local.get 0
          i32.const 204
          i32.add
          call $fn_296
          drop
          local.get 0
          i32.const 352
          i32.add
          global.set 0
          return
        end
        i32.const 1
        local.set 2
      end
      local.get 9
      call $fn_835
      drop
      br 0 (;@1;)
    end
    unreachable)
  ;; Function 11150
  ;; Initial table slot: 9220
  (func $fn_11150 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 352
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    local.get 1
    i32.store offset=348
    local.get 0
    local.get 2
    i32.store offset=344
    local.get 0
    i32.const 204
    i32.add
    local.get 3
    i32.load offset=28
    local.get 0
    i32.const 224
    i32.add
    local.get 0
    i32.const 220
    i32.add
    local.get 0
    i32.const 216
    i32.add
    call $fn_3636
    local.get 0
    i32.const 0
    i32.store offset=200
    local.get 0
    i64.const 0
    i64.store offset=192
    local.get 0
    i32.const 192
    i32.add
    local.tee 1
    i32.const 10
    call $fn_346
    local.get 0
    local.get 0
    i32.load offset=192
    local.get 1
    local.get 0
    i32.load8_s offset=203
    i32.const 0
    i32.lt_s
    select
    local.tee 1
    i32.store offset=188
    local.get 0
    local.get 0
    i32.const 16
    i32.add
    i32.store offset=12
    local.get 0
    i32.const 0
    i32.store offset=8
    local.get 0
    i32.const 1
    i32.store8 offset=7
    local.get 0
    i32.const 69
    i32.store8 offset=6
    local.get 0
    i32.load offset=216
    local.set 7
    local.get 0
    i32.load offset=220
    local.set 8
    i32.const 0
    local.set 2
    loop  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.const 348
            i32.add
            local.get 0
            i32.const 344
            i32.add
            call $fn_426
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=188
            local.get 1
            local.get 0
            i32.load offset=196
            local.get 0
            i32.load8_s offset=203
            local.tee 3
            local.get 3
            i32.const 0
            i32.lt_s
            select
            local.tee 3
            i32.add
            i32.eq
            if  ;; label = @5
              local.get 0
              i32.const 192
              i32.add
              local.tee 1
              local.get 3
              i32.const 1
              i32.shl
              call $fn_346
              local.get 1
              i32.const 10
              local.get 0
              i32.load offset=200
              i32.const 2147483647
              i32.and
              i32.const 1
              i32.sub
              local.get 0
              i32.load8_s offset=203
              i32.const 0
              i32.ge_s
              select
              call $fn_346
              local.get 0
              local.get 0
              i32.load offset=192
              local.get 1
              local.get 0
              i32.load8_s offset=203
              i32.const 0
              i32.lt_s
              select
              local.tee 1
              local.get 3
              i32.add
              i32.store offset=188
            end
            block (result i32)  ;; label = @5
              local.get 0
              i32.load offset=348
              local.tee 9
              local.tee 3
              i32.load offset=12
              local.tee 6
              local.get 3
              i32.load offset=16
              i32.eq
              if  ;; label = @6
                local.get 3
                local.get 3
                i32.load
                i32.load offset=36
                call_indirect (type 1)
                br 1 (;@5;)
              end
              local.get 6
              i32.load
            end
            local.get 0
            i32.const 7
            i32.add
            local.get 0
            i32.const 6
            i32.add
            local.get 1
            local.get 0
            i32.const 188
            i32.add
            local.get 8
            local.get 7
            local.get 0
            i32.const 204
            i32.add
            local.get 0
            i32.const 16
            i32.add
            local.get 0
            i32.const 12
            i32.add
            local.get 0
            i32.const 8
            i32.add
            local.get 0
            i32.const 224
            i32.add
            call $fn_3635
            br_if 0 (;@4;)
            local.get 2
            i32.const 1
            i32.and
            br_if 1 (;@3;)
            i32.const 0
            local.set 2
            local.get 0
            i32.load offset=188
            local.get 1
            i32.sub
            local.tee 6
            i32.const 0
            i32.le_s
            br_if 2 (;@2;)
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.load8_u
                local.tee 3
                i32.const 43
                i32.sub
                local.tee 10
                br_table 1 (;@5;) 0 (;@6;) 1 (;@5;) 0 (;@6;)
              end
              local.get 3
              i32.const 46
              i32.eq
              br_if 2 (;@3;)
              i32.const 1
              local.set 2
              local.get 3
              i32.const 48
              i32.sub
              i32.const 255
              i32.and
              i32.const 10
              i32.lt_u
              br_if 3 (;@2;)
              br 1 (;@4;)
            end
            local.get 6
            i32.const 1
            i32.eq
            br_if 2 (;@2;)
            block  ;; label = @5
              local.get 10
              br_table 0 (;@5;) 3 (;@2;) 0 (;@5;) 3 (;@2;)
            end
            local.get 1
            i32.load8_u offset=1
            local.tee 3
            i32.const 46
            i32.eq
            br_if 1 (;@3;)
            i32.const 1
            local.set 2
            local.get 3
            i32.const 48
            i32.sub
            i32.const 255
            i32.and
            i32.const 9
            i32.le_u
            br_if 2 (;@2;)
          end
          block  ;; label = @4
            local.get 0
            i32.load offset=208
            local.get 0
            i32.load8_s offset=215
            local.tee 2
            local.get 2
            i32.const 0
            i32.lt_s
            select
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load8_u offset=7
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=12
            local.tee 2
            local.get 0
            i32.const 16
            i32.add
            i32.sub
            i32.const 159
            i32.gt_s
            br_if 0 (;@4;)
            local.get 0
            local.get 2
            i32.const 4
            i32.add
            i32.store offset=12
            local.get 2
            local.get 0
            i32.load offset=8
            i32.store
          end
          local.get 5
          local.get 1
          local.get 0
          i32.load offset=188
          local.get 4
          call $fn_5962
          f32.store
          local.get 0
          i32.const 204
          i32.add
          local.get 0
          i32.const 16
          i32.add
          local.get 0
          i32.load offset=12
          local.get 4
          call $fn_736
          local.get 0
          i32.const 348
          i32.add
          local.get 0
          i32.const 344
          i32.add
          call $fn_426
          if  ;; label = @4
            local.get 4
            local.get 4
            i32.load
            i32.const 2
            i32.or
            i32.store
          end
          local.get 0
          i32.load offset=348
          local.get 0
          i32.const 192
          i32.add
          call $fn_296
          drop
          local.get 0
          i32.const 204
          i32.add
          call $fn_296
          drop
          local.get 0
          i32.const 352
          i32.add
          global.set 0
          return
        end
        i32.const 1
        local.set 2
      end
      local.get 9
      call $fn_835
      drop
      br 0 (;@1;)
    end
    unreachable)
  ;; Function 11151
  ;; Initial table slot: 9219
  (func $fn_11151 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 336
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    local.get 1
    i32.store offset=332
    local.get 0
    local.get 2
    i32.store offset=328
    local.get 3
    i32.load offset=4
    call $fn_1147
    local.set 2
    local.get 3
    i32.load offset=28
    local.get 0
    i32.const 208
    i32.add
    call $fn_2140
    local.set 6
    local.get 0
    i32.const 196
    i32.add
    local.get 3
    i32.load offset=28
    local.get 0
    i32.const 324
    i32.add
    call $fn_2139
    local.get 0
    i32.const 0
    i32.store offset=192
    local.get 0
    i64.const 0
    i64.store offset=184
    local.get 0
    i32.const 184
    i32.add
    local.tee 1
    i32.const 10
    call $fn_346
    local.get 0
    local.get 0
    i32.load offset=184
    local.get 1
    local.get 0
    i32.load8_s offset=195
    i32.const 0
    i32.lt_s
    select
    local.tee 3
    i32.store offset=180
    local.get 0
    local.get 0
    i32.const 16
    i32.add
    i32.store offset=12
    local.get 0
    i32.const 0
    i32.store offset=8
    loop  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.const 332
        i32.add
        local.get 0
        i32.const 328
        i32.add
        call $fn_426
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=180
        local.get 3
        local.get 0
        i32.load offset=188
        local.get 0
        i32.load8_s offset=195
        local.tee 1
        local.get 1
        i32.const 0
        i32.lt_s
        select
        local.tee 1
        i32.add
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.const 184
          i32.add
          local.tee 3
          local.get 1
          i32.const 1
          i32.shl
          call $fn_346
          local.get 3
          i32.const 10
          local.get 0
          i32.load offset=192
          i32.const 2147483647
          i32.and
          i32.const 1
          i32.sub
          local.get 0
          i32.load8_s offset=195
          i32.const 0
          i32.ge_s
          select
          call $fn_346
          local.get 0
          local.get 0
          i32.load offset=184
          local.get 3
          local.get 0
          i32.load8_s offset=195
          i32.const 0
          i32.lt_s
          select
          local.tee 3
          local.get 1
          i32.add
          i32.store offset=180
        end
        block (result i32)  ;; label = @3
          local.get 0
          i32.load offset=332
          local.tee 1
          i32.load offset=12
          local.tee 7
          local.get 1
          i32.load offset=16
          i32.eq
          if  ;; label = @4
            local.get 1
            local.get 1
            i32.load
            i32.load offset=36
            call_indirect (type 1)
            br 1 (;@3;)
          end
          local.get 7
          i32.load
        end
        local.get 2
        local.get 3
        local.get 0
        i32.const 180
        i32.add
        local.get 0
        i32.const 8
        i32.add
        local.get 0
        i32.load offset=324
        local.get 0
        i32.load offset=200
        local.get 0
        i32.load8_u offset=207
        local.get 0
        i32.const 16
        i32.add
        local.get 0
        i32.const 12
        i32.add
        local.get 6
        call $fn_1817
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=332
        call $fn_835
        drop
        br 1 (;@1;)
      end
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=200
      local.get 0
      i32.load8_s offset=207
      local.tee 1
      local.get 1
      i32.const 0
      i32.lt_s
      select
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.tee 1
      local.get 0
      i32.const 16
      i32.add
      i32.sub
      i32.const 159
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.const 4
      i32.add
      i32.store offset=12
      local.get 1
      local.get 0
      i32.load offset=8
      i32.store
    end
    local.get 5
    local.get 3
    local.get 0
    i32.load offset=180
    local.get 4
    local.get 2
    call $fn_5963
    i64.store
    local.get 0
    i32.const 196
    i32.add
    local.get 0
    i32.const 16
    i32.add
    local.get 0
    i32.load offset=12
    local.get 4
    call $fn_736
    local.get 0
    i32.const 332
    i32.add
    local.get 0
    i32.const 328
    i32.add
    call $fn_426
    if  ;; label = @1
      local.get 4
      local.get 4
      i32.load
      i32.const 2
      i32.or
      i32.store
    end
    local.get 0
    i32.load offset=332
    local.get 0
    i32.const 184
    i32.add
    call $fn_296
    drop
    local.get 0
    i32.const 196
    i32.add
    call $fn_296
    drop
    local.get 0
    i32.const 336
    i32.add
    global.set 0)
  ;; Function 11152
  ;; Initial table slot: 9216
  (func $fn_11152 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 336
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    local.get 1
    i32.store offset=332
    local.get 0
    local.get 2
    i32.store offset=328
    local.get 3
    i32.load offset=4
    call $fn_1147
    local.set 2
    local.get 3
    i32.load offset=28
    local.get 0
    i32.const 208
    i32.add
    call $fn_2140
    local.set 6
    local.get 0
    i32.const 196
    i32.add
    local.get 3
    i32.load offset=28
    local.get 0
    i32.const 324
    i32.add
    call $fn_2139
    local.get 0
    i32.const 0
    i32.store offset=192
    local.get 0
    i64.const 0
    i64.store offset=184
    local.get 0
    i32.const 184
    i32.add
    local.tee 1
    i32.const 10
    call $fn_346
    local.get 0
    local.get 0
    i32.load offset=184
    local.get 1
    local.get 0
    i32.load8_s offset=195
    i32.const 0
    i32.lt_s
    select
    local.tee 3
    i32.store offset=180
    local.get 0
    local.get 0
    i32.const 16
    i32.add
    i32.store offset=12
    local.get 0
    i32.const 0
    i32.store offset=8
    loop  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.const 332
        i32.add
        local.get 0
        i32.const 328
        i32.add
        call $fn_426
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=180
        local.get 3
        local.get 0
        i32.load offset=188
        local.get 0
        i32.load8_s offset=195
        local.tee 1
        local.get 1
        i32.const 0
        i32.lt_s
        select
        local.tee 1
        i32.add
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.const 184
          i32.add
          local.tee 3
          local.get 1
          i32.const 1
          i32.shl
          call $fn_346
          local.get 3
          i32.const 10
          local.get 0
          i32.load offset=192
          i32.const 2147483647
          i32.and
          i32.const 1
          i32.sub
          local.get 0
          i32.load8_s offset=195
          i32.const 0
          i32.ge_s
          select
          call $fn_346
          local.get 0
          local.get 0
          i32.load offset=184
          local.get 3
          local.get 0
          i32.load8_s offset=195
          i32.const 0
          i32.lt_s
          select
          local.tee 3
          local.get 1
          i32.add
          i32.store offset=180
        end
        block (result i32)  ;; label = @3
          local.get 0
          i32.load offset=332
          local.tee 1
          i32.load offset=12
          local.tee 7
          local.get 1
          i32.load offset=16
          i32.eq
          if  ;; label = @4
            local.get 1
            local.get 1
            i32.load
            i32.load offset=36
            call_indirect (type 1)
            br 1 (;@3;)
          end
          local.get 7
          i32.load
        end
        local.get 2
        local.get 3
        local.get 0
        i32.const 180
        i32.add
        local.get 0
        i32.const 8
        i32.add
        local.get 0
        i32.load offset=324
        local.get 0
        i32.load offset=200
        local.get 0
        i32.load8_u offset=207
        local.get 0
        i32.const 16
        i32.add
        local.get 0
        i32.const 12
        i32.add
        local.get 6
        call $fn_1817
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=332
        call $fn_835
        drop
        br 1 (;@1;)
      end
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=200
      local.get 0
      i32.load8_s offset=207
      local.tee 1
      local.get 1
      i32.const 0
      i32.lt_s
      select
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.tee 1
      local.get 0
      i32.const 16
      i32.add
      i32.sub
      i32.const 159
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.const 4
      i32.add
      i32.store offset=12
      local.get 1
      local.get 0
      i32.load offset=8
      i32.store
    end
    local.get 5
    local.get 3
    local.get 0
    i32.load offset=180
    local.get 4
    local.get 2
    call $fn_5966
    i32.store16
    local.get 0
    i32.const 196
    i32.add
    local.get 0
    i32.const 16
    i32.add
    local.get 0
    i32.load offset=12
    local.get 4
    call $fn_736
    local.get 0
    i32.const 332
    i32.add
    local.get 0
    i32.const 328
    i32.add
    call $fn_426
    if  ;; label = @1
      local.get 4
      local.get 4
      i32.load
      i32.const 2
      i32.or
      i32.store
    end
    local.get 0
    i32.load offset=332
    local.get 0
    i32.const 184
    i32.add
    call $fn_296
    drop
    local.get 0
    i32.const 196
    i32.add
    call $fn_296
    drop
    local.get 0
    i32.const 336
    i32.add
    global.set 0)
  ;; Function 11153
  ;; Initial table slot: 9215
  (func $fn_11153 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 336
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    local.get 1
    i32.store offset=332
    local.get 0
    local.get 2
    i32.store offset=328
    local.get 3
    i32.load offset=4
    call $fn_1147
    local.set 2
    local.get 3
    i32.load offset=28
    local.get 0
    i32.const 208
    i32.add
    call $fn_2140
    local.set 6
    local.get 0
    i32.const 196
    i32.add
    local.get 3
    i32.load offset=28
    local.get 0
    i32.const 324
    i32.add
    call $fn_2139
    local.get 0
    i32.const 0
    i32.store offset=192
    local.get 0
    i64.const 0
    i64.store offset=184
    local.get 0
    i32.const 184
    i32.add
    local.tee 1
    i32.const 10
    call $fn_346
    local.get 0
    local.get 0
    i32.load offset=184
    local.get 1
    local.get 0
    i32.load8_s offset=195
    i32.const 0
    i32.lt_s
    select
    local.tee 3
    i32.store offset=180
    local.get 0
    local.get 0
    i32.const 16
    i32.add
    i32.store offset=12
    local.get 0
    i32.const 0
    i32.store offset=8
    loop  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.const 332
        i32.add
        local.get 0
        i32.const 328
        i32.add
        call $fn_426
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=180
        local.get 3
        local.get 0
        i32.load offset=188
        local.get 0
        i32.load8_s offset=195
        local.tee 1
        local.get 1
        i32.const 0
        i32.lt_s
        select
        local.tee 1
        i32.add
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.const 184
          i32.add
          local.tee 3
          local.get 1
          i32.const 1
          i32.shl
          call $fn_346
          local.get 3
          i32.const 10
          local.get 0
          i32.load offset=192
          i32.const 2147483647
          i32.and
          i32.const 1
          i32.sub
          local.get 0
          i32.load8_s offset=195
          i32.const 0
          i32.ge_s
          select
          call $fn_346
          local.get 0
          local.get 0
          i32.load offset=184
          local.get 3
          local.get 0
          i32.load8_s offset=195
          i32.const 0
          i32.lt_s
          select
          local.tee 3
          local.get 1
          i32.add
          i32.store offset=180
        end
        block (result i32)  ;; label = @3
          local.get 0
          i32.load offset=332
          local.tee 1
          i32.load offset=12
          local.tee 7
          local.get 1
          i32.load offset=16
          i32.eq
          if  ;; label = @4
            local.get 1
            local.get 1
            i32.load
            i32.load offset=36
            call_indirect (type 1)
            br 1 (;@3;)
          end
          local.get 7
          i32.load
        end
        local.get 2
        local.get 3
        local.get 0
        i32.const 180
        i32.add
        local.get 0
        i32.const 8
        i32.add
        local.get 0
        i32.load offset=324
        local.get 0
        i32.load offset=200
        local.get 0
        i32.load8_u offset=207
        local.get 0
        i32.const 16
        i32.add
        local.get 0
        i32.const 12
        i32.add
        local.get 6
        call $fn_1817
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=332
        call $fn_835
        drop
        br 1 (;@1;)
      end
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=200
      local.get 0
      i32.load8_s offset=207
      local.tee 1
      local.get 1
      i32.const 0
      i32.lt_s
      select
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.tee 1
      local.get 0
      i32.const 16
      i32.add
      i32.sub
      i32.const 159
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.const 4
      i32.add
      i32.store offset=12
      local.get 1
      local.get 0
      i32.load offset=8
      i32.store
    end
    local.get 5
    local.get 3
    local.get 0
    i32.load offset=180
    local.get 4
    local.get 2
    call $fn_5967
    i64.store
    local.get 0
    i32.const 196
    i32.add
    local.get 0
    i32.const 16
    i32.add
    local.get 0
    i32.load offset=12
    local.get 4
    call $fn_736
    local.get 0
    i32.const 332
    i32.add
    local.get 0
    i32.const 328
    i32.add
    call $fn_426
    if  ;; label = @1
      local.get 4
      local.get 4
      i32.load
      i32.const 2
      i32.or
      i32.store
    end
    local.get 0
    i32.load offset=332
    local.get 0
    i32.const 184
    i32.add
    call $fn_296
    drop
    local.get 0
    i32.const 196
    i32.add
    call $fn_296
    drop
    local.get 0
    i32.const 336
    i32.add
    global.set 0)
  ;; Function 11154
  ;; Initial table slot: 9214
  (func $fn_11154 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 336
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    local.get 1
    i32.store offset=332
    local.get 0
    local.get 2
    i32.store offset=328
    local.get 3
    i32.load offset=4
    call $fn_1147
    local.set 2
    local.get 3
    i32.load offset=28
    local.get 0
    i32.const 208
    i32.add
    call $fn_2140
    local.set 6
    local.get 0
    i32.const 196
    i32.add
    local.get 3
    i32.load offset=28
    local.get 0
    i32.const 324
    i32.add
    call $fn_2139
    local.get 0
    i32.const 0
    i32.store offset=192
    local.get 0
    i64.const 0
    i64.store offset=184
    local.get 0
    i32.const 184
    i32.add
    local.tee 1
    i32.const 10
    call $fn_346
    local.get 0
    local.get 0
    i32.load offset=184
    local.get 1
    local.get 0
    i32.load8_s offset=195
    i32.const 0
    i32.lt_s
    select
    local.tee 3
    i32.store offset=180
    local.get 0
    local.get 0
    i32.const 16
    i32.add
    i32.store offset=12
    local.get 0
    i32.const 0
    i32.store offset=8
    loop  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.const 332
        i32.add
        local.get 0
        i32.const 328
        i32.add
        call $fn_426
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=180
        local.get 3
        local.get 0
        i32.load offset=188
        local.get 0
        i32.load8_s offset=195
        local.tee 1
        local.get 1
        i32.const 0
        i32.lt_s
        select
        local.tee 1
        i32.add
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.const 184
          i32.add
          local.tee 3
          local.get 1
          i32.const 1
          i32.shl
          call $fn_346
          local.get 3
          i32.const 10
          local.get 0
          i32.load offset=192
          i32.const 2147483647
          i32.and
          i32.const 1
          i32.sub
          local.get 0
          i32.load8_s offset=195
          i32.const 0
          i32.ge_s
          select
          call $fn_346
          local.get 0
          local.get 0
          i32.load offset=184
          local.get 3
          local.get 0
          i32.load8_s offset=195
          i32.const 0
          i32.lt_s
          select
          local.tee 3
          local.get 1
          i32.add
          i32.store offset=180
        end
        block (result i32)  ;; label = @3
          local.get 0
          i32.load offset=332
          local.tee 1
          i32.load offset=12
          local.tee 7
          local.get 1
          i32.load offset=16
          i32.eq
          if  ;; label = @4
            local.get 1
            local.get 1
            i32.load
            i32.load offset=36
            call_indirect (type 1)
            br 1 (;@3;)
          end
          local.get 7
          i32.load
        end
        local.get 2
        local.get 3
        local.get 0
        i32.const 180
        i32.add
        local.get 0
        i32.const 8
        i32.add
        local.get 0
        i32.load offset=324
        local.get 0
        i32.load offset=200
        local.get 0
        i32.load8_u offset=207
        local.get 0
        i32.const 16
        i32.add
        local.get 0
        i32.const 12
        i32.add
        local.get 6
        call $fn_1817
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=332
        call $fn_835
        drop
        br 1 (;@1;)
      end
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=200
      local.get 0
      i32.load8_s offset=207
      local.tee 1
      local.get 1
      i32.const 0
      i32.lt_s
      select
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.tee 1
      local.get 0
      i32.const 16
      i32.add
      i32.sub
      i32.const 159
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.const 4
      i32.add
      i32.store offset=12
      local.get 1
      local.get 0
      i32.load offset=8
      i32.store
    end
    local.get 5
    local.get 3
    local.get 0
    i32.load offset=180
    local.get 4
    local.get 2
    call $fn_5968
    i32.store
    local.get 0
    i32.const 196
    i32.add
    local.get 0
    i32.const 16
    i32.add
    local.get 0
    i32.load offset=12
    local.get 4
    call $fn_736
    local.get 0
    i32.const 332
    i32.add
    local.get 0
    i32.const 328
    i32.add
    call $fn_426
    if  ;; label = @1
      local.get 4
      local.get 4
      i32.load
      i32.const 2
      i32.or
      i32.store
    end
    local.get 0
    i32.load offset=332
    local.get 0
    i32.const 184
    i32.add
    call $fn_296
    drop
    local.get 0
    i32.const 196
    i32.add
    call $fn_296
    drop
    local.get 0
    i32.const 336
    i32.add
    global.set 0)
  ;; Function 11155
  ;; Initial table slot: 9213
  (func $fn_11155 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    local.get 1
    i32.store offset=28
    block  ;; label = @1
      local.get 3
      i32.load8_u offset=4
      i32.const 1
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 6
        i32.const -1
        i32.store
        local.get 0
        local.get 1
        local.get 2
        local.get 3
        local.get 4
        local.get 6
        local.get 0
        i32.load
        i32.load offset=16
        call_indirect (type 12)
        local.set 1
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 6
              i32.load
              br_table 0 (;@5;) 1 (;@4;) 2 (;@3;)
            end
            local.get 5
            i32.const 0
            i32.store8
            br 3 (;@1;)
          end
          local.get 5
          i32.const 1
          i32.store8
          br 2 (;@1;)
        end
        local.get 5
        i32.const 1
        i32.store8
        local.get 4
        i32.const 4
        i32.store
        br 1 (;@1;)
      end
      local.get 6
      local.get 3
      i32.load offset=28
      local.tee 0
      i32.store
      local.get 0
      i32.const 1871928
      i32.ne
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load offset=4
        i32.const 1
        i32.add
        i32.store offset=4
      end
      local.get 6
      i32.const 1872104
      call $fn_350
      local.set 7
      block  ;; label = @2
        local.get 0
        i32.const 1871928
        i32.eq
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load offset=4
        local.tee 1
        i32.const 1
        i32.sub
        i32.store offset=4
        local.get 1
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 6
      local.get 3
      i32.load offset=28
      local.tee 0
      i32.store
      local.get 0
      i32.const 1871928
      i32.ne
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load offset=4
        i32.const 1
        i32.add
        i32.store offset=4
      end
      local.get 6
      i32.const 1872176
      call $fn_350
      local.set 1
      block  ;; label = @2
        local.get 0
        i32.const 1871928
        i32.eq
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load offset=4
        local.tee 3
        i32.const 1
        i32.sub
        i32.store offset=4
        local.get 3
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 6
      local.get 1
      local.get 1
      i32.load
      i32.load offset=24
      call_indirect (type 2)
      local.get 6
      i32.const 12
      i32.or
      local.get 1
      local.get 1
      i32.load
      i32.load offset=28
      call_indirect (type 2)
      local.get 5
      local.get 6
      i32.const 28
      i32.add
      local.get 2
      local.get 6
      local.get 6
      i32.const 24
      i32.add
      local.tee 3
      local.get 7
      local.get 4
      i32.const 1
      call $fn_2697
      local.get 6
      i32.eq
      i32.store8
      local.get 6
      i32.load offset=28
      local.set 1
      loop  ;; label = @2
        local.get 3
        i32.const 12
        i32.sub
        call $fn_296
        local.tee 3
        local.get 6
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 6
    i32.const 32
    i32.add
    global.set 0
    local.get 1)
  ;; Function 11156
  ;; Initial table slot: 9211
  (func $fn_11156 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 272
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    local.get 2
    i32.store offset=264
    local.get 0
    local.get 1
    i32.store offset=268
    local.get 0
    i32.const 0
    i32.store offset=216
    local.get 0
    i64.const 0
    i64.store offset=208
    local.get 0
    local.get 3
    i32.load offset=28
    local.tee 1
    i32.store offset=16
    local.get 1
    i32.const 1871928
    i32.ne
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.add
      i32.store offset=4
    end
    local.get 0
    i32.const 16
    i32.add
    local.tee 2
    i32.const 1872112
    call $fn_350
    local.tee 3
    i32.const 899536
    i32.const 899562
    local.get 0
    i32.const 224
    i32.add
    local.get 3
    i32.load
    i32.load offset=32
    call_indirect (type 8)
    drop
    block  ;; label = @1
      local.get 1
      i32.const 1871928
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load offset=4
      local.tee 3
      i32.const 1
      i32.sub
      i32.store offset=4
      local.get 3
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 0
    i32.const 0
    i32.store offset=200
    local.get 0
    i64.const 0
    i64.store offset=192
    local.get 0
    i32.const 192
    i32.add
    local.tee 1
    i32.const 10
    call $fn_346
    local.get 0
    local.get 0
    i32.load offset=192
    local.get 1
    local.get 0
    i32.load8_s offset=203
    i32.const 0
    i32.lt_s
    select
    local.tee 1
    i32.store offset=188
    local.get 0
    local.get 2
    i32.store offset=12
    local.get 0
    i32.const 0
    i32.store offset=8
    local.get 1
    local.set 2
    loop  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.const 268
        i32.add
        local.get 0
        i32.const 264
        i32.add
        call $fn_411
        i32.eqz
        if  ;; label = @3
          local.get 1
          local.get 2
          local.get 0
          i32.load offset=196
          local.get 0
          i32.load8_s offset=203
          local.tee 3
          local.get 3
          i32.const 0
          i32.lt_s
          select
          local.tee 3
          i32.add
          i32.eq
          if  ;; label = @4
            local.get 0
            i32.const 192
            i32.add
            local.tee 1
            local.get 3
            i32.const 1
            i32.shl
            call $fn_346
            local.get 1
            i32.const 10
            local.get 0
            i32.load offset=200
            i32.const 2147483647
            i32.and
            i32.const 1
            i32.sub
            local.get 0
            i32.load8_s offset=203
            i32.const 0
            i32.ge_s
            select
            call $fn_346
            local.get 0
            local.get 0
            i32.load offset=192
            local.get 1
            local.get 0
            i32.load8_s offset=203
            i32.const 0
            i32.lt_s
            select
            local.tee 2
            local.get 3
            i32.add
            i32.store offset=188
          end
          block (result i32)  ;; label = @4
            local.get 0
            i32.load offset=268
            local.tee 1
            i32.load offset=12
            local.tee 3
            local.get 1
            i32.load offset=16
            i32.eq
            if  ;; label = @5
              local.get 1
              local.get 1
              i32.load
              i32.load offset=36
              call_indirect (type 1)
              br 1 (;@4;)
            end
            local.get 3
            i32.load8_u
          end
          i32.extend8_s
          i32.const 16
          local.get 2
          local.get 0
          i32.const 188
          i32.add
          local.get 0
          i32.const 8
          i32.add
          i32.const 0
          local.get 0
          i32.load offset=212
          local.get 0
          i32.load8_u offset=219
          local.get 0
          i32.const 16
          i32.add
          local.get 0
          i32.const 12
          i32.add
          local.get 0
          i32.const 224
          i32.add
          call $fn_1818
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=188
          local.set 1
        end
        local.get 0
        i32.const 192
        i32.add
        local.tee 3
        local.get 1
        local.get 2
        i32.sub
        call $fn_346
        local.get 0
        i32.load offset=192
        local.get 0
        i32.load8_s offset=203
        local.set 2
        call $fn_478
        local.set 6
        local.get 0
        local.get 5
        i32.store
        local.get 3
        local.get 2
        i32.const 0
        i32.lt_s
        select
        local.get 6
        local.get 0
        call $fn_5958
        i32.const 1
        i32.ne
        if  ;; label = @3
          local.get 4
          i32.const 4
          i32.store
        end
        local.get 0
        i32.const 268
        i32.add
        local.get 0
        i32.const 264
        i32.add
        call $fn_411
        if  ;; label = @3
          local.get 4
          local.get 4
          i32.load
          i32.const 2
          i32.or
          i32.store
        end
        local.get 0
        i32.load offset=268
        local.get 0
        i32.const 192
        i32.add
        call $fn_296
        drop
        local.get 0
        i32.const 208
        i32.add
        call $fn_296
        drop
        local.get 0
        i32.const 272
        i32.add
        global.set 0
        return
      end
      local.get 0
      i32.load offset=268
      call $fn_794
      drop
      local.get 0
      i32.load offset=188
      local.set 1
      br 0 (;@1;)
    end
    unreachable)
  ;; Function 11157
  ;; Initial table slot: 9210
  (func $fn_11157 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 288
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    local.get 1
    i32.store offset=284
    local.get 0
    local.get 2
    i32.store offset=280
    local.get 0
    i32.const 224
    i32.add
    local.get 3
    i32.load offset=28
    local.get 0
    i32.const 240
    i32.add
    local.get 0
    i32.const 239
    i32.add
    local.get 0
    i32.const 238
    i32.add
    call $fn_3639
    local.get 0
    i32.const 0
    i32.store offset=216
    local.get 0
    i64.const 0
    i64.store offset=208
    local.get 0
    i32.const 208
    i32.add
    local.tee 1
    i32.const 10
    call $fn_346
    local.get 0
    local.get 0
    i32.load offset=208
    local.get 1
    local.get 0
    i32.load8_s offset=219
    i32.const 0
    i32.lt_s
    select
    local.tee 1
    i32.store offset=204
    local.get 0
    local.get 0
    i32.const 32
    i32.add
    i32.store offset=28
    local.get 0
    i32.const 0
    i32.store offset=24
    local.get 0
    i32.const 1
    i32.store8 offset=23
    local.get 0
    i32.const 69
    i32.store8 offset=22
    local.get 0
    i32.load8_s offset=238
    local.set 7
    local.get 0
    i32.load8_s offset=239
    local.set 8
    i32.const 0
    local.set 2
    loop  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.const 284
            i32.add
            local.get 0
            i32.const 280
            i32.add
            call $fn_411
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=204
            local.get 1
            local.get 0
            i32.load offset=212
            local.get 0
            i32.load8_s offset=219
            local.tee 3
            local.get 3
            i32.const 0
            i32.lt_s
            select
            local.tee 3
            i32.add
            i32.eq
            if  ;; label = @5
              local.get 0
              i32.const 208
              i32.add
              local.tee 1
              local.get 3
              i32.const 1
              i32.shl
              call $fn_346
              local.get 1
              i32.const 10
              local.get 0
              i32.load offset=216
              i32.const 2147483647
              i32.and
              i32.const 1
              i32.sub
              local.get 0
              i32.load8_s offset=219
              i32.const 0
              i32.ge_s
              select
              call $fn_346
              local.get 0
              local.get 0
              i32.load offset=208
              local.get 1
              local.get 0
              i32.load8_s offset=219
              i32.const 0
              i32.lt_s
              select
              local.tee 1
              local.get 3
              i32.add
              i32.store offset=204
            end
            block (result i32)  ;; label = @5
              local.get 0
              i32.load offset=284
              local.tee 9
              local.tee 3
              i32.load offset=12
              local.tee 6
              local.get 3
              i32.load offset=16
              i32.eq
              if  ;; label = @6
                local.get 3
                local.get 3
                i32.load
                i32.load offset=36
                call_indirect (type 1)
                br 1 (;@5;)
              end
              local.get 6
              i32.load8_u
            end
            i32.extend8_s
            local.get 0
            i32.const 23
            i32.add
            local.get 0
            i32.const 22
            i32.add
            local.get 1
            local.get 0
            i32.const 204
            i32.add
            local.get 8
            local.get 7
            local.get 0
            i32.const 224
            i32.add
            local.get 0
            i32.const 32
            i32.add
            local.get 0
            i32.const 28
            i32.add
            local.get 0
            i32.const 24
            i32.add
            local.get 0
            i32.const 240
            i32.add
            call $fn_3638
            br_if 0 (;@4;)
            local.get 2
            i32.const 1
            i32.and
            br_if 1 (;@3;)
            i32.const 0
            local.set 2
            local.get 0
            i32.load offset=204
            local.get 1
            i32.sub
            local.tee 6
            i32.const 0
            i32.le_s
            br_if 2 (;@2;)
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.load8_u
                local.tee 3
                i32.const 43
                i32.sub
                local.tee 10
                br_table 1 (;@5;) 0 (;@6;) 1 (;@5;) 0 (;@6;)
              end
              local.get 3
              i32.const 46
              i32.eq
              br_if 2 (;@3;)
              i32.const 1
              local.set 2
              local.get 3
              i32.const 48
              i32.sub
              i32.const 255
              i32.and
              i32.const 10
              i32.lt_u
              br_if 3 (;@2;)
              br 1 (;@4;)
            end
            local.get 6
            i32.const 1
            i32.eq
            br_if 2 (;@2;)
            block  ;; label = @5
              local.get 10
              br_table 0 (;@5;) 3 (;@2;) 0 (;@5;) 3 (;@2;)
            end
            local.get 1
            i32.load8_u offset=1
            local.tee 3
            i32.const 46
            i32.eq
            br_if 1 (;@3;)
            i32.const 1
            local.set 2
            local.get 3
            i32.const 48
            i32.sub
            i32.const 255
            i32.and
            i32.const 9
            i32.le_u
            br_if 2 (;@2;)
          end
          block  ;; label = @4
            local.get 0
            i32.load offset=228
            local.get 0
            i32.load8_s offset=235
            local.tee 2
            local.get 2
            i32.const 0
            i32.lt_s
            select
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load8_u offset=23
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=28
            local.tee 2
            local.get 0
            i32.const 32
            i32.add
            i32.sub
            i32.const 159
            i32.gt_s
            br_if 0 (;@4;)
            local.get 0
            local.get 2
            i32.const 4
            i32.add
            i32.store offset=28
            local.get 2
            local.get 0
            i32.load offset=24
            i32.store
          end
          local.get 0
          local.get 1
          local.get 0
          i32.load offset=204
          local.get 4
          call $fn_5959
          local.get 5
          local.get 0
          v128.load align=8
          v128.store align=8
          local.get 0
          i32.const 224
          i32.add
          local.get 0
          i32.const 32
          i32.add
          local.get 0
          i32.load offset=28
          local.get 4
          call $fn_736
          local.get 0
          i32.const 284
          i32.add
          local.get 0
          i32.const 280
          i32.add
          call $fn_411
          if  ;; label = @4
            local.get 4
            local.get 4
            i32.load
            i32.const 2
            i32.or
            i32.store
          end
          local.get 0
          i32.load offset=284
          local.get 0
          i32.const 208
          i32.add
          call $fn_296
          drop
          local.get 0
          i32.const 224
          i32.add
          call $fn_296
          drop
          local.get 0
          i32.const 288
          i32.add
          global.set 0
          return
        end
        i32.const 1
        local.set 2
      end
      local.get 9
      call $fn_794
      drop
      br 0 (;@1;)
    end
    unreachable)
  ;; Function 11158
  ;; Initial table slot: 9209
  (func $fn_11158 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 272
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    local.get 1
    i32.store offset=268
    local.get 0
    local.get 2
    i32.store offset=264
    local.get 0
    i32.const 208
    i32.add
    local.get 3
    i32.load offset=28
    local.get 0
    i32.const 224
    i32.add
    local.get 0
    i32.const 223
    i32.add
    local.get 0
    i32.const 222
    i32.add
    call $fn_3639
    local.get 0
    i32.const 0
    i32.store offset=200
    local.get 0
    i64.const 0
    i64.store offset=192
    local.get 0
    i32.const 192
    i32.add
    local.tee 1
    i32.const 10
    call $fn_346
    local.get 0
    local.get 0
    i32.load offset=192
    local.get 1
    local.get 0
    i32.load8_s offset=203
    i32.const 0
    i32.lt_s
    select
    local.tee 1
    i32.store offset=188
    local.get 0
    local.get 0
    i32.const 16
    i32.add
    i32.store offset=12
    local.get 0
    i32.const 0
    i32.store offset=8
    local.get 0
    i32.const 1
    i32.store8 offset=7
    local.get 0
    i32.const 69
    i32.store8 offset=6
    local.get 0
    i32.load8_s offset=222
    local.set 7
    local.get 0
    i32.load8_s offset=223
    local.set 8
    i32.const 0
    local.set 2
    loop  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.const 268
            i32.add
            local.get 0
            i32.const 264
            i32.add
            call $fn_411
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=188
            local.get 1
            local.get 0
            i32.load offset=196
            local.get 0
            i32.load8_s offset=203
            local.tee 3
            local.get 3
            i32.const 0
            i32.lt_s
            select
            local.tee 3
            i32.add
            i32.eq
            if  ;; label = @5
              local.get 0
              i32.const 192
              i32.add
              local.tee 1
              local.get 3
              i32.const 1
              i32.shl
              call $fn_346
              local.get 1
              i32.const 10
              local.get 0
              i32.load offset=200
              i32.const 2147483647
              i32.and
              i32.const 1
              i32.sub
              local.get 0
              i32.load8_s offset=203
              i32.const 0
              i32.ge_s
              select
              call $fn_346
              local.get 0
              local.get 0
              i32.load offset=192
              local.get 1
              local.get 0
              i32.load8_s offset=203
              i32.const 0
              i32.lt_s
              select
              local.tee 1
              local.get 3
              i32.add
              i32.store offset=188
            end
            block (result i32)  ;; label = @5
              local.get 0
              i32.load offset=268
              local.tee 9
              local.tee 3
              i32.load offset=12
              local.tee 6
              local.get 3
              i32.load offset=16
              i32.eq
              if  ;; label = @6
                local.get 3
                local.get 3
                i32.load
                i32.load offset=36
                call_indirect (type 1)
                br 1 (;@5;)
              end
              local.get 6
              i32.load8_u
            end
            i32.extend8_s
            local.get 0
            i32.const 7
            i32.add
            local.get 0
            i32.const 6
            i32.add
            local.get 1
            local.get 0
            i32.const 188
            i32.add
            local.get 8
            local.get 7
            local.get 0
            i32.const 208
            i32.add
            local.get 0
            i32.const 16
            i32.add
            local.get 0
            i32.const 12
            i32.add
            local.get 0
            i32.const 8
            i32.add
            local.get 0
            i32.const 224
            i32.add
            call $fn_3638
            br_if 0 (;@4;)
            local.get 2
            i32.const 1
            i32.and
            br_if 1 (;@3;)
            i32.const 0
            local.set 2
            local.get 0
            i32.load offset=188
            local.get 1
            i32.sub
            local.tee 6
            i32.const 0
            i32.le_s
            br_if 2 (;@2;)
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.load8_u
                local.tee 3
                i32.const 43
                i32.sub
                local.tee 10
                br_table 1 (;@5;) 0 (;@6;) 1 (;@5;) 0 (;@6;)
              end
              local.get 3
              i32.const 46
              i32.eq
              br_if 2 (;@3;)
              i32.const 1
              local.set 2
              local.get 3
              i32.const 48
              i32.sub
              i32.const 255
              i32.and
              i32.const 10
              i32.lt_u
              br_if 3 (;@2;)
              br 1 (;@4;)
            end
            local.get 6
            i32.const 1
            i32.eq
            br_if 2 (;@2;)
            block  ;; label = @5
              local.get 10
              br_table 0 (;@5;) 3 (;@2;) 0 (;@5;) 3 (;@2;)
            end
            local.get 1
            i32.load8_u offset=1
            local.tee 3
            i32.const 46
            i32.eq
            br_if 1 (;@3;)
            i32.const 1
            local.set 2
            local.get 3
            i32.const 48
            i32.sub
            i32.const 255
            i32.and
            i32.const 9
            i32.le_u
            br_if 2 (;@2;)
          end
          block  ;; label = @4
            local.get 0
            i32.load offset=212
            local.get 0
            i32.load8_s offset=219
            local.tee 2
            local.get 2
            i32.const 0
            i32.lt_s
            select
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load8_u offset=7
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=12
            local.tee 2
            local.get 0
            i32.const 16
            i32.add
            i32.sub
            i32.const 159
            i32.gt_s
            br_if 0 (;@4;)
            local.get 0
            local.get 2
            i32.const 4
            i32.add
            i32.store offset=12
            local.get 2
            local.get 0
            i32.load offset=8
            i32.store
          end
          local.get 5
          local.get 1
          local.get 0
          i32.load offset=188
          local.get 4
          call $fn_5960
          f64.store
          local.get 0
          i32.const 208
          i32.add
          local.get 0
          i32.const 16
          i32.add
          local.get 0
          i32.load offset=12
          local.get 4
          call $fn_736
          local.get 0
          i32.const 268
          i32.add
          local.get 0
          i32.const 264
          i32.add
          call $fn_411
          if  ;; label = @4
            local.get 4
            local.get 4
            i32.load
            i32.const 2
            i32.or
            i32.store
          end
          local.get 0
          i32.load offset=268
          local.get 0
          i32.const 192
          i32.add
          call $fn_296
          drop
          local.get 0
          i32.const 208
          i32.add
          call $fn_296
          drop
          local.get 0
          i32.const 272
          i32.add
          global.set 0
          return
        end
        i32.const 1
        local.set 2
      end
      local.get 9
      call $fn_794
      drop
      br 0 (;@1;)
    end
    unreachable)
  ;; Function 11159
  ;; Initial table slot: 9208
  (func $fn_11159 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 272
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    local.get 1
    i32.store offset=268
    local.get 0
    local.get 2
    i32.store offset=264
    local.get 0
    i32.const 208
    i32.add
    local.get 3
    i32.load offset=28
    local.get 0
    i32.const 224
    i32.add
    local.get 0
    i32.const 223
    i32.add
    local.get 0
    i32.const 222
    i32.add
    call $fn_3639
    local.get 0
    i32.const 0
    i32.store offset=200
    local.get 0
    i64.const 0
    i64.store offset=192
    local.get 0
    i32.const 192
    i32.add
    local.tee 1
    i32.const 10
    call $fn_346
    local.get 0
    local.get 0
    i32.load offset=192
    local.get 1
    local.get 0
    i32.load8_s offset=203
    i32.const 0
    i32.lt_s
    select
    local.tee 1
    i32.store offset=188
    local.get 0
    local.get 0
    i32.const 16
    i32.add
    i32.store offset=12
    local.get 0
    i32.const 0
    i32.store offset=8
    local.get 0
    i32.const 1
    i32.store8 offset=7
    local.get 0
    i32.const 69
    i32.store8 offset=6
    local.get 0
    i32.load8_s offset=222
    local.set 7
    local.get 0
    i32.load8_s offset=223
    local.set 8
    i32.const 0
    local.set 2
    loop  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.const 268
            i32.add
            local.get 0
            i32.const 264
            i32.add
            call $fn_411
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=188
            local.get 1
            local.get 0
            i32.load offset=196
            local.get 0
            i32.load8_s offset=203
            local.tee 3
            local.get 3
            i32.const 0
            i32.lt_s
            select
            local.tee 3
            i32.add
            i32.eq
            if  ;; label = @5
              local.get 0
              i32.const 192
              i32.add
              local.tee 1
              local.get 3
              i32.const 1
              i32.shl
              call $fn_346
              local.get 1
              i32.const 10
              local.get 0
              i32.load offset=200
              i32.const 2147483647
              i32.and
              i32.const 1
              i32.sub
              local.get 0
              i32.load8_s offset=203
              i32.const 0
              i32.ge_s
              select
              call $fn_346
              local.get 0
              local.get 0
              i32.load offset=192
              local.get 1
              local.get 0
              i32.load8_s offset=203
              i32.const 0
              i32.lt_s
              select
              local.tee 1
              local.get 3
              i32.add
              i32.store offset=188
            end
            block (result i32)  ;; label = @5
              local.get 0
              i32.load offset=268
              local.tee 9
              local.tee 3
              i32.load offset=12
              local.tee 6
              local.get 3
              i32.load offset=16
              i32.eq
              if  ;; label = @6
                local.get 3
                local.get 3
                i32.load
                i32.load offset=36
                call_indirect (type 1)
                br 1 (;@5;)
              end
              local.get 6
              i32.load8_u
            end
            i32.extend8_s
            local.get 0
            i32.const 7
            i32.add
            local.get 0
            i32.const 6
            i32.add
            local.get 1
            local.get 0
            i32.const 188
            i32.add
            local.get 8
            local.get 7
            local.get 0
            i32.const 208
            i32.add
            local.get 0
            i32.const 16
            i32.add
            local.get 0
            i32.const 12
            i32.add
            local.get 0
            i32.const 8
            i32.add
            local.get 0
            i32.const 224
            i32.add
            call $fn_3638
            br_if 0 (;@4;)
            local.get 2
            i32.const 1
            i32.and
            br_if 1 (;@3;)
            i32.const 0
            local.set 2
            local.get 0
            i32.load offset=188
            local.get 1
            i32.sub
            local.tee 6
            i32.const 0
            i32.le_s
            br_if 2 (;@2;)
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.load8_u
                local.tee 3
                i32.const 43
                i32.sub
                local.tee 10
                br_table 1 (;@5;) 0 (;@6;) 1 (;@5;) 0 (;@6;)
              end
              local.get 3
              i32.const 46
              i32.eq
              br_if 2 (;@3;)
              i32.const 1
              local.set 2
              local.get 3
              i32.const 48
              i32.sub
              i32.const 255
              i32.and
              i32.const 10
              i32.lt_u
              br_if 3 (;@2;)
              br 1 (;@4;)
            end
            local.get 6
            i32.const 1
            i32.eq
            br_if 2 (;@2;)
            block  ;; label = @5
              local.get 10
              br_table 0 (;@5;) 3 (;@2;) 0 (;@5;) 3 (;@2;)
            end
            local.get 1
            i32.load8_u offset=1
            local.tee 3
            i32.const 46
            i32.eq
            br_if 1 (;@3;)
            i32.const 1
            local.set 2
            local.get 3
            i32.const 48
            i32.sub
            i32.const 255
            i32.and
            i32.const 9
            i32.le_u
            br_if 2 (;@2;)
          end
          block  ;; label = @4
            local.get 0
            i32.load offset=212
            local.get 0
            i32.load8_s offset=219
            local.tee 2
            local.get 2
            i32.const 0
            i32.lt_s
            select
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load8_u offset=7
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=12
            local.tee 2
            local.get 0
            i32.const 16
            i32.add
            i32.sub
            i32.const 159
            i32.gt_s
            br_if 0 (;@4;)
            local.get 0
            local.get 2
            i32.const 4
            i32.add
            i32.store offset=12
            local.get 2
            local.get 0
            i32.load offset=8
            i32.store
          end
          local.get 5
          local.get 1
          local.get 0
          i32.load offset=188
          local.get 4
          call $fn_5962
          f32.store
          local.get 0
          i32.const 208
          i32.add
          local.get 0
          i32.const 16
          i32.add
          local.get 0
          i32.load offset=12
          local.get 4
          call $fn_736
          local.get 0
          i32.const 268
          i32.add
          local.get 0
          i32.const 264
          i32.add
          call $fn_411
          if  ;; label = @4
            local.get 4
            local.get 4
            i32.load
            i32.const 2
            i32.or
            i32.store
          end
          local.get 0
          i32.load offset=268
          local.get 0
          i32.const 192
          i32.add
          call $fn_296
          drop
          local.get 0
          i32.const 208
          i32.add
          call $fn_296
          drop
          local.get 0
          i32.const 272
          i32.add
          global.set 0
          return
        end
        i32.const 1
        local.set 2
      end
      local.get 9
      call $fn_794
      drop
      br 0 (;@1;)
    end
    unreachable)
  ;; Function 11160
  ;; Initial table slot: 9207
  (func $fn_11160 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 224
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    local.get 1
    i32.store offset=220
    local.get 0
    local.get 2
    i32.store offset=216
    local.get 3
    i32.load offset=4
    call $fn_1147
    local.set 2
    local.get 0
    i32.const 200
    i32.add
    local.get 3
    i32.load offset=28
    local.get 0
    i32.const 215
    i32.add
    call $fn_2141
    local.get 0
    i32.const 0
    i32.store offset=192
    local.get 0
    i64.const 0
    i64.store offset=184
    local.get 0
    i32.const 184
    i32.add
    local.tee 1
    i32.const 10
    call $fn_346
    local.get 0
    local.get 0
    i32.load offset=184
    local.get 1
    local.get 0
    i32.load8_s offset=195
    i32.const 0
    i32.lt_s
    select
    local.tee 3
    i32.store offset=180
    local.get 0
    local.get 0
    i32.const 16
    i32.add
    i32.store offset=12
    local.get 0
    i32.const 0
    i32.store offset=8
    loop  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.const 220
        i32.add
        local.get 0
        i32.const 216
        i32.add
        call $fn_411
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=180
        local.get 3
        local.get 0
        i32.load offset=188
        local.get 0
        i32.load8_s offset=195
        local.tee 1
        local.get 1
        i32.const 0
        i32.lt_s
        select
        local.tee 1
        i32.add
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.const 184
          i32.add
          local.tee 3
          local.get 1
          i32.const 1
          i32.shl
          call $fn_346
          local.get 3
          i32.const 10
          local.get 0
          i32.load offset=192
          i32.const 2147483647
          i32.and
          i32.const 1
          i32.sub
          local.get 0
          i32.load8_s offset=195
          i32.const 0
          i32.ge_s
          select
          call $fn_346
          local.get 0
          local.get 0
          i32.load offset=184
          local.get 3
          local.get 0
          i32.load8_s offset=195
          i32.const 0
          i32.lt_s
          select
          local.tee 3
          local.get 1
          i32.add
          i32.store offset=180
        end
        block (result i32)  ;; label = @3
          local.get 0
          i32.load offset=220
          local.tee 1
          i32.load offset=12
          local.tee 6
          local.get 1
          i32.load offset=16
          i32.eq
          if  ;; label = @4
            local.get 1
            local.get 1
            i32.load
            i32.load offset=36
            call_indirect (type 1)
            br 1 (;@3;)
          end
          local.get 6
          i32.load8_u
        end
        i32.extend8_s
        local.get 2
        local.get 3
        local.get 0
        i32.const 180
        i32.add
        local.get 0
        i32.const 8
        i32.add
        local.get 0
        i32.load8_s offset=215
        local.get 0
        i32.load offset=204
        local.get 0
        i32.load8_u offset=211
        local.get 0
        i32.const 16
        i32.add
        local.get 0
        i32.const 12
        i32.add
        i32.const 899536
        call $fn_1818
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=220
        call $fn_794
        drop
        br 1 (;@1;)
      end
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=204
      local.get 0
      i32.load8_s offset=211
      local.tee 1
      local.get 1
      i32.const 0
      i32.lt_s
      select
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.tee 1
      local.get 0
      i32.const 16
      i32.add
      i32.sub
      i32.const 159
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.const 4
      i32.add
      i32.store offset=12
      local.get 1
      local.get 0
      i32.load offset=8
      i32.store
    end
    local.get 5
    local.get 3
    local.get 0
    i32.load offset=180
    local.get 4
    local.get 2
    call $fn_5963
    i64.store
    local.get 0
    i32.const 200
    i32.add
    local.get 0
    i32.const 16
    i32.add
    local.get 0
    i32.load offset=12
    local.get 4
    call $fn_736
    local.get 0
    i32.const 220
    i32.add
    local.get 0
    i32.const 216
    i32.add
    call $fn_411
    if  ;; label = @1
      local.get 4
      local.get 4
      i32.load
      i32.const 2
      i32.or
      i32.store
    end
    local.get 0
    i32.load offset=220
    local.get 0
    i32.const 184
    i32.add
    call $fn_296
    drop
    local.get 0
    i32.const 200
    i32.add
    call $fn_296
    drop
    local.get 0
    i32.const 224
    i32.add
    global.set 0)
  ;; Function 11161
  ;; Initial table slot: 9204
  (func $fn_11161 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 224
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    local.get 1
    i32.store offset=220
    local.get 0
    local.get 2
    i32.store offset=216
    local.get 3
    i32.load offset=4
    call $fn_1147
    local.set 2
    local.get 0
    i32.const 200
    i32.add
    local.get 3
    i32.load offset=28
    local.get 0
    i32.const 215
    i32.add
    call $fn_2141
    local.get 0
    i32.const 0
    i32.store offset=192
    local.get 0
    i64.const 0
    i64.store offset=184
    local.get 0
    i32.const 184
    i32.add
    local.tee 1
    i32.const 10
    call $fn_346
    local.get 0
    local.get 0
    i32.load offset=184
    local.get 1
    local.get 0
    i32.load8_s offset=195
    i32.const 0
    i32.lt_s
    select
    local.tee 3
    i32.store offset=180
    local.get 0
    local.get 0
    i32.const 16
    i32.add
    i32.store offset=12
    local.get 0
    i32.const 0
    i32.store offset=8
    loop  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.const 220
        i32.add
        local.get 0
        i32.const 216
        i32.add
        call $fn_411
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=180
        local.get 3
        local.get 0
        i32.load offset=188
        local.get 0
        i32.load8_s offset=195
        local.tee 1
        local.get 1
        i32.const 0
        i32.lt_s
        select
        local.tee 1
        i32.add
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.const 184
          i32.add
          local.tee 3
          local.get 1
          i32.const 1
          i32.shl
          call $fn_346
          local.get 3
          i32.const 10
          local.get 0
          i32.load offset=192
          i32.const 2147483647
          i32.and
          i32.const 1
          i32.sub
          local.get 0
          i32.load8_s offset=195
          i32.const 0
          i32.ge_s
          select
          call $fn_346
          local.get 0
          local.get 0
          i32.load offset=184
          local.get 3
          local.get 0
          i32.load8_s offset=195
          i32.const 0
          i32.lt_s
          select
          local.tee 3
          local.get 1
          i32.add
          i32.store offset=180
        end
        block (result i32)  ;; label = @3
          local.get 0
          i32.load offset=220
          local.tee 1
          i32.load offset=12
          local.tee 6
          local.get 1
          i32.load offset=16
          i32.eq
          if  ;; label = @4
            local.get 1
            local.get 1
            i32.load
            i32.load offset=36
            call_indirect (type 1)
            br 1 (;@3;)
          end
          local.get 6
          i32.load8_u
        end
        i32.extend8_s
        local.get 2
        local.get 3
        local.get 0
        i32.const 180
        i32.add
        local.get 0
        i32.const 8
        i32.add
        local.get 0
        i32.load8_s offset=215
        local.get 0
        i32.load offset=204
        local.get 0
        i32.load8_u offset=211
        local.get 0
        i32.const 16
        i32.add
        local.get 0
        i32.const 12
        i32.add
        i32.const 899536
        call $fn_1818
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=220
        call $fn_794
        drop
        br 1 (;@1;)
      end
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=204
      local.get 0
      i32.load8_s offset=211
      local.tee 1
      local.get 1
      i32.const 0
      i32.lt_s
      select
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.tee 1
      local.get 0
      i32.const 16
      i32.add
      i32.sub
      i32.const 159
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.const 4
      i32.add
      i32.store offset=12
      local.get 1
      local.get 0
      i32.load offset=8
      i32.store
    end
    local.get 5
    local.get 3
    local.get 0
    i32.load offset=180
    local.get 4
    local.get 2
    call $fn_5966
    i32.store16
    local.get 0
    i32.const 200
    i32.add
    local.get 0
    i32.const 16
    i32.add
    local.get 0
    i32.load offset=12
    local.get 4
    call $fn_736
    local.get 0
    i32.const 220
    i32.add
    local.get 0
    i32.const 216
    i32.add
    call $fn_411
    if  ;; label = @1
      local.get 4
      local.get 4
      i32.load
      i32.const 2
      i32.or
      i32.store
    end
    local.get 0
    i32.load offset=220
    local.get 0
    i32.const 184
    i32.add
    call $fn_296
    drop
    local.get 0
    i32.const 200
    i32.add
    call $fn_296
    drop
    local.get 0
    i32.const 224
    i32.add
    global.set 0)
  ;; Function 11162
  ;; Initial table slot: 9203
  (func $fn_11162 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 224
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    local.get 1
    i32.store offset=220
    local.get 0
    local.get 2
    i32.store offset=216
    local.get 3
    i32.load offset=4
    call $fn_1147
    local.set 2
    local.get 0
    i32.const 200
    i32.add
    local.get 3
    i32.load offset=28
    local.get 0
    i32.const 215
    i32.add
    call $fn_2141
    local.get 0
    i32.const 0
    i32.store offset=192
    local.get 0
    i64.const 0
    i64.store offset=184
    local.get 0
    i32.const 184
    i32.add
    local.tee 1
    i32.const 10
    call $fn_346
    local.get 0
    local.get 0
    i32.load offset=184
    local.get 1
    local.get 0
    i32.load8_s offset=195
    i32.const 0
    i32.lt_s
    select
    local.tee 3
    i32.store offset=180
    local.get 0
    local.get 0
    i32.const 16
    i32.add
    i32.store offset=12
    local.get 0
    i32.const 0
    i32.store offset=8
    loop  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.const 220
        i32.add
        local.get 0
        i32.const 216
        i32.add
        call $fn_411
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=180
        local.get 3
        local.get 0
        i32.load offset=188
        local.get 0
        i32.load8_s offset=195
        local.tee 1
        local.get 1
        i32.const 0
        i32.lt_s
        select
        local.tee 1
        i32.add
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.const 184
          i32.add
          local.tee 3
          local.get 1
          i32.const 1
          i32.shl
          call $fn_346
          local.get 3
          i32.const 10
          local.get 0
          i32.load offset=192
          i32.const 2147483647
          i32.and
          i32.const 1
          i32.sub
          local.get 0
          i32.load8_s offset=195
          i32.const 0
          i32.ge_s
          select
          call $fn_346
          local.get 0
          local.get 0
          i32.load offset=184
          local.get 3
          local.get 0
          i32.load8_s offset=195
          i32.const 0
          i32.lt_s
          select
          local.tee 3
          local.get 1
          i32.add
          i32.store offset=180
        end
        block (result i32)  ;; label = @3
          local.get 0
          i32.load offset=220
          local.tee 1
          i32.load offset=12
          local.tee 6
          local.get 1
          i32.load offset=16
          i32.eq
          if  ;; label = @4
            local.get 1
            local.get 1
            i32.load
            i32.load offset=36
            call_indirect (type 1)
            br 1 (;@3;)
          end
          local.get 6
          i32.load8_u
        end
        i32.extend8_s
        local.get 2
        local.get 3
        local.get 0
        i32.const 180
        i32.add
        local.get 0
        i32.const 8
        i32.add
        local.get 0
        i32.load8_s offset=215
        local.get 0
        i32.load offset=204
        local.get 0
        i32.load8_u offset=211
        local.get 0
        i32.const 16
        i32.add
        local.get 0
        i32.const 12
        i32.add
        i32.const 899536
        call $fn_1818
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=220
        call $fn_794
        drop
        br 1 (;@1;)
      end
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=204
      local.get 0
      i32.load8_s offset=211
      local.tee 1
      local.get 1
      i32.const 0
      i32.lt_s
      select
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.tee 1
      local.get 0
      i32.const 16
      i32.add
      i32.sub
      i32.const 159
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.const 4
      i32.add
      i32.store offset=12
      local.get 1
      local.get 0
      i32.load offset=8
      i32.store
    end
    local.get 5
    local.get 3
    local.get 0
    i32.load offset=180
    local.get 4
    local.get 2
    call $fn_5967
    i64.store
    local.get 0
    i32.const 200
    i32.add
    local.get 0
    i32.const 16
    i32.add
    local.get 0
    i32.load offset=12
    local.get 4
    call $fn_736
    local.get 0
    i32.const 220
    i32.add
    local.get 0
    i32.const 216
    i32.add
    call $fn_411
    if  ;; label = @1
      local.get 4
      local.get 4
      i32.load
      i32.const 2
      i32.or
      i32.store
    end
    local.get 0
    i32.load offset=220
    local.get 0
    i32.const 184
    i32.add
    call $fn_296
    drop
    local.get 0
    i32.const 200
    i32.add
    call $fn_296
    drop
    local.get 0
    i32.const 224
    i32.add
    global.set 0)
  ;; Function 11163
  ;; Initial table slot: 9202
  (func $fn_11163 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 224
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    local.get 1
    i32.store offset=220
    local.get 0
    local.get 2
    i32.store offset=216
    local.get 3
    i32.load offset=4
    call $fn_1147
    local.set 2
    local.get 0
    i32.const 200
    i32.add
    local.get 3
    i32.load offset=28
    local.get 0
    i32.const 215
    i32.add
    call $fn_2141
    local.get 0
    i32.const 0
    i32.store offset=192
    local.get 0
    i64.const 0
    i64.store offset=184
    local.get 0
    i32.const 184
    i32.add
    local.tee 1
    i32.const 10
    call $fn_346
    local.get 0
    local.get 0
    i32.load offset=184
    local.get 1
    local.get 0
    i32.load8_s offset=195
    i32.const 0
    i32.lt_s
    select
    local.tee 3
    i32.store offset=180
    local.get 0
    local.get 0
    i32.const 16
    i32.add
    i32.store offset=12
    local.get 0
    i32.const 0
    i32.store offset=8
    loop  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.const 220
        i32.add
        local.get 0
        i32.const 216
        i32.add
        call $fn_411
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=180
        local.get 3
        local.get 0
        i32.load offset=188
        local.get 0
        i32.load8_s offset=195
        local.tee 1
        local.get 1
        i32.const 0
        i32.lt_s
        select
        local.tee 1
        i32.add
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.const 184
          i32.add
          local.tee 3
          local.get 1
          i32.const 1
          i32.shl
          call $fn_346
          local.get 3
          i32.const 10
          local.get 0
          i32.load offset=192
          i32.const 2147483647
          i32.and
          i32.const 1
          i32.sub
          local.get 0
          i32.load8_s offset=195
          i32.const 0
          i32.ge_s
          select
          call $fn_346
          local.get 0
          local.get 0
          i32.load offset=184
          local.get 3
          local.get 0
          i32.load8_s offset=195
          i32.const 0
          i32.lt_s
          select
          local.tee 3
          local.get 1
          i32.add
          i32.store offset=180
        end
        block (result i32)  ;; label = @3
          local.get 0
          i32.load offset=220
          local.tee 1
          i32.load offset=12
          local.tee 6
          local.get 1
          i32.load offset=16
          i32.eq
          if  ;; label = @4
            local.get 1
            local.get 1
            i32.load
            i32.load offset=36
            call_indirect (type 1)
            br 1 (;@3;)
          end
          local.get 6
          i32.load8_u
        end
        i32.extend8_s
        local.get 2
        local.get 3
        local.get 0
        i32.const 180
        i32.add
        local.get 0
        i32.const 8
        i32.add
        local.get 0
        i32.load8_s offset=215
        local.get 0
        i32.load offset=204
        local.get 0
        i32.load8_u offset=211
        local.get 0
        i32.const 16
        i32.add
        local.get 0
        i32.const 12
        i32.add
        i32.const 899536
        call $fn_1818
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=220
        call $fn_794
        drop
        br 1 (;@1;)
      end
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=204
      local.get 0
      i32.load8_s offset=211
      local.tee 1
      local.get 1
      i32.const 0
      i32.lt_s
      select
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.tee 1
      local.get 0
      i32.const 16
      i32.add
      i32.sub
      i32.const 159
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.const 4
      i32.add
      i32.store offset=12
      local.get 1
      local.get 0
      i32.load offset=8
      i32.store
    end
    local.get 5
    local.get 3
    local.get 0
    i32.load offset=180
    local.get 4
    local.get 2
    call $fn_5968
    i32.store
    local.get 0
    i32.const 200
    i32.add
    local.get 0
    i32.const 16
    i32.add
    local.get 0
    i32.load offset=12
    local.get 4
    call $fn_736
    local.get 0
    i32.const 220
    i32.add
    local.get 0
    i32.const 216
    i32.add
    call $fn_411
    if  ;; label = @1
      local.get 4
      local.get 4
      i32.load
      i32.const 2
      i32.or
      i32.store
    end
    local.get 0
    i32.load offset=220
    local.get 0
    i32.const 184
    i32.add
    call $fn_296
    drop
    local.get 0
    i32.const 200
    i32.add
    call $fn_296
    drop
    local.get 0
    i32.const 224
    i32.add
    global.set 0)
  ;; Function 11164
  ;; Public source: void std::__2::__call_once_proxy[abi:nn190106]<std::__2::tuple<std::__2::locale::id::__get()::$_0&&>>(void*) | match: exact
  ;; Initial table slot: 9037
  (func $fn_11164 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load
    i32.load
    i32.load
    i32.const 1872100
    i32.const 1872100
    i32.load
    i32.const 1
    i32.add
    local.tee 1
    i32.store
    local.get 1
    i32.store offset=4)
  ;; Function 11165
  ;; Initial table slot: 9201
  (func $fn_11165 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    local.get 1
    i32.store offset=28
    block  ;; label = @1
      local.get 3
      i32.load8_u offset=4
      i32.const 1
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 6
        i32.const -1
        i32.store
        local.get 0
        local.get 1
        local.get 2
        local.get 3
        local.get 4
        local.get 6
        local.get 0
        i32.load
        i32.load offset=16
        call_indirect (type 12)
        local.set 1
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 6
              i32.load
              br_table 0 (;@5;) 1 (;@4;) 2 (;@3;)
            end
            local.get 5
            i32.const 0
            i32.store8
            br 3 (;@1;)
          end
          local.get 5
          i32.const 1
          i32.store8
          br 2 (;@1;)
        end
        local.get 5
        i32.const 1
        i32.store8
        local.get 4
        i32.const 4
        i32.store
        br 1 (;@1;)
      end
      local.get 6
      local.get 3
      i32.load offset=28
      local.tee 0
      i32.store
      local.get 0
      i32.const 1871928
      i32.ne
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load offset=4
        i32.const 1
        i32.add
        i32.store offset=4
      end
      local.get 6
      i32.const 1872112
      call $fn_350
      local.set 7
      block  ;; label = @2
        local.get 0
        i32.const 1871928
        i32.eq
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load offset=4
        local.tee 1
        i32.const 1
        i32.sub
        i32.store offset=4
        local.get 1
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 6
      local.get 3
      i32.load offset=28
      local.tee 0
      i32.store
      local.get 0
      i32.const 1871928
      i32.ne
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load offset=4
        i32.const 1
        i32.add
        i32.store offset=4
      end
      local.get 6
      i32.const 1872168
      call $fn_350
      local.set 1
      block  ;; label = @2
        local.get 0
        i32.const 1871928
        i32.eq
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load offset=4
        local.tee 3
        i32.const 1
        i32.sub
        i32.store offset=4
        local.get 3
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 6
      local.get 1
      local.get 1
      i32.load
      i32.load offset=24
      call_indirect (type 2)
      local.get 6
      i32.const 12
      i32.or
      local.get 1
      local.get 1
      i32.load
      i32.load offset=28
      call_indirect (type 2)
      local.get 5
      local.get 6
      i32.const 28
      i32.add
      local.get 2
      local.get 6
      local.get 6
      i32.const 24
      i32.add
      local.tee 3
      local.get 7
      local.get 4
      i32.const 1
      call $fn_2698
      local.get 6
      i32.eq
      i32.store8
      local.get 6
      i32.load offset=28
      local.set 1
      loop  ;; label = @2
        local.get 3
        i32.const 12
        i32.sub
        call $fn_296
        local.tee 3
        local.get 6
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 6
    i32.const 32
    i32.add
    global.set 0
    local.get 1)
  ;; Function 11166
  ;; Public source: std::__2::collate<wchar_t>::do_hash(wchar_t const*, wchar_t const*) const | match: exact
  ;; Initial table slot: 9199
  (func $fn_11166 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    i32.const 0
    local.set 0
    loop (result i32)  ;; label = @1
      local.get 1
      local.get 2
      i32.eq
      if (result i32)  ;; label = @2
        local.get 0
      else
        local.get 1
        i32.load
        local.get 0
        i32.const 4
        i32.shl
        i32.add
        local.tee 0
        i32.const -268435456
        i32.and
        local.tee 3
        i32.const 24
        i32.shr_u
        local.get 3
        i32.or
        local.get 0
        i32.xor
        local.set 0
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        br 1 (;@1;)
      end
    end)
  ;; Function 11167
  ;; Initial table slot: 9198
  (func $fn_11167 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32)
    local.get 3
    local.get 2
    i32.sub
    local.tee 5
    i32.const 2
    i32.shr_s
    local.tee 4
    i32.const 1073741815
    i32.lt_u
    if  ;; label = @1
      block  ;; label = @2
        local.get 4
        i32.const 1
        i32.le_u
        if  ;; label = @3
          local.get 0
          local.get 4
          i32.store8 offset=11
          br 1 (;@2;)
        end
        local.get 4
        i32.const 1
        i32.or
        local.tee 6
        i32.const 1
        i32.add
        call $fn_1573
        local.set 1
        local.get 0
        local.get 6
        i32.const 2147483647
        i32.sub
        i32.store offset=8
        local.get 0
        local.get 1
        i32.store
        local.get 0
        local.get 4
        i32.store offset=4
        local.get 1
        local.set 0
      end
      block  ;; label = @2
        local.get 2
        local.get 3
        i32.eq
        br_if 0 (;@2;)
        local.get 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        local.get 5
        memory.copy
      end
      local.get 0
      local.get 5
      i32.add
      i32.const 0
      i32.store
      return
    end
    call $fn_237
    unreachable)
  ;; Function 11168
  ;; Public source: std::__2::collate<wchar_t>::do_compare(wchar_t const*, wchar_t const*, wchar_t const*, wchar_t const*) const | match: exact
  ;; Initial table slot: 9197
  (func $fn_11168 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      loop  ;; label = @2
        local.get 3
        local.get 4
        i32.ne
        if  ;; label = @3
          i32.const -1
          local.set 0
          local.get 1
          local.get 2
          i32.eq
          br_if 2 (;@1;)
          local.get 1
          i32.load
          local.tee 5
          local.get 3
          i32.load
          local.tee 6
          i32.lt_s
          br_if 2 (;@1;)
          local.get 5
          local.get 6
          i32.gt_s
          if  ;; label = @4
            i32.const 1
            return
          else
            local.get 3
            i32.const 4
            i32.add
            local.set 3
            local.get 1
            i32.const 4
            i32.add
            local.set 1
            br 2 (;@2;)
          end
          unreachable
        end
      end
      local.get 1
      local.get 2
      i32.ne
      local.set 0
    end
    local.get 0)
  ;; Function 11169
  ;; Public source: std::__2::collate<char>::do_hash(char const*, char const*) const | match: exact
  ;; Initial table slot: 9194
  (func $fn_11169 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    i32.const 0
    local.set 0
    loop (result i32)  ;; label = @1
      local.get 1
      local.get 2
      i32.eq
      if (result i32)  ;; label = @2
        local.get 0
      else
        local.get 1
        i32.load8_s
        local.get 0
        i32.const 4
        i32.shl
        i32.add
        local.tee 0
        i32.const -268435456
        i32.and
        local.tee 3
        i32.const 24
        i32.shr_u
        local.get 3
        i32.or
        local.get 0
        i32.xor
        local.set 0
        local.get 1
        i32.const 1
        i32.add
        local.set 1
        br 1 (;@1;)
      end
    end)
  ;; Function 11170
  ;; Initial table slot: 9193
  (func $fn_11170 (type 6) (param i32 i32 i32 i32)
    (local i32 i32)
    local.get 3
    local.get 2
    i32.sub
    local.tee 4
    i32.const 2147483639
    i32.lt_u
    if  ;; label = @1
      block  ;; label = @2
        local.get 4
        i32.const 10
        i32.le_u
        if  ;; label = @3
          local.get 0
          local.get 4
          i32.store8 offset=11
          br 1 (;@2;)
        end
        local.get 4
        i32.const 7
        i32.or
        local.tee 5
        i32.const 1
        i32.add
        call $allocate_or_abort_207
        local.set 1
        local.get 0
        local.get 5
        i32.const 2147483647
        i32.sub
        i32.store offset=8
        local.get 0
        local.get 1
        i32.store
        local.get 0
        local.get 4
        i32.store offset=4
        local.get 1
        local.set 0
      end
      block  ;; label = @2
        local.get 2
        local.get 3
        i32.eq
        br_if 0 (;@2;)
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        local.get 4
        memory.copy
      end
      local.get 0
      local.get 4
      i32.add
      i32.const 0
      i32.store8
      return
    end
    call $fn_237
    unreachable)
  ;; Function 11171
  ;; Public source: std::__2::collate<char>::do_compare(char const*, char const*, char const*, char const*) const | match: exact
  ;; Initial table slot: 9192
  (func $fn_11171 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 1
    local.get 4
    local.get 3
    i32.sub
    i32.add
    local.set 5
    block  ;; label = @1
      loop  ;; label = @2
        local.get 3
        local.get 4
        i32.ne
        if  ;; label = @3
          i32.const -1
          local.set 0
          local.get 1
          local.get 2
          i32.eq
          br_if 2 (;@1;)
          local.get 1
          i32.load8_s
          local.tee 6
          local.get 3
          i32.load8_s
          local.tee 7
          i32.lt_s
          br_if 2 (;@1;)
          local.get 6
          local.get 7
          i32.gt_s
          if  ;; label = @4
            i32.const 1
            return
          else
            local.get 3
            i32.const 1
            i32.add
            local.set 3
            local.get 1
            i32.const 1
            i32.add
            local.set 1
            br 2 (;@2;)
          end
          unreachable
        end
      end
      local.get 2
      local.get 5
      i32.ne
      local.set 0
    end
    local.get 0)
  ;; Function 11172
  ;; Public source: std::__2::ios_base::~ios_base() | match: likely
  ;; Initial table slot: 9098
  (func $fn_11172 (type 0) (param i32)
    local.get 0
    call $fn_876
    call $free)
  ;; Function 11173
  ;; Public source: virtual thunk to std::__2::basic_stringstream<char, std::__2::char_traits<char>, std::__2::allocator<char>>::~basic_stringstream() | match: likely
  ;; Initial table slot: 9082
  (func $fn_11173 (type 0) (param i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    call $fn_3643)
  ;; Function 11174
  ;; Public source: virtual thunk to std::__2::basic_stringstream<char, std::__2::char_traits<char>, std::__2::allocator<char>>::~basic_stringstream() | match: exact
  ;; Initial table slot: 9081
  (func $fn_11174 (type 1) (param i32) (result i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    call $fn_2700)
  ;; Function 11175
  ;; Public source: non-virtual thunk to std::__2::basic_stringstream<char, std::__2::char_traits<char>, std::__2::allocator<char>>::~basic_stringstream() | match: likely
  ;; Initial table slot: 9080
  (func $fn_11175 (type 0) (param i32)
    local.get 0
    i32.const 8
    i32.sub
    call $fn_3643)
  ;; Function 11176
  ;; Public source: non-virtual thunk to std::__2::basic_stringstream<char, std::__2::char_traits<char>, std::__2::allocator<char>>::~basic_stringstream() | match: exact
  ;; Initial table slot: 9079
  (func $fn_11176 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 8
    i32.sub
    call $fn_2700)
  ;; Function 11177
  ;; Public source: std::__2::basic_stringbuf<char, std::__2::char_traits<char>, std::__2::allocator<char>>::seekpos(std::__2::fpos<__mbstate_t>, unsigned int) | match: exact
  ;; Initial table slot: 9073
  (func $fn_11177 (type 6) (param i32 i32 i32 i32)
    local.get 0
    local.get 1
    local.get 2
    i64.load offset=8
    i32.const 0
    local.get 3
    local.get 1
    i32.load
    i32.load offset=16
    call_indirect (type 118))
  ;; Function 11178
  ;; Public source: std::__2::basic_stringbuf<char, std::__2::char_traits<char>, std::__2::allocator<char>>::~basic_stringbuf() | match: likely
  ;; Initial table slot: 9071
  (func $fn_11178 (type 0) (param i32)
    local.get 0
    call $fn_3644
    call $free)
  ;; Function 11179
  ;; Public source: std::__2::basic_stringbuf<char, std::__2::char_traits<char>, std::__2::allocator<char>>::seekoff(long long, std::__2::ios_base::seekdir, unsigned int) | match: likely
  ;; Initial table slot: 9072
  (func $fn_11179 (type 118) (param i32 i32 i64 i32 i32)
    (local i32 i32 i32 i64 i64 i64)
    local.get 1
    i32.load offset=44
    local.tee 5
    local.get 1
    i32.load offset=24
    local.tee 6
    i32.lt_u
    if  ;; label = @1
      local.get 1
      local.get 6
      i32.store offset=44
      local.get 6
      local.set 5
    end
    i64.const -1
    local.set 10
    block  ;; label = @1
      local.get 4
      i32.const 24
      i32.and
      local.tee 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const 1
      i32.eq
      local.get 7
      i32.const 24
      i32.eq
      i32.and
      br_if 0 (;@1;)
      local.get 5
      if  ;; label = @2
        local.get 5
        local.get 1
        i32.load offset=32
        local.get 1
        i32.const 32
        i32.add
        local.get 1
        i32.load8_s offset=43
        i32.const 0
        i32.lt_s
        select
        i32.sub
        i64.extend_i32_s
        local.set 9
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            br_table 2 (;@2;) 0 (;@4;) 1 (;@3;) 3 (;@1;)
          end
          local.get 4
          i32.const 8
          i32.and
          if  ;; label = @4
            local.get 1
            i32.load offset=12
            local.get 1
            i32.load offset=8
            i32.sub
            i64.extend_i32_s
            local.set 8
            br 2 (;@2;)
          end
          local.get 6
          local.get 1
          i32.load offset=20
          i32.sub
          i64.extend_i32_s
          local.set 8
          br 1 (;@2;)
        end
        local.get 9
        local.set 8
      end
      local.get 2
      local.get 8
      i64.add
      local.tee 2
      i64.const 0
      i64.lt_s
      br_if 0 (;@1;)
      local.get 2
      local.get 9
      i64.gt_s
      br_if 0 (;@1;)
      local.get 4
      i32.const 8
      i32.and
      local.set 3
      block  ;; label = @2
        local.get 2
        i64.eqz
        br_if 0 (;@2;)
        local.get 3
        if  ;; label = @3
          local.get 1
          i32.load offset=12
          i32.eqz
          br_if 2 (;@1;)
        end
        local.get 4
        i32.const 16
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 6
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 3
      if  ;; label = @2
        local.get 1
        local.get 5
        i32.store offset=16
        local.get 1
        local.get 1
        i32.load offset=8
        local.get 2
        i32.wrap_i64
        i32.add
        i32.store offset=12
      end
      local.get 4
      i32.const 16
      i32.and
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load offset=20
        local.get 2
        i32.wrap_i64
        i32.add
        i32.store offset=24
      end
      local.get 2
      local.set 10
    end
    local.get 0
    local.get 10
    i64.store offset=8
    local.get 0
    i64.const 0
    i64.store)
  ;; Function 11180
  ;; Public source: std::__2::basic_stringbuf<char, std::__2::char_traits<char>, std::__2::allocator<char>>::overflow(int) | match: likely
  ;; Initial table slot: 9076
  (func $fn_11180 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.const -1
    i32.eq
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    i32.load offset=8
    local.set 5
    local.get 0
    i32.load offset=12
    local.set 6
    local.get 0
    block (result i32)  ;; label = @1
      local.get 0
      i32.load offset=24
      local.tee 2
      local.get 0
      i32.load offset=28
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.load offset=44
        br 1 (;@1;)
      end
      local.get 0
      i32.load8_u offset=48
      i32.const 16
      i32.and
      i32.eqz
      if  ;; label = @2
        i32.const -1
        return
      end
      local.get 0
      i32.load offset=44
      local.set 7
      local.get 0
      i32.load offset=20
      local.set 4
      local.get 0
      i32.const 32
      i32.add
      local.tee 3
      i32.const 0
      call $fn_442
      local.get 3
      i32.const 10
      local.get 0
      i32.load offset=40
      i32.const 2147483647
      i32.and
      i32.const 1
      i32.sub
      local.get 0
      i32.load8_s offset=43
      i32.const 0
      i32.ge_s
      select
      call $fn_346
      local.get 0
      local.get 0
      i32.load offset=32
      local.get 3
      local.get 0
      i32.load8_s offset=43
      local.tee 8
      i32.const 0
      i32.lt_s
      local.tee 9
      select
      local.tee 3
      i32.store offset=20
      local.get 0
      local.get 3
      local.get 0
      i32.load offset=36
      local.get 8
      local.get 9
      select
      i32.add
      i32.store offset=28
      local.get 0
      local.get 3
      local.get 2
      local.get 4
      i32.sub
      i32.add
      local.tee 2
      i32.store offset=24
      local.get 3
      local.get 7
      local.get 4
      i32.sub
      i32.add
    end
    local.tee 3
    local.get 2
    i32.const 1
    i32.add
    local.tee 2
    local.get 2
    local.get 3
    i32.lt_u
    select
    local.tee 2
    i32.store offset=44
    local.get 0
    i32.load8_u offset=48
    i32.const 8
    i32.and
    if  ;; label = @1
      local.get 0
      local.get 2
      i32.store offset=16
      local.get 0
      local.get 0
      i32.load offset=32
      local.get 0
      i32.const 32
      i32.add
      local.get 0
      i32.load8_s offset=43
      i32.const 0
      i32.lt_s
      select
      local.tee 2
      i32.store offset=8
      local.get 0
      local.get 2
      local.get 6
      local.get 5
      i32.sub
      i32.add
      i32.store offset=12
    end
    local.get 0
    local.get 1
    i32.extend8_s
    call $fn_5979)
  ;; Function 11181
  ;; Public source: std::__2::basic_stringbuf<char, std::__2::char_traits<char>, std::__2::allocator<char>>::pbackfail(int) | match: exact
  ;; Initial table slot: 9075
  (func $fn_11181 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=44
    local.tee 3
    local.get 0
    i32.load offset=24
    local.tee 2
    i32.lt_u
    if  ;; label = @1
      local.get 0
      local.get 2
      i32.store offset=44
      local.get 2
      local.set 3
    end
    block (result i32)  ;; label = @1
      i32.const -1
      local.get 0
      i32.load offset=12
      local.tee 2
      local.get 0
      i32.load offset=8
      i32.le_u
      br_if 0 (;@1;)
      drop
      local.get 1
      i32.const -1
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 3
        i32.store offset=16
        local.get 0
        local.get 2
        i32.const 1
        i32.sub
        i32.store offset=12
        i32.const 0
        return
      end
      local.get 0
      i32.load8_u offset=48
      i32.const 16
      i32.and
      i32.eqz
      if  ;; label = @2
        i32.const -1
        local.get 2
        i32.const 1
        i32.sub
        i32.load8_u
        local.get 1
        i32.const 255
        i32.and
        i32.ne
        br_if 1 (;@1;)
        drop
      end
      local.get 0
      local.get 3
      i32.store offset=16
      local.get 0
      local.get 2
      i32.const 1
      i32.sub
      local.tee 0
      i32.store offset=12
      local.get 0
      local.get 1
      i32.store8
      local.get 1
    end)
  ;; Function 11182
  ;; Public source: portable::lowp::start_pipeline(unsigned long, unsigned long, unsigned long, unsigned long, SkRasterPipelineStage*, SkSpan<SkRasterPipelineContexts::MemoryCtxPatch, 4294967295ul>, unsigned char*) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 842
  (func $fn_11182 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      local.get 3
      i32.ge_u
      br_if 0 (;@1;)
      local.get 4
      i32.load
      local.set 8
      local.get 0
      i32.const 8
      i32.add
      local.set 11
      local.get 5
      i32.load offset=4
      local.tee 7
      if  ;; label = @2
        local.get 5
        i32.load
        local.tee 14
        local.get 7
        i32.const 272
        i32.mul
        i32.add
        local.set 15
        loop  ;; label = @3
          local.get 0
          local.set 7
          local.get 11
          local.tee 5
          local.get 2
          i32.le_u
          if  ;; label = @4
            loop  ;; label = @5
              local.get 4
              local.get 7
              local.get 1
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              local.get 8
              call_indirect (type 14)
              local.get 5
              local.tee 7
              i32.const 8
              i32.add
              local.tee 5
              local.get 2
              i32.le_u
              br_if 0 (;@5;)
            end
          end
          block  ;; label = @4
            local.get 2
            local.get 7
            i32.eq
            br_if 0 (;@4;)
            local.get 2
            local.get 7
            i32.sub
            local.set 13
            local.get 6
            if  ;; label = @5
              local.get 6
              local.get 13
              i32.store8
            end
            local.get 14
            local.set 5
            loop  ;; label = @5
              local.get 5
              i32.load offset=260
              local.tee 9
              local.get 5
              i32.load offset=256
              local.tee 10
              i32.load offset=4
              local.get 1
              i32.mul
              local.get 7
              i32.add
              i32.mul
              local.set 12
              block  ;; label = @6
                local.get 5
                i32.load8_u offset=264
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 9
                local.get 13
                i32.mul
                local.tee 9
                i32.eqz
                br_if 0 (;@6;)
                local.get 5
                local.get 10
                i32.load
                local.get 12
                i32.add
                local.get 9
                memory.copy
              end
              local.get 5
              local.get 10
              i32.load
              i32.store offset=268
              local.get 10
              local.get 5
              local.get 12
              i32.sub
              i32.store
              local.get 5
              i32.const 272
              i32.add
              local.tee 5
              local.get 15
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 4
            local.get 7
            local.get 1
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 8
            call_indirect (type 14)
            local.get 14
            local.set 5
            loop  ;; label = @5
              local.get 5
              i32.load offset=256
              local.tee 10
              local.get 5
              i32.load offset=268
              local.tee 12
              i32.store
              local.get 5
              i32.const 0
              i32.store offset=268
              block  ;; label = @6
                local.get 5
                i32.load8_u offset=265
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 5
                i32.load offset=260
                local.tee 9
                local.get 13
                i32.mul
                local.tee 16
                i32.eqz
                br_if 0 (;@6;)
                local.get 12
                local.get 10
                i32.load offset=4
                local.get 1
                i32.mul
                local.get 7
                i32.add
                local.get 9
                i32.mul
                i32.add
                local.get 5
                local.get 16
                memory.copy
              end
              local.get 5
              i32.const 272
              i32.add
              local.tee 5
              local.get 15
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 6
            i32.eqz
            br_if 0 (;@4;)
            local.get 6
            i32.const 255
            i32.store8
          end
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 2
      local.get 11
      i32.lt_u
      if  ;; label = @2
        local.get 0
        local.get 2
        i32.eq
        br_if 1 (;@1;)
        local.get 6
        if  ;; label = @3
          local.get 2
          local.get 0
          i32.sub
          local.set 2
          loop  ;; label = @4
            local.get 6
            local.get 2
            i32.store8
            local.get 4
            local.get 0
            local.get 1
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 8
            call_indirect (type 14)
            local.get 6
            i32.const 255
            i32.store8
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            local.get 3
            i32.ne
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        local.get 1
        i32.const 1
        i32.add
        local.set 2
        local.get 3
        local.get 1
        i32.sub
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 4
          local.get 0
          local.get 1
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 8
          call_indirect (type 14)
          local.get 2
          local.set 1
        end
        local.get 2
        local.get 3
        i32.eq
        br_if 1 (;@1;)
        loop  ;; label = @3
          local.get 4
          local.get 0
          local.get 1
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 8
          call_indirect (type 14)
          local.get 4
          local.get 0
          local.get 1
          i32.const 1
          i32.add
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 8
          call_indirect (type 14)
          local.get 1
          i32.const 2
          i32.add
          local.tee 1
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 6
      i32.eqz
      if  ;; label = @2
        loop  ;; label = @3
          local.get 11
          local.set 7
          local.get 0
          local.set 5
          loop  ;; label = @4
            local.get 4
            local.get 5
            local.get 1
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 8
            call_indirect (type 14)
            local.get 7
            local.tee 5
            i32.const 8
            i32.add
            local.tee 7
            local.get 2
            i32.le_u
            br_if 0 (;@4;)
          end
          local.get 2
          local.get 5
          i32.ne
          if  ;; label = @4
            local.get 4
            local.get 5
            local.get 1
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 8
            call_indirect (type 14)
          end
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 3
          i32.ne
          br_if 0 (;@3;)
          br 2 (;@1;)
        end
        unreachable
      end
      loop  ;; label = @2
        local.get 11
        local.set 7
        local.get 0
        local.set 5
        loop  ;; label = @3
          local.get 4
          local.get 5
          local.get 1
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 8
          call_indirect (type 14)
          local.get 7
          local.tee 5
          i32.const 8
          i32.add
          local.tee 7
          local.get 2
          i32.le_u
          br_if 0 (;@3;)
        end
        local.get 2
        local.get 5
        i32.ne
        if  ;; label = @3
          local.get 6
          local.get 2
          local.get 5
          i32.sub
          i32.store8
          local.get 4
          local.get 5
          local.get 1
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 8
          call_indirect (type 14)
          local.get 6
          i32.const 255
          i32.store8
        end
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 11183
  ;; Public source: std::__2::basic_stringbuf<char, std::__2::char_traits<char>, std::__2::allocator<char>>::underflow() | match: exact
  ;; Initial table slot: 9074
  (func $fn_11183 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=44
    local.tee 1
    local.get 0
    i32.load offset=24
    local.tee 2
    i32.lt_u
    if  ;; label = @1
      local.get 0
      local.get 2
      i32.store offset=44
      local.get 2
      local.set 1
    end
    i32.const -1
    local.set 3
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=48
      i32.const 8
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=16
      local.tee 2
      i32.gt_u
      if (result i32)  ;; label = @2
        local.get 0
        local.get 1
        i32.store offset=16
        local.get 1
      else
        local.get 2
      end
      local.get 0
      i32.load offset=12
      local.tee 0
      i32.le_u
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u
      local.set 3
    end
    local.get 3)
  ;; Function 11184
  ;; Public source: virtual thunk to std::__2::basic_iostream<char, std::__2::char_traits<char>>::~basic_iostream() | match: exact
  ;; Initial table slot: 9088
  (func $fn_11184 (type 0) (param i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    call $fn_3647)
  ;; Function 11185
  ;; Initial table slot: 9086
  (func $fn_11185 (type 0) (param i32)
    local.get 0
    i32.const 8
    i32.sub
    call $fn_3647)
  ;; Function 11186
  ;; Public source: virtual thunk to std::__2::basic_iostream<char, std::__2::char_traits<char>>::~basic_iostream() | match: exact
  ;; Initial table slot: 9087
  (func $fn_11186 (type 1) (param i32) (result i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.tee 0
    i32.const 12
    i32.add
    call $fn_876
    drop
    local.get 0)
  ;; Function 11187
  ;; Public source: non-virtual thunk to std::__2::basic_iostream<char, std::__2::char_traits<char>>::~basic_iostream() | match: exact
  ;; Initial table slot: 9085
  (func $fn_11187 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 4
    i32.add
    call $fn_876
    drop
    local.get 0
    i32.const 8
    i32.sub)
  ;; Function 11188
  ;; Initial table slot: 9083
  (func $fn_11188 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 12
    i32.add
    call $fn_876
    drop
    local.get 0)
  ;; Function 11189
  ;; Public source: portable::lowp::just_return(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 841
  (func $fn_11189 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128))
  ;; Function 11190
  ;; Public source: virtual thunk to std::__2::basic_ostream<char, std::__2::char_traits<char>>::~basic_ostream() | match: exact
  ;; Initial table slot: 9096
  (func $fn_11190 (type 0) (param i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    call $fn_5978)
  ;; Function 11191
  ;; Public source: virtual thunk to std::__2::basic_ostream<char, std::__2::char_traits<char>>::~basic_ostream() | match: exact
  ;; Initial table slot: 9095
  (func $fn_11191 (type 1) (param i32) (result i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.tee 0
    i32.const 4
    i32.add
    call $fn_876
    drop
    local.get 0)
  ;; Function 11192
  ;; Initial table slot: 9093
  (func $fn_11192 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 4
    i32.add
    call $fn_876
    drop
    local.get 0)
  ;; Function 11193
  ;; Public source: portable::lowp::debug_a_255(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 840
  (func $fn_11193 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 v128)
    local.get 0
    i32.load offset=4
    local.tee 11
    i32.load
    local.get 11
    i32.load offset=4
    local.get 2
    i32.mul
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    local.tee 11
    local.get 6
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.min_u
    local.tee 12
    i32x4.extend_high_i16x8_u
    v128.const i32x4 0x01010101 0x01010101 0x01010101 0x01010101
    i32x4.mul
    v128.store offset=16 align=4
    local.get 11
    local.get 12
    i32x4.extend_low_i16x8_u
    v128.const i32x4 0x01010101 0x01010101 0x01010101 0x01010101
    i32x4.mul
    v128.store align=4
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11194
  ;; Public source: virtual thunk to std::__2::basic_istream<char, std::__2::char_traits<char>>::~basic_istream() | match: exact
  ;; Initial table slot: 9092
  (func $fn_11194 (type 0) (param i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    call $fn_5984)
  ;; Function 11195
  ;; Public source: virtual thunk to std::__2::basic_istream<char, std::__2::char_traits<char>>::~basic_istream() | match: exact
  ;; Initial table slot: 9091
  (func $fn_11195 (type 1) (param i32) (result i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.tee 0
    i32.const 8
    i32.add
    call $fn_876
    drop
    local.get 0)
  ;; Function 11196
  ;; Initial table slot: 9089
  (func $fn_11196 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 8
    i32.add
    call $fn_876
    drop
    local.get 0)
  ;; Function 11197
  ;; Public source: portable::lowp::debug_b_255(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 839
  (func $fn_11197 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 v128)
    local.get 0
    i32.load offset=4
    local.tee 11
    i32.load
    local.get 11
    i32.load offset=4
    local.get 2
    i32.mul
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    local.tee 11
    local.get 5
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.min_u
    local.tee 12
    local.get 5
    i8x16.shuffle 8 9 0 1 10 11 0 1 12 13 0 1 14 15 0 1
    i32.const 16
    i32x4.shl
    v128.const i32x4 0xff000000 0xff000000 0xff000000 0xff000000
    v128.or
    v128.store offset=16 align=4
    local.get 11
    local.get 12
    local.get 5
    i8x16.shuffle 0 1 0 1 2 3 0 1 4 5 0 1 6 7 0 1
    i32.const 16
    i32x4.shl
    v128.const i32x4 0xff000000 0xff000000 0xff000000 0xff000000
    v128.or
    v128.store align=4
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11198
  ;; Public source: std::__2::basic_streambuf<char, std::__2::char_traits<char>>::xsputn(char const*, long) | match: likely
  ;; Initial table slot: 9068
  (func $fn_11198 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    loop  ;; label = @1
      block  ;; label = @2
        local.get 2
        local.get 4
        i32.le_s
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=24
        local.tee 5
        local.get 0
        i32.load offset=28
        local.tee 3
        i32.ge_u
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.load8_u
          local.get 0
          i32.load
          i32.load offset=52
          call_indirect (type 3)
          i32.const -1
          i32.eq
          br_if 1 (;@2;)
          local.get 4
          i32.const 1
          i32.add
          local.set 4
          local.get 1
          i32.const 1
          i32.add
          local.set 1
          br 2 (;@1;)
        else
          local.get 0
          local.get 2
          local.get 4
          i32.sub
          local.tee 6
          local.get 3
          local.get 5
          i32.sub
          local.tee 3
          local.get 3
          local.get 6
          i32.gt_s
          select
          local.tee 3
          if (result i32)  ;; label = @4
            local.get 3
            if  ;; label = @5
              local.get 5
              local.get 1
              local.get 3
              memory.copy
            end
            local.get 0
            i32.load offset=24
          else
            local.get 5
          end
          local.get 3
          i32.add
          i32.store offset=24
          local.get 3
          local.get 4
          i32.add
          local.set 4
          local.get 1
          local.get 3
          i32.add
          local.set 1
          br 2 (;@1;)
        end
        unreachable
      end
    end
    local.get 4)
  ;; Function 11199
  ;; Public source: std::__2::basic_streambuf<char, std::__2::char_traits<char>>::uflow() | match: exact
  ;; Initial table slot: 9066
  (func $fn_11199 (type 1) (param i32) (result i32)
    (local i32 i32)
    i32.const -1
    local.set 1
    local.get 0
    local.get 0
    i32.load
    i32.load offset=36
    call_indirect (type 1)
    i32.const -1
    i32.ne
    if  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 2
      i32.load8_u
      local.set 1
      local.get 0
      local.get 2
      i32.const 1
      i32.add
      i32.store offset=12
    end
    local.get 1)

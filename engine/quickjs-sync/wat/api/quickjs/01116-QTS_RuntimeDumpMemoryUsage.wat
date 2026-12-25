  ;; Function 1116
  ;; Exports: A = QTS_RuntimeDumpMemoryUsage
  (func $QTS_RuntimeDumpMemoryUsage (type 4) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 1072
    i32.sub
    local.tee 1
    global.set 0
    block (result i32)  ;; label = @1
      i32.const 1024
      call $malloc
      local.tee 8
      local.set 4
      i32.const 4552
      i32.const 43
      call $via_QTS_RuntimeDumpMemoryUsage_444
      local.set 5
      block  ;; label = @2
        block  ;; label = @3
          i32.const 18745
          i32.const 119
          call $via_QTS_RuntimeDumpMemoryUsage_444
          i32.eqz
          if  ;; label = @4
            i32.const 88256
            i32.const 28
            i32.store
            br 1 (;@3;)
          end
          i32.const 1200
          i32.const 2224
          local.get 4
          select
          call $malloc
          local.tee 2
          br_if 1 (;@2;)
        end
        i32.const 0
        br 1 (;@1;)
      end
      local.get 2
      i32.const 0
      i32.const 164
      call $fn_520
      local.get 2
      i32.const -1
      i32.store offset=80
      local.get 2
      i32.const -1
      i32.store offset=60
      local.get 2
      local.get 2
      i32.const 144
      i32.add
      i32.store offset=84
      local.get 2
      i32.const 1024
      i32.store offset=48
      local.get 2
      local.get 2
      i32.const 172
      i32.add
      i32.store offset=44
      local.get 4
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 1196
        i32.add
        local.tee 4
        i32.const 0
        i32.const 1024
        call $fn_520
      end
      local.get 2
      i32.const 119
      i32.store offset=160
      local.get 2
      i32.const 1024
      i32.store offset=152
      local.get 2
      local.get 4
      i32.store offset=156
      block  ;; label = @2
        local.get 5
        i32.eqz
        if  ;; label = @3
          local.get 2
          i32.const 4
          i32.store
          br 1 (;@2;)
        end
        local.get 4
        i32.const 0
        i32.store8
      end
      local.get 2
      i32.const 1
      i32.store offset=40
      local.get 2
      i32.const 2
      i32.store offset=36
      local.get 2
      i32.const 3
      i32.store offset=32
      local.get 2
      i32.const 4
      i32.store offset=12
      i32.const 88973
      i32.load8_u
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const -1
        i32.store offset=76
      end
      local.get 2
      i32.const 88836
      i32.load
      local.tee 4
      i32.store offset=56
      local.get 4
      if  ;; label = @2
        local.get 4
        local.get 2
        i32.store offset=52
      end
      i32.const 88836
      local.get 2
      i32.store
      local.get 2
    end
    local.set 2
    local.get 0
    local.get 1
    i32.const 544
    i32.add
    call $fn_719
    local.get 1
    i32.const 32
    i32.store offset=528
    local.get 1
    local.get 1
    i64.load offset=552
    i64.store offset=536
    local.get 2
    i32.const 24599
    local.get 1
    i32.const 528
    i32.add
    call $via_QTS_RuntimeDumpMemoryUsage_157
    local.get 0
    if  ;; label = @1
      local.get 0
      i32.const 16
      i32.add
      local.set 5
      loop  ;; label = @2
        local.get 3
        i32.const 5
        i32.ne
        if  ;; label = @3
          local.get 5
          local.get 3
          i32.const 3
          i32.shl
          local.tee 9
          i32.load offset=25428
          local.tee 4
          local.get 0
          i32.load
          call_indirect (type 3)
          local.tee 6
          if  ;; label = @4
            local.get 4
            local.get 6
            local.get 0
            i32.load offset=12
            call_indirect (type 4)
            local.tee 10
            i32.le_u
            if  ;; label = @5
              local.get 1
              local.get 9
              i32.const 25424
              i32.add
              i32.load
              i32.store offset=520
              local.get 1
              local.get 4
              i32.store offset=512
              local.get 1
              local.get 10
              local.get 4
              i32.sub
              i32.store offset=516
              local.get 2
              i32.const 24185
              local.get 1
              i32.const 512
              i32.add
              call $via_QTS_RuntimeDumpMemoryUsage_157
              i32.const 1
              local.set 7
            end
            local.get 5
            local.get 6
            local.get 0
            i32.load offset=4
            call_indirect (type 0)
          end
          local.get 3
          i32.const 1
          i32.add
          local.set 3
          br 1 (;@2;)
        end
      end
      local.get 7
      i32.eqz
      if  ;; label = @2
        i32.const 24203
        i32.const 33
        local.get 2
        call $via_QTS_RuntimeDumpMemoryUsage_814
      end
      local.get 1
      i32.const 816
      i32.add
      i32.const 0
      i32.const 252
      memory.fill
      local.get 0
      i32.const 84
      i32.add
      local.set 3
      local.get 0
      i32.const 80
      i32.add
      local.set 4
      loop  ;; label = @2
        local.get 4
        local.get 3
        i32.load
        local.tee 3
        i32.ne
        if  ;; label = @3
          local.get 3
          i32.const 4
          i32.sub
          i32.load8_u
          i32.const 15
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.const 816
            i32.add
            i32.const 62
            local.get 3
            i32.const 2
            i32.sub
            i32.load16_u
            local.tee 5
            local.get 5
            i32.const 62
            i32.ge_u
            select
            i32.const 2
            i32.shl
            i32.add
            local.tee 5
            local.get 5
            i32.load
            i32.const 1
            i32.add
            i32.store
          end
          local.get 3
          i32.const 4
          i32.add
          local.set 3
          br 1 (;@2;)
        end
      end
      i32.const 24134
      i32.const 18
      local.get 2
      call $via_QTS_RuntimeDumpMemoryUsage_814
      local.get 1
      i32.load offset=816
      local.tee 3
      if  ;; label = @2
        local.get 1
        i32.const 14809
        i32.store offset=504
        local.get 1
        i32.const 0
        i32.store offset=500
        local.get 1
        local.get 3
        i32.store offset=496
        local.get 2
        i32.const 24168
        local.get 1
        i32.const 496
        i32.add
        call $via_QTS_RuntimeDumpMemoryUsage_157
      end
      i32.const 1
      local.set 3
      loop  ;; label = @2
        local.get 3
        i32.const 62
        i32.ne
        if  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.const 816
            i32.add
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            local.get 0
            i32.load offset=64
            i32.ge_s
            br_if 0 (;@4;)
            local.get 1
            local.get 0
            local.get 1
            i32.const 752
            i32.add
            local.get 0
            i32.load offset=68
            local.get 3
            i32.const 24
            i32.mul
            i32.add
            i32.load offset=4
            call $fn_133
            i32.store offset=488
            local.get 1
            local.get 3
            i32.store offset=484
            local.get 1
            local.get 4
            i32.store offset=480
            local.get 2
            i32.const 24168
            local.get 1
            i32.const 480
            i32.add
            call $via_QTS_RuntimeDumpMemoryUsage_157
          end
          local.get 3
          i32.const 1
          i32.add
          local.set 3
          br 1 (;@2;)
        end
      end
      local.get 1
      i32.load offset=1064
      local.tee 0
      if  ;; label = @2
        local.get 1
        i32.const 9706
        i32.store offset=472
        local.get 1
        i32.const 0
        i32.store offset=468
        local.get 1
        local.get 0
        i32.store offset=464
        local.get 2
        i32.const 24168
        local.get 1
        i32.const 464
        i32.add
        call $via_QTS_RuntimeDumpMemoryUsage_157
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load offset=76
          local.tee 0
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            local.get 0
            i32.eqz
            br_if 1 (;@3;)
            i32.const 88864
            i32.load
            local.get 0
            i32.const 1073741823
            i32.and
            i32.ne
            br_if 1 (;@3;)
          end
          block  ;; label = @4
            local.get 2
            i32.load offset=80
            i32.const 10
            i32.eq
            br_if 0 (;@4;)
            local.get 2
            i32.load offset=20
            local.tee 0
            local.get 2
            i32.load offset=16
            i32.eq
            br_if 0 (;@4;)
            local.get 2
            local.get 0
            i32.const 1
            i32.add
            i32.store offset=20
            local.get 0
            i32.const 10
            i32.store8
            br 2 (;@2;)
          end
          local.get 2
          i32.const 10
          call $via_QTS_RuntimeDumpMemoryUsage_860
          br 1 (;@2;)
        end
        local.get 2
        local.get 2
        i32.load offset=76
        local.tee 0
        i32.const 1073741823
        local.get 0
        select
        i32.store offset=76
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.load offset=80
            i32.const 10
            i32.eq
            br_if 0 (;@4;)
            local.get 2
            i32.load offset=20
            local.tee 0
            local.get 2
            i32.load offset=16
            i32.eq
            br_if 0 (;@4;)
            local.get 2
            local.get 0
            i32.const 1
            i32.add
            i32.store offset=20
            local.get 0
            i32.const 10
            i32.store8
            br 1 (;@3;)
          end
          local.get 2
          i32.const 10
          call $via_QTS_RuntimeDumpMemoryUsage_860
        end
        local.get 2
        i32.load offset=76
        drop
        local.get 2
        i32.const 0
        i32.store offset=76
      end
    end
    local.get 1
    i32.const 20270
    i32.store offset=456
    local.get 1
    i32.const 19366
    i32.store offset=452
    local.get 1
    i32.const 20295
    i32.store offset=448
    local.get 2
    i32.const 24153
    local.get 1
    i32.const 448
    i32.add
    call $via_QTS_RuntimeDumpMemoryUsage_157
    local.get 1
    i64.load offset=568
    local.tee 11
    i64.eqz
    i32.eqz
    if  ;; label = @1
      local.get 1
      local.get 1
      i64.load offset=544
      local.tee 12
      i64.store offset=432
      local.get 1
      local.get 11
      i64.store offset=424
      local.get 1
      local.get 12
      f64.convert_i64_s
      local.get 11
      f64.convert_i64_s
      f64.div
      f64.store offset=440
      local.get 1
      i32.const 17884
      i32.store offset=416
      local.get 2
      i32.const 24429
      local.get 1
      i32.const 416
      i32.add
      call $via_QTS_RuntimeDumpMemoryUsage_176
      local.get 1
      i32.const 8
      i32.store offset=392
      local.get 1
      local.get 1
      i64.load offset=560
      local.tee 11
      i64.store offset=384
      local.get 1
      local.get 1
      i64.load offset=544
      local.get 11
      i64.sub
      f64.convert_i64_s
      local.get 1
      i64.load offset=576
      local.tee 11
      f64.convert_i64_s
      f64.div
      f64.store offset=400
      local.get 1
      i32.const 17901
      i32.store offset=368
      local.get 1
      local.get 11
      i64.store offset=376
      local.get 2
      i32.const 24467
      local.get 1
      i32.const 368
      i32.add
      call $via_QTS_RuntimeDumpMemoryUsage_176
    end
    local.get 1
    i64.load offset=584
    local.tee 11
    i64.eqz
    i32.eqz
    if  ;; label = @1
      local.get 1
      local.get 1
      i64.load offset=592
      local.tee 12
      i64.store offset=352
      local.get 1
      local.get 11
      i64.store offset=344
      local.get 1
      local.get 12
      f64.convert_i64_s
      local.get 11
      f64.convert_i64_s
      f64.div
      f64.store offset=360
      local.get 1
      i32.const 7806
      i32.store offset=336
      local.get 2
      i32.const 24392
      local.get 1
      i32.const 336
      i32.add
      call $via_QTS_RuntimeDumpMemoryUsage_176
    end
    local.get 1
    i64.load offset=600
    local.tee 11
    i64.eqz
    i32.eqz
    if  ;; label = @1
      local.get 1
      local.get 1
      i64.load offset=608
      local.tee 12
      i64.store offset=320
      local.get 1
      local.get 11
      i64.store offset=312
      local.get 1
      local.get 12
      f64.convert_i64_s
      local.get 11
      f64.convert_i64_s
      f64.div
      f64.store offset=328
      local.get 1
      i32.const 7957
      i32.store offset=304
      local.get 2
      i32.const 24522
      local.get 1
      i32.const 304
      i32.add
      call $via_QTS_RuntimeDumpMemoryUsage_176
    end
    local.get 1
    i64.load offset=616
    local.tee 11
    i64.eqz
    i32.eqz
    if  ;; label = @1
      local.get 1
      local.get 1
      i64.load offset=624
      local.tee 12
      i64.store offset=288
      local.get 1
      local.get 11
      i64.store offset=280
      local.get 1
      local.get 12
      f64.convert_i64_s
      local.get 11
      f64.convert_i64_s
      f64.div
      f64.store offset=296
      local.get 1
      i32.const 7248
      i32.store offset=272
      local.get 2
      i32.const 24312
      local.get 1
      i32.const 272
      i32.add
      call $via_QTS_RuntimeDumpMemoryUsage_176
      local.get 1
      local.get 1
      i64.load offset=640
      i64.store offset=256
      local.get 1
      local.get 1
      i64.load offset=632
      local.tee 11
      f64.convert_i64_s
      local.get 1
      i64.load offset=616
      f64.convert_i64_s
      f64.div
      f64.store offset=264
      local.get 1
      i32.const 8262
      i32.store offset=240
      local.get 1
      local.get 11
      i64.store offset=248
      local.get 2
      i32.const 24312
      local.get 1
      i32.const 240
      i32.add
      call $via_QTS_RuntimeDumpMemoryUsage_176
      local.get 1
      local.get 1
      i64.load offset=656
      local.tee 11
      i64.store offset=224
      local.get 1
      local.get 11
      f64.convert_i64_s
      local.get 1
      i64.load offset=648
      local.tee 11
      f64.convert_i64_s
      f64.div
      f64.store offset=232
      local.get 1
      i32.const 8098
      i32.store offset=208
      local.get 1
      local.get 11
      i64.store offset=216
      local.get 2
      i32.const 24561
      local.get 1
      i32.const 208
      i32.add
      call $via_QTS_RuntimeDumpMemoryUsage_176
    end
    block  ;; label = @1
      local.get 1
      i64.load offset=664
      local.tee 11
      i64.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i64.load offset=672
      i64.store offset=192
      local.get 1
      i32.const 7719
      i32.store offset=176
      local.get 1
      local.get 11
      i64.store offset=184
      local.get 2
      i32.const 24250
      local.get 1
      i32.const 176
      i32.add
      call $via_QTS_RuntimeDumpMemoryUsage_157
      local.get 1
      local.get 1
      i64.load offset=680
      local.tee 11
      i64.store offset=160
      local.get 1
      local.get 11
      f64.convert_i64_s
      local.get 1
      i64.load offset=664
      local.tee 11
      f64.convert_i64_s
      f64.div
      f64.store offset=168
      local.get 1
      i32.const 16156
      i32.store offset=144
      local.get 1
      local.get 11
      i64.store offset=152
      local.get 2
      i32.const 24351
      local.get 1
      i32.const 144
      i32.add
      call $via_QTS_RuntimeDumpMemoryUsage_176
      local.get 1
      i64.load offset=688
      local.tee 11
      i64.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i64.load offset=696
      local.tee 12
      i64.store offset=128
      local.get 1
      local.get 11
      i64.store offset=120
      local.get 1
      local.get 12
      f64.convert_i64_s
      local.get 11
      f64.convert_i64_s
      f64.div
      f64.store offset=136
      local.get 1
      i32.const 14858
      i32.store offset=112
      local.get 2
      i32.const 24351
      local.get 1
      i32.const 112
      i32.add
      call $via_QTS_RuntimeDumpMemoryUsage_176
    end
    local.get 1
    i64.load offset=704
    local.tee 11
    i64.eqz
    i32.eqz
    if  ;; label = @1
      local.get 1
      local.get 11
      i64.store offset=104
      local.get 1
      i32.const 7738
      i32.store offset=96
      local.get 2
      i32.const 24237
      local.get 1
      i32.const 96
      i32.add
      call $via_QTS_RuntimeDumpMemoryUsage_157
    end
    block  ;; label = @1
      local.get 1
      i64.load offset=712
      local.tee 11
      i64.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 11
      i64.store offset=88
      local.get 1
      i32.const 7025
      i32.store offset=80
      local.get 2
      i32.const 24237
      local.get 1
      i32.const 80
      i32.add
      call $via_QTS_RuntimeDumpMemoryUsage_157
      local.get 1
      i64.load offset=720
      local.tee 11
      i64.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 11
      i64.store offset=72
      local.get 1
      i32.const 7018
      i32.store offset=64
      local.get 2
      i32.const 24237
      local.get 1
      i32.const -64
      i32.sub
      call $via_QTS_RuntimeDumpMemoryUsage_157
      local.get 1
      local.get 1
      i64.load offset=728
      local.tee 11
      i64.const 3
      i64.shl
      i64.store offset=48
      local.get 1
      local.get 11
      f64.convert_i64_s
      local.get 1
      i64.load offset=720
      f64.convert_i64_s
      f64.div
      f64.store offset=56
      local.get 1
      i32.const 7193
      i32.store offset=32
      local.get 1
      local.get 11
      i64.store offset=40
      local.get 2
      i32.const 24269
      local.get 1
      i32.const 32
      i32.add
      call $via_QTS_RuntimeDumpMemoryUsage_176
    end
    local.get 1
    i64.load offset=736
    local.tee 11
    i64.eqz
    i32.eqz
    if  ;; label = @1
      local.get 1
      local.get 1
      i64.load offset=744
      i64.store offset=16
      local.get 1
      i32.const 7241
      i32.store
      local.get 1
      local.get 11
      i64.store offset=8
      local.get 2
      i32.const 24250
      local.get 1
      call $via_QTS_RuntimeDumpMemoryUsage_157
    end
    local.get 2
    i32.load offset=76
    drop
    local.get 2
    call $via_QTS_RuntimeDumpMemoryUsage_437
    drop
    local.get 2
    local.get 2
    i32.load offset=12
    call_indirect (type 4)
    drop
    local.get 2
    i32.load8_u
    i32.const 1
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 2
      i32.load offset=56
      local.set 0
      local.get 2
      i32.load offset=52
      local.tee 3
      if  ;; label = @2
        local.get 3
        local.get 0
        i32.store offset=56
      end
      local.get 0
      if  ;; label = @2
        local.get 0
        local.get 3
        i32.store offset=52
      end
      local.get 2
      i32.const 88836
      i32.load
      i32.eq
      if  ;; label = @2
        i32.const 88836
        local.get 0
        i32.store
      end
      local.get 2
      i32.load offset=96
      call $free
      local.get 2
      call $free
    end
    local.get 1
    i32.const 1072
    i32.add
    global.set 0
    local.get 8)

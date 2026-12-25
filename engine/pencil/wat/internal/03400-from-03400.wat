  ;; Function 3400
  ;; Public source: SkSL::ModuleLoader::loadGPUModule(SkSL::Compiler*) | src/sksl/SkSLModuleLoader.cpp | match: close
  (func $fn_3400 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 3
      i32.load offset=20
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 3
        i32.load offset=16
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=12
        local.set 3
        local.get 2
        i32.const 20
        i32.add
        local.tee 4
        i32.const 2
        call $fn_1122
        local.get 1
        i32.const 0
        i32.const 2
        local.get 4
        local.get 3
        call $fn_1121
        local.set 3
        local.get 0
        i32.load offset=4
        i32.const 16
        i32.add
        local.get 3
        call $fn_647
        local.get 2
        i32.load8_s offset=31
        i32.const 0
        i32.ge_s
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=28
        drop
        local.get 2
        i32.load offset=20
        call $free
      end
      local.get 0
      i32.load offset=4
      i32.load offset=16
      local.set 3
      local.get 2
      i32.const 8
      i32.add
      local.tee 4
      i32.const 5
      call $fn_1122
      local.get 1
      i32.const 0
      i32.const 5
      local.get 4
      local.get 3
      call $fn_1121
      local.set 1
      local.get 0
      i32.load offset=4
      i32.const 20
      i32.add
      local.get 1
      call $fn_647
      local.get 2
      i32.load8_s offset=19
      i32.const 0
      i32.ge_s
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=16
      drop
      local.get 2
      i32.load offset=8
      call $free
    end
    local.get 0
    i32.load offset=4
    i32.load offset=20
    local.get 2
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 3401
  ;; Public source: SkSL::BuiltinTypes::Get() | src/sksl/SkSLBuiltinTypes.cpp | match: close
  (func $fn_3401 (type 19) (result i32)
    (local i32 i32 i32 v128)
    block  ;; label = @1
      i32.const 1854108
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1854108
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      global.get 0
      i32.const 1504
      i32.sub
      local.tee 0
      global.set 0
      local.get 0
      i32.const 5
      i32.store offset=1500
      local.get 0
      i32.const 32022
      i32.store offset=1496
      local.get 0
      local.get 0
      i64.load offset=1496 align=4
      i64.store offset=728
      i32.const 1853648
      local.get 0
      i32.const 728
      i32.add
      i32.const 58004
      i32.const 0
      i32.const 10
      i32.const 32
      call $fn_1524
      local.tee 1
      i32.store
      local.get 0
      i32.const 6
      i32.store offset=1492
      local.get 0
      i32.const 106058
      i32.store offset=1488
      local.get 0
      local.get 0
      i64.load offset=1488 align=4
      i64.store offset=720
      i32.const 1853652
      local.get 0
      i32.const 720
      i32.add
      i32.const 106138
      local.get 1
      i32.const 2
      call $fn_648
      i32.store
      local.get 0
      i32.const 6
      i32.store offset=1484
      local.get 0
      i32.const 105806
      i32.store offset=1480
      i32.const 1853648
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1480 align=4
      i64.store offset=712
      i32.const 1853656
      local.get 0
      i32.const 712
      i32.add
      i32.const 105875
      local.get 1
      i32.const 3
      call $fn_648
      i32.store
      local.get 0
      i32.const 6
      i32.store offset=1476
      local.get 0
      i32.const 105568
      i32.store offset=1472
      i32.const 1853648
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1472 align=4
      i64.store offset=704
      i32.const 1853660
      local.get 0
      i32.const 704
      i32.add
      i32.const 105613
      local.get 1
      i32.const 4
      call $fn_648
      i32.store
      local.get 0
      i32.const 4
      i32.store offset=1468
      local.get 0
      i32.const 57686
      i32.store offset=1464
      local.get 0
      local.get 0
      i64.load offset=1464 align=4
      i64.store offset=696
      i32.const 1853664
      local.get 0
      i32.const 696
      i32.add
      i32.const 57023
      i32.const 0
      i32.const 9
      i32.const 16
      call $fn_1524
      local.tee 1
      i32.store
      local.get 0
      i32.const 5
      i32.store offset=1460
      local.get 0
      i32.const 106135
      i32.store offset=1456
      local.get 0
      local.get 0
      i64.load offset=1456 align=4
      i64.store offset=688
      i32.const 1853668
      local.get 0
      i32.const 688
      i32.add
      i32.const 106127
      local.get 1
      i32.const 2
      call $fn_648
      i32.store
      local.get 0
      i32.const 5
      i32.store offset=1452
      local.get 0
      i32.const 105872
      i32.store offset=1448
      i32.const 1853664
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1448 align=4
      i64.store offset=680
      i32.const 1853672
      local.get 0
      i32.const 680
      i32.add
      i32.const 105869
      local.get 1
      i32.const 3
      call $fn_648
      i32.store
      local.get 0
      i32.const 5
      i32.store offset=1444
      local.get 0
      i32.const 105610
      i32.store offset=1440
      i32.const 1853664
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1440 align=4
      i64.store offset=672
      i32.const 1853676
      local.get 0
      i32.const 672
      i32.add
      i32.const 105607
      local.get 1
      i32.const 4
      call $fn_648
      i32.store
      local.get 0
      i32.const 3
      i32.store offset=1436
      local.get 0
      i32.const 29687
      i32.store offset=1432
      local.get 0
      local.get 0
      i64.load offset=1432 align=4
      i64.store offset=664
      i32.const 1853680
      local.get 0
      i32.const 664
      i32.add
      i32.const 54217
      i32.const 1
      i32.const 7
      i32.const 32
      call $fn_1524
      local.tee 1
      i32.store
      local.get 0
      i32.const 4
      i32.store offset=1428
      local.get 0
      i32.const 106053
      i32.store offset=1424
      local.get 0
      local.get 0
      i64.load offset=1424 align=4
      i64.store offset=656
      i32.const 1853684
      local.get 0
      i32.const 656
      i32.add
      i32.const 106119
      local.get 1
      i32.const 2
      call $fn_648
      i32.store
      local.get 0
      i32.const 4
      i32.store offset=1420
      local.get 0
      i32.const 105801
      i32.store offset=1416
      i32.const 1853680
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1416 align=4
      i64.store offset=648
      i32.const 1853688
      local.get 0
      i32.const 648
      i32.add
      i32.const 105861
      local.get 1
      i32.const 3
      call $fn_648
      i32.store
      local.get 0
      i32.const 4
      i32.store offset=1412
      local.get 0
      i32.const 105563
      i32.store offset=1408
      i32.const 1853680
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1408 align=4
      i64.store offset=640
      i32.const 1853692
      local.get 0
      i32.const 640
      i32.add
      i32.const 105604
      local.get 1
      i32.const 4
      call $fn_648
      i32.store
      local.get 0
      i32.const 4
      i32.store offset=1404
      local.get 0
      i32.const 29615
      i32.store offset=1400
      local.get 0
      local.get 0
      i64.load offset=1400 align=4
      i64.store offset=632
      i32.const 1853696
      local.get 0
      i32.const 632
      i32.add
      i32.const 76743
      i32.const 2
      i32.const 6
      i32.const 32
      call $fn_1524
      local.tee 1
      i32.store
      local.get 0
      i32.const 5
      i32.store offset=1396
      local.get 0
      i32.const 106052
      i32.store offset=1392
      local.get 0
      local.get 0
      i64.load offset=1392 align=4
      i64.store offset=624
      i32.const 1853700
      local.get 0
      i32.const 624
      i32.add
      i32.const 106200
      local.get 1
      i32.const 2
      call $fn_648
      i32.store
      local.get 0
      i32.const 5
      i32.store offset=1388
      local.get 0
      i32.const 105800
      i32.store offset=1384
      i32.const 1853696
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1384 align=4
      i64.store offset=616
      i32.const 1853704
      local.get 0
      i32.const 616
      i32.add
      i32.const 105941
      local.get 1
      i32.const 3
      call $fn_648
      i32.store
      local.get 0
      i32.const 5
      i32.store offset=1380
      local.get 0
      i32.const 105562
      i32.store offset=1376
      i32.const 1853696
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1376 align=4
      i64.store offset=608
      i32.const 1853708
      local.get 0
      i32.const 608
      i32.add
      i32.const 105640
      local.get 1
      i32.const 4
      call $fn_648
      i32.store
      local.get 0
      i32.const 5
      i32.store offset=1372
      local.get 0
      i32.const 29243
      i32.store offset=1368
      local.get 0
      local.get 0
      i64.load offset=1368 align=4
      i64.store offset=600
      i32.const 1853712
      local.get 0
      i32.const 600
      i32.add
      i32.const 38179
      i32.const 1
      i32.const 4
      i32.const 16
      call $fn_1524
      local.tee 1
      i32.store
      local.get 0
      i32.const 6
      i32.store offset=1364
      local.get 0
      i32.const 106045
      i32.store offset=1360
      local.get 0
      local.get 0
      i64.load offset=1360 align=4
      i64.store offset=592
      i32.const 1853716
      local.get 0
      i32.const 592
      i32.add
      i32.const 106070
      local.get 1
      i32.const 2
      call $fn_648
      i32.store
      local.get 0
      i32.const 6
      i32.store offset=1356
      local.get 0
      i32.const 105793
      i32.store offset=1352
      i32.const 1853712
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1352 align=4
      i64.store offset=584
      i32.const 1853720
      local.get 0
      i32.const 584
      i32.add
      i32.const 105820
      local.get 1
      i32.const 3
      call $fn_648
      i32.store
      local.get 0
      i32.const 6
      i32.store offset=1348
      local.get 0
      i32.const 105555
      i32.store offset=1344
      i32.const 1853712
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1344 align=4
      i64.store offset=576
      i32.const 1853724
      local.get 0
      i32.const 576
      i32.add
      i32.const 105580
      local.get 1
      i32.const 4
      call $fn_648
      i32.store
      local.get 0
      i32.const 6
      i32.store offset=1340
      local.get 0
      i32.const 29220
      i32.store offset=1336
      local.get 0
      local.get 0
      i64.load offset=1336 align=4
      i64.store offset=568
      i32.const 1853728
      local.get 0
      i32.const 568
      i32.add
      i32.const 72629
      i32.const 2
      i32.const 3
      i32.const 16
      call $fn_1524
      local.tee 1
      i32.store
      local.get 0
      i32.const 7
      i32.store offset=1332
      local.get 0
      i32.const 106044
      i32.store offset=1328
      local.get 0
      local.get 0
      i64.load offset=1328 align=4
      i64.store offset=560
      i32.const 1853732
      local.get 0
      i32.const 560
      i32.add
      i32.const 106197
      local.get 1
      i32.const 2
      call $fn_648
      i32.store
      local.get 0
      i32.const 7
      i32.store offset=1324
      local.get 0
      i32.const 105792
      i32.store offset=1320
      i32.const 1853728
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1320 align=4
      i64.store offset=552
      i32.const 1853736
      local.get 0
      i32.const 552
      i32.add
      i32.const 105927
      local.get 1
      i32.const 3
      call $fn_648
      i32.store
      local.get 0
      i32.const 7
      i32.store offset=1316
      local.get 0
      i32.const 105554
      i32.store offset=1312
      i32.const 1853728
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1312 align=4
      i64.store offset=544
      i32.const 1853740
      local.get 0
      i32.const 544
      i32.add
      i32.const 105637
      local.get 1
      i32.const 4
      call $fn_648
      i32.store
      local.get 0
      i32.const 4
      i32.store offset=1308
      local.get 0
      i32.const 51402
      i32.store offset=1304
      local.get 0
      local.get 0
      i64.load offset=1304 align=4
      i64.store offset=536
      i32.const 1853744
      local.get 0
      i32.const 536
      i32.add
      i32.const 69328
      i32.const 3
      i32.const 0
      i32.const 1
      call $fn_1524
      local.tee 1
      i32.store
      local.get 0
      i32.const 5
      i32.store offset=1300
      local.get 0
      i32.const 106078
      i32.store offset=1296
      local.get 0
      local.get 0
      i64.load offset=1296 align=4
      i64.store offset=528
      i32.const 1853748
      local.get 0
      i32.const 528
      i32.add
      i32.const 106194
      local.get 1
      i32.const 2
      call $fn_648
      i32.store
      local.get 0
      i32.const 5
      i32.store offset=1292
      local.get 0
      i32.const 105855
      i32.store offset=1288
      i32.const 1853744
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1288 align=4
      i64.store offset=520
      i32.const 1853752
      local.get 0
      i32.const 520
      i32.add
      i32.const 105924
      local.get 1
      i32.const 3
      call $fn_648
      i32.store
      local.get 0
      i32.const 5
      i32.store offset=1284
      local.get 0
      i32.const 105598
      i32.store offset=1280
      i32.const 1853744
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1280 align=4
      i64.store offset=512
      i32.const 1853756
      local.get 0
      i32.const 512
      i32.add
      i32.const 105634
      local.get 1
      i32.const 4
      call $fn_648
      i32.store
      i32.const 1853760
      i32.const 80273
      i32.const 75180
      i32.const 5
      call $fn_1366
      i32.store
      i32.const 1853764
      i32.const 316436
      i32.const 75046
      i32.const 5
      call $fn_1366
      i32.store
      i32.const 1853768
      i32.const 64362
      i32.const 27444
      i32.const 12
      call $fn_1366
      i32.store
      i32.const 1853772
      i32.const 52366
      i32.const 1853648
      i32.load
      i32.const 8
      call $fn_5447
      i32.store
      i32.const 1853776
      i32.const 52354
      i32.const 1853680
      i32.load
      i32.const 5
      call $fn_5447
      i32.store
      local.get 0
      i32.const 8
      i32.store offset=1276
      local.get 0
      i32.const 106020
      i32.store offset=1272
      i32.const 1853648
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1272 align=4
      i64.store offset=504
      i32.const 1853780
      local.get 0
      i32.const 504
      i32.add
      i32.const 106230
      local.get 1
      i32.const 2
      i32.const 2
      call $fn_721
      i32.store
      local.get 0
      i32.const 8
      i32.store offset=1268
      local.get 0
      i32.const 105768
      i32.store offset=1264
      i32.const 1853648
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1264 align=4
      i64.store offset=496
      i32.const 1853784
      local.get 0
      i32.const 496
      i32.add
      i32.const 105968
      local.get 1
      i32.const 2
      i32.const 3
      call $fn_721
      i32.store
      local.get 0
      i32.const 8
      i32.store offset=1260
      local.get 0
      i32.const 105530
      i32.store offset=1256
      i32.const 1853648
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1256 align=4
      i64.store offset=488
      i32.const 1853788
      local.get 0
      i32.const 488
      i32.add
      i32.const 105674
      local.get 1
      i32.const 2
      i32.const 4
      call $fn_721
      i32.store
      local.get 0
      i32.const 8
      i32.store offset=1252
      local.get 0
      i32.const 105996
      i32.store offset=1248
      i32.const 1853648
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1248 align=4
      i64.store offset=480
      i32.const 1853792
      local.get 0
      i32.const 480
      i32.add
      i32.const 106222
      local.get 1
      i32.const 3
      i32.const 2
      call $fn_721
      i32.store
      local.get 0
      i32.const 8
      i32.store offset=1244
      local.get 0
      i32.const 105744
      i32.store offset=1240
      i32.const 1853648
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1240 align=4
      i64.store offset=472
      i32.const 1853796
      local.get 0
      i32.const 472
      i32.add
      i32.const 105956
      local.get 1
      i32.const 3
      i32.const 3
      call $fn_721
      i32.store
      local.get 0
      i32.const 8
      i32.store offset=1236
      local.get 0
      i32.const 105506
      i32.store offset=1232
      i32.const 1853648
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1232 align=4
      i64.store offset=464
      i32.const 1853800
      local.get 0
      i32.const 464
      i32.add
      i32.const 105666
      local.get 1
      i32.const 3
      i32.const 4
      call $fn_721
      i32.store
      local.get 0
      i32.const 8
      i32.store offset=1228
      local.get 0
      i32.const 105972
      i32.store offset=1224
      i32.const 1853648
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1224 align=4
      i64.store offset=456
      i32.const 1853804
      local.get 0
      i32.const 456
      i32.add
      i32.const 106207
      local.get 1
      i32.const 4
      i32.const 2
      call $fn_721
      i32.store
      local.get 0
      i32.const 8
      i32.store offset=1220
      local.get 0
      i32.const 105720
      i32.store offset=1216
      i32.const 1853648
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1216 align=4
      i64.store offset=448
      i32.const 1853808
      local.get 0
      i32.const 448
      i32.add
      i32.const 105948
      local.get 1
      i32.const 4
      i32.const 3
      call $fn_721
      i32.store
      local.get 0
      i32.const 8
      i32.store offset=1212
      local.get 0
      i32.const 105482
      i32.store offset=1208
      i32.const 1853648
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1208 align=4
      i64.store offset=440
      i32.const 1853812
      local.get 0
      i32.const 440
      i32.add
      i32.const 105658
      local.get 1
      i32.const 4
      i32.const 4
      call $fn_721
      i32.store
      local.get 0
      i32.const 7
      i32.store offset=1204
      local.get 0
      i32.const 106036
      i32.store offset=1200
      i32.const 1853664
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1200 align=4
      i64.store offset=432
      i32.const 1853816
      local.get 0
      i32.const 432
      i32.add
      i32.const 106226
      local.get 1
      i32.const 2
      i32.const 2
      call $fn_721
      i32.store
      local.get 0
      i32.const 7
      i32.store offset=1196
      local.get 0
      i32.const 105784
      i32.store offset=1192
      i32.const 1853664
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1192 align=4
      i64.store offset=424
      i32.const 1853820
      local.get 0
      i32.const 424
      i32.add
      i32.const 105964
      local.get 1
      i32.const 2
      i32.const 3
      call $fn_721
      i32.store
      local.get 0
      i32.const 7
      i32.store offset=1188
      local.get 0
      i32.const 105546
      i32.store offset=1184
      i32.const 1853664
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1184 align=4
      i64.store offset=416
      i32.const 1853824
      local.get 0
      i32.const 416
      i32.add
      i32.const 105670
      local.get 1
      i32.const 2
      i32.const 4
      call $fn_721
      i32.store
      local.get 0
      i32.const 7
      i32.store offset=1180
      local.get 0
      i32.const 106012
      i32.store offset=1176
      i32.const 1853664
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1176 align=4
      i64.store offset=408
      i32.const 1853828
      local.get 0
      i32.const 408
      i32.add
      i32.const 106218
      local.get 1
      i32.const 3
      i32.const 2
      call $fn_721
      i32.store
      local.get 0
      i32.const 7
      i32.store offset=1172
      local.get 0
      i32.const 105760
      i32.store offset=1168
      i32.const 1853664
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1168 align=4
      i64.store offset=400
      i32.const 1853832
      local.get 0
      i32.const 400
      i32.add
      i32.const 105952
      local.get 1
      i32.const 3
      i32.const 3
      call $fn_721
      i32.store
      local.get 0
      i32.const 7
      i32.store offset=1164
      local.get 0
      i32.const 105522
      i32.store offset=1160
      i32.const 1853664
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1160 align=4
      i64.store offset=392
      i32.const 1853836
      local.get 0
      i32.const 392
      i32.add
      i32.const 105662
      local.get 1
      i32.const 3
      i32.const 4
      call $fn_721
      i32.store
      local.get 0
      i32.const 7
      i32.store offset=1156
      local.get 0
      i32.const 105988
      i32.store offset=1152
      i32.const 1853664
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1152 align=4
      i64.store offset=384
      i32.const 1853840
      local.get 0
      i32.const 384
      i32.add
      i32.const 106203
      local.get 1
      i32.const 4
      i32.const 2
      call $fn_721
      i32.store
      local.get 0
      i32.const 7
      i32.store offset=1148
      local.get 0
      i32.const 105736
      i32.store offset=1144
      i32.const 1853664
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1144 align=4
      i64.store offset=376
      i32.const 1853844
      local.get 0
      i32.const 376
      i32.add
      i32.const 105944
      local.get 1
      i32.const 4
      i32.const 3
      call $fn_721
      i32.store
      local.get 0
      i32.const 7
      i32.store offset=1140
      local.get 0
      i32.const 105498
      i32.store offset=1136
      i32.const 1853664
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1136 align=4
      i64.store offset=368
      i32.const 1853848
      local.get 0
      i32.const 368
      i32.add
      i32.const 105654
      local.get 1
      i32.const 4
      i32.const 4
      call $fn_721
      i32.store
      local.get 0
      i32.const 4
      i32.store offset=1132
      local.get 0
      i32.const 106189
      i32.store offset=1128
      i32.const 1853652
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1128 align=4
      i64.store offset=360
      i32.const 1853852
      local.get 0
      i32.const 360
      i32.add
      local.get 1
      call $fn_420
      i32.store
      local.get 0
      i32.const 4
      i32.store offset=1124
      local.get 0
      i32.const 105919
      i32.store offset=1120
      i32.const 1853656
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1120 align=4
      i64.store offset=352
      i32.const 1853856
      local.get 0
      i32.const 352
      i32.add
      local.get 1
      call $fn_420
      i32.store
      local.get 0
      i32.const 4
      i32.store offset=1116
      local.get 0
      i32.const 105629
      i32.store offset=1112
      i32.const 1853660
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1112 align=4
      i64.store offset=344
      i32.const 1853860
      local.get 0
      i32.const 344
      i32.add
      local.get 1
      call $fn_420
      i32.store
      local.get 0
      i32.const 5
      i32.store offset=1108
      local.get 0
      i32.const 106182
      i32.store offset=1104
      i32.const 1853684
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1104 align=4
      i64.store offset=336
      i32.const 1853864
      local.get 0
      i32.const 336
      i32.add
      local.get 1
      call $fn_420
      i32.store
      local.get 0
      i32.const 5
      i32.store offset=1100
      local.get 0
      i32.const 105912
      i32.store offset=1096
      i32.const 1853688
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1096 align=4
      i64.store offset=328
      i32.const 1853868
      local.get 0
      i32.const 328
      i32.add
      local.get 1
      call $fn_420
      i32.store
      local.get 0
      i32.const 5
      i32.store offset=1092
      local.get 0
      i32.const 105622
      i32.store offset=1088
      i32.const 1853692
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1088 align=4
      i64.store offset=320
      i32.const 1853872
      local.get 0
      i32.const 320
      i32.add
      local.get 1
      call $fn_420
      i32.store
      local.get 0
      i32.const 5
      i32.store offset=1084
      local.get 0
      i32.const 106176
      i32.store offset=1080
      i32.const 1853700
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1080 align=4
      i64.store offset=312
      i32.const 1853876
      local.get 0
      i32.const 312
      i32.add
      local.get 1
      call $fn_420
      i32.store
      local.get 0
      i32.const 5
      i32.store offset=1076
      local.get 0
      i32.const 105906
      i32.store offset=1072
      i32.const 1853704
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1072 align=4
      i64.store offset=304
      i32.const 1853880
      local.get 0
      i32.const 304
      i32.add
      local.get 1
      call $fn_420
      i32.store
      local.get 0
      i32.const 5
      i32.store offset=1068
      local.get 0
      i32.const 105616
      i32.store offset=1064
      i32.const 1853708
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1064 align=4
      i64.store offset=296
      i32.const 1853884
      local.get 0
      i32.const 296
      i32.add
      local.get 1
      call $fn_420
      i32.store
      local.get 0
      i32.const 5
      i32.store offset=1060
      local.get 0
      i32.const 106188
      i32.store offset=1056
      i32.const 1853748
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1056 align=4
      i64.store offset=288
      i32.const 1853888
      local.get 0
      i32.const 288
      i32.add
      local.get 1
      call $fn_420
      i32.store
      local.get 0
      i32.const 5
      i32.store offset=1052
      local.get 0
      i32.const 105918
      i32.store offset=1048
      i32.const 1853752
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1048 align=4
      i64.store offset=280
      i32.const 1853892
      local.get 0
      i32.const 280
      i32.add
      local.get 1
      call $fn_420
      i32.store
      local.get 0
      i32.const 5
      i32.store offset=1044
      local.get 0
      i32.const 105628
      i32.store offset=1040
      i32.const 1853756
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1040 align=4
      i64.store offset=272
      i32.const 1853896
      local.get 0
      i32.const 272
      i32.add
      local.get 1
      call $fn_420
      i32.store
      local.get 0
      i32.const 4
      i32.store offset=1036
      local.get 0
      i32.const 106065
      i32.store offset=1032
      i32.const 1853780
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1032 align=4
      i64.store offset=264
      i32.const 1853900
      local.get 0
      i32.const 264
      i32.add
      local.get 1
      call $fn_420
      i32.store
      local.get 0
      i32.const 4
      i32.store offset=1028
      local.get 0
      i32.const 105813
      i32.store offset=1024
      i32.const 1853796
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1024 align=4
      i64.store offset=256
      i32.const 1853904
      local.get 0
      i32.const 256
      i32.add
      local.get 1
      call $fn_420
      i32.store
      local.get 0
      i32.const 4
      i32.store offset=1020
      local.get 0
      i32.const 105575
      i32.store offset=1016
      i32.const 1853812
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1016 align=4
      i64.store offset=248
      i32.const 1853908
      local.get 0
      i32.const 248
      i32.add
      local.get 1
      call $fn_420
      i32.store
      local.get 0
      i32.const 6
      i32.store offset=1012
      local.get 0
      i32.const 106029
      i32.store offset=1008
      i32.const 1853780
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1008 align=4
      i64.store offset=240
      i32.const 1853912
      local.get 0
      i32.const 240
      i32.add
      local.get 1
      call $fn_420
      i32.store
      local.get 0
      i32.const 6
      i32.store offset=1004
      local.get 0
      i32.const 105777
      i32.store offset=1000
      i32.const 1853784
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=1000 align=4
      i64.store offset=232
      i32.const 1853916
      local.get 0
      i32.const 232
      i32.add
      local.get 1
      call $fn_420
      i32.store
      local.get 0
      i32.const 6
      i32.store offset=996
      local.get 0
      i32.const 105539
      i32.store offset=992
      i32.const 1853788
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=992 align=4
      i64.store offset=224
      i32.const 1853920
      local.get 0
      i32.const 224
      i32.add
      local.get 1
      call $fn_420
      i32.store
      local.get 0
      i32.const 6
      i32.store offset=988
      local.get 0
      i32.const 106005
      i32.store offset=984
      i32.const 1853792
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=984 align=4
      i64.store offset=216
      i32.const 1853924
      local.get 0
      i32.const 216
      i32.add
      local.get 1
      call $fn_420
      i32.store
      local.get 0
      i32.const 6
      i32.store offset=980
      local.get 0
      i32.const 105753
      i32.store offset=976
      i32.const 1853796
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=976 align=4
      i64.store offset=208
      i32.const 1853928
      local.get 0
      i32.const 208
      i32.add
      local.get 1
      call $fn_420
      i32.store
      local.get 0
      i32.const 6
      i32.store offset=972
      local.get 0
      i32.const 105515
      i32.store offset=968
      i32.const 1853800
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=968 align=4
      i64.store offset=200
      i32.const 1853932
      local.get 0
      i32.const 200
      i32.add
      local.get 1
      call $fn_420
      i32.store
      local.get 0
      i32.const 6
      i32.store offset=964
      local.get 0
      i32.const 105981
      i32.store offset=960
      i32.const 1853804
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=960 align=4
      i64.store offset=192
      i32.const 1853936
      local.get 0
      i32.const 192
      i32.add
      local.get 1
      call $fn_420
      i32.store
      local.get 0
      i32.const 6
      i32.store offset=956
      local.get 0
      i32.const 105729
      i32.store offset=952
      i32.const 1853808
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=952 align=4
      i64.store offset=184
      i32.const 1853940
      local.get 0
      i32.const 184
      i32.add
      local.get 1
      call $fn_420
      i32.store
      local.get 0
      i32.const 6
      i32.store offset=948
      local.get 0
      i32.const 105491
      i32.store offset=944
      i32.const 1853812
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=944 align=4
      i64.store offset=176
      i32.const 1853944
      local.get 0
      i32.const 176
      i32.add
      local.get 1
      call $fn_420
      i32.store
      i32.const 1853948
      i32.const 60799
      i32.const 1
      i32.const 0
      i32.const 0
      call $fn_1365
      i32.store
      i32.const 1853952
      i32.const 72450
      i32.const 1
      i32.const 0
      i32.const 0
      call $fn_1365
      i32.store
      i32.const 1853956
      i32.const 31901
      i32.const 4
      i32.const 0
      i32.const 0
      call $fn_1365
      i32.store
      i32.const 1853960
      i32.const 79300
      i32.const 1
      i32.const 0
      i32.const 3
      call $fn_1365
      i32.store
      i32.const 1853964
      i32.const 79329
      i32.const 1
      i32.const 0
      i32.const 1
      call $fn_1365
      i32.store
      i32.const 1853968
      i32.const 79310
      i32.const 1
      i32.const 0
      i32.const 2
      call $fn_1365
      local.tee 1
      i32.store
      i32.const 1853964
      i32.load
      local.set 2
      local.get 0
      local.get 1
      i32.store offset=836
      local.get 0
      local.get 2
      i32.store offset=832
      i32.const 1853960
      i32.load
      local.set 2
      local.get 0
      i32.const 3
      i32.store offset=940
      local.get 0
      local.get 2
      i32.store offset=840
      local.get 0
      local.get 0
      i32.const 832
      i32.add
      local.tee 1
      i32.store offset=936
      local.get 0
      local.get 0
      i64.load offset=936 align=4
      i64.store offset=168
      i32.const 1853972
      i32.const 79347
      local.get 0
      i32.const 168
      i32.add
      local.get 2
      call $fn_689
      i32.store
      local.get 0
      i32.const 1853964
      i32.load
      i32.store offset=832
      local.get 0
      i32.const 1853760
      i32.load
      i32.store offset=836
      i32.const 1853960
      i32.load
      local.set 2
      local.get 0
      i32.const 3
      i32.store offset=932
      local.get 0
      local.get 2
      i32.store offset=840
      local.get 0
      local.get 1
      i32.store offset=928
      local.get 0
      local.get 0
      i64.load offset=928 align=4
      i64.store offset=160
      i32.const 1853976
      i32.const 79380
      local.get 0
      i32.const 160
      i32.add
      local.get 2
      call $fn_689
      i32.store
      local.get 0
      i32.const 1853760
      i32.load
      i32.store offset=832
      local.get 0
      i32.const 1853968
      i32.load
      i32.store offset=836
      i32.const 1853960
      i32.load
      local.set 2
      local.get 0
      i32.const 3
      i32.store offset=924
      local.get 0
      local.get 2
      i32.store offset=840
      local.get 0
      local.get 1
      i32.store offset=920
      local.get 0
      local.get 0
      i64.load offset=920 align=4
      i64.store offset=152
      i32.const 1853980
      i32.const 79361
      local.get 0
      i32.const 152
      i32.add
      local.get 2
      call $fn_689
      i32.store
      i32.const 1853984
      i32.const 79290
      i32.const 1853948
      i32.load
      call $fn_3411
      i32.store
      i32.const 1853988
      i32.const 72431
      i32.const 1853952
      i32.load
      call $fn_3411
      i32.store
      i32.const 1853992
      i32.const 31887
      i32.const 1853956
      i32.load
      call $fn_3411
      i32.store
      i32.const 1853996
      i32.const 40978
      i32.const 33258
      i32.const 7
      call $fn_1366
      i32.store
      i32.const 1854000
      i32.const 28529
      i32.const 6
      i32.const 0
      i32.const 1
      call $fn_1365
      i32.store
      i32.const 1854004
      i32.const 72283
      i32.const 6
      i32.const 1
      i32.const 1
      call $fn_1365
      i32.store
      i32.const 1853648
      i32.load
      local.set 2
      i32.const 1853648
      v128.load align=4
      local.set 3
      local.get 0
      i32.const 4
      i32.store offset=916
      local.get 0
      local.get 3
      v128.store offset=832
      local.get 0
      local.get 1
      i32.store offset=912
      local.get 0
      local.get 0
      i64.load offset=912 align=4
      i64.store offset=144
      i32.const 1854008
      i32.const 60130
      local.get 0
      i32.const 144
      i32.add
      local.get 2
      call $fn_689
      i32.store
      i32.const 1853664
      i32.load
      local.set 2
      i32.const 1853664
      v128.load align=4
      local.set 3
      local.get 0
      i32.const 4
      i32.store offset=908
      local.get 0
      local.get 3
      v128.store offset=832
      local.get 0
      local.get 1
      i32.store offset=904
      local.get 0
      local.get 0
      i64.load offset=904 align=4
      i64.store offset=136
      i32.const 1854012
      i32.const 60209
      local.get 0
      i32.const 136
      i32.add
      local.get 2
      call $fn_689
      i32.store
      i32.const 1853680
      i32.load
      local.set 2
      i32.const 1853680
      v128.load align=4
      local.set 3
      local.get 0
      i32.const 4
      i32.store offset=900
      local.get 0
      local.get 3
      v128.store offset=832
      local.get 0
      local.get 1
      i32.store offset=896
      local.get 0
      local.get 0
      i64.load offset=896 align=4
      i64.store offset=128
      i32.const 1854016
      i32.const 60199
      local.get 0
      i32.const 128
      i32.add
      local.get 2
      call $fn_689
      i32.store
      i32.const 1853696
      i32.load
      local.set 2
      i32.const 1853696
      v128.load align=4
      local.set 3
      local.get 0
      i32.const 4
      i32.store offset=892
      local.get 0
      local.get 3
      v128.store offset=832
      local.get 0
      local.get 1
      i32.store offset=888
      local.get 0
      local.get 0
      i64.load offset=888 align=4
      i64.store offset=120
      i32.const 1854020
      i32.const 60181
      local.get 0
      i32.const 120
      i32.add
      local.get 2
      call $fn_689
      i32.store
      i32.const 1853744
      i32.load
      local.set 2
      i32.const 1853744
      v128.load align=4
      local.set 3
      local.get 0
      i32.const 4
      i32.store offset=884
      local.get 0
      local.get 3
      v128.store offset=832
      local.get 0
      local.get 1
      i32.store offset=880
      local.get 0
      local.get 0
      i64.load offset=880 align=4
      i64.store offset=112
      i32.const 1854024
      i32.const 60219
      local.get 0
      i32.const 112
      i32.add
      local.get 2
      call $fn_689
      i32.store
      local.get 0
      i32.const 1853780
      v128.load align=4
      v128.store offset=832
      local.get 0
      i32.const 1853796
      v128.load align=4
      v128.store offset=848
      i32.const 1853812
      i32.load
      local.set 2
      local.get 0
      i32.const 9
      i32.store offset=876
      local.get 0
      local.get 2
      i32.store offset=864
      local.get 0
      local.get 1
      i32.store offset=872
      i32.const 1853648
      i32.load
      local.set 2
      local.get 0
      local.get 0
      i64.load offset=872 align=4
      i64.store offset=104
      i32.const 1854028
      i32.const 32153
      local.get 0
      i32.const 104
      i32.add
      local.get 2
      call $fn_689
      i32.store
      local.get 0
      i32.const 1853816
      v128.load align=4
      v128.store offset=832
      local.get 0
      i32.const 1853832
      v128.load align=4
      v128.store offset=848
      i32.const 1853848
      i32.load
      local.set 2
      local.get 0
      i32.const 9
      i32.store offset=828
      local.get 0
      local.get 2
      i32.store offset=864
      local.get 0
      local.get 1
      i32.store offset=824
      i32.const 1853664
      i32.load
      local.set 2
      local.get 0
      local.get 0
      i64.load offset=824 align=4
      i64.store offset=96
      i32.const 1854032
      i32.const 32147
      local.get 0
      i32.const 96
      i32.add
      local.get 2
      call $fn_689
      i32.store
      local.get 0
      i32.const 1853760
      i32.load
      i32.store offset=832
      local.get 0
      i32.const 1853780
      i32.load
      i32.store offset=836
      local.get 0
      i32.const 1853796
      i32.load
      i32.store offset=840
      i32.const 1853812
      i32.load
      local.set 2
      local.get 0
      i32.const 4
      i32.store offset=820
      local.get 0
      local.get 2
      i32.store offset=844
      local.get 0
      local.get 1
      i32.store offset=816
      i32.const 1853648
      i32.load
      local.set 2
      local.get 0
      local.get 0
      i64.load offset=816 align=4
      i64.store offset=88
      i32.const 1854036
      i32.const 32214
      local.get 0
      i32.const 88
      i32.add
      local.get 2
      call $fn_689
      i32.store
      local.get 0
      i32.const 1853760
      i32.load
      i32.store offset=832
      local.get 0
      i32.const 1853816
      i32.load
      i32.store offset=836
      local.get 0
      i32.const 1853832
      i32.load
      i32.store offset=840
      i32.const 1853848
      i32.load
      local.set 2
      local.get 0
      i32.const 4
      i32.store offset=812
      local.get 0
      local.get 2
      i32.store offset=844
      local.get 0
      local.get 1
      i32.store offset=808
      i32.const 1853664
      i32.load
      local.set 2
      local.get 0
      local.get 0
      i64.load offset=808 align=4
      i64.store offset=80
      i32.const 1854040
      i32.const 32225
      local.get 0
      i32.const 80
      i32.add
      local.get 2
      call $fn_689
      i32.store
      local.get 0
      i32.const 1853760
      i32.load
      i32.store offset=832
      local.get 0
      i32.const 1853652
      i32.load
      i32.store offset=836
      local.get 0
      i32.const 1853656
      i32.load
      i32.store offset=840
      i32.const 1853660
      i32.load
      local.set 2
      local.get 0
      i32.const 4
      i32.store offset=804
      local.get 0
      local.get 2
      i32.store offset=844
      local.get 0
      local.get 1
      i32.store offset=800
      i32.const 1853648
      i32.load
      local.set 2
      local.get 0
      local.get 0
      i64.load offset=800 align=4
      i64.store offset=72
      i32.const 1854044
      i32.const 68960
      local.get 0
      i32.const 72
      i32.add
      local.get 2
      call $fn_689
      i32.store
      local.get 0
      i32.const 1853760
      i32.load
      i32.store offset=832
      local.get 0
      i32.const 1853668
      i32.load
      i32.store offset=836
      local.get 0
      i32.const 1853672
      i32.load
      i32.store offset=840
      i32.const 1853676
      i32.load
      local.set 2
      local.get 0
      i32.const 4
      i32.store offset=796
      local.get 0
      local.get 2
      i32.store offset=844
      local.get 0
      local.get 1
      i32.store offset=792
      i32.const 1853664
      i32.load
      local.set 2
      local.get 0
      local.get 0
      i64.load offset=792 align=4
      i64.store offset=64
      i32.const 1854048
      i32.const 68948
      local.get 0
      i32.const -64
      i32.sub
      local.get 2
      call $fn_689
      i32.store
      i32.const 1854052
      i32.const 0
      i32.store
      local.get 0
      i32.const 1853760
      i32.load
      i32.store offset=832
      local.get 0
      i32.const 1853684
      i32.load
      i32.store offset=836
      local.get 0
      i32.const 1853688
      i32.load
      i32.store offset=840
      i32.const 1853692
      i32.load
      local.set 2
      local.get 0
      i32.const 4
      i32.store offset=788
      local.get 0
      local.get 2
      i32.store offset=844
      local.get 0
      local.get 1
      i32.store offset=784
      i32.const 1853680
      i32.load
      local.set 2
      local.get 0
      local.get 0
      i64.load offset=784 align=4
      i64.store offset=56
      i32.const 1854056
      i32.const 68942
      local.get 0
      i32.const 56
      i32.add
      local.get 2
      call $fn_689
      i32.store
      local.get 0
      i32.const 1853760
      i32.load
      i32.store offset=832
      local.get 0
      i32.const 1853700
      i32.load
      i32.store offset=836
      local.get 0
      i32.const 1853704
      i32.load
      i32.store offset=840
      i32.const 1853708
      i32.load
      local.set 2
      local.get 0
      i32.const 4
      i32.store offset=780
      local.get 0
      local.get 2
      i32.store offset=844
      local.get 0
      local.get 1
      i32.store offset=776
      i32.const 1853696
      i32.load
      local.set 2
      local.get 0
      local.get 0
      i64.load offset=776 align=4
      i64.store offset=48
      i32.const 1854060
      i32.const 68923
      local.get 0
      i32.const 48
      i32.add
      local.get 2
      call $fn_689
      i32.store
      local.get 0
      i32.const 1853760
      i32.load
      i32.store offset=832
      local.get 0
      i32.const 1853716
      i32.load
      i32.store offset=836
      local.get 0
      i32.const 1853720
      i32.load
      i32.store offset=840
      i32.const 1853724
      i32.load
      local.set 2
      local.get 0
      i32.const 4
      i32.store offset=772
      local.get 0
      local.get 2
      i32.store offset=844
      local.get 0
      local.get 1
      i32.store offset=768
      i32.const 1853712
      i32.load
      local.set 2
      local.get 0
      local.get 0
      i64.load offset=768 align=4
      i64.store offset=40
      i32.const 1854064
      i32.const 68936
      local.get 0
      i32.const 40
      i32.add
      local.get 2
      call $fn_689
      i32.store
      local.get 0
      i32.const 1853760
      i32.load
      i32.store offset=832
      local.get 0
      i32.const 1853732
      i32.load
      i32.store offset=836
      local.get 0
      i32.const 1853736
      i32.load
      i32.store offset=840
      i32.const 1853740
      i32.load
      local.set 2
      local.get 0
      i32.const 4
      i32.store offset=764
      local.get 0
      local.get 2
      i32.store offset=844
      local.get 0
      local.get 1
      i32.store offset=760
      i32.const 1853728
      i32.load
      local.set 2
      local.get 0
      local.get 0
      i64.load offset=760 align=4
      i64.store offset=32
      i32.const 1854068
      i32.const 68929
      local.get 0
      i32.const 32
      i32.add
      local.get 2
      call $fn_689
      i32.store
      i32.const 1854076
      i32.const 0
      i32.store
      i32.const 1854072
      i32.const 0
      i32.store
      local.get 0
      i32.const 1853760
      i32.load
      i32.store offset=832
      local.get 0
      i32.const 1853748
      i32.load
      i32.store offset=836
      local.get 0
      i32.const 1853752
      i32.load
      i32.store offset=840
      i32.const 1853756
      i32.load
      local.set 2
      local.get 0
      i32.const 4
      i32.store offset=756
      local.get 0
      local.get 2
      i32.store offset=844
      local.get 0
      local.get 1
      i32.store offset=752
      i32.const 1853744
      i32.load
      local.set 1
      local.get 0
      local.get 0
      i64.load offset=752 align=4
      i64.store offset=24
      i32.const 1854080
      i32.const 68954
      local.get 0
      i32.const 24
      i32.add
      local.get 1
      call $fn_689
      i32.store
      i32.const 1854084
      i32.const 34159
      i32.const 75180
      i32.const 5
      call $fn_1366
      i32.store
      i32.const 1854088
      i32.const 39966
      i32.const 78060
      i32.const 13
      call $fn_1366
      i32.store
      i32.const 1854092
      i32.const 41814
      i32.const 76783
      i32.const 14
      call $fn_1366
      i32.store
      i32.const 1854096
      i32.const 41714
      i32.const 79628
      i32.const 15
      call $fn_1366
      i32.store
      local.get 0
      i32.const 10
      i32.store offset=748
      local.get 0
      i32.const 29680
      i32.store offset=744
      local.get 0
      local.get 0
      i64.load offset=744 align=4
      i64.store offset=16
      i32.const 32
      call $fn_245
      local.tee 1
      local.get 0
      i64.load offset=16 align=4
      i64.store offset=12 align=4
      local.get 1
      i64.const 42966450175
      i64.store offset=4 align=4
      local.get 1
      i32.const 1
      i32.store8 offset=28
      local.get 1
      i64.const 0
      i64.store offset=20 align=4
      local.get 1
      i32.const 931760
      i32.store
      local.get 1
      i32.const 24
      i32.add
      i32.const 27561
      call $fn_443
      drop
      local.get 1
      i32.const 933104
      i32.store
      i32.const 1854100
      local.get 1
      i32.store
      local.get 0
      i32.const 11
      i32.store offset=740
      local.get 0
      i32.const 29608
      i32.store offset=736
      local.get 0
      local.get 0
      i64.load offset=736 align=4
      i64.store offset=8
      i32.const 1854104
      local.get 0
      i32.const 8
      i32.add
      local.get 1
      call $fn_420
      i32.store
      local.get 0
      i32.const 1504
      i32.add
      global.set 0
      i32.const 1854108
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1853648)
  ;; Function 3402
  ;; Public source: SkSL::Analysis::CallsColorTransformIntrinsics(SkSL::Program const&) | src/sksl/SkSLAnalysis.cpp | match: exact
  (func $fn_3402 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=16
        local.tee 3
        i32.load offset=16
        local.tee 2
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=20
        local.set 1
        i32.const 0
        local.set 0
        loop  ;; label = @3
          local.get 1
          local.get 0
          i32.const 12
          i32.mul
          i32.add
          i32.load
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.const 1
            i32.add
            local.tee 0
            local.get 2
            i32.ne
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
        end
        local.get 0
        local.get 2
        i32.ge_s
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=20
        local.set 3
        loop  ;; label = @3
          local.get 3
          local.get 0
          i32.const 12
          i32.mul
          i32.add
          local.tee 4
          i32.load offset=8
          if  ;; label = @4
            i32.const 1
            local.set 1
            local.get 4
            i32.load offset=4
            i32.load8_u offset=52
            local.tee 4
            i32.const 39
            i32.eq
            br_if 3 (;@1;)
            local.get 4
            i32.const 106
            i32.eq
            br_if 3 (;@1;)
          end
          local.get 2
          local.get 0
          i32.const 1
          i32.add
          local.tee 1
          local.get 1
          local.get 2
          i32.lt_s
          select
          i32.const 1
          i32.sub
          local.set 1
          loop  ;; label = @4
            local.get 0
            local.get 1
            i32.eq
            br_if 2 (;@2;)
            local.get 3
            local.get 0
            i32.const 1
            i32.add
            local.tee 0
            i32.const 12
            i32.mul
            i32.add
            i32.load
            i32.eqz
            br_if 0 (;@4;)
          end
          local.get 0
          local.get 2
          i32.lt_s
          local.set 1
          local.get 0
          local.get 2
          local.get 1
          select
          local.set 0
          local.get 1
          br_if 0 (;@3;)
        end
      end
      i32.const 0
      local.set 1
    end
    local.get 1)
  ;; Function 3403
  ;; Public source: SkSL::ProgramUsage::add(SkSL::ProgramElement const&) | src/sksl/analysis/SkSLProgramUsage.cpp | match: exact
  (func $fn_3403 (type 2) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 1
    i32.store offset=12
    local.get 2
    local.get 0
    i32.store offset=8
    local.get 2
    i32.const 933968
    i32.store offset=4
    local.get 2
    i32.const 4
    i32.add
    local.get 1
    call $fn_3405
    drop
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 3404
  ;; Public source: SkSL::(anonymous namespace)::ProgramUsageVisitor::visitExpression(SkSL::Expression const&) | src/sksl/analysis/SkSLProgramUsage.cpp | match: exact
  ;; Initial table slot: 2436
  (func $fn_3404 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    local.get 1
    i32.load offset=12
    call $fn_1037
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load offset=8
          i32.const 39
          i32.sub
          br_table 0 (;@3;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 1 (;@2;) 2 (;@1;)
        end
        local.get 0
        i32.load offset=8
        local.set 2
        local.get 0
        i32.load offset=4
        local.get 3
        local.get 1
        i32.load offset=16
        i32.store offset=12
        i32.const 12
        i32.add
        local.get 3
        i32.const 12
        i32.add
        call $fn_1363
        local.tee 4
        local.get 2
        local.get 4
        i32.load
        i32.add
        i32.store
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=4
      local.get 3
      local.get 1
      i32.load offset=16
      i32.store offset=8
      i32.const 24
      i32.add
      local.get 3
      i32.const 8
      i32.add
      call $fn_1761
      local.set 2
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load8_u offset=20
            br_table 0 (;@4;) 1 (;@3;) 2 (;@2;) 2 (;@2;) 3 (;@1;)
          end
          local.get 2
          local.get 2
          i32.load offset=4
          local.get 0
          i32.load offset=8
          i32.add
          i32.store offset=4
          br 2 (;@1;)
        end
        local.get 2
        local.get 2
        i32.load offset=8
        local.get 0
        i32.load offset=8
        i32.add
        i32.store offset=8
        br 1 (;@1;)
      end
      local.get 2
      local.get 0
      i32.load offset=8
      local.tee 4
      local.get 2
      i32.load offset=4
      i32.add
      i32.store offset=4
      local.get 2
      local.get 4
      local.get 2
      i32.load offset=8
      i32.add
      i32.store offset=8
    end
    local.get 0
    local.get 1
    call $fn_585
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 3405
  ;; Public source: SkSL::(anonymous namespace)::ProgramUsageVisitor::visitProgramElement(SkSL::ProgramElement const&) | src/sksl/analysis/SkSLProgramUsage.cpp | match: exact
  ;; Initial table slot: 2438
  (func $fn_3405 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=8
            i32.const 1
            i32.sub
            br_table 0 (;@4;) 3 (;@1;) 3 (;@1;) 1 (;@3;) 3 (;@1;) 2 (;@2;) 3 (;@1;)
          end
          local.get 1
          i32.load offset=12
          local.tee 2
          i32.load offset=36
          local.tee 4
          i32.eqz
          br_if 2 (;@1;)
          local.get 2
          i32.load offset=32
          local.tee 2
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          local.set 4
          loop  ;; label = @4
            local.get 3
            local.get 2
            i32.load
            i32.store offset=8
            local.get 0
            i32.load offset=4
            i32.const 24
            i32.add
            local.get 3
            i32.const 8
            i32.add
            call $fn_1761
            local.tee 5
            local.get 5
            i32.load
            local.get 0
            i32.load offset=8
            i32.add
            i32.store
            local.get 0
            local.get 3
            i32.load offset=8
            i32.load offset=20
            call $fn_1037
            local.get 2
            i32.const 4
            i32.add
            local.tee 2
            local.get 4
            i32.ne
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        local.get 3
        local.get 1
        i32.load offset=12
        i32.store offset=8
        local.get 0
        i32.load offset=4
        i32.const 24
        i32.add
        local.get 3
        i32.const 8
        i32.add
        call $fn_1761
        drop
        local.get 0
        local.get 3
        i32.load offset=8
        i32.load offset=20
        call $fn_1037
        br 1 (;@1;)
      end
      local.get 3
      i32.const 8
      i32.add
      local.get 1
      i32.load offset=12
      local.tee 2
      local.get 2
      i32.load
      i32.load offset=72
      call_indirect (type 2)
      local.get 3
      i32.load offset=12
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=8
      local.tee 2
      local.get 4
      i32.const 72
      i32.mul
      i32.add
      local.set 4
      loop  ;; label = @2
        local.get 0
        local.get 2
        i32.load offset=68
        call $fn_1037
        local.get 2
        i32.const 72
        i32.add
        local.tee 2
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 1
    call $fn_786
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 3406
  ;; Public source: std::__2::__unique_if<SkSL::ConstructorStruct>::__unique_single std::__2::make_unique[abi:nn190106]<SkSL::ConstructorStruct, SkSL::Position&, SkSL::Type const&, SkSL::ExpressionArray>(SkSL::Position&, SkSL::Type const&, SkSL::ExpressionArray&&) | src/sksl/ir/SkSLConstructorStruct.cpp | match: likely
  (func $fn_3406 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    i32.const 36
    call $fn_245
    local.set 4
    local.get 0
    i32.load
    local.set 0
    local.get 3
    i64.const 17179869184
    i64.store offset=20 align=4
    local.get 3
    local.get 3
    i32.const 8
    i32.add
    i32.store offset=16
    local.get 3
    i32.const 16
    i32.add
    local.tee 5
    local.get 2
    i32.const 8
    i32.add
    call $fn_342
    local.get 3
    i64.const 17179869184
    i64.store offset=40 align=4
    local.get 3
    local.get 3
    i32.const 28
    i32.add
    i32.store offset=36
    local.get 3
    i32.const 36
    i32.add
    local.tee 2
    local.get 5
    call $fn_342
    local.get 4
    local.get 1
    i32.store offset=12
    local.get 4
    i32.const 35
    i32.store offset=8
    local.get 4
    local.get 0
    i32.store offset=4
    local.get 4
    local.get 4
    i32.const 16
    i32.add
    i32.store offset=24
    local.get 4
    i32.const 931304
    i32.store
    local.get 4
    i64.const 17179869184
    i64.store offset=28 align=4
    local.get 4
    i32.const 24
    i32.add
    local.get 2
    call $fn_342
    local.get 3
    i32.load offset=40
    local.tee 1
    if  ;; label = @1
      local.get 3
      i32.load offset=36
      local.tee 0
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 0
        i32.load
        local.set 1
        local.get 0
        i32.const 0
        i32.store
        local.get 1
        if  ;; label = @3
          local.get 1
          local.get 1
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 0
        i32.const 4
        i32.add
        local.tee 0
        local.get 2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 3
    i32.load8_u offset=44
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 3
      i32.load offset=36
      call $free_if_nonzero_208
    end
    local.get 4
    i32.const 933920
    i32.store
    local.get 3
    i32.load offset=20
    local.tee 1
    if  ;; label = @1
      local.get 3
      i32.load offset=16
      local.tee 0
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 0
        i32.load
        local.set 1
        local.get 0
        i32.const 0
        i32.store
        local.get 1
        if  ;; label = @3
          local.get 1
          local.get 1
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 0
        i32.const 4
        i32.add
        local.tee 0
        local.get 2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 3
    i32.load8_u offset=24
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 3
      i32.load offset=16
      call $free_if_nonzero_208
    end
    local.get 3
    i32.const 48
    i32.add
    global.set 0
    local.get 4)
  ;; Function 3407
  ;; Public source: hb_buffer_get_direction | third_party/externals/harfbuzz/src/hb-buffer.cc | match: exact
  ;; Initial table slot: 2398, 5852, 8819
  (func $fn_3407 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=44)
  ;; Function 3408
  ;; Public source: SkSL::LiteralType::slotType(unsigned long) const | src/sksl/ir/SkSLType.cpp | match: likely
  ;; Initial table slot: 2351, 2363, 2422
  (func $fn_3408 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load offset=32)
  ;; Function 3409
  ;; Public source: SkSL::AliasType::bitWidth() const | src/sksl/ir/SkSLType.cpp | match: exact
  ;; Initial table slot: 2321, 2335, 2355
  (func $fn_3409 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=32
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=136
    call_indirect (type 1))
  ;; Function 3410
  ;; Public source: SkSL::Type::checkForOutOfRangeLiteral(SkSL::Context const&, SkSL::Expression const&) const | src/sksl/ir/SkSLType.cpp | match: exact
  (func $fn_3410 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=40
      call_indirect (type 1)
      local.tee 5
      local.get 5
      i32.load
      i32.load offset=32
      call_indirect (type 1)
      i32.const 2
      i32.gt_u
      br_if 0 (;@1;)
      local.get 2
      call $fn_690
      local.tee 0
      local.get 0
      i32.load
      i32.load offset=16
      call_indirect (type 1)
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.tee 2
      local.get 2
      i32.load
      i32.load offset=116
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.tee 2
      local.get 2
      i32.load
      i32.load offset=64
      call_indirect (type 1)
      local.tee 6
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 0
      local.set 2
      loop  ;; label = @2
        local.get 3
        i32.const 16
        i32.add
        local.get 0
        local.get 2
        local.get 0
        i32.load
        i32.load offset=20
        call_indirect (type 4)
        local.get 3
        i32.load8_u offset=24
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 3
          local.get 0
          i32.load offset=4
          local.tee 7
          i32.store offset=12
          local.get 3
          local.get 7
          i32.store offset=8
          local.get 5
          local.get 1
          local.get 3
          f64.load offset=16
          local.get 3
          i32.const 8
          i32.add
          call $fn_2054
          local.get 4
          i32.or
          local.set 4
        end
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 6
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 3
    i32.const 32
    i32.add
    global.set 0
    local.get 4
    i32.const 1
    i32.and)
  ;; Function 3411
  ;; Public source: SkSL::Type::MakeSamplerType(char const*, SkSL::Type const&) | src/sksl/ir/SkSLType.cpp | match: exact
  (func $fn_3411 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    i32.const 36
    call $fn_245
    local.set 2
    local.get 0
    call $fn_218
    local.set 3
    local.get 2
    i32.const 6
    i32.store8 offset=28
    local.get 2
    i64.const 386547056640
    i64.store offset=20 align=4
    local.get 2
    local.get 3
    i32.store offset=16
    local.get 2
    local.get 0
    i32.store offset=12
    local.get 2
    i64.const 42966450175
    i64.store offset=4 align=4
    local.get 2
    local.get 1
    i32.store offset=32
    local.get 2
    i32.const 932768
    i32.store
    local.get 2)
  ;; Function 3412
  ;; Public source: skia_private::THashMap<SkSL::SymbolTable::SymbolKey, SkSL::Symbol*, SkSL::SymbolTable::SymbolKey::Hash>::set(SkSL::SymbolTable::SymbolKey, SkSL::Symbol*) | src/sksl/ir/SkSLSymbolTable.cpp | match: likely
  (func $fn_3412 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64)
    local.get 1
    i32.load offset=8
    local.set 4
    local.get 1
    i64.load align=4
    local.set 11
    local.get 0
    i32.load offset=4
    local.tee 3
    i32.const 3
    i32.mul
    local.get 0
    i32.load
    i32.const 2
    i32.shl
    i32.le_s
    if  ;; label = @1
      local.get 0
      i32.const 4
      local.get 3
      i32.const 1
      i32.shl
      local.get 3
      i32.const 0
      i32.le_s
      select
      call $fn_5448
      local.get 0
      i32.load offset=4
      local.set 3
    end
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 1
      local.get 4
      local.get 4
      i32.const 1
      i32.le_u
      select
      local.tee 5
      local.get 3
      i32.const 1
      i32.sub
      i32.and
      local.set 1
      local.get 11
      i64.const 32
      i64.shr_u
      local.tee 12
      i32.wrap_i64
      local.set 6
      local.get 11
      i32.wrap_i64
      local.set 7
      local.get 0
      i32.load offset=8
      local.set 8
      loop  ;; label = @2
        local.get 8
        local.get 1
        i32.const 20
        i32.mul
        i32.add
        local.tee 2
        i32.load
        local.tee 9
        i32.eqz
        if  ;; label = @3
          local.get 2
          i32.const 0
          i32.store offset=16
          local.get 2
          local.get 4
          i32.store offset=12
          local.get 2
          local.get 11
          i64.store offset=4 align=4
          local.get 2
          local.get 5
          i32.store
          local.get 0
          local.get 0
          i32.load
          i32.const 1
          i32.add
          i32.store
          local.get 2
          i32.const 4
          i32.add
          local.set 2
          br 2 (;@1;)
        end
        block  ;; label = @3
          local.get 5
          local.get 9
          i32.ne
          br_if 0 (;@3;)
          local.get 12
          local.get 2
          i64.load offset=4 align=4
          local.tee 13
          i64.const 32
          i64.shr_u
          i64.ne
          br_if 0 (;@3;)
          local.get 7
          local.get 13
          i32.wrap_i64
          local.get 6
          call $fn_219
          br_if 0 (;@3;)
          local.get 2
          i32.const 0
          i32.store offset=16
          local.get 2
          local.get 4
          i32.store offset=12
          local.get 2
          local.get 11
          i64.store offset=4 align=4
          local.get 2
          local.get 5
          i32.store
          local.get 2
          i32.const 4
          i32.add
          local.set 2
          br 2 (;@1;)
        end
        i32.const 0
        local.set 2
        local.get 1
        local.get 3
        i32.const 0
        local.get 1
        i32.const 0
        i32.le_s
        select
        i32.add
        i32.const 1
        i32.sub
        local.set 1
        local.get 10
        i32.const 1
        i32.add
        local.tee 10
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 2
    i32.const 12
    i32.add)
  ;; Function 3413
  ;; Public source: SkRegion::translate(int, int, SkRegion*) const | src/core/SkRegion.cpp | match: close
  (func $fn_3413 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 v128 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 10
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=16
        local.tee 8
        i32.const -1
        i32.eq
        if  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.load offset=16
            local.tee 0
            i32.const 1
            i32.add
            i32.const 2
            i32.lt_u
            br_if 0 (;@4;)
            local.get 0
            i32.const 1
            i32.atomic.rmw.sub
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 3
            i32.load offset=16
            call $free_if_nonzero_208
          end
          local.get 3
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=4
          local.get 3
          i32.const -1
          i32.store offset=16
          br 1 (;@2;)
        end
        local.get 0
        v128.load64_zero offset=8 align=4
        local.tee 5
        v128.const i32x4 0x7fffffff 0x7fffffff 0x7fffffff 0x7fffffff
        v128.xor
        v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
        local.get 0
        v128.load64_zero align=4
        local.tee 4
        i32x4.sub
        local.get 1
        i32x4.splat
        local.get 2
        i32x4.replace_lane 1
        local.tee 6
        local.get 4
        i64x2.extend_low_i32x4_s
        local.tee 4
        local.get 6
        i64x2.extend_low_i32x4_s
        i64x2.add
        v128.const i32x4 0x80000000 0xffffffff 0x80000000 0xffffffff
        i64x2.lt_s
        local.get 5
        i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
        v128.bitselect
        local.tee 6
        local.get 6
        i64x2.extend_low_i32x4_s
        local.get 5
        i64x2.extend_low_i32x4_s
        local.tee 6
        i64x2.add
        v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
        i64x2.gt_s
        v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
        i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
        v128.bitselect
        local.set 5
        local.get 8
        i32.eqz
        if  ;; label = @3
          local.get 3
          i32.load offset=16
          local.set 0
          block  ;; label = @4
            block  ;; label = @5
              local.get 5
              i64x2.extend_low_i32x4_s
              local.tee 7
              local.get 6
              i64x2.add
              local.tee 6
              v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
              i64x2.lt_s
              local.tee 5
              i32x4.extract_lane 2
              i32.const 1
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 5
              i32x4.extract_lane 0
              i32.const 1
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 6
              v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
              local.get 5
              v128.bitselect
              local.tee 5
              v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
              local.get 5
              v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
              i64x2.gt_s
              v128.bitselect
              local.tee 5
              local.get 7
              local.get 4
              i64x2.add
              local.tee 4
              v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
              local.get 4
              v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
              i64x2.lt_s
              v128.bitselect
              local.tee 4
              v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
              local.get 4
              v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
              i64x2.gt_s
              v128.bitselect
              local.tee 4
              i64x2.sub
              local.tee 6
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              i64x2.gt_s
              local.tee 7
              i32x4.extract_lane 0
              i32.const 1
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 7
              i32x4.extract_lane 2
              i32.const 1
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 6
              i64x2.extract_lane 1
              local.get 6
              i64x2.extract_lane 0
              i64.or
              i64.const 2147483648
              i64.lt_u
              br_if 1 (;@4;)
            end
            block  ;; label = @5
              local.get 0
              i32.const 1
              i32.add
              i32.const 2
              i32.lt_u
              br_if 0 (;@5;)
              local.get 0
              i32.const 1
              i32.atomic.rmw.sub
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 3
              i32.load offset=16
              call $free_if_nonzero_208
            end
            local.get 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store align=4
            local.get 3
            i32.const -1
            i32.store offset=16
            br 2 (;@2;)
          end
          local.get 5
          i32x4.extract_lane 2
          local.set 1
          local.get 5
          i32x4.extract_lane 0
          local.set 2
          local.get 4
          i32x4.extract_lane 2
          local.set 8
          local.get 4
          i32x4.extract_lane 0
          local.set 9
          block  ;; label = @4
            local.get 0
            i32.const 1
            i32.add
            i32.const 2
            i32.lt_u
            br_if 0 (;@4;)
            local.get 0
            i32.const 1
            i32.atomic.rmw.sub
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 3
            i32.load offset=16
            call $free_if_nonzero_208
          end
          local.get 3
          local.get 1
          i32.store offset=12
          local.get 3
          local.get 2
          i32.store offset=8
          local.get 3
          local.get 8
          i32.store offset=4
          local.get 3
          local.get 9
          i32.store
          local.get 3
          i32.const 0
          i32.store offset=16
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 0
          local.get 3
          i32.eq
          if  ;; label = @4
            local.get 3
            local.get 3
            i32.load offset=16
            call $fn_5461
            local.tee 2
            i32.store offset=16
            br 1 (;@3;)
          end
          i32.const 0
          local.set 2
          block  ;; label = @4
            local.get 8
            i32.load offset=4
            local.tee 1
            i32.const 7
            i32.lt_s
            br_if 0 (;@4;)
            local.get 8
            i32.load offset=8
            local.tee 9
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 8
            i32.load offset=12
            local.tee 8
            i32.const 2
            i32.lt_s
            br_if 0 (;@4;)
            local.get 1
            i32.const 536870908
            i32.ge_u
            br_if 3 (;@1;)
            local.get 1
            i32.const 2
            i32.shl
            i32.const 16
            i32.add
            i32.const 2
            call $fn_313
            local.tee 2
            i32.const 1
            i32.atomic.store
            local.get 2
            local.get 8
            i32.store offset=12
            local.get 2
            local.get 9
            i32.store offset=8
            local.get 2
            local.get 1
            i32.store offset=4
          end
          local.get 3
          local.get 0
          v128.load align=4
          v128.store align=4
          local.get 3
          i32.load offset=16
          local.set 1
          local.get 3
          local.get 2
          i32.store offset=16
          block  ;; label = @4
            local.get 1
            i32.const 1
            i32.add
            i32.const 2
            i32.lt_u
            br_if 0 (;@4;)
            local.get 1
            i32.const 1
            i32.atomic.rmw.sub
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            call $free_if_nonzero_208
          end
          local.get 3
          i32.load offset=16
          local.set 2
        end
        local.get 3
        local.get 5
        i64x2.extend_low_i32x4_s
        local.tee 4
        local.get 3
        v128.load align=4
        local.tee 6
        i64x2.extend_low_i32x4_s
        i64x2.add
        local.tee 7
        v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
        local.get 7
        v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
        i64x2.lt_s
        v128.bitselect
        local.tee 7
        v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
        local.get 7
        v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
        i64x2.gt_s
        v128.bitselect
        local.get 4
        local.get 6
        i64x2.extend_high_i32x4_s
        i64x2.add
        local.tee 4
        v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
        local.get 4
        v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
        i64x2.lt_s
        v128.bitselect
        local.tee 4
        v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
        local.get 4
        v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
        i64x2.gt_s
        v128.bitselect
        i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
        v128.store align=4
        local.get 2
        local.get 5
        i32x4.extract_lane 1
        local.tee 12
        local.get 0
        i32.load offset=16
        local.tee 1
        i32.load offset=16
        i32.add
        i32.store offset=16
        local.get 2
        i32.const 20
        i32.add
        local.set 0
        local.get 1
        i32.load offset=20
        local.tee 3
        i32.const 2147483647
        i32.ne
        if  ;; label = @3
          local.get 1
          i32.const 20
          i32.add
          local.set 1
          local.get 5
          i32x4.extract_lane 0
          local.set 11
          loop  ;; label = @4
            local.get 0
            local.get 3
            local.get 12
            i32.add
            i32.store
            local.get 0
            local.get 1
            i32.load offset=4
            i32.store offset=4
            local.get 1
            i32.const 12
            i32.add
            local.set 8
            block  ;; label = @5
              local.get 1
              i32.load offset=8
              local.tee 2
              i32.const 2147483647
              i32.eq
              if  ;; label = @6
                local.get 8
                local.set 1
                br 1 (;@5;)
              end
              local.get 1
              i32.const 8
              i32.add
              local.set 3
              local.get 0
              i32.const 8
              i32.add
              local.set 9
              local.get 8
              local.set 1
              loop  ;; label = @6
                local.get 0
                local.get 2
                local.get 11
                i32.add
                i32.store offset=8
                local.get 0
                local.get 1
                i32.load
                local.get 11
                i32.add
                i32.store offset=12
                local.get 3
                i32.const 12
                i32.add
                local.set 1
                local.get 9
                local.tee 0
                i32.const 8
                i32.add
                local.set 9
                local.get 3
                i32.load offset=8
                local.set 2
                local.get 3
                i32.const 8
                i32.add
                local.set 3
                local.get 2
                i32.const 2147483647
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 0
            i32.const 2147483647
            i32.store offset=8
            local.get 0
            i32.const 12
            i32.add
            local.set 0
            local.get 1
            i32.load
            local.tee 3
            i32.const 2147483647
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.const 2147483647
        i32.store
      end
      local.get 10
      i32.const 16
      i32.add
      global.set 0
      return
    end
    local.get 10
    i32.const 88
    i32.store offset=4
    local.get 10
    i32.const 56146
    i32.store
    i32.const 122359
    local.get 10
    call $fn_231
    unreachable)
  ;; Function 3414
  ;; Public source: SkSL::SymbolTable::moveSymbolTo(SkSL::SymbolTable*, SkSL::Symbol*, SkSL::Context const&) | src/sksl/ir/SkSLSymbolTable.cpp | match: exact
  (func $fn_3414 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 13
    global.set 0
    local.get 13
    local.get 2
    i64.load offset=12 align=4
    local.tee 16
    i64.store
    local.get 13
    local.get 16
    i32.wrap_i64
    local.get 16
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    i32.const 0
    call $fn_250
    i32.store offset=8
    block  ;; label = @1
      block (result i32)  ;; label = @2
        i32.const 0
        local.get 0
        i32.const 24
        i32.add
        local.tee 7
        i32.load offset=4
        local.tee 6
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        drop
        i32.const 1
        local.get 13
        i32.load offset=8
        local.tee 4
        local.get 4
        i32.const 1
        i32.le_u
        select
        local.tee 11
        local.get 6
        i32.const 1
        i32.sub
        i32.and
        local.set 4
        local.get 13
        i64.load align=4
        local.tee 16
        i64.const 32
        i64.shr_u
        local.tee 17
        i32.wrap_i64
        local.set 14
        local.get 7
        i32.load offset=8
        local.set 12
        local.get 16
        i32.wrap_i64
        local.set 15
        loop  ;; label = @3
          local.get 12
          local.get 4
          i32.const 20
          i32.mul
          i32.add
          local.tee 8
          i32.load
          local.tee 5
          i32.eqz
          local.set 9
          i32.const 0
          local.get 5
          i32.eqz
          br_if 1 (;@2;)
          drop
          block  ;; label = @4
            block  ;; label = @5
              local.get 5
              local.get 11
              i32.ne
              br_if 0 (;@5;)
              local.get 17
              local.get 8
              i64.load offset=4 align=4
              local.tee 16
              i64.const 32
              i64.shr_u
              i64.ne
              br_if 0 (;@5;)
              local.get 15
              local.get 16
              i32.wrap_i64
              local.get 14
              call $fn_219
              br_if 0 (;@5;)
              local.get 7
              local.get 7
              i32.load
              i32.const 1
              i32.sub
              i32.store
              local.get 12
              local.get 4
              local.get 6
              i32.const 0
              local.get 4
              i32.const 0
              i32.le_s
              select
              i32.add
              i32.const 1
              i32.sub
              local.tee 5
              i32.const 20
              i32.mul
              i32.add
              local.set 11
              loop  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 11
                    i32.load
                    local.tee 10
                    if  ;; label = @9
                      local.get 4
                      local.set 9
                      local.get 6
                      i32.const 1
                      i32.sub
                      local.set 14
                      local.get 5
                      local.set 4
                      loop  ;; label = @10
                        local.get 9
                        local.get 10
                        local.get 14
                        i32.and
                        local.tee 5
                        i32.gt_s
                        local.get 4
                        local.get 5
                        i32.le_s
                        local.tee 15
                        i32.and
                        i32.eqz
                        if  ;; label = @11
                          local.get 4
                          local.get 9
                          i32.le_s
                          br_if 3 (;@8;)
                          local.get 5
                          local.get 9
                          i32.lt_s
                          local.get 15
                          i32.or
                          i32.eqz
                          br_if 3 (;@8;)
                        end
                        local.get 12
                        local.get 4
                        local.get 6
                        i32.const 0
                        local.get 4
                        i32.const 0
                        i32.le_s
                        select
                        i32.add
                        i32.const 1
                        i32.sub
                        local.tee 4
                        i32.const 20
                        i32.mul
                        i32.add
                        local.tee 11
                        i32.load
                        local.tee 10
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 8
                    i32.load
                    if  ;; label = @9
                      local.get 8
                      i32.const 0
                      i32.store
                    end
                    i32.const 1
                    local.set 9
                    local.get 6
                    i32.const 5
                    i32.ge_s
                    br_if 1 (;@7;)
                    i32.const 1
                    br 6 (;@2;)
                  end
                  local.get 4
                  local.get 9
                  i32.ne
                  if  ;; label = @8
                    local.get 8
                    i32.load
                    drop
                    local.get 8
                    local.get 11
                    v128.load offset=4 align=4
                    v128.store offset=4 align=4
                    local.get 8
                    local.get 10
                    i32.store
                    local.get 7
                    i32.load offset=8
                    local.set 12
                    local.get 7
                    i32.load offset=4
                    local.set 6
                  end
                  local.get 12
                  local.get 4
                  i32.const 20
                  i32.mul
                  i32.add
                  local.set 8
                  local.get 12
                  local.get 4
                  local.get 6
                  i32.const 0
                  local.get 4
                  i32.const 0
                  i32.le_s
                  select
                  i32.add
                  i32.const 1
                  i32.sub
                  local.tee 5
                  i32.const 20
                  i32.mul
                  i32.add
                  local.set 11
                  br 1 (;@6;)
                end
              end
              i32.const 1
              local.set 5
              local.get 7
              i32.load
              i32.const 2
              i32.shl
              local.get 6
              i32.gt_s
              br_if 1 (;@4;)
              local.get 7
              local.get 6
              i32.const 1
              i32.shr_u
              call $fn_5448
              i32.const 1
              br 3 (;@2;)
            end
            i32.const 0
            local.set 5
            local.get 4
            local.get 6
            i32.const 0
            local.get 4
            i32.const 0
            i32.le_s
            select
            i32.add
            i32.const 1
            i32.sub
            local.set 4
            local.get 10
            i32.const 1
            i32.add
            local.tee 10
            local.get 6
            i32.ne
            br_if 1 (;@3;)
          end
        end
        local.get 5
        local.get 9
        i32.and
      end
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.tee 4
      local.get 0
      i32.load offset=8
      local.tee 0
      i32.eq
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 4
        i32.load
        local.tee 5
        local.get 2
        i32.ne
        if  ;; label = @3
          local.get 4
          i32.const 4
          i32.add
          local.tee 4
          local.get 0
          i32.ne
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      local.get 4
      i32.const 0
      i32.store
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 5
      call $fn_531
      local.set 2
    end
    local.get 1
    local.get 3
    local.get 2
    call $fn_969
    local.get 13
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 3415
  ;; Public source: SkSL::SymbolTable::isType(std::__2::basic_string_view<char, std::__2::char_traits<char>>) const | src/sksl/ir/SkSLSymbolTable.cpp | match: exact
  (func $fn_3415 (type 3) (param i32 i32) (result i32)
    (local i64 i64 i32 i32 i32 i32 i32 i32 i32 i32)
    i32.const 1
    local.get 1
    i64.load align=4
    local.tee 2
    i32.wrap_i64
    local.tee 8
    local.get 2
    i64.const 32
    i64.shr_u
    local.tee 2
    i32.wrap_i64
    local.tee 9
    i32.const 0
    call $fn_250
    local.tee 1
    local.get 1
    i32.const 1
    i32.le_u
    select
    local.set 5
    block  ;; label = @1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=28
          local.tee 4
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 4
          i32.const 1
          i32.sub
          local.get 5
          i32.and
          local.set 1
          local.get 0
          i32.load offset=32
          local.set 10
          i32.const 0
          local.set 6
          loop  ;; label = @4
            local.get 10
            local.get 1
            i32.const 20
            i32.mul
            i32.add
            local.tee 7
            i32.load
            local.tee 11
            i32.eqz
            br_if 1 (;@3;)
            block  ;; label = @5
              local.get 5
              local.get 11
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              local.get 7
              i64.load offset=4 align=4
              local.tee 3
              i64.const 32
              i64.shr_u
              i64.ne
              br_if 0 (;@5;)
              local.get 8
              local.get 3
              i32.wrap_i64
              local.get 9
              call $fn_219
              i32.eqz
              br_if 4 (;@1;)
            end
            local.get 1
            local.get 4
            i32.const 0
            local.get 1
            i32.const 0
            i32.le_s
            select
            i32.add
            i32.const 1
            i32.sub
            local.set 1
            local.get 6
            i32.const 1
            i32.add
            local.tee 6
            local.get 4
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.load
        local.tee 0
        br_if 0 (;@2;)
      end
      i32.const 0
      return
    end
    local.get 7
    i32.load offset=16
    local.tee 0
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    i32.load offset=8
    i32.const 10
    i32.eq)
  ;; Function 3416
  ;; Public source: SkSL::Expression::compareConstant(SkSL::Expression const&) const | src/sksl/SkSLInliner.cpp (shared by several files) | match: exact
  ;; Initial table slot: 2159, 9067, 9069
  (func $fn_3416 (type 3) (param i32 i32) (result i32)
    i32.const -1)
  ;; Function 3417
  (func $fn_3417 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=8
              i32.const 8
              i32.sub
              br_table 2 (;@3;) 0 (;@5;) 3 (;@2;) 1 (;@4;) 4 (;@1;)
            end
            i32.const 20
            call $fn_245
            local.set 3
            local.get 2
            i32.load
            local.set 2
            local.get 3
            local.get 1
            i32.load
            i32.load offset=112
            i32.store offset=12
            local.get 3
            i32.const 38
            i32.store offset=8
            local.get 3
            local.get 2
            i32.store offset=4
            local.get 3
            local.get 0
            i32.store offset=16
            local.get 3
            i32.const 931720
            i32.store
            br 3 (;@1;)
          end
          local.get 2
          i32.load
          local.set 1
          i32.const 24
          call $fn_245
          local.get 4
          local.get 1
          i32.store offset=4
          local.get 4
          local.get 1
          i32.store offset=28
          local.get 4
          i32.const 4
          i32.add
          local.get 0
          call $fn_1127
          local.set 3
          br 2 (;@1;)
        end
        local.get 0
        i32.load offset=24
        local.set 3
        local.get 2
        i32.load
        local.set 2
        i32.const 24
        call $fn_245
        local.get 4
        local.get 2
        i32.store offset=12
        local.get 4
        local.get 2
        i32.store offset=28
        local.get 4
        i32.const 12
        i32.add
        local.get 3
        call $fn_1127
        local.set 3
        local.get 4
        local.get 2
        i32.store offset=24
        local.get 0
        i32.load offset=28
        local.set 0
        local.get 4
        local.get 2
        i32.store offset=8
        local.get 4
        i32.const 8
        i32.add
        local.get 3
        local.get 0
        i32.const 1
        call $fn_1525
        local.set 3
        br 1 (;@1;)
      end
      local.get 4
      local.get 2
      i32.load
      local.tee 2
      i32.store offset=16
      local.get 4
      local.get 2
      i32.store offset=20
      local.get 1
      local.get 4
      i32.const 16
      i32.add
      local.get 0
      call $fn_5452
      local.set 3
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0
    local.get 3)
  ;; Function 3418
  ;; Public source: SkSL::FieldAccess::description(SkSL::OperatorPrecedence) const | src/sksl/ir/SkSLFieldAccess.cpp | match: exact
  ;; Initial table slot: 2247
  (func $fn_3418 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 20
    i32.add
    local.tee 6
    local.get 1
    i32.load offset=24
    local.tee 2
    i32.const 2
    local.get 2
    i32.load
    i32.load offset=28
    call_indirect (type 4)
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.load offset=24
        local.tee 2
        local.get 3
        i32.load8_s offset=31
        local.tee 4
        local.get 4
        i32.const 0
        i32.lt_s
        local.tee 5
        select
        if  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block (result i32)  ;; label = @8
                    local.get 5
                    i32.eqz
                    if  ;; label = @9
                      i32.const 10
                      local.set 2
                      local.get 4
                      i32.const 10
                      i32.ne
                      br_if 4 (;@5;)
                      i32.const 24
                      br 1 (;@8;)
                    end
                    local.get 3
                    i32.load offset=28
                    i32.const 2147483647
                    i32.and
                    local.tee 4
                    i32.const 1
                    i32.sub
                    local.get 2
                    i32.ne
                    if  ;; label = @9
                      local.get 3
                      i32.load offset=20
                      local.set 5
                      br 3 (;@6;)
                    end
                    local.get 4
                    i32.const 2147483640
                    i32.eq
                    br_if 6 (;@2;)
                    i32.const 2147483639
                    local.set 7
                    local.get 3
                    i32.load offset=20
                    local.set 6
                    local.get 2
                    i32.const 1073741810
                    i32.gt_u
                    br_if 1 (;@7;)
                    local.get 2
                    i32.eqz
                    if  ;; label = @9
                      i32.const 0
                      local.set 2
                      i32.const 11
                      br 1 (;@8;)
                    end
                    i32.const 11
                    local.get 2
                    i32.const 1
                    i32.shl
                    i32.const 7
                    i32.or
                    i32.const 1
                    i32.add
                    local.get 2
                    i32.const 6
                    i32.lt_u
                    select
                  end
                  local.set 7
                  local.get 2
                  i32.const 1
                  i32.add
                  local.set 4
                end
                local.get 7
                call $allocate_or_abort_207
                local.set 5
                block  ;; label = @7
                  local.get 2
                  i32.eqz
                  local.tee 8
                  br_if 0 (;@7;)
                  local.get 8
                  br_if 0 (;@7;)
                  local.get 5
                  local.get 6
                  local.get 2
                  memory.copy
                end
                local.get 4
                i32.const 11
                i32.ne
                if  ;; label = @7
                  local.get 6
                  call $free
                end
                local.get 3
                local.get 5
                i32.store offset=20
                local.get 3
                local.get 7
                i32.const -2147483648
                i32.or
                i32.store offset=28
              end
              local.get 3
              local.get 2
              i32.const 1
              i32.add
              i32.store offset=24
              br 1 (;@4;)
            end
            local.get 3
            local.get 4
            i32.const 1
            i32.add
            i32.const 127
            i32.and
            i32.store8 offset=31
            local.get 3
            i32.const 20
            i32.add
            local.set 5
            local.get 4
            local.set 2
          end
          local.get 2
          local.get 5
          i32.add
          i32.const 46
          i32.store16 align=1
        end
        local.get 3
        local.get 1
        i32.load offset=24
        i32.load offset=12
        local.tee 2
        local.get 2
        i32.load
        i32.load offset=72
        call_indirect (type 2)
        local.get 1
        i32.load offset=16
        local.tee 1
        local.get 3
        i32.load offset=4
        i32.ge_u
        br_if 1 (;@1;)
        local.get 3
        i32.load
        local.get 1
        i32.const 72
        i32.mul
        i32.add
        local.tee 1
        i32.load offset=64
        local.tee 2
        i32.const 2147483640
        i32.ge_u
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=60
        local.set 4
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.const 11
            i32.ge_u
            if  ;; label = @5
              local.get 2
              i32.const 7
              i32.or
              local.tee 5
              i32.const 1
              i32.add
              call $allocate_or_abort_207
              local.set 1
              local.get 3
              local.get 5
              i32.const 2147483647
              i32.sub
              i32.store offset=16
              local.get 3
              local.get 1
              i32.store offset=8
              local.get 3
              local.get 2
              i32.store offset=12
              br 1 (;@4;)
            end
            local.get 3
            local.get 2
            i32.store8 offset=19
            local.get 3
            i32.const 8
            i32.add
            local.set 1
            local.get 2
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          local.get 4
          local.get 2
          memory.copy
        end
        local.get 1
        local.get 2
        i32.add
        i32.const 0
        i32.store8
        local.get 0
        local.get 3
        i32.const 8
        i32.add
        local.get 3
        i32.load offset=20
        local.get 3
        i32.const 20
        i32.add
        local.get 3
        i32.load8_s offset=31
        local.tee 1
        i32.const 0
        i32.lt_s
        local.tee 2
        select
        local.get 3
        i32.load offset=24
        local.get 1
        local.get 2
        select
        call $fn_260
        local.tee 1
        i64.load align=4
        i64.store align=4
        local.get 0
        local.get 1
        i32.load offset=8
        i32.store offset=8
        local.get 1
        i64.const 0
        i64.store align=4
        local.get 1
        i32.const 0
        i32.store offset=8
        local.get 3
        i32.load8_s offset=19
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 3
          i32.load offset=16
          drop
          local.get 3
          i32.load offset=8
          call $free
        end
        local.get 3
        i32.load8_s offset=31
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 3
          i32.load offset=28
          drop
          local.get 3
          i32.load offset=20
          call $free
        end
        local.get 3
        i32.const 32
        i32.add
        global.set 0
        return
      end
      call $fn_225
      unreachable
    end
    unreachable)
  ;; Function 3419
  ;; Public source: SkSL::simplify_componentwise(SkSL::Context const&, SkSL::Position, SkSL::Expression const&, SkSL::Operator, SkSL::Expression const&) | src/sksl/SkSLConstantFolder.cpp | match: exact
  (func $fn_3419 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 f64 f64 f64)
    global.get 0
    i32.const 176
    i32.sub
    local.tee 5
    global.set 0
    local.get 3
    i32.const 255
    i32.and
    local.set 8
    local.get 2
    i32.load offset=12
    local.set 7
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.const 254
        i32.and
        i32.const 16
        i32.ne
        br_if 0 (;@2;)
        local.get 8
        i32.const 16
        i32.eq
        local.set 9
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            local.get 4
            local.get 2
            i32.load
            i32.load offset=12
            call_indirect (type 3)
            br_table 0 (;@4;) 1 (;@3;) 2 (;@2;)
          end
          local.get 3
          i32.const 255
          i32.and
          i32.const 16
          i32.ne
          local.set 9
        end
        local.get 0
        i32.load
        i32.load offset=96
        local.set 0
        i32.const 24
        call $fn_245
        local.tee 6
        local.get 0
        i32.store offset=12
        local.get 6
        i32.const 41
        i32.store offset=8
        local.get 6
        local.get 1
        i32.store offset=4
        local.get 6
        local.get 9
        f64.convert_i32_u
        f64.store offset=16
        local.get 6
        i32.const 929048
        i32.store
        br 1 (;@1;)
      end
      local.get 8
      i32.const 3
      i32.gt_u
      br_if 0 (;@1;)
      local.get 3
      i32.const 255
      i32.and
      i32.const 2
      i32.shl
      i32.const 931576
      i32.add
      i32.load
      local.set 8
      local.get 7
      local.get 7
      i32.load
      i32.load offset=40
      call_indirect (type 1)
      local.tee 3
      local.get 3
      i32.load
      i32.load offset=56
      call_indirect (type 28)
      local.set 11
      local.get 3
      local.get 3
      i32.load
      i32.load offset=60
      call_indirect (type 28)
      local.set 12
      local.get 7
      local.get 7
      i32.load
      i32.load offset=64
      call_indirect (type 1)
      local.tee 9
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        i32.const 0
        local.set 3
        loop  ;; label = @3
          local.get 5
          i32.const 32
          i32.add
          local.get 2
          local.get 3
          local.get 2
          i32.load
          i32.load offset=20
          call_indirect (type 4)
          local.get 5
          f64.load offset=32
          local.get 5
          i32.const 16
          i32.add
          local.get 4
          local.get 3
          local.get 4
          i32.load
          i32.load offset=20
          call_indirect (type 4)
          local.get 5
          f64.load offset=16
          local.get 8
          call_indirect (type 62)
          local.tee 10
          local.get 11
          f64.lt
          br_if 2 (;@1;)
          local.get 10
          local.get 12
          f64.gt
          br_if 2 (;@1;)
          local.get 5
          i32.const 48
          i32.add
          local.get 3
          i32.const 3
          i32.shl
          i32.add
          local.get 10
          f64.store
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          local.get 9
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 5
      local.get 1
      i32.store offset=8
      local.get 5
      local.get 1
      i32.store offset=12
      local.get 0
      local.get 5
      i32.const 8
      i32.add
      local.get 7
      local.get 5
      i32.const 48
      i32.add
      call $fn_523
      local.set 6
    end
    local.get 5
    i32.const 176
    i32.add
    global.set 0
    local.get 6)
  ;; Function 3420
  ;; Public source: SkSL::simplify_matrix_multiplication(SkSL::Context const&, SkSL::Position, SkSL::Expression const&, SkSL::Expression const&, int, int, int, int) | src/sksl/SkSLConstantFolder.cpp | match: exact
  (func $fn_3420 (type 15) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f64)
    global.get 0
    i32.const 400
    i32.sub
    local.tee 9
    global.set 0
    local.get 2
    i32.load offset=12
    local.tee 8
    local.get 8
    i32.load
    i32.load offset=40
    call_indirect (type 1)
    local.set 17
    block  ;; label = @1
      local.get 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 5
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 5
      i32.const 2147483646
      i32.and
      local.set 15
      local.get 5
      i32.const 1
      i32.and
      local.set 16
      loop  ;; label = @2
        local.get 5
        local.get 10
        i32.mul
        local.set 11
        local.get 9
        i32.const 272
        i32.add
        local.get 10
        i32.const 5
        i32.shl
        i32.add
        local.set 13
        i32.const 0
        local.set 8
        i32.const 0
        local.set 14
        local.get 5
        i32.const 1
        i32.ne
        if  ;; label = @3
          loop  ;; label = @4
            local.get 9
            i32.const 144
            i32.add
            local.tee 12
            local.get 2
            local.get 8
            local.get 11
            i32.add
            local.get 2
            i32.load
            i32.load offset=20
            call_indirect (type 4)
            local.get 13
            local.get 8
            i32.const 3
            i32.shl
            i32.add
            local.get 9
            f64.load offset=144
            f64.store
            local.get 12
            local.get 2
            local.get 8
            i32.const 1
            i32.or
            local.tee 12
            local.get 11
            i32.add
            local.get 2
            i32.load
            i32.load offset=20
            call_indirect (type 4)
            local.get 13
            local.get 12
            i32.const 3
            i32.shl
            i32.add
            local.get 9
            f64.load offset=144
            f64.store
            local.get 8
            i32.const 2
            i32.add
            local.set 8
            local.get 14
            i32.const 2
            i32.add
            local.tee 14
            local.get 15
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 16
        if  ;; label = @3
          local.get 9
          i32.const 144
          i32.add
          local.get 2
          local.get 8
          local.get 11
          i32.add
          local.get 2
          i32.load
          i32.load offset=20
          call_indirect (type 4)
          local.get 13
          local.get 8
          i32.const 3
          i32.shl
          i32.add
          local.get 9
          f64.load offset=144
          f64.store
        end
        local.get 10
        i32.const 1
        i32.add
        local.tee 10
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 6
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 7
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 7
          i32.const 2147483646
          i32.and
          local.set 14
          local.get 7
          i32.const 1
          i32.and
          local.set 15
          i32.const 0
          local.set 10
          loop  ;; label = @4
            local.get 7
            local.get 10
            i32.mul
            local.set 11
            local.get 9
            i32.const 144
            i32.add
            local.get 10
            i32.const 5
            i32.shl
            i32.add
            local.set 13
            i32.const 0
            local.set 8
            i32.const 0
            local.set 2
            local.get 7
            i32.const 1
            i32.ne
            if  ;; label = @5
              loop  ;; label = @6
                local.get 9
                i32.const 16
                i32.add
                local.tee 12
                local.get 3
                local.get 8
                local.get 11
                i32.add
                local.get 3
                i32.load
                i32.load offset=20
                call_indirect (type 4)
                local.get 13
                local.get 8
                i32.const 3
                i32.shl
                i32.add
                local.get 9
                f64.load offset=16
                f64.store
                local.get 12
                local.get 3
                local.get 8
                i32.const 1
                i32.or
                local.tee 16
                local.get 11
                i32.add
                local.get 3
                i32.load
                i32.load offset=20
                call_indirect (type 4)
                local.get 13
                local.get 16
                i32.const 3
                i32.shl
                i32.add
                local.get 9
                f64.load offset=16
                f64.store
                local.get 8
                i32.const 2
                i32.add
                local.set 8
                local.get 2
                i32.const 2
                i32.add
                local.tee 2
                local.get 14
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 15
            if  ;; label = @5
              local.get 9
              i32.const 16
              i32.add
              local.get 3
              local.get 8
              local.get 11
              i32.add
              local.get 3
              i32.load
              i32.load offset=20
              call_indirect (type 4)
              local.get 13
              local.get 8
              i32.const 3
              i32.shl
              i32.add
              local.get 9
              f64.load offset=16
              f64.store
            end
            local.get 10
            i32.const 1
            i32.add
            local.tee 10
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 5
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 4
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 4
          i32.const 2147483644
          i32.and
          local.set 15
          local.get 4
          i32.const 3
          i32.and
          local.set 13
          i32.const 0
          local.set 11
          local.get 4
          i32.const 4
          i32.lt_u
          local.set 16
          i32.const 0
          local.set 7
          loop  ;; label = @4
            local.get 9
            i32.const 144
            i32.add
            local.get 11
            i32.const 5
            i32.shl
            i32.add
            local.set 3
            i32.const 0
            local.set 10
            loop  ;; label = @5
              local.get 9
              i32.const 272
              i32.add
              local.get 10
              i32.const 3
              i32.shl
              i32.add
              local.set 4
              f64.const 0x0p+0 (;=0;)
              local.set 18
              i32.const 0
              local.set 14
              i32.const 0
              local.set 8
              i32.const 0
              local.set 2
              local.get 16
              i32.eqz
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 18
                  local.get 4
                  local.get 8
                  i32.const 5
                  i32.shl
                  i32.add
                  f64.load
                  local.get 3
                  local.get 8
                  i32.const 3
                  i32.shl
                  i32.add
                  f64.load
                  f64.mul
                  f64.add
                  local.get 4
                  local.get 8
                  i32.const 1
                  i32.or
                  local.tee 12
                  i32.const 5
                  i32.shl
                  i32.add
                  f64.load
                  local.get 3
                  local.get 12
                  i32.const 3
                  i32.shl
                  i32.add
                  f64.load
                  f64.mul
                  f64.add
                  local.get 4
                  local.get 8
                  i32.const 2
                  i32.or
                  local.tee 12
                  i32.const 5
                  i32.shl
                  i32.add
                  f64.load
                  local.get 3
                  local.get 12
                  i32.const 3
                  i32.shl
                  i32.add
                  f64.load
                  f64.mul
                  f64.add
                  local.get 4
                  local.get 8
                  i32.const 3
                  i32.or
                  local.tee 12
                  i32.const 5
                  i32.shl
                  i32.add
                  f64.load
                  local.get 3
                  local.get 12
                  i32.const 3
                  i32.shl
                  i32.add
                  f64.load
                  f64.mul
                  f64.add
                  local.set 18
                  local.get 8
                  i32.const 4
                  i32.add
                  local.set 8
                  local.get 2
                  i32.const 4
                  i32.add
                  local.tee 2
                  local.get 15
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 13
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 18
                  local.get 4
                  local.get 8
                  i32.const 5
                  i32.shl
                  i32.add
                  f64.load
                  local.get 3
                  local.get 8
                  i32.const 3
                  i32.shl
                  i32.add
                  f64.load
                  f64.mul
                  f64.add
                  local.set 18
                  local.get 8
                  i32.const 1
                  i32.add
                  local.set 8
                  local.get 14
                  i32.const 1
                  i32.add
                  local.tee 14
                  local.get 13
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              i32.const 0
              local.get 18
              f64.abs
              f64.const 0x1.fffffep+127 (;=3.40282e+38;)
              f64.le
              i32.eqz
              br_if 4 (;@1;)
              drop
              local.get 9
              i32.const 16
              i32.add
              local.get 7
              i32.const 3
              i32.shl
              i32.add
              local.get 18
              f64.store
              local.get 7
              i32.const 1
              i32.add
              local.set 7
              local.get 10
              i32.const 1
              i32.add
              local.tee 10
              local.get 5
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 11
            i32.const 1
            i32.add
            local.tee 11
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        local.get 5
        local.get 6
        i32.mul
        i32.const 3
        i32.shl
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 9
        i32.const 16
        i32.add
        i32.const 0
        local.get 2
        memory.fill
      end
      local.get 17
      local.get 0
      local.get 5
      local.get 6
      local.get 6
      i32.const 1
      i32.eq
      local.tee 2
      select
      i32.const 1
      local.get 5
      local.get 2
      select
      call $fn_605
      local.set 2
      local.get 9
      local.get 1
      i32.store offset=8
      local.get 9
      local.get 1
      i32.store offset=12
      local.get 0
      local.get 9
      i32.const 8
      i32.add
      local.get 2
      local.get 9
      i32.const 16
      i32.add
      call $fn_523
    end
    local.get 9
    i32.const 400
    i32.add
    global.set 0)
  ;; Function 3421
  ;; Public source: SkSL::simplify_negation(SkSL::Context const&, SkSL::Position, SkSL::Expression const&) | src/sksl/ir/SkSLPrefixExpression.cpp | match: exact
  (func $fn_3421 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i64 f64)
    global.get 0
    i32.const 208
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 2
                call $fn_690
                local.tee 4
                i32.load offset=8
                i32.const 27
                i32.sub
                br_table 2 (;@4;) 4 (;@2;) 0 (;@6;) 4 (;@2;) 3 (;@3;) 4 (;@2;) 4 (;@2;) 0 (;@6;) 4 (;@2;) 4 (;@2;) 4 (;@2;) 4 (;@2;) 4 (;@2;) 4 (;@2;) 0 (;@6;) 4 (;@2;) 4 (;@2;) 4 (;@2;) 1 (;@5;) 4 (;@2;)
              end
              local.get 4
              i32.load offset=12
              local.tee 2
              local.get 2
              i32.load
              i32.load offset=40
              call_indirect (type 1)
              local.set 6
              local.get 4
              i32.load offset=12
              local.tee 2
              local.get 2
              i32.load
              i32.load offset=64
              call_indirect (type 1)
              local.tee 5
              i32.const 16
              i32.gt_u
              br_if 3 (;@2;)
              local.get 5
              if  ;; label = @6
                i32.const 0
                local.set 2
                loop  ;; label = @7
                  local.get 3
                  i32.const -64
                  i32.sub
                  local.get 4
                  local.get 2
                  local.get 4
                  i32.load
                  i32.load offset=20
                  call_indirect (type 4)
                  local.get 3
                  i32.load8_u offset=72
                  i32.const 1
                  i32.ne
                  br_if 5 (;@2;)
                  local.get 3
                  i32.const 80
                  i32.add
                  local.get 2
                  i32.const 3
                  i32.shl
                  i32.add
                  local.get 3
                  f64.load offset=64
                  f64.neg
                  local.tee 10
                  f64.store
                  local.get 3
                  local.get 1
                  i32.store offset=60
                  local.get 3
                  local.get 1
                  i32.store offset=4
                  local.get 6
                  local.get 0
                  local.get 10
                  local.get 3
                  i32.const 4
                  i32.add
                  call $fn_2054
                  br_if 5 (;@2;)
                  local.get 2
                  i32.const 1
                  i32.add
                  local.tee 2
                  local.get 5
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 3
              local.get 1
              i32.store offset=56
              local.get 4
              i32.load offset=12
              local.set 2
              local.get 3
              local.get 1
              i32.store
              local.get 0
              local.get 3
              local.get 2
              local.get 3
              i32.const 80
              i32.add
              call $fn_523
              local.tee 4
              br_if 4 (;@1;)
              br 3 (;@2;)
            end
            local.get 4
            i32.load8_u offset=16
            i32.const 1
            i32.ne
            br_if 2 (;@2;)
            local.get 4
            i32.load offset=20
            local.set 0
            local.get 3
            local.get 1
            i32.store offset=52
            local.get 0
            i32.load
            i32.load offset=24
            local.set 2
            local.get 3
            local.get 1
            i32.store offset=8
            local.get 0
            local.get 3
            i32.const 8
            i32.add
            local.get 2
            call_indirect (type 3)
            local.set 4
            br 3 (;@1;)
          end
          local.get 4
          call $fn_785
          i32.eqz
          br_if 1 (;@2;)
          local.get 3
          local.get 1
          i32.store offset=48
          local.get 4
          i32.load offset=12
          local.set 6
          local.get 3
          i64.const 17179869184
          i64.store offset=40 align=4
          local.get 3
          local.get 3
          i32.const 28
          i32.add
          i32.store offset=36
          block  ;; label = @4
            local.get 4
            i32.load offset=28
            local.tee 2
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 2
            i32.const 3
            i32.lt_u
            br_if 0 (;@4;)
            local.get 2
            i32.const 1073741824
            i32.ge_u
            if  ;; label = @5
              call $fn_230
              local.get 3
              i32.load offset=40
              local.set 5
            end
            local.get 3
            i64.const 1073741823
            i64.store offset=88
            local.get 3
            i32.const 4
            i32.store offset=80
            local.get 3
            i32.const -64
            i32.sub
            local.get 3
            i32.const 80
            i32.add
            local.get 2
            local.get 5
            i32.add
            f64.const 0x1p+0 (;=1;)
            call $fn_220
            local.get 3
            i32.load offset=68
            local.set 7
            local.get 3
            i32.load offset=64
            local.set 2
            block  ;; label = @5
              local.get 3
              i32.load offset=40
              i32.const 2
              i32.shl
              local.tee 5
              i32.eqz
              br_if 0 (;@5;)
              local.get 5
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              local.get 3
              i32.load offset=36
              local.get 5
              memory.copy
            end
            local.get 3
            i32.load8_u offset=44
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 3
              i32.load offset=36
              call $free_if_nonzero_208
            end
            local.get 3
            local.get 2
            i32.store offset=36
            local.get 3
            local.get 7
            i32.const 1
            i32.shr_u
            i32.const 1
            i32.or
            i32.store offset=44
            local.get 4
            i32.load offset=28
            local.set 2
          end
          local.get 2
          if  ;; label = @4
            local.get 4
            i32.load offset=24
            local.tee 4
            local.get 2
            i32.const 2
            i32.shl
            i32.add
            local.set 7
            loop  ;; label = @5
              local.get 0
              local.get 1
              local.get 4
              i32.load
              call $fn_3421
              local.tee 5
              i32.eqz
              if  ;; label = @6
                local.get 3
                local.get 4
                i32.load
                local.tee 2
                i32.load offset=4
                local.tee 5
                i32.store offset=80
                local.get 2
                i32.load
                i32.load offset=24
                local.set 8
                local.get 3
                local.get 5
                i32.store offset=16
                local.get 2
                local.get 3
                i32.const 16
                i32.add
                local.get 8
                call_indirect (type 3)
                local.set 2
                i32.const 24
                call $fn_245
                local.tee 5
                local.get 2
                i32.load offset=12
                i32.store offset=12
                local.get 5
                i32.const 45
                i32.store offset=8
                local.get 5
                local.get 1
                i32.store offset=4
                local.get 5
                local.get 2
                i32.store offset=20
                local.get 5
                i32.const 1
                i32.store8 offset=16
                local.get 5
                i32.const 931544
                i32.store
              end
              block  ;; label = @6
                local.get 3
                i32.load offset=40
                local.tee 2
                local.get 3
                i32.load offset=44
                i32.const 1
                i32.shr_u
                i32.lt_s
                if  ;; label = @7
                  local.get 3
                  i32.load offset=36
                  local.get 2
                  i32.const 2
                  i32.shl
                  i32.add
                  local.get 5
                  i32.store
                  br 1 (;@6;)
                end
                local.get 2
                i32.const 1073741823
                i32.ge_u
                if  ;; label = @7
                  call $fn_230
                  local.get 3
                  i32.load offset=40
                  local.set 2
                end
                local.get 3
                i64.const 1073741823
                i64.store offset=88
                local.get 3
                i32.const 4
                i32.store offset=80
                local.get 3
                i32.const -64
                i32.sub
                local.get 3
                i32.const 80
                i32.add
                local.get 2
                i32.const 1
                i32.add
                f64.const 0x1.8p+0 (;=1.5;)
                call $fn_220
                local.get 3
                i32.load offset=40
                i32.const 2
                i32.shl
                local.tee 2
                local.get 3
                i32.load offset=64
                i32.add
                local.get 5
                i32.store
                local.get 3
                i64.load offset=64
                local.set 9
                block  ;; label = @7
                  local.get 2
                  i32.eqz
                  local.tee 5
                  br_if 0 (;@7;)
                  local.get 5
                  br_if 0 (;@7;)
                  local.get 9
                  i32.wrap_i64
                  local.get 3
                  i32.load offset=36
                  local.get 2
                  memory.copy
                end
                local.get 3
                i32.load8_u offset=44
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 3
                  i32.load offset=36
                  call $free_if_nonzero_208
                end
                local.get 3
                local.get 9
                i64.store32 offset=36
                local.get 3
                local.get 9
                i64.const 33
                i64.shr_u
                i32.wrap_i64
                i32.const 1
                i32.or
                i32.store offset=44
                local.get 3
                i32.load offset=40
                local.set 2
              end
              local.get 3
              local.get 2
              i32.const 1
              i32.add
              i32.store offset=40
              local.get 4
              i32.const 4
              i32.add
              local.tee 4
              local.get 7
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 3
          local.get 3
          i32.load offset=48
          i32.store offset=12
          local.get 3
          i32.const 12
          i32.add
          local.get 6
          local.get 3
          i32.const 28
          i32.add
          call $fn_2058
          local.set 4
          local.get 3
          i32.load offset=40
          local.tee 0
          if  ;; label = @4
            local.get 3
            i32.load offset=36
            local.tee 1
            local.get 0
            i32.const 2
            i32.shl
            i32.add
            local.set 2
            loop  ;; label = @5
              local.get 1
              i32.load
              local.set 0
              local.get 1
              i32.const 0
              i32.store
              local.get 0
              if  ;; label = @6
                local.get 0
                local.get 0
                i32.load
                i32.load offset=4
                call_indirect (type 0)
              end
              local.get 1
              i32.const 4
              i32.add
              local.tee 1
              local.get 2
              i32.lt_u
              br_if 0 (;@5;)
            end
          end
          local.get 3
          i32.load8_u offset=44
          i32.const 1
          i32.and
          i32.eqz
          br_if 2 (;@1;)
          local.get 3
          i32.load offset=36
          call $free_if_nonzero_208
          br 2 (;@1;)
        end
        local.get 4
        call $fn_785
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        local.get 4
        i32.load offset=16
        call $fn_3421
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 1
        i32.store offset=24
        local.get 4
        i32.load offset=12
        local.set 2
        local.get 3
        local.get 1
        i32.store offset=20
        local.get 3
        i32.const 20
        i32.add
        local.get 2
        local.get 0
        call $fn_1768
        local.set 4
        br 1 (;@1;)
      end
      i32.const 0
      local.set 4
    end
    local.get 3
    i32.const 208
    i32.add
    global.set 0
    local.get 4)
  ;; Function 3422
  ;; Public source: SkSL::ConstructorArrayCast::Make(SkSL::Context const&, SkSL::Position, SkSL::Type const&, std::__2::unique_ptr<SkSL::Expression, std::__2::default_delete<SkSL::Expression>>) | src/sksl/ir/SkSLConstructorArrayCast.cpp | match: exact
  (func $fn_3422 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 2
      local.get 3
      i32.load offset=12
      local.get 2
      i32.load
      i32.load offset=28
      call_indirect (type 3)
      if  ;; label = @2
        local.get 3
        local.get 1
        i32.load
        i32.store offset=4
        br 1 (;@1;)
      end
      local.get 4
      local.get 1
      i32.load
      local.tee 8
      i32.store offset=16
      local.get 4
      local.get 8
      i32.store offset=20
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          i32.const 16
          i32.add
          local.get 3
          call $fn_1766
          local.tee 6
          call $fn_785
          if  ;; label = @4
            local.get 2
            local.get 2
            i32.load
            i32.load offset=40
            call_indirect (type 1)
            local.set 10
            local.get 6
            i32.load offset=28
            local.tee 5
            i32.eqz
            br_if 1 (;@3;)
            local.get 6
            i32.load offset=24
            local.set 1
            local.get 4
            i64.const 17179869184
            i64.store offset=64 align=4
            local.get 4
            local.get 4
            i32.const 52
            i32.add
            i32.store offset=60
            block  ;; label = @5
              local.get 5
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              local.get 5
              i32.const 3
              i32.lt_u
              br_if 0 (;@5;)
              i32.const 0
              local.set 3
              local.get 5
              i32.const 1073741824
              i32.ge_u
              if  ;; label = @6
                call $fn_230
                local.get 4
                i32.load offset=64
                local.set 3
              end
              local.get 4
              i64.const 1073741823
              i64.store offset=32
              local.get 4
              i32.const 4
              i32.store offset=24
              local.get 4
              i32.const 72
              i32.add
              local.get 4
              i32.const 24
              i32.add
              local.get 3
              local.get 5
              i32.add
              f64.const 0x1p+0 (;=1;)
              call $fn_220
              local.get 4
              i32.load offset=76
              local.set 9
              local.get 4
              i32.load offset=72
              local.set 3
              block  ;; label = @6
                local.get 4
                i32.load offset=64
                i32.const 2
                i32.shl
                local.tee 7
                i32.eqz
                br_if 0 (;@6;)
                local.get 7
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                local.get 4
                i32.load offset=60
                local.get 7
                memory.copy
              end
              local.get 4
              i32.load8_u offset=68
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 4
                i32.load offset=60
                call $free_if_nonzero_208
              end
              local.get 4
              local.get 3
              i32.store offset=60
              local.get 4
              local.get 9
              i32.const 1
              i32.shr_u
              i32.const 1
              i32.or
              i32.store offset=68
            end
            local.get 4
            i32.const 60
            i32.add
            local.set 7
            local.get 1
            local.get 5
            i32.const 2
            i32.shl
            i32.add
            local.set 9
            loop  ;; label = @5
              local.get 1
              i32.load
              local.tee 5
              i32.load offset=4
              local.set 3
              block (result i32)  ;; label = @6
                local.get 5
                i32.load offset=12
                local.tee 5
                local.get 5
                i32.load
                i32.load offset=92
                call_indirect (type 1)
                if  ;; label = @7
                  local.get 4
                  local.get 3
                  i32.store offset=48
                  local.get 1
                  i32.load
                  local.set 3
                  local.get 1
                  i32.const 0
                  i32.store
                  local.get 4
                  local.get 4
                  i32.load offset=48
                  i32.store offset=8
                  local.get 0
                  local.get 4
                  i32.const 8
                  i32.add
                  local.get 10
                  local.get 3
                  call $fn_1224
                  br 1 (;@6;)
                end
                local.get 4
                local.get 3
                i32.store offset=44
                local.get 1
                i32.load
                local.set 3
                local.get 1
                i32.const 0
                i32.store
                local.get 4
                local.get 4
                i32.load offset=44
                i32.store offset=12
                local.get 0
                local.get 4
                i32.const 12
                i32.add
                local.get 10
                local.get 3
                call $fn_1528
              end
              local.set 5
              block  ;; label = @6
                local.get 4
                i32.load offset=64
                local.tee 3
                local.get 4
                i32.load offset=68
                i32.const 1
                i32.shr_u
                i32.lt_s
                if  ;; label = @7
                  local.get 4
                  i32.load offset=60
                  local.get 3
                  i32.const 2
                  i32.shl
                  i32.add
                  local.get 5
                  i32.store
                  br 1 (;@6;)
                end
                local.get 3
                i32.const 1073741823
                i32.ge_u
                if  ;; label = @7
                  call $fn_230
                  local.get 4
                  i32.load offset=64
                  local.set 3
                end
                local.get 4
                i64.const 1073741823
                i64.store offset=32
                local.get 4
                i32.const 4
                i32.store offset=24
                local.get 4
                i32.const 72
                i32.add
                local.get 4
                i32.const 24
                i32.add
                local.get 3
                i32.const 1
                i32.add
                f64.const 0x1.8p+0 (;=1.5;)
                call $fn_220
                local.get 4
                i32.load offset=64
                i32.const 2
                i32.shl
                local.tee 3
                local.get 4
                i32.load offset=72
                i32.add
                local.get 5
                i32.store
                local.get 4
                i64.load offset=72
                local.set 11
                block  ;; label = @7
                  local.get 3
                  i32.eqz
                  local.tee 5
                  br_if 0 (;@7;)
                  local.get 5
                  br_if 0 (;@7;)
                  local.get 11
                  i32.wrap_i64
                  local.get 4
                  i32.load offset=60
                  local.get 3
                  memory.copy
                end
                local.get 4
                i32.load8_u offset=68
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 4
                  i32.load offset=60
                  call $free_if_nonzero_208
                end
                local.get 4
                local.get 11
                i64.store32 offset=60
                local.get 4
                local.get 11
                i64.const 33
                i64.shr_u
                i32.wrap_i64
                i32.const 1
                i32.or
                i32.store offset=68
                local.get 4
                i32.load offset=64
                local.set 3
              end
              local.get 4
              local.get 3
              i32.const 1
              i32.add
              i32.store offset=64
              local.get 9
              local.get 1
              i32.const 4
              i32.add
              local.tee 1
              i32.ne
              br_if 0 (;@5;)
            end
            br 2 (;@2;)
          end
          i32.const 20
          call $fn_245
          local.tee 3
          local.get 6
          i32.store offset=16
          local.get 3
          local.get 2
          i32.store offset=12
          local.get 3
          i32.const 28
          i32.store offset=8
          local.get 3
          local.get 8
          i32.store offset=4
          local.get 3
          i32.const 931448
          i32.store
          br 2 (;@1;)
        end
        unreachable
      end
      local.get 4
      local.get 8
      i32.store offset=72
      local.get 4
      i64.const 17179869184
      i64.store offset=36 align=4
      local.get 4
      local.get 4
      i32.const 24
      i32.add
      local.tee 0
      i32.store offset=32
      local.get 4
      i32.const 32
      i32.add
      local.get 7
      call $fn_342
      local.get 4
      local.get 4
      i32.load offset=72
      i32.store offset=4
      local.get 4
      i32.const 4
      i32.add
      local.get 2
      local.get 0
      call $fn_2058
      local.set 3
      local.get 4
      i32.load offset=36
      local.tee 0
      if  ;; label = @2
        local.get 4
        i32.load offset=32
        local.tee 1
        local.get 0
        i32.const 2
        i32.shl
        i32.add
        local.set 2
        loop  ;; label = @3
          local.get 1
          i32.load
          local.set 0
          local.get 1
          i32.const 0
          i32.store
          local.get 0
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load
            i32.load offset=4
            call_indirect (type 0)
          end
          local.get 1
          i32.const 4
          i32.add
          local.tee 1
          local.get 2
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 4
      i32.load8_u offset=40
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 4
        i32.load offset=32
        call $free_if_nonzero_208
      end
      local.get 4
      i32.load offset=64
      local.tee 0
      if  ;; label = @2
        local.get 4
        i32.load offset=60
        local.tee 1
        local.get 0
        i32.const 2
        i32.shl
        i32.add
        local.set 2
        loop  ;; label = @3
          local.get 1
          i32.load
          local.set 0
          local.get 1
          i32.const 0
          i32.store
          local.get 0
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load
            i32.load offset=4
            call_indirect (type 0)
          end
          local.get 1
          i32.const 4
          i32.add
          local.tee 1
          local.get 2
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 4
      i32.load8_u offset=68
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 4
        i32.load offset=60
        call $free_if_nonzero_208
      end
      local.get 6
      local.get 6
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 4
    i32.const 80
    i32.add
    global.set 0
    local.get 3)
  ;; Function 3423
  ;; Public source: SkSL::ConstructorArray::~ConstructorArray() | src/sksl/ir/SkSLConstructorArray.cpp | match: exact
  ;; Initial table slot: 2219, 2234, 2433
  (func $fn_3423 (type 0) (param i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 931304
    i32.store
    local.get 0
    i32.load offset=28
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=24
      local.tee 2
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.set 3
      loop  ;; label = @2
        local.get 2
        i32.load
        local.set 1
        local.get 2
        i32.const 0
        i32.store
        local.get 1
        if  ;; label = @3
          local.get 1
          local.get 1
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 2
        i32.const 4
        i32.add
        local.tee 2
        local.get 3
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=32
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=24
      call $free_if_nonzero_208
    end
    local.get 0
    call $fn_606)
  ;; Function 3424
  ;; Public source: std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>::basic_string<std::__2::basic_string_view<char, std::__2::char_traits<char>>, 0>(std::__2::basic_string_view<char, std::__2::char_traits<char>> const&) | src/sksl/ir/SkSLBinaryExpression.cpp (shared by several files) | match: exact
  (func $fn_3424 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 1
    i32.load offset=4
    local.tee 2
    i32.const 2147483640
    i32.lt_u
    if  ;; label = @1
      local.get 1
      i32.load
      local.set 3
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.const 11
          i32.ge_u
          if  ;; label = @4
            local.get 2
            i32.const 7
            i32.or
            local.tee 4
            i32.const 1
            i32.add
            call $allocate_or_abort_207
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
            br 1 (;@3;)
          end
          local.get 0
          local.get 2
          i32.store8 offset=11
          local.get 0
          local.set 1
          local.get 2
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 3
        local.get 2
        memory.copy
      end
      local.get 1
      local.get 2
      i32.add
      i32.const 0
      i32.store8
      local.get 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 3425
  ;; Public source: SkSL::Operator::getBinaryPrecedence() const | src/sksl/SkSLOperator.cpp | match: close
  (func $fn_3425 (type 1) (param i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load8_u
      local.tee 0
      i32.const 34
      i32.le_u
      if  ;; label = @2
        i64.const 21474834303
        local.get 0
        i64.extend_i32_u
        i64.shr_u
        i32.wrap_i64
        i32.const 1
        i32.and
        br_if 1 (;@1;)
      end
      local.get 1
      i32.const 54
      i32.store offset=4
      local.get 1
      i32.const 43356
      i32.store
      i32.const 121801
      local.get 1
      call $fn_231
      unreachable
    end
    local.get 0
    i32.const 316513
    i32.add
    i32.load8_u
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 3426
  ;; Public source: SkSL::Variable::Convert(SkSL::Context const&, SkSL::Position, SkSL::Position, SkSL::Layout const&, SkSL::ModifierFlags, SkSL::Type const*, SkSL::Position, std::__2::basic_string_view<char, std::__2::char_traits<char>>, SkSL::VariableStorage) | src/sksl/ir/SkSLVariable.cpp | match: exact
  (func $fn_3426 (type 15) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i64 v128 v128 v128)
    global.get 0
    i32.const 176
    i32.sub
    local.tee 8
    global.set 0
    local.get 4
    i32.const 32
    i32.and
    local.set 10
    block  ;; label = @1
      local.get 3
      i32.load offset=4
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=24
      br_if 0 (;@1;)
      local.get 10
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        i32.load8_u offset=1
        br_table 0 (;@2;) 1 (;@1;) 1 (;@1;) 0 (;@2;) 1 (;@1;)
      end
      local.get 6
      i64.load align=4
      local.tee 13
      i64.const -4294967296
      i64.and
      i64.const 51539607552
      i64.eq
      if  ;; label = @2
        local.get 13
        i32.wrap_i64
        i32.const 316500
        i32.const 12
        call $fn_219
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=8
      local.get 2
      i32.load
      local.set 9
      local.get 8
      i32.const 52
      i32.store offset=168
      local.get 8
      i32.const 39347
      i32.store offset=164
      local.get 8
      local.get 9
      i32.store offset=172
      local.get 8
      local.get 9
      i32.store offset=84
      local.get 8
      local.get 8
      i64.load offset=164 align=4
      i64.store offset=72
      local.get 8
      i32.const 84
      i32.add
      local.get 8
      i32.const 72
      i32.add
      call $fn_233
    end
    local.get 5
    local.get 5
    i32.load
    i32.load offset=116
    call_indirect (type 1)
    local.set 9
    block  ;; label = @1
      local.get 7
      i32.const -3
      i32.and
      i32.const 1
      i32.eq
      br_if 0 (;@1;)
      local.get 9
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      local.get 1
      i32.load
      local.set 9
      local.get 8
      i32.const 37
      i32.store offset=156
      local.get 8
      i32.const 59510
      i32.store offset=152
      local.get 8
      local.get 9
      i32.store offset=160
      local.get 8
      local.get 9
      i32.store offset=68
      local.get 8
      local.get 8
      i64.load offset=152 align=4
      i64.store offset=56
      local.get 8
      i32.const 68
      i32.add
      local.get 8
      i32.const 56
      i32.add
      call $fn_233
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        i32.load8_u offset=1
        i32.const 2
        i32.ne
        br_if 0 (;@2;)
        local.get 7
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=32
        i32.const -1
        i32.ne
        br_if 0 (;@2;)
        local.get 4
        i32.const 16
        i32.and
        if  ;; label = @3
          local.get 0
          i32.load offset=8
          local.get 1
          i32.load
          local.set 10
          local.get 8
          i32.const 48
          i32.store offset=144
          local.get 8
          i32.const 34076
          i32.store offset=140
          local.get 8
          local.get 10
          i32.store offset=148
          local.get 8
          local.get 10
          i32.store offset=52
          local.get 8
          local.get 8
          i64.load offset=140 align=4
          i64.store offset=40
          local.get 8
          i32.const 52
          i32.add
          local.get 8
          i32.const 40
          i32.add
          call $fn_233
          br 2 (;@1;)
        end
        local.get 10
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=8
        local.get 1
        i32.load
        local.set 10
        local.get 8
        i32.const 49
        i32.store offset=132
        local.get 8
        i32.const 34026
        i32.store offset=128
        local.get 8
        local.get 10
        i32.store offset=136
        local.get 8
        local.get 10
        i32.store offset=36
        local.get 8
        local.get 8
        i64.load offset=128 align=4
        i64.store offset=24
        local.get 8
        i32.const 36
        i32.add
        local.get 8
        i32.const 24
        i32.add
        call $fn_233
        br 1 (;@1;)
      end
      local.get 4
      i32.const -49
      i32.and
      local.get 4
      local.get 4
      i32.const 48
      i32.and
      i32.const 16
      i32.eq
      select
      local.get 4
      local.get 7
      i32.const 3
      i32.eq
      select
      local.set 4
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 6
          i64.load align=4
          local.tee 13
          i64.const 4294967296
          i64.lt_u
          br_if 0 (;@3;)
          local.get 13
          i32.wrap_i64
          local.tee 11
          i32.load8_u
          i32.const 36
          i32.ne
          br_if 0 (;@3;)
          local.get 13
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          i32.const 1
          i32.sub
          local.tee 9
          i32.const 2147483640
          i32.ge_u
          br_if 2 (;@1;)
          block  ;; label = @4
            block  ;; label = @5
              local.get 13
              i64.const 51539607552
              i64.ge_u
              if  ;; label = @6
                local.get 9
                i32.const 7
                i32.or
                local.tee 12
                i32.const 1
                i32.add
                call $allocate_or_abort_207
                local.set 10
                local.get 8
                local.get 12
                i32.const 2147483647
                i32.sub
                i32.store offset=124
                local.get 8
                local.get 10
                i32.store offset=116
                local.get 8
                local.get 9
                i32.store offset=120
                br 1 (;@5;)
              end
              local.get 8
              local.get 9
              i32.store8 offset=127
              local.get 8
              i32.const 116
              i32.add
              local.set 10
              local.get 9
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 9
            i32.eqz
            br_if 0 (;@4;)
            local.get 10
            local.get 11
            i32.const 1
            i32.add
            local.get 9
            memory.copy
          end
          local.get 9
          local.get 10
          i32.add
          i32.const 0
          i32.store8
          local.get 8
          i32.const 116
          i32.add
          i32.const 27392
          i32.const 7
          call $fn_260
          local.tee 11
          i32.load offset=4
          local.set 10
          local.get 11
          i32.load
          local.set 12
          local.get 11
          i64.const 0
          i64.store align=4
          local.get 11
          i32.load offset=8
          local.set 9
          local.get 11
          i32.const 0
          i32.store offset=8
          local.get 8
          i32.load8_s offset=127
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 8
            i32.load offset=124
            drop
            local.get 8
            i32.load offset=116
            call $free
          end
          local.get 6
          i64.load align=4
          local.set 13
          br 1 (;@2;)
        end
        local.get 8
        local.get 13
        i64.store offset=16
        local.get 8
        local.get 13
        i64.store offset=104
        local.get 8
        i32.const 16
        i32.add
        call $fn_5473
        i32.const -1
        i32.eq
        if  ;; label = @3
          i32.const 0
          local.set 9
          i32.const 0
          local.set 10
          br 1 (;@2;)
        end
        local.get 8
        local.get 13
        i64.store offset=88
        local.get 8
        i32.const 0
        i32.store offset=100
        local.get 0
        i32.load offset=16
        local.set 6
        local.get 8
        local.get 13
        i64.store offset=8
        local.get 8
        i32.const 116
        i32.add
        local.get 8
        i32.const 100
        i32.add
        local.get 8
        i32.const 8
        i32.add
        local.get 6
        call $fn_3430
        local.get 8
        i32.load offset=124
        local.set 9
        local.get 8
        i32.load offset=120
        local.set 10
        local.get 8
        i32.load offset=116
        local.set 12
      end
      local.get 0
      i32.load offset=4
      i32.load8_u
      i32.const 0
      i32.ne
      local.set 6
      local.get 2
      i32.load
      local.set 2
      local.get 1
      i32.load
      local.set 1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 5
            local.get 5
            i32.load
            i32.load offset=40
            call_indirect (type 1)
            local.tee 0
            local.get 0
            i32.load
            i32.load offset=124
            call_indirect (type 1)
            br_if 0 (;@4;)
            local.get 10
            local.get 9
            i32.const 24
            i32.shr_u
            local.get 9
            i32.const 0
            i32.lt_s
            select
            br_if 0 (;@4;)
            local.get 3
            i32.const 316448
            call $fn_3428
            br_if 1 (;@3;)
          end
          i32.const 108
          call $fn_245
          local.tee 0
          local.get 6
          i32.store8 offset=37
          local.get 0
          local.get 7
          i32.store8 offset=36
          local.get 0
          local.get 2
          i32.store offset=32
          local.get 0
          local.get 4
          i32.store offset=28
          local.get 0
          i32.const 0
          i32.store offset=24
          local.get 0
          local.get 5
          i32.store offset=20
          local.get 0
          local.get 13
          i64.store offset=12 align=4
          local.get 0
          i32.const 11
          i32.store offset=8
          local.get 0
          local.get 1
          i32.store offset=4
          local.get 0
          i32.const 0
          i32.store offset=40
          local.get 0
          i32.const 930952
          i32.store
          local.get 3
          i32.load offset=48
          local.set 1
          local.get 3
          v128.load offset=32 align=4
          local.set 14
          local.get 3
          v128.load offset=16 align=4
          local.set 15
          local.get 3
          v128.load align=4
          local.set 16
          local.get 0
          local.get 9
          i32.store offset=104
          local.get 0
          local.get 10
          i32.store offset=100
          local.get 0
          local.get 12
          i32.store offset=96
          local.get 0
          local.get 16
          v128.store offset=44 align=4
          local.get 0
          local.get 15
          v128.store offset=60 align=4
          local.get 0
          local.get 14
          v128.store offset=76 align=4
          local.get 0
          local.get 1
          i32.store offset=92
          br 1 (;@2;)
        end
        i32.const 40
        call $fn_245
        local.tee 0
        local.get 5
        i32.store offset=20
        local.get 0
        local.get 13
        i64.store offset=12 align=4
        local.get 0
        i32.const 11
        i32.store offset=8
        local.get 0
        local.get 1
        i32.store offset=4
        local.get 0
        local.get 6
        i32.store8 offset=37
        local.get 0
        local.get 7
        i32.store8 offset=36
        local.get 0
        local.get 2
        i32.store offset=32
        local.get 0
        local.get 4
        i32.store offset=28
        local.get 0
        i32.const 0
        i32.store offset=24
        local.get 0
        i32.const 930912
        i32.store
        local.get 9
        i32.const 0
        i32.ge_s
        br_if 0 (;@2;)
        local.get 12
        call $free
      end
      local.get 8
      i32.const 176
      i32.add
      global.set 0
      local.get 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 3427
  ;; Public source: SkSL::(anonymous namespace)::ConstantExpressionVisitor::visitExpression(SkSL::Expression const&) | src/sksl/analysis/SkSLIsConstantExpression.cpp | match: exact
  ;; Initial table slot: 2175
  (func $fn_3427 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.load offset=8
              i32.const 25
              i32.sub
              br_table 1 (;@4;) 3 (;@2;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 3 (;@2;) 2 (;@3;) 3 (;@2;) 3 (;@2;) 2 (;@3;) 4 (;@1;) 3 (;@2;) 3 (;@2;) 2 (;@3;) 2 (;@3;) 4 (;@1;) 2 (;@3;) 2 (;@3;) 3 (;@2;) 0 (;@5;) 3 (;@2;)
            end
            local.get 3
            local.get 1
            i32.load offset=16
            local.tee 1
            i32.store offset=12
            block  ;; label = @5
              local.get 1
              i32.load8_u offset=28
              i32.const 4
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.load8_u offset=36
              br_table 4 (;@1;) 0 (;@5;) 4 (;@1;) 0 (;@5;)
            end
            local.get 0
            i32.load offset=4
            local.tee 2
            i32.eqz
            br_if 2 (;@2;)
            block (result i32)  ;; label = @5
              i32.const 0
              local.get 2
              i32.load offset=4
              local.tee 1
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              drop
              i32.const 1
              local.get 3
              i32.load offset=12
              local.tee 4
              i32.const 16
              i32.shr_u
              local.get 4
              i32.xor
              i32.const -2048144789
              i32.mul
              local.tee 0
              i32.const 13
              i32.shr_u
              local.get 0
              i32.xor
              i32.const -1028477387
              i32.mul
              local.tee 0
              i32.const 16
              i32.shr_u
              local.get 0
              i32.xor
              local.tee 0
              local.get 0
              i32.const 1
              i32.le_u
              select
              local.tee 5
              local.get 1
              i32.const 1
              i32.sub
              i32.and
              local.set 0
              local.get 2
              i32.load offset=8
              local.set 6
              i32.const 0
              local.set 2
              loop  ;; label = @6
                i32.const 0
                local.get 6
                local.get 0
                i32.const 3
                i32.shl
                i32.add
                local.tee 7
                i32.load
                local.tee 8
                i32.eqz
                br_if 1 (;@5;)
                drop
                block  ;; label = @7
                  local.get 5
                  local.get 8
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 7
                  i32.load offset=4
                  local.get 4
                  i32.ne
                  br_if 0 (;@7;)
                  i32.const 1
                  br 2 (;@5;)
                end
                local.get 0
                local.get 1
                i32.const 0
                local.get 0
                i32.const 0
                i32.le_s
                select
                i32.add
                i32.const 1
                i32.sub
                local.set 0
                local.get 2
                i32.const 1
                i32.add
                local.tee 2
                local.get 1
                i32.ne
                br_if 0 (;@6;)
              end
              i32.const 0
            end
            i32.const 1
            i32.xor
            local.set 2
            br 3 (;@1;)
          end
          local.get 1
          i32.load8_u offset=20
          i32.const 34
          i32.eq
          br_if 1 (;@2;)
        end
        local.get 0
        local.get 1
        call $fn_585
        local.set 2
        br 1 (;@1;)
      end
      i32.const 1
      local.set 2
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 3428
  ;; Public source: SkSL::Layout::operator==(SkSL::Layout const&) const | src/sksl/ir/SkSLLayout.cpp | match: exact
  (func $fn_3428 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load
      local.get 1
      i32.load
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.get 1
      i32.load offset=4
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      local.get 1
      i32.load offset=8
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.get 1
      i32.load offset=12
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      local.get 1
      i32.load offset=16
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=20
      local.get 1
      i32.load offset=20
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=24
      local.get 1
      i32.load offset=24
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=28
      local.get 1
      i32.load offset=28
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=32
      local.get 1
      i32.load offset=32
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=36
      local.get 1
      i32.load offset=36
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=40
      local.get 1
      i32.load offset=40
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=44
      local.get 1
      i32.load offset=44
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=48
      local.get 1
      i32.load offset=48
      i32.eq
      local.set 2
    end
    local.get 2)
  ;; Function 3429
  ;; Public source: SkSL::Layout::checkPermittedLayout(SkSL::Context const&, SkSL::Position, SkEnumBitMask<SkSL::LayoutFlag>) const | src/sksl/ir/SkSLLayout.cpp | match: close
  (func $fn_3429 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 160
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.load
    local.tee 0
    i32.const 122880
    i32.and
    local.tee 5
    local.get 5
    i32.const 1
    i32.sub
    i32.and
    local.tee 6
    if  ;; label = @1
      local.get 1
      i32.load offset=8
      local.get 2
      i32.load
      local.set 5
      local.get 4
      i32.const 38
      i32.store offset=152
      local.get 4
      i32.const 65380
      i32.store offset=148
      local.get 4
      local.get 5
      i32.store offset=156
      local.get 4
      local.get 5
      i32.store offset=64
      local.get 4
      local.get 4
      i64.load offset=148 align=4
      i64.store offset=56
      local.get 4
      i32.const -64
      i32.sub
      local.get 4
      i32.const 56
      i32.add
      call $fn_233
    end
    local.get 0
    i32.const 917504
    i32.and
    local.tee 5
    local.get 5
    i32.const 1
    i32.sub
    i32.and
    if (result i32)  ;; label = @1
      local.get 1
      i32.load offset=8
      local.get 2
      i32.load
      local.set 5
      local.get 4
      i32.const 43
      i32.store offset=140
      local.get 4
      i32.const 65295
      i32.store offset=136
      local.get 4
      local.get 5
      i32.store offset=144
      local.get 4
      local.get 5
      i32.store offset=52
      local.get 4
      local.get 4
      i64.load offset=136 align=4
      i64.store offset=40
      local.get 4
      i32.const 52
      i32.add
      local.get 4
      i32.const 40
      i32.add
      call $fn_233
      i32.const 0
    else
      local.get 6
      i32.eqz
    end
    drop
    block  ;; label = @1
      local.get 0
      i32.const 384
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 64
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=8
      local.get 2
      i32.load
      local.set 5
      local.get 4
      i32.const 58
      i32.store offset=128
      local.get 4
      i32.const 111637
      i32.store offset=124
      local.get 4
      local.get 5
      i32.store offset=132
      local.get 4
      local.get 5
      i32.store offset=36
      local.get 4
      local.get 4
      i64.load offset=124 align=4
      i64.store offset=24
      local.get 4
      i32.const 36
      i32.add
      local.get 4
      i32.const 24
      i32.add
      call $fn_233
    end
    local.get 3
    local.get 3
    i32.const -385
    i32.and
    local.get 0
    i32.const 114688
    i32.and
    select
    local.tee 3
    local.get 3
    i32.const -3
    i32.and
    local.get 0
    i32.const 40960
    i32.and
    select
    local.tee 3
    i32.const -1025
    i32.and
    local.get 3
    local.get 0
    i32.const 16384
    i32.and
    select
    local.set 8
    i32.const 0
    local.set 3
    block  ;; label = @1
      loop  ;; label = @2
        local.get 3
        i32.const 930624
        i32.add
        local.tee 5
        i32.load
        local.tee 7
        local.get 0
        i32.and
        if  ;; label = @3
          local.get 7
          local.get 8
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.load offset=8
            local.get 4
            local.get 2
            i32.load
            i32.store offset=120
            local.get 5
            i32.load offset=4
            local.tee 10
            call $fn_218
            local.tee 5
            i32.const 2147483640
            i32.ge_u
            br_if 3 (;@1;)
            block  ;; label = @5
              block  ;; label = @6
                local.get 5
                i32.const 11
                i32.ge_u
                if  ;; label = @7
                  local.get 5
                  i32.const 7
                  i32.or
                  local.tee 11
                  i32.const 1
                  i32.add
                  call $allocate_or_abort_207
                  local.set 6
                  local.get 4
                  local.get 11
                  i32.const 2147483647
                  i32.sub
                  i32.store offset=76
                  local.get 4
                  local.get 6
                  i32.store offset=68
                  local.get 4
                  local.get 5
                  i32.store offset=72
                  br 1 (;@6;)
                end
                local.get 4
                local.get 5
                i32.store8 offset=79
                local.get 4
                i32.const 68
                i32.add
                local.set 6
                local.get 5
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 5
              i32.eqz
              br_if 0 (;@5;)
              local.get 6
              local.get 10
              local.get 5
              memory.copy
            end
            local.get 5
            local.get 6
            i32.add
            i32.const 0
            i32.store8
            local.get 4
            local.get 4
            i32.const 68
            i32.add
            i32.const 112783
            i32.const 18
            call $fn_260
            local.tee 5
            i32.load offset=8
            i32.store offset=88
            local.get 4
            local.get 5
            i64.load align=4
            i64.store offset=80
            local.get 5
            i64.const 0
            i64.store align=4
            local.get 5
            i32.const 0
            i32.store offset=8
            local.get 4
            local.get 4
            i32.const 80
            i32.add
            i32.const 59486
            i32.const 23
            call $fn_212
            local.tee 5
            i32.load offset=8
            i32.store offset=104
            local.get 4
            local.get 5
            i64.load align=4
            i64.store offset=96
            local.get 5
            i64.const 0
            i64.store align=4
            local.get 5
            i32.const 0
            i32.store offset=8
            local.get 4
            local.get 4
            i32.load offset=100
            local.get 4
            i32.load8_s offset=107
            local.tee 5
            local.get 5
            i32.const 0
            i32.lt_s
            local.tee 5
            select
            i32.store offset=116
            local.get 4
            local.get 4
            i32.load offset=96
            local.get 4
            i32.const 96
            i32.add
            local.get 5
            select
            i32.store offset=112
            local.get 4
            local.get 4
            i32.load offset=120
            i32.store offset=20
            local.get 4
            local.get 4
            i64.load offset=112 align=4
            i64.store offset=8
            local.get 4
            i32.const 20
            i32.add
            local.get 4
            i32.const 8
            i32.add
            call $fn_233
            local.get 4
            i32.load8_s offset=107
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 4
              i32.load offset=104
              drop
              local.get 4
              i32.load offset=96
              call $free
            end
            local.get 4
            i32.load8_s offset=91
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 4
              i32.load offset=88
              drop
              local.get 4
              i32.load offset=80
              call $free
            end
            local.get 4
            i32.load8_s offset=79
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 4
              i32.load offset=76
              drop
              local.get 4
              i32.load offset=68
              call $free
            end
          end
          local.get 0
          local.get 7
          i32.const -1
          i32.xor
          i32.and
          local.set 0
        end
        local.get 3
        i32.const 8
        i32.add
        local.tee 3
        i32.const 184
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 4
      i32.const 160
      i32.add
      global.set 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 3430
  ;; Public source: SkSL::Mangler::uniqueName(std::__2::basic_string_view<char, std::__2::char_traits<char>>, SkSL::SymbolTable*) | src/sksl/SkSLMangler.cpp | match: exact
  (func $fn_3430 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 272
    i32.sub
    local.tee 4
    global.set 0
    local.get 2
    i64.load align=4
    local.tee 10
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    local.set 7
    local.get 10
    i32.wrap_i64
    local.set 6
    block  ;; label = @1
      local.get 10
      i64.const 4294967296
      i64.lt_u
      br_if 0 (;@1;)
      local.get 6
      i32.load8_u
      i32.const 36
      i32.eq
      if  ;; label = @2
        local.get 2
        local.get 7
        i32.const 1
        i32.sub
        i32.store offset=4
        local.get 2
        local.get 6
        i32.const 1
        i32.add
        i32.store
        local.get 2
        i64.load align=4
        local.tee 10
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.set 7
        local.get 10
        i32.wrap_i64
        local.set 6
        local.get 10
        i64.const 4294967296
        i64.lt_u
        br_if 1 (;@1;)
      end
      local.get 10
      i32.wrap_i64
      i32.load8_u
      i32.const 95
      i32.ne
      br_if 0 (;@1;)
      i32.const 1
      local.set 5
      loop  ;; label = @2
        local.get 5
        local.tee 8
        i32.const 1
        i32.add
        local.set 5
        local.get 6
        local.get 8
        i32.add
        i32.load8_s
        local.tee 9
        i32.const 48
        i32.sub
        i32.const 10
        i32.lt_u
        br_if 0 (;@2;)
      end
      block  ;; label = @2
        local.get 8
        i32.const 2
        i32.lt_u
        br_if 0 (;@2;)
        local.get 9
        i32.const 95
        i32.ne
        br_if 0 (;@2;)
        local.get 5
        local.get 6
        i32.add
        local.tee 8
        i32.load8_u
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.get 8
        i32.store
        local.get 2
        local.get 7
        local.get 5
        i32.sub
        local.tee 7
        i32.store offset=4
        local.get 8
        local.set 6
        br 1 (;@1;)
      end
      local.get 2
      local.get 7
      i32.const 1
      i32.sub
      local.tee 7
      i32.store offset=4
      local.get 2
      local.get 6
      i32.const 1
      i32.add
      local.tee 6
      i32.store
    end
    local.get 4
    i32.const 95
    i32.store8
    local.get 4
    i32.const 1
    i32.or
    local.set 8
    local.get 4
    i32.const 256
    i32.add
    local.set 9
    local.get 4
    i64.extend_i32_u
    local.set 10
    loop  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      local.tee 2
      i32.const 1
      i32.add
      i32.store
      local.get 8
      local.get 2
      call $fn_2676
      local.tee 2
      i32.const 95
      i32.store8
      local.get 9
      local.get 2
      i32.const 1
      i32.add
      local.tee 2
      i32.sub
      local.tee 5
      local.get 7
      local.get 5
      local.get 7
      i32.lt_s
      select
      local.tee 5
      if  ;; label = @2
        local.get 2
        local.get 6
        local.get 5
        memory.copy
      end
      local.get 4
      local.get 2
      local.get 5
      i32.add
      local.tee 5
      local.get 4
      i32.sub
      local.tee 2
      i64.extend_i32_u
      i64.const 32
      i64.shl
      local.get 10
      i64.or
      i64.store offset=256
      local.get 4
      local.get 4
      local.get 2
      i32.const 0
      call $fn_250
      i32.store offset=264
      local.get 3
      local.get 4
      i32.const 256
      i32.add
      call $fn_1125
      br_if 0 (;@1;)
    end
    local.get 2
    i32.const 2147483640
    i32.lt_u
    if  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.const 11
          i32.ge_u
          if  ;; label = @4
            local.get 2
            i32.const 7
            i32.or
            local.tee 3
            i32.const 1
            i32.add
            call $allocate_or_abort_207
            local.set 1
            local.get 0
            local.get 3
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
            br 1 (;@3;)
          end
          local.get 0
          local.get 2
          i32.store8 offset=11
          local.get 4
          local.get 5
          i32.eq
          br_if 1 (;@2;)
        end
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 4
        local.get 2
        memory.copy
      end
      local.get 0
      local.get 2
      i32.add
      i32.const 0
      i32.store8
      local.get 4
      i32.const 272
      i32.add
      global.set 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 3431
  ;; Public source: SkSL::Expression::isIncomplete(SkSL::Context const&) const | src/sksl/ir/SkSLExpression.cpp | match: exact
  (func $fn_3431 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load offset=8
                i32.const 38
                i32.sub
                br_table 0 (;@6;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 1 (;@5;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 2 (;@4;) 3 (;@3;) 5 (;@1;)
              end
              local.get 1
              i32.load offset=8
              local.get 0
              i32.load offset=4
              local.set 0
              local.get 2
              i32.const 35
              i32.store offset=104
              local.get 2
              i32.const 51563
              i32.store offset=100
              local.get 2
              local.get 2
              i64.load offset=100 align=4
              i64.store
              local.get 2
              local.get 0
              local.get 0
              i32.const 24
              i32.shr_u
              i32.add
              i32.const 16777215
              i32.and
              i32.const 16777216
              i32.or
              local.tee 0
              i32.store offset=108
              local.get 2
              local.get 0
              i32.store offset=12
              local.get 2
              i32.const 12
              i32.add
              local.get 2
              call $fn_233
              br 3 (;@2;)
            end
            local.get 1
            i32.load offset=8
            local.get 0
            i32.load offset=4
            local.set 0
            local.get 2
            i32.const 33
            i32.store offset=92
            local.get 2
            i32.const 51715
            i32.store offset=88
            local.get 2
            local.get 2
            i64.load offset=88 align=4
            i64.store offset=16
            local.get 2
            local.get 0
            local.get 0
            i32.const 24
            i32.shr_u
            i32.add
            i32.const 16777215
            i32.and
            i32.const 16777216
            i32.or
            local.tee 0
            i32.store offset=96
            local.get 2
            local.get 0
            i32.store offset=28
            local.get 2
            i32.const 28
            i32.add
            local.get 2
            i32.const 16
            i32.add
            call $fn_233
            br 2 (;@2;)
          end
          local.get 1
          i32.load offset=8
          local.get 0
          i32.load offset=4
          local.set 0
          local.get 2
          i32.const 44
          i32.store offset=80
          local.get 2
          i32.const 48100
          i32.store offset=76
          local.get 2
          local.get 2
          i64.load offset=76 align=4
          i64.store offset=32
          local.get 2
          local.get 0
          local.get 0
          i32.const 24
          i32.shr_u
          i32.add
          i32.const 16777215
          i32.and
          i32.const 16777216
          i32.or
          local.tee 0
          i32.store offset=84
          local.get 2
          local.get 0
          i32.store offset=44
          local.get 2
          i32.const 44
          i32.add
          local.get 2
          i32.const 32
          i32.add
          call $fn_233
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=12
        local.tee 4
        local.get 1
        i32.load
        i32.load offset=436
        local.get 4
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=8
        local.get 0
        i32.load offset=4
        local.set 0
        local.get 2
        i32.const 18
        i32.store offset=68
        local.get 2
        i32.const 48847
        i32.store offset=64
        local.get 2
        local.get 0
        i32.store offset=72
        local.get 2
        local.get 0
        i32.store offset=60
        local.get 2
        local.get 2
        i64.load offset=64 align=4
        i64.store offset=48
        local.get 2
        i32.const 60
        i32.add
        local.get 2
        i32.const 48
        i32.add
        call $fn_233
      end
      i32.const 1
      local.set 3
    end
    local.get 2
    i32.const 112
    i32.add
    global.set 0
    local.get 3)
  ;; Function 3432
  ;; Public source: SkSL::ModifierFlags::checkPermittedFlags(SkSL::Context const&, SkSL::Position, SkSL::ModifierFlags) const | src/sksl/ir/SkSLModifierFlags.cpp | match: exact
  (func $fn_3432 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 4
    global.set 0
    local.get 0
    i32.load
    local.set 6
    i32.const 0
    local.set 0
    block  ;; label = @1
      loop  ;; label = @2
        local.get 0
        i32.const 928848
        i32.add
        local.tee 5
        i32.load
        local.tee 8
        local.get 6
        i32.and
        if  ;; label = @3
          local.get 3
          local.get 8
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.load offset=8
            local.get 4
            local.get 2
            i32.load
            i32.store offset=60
            local.get 5
            i32.load offset=4
            local.tee 10
            call $fn_218
            local.tee 5
            i32.const 2147483640
            i32.ge_u
            br_if 3 (;@1;)
            block  ;; label = @5
              block  ;; label = @6
                local.get 5
                i32.const 11
                i32.ge_u
                if  ;; label = @7
                  local.get 5
                  i32.const 7
                  i32.or
                  local.tee 11
                  i32.const 1
                  i32.add
                  call $allocate_or_abort_207
                  local.set 7
                  local.get 4
                  local.get 11
                  i32.const 2147483647
                  i32.sub
                  i32.store offset=20
                  local.get 4
                  local.get 7
                  i32.store offset=12
                  local.get 4
                  local.get 5
                  i32.store offset=16
                  br 1 (;@6;)
                end
                local.get 4
                local.get 5
                i32.store8 offset=23
                local.get 4
                i32.const 12
                i32.add
                local.set 7
                local.get 5
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 5
              i32.eqz
              br_if 0 (;@5;)
              local.get 7
              local.get 10
              local.get 5
              memory.copy
            end
            local.get 5
            local.get 7
            i32.add
            i32.const 0
            i32.store8
            local.get 4
            local.get 4
            i32.const 12
            i32.add
            i32.const 113991
            i32.const 1
            call $fn_260
            local.tee 5
            i32.load offset=8
            i32.store offset=32
            local.get 4
            local.get 5
            i64.load align=4
            i64.store offset=24
            local.get 5
            i64.const 0
            i64.store align=4
            local.get 5
            i32.const 0
            i32.store offset=8
            local.get 4
            local.get 4
            i32.const 24
            i32.add
            i32.const 59486
            i32.const 23
            call $fn_212
            local.tee 5
            i32.load offset=8
            i32.store offset=48
            local.get 4
            local.get 5
            i64.load align=4
            i64.store offset=40
            local.get 5
            i64.const 0
            i64.store align=4
            local.get 5
            i32.const 0
            i32.store offset=8
            local.get 4
            local.get 4
            i32.load offset=44
            local.get 4
            i32.load8_s offset=51
            local.tee 5
            local.get 5
            i32.const 0
            i32.lt_s
            local.tee 5
            select
            i32.store offset=56
            local.get 4
            local.get 4
            i32.load offset=40
            local.get 4
            i32.const 40
            i32.add
            local.get 5
            select
            i32.store offset=52
            local.get 4
            local.get 4
            i32.load offset=60
            i32.store offset=8
            local.get 4
            local.get 4
            i64.load offset=52 align=4
            i64.store
            local.get 4
            i32.const 8
            i32.add
            local.get 4
            call $fn_233
            local.get 4
            i32.load8_s offset=51
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 4
              i32.load offset=48
              drop
              local.get 4
              i32.load offset=40
              call $free
            end
            local.get 4
            i32.load8_s offset=35
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 4
              i32.load offset=32
              drop
              local.get 4
              i32.load offset=24
              call $free
            end
            local.get 4
            i32.load8_s offset=23
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 4
              i32.load offset=20
              drop
              local.get 4
              i32.load offset=12
              call $free
            end
          end
          local.get 6
          local.get 8
          i32.const -1
          i32.xor
          i32.and
          local.set 6
        end
        local.get 0
        i32.const 8
        i32.add
        local.tee 0
        i32.const 152
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 4
      i32.const -64
      i32.sub
      global.set 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 3433
  ;; Public source: std::__2::basic_stringbuf<char, std::__2::char_traits<char>, std::__2::allocator<char>>::__init_buf_ptrs[abi:nn190106]() | src/sksl/SkSLString.cpp (shared by several files) | match: exact
  (func $fn_3433 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.const 0
    i32.store offset=44
    local.get 0
    i32.load offset=32
    local.tee 3
    local.get 0
    i32.const 32
    i32.add
    local.tee 4
    local.get 0
    i32.load8_s offset=43
    local.tee 6
    i32.const 0
    i32.lt_s
    local.tee 1
    select
    local.set 2
    local.get 0
    i32.load offset=36
    local.get 6
    local.get 1
    select
    local.set 1
    local.get 0
    i32.load offset=48
    local.tee 5
    i32.const 8
    i32.and
    if  ;; label = @1
      local.get 0
      local.get 2
      i32.store offset=12
      local.get 0
      local.get 2
      i32.store offset=8
      local.get 0
      local.get 1
      local.get 2
      i32.add
      local.tee 7
      i32.store offset=16
      local.get 0
      local.get 7
      i32.store offset=44
    end
    block  ;; label = @1
      local.get 5
      i32.const 16
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      local.get 2
      i32.add
      i32.store offset=44
      block  ;; label = @2
        local.get 1
        i32.const 10
        local.get 0
        i32.load offset=40
        i32.const 2147483647
        i32.and
        i32.const 1
        i32.sub
        local.tee 7
        local.get 6
        i32.const 0
        i32.ge_s
        select
        local.tee 5
        i32.lt_u
        if  ;; label = @3
          local.get 4
          local.get 5
          local.get 1
          i32.sub
          call $fn_3646
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 6
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 0
            local.get 7
            i32.store offset=36
            br 1 (;@3;)
          end
          local.get 0
          i32.const 10
          i32.store8 offset=43
          local.get 4
          local.set 3
        end
        local.get 3
        local.get 5
        i32.add
        i32.const 0
        i32.store8
      end
      local.get 0
      local.get 2
      i32.store offset=24
      local.get 0
      local.get 2
      i32.store offset=20
      local.get 0
      local.get 2
      local.get 0
      i32.load offset=36
      local.get 0
      i32.load8_s offset=43
      local.tee 3
      local.get 3
      i32.const 0
      i32.lt_s
      select
      i32.add
      i32.store offset=28
      local.get 0
      i32.load8_u offset=48
      i32.const 3
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 2
          i32.const 2
          i32.sub
          local.get 2
          i32.const 2147483647
          i32.add
          local.get 1
          i32.const 2147483647
          i32.sub
          local.tee 3
          i32.const 0
          i32.lt_s
          local.tee 4
          select
          local.set 2
          i32.const 1
          local.get 3
          local.get 4
          select
          local.set 1
          br 1 (;@2;)
        end
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 1
      local.get 2
      i32.add
      i32.store offset=24
    end)
  ;; Function 3434
  ;; Public source: std::__2::vector<unsigned short, std::__2::allocator<unsigned short>>::__append(unsigned long) | src/encode/SkICC.cpp (shared by several files) | match: exact
  ;; Direct callers in the API: pencil_canvas_draw_simple_text
  (func $fn_3434 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 1
    local.get 0
    i32.load offset=8
    local.tee 3
    local.get 0
    i32.load offset=4
    local.tee 2
    i32.sub
    i32.const 1
    i32.shr_s
    i32.le_u
    if  ;; label = @1
      local.get 0
      local.get 1
      if (result i32)  ;; label = @2
        local.get 1
        i32.const 1
        i32.shl
        local.tee 0
        if  ;; label = @3
          local.get 2
          i32.const 0
          local.get 0
          memory.fill
        end
        local.get 0
        local.get 2
        i32.add
      else
        local.get 2
      end
      i32.store offset=4
      return
    end
    block  ;; label = @1
      local.get 2
      local.get 0
      i32.load
      local.tee 2
      i32.sub
      local.tee 6
      i32.const 1
      i32.shr_s
      local.tee 5
      local.get 1
      i32.add
      local.tee 4
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        i32.const 2147483647
        local.get 3
        local.get 2
        i32.sub
        local.tee 3
        local.get 4
        local.get 3
        local.get 4
        i32.gt_u
        select
        local.get 3
        i32.const 2147483646
        i32.ge_u
        select
        local.tee 4
        if  ;; label = @3
          local.get 4
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 4
          i32.const 1
          i32.shl
          call $allocate_or_abort_207
          local.set 7
        end
        local.get 6
        local.get 7
        i32.add
        local.set 3
        local.get 1
        i32.const 1
        i32.shl
        local.tee 1
        if  ;; label = @3
          local.get 3
          i32.const 0
          local.get 1
          memory.fill
        end
        local.get 3
        local.get 5
        i32.const 1
        i32.shl
        i32.sub
        local.set 5
        local.get 6
        if  ;; label = @3
          local.get 5
          local.get 2
          local.get 6
          memory.copy
        end
        local.get 0
        local.get 7
        local.get 4
        i32.const 1
        i32.shl
        i32.add
        i32.store offset=8
        local.get 0
        local.get 1
        local.get 3
        i32.add
        i32.store offset=4
        local.get 0
        local.get 5
        i32.store
        local.get 2
        if  ;; label = @3
          local.get 2
          call $free
        end
        return
      end
      call $fn_225
      unreachable
    end
    call $fn_237
    unreachable)
  ;; Function 3435
  ;; Public source: sktext::GlyphRunBuilder::makeGlyphRunList(sktext::GlyphRun const&, SkPaint const&, SkPoint) | src/text/GlyphRun.cpp | match: exact
  ;; Direct call path from pencil_canvas_draw_glyphs
  ;; Direct callers in the API: pencil_canvas_draw_glyphs
  (func $via_canvas_draw_glyphs_3435 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 2
    i32.load offset=32
    local.set 6
    local.get 2
    i32.load offset=28
    local.set 7
    local.get 5
    local.get 2
    i32.load offset=8
    i32.store offset=8
    local.get 5
    local.get 2
    i64.load align=4
    i64.store
    local.get 0
    i32.const 12
    i32.add
    local.get 2
    i32.const 36
    i32.add
    local.get 3
    local.get 5
    local.get 7
    local.get 6
    call $fn_5488
    local.get 4
    i64.load align=4
    local.set 8
    local.get 0
    local.get 1
    i32.store offset=36
    local.get 0
    local.get 8
    i64.store offset=28 align=4
    local.get 0
    i64.const 1
    i64.store offset=4 align=4
    local.get 0
    local.get 2
    i32.store
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 3436
  ;; Public source: SkFontPriv::ApproximateTransformedTextSize(SkFont const&, SkMatrix const&, SkPoint const&) | src/core/SkFont.cpp | match: exact
  (func $fn_3436 (type 49) (param i32 i32 i32) (result f32)
    (local f32 f32 f32 i32)
    local.get 1
    i32.load offset=36
    local.tee 6
    i32.const 192
    i32.and
    i32.const 128
    i32.eq
    if  ;; label = @1
      local.get 1
      i32.const 15
      i32.const 15
      i32.const 15
      i32.const 192
      local.get 1
      f32.load offset=32
      f32.const 0x1p+0 (;=1;)
      f32.ne
      select
      local.get 1
      f32.load offset=28
      f32.const 0x0p+0 (;=0;)
      f32.ne
      select
      local.get 1
      f32.load offset=24
      f32.const 0x0p+0 (;=0;)
      f32.ne
      select
      local.tee 6
      i32.store offset=36
    end
    local.get 6
    i32.const 8
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 0
      f32.load offset=4
      local.get 1
      call $fn_829
      f32.mul
      return
    end
    local.get 1
    local.get 2
    call $fn_2565
    local.set 3
    local.get 0
    f32.load offset=4
    local.set 4
    block  ;; label = @1
      local.get 3
      local.get 3
      f32.sub
      local.tee 5
      local.get 5
      f32.ne
      br_if 0 (;@1;)
      local.get 3
      f32.abs
      f32.const 0x1p-12 (;=0.000244141;)
      f32.le
      br_if 0 (;@1;)
      local.get 3
      f32.sqrt
      local.get 4
      f32.mul
      return
    end
    local.get 4
    f32.neg)
  ;; Function 3437
  ;; Direct call path from pencil_shader_make_two_point_conical_gradient
  (func $via_shader_make_two_point_conical_gradient_3437 (type 4) (param i32 i32 i32)
    (local i32 i32 f32 f32 f32 f32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=4
        local.tee 4
        i32.const 4
        i32.le_u
        if  ;; label = @3
          local.get 4
          local.get 2
          i32.load offset=4
          i32.eq
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store8 offset=40
        local.get 0
        i32.const 0
        i32.store8
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 4
            i32.const 1
            i32.sub
            br_table 1 (;@3;) 2 (;@2;) 2 (;@2;) 2 (;@2;) 0 (;@4;)
          end
          local.get 0
          i32.const 908636
          v128.load align=4
          v128.store align=4
          local.get 0
          i32.const 908668
          i64.load align=4
          i64.store offset=32 align=4
          local.get 0
          i32.const 908652
          v128.load align=4
          v128.store offset=16 align=4
          local.get 0
          i32.const 1
          i32.store8 offset=40
          br 2 (;@1;)
        end
        local.get 1
        i32.load
        local.tee 1
        f32.load
        local.set 5
        local.get 2
        i32.load
        local.tee 2
        f32.load
        local.set 7
        local.get 1
        f32.load offset=4
        local.set 6
        local.get 2
        f32.load offset=4
        local.set 8
        local.get 0
        i32.const 1
        i32.store8 offset=40
        local.get 0
        i32.const 1065353216
        i32.store offset=32
        local.get 0
        i64.const 0
        i64.store offset=24 align=4
        local.get 0
        i64.const 4575657221408423936
        i64.store offset=12 align=4
        local.get 0
        i64.const 1065353216
        i64.store align=4
        local.get 0
        local.get 8
        local.get 6
        f32.sub
        local.tee 6
        f32.store offset=20
        local.get 0
        local.get 7
        local.get 5
        f32.sub
        local.tee 5
        f32.store offset=8
        local.get 0
        i32.const 17
        i32.const 17
        i32.const 16
        local.get 6
        f32.const 0x0p+0 (;=0;)
        f32.ne
        select
        local.get 5
        f32.const 0x0p+0 (;=0;)
        f32.ne
        select
        i32.store offset=36
        br 1 (;@1;)
      end
      local.get 3
      i64.const 69784829952
      i64.store offset=80
      local.get 3
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store offset=64
      local.get 3
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store offset=48
      local.get 1
      i32.load
      local.get 3
      i32.const 48
      i32.add
      local.get 4
      i32.const 2
      i32.shl
      i32.const 908616
      i32.add
      i32.load
      local.tee 1
      call_indirect (type 3)
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store8 offset=40
        local.get 0
        i32.const 0
        i32.store8
        br 1 (;@1;)
      end
      local.get 3
      i32.const 4
      i32.add
      local.get 3
      i32.const 48
      i32.add
      call $fn_303
      local.get 3
      i32.load8_u offset=44
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store8 offset=40
        local.get 0
        i32.const 0
        i32.store8
        br 1 (;@1;)
      end
      local.get 2
      i32.load
      local.get 3
      i32.const 48
      i32.add
      local.get 1
      call_indirect (type 3)
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store8 offset=40
        local.get 0
        i32.const 0
        i32.store8
        br 1 (;@1;)
      end
      local.get 0
      local.get 3
      i32.const 48
      i32.add
      local.get 3
      i32.const 4
      i32.add
      call $fn_406
      local.get 0
      i32.const 1
      i32.store8 offset=40
    end
    local.get 3
    i32.const 96
    i32.add
    global.set 0)
  ;; Function 3438
  ;; Public source: SkTypeface::textToGlyphs(void const*, unsigned long, SkTextEncoding, SkSpan<unsigned short, 4294967295ul>) const | src/core/SkTypeface.cpp | match: likely
  (func $fn_3438 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 1072
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        block (result i32)  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 3
                    br_table 0 (;@8;) 1 (;@7;) 2 (;@6;) 3 (;@5;) 4 (;@4;)
                  end
                  local.get 1
                  local.get 2
                  call $fn_1970
                  br 4 (;@3;)
                end
                block (result i32)  ;; label = @7
                  i32.const -1
                  local.get 1
                  local.tee 6
                  i32.eqz
                  br_if 0 (;@7;)
                  drop
                  i32.const -1
                  local.get 1
                  local.get 2
                  i32.or
                  i32.const 1
                  i32.and
                  br_if 0 (;@7;)
                  drop
                  local.get 2
                  i32.const 2
                  i32.ge_u
                  if  ;; label = @8
                    local.get 1
                    local.get 2
                    i32.const -2
                    i32.and
                    i32.add
                    local.set 8
                    loop  ;; label = @9
                      local.get 6
                      i32.const 2
                      i32.add
                      local.set 9
                      block (result i32)  ;; label = @10
                        local.get 6
                        i32.load16_u
                        i32.const 64512
                        i32.and
                        local.tee 10
                        i32.const 55296
                        i32.ne
                        if  ;; label = @11
                          local.get 9
                          local.get 10
                          i32.const 56320
                          i32.ne
                          br_if 1 (;@10;)
                          drop
                          i32.const -1
                          br 4 (;@7;)
                        end
                        i32.const -1
                        local.get 8
                        local.get 9
                        i32.le_u
                        br_if 3 (;@7;)
                        drop
                        i32.const -1
                        local.get 6
                        i32.load16_u offset=2
                        i32.const 64512
                        i32.and
                        i32.const 56320
                        i32.ne
                        br_if 3 (;@7;)
                        drop
                        local.get 6
                        i32.const 4
                        i32.add
                      end
                      local.set 6
                      local.get 7
                      i32.const 1
                      i32.add
                      local.set 7
                      local.get 6
                      local.get 8
                      i32.lt_u
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 7
                end
                br 3 (;@3;)
              end
              local.get 2
              i32.const 2
              i32.shr_u
              br 2 (;@3;)
            end
            local.get 2
            i32.const 1
            i32.shr_u
            local.set 6
          end
          local.get 6
        end
        local.tee 8
        local.get 4
        i32.load offset=4
        i32.gt_u
        br_if 0 (;@2;)
        local.get 3
        i32.const 3
        i32.eq
        if  ;; label = @3
          local.get 8
          i32.const 1
          i32.shl
          local.tee 0
          i32.eqz
          br_if 1 (;@2;)
          local.get 4
          i32.load
          local.get 1
          local.get 0
          memory.copy
          br 1 (;@2;)
        end
        local.get 5
        local.get 5
        i32.const 32
        i32.add
        local.tee 6
        i32.store offset=28
        local.get 6
        local.set 7
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 3
              br_table 0 (;@5;) 1 (;@4;) 2 (;@3;) 4 (;@1;)
            end
            local.get 6
            local.set 3
            local.get 2
            i32.const 257
            i32.ge_u
            if  ;; label = @5
              local.get 2
              i32.const 4
              call $fn_277
              local.set 3
            end
            local.get 5
            local.get 3
            i32.store offset=28
            local.get 5
            local.get 1
            i32.store offset=1064
            local.get 1
            local.get 2
            i32.add
            local.set 1
            i32.const 0
            local.set 2
            loop  ;; label = @5
              local.get 5
              i32.const 1064
              i32.add
              local.get 1
              call $fn_573
              local.set 9
              local.get 5
              i32.load offset=28
              local.tee 7
              local.get 2
              i32.const 2
              i32.shl
              i32.add
              local.get 9
              i32.store
              local.get 2
              i32.const 1
              i32.add
              local.set 2
              local.get 5
              i32.load offset=1064
              local.get 1
              i32.lt_u
              br_if 0 (;@5;)
            end
            local.get 3
            local.set 1
            br 1 (;@3;)
          end
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.const 257
              i32.ge_u
              if  ;; label = @6
                local.get 5
                local.get 2
                i32.const 4
                call $fn_277
                local.tee 3
                i32.store offset=28
                local.get 5
                local.get 1
                i32.store offset=1064
                br 1 (;@5;)
              end
              local.get 5
              local.get 1
              i32.store offset=1064
              local.get 6
              local.set 3
              local.get 2
              i32.const 1
              i32.eq
              br_if 1 (;@4;)
            end
            local.get 1
            local.get 2
            i32.const -2
            i32.and
            i32.add
            local.set 1
            i32.const 0
            local.set 2
            loop  ;; label = @5
              local.get 5
              i32.const 1064
              i32.add
              local.get 1
              call $fn_4138
              local.set 9
              local.get 5
              i32.load offset=28
              local.tee 7
              local.get 2
              i32.const 2
              i32.shl
              i32.add
              local.get 9
              i32.store
              local.get 2
              i32.const 1
              i32.add
              local.set 2
              local.get 5
              i32.load offset=1064
              local.get 1
              i32.lt_u
              br_if 0 (;@5;)
            end
          end
          local.get 3
          local.set 1
        end
        local.get 4
        i64.load align=4
        local.tee 11
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.tee 2
        local.get 8
        local.get 2
        local.get 8
        i32.lt_u
        select
        local.tee 2
        if  ;; label = @3
          local.get 5
          local.get 2
          i32.store offset=1060
          local.get 5
          local.get 11
          i64.store32 offset=1056
          local.get 5
          local.get 2
          i32.store offset=1068
          local.get 5
          local.get 1
          i32.store offset=1064
          local.get 0
          i32.load
          i32.load offset=84
          local.set 1
          local.get 5
          local.get 5
          i64.load offset=1056 align=4
          i64.store offset=8
          local.get 5
          local.get 5
          i64.load offset=1064 align=4
          i64.store offset=16
          local.get 0
          local.get 5
          i32.const 16
          i32.add
          local.get 5
          i32.const 8
          i32.add
          local.get 1
          call_indirect (type 4)
          local.get 5
          i32.load offset=28
          local.set 7
        end
        local.get 6
        local.get 7
        i32.eq
        br_if 0 (;@2;)
        local.get 7
        call $free_if_nonzero_208
      end
      local.get 5
      i32.const 1072
      i32.add
      global.set 0
      local.get 8
      return
    end
    local.get 5
    i32.const 405
    i32.store offset=4
    local.get 5
    i32.const 44920
    i32.store
    i32.const 122135
    local.get 5
    call $fn_231
    unreachable)
  ;; Function 3439
  (func $fn_3439 (type 0) (param i32)
    (local i32)
    block  ;; label = @1
      i32.const 1853584
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853584
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1853544
      i64.const 4294967296
      i64.store
      i32.const 1853552
      i32.const 1
      i32.store
      i32.const 1853544
      i32.const 928540
      i32.store
      call $fn_5727
      local.set 1
      i32.const 1853560
      i32.const 328080
      i32.store
      i32.const 1853556
      local.get 1
      i32.store
      i32.const 1853564
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      i32.const 1853580
      i32.const 256
      i32.store16
      i32.const 1853544
      i32.const 928684
      i32.store
      i32.const 1853584
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1853544
    i32.const 1
    i32.atomic.rmw.add offset=4
    drop
    local.get 0
    i32.const 1853544
    i32.store)
  ;; Function 3440
  ;; Public source: GetVariationDesignPosition(FT_FaceRec_*, SkSpan<SkFontArguments::VariationPosition::Coordinate, 4294967295ul>) | src/ports/SkFontHost_FreeType.cpp | match: exact
  (func $fn_3440 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=9
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.const 0
        i32.store offset=28
        i32.const -1
        local.set 4
        local.get 0
        local.get 5
        i32.const 28
        i32.add
        call $fn_3513
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 2
          local.get 5
          i32.load offset=28
          local.tee 12
          i32.load
          local.tee 4
          i32.lt_u
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 4
            i32.const 5
            i32.ge_u
            if  ;; label = @5
              local.get 4
              i32.const 4
              call $fn_277
              local.set 3
              local.get 5
              i32.load offset=28
              i32.load
              local.set 4
              br 1 (;@4;)
            end
            local.get 5
            i32.const 12
            i32.add
            i32.const 0
            local.get 4
            select
            local.set 3
          end
          local.get 5
          local.get 3
          i32.store offset=8
          block  ;; label = @4
            local.get 0
            local.get 4
            local.get 3
            call $fn_3512
            if  ;; label = @5
              i32.const -1
              local.set 4
              local.get 5
              i32.load offset=8
              local.set 6
              br 1 (;@4;)
            end
            local.get 5
            i32.load offset=8
            local.set 6
            local.get 5
            i32.load offset=28
            local.tee 11
            i32.load
            local.tee 4
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 4
              br 1 (;@4;)
            end
            i32.const 0
            local.set 0
            local.get 2
            local.get 4
            i32.const 1
            i32.sub
            local.tee 3
            local.get 2
            local.get 3
            i32.lt_u
            select
            i32.const 1
            i32.add
            local.tee 3
            i32.const 5
            i32.ge_u
            if  ;; label = @5
              local.get 3
              local.get 3
              i32.const 3
              i32.and
              local.tee 0
              i32.const 4
              local.get 0
              select
              i32.sub
              local.set 0
              local.get 11
              i32.load offset=12
              local.set 7
              i32.const 0
              local.set 3
              loop  ;; label = @6
                local.get 7
                local.get 3
                i32.const 3
                i32.or
                local.tee 8
                i32.const 24
                i32.mul
                i32.add
                i32.load offset=16
                local.set 13
                local.get 7
                local.get 3
                i32.const 2
                i32.or
                local.tee 9
                i32.const 24
                i32.mul
                i32.add
                i32.load offset=16
                local.set 14
                local.get 7
                local.get 3
                i32.const 1
                i32.or
                local.tee 10
                i32.const 24
                i32.mul
                i32.add
                i32.load offset=16
                local.set 15
                local.get 1
                local.get 3
                i32.const 3
                i32.shl
                i32.add
                local.tee 16
                local.get 7
                local.get 3
                i32.const 24
                i32.mul
                i32.add
                i32.load offset=16
                i32.store
                local.get 1
                local.get 10
                i32.const 3
                i32.shl
                i32.add
                local.tee 10
                local.get 15
                i32.store
                local.get 1
                local.get 9
                i32.const 3
                i32.shl
                i32.add
                local.tee 9
                local.get 14
                i32.store
                local.get 1
                local.get 8
                i32.const 3
                i32.shl
                i32.add
                local.tee 8
                local.get 13
                i32.store
                local.get 16
                local.get 6
                local.get 3
                i32.const 2
                i32.shl
                i32.add
                v128.load align=4
                f32x4.convert_i32x4_s
                v128.const i32x4 0x37800000 0x37800000 0x37800000 0x37800000
                f32x4.mul
                local.tee 17
                f32x4.extract_lane 0
                f32.store offset=4
                local.get 10
                local.get 17
                f32x4.extract_lane 1
                f32.store offset=4
                local.get 9
                local.get 17
                f32x4.extract_lane 2
                f32.store offset=4
                local.get 8
                local.get 17
                f32x4.extract_lane 3
                f32.store offset=4
                local.get 3
                i32.const 4
                i32.add
                local.tee 3
                local.get 0
                i32.ne
                br_if 0 (;@6;)
              end
            end
            loop  ;; label = @5
              local.get 0
              local.get 2
              i32.eq
              br_if 4 (;@1;)
              local.get 1
              local.get 0
              i32.const 3
              i32.shl
              i32.add
              local.tee 3
              local.get 11
              i32.load offset=12
              local.get 0
              i32.const 24
              i32.mul
              i32.add
              i32.load offset=16
              i32.store
              local.get 3
              local.get 6
              local.get 0
              i32.const 2
              i32.shl
              i32.add
              i32.load
              f32.convert_i32_s
              f32.const 0x1p-16 (;=1.52588e-05;)
              f32.mul
              f32.store offset=4
              local.get 0
              i32.const 1
              i32.add
              local.tee 0
              local.get 4
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 6
          local.get 5
          i32.const 12
          i32.add
          i32.eq
          br_if 0 (;@3;)
          local.get 6
          call $free_if_nonzero_208
        end
        local.get 12
        call $free_if_nonzero_208
      end
      local.get 5
      i32.const 32
      i32.add
      global.set 0
      local.get 4
      return
    end
    unreachable)
  ;; Function 3441
  ;; Public source: GetAxes(FT_FaceRec_*, skia_private::STArray<4, SkFontParameters::Variation::Axis, true>*) | src/ports/SkFontHost_FreeType.cpp | match: exact
  (func $fn_3441 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    i32.const 1
    local.set 2
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=9
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 4
        i32.const 0
        i32.store offset=12
        local.get 0
        local.get 4
        i32.const 12
        i32.add
        call $fn_3513
        local.tee 7
        i32.eqz
        if  ;; label = @3
          local.get 4
          i32.load offset=12
          local.tee 8
          i32.load
          local.set 2
          global.get 0
          i32.const 32
          i32.sub
          local.tee 0
          global.set 0
          local.get 1
          i32.const 0
          i32.store offset=84
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              local.get 1
              i32.load offset=88
              i32.const 1
              i32.shr_u
              i32.gt_s
              if  ;; label = @6
                local.get 2
                i32.const 214748365
                i32.ge_u
                if  ;; label = @7
                  call $fn_230
                  local.get 1
                  i32.load offset=84
                  local.set 3
                end
                local.get 0
                i64.const 214748364
                i64.store offset=24
                local.get 0
                i32.const 20
                i32.store offset=16
                local.get 0
                i32.const 8
                i32.add
                local.get 0
                i32.const 16
                i32.add
                local.get 2
                local.get 3
                i32.add
                f64.const 0x1p+0 (;=1;)
                call $fn_220
                local.get 0
                i32.load offset=12
                local.set 6
                local.get 0
                i32.load offset=8
                local.set 3
                block  ;; label = @7
                  local.get 1
                  i32.load offset=84
                  i32.const 20
                  i32.mul
                  local.tee 5
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 5
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 3
                  local.get 1
                  i32.load offset=80
                  local.get 5
                  memory.copy
                end
                local.get 1
                i32.load8_u offset=88
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 1
                  i32.load offset=80
                  call $free_if_nonzero_208
                end
                local.get 1
                local.get 3
                i32.store offset=80
                local.get 1
                local.get 6
                i32.const 20
                i32.div_u
                i32.const 1
                i32.shl
                i32.const 1
                i32.or
                i32.store offset=88
                local.get 1
                local.get 2
                i32.store offset=84
                br 1 (;@5;)
              end
              local.get 1
              local.get 2
              i32.store offset=84
              local.get 2
              i32.const 0
              i32.le_s
              br_if 1 (;@4;)
            end
            i32.const 0
            local.set 2
            loop  ;; label = @5
              local.get 1
              i32.load offset=80
              local.get 2
              i32.const 20
              i32.mul
              i32.add
              local.tee 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store align=4
              local.get 3
              i32.const 0
              i32.store16 offset=16
              local.get 2
              i32.const 1
              i32.add
              local.tee 2
              local.get 1
              i32.load offset=84
              i32.lt_s
              br_if 0 (;@5;)
            end
          end
          local.get 0
          i32.const 32
          i32.add
          global.set 0
          local.get 4
          i32.load offset=12
          local.tee 5
          i32.load
          local.tee 6
          if  ;; label = @4
            i32.const 0
            local.set 0
            local.get 1
            i32.load offset=84
            local.tee 2
            i32.const 0
            local.get 2
            i32.const 0
            i32.gt_s
            select
            local.set 9
            loop  ;; label = @5
              local.get 0
              local.get 9
              i32.eq
              br_if 4 (;@1;)
              local.get 1
              i32.load offset=80
              local.get 0
              i32.const 20
              i32.mul
              i32.add
              local.tee 2
              local.get 5
              i32.load offset=12
              local.get 0
              i32.const 24
              i32.mul
              i32.add
              local.tee 3
              i32.load offset=16
              i32.store
              local.get 2
              local.get 3
              i32.load offset=4
              f32.convert_i32_s
              f32.const 0x1p-16 (;=1.52588e-05;)
              f32.mul
              f32.store offset=4
              local.get 2
              local.get 3
              i32.load offset=8
              f32.convert_i32_s
              f32.const 0x1p-16 (;=1.52588e-05;)
              f32.mul
              f32.store offset=8
              local.get 2
              local.get 3
              i32.load offset=12
              f32.convert_i32_s
              f32.const 0x1p-16 (;=1.52588e-05;)
              f32.mul
              f32.store offset=12
              local.get 0
              i32.const 1
              i32.add
              local.tee 0
              local.get 6
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 8
          call $free_if_nonzero_208
        end
        local.get 7
        i32.eqz
        local.set 2
      end
      local.get 4
      i32.const 16
      i32.add
      global.set 0
      local.get 2
      return
    end
    unreachable)
  ;; Function 3442
  ;; Public source: void std::__2::__inplace_merge<std::__2::_ClassicAlgPolicy, (anonymous namespace)::colrv1_configure_skpaint(FT_FaceRec_*, SkSpan<unsigned int, 4294967295ul> const&, unsigned int, FT_COLR_Paint_ const&, SkPaint*)::$_0::operator()(FT_ColorStopIterator_ const&, std::__2::vector<float, std::__2::allocator<float>>&, std::__2::vector<SkRGBA4f<(SkAlphaType)3>, std::__2::allocator<SkRGBA4f<(SkAlphaType)3>>>&) const::'lambda'((anonymous namespace)::colrv1_configure_skpaint(FT_FaceRec_*, SkSpan<unsigned int, 4294967295ul> const&, unsigned int, FT_COLR_Paint_ const&, SkPaint*)::$_0::operator()(FT_ColorStopIterator_ const&, std::__2::vector<float, std::__2::allocator<float>>&, std::__2::vector<SkRGBA4f<(SkAlphaType)3>, std::__2::allocator<SkRGBA4f<(SkAlphaType)3>>>&) const::ColorStop const&, (anonymous namespace)::colrv1_configure_skpaint(FT_FaceRec_*, SkSpan<unsigned int, 4294967295ul> const&, unsigned int, FT_COLR_Paint_ const&, SkPaint*)::$_0::operator()(FT_ColorStopIterator_ const&, std::__2::vector<float, std::__2::allocator<float>>&, std::__2::vector<SkRGBA4f<(SkAlphaType)3>, std::__2::allocator<SkRGBA4f<(SkAlphaType)3>>>&) const::ColorStop const&)&, std::__2::__wrap_iter<(anonymous namespace)::colrv1_configure_skpaint(FT_FaceRec_*, SkSpan<unsigned int, 4294967295ul> const&, unsigned int, FT_COLR_Paint_ const&, SkPaint*)::$_0::operator()(FT_ColorStopIterator_ const&, std::__2::vector<float, std::__2::allocator<float>>&, std::__2::vector<SkRGBA4f<(SkAlphaType)3>, std::__2::allocator<SkRGBA4f<(SkAlphaType)3>>>&) const::ColorStop*>>(std::__2::__wrap_iter<(anonymous namespace)::colrv1_configure_skpaint(FT_FaceRec_*, SkSpan<unsigned int, 4294967295ul> const&, unsigned int, FT_COLR_Paint_ const&, SkPaint*)::$_0::operator()(FT_ColorStopIterator_ const&, std::__2::vector<float, std::__2::allocator<float>>&, std::__2::vector<SkRGBA4f<(SkAlphaType)3>, std::__2::allocator<SkRGBA4f<(SkAlphaType)3>>>&) const::ColorStop*>, std::__2::__wrap_iter<(anonymous namespace)::colrv1_configure_skpaint(FT_FaceRec_*, SkSpan<unsigned int, 4294967295ul> const&, unsigned int, FT_COLR_Paint_ const&, SkPaint*)::$_0::operator()(FT_ColorStopIterator_ const&, std::__2::vector<float, std::__2::allocator<float>>&, std::__2::vector<SkRGBA4f<(SkAlphaType)3>, std::__2::allocator<SkRGBA4f<(SkAlphaType)3>>>&) const::ColorStop*>, std::__2::__wrap_iter<(anonymous namespace)::colrv1_configure_skpaint(FT_FaceRec_*, SkSpan<unsigned int, 4294967295ul> const&, unsigned int, FT_COLR_Paint_ const&, SkPaint*)::$_0::operator()(FT_ColorStopIterator_ const&, std::__2::vector<float, std::__2::allocator<float>>&, std::__2::vector<SkRGBA4f<(SkAlphaType)3>, std::__2::allocator<SkRGBA4f<(SkAlphaType)3>>>&) const::ColorStop*>, (anonymous namespace)::colrv1_configure_skpaint(FT_FaceRec_*, SkSpan<unsigned int, 4294967295ul> const&, unsigned int, FT_COLR_Paint_ const&, SkPaint*)::$_0::operator()(FT_ColorStopIterator_ const&, std::__2::vector<float, std::__2::allocator<float>>&, std::__2::vector<SkRGBA4f<(SkAlphaType)3>, std::__2::allocator<SkRGBA4f<(SkAlphaType)3>>>&) const::'lambda'((anonymous namespace)::colrv1_configure_skpaint(FT_FaceRec_*, SkSpan<unsigned int, 4294967295ul> const&, unsigned int, FT_COLR_Paint_ const&, SkPaint*)::$_0::operator()(FT_ColorStopIterator_ const&, std::__2::vector<float, std::__2::allocator<float>>&, std::__2::vector<SkRGBA4f<(SkAlphaType)3>, std::__2::allocator<SkRGBA4f<(SkAlphaType)3>>>&) const::ColorStop const&, (anonymous namespace)::colrv1_configure_skpaint(FT_FaceRec_*, SkSpan<unsigned int, 4294967295ul> const&, unsigned int, FT_COLR_Paint_ const&, SkPaint*)::$_0::operator()(FT_ColorStopIterator_ const&, std::__2::vector<float, std::__2::allocator<float>>&, std::__2::vector<SkRGBA4f<(SkAlphaType)3>, std::__2::allocator<SkRGBA4f<(SkAlphaType)3>>>&) const::ColorStop const&)&, std::__2::iterator_traits<std::__2::__wrap_iter<(anonymous namespace)::colrv1_configure_skpaint(FT_FaceRec_*, SkSpan<unsigned int, 4294967295ul> const&, unsigned int, FT_COLR_Paint_ const&, SkPaint*)::$_0::operator()(FT_ColorStopIterator_ const&, std::__2::vector<float, std::__2::allocator<float>>&, std::__2::vector<SkRGBA4f<(SkAlphaType)3>, std::__2::allocator<SkRGBA4f<(SkAlphaType)3>>>&) const::ColorStop*>>::difference_type, std::__2::iterator_traits<std::__2::__wrap_iter<(anonymous namespace)::colrv1_configure_skpaint(FT_FaceRec_*, SkSpan<unsigned int, 4294967295ul> const&, unsigned int, FT_COLR_Paint_ const&, SkPaint*)::$_0::operator()(FT_ColorStopIterator_ const&, std::__2::vector<float, std::__2::allocator<float>>&, std::__2::vector<SkRGBA4f<(SkAlphaType)3>, std::__2::allocator<SkRGBA4f<(SkAlphaType)3>>>&) const::ColorStop*>>::difference_type, std::__2::iterator_traits<std::__2::__wrap_iter<(anonymous namespace)::colrv1_configure_skpaint(FT_FaceRec_*, SkSpan<unsigned int, 4294967295ul> const&, unsigned int, FT_COLR_Paint_ const&, SkPaint*)::$_0::operator()(FT_ColorStopIterator_ const&, std::__2::vector<float, std::__2::allocator<float>>&, std::__2::vector<SkRGBA4f<(SkAlphaType)3>, std::__2::allocator<SkRGBA4f<(SkAlphaType)3>>>&) const::ColorStop*>>::value_type*, long) | src/ports/SkFontHost_FreeType_common.cpp | match: exact
  (func $fn_3442 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 10
    global.set 0
    block  ;; label = @1
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 4
              local.get 6
              i32.le_s
              br_if 0 (;@5;)
              local.get 3
              local.get 6
              i32.le_s
              br_if 0 (;@5;)
              local.get 3
              i32.eqz
              br_if 4 (;@1;)
              local.get 1
              f32.load
              local.set 19
              loop  ;; label = @6
                local.get 19
                local.get 0
                f32.load
                f32.lt
                br_if 2 (;@4;)
                local.get 0
                i32.const 20
                i32.add
                local.set 0
                local.get 3
                i32.const 1
                i32.sub
                local.tee 3
                br_if 0 (;@6;)
              end
              br 4 (;@1;)
            end
            local.get 3
            local.get 4
            i32.gt_s
            br_if 1 (;@3;)
            local.get 0
            local.get 1
            i32.eq
            br_if 3 (;@1;)
            local.get 5
            local.set 7
            local.get 0
            local.set 8
            loop  ;; label = @5
              local.get 7
              local.get 8
              v128.load align=4
              v128.store align=4
              local.get 7
              local.get 8
              i32.load offset=16
              i32.store offset=16
              local.get 7
              i32.const 20
              i32.add
              local.set 7
              local.get 8
              i32.const 20
              i32.add
              local.tee 8
              local.get 1
              i32.ne
              br_if 0 (;@5;)
            end
            loop  ;; label = @5
              local.get 1
              local.get 2
              i32.eq
              if  ;; label = @6
                local.get 7
                local.get 5
                i32.sub
                local.tee 1
                i32.eqz
                br_if 5 (;@1;)
                local.get 0
                local.get 5
                local.get 1
                memory.copy
                br 5 (;@1;)
              end
              block  ;; label = @6
                local.get 1
                f32.load
                local.get 5
                f32.load
                f32.lt
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  v128.load align=4
                  v128.store align=4
                  local.get 0
                  local.get 1
                  i32.load offset=16
                  i32.store offset=16
                  local.get 1
                  i32.const 20
                  i32.add
                  local.set 1
                  br 1 (;@6;)
                end
                local.get 0
                local.get 5
                v128.load align=4
                v128.store align=4
                local.get 0
                local.get 5
                i32.load offset=16
                i32.store offset=16
                local.get 5
                i32.const 20
                i32.add
                local.set 5
              end
              local.get 0
              i32.const 20
              i32.add
              local.set 0
              local.get 5
              local.get 7
              i32.ne
              br_if 0 (;@5;)
            end
            br 3 (;@1;)
          end
          block  ;; label = @4
            local.get 3
            local.get 4
            i32.lt_s
            if  ;; label = @5
              local.get 1
              local.get 4
              i32.const 2
              i32.div_s
              local.tee 13
              i32.const 20
              i32.mul
              i32.add
              local.set 11
              block  ;; label = @6
                local.get 0
                local.get 1
                i32.eq
                if  ;; label = @7
                  local.get 0
                  local.set 9
                  br 1 (;@6;)
                end
                local.get 11
                f32.load
                local.set 19
                local.get 1
                local.get 0
                i32.sub
                i32.const 20
                i32.div_s
                local.set 7
                local.get 0
                local.set 9
                loop  ;; label = @7
                  local.get 9
                  local.get 9
                  local.get 7
                  i32.const 1
                  i32.shr_u
                  local.tee 8
                  i32.const 20
                  i32.mul
                  i32.add
                  local.tee 9
                  i32.const 20
                  i32.add
                  local.get 19
                  local.get 9
                  f32.load
                  f32.lt
                  local.tee 12
                  select
                  local.set 9
                  local.get 8
                  local.get 7
                  local.get 8
                  i32.const -1
                  i32.xor
                  i32.add
                  local.get 12
                  select
                  local.tee 7
                  br_if 0 (;@7;)
                end
              end
              local.get 9
              local.get 0
              i32.sub
              i32.const 20
              i32.div_s
              local.set 14
              br 1 (;@4;)
            end
            local.get 3
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 10
              local.get 0
              i32.const 16
              i32.add
              i32.load
              i32.store offset=24
              local.get 10
              local.get 0
              v128.load align=4
              v128.store offset=8 align=8
              local.get 0
              local.get 1
              i32.const 16
              i32.add
              i32.load
              i32.store offset=16
              local.get 0
              local.get 1
              i32.const 8
              i32.add
              i64.load align=4
              i64.store offset=8 align=4
              local.get 0
              local.get 1
              i64.load align=4
              i64.store align=4
              local.get 1
              local.get 10
              i32.load offset=24
              i32.store offset=16
              local.get 1
              local.get 10
              i64.load offset=16
              i64.store offset=8 align=4
              local.get 1
              local.get 10
              i64.load offset=8
              i64.store align=4
              br 4 (;@1;)
            end
            local.get 0
            local.get 3
            i32.const 2
            i32.div_s
            local.tee 14
            i32.const 20
            i32.mul
            i32.add
            local.set 9
            block  ;; label = @5
              local.get 1
              local.get 2
              i32.eq
              if  ;; label = @6
                local.get 1
                local.set 11
                br 1 (;@5;)
              end
              local.get 9
              f32.load
              local.set 19
              local.get 2
              local.get 1
              i32.sub
              i32.const 20
              i32.div_s
              local.set 7
              local.get 1
              local.set 11
              loop  ;; label = @6
                local.get 11
                local.get 7
                i32.const 1
                i32.shr_u
                local.tee 8
                i32.const 20
                i32.mul
                i32.add
                local.tee 12
                i32.const 20
                i32.add
                local.get 11
                local.get 12
                f32.load
                local.get 19
                f32.lt
                local.tee 12
                select
                local.set 11
                local.get 7
                local.get 8
                i32.const -1
                i32.xor
                i32.add
                local.get 8
                local.get 12
                select
                local.tee 7
                br_if 0 (;@6;)
              end
            end
            local.get 11
            local.get 1
            i32.sub
            i32.const 20
            i32.div_s
            local.set 13
          end
          local.get 4
          local.get 13
          i32.sub
          local.set 4
          local.get 3
          local.get 14
          i32.sub
          local.set 3
          local.get 11
          local.set 7
          block  ;; label = @4
            local.get 1
            local.get 9
            i32.eq
            br_if 0 (;@4;)
            local.get 9
            local.set 7
            local.get 1
            local.get 11
            i32.eq
            br_if 0 (;@4;)
            local.get 1
            local.get 7
            i32.const 20
            i32.add
            local.tee 8
            i32.eq
            if  ;; label = @5
              local.get 10
              local.get 7
              i32.load offset=16
              i32.store offset=24
              local.get 10
              local.get 7
              v128.load align=4
              v128.store offset=8 align=8
              local.get 11
              local.get 1
              i32.sub
              local.tee 1
              if  ;; label = @6
                local.get 7
                local.get 8
                local.get 1
                memory.copy
              end
              local.get 1
              local.get 9
              i32.add
              local.tee 7
              local.get 10
              i32.load offset=24
              i32.store offset=16
              local.get 7
              local.get 10
              v128.load offset=8 align=8
              v128.store align=4
              br 1 (;@4;)
            end
            local.get 11
            local.get 1
            i32.const 20
            i32.add
            i32.eq
            if  ;; label = @5
              local.get 10
              local.get 11
              i32.const 20
              i32.sub
              local.tee 1
              i32.load offset=16
              i32.store offset=24
              local.get 10
              local.get 1
              v128.load align=4
              v128.store offset=8 align=8
              local.get 11
              local.get 1
              local.get 9
              i32.sub
              local.tee 8
              i32.const -20
              i32.div_s
              i32.const 20
              i32.mul
              i32.add
              local.set 7
              block  ;; label = @6
                local.get 1
                local.get 9
                i32.eq
                br_if 0 (;@6;)
                local.get 8
                i32.eqz
                br_if 0 (;@6;)
                local.get 7
                local.get 9
                local.get 8
                memory.copy
              end
              local.get 9
              local.get 10
              v128.load offset=8 align=8
              v128.store align=4
              local.get 9
              local.get 10
              i32.load offset=24
              i32.store offset=16
              br 1 (;@4;)
            end
            local.get 1
            local.set 8
            local.get 1
            local.get 9
            i32.sub
            local.tee 16
            i32.const 20
            i32.div_s
            local.tee 15
            local.set 17
            local.get 11
            local.get 1
            i32.sub
            local.tee 18
            i32.const 20
            i32.div_s
            local.tee 12
            local.get 15
            i32.eq
            if  ;; label = @5
              loop  ;; label = @6
                local.get 10
                local.get 7
                i32.const 16
                i32.add
                i32.load
                i32.store offset=24
                local.get 10
                local.get 7
                v128.load align=4
                v128.store offset=8 align=8
                local.get 7
                local.get 8
                i32.const 16
                i32.add
                i32.load
                i32.store offset=16
                local.get 7
                local.get 8
                i32.const 8
                i32.add
                i64.load align=4
                i64.store offset=8 align=4
                local.get 7
                local.get 8
                i64.load align=4
                i64.store align=4
                local.get 8
                local.get 10
                i32.load offset=24
                i32.store offset=16
                local.get 8
                local.get 10
                i64.load offset=16
                i64.store offset=8 align=4
                local.get 8
                local.get 10
                i64.load offset=8
                i64.store align=4
                local.get 1
                local.get 7
                i32.const 20
                i32.add
                local.tee 7
                i32.eq
                if  ;; label = @7
                  local.get 1
                  local.set 7
                  br 3 (;@4;)
                end
                local.get 8
                i32.const 20
                i32.add
                local.tee 8
                local.get 11
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 1
              local.set 7
              br 1 (;@4;)
            end
            loop  ;; label = @5
              local.get 17
              local.get 12
              local.tee 1
              i32.rem_s
              local.set 12
              local.get 1
              local.set 17
              local.get 12
              br_if 0 (;@5;)
            end
            local.get 9
            local.get 1
            i32.const 20
            i32.mul
            i32.add
            local.set 1
            loop  ;; label = @5
              local.get 10
              local.get 1
              i32.const 20
              i32.sub
              local.tee 1
              i32.load offset=16
              i32.store offset=24
              local.get 10
              local.get 1
              v128.load align=4
              v128.store offset=8 align=8
              local.get 1
              local.get 16
              i32.add
              local.set 12
              local.get 1
              local.set 8
              loop  ;; label = @6
                local.get 8
                local.get 12
                v128.load align=4
                v128.store align=4
                local.get 8
                local.get 12
                i32.load offset=16
                i32.store offset=16
                local.get 12
                local.tee 8
                local.get 16
                i32.add
                local.get 9
                local.get 15
                local.get 11
                local.get 8
                i32.sub
                i32.const 20
                i32.div_s
                local.tee 7
                i32.sub
                i32.const 20
                i32.mul
                i32.add
                local.get 7
                local.get 15
                i32.gt_s
                select
                local.tee 12
                local.get 1
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 8
              local.get 10
              v128.load offset=8 align=8
              v128.store align=4
              local.get 8
              local.get 10
              i32.load offset=24
              i32.store offset=16
              local.get 1
              local.get 9
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 9
            local.get 18
            i32.add
            local.set 7
          end
          block (result i32)  ;; label = @4
            local.get 13
            local.get 14
            i32.add
            local.get 3
            local.get 4
            i32.add
            i32.lt_s
            if  ;; label = @5
              local.get 0
              local.get 9
              local.get 7
              local.get 14
              local.get 13
              local.get 5
              local.get 6
              call $fn_3442
              local.get 7
              local.set 0
              local.get 11
              br 1 (;@4;)
            end
            local.get 7
            local.get 11
            local.get 2
            local.get 3
            local.get 4
            local.get 5
            local.get 6
            call $fn_3442
            local.get 13
            local.set 4
            local.get 14
            local.set 3
            local.get 7
            local.set 2
            local.get 9
          end
          local.set 1
          local.get 4
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      local.get 1
      local.get 2
      i32.eq
      br_if 0 (;@1;)
      local.get 5
      local.set 7
      local.get 1
      local.set 8
      loop  ;; label = @2
        local.get 7
        local.get 8
        v128.load align=4
        v128.store align=4
        local.get 7
        local.get 8
        i32.load offset=16
        i32.store offset=16
        local.get 7
        i32.const 20
        i32.add
        local.set 7
        local.get 8
        i32.const 20
        i32.add
        local.tee 8
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
      loop  ;; label = @2
        local.get 0
        local.get 1
        i32.ne
        if  ;; label = @3
          local.get 2
          i32.const 20
          i32.sub
          local.tee 2
          local.get 1
          i32.const 20
          i32.sub
          local.tee 3
          local.get 7
          i32.const 20
          i32.sub
          local.tee 4
          local.get 4
          f32.load
          local.get 3
          f32.load
          f32.lt
          local.tee 6
          select
          local.tee 8
          v128.load align=4
          v128.store align=4
          local.get 2
          local.get 8
          i32.load offset=16
          i32.store offset=16
          local.get 3
          local.get 1
          local.get 6
          select
          local.set 1
          local.get 5
          local.get 7
          local.get 4
          local.get 6
          select
          local.tee 7
          i32.ne
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      loop  ;; label = @2
        local.get 2
        i32.const 20
        i32.sub
        local.tee 2
        local.get 7
        i32.const 20
        i32.sub
        local.tee 7
        v128.load align=4
        v128.store align=4
        local.get 2
        local.get 7
        i32.load offset=16
        i32.store offset=16
        local.get 5
        local.get 7
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 10
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 3443
  ;; Public source: std::__2::vector<SkRGBA4f<(SkAlphaType)3>, std::__2::allocator<SkRGBA4f<(SkAlphaType)3>>>::push_back[abi:nn190106](SkRGBA4f<(SkAlphaType)3> const&) | src/ports/SkFontHost_FreeType_common.cpp | match: likely
  (func $fn_3443 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 2
    local.get 0
    i32.load offset=8
    local.tee 3
    i32.lt_u
    if  ;; label = @1
      local.get 2
      local.get 1
      v128.load align=4
      v128.store align=4
      local.get 0
      local.get 2
      i32.const 16
      i32.add
      i32.store offset=4
      return
    end
    block  ;; label = @1
      local.get 2
      local.get 0
      i32.load
      local.tee 2
      i32.sub
      local.tee 5
      i32.const 4
      i32.shr_s
      local.tee 7
      i32.const 1
      i32.add
      local.tee 4
      i32.const 268435456
      i32.lt_u
      if  ;; label = @2
        local.get 5
        i32.const 268435455
        local.get 3
        local.get 2
        i32.sub
        local.tee 3
        i32.const 3
        i32.shr_s
        local.tee 6
        local.get 4
        local.get 4
        local.get 6
        i32.lt_u
        select
        local.get 3
        i32.const 2147483632
        i32.ge_u
        select
        local.tee 4
        if (result i32)  ;; label = @3
          local.get 4
          i32.const 268435456
          i32.ge_u
          br_if 2 (;@1;)
          local.get 4
          i32.const 4
          i32.shl
          call $allocate_or_abort_207
        else
          i32.const 0
        end
        local.tee 6
        i32.add
        local.tee 3
        local.get 1
        v128.load align=4
        v128.store align=4
        local.get 3
        local.get 7
        i32.const 4
        i32.shl
        i32.sub
        local.set 1
        local.get 5
        if  ;; label = @3
          local.get 1
          local.get 2
          local.get 5
          memory.copy
        end
        local.get 0
        local.get 6
        local.get 4
        i32.const 4
        i32.shl
        i32.add
        i32.store offset=8
        local.get 0
        local.get 3
        i32.const 16
        i32.add
        local.tee 5
        i32.store offset=4
        local.get 0
        local.get 1
        i32.store
        local.get 2
        if  ;; label = @3
          local.get 2
          call $free
        end
        local.get 0
        local.get 5
        i32.store offset=4
        return
      end
      call $fn_225
      unreachable
    end
    call $fn_237
    unreachable)
  ;; Function 3444
  ;; Public source: std::__2::vector<float, std::__2::allocator<float>>::push_back[abi:nn190106](float&&) | src/ports/SkFontHost_FreeType_common.cpp | match: exact
  (func $fn_3444 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 2
    local.get 0
    i32.load offset=8
    local.tee 3
    i32.lt_u
    if  ;; label = @1
      local.get 2
      local.get 1
      f32.load
      f32.store
      local.get 0
      local.get 2
      i32.const 4
      i32.add
      i32.store offset=4
      return
    end
    block  ;; label = @1
      local.get 2
      local.get 0
      i32.load
      local.tee 2
      i32.sub
      local.tee 5
      i32.const 2
      i32.shr_s
      local.tee 7
      i32.const 1
      i32.add
      local.tee 4
      i32.const 1073741824
      i32.lt_u
      if  ;; label = @2
        local.get 5
        i32.const 1073741823
        local.get 3
        local.get 2
        i32.sub
        local.tee 3
        i32.const 1
        i32.shr_s
        local.tee 6
        local.get 4
        local.get 4
        local.get 6
        i32.lt_u
        select
        local.get 3
        i32.const 2147483644
        i32.ge_u
        select
        local.tee 4
        if (result i32)  ;; label = @3
          local.get 4
          i32.const 1073741824
          i32.ge_u
          br_if 2 (;@1;)
          local.get 4
          i32.const 2
          i32.shl
          call $allocate_or_abort_207
        else
          i32.const 0
        end
        local.tee 6
        i32.add
        local.tee 3
        local.get 1
        f32.load
        f32.store
        local.get 3
        local.get 7
        i32.const 2
        i32.shl
        i32.sub
        local.set 1
        local.get 5
        if  ;; label = @3
          local.get 1
          local.get 2
          local.get 5
          memory.copy
        end
        local.get 0
        local.get 6
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        i32.store offset=8
        local.get 0
        local.get 3
        i32.const 4
        i32.add
        local.tee 5
        i32.store offset=4
        local.get 0
        local.get 1
        i32.store
        local.get 2
        if  ;; label = @3
          local.get 2
          call $free
        end
        local.get 0
        local.get 5
        i32.store offset=4
        return
      end
      call $fn_225
      unreachable
    end
    call $fn_237
    unreachable)
  ;; Function 3445
  ;; Public source: (anonymous namespace)::colrv1_configure_skpaint(FT_FaceRec_*, SkSpan<unsigned int, 4294967295ul> const&, unsigned int, FT_COLR_Paint_ const&, SkPaint*)::$_0::operator()(FT_ColorStopIterator_ const&, std::__2::vector<float, std::__2::allocator<float>>&, std::__2::vector<SkRGBA4f<(SkAlphaType)3>, std::__2::allocator<SkRGBA4f<(SkAlphaType)3>>>&) const | src/ports/SkFontHost_FreeType_common.cpp | match: close
  (func $fn_3445 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 6
    global.set 0
    local.get 1
    i32.load
    local.tee 5
    if  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 5
            i32.const 214748365
            i32.lt_u
            if  ;; label = @5
              local.get 5
              i32.const 20
              i32.mul
              local.tee 4
              call $allocate_or_abort_207
              local.set 8
              local.get 4
              i32.const 20
              i32.sub
              local.tee 4
              local.get 4
              i32.const 20
              i32.rem_u
              i32.sub
              i32.const 20
              i32.add
              local.tee 4
              if  ;; label = @6
                local.get 8
                i32.const 0
                local.get 4
                memory.fill
              end
              local.get 6
              local.get 1
              v128.load align=4
              v128.store offset=24 align=8
              local.get 0
              i32.load
              i32.load
              local.get 6
              i32.const 40
              i32.add
              local.get 6
              i32.const 24
              i32.add
              call $fn_5705
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 8
                  local.get 6
                  i32.load offset=28
                  i32.const 20
                  i32.mul
                  i32.add
                  local.tee 1
                  i32.const 20
                  i32.sub
                  local.get 6
                  i32.load offset=40
                  f32.convert_i32_s
                  f32.const 0x1p-16 (;=1.52588e-05;)
                  f32.mul
                  f32.store
                  block  ;; label = @8
                    local.get 6
                    i32.load16_u offset=44
                    local.tee 7
                    i32.const 65535
                    i32.eq
                    if  ;; label = @9
                      local.get 6
                      i32.const 8
                      i32.add
                      local.get 0
                      i32.load offset=8
                      i32.load
                      call $fn_537
                      br 1 (;@8;)
                    end
                    local.get 7
                    local.get 0
                    i32.load offset=4
                    local.tee 9
                    i32.load offset=4
                    i32.ge_u
                    if  ;; label = @9
                      i32.const 0
                      local.set 4
                      br 7 (;@2;)
                    end
                    local.get 6
                    i32.const 8
                    i32.add
                    local.get 9
                    i32.load
                    local.get 7
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    call $fn_537
                  end
                  local.get 1
                  i32.const 16
                  i32.sub
                  local.get 6
                  v128.load offset=8 align=4
                  v128.store align=4
                  local.get 1
                  i32.const 4
                  i32.sub
                  local.tee 1
                  local.get 1
                  f32.load
                  local.get 6
                  i32.load16_u offset=46
                  f32.convert_i32_u
                  f32.const 0x1p-14 (;=6.10352e-05;)
                  f32.mul
                  f32.mul
                  f32.store
                  local.get 0
                  i32.load
                  i32.load
                  local.get 6
                  i32.const 40
                  i32.add
                  local.get 6
                  i32.const 24
                  i32.add
                  call $fn_5705
                  br_if 0 (;@7;)
                end
              end
              local.get 4
              local.get 8
              i32.add
              local.set 7
              local.get 4
              i32.const 20
              i32.div_s
              local.set 0
              local.get 4
              i32.const 2560
              i32.le_s
              br_if 1 (;@4;)
              local.get 0
              local.set 1
              block  ;; label = @6
                loop  ;; label = @7
                  local.get 1
                  i32.const 20
                  i32.mul
                  call $allocate_at_least_one_byte_5904
                  local.tee 4
                  br_if 1 (;@6;)
                  local.get 1
                  i32.const 1
                  i32.gt_u
                  local.get 1
                  i32.const 1
                  i32.shr_u
                  local.set 1
                  br_if 0 (;@7;)
                end
                local.get 8
                local.get 7
                local.get 0
                i32.const 0
                i32.const 0
                call $fn_1539
                br 3 (;@3;)
              end
              local.get 8
              local.get 7
              local.get 0
              local.get 4
              local.get 1
              call $fn_1539
              local.get 4
              call $free
              br 2 (;@3;)
            end
            call $fn_237
            unreachable
          end
          local.get 8
          local.get 7
          local.get 0
          i32.const 0
          i32.const 0
          call $fn_1539
        end
        block  ;; label = @3
          local.get 2
          i32.load offset=4
          local.get 2
          i32.load
          local.tee 1
          i32.sub
          i32.const 2
          i32.shr_s
          local.tee 0
          local.get 5
          i32.lt_u
          if  ;; label = @4
            local.get 2
            local.get 5
            local.get 0
            i32.sub
            call $fn_2567
            br 1 (;@3;)
          end
          local.get 0
          local.get 5
          i32.le_u
          br_if 0 (;@3;)
          local.get 2
          local.get 1
          local.get 5
          i32.const 2
          i32.shl
          i32.add
          i32.store offset=4
        end
        block  ;; label = @3
          local.get 3
          i32.load offset=4
          local.tee 0
          local.get 3
          i32.load
          local.tee 4
          i32.sub
          i32.const 4
          i32.shr_s
          local.tee 1
          local.get 5
          i32.lt_u
          if  ;; label = @4
            local.get 5
            local.get 1
            i32.sub
            local.tee 1
            local.get 3
            i32.load offset=8
            local.tee 10
            local.get 0
            i32.sub
            i32.const 4
            i32.shr_s
            i32.le_u
            if  ;; label = @5
              local.get 3
              local.get 1
              if (result i32)  ;; label = @6
                local.get 1
                i32.const 4
                i32.shl
                local.tee 1
                if  ;; label = @7
                  local.get 0
                  i32.const 0
                  local.get 1
                  memory.fill
                end
                local.get 0
                local.get 1
                i32.add
              else
                local.get 0
              end
              i32.store offset=4
              br 2 (;@3;)
            end
            block  ;; label = @5
              local.get 0
              local.get 3
              i32.load
              local.tee 0
              i32.sub
              local.tee 4
              i32.const 4
              i32.shr_s
              local.tee 11
              local.get 1
              i32.add
              local.tee 9
              i32.const 268435456
              i32.lt_u
              if  ;; label = @6
                i32.const 0
                local.set 7
                i32.const 268435455
                local.get 10
                local.get 0
                i32.sub
                local.tee 10
                i32.const 3
                i32.shr_s
                local.tee 12
                local.get 9
                local.get 9
                local.get 12
                i32.lt_u
                select
                local.get 10
                i32.const 2147483632
                i32.ge_u
                select
                local.tee 9
                if  ;; label = @7
                  local.get 9
                  i32.const 268435456
                  i32.ge_u
                  br_if 2 (;@5;)
                  local.get 9
                  i32.const 4
                  i32.shl
                  call $allocate_or_abort_207
                  local.set 7
                end
                local.get 4
                local.get 7
                i32.add
                local.set 10
                local.get 1
                i32.const 4
                i32.shl
                local.tee 1
                if  ;; label = @7
                  local.get 10
                  i32.const 0
                  local.get 1
                  memory.fill
                end
                local.get 10
                local.get 11
                i32.const 4
                i32.shl
                i32.sub
                local.set 11
                local.get 4
                if  ;; label = @7
                  local.get 11
                  local.get 0
                  local.get 4
                  memory.copy
                end
                local.get 3
                local.get 7
                local.get 9
                i32.const 4
                i32.shl
                i32.add
                i32.store offset=8
                local.get 3
                local.get 1
                local.get 10
                i32.add
                i32.store offset=4
                local.get 3
                local.get 11
                i32.store
                local.get 0
                if  ;; label = @7
                  local.get 0
                  call $free
                end
                br 3 (;@3;)
              end
              call $fn_225
              unreachable
            end
            call $fn_237
            unreachable
          end
          local.get 1
          local.get 5
          i32.le_u
          br_if 0 (;@3;)
          local.get 3
          local.get 4
          local.get 5
          i32.const 4
          i32.shl
          i32.add
          i32.store offset=4
        end
        i32.const 1
        local.set 4
        i32.const 1
        local.get 5
        local.get 5
        i32.const 1
        i32.le_u
        select
        local.tee 0
        i32.const 1
        i32.and
        i32.const 0
        local.set 1
        local.get 5
        i32.const 1
        i32.ne
        if  ;; label = @3
          local.get 0
          i32.const 268435454
          i32.and
          local.set 9
          i32.const 0
          local.set 0
          loop  ;; label = @4
            local.get 2
            i32.load
            local.get 1
            i32.const 2
            i32.shl
            i32.add
            local.get 8
            local.get 1
            i32.const 20
            i32.mul
            i32.add
            local.tee 5
            f32.load
            f32.store
            local.get 3
            i32.load
            local.get 1
            i32.const 4
            i32.shl
            i32.add
            local.get 5
            v128.load offset=4 align=4
            v128.store align=4
            local.get 2
            i32.load
            local.get 1
            i32.const 1
            i32.or
            local.tee 5
            i32.const 2
            i32.shl
            i32.add
            local.get 8
            local.get 5
            i32.const 20
            i32.mul
            i32.add
            local.tee 10
            f32.load
            f32.store
            local.get 3
            i32.load
            local.get 5
            i32.const 4
            i32.shl
            i32.add
            local.get 10
            v128.load offset=4 align=4
            v128.store align=4
            local.get 1
            i32.const 2
            i32.add
            local.set 1
            local.get 0
            i32.const 2
            i32.add
            local.tee 0
            local.get 9
            i32.ne
            br_if 0 (;@4;)
          end
        end
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.get 8
        local.get 1
        i32.const 20
        i32.mul
        i32.add
        local.tee 0
        f32.load
        f32.store
        local.get 3
        i32.load
        local.get 1
        i32.const 4
        i32.shl
        i32.add
        local.get 0
        v128.load offset=4 align=4
        v128.store align=4
      end
      local.get 8
      call $free
    end
    local.get 6
    i32.const 48
    i32.add
    global.set 0
    local.get 4)
  ;; Function 3446
  ;; Public source: (anonymous namespace)::generateFacePathCOLRv1(FT_FaceRec_*, unsigned short, SkMatrix const*) | src/ports/SkFontHost_FreeType_common.cpp | match: close
  (func $fn_3446 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 432
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        local.get 4
        i32.const 8
        i32.add
        call $fn_2624
        i32.eqz
        if  ;; label = @3
          local.get 4
          i32.load offset=8
          local.tee 6
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store8 offset=8
        local.get 0
        i32.const 0
        i32.store8
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=88
      local.set 7
      local.get 4
      i32.const 8
      i32.add
      call $fn_399
      local.set 5
      block  ;; label = @2
        block  ;; label = @3
          local.get 6
          call $fn_1552
          br_if 0 (;@3;)
          local.get 1
          local.get 1
          i32.load16_u offset=68
          i32.const 6
          i32.shl
          local.tee 8
          local.get 8
          i32.const 72
          i32.const 72
          call $fn_3526
          br_if 0 (;@3;)
          local.get 1
          local.get 2
          i32.const 4229130
          call $fn_1135
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=84
          local.set 1
          local.get 4
          i64.const 0
          i64.store offset=424 align=4
          local.get 4
          i32.const 0
          i32.store8 offset=420
          local.get 4
          local.get 5
          i32.store offset=416
          local.get 1
          i32.load offset=72
          i32.const 1869968492
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          i32.const 108
          i32.add
          i32.const 925000
          local.get 4
          i32.const 416
          i32.add
          call $fn_2091
          br_if 0 (;@3;)
          local.get 5
          call $fn_725
          local.get 7
          call $fn_1552
          drop
          local.get 3
          if  ;; label = @4
            local.get 5
            local.get 3
            call $fn_1542
            drop
          end
          local.get 4
          i32.const 416
          i32.add
          local.tee 1
          local.get 5
          i32.const 0
          call $fn_391
          local.get 1
          i32.load
          local.set 2
          local.get 1
          i32.const 0
          i32.store
          local.get 0
          local.get 2
          i32.store
          local.get 0
          local.get 1
          i32.load16_u offset=4
          i32.store16 offset=4
          local.get 0
          i32.const 1
          i32.store8 offset=8
          local.get 1
          call $fn_217
          drop
          br 1 (;@2;)
        end
        local.get 7
        call $fn_1552
        drop
        local.get 0
        i32.const 0
        i32.store8 offset=8
        local.get 0
        i32.const 0
        i32.store8
      end
      local.get 5
      call $fn_345
      drop
      local.get 6
      call $fn_2622
    end
    local.get 4
    i32.const 432
    i32.add
    global.set 0)
  ;; Function 3447
  (func $fn_3447 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 v128 v128 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 6
    global.set 0
    local.get 1
    i32.load offset=84
    i32.load offset=152
    local.tee 1
    i32.const 52
    i32.add
    local.get 1
    v128.load32_splat offset=60
    v128.load32_lane 3
    local.set 8
    local.get 1
    v128.load64_zero offset=44 align=4
    local.set 9
    local.get 1
    i32.load offset=56
    local.set 5
    local.get 1
    i32.load offset=64
    local.set 7
    local.get 6
    i64.const 550821167104
    i64.store offset=48
    local.get 6
    i64.const 0
    i64.store offset=40
    local.get 6
    local.get 7
    f32.convert_i32_s
    f32.const -0x1p-16 (;=-1.52588e-05;)
    f32.mul
    f32.store offset=36
    local.get 6
    local.get 5
    f32.convert_i32_s
    f32.const 0x1p-16 (;=1.52588e-05;)
    f32.mul
    f32.store offset=32
    local.get 6
    local.get 9
    local.get 8
    i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
    f32x4.convert_i32x4_s
    v128.const i32x4 0x37800000 0xb7800000 0x37800000 0xb7800000
    f32x4.mul
    v128.store offset=16
    local.get 6
    i32.const 16
    i32.add
    local.tee 5
    local.get 1
    i32.load offset=12
    f32.convert_i32_s
    f32.const 0x1p-16 (;=1.52588e-05;)
    f32.mul
    f32.const 0x1p-6 (;=0.015625;)
    f32.mul
    local.get 1
    i32.load offset=16
    f32.convert_i32_s
    f32.const 0x1p-16 (;=1.52588e-05;)
    f32.mul
    f32.const 0x1p-6 (;=0.015625;)
    f32.mul
    call $fn_787
    local.get 0
    i32.load8_u offset=4
    i32.const 16
    i32.and
    if  ;; label = @1
      local.get 5
      local.get 2
      i32.load offset=32
      local.tee 5
      i32.const 14
      i32.shl
      i32.const 49152
      i32.and
      f32.convert_i32_u
      f32.const 0x1p-16 (;=1.52588e-05;)
      f32.mul
      local.get 5
      i32.const 4
      i32.shr_u
      i32.const 49152
      i32.and
      f32.convert_i32_u
      f32.const 0x1p-16 (;=1.52588e-05;)
      f32.mul
      call $fn_397
    end
    local.get 4
    local.get 6
    i32.const 16
    i32.add
    call $canvas_concat_matrix_469
    i32.const 0
    local.set 7
    block  ;; label = @1
      call $fn_5728
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load
      local.get 1
      i32.load offset=4
      local.get 5
      call_indirect (type 3)
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.set 0
      local.get 1
      i32.load16_u offset=36
      local.set 1
      local.get 2
      i32.load offset=32
      local.set 2
      local.get 6
      local.get 3
      i64.load align=4
      local.tee 10
      i64.store offset=8
      local.get 5
      i32.load
      i32.load offset=4
      local.set 3
      local.get 6
      local.get 10
      i64.store
      local.get 5
      local.get 4
      local.get 1
      local.get 2
      i32.const 2
      i32.shr_u
      i32.const 65535
      i32.and
      local.get 0
      local.get 6
      local.get 3
      call_indirect (type 12)
      local.set 7
      local.get 5
      local.get 5
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end
    local.get 6
    i32.const -64
    i32.sub
    global.set 0
    local.get 7)
  ;; Function 3448
  ;; Direct call path from pencil_shader_make_two_point_conical_gradient
  ;; Direct callers in the API: pencil_shader_make_two_point_conical_gradient
  (func $via_shader_make_two_point_conical_gradient_3448 (type 207) (param i32 i32 f32 i32 f32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 i64 i64 i64)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 8
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        f32.const 0x0p+0 (;=0;)
        f32.lt
        local.get 4
        f32.const 0x0p+0 (;=0;)
        f32.lt
        i32.or
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        local.get 8
        local.get 5
        i64.load align=4
        local.tee 17
        i64.store offset=136
        local.get 5
        i32.load offset=20
        local.set 7
        local.get 8
        local.get 17
        i64.store offset=16
        local.get 8
        i32.const 16
        i32.add
        local.get 7
        local.get 5
        i32.const 24
        i32.add
        call $fn_2582
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 6
          i32.eqz
          br_if 0 (;@3;)
          local.get 8
          i32.const 80
          i32.add
          local.get 6
          call $fn_303
          local.get 8
          i32.load8_u offset=120
          br_if 0 (;@3;)
          local.get 0
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 1
          f32.load
          local.get 3
          f32.load
          f32.sub
          local.get 1
          f32.load offset=4
          local.get 3
          f32.load offset=4
          f32.sub
          call $fn_330
          f32.abs
          f32.const 0x1p-15 (;=3.05176e-05;)
          f32.le
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 4
          f32.sub
          f32.abs
          f32.const 0x1p-15 (;=3.05176e-05;)
          f32.le
          if  ;; label = @4
            block  ;; label = @5
              local.get 4
              f32.const 0x1p-15 (;=3.05176e-05;)
              f32.gt
              i32.eqz
              br_if 0 (;@5;)
              local.get 5
              i32.load offset=20
              br_if 0 (;@5;)
              local.get 5
              i32.load offset=4
              local.tee 7
              i32.eqz
              br_if 4 (;@1;)
              local.get 8
              local.get 5
              i32.load
              local.tee 3
              v128.load align=4
              v128.store offset=96
              local.get 8
              local.get 3
              v128.load align=4
              v128.store offset=80
              local.get 8
              local.get 3
              local.get 7
              i32.const 4
              i32.shl
              i32.add
              i32.const 16
              i32.sub
              v128.load align=4
              v128.store offset=112
              block  ;; label = @6
                local.get 5
                i32.load offset=16
                local.tee 3
                if  ;; label = @7
                  local.get 3
                  i32.const 1
                  i32.atomic.rmw.add
                  drop
                  local.get 8
                  local.get 1
                  i64.load align=4
                  i64.store offset=72
                  local.get 8
                  local.get 8
                  i32.const 80
                  i32.add
                  i32x4.splat
                  i32.const 316032
                  i32x4.replace_lane 1
                  i64x2.extend_low_i32x4_u
                  v128.const i32x4 0x00000000 0x00000003 0x00000000 0x00000003
                  v128.or
                  v128.store offset=32
                  local.get 3
                  i32.const 1
                  i32.atomic.rmw.add
                  drop
                  br 1 (;@6;)
                end
                local.get 8
                local.get 1
                i64.load align=4
                i64.store offset=72
                local.get 8
                local.get 8
                i32.const 80
                i32.add
                i32x4.splat
                i32.const 316032
                i32x4.replace_lane 1
                i64x2.extend_low_i32x4_u
                v128.const i32x4 0x00000000 0x00000003 0x00000000 0x00000003
                v128.or
                v128.store offset=32
              end
              local.get 8
              i32.const 0
              i32.store offset=52
              local.get 8
              local.get 3
              i32.store offset=48
              local.get 8
              local.get 5
              i32.load8_u offset=26
              i32.store8 offset=58
              local.get 8
              local.get 5
              i32.load16_u offset=24
              i32.store16 offset=56
              local.get 8
              local.get 8
              i64.load offset=72
              i64.store offset=8
              local.get 0
              local.get 8
              i32.const 8
              i32.add
              local.get 4
              local.get 8
              i32.const 32
              i32.add
              local.get 6
              call $fn_2578
              block  ;; label = @6
                local.get 8
                i32.load offset=48
                local.tee 0
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                i32.const -1
                i32.atomic.rmw.add
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 0
                call $free
              end
              local.get 3
              i32.eqz
              br_if 3 (;@2;)
              local.get 3
              i32.const -1
              i32.atomic.rmw.add
              i32.const 1
              i32.ne
              br_if 3 (;@2;)
              local.get 3
              call $free
              br 3 (;@2;)
            end
            local.get 0
            local.get 5
            call $fn_2581
            br 2 (;@2;)
          end
          local.get 2
          f32.abs
          f32.const 0x1p-15 (;=3.05176e-05;)
          f32.le
          i32.eqz
          br_if 0 (;@3;)
          local.get 8
          local.get 1
          i64.load align=4
          local.tee 17
          i64.store
          local.get 8
          local.get 17
          i64.store offset=24
          local.get 0
          local.get 8
          local.get 4
          local.get 5
          local.get 6
          call $fn_2578
          br 1 (;@2;)
        end
        local.get 5
        i32.load
        local.set 7
        block (result i64)  ;; label = @3
          local.get 5
          i32.load offset=4
          local.tee 9
          i32.const 1
          i32.ne
          if  ;; label = @4
            local.get 5
            i64.load offset=8 align=4
            local.tee 18
            i64.const -4294967296
            i64.and
            br 1 (;@3;)
          end
          local.get 8
          local.get 7
          v128.load align=4
          v128.store offset=96
          local.get 8
          local.get 7
          v128.load align=4
          v128.store offset=80
          i32.const 2
          local.set 9
          local.get 8
          i32.const 80
          i32.add
          local.set 7
          i64.const 0
        end
        local.set 17
        local.get 17
        local.get 18
        i64.const 4294967295
        i64.and
        i64.or
        local.set 18
        local.get 5
        i32.load offset=20
        local.set 11
        block  ;; label = @3
          local.get 5
          i32.load offset=16
          local.tee 10
          if  ;; label = @4
            local.get 10
            i32.const 1
            i32.atomic.rmw.add
            drop
            local.get 8
            local.get 9
            i64.extend_i32_u
            i64.const 32
            i64.shl
            local.tee 19
            local.get 7
            i64.extend_i32_u
            i64.or
            i64.store offset=32
            local.get 8
            local.get 18
            i64.const 0
            local.get 17
            local.get 19
            i64.eq
            select
            i64.store offset=40
            local.get 10
            i32.const 1
            i32.atomic.rmw.add
            drop
            br 1 (;@3;)
          end
          local.get 8
          local.get 9
          i64.extend_i32_u
          i64.const 32
          i64.shl
          local.tee 19
          local.get 7
          i64.extend_i32_u
          i64.or
          i64.store offset=32
          local.get 8
          local.get 18
          i64.const 0
          local.get 17
          local.get 19
          i64.eq
          select
          i64.store offset=40
        end
        local.get 8
        local.get 11
        i32.store offset=52
        local.get 8
        local.get 10
        i32.store offset=48
        local.get 8
        local.get 5
        i32.load8_u offset=26
        i32.store8 offset=58
        local.get 8
        local.get 5
        i32.load16_u offset=24
        i32.store16 offset=56
        local.get 8
        i32.const 32
        i32.add
        local.set 11
        i32.const 0
        local.set 9
        global.get 0
        i32.const 160
        i32.sub
        local.tee 5
        global.set 0
        local.get 5
        i64.const 69784829952
        i64.store offset=96
        local.get 5
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=80
        local.get 5
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=64
        block  ;; label = @3
          block (result i32)  ;; label = @4
            block  ;; label = @5
              local.get 1
              f32.load
              local.get 3
              f32.load
              f32.sub
              local.get 1
              f32.load offset=4
              local.get 3
              f32.load offset=4
              f32.sub
              call $fn_330
              f32.abs
              f32.const 0x1p-12 (;=0.000244141;)
              f32.le
              if  ;; label = @6
                local.get 4
                local.get 2
                local.get 2
                local.get 4
                f32.lt
                select
                local.tee 14
                f32.abs
                f32.const 0x1p-12 (;=0.000244141;)
                f32.le
                i32.eqz
                if  ;; label = @7
                  local.get 2
                  local.get 4
                  f32.sub
                  f32.abs
                  f32.const 0x1p-12 (;=0.000244141;)
                  f32.le
                  i32.eqz
                  br_if 2 (;@5;)
                end
                local.get 0
                i32.const 0
                i32.store
                br 3 (;@3;)
              end
              local.get 5
              local.get 1
              i64.load align=4
              i64.store offset=144
              local.get 5
              local.get 3
              i64.load align=4
              i64.store offset=152
              local.get 5
              i32.const 2
              i32.store offset=124
              local.get 5
              i32.const 2
              i32.store offset=116
              local.get 5
              i32.const 316016
              v128.load
              v128.store offset=128
              local.get 5
              local.get 5
              i32.const 144
              i32.add
              i32.store offset=120
              local.get 5
              local.get 5
              i64.load offset=120 align=4
              i64.store offset=8
              local.get 5
              local.get 5
              i32.const 128
              i32.add
              i32.store offset=112
              local.get 5
              local.get 5
              i64.load offset=112 align=4
              i64.store
              local.get 5
              i32.const 16
              i32.add
              local.get 5
              i32.const 8
              i32.add
              local.get 5
              call $via_shader_make_two_point_conical_gradient_3437
              local.get 5
              i32.load8_u offset=56
              i32.eqz
              if  ;; label = @6
                local.get 0
                i32.const 0
                i32.store
                br 3 (;@3;)
              end
              local.get 5
              local.get 5
              i64.load offset=48 align=4
              i64.store offset=96
              local.get 5
              local.get 5
              v128.load offset=32 align=4
              v128.store offset=80
              local.get 5
              local.get 5
              v128.load offset=16 align=4
              v128.store offset=64
              i32.const 1
              local.get 4
              local.get 2
              f32.sub
              f32.abs
              f32.const 0x1p-12 (;=0.000244141;)
              f32.le
              br_if 1 (;@4;)
              drop
              local.get 2
              local.get 1
              f32.load
              local.get 3
              f32.load
              f32.sub
              local.get 1
              f32.load offset=4
              local.get 3
              f32.load offset=4
              f32.sub
              call $fn_330
              local.tee 15
              f32.div
              local.set 14
              local.get 5
              i32.const -64
              i32.sub
              local.set 9
              global.get 0
              i32.const 112
              i32.sub
              local.tee 7
              global.set 0
              local.get 5
              i32.const 0
              i32.store8 offset=24
              local.get 5
              local.get 14
              local.get 14
              local.get 4
              local.get 15
              f32.div
              local.tee 15
              f32.sub
              f32.div
              local.tee 16
              f32.store offset=20
              local.get 16
              f32.const -0x1p+0 (;=-1;)
              f32.add
              f32.abs
              f32.const 0x1p-12 (;=0.000244141;)
              f32.le
              if  ;; label = @6
                f32.const 0x0p+0 (;=0;)
                local.set 16
                local.get 9
                f32.const -0x1p+0 (;=-1;)
                f32.const 0x0p+0 (;=0;)
                call $fn_397
                local.get 9
                f32.const -0x1p+0 (;=-1;)
                f32.const 0x1p+0 (;=1;)
                call $fn_787
                local.get 5
                i32.const 1
                i32.store8 offset=24
                local.get 5
                i32.const 0
                i32.store offset=20
                local.get 14
                local.set 15
              end
              local.get 7
              i32.const 0
              i32.store offset=108
              local.get 7
              i64.const 4575657221408423936
              i64.store offset=100 align=4
              local.get 7
              local.get 16
              f32.store offset=96
              local.get 7
              i32.const 2
              i32.store offset=32
              local.get 7
              i32.const 2
              i32.store offset=24
              local.get 7
              i32.const 316016
              v128.load
              v128.store offset=80
              local.get 7
              local.get 7
              i32.const 96
              i32.add
              i32.store offset=28
              local.get 7
              local.get 7
              i64.load offset=28 align=4
              i64.store offset=8
              local.get 7
              local.get 7
              i32.const 80
              i32.add
              i32.store offset=20
              local.get 7
              local.get 7
              i64.load offset=20 align=4
              i64.store
              local.get 7
              i32.const 36
              i32.add
              local.tee 12
              local.get 7
              i32.const 8
              i32.add
              local.get 7
              call $via_shader_make_two_point_conical_gradient_3437
              local.get 7
              i32.load8_u offset=76
              local.tee 13
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 9
                local.get 12
                call $fn_545
                drop
                local.get 5
                local.get 15
                f32.const 0x1p+0 (;=1;)
                local.get 5
                f32.load offset=20
                f32.sub
                f32.abs
                f32.div
                local.tee 14
                f32.store offset=16
                block  ;; label = @7
                  f32.const 0x1p+0 (;=1;)
                  local.get 14
                  f32.sub
                  f32.abs
                  f32.const 0x1p-12 (;=0.000244141;)
                  f32.le
                  if  ;; label = @8
                    local.get 9
                    f32.const 0x1p-1 (;=0.5;)
                    f32.const 0x1p-1 (;=0.5;)
                    call $fn_787
                    br 1 (;@7;)
                  end
                  local.get 9
                  local.get 14
                  local.get 14
                  local.get 14
                  f32.mul
                  f32.const -0x1p+0 (;=-1;)
                  f32.add
                  local.tee 14
                  f32.div
                  f32.const 0x1p+0 (;=1;)
                  local.get 14
                  f32.abs
                  f32.sqrt
                  f32.div
                  call $fn_787
                end
                local.get 9
                f32.const 0x1p+0 (;=1;)
                local.get 5
                f32.load offset=20
                f32.sub
                f32.abs
                local.tee 14
                local.get 14
                call $fn_787
              end
              local.get 7
              i32.const 112
              i32.add
              global.set 0
              local.get 13
              if  ;; label = @6
                i32.const 1
                local.set 9
                i32.const 2
                br 2 (;@4;)
              end
              local.get 0
              i32.const 0
              i32.store
              br 2 (;@3;)
            end
            local.get 3
            f32.load
            local.set 15
            local.get 3
            f32.load offset=4
            local.set 16
            local.get 5
            i64.const 69784829952
            i64.store offset=48
            local.get 5
            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
            v128.store offset=32
            local.get 5
            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
            v128.store offset=16
            local.get 5
            i32.const 16
            i32.add
            local.get 15
            f32.neg
            local.get 16
            f32.neg
            call $fn_292
            local.get 5
            local.get 5
            i64.load offset=48
            i64.store offset=96
            local.get 5
            local.get 5
            v128.load offset=32
            v128.store offset=80
            local.get 5
            local.get 5
            v128.load offset=16
            v128.store offset=64
            local.get 5
            i32.const -64
            i32.sub
            f32.const 0x1p+0 (;=1;)
            local.get 14
            f32.div
            local.tee 14
            local.get 14
            call $fn_787
            i32.const 0
          end
          local.set 12
          i32.const 236
          call $allocate_or_abort_207
          local.get 11
          local.get 5
          i32.const -64
          i32.sub
          call $fn_2584
          local.tee 7
          i32.const 924896
          i32.store
          local.get 7
          local.get 1
          i64.load align=4
          i64.store offset=196 align=4
          local.get 3
          i64.load align=4
          local.set 17
          local.get 7
          local.get 12
          i32.store offset=220
          local.get 7
          local.get 4
          f32.store offset=216
          local.get 7
          local.get 2
          f32.store offset=212
          local.get 7
          local.get 17
          i64.store offset=204 align=4
          local.get 9
          if  ;; label = @4
            local.get 7
            local.get 5
            i64.load offset=16 align=4
            i64.store offset=224 align=4
            local.get 7
            local.get 5
            i32.load offset=24
            i32.store offset=232
          end
          local.get 0
          local.get 7
          local.get 6
          i32.const 908636
          local.get 6
          select
          call $fn_701
          local.get 7
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 7
          local.get 7
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 5
        i32.const 160
        i32.add
        global.set 0
        block  ;; label = @3
          local.get 8
          i32.load offset=48
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          call $free
        end
        local.get 10
        i32.eqz
        br_if 0 (;@2;)
        local.get 10
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 10
        call $free
      end
      local.get 8
      i32.const 144
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 3449
  ;; Direct call path from pencil_shader_make_linear_gradient
  ;; Direct callers in the API: pencil_shader_make_linear_gradient
  (func $via_shader_make_linear_gradient_3449 (type 6) (param i32 i32 i32 i32)
    (local f32 f32 i32 i32 i64)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        if  ;; label = @3
          local.get 1
          f32.load offset=8
          local.get 1
          f32.load
          f32.sub
          local.get 1
          f32.load offset=12
          local.get 1
          f32.load offset=4
          f32.sub
          call $fn_330
          local.tee 4
          local.get 4
          f32.sub
          local.tee 4
          local.get 4
          f32.eq
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 6
      local.get 2
      i64.load align=4
      local.tee 8
      i64.store offset=24
      local.get 2
      i32.load offset=20
      local.set 7
      local.get 6
      local.get 8
      i64.store offset=8
      local.get 6
      i32.const 8
      i32.add
      local.get 7
      local.get 2
      i32.const 24
      i32.add
      call $fn_2582
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 2
      i64.load align=4
      local.tee 8
      i64.const -4294967296
      i64.and
      i64.const 4294967296
      i64.eq
      if  ;; label = @2
        local.get 2
        i32.load offset=16
        local.tee 1
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 6
        local.get 1
        i32.store offset=20
        local.get 0
        local.get 8
        i32.wrap_i64
        local.get 6
        i32.const 20
        i32.add
        call $fn_971
        local.get 6
        i32.load offset=20
        local.tee 0
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
        local.get 0
        call $free
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 6
        i32.const 36
        i32.add
        local.get 3
        call $fn_303
        local.get 6
        i32.load8_u offset=76
        br_if 0 (;@2;)
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 1
      f32.load offset=8
      local.get 1
      f32.load
      f32.sub
      local.get 1
      f32.load offset=12
      local.get 1
      f32.load offset=4
      f32.sub
      call $fn_330
      f32.abs
      f32.const 0x1p-15 (;=3.05176e-05;)
      f32.le
      if  ;; label = @2
        local.get 0
        local.get 2
        call $fn_2581
        br 1 (;@1;)
      end
      local.get 0
      i32.const 212
      call $allocate_or_abort_207
      global.get 0
      i32.const 48
      i32.sub
      local.tee 0
      global.set 0
      local.get 0
      local.get 1
      f32.load offset=8
      local.get 1
      f32.load
      f32.sub
      local.tee 4
      f32.store offset=40
      local.get 0
      local.get 1
      f32.load offset=12
      local.get 1
      f32.load offset=4
      f32.sub
      local.tee 5
      f32.store offset=44
      f32.const 0x1p+0 (;=1;)
      local.get 4
      local.get 5
      call $fn_330
      local.tee 4
      f32.div
      f32.const 0x0p+0 (;=0;)
      local.get 4
      f32.const 0x0p+0 (;=0;)
      f32.ne
      select
      local.set 4
      local.get 0
      f32.load offset=40
      local.set 5
      local.get 0
      local.get 4
      local.get 0
      f32.load offset=44
      f32.mul
      f32.store offset=44
      local.get 0
      local.get 4
      local.get 5
      f32.mul
      f32.store offset=40
      local.get 0
      i64.const 69784829952
      i64.store offset=32
      local.get 0
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store offset=16
      local.get 0
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store
      local.get 0
      local.get 0
      f32.load offset=44
      f32.neg
      local.get 0
      f32.load offset=40
      local.get 1
      f32.load
      local.get 1
      f32.load offset=4
      call $via_shader_make_linear_gradient_2588
      local.get 0
      local.get 1
      f32.load
      f32.neg
      local.get 1
      f32.load offset=4
      f32.neg
      call $fn_397
      local.get 0
      local.get 4
      local.get 4
      call $fn_787
      local.get 2
      local.get 0
      call $fn_2584
      local.tee 2
      i32.const 924668
      i32.store
      local.get 2
      local.get 1
      i64.load align=4
      i64.store offset=196 align=4
      local.get 2
      local.get 1
      i64.load offset=8 align=4
      i64.store offset=204 align=4
      local.get 0
      i32.const 48
      i32.add
      global.set 0
      local.get 2
      local.get 3
      i32.const 908636
      local.get 3
      select
      call $fn_701
      local.get 2
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      local.get 2
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 6
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 3450
  ;; Public source: SkGradientBaseShader::AppendInterpolatedToDstStages(SkRasterPipeline*, SkArenaAlloc*, bool, SkGradient::Interpolation const&, SkColorSpace const*, SkColorSpace const*) | src/shaders/gradients/SkGradientBaseShader.cpp | match: exact
  (func $fn_3450 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    local.get 3
    i32.load8_u
    local.set 7
    block  ;; label = @1
      local.get 2
      br_if 0 (;@1;)
      local.get 7
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1
      local.set 7
      local.get 3
      i32.load8_u offset=1
      i32.const 2
      i32.sub
      local.tee 6
      i32.const 255
      i32.and
      local.tee 8
      i32.const 8
      i32.gt_u
      br_if 0 (;@1;)
      i32.const 447
      local.get 8
      i32.shr_u
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      i32.const 0
      local.set 7
      local.get 0
      local.get 6
      i32.const 255
      i32.and
      i32.const 2
      i32.shl
      i32.const 315964
      i32.add
      i32.load
      i32.const 0
      call $via_image_encode_to_bytes_227
    end
    i32.const 192
    local.set 6
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 3
                      i32.load8_u offset=1
                      i32.const 2
                      i32.sub
                      br_table 7 (;@2;) 0 (;@9;) 1 (;@8;) 2 (;@7;) 3 (;@6;) 4 (;@5;) 8 (;@1;) 5 (;@4;) 6 (;@3;) 8 (;@1;)
                    end
                    i32.const 193
                    local.set 6
                    br 6 (;@2;)
                  end
                  i32.const 194
                  local.set 6
                  br 5 (;@2;)
                end
                local.get 0
                i32.const 195
                i32.const 0
                call $via_image_encode_to_bytes_227
                br 4 (;@2;)
              end
              local.get 0
              i32.const 195
              i32.const 0
              call $via_image_encode_to_bytes_227
              i32.const 193
              local.set 6
              br 3 (;@2;)
            end
            local.get 0
            i32.const 195
            i32.const 0
            call $via_image_encode_to_bytes_227
            i32.const 194
            local.set 6
            br 2 (;@2;)
          end
          i32.const 196
          local.set 6
          br 1 (;@2;)
        end
        i32.const 197
        local.set 6
      end
      local.get 0
      local.get 6
      i32.const 0
      call $via_image_encode_to_bytes_227
    end
    local.get 5
    i32.eqz
    if  ;; label = @1
      call $fn_508
      local.set 5
    end
    i32.const 0
    local.get 1
    i32.load offset=4
    local.tee 3
    i32.sub
    i32.const 3
    i32.and
    local.tee 6
    i32.const 132
    i32.or
    local.get 1
    i32.load offset=8
    local.get 3
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 1
      i32.const 132
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 1
      i32.load offset=4
      local.tee 3
      i32.sub
      i32.const 3
      i32.and
      local.set 6
    end
    local.get 1
    local.get 3
    local.get 6
    i32.add
    local.tee 1
    i32.const 132
    i32.add
    i32.store offset=4
    local.get 1
    local.get 4
    i32.const 3
    i32.const 2
    i32.const 3
    local.get 7
    i32.const 1
    i32.and
    select
    local.get 2
    select
    local.get 5
    i32.const 3
    i32.const 2
    local.get 2
    select
    call $fn_428
    local.get 0
    call $via_image_encode_to_bytes_983)
  ;; Function 3451
  ;; Public source: FT_Set_Default_Properties | third_party/externals/freetype/src/base/ftinit.c | match: exact
  (func $fn_3451 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 432
    i32.sub
    local.tee 8
    global.set 0
    block  ;; label = @1
      i32.const 72469
      call $fn_988
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        i32.const 0
        local.set 2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 5
              local.tee 3
              i32.load8_u
              local.tee 4
              br_table 4 (;@1;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 2 (;@3;) 0 (;@5;)
            end
            local.get 4
            i32.const 32
            i32.eq
            br_if 1 (;@3;)
          end
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                loop  ;; label = @7
                  local.get 4
                  i32.const 255
                  i32.and
                  local.tee 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 2
                    local.set 4
                    br 4 (;@4;)
                  end
                  local.get 1
                  i32.const 58
                  i32.eq
                  if  ;; label = @8
                    local.get 2
                    local.set 4
                    br 4 (;@4;)
                  end
                  local.get 8
                  i32.const 288
                  i32.add
                  local.tee 7
                  local.get 2
                  i32.add
                  local.get 4
                  i32.store8
                  local.get 2
                  i32.const 1
                  i32.or
                  local.set 4
                  block  ;; label = @8
                    local.get 3
                    i32.load8_u offset=1
                    local.tee 1
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 1
                    i32.const 58
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 4
                    local.get 7
                    i32.add
                    local.get 1
                    i32.store8
                    local.get 2
                    i32.const 2
                    i32.or
                    local.set 4
                    local.get 3
                    i32.load8_u offset=2
                    local.tee 1
                    i32.eqz
                    br_if 3 (;@5;)
                    local.get 1
                    i32.const 58
                    i32.eq
                    br_if 3 (;@5;)
                    local.get 4
                    local.get 7
                    i32.add
                    local.get 1
                    i32.store8
                    local.get 2
                    i32.const 3
                    i32.or
                    local.set 4
                    local.get 3
                    i32.load8_u offset=3
                    local.tee 1
                    i32.eqz
                    br_if 2 (;@6;)
                    local.get 1
                    i32.const 58
                    i32.eq
                    br_if 2 (;@6;)
                    local.get 8
                    i32.const 288
                    i32.add
                    local.get 4
                    i32.add
                    local.get 1
                    i32.store8
                    local.get 3
                    i32.const 4
                    i32.add
                    local.set 3
                    i32.const 128
                    local.set 4
                    local.get 2
                    i32.const 4
                    i32.add
                    local.tee 2
                    i32.const 128
                    i32.eq
                    br_if 4 (;@4;)
                    local.get 3
                    i32.load8_u
                    local.set 4
                    br 1 (;@7;)
                  end
                end
                local.get 3
                i32.const 1
                i32.add
                local.set 3
                br 2 (;@4;)
              end
              local.get 3
              i32.const 3
              i32.add
              local.set 3
              br 1 (;@4;)
            end
            local.get 3
            i32.const 2
            i32.add
            local.set 3
          end
          local.get 8
          i32.const 288
          i32.add
          local.get 4
          i32.add
          i32.const 0
          i32.store8
          local.get 3
          i32.load8_u
          i32.const 58
          i32.ne
          br_if 2 (;@1;)
          local.get 3
          local.get 5
          i32.eq
          br_if 2 (;@1;)
          i32.const 1
          local.set 1
          local.get 3
          i32.const 1
          i32.add
          local.set 4
          i32.const 0
          local.set 2
          block  ;; label = @4
            loop  ;; label = @5
              local.get 4
              i32.load8_u
              local.tee 5
              i32.eqz
              if  ;; label = @6
                local.get 2
                local.set 5
                br 2 (;@4;)
              end
              local.get 5
              i32.const 61
              i32.eq
              if  ;; label = @6
                local.get 2
                local.set 5
                br 2 (;@4;)
              end
              local.get 8
              i32.const 144
              i32.add
              local.get 2
              i32.add
              local.get 5
              i32.store8
              local.get 2
              i32.const 1
              i32.or
              local.set 5
              local.get 3
              local.get 1
              i32.const 1
              i32.add
              local.tee 7
              i32.add
              local.tee 4
              i32.load8_u
              local.tee 6
              i32.eqz
              if  ;; label = @6
                local.get 7
                local.set 1
                br 2 (;@4;)
              end
              local.get 6
              i32.const 61
              i32.eq
              if  ;; label = @6
                local.get 7
                local.set 1
                br 2 (;@4;)
              end
              local.get 8
              i32.const 144
              i32.add
              local.get 5
              i32.add
              local.get 6
              i32.store8
              local.get 2
              i32.const 2
              i32.or
              local.set 5
              local.get 3
              local.get 1
              i32.const 2
              i32.add
              local.tee 7
              i32.add
              local.tee 4
              i32.load8_u
              local.tee 6
              i32.eqz
              if  ;; label = @6
                local.get 7
                local.set 1
                br 2 (;@4;)
              end
              local.get 6
              i32.const 61
              i32.eq
              if  ;; label = @6
                local.get 7
                local.set 1
                br 2 (;@4;)
              end
              local.get 8
              i32.const 144
              i32.add
              local.get 5
              i32.add
              local.get 6
              i32.store8
              local.get 2
              i32.const 3
              i32.or
              local.set 5
              local.get 3
              local.get 1
              i32.const 3
              i32.add
              local.tee 7
              i32.add
              local.tee 4
              i32.load8_u
              local.tee 6
              i32.eqz
              if  ;; label = @6
                local.get 7
                local.set 1
                br 2 (;@4;)
              end
              local.get 6
              i32.const 61
              i32.eq
              if  ;; label = @6
                local.get 7
                local.set 1
                br 2 (;@4;)
              end
              local.get 8
              i32.const 144
              i32.add
              local.get 5
              i32.add
              local.get 6
              i32.store8
              local.get 3
              local.get 1
              i32.const 4
              i32.add
              local.tee 1
              i32.add
              local.set 4
              i32.const 128
              local.set 5
              local.get 2
              i32.const 4
              i32.add
              local.tee 2
              i32.const 128
              i32.ne
              br_if 0 (;@5;)
            end
            i32.const 129
            local.set 1
          end
          local.get 8
          i32.const 144
          i32.add
          local.get 5
          i32.add
          i32.const 0
          i32.store8
          local.get 4
          i32.load8_u
          i32.const 61
          i32.ne
          br_if 2 (;@1;)
          local.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          i32.const 1
          local.set 1
          local.get 4
          i32.const 1
          i32.add
          local.set 5
          i32.const 0
          local.set 2
          block  ;; label = @4
            loop  ;; label = @5
              local.get 1
              local.set 7
              local.get 2
              local.set 3
              block  ;; label = @6
                block  ;; label = @7
                  local.get 5
                  i32.load8_u
                  local.tee 6
                  br_table 3 (;@4;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 3 (;@4;) 0 (;@7;)
                end
                local.get 6
                i32.const 32
                i32.ne
                br_if 0 (;@6;)
                br 2 (;@4;)
              end
              local.get 2
              local.get 8
              i32.add
              local.get 6
              i32.store8
              local.get 2
              i32.const 1
              i32.or
              local.set 3
              block  ;; label = @6
                block  ;; label = @7
                  local.get 4
                  local.get 1
                  i32.const 1
                  i32.add
                  local.tee 7
                  i32.add
                  local.tee 5
                  i32.load8_u
                  local.tee 6
                  br_table 3 (;@4;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 3 (;@4;) 0 (;@7;)
                end
                local.get 6
                i32.const 32
                i32.eq
                br_if 2 (;@4;)
              end
              local.get 3
              local.get 8
              i32.add
              local.get 6
              i32.store8
              local.get 2
              i32.const 2
              i32.or
              local.set 3
              block  ;; label = @6
                block  ;; label = @7
                  local.get 4
                  local.get 1
                  i32.const 2
                  i32.add
                  local.tee 7
                  i32.add
                  local.tee 5
                  i32.load8_u
                  local.tee 6
                  br_table 3 (;@4;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 3 (;@4;) 0 (;@7;)
                end
                local.get 6
                i32.const 32
                i32.eq
                br_if 2 (;@4;)
              end
              local.get 3
              local.get 8
              i32.add
              local.get 6
              i32.store8
              local.get 2
              i32.const 3
              i32.or
              local.set 3
              block  ;; label = @6
                block  ;; label = @7
                  local.get 4
                  local.get 1
                  i32.const 3
                  i32.add
                  local.tee 7
                  i32.add
                  local.tee 5
                  i32.load8_u
                  local.tee 6
                  br_table 3 (;@4;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 3 (;@4;) 0 (;@7;)
                end
                local.get 6
                i32.const 32
                i32.eq
                br_if 2 (;@4;)
              end
              local.get 3
              local.get 8
              i32.add
              local.get 6
              i32.store8
              local.get 4
              local.get 1
              i32.const 4
              i32.add
              local.tee 1
              i32.add
              local.set 5
              i32.const 128
              local.set 3
              local.get 2
              i32.const 4
              i32.add
              local.tee 2
              i32.const 128
              i32.ne
              br_if 0 (;@5;)
            end
            i32.const 129
            local.set 7
          end
          local.get 3
          local.get 8
          i32.add
          i32.const 0
          i32.store8
          block  ;; label = @4
            block  ;; label = @5
              local.get 5
              i32.load8_u
              local.tee 1
              br_table 1 (;@4;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 1 (;@4;) 0 (;@5;)
            end
            local.get 1
            i32.const 32
            i32.ne
            br_if 3 (;@1;)
          end
          local.get 7
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          local.get 8
          i32.const 288
          i32.add
          local.set 2
          local.get 8
          i32.const 144
          i32.add
          local.set 3
          block  ;; label = @4
            local.get 0
            i32.eqz
            br_if 0 (;@4;)
            block  ;; label = @5
              local.get 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 8
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.const 20
              i32.add
              local.tee 1
              local.get 0
              i32.load offset=16
              local.tee 7
              i32.const 2
              i32.shl
              i32.add
              local.set 4
              block  ;; label = @6
                local.get 7
                i32.eqz
                br_if 0 (;@6;)
                loop  ;; label = @7
                  local.get 1
                  i32.load
                  i32.load
                  i32.load offset=8
                  local.get 2
                  call $fn_235
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 1
                  i32.const 4
                  i32.add
                  local.tee 1
                  local.get 4
                  i32.lt_u
                  br_if 0 (;@7;)
                end
              end
              local.get 1
              local.get 4
              i32.eq
              br_if 1 (;@4;)
              local.get 1
              i32.load
              local.tee 2
              i32.load
              i32.load offset=32
              local.tee 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.const 36372
              local.get 4
              call_indirect (type 3)
              local.tee 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.load
              local.tee 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.load
              local.get 3
              local.get 8
              i32.const 1
              local.get 2
              call_indirect (type 8)
              drop
            end
          end
          local.get 5
          i32.load8_u
          i32.eqz
          br_if 2 (;@1;)
        end
        local.get 5
        i32.const 1
        i32.add
        local.set 5
        br 0 (;@2;)
      end
      unreachable
    end
    local.get 8
    i32.const 432
    i32.add
    global.set 0)
  ;; Function 3452
  ;; Public source: FT_Add_Default_Modules | third_party/externals/freetype/src/base/ftinit.c | match: exact
  (func $fn_3452 (type 0) (param i32)
    local.get 0
    i32.const 918704
    call $fn_1235
    local.get 0
    i32.const 918776
    call $fn_1235
    local.get 0
    i32.const 919140
    call $fn_1235
    local.get 0
    i32.const 922092
    call $fn_1235
    local.get 0
    i32.const 922456
    call $fn_1235
    local.get 0
    i32.const 922524
    call $fn_1235
    local.get 0
    i32.const 923472
    call $fn_1235
    local.get 0
    i32.const 924344
    call $fn_1235
    local.get 0
    i32.const 924452
    call $fn_1235)
  ;; Function 3453
  (func $fn_3453 (type 20) (param i32 f32)
    (local i32 v128)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 1065353216
    i32.store offset=40
    local.get 2
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=24 align=4
    local.get 2
    i32.const 0
    i32.store offset=16
    local.get 2
    i32.const 1065353216
    i32.store offset=8
    local.get 2
    local.get 1
    f32.store offset=12
    local.get 2
    f32.const 0x0p+0 (;=0;)
    f32.store offset=20
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 1
    f32x4.replace_lane 1
    local.tee 3
    f32x4.abs
    i32x4.neg
    local.get 3
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i32x4.lt_s
    v128.bitselect
    local.tee 3
    i32x4.extract_lane 0
    local.get 3
    i32x4.extract_lane 1
    i32.or
    if  ;; label = @1
      local.get 2
      i32.const 6
      i32.store offset=44
      local.get 0
      local.get 2
      i32.const 8
      i32.add
      local.get 0
      call $fn_406
    end
    local.get 2
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 3454
  (func $fn_3454 (type 20) (param i32 f32)
    (local f32)
    local.get 0
    i32.const 192
    i32.store offset=36
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x3f800000
    v128.store offset=20 align=4
    local.get 0
    i32.const 0
    i32.store offset=8
    local.get 0
    f32.const 0x0p+0 (;=0;)
    local.get 1
    f32.const 0x1.1df46ap-6 (;=0.0174533;)
    f32.mul
    local.tee 1
    call $cos_f32_551
    local.tee 2
    local.get 2
    f32.abs
    f32.const 0x1p-16 (;=1.52588e-05;)
    f32.le
    select
    local.tee 2
    f32.store offset=16
    local.get 0
    f32.const 0x0p+0 (;=0;)
    local.get 1
    call $sin_f32_738
    local.tee 1
    local.get 1
    f32.abs
    f32.const 0x1p-16 (;=1.52588e-05;)
    f32.le
    select
    local.tee 1
    f32.store offset=12
    local.get 0
    local.get 2
    f32.store
    local.get 0
    local.get 1
    f32.neg
    f32.store offset=4)
  ;; Function 3455
  ;; Public source: tt_face_find_bdf_prop | third_party/externals/freetype/src/sfnt/sfnt.c | match: close
  ;; Initial table slot: 1940
  (func $fn_3455 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=88
    local.set 14
    local.get 2
    i32.const 0
    i32.store
    local.get 0
    i32.const 876
    i32.add
    local.set 9
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=896
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=104
        local.set 12
        local.get 9
        i64.const 0
        i64.store offset=16 align=4
        local.get 9
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=4
        i32.const 8
        local.set 6
        local.get 0
        i32.load16_u offset=152
        local.tee 4
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=156
        local.tee 3
        local.get 4
        i32.const 4
        i32.shl
        i32.add
        local.set 4
        loop  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.load
            i32.const 1111770656
            i32.eq
            if  ;; label = @5
              local.get 3
              i32.load offset=12
              local.tee 5
              br_if 1 (;@4;)
            end
            local.get 3
            i32.const 16
            i32.add
            local.tee 3
            local.get 4
            i32.lt_u
            br_if 1 (;@3;)
            br 3 (;@1;)
          end
        end
        local.get 12
        local.get 3
        i32.load offset=8
        call $fn_312
        local.get 5
        i32.const 8
        i32.lt_u
        br_if 1 (;@1;)
        br_if 1 (;@1;)
        local.get 12
        local.get 5
        local.get 9
        call $fn_726
        br_if 1 (;@1;)
        local.get 0
        local.get 0
        i32.load offset=876
        local.tee 3
        local.get 5
        i32.add
        i32.store offset=880
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.load8_u offset=1
            local.get 3
            i32.load8_u
            i32.const 8
            i32.shl
            i32.or
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 3
            i32.load offset=4 align=1
            local.tee 4
            i32.const 24
            i32.shl
            local.get 4
            i32.const 65280
            i32.and
            i32.const 8
            i32.shl
            i32.or
            local.get 4
            i32.const 8
            i32.shr_u
            i32.const 65280
            i32.and
            local.get 4
            i32.const 24
            i32.shr_u
            i32.or
            i32.or
            local.tee 4
            i32.const 8
            i32.lt_u
            br_if 0 (;@4;)
            local.get 3
            i32.load8_u offset=2
            i32.const 8
            i32.shl
            local.tee 13
            local.get 3
            i32.load8_u offset=3
            local.tee 10
            i32.or
            local.tee 6
            local.get 4
            i32.const 8
            i32.sub
            i32.const 2
            i32.shr_u
            i32.gt_u
            br_if 0 (;@4;)
            local.get 4
            local.get 5
            i32.ge_u
            br_if 0 (;@4;)
            local.get 0
            local.get 6
            i32.store offset=892
            local.get 0
            local.get 5
            local.get 4
            i32.sub
            i32.store offset=888
            local.get 0
            local.get 3
            local.get 4
            i32.add
            local.tee 8
            i32.store offset=884
            local.get 3
            i32.const 8
            i32.add
            local.tee 3
            local.get 6
            i32.const 2
            i32.shl
            i32.add
            local.set 7
            block  ;; label = @5
              local.get 6
              i32.eqz
              br_if 0 (;@5;)
              local.get 10
              i32.const 3
              i32.and
              local.tee 5
              if  ;; label = @6
                local.get 3
                local.set 4
                loop  ;; label = @7
                  local.get 6
                  i32.const 1
                  i32.sub
                  local.set 6
                  local.get 7
                  local.get 4
                  i32.load8_u offset=3
                  local.get 4
                  i32.load8_u offset=2
                  i32.const 8
                  i32.shl
                  i32.or
                  i32.const 10
                  i32.mul
                  i32.add
                  local.set 7
                  local.get 4
                  i32.const 4
                  i32.add
                  local.tee 3
                  local.set 4
                  local.get 11
                  i32.const 1
                  i32.add
                  local.tee 11
                  local.get 5
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 10
              local.get 13
              i32.or
              i32.const 1
              i32.sub
              i32.const 3
              i32.lt_u
              br_if 0 (;@5;)
              loop  ;; label = @6
                local.get 7
                local.get 3
                i32.load8_u offset=3
                local.get 3
                i32.load8_u offset=2
                i32.const 8
                i32.shl
                i32.or
                i32.const 10
                i32.mul
                i32.add
                local.get 3
                i32.load8_u offset=7
                local.get 3
                i32.load8_u offset=6
                i32.const 8
                i32.shl
                i32.or
                i32.const 10
                i32.mul
                i32.add
                local.get 3
                i32.load8_u offset=11
                local.get 3
                i32.load8_u offset=10
                i32.const 8
                i32.shl
                i32.or
                i32.const 10
                i32.mul
                i32.add
                local.get 3
                i32.load8_u offset=15
                local.get 3
                i32.load8_u offset=14
                i32.const 8
                i32.shl
                i32.or
                i32.const 10
                i32.mul
                i32.add
                local.set 7
                local.get 3
                i32.const 16
                i32.add
                local.set 3
                local.get 6
                i32.const 4
                i32.sub
                local.tee 6
                br_if 0 (;@6;)
              end
            end
            local.get 7
            local.get 8
            i32.le_u
            br_if 1 (;@3;)
          end
          local.get 12
          local.get 9
          call $fn_512
          local.get 9
          i64.const 0
          i64.store offset=16 align=4
          local.get 9
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=4
          i32.const 8
          return
        end
        local.get 0
        i32.const 1
        i32.store8 offset=896
      end
      i32.const 6
      local.set 6
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 14
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=892
      local.set 8
      local.get 1
      call $fn_218
      local.tee 13
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      i32.eqz
      br_if 0 (;@1;)
      local.get 9
      i32.load
      i32.const 8
      i32.add
      local.tee 3
      local.get 8
      i32.const 2
      i32.shl
      i32.add
      local.set 4
      local.get 14
      i32.load16_u offset=14
      local.set 5
      loop  ;; label = @2
        local.get 3
        i32.load8_u offset=3
        local.get 3
        i32.load8_u offset=2
        i32.const 8
        i32.shl
        i32.or
        local.set 7
        local.get 5
        local.get 3
        i32.load8_u offset=1
        local.get 3
        i32.load8_u
        i32.const 8
        i32.shl
        i32.or
        i32.eq
        if  ;; label = @3
          local.get 7
          i32.eqz
          br_if 2 (;@1;)
          loop  ;; label = @4
            block  ;; label = @5
              local.get 4
              i32.load8_u offset=5
              local.tee 8
              i32.const 16
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=888
              local.tee 11
              local.get 4
              i32.load align=1
              local.tee 3
              i32.const 24
              i32.shl
              local.get 3
              i32.const 65280
              i32.and
              i32.const 8
              i32.shl
              i32.or
              local.get 3
              i32.const 8
              i32.shr_u
              i32.const 65280
              i32.and
              local.get 3
              i32.const 24
              i32.shr_u
              i32.or
              i32.or
              local.tee 3
              i32.le_u
              br_if 0 (;@5;)
              local.get 13
              local.get 11
              local.get 3
              i32.sub
              local.tee 5
              i32.ge_u
              br_if 0 (;@5;)
              local.get 4
              i32.load offset=6 align=1
              local.set 10
              local.get 1
              local.get 3
              local.get 0
              i32.load offset=884
              local.tee 3
              i32.add
              local.get 5
              call $fn_273
              br_if 0 (;@5;)
              local.get 10
              i32.const 24
              i32.shl
              local.get 10
              i32.const 65280
              i32.and
              i32.const 8
              i32.shl
              i32.or
              local.get 10
              i32.const 8
              i32.shr_u
              i32.const 65280
              i32.and
              local.get 10
              i32.const 24
              i32.shr_u
              i32.or
              i32.or
              local.set 5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 8
                    i32.const 15
                    i32.and
                    br_table 0 (;@8;) 0 (;@8;) 1 (;@7;) 2 (;@6;) 3 (;@5;)
                  end
                  local.get 5
                  local.get 11
                  i32.ge_u
                  br_if 2 (;@5;)
                  local.get 3
                  local.get 5
                  i32.add
                  local.tee 3
                  i32.const 0
                  local.get 11
                  local.get 5
                  i32.sub
                  call $fn_471
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 2
                  local.get 3
                  i32.store offset=4
                  local.get 2
                  i32.const 1
                  i32.store
                  i32.const 0
                  return
                end
                local.get 2
                local.get 5
                i32.store offset=4
                local.get 2
                i32.const 2
                i32.store
                i32.const 0
                return
              end
              local.get 2
              local.get 5
              i32.store offset=4
              local.get 2
              i32.const 3
              i32.store
              i32.const 0
              return
            end
            local.get 4
            i32.const 10
            i32.add
            local.set 4
            local.get 7
            i32.const 1
            i32.sub
            local.tee 7
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        local.get 3
        i32.const 4
        i32.add
        local.set 3
        local.get 4
        local.get 7
        i32.const 10
        i32.mul
        i32.add
        local.set 4
        local.get 8
        i32.const 1
        i32.sub
        local.tee 8
        br_if 0 (;@2;)
      end
    end
    local.get 6)
  ;; Function 3456
  ;; Public source: tt_sbit_decoder_load_metrics | third_party/externals/freetype/src/sfnt/sfnt.c | match: exact
  (func $fn_3456 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    i32.const 6
    local.set 5
    block  ;; label = @1
      local.get 1
      i32.load
      local.tee 3
      i32.const 5
      i32.add
      local.get 2
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.tee 4
      local.get 3
      i32.load8_u
      i32.store16
      local.get 4
      local.get 3
      i32.load8_u offset=1
      i32.store16 offset=2
      local.get 4
      local.get 3
      i32.load8_s offset=2
      i32.store16 offset=4
      local.get 4
      local.get 3
      i32.load8_s offset=3
      i32.store16 offset=6
      local.get 4
      local.get 3
      i32.load8_u offset=4
      i32.store16 offset=8
      local.get 2
      local.get 3
      i32.const 8
      i32.add
      local.tee 2
      i32.lt_u
      br_if 0 (;@1;)
      local.get 4
      local.get 3
      i32.load8_s offset=5
      i32.store16 offset=10
      local.get 4
      local.get 3
      i32.load8_s offset=6
      i32.store16 offset=12
      local.get 4
      local.get 3
      i32.load8_u offset=7
      i32.store16 offset=14
      local.get 0
      i32.const 1
      i32.store8 offset=16
      local.get 1
      local.get 2
      i32.store
      i32.const 0
      local.set 5
    end
    local.get 5)
  ;; Function 3457
  ;; Public source: read_color_line | third_party/externals/freetype/src/sfnt/sfnt.c | match: exact
  (func $fn_3457 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=36
      i32.lt_u
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=80
      local.get 0
      i32.load offset=84
      i32.add
      i32.const 3
      i32.sub
      i32.gt_u
      br_if 0 (;@1;)
      local.get 1
      i32.load8_u
      local.tee 0
      i32.const 2
      i32.gt_u
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.store
      local.get 1
      i32.load8_u offset=2
      local.set 0
      local.get 1
      i32.load8_u offset=1
      local.set 4
      local.get 2
      local.get 1
      i32.const 3
      i32.add
      i32.store offset=12
      local.get 2
      local.get 3
      i32.store8 offset=16
      local.get 2
      i32.const 0
      i32.store offset=8
      local.get 2
      local.get 0
      local.get 4
      i32.const 8
      i32.shl
      i32.or
      i32.store offset=4
      i32.const 1
      local.set 4
    end
    local.get 4)
  ;; Function 3458
  ;; Public source: get_child_table_pointer | third_party/externals/freetype/src/sfnt/sfnt.c | match: exact
  (func $fn_3458 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.load
      local.tee 4
      local.get 0
      i32.load offset=36
      i32.lt_u
      br_if 0 (;@1;)
      local.get 4
      local.get 0
      i32.load offset=80
      local.get 0
      i32.load offset=84
      i32.add
      local.tee 6
      i32.const 4
      i32.sub
      i32.gt_u
      br_if 0 (;@1;)
      local.get 2
      local.get 4
      i32.const 3
      i32.add
      i32.store
      local.get 4
      i32.load8_u offset=2
      local.get 4
      i32.load8_u offset=1
      i32.const 8
      i32.shl
      local.get 4
      i32.load8_u
      i32.const 16
      i32.shl
      i32.or
      i32.or
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.add
      local.tee 1
      local.get 6
      i32.ge_u
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=36
      i32.lt_u
      br_if 0 (;@1;)
      local.get 3
      local.get 1
      i32.store
      i32.const 1
      local.set 5
    end
    local.get 5)
  ;; Function 3459
  ;; Initial table slot: 1866
  (func $fn_3459 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    i32.load offset=592
    local.set 9
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.const 352
        i32.const 260
        local.get 1
        select
        i32.add
        i32.load
        local.tee 6
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const 904
        i32.const 900
        local.get 1
        select
        i32.add
        i32.load
        local.tee 8
        local.get 0
        i32.const 804
        i32.const 800
        local.get 1
        select
        i32.add
        i32.load
        i32.add
        local.set 10
        local.get 0
        i32.load offset=104
        local.set 7
        local.get 2
        local.get 6
        i32.lt_u
        if  ;; label = @3
          local.get 8
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          local.tee 6
          i32.const 4
          i32.add
          local.get 10
          i32.gt_u
          br_if 1 (;@2;)
          local.get 5
          local.get 7
          local.get 6
          call $fn_312
          local.tee 6
          i32.store offset=12
          local.get 6
          br_if 1 (;@2;)
          local.get 4
          local.get 7
          local.get 5
          i32.const 12
          i32.add
          local.tee 6
          call $fn_332
          i32.store16
          local.get 5
          i32.load offset=12
          br_if 1 (;@2;)
          local.get 3
          local.get 7
          local.get 6
          call $fn_332
          i32.store16
          local.get 5
          i32.load offset=12
          i32.eqz
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 8
        local.get 6
        i32.const 2
        i32.shl
        i32.add
        local.tee 8
        i32.const 2
        i32.sub
        local.get 10
        i32.gt_u
        br_if 0 (;@2;)
        local.get 5
        local.get 7
        local.get 8
        i32.const 4
        i32.sub
        local.tee 8
        call $fn_312
        local.tee 11
        i32.store offset=12
        local.get 11
        br_if 0 (;@2;)
        local.get 4
        local.get 7
        local.get 5
        i32.const 12
        i32.add
        call $fn_332
        i32.store16
        local.get 5
        i32.load offset=12
        br_if 0 (;@2;)
        local.get 10
        local.get 2
        local.get 6
        i32.sub
        i32.const 1
        i32.shl
        local.get 8
        i32.add
        local.tee 6
        i32.const 6
        i32.add
        i32.lt_u
        if  ;; label = @3
          local.get 3
          i32.const 0
          i32.store16
          br 2 (;@1;)
        end
        local.get 5
        local.get 7
        local.get 6
        i32.const 4
        i32.add
        call $fn_312
        local.tee 6
        i32.store offset=12
        local.get 6
        if  ;; label = @3
          local.get 3
          i32.const 0
          i32.store16
          br 2 (;@1;)
        end
        local.get 3
        local.get 7
        local.get 5
        i32.const 12
        i32.add
        call $fn_332
        i32.store16
        br 1 (;@1;)
      end
      local.get 3
      i32.const 0
      i32.store16
      local.get 4
      i32.const 0
      i32.store16
    end
    block  ;; label = @1
      local.get 9
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=9
      i32.const 128
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load16_u offset=6
        i32.const 32767
        i32.and
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 5
      local.get 4
      i32.load16_u
      i32.store offset=8
      local.get 5
      local.get 3
      i32.load16_s
      i32.store offset=4
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          if  ;; label = @4
            local.get 9
            i32.load offset=12
            local.tee 1
            if  ;; label = @5
              local.get 0
              local.get 2
              local.get 5
              i32.const 8
              i32.add
              local.get 1
              call_indirect (type 5)
              drop
            end
            local.get 9
            i32.load offset=16
            local.tee 1
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          local.get 9
          i32.load
          local.tee 1
          if  ;; label = @4
            local.get 0
            local.get 2
            local.get 5
            i32.const 8
            i32.add
            local.get 1
            call_indirect (type 5)
            drop
          end
          local.get 9
          i32.load offset=4
          local.tee 1
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 0
        local.get 2
        local.get 5
        i32.const 4
        i32.add
        local.get 1
        call_indirect (type 5)
        drop
      end
      local.get 4
      local.get 5
      i32.load offset=8
      i32.store16
      local.get 3
      local.get 5
      i32.load offset=4
      i32.store16
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 3460
  ;; Public source: tt_cmap_dmap_merge | third_party/externals/freetype/src/sfnt/sfnt.c | match: exact
  (func $fn_3460 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 11
    global.set 0
    local.get 0
    i32.load offset=100
    local.set 5
    local.get 11
    i32.const 0
    i32.store offset=12
    local.get 0
    i32.load offset=552
    local.set 3
    local.get 1
    if  ;; label = @1
      local.get 1
      call $fn_2705
      local.set 6
    end
    local.get 2
    if  ;; label = @1
      local.get 2
      call $fn_2705
      local.set 8
    end
    block  ;; label = @1
      local.get 6
      local.get 8
      i32.const -1
      i32.xor
      i32.ge_u
      br_if 0 (;@1;)
      local.get 6
      local.get 8
      i32.or
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.get 6
      local.get 8
      i32.add
      i32.const 1
      i32.add
      local.tee 7
      i32.lt_u
      if  ;; label = @2
        local.get 0
        local.get 5
        i32.const 4
        local.get 3
        local.get 7
        local.get 0
        i32.load offset=548
        local.get 11
        i32.const 12
        i32.add
        call $fn_276
        i32.store offset=548
        local.get 11
        i32.load offset=12
        br_if 1 (;@1;)
        local.get 0
        local.get 7
        i32.store offset=552
      end
      block  ;; label = @2
        local.get 6
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 5
          i32.const 0
          local.set 3
          br 1 (;@2;)
        end
        i32.const 0
        local.set 5
        i32.const 0
        local.set 3
        local.get 8
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=548
        local.set 12
        loop  ;; label = @3
          local.get 12
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          local.set 7
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              local.get 4
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.tee 9
              local.get 2
              local.get 5
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.tee 10
              i32.lt_u
              if  ;; label = @6
                local.get 7
                local.get 9
                i32.store
                br 1 (;@5;)
              end
              local.get 9
              local.get 10
              i32.gt_u
              if  ;; label = @6
                local.get 7
                local.get 10
                i32.store
                local.get 5
                i32.const 1
                i32.add
                local.set 5
                br 2 (;@4;)
              end
              local.get 7
              local.get 9
              i32.store
              local.get 5
              i32.const 1
              i32.add
              local.set 5
            end
            local.get 4
            i32.const 1
            i32.add
            local.set 4
          end
          local.get 3
          i32.const 1
          i32.add
          local.set 3
          local.get 4
          local.get 6
          i32.ge_u
          br_if 1 (;@2;)
          local.get 5
          local.get 8
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 4
      local.get 6
      i32.lt_u
      if  ;; label = @2
        local.get 3
        local.get 6
        i32.add
        local.get 4
        i32.sub
        local.set 7
        local.get 0
        i32.load offset=548
        local.set 10
        block  ;; label = @3
          block  ;; label = @4
            local.get 6
            local.get 4
            i32.sub
            local.tee 12
            i32.const 8
            i32.lt_u
            br_if 0 (;@4;)
            local.get 3
            i32.const 2
            i32.shl
            local.get 10
            i32.add
            local.tee 13
            local.get 4
            i32.const 2
            i32.shl
            local.get 1
            i32.add
            local.tee 14
            i32.sub
            i32.const 16
            i32.lt_u
            br_if 0 (;@4;)
            local.get 4
            local.get 12
            i32.const -4
            i32.and
            local.tee 9
            i32.add
            local.set 4
            local.get 3
            local.get 9
            i32.add
            local.set 3
            i32.const 0
            local.set 6
            loop  ;; label = @5
              local.get 13
              local.get 6
              i32.const 2
              i32.shl
              local.tee 15
              i32.add
              local.get 14
              local.get 15
              i32.add
              v128.load align=4
              v128.store align=4
              local.get 6
              i32.const 4
              i32.add
              local.tee 6
              local.get 9
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 9
            local.get 12
            i32.eq
            br_if 1 (;@3;)
          end
          loop  ;; label = @4
            local.get 10
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            local.get 1
            local.get 4
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.store
            local.get 4
            i32.const 1
            i32.add
            local.set 4
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            local.get 7
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 7
        local.set 3
      end
      local.get 0
      i32.load offset=548
      local.set 4
      local.get 4
      local.get 5
      local.get 8
      i32.lt_u
      if (result i32)  ;; label = @2
        local.get 3
        local.get 8
        i32.add
        local.get 5
        i32.sub
        local.set 0
        block  ;; label = @3
          block  ;; label = @4
            local.get 8
            local.get 5
            i32.sub
            local.tee 6
            i32.const 8
            i32.lt_u
            br_if 0 (;@4;)
            local.get 3
            i32.const 2
            i32.shl
            local.get 4
            i32.add
            local.tee 8
            local.get 5
            i32.const 2
            i32.shl
            local.get 2
            i32.add
            local.tee 9
            i32.sub
            i32.const 16
            i32.lt_u
            br_if 0 (;@4;)
            local.get 5
            local.get 6
            i32.const -4
            i32.and
            local.tee 1
            i32.add
            local.set 5
            local.get 1
            local.get 3
            i32.add
            local.set 3
            i32.const 0
            local.set 7
            loop  ;; label = @5
              local.get 8
              local.get 7
              i32.const 2
              i32.shl
              local.tee 10
              i32.add
              local.get 9
              local.get 10
              i32.add
              v128.load align=4
              v128.store align=4
              local.get 7
              i32.const 4
              i32.add
              local.tee 7
              local.get 1
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 1
            local.get 6
            i32.eq
            br_if 1 (;@3;)
          end
          loop  ;; label = @4
            local.get 4
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            local.get 2
            local.get 5
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.store
            local.get 5
            i32.const 1
            i32.add
            local.set 5
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            local.get 0
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 0
      else
        local.get 3
      end
      i32.const 2
      i32.shl
      i32.add
      i32.const 0
      i32.store
    end
    local.get 11
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 3461
  ;; Public source: png_inflate_read | third_party/externals/libpng/pngrutil.c | match: exact
  (func $fn_3461 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=220
    local.get 0
    i32.load offset=380
    i32.eq
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=240
      local.get 0
      local.get 3
      i32.store offset=236
      i32.const 4
      i32.const 2
      local.get 5
      select
      local.set 8
      local.get 0
      i32.const 224
      i32.add
      local.set 7
      i32.const 1024
      local.set 5
      block  ;; label = @2
        loop  ;; label = @3
          local.get 0
          i32.load offset=228
          if (result i32)  ;; label = @4
            i32.const 0
          else
            local.get 2
            local.get 2
            i32.load
            local.tee 3
            local.get 5
            local.get 3
            local.get 3
            local.get 5
            i32.gt_u
            select
            local.tee 5
            i32.sub
            i32.store
            local.get 5
            if  ;; label = @5
              local.get 0
              local.get 1
              local.get 5
              call $fn_452
              local.get 0
              local.get 1
              local.get 5
              call $fn_317
            end
            local.get 0
            local.get 5
            i32.store offset=228
            local.get 0
            local.get 1
            i32.store offset=224
            local.get 5
            i32.eqz
          end
          local.set 3
          local.get 0
          i32.load offset=240
          local.tee 6
          i32.eqz
          if  ;; label = @4
            local.get 4
            i32.load
            local.set 6
            local.get 4
            i32.const 0
            i32.store
            local.get 0
            local.get 6
            i32.store offset=240
          end
          local.get 2
          i32.load
          local.set 9
          local.get 0
          i32.load8_u offset=440
          i32.eqz
          local.get 3
          i32.or
          i32.eqz
          if  ;; label = @4
            local.get 7
            i32.load
            i32.load8_s
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 0
              i32.const 109412
              i32.store offset=248
              i32.const -3
              local.set 3
              br 3 (;@2;)
            end
            local.get 0
            i32.const 0
            i32.store8 offset=440
          end
          local.get 7
          i32.const 0
          local.get 8
          local.get 9
          select
          call $fn_1545
          local.tee 3
          if  ;; label = @4
            local.get 0
            i32.load offset=240
            local.set 6
            br 2 (;@2;)
          end
          local.get 4
          i32.load
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=240
          br_if 0 (;@3;)
        end
        i32.const 0
        local.set 6
        i32.const 0
        local.set 3
      end
      local.get 4
      local.get 4
      i32.load
      local.get 6
      i32.add
      i32.store
      local.get 0
      i32.const 0
      i32.store offset=240
      local.get 0
      i32.load offset=248
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 3
        i32.const 7
        i32.add
        local.tee 0
        i32.const 9
        i32.gt_u
        if (result i32)  ;; label = @3
          i32.const 62594
        else
          local.get 0
          i32.const 2
          i32.shl
          i32.const 923016
          i32.add
          i32.load
        end
        i32.store offset=248
      end
      return
    end
    local.get 0
    i32.const 65812
    i32.store offset=248)
  ;; Function 3462
  ;; Public source: (anonymous namespace)::subdivide_cubic_to(SkPathBuilder*, SkPoint const*, int) | src/core/SkPathBuilder.cpp | match: exact
  (func $fn_3462 (type 4) (param i32 i32 i32)
    (local i32 v128 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 2
      if  ;; label = @2
        local.get 1
        local.get 3
        call $fn_1870
        local.get 0
        local.get 3
        local.get 2
        i32.const 1
        i32.sub
        local.tee 1
        call $fn_3462
        local.get 0
        local.get 3
        i32.const 24
        i32.add
        local.get 1
        call $fn_3462
        br 1 (;@1;)
      end
      local.get 1
      v128.load offset=8 align=4
      local.set 4
      local.get 1
      i64.load offset=24 align=4
      local.set 5
      local.get 0
      call $fn_398
      local.get 0
      i32.const 256
      i32.add
      i32.const 3
      call $fn_470
      local.tee 1
      local.get 5
      i64.store offset=16 align=4
      local.get 1
      local.get 4
      v128.store align=4
      local.get 3
      i32.const 4
      i32.store8
      local.get 0
      i32.const 300
      i32.add
      local.get 3
      call $fn_333
      local.get 0
      local.get 0
      i32.load offset=396
      i32.const 8
      i32.or
      i32.store offset=396
    end
    local.get 3
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 3463
  ;; Public source: png_inflate_claim | third_party/externals/libpng/pngrutil.c | match: close
  (func $fn_3463 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 4
    global.set 0
    local.get 0
    i32.load offset=220
    local.tee 2
    if  ;; label = @1
      local.get 4
      local.get 2
      i32.const 24
      i32.shl
      local.get 2
      i32.const 65280
      i32.and
      i32.const 8
      i32.shl
      i32.or
      local.get 2
      i32.const 8
      i32.shr_u
      i32.const 65280
      i32.and
      local.get 2
      i32.const 24
      i32.shr_u
      i32.or
      i32.or
      i32.store
      local.get 4
      i32.const 64
      i32.const 4
      i32.const 50359
      call $fn_974
      drop
      local.get 0
      local.get 4
      call $fn_2076
      local.get 0
      i32.const 0
      i32.store offset=220
    end
    local.get 0
    i64.const 0
    i64.store offset=236 align=4
    local.get 0
    i64.const 0
    i64.store offset=224 align=4
    local.get 0
    local.get 0
    i32.load offset=664
    i32.const 12
    i32.and
    i32.const 12
    i32.ne
    local.tee 2
    i32.store8 offset=440
    i32.const 0
    i32.const 15
    local.get 2
    select
    local.set 5
    local.get 0
    i32.const 224
    i32.add
    local.set 2
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load8_u offset=212
          i32.const 2
          i32.and
          i32.eqz
          if  ;; label = @4
            block (result i32)  ;; label = @5
              i32.const -6
              i32.const 25189
              i32.load8_u
              i32.const 49
              i32.ne
              br_if 0 (;@5;)
              drop
              i32.const -2
              local.get 2
              i32.eqz
              br_if 0 (;@5;)
              drop
              local.get 2
              i32.const 0
              i32.store offset=24
              local.get 2
              i32.load offset=32
              local.tee 3
              i32.eqz
              if  ;; label = @6
                local.get 2
                i32.const 0
                i32.store offset=40
                local.get 2
                i32.const 1739
                local.tee 3
                i32.store offset=32
              end
              local.get 2
              i32.load offset=36
              i32.eqz
              if  ;; label = @6
                local.get 2
                i32.const 1740
                i32.store offset=36
              end
              i32.const -4
              local.get 2
              i32.load offset=40
              i32.const 1
              i32.const 9040
              local.get 3
              call_indirect (type 5)
              local.tee 3
              i32.eqz
              br_if 0 (;@5;)
              drop
              local.get 2
              local.get 3
              i32.store offset=28
              local.get 3
              i32.const 0
              i32.store offset=56
              local.get 3
              local.get 2
              i32.store
              local.get 3
              i32.const 1
              i32.store offset=28
              local.get 3
              i32.const 16180
              i32.store offset=4
              i32.const 0
              local.get 2
              local.get 5
              call $fn_5582
              local.tee 5
              i32.eqz
              br_if 0 (;@5;)
              drop
              local.get 2
              i32.load offset=40
              local.get 3
              local.get 2
              i32.load offset=36
              call_indirect (type 2)
              local.get 2
              i32.const 0
              i32.store offset=28
              local.get 5
            end
            local.tee 2
            br_if 2 (;@2;)
            local.get 0
            local.get 0
            i32.load offset=212
            i32.const 2
            i32.or
            i32.store offset=212
            br 1 (;@3;)
          end
          local.get 2
          local.get 5
          call $fn_5582
          local.tee 2
          br_if 1 (;@2;)
        end
        local.get 0
        local.get 1
        i32.store offset=220
        i32.const 0
        local.set 2
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=248
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 2
        i32.const 7
        i32.add
        local.tee 0
        i32.const 9
        i32.gt_u
        if (result i32)  ;; label = @3
          i32.const 62594
        else
          local.get 0
          i32.const 2
          i32.shl
          i32.const 923016
          i32.add
          i32.load
        end
        i32.store offset=248
      end
    end
    local.get 4
    i32.const -64
    i32.sub
    global.set 0
    local.get 2)
  ;; Function 3464
  ;; Public source: png_read_start_row | third_party/externals/libpng/pngrutil.c | match: close
  (func $fn_3464 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f64 f64 f64 v128 v128 v128)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 22
    global.set 0
    local.get 0
    local.tee 1
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 1
        block (result i32)  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.load offset=524
              local.tee 2
              br_if 0 (;@5;)
              local.get 1
              i32.load offset=528
              local.tee 2
              br_if 0 (;@5;)
              local.get 1
              i32.load offset=532
              local.tee 2
              br_if 0 (;@5;)
              local.get 1
              i32.load offset=520
              local.tee 0
              i32.eqz
              br_if 1 (;@4;)
              f64.const 0x1.2a05f2p+33 (;=1e+10;)
              local.get 0
              f64.convert_i32_s
              f64.div
              f64.const 0x1p-1 (;=0.5;)
              f64.add
              f64.floor
              local.tee 25
              i32.trunc_sat_f64_s
              i32.const 0
              local.get 25
              f64.const -0x1p+31 (;=-2.14748e+09;)
              f64.ge
              select
              i32.const 0
              local.get 25
              f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
              f64.le
              select
              local.set 2
            end
            local.get 2
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.load offset=520
                local.tee 0
                i32.const 0
                i32.gt_s
                if  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 2
                      f64.convert_i32_s
                      local.get 0
                      f64.convert_i32_s
                      f64.mul
                      f64.const 0x1.86ap+16 (;=100000;)
                      f64.div
                      f64.const 0x1p-1 (;=0.5;)
                      f64.add
                      f64.floor
                      local.tee 25
                      f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
                      f64.le
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 25
                      f64.const -0x1p+31 (;=-2.14748e+09;)
                      f64.ge
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 25
                      i32.trunc_sat_f64_s
                      local.set 6
                    end
                    local.get 22
                    local.get 6
                    i32.store offset=12
                    i32.const 1
                    local.set 6
                  end
                  local.get 6
                  br_if 1 (;@6;)
                  local.get 1
                  local.get 0
                  i32.store offset=520
                  local.get 1
                  local.get 2
                  i32.store offset=524
                  br 2 (;@5;)
                end
                f64.const 0x1.2a05f2p+33 (;=1e+10;)
                local.get 2
                f64.convert_i32_s
                f64.div
                f64.const 0x1p-1 (;=0.5;)
                f64.add
                f64.floor
                local.tee 25
                i32.trunc_sat_f64_s
                i32.const 0
                local.get 25
                f64.const -0x1p+31 (;=-2.14748e+09;)
                f64.ge
                select
                i32.const 0
                local.get 25
                f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
                f64.le
                select
                br 3 (;@3;)
              end
              local.get 22
              i32.load offset=12
              i32.const 105001
              i32.sub
              i32.const -10001
              i32.lt_u
              local.get 1
              local.get 0
              i32.store offset=520
              local.get 1
              local.get 2
              i32.store offset=524
              i32.eqz
              br_if 3 (;@2;)
            end
            local.get 1
            i32.load offset=216
            i32.const 8192
            i32.or
            br 3 (;@1;)
          end
          i32.const 100000
          local.set 2
          i32.const 100000
        end
        local.tee 0
        i32.store offset=520
        local.get 1
        local.get 2
        i32.store offset=524
      end
      local.get 1
      i32.load offset=216
      i32.const -8193
      i32.and
    end
    local.tee 2
    i32.store offset=216
    local.get 2
    i32.const 262272
    i32.and
    i32.const 262144
    i32.eq
    if  ;; label = @1
      local.get 1
      i32.const 0
      i32.store16 offset=424
      local.get 1
      local.get 2
      i32.const -41943425
      i32.and
      i32.store offset=216
      local.get 1
      local.get 1
      i32.load offset=212
      i32.const -8193
      i32.and
      i32.store offset=212
    end
    local.get 0
    i32.const 105001
    i32.sub
    i32.const -10001
    i32.lt_u
    local.get 1
    i32.load offset=216
    local.set 0
    i32.eqz
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.const -8388609
      i32.and
      local.tee 0
      i32.store offset=216
      local.get 1
      local.get 1
      i32.load offset=212
      i32.const -8193
      i32.and
      i32.store offset=212
    end
    local.get 0
    i32.const 6291456
    i32.and
    if  ;; label = @1
      i32.const 0
      local.set 2
      global.get 0
      i32.const 48
      i32.sub
      local.tee 6
      global.set 0
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load8_u offset=725
            br_if 0 (;@4;)
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.load offset=348
                local.tee 0
                i32.const 65536
                i32.and
                i32.eqz
                local.get 0
                i32.const 8388672
                i32.and
                i32.const 64
                i32.ne
                i32.and
                br_if 0 (;@6;)
                block (result i32)  ;; label = @7
                  block  ;; label = @8
                    local.get 1
                    i32.load offset=484
                    local.tee 10
                    i32.const 110000
                    i32.gt_u
                    br_if 0 (;@8;)
                    local.get 1
                    i32.load offset=488
                    local.tee 13
                    i32.const 0
                    i32.lt_s
                    br_if 0 (;@8;)
                    local.get 13
                    i32.const 110000
                    local.get 10
                    i32.sub
                    i32.gt_s
                    br_if 0 (;@8;)
                    local.get 1
                    i32.load offset=492
                    local.tee 0
                    i32.const 110000
                    i32.gt_u
                    br_if 0 (;@8;)
                    local.get 1
                    i32.load offset=496
                    local.tee 9
                    i32.const 0
                    i32.lt_s
                    br_if 0 (;@8;)
                    local.get 9
                    i32.const 110000
                    local.get 0
                    i32.sub
                    i32.gt_s
                    br_if 0 (;@8;)
                    local.get 1
                    i32.load offset=500
                    local.tee 11
                    i32.const 110000
                    i32.gt_u
                    br_if 0 (;@8;)
                    local.get 1
                    i32.load offset=504
                    local.tee 5
                    i32.const 0
                    i32.lt_s
                    br_if 0 (;@8;)
                    local.get 5
                    i32.const 110000
                    local.get 11
                    i32.sub
                    i32.gt_s
                    br_if 0 (;@8;)
                    local.get 1
                    i32.load offset=508
                    local.tee 14
                    i32.const 110000
                    i32.gt_u
                    br_if 0 (;@8;)
                    local.get 1
                    i32.load offset=512
                    local.tee 8
                    i32.const 5
                    i32.lt_s
                    br_if 0 (;@8;)
                    local.get 8
                    i32.const 110000
                    local.get 14
                    i32.sub
                    i32.gt_s
                    br_if 0 (;@8;)
                    local.get 13
                    local.get 5
                    i32.sub
                    local.set 17
                    local.get 0
                    local.get 11
                    i32.sub
                    local.set 16
                    block  ;; label = @9
                      local.get 0
                      local.get 11
                      i32.eq
                      local.tee 23
                      br_if 0 (;@9;)
                      local.get 5
                      local.get 13
                      i32.eq
                      br_if 0 (;@9;)
                      local.get 16
                      f64.convert_i32_s
                      local.get 17
                      f64.convert_i32_s
                      f64.mul
                      f64.const 0x1p-3 (;=0.125;)
                      f64.mul
                      f64.const 0x1p-1 (;=0.5;)
                      f64.add
                      f64.floor
                      local.tee 25
                      f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
                      f64.le
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 25
                      f64.const -0x1p+31 (;=-2.14748e+09;)
                      f64.ge
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 25
                      i32.trunc_sat_f64_s
                      local.set 2
                    end
                    local.get 10
                    local.get 11
                    i32.sub
                    local.set 18
                    local.get 9
                    local.get 5
                    i32.sub
                    local.set 19
                    block  ;; label = @9
                      local.get 10
                      local.get 11
                      i32.eq
                      local.tee 24
                      br_if 0 (;@9;)
                      local.get 5
                      local.get 9
                      i32.eq
                      br_if 0 (;@9;)
                      local.get 18
                      f64.convert_i32_s
                      local.get 19
                      f64.convert_i32_s
                      f64.mul
                      f64.const 0x1p-3 (;=0.125;)
                      f64.mul
                      f64.const 0x1p-1 (;=0.5;)
                      f64.add
                      f64.floor
                      local.tee 25
                      f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
                      f64.le
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 25
                      f64.const -0x1p+31 (;=-2.14748e+09;)
                      f64.ge
                      i32.eqz
                      br_if 1 (;@8;)
                      block  ;; label = @10
                        local.get 25
                        i32.trunc_sat_f64_s
                        local.tee 0
                        i32.const 0
                        i32.gt_s
                        if  ;; label = @11
                          local.get 0
                          i32.const 2147483647
                          i32.sub
                          local.get 2
                          i32.gt_s
                          br_if 3 (;@8;)
                          br 1 (;@10;)
                        end
                        local.get 0
                        i32.const 0
                        i32.ge_s
                        br_if 1 (;@9;)
                        local.get 0
                        i32.const 2147483647
                        i32.add
                        local.get 2
                        i32.lt_s
                        br_if 2 (;@8;)
                      end
                      local.get 2
                      local.get 0
                      i32.sub
                      local.set 2
                    end
                    local.get 8
                    local.get 5
                    i32.sub
                    local.set 20
                    i32.const 0
                    local.set 0
                    block  ;; label = @9
                      local.get 23
                      br_if 0 (;@9;)
                      local.get 5
                      local.get 8
                      i32.eq
                      br_if 0 (;@9;)
                      local.get 16
                      f64.convert_i32_s
                      local.get 20
                      f64.convert_i32_s
                      f64.mul
                      f64.const 0x1p-3 (;=0.125;)
                      f64.mul
                      f64.const 0x1p-1 (;=0.5;)
                      f64.add
                      f64.floor
                      local.tee 25
                      f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
                      f64.le
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 25
                      f64.const -0x1p+31 (;=-2.14748e+09;)
                      f64.ge
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 25
                      i32.trunc_sat_f64_s
                      local.set 0
                    end
                    local.get 14
                    local.get 11
                    i32.sub
                    local.set 16
                    block (result i32)  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 5
                          local.get 9
                          i32.eq
                          br_if 0 (;@11;)
                          local.get 11
                          local.get 14
                          i32.eq
                          br_if 0 (;@11;)
                          local.get 19
                          f64.convert_i32_s
                          local.get 16
                          f64.convert_i32_s
                          f64.mul
                          f64.const 0x1p-3 (;=0.125;)
                          f64.mul
                          f64.const 0x1p-1 (;=0.5;)
                          f64.add
                          f64.floor
                          local.tee 25
                          f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
                          f64.le
                          i32.eqz
                          br_if 3 (;@8;)
                          local.get 25
                          f64.const -0x1p+31 (;=-2.14748e+09;)
                          f64.ge
                          i32.eqz
                          br_if 3 (;@8;)
                          block  ;; label = @12
                            local.get 25
                            i32.trunc_sat_f64_s
                            local.tee 9
                            i32.const 0
                            i32.gt_s
                            if  ;; label = @13
                              local.get 9
                              i32.const 2147483647
                              i32.sub
                              local.get 0
                              i32.le_s
                              br_if 1 (;@12;)
                              br 3 (;@10;)
                            end
                            local.get 9
                            i32.const 0
                            i32.ge_s
                            br_if 1 (;@11;)
                            local.get 9
                            i32.const 2147483647
                            i32.add
                            local.get 0
                            i32.lt_s
                            br_if 2 (;@10;)
                          end
                          local.get 0
                          local.get 9
                          i32.sub
                          local.set 0
                        end
                        local.get 0
                        i32.eqz
                        br_if 2 (;@8;)
                        i32.const 1
                        br 1 (;@9;)
                      end
                      i32.const 50000
                      local.set 0
                      i32.const 0
                    end
                    local.get 2
                    if (result i32)  ;; label = @9
                      local.get 8
                      f64.convert_i32_u
                      local.get 2
                      f64.convert_i32_s
                      f64.mul
                      local.get 0
                      f64.convert_i32_s
                      f64.div
                      f64.const 0x1p-1 (;=0.5;)
                      f64.add
                      f64.floor
                      local.tee 25
                      f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
                      f64.le
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 25
                      f64.const -0x1p+31 (;=-2.14748e+09;)
                      f64.ge
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 25
                      i32.trunc_sat_f64_s
                    else
                      i32.const 0
                    end
                    local.tee 19
                    local.get 8
                    i32.gt_s
                    i32.and
                    i32.eqz
                    br_if 0 (;@8;)
                    i32.const 0
                    local.set 0
                    block  ;; label = @9
                      local.get 5
                      local.get 13
                      i32.eq
                      br_if 0 (;@9;)
                      local.get 11
                      local.get 14
                      i32.eq
                      br_if 0 (;@9;)
                      local.get 17
                      f64.convert_i32_s
                      local.get 16
                      f64.convert_i32_s
                      f64.mul
                      f64.const 0x1p-3 (;=0.125;)
                      f64.mul
                      f64.const 0x1p-1 (;=0.5;)
                      f64.add
                      f64.floor
                      local.tee 25
                      f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
                      f64.le
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 25
                      f64.const -0x1p+31 (;=-2.14748e+09;)
                      f64.ge
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 25
                      i32.trunc_sat_f64_s
                      local.set 0
                    end
                    block (result i32)  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 24
                          br_if 0 (;@11;)
                          local.get 5
                          local.get 8
                          i32.eq
                          br_if 0 (;@11;)
                          local.get 18
                          f64.convert_i32_s
                          local.get 20
                          f64.convert_i32_s
                          f64.mul
                          f64.const 0x1p-3 (;=0.125;)
                          f64.mul
                          f64.const 0x1p-1 (;=0.5;)
                          f64.add
                          f64.floor
                          local.tee 25
                          f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
                          f64.le
                          i32.eqz
                          br_if 3 (;@8;)
                          local.get 25
                          f64.const -0x1p+31 (;=-2.14748e+09;)
                          f64.ge
                          i32.eqz
                          br_if 3 (;@8;)
                          block  ;; label = @12
                            local.get 25
                            i32.trunc_sat_f64_s
                            local.tee 5
                            i32.const 0
                            i32.gt_s
                            if  ;; label = @13
                              local.get 5
                              i32.const 2147483647
                              i32.sub
                              local.get 0
                              i32.le_s
                              br_if 1 (;@12;)
                              br 3 (;@10;)
                            end
                            local.get 5
                            i32.const 0
                            i32.ge_s
                            br_if 1 (;@11;)
                            local.get 5
                            i32.const 2147483647
                            i32.add
                            local.get 0
                            i32.lt_s
                            br_if 2 (;@10;)
                          end
                          local.get 0
                          local.get 5
                          i32.sub
                          local.set 0
                        end
                        i32.const 1
                        local.get 0
                        br_if 1 (;@9;)
                        drop
                        br 2 (;@8;)
                      end
                      i32.const 50000
                      local.set 0
                      i32.const 0
                    end
                    local.get 8
                    local.get 2
                    if (result i32)  ;; label = @9
                      local.get 8
                      f64.convert_i32_u
                      local.get 2
                      f64.convert_i32_s
                      f64.mul
                      local.get 0
                      f64.convert_i32_s
                      f64.div
                      f64.const 0x1p-1 (;=0.5;)
                      f64.add
                      f64.floor
                      local.tee 25
                      f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
                      f64.le
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 25
                      f64.const -0x1p+31 (;=-2.14748e+09;)
                      f64.ge
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 25
                      i32.trunc_sat_f64_s
                    else
                      i32.const 0
                    end
                    local.tee 11
                    i32.lt_s
                    i32.and
                    i32.eqz
                    br_if 0 (;@8;)
                    i32.const 0
                    local.set 2
                    f64.const 0x1.2a05f2p+33 (;=1e+10;)
                    local.get 8
                    f64.convert_i32_u
                    f64.div
                    f64.const 0x1p-1 (;=0.5;)
                    f64.add
                    f64.floor
                    local.tee 25
                    i32.trunc_sat_f64_s
                    i32.const 0
                    local.get 25
                    f64.const -0x1p+31 (;=-2.14748e+09;)
                    f64.ge
                    select
                    i32.const 0
                    local.get 25
                    f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
                    f64.le
                    select
                    local.set 0
                    block  ;; label = @9
                      f64.const 0x1.2a05f2p+33 (;=1e+10;)
                      local.get 19
                      f64.convert_i32_u
                      local.tee 25
                      f64.div
                      f64.const 0x1p-1 (;=0.5;)
                      f64.add
                      f64.floor
                      local.tee 27
                      i32.trunc_sat_f64_s
                      i32.const 0
                      local.get 27
                      f64.const -0x1p+31 (;=-2.14748e+09;)
                      f64.ge
                      select
                      i32.const 0
                      local.get 27
                      f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
                      f64.le
                      select
                      local.tee 5
                      i32.const 0
                      i32.gt_s
                      if  ;; label = @10
                        i32.const 50000
                        local.get 0
                        local.get 5
                        i32.sub
                        local.get 5
                        i32.const 2147483647
                        i32.sub
                        local.get 0
                        i32.gt_s
                        local.tee 2
                        select
                        local.set 0
                        br 1 (;@9;)
                      end
                      local.get 5
                      i32.const 0
                      i32.ge_s
                      br_if 0 (;@9;)
                      i32.const 50000
                      local.get 0
                      local.get 5
                      i32.sub
                      local.get 5
                      i32.const 2147483647
                      i32.add
                      local.get 0
                      i32.lt_s
                      local.tee 2
                      select
                      local.set 0
                    end
                    block  ;; label = @9
                      block  ;; label = @10
                        f64.const 0x1.2a05f2p+33 (;=1e+10;)
                        local.get 11
                        f64.convert_i32_u
                        local.tee 27
                        f64.div
                        f64.const 0x1p-1 (;=0.5;)
                        f64.add
                        f64.floor
                        local.tee 26
                        i32.trunc_sat_f64_s
                        i32.const 0
                        local.get 26
                        f64.const -0x1p+31 (;=-2.14748e+09;)
                        f64.ge
                        select
                        i32.const 0
                        local.get 26
                        f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
                        f64.le
                        select
                        local.tee 5
                        i32.const 0
                        i32.gt_s
                        if  ;; label = @11
                          local.get 5
                          i32.const 2147483647
                          i32.sub
                          local.get 0
                          i32.gt_s
                          br_if 3 (;@8;)
                          br 1 (;@10;)
                        end
                        local.get 5
                        i32.const 0
                        i32.ge_s
                        br_if 1 (;@9;)
                        local.get 5
                        i32.const 2147483647
                        i32.add
                        local.get 0
                        i32.ge_s
                        br_if 0 (;@10;)
                        br 2 (;@8;)
                      end
                      local.get 0
                      local.get 5
                      i32.sub
                      local.set 0
                    end
                    local.get 2
                    local.get 0
                    i32.const 0
                    i32.le_s
                    i32.or
                    br_if 0 (;@8;)
                    local.get 6
                    local.get 10
                    if (result i32)  ;; label = @9
                      local.get 10
                      f64.convert_i32_u
                      f64.const 0x1.86ap+16 (;=100000;)
                      f64.mul
                      local.get 25
                      f64.div
                      f64.const 0x1p-1 (;=0.5;)
                      f64.add
                      f64.floor
                      local.tee 26
                      f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
                      f64.le
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 26
                      f64.const -0x1p+31 (;=-2.14748e+09;)
                      f64.ge
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 26
                      i32.trunc_sat_f64_s
                    else
                      i32.const 0
                    end
                    i32.store offset=12
                    local.get 6
                    local.get 1
                    i32.load offset=488
                    local.tee 2
                    if (result i32)  ;; label = @9
                      local.get 2
                      f64.convert_i32_s
                      f64.const 0x1.86ap+16 (;=100000;)
                      f64.mul
                      local.get 25
                      f64.div
                      f64.const 0x1p-1 (;=0.5;)
                      f64.add
                      f64.floor
                      local.tee 26
                      f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
                      f64.le
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 26
                      f64.const -0x1p+31 (;=-2.14748e+09;)
                      f64.ge
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 26
                      i32.trunc_sat_f64_s
                    else
                      i32.const 0
                    end
                    i32.store offset=16
                    local.get 6
                    local.get 1
                    i32.load offset=488
                    local.get 1
                    i32.load offset=484
                    i32.add
                    local.tee 2
                    i32.const 100000
                    i32.ne
                    if (result i32)  ;; label = @9
                      i32.const 100000
                      local.get 2
                      i32.sub
                      f64.convert_i32_s
                      f64.const 0x1.86ap+16 (;=100000;)
                      f64.mul
                      local.get 25
                      f64.div
                      f64.const 0x1p-1 (;=0.5;)
                      f64.add
                      f64.floor
                      local.tee 25
                      f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
                      f64.le
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 25
                      f64.const -0x1p+31 (;=-2.14748e+09;)
                      f64.ge
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 25
                      i32.trunc_sat_f64_s
                    else
                      i32.const 0
                    end
                    i32.store offset=20
                    local.get 6
                    local.get 1
                    i32.load offset=492
                    local.tee 2
                    if (result i32)  ;; label = @9
                      local.get 2
                      f64.convert_i32_s
                      f64.const 0x1.86ap+16 (;=100000;)
                      f64.mul
                      local.get 27
                      f64.div
                      f64.const 0x1p-1 (;=0.5;)
                      f64.add
                      f64.floor
                      local.tee 25
                      f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
                      f64.le
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 25
                      f64.const -0x1p+31 (;=-2.14748e+09;)
                      f64.ge
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 25
                      i32.trunc_sat_f64_s
                    else
                      i32.const 0
                    end
                    i32.store offset=24
                    local.get 6
                    local.get 1
                    i32.load offset=496
                    local.tee 2
                    if (result i32)  ;; label = @9
                      local.get 2
                      f64.convert_i32_s
                      f64.const 0x1.86ap+16 (;=100000;)
                      f64.mul
                      local.get 27
                      f64.div
                      f64.const 0x1p-1 (;=0.5;)
                      f64.add
                      f64.floor
                      local.tee 25
                      f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
                      f64.le
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 25
                      f64.const -0x1p+31 (;=-2.14748e+09;)
                      f64.ge
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 25
                      i32.trunc_sat_f64_s
                    else
                      i32.const 0
                    end
                    i32.store offset=28
                    local.get 6
                    local.get 1
                    i32.load offset=496
                    local.get 1
                    i32.load offset=492
                    i32.add
                    local.tee 2
                    i32.const 100000
                    i32.ne
                    if (result i32)  ;; label = @9
                      i32.const 100000
                      local.get 2
                      i32.sub
                      f64.convert_i32_s
                      f64.const 0x1.86ap+16 (;=100000;)
                      f64.mul
                      local.get 27
                      f64.div
                      f64.const 0x1p-1 (;=0.5;)
                      f64.add
                      f64.floor
                      local.tee 25
                      f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
                      f64.le
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 25
                      f64.const -0x1p+31 (;=-2.14748e+09;)
                      f64.ge
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 25
                      i32.trunc_sat_f64_s
                    else
                      i32.const 0
                    end
                    i32.store offset=32
                    local.get 6
                    local.get 1
                    i32.load offset=500
                    local.tee 2
                    if (result i32)  ;; label = @9
                      local.get 0
                      f64.convert_i32_u
                      local.get 2
                      f64.convert_i32_s
                      f64.mul
                      f64.const 0x1.86ap+16 (;=100000;)
                      f64.div
                      f64.const 0x1p-1 (;=0.5;)
                      f64.add
                      f64.floor
                      local.tee 25
                      f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
                      f64.le
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 25
                      f64.const -0x1p+31 (;=-2.14748e+09;)
                      f64.ge
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 25
                      i32.trunc_sat_f64_s
                    else
                      i32.const 0
                    end
                    i32.store offset=36
                    local.get 6
                    local.get 1
                    i32.load offset=504
                    local.tee 2
                    if (result i32)  ;; label = @9
                      local.get 0
                      f64.convert_i32_u
                      local.get 2
                      f64.convert_i32_s
                      f64.mul
                      f64.const 0x1.86ap+16 (;=100000;)
                      f64.div
                      f64.const 0x1p-1 (;=0.5;)
                      f64.add
                      f64.floor
                      local.tee 25
                      f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
                      f64.le
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 25
                      f64.const -0x1p+31 (;=-2.14748e+09;)
                      f64.ge
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 25
                      i32.trunc_sat_f64_s
                    else
                      i32.const 0
                    end
                    i32.store offset=40
                    local.get 6
                    local.get 1
                    i32.load offset=504
                    local.get 1
                    i32.load offset=500
                    i32.add
                    local.tee 2
                    i32.const 100000
                    i32.ne
                    if (result i32)  ;; label = @9
                      local.get 0
                      f64.convert_i32_u
                      i32.const 100000
                      local.get 2
                      i32.sub
                      f64.convert_i32_s
                      f64.mul
                      f64.const 0x1.86ap+16 (;=100000;)
                      f64.div
                      f64.const 0x1p-1 (;=0.5;)
                      f64.add
                      f64.floor
                      local.tee 25
                      f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
                      f64.le
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 25
                      f64.const -0x1p+31 (;=-2.14748e+09;)
                      f64.ge
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 25
                      i32.trunc_sat_f64_s
                    else
                      i32.const 0
                    end
                    i32.store offset=44
                    i32.const 0
                    br 1 (;@7;)
                  end
                  i32.const 1
                end
                br_if 0 (;@6;)
                local.get 6
                i32.load offset=16
                local.tee 0
                i32.const 0
                i32.lt_s
                br_if 2 (;@4;)
                local.get 6
                i32.load offset=40
                local.tee 2
                local.get 6
                i32.load offset=28
                local.tee 5
                local.get 0
                i32.add
                i32.add
                local.tee 8
                i32.const 0
                i32.le_s
                br_if 2 (;@4;)
                local.get 0
                if  ;; label = @7
                  local.get 0
                  f64.convert_i32_u
                  f64.const 0x1p+15 (;=32768;)
                  f64.mul
                  local.get 8
                  f64.convert_i32_u
                  f64.div
                  f64.const 0x1p-1 (;=0.5;)
                  f64.add
                  f64.floor
                  local.tee 25
                  f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
                  f64.le
                  i32.eqz
                  br_if 3 (;@4;)
                  local.get 25
                  f64.const -0x1p+31 (;=-2.14748e+09;)
                  f64.ge
                  i32.eqz
                  br_if 3 (;@4;)
                  local.get 25
                  i32.trunc_sat_f64_s
                  local.set 7
                end
                local.get 5
                i32.const 0
                i32.lt_s
                br_if 2 (;@4;)
                local.get 7
                i32.const 32768
                i32.gt_u
                br_if 2 (;@4;)
                i32.const 0
                local.set 0
                local.get 5
                if  ;; label = @7
                  local.get 5
                  f64.convert_i32_u
                  f64.const 0x1p+15 (;=32768;)
                  f64.mul
                  local.get 8
                  f64.convert_i32_u
                  f64.div
                  f64.const 0x1p-1 (;=0.5;)
                  f64.add
                  f64.floor
                  local.tee 25
                  f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
                  f64.le
                  i32.eqz
                  br_if 3 (;@4;)
                  local.get 25
                  f64.const -0x1p+31 (;=-2.14748e+09;)
                  f64.ge
                  i32.eqz
                  br_if 3 (;@4;)
                  local.get 25
                  i32.trunc_sat_f64_s
                  local.set 0
                end
                local.get 2
                i32.const 0
                i32.lt_s
                br_if 2 (;@4;)
                local.get 0
                i32.const 32768
                i32.gt_u
                br_if 2 (;@4;)
                block  ;; label = @7
                  local.get 2
                  i32.eqz
                  if  ;; label = @8
                    i32.const 0
                    local.set 2
                    br 1 (;@7;)
                  end
                  local.get 2
                  f64.convert_i32_u
                  f64.const 0x1p+15 (;=32768;)
                  f64.mul
                  local.get 8
                  f64.convert_i32_u
                  f64.div
                  f64.const 0x1p-1 (;=0.5;)
                  f64.add
                  f64.floor
                  local.tee 25
                  f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
                  f64.le
                  i32.eqz
                  br_if 3 (;@4;)
                  local.get 25
                  f64.const -0x1p+31 (;=-2.14748e+09;)
                  f64.ge
                  i32.eqz
                  br_if 3 (;@4;)
                  local.get 25
                  i32.trunc_sat_f64_s
                  local.tee 2
                  i32.const 32768
                  i32.gt_u
                  br_if 3 (;@4;)
                end
                local.get 0
                local.get 7
                i32.add
                local.get 2
                i32.add
                local.tee 5
                i32.const 32769
                i32.gt_u
                br_if 2 (;@4;)
                block  ;; label = @7
                  local.get 5
                  i32.const 32769
                  i32.eq
                  if (result i32)  ;; label = @8
                    i32.const -1
                  else
                    local.get 5
                    i32.const 32767
                    i32.gt_u
                    br_if 1 (;@7;)
                    i32.const 1
                  end
                  local.set 5
                  block  ;; label = @8
                    local.get 0
                    local.get 7
                    i32.lt_u
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 2
                    i32.lt_u
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 5
                    i32.add
                    local.set 0
                    br 1 (;@7;)
                  end
                  block  ;; label = @8
                    local.get 0
                    local.get 7
                    i32.gt_u
                    br_if 0 (;@8;)
                    local.get 2
                    local.get 7
                    i32.gt_u
                    br_if 0 (;@8;)
                    local.get 5
                    local.get 7
                    i32.add
                    local.set 7
                    br 1 (;@7;)
                  end
                  local.get 2
                  local.get 5
                  i32.add
                  local.set 2
                end
                local.get 0
                local.get 7
                i32.add
                local.get 2
                i32.add
                i32.const 32768
                i32.ne
                br_if 3 (;@3;)
                local.get 1
                local.get 7
                i32.store16 offset=726
                br 1 (;@5;)
              end
              local.get 1
              i32.const 6968
              i32.store16 offset=726
              i32.const 23434
              local.set 0
            end
            local.get 1
            local.get 0
            i32.store16 offset=728
          end
          local.get 6
          i32.const 48
          i32.add
          global.set 0
          br 1 (;@2;)
        end
        local.get 1
        i32.const 32811
        call $fn_284
        unreachable
      end
      local.get 1
      i32.load offset=216
      local.set 0
    end
    block  ;; label = @1
      local.get 0
      i32.const 256
      i32.and
      if  ;; label = @2
        local.get 1
        i32.load8_u offset=431
        i32.const 2
        i32.and
        br_if 1 (;@1;)
        local.get 1
        local.get 1
        i32.load offset=208
        i32.const 2048
        i32.or
        i32.store offset=208
        br 1 (;@1;)
      end
      local.get 0
      i32.const 16512
      i32.and
      i32.const 16512
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.load16_u offset=454
      local.tee 2
      local.get 1
      i32.load16_u offset=456
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      local.get 1
      i32.load16_u offset=458
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.store16 offset=460
      local.get 1
      local.get 1
      i32.load offset=208
      i32.const 2048
      i32.or
      i32.store offset=208
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load8_u offset=431
            local.tee 2
            i32.const 3
            i32.eq
            if  ;; label = @5
              local.get 1
              i32.load16_u offset=424
              local.tee 7
              i32.eqz
              br_if 1 (;@4;)
              local.get 1
              i32.load offset=572
              local.set 6
              i32.const 0
              local.set 2
              loop  ;; label = @6
                local.get 2
                local.get 6
                i32.add
                i32.load8_u
                local.tee 5
                i32.const 255
                i32.ne
                if  ;; label = @7
                  local.get 5
                  br_if 5 (;@2;)
                  i32.const 1
                  local.set 3
                end
                local.get 2
                i32.const 1
                i32.add
                local.tee 2
                local.get 7
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 1
              local.get 0
              i32.const -8388609
              i32.and
              local.tee 0
              i32.store offset=216
              local.get 1
              local.get 1
              i32.load offset=212
              i32.const -8193
              i32.and
              i32.store offset=212
              local.get 3
              br_if 3 (;@2;)
              br 2 (;@3;)
            end
            block  ;; label = @5
              local.get 2
              i32.const 4
              i32.and
              if  ;; label = @6
                local.get 0
                local.set 3
                br 1 (;@5;)
              end
              local.get 1
              local.get 0
              i32.const -8388609
              i32.and
              local.tee 3
              i32.store offset=216
              local.get 1
              local.get 1
              i32.load offset=212
              i32.const -8193
              i32.and
              i32.store offset=212
              local.get 1
              i32.load16_u offset=424
              br_if 0 (;@5;)
              local.get 1
              local.get 0
              i32.const -8388993
              i32.and
              local.tee 3
              i32.store offset=216
            end
            block  ;; label = @5
              local.get 2
              i32.const 2
              i32.and
              br_if 0 (;@5;)
              local.get 3
              i32.const 4352
              i32.and
              i32.const 4352
              i32.ne
              br_if 0 (;@5;)
              local.get 1
              i32.load16_u offset=584
              local.set 0
              local.get 1
              i32.load16_u offset=460
              local.set 2
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 1
                      i32.load8_u offset=432
                      i32.const 1
                      i32.sub
                      br_table 0 (;@9;) 1 (;@8;) 3 (;@6;) 2 (;@7;) 3 (;@6;)
                    end
                    local.get 0
                    i32.const 255
                    i32.mul
                    local.set 0
                    local.get 2
                    i32.const 255
                    i32.mul
                    local.set 2
                    br 2 (;@6;)
                  end
                  local.get 0
                  i32.const 85
                  i32.mul
                  local.set 0
                  local.get 2
                  i32.const 85
                  i32.mul
                  local.set 2
                  br 1 (;@6;)
                end
                local.get 0
                i32.const 17
                i32.mul
                local.set 0
                local.get 2
                i32.const 17
                i32.mul
                local.set 2
              end
              local.get 1
              local.get 2
              i32.store16 offset=456
              local.get 1
              local.get 2
              i32.store16 offset=458
              local.get 1
              local.get 2
              i32.store16 offset=454
              local.get 3
              i32.const 33554432
              i32.and
              br_if 0 (;@5;)
              local.get 1
              local.get 0
              i32.store16 offset=580
              local.get 1
              local.get 0
              i32.store16 offset=582
              local.get 1
              local.get 0
              i32.store16 offset=578
            end
            local.get 3
            local.set 0
            br 3 (;@1;)
          end
          local.get 1
          local.get 1
          i32.load offset=212
          i32.const -8193
          i32.and
          i32.store offset=212
        end
        local.get 1
        local.get 0
        i32.const -8388993
        i32.and
        local.tee 0
        i32.store offset=216
      end
      local.get 0
      i32.const 4352
      i32.and
      i32.const 4352
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load offset=412
      local.get 1
      i32.load8_u offset=452
      i32.const 3
      i32.mul
      i32.add
      local.tee 3
      i32.load8_u
      i32.store16 offset=454
      local.get 1
      local.get 3
      i32.load8_u offset=1
      i32.store16 offset=456
      local.get 1
      local.get 3
      i32.load8_u offset=2
      i32.store16 offset=458
      local.get 0
      i32.const 34078720
      i32.and
      i32.const 524288
      i32.ne
      br_if 0 (;@1;)
      local.get 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=572
      local.set 3
      i32.const 0
      local.set 2
      block  ;; label = @2
        local.get 7
        i32.const 16
        i32.ge_u
        if  ;; label = @3
          local.get 7
          i32.const 65520
          i32.and
          local.set 2
          i32.const 0
          local.set 0
          loop  ;; label = @4
            local.get 0
            local.get 3
            i32.add
            local.tee 6
            local.get 6
            v128.load align=1
            v128.not
            v128.store align=1
            local.get 0
            i32.const 16
            i32.add
            local.tee 0
            local.get 2
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 2
          local.get 7
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 2
          local.get 3
          i32.add
          local.tee 0
          local.get 0
          i32.load8_u
          i32.const -1
          i32.xor
          i32.store8
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 1
      i32.load offset=216
      local.set 0
    end
    block  ;; label = @1
      local.get 0
      i32.const 896
      i32.and
      i32.const 640
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.load8_u offset=432
      i32.const 16
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load16_u offset=454
      i32.const 255
      i32.mul
      i32.const 32895
      i32.add
      i32.const 16
      i32.shr_u
      i32.store16 offset=454
      local.get 1
      local.get 1
      i32.load16_u offset=456
      i32.const 255
      i32.mul
      i32.const 32895
      i32.add
      i32.const 16
      i32.shr_u
      i32.store16 offset=456
      local.get 1
      local.get 1
      i32.load16_u offset=458
      i32.const 255
      i32.mul
      i32.const 32895
      i32.add
      i32.const 16
      i32.shr_u
      i32.store16 offset=458
      local.get 1
      local.get 1
      i32.load16_u offset=460
      i32.const 255
      i32.mul
      i32.const 32895
      i32.add
      i32.const 16
      i32.shr_u
      i32.store16 offset=460
    end
    block  ;; label = @1
      local.get 0
      i32.const 67109888
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 384
      i32.and
      i32.const 128
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.load8_u offset=432
      i32.const 16
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load16_u offset=454
      i32.const 257
      i32.mul
      i32.store16 offset=454
      local.get 1
      local.get 1
      i32.load16_u offset=456
      i32.const 257
      i32.mul
      i32.store16 offset=456
      local.get 1
      local.get 1
      i32.load16_u offset=458
      i32.const 257
      i32.mul
      i32.store16 offset=458
      local.get 1
      local.get 1
      i32.load16_u offset=460
      i32.const 257
      i32.mul
      i32.store16 offset=460
    end
    local.get 1
    local.get 1
    i64.load offset=452 align=2
    i64.store offset=462 align=2
    local.get 1
    local.get 1
    i32.load16_u offset=460
    i32.store16 offset=470
    block  ;; label = @1
      local.get 1
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.const 8192
          i32.and
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 0
            i32.const 6291456
            i32.and
            if (result i32)  ;; label = @5
              local.get 1
              i32.load offset=524
              i32.const 105001
              i32.sub
              i32.const -10001
              i32.lt_u
              br_if 2 (;@3;)
              local.get 1
              i32.load offset=520
              i32.const 105001
              i32.sub
              i32.const -10001
              i32.lt_u
              br_if 2 (;@3;)
              local.get 1
              i32.load offset=216
            else
              local.get 0
            end
            i32.const 128
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=524
            i32.const 105001
            i32.sub
            i32.const -10001
            i32.lt_u
            br_if 1 (;@3;)
            local.get 1
            i32.load offset=520
            i32.const 105001
            i32.sub
            i32.const -10001
            i32.lt_u
            br_if 1 (;@3;)
            local.get 1
            i32.load8_u offset=444
            i32.const 3
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=448
            i32.const 105001
            i32.sub
            i32.const -10001
            i32.lt_u
            br_if 1 (;@3;)
          end
          local.get 1
          i32.load offset=216
          local.tee 3
          i32.const 8388608
          i32.and
          if  ;; label = @4
            local.get 1
            i32.load offset=520
            i32.const 105001
            i32.sub
            i32.const -10001
            i32.lt_u
            br_if 1 (;@3;)
          end
          local.get 3
          i32.const 128
          i32.and
          i32.eqz
          br_if 2 (;@1;)
          local.get 1
          i32.load8_u offset=431
          i32.const 3
          i32.ne
          br_if 2 (;@1;)
          local.get 1
          i32.load16_u offset=424
          local.tee 12
          if (result i32)  ;; label = @4
            local.get 1
            i32.load8_u offset=458
            local.set 4
            local.get 1
            i32.load8_u offset=456
            local.set 7
            local.get 1
            i32.load8_u offset=454
            local.set 6
            local.get 1
            i32.load offset=412
            local.set 5
            i32.const 0
            local.set 2
            loop  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.load offset=572
                local.get 2
                i32.add
                local.tee 8
                i32.load8_u
                local.tee 3
                i32.const 255
                i32.eq
                br_if 0 (;@6;)
                local.get 3
                i32.eqz
                if  ;; label = @7
                  local.get 5
                  local.get 2
                  i32.const 3
                  i32.mul
                  i32.add
                  local.tee 0
                  local.get 4
                  i32.store8 offset=2
                  local.get 0
                  local.get 7
                  i32.store8 offset=1
                  local.get 0
                  local.get 6
                  i32.store8
                  br 1 (;@6;)
                end
                local.get 5
                local.get 2
                i32.const 3
                i32.mul
                i32.add
                local.tee 0
                local.get 6
                local.get 3
                i32.const 255
                i32.xor
                i32.mul
                local.get 0
                i32.load8_u
                local.get 3
                i32.mul
                i32.add
                i32.const 128
                i32.add
                local.tee 3
                i32.const 65280
                i32.and
                i32.const 8
                i32.shr_u
                local.get 3
                i32.add
                i32.const 8
                i32.shr_u
                i32.store8
                local.get 0
                local.get 7
                local.get 8
                i32.load8_u
                local.tee 3
                i32.const 255
                i32.xor
                i32.mul
                local.get 3
                local.get 0
                i32.load8_u offset=1
                i32.mul
                i32.add
                i32.const 128
                i32.add
                local.tee 3
                i32.const 65280
                i32.and
                i32.const 8
                i32.shr_u
                local.get 3
                i32.add
                i32.const 8
                i32.shr_u
                i32.store8 offset=1
                local.get 0
                local.get 4
                local.get 8
                i32.load8_u
                local.tee 3
                i32.const 255
                i32.xor
                i32.mul
                local.get 3
                local.get 0
                i32.load8_u offset=2
                i32.mul
                i32.add
                i32.const 128
                i32.add
                local.tee 0
                i32.const 65280
                i32.and
                i32.const 8
                i32.shr_u
                local.get 0
                i32.add
                i32.const 8
                i32.shr_u
                i32.store8 offset=2
              end
              local.get 2
              i32.const 1
              i32.add
              local.tee 2
              local.get 12
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 1
            i32.load offset=216
          else
            local.get 3
          end
          i32.const -129
          i32.and
          br 1 (;@2;)
        end
        local.get 1
        i32.load8_u offset=432
        local.set 2
        block  ;; label = @3
          local.get 1
          i32.load offset=536
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.load offset=540
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 1
          i32.const 30355
          call $via_image_encode_to_bytes_321
          local.get 1
          call $fn_5578
        end
        f64.const 0x1.2a05f2p+33 (;=1e+10;)
        local.get 1
        i32.load offset=524
        local.tee 3
        f64.convert_i32_s
        local.tee 27
        f64.div
        f64.const 0x1p-1 (;=0.5;)
        f64.add
        f64.floor
        local.tee 25
        i32.trunc_sat_f64_s
        i32.const 0
        local.get 25
        f64.const -0x1p+31 (;=-2.14748e+09;)
        f64.ge
        select
        local.get 25
        f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
        f64.le
        local.set 5
        block (result i32)  ;; label = @3
          local.get 1
          i32.load offset=520
          local.tee 0
          i32.const 0
          i32.le_s
          if  ;; label = @4
            local.get 3
            local.set 0
            i32.const 100000
            br 1 (;@3;)
          end
          f64.const 0x1.2a05f2p+33 (;=1e+10;)
          local.get 0
          f64.convert_i32_u
          local.tee 26
          f64.div
          f64.const 0x1p-1 (;=0.5;)
          f64.add
          f64.floor
          local.tee 25
          i32.trunc_sat_f64_s
          i32.const 0
          local.get 25
          f64.const -0x1p+31 (;=-2.14748e+09;)
          f64.ge
          select
          i32.const 0
          local.get 25
          f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
          f64.le
          select
          local.set 0
          block  ;; label = @4
            local.get 3
            i32.eqz
            br_if 0 (;@4;)
            f64.const 0x1.c6bf52634p+49 (;=1e+15;)
            local.get 26
            f64.div
            local.get 27
            f64.div
            f64.const 0x1p-1 (;=0.5;)
            f64.add
            f64.floor
            local.tee 25
            f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
            f64.le
            i32.eqz
            br_if 0 (;@4;)
            local.get 25
            f64.const -0x1p+31 (;=-2.14748e+09;)
            f64.ge
            i32.eqz
            br_if 0 (;@4;)
            local.get 25
            i32.trunc_sat_f64_s
            br 1 (;@3;)
          end
          i32.const 0
        end
        local.set 6
        i32.const 0
        local.get 5
        select
        local.set 5
        block  ;; label = @3
          local.get 2
          i32.const 8
          i32.le_u
          if  ;; label = @4
            local.get 1
            local.get 1
            i32.const 256
            call $fn_693
            local.tee 3
            i32.store offset=536
            block  ;; label = @5
              local.get 6
              i32.const 95000
              i32.sub
              i32.const 10000
              i32.le_u
              if  ;; label = @6
                local.get 3
                v128.const i32x4 0xf3f2f1f0 0xf7f6f5f4 0xfbfaf9f8 0xfffefdfc
                v128.store offset=240 align=1
                local.get 3
                v128.const i32x4 0xe3e2e1e0 0xe7e6e5e4 0xebeae9e8 0xefeeedec
                v128.store offset=224 align=1
                local.get 3
                v128.const i32x4 0xd3d2d1d0 0xd7d6d5d4 0xdbdad9d8 0xdfdedddc
                v128.store offset=208 align=1
                local.get 3
                v128.const i32x4 0xc3c2c1c0 0xc7c6c5c4 0xcbcac9c8 0xcfcecdcc
                v128.store offset=192 align=1
                local.get 3
                v128.const i32x4 0xb3b2b1b0 0xb7b6b5b4 0xbbbab9b8 0xbfbebdbc
                v128.store offset=176 align=1
                local.get 3
                v128.const i32x4 0xa3a2a1a0 0xa7a6a5a4 0xabaaa9a8 0xafaeadac
                v128.store offset=160 align=1
                local.get 3
                v128.const i32x4 0x93929190 0x97969594 0x9b9a9998 0x9f9e9d9c
                v128.store offset=144 align=1
                local.get 3
                v128.const i32x4 0x83828180 0x87868584 0x8b8a8988 0x8f8e8d8c
                v128.store offset=128 align=1
                local.get 3
                v128.const i32x4 0x73727170 0x77767574 0x7b7a7978 0x7f7e7d7c
                v128.store offset=112 align=1
                local.get 3
                v128.const i32x4 0x63626160 0x67666564 0x6b6a6968 0x6f6e6d6c
                v128.store offset=96 align=1
                local.get 3
                v128.const i32x4 0x53525150 0x57565554 0x5b5a5958 0x5f5e5d5c
                v128.store offset=80 align=1
                local.get 3
                v128.const i32x4 0x43424140 0x47464544 0x4b4a4948 0x4f4e4d4c
                v128.store offset=64 align=1
                local.get 3
                v128.const i32x4 0x33323130 0x37363534 0x3b3a3938 0x3f3e3d3c
                v128.store offset=48 align=1
                local.get 3
                v128.const i32x4 0x23222120 0x27262524 0x2b2a2928 0x2f2e2d2c
                v128.store offset=32 align=1
                local.get 3
                v128.const i32x4 0x13121110 0x17161514 0x1b1a1918 0x1f1e1d1c
                v128.store offset=16 align=1
                local.get 3
                v128.const i32x4 0x03020100 0x07060504 0x0b0a0908 0x0f0e0d0c
                v128.store align=1
                br 1 (;@5;)
              end
              local.get 6
              f64.convert_i32_s
              f64.const 0x1.4f8b588e368f1p-17 (;=1e-05;)
              f64.mul
              local.set 25
              loop  ;; label = @6
                local.get 3
                local.get 4
                i32.add
                block (result i32)  ;; label = @7
                  local.get 4
                  i32.const 1
                  i32.sub
                  i32.const 253
                  i32.le_u
                  if  ;; label = @8
                    local.get 4
                    f64.convert_i32_u
                    f64.const 0x1.fep+7 (;=255;)
                    f64.div
                    local.get 25
                    call $via_image_encode_to_bytes_334
                    f64.const 0x1.fep+7 (;=255;)
                    f64.mul
                    f64.const 0x1p-1 (;=0.5;)
                    f64.add
                    f64.floor
                    i32.trunc_sat_f64_u
                    br 1 (;@7;)
                  end
                  local.get 4
                end
                i32.store8
                local.get 4
                i32.const 1
                i32.add
                local.tee 4
                i32.const 256
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 1
            i32.load offset=216
            i32.const 6291584
            i32.and
            i32.eqz
            br_if 1 (;@3;)
            local.get 1
            local.get 1
            i32.const 256
            call $fn_693
            local.tee 3
            i32.store offset=548
            block  ;; label = @5
              local.get 5
              i32.const 95000
              i32.sub
              i32.const 10000
              i32.le_u
              if  ;; label = @6
                local.get 3
                v128.const i32x4 0xf3f2f1f0 0xf7f6f5f4 0xfbfaf9f8 0xfffefdfc
                v128.store offset=240 align=1
                local.get 3
                v128.const i32x4 0xe3e2e1e0 0xe7e6e5e4 0xebeae9e8 0xefeeedec
                v128.store offset=224 align=1
                local.get 3
                v128.const i32x4 0xd3d2d1d0 0xd7d6d5d4 0xdbdad9d8 0xdfdedddc
                v128.store offset=208 align=1
                local.get 3
                v128.const i32x4 0xc3c2c1c0 0xc7c6c5c4 0xcbcac9c8 0xcfcecdcc
                v128.store offset=192 align=1
                local.get 3
                v128.const i32x4 0xb3b2b1b0 0xb7b6b5b4 0xbbbab9b8 0xbfbebdbc
                v128.store offset=176 align=1
                local.get 3
                v128.const i32x4 0xa3a2a1a0 0xa7a6a5a4 0xabaaa9a8 0xafaeadac
                v128.store offset=160 align=1
                local.get 3
                v128.const i32x4 0x93929190 0x97969594 0x9b9a9998 0x9f9e9d9c
                v128.store offset=144 align=1
                local.get 3
                v128.const i32x4 0x83828180 0x87868584 0x8b8a8988 0x8f8e8d8c
                v128.store offset=128 align=1
                local.get 3
                v128.const i32x4 0x73727170 0x77767574 0x7b7a7978 0x7f7e7d7c
                v128.store offset=112 align=1
                local.get 3
                v128.const i32x4 0x63626160 0x67666564 0x6b6a6968 0x6f6e6d6c
                v128.store offset=96 align=1
                local.get 3
                v128.const i32x4 0x53525150 0x57565554 0x5b5a5958 0x5f5e5d5c
                v128.store offset=80 align=1
                local.get 3
                v128.const i32x4 0x43424140 0x47464544 0x4b4a4948 0x4f4e4d4c
                v128.store offset=64 align=1
                local.get 3
                v128.const i32x4 0x33323130 0x37363534 0x3b3a3938 0x3f3e3d3c
                v128.store offset=48 align=1
                local.get 3
                v128.const i32x4 0x23222120 0x27262524 0x2b2a2928 0x2f2e2d2c
                v128.store offset=32 align=1
                local.get 3
                v128.const i32x4 0x13121110 0x17161514 0x1b1a1918 0x1f1e1d1c
                v128.store offset=16 align=1
                local.get 3
                v128.const i32x4 0x03020100 0x07060504 0x0b0a0908 0x0f0e0d0c
                v128.store align=1
                br 1 (;@5;)
              end
              local.get 5
              f64.convert_i32_s
              f64.const 0x1.4f8b588e368f1p-17 (;=1e-05;)
              f64.mul
              local.set 25
              i32.const 0
              local.set 4
              loop  ;; label = @6
                local.get 3
                local.get 4
                i32.add
                block (result i32)  ;; label = @7
                  local.get 4
                  i32.const 1
                  i32.sub
                  i32.const 253
                  i32.le_u
                  if  ;; label = @8
                    local.get 4
                    f64.convert_i32_u
                    f64.const 0x1.fep+7 (;=255;)
                    f64.div
                    local.get 25
                    call $via_image_encode_to_bytes_334
                    f64.const 0x1.fep+7 (;=255;)
                    f64.mul
                    f64.const 0x1p-1 (;=0.5;)
                    f64.add
                    f64.floor
                    i32.trunc_sat_f64_u
                    br 1 (;@7;)
                  end
                  local.get 4
                end
                i32.store8
                local.get 4
                i32.const 1
                i32.add
                local.tee 4
                i32.const 256
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 1
            local.get 1
            i32.const 256
            call $fn_693
            local.tee 3
            i32.store offset=544
            local.get 0
            i32.const 95000
            i32.sub
            i32.const 10000
            i32.le_u
            if  ;; label = @5
              local.get 3
              v128.const i32x4 0xf3f2f1f0 0xf7f6f5f4 0xfbfaf9f8 0xfffefdfc
              v128.store offset=240 align=1
              local.get 3
              v128.const i32x4 0xe3e2e1e0 0xe7e6e5e4 0xebeae9e8 0xefeeedec
              v128.store offset=224 align=1
              local.get 3
              v128.const i32x4 0xd3d2d1d0 0xd7d6d5d4 0xdbdad9d8 0xdfdedddc
              v128.store offset=208 align=1
              local.get 3
              v128.const i32x4 0xc3c2c1c0 0xc7c6c5c4 0xcbcac9c8 0xcfcecdcc
              v128.store offset=192 align=1
              local.get 3
              v128.const i32x4 0xb3b2b1b0 0xb7b6b5b4 0xbbbab9b8 0xbfbebdbc
              v128.store offset=176 align=1
              local.get 3
              v128.const i32x4 0xa3a2a1a0 0xa7a6a5a4 0xabaaa9a8 0xafaeadac
              v128.store offset=160 align=1
              local.get 3
              v128.const i32x4 0x93929190 0x97969594 0x9b9a9998 0x9f9e9d9c
              v128.store offset=144 align=1
              local.get 3
              v128.const i32x4 0x83828180 0x87868584 0x8b8a8988 0x8f8e8d8c
              v128.store offset=128 align=1
              local.get 3
              v128.const i32x4 0x73727170 0x77767574 0x7b7a7978 0x7f7e7d7c
              v128.store offset=112 align=1
              local.get 3
              v128.const i32x4 0x63626160 0x67666564 0x6b6a6968 0x6f6e6d6c
              v128.store offset=96 align=1
              local.get 3
              v128.const i32x4 0x53525150 0x57565554 0x5b5a5958 0x5f5e5d5c
              v128.store offset=80 align=1
              local.get 3
              v128.const i32x4 0x43424140 0x47464544 0x4b4a4948 0x4f4e4d4c
              v128.store offset=64 align=1
              local.get 3
              v128.const i32x4 0x33323130 0x37363534 0x3b3a3938 0x3f3e3d3c
              v128.store offset=48 align=1
              local.get 3
              v128.const i32x4 0x23222120 0x27262524 0x2b2a2928 0x2f2e2d2c
              v128.store offset=32 align=1
              local.get 3
              v128.const i32x4 0x13121110 0x17161514 0x1b1a1918 0x1f1e1d1c
              v128.store offset=16 align=1
              local.get 3
              v128.const i32x4 0x03020100 0x07060504 0x0b0a0908 0x0f0e0d0c
              v128.store align=1
              br 2 (;@3;)
            end
            local.get 0
            f64.convert_i32_s
            f64.const 0x1.4f8b588e368f1p-17 (;=1e-05;)
            f64.mul
            local.set 25
            i32.const 0
            local.set 4
            loop  ;; label = @5
              local.get 3
              local.get 4
              i32.add
              block (result i32)  ;; label = @6
                local.get 4
                i32.const 1
                i32.sub
                i32.const 253
                i32.le_u
                if  ;; label = @7
                  local.get 4
                  f64.convert_i32_u
                  f64.const 0x1.fep+7 (;=255;)
                  f64.div
                  local.get 25
                  call $via_image_encode_to_bytes_334
                  f64.const 0x1.fep+7 (;=255;)
                  f64.mul
                  f64.const 0x1p-1 (;=0.5;)
                  f64.add
                  f64.floor
                  i32.trunc_sat_f64_u
                  br 1 (;@6;)
                end
                local.get 4
              end
              i32.store8
              local.get 4
              i32.const 1
              i32.add
              local.tee 4
              i32.const 256
              i32.ne
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          local.get 1
          i32.const 8
          i32.const 5
          i32.const 16
          block (result i32)  ;; label = @4
            local.get 1
            i32.load8_u offset=431
            i32.const 2
            i32.and
            if  ;; label = @5
              local.get 1
              i32.load8_u offset=562
              local.tee 3
              local.get 1
              i32.load8_u offset=561
              local.tee 2
              local.get 1
              i32.load8_u offset=560
              local.tee 7
              local.get 2
              local.get 7
              i32.gt_u
              select
              local.tee 2
              local.get 2
              local.get 3
              i32.lt_u
              select
              br 1 (;@4;)
            end
            local.get 1
            i32.load8_u offset=563
          end
          local.tee 3
          i32.sub
          i32.const 0
          local.get 3
          i32.const 1
          i32.sub
          i32.const 255
          i32.and
          i32.const 15
          i32.lt_u
          select
          local.tee 3
          i32.const 255
          i32.and
          local.tee 2
          local.get 2
          i32.const 5
          i32.le_u
          select
          local.get 3
          local.get 1
          i32.load offset=216
          i32.const 67109888
          i32.and
          local.tee 3
          select
          i32.const 255
          i32.and
          local.tee 2
          local.get 2
          i32.const 8
          i32.ge_u
          select
          local.tee 2
          i32.store offset=516
          block  ;; label = @4
            local.get 3
            if  ;; label = @5
              local.get 1
              local.get 1
              i32.const 4
              i32.const 8
              local.get 2
              i32.sub
              local.tee 7
              i32.shl
              call $fn_1783
              local.tee 3
              i32.store offset=540
              f64.const 0x1.2a05f2p+33 (;=1e+10;)
              local.get 6
              f64.convert_i32_s
              f64.div
              f64.const 0x1p-1 (;=0.5;)
              f64.add
              f64.floor
              local.tee 25
              f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
              f64.le
              local.get 25
              f64.const -0x1p+31 (;=-2.14748e+09;)
              f64.ge
              i32.and
              local.set 6
              loop  ;; label = @6
                local.get 3
                local.get 4
                i32.const 2
                i32.shl
                i32.add
                local.get 1
                i32.const 512
                call $fn_693
                i32.store
                local.get 4
                i32.const 1
                i32.add
                local.tee 4
                local.get 7
                i32.shr_u
                i32.eqz
                br_if 0 (;@6;)
              end
              local.get 25
              i32.trunc_sat_f64_s
              f64.convert_i32_s
              f64.const 0x1.4f8b588e368f1p-17 (;=1e-05;)
              f64.mul
              f64.const 0x0p+0 (;=0;)
              local.get 6
              select
              local.set 25
              i32.const 16
              local.get 2
              i32.sub
              local.set 14
              i32.const 255
              local.get 2
              i32.shr_u
              local.tee 11
              i32x4.splat
              local.set 30
              i32.const 0
              local.set 4
              loop  ;; label = @6
                local.get 12
                i32.const 257
                i32.mul
                local.tee 6
                i32.const 65535
                i32.and
                i32.const 128
                i32.add
                f64.convert_i32_u
                f64.const 0x1.fffep+15 (;=65535;)
                f64.div
                local.get 25
                call $via_image_encode_to_bytes_334
                f64.const 0x1.fffep+15 (;=65535;)
                f64.mul
                f64.const 0x1p-1 (;=0.5;)
                f64.add
                f64.floor
                i32.trunc_sat_f64_u
                i32.const 65535
                i32.and
                local.tee 8
                local.get 14
                i32.shl
                local.get 8
                i32.sub
                i32.const 32768
                i32.add
                i32.const 65535
                i32.div_u
                local.tee 8
                local.get 4
                i32.ge_u
                if  ;; label = @7
                  block  ;; label = @8
                    local.get 8
                    local.get 4
                    i32.sub
                    i32.const 1
                    i32.add
                    local.tee 10
                    i32.const 4
                    i32.ge_u
                    if  ;; label = @9
                      local.get 4
                      i32x4.splat
                      v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
                      i32x4.add
                      local.set 28
                      local.get 4
                      local.get 10
                      i32.const 262140
                      i32.and
                      local.tee 13
                      i32.add
                      local.set 4
                      i32.const 0
                      local.set 9
                      loop  ;; label = @10
                        local.get 3
                        local.get 28
                        local.get 30
                        v128.and
                        local.tee 29
                        i32x4.extract_lane 3
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.load
                        local.get 3
                        local.get 29
                        i32x4.extract_lane 2
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.load
                        local.get 3
                        local.get 29
                        i32x4.extract_lane 1
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.load
                        local.get 3
                        local.get 29
                        i32x4.extract_lane 0
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.load
                        local.get 28
                        local.get 7
                        i32x4.shr_u
                        local.tee 29
                        i32x4.extract_lane 0
                        i32.const 1
                        i32.shl
                        i32.add
                        local.get 6
                        i32.store16
                        local.get 29
                        i32x4.extract_lane 1
                        i32.const 1
                        i32.shl
                        i32.add
                        local.get 6
                        i32.store16
                        local.get 29
                        i32x4.extract_lane 2
                        i32.const 1
                        i32.shl
                        i32.add
                        local.get 6
                        i32.store16
                        local.get 29
                        i32x4.extract_lane 3
                        i32.const 1
                        i32.shl
                        i32.add
                        local.get 6
                        i32.store16
                        local.get 28
                        v128.const i32x4 0x00000004 0x00000004 0x00000004 0x00000004
                        i32x4.add
                        local.set 28
                        local.get 9
                        i32.const 4
                        i32.add
                        local.tee 9
                        local.get 13
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      local.get 10
                      local.get 13
                      i32.eq
                      br_if 1 (;@8;)
                    end
                    loop  ;; label = @9
                      local.get 3
                      local.get 4
                      local.get 11
                      i32.and
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      local.get 4
                      local.get 7
                      i32.shr_u
                      i32.const 1
                      i32.shl
                      i32.add
                      local.get 6
                      i32.store16
                      local.get 4
                      local.get 8
                      i32.ne
                      local.get 4
                      i32.const 1
                      i32.add
                      local.set 4
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 8
                  i32.const 1
                  i32.add
                  local.set 4
                end
                local.get 12
                i32.const 1
                i32.add
                local.tee 12
                i32.const 255
                i32.ne
                br_if 0 (;@6;)
              end
              i32.const 256
              local.get 7
              i32.shl
              local.tee 6
              local.get 4
              i32.le_u
              br_if 1 (;@4;)
              local.get 6
              local.get 4
              i32.sub
              local.tee 8
              i32.const 4
              i32.ge_u
              if  ;; label = @6
                local.get 4
                i32x4.splat
                v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
                i32x4.add
                local.set 28
                local.get 4
                local.get 8
                i32.const 16777212
                i32.and
                local.tee 12
                i32.add
                local.set 4
                i32.const 0
                local.set 10
                loop  ;; label = @7
                  local.get 3
                  local.get 28
                  local.get 30
                  v128.and
                  local.tee 29
                  i32x4.extract_lane 3
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.get 3
                  local.get 29
                  i32x4.extract_lane 2
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.get 3
                  local.get 29
                  i32x4.extract_lane 1
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.get 3
                  local.get 29
                  i32x4.extract_lane 0
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.get 28
                  local.get 7
                  i32x4.shr_u
                  local.tee 29
                  i32x4.extract_lane 0
                  i32.const 1
                  i32.shl
                  i32.add
                  i32.const 65535
                  i32.store16
                  local.get 29
                  i32x4.extract_lane 1
                  i32.const 1
                  i32.shl
                  i32.add
                  i32.const 65535
                  i32.store16
                  local.get 29
                  i32x4.extract_lane 2
                  i32.const 1
                  i32.shl
                  i32.add
                  i32.const 65535
                  i32.store16
                  local.get 29
                  i32x4.extract_lane 3
                  i32.const 1
                  i32.shl
                  i32.add
                  i32.const 65535
                  i32.store16
                  local.get 28
                  v128.const i32x4 0x00000004 0x00000004 0x00000004 0x00000004
                  i32x4.add
                  local.set 28
                  local.get 10
                  i32.const 4
                  i32.add
                  local.tee 10
                  local.get 12
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 8
                local.get 12
                i32.eq
                br_if 2 (;@4;)
              end
              loop  ;; label = @6
                local.get 3
                local.get 4
                local.get 11
                i32.and
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.get 4
                local.get 7
                i32.shr_u
                i32.const 1
                i32.shl
                i32.add
                i32.const 65535
                i32.store16
                local.get 4
                i32.const 1
                i32.add
                local.tee 4
                local.get 6
                i32.ne
                br_if 0 (;@6;)
              end
              br 1 (;@4;)
            end
            local.get 1
            local.get 1
            i32.const 540
            i32.add
            local.get 2
            local.get 6
            call $fn_3469
          end
          local.get 1
          i32.load offset=216
          i32.const 6291584
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          local.get 1
          i32.const 556
          i32.add
          local.get 2
          local.get 5
          call $fn_3469
          local.get 1
          local.get 1
          i32.const 552
          i32.add
          local.get 2
          local.get 0
          call $fn_3469
        end
        local.get 1
        i32.load offset=216
        local.tee 3
        i32.const 128
        i32.and
        if  ;; label = @3
          local.get 3
          i32.const 6291456
          i32.and
          if  ;; label = @4
            local.get 1
            i32.const 25380
            call $via_image_encode_to_bytes_321
          end
          local.get 1
          i32.load8_u offset=431
          i32.const 3
          i32.eq
          if  ;; label = @4
            local.get 1
            i32.load16_u offset=416
            local.set 8
            local.get 1
            i32.load offset=412
            local.set 6
            i32.const 100000
            local.set 0
            i32.const 100000
            local.set 2
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 1
                      i32.load8_u offset=444
                      i32.const 1
                      i32.sub
                      br_table 1 (;@8;) 0 (;@9;) 2 (;@7;) 3 (;@6;)
                    end
                    local.get 1
                    i32.load offset=548
                    local.tee 0
                    local.get 1
                    i32.load16_u offset=458
                    local.tee 7
                    i32.add
                    i32.load8_u
                    local.set 2
                    local.get 0
                    local.get 1
                    i32.load16_u offset=456
                    local.tee 5
                    i32.add
                    i32.load8_u
                    local.set 3
                    local.get 0
                    local.get 1
                    i32.load16_u offset=454
                    local.tee 12
                    i32.add
                    i32.load8_u
                    local.set 0
                    local.get 7
                    local.get 1
                    i32.load offset=536
                    local.tee 4
                    i32.add
                    i32.load8_u
                    local.set 11
                    local.get 4
                    local.get 5
                    i32.add
                    i32.load8_u
                    local.set 7
                    local.get 4
                    local.get 12
                    i32.add
                    i32.load8_u
                    local.set 12
                    br 3 (;@5;)
                  end
                  local.get 1
                  i32.load offset=520
                  local.set 2
                  br 1 (;@6;)
                end
                f64.const 0x1.2a05f2p+33 (;=1e+10;)
                local.get 1
                i32.load offset=448
                local.tee 0
                f64.convert_i32_s
                f64.div
                f64.const 0x1p-1 (;=0.5;)
                f64.add
                f64.floor
                local.tee 25
                i32.trunc_sat_f64_s
                i32.const 0
                local.get 25
                f64.const -0x1p+31 (;=-2.14748e+09;)
                f64.ge
                select
                i32.const 0
                local.get 25
                f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
                f64.le
                select
                local.set 2
                local.get 0
                local.get 1
                i32.load offset=520
                call $fn_3470
                local.set 0
              end
              local.get 1
              i32.load16_u offset=454
              local.set 12
              block (result i32)  ;; label = @6
                local.get 0
                i32.const 105001
                i32.sub
                i32.const -10001
                i32.lt_u
                if  ;; label = @7
                  local.get 12
                  local.get 0
                  call $fn_1779
                  local.set 12
                  local.get 1
                  i32.load16_u offset=456
                  local.get 0
                  call $fn_1779
                  local.set 7
                  local.get 1
                  i32.load16_u offset=458
                  local.get 0
                  call $fn_1779
                  br 1 (;@6;)
                end
                local.get 1
                i32.load8_u offset=456
                local.set 7
                local.get 1
                i32.load8_u offset=458
              end
              local.set 11
              local.get 1
              i32.load16_u offset=454
              local.set 0
              local.get 2
              i32.const 105001
              i32.sub
              i32.const -10001
              i32.lt_u
              if  ;; label = @6
                local.get 0
                local.get 2
                call $fn_1779
                local.set 0
                local.get 1
                i32.load16_u offset=456
                local.get 2
                call $fn_1779
                local.set 3
                local.get 1
                i32.load16_u offset=458
                local.get 2
                call $fn_1779
                local.set 2
                br 1 (;@5;)
              end
              local.get 1
              i32.load8_u offset=458
              local.set 2
              local.get 1
              i32.load8_u offset=456
              local.set 3
            end
            local.get 8
            if  ;; label = @5
              local.get 2
              i32.const 255
              i32.and
              local.set 13
              local.get 3
              i32.const 255
              i32.and
              local.set 9
              local.get 0
              i32.const 255
              i32.and
              local.set 14
              i32.const 0
              local.set 2
              loop  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    local.get 1
                    i32.load16_u offset=424
                    i32.ge_u
                    br_if 0 (;@8;)
                    local.get 1
                    i32.load offset=572
                    local.get 2
                    i32.add
                    local.tee 3
                    i32.load8_u
                    local.tee 5
                    i32.const 255
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 5
                    i32.eqz
                    if  ;; label = @9
                      local.get 6
                      local.get 2
                      i32.const 3
                      i32.mul
                      i32.add
                      local.tee 0
                      local.get 11
                      i32.store8 offset=2
                      local.get 0
                      local.get 7
                      i32.store8 offset=1
                      local.get 0
                      local.get 12
                      i32.store8
                      br 2 (;@7;)
                    end
                    local.get 1
                    i32.load offset=548
                    local.tee 4
                    local.get 6
                    local.get 2
                    i32.const 3
                    i32.mul
                    i32.add
                    local.tee 0
                    i32.load8_u
                    i32.add
                    i32.load8_u
                    local.get 5
                    i32.mul
                    local.set 10
                    local.get 1
                    i32.load8_u offset=213
                    i32.const 32
                    i32.and
                    if  ;; label = @9
                      local.get 0
                      local.get 1
                      i32.load offset=544
                      local.tee 5
                      local.get 10
                      i32.const 128
                      i32.add
                      i32.const 65535
                      i32.and
                      i32.const 255
                      i32.div_u
                      i32.add
                      i32.load8_u
                      i32.store8
                      local.get 0
                      local.get 5
                      local.get 3
                      i32.load8_u
                      local.get 4
                      local.get 0
                      i32.load8_u offset=1
                      i32.add
                      i32.load8_u
                      i32.mul
                      i32.const 128
                      i32.add
                      i32.const 65535
                      i32.and
                      i32.const 255
                      i32.div_u
                      i32.add
                      i32.load8_u
                      i32.store8 offset=1
                      local.get 0
                      local.get 5
                      local.get 3
                      i32.load8_u
                      local.get 4
                      local.get 0
                      i32.load8_u offset=2
                      i32.add
                      i32.load8_u
                      i32.mul
                      i32.const 128
                      i32.add
                      i32.const 65535
                      i32.and
                      i32.const 255
                      i32.div_u
                      i32.add
                      i32.load8_u
                      i32.store8 offset=2
                      br 2 (;@7;)
                    end
                    local.get 0
                    local.get 1
                    i32.load offset=544
                    local.tee 15
                    local.get 5
                    i32.const 255
                    i32.xor
                    local.get 14
                    i32.mul
                    local.get 10
                    i32.add
                    i32.const 128
                    i32.add
                    local.tee 5
                    i32.const 8
                    i32.shr_u
                    i32.const 255
                    i32.and
                    local.get 5
                    i32.add
                    i32.const 8
                    i32.shr_u
                    i32.const 255
                    i32.and
                    i32.add
                    i32.load8_u
                    i32.store8
                    local.get 0
                    local.get 15
                    local.get 3
                    i32.load8_u
                    local.tee 5
                    i32.const 255
                    i32.xor
                    local.get 9
                    i32.mul
                    local.get 5
                    local.get 4
                    local.get 0
                    i32.load8_u offset=1
                    i32.add
                    i32.load8_u
                    i32.mul
                    i32.add
                    i32.const 128
                    i32.add
                    local.tee 5
                    i32.const 8
                    i32.shr_u
                    i32.const 255
                    i32.and
                    local.get 5
                    i32.add
                    i32.const 8
                    i32.shr_u
                    i32.const 255
                    i32.and
                    i32.add
                    i32.load8_u
                    i32.store8 offset=1
                    local.get 0
                    local.get 15
                    local.get 3
                    i32.load8_u
                    local.tee 3
                    i32.const 255
                    i32.xor
                    local.get 13
                    i32.mul
                    local.get 3
                    local.get 4
                    local.get 0
                    i32.load8_u offset=2
                    i32.add
                    i32.load8_u
                    i32.mul
                    i32.add
                    i32.const 128
                    i32.add
                    local.tee 0
                    i32.const 8
                    i32.shr_u
                    i32.const 255
                    i32.and
                    local.get 0
                    i32.add
                    i32.const 8
                    i32.shr_u
                    i32.const 255
                    i32.and
                    i32.add
                    i32.load8_u
                    i32.store8 offset=2
                    br 1 (;@7;)
                  end
                  local.get 6
                  local.get 2
                  i32.const 3
                  i32.mul
                  i32.add
                  local.tee 0
                  local.get 1
                  i32.load offset=536
                  local.tee 3
                  local.get 0
                  i32.load8_u
                  i32.add
                  i32.load8_u
                  i32.store8
                  local.get 0
                  local.get 3
                  local.get 0
                  i32.load8_u offset=1
                  i32.add
                  i32.load8_u
                  i32.store8 offset=1
                  local.get 0
                  local.get 3
                  local.get 0
                  i32.load8_u offset=2
                  i32.add
                  i32.load8_u
                  i32.store8 offset=2
                end
                local.get 2
                i32.const 1
                i32.add
                local.tee 2
                local.get 8
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 1
            local.get 1
            i32.load offset=216
            i32.const -8321
            i32.and
            local.tee 3
            i32.store offset=216
            local.get 1
            local.get 1
            i32.load offset=212
            i32.const -8193
            i32.and
            i32.store offset=212
            br 3 (;@1;)
          end
          block (result i32)  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 1
                    i32.load8_u offset=444
                    i32.const 1
                    i32.sub
                    br_table 3 (;@5;) 0 (;@8;) 1 (;@7;) 2 (;@6;)
                  end
                  f64.const 0x1.2a05f2p+33 (;=1e+10;)
                  local.get 1
                  i32.load offset=524
                  local.tee 0
                  f64.convert_i32_s
                  f64.div
                  f64.const 0x1p-1 (;=0.5;)
                  f64.add
                  f64.floor
                  local.tee 25
                  i32.trunc_sat_f64_s
                  i32.const 0
                  local.get 25
                  f64.const -0x1p+31 (;=-2.14748e+09;)
                  f64.ge
                  select
                  i32.const 0
                  local.get 25
                  f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
                  f64.le
                  select
                  local.set 2
                  local.get 0
                  local.get 1
                  i32.load offset=520
                  call $fn_3470
                  br 3 (;@4;)
                end
                f64.const 0x1.2a05f2p+33 (;=1e+10;)
                local.get 1
                i32.load offset=448
                local.tee 0
                f64.convert_i32_s
                f64.div
                f64.const 0x1p-1 (;=0.5;)
                f64.add
                f64.floor
                local.tee 25
                i32.trunc_sat_f64_s
                i32.const 0
                local.get 25
                f64.const -0x1p+31 (;=-2.14748e+09;)
                f64.ge
                select
                i32.const 0
                local.get 25
                f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
                f64.le
                select
                local.set 2
                local.get 0
                local.get 1
                i32.load offset=520
                call $fn_3470
                br 2 (;@4;)
              end
              local.get 1
              i32.const 59941
              call $fn_284
              unreachable
            end
            local.get 1
            i32.load offset=520
            local.set 2
            i32.const 100000
          end
          local.tee 3
          i32.const 105001
          i32.sub
          i32.const -10001
          i32.lt_u
          local.set 4
          local.get 2
          i32.const 105001
          i32.sub
          i32.const -10001
          i32.lt_u
          local.tee 7
          if  ;; label = @4
            local.get 1
            local.get 1
            local.get 1
            i32.load16_u offset=460
            local.get 2
            call $fn_1374
            i32.store16 offset=470
          end
          local.get 4
          if  ;; label = @4
            local.get 1
            local.get 1
            local.get 1
            i32.load16_u offset=460
            local.get 3
            call $fn_1374
            i32.store16 offset=460
          end
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.load16_u offset=454
                local.tee 0
                local.get 1
                i32.load16_u offset=456
                i32.ne
                br_if 0 (;@6;)
                local.get 0
                local.get 1
                i32.load16_u offset=458
                i32.ne
                br_if 0 (;@6;)
                local.get 0
                local.get 1
                i32.load16_u offset=460
                i32.eq
                br_if 1 (;@5;)
              end
              local.get 7
              if  ;; label = @6
                local.get 1
                local.get 1
                local.get 0
                local.get 2
                call $fn_1374
                i32.store16 offset=464
                local.get 1
                local.get 1
                local.get 1
                i32.load16_u offset=456
                local.get 2
                call $fn_1374
                i32.store16 offset=466
                local.get 1
                local.get 1
                local.get 1
                i32.load16_u offset=458
                local.get 2
                call $fn_1374
                i32.store16 offset=468
              end
              local.get 4
              i32.eqz
              br_if 1 (;@4;)
              local.get 1
              local.get 1
              local.get 1
              i32.load16_u offset=454
              local.get 3
              call $fn_1374
              i32.store16 offset=454
              local.get 1
              local.get 1
              local.get 1
              i32.load16_u offset=456
              local.get 3
              call $fn_1374
              i32.store16 offset=456
              local.get 1
              local.get 1
              local.get 1
              i32.load16_u offset=458
              local.get 3
              call $fn_1374
              i32.store16 offset=458
              br 1 (;@4;)
            end
            local.get 1
            local.get 0
            i32.store16 offset=458
            local.get 1
            local.get 0
            i32.store16 offset=456
            local.get 1
            local.get 0
            i32.store16 offset=454
            local.get 1
            local.get 1
            i32.load16_u offset=470
            local.tee 0
            i32.store16 offset=468
            local.get 1
            local.get 0
            i32.store16 offset=466
            local.get 1
            local.get 0
            i32.store16 offset=464
          end
          local.get 1
          i32.const 1
          i32.store8 offset=444
          local.get 1
          i32.load offset=216
          local.set 3
          br 2 (;@1;)
        end
        local.get 1
        i32.load8_u offset=431
        i32.const 3
        i32.ne
        br_if 1 (;@1;)
        local.get 3
        i32.const 4096
        i32.and
        i32.const 0
        local.get 3
        i32.const 6291456
        i32.and
        select
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 1
          i32.load16_u offset=416
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=412
          local.set 7
          local.get 1
          i32.load offset=536
          local.set 2
          local.get 4
          i32.const 1
          i32.ne
          if  ;; label = @4
            local.get 4
            i32.const 65534
            i32.and
            local.set 5
            i32.const 0
            local.set 6
            loop  ;; label = @5
              local.get 7
              local.get 15
              i32.const 3
              i32.mul
              i32.add
              local.tee 0
              local.get 2
              local.get 0
              i32.load8_u
              i32.add
              i32.load8_u
              i32.store8
              local.get 0
              local.get 2
              local.get 0
              i32.load8_u offset=1
              i32.add
              i32.load8_u
              i32.store8 offset=1
              local.get 0
              local.get 2
              local.get 0
              i32.load8_u offset=2
              i32.add
              i32.load8_u
              i32.store8 offset=2
              local.get 0
              local.get 2
              local.get 0
              i32.load8_u offset=3
              i32.add
              i32.load8_u
              i32.store8 offset=3
              local.get 0
              local.get 2
              local.get 0
              i32.load8_u offset=4
              i32.add
              i32.load8_u
              i32.store8 offset=4
              local.get 0
              local.get 2
              local.get 0
              i32.load8_u offset=5
              i32.add
              i32.load8_u
              i32.store8 offset=5
              local.get 15
              i32.const 2
              i32.add
              local.set 15
              local.get 6
              i32.const 2
              i32.add
              local.tee 6
              local.get 5
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 4
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 7
          local.get 15
          i32.const 3
          i32.mul
          i32.add
          local.tee 0
          local.get 2
          local.get 0
          i32.load8_u
          i32.add
          i32.load8_u
          i32.store8
          local.get 0
          local.get 2
          local.get 0
          i32.load8_u offset=1
          i32.add
          i32.load8_u
          i32.store8 offset=1
          local.get 0
          local.get 2
          local.get 0
          i32.load8_u offset=2
          i32.add
          i32.load8_u
          i32.store8 offset=2
        end
        local.get 3
        i32.const -8321
        i32.and
      end
      local.tee 3
      i32.store offset=216
    end
    block  ;; label = @1
      local.get 3
      i32.const 4104
      i32.and
      i32.const 8
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.load8_u offset=431
      i32.const 3
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 3
      i32.const -4105
      i32.and
      i32.store offset=216
      local.get 1
      i32.load16_u offset=416
      local.set 4
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=560
        local.tee 0
        i32.const 1
        i32.sub
        i32.const 255
        i32.and
        i32.const 6
        i32.gt_u
        br_if 0 (;@2;)
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        i32.const 8
        local.get 0
        i32.sub
        local.set 7
        local.get 1
        i32.load offset=412
        local.set 3
        i32.const 0
        local.set 0
        local.get 4
        i32.const 17
        i32.ge_u
        if  ;; label = @3
          local.get 3
          i32.const 45
          i32.add
          local.set 5
          local.get 3
          i32.const 42
          i32.add
          local.set 8
          local.get 3
          i32.const 39
          i32.add
          local.set 12
          local.get 3
          i32.const 36
          i32.add
          local.set 11
          local.get 3
          i32.const 33
          i32.add
          local.set 10
          local.get 3
          i32.const 30
          i32.add
          local.set 15
          local.get 3
          i32.const 27
          i32.add
          local.set 13
          local.get 3
          i32.const 24
          i32.add
          local.set 9
          local.get 3
          i32.const 21
          i32.add
          local.set 14
          local.get 3
          i32.const 18
          i32.add
          local.set 17
          local.get 3
          i32.const 15
          i32.add
          local.set 16
          local.get 3
          i32.const 12
          i32.add
          local.set 18
          local.get 3
          i32.const 9
          i32.add
          local.set 19
          local.get 3
          i32.const 6
          i32.add
          local.set 20
          local.get 3
          i32.const 3
          i32.add
          local.set 23
          local.get 4
          local.get 4
          i32.const 15
          i32.and
          local.tee 0
          i32.const 16
          local.get 0
          select
          i32.sub
          local.set 0
          loop  ;; label = @4
            local.get 3
            local.get 21
            i32.const 3
            i32.mul
            local.tee 2
            i32.add
            local.tee 6
            local.get 6
            v128.load align=1
            local.tee 28
            local.get 28
            i8x16.shuffle 0 3 6 9 0 0 0 0 0 0 0 0 0 0 0 0
            i16x8.extend_low_i8x16_u
            i32x4.extend_low_i16x8_u
            local.get 7
            i32x4.shr_u
            local.get 28
            local.get 6
            v128.load offset=16 align=1
            local.tee 28
            i8x16.shuffle 12 15 18 21 0 0 0 0 0 0 0 0 0 0 0 0
            i16x8.extend_low_i8x16_u
            i32x4.extend_low_i16x8_u
            local.get 7
            i32x4.shr_u
            i16x8.narrow_i32x4_u
            local.get 28
            local.get 6
            v128.load offset=32 align=1
            local.tee 28
            i8x16.shuffle 8 11 14 17 0 0 0 0 0 0 0 0 0 0 0 0
            i16x8.extend_low_i8x16_u
            i32x4.extend_low_i16x8_u
            local.get 7
            i32x4.shr_u
            local.get 28
            local.get 28
            i8x16.shuffle 4 7 10 13 0 0 0 0 0 0 0 0 0 0 0 0
            i16x8.extend_low_i8x16_u
            i32x4.extend_low_i16x8_u
            local.get 7
            i32x4.shr_u
            i16x8.narrow_i32x4_u
            i8x16.narrow_i16x8_u
            local.tee 28
            v128.store8_lane 0
            local.get 2
            local.get 23
            i32.add
            local.get 28
            v128.store8_lane 1
            local.get 2
            local.get 20
            i32.add
            local.get 28
            v128.store8_lane 2
            local.get 2
            local.get 19
            i32.add
            local.get 28
            v128.store8_lane 3
            local.get 2
            local.get 18
            i32.add
            local.get 28
            v128.store8_lane 4
            local.get 2
            local.get 16
            i32.add
            local.get 28
            v128.store8_lane 5
            local.get 2
            local.get 17
            i32.add
            local.get 28
            v128.store8_lane 6
            local.get 2
            local.get 14
            i32.add
            local.get 28
            v128.store8_lane 7
            local.get 2
            local.get 9
            i32.add
            local.get 28
            v128.store8_lane 8
            local.get 2
            local.get 13
            i32.add
            local.get 28
            v128.store8_lane 9
            local.get 2
            local.get 15
            i32.add
            local.get 28
            v128.store8_lane 10
            local.get 2
            local.get 10
            i32.add
            local.get 28
            v128.store8_lane 11
            local.get 2
            local.get 11
            i32.add
            local.get 28
            v128.store8_lane 12
            local.get 2
            local.get 12
            i32.add
            local.get 28
            v128.store8_lane 13
            local.get 2
            local.get 8
            i32.add
            local.get 28
            v128.store8_lane 14
            local.get 2
            local.get 5
            i32.add
            local.get 28
            v128.store8_lane 15
            local.get 21
            i32.const 16
            i32.add
            local.tee 21
            local.get 0
            i32.ne
            br_if 0 (;@4;)
          end
        end
        loop  ;; label = @3
          local.get 3
          local.get 0
          i32.const 3
          i32.mul
          i32.add
          local.tee 2
          local.get 2
          i32.load8_u
          local.get 7
          i32.shr_u
          i32.store8
          local.get 0
          i32.const 1
          i32.add
          local.tee 0
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=561
        local.tee 0
        i32.const 1
        i32.sub
        i32.const 255
        i32.and
        i32.const 6
        i32.gt_u
        br_if 0 (;@2;)
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        i32.const 8
        local.get 0
        i32.sub
        local.set 7
        local.get 1
        i32.load offset=412
        local.set 2
        i32.const 0
        local.set 3
        local.get 4
        i32.const 17
        i32.ge_u
        if  ;; label = @3
          local.get 4
          local.get 4
          i32.const 15
          i32.and
          local.tee 0
          i32.const 16
          local.get 0
          select
          i32.sub
          local.set 3
          i32.const 0
          local.set 0
          loop  ;; label = @4
            local.get 2
            local.get 0
            i32.const 3
            i32.mul
            i32.add
            local.tee 6
            local.get 6
            v128.load offset=1 align=1
            local.tee 28
            local.get 28
            i8x16.shuffle 0 3 6 9 0 0 0 0 0 0 0 0 0 0 0 0
            i16x8.extend_low_i8x16_u
            i32x4.extend_low_i16x8_u
            local.get 7
            i32x4.shr_u
            local.get 28
            local.get 6
            v128.load offset=17 align=1
            local.tee 28
            i8x16.shuffle 12 15 18 21 0 0 0 0 0 0 0 0 0 0 0 0
            i16x8.extend_low_i8x16_u
            i32x4.extend_low_i16x8_u
            local.get 7
            i32x4.shr_u
            i16x8.narrow_i32x4_u
            local.get 28
            local.get 6
            v128.load offset=33 align=1
            local.tee 28
            i8x16.shuffle 8 11 14 17 0 0 0 0 0 0 0 0 0 0 0 0
            i16x8.extend_low_i8x16_u
            i32x4.extend_low_i16x8_u
            local.get 7
            i32x4.shr_u
            local.get 28
            local.get 28
            i8x16.shuffle 4 7 10 13 0 0 0 0 0 0 0 0 0 0 0 0
            i16x8.extend_low_i8x16_u
            i32x4.extend_low_i16x8_u
            local.get 7
            i32x4.shr_u
            i16x8.narrow_i32x4_u
            i8x16.narrow_i16x8_u
            local.tee 28
            v128.store8_lane offset=1 0
            local.get 2
            local.get 0
            i32.const 1
            i32.or
            i32.const 3
            i32.mul
            i32.add
            local.get 28
            v128.store8_lane offset=1 1
            local.get 2
            local.get 0
            i32.const 2
            i32.or
            i32.const 3
            i32.mul
            i32.add
            local.get 28
            v128.store8_lane offset=1 2
            local.get 2
            local.get 0
            i32.const 3
            i32.or
            i32.const 3
            i32.mul
            i32.add
            local.get 28
            v128.store8_lane offset=1 3
            local.get 2
            local.get 0
            i32.const 4
            i32.or
            i32.const 3
            i32.mul
            i32.add
            local.get 28
            v128.store8_lane offset=1 4
            local.get 2
            local.get 0
            i32.const 5
            i32.or
            i32.const 3
            i32.mul
            i32.add
            local.get 28
            v128.store8_lane offset=1 5
            local.get 2
            local.get 0
            i32.const 6
            i32.or
            i32.const 3
            i32.mul
            i32.add
            local.get 28
            v128.store8_lane offset=1 6
            local.get 2
            local.get 0
            i32.const 7
            i32.or
            i32.const 3
            i32.mul
            i32.add
            local.get 28
            v128.store8_lane offset=1 7
            local.get 2
            local.get 0
            i32.const 8
            i32.or
            i32.const 3
            i32.mul
            i32.add
            local.get 28
            v128.store8_lane offset=1 8
            local.get 2
            local.get 0
            i32.const 9
            i32.or
            i32.const 3
            i32.mul
            i32.add
            local.get 28
            v128.store8_lane offset=1 9
            local.get 2
            local.get 0
            i32.const 10
            i32.or
            i32.const 3
            i32.mul
            i32.add
            local.get 28
            v128.store8_lane offset=1 10
            local.get 2
            local.get 0
            i32.const 11
            i32.or
            i32.const 3
            i32.mul
            i32.add
            local.get 28
            v128.store8_lane offset=1 11
            local.get 2
            local.get 0
            i32.const 12
            i32.or
            i32.const 3
            i32.mul
            i32.add
            local.get 28
            v128.store8_lane offset=1 12
            local.get 2
            local.get 0
            i32.const 13
            i32.or
            i32.const 3
            i32.mul
            i32.add
            local.get 28
            v128.store8_lane offset=1 13
            local.get 2
            local.get 0
            i32.const 14
            i32.or
            i32.const 3
            i32.mul
            i32.add
            local.get 28
            v128.store8_lane offset=1 14
            local.get 2
            local.get 0
            i32.const 15
            i32.or
            i32.const 3
            i32.mul
            i32.add
            local.get 28
            v128.store8_lane offset=1 15
            local.get 0
            i32.const 16
            i32.add
            local.tee 0
            local.get 3
            i32.ne
            br_if 0 (;@4;)
          end
        end
        loop  ;; label = @3
          local.get 2
          local.get 3
          i32.const 3
          i32.mul
          i32.add
          local.tee 0
          local.get 0
          i32.load8_u offset=1
          local.get 7
          i32.shr_u
          i32.store8 offset=1
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 1
      i32.load8_u offset=562
      local.tee 0
      i32.const 1
      i32.sub
      i32.const 255
      i32.and
      i32.const 6
      i32.gt_u
      br_if 0 (;@1;)
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      i32.const 8
      local.get 0
      i32.sub
      local.set 7
      local.get 1
      i32.load offset=412
      local.set 3
      i32.const 0
      local.set 0
      local.get 4
      i32.const 17
      i32.ge_u
      if  ;; label = @2
        local.get 4
        local.get 4
        i32.const 15
        i32.and
        local.tee 0
        i32.const 16
        local.get 0
        select
        i32.sub
        local.set 0
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 3
          local.get 2
          i32.const 3
          i32.mul
          i32.add
          local.tee 6
          local.get 6
          v128.load offset=2 align=1
          local.tee 28
          local.get 28
          i8x16.shuffle 0 3 6 9 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.get 7
          i32x4.shr_u
          local.get 28
          local.get 6
          v128.load offset=18 align=1
          local.tee 28
          i8x16.shuffle 12 15 18 21 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.get 7
          i32x4.shr_u
          i16x8.narrow_i32x4_u
          local.get 28
          local.get 6
          v128.load offset=34 align=1
          local.tee 28
          i8x16.shuffle 8 11 14 17 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.get 7
          i32x4.shr_u
          local.get 28
          local.get 28
          i8x16.shuffle 4 7 10 13 0 0 0 0 0 0 0 0 0 0 0 0
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.get 7
          i32x4.shr_u
          i16x8.narrow_i32x4_u
          i8x16.narrow_i16x8_u
          local.tee 28
          v128.store8_lane offset=2 0
          local.get 3
          local.get 2
          i32.const 1
          i32.or
          i32.const 3
          i32.mul
          i32.add
          local.get 28
          v128.store8_lane offset=2 1
          local.get 3
          local.get 2
          i32.const 2
          i32.or
          i32.const 3
          i32.mul
          i32.add
          local.get 28
          v128.store8_lane offset=2 2
          local.get 3
          local.get 2
          i32.const 3
          i32.or
          i32.const 3
          i32.mul
          i32.add
          local.get 28
          v128.store8_lane offset=2 3
          local.get 3
          local.get 2
          i32.const 4
          i32.or
          i32.const 3
          i32.mul
          i32.add
          local.get 28
          v128.store8_lane offset=2 4
          local.get 3
          local.get 2
          i32.const 5
          i32.or
          i32.const 3
          i32.mul
          i32.add
          local.get 28
          v128.store8_lane offset=2 5
          local.get 3
          local.get 2
          i32.const 6
          i32.or
          i32.const 3
          i32.mul
          i32.add
          local.get 28
          v128.store8_lane offset=2 6
          local.get 3
          local.get 2
          i32.const 7
          i32.or
          i32.const 3
          i32.mul
          i32.add
          local.get 28
          v128.store8_lane offset=2 7
          local.get 3
          local.get 2
          i32.const 8
          i32.or
          i32.const 3
          i32.mul
          i32.add
          local.get 28
          v128.store8_lane offset=2 8
          local.get 3
          local.get 2
          i32.const 9
          i32.or
          i32.const 3
          i32.mul
          i32.add
          local.get 28
          v128.store8_lane offset=2 9
          local.get 3
          local.get 2
          i32.const 10
          i32.or
          i32.const 3
          i32.mul
          i32.add
          local.get 28
          v128.store8_lane offset=2 10
          local.get 3
          local.get 2
          i32.const 11
          i32.or
          i32.const 3
          i32.mul
          i32.add
          local.get 28
          v128.store8_lane offset=2 11
          local.get 3
          local.get 2
          i32.const 12
          i32.or
          i32.const 3
          i32.mul
          i32.add
          local.get 28
          v128.store8_lane offset=2 12
          local.get 3
          local.get 2
          i32.const 13
          i32.or
          i32.const 3
          i32.mul
          i32.add
          local.get 28
          v128.store8_lane offset=2 13
          local.get 3
          local.get 2
          i32.const 14
          i32.or
          i32.const 3
          i32.mul
          i32.add
          local.get 28
          v128.store8_lane offset=2 14
          local.get 3
          local.get 2
          i32.const 15
          i32.or
          i32.const 3
          i32.mul
          i32.add
          local.get 28
          v128.store8_lane offset=2 15
          local.get 2
          i32.const 16
          i32.add
          local.tee 2
          local.get 0
          i32.ne
          br_if 0 (;@3;)
        end
      end
      loop  ;; label = @2
        local.get 3
        local.get 0
        i32.const 3
        i32.mul
        i32.add
        local.tee 2
        local.get 2
        i32.load8_u offset=2
        local.get 7
        i32.shr_u
        i32.store8 offset=2
        local.get 0
        i32.const 1
        i32.add
        local.tee 0
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 22
    i32.const 16
    i32.add
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load8_u offset=428
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load offset=356
        local.tee 0
        local.get 0
        i32.const 7
        i32.add
        i32.const 3
        i32.shr_u
        local.get 1
        i32.load offset=216
        local.tee 3
        i32.const 2
        i32.and
        select
        i32.store offset=360
        local.get 1
        local.get 1
        i32.load offset=352
        local.tee 4
        local.get 1
        i32.load8_u offset=429
        local.tee 0
        i32.const 314264
        i32.add
        i32.load8_u
        local.tee 2
        i32.add
        local.get 0
        i32.const 314271
        i32.add
        i32.load8_u
        i32.const -1
        i32.xor
        i32.add
        local.get 2
        i32.div_u
        i32.store offset=372
        br 1 (;@1;)
      end
      local.get 1
      local.get 1
      i32.load offset=356
      i32.store offset=360
      local.get 1
      local.get 1
      i32.load offset=352
      local.tee 4
      i32.store offset=372
      local.get 1
      i32.load offset=216
      local.set 3
    end
    local.get 1
    i32.load8_u offset=434
    local.set 2
    local.get 3
    i32.const 4
    i32.and
    if  ;; label = @1
      i32.const 8
      local.get 2
      local.get 1
      i32.load8_u offset=432
      i32.const 8
      i32.lt_u
      select
      local.set 2
    end
    local.get 2
    i32.const 255
    i32.and
    local.set 0
    block  ;; label = @1
      local.get 3
      i32.const 4096
      i32.and
      if  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.load8_u offset=431
                br_table 1 (;@5;) 3 (;@3;) 2 (;@4;) 0 (;@6;) 3 (;@3;)
              end
              i32.const 32
              i32.const 24
              local.get 1
              i32.load16_u offset=424
              select
              local.set 0
              br 2 (;@3;)
            end
            i32.const 8
            local.get 0
            local.get 0
            i32.const 8
            i32.le_u
            select
            local.get 1
            i32.load16_u offset=424
            i32.const 0
            i32.ne
            i32.shl
            local.set 0
            br 1 (;@3;)
          end
          local.get 1
          i32.load16_u offset=424
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const 255
          i32.and
          i32.const 2
          i32.shl
          i32.const 3
          i32.div_u
          local.set 0
        end
        local.get 3
        i32.const 512
        i32.and
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        local.get 1
        i32.load8_u offset=432
        i32.const 16
        i32.lt_u
        i32.shl
        local.set 0
        br 1 (;@1;)
      end
      local.get 3
      i32.const 512
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 3
      i32.const -4609
      i32.and
      i32.store offset=216
    end
    block  ;; label = @1
      local.get 1
      i32.load offset=216
      local.tee 3
      i32.const 32768
      i32.and
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load8_u offset=431
          br_table 0 (;@3;) 2 (;@1;) 1 (;@2;) 1 (;@2;) 2 (;@1;)
        end
        i32.const 16
        i32.const 32
        local.get 0
        i32.const 9
        i32.lt_u
        select
        local.set 0
        br 1 (;@1;)
      end
      i32.const 64
      i32.const 32
      local.get 0
      i32.const 32
      i32.gt_u
      select
      local.set 0
    end
    block  ;; label = @1
      local.get 3
      i32.const 16384
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          br_if 0 (;@3;)
          local.get 3
          i32.const 12
          i32.shr_u
          local.get 1
          i32.load16_u offset=424
          i32.const 0
          i32.ne
          i32.and
          br_if 0 (;@3;)
          local.get 1
          i32.load8_u offset=431
          local.tee 2
          i32.const 4
          i32.ne
          br_if 1 (;@2;)
        end
        i32.const 32
        i32.const 64
        local.get 0
        i32.const 17
        i32.lt_u
        select
        local.set 0
        br 1 (;@1;)
      end
      local.get 0
      i32.const 8
      i32.le_u
      if  ;; label = @2
        i32.const 32
        i32.const 24
        local.get 2
        i32.const 6
        i32.eq
        select
        local.set 0
        br 1 (;@1;)
      end
      i32.const 64
      i32.const 48
      local.get 2
      i32.const 6
      i32.eq
      select
      local.set 0
    end
    local.get 3
    i32.const 1048576
    i32.and
    if  ;; label = @1
      local.get 1
      i32.load8_u offset=205
      local.get 1
      i32.load8_u offset=204
      i32.mul
      local.tee 3
      local.get 0
      local.get 0
      local.get 3
      i32.lt_u
      select
      local.set 0
    end
    local.get 1
    i32.const 0
    i32.store8 offset=439
    local.get 1
    local.get 0
    i32.store8 offset=438
    local.get 0
    i32.const 7
    i32.add
    i32.const 3
    i32.shr_u
    local.get 4
    i32.const 7
    i32.add
    i32.const -8
    i32.and
    local.tee 3
    local.get 0
    i32.const 3
    i32.shr_u
    i32.mul
    local.get 0
    local.get 3
    i32.mul
    i32.const 3
    i32.shr_u
    local.get 0
    i32.const 7
    i32.gt_u
    select
    i32.add
    i32.const 49
    i32.add
    local.tee 0
    local.get 1
    i32.load offset=808
    i32.gt_u
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load offset=756
      call $via_image_encode_to_bytes_294
      local.get 1
      local.get 1
      i32.load offset=828
      call $via_image_encode_to_bytes_294
      local.get 1
      block (result i32)  ;; label = @2
        local.get 1
        i32.load8_u offset=428
        if  ;; label = @3
          local.get 1
          local.get 0
          call $fn_1783
          br 1 (;@2;)
        end
        local.get 1
        local.get 0
        call $fn_693
      end
      i32.store offset=756
      local.get 1
      local.get 1
      local.get 0
      call $fn_693
      local.tee 3
      i32.store offset=828
      local.get 1
      local.get 0
      i32.store offset=808
      local.get 1
      local.get 3
      i32.const 32
      i32.add
      i32.const -16
      i32.and
      i32.const 1
      i32.sub
      i32.store offset=384
      local.get 1
      local.get 1
      i32.load offset=756
      i32.const 32
      i32.add
      i32.const -16
      i32.and
      i32.const 1
      i32.sub
      i32.store offset=388
    end
    block  ;; label = @1
      local.get 1
      i32.load offset=368
      local.tee 0
      i32.const -1
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.const 1
        i32.add
        local.tee 0
        if  ;; label = @3
          local.get 1
          i32.load offset=384
          i32.const 0
          local.get 0
          memory.fill
        end
        local.get 1
        i32.load offset=812
        local.tee 0
        if  ;; label = @3
          local.get 1
          i64.const 0
          i64.store offset=812 align=4
          local.get 1
          local.get 0
          call $via_image_encode_to_bytes_294
        end
        local.get 1
        i32.const 1229209940
        call $fn_3463
        br_if 1 (;@1;)
        local.get 1
        local.get 1
        i32.load offset=212
        i32.const 64
        i32.or
        i32.store offset=212
        return
      end
      local.get 1
      i32.const 24783
      call $fn_284
      unreachable
    end
    local.get 1
    local.get 1
    i32.load offset=248
    call $fn_284
    unreachable)
  ;; Function 3465
  ;; Public source: png_read_IDAT_data | third_party/externals/libpng/pngrutil.c | match: close
  (func $fn_3465 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 1040
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.const 0
    i32.store offset=240
    local.get 0
    local.get 1
    i32.store offset=236
    local.get 2
    i32.const 0
    local.get 1
    select
    local.set 5
    local.get 0
    i32.const 224
    i32.add
    local.set 7
    local.get 4
    i32.const 1036
    i32.add
    local.set 8
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  loop  ;; label = @8
                    i32.const 0
                    local.set 2
                    local.get 0
                    i32.load offset=228
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=404
                      local.set 2
                      block  ;; label = @10
                        loop  ;; label = @11
                          local.get 2
                          br_if 1 (;@10;)
                          local.get 0
                          i32.const 129
                          i32.store offset=824
                          local.get 0
                          i32.load offset=212
                          local.set 2
                          local.get 0
                          i32.load offset=380
                          local.set 3
                          local.get 0
                          local.get 4
                          i32.const 1032
                          i32.add
                          i32.const 4
                          call $fn_452
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 3
                              i32.const 536870912
                              i32.and
                              if  ;; label = @14
                                local.get 2
                                i32.const 768
                                i32.and
                                i32.const 768
                                i32.ne
                                br_if 1 (;@13;)
                                br 2 (;@12;)
                              end
                              local.get 2
                              i32.const 2048
                              i32.and
                              br_if 1 (;@12;)
                            end
                            local.get 0
                            i32.load offset=408
                            local.get 4
                            i32.load offset=1032 align=1
                            local.tee 2
                            i32.const 24
                            i32.shl
                            local.get 2
                            i32.const 65280
                            i32.and
                            i32.const 8
                            i32.shl
                            i32.or
                            local.get 2
                            i32.const 8
                            i32.shr_u
                            i32.const 65280
                            i32.and
                            local.get 2
                            i32.const 24
                            i32.shr_u
                            i32.or
                            i32.or
                            i32.eq
                            br_if 0 (;@12;)
                            local.get 0
                            i32.load offset=212
                            local.set 2
                            block  ;; label = @13
                              local.get 0
                              i32.load8_u offset=383
                              i32.const 32
                              i32.and
                              if  ;; label = @14
                                local.get 2
                                i32.const 512
                                i32.and
                                i32.eqz
                                br_if 1 (;@13;)
                                br 13 (;@1;)
                              end
                              local.get 2
                              i32.const 1024
                              i32.and
                              i32.eqz
                              br_if 12 (;@1;)
                            end
                            local.get 0
                            i32.const 39101
                            call $fn_2076
                          end
                          local.get 0
                          i32.const 33
                          i32.store offset=824
                          local.get 0
                          local.get 4
                          i32.const 1032
                          i32.add
                          i32.const 8
                          call $fn_452
                          local.get 4
                          i32.load8_u offset=1032
                          i32.const 24
                          i32.shl
                          local.tee 3
                          i32.const 0
                          i32.lt_s
                          br_if 4 (;@7;)
                          local.get 4
                          i32.load8_u offset=1035
                          local.set 6
                          local.get 4
                          i32.load8_u offset=1034
                          local.set 9
                          local.get 4
                          i32.load8_u offset=1033
                          local.set 10
                          local.get 0
                          local.get 4
                          i32.load offset=1036 align=1
                          local.tee 2
                          i32.const 24
                          i32.shl
                          local.get 2
                          i32.const 65280
                          i32.and
                          i32.const 8
                          i32.shl
                          i32.or
                          local.get 2
                          i32.const 8
                          i32.shr_u
                          i32.const 65280
                          i32.and
                          local.get 2
                          i32.const 24
                          i32.shr_u
                          i32.or
                          i32.or
                          local.tee 2
                          i32.store offset=380
                          local.get 0
                          call $fn_831
                          local.get 0
                          local.get 8
                          i32.const 4
                          call $fn_317
                          local.get 4
                          i32.load8_s offset=1032
                          i32.const 0
                          i32.lt_s
                          br_if 5 (;@6;)
                          local.get 2
                          i32.const -538968097
                          i32.and
                          local.tee 11
                          i32.const 1094795585
                          i32.sub
                          local.get 2
                          i32.const -1061101376
                          i32.and
                          i32.const 1077952576
                          i32.xor
                          i32.or
                          i32.const 1515870810
                          local.get 11
                          i32.sub
                          i32.or
                          i32.const -522133280
                          i32.and
                          br_if 6 (;@5;)
                          local.get 0
                          i32.const 65
                          i32.store offset=824
                          local.get 0
                          local.get 10
                          i32.const 16
                          i32.shl
                          local.get 6
                          i32.or
                          local.get 9
                          i32.const 8
                          i32.shl
                          i32.or
                          local.get 3
                          i32.or
                          local.tee 2
                          i32.store offset=404
                          local.get 0
                          i32.load offset=380
                          i32.const 1229209940
                          i32.eq
                          br_if 0 (;@11;)
                        end
                        local.get 0
                        i32.const 69611
                        call $fn_284
                        unreachable
                      end
                      local.get 0
                      i32.load offset=820
                      local.tee 3
                      local.get 0
                      i32.load offset=784
                      local.tee 6
                      local.get 3
                      local.get 6
                      i32.lt_u
                      select
                      local.tee 6
                      local.get 2
                      local.get 2
                      local.get 6
                      i32.gt_u
                      select
                      local.set 2
                      block  ;; label = @10
                        local.get 0
                        i32.load offset=812
                        local.tee 3
                        if  ;; label = @11
                          local.get 2
                          local.get 0
                          i32.load offset=816
                          i32.le_u
                          br_if 1 (;@10;)
                          local.get 0
                          i64.const 0
                          i64.store offset=812 align=4
                          local.get 0
                          local.get 3
                          call $via_image_encode_to_bytes_294
                        end
                        local.get 0
                        local.get 2
                        call $via_image_encode_to_bytes_788
                        local.tee 3
                        i32.eqz
                        br_if 6 (;@4;)
                        local.get 2
                        if  ;; label = @11
                          local.get 3
                          i32.const 0
                          local.get 2
                          memory.fill
                        end
                        local.get 0
                        local.get 2
                        i32.store offset=816
                        local.get 0
                        local.get 3
                        i32.store offset=812
                      end
                      local.get 0
                      local.get 3
                      local.get 2
                      call $fn_452
                      local.get 0
                      local.get 3
                      local.get 2
                      call $fn_317
                      local.get 0
                      local.get 2
                      i32.store offset=228
                      local.get 0
                      local.get 3
                      i32.store offset=224
                      local.get 0
                      local.get 0
                      i32.load offset=404
                      local.get 2
                      i32.sub
                      i32.store offset=404
                      local.get 6
                      i32.eqz
                      local.set 2
                    end
                    block  ;; label = @9
                      local.get 1
                      if  ;; label = @10
                        local.get 5
                        local.set 3
                        i32.const 0
                        local.set 5
                        br 1 (;@9;)
                      end
                      local.get 0
                      local.get 4
                      i32.store offset=236
                      i32.const 1024
                      local.set 3
                    end
                    local.get 0
                    local.get 3
                    i32.store offset=240
                    block (result i32)  ;; label = @9
                      local.get 0
                      i32.load8_u offset=440
                      i32.eqz
                      local.get 2
                      i32.or
                      i32.const 1
                      i32.and
                      i32.eqz
                      if  ;; label = @10
                        local.get 7
                        i32.load
                        i32.load8_s
                        i32.const 0
                        i32.lt_s
                        if  ;; label = @11
                          local.get 0
                          i32.const 109412
                          i32.store offset=248
                          i32.const -3
                          br 2 (;@9;)
                        end
                        local.get 0
                        i32.const 0
                        i32.store8 offset=440
                      end
                      local.get 7
                      i32.const 0
                      call $fn_1545
                    end
                    local.set 2
                    local.get 0
                    i32.load offset=240
                    local.set 3
                    local.get 0
                    i32.const 0
                    i32.store offset=240
                    local.get 3
                    local.get 5
                    i32.add
                    local.get 5
                    local.get 3
                    i32.sub
                    i32.const 1024
                    i32.add
                    local.get 1
                    select
                    local.set 5
                    block  ;; label = @9
                      local.get 2
                      if  ;; label = @10
                        local.get 2
                        i32.const 1
                        i32.eq
                        if  ;; label = @11
                          local.get 0
                          i32.const 0
                          i32.store offset=236
                          local.get 0
                          local.get 0
                          i32.load offset=208
                          i32.const 8
                          i32.or
                          i32.store offset=208
                          local.get 0
                          local.get 0
                          i32.load offset=212
                          i32.const 8
                          i32.or
                          i32.store offset=212
                          block  ;; label = @12
                            local.get 0
                            i32.load offset=228
                            i32.eqz
                            if  ;; label = @13
                              local.get 0
                              i32.load offset=404
                              i32.eqz
                              br_if 1 (;@12;)
                            end
                            local.get 0
                            i32.const 69785
                            call $fn_356
                          end
                          local.get 5
                          i32.eqz
                          br_if 2 (;@9;)
                          local.get 1
                          br_if 9 (;@2;)
                          local.get 0
                          i32.const 69633
                          call $fn_356
                          br 2 (;@9;)
                        end
                        local.get 0
                        i32.load offset=248
                        i32.eqz
                        if  ;; label = @11
                          local.get 0
                          local.get 2
                          i32.const 7
                          i32.add
                          local.tee 2
                          i32.const 9
                          i32.gt_u
                          if (result i32)  ;; label = @12
                            i32.const 62594
                          else
                            local.get 2
                            i32.const 2
                            i32.shl
                            i32.const 923016
                            i32.add
                            i32.load
                          end
                          i32.store offset=248
                        end
                        local.get 0
                        i32.load offset=248
                        local.set 2
                        local.get 1
                        br_if 7 (;@3;)
                        local.get 0
                        local.get 2
                        call $fn_356
                        br 1 (;@9;)
                      end
                      local.get 5
                      br_if 1 (;@8;)
                    end
                  end
                  local.get 4
                  i32.const 1040
                  i32.add
                  global.set 0
                  return
                end
                local.get 0
                i32.const 61547
                call $fn_284
                unreachable
              end
              local.get 0
              i32.const 109384
              call $fn_758
              unreachable
            end
            local.get 0
            i32.const 109465
            call $fn_758
            unreachable
          end
          local.get 0
          i32.const 24924
          call $fn_758
          unreachable
        end
        local.get 0
        local.get 2
        call $fn_758
        unreachable
      end
      local.get 0
      i32.const 69611
      call $fn_284
      unreachable
    end
    local.get 0
    i32.const 39101
    call $fn_758
    unreachable)
  ;; Function 3466
  ;; Public source: png_combine_row | third_party/externals/libpng/pngrutil.c | match: exact
  (func $fn_3466 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.load8_u offset=439
                  local.tee 9
                  if  ;; label = @8
                    local.get 0
                    i32.load offset=388
                    local.set 3
                    local.get 0
                    i32.load8_u offset=429
                    local.set 10
                    local.get 0
                    i32.load offset=352
                    local.set 4
                    block  ;; label = @9
                      local.get 0
                      i32.load offset=400
                      local.tee 5
                      if  ;; label = @10
                        local.get 9
                        i32.const 8
                        i32.ge_u
                        if (result i32)  ;; label = @11
                          local.get 4
                          local.get 9
                          i32.const 3
                          i32.shr_u
                          i32.mul
                        else
                          local.get 4
                          local.get 9
                          i32.mul
                          i32.const 7
                          i32.add
                          i32.const 3
                          i32.shr_u
                        end
                        local.get 5
                        i32.ne
                        br_if 1 (;@9;)
                      end
                      local.get 4
                      if  ;; label = @10
                        block (result i32)  ;; label = @11
                          local.get 4
                          local.get 9
                          i32.mul
                          local.tee 12
                          i32.const 7
                          i32.and
                          local.tee 6
                          i32.eqz
                          if  ;; label = @12
                            i32.const 0
                            local.set 5
                            i32.const 0
                            br 1 (;@11;)
                          end
                          local.get 1
                          local.get 4
                          local.get 9
                          i32.const 3
                          i32.shr_u
                          i32.mul
                          local.get 12
                          i32.const 7
                          i32.add
                          i32.const 3
                          i32.shr_u
                          local.get 9
                          i32.const 7
                          i32.gt_u
                          select
                          i32.add
                          i32.const 1
                          i32.sub
                          local.tee 5
                          i32.load8_u
                          local.set 13
                          i32.const 255
                          local.get 6
                          i32.shl
                          local.get 0
                          i32.load8_u offset=218
                          i32.const 1
                          i32.and
                          br_if 0 (;@11;)
                          drop
                          i32.const 255
                          local.get 6
                          i32.shr_u
                        end
                        local.set 11
                        local.get 3
                        i32.const 1
                        i32.add
                        local.set 3
                        local.get 0
                        i32.load8_u offset=428
                        i32.eqz
                        br_if 3 (;@7;)
                        local.get 0
                        i32.load offset=216
                        local.tee 6
                        i32.const 2
                        i32.and
                        i32.eqz
                        br_if 3 (;@7;)
                        local.get 10
                        i32.const 5
                        i32.gt_u
                        br_if 3 (;@7;)
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 2
                              br_table 0 (;@13;) 1 (;@12;) 6 (;@7;)
                            end
                            local.get 10
                            i32.const 1
                            i32.and
                            local.set 8
                            br 1 (;@11;)
                          end
                          i32.const 1
                          local.set 8
                          local.get 10
                          i32.const 1
                          i32.and
                          i32.eqz
                          br_if 4 (;@7;)
                        end
                        local.get 4
                        local.get 8
                        i32.const 3
                        local.get 10
                        i32.const 1
                        i32.add
                        i32.const 1
                        i32.shr_u
                        i32.sub
                        i32.shl
                        i32.const 7
                        i32.and
                        local.tee 12
                        i32.le_u
                        br_if 9 (;@1;)
                        local.get 9
                        i32.const 7
                        i32.le_u
                        if  ;; label = @11
                          i32.const 1
                          i32.const 2
                          local.get 9
                          i32.const 2
                          i32.eq
                          select
                          i32.const 0
                          local.get 9
                          i32.const 1
                          i32.ne
                          select
                          local.set 0
                          i32.const 8
                          local.get 9
                          i32.div_u
                          local.set 8
                          block (result i32)  ;; label = @12
                            local.get 6
                            i32.const 65536
                            i32.and
                            if  ;; label = @13
                              local.get 0
                              i32.const 12
                              i32.mul
                              i32.const 314192
                              i32.add
                              local.get 10
                              i32.const 1
                              i32.shl
                              i32.const 508
                              i32.and
                              i32.add
                              local.get 2
                              br_if 1 (;@12;)
                              drop
                              local.get 0
                              i32.const 24
                              i32.mul
                              i32.const 314048
                              i32.add
                              local.get 10
                              i32.const 2
                              i32.shl
                              i32.add
                              br 1 (;@12;)
                            end
                            local.get 0
                            i32.const 12
                            i32.mul
                            local.get 10
                            i32.const 1
                            i32.shl
                            i32.const 508
                            i32.and
                            i32.add
                            i32.const 314228
                            i32.add
                            local.get 2
                            br_if 0 (;@12;)
                            drop
                            local.get 0
                            i32.const 24
                            i32.mul
                            local.get 10
                            i32.const 2
                            i32.shl
                            i32.add
                            i32.const 314120
                            i32.add
                          end
                          i32.load
                          local.set 0
                          loop  ;; label = @12
                            local.get 0
                            i32.const 255
                            i32.and
                            local.tee 2
                            if  ;; label = @13
                              local.get 1
                              block (result i32)  ;; label = @14
                                local.get 2
                                i32.const 255
                                i32.ne
                                if  ;; label = @15
                                  local.get 0
                                  local.get 3
                                  i32.load8_u
                                  i32.and
                                  local.get 1
                                  i32.load8_u
                                  local.get 0
                                  i32.const -1
                                  i32.xor
                                  i32.and
                                  i32.or
                                  br 1 (;@14;)
                                end
                                local.get 3
                                i32.load8_u
                              end
                              i32.store8
                            end
                            local.get 4
                            local.get 8
                            i32.le_u
                            br_if 6 (;@6;)
                            local.get 0
                            i32.const 24
                            i32.rotl
                            local.set 0
                            local.get 3
                            i32.const 1
                            i32.add
                            local.set 3
                            local.get 1
                            i32.const 1
                            i32.add
                            local.set 1
                            local.get 4
                            local.get 8
                            i32.sub
                            local.set 4
                            br 0 (;@12;)
                          end
                          unreachable
                        end
                        local.get 9
                        i32.const 7
                        i32.and
                        i32.eqz
                        if  ;; label = @11
                          local.get 9
                          i32.const 3
                          i32.shr_u
                          local.tee 8
                          local.get 4
                          local.get 12
                          i32.sub
                          i32.mul
                          local.set 5
                          local.get 8
                          local.set 6
                          local.get 2
                          if  ;; label = @12
                            local.get 6
                            i32.const 6
                            local.get 10
                            i32.sub
                            i32.const 1
                            i32.shr_u
                            i32.shl
                            local.tee 0
                            local.get 5
                            local.get 0
                            local.get 5
                            i32.lt_u
                            select
                            local.set 6
                          end
                          local.get 8
                          local.get 12
                          i32.mul
                          local.tee 0
                          local.get 3
                          i32.add
                          local.set 2
                          local.get 0
                          local.get 1
                          i32.add
                          local.set 0
                          local.get 8
                          i32.const 7
                          local.get 10
                          i32.sub
                          i32.const 1
                          i32.shr_u
                          i32.shl
                          local.set 7
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  local.get 6
                                  i32.const 1
                                  i32.sub
                                  br_table 1 (;@14;) 2 (;@13;) 0 (;@15;) 3 (;@12;)
                                end
                                local.get 0
                                local.get 2
                                i32.load8_u
                                i32.store8
                                local.get 0
                                local.get 2
                                i32.load8_u offset=1
                                i32.store8 offset=1
                                local.get 0
                                local.get 2
                                i32.load8_u offset=2
                                i32.store8 offset=2
                                local.get 5
                                local.get 7
                                i32.le_u
                                br_if 13 (;@1;)
                                loop  ;; label = @15
                                  local.get 0
                                  local.get 7
                                  i32.add
                                  local.tee 0
                                  local.get 2
                                  local.get 7
                                  i32.add
                                  local.tee 2
                                  i32.load8_u
                                  i32.store8
                                  local.get 0
                                  local.get 2
                                  i32.load8_u offset=1
                                  i32.store8 offset=1
                                  local.get 0
                                  local.get 2
                                  i32.load8_u offset=2
                                  i32.store8 offset=2
                                  local.get 5
                                  local.get 7
                                  i32.sub
                                  local.tee 5
                                  local.get 7
                                  i32.gt_u
                                  br_if 0 (;@15;)
                                end
                                br 13 (;@1;)
                              end
                              local.get 0
                              local.get 2
                              i32.load8_u
                              i32.store8
                              local.get 5
                              local.get 7
                              i32.le_u
                              br_if 12 (;@1;)
                              loop  ;; label = @14
                                local.get 0
                                local.get 7
                                i32.add
                                local.tee 0
                                local.get 2
                                local.get 7
                                i32.add
                                local.tee 2
                                i32.load8_u
                                i32.store8
                                local.get 5
                                local.get 7
                                i32.sub
                                local.tee 5
                                local.get 7
                                i32.gt_u
                                br_if 0 (;@14;)
                              end
                              br 12 (;@1;)
                            end
                            loop  ;; label = @13
                              local.get 0
                              local.get 2
                              i32.load8_u
                              i32.store8
                              local.get 0
                              local.get 2
                              i32.load8_u offset=1
                              i32.store8 offset=1
                              local.get 5
                              local.get 7
                              i32.le_u
                              br_if 12 (;@1;)
                              local.get 0
                              local.get 7
                              i32.add
                              local.set 0
                              local.get 2
                              local.get 7
                              i32.add
                              local.set 2
                              local.get 5
                              local.get 7
                              i32.sub
                              local.tee 5
                              i32.const 1
                              i32.gt_u
                              br_if 0 (;@13;)
                            end
                            local.get 0
                            local.get 2
                            i32.load8_u
                            i32.store8
                            return
                          end
                          local.get 6
                          i32.const 15
                          i32.gt_u
                          br_if 6 (;@5;)
                          local.get 0
                          i32.const 1
                          i32.and
                          br_if 6 (;@5;)
                          local.get 2
                          local.get 6
                          i32.or
                          local.get 7
                          i32.or
                          i32.const 1
                          i32.and
                          br_if 6 (;@5;)
                          local.get 7
                          local.get 6
                          i32.sub
                          local.set 15
                          local.get 0
                          local.get 2
                          i32.or
                          local.get 6
                          i32.or
                          local.get 7
                          i32.or
                          i32.const 2
                          i32.and
                          i32.eqz
                          br_if 9 (;@2;)
                          local.get 6
                          local.get 6
                          i32.const 2
                          i32.sub
                          local.tee 1
                          i32.const 1
                          i32.shr_u
                          i32.const 1
                          i32.add
                          local.tee 13
                          i32.const -8
                          i32.and
                          local.tee 14
                          i32.const 1
                          i32.shl
                          local.tee 9
                          i32.sub
                          local.set 4
                          local.get 1
                          i32.const 14
                          i32.lt_u
                          local.set 12
                          loop  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  local.get 12
                                  br_if 0 (;@15;)
                                  local.get 0
                                  local.get 2
                                  i32.sub
                                  i32.const 16
                                  i32.lt_u
                                  br_if 0 (;@15;)
                                  local.get 2
                                  local.get 9
                                  i32.add
                                  local.set 3
                                  local.get 0
                                  local.get 9
                                  i32.add
                                  local.set 1
                                  i32.const 0
                                  local.set 11
                                  loop  ;; label = @16
                                    local.get 0
                                    local.get 11
                                    i32.const 1
                                    i32.shl
                                    local.tee 8
                                    i32.add
                                    local.get 2
                                    local.get 8
                                    i32.add
                                    v128.load align=2
                                    v128.store align=2
                                    local.get 11
                                    i32.const 8
                                    i32.add
                                    local.tee 11
                                    local.get 14
                                    i32.ne
                                    br_if 0 (;@16;)
                                  end
                                  local.get 4
                                  local.set 0
                                  local.get 13
                                  local.get 14
                                  i32.eq
                                  br_if 2 (;@13;)
                                  br 1 (;@14;)
                                end
                                local.get 0
                                local.set 1
                                local.get 2
                                local.set 3
                                local.get 6
                                local.set 0
                              end
                              local.get 0
                              i32.const 2
                              i32.sub
                              local.tee 10
                              i32.const 14
                              i32.and
                              i32.const 14
                              i32.ne
                              if  ;; label = @14
                                local.get 10
                                i32.const 1
                                i32.shr_u
                                i32.const 1
                                i32.add
                                i32.const 7
                                i32.and
                                local.set 8
                                i32.const 0
                                local.set 2
                                loop  ;; label = @15
                                  local.get 1
                                  local.get 3
                                  i32.load16_u
                                  i32.store16
                                  local.get 0
                                  i32.const 2
                                  i32.sub
                                  local.set 0
                                  local.get 1
                                  i32.const 2
                                  i32.add
                                  local.set 1
                                  local.get 3
                                  i32.const 2
                                  i32.add
                                  local.set 3
                                  local.get 2
                                  i32.const 1
                                  i32.add
                                  local.tee 2
                                  local.get 8
                                  i32.ne
                                  br_if 0 (;@15;)
                                end
                              end
                              local.get 10
                              i32.const 14
                              i32.lt_u
                              br_if 0 (;@13;)
                              loop  ;; label = @14
                                local.get 1
                                local.get 3
                                i32.load16_u
                                i32.store16
                                local.get 1
                                local.get 3
                                i32.load16_u offset=2
                                i32.store16 offset=2
                                local.get 1
                                local.get 3
                                i32.load16_u offset=4
                                i32.store16 offset=4
                                local.get 1
                                local.get 3
                                i32.load16_u offset=6
                                i32.store16 offset=6
                                local.get 1
                                local.get 3
                                i32.load16_u offset=8
                                i32.store16 offset=8
                                local.get 1
                                local.get 3
                                i32.load16_u offset=10
                                i32.store16 offset=10
                                local.get 1
                                local.get 3
                                i32.load16_u offset=12
                                i32.store16 offset=12
                                local.get 1
                                local.get 3
                                i32.load16_u offset=14
                                i32.store16 offset=14
                                local.get 1
                                i32.const 16
                                i32.add
                                local.set 1
                                local.get 3
                                i32.const 16
                                i32.add
                                local.set 3
                                local.get 0
                                i32.const 16
                                i32.sub
                                local.tee 0
                                br_if 0 (;@14;)
                              end
                            end
                            local.get 5
                            local.get 7
                            i32.le_u
                            br_if 11 (;@1;)
                            local.get 1
                            local.get 15
                            i32.add
                            local.set 0
                            local.get 3
                            local.get 15
                            i32.add
                            local.set 2
                            local.get 6
                            local.get 5
                            local.get 7
                            i32.sub
                            local.tee 5
                            i32.le_u
                            br_if 0 (;@12;)
                          end
                          local.get 5
                          i32.const 16
                          i32.lt_u
                          br_if 7 (;@4;)
                          local.get 1
                          local.get 3
                          i32.sub
                          i32.const 16
                          i32.lt_u
                          br_if 7 (;@4;)
                          local.get 5
                          i32.const 15
                          i32.and
                          local.set 6
                          local.get 0
                          local.get 5
                          i32.const -16
                          i32.and
                          local.tee 8
                          i32.add
                          local.set 1
                          local.get 2
                          local.get 8
                          i32.add
                          local.set 4
                          i32.const 0
                          local.set 3
                          loop  ;; label = @12
                            local.get 0
                            local.get 3
                            i32.add
                            local.get 2
                            local.get 3
                            i32.add
                            v128.load align=1
                            v128.store align=1
                            local.get 3
                            i32.const 16
                            i32.add
                            local.tee 3
                            local.get 8
                            i32.ne
                            br_if 0 (;@12;)
                          end
                          local.get 5
                          local.get 8
                          i32.eq
                          br_if 10 (;@1;)
                          br 8 (;@3;)
                        end
                        local.get 0
                        i32.const 54408
                        call $fn_284
                        unreachable
                      end
                      local.get 0
                      i32.const 38956
                      call $fn_284
                      unreachable
                    end
                    local.get 0
                    i32.const 38812
                    call $fn_284
                    unreachable
                  end
                  local.get 0
                  i32.const 39014
                  call $fn_284
                  unreachable
                end
                local.get 4
                local.get 9
                i32.const 3
                i32.shr_u
                i32.mul
                local.get 12
                i32.const 7
                i32.add
                i32.const 3
                i32.shr_u
                local.get 9
                i32.const 7
                i32.gt_u
                select
                local.tee 0
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                local.get 3
                local.get 0
                memory.copy
              end
              local.get 5
              i32.eqz
              br_if 4 (;@1;)
              local.get 5
              local.get 5
              i32.load8_u
              local.get 11
              i32.const -1
              i32.xor
              i32.and
              local.get 11
              local.get 13
              i32.and
              i32.or
              i32.store8
              br 4 (;@1;)
            end
            local.get 6
            if  ;; label = @5
              local.get 0
              local.get 2
              local.get 6
              memory.copy
            end
            local.get 5
            local.get 7
            i32.le_u
            br_if 3 (;@1;)
            loop  ;; label = @5
              local.get 2
              local.get 7
              i32.add
              local.set 2
              local.get 0
              local.get 7
              i32.add
              local.set 0
              local.get 6
              local.get 5
              local.get 7
              i32.sub
              local.tee 5
              local.get 5
              local.get 6
              i32.gt_u
              select
              local.tee 6
              if  ;; label = @6
                local.get 0
                local.get 2
                local.get 6
                memory.copy
              end
              local.get 5
              local.get 7
              i32.gt_u
              br_if 0 (;@5;)
            end
            br 3 (;@1;)
          end
          local.get 5
          local.set 6
          local.get 2
          local.set 4
          local.get 0
          local.set 1
        end
        local.get 6
        i32.const 1
        i32.sub
        local.get 6
        i32.const 7
        i32.and
        local.tee 2
        if  ;; label = @3
          i32.const 0
          local.set 0
          loop  ;; label = @4
            local.get 1
            local.get 4
            i32.load8_u
            i32.store8
            local.get 6
            i32.const 1
            i32.sub
            local.set 6
            local.get 1
            i32.const 1
            i32.add
            local.set 1
            local.get 4
            i32.const 1
            i32.add
            local.set 4
            local.get 0
            i32.const 1
            i32.add
            local.tee 0
            local.get 2
            i32.ne
            br_if 0 (;@4;)
          end
        end
        i32.const 7
        i32.lt_u
        br_if 1 (;@1;)
        loop  ;; label = @3
          local.get 1
          local.get 4
          i32.load8_u
          i32.store8
          local.get 1
          local.get 4
          i32.load8_u offset=1
          i32.store8 offset=1
          local.get 1
          local.get 4
          i32.load8_u offset=2
          i32.store8 offset=2
          local.get 1
          local.get 4
          i32.load8_u offset=3
          i32.store8 offset=3
          local.get 1
          local.get 4
          i32.load8_u offset=4
          i32.store8 offset=4
          local.get 1
          local.get 4
          i32.load8_u offset=5
          i32.store8 offset=5
          local.get 1
          local.get 4
          i32.load8_u offset=6
          i32.store8 offset=6
          local.get 1
          local.get 4
          i32.load8_u offset=7
          i32.store8 offset=7
          local.get 1
          i32.const 8
          i32.add
          local.set 1
          local.get 4
          i32.const 8
          i32.add
          local.set 4
          local.get 6
          i32.const 8
          i32.sub
          local.tee 6
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 6
      local.get 6
      i32.const 4
      i32.sub
      local.tee 1
      i32.const 2
      i32.shr_u
      i32.const 1
      i32.add
      local.tee 13
      i32.const 2147483644
      i32.and
      local.tee 14
      i32.const 2
      i32.shl
      local.tee 9
      i32.sub
      local.set 4
      local.get 1
      i32.const 12
      i32.lt_u
      local.set 12
      loop  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 12
              br_if 0 (;@5;)
              local.get 0
              local.get 2
              i32.sub
              i32.const 16
              i32.lt_u
              br_if 0 (;@5;)
              local.get 2
              local.get 9
              i32.add
              local.set 3
              local.get 0
              local.get 9
              i32.add
              local.set 1
              i32.const 0
              local.set 11
              loop  ;; label = @6
                local.get 0
                local.get 11
                i32.const 2
                i32.shl
                local.tee 8
                i32.add
                local.get 2
                local.get 8
                i32.add
                v128.load align=4
                v128.store align=4
                local.get 11
                i32.const 4
                i32.add
                local.tee 11
                local.get 14
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 4
              local.set 0
              local.get 13
              local.get 14
              i32.eq
              br_if 2 (;@3;)
              br 1 (;@4;)
            end
            local.get 0
            local.set 1
            local.get 2
            local.set 3
            local.get 6
            local.set 0
          end
          local.get 0
          i32.const 4
          i32.sub
          local.tee 10
          i32.const 28
          i32.and
          i32.const 28
          i32.ne
          if  ;; label = @4
            local.get 10
            i32.const 2
            i32.shr_u
            i32.const 1
            i32.add
            i32.const 7
            i32.and
            local.set 8
            i32.const 0
            local.set 2
            loop  ;; label = @5
              local.get 1
              local.get 3
              i32.load
              i32.store
              local.get 0
              i32.const 4
              i32.sub
              local.set 0
              local.get 1
              i32.const 4
              i32.add
              local.set 1
              local.get 3
              i32.const 4
              i32.add
              local.set 3
              local.get 2
              i32.const 1
              i32.add
              local.tee 2
              local.get 8
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 10
          i32.const 28
          i32.lt_u
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 1
            local.get 3
            i32.load
            i32.store
            local.get 1
            local.get 3
            i32.load offset=4
            i32.store offset=4
            local.get 1
            local.get 3
            i32.load offset=8
            i32.store offset=8
            local.get 1
            local.get 3
            i32.load offset=12
            i32.store offset=12
            local.get 1
            local.get 3
            i32.load offset=16
            i32.store offset=16
            local.get 1
            local.get 3
            i32.load offset=20
            i32.store offset=20
            local.get 1
            local.get 3
            i32.load offset=24
            i32.store offset=24
            local.get 1
            local.get 3
            i32.load offset=28
            i32.store offset=28
            local.get 1
            i32.const 32
            i32.add
            local.set 1
            local.get 3
            i32.const 32
            i32.add
            local.set 3
            local.get 0
            i32.const 32
            i32.sub
            local.tee 0
            br_if 0 (;@4;)
          end
        end
        local.get 5
        local.get 7
        i32.le_u
        br_if 1 (;@1;)
        local.get 1
        local.get 15
        i32.add
        local.set 0
        local.get 3
        local.get 15
        i32.add
        local.set 2
        local.get 6
        local.get 5
        local.get 7
        i32.sub
        local.tee 5
        i32.le_u
        br_if 0 (;@2;)
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 5
          i32.const 16
          i32.lt_u
          br_if 0 (;@3;)
          local.get 1
          local.get 3
          i32.sub
          i32.const 16
          i32.lt_u
          br_if 0 (;@3;)
          local.get 5
          i32.const 15
          i32.and
          local.set 6
          local.get 0
          local.get 5
          i32.const -16
          i32.and
          local.tee 8
          i32.add
          local.set 1
          local.get 2
          local.get 8
          i32.add
          local.set 4
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 0
            local.get 3
            i32.add
            local.get 2
            local.get 3
            i32.add
            v128.load align=1
            v128.store align=1
            local.get 3
            i32.const 16
            i32.add
            local.tee 3
            local.get 8
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 5
          local.get 8
          i32.eq
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 5
        local.set 6
        local.get 2
        local.set 4
        local.get 0
        local.set 1
      end
      local.get 6
      i32.const 1
      i32.sub
      local.get 6
      i32.const 7
      i32.and
      local.tee 2
      if  ;; label = @2
        i32.const 0
        local.set 0
        loop  ;; label = @3
          local.get 1
          local.get 4
          i32.load8_u
          i32.store8
          local.get 6
          i32.const 1
          i32.sub
          local.set 6
          local.get 1
          i32.const 1
          i32.add
          local.set 1
          local.get 4
          i32.const 1
          i32.add
          local.set 4
          local.get 0
          i32.const 1
          i32.add
          local.tee 0
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
      end
      i32.const 7
      i32.lt_u
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 1
        local.get 4
        i32.load8_u
        i32.store8
        local.get 1
        local.get 4
        i32.load8_u offset=1
        i32.store8 offset=1
        local.get 1
        local.get 4
        i32.load8_u offset=2
        i32.store8 offset=2
        local.get 1
        local.get 4
        i32.load8_u offset=3
        i32.store8 offset=3
        local.get 1
        local.get 4
        i32.load8_u offset=4
        i32.store8 offset=4
        local.get 1
        local.get 4
        i32.load8_u offset=5
        i32.store8 offset=5
        local.get 1
        local.get 4
        i32.load8_u offset=6
        i32.store8 offset=6
        local.get 1
        local.get 4
        i32.load8_u offset=7
        i32.store8 offset=7
        local.get 1
        i32.const 8
        i32.add
        local.set 1
        local.get 4
        i32.const 8
        i32.add
        local.set 4
        local.get 6
        i32.const 8
        i32.sub
        local.tee 6
        br_if 0 (;@2;)
      end
    end)
  ;; Function 3467
  ;; Initial table slot: 1794
  (func $fn_3467 (type 4) (param i32 i32 i32)
    local.get 0
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.store offset=188
      local.get 0
      local.get 2
      i32.const 1750
      local.get 2
      select
      i32.store offset=184
      local.get 0
      i32.load offset=180
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store offset=180
        local.get 0
        i32.const 59299
        call $via_image_encode_to_bytes_321
      end
      local.get 0
      i32.const 0
      i32.store offset=472
    end)
  ;; Function 3468
  ;; Direct callers in the API: pencil_path_make_as_winding
  (func $fn_3468 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 f32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 2
    global.set 0
    local.get 2
    local.get 1
    i32.load
    i64.load offset=52 align=4
    i64.store offset=40 align=4
    block  ;; label = @1
      local.get 2
      i32.load offset=44
      local.tee 7
      if  ;; label = @2
        local.get 2
        i32.load offset=40
        local.set 9
        local.get 2
        i32.const 48
        i32.add
        local.tee 3
        local.get 1
        i32.load
        i64.load offset=36 align=4
        i64.store align=4
        local.get 2
        i32.load offset=48
        local.get 2
        i32.load offset=52
        local.get 3
        local.get 1
        i32.load
        i64.load offset=44 align=4
        i64.store align=4
        local.get 0
        i32.const 256
        i32.add
        local.set 8
        local.get 0
        i32.const 300
        i32.add
        local.set 3
        local.get 7
        local.get 9
        i32.add
        local.set 7
        i32.const 3
        i32.shl
        i32.add
        local.set 1
        local.get 2
        i32.load offset=48
        local.get 2
        i32.load offset=52
        i32.const 2
        i32.shl
        i32.add
        local.set 10
        i32.const 0
        local.set 5
        i32.const 1
        local.set 4
        loop  ;; label = @3
          local.get 7
          i32.const 1
          i32.sub
          local.tee 7
          i32.load8_u
          local.tee 6
          i32.const 126514
          i32.add
          i32.load8_u
          local.set 11
          block  ;; label = @4
            local.get 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            local.get 1
            i32.const 8
            i32.sub
            local.tee 1
            i64.load align=4
            i64.store offset=48
            block  ;; label = @5
              local.get 0
              i32.load offset=304
              local.tee 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.load
              local.get 4
              i32.add
              i32.const 1
              i32.sub
              i32.load8_u
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=260
              local.tee 4
              i32.eqz
              br_if 4 (;@1;)
              local.get 8
              i32.load
              local.get 4
              i32.const 3
              i32.shl
              i32.add
              i32.const 8
              i32.sub
              local.get 2
              i64.load offset=48
              i64.store align=4
              br 1 (;@4;)
            end
            local.get 0
            local.get 0
            i32.load offset=260
            i32.store offset=400
            local.get 8
            local.get 2
            i32.const 48
            i32.add
            call $fn_281
            local.get 2
            i32.const 0
            i32.store8 offset=63
            local.get 3
            local.get 2
            i32.const 63
            i32.add
            call $fn_333
            local.get 0
            i32.load8_u offset=404
            i32.const 1
            i32.sub
            i32.const 255
            i32.and
            i32.const 1
            i32.le_u
            if  ;; label = @5
              local.get 0
              i32.const 0
              i32.store8 offset=404
            end
            local.get 0
            i32.const 4
            i32.store offset=392
          end
          local.get 1
          local.get 11
          i32.const 3
          i32.shl
          i32.sub
          local.set 1
          i32.const 0
          local.set 4
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 6
                        br_table 0 (;@10;) 1 (;@9;) 2 (;@8;) 3 (;@7;) 4 (;@6;) 5 (;@5;) 6 (;@4;)
                      end
                      block  ;; label = @10
                        local.get 5
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 0
                        i32.load offset=304
                        local.tee 5
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 3
                        i32.load
                        local.get 5
                        i32.add
                        i32.const 1
                        i32.sub
                        i32.load8_u
                        i32.const 5
                        i32.eq
                        br_if 0 (;@10;)
                        local.get 0
                        call $fn_398
                        local.get 2
                        i32.const 5
                        i32.store8 offset=48
                        local.get 3
                        local.get 2
                        i32.const 48
                        i32.add
                        call $fn_333
                      end
                      local.get 1
                      i32.const 8
                      i32.add
                      local.set 1
                      i32.const 0
                      local.set 5
                      i32.const 1
                      local.set 4
                      br 5 (;@4;)
                    end
                    local.get 2
                    local.get 1
                    i64.load align=4
                    i64.store offset=48
                    local.get 0
                    call $fn_398
                    local.get 8
                    local.get 2
                    i32.const 48
                    i32.add
                    call $fn_281
                    local.get 2
                    i32.const 1
                    i32.store8 offset=63
                    local.get 3
                    local.get 2
                    i32.const 63
                    i32.add
                    call $fn_333
                    local.get 0
                    local.get 0
                    i32.load offset=396
                    i32.const 1
                    i32.or
                    i32.store offset=396
                    br 4 (;@4;)
                  end
                  local.get 1
                  i64.load offset=8 align=4
                  local.set 12
                  local.get 1
                  i64.load align=4
                  local.set 13
                  local.get 0
                  call $fn_398
                  local.get 8
                  i32.const 2
                  call $fn_470
                  local.tee 6
                  local.get 13
                  i64.store offset=8 align=4
                  local.get 6
                  local.get 12
                  i64.store align=4
                  local.get 2
                  i32.const 2
                  i32.store8 offset=48
                  local.get 3
                  local.get 2
                  i32.const 48
                  i32.add
                  call $fn_333
                  local.get 0
                  local.get 0
                  i32.load offset=396
                  i32.const 2
                  i32.or
                  i32.store offset=396
                  br 3 (;@4;)
                end
                local.get 2
                local.get 1
                i64.load offset=8 align=4
                local.tee 12
                i64.store offset=32
                local.get 2
                local.get 1
                i64.load align=4
                local.tee 13
                i64.store offset=24
                local.get 10
                i32.const 4
                i32.sub
                local.tee 10
                f32.load
                local.set 15
                local.get 2
                local.get 12
                i64.store offset=16
                local.get 2
                local.get 13
                i64.store offset=8
                local.get 0
                local.get 2
                i32.const 16
                i32.add
                local.get 2
                i32.const 8
                i32.add
                local.get 15
                call $fn_607
                br 2 (;@4;)
              end
              local.get 1
              i64.load offset=16 align=4
              local.set 12
              local.get 1
              i64.load offset=8 align=4
              local.set 13
              local.get 1
              i64.load align=4
              local.set 14
              local.get 0
              call $fn_398
              local.get 8
              i32.const 3
              call $fn_470
              local.tee 6
              local.get 14
              i64.store offset=16 align=4
              local.get 6
              local.get 13
              i64.store offset=8 align=4
              local.get 6
              local.get 12
              i64.store align=4
              local.get 2
              i32.const 4
              i32.store8 offset=48
              local.get 3
              local.get 2
              i32.const 48
              i32.add
              call $fn_333
              local.get 0
              local.get 0
              i32.load offset=396
              i32.const 8
              i32.or
              i32.store offset=396
              br 1 (;@4;)
            end
            i32.const 1
            local.set 5
          end
          local.get 7
          local.get 9
          i32.gt_u
          br_if 0 (;@3;)
        end
      end
      local.get 2
      i32.const -64
      i32.sub
      global.set 0
      return
    end
    unreachable)
  ;; Function 3469
  ;; Public source: png_build_16bit_table | third_party/externals/libpng/png.c | match: exact
  (func $fn_3469 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 f64)
    local.get 1
    local.get 0
    i32.const 4
    i32.const 8
    local.get 2
    i32.sub
    local.tee 4
    i32.shl
    call $fn_1783
    local.tee 5
    i32.store
    i32.const -1
    i32.const 16
    local.get 2
    i32.sub
    i32.shl
    i32.const -1
    i32.xor
    local.set 1
    block  ;; label = @1
      local.get 3
      i32.const 95000
      i32.sub
      i32.const 10001
      i32.ge_u
      if  ;; label = @2
        local.get 3
        f64.convert_i32_s
        f64.const 0x1.4f8b588e368f1p-17 (;=1e-05;)
        f64.mul
        local.set 77
        f64.const 0x1p+0 (;=1;)
        local.get 1
        f64.convert_i32_u
        f64.div
        f64x2.splat
        local.set 15
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 5
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          local.get 0
          i32.const 512
          call $fn_693
          local.tee 3
          i32.store
          local.get 1
          i32x4.splat
          local.set 17
          v128.const i32x4 0x00000004 0x00000005 0x00000006 0x00000007
          local.set 12
          v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
          local.set 16
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 3
            local.get 2
            i32.const 1
            i32.shl
            i32.add
            local.get 15
            local.get 16
            local.get 4
            i32x4.shl
            local.get 17
            i32x4.add
            local.tee 14
            f64x2.convert_low_i32x4_u
            f64x2.mul
            local.tee 13
            f64x2.extract_lane 0
            local.get 77
            call $via_image_encode_to_bytes_334
            f64x2.splat
            local.get 13
            f64x2.extract_lane 1
            local.get 77
            call $via_image_encode_to_bytes_334
            f64x2.replace_lane 1
            v128.const i32x4 0x00000000 0x40efffe0 0x00000000 0x40efffe0
            f64x2.mul
            v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
            f64x2.add
            f64x2.floor
            local.tee 13
            f64x2.extract_lane 0
            i32.trunc_sat_f64_u
            i16x8.splat
            local.get 13
            f64x2.extract_lane 1
            i32.trunc_sat_f64_u
            i16x8.replace_lane 1
            local.get 15
            local.get 14
            local.get 15
            i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
            f64x2.convert_low_i32x4_u
            f64x2.mul
            local.tee 14
            f64x2.extract_lane 0
            local.get 77
            call $via_image_encode_to_bytes_334
            f64x2.splat
            local.get 14
            f64x2.extract_lane 1
            local.get 77
            call $via_image_encode_to_bytes_334
            f64x2.replace_lane 1
            v128.const i32x4 0x00000000 0x40efffe0 0x00000000 0x40efffe0
            f64x2.mul
            v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
            f64x2.add
            f64x2.floor
            local.tee 14
            f64x2.extract_lane 0
            i32.trunc_sat_f64_u
            i16x8.replace_lane 2
            local.get 14
            f64x2.extract_lane 1
            i32.trunc_sat_f64_u
            i16x8.replace_lane 3
            local.get 15
            local.get 12
            local.get 4
            i32x4.shl
            local.get 17
            i32x4.add
            local.tee 14
            f64x2.convert_low_i32x4_u
            f64x2.mul
            local.tee 13
            f64x2.extract_lane 0
            local.get 77
            call $via_image_encode_to_bytes_334
            f64x2.splat
            local.get 13
            f64x2.extract_lane 1
            local.get 77
            call $via_image_encode_to_bytes_334
            f64x2.replace_lane 1
            v128.const i32x4 0x00000000 0x40efffe0 0x00000000 0x40efffe0
            f64x2.mul
            v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
            f64x2.add
            f64x2.floor
            local.tee 13
            f64x2.extract_lane 0
            i32.trunc_sat_f64_u
            i16x8.replace_lane 4
            local.get 13
            f64x2.extract_lane 1
            i32.trunc_sat_f64_u
            i16x8.replace_lane 5
            local.get 15
            local.get 14
            local.get 15
            i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
            f64x2.convert_low_i32x4_u
            f64x2.mul
            local.tee 14
            f64x2.extract_lane 0
            local.get 77
            call $via_image_encode_to_bytes_334
            f64x2.splat
            local.get 14
            f64x2.extract_lane 1
            local.get 77
            call $via_image_encode_to_bytes_334
            f64x2.replace_lane 1
            v128.const i32x4 0x00000000 0x40efffe0 0x00000000 0x40efffe0
            f64x2.mul
            v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
            f64x2.add
            f64x2.floor
            local.tee 14
            f64x2.extract_lane 0
            i32.trunc_sat_f64_u
            i16x8.replace_lane 6
            local.get 14
            f64x2.extract_lane 1
            i32.trunc_sat_f64_u
            i16x8.replace_lane 7
            v128.store align=2
            local.get 16
            v128.const i32x4 0x00000008 0x00000008 0x00000008 0x00000008
            i32x4.add
            local.set 16
            local.get 12
            v128.const i32x4 0x00000008 0x00000008 0x00000008 0x00000008
            i32x4.add
            local.set 12
            local.get 2
            i32.const 8
            i32.add
            local.tee 2
            i32.const 256
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 4
          i32.shr_u
          i32.eqz
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 2
      if  ;; label = @2
        local.get 1
        i32x4.splat
        local.set 15
        i32.const 1
        local.get 2
        i32.const 15
        i32.xor
        i32.shl
        i32x4.splat
        local.set 16
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 5
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          local.get 0
          i32.const 512
          call $fn_693
          local.tee 9
          i32.store
          local.get 9
          i32.const 16
          i32.add
          local.set 10
          local.get 1
          i32x4.splat
          local.set 17
          v128.const i32x4 0x00000004 0x00000005 0x00000006 0x00000007
          local.set 14
          v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
          local.set 12
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 9
            local.get 2
            i32.const 1
            i32.shl
            local.tee 11
            i32.add
            local.get 12
            local.get 4
            i32x4.shl
            local.get 17
            i32x4.add
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            i32x4.mul
            local.get 16
            i32x4.add
            local.tee 13
            i32x4.extract_lane 0
            local.get 15
            i32x4.extract_lane 0
            local.tee 3
            i32.div_u
            i32x4.splat
            local.get 13
            i32x4.extract_lane 1
            local.get 15
            i32x4.extract_lane 1
            local.tee 6
            i32.div_u
            i32x4.replace_lane 1
            local.get 13
            i32x4.extract_lane 2
            local.get 15
            i32x4.extract_lane 2
            local.tee 7
            i32.div_u
            i32x4.replace_lane 2
            local.get 13
            i32x4.extract_lane 3
            local.get 15
            i32x4.extract_lane 3
            local.tee 8
            i32.div_u
            i32x4.replace_lane 3
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            v128.and
            local.get 14
            local.get 4
            i32x4.shl
            local.get 17
            i32x4.add
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            i32x4.mul
            local.get 16
            i32x4.add
            local.tee 13
            i32x4.extract_lane 0
            local.get 3
            i32.div_u
            i32x4.splat
            local.get 13
            i32x4.extract_lane 1
            local.get 6
            i32.div_u
            i32x4.replace_lane 1
            local.get 13
            i32x4.extract_lane 2
            local.get 7
            i32.div_u
            i32x4.replace_lane 2
            local.get 13
            i32x4.extract_lane 3
            local.get 8
            i32.div_u
            i32x4.replace_lane 3
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            v128.and
            i16x8.narrow_i32x4_u
            v128.store align=2
            local.get 10
            local.get 11
            i32.add
            local.get 12
            v128.const i32x4 0x00000008 0x00000008 0x00000008 0x00000008
            i32x4.add
            local.get 4
            i32x4.shl
            local.get 17
            i32x4.add
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            i32x4.mul
            local.get 16
            i32x4.add
            local.tee 13
            i32x4.extract_lane 0
            local.get 3
            i32.div_u
            i32x4.splat
            local.get 13
            i32x4.extract_lane 1
            local.get 6
            i32.div_u
            i32x4.replace_lane 1
            local.get 13
            i32x4.extract_lane 2
            local.get 7
            i32.div_u
            i32x4.replace_lane 2
            local.get 13
            i32x4.extract_lane 3
            local.get 8
            i32.div_u
            i32x4.replace_lane 3
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            v128.and
            local.get 14
            v128.const i32x4 0x00000008 0x00000008 0x00000008 0x00000008
            i32x4.add
            local.get 4
            i32x4.shl
            local.get 17
            i32x4.add
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            i32x4.mul
            local.get 16
            i32x4.add
            local.tee 13
            i32x4.extract_lane 0
            local.get 3
            i32.div_u
            i32x4.splat
            local.get 13
            i32x4.extract_lane 1
            local.get 6
            i32.div_u
            i32x4.replace_lane 1
            local.get 13
            i32x4.extract_lane 2
            local.get 7
            i32.div_u
            i32x4.replace_lane 2
            local.get 13
            i32x4.extract_lane 3
            local.get 8
            i32.div_u
            i32x4.replace_lane 3
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            v128.and
            i16x8.narrow_i32x4_u
            v128.store align=2
            local.get 12
            v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
            i32x4.add
            local.set 12
            local.get 14
            v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
            i32x4.add
            local.set 14
            local.get 2
            i32.const 16
            i32.add
            local.tee 2
            i32.const 256
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 4
          i32.shr_u
          i32.eqz
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      v128.const i32x4 0x000000fc 0x000000fd 0x000000fe 0x000000ff
      local.get 4
      i32x4.shl
      local.set 15
      v128.const i32x4 0x000000f8 0x000000f9 0x000000fa 0x000000fb
      local.get 4
      i32x4.shl
      local.set 16
      v128.const i32x4 0x000000f4 0x000000f5 0x000000f6 0x000000f7
      local.get 4
      i32x4.shl
      local.set 17
      v128.const i32x4 0x000000f0 0x000000f1 0x000000f2 0x000000f3
      local.get 4
      i32x4.shl
      local.set 14
      v128.const i32x4 0x000000ec 0x000000ed 0x000000ee 0x000000ef
      local.get 4
      i32x4.shl
      local.set 13
      v128.const i32x4 0x000000e8 0x000000e9 0x000000ea 0x000000eb
      local.get 4
      i32x4.shl
      local.set 18
      v128.const i32x4 0x000000e4 0x000000e5 0x000000e6 0x000000e7
      local.get 4
      i32x4.shl
      local.set 19
      v128.const i32x4 0x000000e0 0x000000e1 0x000000e2 0x000000e3
      local.get 4
      i32x4.shl
      local.set 20
      v128.const i32x4 0x000000dc 0x000000dd 0x000000de 0x000000df
      local.get 4
      i32x4.shl
      local.set 21
      v128.const i32x4 0x000000d8 0x000000d9 0x000000da 0x000000db
      local.get 4
      i32x4.shl
      local.set 22
      v128.const i32x4 0x000000d4 0x000000d5 0x000000d6 0x000000d7
      local.get 4
      i32x4.shl
      local.set 23
      v128.const i32x4 0x000000d0 0x000000d1 0x000000d2 0x000000d3
      local.get 4
      i32x4.shl
      local.set 24
      v128.const i32x4 0x000000cc 0x000000cd 0x000000ce 0x000000cf
      local.get 4
      i32x4.shl
      local.set 25
      v128.const i32x4 0x000000c8 0x000000c9 0x000000ca 0x000000cb
      local.get 4
      i32x4.shl
      local.set 26
      v128.const i32x4 0x000000c4 0x000000c5 0x000000c6 0x000000c7
      local.get 4
      i32x4.shl
      local.set 27
      v128.const i32x4 0x000000c0 0x000000c1 0x000000c2 0x000000c3
      local.get 4
      i32x4.shl
      local.set 28
      v128.const i32x4 0x000000bc 0x000000bd 0x000000be 0x000000bf
      local.get 4
      i32x4.shl
      local.set 29
      v128.const i32x4 0x000000b8 0x000000b9 0x000000ba 0x000000bb
      local.get 4
      i32x4.shl
      local.set 30
      v128.const i32x4 0x000000b4 0x000000b5 0x000000b6 0x000000b7
      local.get 4
      i32x4.shl
      local.set 31
      v128.const i32x4 0x000000b0 0x000000b1 0x000000b2 0x000000b3
      local.get 4
      i32x4.shl
      local.set 32
      v128.const i32x4 0x000000ac 0x000000ad 0x000000ae 0x000000af
      local.get 4
      i32x4.shl
      local.set 33
      v128.const i32x4 0x000000a8 0x000000a9 0x000000aa 0x000000ab
      local.get 4
      i32x4.shl
      local.set 34
      v128.const i32x4 0x000000a4 0x000000a5 0x000000a6 0x000000a7
      local.get 4
      i32x4.shl
      local.set 35
      v128.const i32x4 0x000000a0 0x000000a1 0x000000a2 0x000000a3
      local.get 4
      i32x4.shl
      local.set 36
      v128.const i32x4 0x0000009c 0x0000009d 0x0000009e 0x0000009f
      local.get 4
      i32x4.shl
      local.set 37
      v128.const i32x4 0x00000098 0x00000099 0x0000009a 0x0000009b
      local.get 4
      i32x4.shl
      local.set 38
      v128.const i32x4 0x00000094 0x00000095 0x00000096 0x00000097
      local.get 4
      i32x4.shl
      local.set 39
      v128.const i32x4 0x00000090 0x00000091 0x00000092 0x00000093
      local.get 4
      i32x4.shl
      local.set 40
      v128.const i32x4 0x0000008c 0x0000008d 0x0000008e 0x0000008f
      local.get 4
      i32x4.shl
      local.set 41
      v128.const i32x4 0x00000088 0x00000089 0x0000008a 0x0000008b
      local.get 4
      i32x4.shl
      local.set 42
      v128.const i32x4 0x00000084 0x00000085 0x00000086 0x00000087
      local.get 4
      i32x4.shl
      local.set 43
      v128.const i32x4 0x00000080 0x00000081 0x00000082 0x00000083
      local.get 4
      i32x4.shl
      local.set 44
      v128.const i32x4 0x0000007c 0x0000007d 0x0000007e 0x0000007f
      local.get 4
      i32x4.shl
      local.set 45
      v128.const i32x4 0x00000078 0x00000079 0x0000007a 0x0000007b
      local.get 4
      i32x4.shl
      local.set 46
      v128.const i32x4 0x00000074 0x00000075 0x00000076 0x00000077
      local.get 4
      i32x4.shl
      local.set 47
      v128.const i32x4 0x00000070 0x00000071 0x00000072 0x00000073
      local.get 4
      i32x4.shl
      local.set 48
      v128.const i32x4 0x0000006c 0x0000006d 0x0000006e 0x0000006f
      local.get 4
      i32x4.shl
      local.set 49
      v128.const i32x4 0x00000068 0x00000069 0x0000006a 0x0000006b
      local.get 4
      i32x4.shl
      local.set 50
      v128.const i32x4 0x00000064 0x00000065 0x00000066 0x00000067
      local.get 4
      i32x4.shl
      local.set 51
      v128.const i32x4 0x00000060 0x00000061 0x00000062 0x00000063
      local.get 4
      i32x4.shl
      local.set 52
      v128.const i32x4 0x0000005c 0x0000005d 0x0000005e 0x0000005f
      local.get 4
      i32x4.shl
      local.set 53
      v128.const i32x4 0x00000058 0x00000059 0x0000005a 0x0000005b
      local.get 4
      i32x4.shl
      local.set 54
      v128.const i32x4 0x00000054 0x00000055 0x00000056 0x00000057
      local.get 4
      i32x4.shl
      local.set 55
      v128.const i32x4 0x00000050 0x00000051 0x00000052 0x00000053
      local.get 4
      i32x4.shl
      local.set 56
      v128.const i32x4 0x0000004c 0x0000004d 0x0000004e 0x0000004f
      local.get 4
      i32x4.shl
      local.set 57
      v128.const i32x4 0x00000048 0x00000049 0x0000004a 0x0000004b
      local.get 4
      i32x4.shl
      local.set 58
      v128.const i32x4 0x00000044 0x00000045 0x00000046 0x00000047
      local.get 4
      i32x4.shl
      local.set 59
      v128.const i32x4 0x00000040 0x00000041 0x00000042 0x00000043
      local.get 4
      i32x4.shl
      local.set 60
      v128.const i32x4 0x0000003c 0x0000003d 0x0000003e 0x0000003f
      local.get 4
      i32x4.shl
      local.set 61
      v128.const i32x4 0x00000038 0x00000039 0x0000003a 0x0000003b
      local.get 4
      i32x4.shl
      local.set 62
      v128.const i32x4 0x00000034 0x00000035 0x00000036 0x00000037
      local.get 4
      i32x4.shl
      local.set 63
      v128.const i32x4 0x00000030 0x00000031 0x00000032 0x00000033
      local.get 4
      i32x4.shl
      local.set 64
      v128.const i32x4 0x0000002c 0x0000002d 0x0000002e 0x0000002f
      local.get 4
      i32x4.shl
      local.set 65
      v128.const i32x4 0x00000028 0x00000029 0x0000002a 0x0000002b
      local.get 4
      i32x4.shl
      local.set 66
      v128.const i32x4 0x00000024 0x00000025 0x00000026 0x00000027
      local.get 4
      i32x4.shl
      local.set 67
      v128.const i32x4 0x00000020 0x00000021 0x00000022 0x00000023
      local.get 4
      i32x4.shl
      local.set 68
      v128.const i32x4 0x0000001c 0x0000001d 0x0000001e 0x0000001f
      local.get 4
      i32x4.shl
      local.set 69
      v128.const i32x4 0x00000018 0x00000019 0x0000001a 0x0000001b
      local.get 4
      i32x4.shl
      local.set 70
      v128.const i32x4 0x00000014 0x00000015 0x00000016 0x00000017
      local.get 4
      i32x4.shl
      local.set 71
      v128.const i32x4 0x00000010 0x00000011 0x00000012 0x00000013
      local.get 4
      i32x4.shl
      local.set 72
      v128.const i32x4 0x0000000c 0x0000000d 0x0000000e 0x0000000f
      local.get 4
      i32x4.shl
      local.set 73
      v128.const i32x4 0x00000008 0x00000009 0x0000000a 0x0000000b
      local.get 4
      i32x4.shl
      local.set 74
      v128.const i32x4 0x00000004 0x00000005 0x00000006 0x00000007
      local.get 4
      i32x4.shl
      local.set 75
      v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
      local.get 4
      i32x4.shl
      local.set 76
      i32.const 0
      local.set 3
      loop  ;; label = @2
        local.get 5
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.get 0
        i32.const 512
        call $fn_693
        local.tee 1
        i32.store
        local.get 1
        local.get 16
        local.get 3
        i32x4.splat
        local.tee 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        local.get 15
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        i16x8.narrow_i32x4_u
        v128.store offset=496 align=2
        local.get 1
        local.get 14
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        local.get 17
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        i16x8.narrow_i32x4_u
        v128.store offset=480 align=2
        local.get 1
        local.get 18
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        local.get 13
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        i16x8.narrow_i32x4_u
        v128.store offset=464 align=2
        local.get 1
        local.get 20
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        local.get 19
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        i16x8.narrow_i32x4_u
        v128.store offset=448 align=2
        local.get 1
        local.get 22
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        local.get 21
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        i16x8.narrow_i32x4_u
        v128.store offset=432 align=2
        local.get 1
        local.get 24
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        local.get 23
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        i16x8.narrow_i32x4_u
        v128.store offset=416 align=2
        local.get 1
        local.get 26
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        local.get 25
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        i16x8.narrow_i32x4_u
        v128.store offset=400 align=2
        local.get 1
        local.get 28
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        local.get 27
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        i16x8.narrow_i32x4_u
        v128.store offset=384 align=2
        local.get 1
        local.get 30
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        local.get 29
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        i16x8.narrow_i32x4_u
        v128.store offset=368 align=2
        local.get 1
        local.get 32
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        local.get 31
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        i16x8.narrow_i32x4_u
        v128.store offset=352 align=2
        local.get 1
        local.get 34
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        local.get 33
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        i16x8.narrow_i32x4_u
        v128.store offset=336 align=2
        local.get 1
        local.get 36
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        local.get 35
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        i16x8.narrow_i32x4_u
        v128.store offset=320 align=2
        local.get 1
        local.get 38
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        local.get 37
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        i16x8.narrow_i32x4_u
        v128.store offset=304 align=2
        local.get 1
        local.get 40
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        local.get 39
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        i16x8.narrow_i32x4_u
        v128.store offset=288 align=2
        local.get 1
        local.get 42
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        local.get 41
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        i16x8.narrow_i32x4_u
        v128.store offset=272 align=2
        local.get 1
        local.get 44
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        local.get 43
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        i16x8.narrow_i32x4_u
        v128.store offset=256 align=2
        local.get 1
        local.get 46
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        local.get 45
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        i16x8.narrow_i32x4_u
        v128.store offset=240 align=2
        local.get 1
        local.get 48
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        local.get 47
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        i16x8.narrow_i32x4_u
        v128.store offset=224 align=2
        local.get 1
        local.get 50
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        local.get 49
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        i16x8.narrow_i32x4_u
        v128.store offset=208 align=2
        local.get 1
        local.get 52
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        local.get 51
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        i16x8.narrow_i32x4_u
        v128.store offset=192 align=2
        local.get 1
        local.get 54
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        local.get 53
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        i16x8.narrow_i32x4_u
        v128.store offset=176 align=2
        local.get 1
        local.get 56
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        local.get 55
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        i16x8.narrow_i32x4_u
        v128.store offset=160 align=2
        local.get 1
        local.get 58
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        local.get 57
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        i16x8.narrow_i32x4_u
        v128.store offset=144 align=2
        local.get 1
        local.get 60
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        local.get 59
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        i16x8.narrow_i32x4_u
        v128.store offset=128 align=2
        local.get 1
        local.get 62
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        local.get 61
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        i16x8.narrow_i32x4_u
        v128.store offset=112 align=2
        local.get 1
        local.get 64
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        local.get 63
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        i16x8.narrow_i32x4_u
        v128.store offset=96 align=2
        local.get 1
        local.get 66
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        local.get 65
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        i16x8.narrow_i32x4_u
        v128.store offset=80 align=2
        local.get 1
        local.get 68
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        local.get 67
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        i16x8.narrow_i32x4_u
        v128.store offset=64 align=2
        local.get 1
        local.get 70
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        local.get 69
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        i16x8.narrow_i32x4_u
        v128.store offset=48 align=2
        local.get 1
        local.get 72
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        local.get 71
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        i16x8.narrow_i32x4_u
        v128.store offset=32 align=2
        local.get 1
        local.get 74
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        local.get 73
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        i16x8.narrow_i32x4_u
        v128.store offset=16 align=2
        local.get 1
        local.get 76
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        local.get 75
        local.get 12
        i32x4.add
        v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
        v128.and
        i16x8.narrow_i32x4_u
        v128.store align=2
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 4
        i32.shr_u
        i32.eqz
        br_if 0 (;@2;)
      end
    end)
  ;; Function 3470
  ;; Public source: png_reciprocal2 | third_party/externals/libpng/png.c | match: exact
  (func $fn_3470 (type 3) (param i32 i32) (result i32)
    (local f64)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      f64.const 0x1.c6bf52634p+49 (;=1e+15;)
      local.get 0
      f64.convert_i32_s
      f64.div
      local.get 1
      f64.convert_i32_s
      f64.div
      f64.const 0x1p-1 (;=0.5;)
      f64.add
      f64.floor
      local.tee 2
      f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
      f64.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      f64.const -0x1p+31 (;=-2.14748e+09;)
      f64.ge
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.trunc_sat_f64_s
      return
    end
    i32.const 0)
  ;; Function 3471
  ;; Public source: png_check_fp_string | third_party/externals/libpng/png.c | match: exact
  (func $fn_3471 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 0
    i32.store offset=12
    local.get 2
    i32.const 0
    i32.store offset=8
    block  ;; label = @1
      local.get 0
      local.get 1
      local.get 2
      i32.const 12
      i32.add
      local.get 2
      i32.const 8
      i32.add
      call $fn_3472
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.load offset=8
      local.tee 4
      i32.ne
      if  ;; label = @2
        local.get 0
        local.get 4
        i32.add
        i32.load8_u
        br_if 1 (;@1;)
      end
      local.get 2
      i32.load offset=12
      local.set 3
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 3)
  ;; Function 3472
  ;; Public source: png_check_fp_number | third_party/externals/libpng/png.c | match: exact
  (func $fn_3472 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 2
    i32.load
    local.set 4
    block  ;; label = @1
      local.get 3
      i32.load
      local.tee 6
      local.get 1
      i32.ge_u
      br_if 0 (;@1;)
      loop  ;; label = @2
        i32.const 4
        local.set 5
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 0
                    local.get 6
                    i32.add
                    i32.load8_u
                    i32.const 43
                    i32.sub
                    br_table 5 (;@3;) 7 (;@1;) 0 (;@8;) 1 (;@7;) 7 (;@1;) 2 (;@6;) 3 (;@5;) 3 (;@5;) 3 (;@5;) 3 (;@5;) 3 (;@5;) 3 (;@5;) 3 (;@5;) 3 (;@5;) 3 (;@5;) 7 (;@1;) 7 (;@1;) 7 (;@1;) 7 (;@1;) 7 (;@1;) 7 (;@1;) 7 (;@1;) 7 (;@1;) 7 (;@1;) 7 (;@1;) 7 (;@1;) 4 (;@4;) 7 (;@1;) 7 (;@1;) 7 (;@1;) 7 (;@1;) 7 (;@1;) 7 (;@1;) 7 (;@1;) 7 (;@1;) 7 (;@1;) 7 (;@1;) 7 (;@1;) 7 (;@1;) 7 (;@1;) 7 (;@1;) 7 (;@1;) 7 (;@1;) 7 (;@1;) 7 (;@1;) 7 (;@1;) 7 (;@1;) 7 (;@1;) 7 (;@1;) 7 (;@1;) 7 (;@1;) 7 (;@1;) 7 (;@1;) 7 (;@1;) 7 (;@1;) 7 (;@1;) 7 (;@1;) 7 (;@1;) 4 (;@4;) 7 (;@1;)
                  end
                  i32.const 132
                  local.set 5
                  br 4 (;@3;)
                end
                i32.const 16
                local.set 5
                br 3 (;@3;)
              end
              i32.const 8
              local.set 5
              br 2 (;@3;)
            end
            i32.const 264
            local.set 5
            br 1 (;@3;)
          end
          i32.const 32
          local.set 5
        end
        block (result i32)  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 5
                          i32.const 60
                          i32.and
                          local.get 4
                          i32.const 3
                          i32.and
                          i32.or
                          i32.const 4
                          i32.sub
                          br_table 0 (;@11;) 10 (;@1;) 6 (;@5;) 10 (;@1;) 2 (;@9;) 4 (;@7;) 7 (;@4;) 10 (;@1;) 10 (;@1;) 10 (;@1;) 10 (;@1;) 10 (;@1;) 1 (;@10;) 10 (;@1;) 10 (;@1;) 10 (;@1;) 10 (;@1;) 10 (;@1;) 10 (;@1;) 10 (;@1;) 10 (;@1;) 10 (;@1;) 10 (;@1;) 10 (;@1;) 10 (;@1;) 10 (;@1;) 10 (;@1;) 10 (;@1;) 3 (;@8;) 5 (;@6;) 10 (;@1;)
                        end
                        local.get 4
                        i32.const 60
                        i32.and
                        br_if 9 (;@1;)
                        local.get 4
                        local.get 5
                        i32.or
                        br 7 (;@3;)
                      end
                      local.get 4
                      i32.const 16
                      i32.and
                      br_if 8 (;@1;)
                      local.get 4
                      local.get 5
                      i32.or
                      local.get 4
                      i32.const 8
                      i32.and
                      br_if 6 (;@3;)
                      drop
                      local.get 4
                      i32.const 448
                      i32.and
                      local.get 5
                      i32.or
                      i32.const 1
                      i32.or
                      br 6 (;@3;)
                    end
                    local.get 4
                    i32.const 384
                    i32.and
                    i32.const 17
                    i32.or
                    local.get 4
                    local.get 4
                    i32.const 16
                    i32.and
                    select
                    local.get 5
                    i32.or
                    i32.const 64
                    i32.or
                    br 5 (;@3;)
                  end
                  local.get 4
                  i32.const 8
                  i32.and
                  i32.eqz
                  br_if 6 (;@1;)
                  local.get 4
                  i32.const 448
                  i32.and
                  i32.const 2
                  i32.or
                  br 4 (;@3;)
                end
                local.get 4
                local.get 5
                i32.or
                i32.const 64
                i32.or
                br 3 (;@3;)
              end
              local.get 4
              i32.const 8
              i32.and
              i32.eqz
              br_if 4 (;@1;)
              local.get 4
              i32.const 448
              i32.and
              i32.const 2
              i32.or
              br 2 (;@3;)
            end
            local.get 4
            i32.const 60
            i32.and
            br_if 3 (;@1;)
            local.get 4
            i32.const 4
            i32.or
            br 1 (;@3;)
          end
          local.get 4
          i32.const 72
          i32.or
        end
        local.set 4
        local.get 6
        i32.const 1
        i32.add
        local.tee 6
        local.get 1
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 1
      local.set 6
    end
    local.get 2
    local.get 4
    i32.store
    local.get 3
    local.get 6
    i32.store
    local.get 4
    i32.const 3
    i32.shr_u
    i32.const 1
    i32.and)
  ;; Function 3473
  (func $fn_3473 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 f32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 2
    global.set 0
    local.get 2
    local.get 1
    i32.load
    i64.load offset=52 align=4
    i64.store offset=40 align=4
    block  ;; label = @1
      local.get 2
      i32.load offset=44
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=40
      local.set 8
      local.get 2
      i32.const 48
      i32.add
      local.tee 5
      local.get 1
      i32.load
      i64.load offset=36 align=4
      i64.store align=4
      local.get 2
      i32.load offset=48
      local.get 2
      i32.load offset=52
      local.get 5
      local.get 1
      i32.load
      i64.load offset=44 align=4
      i64.store align=4
      local.get 0
      i32.const 300
      i32.add
      local.set 5
      local.get 0
      i32.const 256
      i32.add
      local.set 7
      local.get 4
      local.get 8
      i32.add
      local.set 4
      i32.const 3
      i32.shl
      i32.add
      i32.const 8
      i32.sub
      local.set 1
      local.get 2
      i32.load offset=48
      local.get 2
      i32.load offset=52
      i32.const 2
      i32.shl
      i32.add
      local.set 6
      loop  ;; label = @2
        local.get 1
        local.get 4
        i32.const 1
        i32.sub
        local.tee 4
        i32.load8_u
        local.tee 3
        i32.const 126514
        i32.add
        i32.load8_u
        i32.const 3
        i32.shl
        i32.sub
        local.set 1
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 3
                  br_table 6 (;@1;) 0 (;@7;) 1 (;@6;) 2 (;@5;) 3 (;@4;) 4 (;@3;)
                end
                local.get 2
                local.get 1
                i64.load align=4
                i64.store offset=48
                local.get 0
                call $fn_398
                local.get 7
                local.get 2
                i32.const 48
                i32.add
                call $fn_281
                local.get 2
                i32.const 1
                i32.store8 offset=63
                local.get 5
                local.get 2
                i32.const 63
                i32.add
                call $fn_333
                local.get 0
                local.get 0
                i32.load offset=396
                i32.const 1
                i32.or
                i32.store offset=396
                br 3 (;@3;)
              end
              local.get 1
              i64.load offset=8 align=4
              local.set 9
              local.get 1
              i64.load align=4
              local.set 10
              local.get 0
              call $fn_398
              local.get 7
              i32.const 2
              call $fn_470
              local.tee 3
              local.get 10
              i64.store offset=8 align=4
              local.get 3
              local.get 9
              i64.store align=4
              local.get 2
              i32.const 2
              i32.store8 offset=48
              local.get 5
              local.get 2
              i32.const 48
              i32.add
              call $fn_333
              local.get 0
              local.get 0
              i32.load offset=396
              i32.const 2
              i32.or
              i32.store offset=396
              br 2 (;@3;)
            end
            local.get 2
            local.get 1
            i64.load offset=8 align=4
            local.tee 9
            i64.store offset=32
            local.get 2
            local.get 1
            i64.load align=4
            local.tee 10
            i64.store offset=24
            local.get 6
            i32.const 4
            i32.sub
            local.tee 6
            f32.load
            local.set 12
            local.get 2
            local.get 9
            i64.store offset=16
            local.get 2
            local.get 10
            i64.store offset=8
            local.get 0
            local.get 2
            i32.const 16
            i32.add
            local.get 2
            i32.const 8
            i32.add
            local.get 12
            call $fn_607
            br 1 (;@3;)
          end
          local.get 1
          i64.load offset=16 align=4
          local.set 9
          local.get 1
          i64.load offset=8 align=4
          local.set 10
          local.get 1
          i64.load align=4
          local.set 11
          local.get 0
          call $fn_398
          local.get 7
          i32.const 3
          call $fn_470
          local.tee 3
          local.get 11
          i64.store offset=16 align=4
          local.get 3
          local.get 10
          i64.store offset=8 align=4
          local.get 3
          local.get 9
          i64.store align=4
          local.get 2
          i32.const 4
          i32.store8 offset=48
          local.get 5
          local.get 2
          i32.const 48
          i32.add
          call $fn_333
          local.get 0
          local.get 0
          i32.load offset=396
          i32.const 8
          i32.or
          i32.store offset=396
        end
        local.get 4
        local.get 8
        i32.gt_u
        br_if 0 (;@2;)
      end
    end
    local.get 2
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 3474
  ;; Public source: png_handle_as_unknown | third_party/externals/libpng/png.c | match: exact
  (func $fn_3474 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=716
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=720
      local.tee 3
      local.get 2
      i32.const 5
      i32.mul
      i32.add
      local.set 0
      loop  ;; label = @2
        local.get 1
        i32.load align=1
        local.get 0
        i32.const 5
        i32.sub
        local.tee 2
        i32.load align=1
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.const 1
          i32.sub
          i32.load8_u
          return
        end
        local.get 2
        local.tee 0
        local.get 3
        i32.gt_u
        br_if 0 (;@2;)
      end
    end
    i32.const 0)
  ;; Function 3475
  ;; Public source: png_destroy_info_struct | third_party/externals/libpng/png.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_3475 (type 2) (param i32 i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 0
      i32.store
      local.get 0
      local.get 2
      i32.const 65535
      i32.const -1
      call $via_image_encode_to_bytes_1544
      local.get 2
      i32.const 0
      i32.const 276
      memory.fill
      local.get 0
      local.get 2
      call $via_image_encode_to_bytes_294
    end)
  ;; Function 3476
  ;; Public source: Cr_z_inflate_table | third_party/externals/zlib/inftrees.c | match: exact
  (func $fn_3476 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 6
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=48
    local.get 6
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=32
    block  ;; label = @1
      block  ;; label = @2
        block (result i32)  ;; label = @3
          block  ;; label = @4
            block (result i32)  ;; label = @5
              local.get 2
              if  ;; label = @6
                local.get 2
                i32.const 4
                i32.ge_u
                if  ;; label = @7
                  local.get 1
                  i32.const 6
                  i32.add
                  local.set 8
                  local.get 1
                  i32.const 4
                  i32.add
                  local.set 13
                  local.get 1
                  i32.const 2
                  i32.add
                  local.set 11
                  local.get 2
                  i32.const -4
                  i32.and
                  local.set 12
                  loop  ;; label = @8
                    local.get 6
                    i32.const 32
                    i32.add
                    local.tee 15
                    local.get 1
                    local.get 10
                    i32.const 1
                    i32.shl
                    local.tee 9
                    i32.add
                    i32.load16_u
                    i32.const 1
                    i32.shl
                    i32.add
                    local.tee 17
                    local.get 17
                    i32.load16_u
                    i32.const 1
                    i32.add
                    i32.store16
                    local.get 9
                    local.get 11
                    i32.add
                    i32.load16_u
                    i32.const 1
                    i32.shl
                    local.get 15
                    i32.add
                    local.tee 17
                    local.get 17
                    i32.load16_u
                    i32.const 1
                    i32.add
                    i32.store16
                    local.get 9
                    local.get 13
                    i32.add
                    i32.load16_u
                    i32.const 1
                    i32.shl
                    local.get 15
                    i32.add
                    local.tee 17
                    local.get 17
                    i32.load16_u
                    i32.const 1
                    i32.add
                    i32.store16
                    local.get 8
                    local.get 9
                    i32.add
                    i32.load16_u
                    i32.const 1
                    i32.shl
                    local.get 15
                    i32.add
                    local.tee 9
                    local.get 9
                    i32.load16_u
                    i32.const 1
                    i32.add
                    i32.store16
                    local.get 10
                    i32.const 4
                    i32.add
                    local.set 10
                    local.get 14
                    i32.const 4
                    i32.add
                    local.tee 14
                    local.get 12
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 2
                i32.const 3
                i32.and
                local.tee 9
                if  ;; label = @7
                  loop  ;; label = @8
                    local.get 6
                    i32.const 32
                    i32.add
                    local.get 1
                    local.get 10
                    i32.const 1
                    i32.shl
                    i32.add
                    i32.load16_u
                    i32.const 1
                    i32.shl
                    i32.add
                    local.tee 8
                    local.get 8
                    i32.load16_u
                    i32.const 1
                    i32.add
                    i32.store16
                    local.get 10
                    i32.const 1
                    i32.add
                    local.set 10
                    local.get 7
                    i32.const 1
                    i32.add
                    local.tee 7
                    local.get 9
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 4
                i32.load
                local.tee 10
                local.get 6
                i32.load16_u offset=62
                local.tee 16
                i32.eqz
                br_if 1 (;@5;)
                drop
                i32.const 15
                local.set 11
                br 2 (;@4;)
              end
              local.get 4
              i32.load
            end
            local.set 10
            i32.const 0
            local.set 16
            local.get 6
            i32.load16_u offset=60
            if  ;; label = @5
              i32.const 14
              local.set 11
              br 1 (;@4;)
            end
            local.get 6
            i32.load16_u offset=58
            if  ;; label = @5
              i32.const 13
              local.set 11
              br 1 (;@4;)
            end
            local.get 6
            i32.load16_u offset=56
            if  ;; label = @5
              i32.const 12
              local.set 11
              br 1 (;@4;)
            end
            local.get 6
            i32.load16_u offset=54
            if  ;; label = @5
              i32.const 11
              local.set 11
              br 1 (;@4;)
            end
            local.get 6
            i32.load16_u offset=52
            if  ;; label = @5
              i32.const 10
              local.set 11
              br 1 (;@4;)
            end
            local.get 6
            i32.load16_u offset=50
            if  ;; label = @5
              i32.const 9
              local.set 11
              br 1 (;@4;)
            end
            local.get 6
            i32.load16_u offset=48
            if  ;; label = @5
              i32.const 8
              local.set 11
              br 1 (;@4;)
            end
            local.get 6
            i32.load16_u offset=46
            if  ;; label = @5
              i32.const 7
              local.set 11
              br 1 (;@4;)
            end
            local.get 6
            i32.load16_u offset=44
            if  ;; label = @5
              i32.const 6
              local.set 11
              br 1 (;@4;)
            end
            local.get 6
            i32.load16_u offset=42
            if  ;; label = @5
              i32.const 5
              local.set 11
              br 1 (;@4;)
            end
            local.get 6
            i32.load16_u offset=40
            if  ;; label = @5
              i32.const 4
              local.set 11
              br 1 (;@4;)
            end
            local.get 6
            i32.load16_u offset=38
            if  ;; label = @5
              i32.const 3
              local.set 11
              br 1 (;@4;)
            end
            local.get 6
            i32.load16_u offset=36
            if  ;; label = @5
              i32.const 2
              local.set 11
              br 1 (;@4;)
            end
            local.get 6
            i32.load16_u offset=34
            i32.eqz
            if  ;; label = @5
              local.get 3
              local.get 3
              i32.load
              local.tee 0
              i32.const 4
              i32.add
              i32.store
              local.get 0
              i32.const 320
              i32.store align=2
              local.get 3
              local.get 3
              i32.load
              local.tee 0
              i32.const 4
              i32.add
              i32.store
              local.get 0
              i32.const 320
              i32.store align=2
              i32.const 1
              local.set 12
              br 3 (;@2;)
            end
            local.get 10
            i32.const 0
            i32.ne
            local.set 9
            i32.const 1
            local.set 11
            i32.const 1
            local.set 10
            i32.const 0
            br 1 (;@3;)
          end
          local.get 10
          local.get 11
          local.get 10
          local.get 11
          i32.lt_u
          select
          local.set 9
          i32.const 1
          local.set 10
          block  ;; label = @4
            loop  ;; label = @5
              local.get 6
              i32.const 32
              i32.add
              local.get 10
              i32.const 1
              i32.shl
              i32.add
              i32.load16_u
              br_if 1 (;@4;)
              local.get 10
              i32.const 1
              i32.add
              local.tee 10
              local.get 11
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 11
            local.set 10
          end
          i32.const 1
        end
        local.set 15
        i32.const -1
        local.set 7
        local.get 6
        i32.load16_u offset=34
        local.tee 8
        i32.const 2
        i32.gt_u
        br_if 1 (;@1;)
        i32.const 4
        local.get 8
        i32.const 1
        i32.shl
        i32.sub
        i32.const 65534
        i32.and
        local.get 6
        i32.load16_u offset=36
        local.tee 13
        i32.sub
        local.tee 14
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 14
        i32.const 1
        i32.shl
        local.get 6
        i32.load16_u offset=38
        local.tee 14
        i32.sub
        local.tee 12
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 12
        i32.const 1
        i32.shl
        local.get 6
        i32.load16_u offset=40
        local.tee 12
        i32.sub
        local.tee 17
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 17
        i32.const 1
        i32.shl
        local.get 6
        i32.load16_u offset=42
        local.tee 17
        i32.sub
        local.tee 24
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 24
        i32.const 1
        i32.shl
        local.get 6
        i32.load16_u offset=44
        local.tee 24
        i32.sub
        local.tee 18
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 18
        i32.const 1
        i32.shl
        local.get 6
        i32.load16_u offset=46
        local.tee 18
        i32.sub
        local.tee 19
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 19
        i32.const 1
        i32.shl
        local.get 6
        i32.load16_u offset=48
        local.tee 19
        i32.sub
        local.tee 20
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 20
        i32.const 1
        i32.shl
        local.get 6
        i32.load16_u offset=50
        local.tee 20
        i32.sub
        local.tee 21
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 21
        i32.const 1
        i32.shl
        local.get 6
        i32.load16_u offset=52
        local.tee 21
        i32.sub
        local.tee 23
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 23
        i32.const 1
        i32.shl
        local.get 6
        i32.load16_u offset=54
        local.tee 23
        i32.sub
        local.tee 22
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 22
        i32.const 1
        i32.shl
        local.get 6
        i32.load16_u offset=56
        local.tee 22
        i32.sub
        local.tee 25
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 25
        i32.const 1
        i32.shl
        local.get 6
        i32.load16_u offset=58
        local.tee 25
        i32.sub
        local.tee 26
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 26
        i32.const 1
        i32.shl
        local.get 6
        i32.load16_u offset=60
        local.tee 26
        i32.sub
        local.tee 27
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 27
        i32.const 1
        i32.shl
        local.tee 27
        local.get 16
        i32.lt_u
        br_if 1 (;@1;)
        local.get 16
        local.get 27
        i32.ne
        i32.const 0
        local.get 0
        i32.eqz
        local.get 15
        i32.or
        select
        br_if 1 (;@1;)
        local.get 9
        local.get 10
        i32.gt_u
        local.set 16
        i32.const 0
        local.set 7
        local.get 6
        i32.const 0
        i32.store16 offset=2
        local.get 6
        local.get 8
        i32.store16 offset=4
        local.get 6
        local.get 8
        local.get 13
        i32.add
        local.tee 8
        i32.store16 offset=6
        local.get 6
        local.get 8
        local.get 14
        i32.add
        local.tee 8
        i32.store16 offset=8
        local.get 6
        local.get 8
        local.get 12
        i32.add
        local.tee 8
        i32.store16 offset=10
        local.get 6
        local.get 8
        local.get 17
        i32.add
        local.tee 8
        i32.store16 offset=12
        local.get 6
        local.get 8
        local.get 24
        i32.add
        local.tee 8
        i32.store16 offset=14
        local.get 6
        local.get 8
        local.get 18
        i32.add
        local.tee 8
        i32.store16 offset=16
        local.get 6
        local.get 8
        local.get 19
        i32.add
        local.tee 8
        i32.store16 offset=18
        local.get 6
        local.get 8
        local.get 20
        i32.add
        local.tee 8
        i32.store16 offset=20
        local.get 6
        local.get 8
        local.get 21
        i32.add
        local.tee 8
        i32.store16 offset=22
        local.get 6
        local.get 8
        local.get 23
        i32.add
        local.tee 8
        i32.store16 offset=24
        local.get 6
        local.get 8
        local.get 22
        i32.add
        local.tee 8
        i32.store16 offset=26
        local.get 6
        local.get 8
        local.get 25
        i32.add
        local.tee 8
        i32.store16 offset=28
        local.get 6
        local.get 8
        local.get 26
        i32.add
        i32.store16 offset=30
        block  ;; label = @3
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const 1
          i32.ne
          if  ;; label = @4
            local.get 2
            i32.const -2
            i32.and
            local.set 8
            i32.const 0
            local.set 14
            loop  ;; label = @5
              local.get 1
              local.get 7
              i32.const 1
              i32.shl
              i32.add
              i32.load16_u
              local.tee 13
              if  ;; label = @6
                local.get 6
                local.get 13
                i32.const 1
                i32.shl
                i32.add
                local.tee 13
                local.get 13
                i32.load16_u
                local.tee 13
                i32.const 1
                i32.add
                i32.store16
                local.get 5
                local.get 13
                i32.const 1
                i32.shl
                i32.add
                local.get 7
                i32.store16
              end
              local.get 1
              local.get 7
              i32.const 1
              i32.or
              local.tee 13
              i32.const 1
              i32.shl
              i32.add
              i32.load16_u
              local.tee 12
              if  ;; label = @6
                local.get 6
                local.get 12
                i32.const 1
                i32.shl
                i32.add
                local.tee 12
                local.get 12
                i32.load16_u
                local.tee 12
                i32.const 1
                i32.add
                i32.store16
                local.get 5
                local.get 12
                i32.const 1
                i32.shl
                i32.add
                local.get 13
                i32.store16
              end
              local.get 7
              i32.const 2
              i32.add
              local.set 7
              local.get 14
              i32.const 2
              i32.add
              local.tee 14
              local.get 8
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 2
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          local.get 7
          i32.const 1
          i32.shl
          i32.add
          i32.load16_u
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          local.tee 2
          local.get 2
          i32.load16_u
          local.tee 2
          i32.const 1
          i32.add
          i32.store16
          local.get 5
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          local.get 7
          i32.store16
        end
        local.get 9
        local.get 10
        local.get 16
        select
        local.set 12
        i32.const 20
        local.set 18
        i32.const 0
        local.set 23
        local.get 5
        local.tee 8
        local.set 17
        i32.const 0
        local.set 19
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              br_table 2 (;@3;) 0 (;@5;) 1 (;@4;)
            end
            i32.const 1
            local.set 7
            local.get 12
            i32.const 10
            i32.gt_u
            br_if 3 (;@1;)
            i32.const 311600
            local.set 17
            i32.const 311536
            local.set 8
            i32.const 257
            local.set 18
            i32.const 1
            local.set 19
            br 1 (;@3;)
          end
          i32.const 311728
          local.set 17
          i32.const 311664
          local.set 8
          local.get 0
          i32.const 2
          i32.eq
          local.set 23
          i32.const 0
          local.set 18
          local.get 0
          i32.const 2
          i32.ne
          if  ;; label = @4
            br 1 (;@3;)
          end
          i32.const 1
          local.set 7
          local.get 12
          i32.const 9
          i32.gt_u
          br_if 2 (;@1;)
        end
        i32.const 1
        local.get 12
        i32.shl
        local.tee 20
        i32.const 1
        i32.sub
        local.set 25
        local.get 3
        i32.load
        local.set 21
        i32.const 0
        local.set 2
        local.get 12
        local.set 9
        i32.const 0
        local.set 0
        i32.const 0
        local.set 16
        i32.const -1
        local.set 13
        loop  ;; label = @3
          i32.const 1
          local.get 9
          i32.shl
          local.set 24
          block  ;; label = @4
            loop  ;; label = @5
              block (result i32)  ;; label = @6
                i32.const 0
                local.get 18
                local.get 5
                local.get 2
                i32.const 1
                i32.shl
                i32.add
                i32.load16_u
                local.tee 9
                i32.const 1
                i32.add
                i32.gt_u
                br_if 0 (;@6;)
                drop
                local.get 9
                local.get 18
                i32.lt_u
                if  ;; label = @7
                  i32.const 0
                  local.set 9
                  i32.const 96
                  br 1 (;@6;)
                end
                local.get 8
                local.get 9
                local.get 18
                i32.sub
                i32.const 1
                i32.shl
                local.tee 7
                i32.add
                i32.load16_u
                local.set 9
                local.get 7
                local.get 17
                i32.add
                i32.load8_u
              end
              local.set 14
              i32.const -1
              local.get 10
              local.get 0
              i32.sub
              local.tee 15
              i32.shl
              local.set 26
              local.get 21
              local.get 16
              local.get 0
              i32.shr_u
              i32.const 2
              i32.shl
              i32.add
              local.set 27
              local.get 24
              local.set 7
              loop  ;; label = @6
                local.get 27
                local.get 7
                local.get 26
                i32.add
                local.tee 7
                i32.const 2
                i32.shl
                i32.add
                local.tee 22
                local.get 9
                i32.store16 offset=2
                local.get 22
                local.get 15
                i32.store8 offset=1
                local.get 22
                local.get 14
                i32.store8
                local.get 7
                br_if 0 (;@6;)
              end
              i32.const 1
              local.get 10
              i32.const 1
              i32.sub
              i32.shl
              local.set 14
              loop  ;; label = @6
                local.get 14
                local.tee 7
                i32.const 1
                i32.shr_u
                local.set 14
                local.get 7
                local.get 16
                i32.and
                br_if 0 (;@6;)
              end
              local.get 6
              i32.const 32
              i32.add
              local.get 10
              i32.const 1
              i32.shl
              i32.add
              local.tee 9
              local.get 9
              i32.load16_u
              i32.const 1
              i32.sub
              local.tee 9
              i32.store16
              local.get 7
              i32.const 1
              i32.sub
              local.get 16
              i32.and
              local.get 7
              i32.add
              i32.const 0
              local.get 7
              select
              local.set 16
              local.get 2
              i32.const 1
              i32.add
              local.set 2
              local.get 9
              i32.const 65535
              i32.and
              i32.eqz
              if  ;; label = @6
                local.get 10
                local.get 11
                i32.eq
                br_if 2 (;@4;)
                local.get 1
                local.get 5
                local.get 2
                i32.const 1
                i32.shl
                i32.add
                i32.load16_u
                i32.const 1
                i32.shl
                i32.add
                i32.load16_u
                local.set 10
              end
              local.get 10
              local.get 12
              i32.le_u
              br_if 0 (;@5;)
              local.get 16
              local.get 25
              i32.and
              local.tee 14
              local.get 13
              i32.eq
              br_if 0 (;@5;)
            end
            i32.const 1
            local.get 10
            local.get 0
            local.get 12
            local.get 0
            select
            local.tee 0
            i32.sub
            local.tee 9
            i32.shl
            local.set 15
            local.get 10
            local.get 11
            i32.lt_u
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.add
              local.set 22
              local.get 11
              local.get 0
              i32.sub
              local.set 13
              local.get 10
              local.set 7
              block  ;; label = @6
                loop  ;; label = @7
                  local.get 15
                  local.get 6
                  i32.const 32
                  i32.add
                  local.get 7
                  i32.const 1
                  i32.shl
                  i32.add
                  i32.load16_u
                  i32.sub
                  local.tee 7
                  i32.const 0
                  i32.le_s
                  br_if 1 (;@6;)
                  local.get 7
                  i32.const 1
                  i32.shl
                  local.set 15
                  local.get 9
                  local.get 22
                  i32.add
                  local.set 7
                  local.get 9
                  i32.const 1
                  i32.add
                  local.set 9
                  local.get 7
                  local.get 11
                  i32.lt_u
                  br_if 0 (;@7;)
                end
                local.get 13
                local.set 9
              end
              i32.const 1
              local.get 9
              i32.shl
              local.set 15
            end
            i32.const 1
            local.set 7
            local.get 19
            local.get 15
            local.get 20
            i32.add
            local.tee 20
            i32.const 1332
            i32.gt_u
            i32.and
            br_if 3 (;@1;)
            local.get 23
            local.get 20
            i32.const 592
            i32.gt_u
            i32.and
            br_if 3 (;@1;)
            local.get 3
            i32.load
            local.tee 13
            local.get 14
            i32.const 2
            i32.shl
            i32.add
            local.tee 7
            local.get 12
            i32.store8 offset=1
            local.get 7
            local.get 9
            i32.store8
            local.get 7
            local.get 21
            local.get 24
            i32.const 2
            i32.shl
            i32.add
            local.tee 21
            local.get 13
            i32.sub
            i32.const 2
            i32.shr_u
            i32.store16 offset=2
            local.get 14
            local.set 13
            br 1 (;@3;)
          end
        end
        local.get 16
        if  ;; label = @3
          local.get 21
          local.get 16
          i32.const 2
          i32.shl
          i32.add
          local.tee 0
          i32.const 0
          i32.store16 offset=2
          local.get 0
          local.get 15
          i32.store8 offset=1
          local.get 0
          i32.const 64
          i32.store8
        end
        local.get 3
        local.get 3
        i32.load
        local.get 20
        i32.const 2
        i32.shl
        i32.add
        i32.store
      end
      local.get 4
      local.get 12
      i32.store
      i32.const 0
      local.set 7
    end
    local.get 7)
  ;; Function 3477
  (func $fn_3477 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      local.get 1
      local.get 2
      i32.load offset=4
      call $fn_5589
      local.tee 5
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=4
      local.set 6
      local.get 2
      i32.load
      local.set 4
      i32.const 1024
      local.set 1
      local.get 0
      i32.const 1024
      i32.store offset=240
      local.get 0
      local.get 2
      i32.const 12
      i32.add
      i32.store offset=236
      local.get 0
      local.get 4
      i32.store offset=224
      local.get 0
      i32.const 224
      i32.add
      local.set 8
      local.get 0
      i32.const 280
      i32.add
      local.set 4
      i32.const 1024
      local.set 7
      block (result i32)  ;; label = @2
        loop  ;; label = @3
          block  ;; label = @4
            local.get 0
            local.get 6
            i32.store offset=228
            local.get 1
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 1
              local.get 3
              local.get 7
              i32.add
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                i32.const -4
                local.set 5
                i32.const 0
                local.set 6
                br 2 (;@4;)
              end
              local.get 4
              i32.load
              local.tee 1
              i32.eqz
              if  ;; label = @6
                local.get 0
                local.get 0
                i32.load offset=284
                i32.const 4
                i32.add
                call $via_image_encode_to_bytes_788
                local.tee 1
                i32.eqz
                if  ;; label = @7
                  local.get 0
                  i32.load offset=240
                  local.set 1
                  i32.const -4
                  local.set 5
                  i32.const 1
                  br 5 (;@2;)
                end
                local.get 1
                i32.const 0
                i32.store
                local.get 4
                local.get 1
                i32.store
              end
              local.get 0
              local.get 1
              i32.const 4
              i32.add
              i32.store offset=236
              local.get 0
              local.get 0
              i32.load offset=284
              local.tee 4
              i32.store offset=240
              local.get 4
              local.get 7
              i32.add
              local.set 7
              local.get 1
              local.set 4
            end
            local.get 8
            i32.const 4
            call $fn_2072
            local.set 5
            local.get 0
            i32.load offset=228
            local.set 6
            local.get 0
            i32.const 0
            i32.store offset=228
            local.get 0
            i32.load offset=240
            local.set 1
            local.get 5
            i32.eqz
            br_if 1 (;@3;)
          end
        end
        local.get 6
        i32.eqz
      end
      local.set 4
      local.get 0
      i32.const 0
      i32.store offset=240
      local.get 2
      local.get 7
      local.get 1
      i32.sub
      local.tee 1
      i32.store offset=8
      local.get 1
      local.get 3
      i32.add
      i32.const 2147483647
      i32.ge_u
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store offset=220
        local.get 0
        i32.const 57272
        i32.store offset=248
        i32.const -4
        return
      end
      local.get 0
      i32.load offset=248
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 5
        i32.const 7
        i32.add
        local.tee 1
        i32.const 9
        i32.gt_u
        if (result i32)  ;; label = @3
          i32.const 62594
        else
          local.get 1
          i32.const 2
          i32.shl
          i32.const 923016
          i32.add
          i32.load
        end
        i32.store offset=248
      end
      local.get 0
      i32.const 0
      i32.store offset=220
      local.get 5
      i32.const 1
      i32.eq
      local.get 4
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      i32.const 0
      local.set 5
      local.get 2
      i32.load offset=4
      local.tee 3
      i32.const 16384
      i32.gt_u
      br_if 0 (;@1;)
      local.get 2
      i32.load8_u offset=12
      local.tee 0
      i32.const 15
      i32.and
      i32.const 8
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const 240
      i32.and
      i32.const 112
      i32.gt_u
      br_if 0 (;@1;)
      local.get 3
      i32.const 128
      local.get 0
      i32.const 4
      i32.shr_u
      local.tee 0
      i32.shl
      local.tee 1
      i32.gt_u
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 0
        i32.const 1
        i32.sub
        local.tee 0
        if  ;; label = @3
          local.get 3
          local.get 1
          i32.const 1
          i32.shr_u
          local.tee 1
          i32.le_u
          br_if 1 (;@2;)
        end
      end
      local.get 2
      local.get 0
      i32.const 4
      i32.shl
      i32.const 8
      i32.or
      local.tee 0
      i32.store8 offset=12
      local.get 2
      local.get 2
      i32.load8_u offset=13
      i32.const 224
      i32.and
      local.tee 1
      local.get 1
      local.get 0
      i32.const 8
      i32.shl
      i32.or
      i32.const 31
      i32.rem_u
      i32.or
      i32.const 31
      i32.xor
      i32.store8 offset=13
    end
    local.get 5)
  ;; Function 3478
  ;; Public source: png_image_size | third_party/externals/libpng/pngwutil.c | match: close
  (func $fn_3478 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    i32.const -1
    local.set 1
    block  ;; label = @1
      local.get 0
      i32.load offset=368
      local.tee 2
      i32.const 32767
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=356
      local.tee 4
      i32.const 32767
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=428
      if  ;; label = @2
        local.get 0
        i32.load offset=352
        local.tee 3
        i32.const 7
        i32.add
        local.set 2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load8_u offset=434
              local.tee 0
              i32.const 7
              i32.le_u
              if  ;; label = @6
                i32.const 0
                local.set 1
                local.get 2
                i32.const 8
                i32.ge_u
                if  ;; label = @7
                  local.get 2
                  i32.const 3
                  i32.shr_u
                  local.get 0
                  i32.mul
                  i32.const 7
                  i32.add
                  i32.const 3
                  i32.shr_u
                  i32.const 1
                  i32.add
                  local.get 4
                  i32.const 7
                  i32.add
                  i32.const 3
                  i32.shr_u
                  i32.mul
                  local.set 1
                end
                local.get 3
                i32.const 3
                i32.add
                local.tee 2
                i32.const 8
                i32.lt_u
                br_if 1 (;@5;)
                local.get 2
                i32.const 3
                i32.shr_u
                local.get 0
                i32.mul
                i32.const 7
                i32.add
                i32.const 3
                i32.shr_u
                i32.const 1
                i32.add
                local.get 4
                i32.const 7
                i32.add
                i32.const 3
                i32.shr_u
                i32.mul
                local.get 1
                i32.add
                local.set 1
                br 2 (;@4;)
              end
              local.get 0
              i32.const 3
              i32.shr_u
              local.set 0
              i32.const 0
              local.set 1
              local.get 2
              i32.const 8
              i32.ge_u
              if  ;; label = @6
                local.get 2
                i32.const 3
                i32.shr_u
                local.get 0
                i32.mul
                i32.const 1
                i32.add
                local.get 4
                i32.const 7
                i32.add
                i32.const 3
                i32.shr_u
                i32.mul
                local.set 1
              end
              block  ;; label = @6
                block  ;; label = @7
                  local.get 3
                  i32.const 3
                  i32.add
                  local.tee 2
                  i32.const 8
                  i32.ge_u
                  if  ;; label = @8
                    local.get 2
                    i32.const 3
                    i32.shr_u
                    local.get 0
                    i32.mul
                    i32.const 1
                    i32.add
                    local.get 4
                    i32.const 7
                    i32.add
                    i32.const 3
                    i32.shr_u
                    i32.mul
                    local.get 1
                    i32.add
                    local.set 1
                    br 1 (;@7;)
                  end
                  local.get 3
                  i32.const 3
                  i32.add
                  local.tee 2
                  i32.const 4
                  i32.lt_u
                  br_if 1 (;@6;)
                end
                local.get 2
                i32.const 2
                i32.shr_u
                local.get 0
                i32.mul
                i32.const 1
                i32.add
                local.get 4
                i32.const 3
                i32.add
                i32.const 3
                i32.shr_u
                i32.mul
                local.get 1
                i32.add
                local.set 1
              end
              block  ;; label = @6
                block  ;; label = @7
                  local.get 3
                  i32.const 1
                  i32.add
                  local.tee 2
                  i32.const 4
                  i32.ge_u
                  if  ;; label = @8
                    local.get 2
                    i32.const 2
                    i32.shr_u
                    local.get 0
                    i32.mul
                    i32.const 1
                    i32.add
                    local.get 4
                    i32.const 3
                    i32.add
                    i32.const 2
                    i32.shr_u
                    i32.mul
                    local.get 1
                    i32.add
                    local.set 1
                    br 1 (;@7;)
                  end
                  local.get 3
                  i32.const 1
                  i32.add
                  local.tee 2
                  i32.const 2
                  i32.lt_u
                  br_if 1 (;@6;)
                end
                local.get 2
                i32.const 1
                i32.shr_u
                local.get 0
                i32.mul
                i32.const 1
                i32.add
                local.get 4
                i32.const 1
                i32.add
                i32.const 2
                i32.shr_u
                i32.mul
                local.get 1
                i32.add
                local.set 1
              end
              block  ;; label = @6
                local.get 3
                i32.const 2
                i32.ge_u
                if  ;; label = @7
                  local.get 3
                  i32.const 1
                  i32.shr_u
                  local.get 0
                  i32.mul
                  i32.const 1
                  i32.add
                  local.get 4
                  i32.const 1
                  i32.add
                  i32.const 1
                  i32.shr_u
                  i32.mul
                  local.get 1
                  i32.add
                  local.set 1
                  br 1 (;@6;)
                end
                local.get 3
                i32.eqz
                br_if 5 (;@1;)
              end
              local.get 0
              local.get 3
              i32.mul
              i32.const 1
              i32.add
              local.get 4
              i32.const 1
              i32.shr_u
              i32.mul
              local.get 1
              i32.add
              return
            end
            local.get 3
            i32.const 3
            i32.add
            local.tee 2
            i32.const 4
            i32.lt_u
            br_if 1 (;@3;)
          end
          local.get 2
          i32.const 2
          i32.shr_u
          local.get 0
          i32.mul
          i32.const 7
          i32.add
          i32.const 3
          i32.shr_u
          i32.const 1
          i32.add
          local.get 4
          i32.const 3
          i32.add
          i32.const 3
          i32.shr_u
          i32.mul
          local.get 1
          i32.add
          local.set 1
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.const 1
            i32.add
            local.tee 2
            i32.const 4
            i32.ge_u
            if  ;; label = @5
              local.get 2
              i32.const 2
              i32.shr_u
              local.get 0
              i32.mul
              i32.const 7
              i32.add
              i32.const 3
              i32.shr_u
              i32.const 1
              i32.add
              local.get 4
              i32.const 3
              i32.add
              i32.const 2
              i32.shr_u
              i32.mul
              local.get 1
              i32.add
              local.set 1
              br 1 (;@4;)
            end
            local.get 3
            i32.const 1
            i32.add
            local.tee 2
            i32.const 2
            i32.lt_u
            br_if 1 (;@3;)
          end
          local.get 2
          i32.const 1
          i32.shr_u
          local.get 0
          i32.mul
          i32.const 7
          i32.add
          i32.const 3
          i32.shr_u
          i32.const 1
          i32.add
          local.get 4
          i32.const 1
          i32.add
          i32.const 2
          i32.shr_u
          i32.mul
          local.get 1
          i32.add
          local.set 1
        end
        block  ;; label = @3
          local.get 3
          i32.const 2
          i32.ge_u
          if  ;; label = @4
            local.get 3
            i32.const 1
            i32.shr_u
            local.get 0
            i32.mul
            i32.const 7
            i32.add
            i32.const 3
            i32.shr_u
            i32.const 1
            i32.add
            local.get 4
            i32.const 1
            i32.add
            i32.const 1
            i32.shr_u
            i32.mul
            local.get 1
            i32.add
            local.set 1
            br 1 (;@3;)
          end
          local.get 3
          i32.eqz
          br_if 2 (;@1;)
        end
        local.get 0
        local.get 3
        i32.mul
        i32.const 7
        i32.add
        i32.const 3
        i32.shr_u
        i32.const 1
        i32.add
        local.get 4
        i32.const 1
        i32.shr_u
        i32.mul
        local.get 1
        i32.add
        return
      end
      local.get 2
      i32.const 1
      i32.add
      local.get 4
      i32.mul
      local.set 1
    end
    local.get 1)
  ;; Function 3479
  ;; Public source: png_compress_IDAT | third_party/externals/libpng/pngwutil.c | match: close
  (func $fn_3479 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=220
        i32.const 1229209940
        i32.ne
        if  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=280
            local.tee 4
            i32.eqz
            if  ;; label = @5
              local.get 0
              local.get 0
              local.get 0
              i32.load offset=284
              i32.const 4
              i32.add
              call $fn_693
              local.tee 4
              i32.store offset=280
              local.get 4
              i32.const 0
              i32.store
              br 1 (;@4;)
            end
            local.get 4
            i32.load
            local.tee 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            i32.const 0
            i32.store
            loop  ;; label = @5
              local.get 5
              i32.load
              local.get 0
              local.get 5
              call $via_image_encode_to_bytes_294
              local.tee 5
              br_if 0 (;@5;)
            end
          end
          local.get 0
          i32.const 1229209940
          local.get 0
          call $fn_3478
          call $fn_5589
          br_if 1 (;@2;)
          local.get 0
          local.get 0
          i32.load offset=284
          i32.store offset=240
          local.get 0
          local.get 0
          i32.load offset=280
          i32.const 4
          i32.add
          i32.store offset=236
        end
        local.get 0
        local.get 1
        i32.store offset=224
        local.get 0
        i32.const 224
        i32.add
        local.set 7
        block  ;; label = @3
          block  ;; label = @4
            loop  ;; label = @5
              local.get 0
              local.get 2
              i32.store offset=228
              local.get 7
              local.get 3
              call $fn_2072
              local.set 8
              local.get 0
              i32.load offset=228
              local.set 2
              local.get 0
              i32.const 0
              i32.store offset=228
              block  ;; label = @6
                local.get 0
                i32.load offset=240
                local.tee 5
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=280
                local.tee 9
                i32.const 4
                i32.add
                local.set 10
                local.get 0
                i32.load offset=284
                local.set 5
                block  ;; label = @7
                  local.get 0
                  i32.load8_u offset=208
                  i32.const 4
                  i32.and
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load8_u offset=768
                  br_if 0 (;@7;)
                  local.get 0
                  call $fn_3478
                  local.tee 4
                  i32.const 16384
                  i32.gt_u
                  br_if 0 (;@7;)
                  local.get 10
                  i32.load8_u
                  local.tee 1
                  i32.const 15
                  i32.and
                  i32.const 8
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 1
                  i32.const 240
                  i32.and
                  i32.const 112
                  i32.gt_u
                  br_if 0 (;@7;)
                  local.get 4
                  i32.const 128
                  local.get 1
                  i32.const 4
                  i32.shr_u
                  local.tee 6
                  i32.shl
                  local.tee 1
                  i32.gt_u
                  br_if 0 (;@7;)
                  loop  ;; label = @8
                    local.get 6
                    i32.const 1
                    i32.sub
                    local.tee 6
                    if  ;; label = @9
                      local.get 4
                      local.get 1
                      i32.const 1
                      i32.shr_u
                      local.tee 1
                      i32.le_u
                      br_if 1 (;@8;)
                    end
                  end
                  local.get 9
                  local.get 6
                  i32.const 4
                  i32.shl
                  i32.const 8
                  i32.or
                  local.tee 4
                  i32.store8 offset=4
                  local.get 9
                  local.get 9
                  i32.load8_u offset=5
                  i32.const 224
                  i32.and
                  local.tee 1
                  local.get 1
                  local.get 4
                  i32.const 8
                  i32.shl
                  i32.or
                  i32.const 31
                  i32.rem_u
                  i32.or
                  i32.const 31
                  i32.xor
                  i32.store8 offset=5
                end
                local.get 5
                if  ;; label = @7
                  local.get 0
                  i32.const 1229209940
                  local.get 10
                  local.get 5
                  call $fn_668
                end
                local.get 0
                local.get 5
                i32.store offset=240
                local.get 0
                local.get 10
                i32.store offset=236
                local.get 0
                local.get 0
                i32.load offset=208
                i32.const 4
                i32.or
                i32.store offset=208
                local.get 3
                i32.eqz
                br_if 0 (;@6;)
                local.get 8
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 8
              br_if 1 (;@4;)
              local.get 2
              br_if 0 (;@5;)
            end
            local.get 3
            i32.const 4
            i32.ne
            br_if 1 (;@3;)
            local.get 0
            i32.const 63369
            call $fn_284
            unreachable
          end
          local.get 3
          i32.const 4
          i32.ne
          br_if 2 (;@1;)
          local.get 8
          i32.const 1
          i32.ne
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=284
          local.set 7
          local.get 0
          i32.load offset=280
          local.tee 6
          i32.const 4
          i32.add
          local.set 4
          block  ;; label = @4
            local.get 0
            i32.load8_u offset=208
            i32.const 4
            i32.and
            br_if 0 (;@4;)
            local.get 0
            i32.load8_u offset=768
            br_if 0 (;@4;)
            local.get 0
            call $fn_3478
            local.tee 2
            i32.const 16384
            i32.gt_u
            br_if 0 (;@4;)
            local.get 4
            i32.load8_u
            local.tee 1
            i32.const 15
            i32.and
            i32.const 8
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            i32.const 240
            i32.and
            i32.const 112
            i32.gt_u
            br_if 0 (;@4;)
            local.get 2
            i32.const 128
            local.get 1
            i32.const 4
            i32.shr_u
            local.tee 3
            i32.shl
            local.tee 1
            i32.gt_u
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 3
              i32.const 1
              i32.sub
              local.tee 3
              if  ;; label = @6
                local.get 2
                local.get 1
                i32.const 1
                i32.shr_u
                local.tee 1
                i32.le_u
                br_if 1 (;@5;)
              end
            end
            local.get 6
            local.get 3
            i32.const 4
            i32.shl
            i32.const 8
            i32.or
            local.tee 2
            i32.store8 offset=4
            local.get 6
            local.get 6
            i32.load8_u offset=5
            i32.const 224
            i32.and
            local.tee 1
            local.get 1
            local.get 2
            i32.const 8
            i32.shl
            i32.or
            i32.const 31
            i32.rem_u
            i32.or
            i32.const 31
            i32.xor
            i32.store8 offset=5
          end
          local.get 5
          local.get 7
          i32.ne
          if  ;; label = @4
            local.get 0
            i32.const 1229209940
            local.get 4
            local.get 7
            local.get 5
            i32.sub
            call $fn_668
          end
          local.get 0
          i64.const 0
          i64.store offset=236 align=4
          local.get 0
          i32.const 0
          i32.store offset=220
          local.get 0
          local.get 0
          i32.load offset=208
          i32.const 12
          i32.or
          i32.store offset=208
        end
        return
      end
      local.get 0
      local.get 0
      i32.load offset=248
      call $fn_284
      unreachable
    end
    local.get 0
    i32.load offset=248
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 8
      i32.const 7
      i32.add
      local.tee 1
      i32.const 9
      i32.gt_u
      if (result i32)  ;; label = @2
        i32.const 62594
      else
        local.get 1
        i32.const 2
        i32.shl
        i32.const 923016
        i32.add
        i32.load
      end
      i32.store offset=248
    end
    local.get 0
    local.get 0
    i32.load offset=248
    call $fn_284
    unreachable)
  ;; Function 3480
  (func $fn_3480 (type 6) (param i32 i32 i32 i32)
    local.get 0
    local.get 1
    i32.load align=1
    local.tee 0
    i32.const 24
    i32.shl
    local.get 0
    i32.const 65280
    i32.and
    i32.const 8
    i32.shl
    i32.or
    local.get 0
    i32.const 8
    i32.shr_u
    i32.const 65280
    i32.and
    local.get 0
    i32.const 24
    i32.shr_u
    i32.or
    i32.or
    local.get 2
    local.get 3
    call $fn_668)
  ;; Function 3481
  ;; Public source: skia_private::TArray<SkCanvas::Lattice::RectType, true>::push_back_raw(int) | src/core/SkLatticeIter.cpp | match: exact
  (func $fn_3481 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=8
      i32.const 1
      i32.shr_u
      local.get 0
      i32.load offset=4
      local.tee 2
      i32.sub
      i32.le_s
      if  ;; label = @2
        local.get 0
        i32.load
        local.set 4
        br 1 (;@1;)
      end
      local.get 2
      i32.const 2147483647
      i32.xor
      local.get 1
      i32.lt_s
      if  ;; label = @2
        call $fn_230
        local.get 0
        i32.load offset=4
        local.set 2
      end
      local.get 3
      i64.const 2147483647
      i64.store offset=24
      local.get 3
      i32.const 1
      i32.store offset=16
      local.get 3
      i32.const 8
      i32.add
      local.get 3
      i32.const 16
      i32.add
      local.get 1
      local.get 2
      i32.add
      f64.const 0x1.8p+0 (;=1.5;)
      call $fn_220
      local.get 3
      i32.load offset=12
      local.set 2
      local.get 3
      i32.load offset=8
      local.set 4
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        local.tee 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 0
        i32.load
        local.get 5
        memory.copy
      end
      local.get 0
      i32.load8_u offset=8
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        i32.load
        call $free_if_nonzero_208
      end
      local.get 0
      local.get 4
      i32.store
      local.get 0
      i32.const 2147483647
      local.get 2
      local.get 2
      i32.const 2147483647
      i32.ge_u
      select
      i32.const 1
      i32.shl
      i32.const 1
      i32.or
      i32.store offset=8
      local.get 0
      i32.load offset=4
      local.set 2
    end
    local.get 0
    local.get 1
    local.get 2
    i32.add
    i32.store offset=4
    local.get 3
    i32.const 32
    i32.add
    global.set 0
    local.get 2
    local.get 4
    i32.add)
  ;; Function 3482
  ;; Public source: png_destroy_write_struct | third_party/externals/libpng/pngwrite.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_3482 (type 2) (param i32 i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 1
      call $via_image_encode_to_bytes_3475
      local.get 0
      i32.const 0
      i32.store
      local.get 2
      i32.load8_u offset=212
      i32.const 2
      i32.and
      if  ;; label = @2
        local.get 2
        i32.const 224
        i32.add
        call $via_image_encode_to_bytes_2073
        drop
      end
      local.get 2
      i32.load offset=280
      local.tee 0
      if  ;; label = @2
        local.get 2
        i32.const 0
        i32.store offset=280
        loop  ;; label = @3
          local.get 0
          i32.load
          local.get 2
          local.get 0
          call $via_image_encode_to_bytes_294
          local.tee 0
          br_if 0 (;@3;)
        end
      end
      local.get 2
      local.get 2
      i32.load offset=388
      call $via_image_encode_to_bytes_294
      local.get 2
      i32.const 0
      i32.store offset=388
      local.get 2
      local.get 2
      i32.load offset=384
      call $via_image_encode_to_bytes_294
      local.get 2
      local.get 2
      i32.load offset=392
      call $via_image_encode_to_bytes_294
      local.get 2
      local.get 2
      i32.load offset=396
      call $via_image_encode_to_bytes_294
      local.get 2
      i64.const 0
      i64.store offset=392 align=4
      local.get 2
      i32.const 0
      i32.store offset=384
      local.get 2
      local.get 2
      i32.load offset=720
      call $via_image_encode_to_bytes_294
      local.get 2
      i32.const 0
      i32.store offset=720
      local.get 2
      local.get 2
      i32.load offset=572
      call $via_image_encode_to_bytes_294
      local.get 2
      i32.const 0
      i32.store offset=572
      local.get 2
      local.get 2
      i32.load offset=412
      call $via_image_encode_to_bytes_294
      local.get 2
      i32.const 0
      i32.store offset=412
      local.get 2
      call $via_image_encode_to_bytes_5609
    end)
  ;; Function 3483
  ;; Public source: png_do_strip_channel | third_party/externals/libpng/pngtrans.c | match: exact
  (func $fn_3483 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    local.get 1
    local.get 0
    i32.load offset=4
    local.tee 6
    i32.add
    local.set 4
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load8_u offset=10
            i32.const 2
            i32.sub
            br_table 0 (;@4;) 3 (;@1;) 1 (;@3;) 3 (;@1;)
          end
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load8_u offset=9
                local.tee 6
                i32.const 8
                i32.sub
                br_table 0 (;@6;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 1 (;@5;) 5 (;@1;)
              end
              local.get 1
              local.get 1
              i32.const 1
              i32.add
              local.tee 5
              local.get 2
              select
              local.set 3
              local.get 5
              local.get 1
              i32.const 2
              i32.add
              local.get 2
              select
              local.tee 2
              local.get 4
              i32.ge_u
              br_if 1 (;@4;)
              loop  ;; label = @6
                local.get 3
                local.get 2
                i32.load8_u
                i32.store8
                local.get 3
                i32.const 1
                i32.add
                local.set 3
                local.get 2
                i32.const 2
                i32.add
                local.tee 2
                local.get 4
                i32.lt_u
                br_if 0 (;@6;)
              end
              br 1 (;@4;)
            end
            local.get 1
            local.get 1
            i32.const 2
            i32.add
            local.tee 5
            local.get 2
            select
            local.set 3
            local.get 5
            local.get 1
            i32.const 4
            i32.add
            local.get 2
            select
            local.tee 2
            local.get 4
            i32.ge_u
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 3
              local.get 2
              i32.load8_u
              i32.store8
              local.get 3
              local.get 2
              i32.load8_u offset=1
              i32.store8 offset=1
              local.get 3
              i32.const 2
              i32.add
              local.set 3
              local.get 2
              i32.const 4
              i32.add
              local.tee 2
              local.get 4
              i32.lt_u
              br_if 0 (;@5;)
            end
          end
          local.get 0
          i32.const 1
          i32.store8 offset=10
          local.get 0
          local.get 6
          i32.store8 offset=11
          local.get 0
          i32.load8_u offset=8
          i32.const 4
          i32.ne
          br_if 1 (;@2;)
          local.get 0
          i32.const 0
          i32.store8 offset=8
          br 1 (;@2;)
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load8_u offset=9
              i32.const 8
              i32.sub
              br_table 0 (;@5;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 1 (;@4;) 4 (;@1;)
            end
            local.get 1
            i32.const 0
            i32.const 3
            local.get 2
            select
            i32.add
            local.set 3
            i32.const 24
            local.set 5
            i32.const 1
            i32.const 4
            local.get 2
            select
            local.tee 2
            local.get 6
            i32.ge_u
            br_if 1 (;@3;)
            local.get 1
            local.get 2
            i32.add
            local.set 2
            loop  ;; label = @5
              local.get 3
              local.get 2
              i32.load8_u
              i32.store8
              local.get 3
              local.get 2
              i32.load8_u offset=1
              i32.store8 offset=1
              local.get 3
              local.get 2
              i32.load8_u offset=2
              i32.store8 offset=2
              local.get 3
              i32.const 3
              i32.add
              local.set 3
              local.get 2
              i32.const 4
              i32.add
              local.tee 2
              local.get 4
              i32.lt_u
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          local.get 1
          i32.const 0
          i32.const 6
          local.get 2
          select
          i32.add
          local.set 3
          i32.const 48
          local.set 5
          i32.const 2
          i32.const 8
          local.get 2
          select
          local.tee 2
          local.get 6
          i32.ge_u
          br_if 0 (;@3;)
          local.get 1
          local.get 2
          i32.add
          local.set 2
          loop  ;; label = @4
            local.get 3
            local.get 2
            i32.load8_u
            i32.store8
            local.get 3
            local.get 2
            i32.load8_u offset=1
            i32.store8 offset=1
            local.get 3
            local.get 2
            i32.load8_u offset=2
            i32.store8 offset=2
            local.get 3
            local.get 2
            i32.load8_u offset=3
            i32.store8 offset=3
            local.get 3
            local.get 2
            i32.load8_u offset=4
            i32.store8 offset=4
            local.get 3
            local.get 2
            i32.load8_u offset=5
            i32.store8 offset=5
            local.get 3
            i32.const 6
            i32.add
            local.set 3
            local.get 2
            i32.const 8
            i32.add
            local.tee 2
            local.get 4
            i32.lt_u
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.const 3
        i32.store8 offset=10
        local.get 0
        local.get 5
        i32.store8 offset=11
        local.get 0
        i32.load8_u offset=8
        i32.const 6
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.const 2
        i32.store8 offset=8
      end
      local.get 0
      local.get 3
      local.get 1
      i32.sub
      i32.store offset=4
    end)
  ;; Function 3484
  ;; Public source: build_tree | third_party/externals/zlib/trees.c | match: close
  (func $fn_3484 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.set 12
    local.get 1
    i32.load
    local.set 11
    local.get 1
    i32.load offset=8
    local.tee 2
    i32.load
    local.set 4
    local.get 2
    i32.load offset=12
    local.set 10
    local.get 0
    i64.const 2461016260608
    i64.store offset=5280 align=4
    i32.const -1
    local.set 16
    i32.const 0
    local.set 2
    block  ;; label = @1
      local.get 10
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 0
        i32.const 5288
        i32.add
        local.set 3
        local.get 0
        i32.const 2988
        i32.add
        local.set 6
        loop  ;; label = @3
          block  ;; label = @4
            local.get 11
            local.get 2
            i32.const 2
            i32.shl
            i32.add
            local.tee 5
            i32.load16_u
            if  ;; label = @5
              local.get 0
              local.get 0
              i32.load offset=5280
              i32.const 1
              i32.add
              local.tee 5
              i32.store offset=5280
              local.get 6
              local.get 5
              i32.const 2
              i32.shl
              i32.add
              local.get 2
              i32.store
              local.get 2
              local.get 3
              i32.add
              i32.const 0
              i32.store8
              local.get 2
              local.set 16
              br 1 (;@4;)
            end
            local.get 5
            i32.const 0
            i32.store16 offset=2
          end
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          local.get 10
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 0
        i32.load offset=5280
        local.tee 2
        i32.const 1
        i32.gt_s
        br_if 1 (;@1;)
      end
      local.get 0
      i32.const 5288
      i32.add
      local.set 3
      local.get 0
      i32.const 2988
      i32.add
      local.set 6
      loop  ;; label = @2
        local.get 0
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        i32.store offset=5280
        local.get 6
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        local.get 16
        i32.const 1
        i32.add
        local.tee 5
        i32.const 0
        local.get 16
        i32.const 2
        i32.lt_s
        local.tee 7
        select
        local.tee 2
        i32.store
        local.get 11
        local.get 2
        i32.const 2
        i32.shl
        local.tee 9
        i32.add
        i32.const 1
        i32.store16
        local.get 2
        local.get 3
        i32.add
        i32.const 0
        i32.store8
        local.get 0
        local.get 0
        i32.load offset=5884
        i32.const 1
        i32.sub
        i32.store offset=5884
        local.get 4
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load offset=5888
          local.get 4
          local.get 9
          i32.add
          i32.load16_u offset=2
          i32.sub
          i32.store offset=5888
        end
        local.get 5
        local.get 16
        local.get 7
        select
        local.set 16
        local.get 0
        i32.load offset=5280
        local.tee 2
        i32.const 2
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 1
    local.get 16
    i32.store offset=4
    local.get 0
    i32.const 5288
    i32.add
    local.set 9
    local.get 0
    i32.const 2988
    i32.add
    local.set 7
    local.get 2
    i32.const 1
    i32.shr_u
    local.set 2
    loop  ;; label = @1
      local.get 7
      local.get 2
      local.tee 3
      i32.const 2
      i32.shl
      i32.add
      i32.load
      local.set 8
      block  ;; label = @2
        local.get 2
        i32.const 1
        i32.shl
        local.tee 5
        local.get 0
        i32.load offset=5280
        local.tee 6
        i32.gt_s
        br_if 0 (;@2;)
        local.get 8
        local.get 9
        i32.add
        local.set 14
        local.get 11
        local.get 8
        i32.const 2
        i32.shl
        i32.add
        local.set 15
        local.get 2
        local.set 4
        loop  ;; label = @3
          block (result i32)  ;; label = @4
            local.get 5
            local.get 5
            local.get 6
            i32.ge_s
            br_if 0 (;@4;)
            drop
            local.get 11
            local.get 7
            local.get 5
            i32.const 1
            i32.or
            local.tee 6
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.tee 13
            i32.const 2
            i32.shl
            i32.add
            i32.load16_u
            local.tee 2
            local.get 11
            local.get 7
            local.get 5
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.tee 17
            i32.const 2
            i32.shl
            i32.add
            i32.load16_u
            local.tee 18
            i32.ge_u
            if  ;; label = @5
              local.get 5
              local.get 2
              local.get 18
              i32.ne
              br_if 1 (;@4;)
              drop
              local.get 5
              local.get 9
              local.get 13
              i32.add
              i32.load8_u
              local.get 9
              local.get 17
              i32.add
              i32.load8_u
              i32.gt_u
              br_if 1 (;@4;)
              drop
            end
            local.get 6
          end
          local.set 2
          local.get 15
          i32.load16_u
          local.tee 5
          local.get 11
          local.get 7
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 6
          i32.const 2
          i32.shl
          i32.add
          i32.load16_u
          local.tee 13
          i32.lt_u
          if  ;; label = @4
            local.get 4
            local.set 2
            br 2 (;@2;)
          end
          block  ;; label = @4
            local.get 5
            local.get 13
            i32.ne
            br_if 0 (;@4;)
            local.get 14
            i32.load8_u
            local.get 6
            local.get 9
            i32.add
            i32.load8_u
            i32.gt_u
            br_if 0 (;@4;)
            local.get 4
            local.set 2
            br 2 (;@2;)
          end
          local.get 7
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          local.get 6
          i32.store
          local.get 2
          local.set 4
          local.get 2
          i32.const 1
          i32.shl
          local.tee 5
          local.get 0
          i32.load offset=5280
          local.tee 6
          i32.le_s
          br_if 0 (;@3;)
        end
      end
      local.get 7
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      local.get 8
      i32.store
      local.get 3
      i32.const 1
      i32.sub
      local.set 2
      local.get 3
      i32.const 1
      i32.gt_s
      br_if 0 (;@1;)
    end
    local.get 0
    i32.const 5288
    i32.add
    local.set 9
    local.get 0
    i32.const 2988
    i32.add
    local.set 7
    local.get 0
    i32.load offset=5280
    local.set 3
    loop  ;; label = @1
      local.get 10
      local.set 5
      local.get 0
      local.get 3
      i32.const 1
      i32.sub
      local.tee 6
      i32.store offset=5280
      local.get 0
      i32.load offset=2992
      local.set 10
      local.get 0
      local.get 7
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.load
      local.tee 8
      i32.store offset=2992
      i32.const 1
      local.set 2
      block  ;; label = @2
        local.get 3
        i32.const 3
        i32.lt_s
        br_if 0 (;@2;)
        local.get 8
        local.get 9
        i32.add
        local.set 14
        i32.const 2
        local.set 3
        local.get 11
        local.get 8
        i32.const 2
        i32.shl
        i32.add
        local.set 15
        i32.const 1
        local.set 4
        loop  ;; label = @3
          block (result i32)  ;; label = @4
            local.get 3
            local.get 3
            local.get 6
            i32.ge_s
            br_if 0 (;@4;)
            drop
            local.get 11
            local.get 7
            local.get 3
            i32.const 1
            i32.or
            local.tee 6
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.tee 13
            i32.const 2
            i32.shl
            i32.add
            i32.load16_u
            local.tee 2
            local.get 11
            local.get 7
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.tee 17
            i32.const 2
            i32.shl
            i32.add
            i32.load16_u
            local.tee 18
            i32.ge_u
            if  ;; label = @5
              local.get 3
              local.get 2
              local.get 18
              i32.ne
              br_if 1 (;@4;)
              drop
              local.get 3
              local.get 9
              local.get 13
              i32.add
              i32.load8_u
              local.get 9
              local.get 17
              i32.add
              i32.load8_u
              i32.gt_u
              br_if 1 (;@4;)
              drop
            end
            local.get 6
          end
          local.set 2
          local.get 15
          i32.load16_u
          local.tee 6
          local.get 11
          local.get 7
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 3
          i32.const 2
          i32.shl
          i32.add
          i32.load16_u
          local.tee 13
          i32.lt_u
          if  ;; label = @4
            local.get 4
            local.set 2
            br 2 (;@2;)
          end
          block  ;; label = @4
            local.get 6
            local.get 13
            i32.ne
            br_if 0 (;@4;)
            local.get 14
            i32.load8_u
            local.get 3
            local.get 9
            i32.add
            i32.load8_u
            i32.gt_u
            br_if 0 (;@4;)
            local.get 4
            local.set 2
            br 2 (;@2;)
          end
          local.get 7
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          local.get 3
          i32.store
          local.get 2
          local.set 4
          local.get 2
          i32.const 1
          i32.shl
          local.tee 3
          local.get 0
          i32.load offset=5280
          local.tee 6
          i32.le_s
          br_if 0 (;@3;)
        end
      end
      i32.const 2
      local.set 3
      local.get 7
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      local.get 8
      i32.store
      local.get 0
      local.get 0
      i32.load offset=5284
      i32.const 1
      i32.sub
      local.tee 4
      i32.store offset=5284
      local.get 0
      i32.load offset=2992
      local.set 2
      local.get 7
      local.get 4
      i32.const 2
      i32.shl
      i32.add
      local.get 10
      i32.store
      local.get 0
      local.get 0
      i32.load offset=5284
      i32.const 1
      i32.sub
      local.tee 4
      i32.store offset=5284
      local.get 7
      local.get 4
      i32.const 2
      i32.shl
      i32.add
      local.get 2
      i32.store
      local.get 11
      local.get 5
      i32.const 2
      i32.shl
      i32.add
      local.tee 8
      local.get 11
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      local.tee 4
      i32.load16_u
      local.get 11
      local.get 10
      i32.const 2
      i32.shl
      i32.add
      local.tee 6
      i32.load16_u
      i32.add
      i32.store16
      local.get 5
      local.get 9
      i32.add
      local.tee 14
      local.get 9
      local.get 10
      i32.add
      i32.load8_u
      local.tee 10
      local.get 2
      local.get 9
      i32.add
      i32.load8_u
      local.tee 2
      local.get 2
      local.get 10
      i32.lt_u
      select
      i32.const 1
      i32.add
      i32.store8
      local.get 4
      local.get 5
      i32.store16 offset=2
      local.get 6
      local.get 5
      i32.store16 offset=2
      local.get 0
      local.get 5
      i32.store offset=2992
      i32.const 1
      local.set 6
      i32.const 1
      local.set 2
      block  ;; label = @2
        local.get 0
        i32.load offset=5280
        local.tee 4
        i32.const 2
        i32.lt_s
        br_if 0 (;@2;)
        loop  ;; label = @3
          block (result i32)  ;; label = @4
            local.get 3
            local.get 3
            local.get 4
            i32.ge_s
            br_if 0 (;@4;)
            drop
            local.get 11
            local.get 7
            local.get 3
            i32.const 1
            i32.or
            local.tee 4
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.tee 10
            i32.const 2
            i32.shl
            i32.add
            i32.load16_u
            local.tee 2
            local.get 11
            local.get 7
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.tee 15
            i32.const 2
            i32.shl
            i32.add
            i32.load16_u
            local.tee 13
            i32.ge_u
            if  ;; label = @5
              local.get 3
              local.get 2
              local.get 13
              i32.ne
              br_if 1 (;@4;)
              drop
              local.get 3
              local.get 9
              local.get 10
              i32.add
              i32.load8_u
              local.get 9
              local.get 15
              i32.add
              i32.load8_u
              i32.gt_u
              br_if 1 (;@4;)
              drop
            end
            local.get 4
          end
          local.set 2
          local.get 8
          i32.load16_u
          local.tee 3
          local.get 11
          local.get 7
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 4
          i32.const 2
          i32.shl
          i32.add
          i32.load16_u
          local.tee 10
          i32.lt_u
          if  ;; label = @4
            local.get 6
            local.set 2
            br 2 (;@2;)
          end
          block  ;; label = @4
            local.get 3
            local.get 10
            i32.ne
            br_if 0 (;@4;)
            local.get 14
            i32.load8_u
            local.get 4
            local.get 9
            i32.add
            i32.load8_u
            i32.gt_u
            br_if 0 (;@4;)
            local.get 6
            local.set 2
            br 2 (;@2;)
          end
          local.get 7
          local.get 6
          i32.const 2
          i32.shl
          i32.add
          local.get 4
          i32.store
          local.get 2
          local.set 6
          local.get 2
          i32.const 1
          i32.shl
          local.tee 3
          local.get 0
          i32.load offset=5280
          local.tee 4
          i32.le_s
          br_if 0 (;@3;)
        end
      end
      local.get 5
      i32.const 1
      i32.add
      local.set 10
      local.get 7
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      local.get 5
      i32.store
      local.get 0
      i32.load offset=5280
      local.tee 3
      i32.const 1
      i32.gt_s
      br_if 0 (;@1;)
    end
    local.get 0
    local.get 0
    i32.load offset=5284
    i32.const 1
    i32.sub
    local.tee 2
    i32.store offset=5284
    local.get 7
    local.get 2
    i32.const 2
    i32.shl
    i32.add
    local.get 0
    i32.load offset=2992
    i32.store
    local.get 1
    i32.load offset=4
    local.set 6
    local.get 1
    i32.load offset=8
    local.tee 2
    i32.load offset=16
    local.set 4
    local.get 2
    i32.load offset=8
    local.set 14
    local.get 2
    i32.load offset=4
    local.set 18
    local.get 2
    i32.load
    local.set 15
    local.get 1
    i32.load
    local.set 10
    local.get 0
    i32.const 2972
    i32.add
    local.tee 19
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=2
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=2956 align=2
    i32.const 0
    local.set 9
    local.get 10
    local.get 7
    local.get 0
    i32.load offset=5284
    i32.const 2
    i32.shl
    i32.add
    i32.load
    i32.const 2
    i32.shl
    i32.add
    i32.const 0
    i32.store16 offset=2
    block  ;; label = @1
      local.get 0
      i32.load offset=5284
      local.tee 1
      i32.const 571
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      i32.const 2956
      i32.add
      local.set 5
      local.get 1
      i32.const 1
      i32.add
      local.set 2
      i32.const 0
      local.set 3
      loop  ;; label = @2
        local.get 10
        local.get 7
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 1
        i32.const 2
        i32.shl
        local.tee 20
        i32.add
        local.tee 13
        local.get 4
        local.get 10
        local.get 13
        i32.load16_u offset=2
        i32.const 2
        i32.shl
        i32.add
        i32.load16_u offset=2
        local.tee 8
        i32.const 1
        i32.add
        local.get 4
        local.get 8
        i32.le_s
        local.tee 21
        select
        local.tee 17
        i32.store16 offset=2
        block  ;; label = @3
          local.get 1
          local.get 6
          i32.gt_s
          br_if 0 (;@3;)
          local.get 5
          local.get 17
          i32.const 1
          i32.shl
          i32.add
          local.tee 8
          local.get 8
          i32.load16_u
          i32.const 1
          i32.add
          i32.store16
          i32.const 0
          local.set 8
          local.get 1
          local.get 14
          i32.ge_s
          if  ;; label = @4
            local.get 18
            local.get 1
            local.get 14
            i32.sub
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.set 8
          end
          local.get 0
          local.get 0
          i32.load offset=5884
          local.get 13
          i32.load16_u
          local.tee 1
          local.get 8
          local.get 17
          i32.add
          i32.mul
          i32.add
          i32.store offset=5884
          local.get 15
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          local.get 0
          i32.load offset=5888
          local.get 8
          local.get 15
          local.get 20
          i32.add
          i32.load16_u offset=2
          i32.add
          local.get 1
          i32.mul
          i32.add
          i32.store offset=5888
        end
        local.get 3
        local.get 21
        i32.add
        local.set 3
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        i32.const 573
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      local.get 4
      i32.const 1
      i32.shl
      i32.add
      local.set 8
      loop  ;; label = @2
        local.get 4
        local.set 2
        loop  ;; label = @3
          local.get 5
          local.get 2
          local.tee 1
          i32.const 1
          i32.sub
          local.tee 2
          i32.const 1
          i32.shl
          i32.add
          local.tee 14
          i32.load16_u
          local.tee 15
          i32.eqz
          br_if 0 (;@3;)
        end
        local.get 14
        local.get 15
        i32.const 1
        i32.sub
        i32.store16
        local.get 5
        local.get 1
        i32.const 1
        i32.shl
        i32.add
        local.tee 1
        local.get 1
        i32.load16_u
        i32.const 2
        i32.add
        i32.store16
        local.get 8
        local.get 8
        i32.load16_u
        i32.const 1
        i32.sub
        i32.store16
        local.get 3
        i32.const 2
        i32.gt_s
        local.get 3
        i32.const 2
        i32.sub
        local.set 3
        br_if 0 (;@2;)
      end
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      i32.const 573
      local.set 2
      loop  ;; label = @2
        local.get 5
        local.get 4
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u
        local.tee 1
        if  ;; label = @3
          loop  ;; label = @4
            local.get 7
            local.get 2
            i32.const 1
            i32.sub
            local.tee 2
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.tee 3
            local.get 6
            i32.gt_s
            br_if 0 (;@4;)
            local.get 10
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            local.tee 3
            i32.load16_u offset=2
            local.tee 8
            local.get 4
            i32.ne
            if  ;; label = @5
              local.get 0
              local.get 0
              i32.load offset=5884
              local.get 3
              i32.load16_u
              local.get 4
              local.get 8
              i32.sub
              i32.mul
              i32.add
              i32.store offset=5884
              local.get 3
              local.get 4
              i32.store16 offset=2
            end
            local.get 1
            i32.const 1
            i32.sub
            local.tee 1
            br_if 0 (;@4;)
          end
        end
        local.get 4
        i32.const 1
        i32.sub
        local.tee 4
        br_if 0 (;@2;)
      end
    end
    local.get 12
    local.get 0
    i32.load16_u offset=2956
    i32.const 1
    i32.shl
    local.tee 1
    i32.store16 offset=2
    local.get 12
    local.get 1
    local.get 0
    i32.const 2958
    i32.add
    i32.load16_u
    i32.add
    i32.const 1
    i32.shl
    local.tee 1
    i32.store16 offset=4
    local.get 12
    local.get 1
    local.get 0
    i32.const 2960
    i32.add
    i32.load16_u
    i32.add
    i32.const 1
    i32.shl
    local.tee 1
    i32.store16 offset=6
    local.get 12
    local.get 1
    local.get 0
    i32.const 2962
    i32.add
    i32.load16_u
    i32.add
    i32.const 1
    i32.shl
    local.tee 1
    i32.store16 offset=8
    local.get 12
    local.get 1
    local.get 0
    i32.const 2964
    i32.add
    i32.load16_u
    i32.add
    i32.const 1
    i32.shl
    local.tee 1
    i32.store16 offset=10
    local.get 12
    local.get 1
    local.get 0
    i32.const 2966
    i32.add
    i32.load16_u
    i32.add
    i32.const 1
    i32.shl
    local.tee 1
    i32.store16 offset=12
    local.get 12
    local.get 1
    local.get 0
    i32.const 2968
    i32.add
    i32.load16_u
    i32.add
    i32.const 1
    i32.shl
    local.tee 1
    i32.store16 offset=14
    local.get 12
    local.get 1
    local.get 0
    i32.const 2970
    i32.add
    i32.load16_u
    i32.add
    i32.const 1
    i32.shl
    local.tee 1
    i32.store16 offset=16
    local.get 12
    local.get 1
    local.get 19
    i32.load16_u
    i32.add
    i32.const 1
    i32.shl
    local.tee 1
    i32.store16 offset=18
    local.get 12
    local.get 1
    local.get 0
    i32.const 2974
    i32.add
    i32.load16_u
    i32.add
    i32.const 1
    i32.shl
    local.tee 1
    i32.store16 offset=20
    local.get 12
    local.get 1
    local.get 0
    i32.const 2976
    i32.add
    i32.load16_u
    i32.add
    i32.const 1
    i32.shl
    local.tee 1
    i32.store16 offset=22
    local.get 12
    local.get 1
    local.get 0
    i32.const 2978
    i32.add
    i32.load16_u
    i32.add
    i32.const 1
    i32.shl
    local.tee 1
    i32.store16 offset=24
    local.get 12
    local.get 0
    i32.const 2980
    i32.add
    i32.load16_u
    local.get 1
    i32.add
    i32.const 1
    i32.shl
    local.tee 1
    i32.store16 offset=26
    local.get 12
    local.get 0
    i32.const 2982
    i32.add
    i32.load16_u
    local.get 1
    i32.add
    i32.const 1
    i32.shl
    local.tee 1
    i32.store16 offset=28
    local.get 12
    local.get 1
    local.get 0
    i32.const 2984
    i32.add
    i32.load16_u
    i32.add
    i32.const 1
    i32.shl
    i32.store16 offset=30
    local.get 16
    i32.const 0
    i32.ge_s
    if  ;; label = @1
      loop  ;; label = @2
        local.get 11
        local.get 9
        i32.const 2
        i32.shl
        i32.add
        local.tee 4
        i32.load16_u offset=2
        local.tee 0
        if  ;; label = @3
          local.get 12
          local.get 0
          i32.const 1
          i32.shl
          i32.add
          local.tee 1
          local.get 1
          i32.load16_u
          local.tee 2
          i32.const 1
          i32.add
          i32.store16
          local.get 0
          i32.const 3
          i32.and
          local.set 1
          i32.const 0
          local.set 3
          block  ;; label = @4
            local.get 0
            i32.const 4
            i32.lt_u
            if  ;; label = @5
              i32.const 0
              local.set 5
              br 1 (;@4;)
            end
            local.get 0
            i32.const 65532
            i32.and
            local.set 10
            i32.const 0
            local.set 5
            i32.const 0
            local.set 0
            loop  ;; label = @5
              local.get 2
              i32.const 3
              i32.shr_u
              i32.const 1
              i32.and
              local.get 2
              i32.const 2
              i32.shr_u
              i32.const 1
              i32.and
              local.get 2
              i32.const 2
              i32.and
              local.get 5
              local.get 2
              i32.const 1
              i32.and
              i32.or
              i32.const 2
              i32.shl
              i32.or
              i32.or
              i32.const 1
              i32.shl
              i32.or
              local.tee 6
              i32.const 1
              i32.shl
              local.set 5
              local.get 2
              i32.const 4
              i32.shr_u
              local.set 2
              local.get 0
              i32.const 4
              i32.add
              local.tee 0
              local.get 10
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 1
          if  ;; label = @4
            loop  ;; label = @5
              local.get 5
              local.get 2
              i32.const 1
              i32.and
              i32.or
              local.tee 6
              i32.const 1
              i32.shl
              local.set 5
              local.get 2
              i32.const 1
              i32.shr_u
              local.set 2
              local.get 3
              i32.const 1
              i32.add
              local.tee 3
              local.get 1
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 4
          local.get 6
          i32.store16
        end
        local.get 9
        local.get 16
        i32.ne
        local.get 9
        i32.const 1
        i32.add
        local.set 9
        br_if 0 (;@2;)
      end
    end)
  ;; Function 3485
  ;; Public source: Cr_z_copy_with_crc | third_party/externals/zlib/crc32.c | match: exact
  (func $fn_3485 (type 4) (param i32 i32 i32)
    local.get 2
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.load
      local.get 2
      memory.copy
    end
    local.get 0
    local.get 0
    i32.load offset=48
    local.get 1
    local.get 2
    call $fn_563
    i32.store offset=48)
  ;; Function 3486
  ;; Direct callers in the API: pencil_path_builder_arc_to_rotated, pencil_path_builder_r_arc_to, pencil_path_make_from_svg
  (func $fn_3486 (type 112) (param i32 i32 f32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 i64 i64 i64 v128)
    global.get 0
    i32.const 256
    i32.sub
    local.tee 6
    global.set 0
    local.get 0
    call $fn_398
    block  ;; label = @1
      local.get 0
      i32.load offset=260
      local.tee 8
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      local.get 0
      i32.const 256
      i32.add
      local.tee 9
      i32.load
      local.get 8
      i32.const 3
      i32.shl
      i32.add
      i32.const 8
      i32.sub
      i64.load align=4
      local.tee 22
      i64.store offset=224
      local.get 6
      local.get 5
      i64.load align=4
      local.tee 23
      i64.store offset=232
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          f32.load
          local.tee 15
          f32.const 0x0p+0 (;=0;)
          f32.ne
          if  ;; label = @4
            local.get 1
            f32.load offset=4
            local.tee 16
            f32.const 0x0p+0 (;=0;)
            f32.ne
            br_if 1 (;@3;)
          end
          local.get 6
          local.get 23
          i64.store offset=176
          local.get 0
          call $fn_398
          local.get 9
          local.get 6
          i32.const 176
          i32.add
          call $fn_281
          local.get 6
          i32.const 1
          i32.store8 offset=144
          local.get 0
          i32.const 300
          i32.add
          local.get 6
          i32.const 144
          i32.add
          call $fn_333
          local.get 0
          local.get 0
          i32.load offset=396
          i32.const 1
          i32.or
          i32.store offset=396
          br 1 (;@2;)
        end
        local.get 22
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        f32.reinterpret_i32
        local.set 12
        local.get 23
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        f32.reinterpret_i32
        local.set 19
        block  ;; label = @3
          local.get 22
          i32.wrap_i64
          f32.reinterpret_i32
          local.tee 11
          local.get 23
          i32.wrap_i64
          f32.reinterpret_i32
          local.tee 21
          f32.ne
          br_if 0 (;@3;)
          local.get 12
          local.get 19
          f32.ne
          br_if 0 (;@3;)
          local.get 6
          local.get 23
          i64.store offset=176
          local.get 0
          call $fn_398
          local.get 9
          local.get 6
          i32.const 176
          i32.add
          call $fn_281
          local.get 6
          i32.const 1
          i32.store8 offset=144
          local.get 0
          i32.const 300
          i32.add
          local.get 6
          i32.const 144
          i32.add
          call $fn_333
          local.get 0
          local.get 0
          i32.load offset=396
          i32.const 1
          i32.or
          i32.store offset=396
          br 1 (;@2;)
        end
        local.get 6
        i64.const 69784829952
        i64.store offset=208
        local.get 6
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=192
        local.get 6
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=176
        local.get 6
        i32.const 176
        i32.add
        local.tee 5
        local.get 2
        f32.neg
        local.tee 13
        call $fn_3454
        local.get 6
        i32.load offset=212
        local.tee 1
        i32.const 192
        i32.and
        i32.const 128
        i32.eq
        if  ;; label = @3
          local.get 6
          i32.const 15
          i32.const 15
          i32.const 15
          i32.const 192
          local.get 5
          f32.load offset=32
          f32.const 0x1p+0 (;=1;)
          f32.ne
          select
          local.get 5
          f32.load offset=28
          f32.const 0x0p+0 (;=0;)
          f32.ne
          select
          local.get 5
          f32.load offset=24
          f32.const 0x0p+0 (;=0;)
          f32.ne
          select
          local.tee 1
          i32.store offset=212
        end
        local.get 12
        local.get 19
        f32.sub
        f32.const 0x1p-1 (;=0.5;)
        f32.mul
        local.set 17
        local.get 11
        local.get 21
        f32.sub
        f32.const 0x1p-1 (;=0.5;)
        f32.mul
        local.set 12
        local.get 16
        f32.abs
        local.set 18
        local.get 15
        f32.abs
        local.set 14
        block  ;; label = @3
          local.get 1
          i32.const 8
          i32.and
          if  ;; label = @4
            local.get 6
            local.get 12
            i32.reinterpret_f32
            i64.extend_i32_u
            local.get 17
            i32.reinterpret_f32
            i64.extend_i32_u
            i64.const 32
            i64.shl
            i64.or
            local.tee 22
            i64.store offset=56
            local.get 6
            local.get 22
            i64.store offset=144
            local.get 6
            i32.const 168
            i32.add
            local.get 6
            i32.const 176
            i32.add
            local.get 6
            i32.const 56
            i32.add
            call $fn_377
            local.get 6
            f32.load offset=172
            local.set 12
            local.get 6
            f32.load offset=168
            local.set 11
            br 1 (;@3;)
          end
          local.get 6
          local.get 6
          f32.load offset=184
          local.get 12
          local.get 6
          f32.load offset=176
          f32.mul
          local.get 17
          local.get 6
          f32.load offset=180
          f32.mul
          f32.add
          f32.add
          local.tee 11
          f32.store offset=168
          local.get 6
          local.get 6
          f32.load offset=196
          local.get 12
          local.get 6
          f32.load offset=188
          f32.mul
          local.get 17
          local.get 6
          f32.load offset=192
          f32.mul
          f32.add
          f32.add
          local.tee 12
          f32.store offset=172
        end
        local.get 6
        i32.const 176
        i32.add
        local.tee 1
        f32.const 0x1p+0 (;=1;)
        local.get 14
        local.get 11
        local.get 11
        f32.mul
        local.get 15
        local.get 15
        f32.mul
        f32.div
        local.get 12
        local.get 12
        f32.mul
        local.get 16
        local.get 16
        f32.mul
        f32.div
        f32.add
        local.tee 12
        f32.sqrt
        local.tee 11
        f32.mul
        local.get 14
        local.get 12
        f32.const 0x1p+0 (;=1;)
        f32.gt
        local.tee 5
        select
        local.tee 15
        f32.div
        f32.const 0x1p+0 (;=1;)
        local.get 18
        local.get 11
        f32.mul
        local.get 18
        local.get 5
        select
        local.tee 16
        f32.div
        call $fn_462
        global.get 0
        i32.const 48
        i32.sub
        local.tee 7
        global.set 0
        local.get 7
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x3f800000
        v128.store offset=28 align=4
        local.get 7
        f32.const 0x0p+0 (;=0;)
        local.get 13
        f32.const 0x1.1df46ap-6 (;=0.0174533;)
        f32.mul
        local.tee 12
        call $cos_f32_551
        local.tee 11
        local.get 11
        f32.abs
        f32.const 0x1p-16 (;=1.52588e-05;)
        f32.le
        select
        local.tee 13
        f32.store offset=24
        local.get 7
        local.get 13
        f32.store offset=8
        local.get 7
        f32.const 0x0p+0 (;=0;)
        local.get 12
        call $sin_f32_738
        local.tee 11
        local.get 11
        f32.abs
        f32.const 0x1p-16 (;=1.52588e-05;)
        f32.le
        select
        local.tee 12
        f32.store offset=20
        local.get 7
        i32.const 0
        i32.store offset=16
        local.get 7
        local.get 12
        f32.neg
        local.tee 11
        f32.store offset=12
        i32.const 0
        local.get 13
        i32.reinterpret_f32
        local.tee 5
        i32.const 2147483647
        i32.and
        i32.sub
        local.get 5
        local.get 5
        i32.const 0
        i32.lt_s
        select
        local.set 10
        local.get 7
        block (result i32)  ;; label = @3
          i32.const 0
          local.get 12
          i32.reinterpret_f32
          local.tee 8
          i32.const 2147483647
          i32.and
          i32.sub
          local.tee 5
          local.get 8
          local.get 8
          i32.const 0
          i32.lt_s
          select
          local.tee 8
          local.get 5
          local.get 11
          i32.reinterpret_f32
          local.tee 5
          local.get 5
          i32.const 0
          i32.lt_s
          select
          local.tee 5
          i32.or
          if  ;; label = @4
            i32.const 6
            i32.const 22
            i32.const 6
            local.get 8
            select
            i32.const 6
            local.get 5
            select
            local.get 10
            select
            br 1 (;@3;)
          end
          i32.const 2
          i32.const 0
          local.get 10
          i32.const 1065353216
          i32.ne
          select
          i32.const 16
          i32.const 0
          local.get 10
          select
          i32.or
        end
        local.tee 5
        i32.store offset=44
        local.get 5
        i32.const 15
        i32.and
        if  ;; label = @3
          local.get 1
          local.get 1
          local.get 7
          i32.const 8
          i32.add
          call $fn_406
        end
        local.get 7
        i32.const 48
        i32.add
        global.set 0
        local.get 6
        i32.const 2
        i32.store offset=140
        local.get 6
        i32.const 2
        i32.store offset=132
        local.get 6
        local.get 6
        i32.const 144
        i32.add
        i32.store offset=136
        local.get 6
        local.get 6
        i64.load offset=136 align=4
        i64.store offset=48
        local.get 6
        local.get 6
        i32.const 224
        i32.add
        i32.store offset=128
        local.get 6
        local.get 6
        i64.load offset=128 align=4
        i64.store offset=40
        local.get 1
        local.get 6
        i32.const 48
        i32.add
        local.get 6
        i32.const 40
        i32.add
        call $fn_362
        local.get 6
        local.get 6
        f32.load offset=156
        local.get 6
        f32.load offset=148
        f32.sub
        local.tee 13
        f32.store offset=124
        local.get 6
        local.get 6
        f32.load offset=152
        local.get 6
        f32.load offset=144
        f32.sub
        local.tee 11
        f32.store offset=120
        local.get 6
        i32.const 120
        i32.add
        local.tee 1
        f32.load
        local.set 12
        local.get 1
        f32.const 0x0p+0 (;=0;)
        f32.const 0x1p+0 (;=1;)
        local.get 11
        local.get 11
        f32.mul
        local.get 13
        local.get 13
        f32.mul
        f32.add
        f32.div
        f32.const -0x1p-2 (;=-0.25;)
        f32.add
        local.tee 11
        local.get 11
        f32.const 0x0p+0 (;=0;)
        f32.lt
        select
        f32.sqrt
        local.tee 11
        local.get 11
        f32.neg
        local.get 3
        i32.const 0
        i32.ne
        local.get 4
        i32.const 1
        i32.ne
        i32.xor
        select
        local.tee 11
        local.get 1
        f32.load offset=4
        f32.mul
        f32.store offset=4
        local.get 1
        local.get 11
        local.get 12
        f32.mul
        f32.store
        local.get 6
        local.get 6
        f32.load offset=156
        local.tee 11
        local.get 6
        f32.load offset=120
        local.get 11
        local.get 6
        f32.load offset=148
        local.tee 12
        f32.add
        f32.const 0x1p-1 (;=0.5;)
        f32.mul
        f32.add
        local.tee 17
        f32.sub
        local.tee 14
        f32.store offset=156
        local.get 6
        local.get 6
        f32.load offset=152
        local.tee 11
        local.get 11
        local.get 6
        f32.load offset=144
        local.tee 11
        f32.add
        f32.const 0x1p-1 (;=0.5;)
        f32.mul
        local.get 6
        f32.load offset=124
        f32.sub
        local.tee 18
        f32.sub
        local.tee 13
        f32.store offset=152
        local.get 6
        local.get 12
        local.get 17
        f32.sub
        local.tee 12
        f32.store offset=148
        local.get 6
        local.get 11
        local.get 18
        f32.sub
        local.tee 11
        f32.store offset=144
        local.get 12
        local.get 11
        call $fn_1402
        local.set 20
        local.get 14
        local.get 13
        call $fn_1402
        local.get 20
        f32.sub
        local.set 11
        block (result f32)  ;; label = @3
          block  ;; label = @4
            local.get 4
            br_if 0 (;@4;)
            local.get 11
            f32.const 0x0p+0 (;=0;)
            f32.lt
            i32.eqz
            br_if 0 (;@4;)
            local.get 11
            f32.const 0x1.921fb6p+2 (;=6.28319;)
            f32.add
            br 1 (;@3;)
          end
          local.get 11
          f32.const -0x1.921fb6p+2 (;=-6.28319;)
          f32.add
          local.get 11
          local.get 11
          f32.const 0x0p+0 (;=0;)
          f32.gt
          select
          local.get 11
          local.get 4
          select
        end
        local.tee 11
        f32.abs
        f32.const 0x1.a5a84ep-19 (;=3.14159e-06;)
        f32.lt
        if  ;; label = @3
          local.get 6
          local.get 23
          i64.store offset=96
          local.get 0
          call $fn_398
          local.get 9
          local.get 6
          i32.const 96
          i32.add
          call $fn_281
          local.get 6
          i32.const 1
          i32.store8 offset=255
          local.get 0
          i32.const 300
          i32.add
          local.get 6
          i32.const 255
          i32.add
          call $fn_333
          local.get 0
          local.get 0
          i32.load offset=396
          i32.const 1
          i32.or
          i32.store offset=396
          br 1 (;@2;)
        end
        local.get 6
        i32.const 176
        i32.add
        local.tee 1
        local.get 2
        call $fn_3454
        local.get 1
        local.get 15
        local.get 16
        call $fn_972
        local.get 11
        local.get 11
        f32.const 0x1.0c1524p+1 (;=2.0944;)
        f32.div
        f32.abs
        f32.ceil
        local.tee 2
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        local.get 2
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        f32.lt
        select
        local.tee 2
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        local.get 2
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        f32.gt
        select
        i32.trunc_sat_f32_s
        local.tee 5
        f32.convert_i32_s
        f32.div
        local.tee 14
        f32.const 0x1p-1 (;=0.5;)
        f32.mul
        call $fn_1056
        local.tee 13
        local.get 13
        f32.sub
        local.tee 2
        local.get 2
        f32.ne
        br_if 0 (;@2;)
        local.get 14
        call $cos_f32_551
        local.set 2
        i32.const 0
        local.set 4
        block  ;; label = @3
          local.get 16
          local.get 16
          f32.floor
          f32.ne
          br_if 0 (;@3;)
          local.get 15
          local.get 15
          f32.floor
          f32.ne
          br_if 0 (;@3;)
          f32.const 0x1.921fb6p+0 (;=1.5708;)
          local.get 14
          f32.abs
          f32.sub
          f32.abs
          f32.const 0x1p-12 (;=0.000244141;)
          f32.le
          i32.eqz
          br_if 0 (;@3;)
          local.get 21
          f32.floor
          local.get 21
          f32.ne
          br_if 0 (;@3;)
          local.get 19
          f32.floor
          local.get 19
          f32.eq
          local.set 4
        end
        local.get 5
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 2
          f32.const 0x1p-1 (;=0.5;)
          f32.mul
          f32.const 0x1p-1 (;=0.5;)
          f32.add
          f32.sqrt
          local.set 12
          i32.const 0
          local.set 1
          local.get 6
          i32.const 96
          i32.add
          i32.const 8
          i32.or
          local.set 3
          loop  ;; label = @4
            local.get 6
            local.get 17
            f32.const 0x0p+0 (;=0;)
            local.get 14
            local.get 20
            f32.add
            local.tee 20
            call $sin_f32_738
            local.tee 2
            local.get 2
            f32.abs
            f32.const 0x1p-16 (;=1.52588e-05;)
            f32.le
            select
            local.tee 11
            f32.add
            f32.store offset=156
            local.get 6
            local.get 18
            f32.const 0x0p+0 (;=0;)
            local.get 20
            call $cos_f32_551
            local.tee 2
            local.get 2
            f32.abs
            f32.const 0x1p-16 (;=1.52588e-05;)
            f32.le
            select
            local.tee 2
            f32.add
            f32.store offset=152
            local.get 6
            i32.const 2
            i32.store offset=92
            local.get 6
            i32.const 2
            i32.store offset=84
            local.get 6
            local.get 13
            local.get 11
            f32.mul
            local.get 6
            i64.load offset=152
            local.tee 22
            i32.wrap_i64
            f32.reinterpret_i32
            f32.add
            f32.store offset=144
            local.get 6
            local.get 22
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            f32.reinterpret_i32
            local.get 13
            local.get 2
            f32.mul
            f32.sub
            f32.store offset=148
            local.get 6
            local.get 6
            i32.const 96
            i32.add
            i32.store offset=88
            local.get 6
            local.get 6
            i64.load offset=88 align=4
            i64.store offset=32
            local.get 6
            local.get 6
            i32.const 144
            i32.add
            i32.store offset=80
            local.get 6
            local.get 6
            i64.load offset=80 align=4
            i64.store offset=24
            local.get 6
            i32.const 176
            i32.add
            local.get 6
            i32.const 32
            i32.add
            local.get 6
            i32.const 24
            i32.add
            call $fn_362
            local.get 4
            if  ;; label = @5
              local.get 6
              local.get 6
              v128.load64_zero offset=96
              f64x2.promote_low_f32x4
              v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
              f64x2.add
              f64x2.floor
              local.tee 25
              f64x2.extract_lane 0
              f32.demote_f64
              f32x4.splat
              local.get 25
              f64x2.extract_lane 1
              f32.demote_f64
              f32x4.replace_lane 1
              local.get 3
              v128.load64_zero
              f64x2.promote_low_f32x4
              v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
              f64x2.add
              f64x2.floor
              local.tee 25
              f64x2.extract_lane 0
              f32.demote_f64
              f32x4.replace_lane 2
              local.get 25
              f64x2.extract_lane 1
              f32.demote_f64
              f32x4.replace_lane 3
              v128.store offset=96
            end
            local.get 6
            local.get 6
            i64.load offset=96
            local.tee 24
            i64.store offset=72
            local.get 6
            local.get 6
            i64.load offset=104
            local.tee 22
            i64.store offset=64
            local.get 6
            local.get 24
            i64.store offset=16
            local.get 6
            local.get 22
            i64.store offset=8
            local.get 0
            local.get 6
            i32.const 16
            i32.add
            local.get 6
            i32.const 8
            i32.add
            local.get 12
            call $fn_607
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.load offset=260
        local.tee 0
        i32.eqz
        br_if 1 (;@1;)
        local.get 9
        i32.load
        local.get 0
        i32.const 3
        i32.shl
        i32.add
        i32.const 8
        i32.sub
        local.get 23
        i64.store align=4
      end
      local.get 6
      i32.const 256
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 3487
  ;; Public source: png_realloc_array | third_party/externals/libpng/pngmem.c | match: exact
  (func $fn_3487 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 1
      local.get 2
      select
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 3
        local.get 2
        i32.const 2147483647
        i32.xor
        i32.gt_u
        br_if 0 (;@2;)
        local.get 4
        i64.extend_i32_u
        local.get 2
        local.get 3
        i32.add
        local.tee 6
        i64.extend_i32_u
        i64.mul
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        br_if 0 (;@2;)
        local.get 4
        local.get 6
        i32.mul
        local.set 6
        block (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=748
            local.tee 7
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            local.get 6
            local.get 7
            call_indirect (type 3)
            br 1 (;@3;)
          end
          local.get 6
          call $malloc
        end
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 4
          i32.mul
          local.tee 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          local.get 5
          memory.copy
        end
        local.get 3
        local.get 4
        i32.mul
        local.tee 1
        if  ;; label = @3
          local.get 0
          local.get 5
          i32.add
          i32.const 0
          local.get 1
          memory.fill
        end
        local.get 0
        local.set 5
      end
      local.get 5
      return
    end
    local.get 0
    i32.const 68727
    call $fn_284
    unreachable)
  ;; Function 3488
  ;; Public source: SkPathBuilder::arcTo(SkRect const&, float, float, bool)::$_0::operator()(SkPoint const&) const | src/core/SkPathBuilder.cpp | match: exact
  (func $fn_3488 (type 4) (param i32 i32 i32)
    (local i32 i32 i64 v128)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 3
          local.get 2
          i64.load align=4
          local.tee 5
          i64.store
          local.get 1
          i32.const 300
          i32.add
          local.set 0
          block  ;; label = @4
            local.get 1
            i32.load offset=304
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load
            local.get 2
            i32.add
            i32.const 1
            i32.sub
            i32.load8_u
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=260
            local.tee 0
            i32.eqz
            br_if 3 (;@1;)
            local.get 1
            i32.load offset=256
            local.get 0
            i32.const 3
            i32.shl
            i32.add
            i32.const 8
            i32.sub
            local.get 5
            i64.store align=4
            br 2 (;@2;)
          end
          local.get 1
          local.get 1
          i32.load offset=260
          i32.store offset=400
          local.get 1
          i32.const 256
          i32.add
          local.get 3
          call $fn_281
          local.get 3
          i32.const 0
          i32.store8 offset=15
          local.get 0
          local.get 3
          i32.const 15
          i32.add
          call $fn_333
          local.get 1
          i32.load8_u offset=404
          i32.const 1
          i32.sub
          i32.const 255
          i32.and
          i32.const 1
          i32.le_u
          if  ;; label = @4
            local.get 1
            i32.const 0
            i32.store8 offset=404
          end
          local.get 1
          i32.const 4
          i32.store offset=392
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=260
        local.tee 0
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        i32.const 256
        i32.add
        local.tee 4
        i32.load
        local.get 0
        i32.const 3
        i32.shl
        i32.add
        i32.const 8
        i32.sub
        v128.load64_zero align=4
        local.get 2
        v128.load64_zero align=4
        f32x4.sub
        f32x4.abs
        v128.const i32x4 0x39800000 0x39800000 0x39800000 0x39800000
        f32x4.le
        local.tee 6
        i64x2.extract_lane 0
        local.get 6
        i64x2.extend_low_i32x4_s
        i64x2.extract_lane 1
        i64.and
        i32.wrap_i64
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        local.get 3
        local.get 2
        i64.load align=4
        i64.store
        local.get 1
        call $fn_398
        local.get 4
        local.get 3
        call $fn_281
        local.get 3
        i32.const 1
        i32.store8 offset=15
        local.get 1
        i32.const 300
        i32.add
        local.get 3
        i32.const 15
        i32.add
        call $fn_333
        local.get 1
        local.get 1
        i32.load offset=396
        i32.const 1
        i32.or
        i32.store offset=396
      end
      local.get 3
      i32.const 16
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 3489
  ;; Public source: BrotliDecoderHuffmanTreeGroupInit | third_party/externals/brotli/c/dec/state.c | match: exact
  (func $fn_3489 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=32
    local.get 4
    i32.const 2
    i32.shl
    local.tee 5
    local.get 3
    i32.const 377
    i32.add
    i32.mul
    local.get 0
    i32.load offset=24
    call_indirect (type 3)
    local.set 0
    local.get 1
    local.get 4
    i32.store16 offset=12
    local.get 1
    local.get 3
    i32.store16 offset=10
    local.get 1
    local.get 2
    i32.store16 offset=8
    local.get 1
    local.get 0
    i32.store
    local.get 1
    local.get 0
    local.get 5
    i32.add
    i32.store offset=4
    local.get 0
    i32.const 0
    i32.ne)
  ;; Function 3490
  ;; Public source: BrotliWarmupBitReader | third_party/externals/brotli/c/dec/bit_reader.c | match: exact
  (func $fn_3490 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 1
      i32.const 32
      i32.ne
      if  ;; label = @2
        local.get 1
        i32.const 8
        i32.sub
        local.set 2
        local.get 0
        i32.load offset=8
        local.set 1
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=12
      local.tee 1
      i32.eqz
      if  ;; label = @2
        i32.const 0
        return
      end
      local.get 0
      local.get 0
      i32.load
      i32.const 8
      i32.shr_u
      local.tee 2
      i32.store
      local.get 0
      i32.load offset=8
      local.tee 3
      i32.load8_u
      local.set 4
      local.get 0
      local.get 1
      i32.const 1
      i32.sub
      i32.store offset=12
      local.get 0
      i32.const 24
      i32.store offset=4
      local.get 0
      local.get 3
      i32.const 1
      i32.add
      local.tee 1
      i32.store offset=8
      local.get 0
      local.get 4
      i32.const 24
      i32.shl
      local.get 2
      i32.or
      i32.store
      i32.const 16
      local.set 2
    end
    block  ;; label = @1
      local.get 1
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.const 8
      i32.shr_u
      local.tee 4
      i32.store
      local.get 1
      i32.load8_u
      local.set 5
      local.get 0
      local.get 3
      i32.const 1
      i32.sub
      i32.store offset=12
      local.get 0
      local.get 2
      i32.store offset=4
      local.get 0
      local.get 1
      i32.const 1
      i32.add
      i32.store offset=8
      local.get 0
      local.get 5
      i32.const 24
      i32.shl
      local.get 4
      i32.or
      i32.store
    end
    i32.const 1)
  ;; Function 3491
  ;; Public source: inflate_table | third_party/externals/freetype/src/gzip/ftgzip.c | match: exact
  (func $fn_3491 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 6
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=48
    local.get 6
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=32
    block  ;; label = @1
      block  ;; label = @2
        block (result i32)  ;; label = @3
          block  ;; label = @4
            block (result i32)  ;; label = @5
              local.get 2
              if  ;; label = @6
                local.get 2
                i32.const 4
                i32.ge_u
                if  ;; label = @7
                  local.get 1
                  i32.const 6
                  i32.add
                  local.set 8
                  local.get 1
                  i32.const 4
                  i32.add
                  local.set 13
                  local.get 1
                  i32.const 2
                  i32.add
                  local.set 11
                  local.get 2
                  i32.const -4
                  i32.and
                  local.set 12
                  loop  ;; label = @8
                    local.get 6
                    i32.const 32
                    i32.add
                    local.tee 15
                    local.get 1
                    local.get 10
                    i32.const 1
                    i32.shl
                    local.tee 9
                    i32.add
                    i32.load16_u
                    i32.const 1
                    i32.shl
                    i32.add
                    local.tee 17
                    local.get 17
                    i32.load16_u
                    i32.const 1
                    i32.add
                    i32.store16
                    local.get 9
                    local.get 11
                    i32.add
                    i32.load16_u
                    i32.const 1
                    i32.shl
                    local.get 15
                    i32.add
                    local.tee 17
                    local.get 17
                    i32.load16_u
                    i32.const 1
                    i32.add
                    i32.store16
                    local.get 9
                    local.get 13
                    i32.add
                    i32.load16_u
                    i32.const 1
                    i32.shl
                    local.get 15
                    i32.add
                    local.tee 17
                    local.get 17
                    i32.load16_u
                    i32.const 1
                    i32.add
                    i32.store16
                    local.get 8
                    local.get 9
                    i32.add
                    i32.load16_u
                    i32.const 1
                    i32.shl
                    local.get 15
                    i32.add
                    local.tee 9
                    local.get 9
                    i32.load16_u
                    i32.const 1
                    i32.add
                    i32.store16
                    local.get 10
                    i32.const 4
                    i32.add
                    local.set 10
                    local.get 14
                    i32.const 4
                    i32.add
                    local.tee 14
                    local.get 12
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 2
                i32.const 3
                i32.and
                local.tee 9
                if  ;; label = @7
                  loop  ;; label = @8
                    local.get 6
                    i32.const 32
                    i32.add
                    local.get 1
                    local.get 10
                    i32.const 1
                    i32.shl
                    i32.add
                    i32.load16_u
                    i32.const 1
                    i32.shl
                    i32.add
                    local.tee 8
                    local.get 8
                    i32.load16_u
                    i32.const 1
                    i32.add
                    i32.store16
                    local.get 10
                    i32.const 1
                    i32.add
                    local.set 10
                    local.get 7
                    i32.const 1
                    i32.add
                    local.tee 7
                    local.get 9
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 4
                i32.load
                local.tee 10
                local.get 6
                i32.load16_u offset=62
                local.tee 16
                i32.eqz
                br_if 1 (;@5;)
                drop
                i32.const 15
                local.set 11
                br 2 (;@4;)
              end
              local.get 4
              i32.load
            end
            local.set 10
            i32.const 0
            local.set 16
            local.get 6
            i32.load16_u offset=60
            if  ;; label = @5
              i32.const 14
              local.set 11
              br 1 (;@4;)
            end
            local.get 6
            i32.load16_u offset=58
            if  ;; label = @5
              i32.const 13
              local.set 11
              br 1 (;@4;)
            end
            local.get 6
            i32.load16_u offset=56
            if  ;; label = @5
              i32.const 12
              local.set 11
              br 1 (;@4;)
            end
            local.get 6
            i32.load16_u offset=54
            if  ;; label = @5
              i32.const 11
              local.set 11
              br 1 (;@4;)
            end
            local.get 6
            i32.load16_u offset=52
            if  ;; label = @5
              i32.const 10
              local.set 11
              br 1 (;@4;)
            end
            local.get 6
            i32.load16_u offset=50
            if  ;; label = @5
              i32.const 9
              local.set 11
              br 1 (;@4;)
            end
            local.get 6
            i32.load16_u offset=48
            if  ;; label = @5
              i32.const 8
              local.set 11
              br 1 (;@4;)
            end
            local.get 6
            i32.load16_u offset=46
            if  ;; label = @5
              i32.const 7
              local.set 11
              br 1 (;@4;)
            end
            local.get 6
            i32.load16_u offset=44
            if  ;; label = @5
              i32.const 6
              local.set 11
              br 1 (;@4;)
            end
            local.get 6
            i32.load16_u offset=42
            if  ;; label = @5
              i32.const 5
              local.set 11
              br 1 (;@4;)
            end
            local.get 6
            i32.load16_u offset=40
            if  ;; label = @5
              i32.const 4
              local.set 11
              br 1 (;@4;)
            end
            local.get 6
            i32.load16_u offset=38
            if  ;; label = @5
              i32.const 3
              local.set 11
              br 1 (;@4;)
            end
            local.get 6
            i32.load16_u offset=36
            if  ;; label = @5
              i32.const 2
              local.set 11
              br 1 (;@4;)
            end
            local.get 6
            i32.load16_u offset=34
            i32.eqz
            if  ;; label = @5
              local.get 3
              local.get 3
              i32.load
              local.tee 0
              i32.const 4
              i32.add
              i32.store
              local.get 0
              i32.const 320
              i32.store align=2
              local.get 3
              local.get 3
              i32.load
              local.tee 0
              i32.const 4
              i32.add
              i32.store
              local.get 0
              i32.const 320
              i32.store align=2
              i32.const 1
              local.set 12
              br 3 (;@2;)
            end
            local.get 10
            i32.const 0
            i32.ne
            local.set 9
            i32.const 1
            local.set 11
            i32.const 1
            local.set 10
            i32.const 0
            br 1 (;@3;)
          end
          local.get 10
          local.get 11
          local.get 10
          local.get 11
          i32.lt_u
          select
          local.set 9
          i32.const 1
          local.set 10
          block  ;; label = @4
            loop  ;; label = @5
              local.get 6
              i32.const 32
              i32.add
              local.get 10
              i32.const 1
              i32.shl
              i32.add
              i32.load16_u
              br_if 1 (;@4;)
              local.get 10
              i32.const 1
              i32.add
              local.tee 10
              local.get 11
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 11
            local.set 10
          end
          i32.const 1
        end
        local.set 15
        i32.const -1
        local.set 7
        local.get 6
        i32.load16_u offset=34
        local.tee 8
        i32.const 2
        i32.gt_u
        br_if 1 (;@1;)
        i32.const 4
        local.get 8
        i32.const 1
        i32.shl
        i32.sub
        i32.const 65534
        i32.and
        local.get 6
        i32.load16_u offset=36
        local.tee 13
        i32.sub
        local.tee 14
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 14
        i32.const 1
        i32.shl
        local.get 6
        i32.load16_u offset=38
        local.tee 14
        i32.sub
        local.tee 12
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 12
        i32.const 1
        i32.shl
        local.get 6
        i32.load16_u offset=40
        local.tee 12
        i32.sub
        local.tee 17
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 17
        i32.const 1
        i32.shl
        local.get 6
        i32.load16_u offset=42
        local.tee 17
        i32.sub
        local.tee 24
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 24
        i32.const 1
        i32.shl
        local.get 6
        i32.load16_u offset=44
        local.tee 24
        i32.sub
        local.tee 18
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 18
        i32.const 1
        i32.shl
        local.get 6
        i32.load16_u offset=46
        local.tee 18
        i32.sub
        local.tee 19
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 19
        i32.const 1
        i32.shl
        local.get 6
        i32.load16_u offset=48
        local.tee 19
        i32.sub
        local.tee 20
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 20
        i32.const 1
        i32.shl
        local.get 6
        i32.load16_u offset=50
        local.tee 20
        i32.sub
        local.tee 21
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 21
        i32.const 1
        i32.shl
        local.get 6
        i32.load16_u offset=52
        local.tee 21
        i32.sub
        local.tee 23
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 23
        i32.const 1
        i32.shl
        local.get 6
        i32.load16_u offset=54
        local.tee 23
        i32.sub
        local.tee 22
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 22
        i32.const 1
        i32.shl
        local.get 6
        i32.load16_u offset=56
        local.tee 22
        i32.sub
        local.tee 25
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 25
        i32.const 1
        i32.shl
        local.get 6
        i32.load16_u offset=58
        local.tee 25
        i32.sub
        local.tee 26
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 26
        i32.const 1
        i32.shl
        local.get 6
        i32.load16_u offset=60
        local.tee 26
        i32.sub
        local.tee 27
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 27
        i32.const 1
        i32.shl
        local.tee 27
        local.get 16
        i32.lt_u
        br_if 1 (;@1;)
        local.get 16
        local.get 27
        i32.ne
        i32.const 0
        local.get 0
        i32.eqz
        local.get 15
        i32.or
        select
        br_if 1 (;@1;)
        local.get 9
        local.get 10
        i32.gt_u
        local.set 16
        i32.const 0
        local.set 7
        local.get 6
        i32.const 0
        i32.store16 offset=2
        local.get 6
        local.get 8
        i32.store16 offset=4
        local.get 6
        local.get 8
        local.get 13
        i32.add
        local.tee 8
        i32.store16 offset=6
        local.get 6
        local.get 8
        local.get 14
        i32.add
        local.tee 8
        i32.store16 offset=8
        local.get 6
        local.get 8
        local.get 12
        i32.add
        local.tee 8
        i32.store16 offset=10
        local.get 6
        local.get 8
        local.get 17
        i32.add
        local.tee 8
        i32.store16 offset=12
        local.get 6
        local.get 8
        local.get 24
        i32.add
        local.tee 8
        i32.store16 offset=14
        local.get 6
        local.get 8
        local.get 18
        i32.add
        local.tee 8
        i32.store16 offset=16
        local.get 6
        local.get 8
        local.get 19
        i32.add
        local.tee 8
        i32.store16 offset=18
        local.get 6
        local.get 8
        local.get 20
        i32.add
        local.tee 8
        i32.store16 offset=20
        local.get 6
        local.get 8
        local.get 21
        i32.add
        local.tee 8
        i32.store16 offset=22
        local.get 6
        local.get 8
        local.get 23
        i32.add
        local.tee 8
        i32.store16 offset=24
        local.get 6
        local.get 8
        local.get 22
        i32.add
        local.tee 8
        i32.store16 offset=26
        local.get 6
        local.get 8
        local.get 25
        i32.add
        local.tee 8
        i32.store16 offset=28
        local.get 6
        local.get 8
        local.get 26
        i32.add
        i32.store16 offset=30
        block  ;; label = @3
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const 1
          i32.ne
          if  ;; label = @4
            local.get 2
            i32.const -2
            i32.and
            local.set 8
            i32.const 0
            local.set 14
            loop  ;; label = @5
              local.get 1
              local.get 7
              i32.const 1
              i32.shl
              i32.add
              i32.load16_u
              local.tee 13
              if  ;; label = @6
                local.get 6
                local.get 13
                i32.const 1
                i32.shl
                i32.add
                local.tee 13
                local.get 13
                i32.load16_u
                local.tee 13
                i32.const 1
                i32.add
                i32.store16
                local.get 5
                local.get 13
                i32.const 1
                i32.shl
                i32.add
                local.get 7
                i32.store16
              end
              local.get 1
              local.get 7
              i32.const 1
              i32.or
              local.tee 13
              i32.const 1
              i32.shl
              i32.add
              i32.load16_u
              local.tee 12
              if  ;; label = @6
                local.get 6
                local.get 12
                i32.const 1
                i32.shl
                i32.add
                local.tee 12
                local.get 12
                i32.load16_u
                local.tee 12
                i32.const 1
                i32.add
                i32.store16
                local.get 5
                local.get 12
                i32.const 1
                i32.shl
                i32.add
                local.get 13
                i32.store16
              end
              local.get 7
              i32.const 2
              i32.add
              local.set 7
              local.get 14
              i32.const 2
              i32.add
              local.tee 14
              local.get 8
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 2
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          local.get 7
          i32.const 1
          i32.shl
          i32.add
          i32.load16_u
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          local.tee 2
          local.get 2
          i32.load16_u
          local.tee 2
          i32.const 1
          i32.add
          i32.store16
          local.get 5
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          local.get 7
          i32.store16
        end
        local.get 9
        local.get 10
        local.get 16
        select
        local.set 12
        i32.const 20
        local.set 18
        i32.const 0
        local.set 23
        local.get 5
        local.tee 8
        local.set 17
        i32.const 0
        local.set 19
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              br_table 2 (;@3;) 0 (;@5;) 1 (;@4;)
            end
            i32.const 1
            local.set 7
            local.get 12
            i32.const 9
            i32.gt_u
            br_if 3 (;@1;)
            i32.const 170816
            local.set 17
            i32.const 170752
            local.set 8
            i32.const 257
            local.set 18
            i32.const 1
            local.set 19
            br 1 (;@3;)
          end
          i32.const 170944
          local.set 17
          i32.const 170880
          local.set 8
          local.get 0
          i32.const 2
          i32.eq
          local.set 23
          i32.const 0
          local.set 18
          local.get 0
          i32.const 2
          i32.ne
          if  ;; label = @4
            br 1 (;@3;)
          end
          i32.const 1
          local.set 7
          local.get 12
          i32.const 9
          i32.gt_u
          br_if 2 (;@1;)
        end
        i32.const 1
        local.get 12
        i32.shl
        local.tee 20
        i32.const 1
        i32.sub
        local.set 25
        local.get 3
        i32.load
        local.set 21
        i32.const 0
        local.set 2
        local.get 12
        local.set 9
        i32.const 0
        local.set 0
        i32.const 0
        local.set 16
        i32.const -1
        local.set 13
        loop  ;; label = @3
          i32.const 1
          local.get 9
          i32.shl
          local.set 24
          block  ;; label = @4
            loop  ;; label = @5
              block (result i32)  ;; label = @6
                i32.const 0
                local.get 18
                local.get 5
                local.get 2
                i32.const 1
                i32.shl
                i32.add
                i32.load16_u
                local.tee 9
                i32.const 1
                i32.add
                i32.gt_u
                br_if 0 (;@6;)
                drop
                local.get 9
                local.get 18
                i32.lt_u
                if  ;; label = @7
                  i32.const 0
                  local.set 9
                  i32.const 96
                  br 1 (;@6;)
                end
                local.get 8
                local.get 9
                local.get 18
                i32.sub
                i32.const 1
                i32.shl
                local.tee 7
                i32.add
                i32.load16_u
                local.set 9
                local.get 7
                local.get 17
                i32.add
                i32.load8_u
              end
              local.set 14
              i32.const -1
              local.get 10
              local.get 0
              i32.sub
              local.tee 15
              i32.shl
              local.set 26
              local.get 21
              local.get 16
              local.get 0
              i32.shr_u
              i32.const 2
              i32.shl
              i32.add
              local.set 27
              local.get 24
              local.set 7
              loop  ;; label = @6
                local.get 27
                local.get 7
                local.get 26
                i32.add
                local.tee 7
                i32.const 2
                i32.shl
                i32.add
                local.tee 22
                local.get 9
                i32.store16 offset=2
                local.get 22
                local.get 15
                i32.store8 offset=1
                local.get 22
                local.get 14
                i32.store8
                local.get 7
                br_if 0 (;@6;)
              end
              i32.const 1
              local.get 10
              i32.const 1
              i32.sub
              i32.shl
              local.set 14
              loop  ;; label = @6
                local.get 14
                local.tee 7
                i32.const 1
                i32.shr_u
                local.set 14
                local.get 7
                local.get 16
                i32.and
                br_if 0 (;@6;)
              end
              local.get 6
              i32.const 32
              i32.add
              local.get 10
              i32.const 1
              i32.shl
              i32.add
              local.tee 9
              local.get 9
              i32.load16_u
              i32.const 1
              i32.sub
              local.tee 9
              i32.store16
              local.get 7
              i32.const 1
              i32.sub
              local.get 16
              i32.and
              local.get 7
              i32.add
              i32.const 0
              local.get 7
              select
              local.set 16
              local.get 2
              i32.const 1
              i32.add
              local.set 2
              local.get 9
              i32.const 65535
              i32.and
              i32.eqz
              if  ;; label = @6
                local.get 10
                local.get 11
                i32.eq
                br_if 2 (;@4;)
                local.get 1
                local.get 5
                local.get 2
                i32.const 1
                i32.shl
                i32.add
                i32.load16_u
                i32.const 1
                i32.shl
                i32.add
                i32.load16_u
                local.set 10
              end
              local.get 10
              local.get 12
              i32.le_u
              br_if 0 (;@5;)
              local.get 16
              local.get 25
              i32.and
              local.tee 14
              local.get 13
              i32.eq
              br_if 0 (;@5;)
            end
            i32.const 1
            local.get 10
            local.get 0
            local.get 12
            local.get 0
            select
            local.tee 0
            i32.sub
            local.tee 9
            i32.shl
            local.set 15
            local.get 10
            local.get 11
            i32.lt_u
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.add
              local.set 22
              local.get 11
              local.get 0
              i32.sub
              local.set 13
              local.get 10
              local.set 7
              block  ;; label = @6
                loop  ;; label = @7
                  local.get 15
                  local.get 6
                  i32.const 32
                  i32.add
                  local.get 7
                  i32.const 1
                  i32.shl
                  i32.add
                  i32.load16_u
                  i32.sub
                  local.tee 7
                  i32.const 0
                  i32.le_s
                  br_if 1 (;@6;)
                  local.get 7
                  i32.const 1
                  i32.shl
                  local.set 15
                  local.get 9
                  local.get 22
                  i32.add
                  local.set 7
                  local.get 9
                  i32.const 1
                  i32.add
                  local.set 9
                  local.get 7
                  local.get 11
                  i32.lt_u
                  br_if 0 (;@7;)
                end
                local.get 13
                local.set 9
              end
              i32.const 1
              local.get 9
              i32.shl
              local.set 15
            end
            i32.const 1
            local.set 7
            local.get 19
            local.get 15
            local.get 20
            i32.add
            local.tee 20
            i32.const 852
            i32.gt_u
            i32.and
            br_if 3 (;@1;)
            local.get 23
            local.get 20
            i32.const 592
            i32.gt_u
            i32.and
            br_if 3 (;@1;)
            local.get 3
            i32.load
            local.tee 13
            local.get 14
            i32.const 2
            i32.shl
            i32.add
            local.tee 7
            local.get 12
            i32.store8 offset=1
            local.get 7
            local.get 9
            i32.store8
            local.get 7
            local.get 21
            local.get 24
            i32.const 2
            i32.shl
            i32.add
            local.tee 21
            local.get 13
            i32.sub
            i32.const 2
            i32.shr_u
            i32.store16 offset=2
            local.get 14
            local.set 13
            br 1 (;@3;)
          end
        end
        local.get 16
        if  ;; label = @3
          local.get 21
          local.get 16
          i32.const 2
          i32.shl
          i32.add
          local.tee 0
          i32.const 0
          i32.store16 offset=2
          local.get 0
          local.get 15
          i32.store8 offset=1
          local.get 0
          i32.const 64
          i32.store8
        end
        local.get 3
        local.get 3
        i32.load
        local.get 20
        i32.const 2
        i32.shl
        i32.add
        i32.store
      end
      local.get 4
      local.get 12
      i32.store
      i32.const 0
      local.set 7
    end
    local.get 7)
  ;; Function 3492
  ;; Direct call path from pencil_path_builder_r_quad_to
  ;; Direct callers in the API: pencil_path_builder_r_quad_to
  (func $via_path_builder_r_quad_to_3492 (type 4) (param i32 i32 i32)
    (local i32 i32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    call $fn_398
    local.get 0
    i32.load offset=260
    local.tee 4
    i32.eqz
    if  ;; label = @1
      unreachable
    end
    local.get 0
    i32.load offset=256
    local.get 4
    i32.const 3
    i32.shl
    i32.add
    local.tee 4
    i32.const 8
    i32.sub
    f32.load
    local.set 5
    local.get 4
    i32.const 4
    i32.sub
    f32.load
    local.set 6
    local.get 1
    f32.load
    local.set 7
    local.get 1
    f32.load offset=4
    local.set 8
    local.get 2
    f32.load
    local.set 9
    local.get 2
    f32.load offset=4
    local.set 10
    local.get 0
    call $fn_398
    local.get 0
    i32.const 256
    i32.add
    i32.const 2
    call $fn_470
    local.tee 1
    local.get 6
    local.get 10
    f32.add
    f32.store offset=12
    local.get 1
    local.get 5
    local.get 9
    f32.add
    f32.store offset=8
    local.get 1
    local.get 6
    local.get 8
    f32.add
    f32.store offset=4
    local.get 1
    local.get 5
    local.get 7
    f32.add
    f32.store
    local.get 3
    i32.const 2
    i32.store8 offset=15
    local.get 0
    i32.const 300
    i32.add
    local.get 3
    i32.const 15
    i32.add
    call $fn_333
    local.get 0
    local.get 0
    i32.load offset=396
    i32.const 2
    i32.or
    i32.store offset=396
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 3493
  ;; Public source: psh_globals_set_scale | third_party/externals/freetype/src/pshinter/pshinter.c | match: close
  ;; Initial table slot: 1718
  (func $fn_3493 (type 9) (param i32 i32 i32 i32 i32)
    (local i64 i64 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=200
      local.get 1
      i32.eq
      if  ;; label = @2
        local.get 3
        local.get 0
        i32.load offset=204
        i32.eq
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 3
      i32.store offset=204
      local.get 0
      local.get 1
      i32.store offset=200
      local.get 0
      i32.load offset=4
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i64.extend_i32_s
      local.tee 6
      local.get 0
      i64.load32_s offset=8
      i64.mul
      local.tee 5
      local.get 5
      i64.const 63
      i64.shr_s
      i64.add
      i64.const 32768
      i64.add
      i64.const 16
      i64.shr_u
      i32.wrap_i64
      local.tee 1
      i32.store offset=12
      local.get 0
      local.get 1
      i32.const 32
      i32.add
      i32.const -64
      i32.and
      i32.store offset=16
      local.get 3
      i32.const 1
      i32.sub
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 20
      i32.add
      local.set 1
      loop  ;; label = @2
        local.get 1
        local.get 0
        i32.load offset=12
        local.tee 7
        local.get 1
        i64.load32_s
        local.get 6
        i64.mul
        local.tee 5
        local.get 5
        i64.const 63
        i64.shr_s
        i64.add
        i64.const 32768
        i64.add
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        local.tee 9
        local.get 9
        local.get 7
        i32.sub
        local.tee 7
        local.get 7
        i32.const 31
        i32.shr_s
        local.tee 7
        i32.xor
        local.get 7
        i32.sub
        i32.const 128
        i32.lt_u
        select
        local.tee 7
        i32.store offset=4
        local.get 1
        local.get 7
        i32.const 32
        i32.add
        i32.const -64
        i32.and
        i32.store offset=8
        local.get 1
        i32.const 12
        i32.add
        local.set 1
        local.get 3
        i32.const 1
        i32.sub
        local.tee 3
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=404
      local.get 2
      i32.eq
      if  ;; label = @2
        local.get 4
        local.get 0
        i32.load offset=408
        i32.eq
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 4
      i32.store offset=408
      local.get 0
      local.get 2
      i32.store offset=404
      block  ;; label = @2
        local.get 0
        i32.load offset=208
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        i64.extend_i32_s
        local.tee 6
        local.get 0
        i64.load32_s offset=212
        i64.mul
        local.tee 5
        local.get 5
        i64.const 63
        i64.shr_s
        i64.add
        i64.const 32768
        i64.add
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        local.tee 3
        i32.store offset=216
        local.get 0
        local.get 3
        i32.const 32
        i32.add
        i32.const -64
        i32.and
        i32.store offset=220
        local.get 1
        i32.const 1
        i32.sub
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const 224
        i32.add
        local.set 1
        loop  ;; label = @3
          local.get 1
          local.get 0
          i32.load offset=216
          local.tee 7
          local.get 1
          i64.load32_s
          local.get 6
          i64.mul
          local.tee 5
          local.get 5
          i64.const 63
          i64.shr_s
          i64.add
          i64.const 32768
          i64.add
          i64.const 16
          i64.shr_u
          i32.wrap_i64
          local.tee 9
          local.get 9
          local.get 7
          i32.sub
          local.tee 7
          local.get 7
          i32.const 31
          i32.shr_s
          local.tee 7
          i32.xor
          local.get 7
          i32.sub
          i32.const 128
          i32.lt_u
          select
          local.tee 7
          i32.store offset=4
          local.get 1
          local.get 7
          i32.const 32
          i32.add
          i32.const -64
          i32.and
          i32.store offset=8
          local.get 1
          i32.const 12
          i32.add
          local.set 1
          local.get 3
          i32.const 1
          i32.sub
          local.tee 3
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 2
      local.get 0
      i32.load offset=2476
      i32.lt_s
      i32.store8 offset=2492
      block  ;; label = @2
        local.get 0
        i32.load offset=2480
        local.tee 1
        i32.const 0
        i32.le_s
        if  ;; label = @3
          local.get 2
          i64.extend_i32_s
          local.set 6
          br 1 (;@2;)
        end
        local.get 2
        i64.extend_i32_s
        local.tee 6
        local.get 1
        i64.extend_i32_u
        i64.mul
        local.tee 5
        local.get 5
        i64.const 63
        i64.shr_s
        i64.add
        i64.const 32768
        i64.add
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        i32.const 33
        i32.lt_s
        br_if 0 (;@2;)
        i32.const 2097152
        local.get 2
        i32.div_s
        local.set 1
      end
      local.get 0
      local.get 1
      i32.store offset=2484
      local.get 4
      i32.const 32
      i32.add
      local.set 8
      local.get 0
      i32.load offset=412
      local.tee 2
      if  ;; label = @2
        local.get 0
        i32.const 416
        i32.add
        local.set 1
        local.get 2
        local.set 3
        loop  ;; label = @3
          local.get 1
          local.get 6
          local.get 1
          i64.load32_s offset=4
          i64.mul
          local.tee 5
          local.get 5
          i64.const 63
          i64.shr_s
          i64.add
          i64.const 32768
          i64.add
          i64.const 16
          i64.shr_u
          i64.store32 offset=20
          local.get 1
          local.get 4
          local.get 6
          local.get 1
          i64.load32_s offset=8
          i64.mul
          local.tee 5
          local.get 5
          i64.const 63
          i64.shr_s
          i64.add
          i64.const 32768
          i64.add
          i64.const 16
          i64.shr_u
          i32.wrap_i64
          i32.add
          i32.store offset=28
          local.get 1
          local.get 4
          local.get 6
          local.get 1
          i64.load32_s offset=12
          i64.mul
          local.tee 5
          local.get 5
          i64.const 63
          i64.shr_s
          i64.add
          i64.const 32768
          i64.add
          i64.const 16
          i64.shr_u
          i32.wrap_i64
          i32.add
          i32.store offset=24
          local.get 1
          local.get 8
          local.get 6
          local.get 1
          i64.load32_s
          i64.mul
          local.tee 5
          local.get 5
          i64.const 63
          i64.shr_s
          i64.add
          i64.const 32768
          i64.add
          i64.const 16
          i64.shr_u
          i32.wrap_i64
          i32.add
          i32.const -64
          i32.and
          i32.store offset=16
          local.get 1
          i32.const 32
          i32.add
          local.set 1
          local.get 3
          i32.const 1
          i32.sub
          local.tee 3
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load offset=928
      local.tee 10
      if  ;; label = @2
        local.get 0
        i32.const 932
        i32.add
        local.set 1
        local.get 10
        local.set 3
        loop  ;; label = @3
          local.get 1
          local.get 6
          local.get 1
          i64.load32_s offset=4
          i64.mul
          local.tee 5
          local.get 5
          i64.const 63
          i64.shr_s
          i64.add
          i64.const 32768
          i64.add
          i64.const 16
          i64.shr_u
          i64.store32 offset=20
          local.get 1
          local.get 4
          local.get 6
          local.get 1
          i64.load32_s offset=8
          i64.mul
          local.tee 5
          local.get 5
          i64.const 63
          i64.shr_s
          i64.add
          i64.const 32768
          i64.add
          i64.const 16
          i64.shr_u
          i32.wrap_i64
          i32.add
          i32.store offset=28
          local.get 1
          local.get 4
          local.get 6
          local.get 1
          i64.load32_s offset=12
          i64.mul
          local.tee 5
          local.get 5
          i64.const 63
          i64.shr_s
          i64.add
          i64.const 32768
          i64.add
          i64.const 16
          i64.shr_u
          i32.wrap_i64
          i32.add
          i32.store offset=24
          local.get 1
          local.get 8
          local.get 6
          local.get 1
          i64.load32_s
          i64.mul
          local.tee 5
          local.get 5
          i64.const 63
          i64.shr_s
          i64.add
          i64.const 32768
          i64.add
          i64.const 16
          i64.shr_u
          i32.wrap_i64
          i32.add
          i32.const -64
          i32.and
          i32.store offset=16
          local.get 1
          i32.const 32
          i32.add
          local.set 1
          local.get 3
          i32.const 1
          i32.sub
          local.tee 3
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load offset=1444
      local.tee 7
      if  ;; label = @2
        local.get 0
        i32.const 1448
        i32.add
        local.set 1
        local.get 7
        local.set 3
        loop  ;; label = @3
          local.get 1
          local.get 6
          local.get 1
          i64.load32_s offset=4
          i64.mul
          local.tee 5
          local.get 5
          i64.const 63
          i64.shr_s
          i64.add
          i64.const 32768
          i64.add
          i64.const 16
          i64.shr_u
          i64.store32 offset=20
          local.get 1
          local.get 4
          local.get 6
          local.get 1
          i64.load32_s offset=8
          i64.mul
          local.tee 5
          local.get 5
          i64.const 63
          i64.shr_s
          i64.add
          i64.const 32768
          i64.add
          i64.const 16
          i64.shr_u
          i32.wrap_i64
          i32.add
          i32.store offset=28
          local.get 1
          local.get 4
          local.get 6
          local.get 1
          i64.load32_s offset=12
          i64.mul
          local.tee 5
          local.get 5
          i64.const 63
          i64.shr_s
          i64.add
          i64.const 32768
          i64.add
          i64.const 16
          i64.shr_u
          i32.wrap_i64
          i32.add
          i32.store offset=24
          local.get 1
          local.get 8
          local.get 6
          local.get 1
          i64.load32_s
          i64.mul
          local.tee 5
          local.get 5
          i64.const 63
          i64.shr_s
          i64.add
          i64.const 32768
          i64.add
          i64.const 16
          i64.shr_u
          i32.wrap_i64
          i32.add
          i32.const -64
          i32.and
          i32.store offset=16
          local.get 1
          i32.const 32
          i32.add
          local.set 1
          local.get 3
          i32.const 1
          i32.sub
          local.tee 3
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load offset=1960
      local.tee 9
      if  ;; label = @2
        local.get 0
        i32.const 1964
        i32.add
        local.set 1
        local.get 9
        local.set 3
        loop  ;; label = @3
          local.get 1
          local.get 6
          local.get 1
          i64.load32_s offset=4
          i64.mul
          local.tee 5
          local.get 5
          i64.const 63
          i64.shr_s
          i64.add
          i64.const 32768
          i64.add
          i64.const 16
          i64.shr_u
          i64.store32 offset=20
          local.get 1
          local.get 4
          local.get 6
          local.get 1
          i64.load32_s offset=8
          i64.mul
          local.tee 5
          local.get 5
          i64.const 63
          i64.shr_s
          i64.add
          i64.const 32768
          i64.add
          i64.const 16
          i64.shr_u
          i32.wrap_i64
          i32.add
          i32.store offset=28
          local.get 1
          local.get 4
          local.get 6
          local.get 1
          i64.load32_s offset=12
          i64.mul
          local.tee 5
          local.get 5
          i64.const 63
          i64.shr_s
          i64.add
          i64.const 32768
          i64.add
          i64.const 16
          i64.shr_u
          i32.wrap_i64
          i32.add
          i32.store offset=24
          local.get 1
          local.get 8
          local.get 6
          local.get 1
          i64.load32_s
          i64.mul
          local.tee 5
          local.get 5
          i64.const 63
          i64.shr_s
          i64.add
          i64.const 32768
          i64.add
          i64.const 16
          i64.shr_u
          i32.wrap_i64
          i32.add
          i32.const -64
          i32.and
          i32.store offset=16
          local.get 1
          i32.const 32
          i32.add
          local.set 1
          local.get 3
          i32.const 1
          i32.sub
          local.tee 3
          br_if 0 (;@3;)
        end
      end
      block  ;; label = @2
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 7
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const 1448
        i32.add
        local.set 4
        local.get 0
        i32.const 416
        i32.add
        local.set 8
        loop  ;; label = @3
          local.get 8
          i32.load
          local.set 12
          local.get 7
          local.set 3
          local.get 4
          local.set 1
          loop  ;; label = @4
            block  ;; label = @5
              local.get 6
              local.get 12
              local.get 1
              i32.load
              i32.sub
              local.tee 11
              local.get 11
              i32.const 31
              i32.shr_s
              local.tee 11
              i32.xor
              local.get 11
              i32.sub
              i64.extend_i32_u
              i64.mul
              local.tee 5
              local.get 5
              i64.const 63
              i64.shr_s
              i64.add
              i64.const 32768
              i64.add
              i64.const 16
              i64.shr_u
              i32.wrap_i64
              i32.const 63
              i32.le_s
              if  ;; label = @6
                local.get 8
                local.get 1
                v128.load offset=16 align=4
                v128.store offset=16 align=4
                br 1 (;@5;)
              end
              local.get 1
              i32.const 32
              i32.add
              local.set 1
              local.get 3
              i32.const 1
              i32.sub
              local.tee 3
              br_if 1 (;@4;)
            end
          end
          local.get 8
          i32.const 32
          i32.add
          local.set 8
          local.get 2
          i32.const 1
          i32.sub
          local.tee 2
          br_if 0 (;@3;)
        end
      end
      local.get 10
      i32.eqz
      br_if 0 (;@1;)
      local.get 9
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 1964
      i32.add
      local.set 2
      local.get 0
      i32.const 932
      i32.add
      local.set 0
      loop  ;; label = @2
        local.get 0
        i32.load
        local.set 4
        local.get 9
        local.set 3
        local.get 2
        local.set 1
        block  ;; label = @3
          loop  ;; label = @4
            local.get 6
            local.get 4
            local.get 1
            i32.load
            i32.sub
            local.tee 7
            local.get 7
            i32.const 31
            i32.shr_s
            local.tee 7
            i32.xor
            local.get 7
            i32.sub
            i64.extend_i32_u
            i64.mul
            local.tee 5
            local.get 5
            i64.const 63
            i64.shr_s
            i64.add
            i64.const 32768
            i64.add
            i64.const 16
            i64.shr_u
            i32.wrap_i64
            i32.const 64
            i32.ge_s
            if  ;; label = @5
              local.get 1
              i32.const 32
              i32.add
              local.set 1
              local.get 3
              i32.const 1
              i32.sub
              local.tee 3
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
          end
          local.get 0
          local.get 1
          v128.load offset=16 align=4
          v128.store offset=16 align=4
        end
        local.get 0
        i32.const 32
        i32.add
        local.set 0
        local.get 10
        i32.const 1
        i32.sub
        local.tee 10
        br_if 0 (;@2;)
      end
    end)
  ;; Function 3494
  ;; Public source: cf2_glyphpath_computeOffset | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  (func $fn_3494 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i64 i32 i32 i32)
    local.get 0
    i32.load
    i32.load8_u offset=236
    local.set 8
    local.get 6
    i32.const 0
    i32.store
    local.get 5
    i32.const 0
    i32.store
    local.get 0
    i32.load8_u offset=11662
    if  ;; label = @1
      i32.const 0
      local.get 4
      local.get 2
      i32.sub
      local.tee 9
      i32.sub
      local.get 9
      local.get 8
      select
      local.set 4
      local.get 0
      i32.load offset=4
      local.tee 10
      local.get 10
      i32.load offset=16
      local.get 9
      i32.const 16
      i32.shr_s
      local.get 1
      i32.const 16
      i32.shr_s
      i32.mul
      local.get 3
      local.get 1
      i32.sub
      local.tee 1
      i32.const 16
      i32.shr_s
      local.get 2
      i32.const 16
      i32.shr_s
      i32.mul
      i32.sub
      i32.add
      i32.store offset=16
      local.get 6
      block (result i32)  ;; label = @2
        block  ;; label = @3
          i32.const 0
          local.get 1
          i32.sub
          local.get 1
          local.get 8
          select
          local.tee 1
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            local.get 4
            i32.const 0
            i32.ge_s
            if  ;; label = @5
              local.get 1
              local.get 4
              i32.const 1
              i32.shl
              i32.gt_s
              br_if 2 (;@3;)
              local.get 0
              i32.load offset=11684
              local.set 2
              local.get 1
              i32.const 1
              i32.shl
              local.get 4
              i32.lt_s
              if  ;; label = @6
                local.get 5
                local.get 2
                i32.store
                local.get 0
                i32.load offset=11688
                br 4 (;@2;)
              end
              local.get 5
              local.get 2
              i64.extend_i32_s
              i64.const 45875
              i64.mul
              local.tee 7
              local.get 7
              i64.const 63
              i64.shr_s
              i64.add
              i64.const 32768
              i64.add
              i64.const 16
              i64.shr_u
              i64.store32
              local.get 0
              i64.load32_s offset=11688
              i64.const 19661
              i64.mul
              local.tee 7
              local.get 7
              i64.const 63
              i64.shr_s
              i64.add
              i64.const 32768
              i64.add
              i64.const 16
              i64.shr_u
              i32.wrap_i64
              br 3 (;@2;)
            end
            local.get 1
            i32.const 0
            local.get 4
            i32.const 1
            i32.shl
            i32.sub
            i32.gt_s
            br_if 1 (;@3;)
            local.get 0
            i32.load offset=11684
            local.set 2
            i32.const 0
            local.get 4
            i32.sub
            local.get 1
            i32.const 1
            i32.shl
            i32.gt_s
            if  ;; label = @5
              local.get 5
              i32.const 0
              local.get 2
              i32.sub
              i32.store
              local.get 0
              i32.load offset=11688
              br 3 (;@2;)
            end
            local.get 5
            local.get 2
            i64.extend_i32_s
            i64.const -45874
            i64.mul
            local.tee 7
            local.get 7
            i64.const 63
            i64.shr_s
            i64.add
            i64.const 32768
            i64.add
            i64.const 16
            i64.shr_u
            i64.store32
            local.get 0
            i64.load32_s offset=11688
            i64.const 19661
            i64.mul
            local.tee 7
            local.get 7
            i64.const 63
            i64.shr_s
            i64.add
            i64.const 32768
            i64.add
            i64.const 16
            i64.shr_u
            i32.wrap_i64
            br 2 (;@2;)
          end
          i32.const 0
          local.get 1
          i32.sub
          local.set 2
          local.get 4
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            local.get 2
            local.get 4
            i32.const 1
            i32.shl
            i32.gt_s
            if  ;; label = @5
              local.get 5
              i32.const 0
              i32.store
              local.get 0
              i32.load offset=11688
              i32.const 1
              i32.shl
              br 3 (;@2;)
            end
            local.get 0
            i32.load offset=11684
            local.set 2
            i32.const 0
            local.get 1
            i32.const 1
            i32.shl
            i32.sub
            local.get 4
            i32.lt_s
            if  ;; label = @5
              local.get 5
              local.get 2
              i32.store
              local.get 0
              i32.load offset=11688
              br 3 (;@2;)
            end
            local.get 5
            local.get 2
            i64.extend_i32_s
            i64.const 45875
            i64.mul
            local.tee 7
            local.get 7
            i64.const 63
            i64.shr_s
            i64.add
            i64.const 32768
            i64.add
            i64.const 16
            i64.shr_u
            i64.store32
            local.get 0
            i64.load32_s offset=11688
            i64.const 111411
            i64.mul
            local.tee 7
            local.get 7
            i64.const 63
            i64.shr_s
            i64.add
            i64.const 32768
            i64.add
            i64.const 16
            i64.shr_u
            i32.wrap_i64
            br 2 (;@2;)
          end
          local.get 2
          i32.const 0
          local.get 4
          i32.const 1
          i32.shl
          i32.sub
          i32.gt_s
          if  ;; label = @4
            local.get 5
            i32.const 0
            i32.store
            local.get 0
            i32.load offset=11688
            i32.const 1
            i32.shl
            br 2 (;@2;)
          end
          local.get 0
          i32.load offset=11684
          local.set 2
          i32.const 0
          local.get 1
          i32.const 1
          i32.shl
          i32.sub
          i32.const 0
          local.get 4
          i32.sub
          i32.lt_s
          if  ;; label = @4
            local.get 5
            i32.const 0
            local.get 2
            i32.sub
            i32.store
            local.get 0
            i32.load offset=11688
            br 2 (;@2;)
          end
          local.get 5
          local.get 2
          i64.extend_i32_s
          i64.const -45874
          i64.mul
          local.tee 7
          local.get 7
          i64.const 63
          i64.shr_s
          i64.add
          i64.const 32768
          i64.add
          i64.const 16
          i64.shr_u
          i64.store32
          local.get 0
          i64.load32_s offset=11688
          i64.const 111411
          i64.mul
          local.tee 7
          local.get 7
          i64.const 63
          i64.shr_s
          i64.add
          i64.const 32768
          i64.add
          i64.const 16
          i64.shr_u
          i32.wrap_i64
          br 1 (;@2;)
        end
        local.get 5
        i32.const 0
        i32.store
        i32.const 0
      end
      i32.store
    end)
  ;; Function 3495
  ;; Public source: ps_builder_done | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  ;; Initial table slot: 1665, 1667, 1695
  (func $fn_3495 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=8
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=16
      local.tee 0
      v128.load align=4
      v128.store offset=108 align=4
      local.get 1
      local.get 0
      i32.load offset=16
      i32.store offset=124
    end)
  ;; Function 3496
  ;; Public source: skip_literal_string | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  (func $fn_3496 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 1
    local.get 0
    i32.load
    local.tee 3
    i32.gt_u
    if  ;; label = @1
      loop  ;; label = @2
        local.get 3
        i32.const 1
        i32.add
        local.set 2
        block (result i32)  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 3
                  i32.load8_u
                  local.tee 5
                  i32.const 40
                  i32.sub
                  br_table 1 (;@6;) 2 (;@5;) 0 (;@7;)
                end
                local.get 2
                local.get 5
                i32.const 92
                i32.ne
                br_if 3 (;@3;)
                drop
                local.get 1
                local.get 2
                i32.eq
                if  ;; label = @7
                  local.get 0
                  local.get 2
                  i32.store
                  i32.const 3
                  return
                end
                block  ;; label = @7
                  local.get 2
                  i32.load8_u
                  i32.const 40
                  i32.sub
                  br_table 3 (;@4;) 3 (;@4;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 3 (;@4;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 3 (;@4;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 3 (;@4;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 3 (;@4;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 3 (;@4;) 0 (;@7;) 3 (;@4;) 0 (;@7;)
                end
                local.get 2
                local.get 1
                local.get 2
                i32.le_u
                br_if 3 (;@3;)
                drop
                local.get 2
                local.get 2
                i32.load8_u
                i32.const 248
                i32.and
                i32.const 48
                i32.ne
                br_if 3 (;@3;)
                drop
                local.get 1
                local.get 3
                i32.const 2
                i32.add
                local.tee 2
                i32.le_u
                if  ;; label = @7
                  local.get 2
                  br 4 (;@3;)
                end
                local.get 2
                local.get 2
                i32.load8_u
                i32.const 248
                i32.and
                i32.const 48
                i32.ne
                br_if 3 (;@3;)
                drop
                local.get 1
                local.get 3
                i32.const 3
                i32.add
                local.tee 2
                i32.le_u
                if  ;; label = @7
                  local.get 2
                  br 4 (;@3;)
                end
                local.get 3
                i32.const 4
                i32.add
                local.get 2
                local.get 3
                i32.load8_u offset=3
                i32.const 248
                i32.and
                i32.const 48
                i32.eq
                select
                br 3 (;@3;)
              end
              local.get 4
              i32.const 1
              i32.add
              local.set 4
              local.get 2
              br 2 (;@3;)
            end
            local.get 2
            local.get 4
            i32.const 1
            i32.sub
            local.tee 4
            br_if 1 (;@3;)
            drop
            local.get 0
            local.get 2
            i32.store
            i32.const 0
            return
          end
          local.get 3
          i32.const 2
          i32.add
        end
        local.tee 3
        local.get 1
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 3
    i32.store
    i32.const 3)
  ;; Function 3497
  ;; Public source: ps_parser_skip_PS_token | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  ;; Initial table slot: 1654
  (func $fn_3497 (type 0) (param i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 0
    i32.load
    i32.store offset=12
    local.get 2
    i32.const 12
    i32.add
    local.get 0
    i32.load offset=8
    local.tee 3
    call $fn_608
    block  ;; label = @1
      local.get 2
      i32.load offset=12
      local.tee 1
      local.get 3
      i32.ge_u
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 1
                      i32.load8_u
                      local.tee 5
                      i32.const 40
                      i32.sub
                      br_table 2 (;@7;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 5 (;@4;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 3 (;@6;) 6 (;@3;) 4 (;@5;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 0 (;@9;) 6 (;@3;) 0 (;@9;) 1 (;@8;)
                    end
                    local.get 2
                    local.get 1
                    i32.const 1
                    i32.add
                    i32.store offset=12
                    br 6 (;@2;)
                  end
                  local.get 5
                  i32.const 123
                  i32.ne
                  br_if 4 (;@3;)
                  local.get 2
                  i32.const 12
                  i32.add
                  local.get 3
                  call $fn_5645
                  local.set 4
                  br 6 (;@1;)
                end
                local.get 2
                i32.const 12
                i32.add
                local.get 3
                call $fn_3496
                local.set 4
                br 5 (;@1;)
              end
              block  ;; label = @6
                local.get 1
                i32.const 1
                i32.add
                local.get 3
                i32.ge_u
                br_if 0 (;@6;)
                local.get 1
                i32.load8_u offset=1
                i32.const 60
                i32.ne
                br_if 0 (;@6;)
                local.get 2
                local.get 1
                i32.const 2
                i32.add
                i32.store offset=12
                br 4 (;@2;)
              end
              local.get 2
              i32.const 12
              i32.add
              local.get 3
              call $fn_5644
              local.set 4
              br 4 (;@1;)
            end
            local.get 2
            local.get 1
            i32.const 1
            i32.add
            local.tee 5
            i32.store offset=12
            i32.const 3
            local.set 4
            local.get 3
            local.get 5
            i32.le_u
            br_if 3 (;@1;)
            local.get 5
            i32.load8_u
            i32.const 62
            i32.ne
            br_if 3 (;@1;)
            local.get 2
            local.get 1
            i32.const 2
            i32.add
            i32.store offset=12
            br 2 (;@2;)
          end
          local.get 1
          i32.const 1
          i32.add
          local.set 1
        end
        block  ;; label = @3
          local.get 1
          local.get 3
          i32.ge_u
          br_if 0 (;@3;)
          loop  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.load8_u
              br_table 2 (;@3;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 2 (;@3;) 2 (;@3;) 0 (;@5;) 2 (;@3;) 2 (;@3;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 2 (;@3;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 2 (;@3;) 0 (;@5;) 0 (;@5;) 2 (;@3;) 2 (;@3;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 2 (;@3;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 2 (;@3;) 0 (;@5;) 2 (;@3;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 2 (;@3;) 0 (;@5;) 2 (;@3;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 0 (;@5;) 2 (;@3;) 0 (;@5;) 2 (;@3;) 0 (;@5;)
            end
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            local.get 3
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          local.set 1
        end
        local.get 2
        local.get 1
        i32.store offset=12
      end
      i32.const 0
      local.set 4
    end
    local.get 0
    local.get 3
    local.get 2
    i32.load offset=12
    local.tee 1
    i32.gt_u
    if (result i32)  ;; label = @1
      i32.const 3
      local.get 4
      local.get 1
      local.get 0
      i32.load
      i32.eq
      select
    else
      local.get 4
    end
    i32.store offset=12
    local.get 0
    local.get 3
    local.get 1
    local.get 1
    local.get 3
    i32.gt_u
    select
    i32.store
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 3498
  (func $fn_3498 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 11
    global.set 0
    local.get 11
    i32.const 0
    i32.store offset=8
    local.get 0
    i32.load
    local.tee 12
    i32.load offset=28
    local.set 15
    local.get 1
    i32.const 0
    i32.store
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=28
        br_if 0 (;@2;)
        local.get 11
        i32.const 0
        i32.store offset=12
        block  ;; label = @3
          local.get 0
          i32.load offset=12
          local.tee 4
          if  ;; label = @4
            local.get 0
            i32.load8_u offset=16
            local.set 7
            local.get 0
            local.get 15
            i32.const 4
            i32.const 0
            local.get 4
            i32.const 1
            i32.add
            local.tee 4
            i32.const 0
            local.get 11
            i32.const 12
            i32.add
            call $fn_276
            i32.store offset=28
            local.get 11
            i32.load offset=12
            br_if 1 (;@3;)
            local.get 11
            local.get 12
            local.get 0
            i32.load offset=8
            local.get 0
            i32.load offset=4
            i32.add
            call $fn_312
            local.tee 6
            i32.store offset=12
            local.get 6
            br_if 1 (;@3;)
            local.get 11
            local.get 12
            local.get 4
            local.get 7
            i32.mul
            local.tee 4
            call $fn_453
            local.tee 6
            i32.store offset=12
            local.get 6
            br_if 1 (;@3;)
            local.get 12
            i32.load offset=32
            local.tee 6
            local.get 4
            i32.add
            local.set 8
            local.get 0
            i32.load offset=28
            local.set 5
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 7
                              i32.const 1
                              i32.sub
                              br_table 2 (;@11;) 1 (;@12;) 0 (;@13;) 3 (;@10;)
                            end
                            local.get 4
                            i32.eqz
                            br_if 7 (;@5;)
                            loop  ;; label = @13
                              local.get 5
                              local.get 6
                              i32.load8_u offset=2
                              local.get 6
                              i32.load8_u offset=1
                              i32.const 8
                              i32.shl
                              local.get 6
                              i32.load8_u
                              i32.const 16
                              i32.shl
                              i32.or
                              i32.or
                              i32.store
                              local.get 5
                              i32.const 4
                              i32.add
                              local.set 5
                              local.get 6
                              i32.const 3
                              i32.add
                              local.tee 6
                              local.get 8
                              i32.lt_u
                              br_if 0 (;@13;)
                            end
                            br 7 (;@5;)
                          end
                          local.get 4
                          i32.eqz
                          br_if 6 (;@5;)
                          local.get 6
                          i32.const -1
                          i32.xor
                          local.get 8
                          local.get 6
                          i32.const 2
                          i32.add
                          local.tee 7
                          local.get 7
                          local.get 8
                          i32.lt_u
                          select
                          i32.add
                          local.tee 4
                          i32.const 38
                          i32.lt_u
                          br_if 4 (;@7;)
                          local.get 7
                          local.get 4
                          i32.const -2
                          i32.and
                          i32.add
                          local.get 5
                          i32.gt_u
                          if  ;; label = @12
                            local.get 6
                            local.get 5
                            local.get 4
                            i32.const 1
                            i32.shl
                            i32.const -4
                            i32.and
                            i32.add
                            i32.const 4
                            i32.add
                            i32.lt_u
                            br_if 5 (;@7;)
                          end
                          local.get 6
                          local.get 4
                          i32.const 1
                          i32.shr_u
                          i32.const 1
                          i32.add
                          local.tee 9
                          i32.const -4
                          i32.and
                          local.tee 13
                          i32.const 1
                          i32.shl
                          i32.add
                          local.set 4
                          local.get 5
                          local.get 13
                          i32.const 2
                          i32.shl
                          i32.add
                          local.set 7
                          loop  ;; label = @12
                            local.get 5
                            local.get 10
                            i32.const 2
                            i32.shl
                            i32.add
                            local.get 6
                            local.get 10
                            i32.const 1
                            i32.shl
                            i32.add
                            v128.load64_zero align=1
                            local.tee 18
                            local.get 18
                            i8x16.shuffle 0 2 4 6 0 0 0 0 0 0 0 0 0 0 0 0
                            i16x8.extend_low_i8x16_u
                            i32x4.extend_low_i16x8_u
                            i32.const 8
                            i32x4.shl
                            local.get 18
                            local.get 18
                            i8x16.shuffle 1 3 5 7 0 0 0 0 0 0 0 0 0 0 0 0
                            i16x8.extend_low_i8x16_u
                            i32x4.extend_low_i16x8_u
                            v128.or
                            v128.store align=4
                            local.get 10
                            i32.const 4
                            i32.add
                            local.tee 10
                            local.get 13
                            i32.ne
                            br_if 0 (;@12;)
                          end
                          local.get 9
                          local.get 13
                          i32.eq
                          br_if 6 (;@5;)
                          br 5 (;@6;)
                        end
                        local.get 4
                        i32.eqz
                        br_if 5 (;@5;)
                        local.get 8
                        local.get 6
                        i32.const 1
                        i32.add
                        local.tee 4
                        local.get 4
                        local.get 8
                        i32.lt_u
                        select
                        local.tee 4
                        local.get 6
                        i32.sub
                        local.tee 13
                        i32.const 24
                        i32.lt_u
                        br_if 1 (;@9;)
                        local.get 6
                        local.get 5
                        local.get 13
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.lt_u
                        local.get 4
                        local.get 5
                        i32.gt_u
                        i32.and
                        br_if 1 (;@9;)
                        local.get 6
                        local.get 13
                        i32.const -4
                        i32.and
                        local.tee 9
                        i32.add
                        local.set 7
                        local.get 5
                        local.get 9
                        i32.const 2
                        i32.shl
                        i32.add
                        local.set 4
                        loop  ;; label = @11
                          local.get 5
                          local.get 10
                          i32.const 2
                          i32.shl
                          i32.add
                          local.get 6
                          local.get 10
                          i32.add
                          v128.load32_zero align=1
                          i16x8.extend_low_i8x16_u
                          i32x4.extend_low_i16x8_u
                          v128.store align=4
                          local.get 10
                          i32.const 4
                          i32.add
                          local.tee 10
                          local.get 9
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        local.get 9
                        local.get 13
                        i32.eq
                        br_if 5 (;@5;)
                        br 2 (;@8;)
                      end
                      local.get 4
                      i32.eqz
                      br_if 4 (;@5;)
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 6
                          i32.const -1
                          i32.xor
                          local.get 8
                          local.get 6
                          i32.const 4
                          i32.add
                          local.tee 4
                          local.get 4
                          local.get 8
                          i32.lt_u
                          select
                          i32.add
                          local.tee 4
                          i32.const 60
                          i32.lt_u
                          br_if 0 (;@11;)
                          local.get 6
                          local.get 4
                          i32.const -4
                          i32.and
                          i32.const 4
                          i32.add
                          local.tee 7
                          i32.add
                          local.get 5
                          i32.gt_u
                          local.get 6
                          local.get 5
                          local.get 7
                          i32.add
                          i32.lt_u
                          i32.and
                          br_if 0 (;@11;)
                          local.get 6
                          local.get 4
                          i32.const 2
                          i32.shr_u
                          i32.const 1
                          i32.add
                          local.tee 9
                          i32.const 2147483644
                          i32.and
                          local.tee 13
                          i32.const 2
                          i32.shl
                          local.tee 4
                          i32.add
                          local.set 7
                          local.get 4
                          local.get 5
                          i32.add
                          local.set 4
                          loop  ;; label = @12
                            local.get 5
                            local.get 10
                            i32.const 2
                            i32.shl
                            local.tee 14
                            i32.add
                            local.get 6
                            local.get 14
                            i32.add
                            v128.load align=1
                            local.tee 18
                            local.get 18
                            i8x16.shuffle 1 5 9 13 0 0 0 0 0 0 0 0 0 0 0 0
                            i16x8.extend_low_i8x16_u
                            i32x4.extend_low_i16x8_u
                            i32.const 16
                            i32x4.shl
                            local.get 18
                            i32.const 24
                            i32x4.shl
                            v128.or
                            local.get 18
                            local.get 18
                            i8x16.shuffle 2 6 10 14 0 0 0 0 0 0 0 0 0 0 0 0
                            i16x8.extend_low_i8x16_u
                            i32x4.extend_low_i16x8_u
                            i32.const 8
                            i32x4.shl
                            v128.or
                            local.get 18
                            local.get 18
                            i8x16.shuffle 3 7 11 15 0 0 0 0 0 0 0 0 0 0 0 0
                            i16x8.extend_low_i8x16_u
                            i32x4.extend_low_i16x8_u
                            v128.or
                            v128.store align=4
                            local.get 10
                            i32.const 4
                            i32.add
                            local.tee 10
                            local.get 13
                            i32.ne
                            br_if 0 (;@12;)
                          end
                          local.get 9
                          local.get 13
                          i32.eq
                          br_if 6 (;@5;)
                          br 1 (;@10;)
                        end
                        local.get 5
                        local.set 4
                        local.get 6
                        local.set 7
                      end
                      loop  ;; label = @10
                        local.get 4
                        local.get 7
                        i32.load align=1
                        local.tee 6
                        i32.const 24
                        i32.shl
                        local.get 6
                        i32.const 65280
                        i32.and
                        i32.const 8
                        i32.shl
                        i32.or
                        local.get 6
                        i32.const 8
                        i32.shr_u
                        i32.const 65280
                        i32.and
                        local.get 6
                        i32.const 24
                        i32.shr_u
                        i32.or
                        i32.or
                        i32.store
                        local.get 4
                        i32.const 4
                        i32.add
                        local.set 4
                        local.get 7
                        i32.const 4
                        i32.add
                        local.tee 7
                        local.get 8
                        i32.lt_u
                        br_if 0 (;@10;)
                      end
                      br 4 (;@5;)
                    end
                    local.get 5
                    local.set 4
                    local.get 6
                    local.set 7
                  end
                  loop  ;; label = @8
                    local.get 4
                    local.get 7
                    i32.load8_u
                    i32.store
                    local.get 4
                    i32.const 4
                    i32.add
                    local.set 4
                    local.get 7
                    i32.const 1
                    i32.add
                    local.tee 7
                    local.get 8
                    i32.lt_u
                    br_if 0 (;@8;)
                  end
                  br 2 (;@5;)
                end
                local.get 5
                local.set 7
                local.get 6
                local.set 4
              end
              loop  ;; label = @6
                local.get 7
                local.get 4
                i32.load8_u offset=1
                local.get 4
                i32.load8_u
                i32.const 8
                i32.shl
                i32.or
                i32.store
                local.get 7
                i32.const 4
                i32.add
                local.set 7
                local.get 4
                i32.const 2
                i32.add
                local.tee 4
                local.get 8
                i32.lt_u
                br_if 0 (;@6;)
              end
            end
            local.get 12
            call $fn_379
            local.get 11
            i32.load offset=12
            br_if 1 (;@3;)
          end
          local.get 11
          i32.const 0
          i32.store offset=8
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=28
        local.tee 4
        if  ;; label = @3
          local.get 15
          local.get 4
          local.get 15
          i32.load offset=8
          call_indirect (type 2)
        end
        local.get 0
        i32.const 0
        i32.store offset=28
        local.get 11
        local.get 11
        i32.load offset=12
        local.tee 5
        i32.store offset=8
        local.get 5
        br_if 1 (;@1;)
      end
      i32.const 0
      local.set 5
      local.get 0
      i32.load offset=12
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=24
      local.set 6
      local.get 15
      i32.const 4
      i32.const 0
      local.get 4
      i32.const 1
      i32.add
      i32.const 0
      local.get 11
      i32.const 8
      i32.add
      local.tee 7
      call $fn_276
      local.set 8
      block  ;; label = @2
        local.get 11
        i32.load offset=8
        local.tee 5
        br_if 0 (;@2;)
        local.get 4
        local.get 6
        i32.add
        local.set 13
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 2
                if  ;; label = @7
                  local.get 15
                  local.get 13
                  local.get 7
                  call $fn_610
                  local.set 10
                  local.get 11
                  i32.load offset=8
                  br_if 4 (;@3;)
                  local.get 0
                  i32.load offset=32
                  local.set 16
                  local.get 8
                  local.get 10
                  i32.store
                  local.get 0
                  i32.load offset=12
                  local.tee 9
                  if  ;; label = @8
                    i32.const 1
                    local.set 5
                    i32.const 0
                    local.set 7
                    i32.const 0
                    local.set 4
                    loop  ;; label = @9
                      block  ;; label = @10
                        local.get 4
                        local.get 5
                        i32.const 2
                        i32.shl
                        local.tee 6
                        local.get 0
                        i32.load offset=28
                        i32.add
                        i32.load
                        i32.const 1
                        i32.sub
                        local.tee 14
                        i32.gt_u
                        if  ;; label = @11
                          local.get 6
                          local.get 8
                          i32.add
                          local.get 4
                          local.get 10
                          i32.add
                          local.get 7
                          i32.add
                          i32.store
                          br 1 (;@10;)
                        end
                        local.get 6
                        local.get 8
                        i32.add
                        local.tee 12
                        local.get 10
                        local.get 14
                        local.get 0
                        i32.load offset=24
                        local.tee 6
                        local.get 6
                        local.get 14
                        i32.gt_u
                        select
                        local.tee 6
                        i32.add
                        local.get 7
                        i32.add
                        local.tee 14
                        i32.store
                        local.get 4
                        local.get 6
                        i32.ne
                        if  ;; label = @11
                          local.get 14
                          local.get 12
                          i32.const 4
                          i32.sub
                          i32.load
                          local.tee 9
                          i32.sub
                          local.tee 14
                          if  ;; label = @12
                            local.get 9
                            local.get 4
                            local.get 16
                            i32.add
                            local.get 14
                            memory.copy
                          end
                          local.get 12
                          i32.load
                          i32.const 0
                          i32.store8
                          local.get 12
                          local.get 12
                          i32.load
                          i32.const 1
                          i32.add
                          i32.store
                          local.get 0
                          i32.load offset=12
                          local.set 9
                          local.get 7
                          i32.const 1
                          i32.add
                          local.set 7
                        end
                        local.get 6
                        local.set 4
                      end
                      local.get 5
                      i32.const 1
                      i32.add
                      local.tee 5
                      local.get 9
                      i32.le_u
                      br_if 0 (;@9;)
                    end
                    br 2 (;@6;)
                  end
                  local.get 1
                  local.get 8
                  i32.store
                  br 2 (;@5;)
                end
                local.get 8
                local.get 0
                i32.load offset=32
                local.tee 6
                i32.store
                local.get 0
                i32.load offset=12
                local.tee 7
                i32.eqz
                if  ;; label = @7
                  i32.const 0
                  local.set 10
                  br 1 (;@6;)
                end
                i32.const 1
                local.set 4
                i32.const 2
                local.get 7
                i32.const 1
                i32.add
                local.tee 7
                local.get 7
                i32.const 2
                i32.le_u
                select
                i32.const 1
                i32.sub
                local.tee 9
                i32.const 1
                i32.and
                local.get 0
                i32.load offset=28
                local.set 12
                i32.const 0
                local.set 10
                i32.const 0
                local.set 5
                local.get 7
                i32.const 3
                i32.ge_u
                if  ;; label = @7
                  local.get 9
                  i32.const -2
                  i32.and
                  local.set 16
                  i32.const 0
                  local.set 7
                  loop  ;; label = @8
                    local.get 5
                    local.get 12
                    local.get 4
                    i32.const 2
                    i32.shl
                    local.tee 17
                    i32.add
                    i32.load
                    i32.const 1
                    i32.sub
                    local.tee 9
                    i32.le_u
                    if  ;; label = @9
                      local.get 9
                      local.get 0
                      i32.load offset=24
                      local.tee 5
                      local.get 5
                      local.get 9
                      i32.gt_u
                      select
                      local.set 5
                    end
                    local.get 8
                    local.get 17
                    i32.add
                    local.get 5
                    local.get 6
                    i32.add
                    i32.store
                    local.get 5
                    local.get 12
                    local.get 4
                    i32.const 1
                    i32.add
                    i32.const 2
                    i32.shl
                    local.tee 17
                    i32.add
                    i32.load
                    i32.const 1
                    i32.sub
                    local.tee 9
                    i32.le_u
                    if  ;; label = @9
                      local.get 9
                      local.get 0
                      i32.load offset=24
                      local.tee 5
                      local.get 5
                      local.get 9
                      i32.gt_u
                      select
                      local.set 5
                    end
                    local.get 8
                    local.get 17
                    i32.add
                    local.get 5
                    local.get 6
                    i32.add
                    i32.store
                    local.get 4
                    i32.const 2
                    i32.add
                    local.set 4
                    local.get 7
                    i32.const 2
                    i32.add
                    local.tee 7
                    local.get 16
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                i32.eqz
                br_if 0 (;@6;)
                local.get 5
                local.get 12
                local.get 4
                i32.const 2
                i32.shl
                local.tee 7
                i32.add
                i32.load
                i32.const 1
                i32.sub
                local.tee 4
                i32.le_u
                if  ;; label = @7
                  local.get 4
                  local.get 0
                  i32.load offset=24
                  local.tee 0
                  local.get 0
                  local.get 4
                  i32.gt_u
                  select
                  local.set 5
                end
                local.get 7
                local.get 8
                i32.add
                local.get 5
                local.get 6
                i32.add
                i32.store
              end
              local.get 1
              local.get 8
              i32.store
              local.get 2
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 2
            local.get 10
            i32.store
          end
          local.get 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          local.get 13
          i32.store
        end
        local.get 11
        i32.load offset=8
        local.tee 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 10
        i32.eqz
        br_if 0 (;@2;)
        local.get 10
        if  ;; label = @3
          local.get 15
          local.get 10
          local.get 15
          i32.load offset=8
          call_indirect (type 2)
        end
        local.get 11
        i32.load offset=8
        local.set 5
      end
      local.get 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      if  ;; label = @2
        local.get 15
        local.get 8
        local.get 15
        i32.load offset=8
        call_indirect (type 2)
      end
      local.get 11
      i32.load offset=8
      local.set 5
    end
    local.get 11
    i32.const 16
    i32.add
    global.set 0
    local.get 5)
  ;; Function 3499
  ;; Public source: SkPathBuilder::operator=(SkPath const&) | src/core/SkPathBuilder.cpp | match: exact
  (func $fn_3499 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.const 0
    i32.store8 offset=404
    local.get 0
    i32.const -1
    i32.store offset=400
    local.get 0
    i32.const 0
    i32.store8 offset=389
    local.get 0
    i32.const 0
    i32.store offset=380
    local.get 0
    i32.const 0
    i32.store offset=304
    local.get 0
    i32.const 0
    i32.store offset=260
    local.get 0
    i64.const 4
    i64.store offset=392 align=4
    local.get 0
    local.get 1
    i32.load8_u offset=4
    i32.store8 offset=388
    local.get 0
    local.get 1
    i32.load8_u offset=5
    i32.store8 offset=389
    local.get 1
    i32.load
    local.tee 3
    i32.load offset=56
    if  ;; label = @1
      local.get 2
      i32.const 28
      i32.add
      local.tee 4
      local.get 3
      local.get 1
      i32.load8_u offset=4
      i32.const 1
      call $fn_1560
      local.get 0
      local.get 4
      i32.const 0
      call $fn_977
      local.tee 4
      i32.load offset=300
      local.set 3
      local.get 2
      local.get 0
      i32.load offset=304
      i32.store offset=24
      local.get 2
      local.get 3
      i32.store offset=20
      local.get 0
      i32.load offset=260
      local.set 3
      local.get 2
      local.get 2
      i64.load offset=20 align=4
      i64.store offset=8
      local.get 0
      local.get 2
      i32.const 8
      i32.add
      local.get 3
      call $fn_5848
      i32.store offset=400
      local.get 0
      local.get 1
      i32.load
      local.tee 1
      i32.load8_u offset=90
      i32.store8 offset=404
      local.get 4
      local.get 1
      i32.load16_u offset=91 align=1
      i32.store16 offset=405 align=1
    end
    local.get 2
    i32.const 80
    i32.add
    global.set 0
    local.get 0)

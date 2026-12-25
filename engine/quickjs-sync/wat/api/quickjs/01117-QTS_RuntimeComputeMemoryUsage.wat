  ;; Function 1117
  ;; Exports: z = QTS_RuntimeComputeMemoryUsage
  (func $QTS_RuntimeComputeMemoryUsage (type 3) (param i32 i32) (result i32)
    (local i64 i64 i32)
    global.get 0
    i32.const 208
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    local.get 4
    call $fn_719
    local.get 1
    local.get 1
    call $fn_103
    local.tee 3
    i32.const 6160
    block (result i64)  ;; label = @1
      local.get 4
      i64.load offset=8
      local.tee 2
      i64.const 2147483648
      i64.add
      i64.const 4294967295
      i64.le_u
      if  ;; label = @2
        local.get 2
        i64.const 4294967295
        i64.and
        br 1 (;@1;)
      end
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
    call $via_QTS_RuntimeComputeMemoryUsage_71
    local.get 1
    local.get 3
    i32.const 14070
    block (result i64)  ;; label = @1
      local.get 4
      i64.load offset=16
      local.tee 2
      i64.const 2147483648
      i64.add
      i64.const 4294967295
      i64.le_u
      if  ;; label = @2
        local.get 2
        i64.const 4294967295
        i64.and
        br 1 (;@1;)
      end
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
    call $via_QTS_RuntimeComputeMemoryUsage_71
    local.get 1
    local.get 3
    i32.const 5706
    block (result i64)  ;; label = @1
      local.get 4
      i64.load offset=24
      local.tee 2
      i64.const 2147483648
      i64.add
      i64.const 4294967295
      i64.le_u
      if  ;; label = @2
        local.get 2
        i64.const 4294967295
        i64.and
        br 1 (;@1;)
      end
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
    call $via_QTS_RuntimeComputeMemoryUsage_71
    local.get 1
    local.get 3
    i32.const 5688
    block (result i64)  ;; label = @1
      local.get 4
      i64.load offset=32
      local.tee 2
      i64.const 2147483648
      i64.add
      i64.const 4294967295
      i64.le_u
      if  ;; label = @2
        local.get 2
        i64.const 4294967295
        i64.and
        br 1 (;@1;)
      end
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
    call $via_QTS_RuntimeComputeMemoryUsage_71
    local.get 1
    local.get 3
    i32.const 5483
    block (result i64)  ;; label = @1
      local.get 4
      i64.load offset=40
      local.tee 2
      i64.const 2147483648
      i64.add
      i64.const 4294967295
      i64.le_u
      if  ;; label = @2
        local.get 2
        i64.const 4294967295
        i64.and
        br 1 (;@1;)
      end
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
    call $via_QTS_RuntimeComputeMemoryUsage_71
    local.get 1
    local.get 3
    i32.const 14001
    block (result i64)  ;; label = @1
      local.get 4
      i64.load offset=48
      local.tee 2
      i64.const 2147483648
      i64.add
      i64.const 4294967295
      i64.le_u
      if  ;; label = @2
        local.get 2
        i64.const 4294967295
        i64.and
        br 1 (;@1;)
      end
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
    call $via_QTS_RuntimeComputeMemoryUsage_71
    local.get 1
    local.get 3
    i32.const 5426
    block (result i64)  ;; label = @1
      local.get 4
      i64.load offset=56
      local.tee 2
      i64.const 2147483648
      i64.add
      i64.const 4294967295
      i64.le_u
      if  ;; label = @2
        local.get 2
        i64.const 4294967295
        i64.and
        br 1 (;@1;)
      end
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
    call $via_QTS_RuntimeComputeMemoryUsage_71
    local.get 1
    local.get 3
    i32.const 13933
    block (result i64)  ;; label = @1
      local.get 4
      i64.load offset=64
      local.tee 2
      i64.const 2147483648
      i64.add
      i64.const 4294967295
      i64.le_u
      if  ;; label = @2
        local.get 2
        i64.const 4294967295
        i64.and
        br 1 (;@1;)
      end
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
    call $via_QTS_RuntimeComputeMemoryUsage_71
    local.get 1
    local.get 3
    i32.const 5566
    block (result i64)  ;; label = @1
      local.get 4
      i64.load offset=72
      local.tee 2
      i64.const 2147483648
      i64.add
      i64.const 4294967295
      i64.le_u
      if  ;; label = @2
        local.get 2
        i64.const 4294967295
        i64.and
        br 1 (;@1;)
      end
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
    call $via_QTS_RuntimeComputeMemoryUsage_71
    local.get 1
    local.get 3
    i32.const 14011
    block (result i64)  ;; label = @1
      local.get 4
      i64.load offset=80
      local.tee 2
      i64.const 2147483648
      i64.add
      i64.const 4294967295
      i64.le_u
      if  ;; label = @2
        local.get 2
        i64.const 4294967295
        i64.and
        br 1 (;@1;)
      end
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
    call $via_QTS_RuntimeComputeMemoryUsage_71
    local.get 1
    local.get 3
    i32.const 5459
    block (result i64)  ;; label = @1
      local.get 4
      i64.load offset=88
      local.tee 2
      i64.const 2147483648
      i64.add
      i64.const 4294967295
      i64.le_u
      if  ;; label = @2
        local.get 2
        i64.const 4294967295
        i64.and
        br 1 (;@1;)
      end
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
    call $via_QTS_RuntimeComputeMemoryUsage_71
    local.get 1
    local.get 3
    i32.const 13958
    block (result i64)  ;; label = @1
      local.get 4
      i64.load offset=96
      local.tee 2
      i64.const 2147483648
      i64.add
      i64.const 4294967295
      i64.le_u
      if  ;; label = @2
        local.get 2
        i64.const 4294967295
        i64.and
        br 1 (;@1;)
      end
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
    call $via_QTS_RuntimeComputeMemoryUsage_71
    local.get 1
    local.get 3
    i32.const 5654
    block (result i64)  ;; label = @1
      local.get 4
      i64.load offset=104
      local.tee 2
      i64.const 2147483648
      i64.add
      i64.const 4294967295
      i64.le_u
      if  ;; label = @2
        local.get 2
        i64.const 4294967295
        i64.and
        br 1 (;@1;)
      end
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
    call $via_QTS_RuntimeComputeMemoryUsage_71
    local.get 1
    local.get 3
    i32.const 14020
    block (result i64)  ;; label = @1
      local.get 4
      i64.load offset=112
      local.tee 2
      i64.const 2147483648
      i64.add
      i64.const 4294967295
      i64.le_u
      if  ;; label = @2
        local.get 2
        i64.const 4294967295
        i64.and
        br 1 (;@1;)
      end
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
    call $via_QTS_RuntimeComputeMemoryUsage_71
    local.get 1
    local.get 3
    i32.const 5719
    block (result i64)  ;; label = @1
      local.get 4
      i64.load offset=120
      local.tee 2
      i64.const 2147483648
      i64.add
      i64.const 4294967295
      i64.le_u
      if  ;; label = @2
        local.get 2
        i64.const 4294967295
        i64.and
        br 1 (;@1;)
      end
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
    call $via_QTS_RuntimeComputeMemoryUsage_71
    local.get 1
    local.get 3
    i32.const 14087
    block (result i64)  ;; label = @1
      local.get 4
      i64.load offset=128
      local.tee 2
      i64.const 2147483648
      i64.add
      i64.const 4294967295
      i64.le_u
      if  ;; label = @2
        local.get 2
        i64.const 4294967295
        i64.and
        br 1 (;@1;)
      end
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
    call $via_QTS_RuntimeComputeMemoryUsage_71
    local.get 1
    local.get 3
    i32.const 14052
    block (result i64)  ;; label = @1
      local.get 4
      i64.load offset=136
      local.tee 2
      i64.const 2147483648
      i64.add
      i64.const 4294967295
      i64.le_u
      if  ;; label = @2
        local.get 2
        i64.const 4294967295
        i64.and
        br 1 (;@1;)
      end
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
    call $via_QTS_RuntimeComputeMemoryUsage_71
    local.get 1
    local.get 3
    i32.const 5666
    block (result i64)  ;; label = @1
      local.get 4
      i64.load offset=144
      local.tee 2
      i64.const 2147483648
      i64.add
      i64.const 4294967295
      i64.le_u
      if  ;; label = @2
        local.get 2
        i64.const 4294967295
        i64.and
        br 1 (;@1;)
      end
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
    call $via_QTS_RuntimeComputeMemoryUsage_71
    local.get 1
    local.get 3
    i32.const 14031
    block (result i64)  ;; label = @1
      local.get 4
      i64.load offset=152
      local.tee 2
      i64.const 2147483648
      i64.add
      i64.const 4294967295
      i64.le_u
      if  ;; label = @2
        local.get 2
        i64.const 4294967295
        i64.and
        br 1 (;@1;)
      end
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
    call $via_QTS_RuntimeComputeMemoryUsage_71
    local.get 1
    local.get 3
    i32.const 5733
    block (result i64)  ;; label = @1
      local.get 4
      i64.load offset=160
      local.tee 2
      i64.const 2147483648
      i64.add
      i64.const 4294967295
      i64.le_u
      if  ;; label = @2
        local.get 2
        i64.const 4294967295
        i64.and
        br 1 (;@1;)
      end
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
    call $via_QTS_RuntimeComputeMemoryUsage_71
    local.get 1
    local.get 3
    i32.const 5321
    block (result i64)  ;; label = @1
      local.get 4
      i64.load offset=168
      local.tee 2
      i64.const 2147483648
      i64.add
      i64.const 4294967295
      i64.le_u
      if  ;; label = @2
        local.get 2
        i64.const 4294967295
        i64.and
        br 1 (;@1;)
      end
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
    call $via_QTS_RuntimeComputeMemoryUsage_71
    local.get 1
    local.get 3
    i32.const 5316
    block (result i64)  ;; label = @1
      local.get 4
      i64.load offset=176
      local.tee 2
      i64.const 2147483648
      i64.add
      i64.const 4294967295
      i64.le_u
      if  ;; label = @2
        local.get 2
        i64.const 4294967295
        i64.and
        br 1 (;@1;)
      end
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
    call $via_QTS_RuntimeComputeMemoryUsage_71
    local.get 1
    local.get 3
    i32.const 7155
    block (result i64)  ;; label = @1
      local.get 4
      i64.load offset=184
      local.tee 2
      i64.const 2147483648
      i64.add
      i64.const 4294967295
      i64.le_u
      if  ;; label = @2
        local.get 2
        i64.const 4294967295
        i64.and
        br 1 (;@1;)
      end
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
    call $via_QTS_RuntimeComputeMemoryUsage_71
    local.get 1
    local.get 3
    i32.const 5333
    block (result i64)  ;; label = @1
      local.get 4
      i64.load offset=192
      local.tee 2
      i64.const 2147483648
      i64.add
      i64.const 4294967295
      i64.le_u
      if  ;; label = @2
        local.get 2
        i64.const 4294967295
        i64.and
        br 1 (;@1;)
      end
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
    call $via_QTS_RuntimeComputeMemoryUsage_71
    local.get 1
    local.get 3
    i32.const 13914
    block (result i64)  ;; label = @1
      local.get 4
      i64.load offset=200
      local.tee 2
      i64.const 2147483648
      i64.add
      i64.const 4294967295
      i64.le_u
      if  ;; label = @2
        local.get 2
        i64.const 4294967295
        i64.and
        br 1 (;@1;)
      end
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
    call $via_QTS_RuntimeComputeMemoryUsage_71
    local.get 3
    call $fn_47
    local.get 4
    i32.const 208
    i32.add
    global.set 0)

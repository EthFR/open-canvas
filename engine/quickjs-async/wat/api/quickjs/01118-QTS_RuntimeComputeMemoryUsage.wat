  ;; Function 1118
  ;; Exports: A = QTS_RuntimeComputeMemoryUsage
  (func $QTS_RuntimeComputeMemoryUsage (type 3) (param i32 i32) (result i32)
    (local i64 i64 i64 i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 24
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 7
      i32.load
      local.set 1
      local.get 7
      i64.load offset=4 align=4
      local.set 2
      local.get 7
      i32.load offset=12
      local.set 5
      local.get 7
      i64.load offset=16 align=4
      local.set 3
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 208
        i32.sub
        local.tee 5
        global.set 0
        local.get 0
        local.get 5
        call $fn_719
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 1
        call $fn_104
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 3
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        block (result i64)  ;; label = @3
          local.get 5
          i64.load offset=8
          local.tee 2
          i64.const 2147483648
          i64.add
          i64.const 4294967295
          i64.le_u
          if  ;; label = @4
            local.get 2
            i64.const 4294967295
            i64.and
            br 1 (;@3;)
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
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.const 6160
        local.get 2
        call $via_QTS_RuntimeComputeMemoryUsage_72
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        block (result i64)  ;; label = @3
          local.get 5
          i64.load offset=16
          local.tee 2
          i64.const 2147483648
          i64.add
          i64.const 4294967295
          i64.le_u
          if  ;; label = @4
            local.get 2
            i64.const 4294967295
            i64.and
            br 1 (;@3;)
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
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.const 14070
        local.get 2
        call $via_QTS_RuntimeComputeMemoryUsage_72
        i32.const 2
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        block (result i64)  ;; label = @3
          local.get 5
          i64.load offset=24
          local.tee 2
          i64.const 2147483648
          i64.add
          i64.const 4294967295
          i64.le_u
          if  ;; label = @4
            local.get 2
            i64.const 4294967295
            i64.and
            br 1 (;@3;)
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
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 3
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.const 5706
        local.get 2
        call $via_QTS_RuntimeComputeMemoryUsage_72
        i32.const 3
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        block (result i64)  ;; label = @3
          local.get 5
          i64.load offset=32
          local.tee 2
          i64.const 2147483648
          i64.add
          i64.const 4294967295
          i64.le_u
          if  ;; label = @4
            local.get 2
            i64.const 4294967295
            i64.and
            br 1 (;@3;)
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
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 4
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.const 5688
        local.get 2
        call $via_QTS_RuntimeComputeMemoryUsage_72
        i32.const 4
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        block (result i64)  ;; label = @3
          local.get 5
          i64.load offset=40
          local.tee 2
          i64.const 2147483648
          i64.add
          i64.const 4294967295
          i64.le_u
          if  ;; label = @4
            local.get 2
            i64.const 4294967295
            i64.and
            br 1 (;@3;)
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
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 5
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.const 5483
        local.get 2
        call $via_QTS_RuntimeComputeMemoryUsage_72
        i32.const 5
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        block (result i64)  ;; label = @3
          local.get 5
          i64.load offset=48
          local.tee 2
          i64.const 2147483648
          i64.add
          i64.const 4294967295
          i64.le_u
          if  ;; label = @4
            local.get 2
            i64.const 4294967295
            i64.and
            br 1 (;@3;)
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
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 6
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.const 14001
        local.get 2
        call $via_QTS_RuntimeComputeMemoryUsage_72
        i32.const 6
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        block (result i64)  ;; label = @3
          local.get 5
          i64.load offset=56
          local.tee 2
          i64.const 2147483648
          i64.add
          i64.const 4294967295
          i64.le_u
          if  ;; label = @4
            local.get 2
            i64.const 4294967295
            i64.and
            br 1 (;@3;)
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
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 7
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.const 5426
        local.get 2
        call $via_QTS_RuntimeComputeMemoryUsage_72
        i32.const 7
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        block (result i64)  ;; label = @3
          local.get 5
          i64.load offset=64
          local.tee 2
          i64.const 2147483648
          i64.add
          i64.const 4294967295
          i64.le_u
          if  ;; label = @4
            local.get 2
            i64.const 4294967295
            i64.and
            br 1 (;@3;)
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
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 8
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.const 13933
        local.get 2
        call $via_QTS_RuntimeComputeMemoryUsage_72
        i32.const 8
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        block (result i64)  ;; label = @3
          local.get 5
          i64.load offset=72
          local.tee 2
          i64.const 2147483648
          i64.add
          i64.const 4294967295
          i64.le_u
          if  ;; label = @4
            local.get 2
            i64.const 4294967295
            i64.and
            br 1 (;@3;)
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
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 9
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.const 5566
        local.get 2
        call $via_QTS_RuntimeComputeMemoryUsage_72
        i32.const 9
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        block (result i64)  ;; label = @3
          local.get 5
          i64.load offset=80
          local.tee 2
          i64.const 2147483648
          i64.add
          i64.const 4294967295
          i64.le_u
          if  ;; label = @4
            local.get 2
            i64.const 4294967295
            i64.and
            br 1 (;@3;)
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
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 10
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.const 14011
        local.get 2
        call $via_QTS_RuntimeComputeMemoryUsage_72
        i32.const 10
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        block (result i64)  ;; label = @3
          local.get 5
          i64.load offset=88
          local.tee 2
          i64.const 2147483648
          i64.add
          i64.const 4294967295
          i64.le_u
          if  ;; label = @4
            local.get 2
            i64.const 4294967295
            i64.and
            br 1 (;@3;)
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
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 11
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.const 5459
        local.get 2
        call $via_QTS_RuntimeComputeMemoryUsage_72
        i32.const 11
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        block (result i64)  ;; label = @3
          local.get 5
          i64.load offset=96
          local.tee 2
          i64.const 2147483648
          i64.add
          i64.const 4294967295
          i64.le_u
          if  ;; label = @4
            local.get 2
            i64.const 4294967295
            i64.and
            br 1 (;@3;)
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
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 12
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.const 13958
        local.get 2
        call $via_QTS_RuntimeComputeMemoryUsage_72
        i32.const 12
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        block (result i64)  ;; label = @3
          local.get 5
          i64.load offset=104
          local.tee 2
          i64.const 2147483648
          i64.add
          i64.const 4294967295
          i64.le_u
          if  ;; label = @4
            local.get 2
            i64.const 4294967295
            i64.and
            br 1 (;@3;)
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
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 13
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.const 5654
        local.get 2
        call $via_QTS_RuntimeComputeMemoryUsage_72
        i32.const 13
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        block (result i64)  ;; label = @3
          local.get 5
          i64.load offset=112
          local.tee 2
          i64.const 2147483648
          i64.add
          i64.const 4294967295
          i64.le_u
          if  ;; label = @4
            local.get 2
            i64.const 4294967295
            i64.and
            br 1 (;@3;)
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
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 14
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.const 14020
        local.get 2
        call $via_QTS_RuntimeComputeMemoryUsage_72
        i32.const 14
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        block (result i64)  ;; label = @3
          local.get 5
          i64.load offset=120
          local.tee 2
          i64.const 2147483648
          i64.add
          i64.const 4294967295
          i64.le_u
          if  ;; label = @4
            local.get 2
            i64.const 4294967295
            i64.and
            br 1 (;@3;)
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
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 15
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.const 5719
        local.get 2
        call $via_QTS_RuntimeComputeMemoryUsage_72
        i32.const 15
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        block (result i64)  ;; label = @3
          local.get 5
          i64.load offset=128
          local.tee 2
          i64.const 2147483648
          i64.add
          i64.const 4294967295
          i64.le_u
          if  ;; label = @4
            local.get 2
            i64.const 4294967295
            i64.and
            br 1 (;@3;)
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
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 16
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.const 14087
        local.get 2
        call $via_QTS_RuntimeComputeMemoryUsage_72
        i32.const 16
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        block (result i64)  ;; label = @3
          local.get 5
          i64.load offset=136
          local.tee 2
          i64.const 2147483648
          i64.add
          i64.const 4294967295
          i64.le_u
          if  ;; label = @4
            local.get 2
            i64.const 4294967295
            i64.and
            br 1 (;@3;)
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
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 17
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.const 14052
        local.get 2
        call $via_QTS_RuntimeComputeMemoryUsage_72
        i32.const 17
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        block (result i64)  ;; label = @3
          local.get 5
          i64.load offset=144
          local.tee 2
          i64.const 2147483648
          i64.add
          i64.const 4294967295
          i64.le_u
          if  ;; label = @4
            local.get 2
            i64.const 4294967295
            i64.and
            br 1 (;@3;)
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
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 18
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.const 5666
        local.get 2
        call $via_QTS_RuntimeComputeMemoryUsage_72
        i32.const 18
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        block (result i64)  ;; label = @3
          local.get 5
          i64.load offset=152
          local.tee 2
          i64.const 2147483648
          i64.add
          i64.const 4294967295
          i64.le_u
          if  ;; label = @4
            local.get 2
            i64.const 4294967295
            i64.and
            br 1 (;@3;)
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
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 19
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.const 14031
        local.get 2
        call $via_QTS_RuntimeComputeMemoryUsage_72
        i32.const 19
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        block (result i64)  ;; label = @3
          local.get 5
          i64.load offset=160
          local.tee 2
          i64.const 2147483648
          i64.add
          i64.const 4294967295
          i64.le_u
          if  ;; label = @4
            local.get 2
            i64.const 4294967295
            i64.and
            br 1 (;@3;)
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
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 20
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.const 5733
        local.get 2
        call $via_QTS_RuntimeComputeMemoryUsage_72
        i32.const 20
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        block (result i64)  ;; label = @3
          local.get 5
          i64.load offset=168
          local.tee 2
          i64.const 2147483648
          i64.add
          i64.const 4294967295
          i64.le_u
          if  ;; label = @4
            local.get 2
            i64.const 4294967295
            i64.and
            br 1 (;@3;)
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
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 21
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.const 5321
        local.get 2
        call $via_QTS_RuntimeComputeMemoryUsage_72
        i32.const 21
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        block (result i64)  ;; label = @3
          local.get 5
          i64.load offset=176
          local.tee 2
          i64.const 2147483648
          i64.add
          i64.const 4294967295
          i64.le_u
          if  ;; label = @4
            local.get 2
            i64.const 4294967295
            i64.and
            br 1 (;@3;)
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
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 22
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.const 5316
        local.get 2
        call $via_QTS_RuntimeComputeMemoryUsage_72
        i32.const 22
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        block (result i64)  ;; label = @3
          local.get 5
          i64.load offset=184
          local.tee 2
          i64.const 2147483648
          i64.add
          i64.const 4294967295
          i64.le_u
          if  ;; label = @4
            local.get 2
            i64.const 4294967295
            i64.and
            br 1 (;@3;)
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
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 23
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.const 7155
        local.get 2
        call $via_QTS_RuntimeComputeMemoryUsage_72
        i32.const 23
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        block (result i64)  ;; label = @3
          local.get 5
          i64.load offset=192
          local.tee 2
          i64.const 2147483648
          i64.add
          i64.const 4294967295
          i64.le_u
          if  ;; label = @4
            local.get 2
            i64.const 4294967295
            i64.and
            br 1 (;@3;)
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
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 24
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.const 5333
        local.get 2
        call $via_QTS_RuntimeComputeMemoryUsage_72
        i32.const 24
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        block (result i64)  ;; label = @3
          local.get 5
          i64.load offset=200
          local.tee 2
          i64.const 2147483648
          i64.add
          i64.const 4294967295
          i64.le_u
          if  ;; label = @4
            local.get 2
            i64.const 4294967295
            i64.and
            br 1 (;@3;)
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
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 25
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.const 13914
        local.get 2
        call $via_QTS_RuntimeComputeMemoryUsage_72
        i32.const 25
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 3
        call $fn_48
        local.get 5
        i32.const 208
        i32.add
        global.set 0
        return
      end
      unreachable
    end
    local.set 0
    global.get 2
    i32.load
    local.get 0
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 0
    local.get 1
    i32.store
    local.get 0
    local.get 2
    i64.store offset=4 align=4
    local.get 0
    local.get 5
    i32.store offset=12
    local.get 0
    local.get 3
    i64.store offset=16 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 24
    i32.add
    i32.store
    i32.const 0)

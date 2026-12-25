  ;; Function 836
  (func $fn_836 (type 1) (param i32 i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.get 2
      i32.add
      local.tee 3
      local.get 0
      i32.load offset=12
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      local.get 3
      local.get 1
      call $fn_325
      i32.eqz
      br_if 0 (;@1;)
      i32.const -1
      return
    end
    loop  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      if  ;; label = @2
        i32.const 0
        return
      end
      local.get 2
      i32.const 1
      i32.sub
      local.set 2
      local.get 0
      local.get 1
      call $fn_132
      i32.eqz
      br_if 0 (;@1;)
    end
    i32.const -1)
  ;; Function 837
  (func $fn_837 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 1
    i32.load offset=4
    local.tee 5
    i32.const 2147483647
    i32.and
    local.tee 3
    i32.eqz
    if  ;; label = @1
      local.get 2
      return
    end
    local.get 0
    i32.load offset=4
    i32.const 2147483647
    i32.and
    block (result i32)  ;; label = @1
      local.get 5
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 1
        i32.load16_u offset=16
        br 1 (;@1;)
      end
      local.get 1
      i32.load8_u offset=16
    end
    local.set 5
    local.get 3
    i32.const 1
    i32.sub
    local.set 6
    local.get 3
    i32.sub
    local.set 4
    block  ;; label = @1
      loop  ;; label = @2
        local.get 2
        local.get 4
        i32.gt_s
        br_if 1 (;@1;)
        local.get 0
        local.get 5
        local.get 2
        call $fn_109
        local.tee 3
        i32.const 0
        i32.lt_s
        local.get 3
        local.get 4
        i32.gt_s
        i32.or
        br_if 1 (;@1;)
        local.get 0
        local.get 1
        local.get 3
        i32.const 1
        i32.add
        local.tee 2
        i32.const 1
        local.get 6
        call $fn_584
        br_if 0 (;@2;)
      end
      local.get 3
      return
    end
    i32.const -1)
  ;; Function 838
  (func $fn_838 (type 11) (param i32 i64) (result i32)
    (local i32 i32 i64)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.get 1
        call $fn_470
        local.tee 3
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        local.get 3
        i32.eqz
        br_if 1 (;@1;)
        i32.const 6605
        local.set 2
        local.get 0
        local.get 0
        local.get 1
        i32.const 113
        local.get 1
        i32.const 0
        call $fn_24
        local.tee 4
        i64.const -4294967296
        i64.and
        local.tee 1
        i64.const 8589934592
        i64.eq
        local.get 1
        i64.const 12884901888
        i64.eq
        i32.or
        if (result i32)  ;; label = @3
          i32.const 6605
        else
          local.get 1
          i64.const 25769803776
          i64.eq
          br_if 1 (;@2;)
          local.get 0
          local.get 4
          call $fn_64
          local.tee 1
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 1 (;@2;)
          i32.const 0
          local.set 2
          local.get 1
          i32.wrap_i64
          i32.const 103
          i32.const 0
          call $fn_109
          local.get 0
          local.get 1
          call $fn_19
          i32.const 0
          i32.ge_s
          br_if 2 (;@1;)
          i32.const 13578
        end
        i32.const 0
        call $fn_22
      end
      i32.const -1
      local.set 2
    end
    local.get 2)
  ;; Function 839
  (func $fn_839 (type 9) (param i32)
    (local i64 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=8
    local.tee 3
    i32.const 0
    local.get 3
    i32.const 0
    i32.gt_s
    select
    local.set 5
    local.get 0
    i32.const 16
    i32.add
    local.set 4
    loop  ;; label = @1
      local.get 2
      local.get 5
      i32.eq
      i32.eqz
      if  ;; label = @2
        local.get 4
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        local.tee 6
        local.get 6
        i64.load
        local.get 1
        i64.add
        local.tee 1
        i64.const 72057594037927935
        i64.and
        i64.store
        local.get 2
        i32.const 1
        i32.add
        local.set 2
        local.get 1
        i64.const 56
        i64.shr_s
        local.set 1
        br 1 (;@1;)
      end
    end
    local.get 1
    i64.eqz
    local.get 3
    i32.const 38
    i32.gt_s
    i32.or
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 3
      i32.const 1
      i32.add
      i32.store offset=8
      local.get 4
      local.get 3
      i32.const 3
      i32.shl
      i32.add
      local.get 1
      i64.store
    end)
  ;; Function 840
  ;; Initial table slot: 270
  (func $fn_840 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 3
    i64.load
    local.set 5
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          if  ;; label = @4
            local.get 5
            i64.const -4294967297
            i64.le_u
            if  ;; label = @5
              local.get 0
              call $fn_37
              br 3 (;@2;)
            end
            local.get 5
            i32.wrap_i64
            local.tee 4
            local.get 4
            i32.load
            i32.const 1
            i32.add
            i32.store
            br 1 (;@3;)
          end
          local.get 0
          local.get 5
          call $fn_38
          local.tee 5
          local.set 1
          local.get 5
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 2 (;@1;)
        end
        block  ;; label = @3
          local.get 0
          local.get 3
          i64.load offset=8
          call $fn_49
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          i64.const 12884901888
          local.set 1
          block  ;; label = @4
            block  ;; label = @5
              local.get 5
              i64.const -4294967296
              i64.lt_u
              br_if 0 (;@5;)
              local.get 0
              local.get 2
              local.get 5
              i32.wrap_i64
              local.get 3
              call $fn_74
              local.tee 4
              i32.const 0
              i32.lt_s
              br_if 2 (;@3;)
              local.get 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              call $fn_103
              local.tee 1
              i64.const 25769803776
              i64.eq
              br_if 1 (;@4;)
              block  ;; label = @6
                local.get 2
                i32.load8_u
                i32.const 16
                i32.and
                if  ;; label = @7
                  local.get 2
                  i64.load offset=16
                  local.tee 6
                  i64.const -38654705664
                  i64.ge_u
                  if  ;; label = @8
                    local.get 6
                    i32.wrap_i64
                    local.tee 4
                    local.get 4
                    i32.load
                    i32.const 1
                    i32.add
                    i32.store
                  end
                  local.get 0
                  local.get 1
                  i32.const 69
                  local.get 6
                  i32.const 16391
                  call $fn_30
                  i32.const 0
                  i32.lt_s
                  br_if 3 (;@4;)
                  local.get 2
                  i64.load offset=24
                  local.tee 6
                  i64.const -38654705664
                  i64.ge_u
                  if  ;; label = @8
                    local.get 6
                    i32.wrap_i64
                    local.tee 4
                    local.get 4
                    i32.load
                    i32.const 1
                    i32.add
                    i32.store
                  end
                  local.get 0
                  local.get 1
                  i32.const 70
                  local.get 6
                  i32.const 16391
                  call $fn_30
                  i32.const 0
                  i32.ge_s
                  br_if 1 (;@6;)
                  br 3 (;@4;)
                end
                local.get 2
                i64.load offset=8
                local.tee 6
                i64.const -38654705664
                i64.ge_u
                if  ;; label = @7
                  local.get 6
                  i32.wrap_i64
                  local.tee 4
                  local.get 4
                  i32.load
                  i32.const 1
                  i32.add
                  i32.store
                end
                local.get 0
                local.get 1
                i32.const 68
                local.get 6
                i32.const 16391
                call $fn_30
                i32.const 0
                i32.lt_s
                br_if 2 (;@4;)
                local.get 0
                local.get 1
                i32.const 66
                local.get 2
                i64.load32_u
                i64.const 1
                i64.shr_u
                i64.const 1
                i64.and
                i64.const 4294967296
                i64.or
                i32.const 16391
                call $fn_30
                i32.const 0
                i32.lt_s
                br_if 2 (;@4;)
              end
              local.get 0
              local.get 1
              i32.const 67
              local.get 2
              i64.load32_u
              i64.const 2
              i64.shr_u
              i64.const 1
              i64.and
              i64.const 4294967296
              i64.or
              i32.const 16391
              call $fn_30
              i32.const 0
              i32.lt_s
              br_if 1 (;@4;)
              local.get 0
              local.get 1
              i32.const 65
              local.get 2
              i64.load32_u
              i64.const 1
              i64.and
              i64.const 4294967296
              i64.or
              i32.const 16391
              call $fn_30
              i32.const 0
              i32.lt_s
              br_if 1 (;@4;)
              local.get 0
              local.get 2
              call $fn_78
            end
            local.get 0
            local.get 3
            call $fn_25
            local.get 0
            local.get 5
            call $fn_19
            br 3 (;@1;)
          end
          local.get 0
          local.get 2
          call $fn_78
          local.get 0
          local.get 1
          call $fn_19
        end
        local.get 0
        local.get 3
        call $fn_25
        local.get 0
        local.get 5
        call $fn_19
      end
      i64.const 25769803776
      local.set 1
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0
    local.get 1)
  ;; Function 841
  (func $fn_841 (type 36) (param i32 i64 i32 i64 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 0
      local.get 5
      local.get 3
      call $fn_628
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        i32.const -1
        local.set 4
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      local.get 2
      local.get 5
      i64.load offset=8
      local.get 5
      i64.load offset=16
      local.get 5
      i64.load offset=24
      local.get 5
      i32.load
      local.get 4
      i32.or
      call $fn_120
      local.set 4
      local.get 0
      local.get 5
      call $fn_78
    end
    local.get 5
    i32.const 32
    i32.add
    global.set 0
    local.get 4)
  ;; Function 842
  (func $fn_842 (type 11) (param i32 i64) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    i32.const -1
    local.set 3
    block  ;; label = @1
      local.get 0
      local.get 2
      i32.const 12
      i32.add
      local.get 1
      call $fn_192
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=12
      local.tee 3
      i32.const 37
      i32.sub
      i32.const -36
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.const 21474
      i32.const 0
      call $fn_50
      i32.const -1
      local.set 3
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 3)
  ;; Function 843
  (func $fn_843 (type 7) (param i32 i64) (result i64)
    (local i64 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i64.const 32
        i64.shr_u
        local.tee 2
        i64.const 7
        i64.ne
        local.get 2
        i32.wrap_i64
        i32.const -9
        i32.ne
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 1
          i64.const -38654705664
          i64.lt_u
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        block  ;; label = @3
          local.get 1
          i64.const -4294967296
          i64.lt_u
          br_if 0 (;@3;)
          local.get 1
          i32.wrap_i64
          local.tee 3
          i32.load16_u offset=6
          i32.const 34
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          i64.load offset=32
          local.tee 1
          i64.const 32
          i64.shr_u
          local.tee 2
          i64.const 7
          i64.ne
          local.get 2
          i32.wrap_i64
          i32.const -9
          i32.ne
          i32.and
          br_if 0 (;@3;)
          local.get 1
          i64.const -38654705664
          i64.lt_u
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 0
        i32.const 6082
        i32.const 0
        call $fn_22
        i64.const 25769803776
        local.set 1
      end
      local.get 1
      return
    end
    local.get 1
    i32.wrap_i64
    local.tee 0
    local.get 0
    i32.load
    i32.const 1
    i32.add
    i32.store
    local.get 1)
  ;; Function 844
  (func $fn_844 (type 6) (param i32 i32 i32)
    (local i32)
    local.get 1
    i32.load
    local.set 3
    loop  ;; label = @1
      local.get 2
      local.get 0
      local.get 3
      i32.add
      i32.load8_u
      call $via_QTS_RuntimeDumpMemoryUsage_444
      i32.eqz
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        i32.store
        br 1 (;@1;)
      end
    end)
  ;; Function 845
  (func $fn_845 (type 6) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.load
      local.tee 4
      i32.add
      i32.load8_u
      i32.const 253
      i32.and
      i32.const 44
      i32.ne
      br_if 0 (;@1;)
      local.get 4
      i32.const 10
      i32.add
      local.set 8
      i32.const 100
      local.set 5
      local.get 4
      i32.const 1
      i32.add
      local.tee 9
      local.set 3
      block  ;; label = @2
        loop  ;; label = @3
          local.get 0
          local.get 3
          i32.add
          i32.load8_u
          i32.const 48
          i32.sub
          local.tee 7
          i32.const 255
          i32.and
          i32.const 9
          i32.gt_u
          br_if 1 (;@2;)
          local.get 5
          local.get 7
          i32.mul
          local.get 6
          i32.add
          local.set 6
          local.get 3
          local.get 4
          i32.sub
          local.get 5
          i32.const 10
          i32.div_s
          local.set 5
          local.get 3
          i32.const 1
          i32.add
          local.set 3
          i32.const 9
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 8
        local.set 3
      end
      local.get 3
      local.get 9
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      local.get 6
      i32.store
      local.get 1
      local.get 3
      i32.store
    end)
  ;; Function 846
  (func $fn_846 (type 42) (param i64) (result i64)
    local.get 0
    i64.const 400
    i64.rem_s
    i64.eqz
    i64.extend_i32_u
    i64.const 366
    i64.const 365
    local.get 0
    i64.const 3
    i64.and
    i64.eqz
    select
    local.get 0
    i64.const 100
    i64.rem_s
    i64.eqz
    i64.extend_i32_u
    i64.sub
    i64.add)
  ;; Function 847
  (func $fn_847 (type 42) (param i64) (result i64)
    (local i64)
    local.get 0
    i64.const 365
    i64.mul
    local.get 0
    i64.const 1969
    i64.sub
    i64.const 2
    i64.shr_s
    i64.add
    local.get 0
    i64.const 1901
    i64.sub
    local.tee 1
    local.get 1
    i64.const 100
    i64.rem_s
    local.tee 1
    i64.sub
    local.get 1
    i64.const 63
    i64.shr_s
    i64.const -100
    i64.and
    i64.add
    i64.const -100
    i64.div_s
    i64.add
    local.get 0
    i64.const 1601
    i64.sub
    local.tee 0
    local.get 0
    i64.const 400
    i64.rem_s
    local.tee 0
    i64.sub
    local.get 0
    i64.const 63
    i64.shr_s
    i64.const -400
    i64.and
    i64.add
    i64.const 400
    i64.div_s
    i64.add
    i64.const 719050
    i64.sub)
  ;; Function 848
  ;; Initial table slot: 230
  (func $fn_848 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i64 f64)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 6
    global.set 0
    i64.const 25769803776
    local.set 12
    block  ;; label = @1
      local.get 0
      local.get 1
      local.get 6
      i32.const 16
      i32.add
      local.tee 7
      local.get 4
      i32.const 15
      i32.and
      local.tee 9
      local.get 4
      i32.const 8
      i32.shr_u
      i32.const 15
      i32.and
      local.tee 5
      i32.eqz
      call $fn_590
      local.tee 8
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      local.get 4
      i32.const 4
      i32.shr_u
      i32.const 15
      i32.and
      local.get 5
      i32.sub
      local.tee 4
      local.get 2
      local.get 4
      i32.lt_s
      select
      local.tee 4
      i32.const 0
      local.get 4
      i32.const 0
      i32.gt_s
      select
      local.set 10
      local.get 5
      i32.const 3
      i32.shl
      local.get 7
      i32.add
      local.set 7
      i32.const 0
      local.set 4
      local.get 8
      local.set 5
      loop  ;; label = @2
        local.get 4
        local.get 10
        i32.ne
        if  ;; label = @3
          local.get 0
          local.get 6
          i32.const 8
          i32.add
          local.get 3
          local.get 4
          i32.const 3
          i32.shl
          local.tee 11
          i32.add
          i64.load
          call $fn_72
          br_if 2 (;@1;)
          local.get 7
          local.get 11
          i32.add
          local.get 6
          f64.load offset=8
          local.tee 13
          f64.trunc
          f64.store
          local.get 5
          i32.const 0
          local.get 13
          i64.reinterpret_f64
          i64.const 9223372036854775807
          i64.and
          i64.const 9218868437227405312
          i64.lt_u
          select
          local.set 5
          local.get 4
          i32.const 1
          i32.add
          local.set 4
          br 1 (;@2;)
        end
      end
      local.get 8
      i32.eqz
      if  ;; label = @2
        i64.const -42949672960
        local.set 12
        br 1 (;@1;)
      end
      f64.const nan (;=nan;)
      local.set 13
      local.get 0
      local.get 1
      local.get 5
      i32.eqz
      local.get 2
      i32.const 0
      i32.le_s
      i32.or
      if (result f64)  ;; label = @2
        f64.const nan (;=nan;)
      else
        local.get 6
        i32.const 16
        i32.add
        local.get 9
        call $fn_588
      end
      call $fn_849
      local.set 12
    end
    local.get 6
    i32.const 96
    i32.add
    global.set 0
    local.get 12)
  ;; Function 849
  (func $fn_849 (type 101) (param i32 i64 f64) (result i64)
    (local i32 i64)
    block  ;; label = @1
      block  ;; label = @2
        block (result i64)  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i64.const -4294967296
              i64.lt_u
              br_if 0 (;@5;)
              local.get 1
              i32.wrap_i64
              local.tee 3
              i32.load16_u offset=6
              i32.const 10
              i32.ne
              br_if 0 (;@5;)
              local.get 0
              local.get 3
              i64.load offset=32
              call $fn_19
              local.get 2
              f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
              f64.le
              local.get 2
              f64.const -0x1p+31 (;=-2.14748e+09;)
              f64.ge
              i32.and
              i32.eqz
              if  ;; label = @6
                local.get 2
                i64.reinterpret_f64
                local.set 4
                br 2 (;@4;)
              end
              local.get 2
              i64.reinterpret_f64
              local.tee 4
              local.get 2
              i32.trunc_sat_f64_s
              local.tee 0
              f64.convert_i32_s
              i64.reinterpret_f64
              i64.ne
              br_if 1 (;@4;)
              local.get 0
              i64.extend_i32_u
              br 2 (;@3;)
            end
            local.get 0
            i32.const 6788
            i32.const 0
            call $fn_22
            i64.const 25769803776
            local.set 1
            br 3 (;@1;)
          end
          local.get 2
          i64.reinterpret_f64
          i64.const 9223372036854775807
          i64.and
          i64.const 9218868437227405313
          i64.lt_u
          br_if 1 (;@2;)
          i64.const -42949672960
        end
        local.set 1
        local.get 3
        local.get 1
        i64.store offset=32
        local.get 1
        return
      end
      local.get 3
      local.get 4
      i64.const 9221120279990763520
      i64.sub
      local.tee 1
      i64.store offset=32
      local.get 1
      i64.const -38654705664
      i64.lt_u
      br_if 0 (;@1;)
      local.get 4
      i32.wrap_i64
      local.tee 0
      local.get 0
      i32.load
      i32.const 1
      i32.add
      i32.store
      local.get 1
      return
    end
    local.get 1)
  ;; Function 850
  ;; Initial table slot: 225
  (func $fn_850 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i64 f64 f64 f64 f64 f64)
    global.get 0
    i32.const 336
    i32.sub
    local.tee 2
    global.set 0
    i64.const 25769803776
    local.set 11
    block  ;; label = @1
      local.get 0
      local.get 1
      local.get 2
      i32.const 192
      i32.add
      local.get 4
      i32.const 4
      i32.shr_u
      local.tee 3
      i32.const 1
      i32.and
      i32.const 0
      call $fn_590
      local.tee 5
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      i32.const 15
      i32.and
      local.set 9
      local.get 5
      i32.eqz
      if  ;; label = @2
        local.get 9
        i32.const 2
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.const 19755
          i32.const 0
          call $fn_50
          br 2 (;@1;)
        end
        local.get 0
        i32.const 14466
        call $fn_200
        local.set 11
        br 1 (;@1;)
      end
      local.get 2
      f64.load offset=240
      local.set 12
      local.get 2
      f64.load offset=232
      local.set 13
      local.get 2
      f64.load offset=224
      local.set 14
      local.get 2
      f64.load offset=216
      local.set 15
      local.get 2
      f64.load offset=256
      local.set 16
      i32.const 0
      local.set 3
      block  ;; label = @2
        local.get 4
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.const 15
        i32.and
        local.set 7
        local.get 2
        f64.load offset=248
        i32.trunc_sat_f64_s
        local.set 10
        local.get 2
        f64.load offset=208
        i32.trunc_sat_f64_s
        local.set 6
        local.get 2
        f64.load offset=200
        i32.trunc_sat_f64_s
        local.set 8
        local.get 2
        f64.load offset=192
        i32.trunc_sat_f64_s
        local.set 5
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 9
                br_table 0 (;@6;) 1 (;@5;) 2 (;@4;) 3 (;@3;) 4 (;@2;)
              end
              local.get 2
              local.get 5
              i32.store offset=96
              local.get 2
              local.get 6
              i32.store offset=84
              local.get 2
              local.get 5
              i32.const 31
              i32.shr_u
              i32.const 4
              i32.or
              i32.store offset=92
              local.get 2
              local.get 8
              i32.const 3
              i32.mul
              i32.const 29168
              i32.add
              i32.store offset=88
              local.get 2
              local.get 10
              i32.const 3
              i32.mul
              i32.const 29136
              i32.add
              i32.store offset=80
              local.get 2
              i32.const 272
              i32.add
              i32.const 64
              i32.const 24085
              local.get 2
              i32.const 80
              i32.add
              call $fn_102
              local.set 3
              br 3 (;@2;)
            end
            local.get 2
            local.get 5
            i32.store offset=128
            local.get 2
            local.get 6
            i32.store offset=120
            local.get 2
            local.get 5
            i32.const 31
            i32.shr_u
            i32.const 4
            i32.or
            i32.store offset=124
            local.get 2
            local.get 8
            i32.const 3
            i32.mul
            i32.const 29168
            i32.add
            i32.store offset=116
            local.get 2
            local.get 10
            i32.const 3
            i32.mul
            i32.const 29136
            i32.add
            i32.store offset=112
            local.get 2
            i32.const 272
            i32.add
            local.tee 5
            i32.const 64
            i32.const 18443
            local.get 2
            i32.const 112
            i32.add
            call $fn_102
            local.set 3
            local.get 7
            i32.const 3
            i32.ne
            br_if 2 (;@2;)
            local.get 3
            local.get 5
            i32.add
            i32.const 32
            i32.store8
            local.get 3
            i32.const 1
            i32.add
            local.set 3
            br 2 (;@2;)
          end
          local.get 2
          local.get 5
          i32.store offset=160
          local.get 2
          i32.const 272
          i32.add
          local.tee 7
          i32.const 64
          i32.const 18414
          i32.const 18408
          local.get 5
          i32.const 10000
          i32.lt_u
          select
          local.get 2
          i32.const 160
          i32.add
          call $fn_102
          local.set 3
          local.get 2
          local.get 6
          i32.store offset=148
          local.get 2
          local.get 8
          i32.const 1
          i32.add
          i32.store offset=144
          local.get 3
          local.get 7
          i32.add
          i32.const 64
          local.get 3
          i32.sub
          i32.const 19324
          local.get 2
          i32.const 144
          i32.add
          call $fn_102
          local.get 3
          i32.add
          local.set 3
          br 1 (;@2;)
        end
        local.get 2
        local.get 6
        i32.store offset=180
        local.get 2
        local.get 8
        i32.const 1
        i32.add
        i32.store offset=176
        local.get 2
        local.get 5
        i32.store offset=188
        local.get 2
        local.get 5
        i32.const 31
        i32.shr_u
        i32.const 4
        i32.or
        i32.store offset=184
        local.get 2
        i32.const 272
        i32.add
        local.tee 5
        i32.const 64
        i32.const 18428
        local.get 2
        i32.const 176
        i32.add
        call $fn_102
        local.set 3
        local.get 7
        i32.const 3
        i32.ne
        br_if 0 (;@2;)
        local.get 3
        local.get 5
        i32.add
        i32.const 8236
        i32.store16 align=1
        local.get 3
        i32.const 2
        i32.add
        local.set 3
      end
      block  ;; label = @2
        local.get 4
        i32.const 2
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 13
        i32.trunc_sat_f64_s
        local.set 5
        local.get 14
        i32.trunc_sat_f64_s
        local.set 6
        local.get 15
        i32.trunc_sat_f64_s
        local.set 4
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 9
                br_table 0 (;@6;) 1 (;@5;) 2 (;@4;) 3 (;@3;) 4 (;@2;)
              end
              local.get 2
              local.get 5
              i32.store offset=8
              local.get 2
              local.get 6
              i32.store offset=4
              local.get 2
              local.get 4
              i32.store
              local.get 2
              i32.const 272
              i32.add
              local.get 3
              i32.add
              i32.const 64
              local.get 3
              i32.sub
              i32.const 19471
              local.get 2
              call $fn_102
              local.get 3
              i32.add
              local.set 3
              br 3 (;@2;)
            end
            local.get 2
            local.get 5
            i32.store offset=40
            local.get 2
            local.get 6
            i32.store offset=36
            local.get 2
            local.get 4
            i32.store offset=32
            local.get 2
            i32.const 272
            i32.add
            local.tee 6
            local.get 3
            i32.add
            i32.const 64
            local.get 3
            i32.sub
            i32.const 19471
            local.get 2
            i32.const 32
            i32.add
            call $fn_102
            local.get 3
            i32.add
            local.tee 3
            local.get 6
            i32.add
            i32.const 45
            i32.const 43
            local.get 16
            i32.trunc_sat_f64_s
            local.tee 4
            i32.const 0
            i32.lt_s
            select
            i32.store8
            local.get 2
            local.get 4
            local.get 4
            i32.const 31
            i32.shr_s
            local.tee 5
            i32.xor
            local.get 5
            i32.sub
            local.tee 4
            i32.const 60
            i32.div_u
            local.tee 5
            i32.store offset=16
            local.get 2
            local.get 5
            i32.const -60
            i32.mul
            local.get 4
            i32.add
            i32.store offset=20
            local.get 6
            local.get 3
            i32.const 1
            i32.add
            local.tee 4
            i32.add
            i32.const 63
            local.get 3
            i32.sub
            i32.const 18419
            local.get 2
            i32.const 16
            i32.add
            call $fn_102
            local.get 4
            i32.add
            local.set 3
            br 2 (;@2;)
          end
          local.get 2
          local.get 12
          i32.trunc_sat_f64_s
          i32.store offset=60
          local.get 2
          local.get 5
          i32.store offset=56
          local.get 2
          local.get 6
          i32.store offset=52
          local.get 2
          local.get 4
          i32.store offset=48
          local.get 2
          i32.const 272
          i32.add
          local.get 3
          i32.add
          i32.const 64
          local.get 3
          i32.sub
          i32.const 19099
          local.get 2
          i32.const 48
          i32.add
          call $fn_102
          local.get 3
          i32.add
          local.set 3
          br 1 (;@2;)
        end
        local.get 2
        local.get 5
        i32.store offset=72
        local.get 2
        local.get 6
        i32.store offset=68
        local.get 2
        i32.const 65
        i32.const 80
        local.get 4
        i32.const 12
        i32.lt_s
        select
        i32.store offset=76
        local.get 2
        local.get 4
        i32.const 11
        i32.add
        i32.const 12
        i32.rem_s
        i32.const 1
        i32.add
        i32.store offset=64
        local.get 2
        i32.const 272
        i32.add
        local.get 3
        i32.add
        i32.const 64
        local.get 3
        i32.sub
        i32.const 19792
        local.get 2
        i32.const -64
        i32.sub
        call $fn_102
        local.get 3
        i32.add
        local.set 3
      end
      local.get 0
      local.get 2
      i32.const 272
      i32.add
      local.get 3
      call $fn_361
      local.set 11
    end
    local.get 2
    i32.const 336
    i32.add
    global.set 0
    local.get 11)
  ;; Function 851
  (func $fn_851 (type 49) (param i32 i32) (result f64)
    (local i32 i32 f64)
    loop  ;; label = @1
      local.get 2
      i32.const 7
      i32.ne
      if  ;; label = @2
        local.get 0
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        local.tee 3
        f64.load
        local.tee 4
        i64.reinterpret_f64
        i64.const 9223372036854775807
        i64.and
        i64.const 9218868437227405311
        i64.gt_u
        if  ;; label = @3
          f64.const nan (;=nan;)
          return
        else
          local.get 3
          local.get 4
          f64.trunc
          f64.store
          block  ;; label = @4
            local.get 2
            br_if 0 (;@4;)
            local.get 0
            f64.load
            local.tee 4
            f64.const 0x0p+0 (;=0;)
            f64.ge
            i32.eqz
            local.get 4
            f64.const 0x1.9p+6 (;=100;)
            f64.lt
            i32.eqz
            i32.or
            br_if 0 (;@4;)
            local.get 0
            local.get 4
            f64.const 0x1.dbp+10 (;=1900;)
            f64.add
            f64.store
          end
          local.get 2
          i32.const 1
          i32.add
          local.set 2
          br 2 (;@1;)
        end
        unreachable
      end
    end
    local.get 0
    local.get 1
    call $fn_588)
  ;; Function 852
  ;; Initial table slot: 222
  (func $fn_852 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f64 i64)
    global.get 0
    i32.const 256
    i32.sub
    local.tee 4
    global.set 0
    i64.const 25769803776
    local.set 1
    local.get 0
    local.get 3
    i64.load
    call $fn_40
    local.tee 22
    i64.const -4294967296
    i64.and
    i64.const 25769803776
    i64.ne
    if  ;; label = @1
      i32.const 127
      local.get 22
      i32.wrap_i64
      local.tee 2
      i32.load offset=4
      local.tee 9
      i32.const 2147483647
      i32.and
      local.tee 3
      local.get 3
      i32.const 127
      i32.ge_u
      select
      local.set 5
      local.get 2
      i32.const 16
      i32.add
      local.set 6
      i32.const 0
      local.set 3
      local.get 9
      i32.const 0
      i32.ge_s
      local.set 9
      loop  ;; label = @2
        local.get 3
        local.get 5
        i32.eq
        i32.eqz
        if  ;; label = @3
          local.get 3
          local.get 4
          i32.add
          i32.const 45
          i32.const 120
          block (result i32)  ;; label = @4
            local.get 9
            i32.eqz
            if  ;; label = @5
              local.get 6
              local.get 3
              i32.const 1
              i32.shl
              i32.add
              i32.load16_u
              br 1 (;@4;)
            end
            local.get 3
            local.get 6
            i32.add
            i32.load8_u
          end
          local.tee 2
          i32.const 8722
          i32.eq
          select
          local.get 2
          local.get 2
          i32.const 255
          i32.gt_u
          select
          i32.store8
          local.get 3
          i32.const 1
          i32.add
          local.set 3
          br 1 (;@2;)
        end
      end
      i32.const 0
      local.set 3
      local.get 4
      local.get 5
      i32.add
      i32.const 0
      i32.store8
      local.get 4
      i32.const 0
      i32.store offset=128
      loop  ;; label = @2
        local.get 3
        i32.const 9
        i32.eq
        i32.eqz
        if  ;; label = @3
          local.get 4
          i32.const 208
          i32.add
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          local.get 3
          i32.const 2
          i32.eq
          i32.store
          local.get 3
          i32.const 1
          i32.add
          local.set 3
          br 1 (;@2;)
        end
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 4
                    i32.load8_u
                    local.tee 2
                    i32.const 43
                    i32.sub
                    br_table 0 (;@8;) 1 (;@7;) 0 (;@8;) 1 (;@7;)
                  end
                  local.get 4
                  i32.const 1
                  i32.store offset=128
                  local.get 4
                  local.get 4
                  i32.const 128
                  i32.add
                  local.get 4
                  i32.const 208
                  i32.add
                  i32.const 6
                  i32.const 6
                  call $fn_143
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 2
                  i32.const 45
                  i32.ne
                  br_if 1 (;@6;)
                  local.get 4
                  i32.load offset=208
                  local.tee 2
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 4
                  i32.const 0
                  local.get 2
                  i32.sub
                  i32.store offset=208
                  br 1 (;@6;)
                end
                local.get 4
                local.get 4
                i32.const 128
                i32.add
                local.get 4
                i32.const 208
                i32.add
                i32.const 4
                i32.const 4
                call $fn_143
                i32.eqz
                br_if 1 (;@5;)
              end
              block  ;; label = @6
                local.get 4
                local.get 4
                i32.load offset=128
                local.tee 2
                i32.add
                i32.load8_u
                local.tee 3
                i32.const 45
                i32.ne
                br_if 0 (;@6;)
                local.get 4
                local.get 2
                i32.const 1
                i32.add
                i32.store offset=128
                local.get 4
                local.get 4
                i32.const 128
                i32.add
                local.tee 5
                local.get 4
                i32.const 208
                i32.add
                local.tee 6
                i32.const 4
                i32.or
                i32.const 2
                i32.const 2
                call $fn_143
                i32.eqz
                br_if 1 (;@5;)
                local.get 4
                i32.load offset=212
                local.tee 2
                i32.const 0
                i32.le_s
                br_if 1 (;@5;)
                local.get 4
                local.get 2
                i32.const 1
                i32.sub
                i32.store offset=212
                local.get 4
                local.get 4
                i32.load offset=128
                local.tee 2
                i32.add
                i32.load8_u
                local.tee 3
                i32.const 45
                i32.ne
                br_if 0 (;@6;)
                local.get 4
                local.get 2
                i32.const 1
                i32.add
                i32.store offset=128
                local.get 4
                local.get 5
                local.get 6
                i32.const 8
                i32.or
                i32.const 2
                i32.const 2
                call $fn_143
                i32.eqz
                br_if 1 (;@5;)
                local.get 4
                i32.load offset=216
                i32.const 0
                i32.le_s
                br_if 1 (;@5;)
                local.get 4
                local.get 4
                i32.load offset=128
                local.tee 2
                i32.add
                i32.load8_u
                local.set 3
              end
              i32.const 0
              local.set 5
              block  ;; label = @6
                local.get 3
                i32.const 255
                i32.and
                i32.const 84
                i32.ne
                br_if 0 (;@6;)
                i32.const 1
                local.set 5
                local.get 4
                local.get 2
                i32.const 1
                i32.add
                i32.store offset=128
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 4
                    local.get 4
                    i32.const 128
                    i32.add
                    local.tee 3
                    local.get 4
                    i32.const 208
                    i32.add
                    i32.const 12
                    i32.or
                    i32.const 2
                    i32.const 2
                    call $fn_143
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 4
                    local.get 4
                    i32.load offset=128
                    local.tee 2
                    i32.add
                    i32.load8_u
                    i32.const 58
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 4
                    local.get 2
                    i32.const 1
                    i32.add
                    i32.store offset=128
                    local.get 4
                    local.get 3
                    local.get 4
                    i32.const 224
                    i32.add
                    i32.const 2
                    i32.const 2
                    call $fn_143
                    br_if 1 (;@7;)
                  end
                  local.get 4
                  i32.const 100
                  i32.store offset=220
                  br 3 (;@4;)
                end
                local.get 4
                local.get 4
                i32.load offset=128
                local.tee 2
                i32.add
                i32.load8_u
                local.tee 3
                i32.const 58
                i32.ne
                br_if 0 (;@6;)
                local.get 4
                local.get 2
                i32.const 1
                i32.add
                i32.store offset=128
                local.get 4
                local.get 4
                i32.const 128
                i32.add
                local.tee 2
                local.get 4
                i32.const 228
                i32.add
                i32.const 2
                i32.const 2
                call $fn_143
                i32.eqz
                br_if 1 (;@5;)
                local.get 4
                local.get 2
                local.get 4
                i32.const 232
                i32.add
                call $fn_845
                local.get 4
                local.get 4
                i32.load offset=128
                i32.add
                i32.load8_u
                local.set 3
              end
              local.get 3
              i32.const 255
              i32.and
              i32.eqz
              br_if 1 (;@4;)
              local.get 4
              local.get 4
              i32.const 128
              i32.add
              local.get 4
              i32.const 240
              i32.add
              i32.const 1
              call $fn_587
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              local.get 4
              i32.load offset=128
              i32.add
              i32.load8_u
              br_if 0 (;@5;)
              i32.const 0
              local.set 5
              br 1 (;@4;)
            end
            local.get 4
            i32.const 0
            i32.store offset=248
            local.get 4
            i32.const 1
            i32.store offset=216
            local.get 4
            i64.const 4294969297
            i64.store offset=208
            i32.const 3
            local.set 3
            loop  ;; label = @5
              local.get 3
              i32.const 9
              i32.eq
              i32.eqz
              if  ;; label = @6
                local.get 4
                i32.const 208
                i32.add
                local.get 3
                i32.const 2
                i32.shl
                i32.add
                i32.const 0
                i32.store
                local.get 3
                i32.const 1
                i32.add
                local.set 3
                br 1 (;@5;)
              end
            end
            local.get 4
            i32.const 232
            i32.add
            local.set 15
            local.get 4
            i32.const 228
            i32.add
            local.set 16
            local.get 4
            i32.const 224
            i32.add
            local.set 17
            local.get 4
            i32.const 240
            i32.add
            local.set 14
            i32.const 1
            local.set 5
            i32.const 0
            local.set 6
            i32.const 0
            local.set 9
            loop  ;; label = @5
              local.get 4
              i32.load offset=220
              local.set 2
              local.get 4
              i32.load offset=240
              local.set 8
              block  ;; label = @6
                loop  ;; label = @7
                  local.get 4
                  i32.load offset=248
                  local.set 3
                  block  ;; label = @8
                    loop  ;; label = @9
                      local.get 3
                      local.get 4
                      i32.add
                      i32.load8_u
                      local.tee 13
                      i32.const 32
                      i32.ne
                      if  ;; label = @10
                        block  ;; label = @11
                          local.get 13
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 4
                          local.get 3
                          i32.store offset=248
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 13
                              i32.const 43
                              i32.sub
                              br_table 0 (;@13;) 1 (;@12;) 0 (;@13;) 1 (;@12;)
                            end
                            local.get 4
                            local.get 8
                            i32.store offset=240
                            local.get 4
                            local.get 2
                            i32.store offset=220
                            local.get 4
                            local.get 9
                            if (result i32)  ;; label = @13
                              local.get 4
                              local.get 4
                              i32.const 248
                              i32.add
                              local.get 14
                              i32.const 0
                              call $fn_587
                              if  ;; label = @14
                                i32.const 0
                                local.set 5
                                i32.const 1
                                local.set 9
                                br 8 (;@6;)
                              end
                              local.get 4
                              i32.load offset=248
                            else
                              local.get 3
                            end
                            i32.const 1
                            i32.add
                            i32.store offset=248
                            local.get 4
                            local.get 4
                            i32.const 248
                            i32.add
                            local.get 4
                            i32.const 252
                            i32.add
                            i32.const 1
                            i32.const 0
                            call $fn_143
                            i32.eqz
                            br_if 6 (;@6;)
                            local.get 4
                            i32.load offset=252
                            local.set 3
                            local.get 13
                            i32.const 45
                            i32.eq
                            if  ;; label = @13
                              local.get 3
                              i32.eqz
                              br_if 10 (;@3;)
                              local.get 4
                              i32.const 0
                              local.get 3
                              i32.sub
                              local.tee 3
                              i32.store offset=252
                            end
                            local.get 4
                            local.get 3
                            i32.store offset=208
                            i32.const 1
                            local.set 6
                            br 6 (;@6;)
                          end
                          local.get 4
                          local.get 4
                          i32.const 248
                          i32.add
                          local.tee 7
                          local.get 4
                          i32.const 252
                          i32.add
                          i32.const 1
                          i32.const 0
                          call $fn_143
                          if  ;; label = @12
                            local.get 4
                            local.get 8
                            i32.store offset=240
                            local.get 4
                            local.get 2
                            i32.store offset=220
                            local.get 4
                            local.get 4
                            i32.load offset=248
                            local.tee 8
                            i32.add
                            i32.load8_u
                            i32.const 58
                            i32.eq
                            if  ;; label = @13
                              local.get 4
                              local.get 4
                              i32.load offset=252
                              i32.store offset=220
                              local.get 4
                              local.get 8
                              i32.const 1
                              i32.add
                              i32.store offset=248
                              local.get 4
                              local.get 7
                              local.get 17
                              i32.const 1
                              i32.const 2
                              call $fn_143
                              i32.eqz
                              br_if 10 (;@3;)
                              local.get 4
                              local.get 4
                              i32.load offset=248
                              local.tee 2
                              i32.add
                              i32.load8_u
                              local.tee 3
                              i32.const 58
                              i32.eq
                              if  ;; label = @14
                                local.get 4
                                local.get 2
                                i32.const 1
                                i32.add
                                i32.store offset=248
                                local.get 4
                                local.get 7
                                local.get 16
                                i32.const 1
                                i32.const 2
                                call $fn_143
                                i32.eqz
                                br_if 11 (;@3;)
                                local.get 4
                                local.get 7
                                local.get 15
                                call $fn_845
                                local.get 4
                                local.get 4
                                i32.load offset=248
                                i32.add
                                i32.load8_u
                                local.set 3
                              end
                              i32.const 1
                              local.set 9
                              block  ;; label = @14
                                local.get 3
                                i32.const 255
                                i32.and
                                i32.const 43
                                i32.sub
                                br_table 0 (;@14;) 8 (;@6;) 0 (;@14;) 8 (;@6;)
                              end
                              i32.const 0
                              local.get 5
                              local.get 4
                              local.get 4
                              i32.const 248
                              i32.add
                              local.get 14
                              i32.const 0
                              call $fn_587
                              select
                              local.set 5
                              br 7 (;@6;)
                            end
                            local.get 4
                            i32.load offset=252
                            local.set 2
                            local.get 8
                            local.get 3
                            i32.sub
                            i32.const 3
                            i32.lt_s
                            local.get 6
                            i32.or
                            i32.eqz
                            if  ;; label = @13
                              local.get 4
                              local.get 2
                              i32.store offset=208
                              i32.const 1
                              local.set 6
                              br 7 (;@6;)
                            end
                            local.get 2
                            i32.const 1
                            i32.sub
                            i32.const 31
                            i32.lt_u
                            local.get 6
                            i32.or
                            i32.eqz
                            if  ;; label = @13
                              local.get 4
                              i32.const 1900
                              i32.const 0
                              local.get 2
                              i32.const 100
                              i32.lt_s
                              select
                              local.get 2
                              i32.add
                              i32.const 100
                              i32.const 0
                              local.get 2
                              i32.const 50
                              i32.lt_s
                              select
                              i32.add
                              i32.store offset=208
                              i32.const 1
                              local.set 6
                              br 7 (;@6;)
                            end
                            local.get 10
                            i32.const 3
                            i32.eq
                            br_if 9 (;@3;)
                            local.get 4
                            i32.const 128
                            i32.add
                            local.get 10
                            i32.const 2
                            i32.shl
                            i32.add
                            local.get 2
                            i32.store
                            local.get 10
                            i32.const 1
                            i32.add
                            local.set 10
                            br 6 (;@6;)
                          end
                          local.get 4
                          local.get 4
                          i32.load offset=248
                          local.tee 18
                          i32.add
                          local.set 19
                          i32.const 0
                          local.set 7
                          loop  ;; label = @12
                            block  ;; label = @13
                              local.get 7
                              i32.const 12
                              i32.ne
                              if  ;; label = @14
                                local.get 7
                                i32.const 3
                                i32.mul
                                i32.const 29168
                                i32.add
                                local.set 20
                                i32.const 0
                                local.set 3
                                loop  ;; label = @15
                                  local.get 3
                                  local.get 19
                                  i32.add
                                  i32.load8_u
                                  local.tee 11
                                  i32.const 32
                                  i32.sub
                                  local.get 11
                                  local.get 11
                                  i32.const 97
                                  i32.sub
                                  i32.const 255
                                  i32.and
                                  i32.const 26
                                  i32.lt_u
                                  select
                                  i32.const 255
                                  i32.and
                                  local.get 3
                                  local.get 20
                                  i32.add
                                  i32.load8_u
                                  local.tee 11
                                  i32.const 32
                                  i32.sub
                                  local.get 11
                                  local.get 11
                                  i32.const 97
                                  i32.sub
                                  i32.const 255
                                  i32.and
                                  i32.const 26
                                  i32.lt_u
                                  select
                                  i32.const 255
                                  i32.and
                                  i32.ne
                                  br_if 2 (;@13;)
                                  local.get 3
                                  i32.const 2
                                  i32.eq
                                  local.get 3
                                  i32.const 1
                                  i32.add
                                  local.set 3
                                  i32.eqz
                                  br_if 0 (;@15;)
                                end
                                local.get 4
                                local.get 8
                                i32.store offset=240
                                local.get 4
                                local.get 2
                                i32.store offset=220
                                i32.const 1
                                local.set 12
                                local.get 4
                                local.get 7
                                i32.const 1
                                i32.add
                                i32.store offset=212
                                local.get 4
                                local.get 18
                                i32.const 3
                                i32.add
                                i32.store offset=248
                                local.get 4
                                local.get 4
                                i32.const 248
                                i32.add
                                i32.const 23269
                                call $fn_844
                                br 8 (;@6;)
                              end
                              local.get 9
                              i32.eqz
                              br_if 5 (;@8;)
                              local.get 4
                              local.get 4
                              i32.const 248
                              i32.add
                              i32.const 19811
                              call $fn_586
                              if  ;; label = @14
                                local.get 2
                                i32.const 12
                                i32.add
                                local.get 2
                                local.get 2
                                i32.const 12
                                i32.lt_s
                                select
                                local.set 2
                                i32.const 1
                                local.set 9
                                br 7 (;@7;)
                              end
                              local.get 4
                              local.get 4
                              i32.const 248
                              i32.add
                              i32.const 19814
                              call $fn_586
                              i32.eqz
                              br_if 5 (;@8;)
                              local.get 2
                              i32.const 0
                              local.get 2
                              i32.const 12
                              i32.ne
                              select
                              local.set 2
                              i32.const 1
                              local.set 9
                              br 6 (;@7;)
                            end
                            local.get 7
                            i32.const 1
                            i32.add
                            local.set 7
                            br 0 (;@12;)
                          end
                          unreachable
                        end
                      else
                        local.get 3
                        i32.const 1
                        i32.add
                        local.set 3
                        br 1 (;@9;)
                      end
                    end
                    local.get 4
                    local.get 8
                    i32.store offset=240
                    local.get 4
                    local.get 2
                    i32.store offset=220
                    local.get 6
                    local.get 12
                    i32.add
                    local.get 10
                    i32.add
                    i32.const 3
                    i32.gt_s
                    br_if 5 (;@3;)
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 10
                              br_table 0 (;@13;) 1 (;@12;) 2 (;@11;) 3 (;@10;) 10 (;@3;)
                            end
                            local.get 6
                            br_if 3 (;@9;)
                            br 9 (;@3;)
                          end
                          local.get 4
                          i32.load offset=128
                          local.set 2
                          local.get 12
                          if  ;; label = @12
                            local.get 4
                            local.get 2
                            i32.store offset=216
                            br 3 (;@9;)
                          end
                          local.get 4
                          local.get 2
                          i32.store offset=212
                          br 2 (;@9;)
                        end
                        local.get 6
                        if  ;; label = @11
                          local.get 4
                          local.get 4
                          i64.load offset=128 align=4
                          i64.store offset=212 align=4
                          br 2 (;@9;)
                        end
                        local.get 12
                        if  ;; label = @11
                          local.get 4
                          local.get 4
                          i32.load offset=128
                          i32.store offset=216
                          local.get 4
                          i32.const 1900
                          i32.const 0
                          local.get 4
                          i32.load offset=132
                          local.tee 2
                          i32.const 100
                          i32.lt_s
                          select
                          local.get 2
                          i32.add
                          i32.const 100
                          i32.const 0
                          local.get 2
                          i32.const 50
                          i32.lt_s
                          select
                          i32.add
                          i32.store offset=208
                          br 2 (;@9;)
                        end
                        local.get 4
                        local.get 4
                        i64.load offset=128 align=4
                        i64.store offset=212 align=4
                        br 1 (;@9;)
                      end
                      local.get 4
                      local.get 4
                      i64.load offset=128 align=4
                      i64.store offset=212 align=4
                      local.get 4
                      i32.const 1900
                      i32.const 0
                      local.get 4
                      i32.load offset=136
                      local.tee 2
                      i32.const 100
                      i32.lt_s
                      select
                      local.get 2
                      i32.add
                      i32.const 100
                      i32.const 0
                      local.get 2
                      i32.const 50
                      i32.lt_s
                      select
                      i32.add
                      i32.store offset=208
                    end
                    local.get 4
                    i32.load offset=212
                    local.tee 2
                    i32.const 0
                    i32.le_s
                    br_if 5 (;@3;)
                    local.get 4
                    i32.load offset=216
                    i32.const 0
                    i32.le_s
                    br_if 5 (;@3;)
                    local.get 4
                    local.get 2
                    i32.const 1
                    i32.sub
                    i32.store offset=212
                    br 4 (;@4;)
                  end
                  i32.const 0
                  local.set 3
                  block  ;; label = @8
                    loop  ;; label = @9
                      local.get 3
                      i32.const 18
                      i32.eq
                      br_if 1 (;@8;)
                      local.get 3
                      i32.const 3
                      i32.shl
                      local.set 7
                      local.get 3
                      i32.const 1
                      i32.add
                      local.set 3
                      local.get 4
                      local.get 4
                      i32.const 248
                      i32.add
                      local.get 7
                      i32.const 31168
                      i32.add
                      local.tee 7
                      call $fn_586
                      i32.eqz
                      br_if 0 (;@9;)
                    end
                    local.get 7
                    i32.load16_s offset=6
                    local.set 8
                    i32.const 0
                    local.set 5
                    br 1 (;@7;)
                  end
                end
                local.get 4
                local.get 8
                i32.store offset=240
                local.get 4
                local.get 2
                i32.store offset=220
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 13
                    i32.const 40
                    i32.sub
                    br_table 0 (;@8;) 5 (;@3;) 1 (;@7;)
                  end
                  i32.const 0
                  local.set 2
                  local.get 4
                  i32.load offset=248
                  local.set 3
                  block  ;; label = @8
                    loop  ;; label = @9
                      local.get 3
                      local.get 4
                      i32.add
                      i32.load8_u
                      local.tee 8
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 3
                      i32.const 1
                      i32.add
                      local.set 3
                      local.get 2
                      local.get 8
                      i32.const 40
                      i32.eq
                      i32.add
                      local.get 8
                      i32.const 41
                      i32.eq
                      i32.sub
                      local.tee 2
                      br_if 0 (;@9;)
                    end
                    local.get 4
                    local.get 3
                    i32.store offset=248
                    br 2 (;@6;)
                  end
                  local.get 4
                  local.get 3
                  i32.store offset=248
                  local.get 2
                  i32.const 0
                  i32.le_s
                  br_if 1 (;@6;)
                  br 4 (;@3;)
                end
                local.get 6
                local.get 12
                i32.add
                local.get 9
                i32.add
                i32.const 0
                local.get 10
                i32.sub
                i32.ne
                br_if 3 (;@3;)
                local.get 4
                local.get 4
                i32.const 248
                i32.add
                i32.const 23279
                call $fn_844
              end
              local.get 4
              i32.load offset=248
              local.set 2
              loop  ;; label = @6
                local.get 2
                local.tee 3
                i32.const 1
                i32.add
                local.set 2
                local.get 3
                local.get 4
                i32.add
                i32.load8_u
                i32.const 252
                i32.and
                i32.const 44
                i32.eq
                br_if 0 (;@6;)
              end
              local.get 4
              local.get 3
              i32.store offset=248
              br 0 (;@5;)
            end
            unreachable
          end
          i32.const 1
          local.set 3
          i32.const 1
          local.set 2
          loop  ;; label = @4
            local.get 3
            i32.const 6
            i32.eq
            i32.eqz
            if  ;; label = @5
              local.get 2
              i32.const 0
              local.get 3
              i32.const 2
              i32.shl
              local.tee 2
              local.get 4
              i32.const 208
              i32.add
              i32.add
              i32.load
              local.get 2
              i32.load offset=31136
              i32.le_s
              select
              local.set 2
              local.get 3
              i32.const 1
              i32.add
              local.set 3
              br 1 (;@4;)
            end
          end
          block  ;; label = @4
            local.get 4
            i32.load offset=220
            i32.const 24
            i32.eq
            if  ;; label = @5
              i64.const -42949672960
              local.set 1
              local.get 4
              i32.load offset=232
              local.get 4
              i32.load offset=228
              local.get 4
              i32.load offset=224
              i32.or
              i32.or
              br_if 3 (;@2;)
              local.get 2
              br_if 1 (;@4;)
              br 3 (;@2;)
            end
            local.get 2
            i32.eqz
            br_if 1 (;@3;)
          end
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 3
            i32.const 7
            i32.eq
            i32.eqz
            if  ;; label = @5
              local.get 4
              i32.const 128
              i32.add
              local.get 3
              i32.const 3
              i32.shl
              i32.add
              local.get 4
              i32.const 208
              i32.add
              local.get 3
              i32.const 2
              i32.shl
              i32.add
              i32.load
              f64.convert_i32_s
              f64.store
              local.get 3
              i32.const 1
              i32.add
              local.set 3
              br 1 (;@4;)
            end
          end
          block  ;; label = @4
            local.get 4
            i32.const 128
            i32.add
            local.get 5
            call $fn_588
            local.get 4
            i32.load offset=240
            i32.const 60000
            i32.mul
            f64.convert_i32_s
            f64.sub
            local.tee 21
            f64.const -0x1p+31 (;=-2.14748e+09;)
            f64.ge
            local.get 21
            f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
            f64.le
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 21
              i64.reinterpret_f64
              local.set 1
              br 1 (;@4;)
            end
            local.get 21
            i64.reinterpret_f64
            local.tee 1
            local.get 21
            i32.trunc_sat_f64_s
            local.tee 2
            f64.convert_i32_s
            i64.reinterpret_f64
            i64.ne
            br_if 0 (;@4;)
            local.get 2
            i64.extend_i32_u
            local.set 1
            br 2 (;@2;)
          end
          i64.const -42949672960
          local.get 1
          i64.const 9221120279990763520
          i64.sub
          local.get 21
          i64.reinterpret_f64
          i64.const 9223372036854775807
          i64.and
          i64.const 9218868437227405312
          i64.gt_u
          select
          local.set 1
          br 1 (;@2;)
        end
        i64.const -42949672960
        local.set 1
      end
      local.get 0
      local.get 22
      call $fn_19
    end
    local.get 4
    i32.const 256
    i32.add
    global.set 0
    local.get 1)
  ;; Function 853
  (func $fn_853 (type 102) (result i64)
    (local i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    call $via_QTS_NewContext_658
    local.get 0
    i64.load
    local.set 2
    local.get 0
    i32.load offset=8
    local.get 0
    i32.const 16
    i32.add
    global.set 0
    i32.const 1000
    i32.div_s
    i64.extend_i32_s
    local.get 2
    i64.const 1000
    i64.mul
    i64.add)
  ;; Function 854
  ;; Direct call path from QTS_Eval
  (func $via_QTS_Eval_854 (type 4) (param i32) (result i32)
    (local i32)
    i32.const 1
    local.set 1
    local.get 0
    call $via_QTS_Eval_591
    if (result i32)  ;; label = @1
      i32.const 1
    else
      local.get 0
      i32.const 44032
      i32.const 44752
      i32.const 22
      call $via_QTS_Eval_439
    end)
  ;; Function 855
  (func $fn_855 (type 10) (param i32 i64)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.wrap_i64
    local.tee 4
    i32.load offset=20
    local.tee 2
    i32.const 48
    i32.add
    local.set 5
    local.get 2
    local.get 2
    i32.load offset=24
    i32.const -1
    i32.xor
    i32.const 2
    i32.shl
    i32.const -204
    i32.or
    i32.add
    i32.load
    local.set 2
    block  ;; label = @1
      block  ;; label = @2
        loop  ;; label = @3
          local.get 2
          i32.eqz
          br_if 1 (;@2;)
          local.get 5
          local.get 2
          i32.const 3
          i32.shl
          i32.add
          local.tee 6
          i32.const 8
          i32.sub
          local.set 2
          local.get 6
          i32.const 4
          i32.sub
          i32.load
          i32.const 50
          i32.ne
          if  ;; label = @4
            local.get 2
            i32.load
            i32.const 67108863
            i32.and
            local.set 2
            br 1 (;@3;)
          end
        end
        local.get 3
        local.get 2
        i32.store offset=12
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 4
        local.get 3
        i32.const 12
        i32.add
        local.get 2
        i32.load
        i32.const 26
        i32.shr_u
        i32.const 60
        i32.and
        call $fn_414
        br_if 1 (;@1;)
      end
      local.get 4
      local.get 4
      i32.load16_u offset=4
      i32.const 65279
      i32.and
      i32.store16 offset=4
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 856
  (func $fn_856 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i64 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.load
    local.set 5
    i64.const 12884901888
    local.set 11
    i64.const 12884901888
    local.set 10
    block  ;; label = @1
      local.get 1
      if  ;; label = @2
        i32.const -1
        local.set 3
        local.get 5
        call $fn_66
        local.tee 10
        i64.const 25769803776
        i64.eq
        br_if 1 (;@1;)
        local.get 0
        local.get 10
        i32.const 0
        call $fn_226
        local.get 5
        local.get 10
        call $fn_19
        br_if 1 (;@1;)
        local.get 5
        call $fn_66
        local.tee 11
        i64.const 25769803776
        i64.eq
        br_if 1 (;@1;)
        local.get 5
        local.get 10
        i32.const 116
        local.get 11
        i32.const 16384
        call $fn_30
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
      end
      local.get 0
      i32.const 8
      i32.add
      local.set 6
      i32.const 0
      local.set 3
      block  ;; label = @2
        block  ;; label = @3
          loop  ;; label = @4
            local.get 6
            i32.load
            i32.const -126
            i32.eq
            if  ;; label = @5
              local.get 0
              i32.load offset=12
              local.get 4
              local.get 6
              i64.load offset=16
              i64.store offset=24
              local.get 4
              local.get 6
              i64.load offset=8
              i64.store offset=16
              local.get 4
              local.get 6
              i64.load
              i64.store offset=8
              i32.const 1
              i32.add
              local.set 7
              local.get 0
              i64.load offset=16
              local.set 9
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 1
                    if  ;; label = @9
                      local.get 9
                      i64.const -38654705664
                      i64.ge_u
                      if  ;; label = @10
                        local.get 9
                        i32.wrap_i64
                        local.tee 8
                        local.get 8
                        i32.load
                        i32.const 1
                        i32.add
                        i32.store
                      end
                      local.get 5
                      local.get 11
                      local.get 3
                      local.get 9
                      i32.const 16388
                      call $fn_196
                      i32.const 0
                      i32.lt_s
                      br_if 2 (;@7;)
                      local.get 5
                      local.get 10
                      local.get 3
                      block (result i64)  ;; label = @10
                        local.get 0
                        i32.const 96
                        i32.const 0
                        local.get 7
                        local.get 4
                        i32.const 8
                        i32.add
                        local.get 4
                        i32.const 4
                        i32.add
                        call $fn_464
                        i32.eqz
                        if  ;; label = @11
                          local.get 4
                          i64.load offset=16
                          br 1 (;@10;)
                        end
                        local.get 4
                        i64.const 12884901888
                        i64.store offset=16
                        i64.const 12884901888
                      end
                      i32.const 16388
                      call $fn_196
                      i32.const 0
                      i32.lt_s
                      br_if 2 (;@7;)
                      local.get 0
                      i32.load offset=24
                      i32.const 96
                      i32.ne
                      br_if 1 (;@8;)
                      local.get 5
                      local.get 11
                      call $fn_855
                      local.get 5
                      local.get 10
                      call $fn_855
                      local.get 2
                      local.get 3
                      i32.const 1
                      i32.add
                      i32.store
                      br 7 (;@2;)
                    end
                    local.get 5
                    local.get 9
                    call $fn_19
                    local.get 0
                    i64.const 12884901888
                    i64.store offset=16
                    local.get 0
                    i32.const 96
                    i32.const 1
                    local.get 7
                    local.get 4
                    i32.const 8
                    i32.add
                    local.get 4
                    i32.const 4
                    i32.add
                    call $fn_464
                    br_if 1 (;@7;)
                    block  ;; label = @9
                      local.get 4
                      i64.load offset=16
                      local.tee 9
                      i32.wrap_i64
                      i32.load offset=4
                      i32.const 2147483647
                      i32.and
                      i32.const 1
                      local.get 3
                      select
                      if  ;; label = @10
                        local.get 0
                        local.get 9
                        i32.const 1
                        call $fn_226
                        local.get 0
                        i32.load
                        local.get 9
                        call $fn_19
                        br_if 3 (;@7;)
                        local.get 3
                        i32.eqz
                        if  ;; label = @11
                          local.get 0
                          i32.load offset=24
                          i32.const 96
                          i32.eq
                          br_if 9 (;@2;)
                          local.get 0
                          i32.load offset=52
                          i32.const 62
                          call $fn_20
                          local.get 0
                          i32.const 96
                          call $fn_29
                        end
                        local.get 3
                        i32.const 1
                        i32.add
                        local.set 3
                        br 1 (;@9;)
                      end
                      local.get 0
                      i32.load
                      local.get 9
                      call $fn_19
                    end
                    local.get 0
                    i32.load offset=24
                    i32.const 96
                    i32.eq
                    br_if 5 (;@3;)
                  end
                  local.get 0
                  call $fn_23
                  br_if 0 (;@7;)
                  local.get 0
                  call $fn_166
                  br_if 0 (;@7;)
                  local.get 6
                  i32.load
                  i32.const 125
                  i32.ne
                  if  ;; label = @8
                    local.get 0
                    i32.const 11569
                    i32.const 0
                    call $via_QTS_Dump_27
                    br 1 (;@7;)
                  end
                  local.get 0
                  local.get 6
                  call $via_QTS_Dump_269
                  local.get 0
                  i32.const 0
                  i32.store offset=32
                  local.get 0
                  local.get 0
                  i32.load offset=44
                  call $fn_465
                  i32.eqz
                  br_if 1 (;@6;)
                end
                i32.const -1
                local.set 3
                br 5 (;@1;)
              end
              local.get 3
              i32.const 1
              i32.add
              local.set 3
              br 1 (;@4;)
            end
          end
          local.get 0
          i32.const -126
          call $fn_43
          local.set 3
          br 2 (;@1;)
        end
        local.get 0
        i32.load offset=52
        i32.const 36
        call $fn_20
        local.get 0
        i32.load offset=52
        i32.const 256
        i32.add
        local.get 3
        i32.const 1
        i32.sub
        i32.const 65535
        i32.and
        call $via_QTS_bjson_encode_26
      end
      local.get 0
      call $fn_23
      local.set 3
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0
    local.get 3)
  ;; Function 857
  (func $fn_857 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    loop  ;; label = @1
      block  ;; label = @2
        local.get 0
        if (result i32)  ;; label = @3
          local.get 0
          i32.load8_u offset=106
          i32.const 1
          i32.and
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=204
          local.get 1
          i32.const 3
          i32.shl
          i32.add
          i32.const 4
          i32.add
          local.set 1
          loop  ;; label = @4
            local.get 1
            i32.load
            local.tee 1
            i32.const 0
            i32.lt_s
            br_if 2 (;@2;)
            local.get 0
            i32.load offset=112
            local.get 1
            i32.const 20
            i32.mul
            i32.add
            local.tee 3
            i32.const 8
            i32.add
            local.set 1
            local.get 3
            i32.load
            i32.const 88
            i32.ne
            br_if 0 (;@4;)
          end
          i32.const 1
        else
          i32.const 0
        end
        return
      end
      local.get 0
      i32.load offset=12
      local.set 1
      local.get 0
      i32.load offset=4
      local.set 0
      br 0 (;@1;)
    end
    unreachable)
  ;; Function 858
  (func $fn_858 (type 0) (param i32 i32)
    (local i32)
    local.get 0
    i32.load offset=52
    i32.const 38
    call $fn_20
    local.get 0
    i32.load offset=52
    i32.const 256
    i32.add
    i32.const 0
    call $via_QTS_bjson_encode_26
    local.get 0
    i32.load offset=52
    i32.const 1
    call $fn_20
    local.get 0
    i32.load offset=52
    i32.const 256
    i32.add
    i32.const 0
    call $via_QTS_bjson_encode_31
    local.get 0
    local.get 0
    call $fn_58
    local.tee 2
    call $fn_36
    local.get 0
    i32.load offset=52
    i32.const 126
    call $fn_20
    local.get 0
    i32.load offset=52
    i32.const 256
    i32.add
    local.get 1
    i32.const 2
    i32.add
    i32.const 255
    i32.and
    call $fn_21
    local.get 0
    i32.const 105
    i32.const -1
    call $fn_35
    local.set 1
    local.get 0
    i32.load offset=52
    i32.const 78
    call $fn_20
    local.get 0
    i32.load offset=52
    i32.const 141
    call $fn_20
    local.get 0
    i32.const 106
    local.get 2
    call $fn_35
    drop
    local.get 0
    local.get 1
    call $fn_36
    local.get 0
    i32.load offset=52
    i32.const 14
    call $fn_20
    local.get 0
    i32.load offset=52
    i32.const 14
    call $fn_20)
  ;; Function 859
  (func $fn_859 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 1
    local.get 0
    local.get 0
    local.get 1
    i32.gt_u
    local.tee 2
    select
    i32.const 10
    local.get 0
    local.get 1
    i32.sub
    local.get 1
    local.get 0
    i32.sub
    local.get 2
    select
    call $fn_238
    i32.const 0
    i32.ne)
  ;; Function 860
  ;; Direct call path from QTS_RuntimeDumpMemoryUsage
  ;; Direct callers in the API: QTS_RuntimeDumpMemoryUsage
  (func $via_QTS_RuntimeDumpMemoryUsage_860 (type 0) (param i32 i32)
    (local i32)
    i32.const 10
    local.set 1
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    i32.const 10
    i32.store8 offset=15
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=16
        local.tee 2
        if (result i32)  ;; label = @3
          local.get 2
        else
          local.get 0
          call $fn_466
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=16
        end
        local.get 0
        i32.load offset=20
        local.tee 2
        i32.eq
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=80
        i32.const 10
        i32.eq
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        i32.const 1
        i32.add
        i32.store offset=20
        local.get 2
        i32.const 10
        i32.store8
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      i32.const 15
      i32.add
      i32.const 1
      local.get 0
      i32.load offset=36
      call_indirect (type 1)
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.load8_u offset=15
      drop
    end
    local.get 1
    i32.const 16
    i32.add
    global.set 0)

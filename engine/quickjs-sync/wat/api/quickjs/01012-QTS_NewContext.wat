  ;; Function 1012
  ;; Exports: N = QTS_NewContext
  (func $QTS_NewContext (type 3) (param $runtime i32) (param $intrinsics i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 5
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get $runtime
        i32.const 16
        i32.add
        local.tee 4
        i32.const 256
        local.get $runtime
        i32.load
        call_indirect (type 3)
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const 5
        i32.add
        i32.const 0
        i32.const 251
        memory.fill
        local.get 2
        i32.const 5
        i32.store8 offset=4
        local.get 2
        i32.const 1
        i32.store
        local.get $runtime
        i32.load offset=80
        local.tee 6
        local.get 2
        i32.const 8
        i32.add
        local.tee 7
        i32.store offset=4
        local.get 2
        local.get $runtime
        i32.const 80
        i32.add
        i32.store offset=12
        local.get 2
        local.get 6
        i32.store offset=8
        local.get $runtime
        local.get 7
        i32.store offset=80
        local.get 2
        local.get 4
        local.get $runtime
        i32.load offset=64
        i32.const 3
        i32.shl
        local.get $runtime
        i32.load
        call_indirect (type 3)
        local.tee 6
        i32.store offset=56
        local.get 6
        i32.eqz
        if  ;; label = @3
          local.get 4
          local.get 2
          local.get $runtime
          i32.load offset=4
          call_indirect (type 0)
          br 1 (;@2;)
        end
        local.get 2
        local.get $runtime
        i32.store offset=16
        local.get $runtime
        i32.load offset=72
        local.tee 4
        local.get 2
        i32.const 20
        i32.add
        local.tee 7
        i32.store offset=4
        local.get 2
        local.get $runtime
        i32.const 72
        i32.add
        i32.store offset=24
        local.get 2
        local.get 4
        i32.store offset=20
        local.get $runtime
        local.get 7
        i32.store offset=72
        local.get $runtime
        i32.load offset=64
        local.tee $runtime
        i32.const 0
        local.get $runtime
        i32.const 0
        i32.gt_s
        select
        local.set $runtime
        loop  ;; label = @3
          local.get $runtime
          local.get 3
          i32.ne
          if  ;; label = @4
            local.get 6
            local.get 3
            i32.const 3
            i32.shl
            i32.add
            i64.const 8589934592
            i64.store
            local.get 3
            i32.const 1
            i32.add
            local.set 3
            br 1 (;@3;)
          end
        end
        local.get 2
        i64.const 8589934592
        i64.store offset=168
        local.get 2
        i64.const 8589934592
        i64.store offset=80
        local.get 2
        i64.const 8589934592
        i64.store offset=96
        local.get 2
        i64.const 8589934592
        i64.store offset=88
        local.get 2
        local.get 2
        i32.const 236
        i32.add
        local.tee $runtime
        i32.store offset=240
        local.get 2
        local.get $runtime
        i32.store offset=236
        local.get 2
        i64.const 8589934592
        i32.const 1
        i32.const 12
        call $via_QTS_NewContext_242
        local.set 8
        local.get 2
        i32.load offset=56
        local.get 8
        i64.store offset=8
        block  ;; label = @3
          local.get 8
          i64.const 25769803776
          i64.eq
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i32.const 13
          i32.const 24671
          i32.const 0
          i32.const 0
          i32.const 0
          local.get 8
          i64.const -4294967296
          i64.ge_u
          if (result i64)  ;; label = @4
            local.get 8
            i32.wrap_i64
            local.tee $runtime
            local.get $runtime
            i32.load16_u offset=4
            i32.const 8192
            i32.or
            i32.store16 offset=4
            local.get 2
            i32.load offset=56
            i64.load offset=8
          else
            local.get 8
          end
          i32.const 13
          call $via_QTS_NewContext_402
          local.tee 8
          i64.store offset=64
          local.get 8
          i64.const 25769803776
          i64.eq
          br_if 0 (;@3;)
          local.get 8
          i64.const -38654705664
          i64.ge_u
          if  ;; label = @4
            local.get 8
            i32.wrap_i64
            local.tee $runtime
            local.get $runtime
            i32.load
            i32.const 1
            i32.add
            i32.store
          end
          local.get 2
          i32.load offset=56
          local.tee $runtime
          local.get 8
          i64.store offset=104
          local.get 2
          local.get 2
          local.get $runtime
          i64.load offset=8
          i32.const 49
          i32.const 64
          call $via_QTS_NewContext_242
          local.tee 8
          i64.store offset=208
          local.get 8
          i64.const 25769803776
          i64.eq
          br_if 0 (;@3;)
          local.get 2
          i64.const 8589934592
          i32.const 1
          i32.const 4
          call $via_QTS_NewContext_242
          local.set 8
          local.get 2
          i32.load offset=208
          local.get 8
          i64.store offset=32
          local.get 2
          local.get 2
          i64.const 8589934592
          i32.const 1
          i32.const 16
          call $via_QTS_NewContext_242
          local.tee 8
          i64.store offset=216
          local.get 8
          i64.const 25769803776
          i64.eq
          br_if 0 (;@3;)
          local.get 2
          i32.const 3
          i32.const 8997
          i32.const 14
          i32.const 1
          i32.const 5
          i32.const -1
          i64.const 12884901888
          i32.const 32128
          i32.const 1
          i32.const 32144
          i32.const 3
          i32.const 0
          call $via_QTS_NewContext_70
          local.tee 8
          i64.const 25769803776
          i64.eq
          br_if 0 (;@3;)
          local.get 2
          i32.const 104
          i32.add
          local.set $runtime
          i32.const 0
          local.set 3
          block  ;; label = @4
            loop  ;; label = @5
              local.get 3
              i32.const 8
              i32.ne
              if  ;; label = @6
                local.get 2
                i32.const -1
                local.get 2
                i32.load offset=16
                local.get 5
                local.get 3
                i32.const 216
                i32.or
                call $fn_133
                i32.const 14
                i32.const 2
                i32.const 1
                local.get 3
                i32.const 7
                i32.eq
                select
                i32.const 5
                local.get 3
                local.get 8
                i32.const 0
                i32.const 0
                local.get 3
                i32.const 5
                i32.shl
                i32.const 32192
                i32.add
                i32.const 2
                i32.const 0
                call $via_QTS_NewContext_70
                local.tee 9
                i64.const 25769803776
                i64.eq
                br_if 2 (;@4;)
                local.get $runtime
                local.get 3
                i32.const 3
                i32.shl
                i32.add
                local.tee 4
                local.get 2
                local.get 9
                i32.const 63
                local.get 9
                i32.const 0
                call $fn_24
                i64.store
                local.get 2
                local.get 9
                call $fn_19
                local.get 4
                i64.load32_u offset=4
                i64.const 32
                i64.shl
                i64.const 25769803776
                i64.eq
                br_if 2 (;@4;)
                local.get 3
                i32.const 1
                i32.add
                local.set 3
                br 1 (;@5;)
              end
            end
            local.get 2
            local.get 8
            call $fn_19
            local.get 2
            i32.const 2
            i32.const 4129
            i32.const 15
            i32.const 1
            i32.const 4
            i32.const 0
            i64.const 12884901888
            i32.const 32448
            i32.const 4
            i32.const 32512
            i32.const 40
            i32.const 2
            call $via_QTS_NewContext_70
            local.tee 8
            i64.const 25769803776
            i64.eq
            br_if 1 (;@3;)
            local.get 2
            local.get 8
            i64.store offset=80
            local.get 2
            i32.load offset=56
            i32.load offset=16
            local.tee $runtime
            local.get $runtime
            i32.load16_u offset=4
            i32.const 128
            i32.or
            i32.store16 offset=4
            local.get 2
            local.get 2
            local.get 2
            i32.load offset=56
            i64.load offset=16
            local.tee 8
            i32.wrap_i64
            i32.const 0
            local.get 8
            i64.const -4294967297
            i64.gt_u
            select
            i32.const 1
            call $fn_285
            local.tee $runtime
            i32.store offset=36
            local.get $runtime
            i32.eqz
            br_if 1 (;@3;)
            local.get 2
            local.get 2
            i32.const 36
            i32.add
            i32.const 0
            i32.const 50
            i32.const 10
            call $fn_137
            br_if 1 (;@3;)
            local.get 2
            local.get 2
            local.get 2
            i32.load offset=56
            i64.load offset=8
            local.tee 8
            i32.wrap_i64
            i32.const 0
            local.get 8
            i64.const -4294967297
            i64.gt_u
            select
            i32.const 3
            call $fn_285
            local.tee $runtime
            i32.store offset=40
            local.get $runtime
            i32.eqz
            br_if 1 (;@3;)
            local.get 2
            local.get 2
            i32.const 40
            i32.add
            local.tee $runtime
            i32.const 0
            i32.const 50
            i32.const 3
            call $fn_137
            br_if 1 (;@3;)
            local.get 2
            local.get $runtime
            i32.const 0
            i32.const 226
            i32.const 3
            call $fn_137
            br_if 1 (;@3;)
            local.get 2
            local.get $runtime
            i32.const 0
            i32.const 82
            i32.const 16
            call $fn_137
            br_if 1 (;@3;)
            local.get 2
            local.get 2
            local.get 2
            i32.load offset=56
            i64.load offset=8
            local.tee 8
            i32.wrap_i64
            i32.const 0
            local.get 8
            i64.const -4294967297
            i64.gt_u
            select
            i32.const 3
            call $fn_285
            local.tee $runtime
            i32.store offset=44
            local.get $runtime
            i32.eqz
            br_if 1 (;@3;)
            local.get 2
            local.get 2
            i32.const 44
            i32.add
            local.tee $runtime
            i32.const 0
            i32.const 50
            i32.const 3
            call $fn_137
            br_if 1 (;@3;)
            local.get 2
            local.get $runtime
            i32.const 0
            i32.const 226
            i32.const 3
            call $fn_137
            br_if 1 (;@3;)
            local.get 2
            local.get $runtime
            i32.const 0
            i32.const 82
            i32.const 3
            call $fn_137
            br_if 1 (;@3;)
            br 3 (;@1;)
          end
          local.get 2
          local.get 8
          call $fn_19
        end
        local.get 2
        call $fn_191
      end
      i32.const 0
      local.set 2
    end
    local.get 5
    i32.const -64
    i32.sub
    global.set 0
    local.get 2
    local.set $runtime
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get $intrinsics
            i32.eqz
            if  ;; label = @5
              local.get 2
              i32.eqz
              br_if 3 (;@2;)
              local.get 2
              call $via_QTS_NewContext_650
              br_if 2 (;@3;)
              local.get 2
              call $via_QTS_NewContext_646
              br_if 2 (;@3;)
              local.get 2
              i32.const 9
              i32.store offset=248
              local.get 2
              call $via_QTS_NewContext_642
              br_if 2 (;@3;)
              local.get 2
              call $via_QTS_NewContext_640
              br_if 2 (;@3;)
              local.get 2
              call $via_QTS_NewContext_638
              br_if 2 (;@3;)
              local.get 2
              call $via_QTS_NewContext_636
              br_if 2 (;@3;)
              local.get 2
              call $via_QTS_NewContext_633
              br_if 2 (;@3;)
              local.get 2
              call $via_QTS_NewContext_631
              br_if 2 (;@3;)
              local.get 2
              call $via_QTS_NewContext_630
              br_if 2 (;@3;)
              block  ;; label = @6
                local.get 2
                i32.load offset=16
                local.tee $intrinsics
                i32.load offset=64
                i32.const 61
                i32.ge_u
                if  ;; label = @7
                  local.get $intrinsics
                  i32.load offset=68
                  i32.load offset=1440
                  br_if 1 (;@6;)
                end
                local.get $intrinsics
                i32.const 25672
                i32.const 60
                i32.const 1
                call $fn_318
                br_if 3 (;@3;)
              end
              local.get $runtime
              i32.const 60
              i32.const 13794
              i32.const 10
              i32.const 1
              i32.const 4
              i32.const 0
              i64.const 12884901888
              i32.const 0
              i32.const 0
              i32.const 39008
              i32.const 2
              i32.const 0
              call $via_QTS_NewContext_70
              local.tee 8
              i64.const 25769803776
              i64.eq
              br_if 2 (;@3;)
              local.get $runtime
              local.get 8
              call $fn_19
              block  ;; label = @6
                local.get $intrinsics
                i32.load offset=64
                i32.const 62
                i32.ge_u
                if  ;; label = @7
                  local.get $intrinsics
                  i32.load offset=68
                  i32.load offset=1464
                  br_if 1 (;@6;)
                end
                local.get $intrinsics
                i32.const 25684
                i32.const 61
                i32.const 1
                call $fn_318
                br_if 3 (;@3;)
              end
              local.get $runtime
              i32.const 61
              i32.const 3676
              i32.const 11
              i32.const 1
              i32.const 4
              i32.const 0
              i64.const 12884901888
              i32.const 0
              i32.const 0
              i32.const 39040
              i32.const 3
              i32.const 0
              call $via_QTS_NewContext_70
              local.tee 8
              i64.const 25769803776
              i64.eq
              br_if 2 (;@3;)
              local.get $runtime
              local.get 8
              call $fn_19
              br 1 (;@4;)
            end
            local.get $runtime
            i32.eqz
            br_if 2 (;@2;)
            local.get $intrinsics
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get $runtime
              call $via_QTS_NewContext_650
              drop
            end
            local.get $intrinsics
            i32.const 2
            i32.and
            if  ;; label = @5
              local.get $runtime
              call $via_QTS_NewContext_646
              drop
            end
            local.get $intrinsics
            i32.const 4
            i32.and
            if  ;; label = @5
              local.get $runtime
              i32.const 9
              i32.store offset=248
            end
            local.get $intrinsics
            i32.const 8
            i32.and
            if  ;; label = @5
              local.get $runtime
              call $via_QTS_NewContext_642
              drop
            end
            local.get $intrinsics
            i32.const 16
            i32.and
            if  ;; label = @5
              local.get $runtime
              call $via_QTS_NewContext_640
              drop
            end
            local.get $intrinsics
            i32.const 32
            i32.and
            if  ;; label = @5
              local.get $runtime
              i32.const 12
              i32.store offset=244
            end
            local.get $intrinsics
            i32.const 64
            i32.and
            if  ;; label = @5
              local.get $runtime
              call $via_QTS_NewContext_638
              drop
            end
            local.get $intrinsics
            i32.const 128
            i32.and
            if  ;; label = @5
              local.get $runtime
              call $via_QTS_NewContext_636
              drop
            end
            local.get $intrinsics
            i32.const 256
            i32.and
            if  ;; label = @5
              local.get $runtime
              call $via_QTS_NewContext_633
              drop
            end
            local.get $intrinsics
            i32.const 512
            i32.and
            if  ;; label = @5
              local.get $runtime
              call $via_QTS_NewContext_631
              drop
            end
            local.get $intrinsics
            i32.const 1024
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get $runtime
            call $via_QTS_NewContext_630
            drop
          end
          local.get $runtime
          i32.load offset=16
          local.set $intrinsics
          i32.const 88756
          i32.load
          local.tee 2
          i32.eqz
          if  ;; label = @4
            i32.const 88756
            i32.const 86924
            i32.load
            local.tee 2
            i32.store
            i32.const 86924
            local.get 2
            i32.const 1
            i32.add
            i32.store
          end
          local.get $intrinsics
          i32.load offset=64
          local.get 2
          i32.gt_u
          if  ;; label = @4
            local.get $intrinsics
            i32.load offset=68
            local.get 2
            i32.const 24
            i32.mul
            i32.add
            i32.load
            br_if 3 (;@1;)
          end
          local.get $intrinsics
          i32.const 86904
          i32.load
          local.tee 3
          local.get 3
          call $fn_65
          local.tee 5
          call $fn_626
          local.tee 3
          i32.eqz
          if  ;; label = @4
            local.get $intrinsics
            i32.const 86904
            i32.load
            local.get 5
            i32.const 1
            call $fn_668
            local.tee 3
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get $intrinsics
          local.get 2
          i32.const 86904
          local.get 3
          call $fn_625
          local.get $intrinsics
          local.get 3
          call $fn_123
          i32.eqz
          br_if 2 (;@1;)
        end
        local.get $runtime
        call $fn_191
      end
      i32.const 0
      local.set $runtime
    end
    local.get $runtime)

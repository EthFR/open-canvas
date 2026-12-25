  ;; Function 11286
  ;; Exports: Ri = pencil_make_webgl_gr_context
  (func $pencil_make_webgl_gr_context (type 19) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 19
    global.set 0
    local.get 19
    i32.const 124
    i32.add
    call $via_make_webgl_gr_context_3937
    block  ;; label = @1
      block  ;; label = @2
        local.get 19
        i32.load offset=124
        local.tee 2
        if  ;; label = @3
          local.get 2
          i32.load offset=4
          local.tee 9
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          local.get 2
          local.get 9
          i32.const 1
          i32.add
          i32.store offset=4
        end
        local.get 19
        local.get 2
        i32.store offset=116
        local.get 19
        i32.const 0
        i32.store offset=24
        local.get 19
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=8 align=8
        local.get 19
        i64.const 0
        i64.store offset=84 align=4
        local.get 19
        i64.const 4873457747868254208
        i64.store offset=76 align=4
        local.get 19
        v128.const i32x4 0xffffffff 0x00000100 0x00000004 0xffffffff
        v128.store offset=60 align=4
        local.get 19
        v128.const i32x4 0x00000002 0x00000002 0x00000002 0x7fffffff
        v128.store offset=44 align=4
        local.get 19
        v128.const i32x4 0x00010000 0x00800000 0x00000002 0x00000002
        v128.store offset=28 align=4
        local.get 19
        i32.const 0
        i32.store16 offset=92
        local.get 19
        i64.const 0
        i64.store offset=100 align=4
        local.get 19
        i32.const 256
        i32.store16 offset=98
        local.get 19
        i32.const 65537
        i32.store offset=94 align=2
        local.get 19
        i32.const 0
        i32.store offset=108
        global.get 0
        i32.const 16
        i32.sub
        local.tee 21
        global.set 0
        i32.const 140
        call $allocate_or_abort_207
        local.tee 0
        i32.const 0
        i32.store offset=8
        local.get 0
        i32.const 1
        i32.store offset=4
        local.get 0
        i32.const 1849444
        i32.store
        local.get 0
        i32.const 12
        i32.add
        local.get 19
        i32.const 8
        i32.add
        local.tee 9
        i32.const 104
        memory.copy
        loop  ;; label = @3
          i32.const 1849456
          i32.const 1
          i32.atomic.rmw.add
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
        end
        local.get 0
        local.get 2
        i32.store offset=116
        local.get 0
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=120 align=4
        local.get 0
        i32.const 0
        i32.store8 offset=136
        local.get 21
        local.get 0
        i32.store offset=8
        i32.const 96
        call $allocate_or_abort_207
        local.set 17
        local.get 21
        local.get 21
        i32.load offset=8
        i32.store offset=12
        local.get 21
        i32.const 0
        i32.store offset=8
        global.get 0
        i32.const 16
        i32.sub
        local.tee 6
        global.set 0
        local.get 21
        i32.load offset=12
        local.set 2
        local.get 21
        i32.const 0
        i32.store offset=12
        local.get 6
        local.get 2
        i32.store offset=12
        global.get 0
        i32.const 16
        i32.sub
        local.tee 3
        global.set 0
        local.get 6
        i32.load offset=12
        local.set 2
        local.get 6
        i32.const 0
        i32.store offset=12
        local.get 3
        local.get 2
        i32.store offset=12
        global.get 0
        i32.const 16
        i32.sub
        local.tee 0
        global.set 0
        local.get 3
        i32.load offset=12
        local.set 2
        local.get 3
        i32.const 0
        i32.store offset=12
        local.get 0
        local.get 2
        i32.store offset=12
        local.get 17
        i32.const 1
        i32.store offset=4
        local.get 17
        i32.const 1835188
        i32.store
        local.get 0
        i32.load offset=12
        local.set 2
        local.get 0
        i32.const 0
        i32.store offset=12
        local.get 17
        local.get 2
        i32.store offset=8
        block  ;; label = @3
          local.get 0
          i32.load offset=12
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 17
        i32.const 1837892
        i32.store
        local.get 0
        i32.const 16
        i32.add
        global.set 0
        block  ;; label = @3
          local.get 3
          i32.load offset=12
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 17
        i32.const 1848464
        i32.store
        i32.const 68
        call $allocate_or_abort_207
        local.tee 2
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=12 align=4
        local.get 2
        i32.const 1
        i32.store offset=8
        local.get 2
        i64.const 0
        i64.store align=4
        local.get 2
        i32.const 0
        i32.store8 offset=64
        local.get 2
        i32.const 860240
        i32.load
        i32.store offset=60
        local.get 2
        i64.const 4294967296
        i64.store offset=52 align=4
        local.get 2
        i64.const 1
        i64.store offset=44 align=4
        local.get 2
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=28 align=4
        local.get 17
        i32.const 0
        i32.store8 offset=20
        local.get 17
        local.get 2
        i32.store offset=16
        local.get 17
        i32.const 0
        i32.store offset=40
        local.get 17
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=24 align=4
        i32.const 8
        call $allocate_or_abort_207
        local.tee 0
        local.get 17
        i32.store
        i32.const 24
        call $allocate_or_abort_207
        local.tee 2
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=8 align=8
        local.get 2
        i32.const 1
        i32.store offset=4
        local.get 2
        i32.const 1849240
        i32.store
        local.get 2
        i32.const 0
        i32.store offset=12
        local.get 0
        local.get 2
        i32.store offset=4
        local.get 17
        i32.load offset=32
        local.set 2
        local.get 17
        local.get 0
        i32.store offset=32
        local.get 2
        if  ;; label = @3
          local.get 2
          call $via_make_webgl_gr_context_6121
          call $free
        end
        i32.const 20
        call $allocate_or_abort_207
        local.tee 0
        i32.const 1
        i32.store offset=12
        local.get 0
        i64.const 0
        i64.store offset=4 align=4
        local.get 0
        i32.const 912944
        i32.store
        local.get 0
        local.get 17
        i32.store offset=16
        local.get 0
        i32.const 1852836
        i32.store
        local.get 17
        i32.load offset=40
        local.set 2
        local.get 17
        local.get 0
        i32.store offset=40
        local.get 2
        if  ;; label = @3
          local.get 2
          call $via_make_webgl_gr_context_2678
          call $free
        end
        local.get 3
        i32.const 16
        i32.add
        global.set 0
        block  ;; label = @3
          local.get 6
          i32.load offset=12
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 17
        i32.const 1845928
        i32.store
        i32.const 8
        call $allocate_or_abort_207
        local.tee 2
        local.get 9
        i64.load align=4
        i64.store align=4
        local.get 17
        local.get 2
        i32.store offset=44
        loop  ;; label = @3
          i32.const 1845916
          i32.const 1
          i32.atomic.rmw.add
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
        end
        local.get 17
        i32.const 0
        i32.store offset=92
        local.get 17
        i64.const 0
        i64.store offset=84 align=4
        local.get 17
        local.get 2
        i32.store offset=48
        local.get 17
        i64.const 0
        i64.store offset=52 align=4
        local.get 17
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=60 align=4
        local.get 6
        i32.const 16
        i32.add
        global.set 0
        block  ;; label = @3
          local.get 21
          i32.load offset=12
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        block  ;; label = @3
          local.get 21
          i32.load offset=8
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 19
        i32.load offset=116
        local.set 2
        local.get 19
        i32.const 0
        i32.store offset=116
        local.get 21
        local.get 2
        i32.store offset=4
        i32.const 0
        local.set 2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 22
        global.set 0
        block  ;; label = @3
          local.get 21
          i32.load offset=4
          local.tee 11
          i32.eqz
          if  ;; label = @4
            local.get 22
            i32.const 12
            i32.add
            call $via_make_webgl_gr_context_3937
            local.get 22
            i32.load offset=12
            local.set 11
            local.get 22
            i32.const 0
            i32.store offset=12
            local.get 21
            i32.load offset=4
            local.set 0
            local.get 21
            local.get 11
            i32.store offset=4
            local.get 0
            if  ;; label = @5
              local.get 0
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 0
                local.get 0
                i32.load
                i32.load offset=8
                call_indirect (type 0)
              end
              block  ;; label = @6
                local.get 22
                i32.load offset=12
                local.tee 0
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 0
                local.get 0
                i32.load
                i32.load offset=8
                call_indirect (type 0)
              end
              local.get 21
              i32.load offset=4
              local.set 11
            end
            local.get 11
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 21
          i32.const 0
          i32.store offset=4
          local.get 22
          local.get 11
          i32.store offset=8
          global.get 0
          i32.const 160
          i32.sub
          local.tee 13
          global.set 0
          block  ;; label = @4
            block (result i32)  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 22
                  i32.load offset=8
                  local.tee 6
                  i32.load offset=8
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 6
                  i32.load8_u offset=12
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 6
                  i32.const 1892
                  i32.add
                  i32.const 7938
                  local.get 6
                  i32.load offset=1888
                  call_indirect (type 3)
                  call $via_make_webgl_gr_context_2231
                  local.set 0
                  local.get 6
                  i32.load offset=28
                  i32.const 0
                  i32.ne
                  local.get 6
                  i32.load offset=48
                  i32.const 0
                  i32.ne
                  i32.and
                  local.get 6
                  i32.load offset=3368
                  i32x4.splat
                  local.get 6
                  i32.load offset=3408
                  i32x4.replace_lane 1
                  local.get 6
                  i32.load offset=3428
                  i32x4.replace_lane 2
                  local.get 6
                  i32.load offset=3468
                  i32x4.replace_lane 3
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  i32x4.eq
                  v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
                  v128.and
                  local.get 6
                  i32.load offset=3448
                  i32x4.splat
                  local.get 6
                  i32.load offset=3488
                  i32x4.replace_lane 1
                  local.get 6
                  i32.load offset=3508
                  i32x4.replace_lane 2
                  local.get 6
                  i32.load offset=3528
                  i32x4.replace_lane 3
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  i32x4.eq
                  v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
                  v128.and
                  i16x8.narrow_i32x4_u
                  local.get 6
                  i32.load offset=3548
                  i32x4.splat
                  local.get 6
                  i32.load offset=3628
                  i32x4.replace_lane 1
                  local.get 6
                  i32.load offset=3648
                  i32x4.replace_lane 2
                  local.get 6
                  i32.load offset=3668
                  i32x4.replace_lane 3
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  i32x4.eq
                  v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
                  v128.and
                  local.get 6
                  i32.load offset=3688
                  i32x4.splat
                  local.get 6
                  i32.load offset=3708
                  i32x4.replace_lane 1
                  local.get 6
                  i32.load offset=3768
                  i32x4.replace_lane 2
                  local.get 6
                  i32.load offset=3788
                  i32x4.replace_lane 3
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  i32x4.eq
                  v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
                  v128.and
                  i16x8.narrow_i32x4_u
                  i8x16.narrow_i16x8_u
                  v128.any_true
                  i32.const -1
                  i32.xor
                  i32.and
                  local.get 6
                  i32.load offset=88
                  i32.const 0
                  i32.ne
                  i32.and
                  local.get 6
                  i32.load offset=108
                  i32.const 0
                  i32.ne
                  local.get 6
                  i32.load offset=228
                  i32.const 0
                  i32.ne
                  i32.and
                  local.get 6
                  i32.load offset=288
                  i32.const 0
                  i32.ne
                  i32.and
                  i32.and
                  local.get 6
                  i32.load offset=308
                  i32.const 0
                  i32.ne
                  i32.and
                  local.get 6
                  i32.load offset=328
                  i32.const 0
                  i32.ne
                  local.get 6
                  i32.load offset=368
                  i32.const 0
                  i32.ne
                  i32.and
                  local.get 6
                  i32.load offset=388
                  i32.const 0
                  i32.ne
                  i32.and
                  local.get 6
                  i32.load offset=428
                  i32.const 0
                  i32.ne
                  i32.and
                  local.get 6
                  i32.load offset=448
                  i32.const 0
                  i32.ne
                  local.get 6
                  i32.load offset=468
                  i32.const 0
                  i32.ne
                  i32.and
                  local.get 6
                  i32.load offset=528
                  i32.const 0
                  i32.ne
                  i32.and
                  i32.and
                  i32.and
                  local.get 6
                  i32.load offset=548
                  i32.const 0
                  i32.ne
                  i32.and
                  local.get 6
                  i32.load offset=568
                  i32.const 0
                  i32.ne
                  local.get 6
                  i32.load offset=588
                  i32.const 0
                  i32.ne
                  i32.and
                  local.get 6
                  i32.load offset=628
                  i32.const 0
                  i32.ne
                  i32.and
                  local.get 6
                  i32.load offset=648
                  i32.const 0
                  i32.ne
                  i32.and
                  local.get 6
                  i32.load offset=668
                  i32.const 0
                  i32.ne
                  local.get 6
                  i32.load offset=688
                  i32.const 0
                  i32.ne
                  i32.and
                  local.get 6
                  i32.load offset=708
                  i32.const 0
                  i32.ne
                  i32.and
                  i32.and
                  local.get 6
                  i32.load offset=768
                  i32.const 0
                  i32.ne
                  i32.and
                  local.get 6
                  i32.load offset=848
                  i32.const 0
                  i32.ne
                  local.get 6
                  i32.load offset=868
                  i32.const 0
                  i32.ne
                  i32.and
                  local.get 6
                  i32.load offset=908
                  i32.const 0
                  i32.ne
                  i32.and
                  local.get 6
                  i32.load offset=928
                  i32.const 0
                  i32.ne
                  i32.and
                  local.get 6
                  i32.load offset=948
                  i32.const 0
                  i32.ne
                  local.get 6
                  i32.load offset=968
                  i32.const 0
                  i32.ne
                  i32.and
                  local.get 6
                  i32.load offset=1068
                  i32.const 0
                  i32.ne
                  i32.and
                  i32.and
                  i32.and
                  i32.and
                  local.get 6
                  i32.load offset=1148
                  i32.const 0
                  i32.ne
                  i32.and
                  local.get 6
                  i32.load offset=1168
                  i32.const 0
                  i32.ne
                  local.get 6
                  i32.load offset=1208
                  i32.const 0
                  i32.ne
                  i32.and
                  local.get 6
                  i32.load offset=1248
                  i32.const 0
                  i32.ne
                  i32.and
                  local.get 6
                  i32.load offset=1348
                  i32.const 0
                  i32.ne
                  i32.and
                  local.get 6
                  i32.load offset=1368
                  i32.const 0
                  i32.ne
                  local.get 6
                  i32.load offset=1508
                  i32.const 0
                  i32.ne
                  i32.and
                  local.get 6
                  i32.load offset=1548
                  i32.const 0
                  i32.ne
                  i32.and
                  i32.and
                  local.get 6
                  i32.load offset=1568
                  i32.const 0
                  i32.ne
                  i32.and
                  local.get 6
                  i32.load offset=1608
                  i32.const 0
                  i32.ne
                  local.get 6
                  i32.load offset=1628
                  i32.const 0
                  i32.ne
                  i32.and
                  local.get 6
                  i32.load offset=1688
                  i32.const 0
                  i32.ne
                  i32.and
                  local.get 6
                  i32.load offset=1708
                  i32.const 0
                  i32.ne
                  i32.and
                  local.get 6
                  i32.load offset=1828
                  i32.const 0
                  i32.ne
                  local.get 6
                  i32.load offset=1848
                  i32.const 0
                  i32.ne
                  i32.and
                  local.get 6
                  i32.load offset=1888
                  i32.const 0
                  i32.ne
                  i32.and
                  i32.and
                  i32.and
                  local.get 6
                  i32.load offset=1948
                  i32.const 0
                  i32.ne
                  i32.and
                  local.get 6
                  i32.load offset=2108
                  i32.const 0
                  i32.ne
                  local.get 6
                  i32.load offset=2128
                  i32.const 0
                  i32.ne
                  i32.and
                  local.get 6
                  i32.load offset=2148
                  i32.const 0
                  i32.ne
                  i32.and
                  local.get 6
                  i32.load offset=2448
                  i32.const 0
                  i32.ne
                  i32.and
                  local.get 6
                  i32.load offset=2568
                  i32.const 0
                  i32.ne
                  local.get 6
                  i32.load offset=2768
                  i32.const 0
                  i32.ne
                  i32.and
                  local.get 6
                  i32.load offset=2808
                  i32.const 0
                  i32.ne
                  i32.and
                  i32.and
                  local.get 6
                  i32.load offset=2828
                  i32.const 0
                  i32.ne
                  i32.and
                  local.get 6
                  i32.load offset=2848
                  i32.const 0
                  i32.ne
                  local.get 6
                  i32.load offset=2868
                  i32.const 0
                  i32.ne
                  i32.and
                  local.get 6
                  i32.load offset=2888
                  i32.const 0
                  i32.ne
                  i32.and
                  local.get 6
                  i32.load offset=2908
                  i32.const 0
                  i32.ne
                  i32.and
                  local.get 6
                  i32.load offset=2928
                  i32.const 0
                  i32.ne
                  local.get 6
                  i32.load offset=3008
                  i32.const 0
                  i32.ne
                  i32.and
                  local.get 6
                  i32.load offset=3028
                  i32.const 0
                  i32.ne
                  i32.and
                  i32.and
                  i32.and
                  i32.and
                  i32.and
                  local.get 6
                  i32.load offset=3048
                  i32.const 0
                  i32.ne
                  i32.and
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 6
                  i32.load offset=3068
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 6
                  i32.load offset=3088
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 6
                  i32.load offset=3108
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 6
                  i32.load offset=3188
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 6
                  i32.load offset=3228
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 6
                  i32.load offset=3208
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 6
                  i32.load offset=3248
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 6
                  i32.load offset=3268
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 6
                  i32.load offset=3308
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 6
                  i32.load offset=3288
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 6
                  i32.load offset=3328
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 6
                  i32.load offset=3348
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 0
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 6
                  i32.load offset=3388
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 6
                  i32.const 12
                  i32.add
                  local.set 3
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 0
                          i32.const 131072
                          i32.ge_u
                          if  ;; label = @12
                            local.get 6
                            i32.load offset=1908
                            i32.eqz
                            br_if 6 (;@6;)
                            local.get 6
                            i32.load offset=248
                            br_if 1 (;@11;)
                            br 6 (;@6;)
                          end
                          local.get 3
                          i32.const 31337
                          call $via_make_webgl_gr_context_307
                          i32.eqz
                          if  ;; label = @12
                            local.get 3
                            i32.const 31340
                            call $via_make_webgl_gr_context_307
                            i32.eqz
                            br_if 4 (;@8;)
                          end
                          local.get 6
                          i32.load offset=248
                          br_if 1 (;@10;)
                          br 5 (;@6;)
                        end
                        local.get 6
                        i32.load offset=888
                        i32.eqz
                        br_if 4 (;@6;)
                        local.get 6
                        i32.load offset=1528
                        br_if 1 (;@9;)
                        br 4 (;@6;)
                      end
                      local.get 6
                      i32.load offset=888
                      i32.eqz
                      br_if 3 (;@6;)
                      local.get 6
                      i32.load offset=1528
                      br_if 1 (;@8;)
                      br 3 (;@6;)
                    end
                    local.get 6
                    i32.load offset=1008
                    i32.eqz
                    br_if 2 (;@6;)
                    local.get 6
                    i32.load offset=1108
                    br_if 0 (;@8;)
                    br 2 (;@6;)
                  end
                  block  ;; label = @8
                    local.get 3
                    i32.const 63137
                    call $via_make_webgl_gr_context_307
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 6
                    i32.load offset=2308
                    i32.eqz
                    br_if 2 (;@6;)
                    local.get 6
                    i32.load offset=2328
                    br_if 0 (;@8;)
                    br 2 (;@6;)
                  end
                  block  ;; label = @8
                    local.get 0
                    i32.const 131072
                    i32.lt_u
                    br_if 0 (;@8;)
                    local.get 6
                    i32.load offset=1048
                    i32.eqz
                    br_if 2 (;@6;)
                    local.get 6
                    i32.load offset=2548
                    br_if 0 (;@8;)
                    br 2 (;@6;)
                  end
                  block  ;; label = @8
                    local.get 3
                    i32.const 63081
                    call $via_make_webgl_gr_context_307
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 6
                    i32.load offset=2388
                    i32.eqz
                    br_if 2 (;@6;)
                    local.get 6
                    i32.load offset=2408
                    br_if 0 (;@8;)
                    br 2 (;@6;)
                  end
                  block  ;; label = @8
                    local.get 0
                    i32.const 131072
                    i32.ge_u
                    if  ;; label = @9
                      local.get 6
                      i32.load offset=1128
                      i32.eqz
                      br_if 3 (;@6;)
                      local.get 6
                      i32.load offset=3128
                      i32.eqz
                      br_if 3 (;@6;)
                      local.get 6
                      i32.load offset=3728
                      i32.eqz
                      br_if 3 (;@6;)
                      local.get 6
                      i32.load offset=3748
                      i32.eqz
                      br_if 3 (;@6;)
                      local.get 6
                      i32.load offset=168
                      br_if 1 (;@8;)
                      br 3 (;@6;)
                    end
                    local.get 6
                    i32.load offset=168
                    br_if 0 (;@8;)
                    br 2 (;@6;)
                  end
                  local.get 6
                  i32.load offset=188
                  i32x4.splat
                  local.get 6
                  i32.load offset=408
                  i32x4.replace_lane 1
                  local.get 6
                  i32.load offset=748
                  i32x4.replace_lane 2
                  local.get 6
                  i32.load offset=808
                  i32x4.replace_lane 3
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  i32x4.ne
                  local.get 6
                  i32.load offset=1428
                  i32x4.splat
                  local.get 6
                  i32.load offset=1588
                  i32x4.replace_lane 1
                  local.get 6
                  i32.load offset=1808
                  i32x4.replace_lane 2
                  local.get 6
                  i32.load offset=2588
                  i32x4.replace_lane 3
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  i32x4.ne
                  v128.and
                  local.get 6
                  i32.load offset=1288
                  i32x4.splat
                  local.get 6
                  i32.load offset=1308
                  i32x4.replace_lane 1
                  local.get 6
                  i32.load offset=1408
                  i32x4.replace_lane 2
                  local.get 6
                  i32.load offset=1468
                  i32x4.replace_lane 3
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  i32x4.ne
                  i8x16.shuffle 0 1 4 5 8 9 12 13 16 17 20 21 24 25 28 29
                  i16x8.all_true
                  i32.eqz
                  br_if 1 (;@6;)
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 0
                      i32.const 131072
                      i32.ge_u
                      if  ;; label = @10
                        local.get 6
                        i32.load offset=348
                        i32x4.splat
                        local.get 6
                        i32.load offset=2648
                        i32x4.replace_lane 1
                        local.get 6
                        i32.load offset=608
                        i32x4.replace_lane 2
                        local.get 6
                        i32.load offset=3848
                        i32x4.replace_lane 3
                        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                        i32x4.ne
                        local.get 6
                        i32.load offset=208
                        i32x4.splat
                        local.get 6
                        i32.load offset=828
                        i32x4.replace_lane 1
                        local.get 6
                        i32.load offset=1488
                        i32x4.replace_lane 2
                        local.get 6
                        i32.load offset=2708
                        i32x4.replace_lane 3
                        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                        i32x4.ne
                        v128.and
                        local.get 6
                        i32.load offset=3888
                        i32x4.splat
                        local.get 6
                        i32.load offset=3808
                        i32x4.replace_lane 1
                        local.get 6
                        i32.load offset=3828
                        i32x4.replace_lane 2
                        local.get 6
                        i32.load offset=3868
                        i32x4.replace_lane 3
                        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                        i32x4.ne
                        i8x16.shuffle 0 1 4 5 8 9 12 13 16 17 20 21 24 25 28 29
                        i16x8.all_true
                        local.get 6
                        i32.load offset=2728
                        i32.const 0
                        i32.ne
                        i32.and
                        i32.eqz
                        br_if 3 (;@7;)
                        local.get 6
                        i32.load offset=2748
                        i32.eqz
                        br_if 3 (;@7;)
                        local.get 6
                        i32.load offset=68
                        i32.eqz
                        br_if 3 (;@7;)
                        br 1 (;@9;)
                      end
                      local.get 3
                      i32.const 24965
                      call $via_make_webgl_gr_context_307
                      i32.eqz
                      if  ;; label = @10
                        local.get 3
                        i32.const 24968
                        call $via_make_webgl_gr_context_307
                        i32.eqz
                        br_if 2 (;@8;)
                      end
                      local.get 6
                      i32.load offset=68
                      br_if 0 (;@9;)
                      br 3 (;@6;)
                    end
                    local.get 6
                    i32.load offset=788
                    i32.eqz
                    br_if 2 (;@6;)
                    local.get 6
                    i32.load offset=1188
                    i32.eqz
                    br_if 2 (;@6;)
                    local.get 6
                    i32.load offset=1448
                    i32.eqz
                    br_if 2 (;@6;)
                    local.get 6
                    i32.load offset=1768
                    i32.eqz
                    br_if 2 (;@6;)
                    local.get 6
                    i32.load offset=1788
                    br_if 0 (;@8;)
                    br 2 (;@6;)
                  end
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 3
                      i32.const 24965
                      call $via_make_webgl_gr_context_307
                      br_if 0 (;@9;)
                      local.get 3
                      i32.const 24968
                      call $via_make_webgl_gr_context_307
                      br_if 0 (;@9;)
                      local.get 3
                      i32.const 106084
                      call $via_make_webgl_gr_context_307
                      br_if 0 (;@9;)
                      local.get 3
                      i32.const 106087
                      call $via_make_webgl_gr_context_307
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 6
                      i32.load offset=2528
                      br_if 1 (;@8;)
                      br 3 (;@6;)
                    end
                    local.get 6
                    i32.load offset=2528
                    br_if 0 (;@8;)
                    br 2 (;@6;)
                  end
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 3
                      i32.const 24965
                      call $via_make_webgl_gr_context_307
                      br_if 0 (;@9;)
                      local.get 3
                      i32.const 24968
                      call $via_make_webgl_gr_context_307
                      br_if 0 (;@9;)
                      local.get 3
                      i32.const 106084
                      call $via_make_webgl_gr_context_307
                      br_if 0 (;@9;)
                      local.get 3
                      i32.const 106087
                      call $via_make_webgl_gr_context_307
                      i32.eqz
                      br_if 1 (;@8;)
                    end
                    local.get 6
                    i32.load offset=1728
                    i32.eqz
                    br_if 2 (;@6;)
                    local.get 6
                    i32.load offset=1748
                    br_if 0 (;@8;)
                    br 2 (;@6;)
                  end
                  local.get 0
                  i32.const 131072
                  i32.ge_u
                  if  ;; label = @8
                    local.get 6
                    i32.load offset=2028
                    i32.eqz
                    br_if 2 (;@6;)
                    local.get 6
                    i32.load offset=2048
                    i32.eqz
                    br_if 1 (;@7;)
                  end
                  local.get 6
                  i32.load offset=1868
                  i32.const 0
                  i32.ne
                  local.set 7
                end
                local.get 7
                br 1 (;@5;)
              end
              i32.const 0
            end
            i32.eqz
            br_if 0 (;@4;)
            local.get 13
            i32.const 0
            i32.store offset=72
            local.get 22
            i32.load offset=8
            local.set 16
            global.get 0
            i32.const 160
            i32.sub
            local.tee 5
            global.set 0
            block  ;; label = @5
              local.get 16
              i32.eqz
              if  ;; label = @6
                local.get 13
                i32.const 0
                i32.store16 offset=64
                local.get 13
                i64.const 184683593736
                i64.store offset=56
                local.get 13
                i64.const 0
                i64.store offset=48
                local.get 13
                v128.const i32x4 0x00000000 0x00000008 0x0000002b 0x00000009
                v128.store offset=32 align=8
                local.get 13
                i64.const 0
                i64.store offset=24
                local.get 13
                i64.const 38654705707
                i64.store offset=16
                local.get 13
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000008
                v128.store align=8
                br 1 (;@5;)
              end
              local.get 13
              i32.const 0
              i32.store16 offset=64
              local.get 13
              i64.const 184683593736
              i64.store offset=56
              local.get 13
              i64.const 0
              i64.store offset=48
              local.get 13
              v128.const i32x4 0x00000000 0x00000008 0x0000002b 0x00000009
              v128.store offset=32 align=8
              local.get 13
              i64.const 0
              i64.store offset=24
              local.get 13
              v128.const i32x4 0x00000000 0x00000008 0x0000002b 0x00000009
              v128.store offset=8 align=8
              local.get 13
              local.get 16
              i32.load offset=8
              i32.store
              local.get 16
              i32.const 1892
              i32.add
              local.tee 18
              i32.const 7938
              local.get 16
              i32.load offset=1888
              call_indirect (type 3)
              local.set 10
              local.get 18
              i32.const 35724
              local.get 16
              i32.load offset=1888
              call_indirect (type 3)
              local.set 6
              local.get 18
              i32.const 7937
              local.get 16
              i32.load offset=1888
              call_indirect (type 3)
              local.set 3
              local.get 18
              i32.const 7936
              local.get 16
              i32.load offset=1888
              call_indirect (type 3)
              local.set 0
              local.get 13
              local.get 10
              i32.const 126303
              local.get 10
              select
              local.tee 8
              call $via_make_webgl_gr_context_2231
              i32.store offset=4
              local.get 3
              i32.const 126303
              local.get 3
              select
              local.set 15
              local.get 0
              i32.const 126303
              local.get 0
              select
              local.set 3
              local.get 5
              local.get 5
              i32.const 128
              i32.add
              i32.store offset=112
              local.get 5
              local.get 5
              i32.const 144
              i32.add
              i32.store offset=116
              block  ;; label = @6
                local.get 6
                i32.const 126303
                local.get 6
                select
                local.tee 0
                i32.const 67623
                local.get 5
                i32.const 112
                i32.add
                call $via_make_webgl_gr_context_464
                i32.const 2
                i32.eq
                if  ;; label = @7
                  local.get 5
                  i32.load offset=144
                  local.get 5
                  i32.load offset=128
                  i32.const 16
                  i32.shl
                  i32.or
                  local.set 12
                  br 1 (;@6;)
                end
                local.get 5
                local.get 5
                i32.const 144
                i32.add
                i32.store offset=100
                local.get 5
                local.get 5
                i32.const 128
                i32.add
                i32.store offset=96
                local.get 0
                i32.const 67531
                local.get 5
                i32.const 96
                i32.add
                call $via_make_webgl_gr_context_464
                i32.const 2
                i32.ne
                br_if 0 (;@6;)
                local.get 5
                i32.load offset=144
                local.get 5
                i32.load offset=128
                i32.const 16
                i32.shl
                i32.or
                local.set 12
              end
              local.get 13
              local.get 12
              i32.store offset=8
              local.get 13
              local.get 3
              call $via_make_webgl_gr_context_2845
              local.tee 0
              i32.store offset=12
              local.get 13
              local.get 15
              local.get 16
              i32.const 12
              i32.add
              local.tee 20
              call $via_make_webgl_gr_context_2844
              local.tee 6
              i32.store offset=16
              local.get 5
              i32.const 128
              i32.add
              local.get 16
              i32.load offset=8
              local.get 0
              local.get 3
              local.get 15
              local.get 8
              call $via_make_webgl_gr_context_3938
              local.get 13
              local.get 5
              i32.load offset=128
              i32.store offset=20
              local.get 13
              local.get 5
              i64.load offset=136
              i64.store offset=24
              local.get 5
              i32.const 124
              i32.add
              local.tee 14
              i32.const 1853300
              i32.store
              local.get 15
              call $fn_218
              local.set 0
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 15
                    i32.const 858022
                    i32.const 7
                    call $fn_273
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 15
                    i32.add
                    i32.const 1
                    i32.sub
                    i32.load8_u
                    i32.const 41
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 5
                    i32.const 144
                    i32.add
                    local.tee 7
                    i32.const 1853300
                    i32.store
                    local.get 7
                    local.get 15
                    i32.const 7
                    i32.add
                    local.get 0
                    i32.const 8
                    i32.sub
                    call $fn_925
                    local.get 15
                    i32.const 106404
                    call $via_make_webgl_gr_context_315
                    if  ;; label = @9
                      i32.const 2
                      local.set 12
                      br 2 (;@7;)
                    end
                    local.get 15
                    i32.const 104916
                    call $via_make_webgl_gr_context_315
                    if  ;; label = @9
                      i32.const 1
                      local.set 12
                      br 2 (;@7;)
                    end
                    local.get 15
                    i32.const 52309
                    call $via_make_webgl_gr_context_315
                    if  ;; label = @9
                      i32.const 3
                      local.set 12
                      br 2 (;@7;)
                    end
                    local.get 15
                    i32.const 76241
                    call $via_make_webgl_gr_context_315
                    if  ;; label = @9
                      i32.const 4
                      local.set 12
                      br 2 (;@7;)
                    end
                    local.get 15
                    i32.const 49578
                    call $via_make_webgl_gr_context_315
                    if  ;; label = @9
                      i32.const 5
                      local.set 12
                      br 2 (;@7;)
                    end
                    local.get 7
                    call $fn_209
                    drop
                  end
                  local.get 5
                  i32.const 144
                  i32.add
                  local.tee 7
                  i32.const 1853300
                  i32.store
                  local.get 5
                  i32.const 0
                  i32.store offset=128
                  block  ;; label = @8
                    local.get 7
                    i32.load
                    local.tee 0
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    i32.const 1853300
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 0
                    i32.const 1
                    i32.atomic.rmw.add offset=4
                    drop
                  end
                  local.get 5
                  local.get 0
                  i32.store offset=132
                  br 1 (;@6;)
                end
                local.get 5
                local.get 12
                i32.store offset=128
                local.get 5
                i32.const 132
                i32.add
                local.get 7
                call $fn_234
                drop
              end
              local.get 7
              call $fn_209
              drop
              local.get 13
              local.get 5
              i32.load offset=128
              local.tee 11
              i32.store offset=32
              local.get 14
              i32.load
              local.tee 3
              local.get 5
              i32.const 132
              i32.add
              local.tee 10
              i32.load
              local.tee 0
              i32.ne
              if  ;; label = @6
                local.get 14
                local.get 0
                i32.store
                local.get 10
                local.get 3
                i32.store
              end
              local.get 10
              call $fn_209
              drop
              block  ;; label = @6
                block (result i32)  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 11
                        i32.const 1
                        i32.sub
                        i32.const 1
                        i32.le_u
                        if  ;; label = @11
                          local.get 14
                          i32.load
                          i32.const 8
                          i32.add
                          local.tee 10
                          i32.const 51967
                          call $via_make_webgl_gr_context_315
                          if  ;; label = @12
                            block  ;; label = @13
                              local.get 10
                              i32.const 37257
                              call $via_make_webgl_gr_context_315
                              local.tee 3
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 5
                              local.get 5
                              i32.const 128
                              i32.add
                              local.tee 0
                              i32.store offset=80
                              local.get 3
                              i32.const 54171
                              local.get 5
                              i32.const 80
                              i32.add
                              call $via_make_webgl_gr_context_464
                              i32.const 1
                              i32.ne
                              if  ;; label = @14
                                local.get 5
                                local.get 0
                                i32.store offset=64
                                local.get 3
                                i32.const 54130
                                local.get 5
                                i32.const -64
                                i32.sub
                                call $via_make_webgl_gr_context_464
                                i32.const 1
                                i32.ne
                                br_if 1 (;@13;)
                              end
                              i32.const 43
                              local.set 12
                              local.get 5
                              i32.load offset=128
                              local.tee 0
                              i32.const 1999
                              i32.le_s
                              if  ;; label = @14
                                local.get 0
                                i32.const 510
                                i32.sub
                                local.tee 0
                                i32.const 20
                                i32.gt_u
                                br_if 6 (;@8;)
                                i32.const 1
                                local.get 0
                                i32.shl
                                i32.const 1049633
                                i32.and
                                br_if 5 (;@9;)
                                br 6 (;@8;)
                              end
                              block  ;; label = @14
                                local.get 0
                                i32.const 2999
                                i32.le_s
                                if  ;; label = @15
                                  local.get 0
                                  i32.const 2000
                                  i32.eq
                                  br_if 1 (;@14;)
                                  local.get 0
                                  i32.const 2500
                                  i32.eq
                                  br_if 1 (;@14;)
                                  br 7 (;@8;)
                                end
                                local.get 0
                                i32.const 4000
                                i32.eq
                                br_if 0 (;@14;)
                                local.get 0
                                i32.const 3000
                                i32.ne
                                br_if 6 (;@8;)
                              end
                              i32.const 16
                              local.set 12
                              i32.const 3
                              br 6 (;@7;)
                            end
                            i32.const 43
                            local.set 12
                            local.get 10
                            i32.const 35494
                            call $via_make_webgl_gr_context_315
                            local.tee 3
                            i32.eqz
                            br_if 4 (;@8;)
                            local.get 5
                            local.get 5
                            i32.const 128
                            i32.add
                            local.tee 0
                            i32.store offset=48
                            block  ;; label = @13
                              local.get 3
                              i32.const 54186
                              local.get 5
                              i32.const 48
                              i32.add
                              call $via_make_webgl_gr_context_464
                              i32.const 1
                              i32.eq
                              br_if 0 (;@13;)
                              local.get 5
                              local.get 0
                              i32.store offset=32
                              local.get 3
                              i32.const 54146
                              local.get 5
                              i32.const 32
                              i32.add
                              call $via_make_webgl_gr_context_464
                              i32.const 1
                              i32.eq
                              br_if 0 (;@13;)
                              local.get 5
                              local.get 0
                              i32.store offset=16
                              local.get 3
                              i32.const 54104
                              local.get 5
                              i32.const 16
                              i32.add
                              call $via_make_webgl_gr_context_464
                              i32.const 1
                              i32.ne
                              br_if 5 (;@8;)
                            end
                            local.get 5
                            i32.load offset=128
                            local.tee 3
                            i32.const 550
                            i32.sub
                            local.tee 0
                            i32.const 30
                            i32.gt_u
                            br_if 2 (;@10;)
                            i32.const 1
                            local.get 0
                            i32.shl
                            i32.const 1073741857
                            i32.and
                            i32.eqz
                            br_if 2 (;@10;)
                            br 3 (;@9;)
                          end
                          i32.const 43
                          local.set 12
                          i32.const 5
                          local.get 10
                          i32.const 79840
                          call $via_make_webgl_gr_context_315
                          br_if 4 (;@7;)
                          drop
                          i32.const 6
                          i32.const 8
                          local.get 10
                          i32.const 49155
                          call $via_make_webgl_gr_context_315
                          select
                          br 4 (;@7;)
                        end
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 11
                              i32.const 3
                              i32.sub
                              br_table 1 (;@12;) 0 (;@13;) 2 (;@11;) 7 (;@6;)
                            end
                            local.get 14
                            i32.load
                            local.get 5
                            i32.const 1
                            i32.store offset=152
                            local.get 5
                            i64.const 0
                            i64.store offset=144 align=4
                            i32.const 8
                            local.set 11
                            i32.const 8
                            i32.add
                            i32.const 108465
                            i32.const 1
                            local.get 5
                            i32.const 144
                            i32.add
                            call $via_make_webgl_gr_context_4880
                            block (result i32)  ;; label = @13
                              local.get 5
                              i32.load offset=148
                              local.tee 12
                              i32.const 3
                              i32.ne
                              if  ;; label = @14
                                i32.const 43
                                local.set 10
                                i32.const 9
                                br 1 (;@13;)
                              end
                              local.get 5
                              i32.const 128
                              i32.add
                              i32.const 2
                              local.get 5
                              i32.load offset=144
                              local.tee 3
                              i32.load
                              i32.const 8
                              i32.add
                              local.tee 0
                              call $via_make_webgl_gr_context_2845
                              local.tee 11
                              local.get 0
                              local.get 3
                              i32.load offset=4
                              i32.const 9
                              i32.add
                              local.tee 0
                              local.get 3
                              i32.load offset=8
                              i32.const 9
                              i32.add
                              call $via_make_webgl_gr_context_3938
                              local.get 0
                              local.get 20
                              call $via_make_webgl_gr_context_2844
                              local.set 10
                              local.get 5
                              i64.load offset=136
                              local.set 25
                              local.get 5
                              i32.load offset=148
                              local.set 12
                              local.get 5
                              i32.load offset=128
                            end
                            local.set 3
                            local.get 12
                            if  ;; label = @13
                              local.get 5
                              i32.load offset=144
                              local.tee 7
                              local.get 12
                              i32.const 2
                              i32.shl
                              i32.add
                              local.set 0
                              loop  ;; label = @14
                                local.get 7
                                call $fn_209
                                i32.const 4
                                i32.add
                                local.tee 7
                                local.get 0
                                i32.lt_u
                                br_if 0 (;@14;)
                              end
                            end
                            local.get 5
                            i32.load8_u offset=152
                            i32.const 1
                            i32.and
                            if  ;; label = @13
                              local.get 5
                              i32.load offset=144
                              call $free_if_nonzero_208
                            end
                            local.get 13
                            local.get 25
                            i64.store offset=48
                            local.get 13
                            local.get 3
                            i32.store offset=44
                            local.get 13
                            local.get 10
                            i32.store offset=40
                            local.get 13
                            local.get 11
                            i32.store offset=36
                            br 6 (;@6;)
                          end
                          local.get 13
                          i32.const 3
                          i32.const 8
                          local.get 14
                          i32.load
                          i32.const 8
                          i32.add
                          i32.const 51967
                          call $via_make_webgl_gr_context_315
                          select
                          i32.store offset=36
                          br 5 (;@6;)
                        end
                        local.get 13
                        local.get 14
                        i32.load
                        i32.const 8
                        i32.add
                        local.tee 0
                        i32.const 75989
                        call $via_make_webgl_gr_context_315
                        if (result i32)  ;; label = @11
                          i32.const 0
                        else
                          i32.const 2
                          i32.const 8
                          local.get 0
                          i32.const 48054
                          call $via_make_webgl_gr_context_315
                          select
                        end
                        i32.store offset=36
                        br 4 (;@6;)
                      end
                      local.get 3
                      i32.const 540
                      i32.ne
                      br_if 1 (;@8;)
                    end
                    i32.const 23
                    local.set 12
                  end
                  i32.const 3
                end
                local.set 0
                local.get 13
                i64.const 0
                i64.store offset=48
                local.get 13
                i32.const 9
                i32.store offset=44
                local.get 13
                local.get 12
                i32.store offset=40
                local.get 13
                local.get 0
                i32.store offset=36
              end
              local.get 6
              i32.const 42
              i32.eq
              if  ;; label = @6
                block  ;; label = @7
                  local.get 20
                  i32.const 46645
                  call $via_make_webgl_gr_context_307
                  i32.eqz
                  if  ;; label = @8
                    i32.const 43
                    local.set 7
                    i32.const 8
                    local.set 12
                    br 1 (;@7;)
                  end
                  local.get 18
                  i32.const 37445
                  local.get 16
                  i32.load offset=1888
                  call_indirect (type 3)
                  local.set 3
                  local.get 18
                  i32.const 37446
                  local.get 16
                  i32.load offset=1888
                  call_indirect (type 3)
                  local.set 0
                  local.get 3
                  i32.const 126303
                  local.get 3
                  select
                  call $via_make_webgl_gr_context_2845
                  local.set 12
                  local.get 0
                  i32.const 126303
                  local.get 0
                  select
                  local.tee 0
                  local.get 20
                  call $via_make_webgl_gr_context_2844
                  local.set 7
                  local.get 12
                  i32.const 8
                  i32.ne
                  br_if 0 (;@7;)
                  i32.const 3
                  i32.const 8
                  local.get 0
                  i32.const 51967
                  call $via_make_webgl_gr_context_315
                  select
                  local.set 12
                end
                local.get 13
                local.get 7
                i32.store offset=60
                local.get 13
                local.get 12
                i32.store offset=56
              end
              local.get 5
              i32.const 0
              i32.store8 offset=136
              local.get 5
              i64.const 0
              i64.store offset=128
              local.get 13
              block (result i32)  ;; label = @6
                i32.const 1
                local.get 15
                i32.const 858030
                call $fn_235
                i32.eqz
                br_if 0 (;@6;)
                drop
                local.get 5
                local.get 5
                i32.const 128
                i32.add
                local.tee 0
                i32.store offset=8
                local.get 5
                local.get 5
                i32.const 156
                i32.add
                i32.store offset=4
                local.get 5
                local.get 5
                i32.const 144
                i32.add
                i32.store
                i32.const 0
                local.get 8
                i32.const 37556
                local.get 5
                call $via_make_webgl_gr_context_464
                i32.const 3
                i32.ne
                br_if 0 (;@6;)
                drop
                i32.const 858030
                local.get 0
                i32.const 9
                call $fn_219
                i32.eqz
              end
              i32.store8 offset=64
              local.get 13
              local.get 15
              i32.const 51895
              call $via_make_webgl_gr_context_315
              i32.const 0
              i32.ne
              i32.store8 offset=65
              local.get 14
              call $fn_209
              drop
            end
            local.get 5
            i32.const 160
            i32.add
            global.set 0
            local.get 13
            i32.const 80
            i32.add
            local.get 13
            i32.const 66
            memory.copy
            local.get 13
            i32.load offset=84
            local.tee 0
            i32.eqz
            br_if 0 (;@4;)
            local.get 13
            i32.load offset=88
            local.tee 3
            if  ;; label = @5
              local.get 13
              i32.const 4
              i32.const 0
              local.get 0
              i32.const 65535
              i32.and
              i32.const 10
              i32.mul
              local.get 0
              i32.const -65536
              i32.and
              i32.or
              local.tee 0
              local.get 3
              local.get 0
              local.get 3
              i32.lt_u
              select
              i32.const 131071
              i32.gt_u
              select
              i32.store offset=152
            end
            local.get 13
            i32.load offset=72
            local.set 7
            local.get 3
            if  ;; label = @5
              local.get 13
              local.get 9
              i32.store offset=156
              local.get 22
              i32.load offset=8
              local.set 9
              local.get 22
              i32.const 0
              i32.store offset=8
              local.get 13
              local.get 9
              i32.store offset=72
              block  ;; label = @6
                local.get 7
                i32.eqz
                br_if 0 (;@6;)
                local.get 7
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 7
                local.get 7
                i32.load
                i32.load offset=8
                call_indirect (type 0)
              end
              i32.const 88
              call $allocate_or_abort_207
              local.tee 2
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=4 align=4
              local.get 2
              i32.const 0
              i32.store offset=84
              local.get 2
              i32.const 0
              i32.store16 offset=72
              local.get 2
              i64.const 184683593736
              i64.store offset=64
              local.get 2
              i64.const 0
              i64.store offset=56
              local.get 2
              v128.const i32x4 0x00000000 0x00000008 0x0000002b 0x00000009
              v128.store offset=40 align=8
              local.get 2
              i64.const 0
              i64.store offset=32
              local.get 2
              i32.const 9
              i32.store offset=28
              local.get 2
              i64.const 184683593736
              i64.store offset=20 align=4
              local.get 2
              i32.const 1850180
              i32.store
              local.get 13
              i32.const 72
              i32.add
              local.tee 3
              i32.load
              local.set 9
              local.get 3
              i32.const 0
              i32.store
              local.get 2
              i32.load offset=4
              local.set 0
              local.get 2
              local.get 9
              i32.store offset=4
              block  ;; label = @6
                local.get 0
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 0
                local.get 0
                i32.load
                i32.load offset=8
                call_indirect (type 0)
              end
              local.get 2
              i32.const 8
              i32.add
              local.get 3
              i32.const 8
              i32.add
              i32.const 66
              memory.copy
              local.get 2
              local.get 3
              i32.load offset=80
              i32.store offset=80
              local.get 3
              i32.load offset=84
              local.set 9
              local.get 2
              i32.load offset=4
              local.set 16
              i32.const 1932
              call $allocate_or_abort_207
              local.tee 1
              i64.const 0
              i64.store offset=80 align=4
              local.get 1
              i64.const 4294967297
              i64.store offset=72 align=4
              local.get 1
              i32.const 0
              i32.store offset=12
              local.get 1
              i64.const 1
              i64.store offset=4 align=4
              local.get 1
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000001
              v128.store offset=56 align=4
              local.get 1
              v128.const i32x4 0x00000001 0x00000001 0x00000000 0x00000001
              v128.store offset=40 align=4
              local.get 1
              i32.const 0
              i32.store offset=32
              local.get 1
              i64.const 0
              i64.store offset=24 align=4
              local.get 1
              i64.const 0
              i64.store offset=85 align=1
              local.get 1
              i32.const 1834868
              i32.store
              local.get 1
              local.get 1
              i32.load offset=16
              i32.const 134217728
              i32.and
              i32.const 24
              i32.or
              i32.store offset=16
              local.get 1
              local.get 1
              i32.load offset=20
              i32.const -16515584
              i32.and
              i32.const 128
              i32.or
              local.tee 3
              i32.store offset=20
              local.get 1
              local.get 9
              i32.load8_u offset=103
              local.get 1
              i32.load8_u offset=93
              i32.const 252
              i32.and
              i32.or
              i32.store8 offset=93
              local.get 9
              i32.load offset=52
              local.set 0
              local.get 1
              local.get 3
              i32.const -16777088
              i32.and
              i32.const 131072
              i32.or
              i32.store offset=20
              local.get 1
              local.get 0
              i32.store offset=36
              local.get 1
              i32.const 134217752
              i32.store offset=16
              local.get 1
              local.get 9
              i64.load offset=76 align=4
              i64.store offset=84 align=4
              local.get 1
              local.get 9
              i32.load8_u offset=84
              i32.store8 offset=92
              local.get 1
              i32.const 1065353216
              i32.store offset=128
              local.get 1
              i64.const 1
              i64.store offset=120 align=4
              local.get 1
              i64.const 0
              i64.store offset=112 align=4
              local.get 1
              i64.const 4294967296
              i64.store offset=104 align=4
              local.get 1
              i64.const 0
              i64.store offset=96 align=4
              local.get 1
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=132 align=4
              local.get 1
              i64.const 4294967296
              i64.store offset=176 align=4
              local.get 1
              i32.const 1850044
              i32.store
              local.get 1
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=148 align=4
              local.get 1
              i32.const 0
              i32.store offset=164
              local.get 1
              i32.const 184
              i32.add
              local.tee 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store align=4
              local.get 3
              i32.const -1
              i32.store offset=36
              local.get 3
              i32.const 0
              i32.store8 offset=32
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=16 align=4
              local.get 3
              i32.const 0
              i32.store offset=52
              local.get 3
              i64.const 0
              i64.store offset=44 align=4
              local.get 3
              i32.const 4
              i32.store offset=40
              local.get 3
              i32.const 0
              i32.store8 offset=96
              local.get 3
              i64.const 0
              i64.store offset=88 align=4
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=72 align=4
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=56 align=4
              local.get 3
              i32.const -1
              i32.store offset=100
              local.get 3
              i32.const 0
              i32.store offset=116
              local.get 3
              i64.const 0
              i64.store offset=108 align=4
              local.get 3
              i32.const 4
              i32.store offset=104
              local.get 3
              i32.const 0
              i32.store8 offset=160
              local.get 3
              i64.const 0
              i64.store offset=152 align=4
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=136 align=4
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=120 align=4
              local.get 3
              i32.const -1
              i32.store offset=164
              local.get 3
              i32.const 0
              i32.store offset=180
              local.get 3
              i64.const 0
              i64.store offset=172 align=4
              local.get 3
              i32.const 4
              i32.store offset=168
              local.get 3
              i32.const 0
              i32.store8 offset=224
              local.get 3
              i64.const 0
              i64.store offset=216 align=4
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=200 align=4
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=184 align=4
              local.get 3
              i32.const -1
              i32.store offset=228
              local.get 3
              i32.const 0
              i32.store offset=244
              local.get 3
              i64.const 0
              i64.store offset=236 align=4
              local.get 3
              i32.const 4
              i32.store offset=232
              local.get 3
              i32.const 0
              i32.store8 offset=288
              local.get 3
              i64.const 0
              i64.store offset=280 align=4
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=264 align=4
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=248 align=4
              local.get 3
              i32.const -1
              i32.store offset=292
              local.get 3
              i32.const 0
              i32.store offset=308
              local.get 3
              i64.const 0
              i64.store offset=300 align=4
              local.get 3
              i32.const 4
              i32.store offset=296
              local.get 3
              i32.const 0
              i32.store8 offset=352
              local.get 3
              i64.const 0
              i64.store offset=344 align=4
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=328 align=4
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=312 align=4
              local.get 3
              i32.const -1
              i32.store offset=356
              local.get 3
              i32.const 0
              i32.store offset=372
              local.get 3
              i64.const 0
              i64.store offset=364 align=4
              local.get 3
              i32.const 4
              i32.store offset=360
              local.get 3
              i32.const 0
              i32.store8 offset=416
              local.get 3
              i64.const 0
              i64.store offset=408 align=4
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=392 align=4
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=376 align=4
              local.get 3
              i32.const -1
              i32.store offset=420
              local.get 3
              i32.const 0
              i32.store offset=436
              local.get 3
              i64.const 0
              i64.store offset=428 align=4
              local.get 3
              i32.const 4
              i32.store offset=424
              local.get 3
              i32.const 0
              i32.store8 offset=480
              local.get 3
              i64.const 0
              i64.store offset=472 align=4
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=456 align=4
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=440 align=4
              local.get 3
              i32.const -1
              i32.store offset=484
              local.get 3
              i32.const 0
              i32.store offset=500
              local.get 3
              i64.const 0
              i64.store offset=492 align=4
              local.get 3
              i32.const 4
              i32.store offset=488
              local.get 3
              i32.const 0
              i32.store8 offset=544
              local.get 3
              i64.const 0
              i64.store offset=536 align=4
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=520 align=4
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=504 align=4
              local.get 3
              i32.const -1
              i32.store offset=548
              local.get 3
              i32.const 0
              i32.store offset=564
              local.get 3
              i64.const 0
              i64.store offset=556 align=4
              local.get 3
              i32.const 4
              i32.store offset=552
              local.get 3
              i32.const 0
              i32.store8 offset=608
              local.get 3
              i64.const 0
              i64.store offset=600 align=4
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=584 align=4
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=568 align=4
              local.get 3
              i32.const -1
              i32.store offset=612
              local.get 3
              i32.const 0
              i32.store offset=628
              local.get 3
              i64.const 0
              i64.store offset=620 align=4
              local.get 3
              i32.const 4
              i32.store offset=616
              local.get 3
              i32.const 0
              i32.store8 offset=672
              local.get 3
              i64.const 0
              i64.store offset=664 align=4
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=648 align=4
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=632 align=4
              local.get 3
              i32.const -1
              i32.store offset=676
              local.get 3
              i32.const 0
              i32.store offset=692
              local.get 3
              i64.const 0
              i64.store offset=684 align=4
              local.get 3
              i32.const 4
              i32.store offset=680
              local.get 3
              i32.const 0
              i32.store8 offset=736
              local.get 3
              i64.const 0
              i64.store offset=728 align=4
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=712 align=4
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=696 align=4
              local.get 3
              i32.const -1
              i32.store offset=740
              local.get 3
              i32.const 0
              i32.store offset=756
              local.get 3
              i64.const 0
              i64.store offset=748 align=4
              local.get 3
              i32.const 4
              i32.store offset=744
              local.get 3
              i32.const 0
              i32.store8 offset=800
              local.get 3
              i64.const 0
              i64.store offset=792 align=4
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=776 align=4
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=760 align=4
              local.get 3
              i32.const -1
              i32.store offset=804
              local.get 3
              i32.const 0
              i32.store offset=820
              local.get 3
              i64.const 0
              i64.store offset=812 align=4
              local.get 3
              i32.const 4
              i32.store offset=808
              local.get 3
              i32.const 0
              i32.store8 offset=864
              local.get 3
              i64.const 0
              i64.store offset=856 align=4
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=840 align=4
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=824 align=4
              local.get 3
              i32.const -1
              i32.store offset=868
              local.get 3
              i32.const 0
              i32.store offset=884
              local.get 3
              i64.const 0
              i64.store offset=876 align=4
              local.get 3
              i32.const 4
              i32.store offset=872
              local.get 3
              i32.const 0
              i32.store8 offset=928
              local.get 3
              i64.const 0
              i64.store offset=920 align=4
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=904 align=4
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=888 align=4
              local.get 3
              i32.const -1
              i32.store offset=932
              local.get 3
              i32.const 0
              i32.store offset=948
              local.get 3
              i64.const 0
              i64.store offset=940 align=4
              local.get 3
              i32.const 4
              i32.store offset=936
              local.get 3
              i32.const 0
              i32.store8 offset=992
              local.get 3
              i64.const 0
              i64.store offset=984 align=4
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=968 align=4
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=952 align=4
              local.get 3
              i32.const -1
              i32.store offset=996
              local.get 3
              i32.const 0
              i32.store offset=1012
              local.get 3
              i64.const 0
              i64.store offset=1004 align=4
              local.get 3
              i32.const 4
              i32.store offset=1000
              local.get 3
              i32.const 1056
              i32.add
              i32.const 0
              i32.store8
              local.get 3
              i32.const 1048
              i32.add
              i64.const 0
              i64.store align=4
              local.get 3
              i32.const 1032
              i32.add
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store align=4
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=1016 align=4
              local.get 3
              i32.const -1
              i32.store offset=1060
              local.get 3
              i32.const 1064
              i32.add
              local.tee 0
              i32.const 0
              i32.store offset=12
              local.get 0
              i64.const 0
              i64.store offset=4 align=4
              local.get 0
              i32.const 4
              i32.store
              local.get 3
              i32.const 1120
              i32.add
              i32.const 0
              i32.store8
              local.get 3
              i32.const 1112
              i32.add
              i64.const 0
              i64.store align=4
              local.get 3
              i32.const 1096
              i32.add
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store align=4
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=1080 align=4
              local.get 3
              i32.const -1
              i32.store offset=1124
              local.get 3
              i32.const 1128
              i32.add
              local.tee 0
              i32.const 0
              i32.store offset=12
              local.get 0
              i64.const 0
              i64.store offset=4 align=4
              local.get 0
              i32.const 4
              i32.store
              local.get 3
              i32.const 1184
              i32.add
              i32.const 0
              i32.store8
              local.get 3
              i32.const 1176
              i32.add
              i64.const 0
              i64.store align=4
              local.get 3
              i32.const 1160
              i32.add
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store align=4
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=1144 align=4
              local.get 3
              i32.const -1
              i32.store offset=1188
              local.get 3
              i32.const 1192
              i32.add
              local.tee 0
              i32.const 0
              i32.store offset=12
              local.get 0
              i64.const 0
              i64.store offset=4 align=4
              local.get 0
              i32.const 4
              i32.store
              local.get 3
              i32.const 1248
              i32.add
              i32.const 0
              i32.store8
              local.get 3
              i32.const 1240
              i32.add
              i64.const 0
              i64.store align=4
              local.get 3
              i32.const 1224
              i32.add
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store align=4
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=1208 align=4
              local.get 3
              i32.const -1
              i32.store offset=1252
              local.get 3
              i32.const 1256
              i32.add
              local.tee 0
              i32.const 0
              i32.store offset=12
              local.get 0
              i64.const 0
              i64.store offset=4 align=4
              local.get 0
              i32.const 4
              i32.store
              local.get 3
              i32.const 1312
              i32.add
              i32.const 0
              i32.store8
              local.get 3
              i32.const 1304
              i32.add
              i64.const 0
              i64.store align=4
              local.get 3
              i32.const 1288
              i32.add
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store align=4
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=1272 align=4
              local.get 3
              i32.const -1
              i32.store offset=1316
              local.get 3
              i32.const 1320
              i32.add
              local.tee 0
              i32.const 0
              i32.store offset=12
              local.get 0
              i64.const 0
              i64.store offset=4 align=4
              local.get 0
              i32.const 4
              i32.store
              local.get 3
              i32.const 1376
              i32.add
              i32.const 0
              i32.store8
              local.get 3
              i32.const 1368
              i32.add
              i64.const 0
              i64.store align=4
              local.get 3
              i32.const 1352
              i32.add
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store align=4
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=1336 align=4
              local.get 3
              i32.const -1
              i32.store offset=1380
              local.get 3
              i32.const 1384
              i32.add
              local.tee 0
              i32.const 0
              i32.store offset=12
              local.get 0
              i64.const 0
              i64.store offset=4 align=4
              local.get 0
              i32.const 4
              i32.store
              local.get 3
              i32.const 1440
              i32.add
              i32.const 0
              i32.store8
              local.get 3
              i32.const 1432
              i32.add
              i64.const 0
              i64.store align=4
              local.get 3
              i32.const 1416
              i32.add
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store align=4
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=1400 align=4
              local.get 3
              i32.const -1
              i32.store offset=1444
              local.get 3
              i32.const 1448
              i32.add
              local.tee 0
              i32.const 0
              i32.store offset=12
              local.get 0
              i64.const 0
              i64.store offset=4 align=4
              local.get 0
              i32.const 4
              i32.store
              local.get 3
              i32.const 1504
              i32.add
              i32.const 0
              i32.store8
              local.get 3
              i32.const 1496
              i32.add
              i64.const 0
              i64.store align=4
              local.get 3
              i32.const 1480
              i32.add
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store align=4
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=1464 align=4
              local.get 3
              i32.const -1
              i32.store offset=1508
              local.get 3
              i32.const 1512
              i32.add
              local.tee 0
              i32.const 0
              i32.store offset=12
              local.get 0
              i64.const 0
              i64.store offset=4 align=4
              local.get 0
              i32.const 4
              i32.store
              local.get 3
              i32.const 1568
              i32.add
              i32.const 0
              i32.store8
              local.get 3
              i32.const 1560
              i32.add
              i64.const 0
              i64.store align=4
              local.get 3
              i32.const 1544
              i32.add
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store align=4
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=1528 align=4
              local.get 3
              i32.const -1
              i32.store offset=1572
              local.get 3
              i32.const 1576
              i32.add
              local.tee 0
              i32.const 0
              i32.store offset=12
              local.get 0
              i64.const 0
              i64.store offset=4 align=4
              local.get 0
              i32.const 4
              i32.store
              local.get 3
              i64.const 0
              i64.store offset=1592 align=4
              local.get 1
              i32.const 1784
              i32.add
              i32.const 0
              i32.const 148
              memory.fill
              local.get 1
              local.get 2
              i32.load offset=4
              i32.load offset=8
              i32.store offset=96
              local.get 1
              local.get 1
              i32.load offset=168
              i32.const 67108864
              i32.and
              i32.store offset=168
              local.get 1
              local.get 1
              i32.load16_u offset=172
              i32.const 49152
              i32.and
              i32.store16 offset=172
              i32.const 104
              call $allocate_or_abort_207
              local.tee 3
              i32.const 4
              i32.store offset=4
              local.get 3
              i32.const 1
              i32.store8
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=8 align=4
              local.get 3
              i32.const 16843009
              i32.store offset=24
              local.get 3
              i32.const 0
              i32.store offset=29 align=1
              local.get 3
              i64.const 0
              i64.store offset=35 align=1
              local.get 3
              i32.const 126303
              i32.store offset=48
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=52 align=4
              local.get 3
              i32.const 1
              i32.store8 offset=28
              local.get 3
              i32.const 256
              i32.store16 offset=33 align=1
              local.get 3
              i32.const 256
              i32.store16 offset=43 align=1
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=68 align=4
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=84 align=4
              local.get 3
              i32.const 0
              i32.store offset=100
              local.get 1
              i32.load offset=12
              local.set 0
              local.get 1
              local.get 3
              i32.store offset=12
              local.get 0
              if  ;; label = @6
                local.get 0
                call $free
              end
              global.get 0
              i32.const 16
              i32.sub
              local.tee 15
              global.set 0
              local.get 2
              i32.load offset=12
              local.set 20
              local.get 1
              i32.const 0
              i32.store offset=124
              local.get 16
              i32.const 1632
              i32.add
              local.tee 8
              i32.const 36349
              local.get 1
              i32.const 124
              i32.add
              local.get 16
              i32.load offset=1628
              call_indirect (type 4)
              local.get 1
              i32.const 0
              i32.store offset=48
              local.get 8
              i32.const 34921
              local.get 1
              i32.const 48
              i32.add
              local.get 16
              i32.load offset=1628
              call_indirect (type 4)
              local.get 1
              local.get 1
              i32.load offset=20
              i32.const -57
              i32.and
              i32.const 56
              i32.const 0
              local.get 20
              i32.const 131071
              i32.gt_u
              local.tee 10
              select
              i32.or
              local.tee 0
              i32.store offset=20
              local.get 1
              i32.load8_u offset=91
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 1
                local.get 0
                i32.const -33
                i32.and
                i32.store offset=20
              end
              local.get 1
              local.get 1
              i32.load offset=168
              i32.const -7
              i32.and
              i32.store offset=168
              local.get 1
              local.get 1
              i32.load offset=16
              i32.const -385
              i32.and
              i32.store offset=16
              block  ;; label = @6
                local.get 1
                local.get 2
                i32.load offset=4
                i32.const 12
                i32.add
                i32.const 69415
                call $via_make_webgl_gr_context_307
                if (result i32)  ;; label = @7
                  i32.const 2
                else
                  local.get 2
                  i32.load offset=4
                  i32.const 12
                  i32.add
                  i32.const 41494
                  call $via_make_webgl_gr_context_307
                  i32.eqz
                  br_if 1 (;@6;)
                  i32.const 1
                end
                i32.store offset=136
              end
              block  ;; label = @6
                local.get 2
                i32.const 44
                i32.const 20
                local.get 2
                i32.load offset=40
                i32.const 4
                i32.eq
                select
                i32.add
                i32.load
                local.tee 0
                i32.const 4
                i32.gt_u
                br_if 0 (;@6;)
                i32.const 1
                local.get 0
                i32.shl
                i32.const 21
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                local.get 1
                i32.load offset=16
                i32.const 1835008
                i32.or
                i32.store offset=16
              end
              i32.const 40
              local.set 7
              i32.const 512
              local.set 4
              block  ;; label = @6
                local.get 20
                i32.const 131071
                i32.gt_u
                br_if 0 (;@6;)
                i32.const 0
                local.set 4
                local.get 2
                i32.load offset=4
                i32.const 12
                i32.add
                i32.const 31337
                call $via_make_webgl_gr_context_307
                br_if 0 (;@6;)
                i32.const 40
                i32.const 32
                local.get 2
                i32.load offset=4
                i32.const 12
                i32.add
                i32.const 31340
                call $via_make_webgl_gr_context_307
                select
                local.set 7
              end
              local.get 1
              local.get 7
              local.get 1
              i32.load offset=168
              i32.const -67109945
              i32.and
              i32.or
              i32.store offset=168
              local.get 1
              local.get 1
              i32.load offset=16
              i32.const -513
              i32.and
              local.get 4
              i32.or
              i32.store offset=16
              local.get 2
              i32.load offset=4
              i32.const 12
              i32.add
              i32.const 48145
              call $via_make_webgl_gr_context_307
              local.set 0
              local.get 1
              local.get 1
              i32.load offset=16
              i32.const -134217729
              i32.and
              i32.store offset=16
              local.get 1
              local.get 1
              i32.load offset=20
              i32.const -129
              i32.and
              i32.store offset=20
              local.get 1
              local.get 1
              i32.load offset=168
              i32.const -34666497
              i32.and
              i32.const 2048
              i32.const 0
              local.get 0
              select
              i32.or
              i32.const 33554432
              i32.or
              i32.store offset=168
              local.get 1
              block (result i32)  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    i32.load offset=4
                    i32.const 12
                    i32.add
                    i32.const 35828
                    call $via_make_webgl_gr_context_307
                    i32.eqz
                    if  ;; label = @9
                      local.get 1
                      i32.load offset=20
                      local.set 4
                      br 1 (;@8;)
                    end
                    local.get 15
                    i32.const 0
                    i32.store
                    local.get 8
                    i32.const 33310
                    local.get 15
                    local.get 16
                    i32.load offset=1628
                    call_indirect (type 4)
                    local.get 1
                    i32.load offset=20
                    local.set 4
                    local.get 15
                    i32.load
                    i32.const 16
                    i32.and
                    br_if 1 (;@7;)
                  end
                  local.get 1
                  local.get 4
                  i32.const -8388609
                  i32.and
                  i32.store offset=20
                  i32.const 0
                  br 1 (;@6;)
                end
                local.get 1
                local.get 4
                i32.const 8388608
                i32.or
                i32.store offset=20
                i32.const 64
                i32.const 0
                local.get 2
                i32.load offset=40
                select
              end
              local.get 1
              i32.load offset=168
              i32.const -65
              i32.and
              i32.or
              i32.store offset=168
              global.get 0
              i32.const 16
              i32.sub
              local.tee 14
              global.set 0
              local.get 2
              i32.load offset=4
              local.set 0
              local.get 2
              i32.load offset=80
              local.set 3
              local.get 1
              i32.load offset=12
              local.tee 18
              i32.const 1
              i32.store8 offset=9
              local.get 18
              local.get 3
              i32.store offset=4
              local.get 18
              i32.const 0
              i32.store8 offset=73
              local.get 18
              local.get 3
              i32.const 3
              i32.gt_s
              i32.store8 offset=8
              i32.const 116605
              local.set 11
              i32.const 48
              local.set 5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 3
                        br_table 0 (;@10;) 3 (;@7;) 3 (;@7;) 3 (;@7;) 4 (;@6;) 3 (;@7;) 3 (;@7;) 1 (;@9;) 2 (;@8;) 3 (;@7;)
                      end
                      local.get 18
                      i32.const 120337
                      i32.store offset=48
                      i32.const 35685
                      local.set 11
                      i32.const 52
                      local.set 5
                      br 3 (;@6;)
                    end
                    i32.const 116588
                    local.set 11
                    br 2 (;@6;)
                  end
                  i32.const 116571
                  local.set 11
                  br 1 (;@6;)
                end
                i32.const 80182
                local.set 11
              end
              local.get 5
              local.get 18
              i32.add
              local.get 11
              i32.store
              block  ;; label = @6
                local.get 0
                i32.const 12
                i32.add
                i32.const 52384
                call $via_make_webgl_gr_context_307
                i32.eqz
                br_if 0 (;@6;)
                block  ;; label = @7
                  local.get 2
                  i32.load offset=80
                  i32.eqz
                  if  ;; label = @8
                    i32.const 52384
                    local.set 11
                    br 1 (;@7;)
                  end
                  local.get 2
                  i32.load offset=4
                  i32.const 12
                  i32.add
                  i32.const 105823
                  local.tee 11
                  call $via_make_webgl_gr_context_307
                  br_if 0 (;@7;)
                  local.get 2
                  i32.load offset=4
                  i32.const 12
                  i32.add
                  i32.const 105826
                  call $via_make_webgl_gr_context_307
                  i32.eqz
                  br_if 1 (;@6;)
                end
                local.get 18
                local.get 11
                i32.store offset=56
                local.get 18
                i32.const 1
                i32.store8 offset=20
              end
              local.get 18
              local.get 2
              i32.load offset=80
              local.tee 6
              i32.const 3
              i32.gt_s
              local.tee 11
              i32.store8 offset=23
              local.get 18
              local.get 11
              i32.store8 offset=74
              local.get 2
              i32.load offset=40
              local.set 3
              local.get 2
              i32.load offset=44
              local.set 0
              local.get 18
              local.get 6
              i32.const 6
              i32.gt_s
              i32.store8 offset=76
              local.get 18
              local.get 11
              i32.store8 offset=75
              i32.const 0
              local.set 5
              local.get 18
              local.get 11
              local.get 0
              i32.const 3
              i32.ne
              i32.and
              local.get 11
              local.get 3
              i32.const 3
              i32.eq
              select
              i32.store8 offset=23
              local.get 14
              i64.const 0
              i64.store offset=8 align=4
              local.get 14
              i32.const 0
              i32.store offset=4
              local.get 16
              i32.const 1872
              i32.add
              local.tee 6
              i32.const 35632
              i32.const 36338
              local.get 14
              i32.const 8
              i32.add
              local.tee 3
              local.get 14
              i32.const 4
              i32.add
              local.tee 0
              local.get 16
              i32.load offset=1868
              call_indirect (type 9)
              local.get 18
              block (result i32)  ;; label = @6
                i32.const 0
                local.get 14
                i32.load offset=8
                i32.const 127
                i32.lt_s
                br_if 0 (;@6;)
                drop
                i32.const 0
                local.get 14
                i32.load offset=12
                i32.const 127
                i32.lt_s
                br_if 0 (;@6;)
                drop
                i32.const 0
                local.get 14
                i32.load offset=4
                i32.const 23
                i32.lt_s
                br_if 0 (;@6;)
                drop
                local.get 14
                i64.const 0
                i64.store offset=8 align=4
                local.get 14
                i32.const 0
                i32.store offset=4
                local.get 6
                i32.const 35633
                i32.const 36338
                local.get 3
                local.get 0
                local.get 16
                i32.load offset=1868
                call_indirect (type 9)
                local.get 14
                i32.load offset=8
                i32.const 126
                i32.gt_s
                local.get 14
                i32.load offset=12
                i32.const 126
                i32.gt_s
                i32.and
                local.get 14
                i32.load offset=4
                i32.const 22
                i32.gt_s
                i32.and
              end
              i32.store8
              local.get 14
              i64.const 0
              i64.store offset=8 align=4
              local.get 14
              i32.const 0
              i32.store offset=4
              local.get 6
              i32.const 35632
              i32.const 36337
              local.get 14
              i32.const 8
              i32.add
              local.tee 3
              local.get 14
              i32.const 4
              i32.add
              local.tee 0
              local.get 16
              i32.load offset=1868
              call_indirect (type 9)
              block  ;; label = @6
                local.get 14
                i32.load offset=8
                i32.const 127
                i32.lt_s
                br_if 0 (;@6;)
                local.get 14
                i32.load offset=12
                i32.const 127
                i32.lt_s
                br_if 0 (;@6;)
                local.get 14
                i32.load offset=4
                i32.const 23
                i32.lt_s
                br_if 0 (;@6;)
                local.get 14
                i64.const 0
                i64.store offset=8 align=4
                local.get 14
                i32.const 0
                i32.store offset=4
                local.get 6
                i32.const 35633
                i32.const 36337
                local.get 3
                local.get 0
                local.get 16
                i32.load offset=1868
                call_indirect (type 9)
                local.get 14
                i32.load offset=8
                i32.const 126
                i32.gt_s
                local.get 14
                i32.load offset=12
                i32.const 126
                i32.gt_s
                i32.and
                local.get 14
                i32.load offset=4
                i32.const 22
                i32.gt_s
                i32.and
                local.set 5
              end
              local.get 18
              local.get 5
              i32.store8 offset=77
              local.get 2
              i32.const 48
              i32.const 24
              local.get 2
              i32.load offset=40
              i32.const 4
              i32.eq
              select
              i32.add
              i32.load
              local.set 0
              local.get 18
              i32.const 0
              i32.store8 offset=24
              local.get 18
              local.get 0
              i32.const 33
              i32.eq
              i32.store8 offset=78
              local.get 18
              local.get 2
              i32.load offset=80
              i32.const 2
              i32.gt_s
              i32.store8 offset=25
              local.get 14
              i32.const 16
              i32.add
              global.set 0
              local.get 1
              i32.load offset=12
              local.tee 12
              block (result i32)  ;; label = @6
                local.get 20
                i32.const 131071
                i32.le_u
                if  ;; label = @7
                  local.get 12
                  local.get 2
                  i32.load offset=4
                  i32.const 12
                  i32.add
                  i32.const 35685
                  call $via_make_webgl_gr_context_307
                  if (result i32)  ;; label = @8
                    i32.const 1
                  else
                    local.get 2
                    i32.load offset=4
                    i32.const 12
                    i32.add
                    i32.const 35688
                    call $via_make_webgl_gr_context_307
                  end
                  i32.store8 offset=11
                  local.get 2
                  i32.load offset=80
                  local.set 7
                  i32.const 0
                  br 1 (;@6;)
                end
                local.get 12
                i32.const 1
                i32.store8 offset=11
                local.get 2
                i32.load offset=80
                local.tee 7
                i32.const 3
                i32.gt_s
              end
              i32.store8 offset=12
              local.get 12
              local.get 7
              i32.const 3
              i32.gt_s
              local.tee 0
              i32.store8 offset=15
              local.get 12
              local.get 0
              i32.store8 offset=14
              local.get 12
              local.get 20
              i32.const 131071
              i32.gt_u
              i32.store8 offset=13
              local.get 2
              i32.load offset=4
              i32.const 12
              i32.add
              i32.const 39880
              call $via_make_webgl_gr_context_307
              if  ;; label = @6
                local.get 1
                local.get 1
                i32.load offset=16
                i32.const 4096
                i32.or
                i32.store offset=16
              end
              local.get 12
              i32.const 0
              i32.store8 offset=26
              local.get 12
              local.get 20
              i32.const 131072
              i32.lt_u
              local.tee 3
              i32.store8 offset=35
              local.get 15
              i32.const 0
              i32.store offset=12
              local.get 8
              i32.const 34930
              local.get 15
              i32.const 12
              i32.add
              local.get 16
              i32.load offset=1628
              call_indirect (type 4)
              local.get 12
              i32.const 32
              local.get 15
              i32.load offset=12
              local.tee 0
              local.get 0
              i32.const 32
              i32.ge_s
              select
              i32.store offset=100
              block  ;; label = @6
                local.get 9
                i32.load8_u offset=90
                br_if 0 (;@6;)
                local.get 1
                i32.load8_u offset=22
                i32.const 128
                i32.and
                br_if 0 (;@6;)
                local.get 1
                local.get 2
                i32.load offset=12
                i32.const 131071
                i32.gt_u
                i32.store offset=132
                local.get 1
                i32.const 100
                i32.add
                local.tee 0
                i32.const 1
                call $fn_408
                i32.const 25
                i32.store
                local.get 2
                i32.load offset=12
                i32.const 131072
                i32.lt_u
                br_if 0 (;@6;)
                local.get 0
                i32.const 1
                call $fn_408
                i32.const 27
                i32.store
              end
              local.get 3
              i32.eqz
              if  ;; label = @6
                local.get 1
                i32.const 104
                i32.store offset=180
              end
              local.get 1
              i32.const 0
              i32.store offset=32
              local.get 1
              i32.load offset=36
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 1
                i32.const 2147483647
                i32.store offset=36
              end
              local.get 1
              local.get 1
              i32.load offset=16
              i32.const -4
              i32.and
              i32.const 2
              i32.const 0
              local.get 20
              i32.const 131071
              i32.gt_u
              select
              local.get 10
              i32.or
              i32.or
              i32.store offset=16
              block  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  i32.load offset=4
                  i32.const 12
                  i32.add
                  i32.const 68842
                  call $via_make_webgl_gr_context_307
                  br_if 0 (;@7;)
                  local.get 2
                  i32.load offset=4
                  i32.const 12
                  i32.add
                  i32.const 68845
                  call $via_make_webgl_gr_context_307
                  br_if 0 (;@7;)
                  local.get 1
                  local.get 1
                  i32.load offset=16
                  i32.const -5
                  i32.and
                  i32.store offset=16
                  br 1 (;@6;)
                end
                local.get 1
                i32.const 0
                i32.store offset=128
                local.get 1
                local.get 1
                i32.load offset=16
                i32.const 4
                i32.or
                i32.store offset=16
                local.get 16
                i32.const 1612
                i32.add
                i32.const 34047
                local.get 1
                i32.const 128
                i32.add
                local.get 16
                i32.load offset=1608
                call_indirect (type 4)
              end
              local.get 1
              i32.const 0
              i32.store offset=52
              local.get 8
              i32.const 3379
              local.get 1
              i32.const 52
              i32.add
              local.get 16
              i32.load offset=1628
              call_indirect (type 4)
              local.get 1
              i32.const 0
              i32.store offset=40
              local.get 8
              i32.const 34024
              local.get 1
              i32.const 40
              i32.add
              local.get 16
              i32.load offset=1628
              call_indirect (type 4)
              local.get 1
              local.get 1
              i32.load offset=40
              local.tee 0
              i32.store offset=44
              local.get 2
              i32.const 44
              i32.const 20
              local.get 2
              i32.load offset=40
              i32.const 4
              i32.eq
              select
              i32.add
              i32.load
              i32.eqz
              if  ;; label = @6
                local.get 1
                i32.const 1
                i32.store8 offset=88
                local.get 1
                i32.const 4096
                local.get 0
                local.get 0
                i32.const 4096
                i32.ge_s
                select
                i32.store offset=44
              end
              local.get 2
              i32.load offset=4
              i32.const 12
              i32.add
              i32.const 41004
              call $via_make_webgl_gr_context_307
              local.set 0
              local.get 1
              local.get 1
              i32.load offset=16
              i32.const -33
              i32.and
              i32.const 32
              i32.const 0
              local.get 0
              select
              i32.or
              local.tee 0
              i32.store offset=16
              local.get 1
              local.get 0
              i32.const -9
              i32.and
              i32.const 8
              i32.const 0
              local.get 2
              i32.const 44
              i32.const 20
              local.get 2
              i32.load offset=40
              i32.const 4
              i32.eq
              select
              i32.add
              i32.load
              select
              i32.or
              i32.store offset=16
              local.get 2
              i32.load offset=4
              i32.const 12
              i32.add
              i32.const 36143
              call $via_make_webgl_gr_context_307
              if  ;; label = @6
                local.get 1
                i32.const 0
                i32.store offset=56
                local.get 8
                i32.const 36628
                local.get 1
                i32.const 56
                i32.add
                local.get 16
                i32.load offset=1628
                call_indirect (type 4)
              end
              local.get 1
              local.get 1
              i32.load offset=16
              i32.const -16777281
              i32.and
              local.get 2
              i32.load8_u offset=72
              i32.const 22
              i32.shl
              i32.or
              i32.const 16777280
              i32.const 16777216
              local.get 20
              i32.const 131071
              i32.gt_u
              select
              i32.or
              i32.store offset=16
              local.get 2
              i32.load offset=4
              i32.const 12
              i32.add
              i32.const 63140
              call $via_make_webgl_gr_context_307
              local.set 0
              local.get 1
              local.get 1
              i32.load offset=168
              i32.const -257
              i32.and
              i32.const 256
              i32.const 0
              local.get 0
              select
              i32.or
              i32.store offset=168
              local.get 1
              block (result i32)  ;; label = @6
                local.get 0
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i32.load offset=16
                  br 1 (;@6;)
                end
                local.get 2
                i32.load offset=4
                i32.const 12
                i32.add
                i32.const 63081
                call $via_make_webgl_gr_context_307
                local.set 3
                local.get 1
                i32.load offset=16
                local.tee 0
                local.get 3
                i32.eqz
                br_if 0 (;@6;)
                drop
                local.get 1
                i32.const 2
                i32.store offset=160
                local.get 0
                i32.const 1024
                i32.or
              end
              i32.const 2048
              i32.or
              local.tee 0
              i32.store offset=16
              local.get 1
              local.get 1
              i32.load offset=168
              i32.const -129
              i32.and
              i32.const 128
              i32.const 0
              local.get 20
              i32.const 131071
              i32.gt_u
              local.tee 3
              select
              i32.or
              local.tee 7
              i32.store offset=168
              local.get 2
              i32.load offset=40
              i32.const 2
              i32.eq
              if  ;; label = @6
                local.get 1
                i32.const 0
                i32.store offset=160
                local.get 1
                local.get 0
                i32.const -1025
                i32.and
                i32.store offset=16
                local.get 7
                i32.const -257
                i32.and
                local.set 7
              end
              local.get 1
              i32.const 1
              i32.store offset=152
              local.get 1
              i32.const 4194304
              i32.const 0
              local.get 3
              select
              local.tee 0
              local.get 7
              i32.const -4194305
              i32.and
              i32.or
              i32.store offset=168
              local.get 1
              local.get 1
              i32.load offset=20
              i32.const -1835009
              i32.and
              i32.const 262144
              i32.const 0
              local.get 3
              select
              i32.or
              local.get 0
              i32.const 2
              i32.shr_u
              i32.or
              i32.store offset=20
              local.get 2
              i32.load offset=4
              i32.const 12
              i32.add
              local.set 0
              block  ;; label = @6
                block  ;; label = @7
                  local.get 20
                  i32.const 131072
                  i32.ge_u
                  if  ;; label = @8
                    local.get 0
                    i32.const 106087
                    call $via_make_webgl_gr_context_307
                    br_if 1 (;@7;)
                    local.get 2
                    i32.load offset=4
                    i32.const 12
                    i32.add
                    i32.const 106084
                    call $via_make_webgl_gr_context_307
                    br_if 1 (;@7;)
                    br 2 (;@6;)
                  end
                  local.get 0
                  i32.const 24968
                  call $via_make_webgl_gr_context_307
                  br_if 0 (;@7;)
                  local.get 2
                  i32.load offset=4
                  i32.const 12
                  i32.add
                  i32.const 24965
                  call $via_make_webgl_gr_context_307
                  i32.eqz
                  br_if 1 (;@6;)
                end
                local.get 1
                i32.const 2
                i32.store offset=156
              end
              local.get 1
              i32.load offset=156
              if  ;; label = @6
                local.get 1
                local.get 1
                i32.load offset=80
                i32.const 1
                i32.or
                i32.store offset=80
              end
              local.get 1
              local.get 1
              i32.load offset=16
              i32.const -67108865
              i32.and
              i32.const 67108864
              i32.const 0
              local.get 20
              i32.const 131071
              i32.gt_u
              local.tee 3
              select
              i32.or
              i32.store offset=16
              local.get 1
              local.get 1
              i32.load offset=20
              local.tee 0
              i32.const 3
              i32.shl
              i32.const 2097152
              i32.and
              local.get 0
              i32.const -6291457
              i32.and
              i32.or
              i32.const 4194304
              i32.or
              i32.store offset=20
              block  ;; label = @6
                local.get 1
                i32.load offset=168
                local.tee 4
                i32.const 65536
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                local.get 15
                i32.const 0
                i32.store
                local.get 8
                i32.const 34814
                local.get 15
                local.get 16
                i32.load offset=1628
                call_indirect (type 4)
                local.get 15
                i32.load
                local.tee 0
                i32.const 0
                i32.gt_s
                if  ;; label = @7
                  local.get 1
                  i32.const 112
                  i32.add
                  local.get 0
                  call $via_make_webgl_gr_context_2102
                  local.get 1
                  i32.load offset=112
                  local.tee 0
                  i32.const 0
                  i32.store
                  local.get 8
                  i32.const 34815
                  local.get 0
                  local.get 16
                  i32.load offset=1628
                  call_indirect (type 4)
                  local.get 1
                  i32.load offset=168
                  local.set 4
                  br 1 (;@6;)
                end
                local.get 1
                i32.load offset=168
                i32.const -65537
                i32.and
                local.set 4
              end
              local.get 1
              local.get 4
              i32.const -786433
              i32.and
              i32.const 786432
              i32.const 0
              local.get 3
              select
              i32.or
              i32.store offset=168
              local.get 2
              i32.load offset=44
              local.tee 0
              local.get 2
              i32.load offset=20
              local.tee 3
              local.get 2
              i32.load offset=40
              local.tee 7
              i32.const 4
              i32.eq
              select
              if (result i32)  ;; label = @6
                local.get 0
              else
                local.get 1
                local.get 1
                i32.load offset=20
                i32.const 64
                i32.or
                i32.store offset=20
                local.get 2
                i32.load offset=40
                local.set 7
                local.get 2
                i32.load offset=20
                local.set 3
                local.get 2
                i32.load offset=44
              end
              local.get 3
              local.get 7
              i32.const 4
              i32.eq
              select
              i32.const 4
              i32.eq
              if  ;; label = @6
                local.get 1
                local.get 1
                i32.load offset=16
                i32.const 1073741824
                i32.or
                i32.store offset=16
              end
              local.get 15
              i32.const 0
              i32.store offset=7 align=1
              local.get 15
              i64.const 0
              i64.store
              local.get 9
              i32.load8_u offset=93
              i32.eqz
              if  ;; label = @6
                local.get 2
                i32.const 56
                i32.const 32
                local.get 2
                i32.load offset=40
                local.tee 3
                select
                i32.add
                i64.load
                local.set 25
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    i32.load offset=48
                    local.tee 5
                    local.get 2
                    i32.load offset=24
                    local.tee 7
                    local.get 3
                    i32.const 4
                    i32.eq
                    select
                    local.tee 0
                    i32.const 6
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 0
                    i32.const 7
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 1
                    i32.load8_u offset=85
                    i32.const 1
                    i32.and
                    i32.eqz
                    br_if 1 (;@7;)
                  end
                  local.get 1
                  i32.const 0
                  i32.store offset=136
                  local.get 2
                  i32.load offset=24
                  local.set 7
                  local.get 2
                  i32.load offset=48
                  local.set 5
                end
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    i32.const 44
                    i32.const 20
                    local.get 5
                    local.get 7
                    local.get 3
                    i32.const 4
                    i32.eq
                    select
                    i32.const 20
                    i32.eq
                    if (result i32)  ;; label = @9
                      local.get 1
                      local.get 1
                      i32.load offset=16
                      i32.const -129
                      i32.and
                      i32.store offset=16
                      local.get 2
                      i32.load offset=40
                    else
                      local.get 3
                    end
                    i32.const 4
                    i32.eq
                    local.tee 0
                    select
                    i32.add
                    i32.load
                    i32.const 4
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 2
                    i32.const 48
                    i32.const 24
                    local.get 0
                    select
                    i32.add
                    i32.load
                    local.tee 0
                    i32.const 33
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 0
                    br_if 1 (;@7;)
                  end
                  local.get 1
                  local.get 1
                  i32.load16_u offset=172
                  i32.const 16
                  i32.or
                  i32.store16 offset=172
                end
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    i32.load offset=12
                    i32.const 196607
                    i32.gt_u
                    br_if 0 (;@8;)
                    local.get 2
                    i32.const 48
                    i32.const 24
                    local.get 2
                    i32.load offset=40
                    local.tee 4
                    i32.const 4
                    i32.eq
                    select
                    i32.add
                    i32.load
                    local.tee 0
                    i32.const 33
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 0
                    br_if 1 (;@7;)
                  end
                  local.get 1
                  local.get 1
                  i32.load16_u offset=172
                  i32.const 32
                  i32.or
                  i32.store16 offset=172
                  local.get 2
                  i32.load offset=40
                  local.set 4
                end
                block  ;; label = @7
                  local.get 4
                  i32.const 2
                  i32.ne
                  br_if 0 (;@7;)
                  block  ;; label = @8
                    local.get 2
                    i32.load offset=20
                    i32.const 3
                    i32.eq
                    local.get 2
                    i32.load offset=44
                    i32.const 3
                    i32.eq
                    i32.or
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 2
                    i32.load offset=24
                    i32.const 27
                    i32.lt_s
                    br_if 0 (;@8;)
                    local.get 1
                    i32.const 1
                    i32.store offset=132
                    local.get 1
                    local.get 1
                    i32.load offset=16
                    i32.const -16385
                    i32.and
                    i32.store offset=16
                    br 1 (;@7;)
                  end
                  local.get 1
                  local.get 1
                  i32.load16_u offset=172
                  i32.const 64
                  i32.or
                  i32.store16 offset=172
                end
                local.get 1
                local.get 1
                i32.load16_u offset=172
                i32.const 64
                i32.or
                i32.store16 offset=172
                block  ;; label = @7
                  local.get 2
                  i32.const 48
                  i32.const 24
                  local.get 2
                  i32.load offset=40
                  local.tee 4
                  i32.const 4
                  i32.eq
                  select
                  i32.add
                  i32.load
                  i32.const 5
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 2
                  i64.load offset=32
                  i64.const 545460846593
                  i64.lt_u
                  br_if 0 (;@7;)
                  local.get 1
                  i32.const 0
                  i32.store offset=32
                  local.get 1
                  i64.const 0
                  i64.store offset=144 align=4
                  local.get 1
                  local.get 1
                  i32.load offset=20
                  i32.const -8
                  i32.and
                  i32.store offset=20
                  local.get 2
                  i32.load offset=40
                  local.set 4
                end
                local.get 4
                i32.const 1
                i32.sub
                i32.const 1
                i32.le_u
                if  ;; label = @7
                  local.get 1
                  local.get 1
                  i32.load offset=20
                  i32.const -17
                  i32.and
                  i32.store offset=20
                  local.get 2
                  i32.load offset=40
                  local.set 4
                end
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    i32.load offset=44
                    local.tee 0
                    local.get 2
                    i32.load offset=20
                    local.get 4
                    i32.const 4
                    i32.eq
                    select
                    i32.const 2
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 0
                    i32.const 2
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 2
                    i32.load offset=28
                    i32.const 6
                    i32.ne
                    br_if 1 (;@7;)
                  end
                  local.get 1
                  local.get 1
                  i32.load offset=20
                  i32.const 65536
                  i32.or
                  i32.store offset=20
                  local.get 2
                  i32.load offset=40
                  local.set 4
                end
                local.get 2
                i32.load offset=48
                local.tee 5
                local.get 2
                i32.load offset=24
                local.tee 7
                local.get 4
                i32.const 4
                i32.eq
                select
                i32.const 2
                i32.eq
                if  ;; label = @7
                  local.get 1
                  local.get 1
                  i32.load offset=16
                  i32.const -3
                  i32.and
                  i32.store offset=16
                  local.get 2
                  i32.load offset=48
                  local.set 5
                  local.get 2
                  i32.load offset=40
                  local.set 4
                  local.get 2
                  i32.load offset=24
                  local.set 7
                end
                block  ;; label = @7
                  local.get 5
                  local.get 7
                  local.get 4
                  i32.const 4
                  i32.eq
                  select
                  i32.const 16
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 2
                  i32.load offset=28
                  i32.const 2
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 1
                  i32.const 0
                  i32.store offset=32
                  local.get 1
                  i32.const 0
                  i32.store offset=144
                  local.get 1
                  i32.load offset=12
                  i32.const 0
                  i32.store8 offset=14
                end
                block  ;; label = @7
                  local.get 2
                  i32.load8_u offset=72
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 2
                  i32.load offset=12
                  i32.const 196608
                  i32.lt_u
                  br_if 0 (;@7;)
                  local.get 15
                  i32.const 257
                  i32.store16 offset=9 align=1
                  local.get 1
                  i32.const 0
                  i32.store offset=144
                  local.get 1
                  i32.const 0
                  i32.store offset=32
                  local.get 1
                  local.get 1
                  i32.load offset=20
                  i32.const -3
                  i32.and
                  i32.store offset=20
                  local.get 2
                  i32.load offset=40
                  local.set 4
                end
                local.get 2
                i32.const 48
                i32.const 24
                local.get 4
                i32.const 4
                i32.eq
                select
                i32.add
                i32.load
                i32.const 10
                i32.sub
                i32.const 2
                i32.le_u
                if  ;; label = @7
                  local.get 1
                  i32.const 0
                  i32.store offset=132
                  local.get 1
                  local.get 1
                  i32.load offset=16
                  i32.const -16385
                  i32.and
                  i32.store offset=16
                end
                local.get 2
                i32.load offset=28
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 1
                  i32.load offset=132
                  i32.const 3
                  i32.sub
                  i32.const 1
                  i32.le_u
                  if  ;; label = @8
                    i32.const 1
                    local.set 4
                    block  ;; label = @9
                      local.get 2
                      i32.load offset=12
                      i32.const 196607
                      i32.gt_u
                      br_if 0 (;@9;)
                      local.get 2
                      i32.load offset=4
                      i32.const 12
                      i32.add
                      i32.const 60730
                      call $via_make_webgl_gr_context_307
                      br_if 0 (;@9;)
                      local.get 2
                      i32.load offset=4
                      i32.const 12
                      i32.add
                      i32.const 60766
                      call $via_make_webgl_gr_context_307
                      local.set 4
                    end
                    local.get 1
                    local.get 4
                    i32.store offset=132
                  end
                  local.get 1
                  local.get 1
                  i32.load offset=16
                  i32.const -16385
                  i32.and
                  i32.store offset=16
                end
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      i32.load offset=48
                      local.tee 5
                      local.get 2
                      i32.load offset=24
                      local.tee 7
                      local.get 2
                      i32.load offset=40
                      local.tee 4
                      i32.const 4
                      i32.eq
                      select
                      i32.const 2
                      i32.sub
                      br_table 1 (;@8;) 2 (;@7;) 1 (;@8;) 0 (;@9;) 2 (;@7;)
                    end
                    local.get 2
                    i32.load8_u offset=72
                    br_if 1 (;@7;)
                  end
                  local.get 1
                  local.get 1
                  i32.load offset=16
                  i32.const 536870912
                  i32.or
                  i32.store offset=16
                  local.get 2
                  i32.load offset=24
                  local.set 7
                  local.get 2
                  i32.load offset=48
                  local.set 5
                  local.get 2
                  i32.load offset=40
                  local.set 4
                end
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 5
                    local.get 7
                    local.get 4
                    i32.const 4
                    i32.eq
                    select
                    i32.const 36
                    i32.sub
                    br_table 0 (;@8;) 1 (;@7;) 0 (;@8;) 1 (;@7;)
                  end
                  local.get 1
                  local.get 1
                  i32.load offset=16
                  i32.const 536870912
                  i32.or
                  i32.store offset=16
                  local.get 2
                  i32.load offset=40
                  local.set 4
                end
                block  ;; label = @7
                  local.get 2
                  i32.const 48
                  i32.const 24
                  local.get 4
                  i32.const 2
                  i32.eq
                  if (result i32)  ;; label = @8
                    local.get 1
                    local.get 1
                    i32.load offset=16
                    i32.const 536870912
                    i32.or
                    i32.store offset=16
                    local.get 2
                    i32.load offset=40
                  else
                    local.get 4
                  end
                  i32.const 4
                  i32.eq
                  select
                  i32.add
                  i32.load
                  i32.const -2
                  i32.and
                  i32.const 6
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 2
                  i64.load offset=32
                  i64.const 940597837824
                  i64.gt_u
                  br_if 0 (;@7;)
                  local.get 1
                  local.get 1
                  i32.load offset=16
                  i32.const -2147483648
                  i32.or
                  i32.store offset=16
                  local.get 2
                  i64.load offset=32
                  i64.const 622770257919
                  i64.gt_u
                  br_if 0 (;@7;)
                  local.get 1
                  local.get 1
                  i32.load offset=168
                  i32.const 1073741824
                  i32.or
                  i32.store offset=168
                end
                local.get 1
                i32.load8_u offset=89
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 1
                  local.get 1
                  i32.load offset=16
                  i32.const -1610612736
                  i32.or
                  i32.store offset=16
                end
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      i32.load offset=48
                      local.tee 4
                      local.get 2
                      i32.load offset=24
                      local.tee 7
                      local.get 2
                      i32.load offset=40
                      local.tee 5
                      i32.const 4
                      i32.eq
                      select
                      i32.const 33
                      i32.sub
                      br_table 1 (;@8;) 2 (;@7;) 2 (;@7;) 2 (;@7;) 2 (;@7;) 2 (;@7;) 2 (;@7;) 2 (;@7;) 2 (;@7;) 0 (;@9;) 2 (;@7;)
                    end
                    local.get 2
                    i32.load offset=68
                    i32.const 33
                    i32.ne
                    br_if 1 (;@7;)
                  end
                  local.get 1
                  local.get 1
                  i32.load offset=20
                  i32.const 16384
                  i32.or
                  i32.store offset=20
                  local.get 2
                  i32.load offset=24
                  local.set 7
                  local.get 2
                  i32.load offset=48
                  local.set 4
                  local.get 2
                  i32.load offset=40
                  local.set 5
                end
                block  ;; label = @7
                  local.get 4
                  local.get 7
                  local.get 5
                  i32.const 4
                  i32.eq
                  select
                  i32.const 5
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 2
                  i64.load offset=32
                  i64.const 227633266689
                  i64.lt_u
                  br_if 0 (;@7;)
                  local.get 1
                  local.get 1
                  i32.load16_u offset=172
                  i32.const 1
                  i32.or
                  i32.store16 offset=172
                  local.get 2
                  i32.load offset=24
                  local.set 7
                  local.get 2
                  i32.load offset=48
                  local.set 4
                  local.get 2
                  i32.load offset=40
                  local.set 5
                end
                block  ;; label = @7
                  local.get 1
                  block (result i32)  ;; label = @8
                    block  ;; label = @9
                      local.get 25
                      i64.const 98784378879
                      i64.gt_u
                      br_if 0 (;@9;)
                      local.get 4
                      local.get 7
                      local.get 5
                      i32.const 4
                      i32.eq
                      select
                      i32.const 4
                      i32.ne
                      br_if 0 (;@9;)
                      i32.const 999
                      br 1 (;@8;)
                    end
                    local.get 1
                    i32.load8_u offset=86
                    i32.const 1
                    i32.ne
                    br_if 1 (;@7;)
                    i32.const 67108864
                  end
                  i32.store offset=176
                end
                local.get 2
                i32.load offset=48
                local.tee 7
                local.get 2
                i32.load offset=24
                local.tee 11
                local.get 5
                i32.const 4
                i32.eq
                select
                i32.const 4
                i32.eq
                if  ;; label = @7
                  local.get 1
                  local.get 1
                  i32.load16_u offset=172
                  i32.const 8
                  i32.or
                  i32.store16 offset=172
                  local.get 1
                  local.get 1
                  i32.load offset=20
                  i32.const -25
                  i32.and
                  i32.store offset=20
                  local.get 2
                  i32.load offset=48
                  local.set 7
                  local.get 2
                  i32.load offset=40
                  local.set 5
                  local.get 2
                  i32.load offset=24
                  local.set 11
                end
                local.get 1
                i32.load offset=168
                local.set 4
                local.get 7
                local.get 11
                local.get 5
                i32.const 4
                i32.eq
                select
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  local.get 4
                  i32.const -1073741824
                  i32.or
                  local.tee 4
                  i32.store offset=168
                end
                block  ;; label = @7
                  local.get 4
                  i32.const 8192
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  i32.load8_u offset=72
                  i32.const 1
                  i32.and
                  br_if 0 (;@7;)
                  block  ;; label = @8
                    local.get 9
                    i32.load8_u offset=85
                    br_if 0 (;@8;)
                    local.get 2
                    i32.const 44
                    i32.const 20
                    local.get 2
                    i32.load offset=40
                    i32.const 4
                    i32.eq
                    select
                    i32.add
                    i32.load
                    i32.const 3
                    i32.sub
                    br_table 0 (;@8;) 1 (;@7;) 1 (;@7;) 0 (;@8;) 1 (;@7;)
                  end
                  local.get 1
                  local.get 4
                  i32.const 134217728
                  i32.or
                  local.tee 4
                  i32.store offset=168
                end
                local.get 2
                i32.const 44
                i32.const 20
                local.get 2
                i32.load offset=40
                local.tee 0
                i32.const 4
                i32.eq
                select
                i32.add
                i32.load
                i32.const 4
                i32.eq
                if (result i32)  ;; label = @7
                  local.get 1
                  local.get 4
                  i32.const 536870912
                  i32.or
                  local.tee 4
                  i32.store offset=168
                  local.get 2
                  i32.load offset=40
                else
                  local.get 0
                end
                i32.const 1
                i32.sub
                i32.const 1
                i32.le_u
                if  ;; label = @7
                  local.get 1
                  i32.const 0
                  i32.store offset=160
                  local.get 1
                  local.get 4
                  i32.const -257
                  i32.and
                  local.tee 4
                  i32.store offset=168
                  local.get 1
                  local.get 1
                  i32.load offset=16
                  i32.const -1025
                  i32.and
                  i32.store offset=16
                end
                local.get 2
                i32.load8_u offset=73
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 1
                  local.get 1
                  i32.load offset=16
                  i32.const -513
                  i32.and
                  i32.store offset=16
                end
                block  ;; label = @7
                  local.get 4
                  i32.const 256
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 1
                  i32.load offset=16
                  local.tee 0
                  i32.const 512
                  i32.and
                  br_if 0 (;@7;)
                  local.get 1
                  i32.const 0
                  i32.store offset=160
                  local.get 1
                  local.get 0
                  i32.const -1537
                  i32.and
                  i32.store offset=16
                  local.get 1
                  local.get 4
                  i32.const -257
                  i32.and
                  i32.store offset=168
                end
                local.get 2
                i32.load offset=48
                local.tee 3
                local.get 2
                i32.load offset=24
                local.tee 7
                local.get 2
                i32.load offset=40
                local.tee 6
                i32.const 4
                i32.eq
                local.tee 0
                select
                i32.const -2
                i32.and
                i32.const 8
                i32.eq
                if (result i32)  ;; label = @7
                  local.get 12
                  i32.const 0
                  i32.store8 offset=16
                  local.get 2
                  i32.load offset=24
                  local.set 7
                  local.get 2
                  i32.load offset=48
                else
                  local.get 3
                end
                local.get 7
                local.get 0
                select
                i32.eqz
                if  ;; label = @7
                  local.get 12
                  i32.const 0
                  i32.store16 offset=27 align=1
                end
                local.get 2
                i32.load offset=44
                local.tee 11
                local.get 2
                i32.load offset=20
                local.tee 5
                local.get 6
                i32.const 4
                i32.eq
                local.tee 0
                select
                i32.const 3
                i32.eq
                if  ;; label = @7
                  local.get 12
                  i32.const 1
                  i32.store8 offset=29
                  local.get 2
                  i32.load offset=20
                  local.set 5
                  local.get 2
                  i32.load offset=44
                  local.set 11
                end
                local.get 11
                local.get 5
                local.get 0
                select
                i32.const 3
                i32.eq
                if  ;; label = @7
                  local.get 12
                  i32.const 1
                  i32.store8 offset=32
                end
                block  ;; label = @7
                  local.get 12
                  i32.load8_u offset=16
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 2
                  i32.const 44
                  i32.const 20
                  local.get 6
                  i32.const 4
                  i32.eq
                  select
                  i32.add
                  i32.load
                  i32.const 4
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 12
                  i32.const 1
                  i32.store8 offset=80
                end
                local.get 2
                i32.load offset=48
                local.tee 5
                local.get 2
                i32.load offset=24
                local.tee 7
                local.get 6
                i32.const 4
                i32.eq
                local.tee 0
                select
                i32.const 35
                i32.eq
                if  ;; label = @7
                  local.get 12
                  i32.const 1
                  i32.store8 offset=81
                  local.get 2
                  i32.load offset=48
                  local.set 5
                  local.get 2
                  i32.load offset=24
                  local.set 7
                end
                local.get 5
                local.get 7
                local.get 0
                select
                local.tee 0
                i32.const 33
                i32.eq
                if (result i32)  ;; label = @7
                  local.get 1
                  i32.load offset=12
                  i32.const 1
                  i32.store8 offset=83
                  local.get 2
                  i32.load offset=48
                  local.tee 5
                  local.get 2
                  i32.load offset=24
                  local.tee 7
                  local.get 6
                  i32.const 4
                  i32.eq
                  select
                else
                  local.get 0
                end
                i32.const -8
                i32.and
                i32.const 8
                i32.eq
                if  ;; label = @7
                  local.get 12
                  i32.const 1
                  i32.store8 offset=38
                  local.get 2
                  i32.load offset=48
                  local.set 5
                  local.get 2
                  i32.load offset=24
                  local.set 7
                end
                local.get 5
                local.get 7
                local.get 6
                i32.const 4
                i32.eq
                local.tee 0
                select
                i32.const 5
                i32.eq
                if (result i32)  ;; label = @7
                  local.get 12
                  i32.const 0
                  i32.store8 offset=34
                  local.get 2
                  i32.load offset=24
                  local.set 7
                  local.get 2
                  i32.load offset=48
                else
                  local.get 5
                end
                local.get 7
                local.get 0
                select
                local.tee 5
                i32.eqz
                if  ;; label = @7
                  local.get 12
                  i32.const 0
                  i32.store8 offset=34
                  local.get 2
                  i32.const 48
                  i32.const 24
                  local.get 6
                  i32.const 4
                  i32.eq
                  select
                  i32.add
                  i32.load
                  local.set 5
                end
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 5
                    i32.const 5
                    i32.sub
                    br_table 0 (;@8;) 1 (;@7;) 0 (;@8;) 1 (;@7;)
                  end
                  local.get 12
                  i32.const 1
                  i32.store8 offset=82
                  local.get 2
                  i32.const 48
                  i32.const 24
                  local.get 6
                  i32.const 4
                  i32.eq
                  select
                  i32.add
                  i32.load
                  local.set 5
                end
                local.get 2
                i32.load offset=28
                local.set 0
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 5
                    i32.const 6
                    i32.sub
                    i32.const 4
                    i32.lt_u
                    br_if 0 (;@8;)
                    local.get 0
                    i32.const 2
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 11
                    i32.const 3
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 2
                    i32.load8_u offset=72
                    i32.const 1
                    i32.and
                    br_if 0 (;@8;)
                    local.get 2
                    i32.const 44
                    i32.const 20
                    local.get 6
                    i32.const 4
                    i32.eq
                    select
                    i32.add
                    i32.load
                    br_if 1 (;@7;)
                  end
                  local.get 1
                  i32.const 0
                  i32.store offset=24
                  local.get 12
                  i32.const 0
                  i32.store offset=68
                end
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 0
                    i32.const 1
                    i32.eq
                    if  ;; label = @9
                      local.get 2
                      i64.load offset=32
                      i64.const 1447403978752
                      i64.lt_u
                      br_if 1 (;@8;)
                    end
                    local.get 6
                    i32.const 4
                    i32.ne
                    br_if 1 (;@7;)
                    local.get 2
                    i32.load offset=52
                    i32.const 1
                    i32.ne
                    br_if 1 (;@7;)
                    local.get 2
                    i64.load offset=56
                    i64.const 1447403978751
                    i64.gt_u
                    br_if 1 (;@7;)
                  end
                  local.get 1
                  i32.load offset=24
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 1
                  i32.const 0
                  i32.store offset=24
                  local.get 12
                  i32.const 0
                  i32.store offset=68
                end
                block  ;; label = @7
                  local.get 1
                  i32.load8_u offset=84
                  i32.const 1
                  i32.eq
                  if  ;; label = @8
                    local.get 1
                    i32.const 0
                    i32.store offset=24
                    local.get 12
                    i32.const 0
                    i32.store offset=68
                    br 1 (;@7;)
                  end
                  local.get 1
                  i32.load offset=24
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 0
                      i32.const 1
                      i32.eq
                      if  ;; label = @10
                        local.get 2
                        i64.load offset=32
                        i64.const 1524713390080
                        i64.lt_u
                        br_if 1 (;@9;)
                      end
                      local.get 6
                      i32.const 4
                      i32.ne
                      br_if 1 (;@8;)
                      local.get 2
                      i32.load offset=52
                      i32.const 1
                      i32.ne
                      br_if 1 (;@8;)
                      local.get 2
                      i64.load offset=56
                      i64.const 1524713390079
                      i64.gt_u
                      br_if 1 (;@8;)
                    end
                    local.get 1
                    local.get 1
                    i32.load offset=28
                    i32.const 384
                    i32.or
                    i32.store offset=28
                  end
                  local.get 2
                  i32.const 44
                  i32.const 20
                  local.get 6
                  i32.const 4
                  i32.eq
                  select
                  i32.add
                  i32.load
                  br_if 0 (;@7;)
                  local.get 1
                  local.get 1
                  i32.load offset=28
                  i32.const 256
                  i32.or
                  i32.store offset=28
                end
                block  ;; label = @7
                  local.get 2
                  i32.const 48
                  i32.const 24
                  local.get 6
                  i32.const 4
                  i32.eq
                  select
                  i32.add
                  i32.load
                  local.tee 0
                  i32.const 14
                  i32.gt_u
                  br_if 0 (;@7;)
                  i32.const 1
                  local.get 0
                  i32.shl
                  i32.const 19200
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 1
                  local.get 1
                  i32.load16_u offset=172
                  i32.const 128
                  i32.or
                  i32.store16 offset=172
                end
                block  ;; label = @7
                  local.get 2
                  i32.load offset=4
                  i32.const 12
                  i32.add
                  i32.const 52384
                  call $via_make_webgl_gr_context_307
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  i32.load offset=80
                  i32.const 4
                  i32.lt_s
                  br_if 0 (;@7;)
                  local.get 12
                  i32.load8_u offset=20
                  br_if 0 (;@7;)
                  local.get 12
                  i32.const 1
                  i32.store8 offset=20
                  local.get 12
                  i32.const 105823
                  i32.store offset=60
                  local.get 12
                  i32.const 52384
                  i32.store offset=56
                end
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    i32.const 44
                    i32.const 20
                    local.get 2
                    i32.load offset=40
                    local.tee 4
                    i32.const 4
                    i32.eq
                    select
                    i32.add
                    i32.load
                    i32.const 3
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 2
                    i32.load offset=64
                    i32.const 3
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 2
                    i32.load offset=48
                    local.tee 5
                    local.get 2
                    i32.load offset=24
                    local.tee 7
                    local.get 4
                    i32.const 4
                    i32.eq
                    select
                    i32.const 5
                    i32.sub
                    local.tee 0
                    i32.const 30
                    i32.le_u
                    i32.const 0
                    i32.const 1
                    local.get 0
                    i32.shl
                    i32.const 1073741831
                    i32.and
                    select
                    br_if 0 (;@8;)
                    local.get 4
                    i32.const 1
                    i32.ne
                    br_if 1 (;@7;)
                  end
                  local.get 1
                  local.get 1
                  i32.load offset=20
                  i32.const 256
                  i32.or
                  i32.store offset=20
                  local.get 2
                  i32.load offset=24
                  local.set 7
                  local.get 2
                  i32.load offset=48
                  local.set 5
                  local.get 2
                  i32.load offset=40
                  local.set 4
                end
                block  ;; label = @7
                  local.get 25
                  i64.const 4295950335
                  i64.gt_u
                  br_if 0 (;@7;)
                  local.get 5
                  local.get 7
                  local.get 4
                  i32.const 4
                  i32.eq
                  select
                  i32.const 4
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 1
                  local.get 1
                  i32.load offset=20
                  i32.const 256
                  i32.or
                  i32.store offset=20
                  local.get 2
                  i32.load offset=24
                  local.set 7
                  local.get 2
                  i32.load offset=48
                  local.set 5
                  local.get 2
                  i32.load offset=40
                  local.set 4
                end
                local.get 5
                local.get 7
                local.get 4
                i32.const 4
                i32.eq
                select
                i32.const 4
                i32.eq
                if  ;; label = @7
                  local.get 1
                  local.get 1
                  i32.load offset=20
                  i32.const -5
                  i32.and
                  i32.store offset=20
                  local.get 2
                  i32.load offset=48
                  local.set 5
                  local.get 2
                  i32.load offset=40
                  local.set 4
                  local.get 2
                  i32.load offset=24
                  local.set 7
                end
                local.get 4
                i32.const 4
                i32.eq
                local.set 0
                block  ;; label = @7
                  local.get 25
                  i64.const 4295950335
                  i64.gt_u
                  br_if 0 (;@7;)
                  local.get 5
                  local.get 7
                  local.get 0
                  select
                  i32.const 4
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 1
                  i32.load offset=12
                  i32.const 1
                  i32.store8 offset=39
                  local.get 2
                  i32.load offset=24
                  local.set 7
                  local.get 2
                  i32.load offset=48
                  local.set 5
                end
                local.get 5
                local.get 7
                local.get 0
                select
                i32.const 4
                i32.eq
                if  ;; label = @7
                  local.get 1
                  local.get 1
                  i32.load16_u offset=172
                  i32.const 4
                  i32.or
                  i32.store16 offset=172
                  local.get 12
                  i32.const 1
                  i32.store8 offset=82
                  local.get 2
                  i32.load offset=40
                  local.set 4
                end
                block  ;; label = @7
                  local.get 2
                  i32.const 44
                  i32.const 20
                  local.get 4
                  i32.const 4
                  i32.eq
                  local.tee 0
                  select
                  i32.add
                  i32.load
                  i32.const 4
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 2
                  i32.load offset=80
                  i32.const 8
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 12
                  i32.const 0
                  i32.store8 offset=18
                end
                local.get 2
                i32.const 48
                i32.const 24
                local.get 0
                select
                i32.add
                i32.load
                i32.const -2
                i32.and
                i32.const 6
                i32.eq
                if  ;; label = @7
                  local.get 1
                  local.get 1
                  i32.load offset=168
                  i32.const -16777217
                  i32.and
                  i32.store offset=168
                  local.get 2
                  i32.load offset=40
                  local.set 4
                end
                local.get 15
                local.get 2
                i32.load8_u offset=72
                local.get 2
                i32.load offset=12
                i32.const 196608
                i32.lt_u
                i32.and
                i32.store8 offset=1
                local.get 15
                block (result i32)  ;; label = @7
                  local.get 2
                  i32.const 48
                  i32.const 24
                  local.get 4
                  i32.const 4
                  i32.eq
                  local.tee 0
                  select
                  i32.add
                  i32.load
                  i32.const 21
                  i32.ne
                  if  ;; label = @8
                    i32.const 0
                    local.get 2
                    i32.const 44
                    i32.const 20
                    local.get 0
                    select
                    i32.add
                    i32.load
                    i32.const 4
                    i32.ne
                    br_if 1 (;@7;)
                    drop
                  end
                  local.get 4
                  i32.eqz
                end
                i32.store8 offset=3
                local.get 2
                i32.load offset=28
                i32.const 5
                i32.eq
                if  ;; label = @7
                  local.get 12
                  i32.const 1
                  i32.store8 offset=36
                end
                local.get 1
                i32.load offset=168
                local.set 5
                local.get 2
                i32.const 48
                i32.const 24
                local.get 4
                i32.const 4
                i32.eq
                select
                i32.add
                i32.load
                i32.const 5
                i32.eq
                if  ;; label = @7
                  local.get 1
                  local.get 5
                  i32.const -2097153
                  i32.and
                  local.tee 5
                  i32.store offset=168
                end
                block  ;; label = @7
                  local.get 5
                  i32.const 2097152
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 16
                  i32.load offset=4088
                  if  ;; label = @8
                    local.get 16
                    i32.load offset=4108
                    br_if 1 (;@7;)
                  end
                  local.get 1
                  local.get 5
                  i32.const -2097153
                  i32.and
                  i32.store offset=168
                end
                local.get 2
                i32.load offset=40
                local.tee 0
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 15
                  i32.const 1
                  i32.store8 offset=6
                end
                block  ;; label = @7
                  local.get 2
                  i32.load offset=44
                  local.tee 3
                  local.get 2
                  i32.load offset=20
                  local.get 0
                  i32.const 4
                  i32.eq
                  local.tee 0
                  select
                  i32.const 3
                  i32.ne
                  local.get 3
                  i32.const 3
                  i32.ne
                  i32.and
                  br_if 0 (;@7;)
                  block  ;; label = @8
                    local.get 2
                    i32.const 48
                    i32.const 24
                    local.get 0
                    select
                    i32.add
                    i32.load
                    i32.const 27
                    i32.lt_s
                    br_if 0 (;@8;)
                    local.get 9
                    i32.load8_u offset=99
                    i32.const 1
                    i32.and
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 1
                    i32.load offset=132
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 1
                    local.get 1
                    i32.load offset=20
                    i32.const 32768
                    i32.or
                    i32.store offset=20
                    br 1 (;@7;)
                  end
                  local.get 1
                  i32.const 0
                  i32.store offset=132
                  local.get 1
                  local.get 1
                  i32.load offset=16
                  i32.const -16385
                  i32.and
                  i32.store offset=16
                end
                local.get 1
                i32.load offset=168
                local.set 4
                block  ;; label = @7
                  local.get 2
                  i32.load offset=40
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 2
                  i32.load offset=44
                  i32.const 6
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 1
                  local.get 4
                  i32.const -65537
                  i32.and
                  local.tee 4
                  i32.store offset=168
                end
                local.get 4
                i32.const 1073741824
                i32.and
                if  ;; label = @7
                  local.get 1
                  local.get 1
                  i32.load offset=16
                  i32.const -9
                  i32.and
                  i32.store offset=16
                end
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    i32.load offset=48
                    local.tee 5
                    local.get 2
                    i32.load offset=24
                    local.tee 7
                    local.get 2
                    i32.load offset=40
                    local.tee 4
                    i32.const 4
                    i32.eq
                    select
                    i32.const 11
                    i32.sub
                    br_table 0 (;@8;) 1 (;@7;) 1 (;@7;) 0 (;@8;) 1 (;@7;)
                  end
                  local.get 2
                  i64.load offset=32
                  i64.const 2452426326015
                  i64.gt_u
                  br_if 0 (;@7;)
                  local.get 1
                  local.get 1
                  i32.load offset=20
                  i32.const 4096
                  i32.or
                  i32.store offset=20
                  local.get 2
                  i32.load offset=24
                  local.set 7
                  local.get 2
                  i32.load offset=48
                  local.set 5
                  local.get 2
                  i32.load offset=40
                  local.set 4
                end
                local.get 2
                i32.load offset=28
                local.set 11
                block  ;; label = @7
                  local.get 5
                  local.get 7
                  local.get 4
                  i32.const 4
                  i32.eq
                  select
                  i32.const 4
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 25
                  i64.const 4296015871
                  i64.gt_u
                  br_if 0 (;@7;)
                  local.get 11
                  i32.const 6
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 1
                  i32.load offset=12
                  i32.const 0
                  i32.store8 offset=11
                  local.get 2
                  i32.load offset=28
                  local.set 11
                end
                local.get 2
                i32.const 44
                i32.const 20
                local.get 4
                i32.const 4
                i32.eq
                select
                i32.add
                i32.load
                i32.const 2
                i32.ne
                local.get 11
                i32.const 6
                i32.ne
                i32.and
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i32.const 1
                  i32.store8 offset=87
                end
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 11
                      i32.const 4
                      i32.ne
                      if  ;; label = @10
                        local.get 2
                        i32.load offset=48
                        local.tee 5
                        local.get 2
                        i32.load offset=24
                        local.tee 7
                        local.get 4
                        i32.const 4
                        i32.eq
                        select
                        local.tee 3
                        i32.const 5
                        i32.ne
                        br_if 1 (;@9;)
                        local.get 11
                        i32.const 3
                        i32.eq
                        br_if 2 (;@8;)
                        br 3 (;@7;)
                      end
                      local.get 15
                      i32.const 1
                      i32.store8 offset=8
                      local.get 2
                      i32.load offset=48
                      local.tee 5
                      local.get 2
                      i32.load offset=24
                      local.tee 7
                      local.get 4
                      i32.const 4
                      i32.eq
                      select
                      local.tee 3
                      i32.const 5
                      i32.eq
                      br_if 2 (;@7;)
                    end
                    local.get 3
                    i32.const 34
                    i32.ne
                    br_if 1 (;@7;)
                  end
                  local.get 1
                  local.get 1
                  i32.load16_u offset=172
                  i32.const 256
                  i32.or
                  i32.store16 offset=172
                  local.get 2
                  i32.load offset=24
                  local.set 7
                  local.get 2
                  i32.load offset=48
                  local.set 5
                  local.get 2
                  i32.load offset=40
                  local.set 4
                end
                local.get 2
                i64.load offset=32
                local.set 25
                local.get 2
                i32.load offset=28
                local.set 3
                block  ;; label = @7
                  local.get 5
                  local.get 7
                  local.get 4
                  i32.const 4
                  i32.eq
                  select
                  i32.const 35
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 3
                  i32.const 7
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 25
                  i64.const 4296671231
                  i64.gt_u
                  br_if 0 (;@7;)
                  local.get 1
                  local.get 1
                  i32.load16_u offset=172
                  i32.const 512
                  i32.or
                  i32.store16 offset=172
                  local.get 2
                  i64.load offset=32
                  local.set 25
                  local.get 2
                  i32.load offset=28
                  local.set 3
                  local.get 2
                  i32.load offset=24
                  local.set 7
                  local.get 2
                  i32.load offset=48
                  local.set 5
                  local.get 2
                  i32.load offset=40
                  local.set 4
                end
                block  ;; label = @7
                  local.get 5
                  local.get 7
                  local.get 4
                  i32.const 4
                  i32.eq
                  select
                  i32.const 34
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 3
                  i32.const 7
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 25
                  i64.const 4296212479
                  i64.gt_u
                  br_if 0 (;@7;)
                  local.get 1
                  local.get 1
                  i32.load offset=16
                  i32.const -5
                  i32.and
                  i32.store offset=16
                  local.get 2
                  i32.load offset=24
                  local.set 7
                  local.get 2
                  i32.load offset=48
                  local.set 5
                  local.get 2
                  i32.load offset=40
                  local.set 4
                end
                block  ;; label = @7
                  local.get 5
                  local.get 7
                  local.get 4
                  i32.const 4
                  i32.eq
                  select
                  i32.const 42
                  i32.ne
                  br_if 0 (;@7;)
                  block  ;; label = @8
                    local.get 2
                    i32.load offset=68
                    i32.const 7
                    i32.sub
                    br_table 0 (;@8;) 1 (;@7;) 1 (;@7;) 1 (;@7;) 1 (;@7;) 1 (;@7;) 0 (;@8;) 1 (;@7;)
                  end
                  local.get 1
                  local.get 1
                  i32.load16_u offset=172
                  i32.const 2048
                  i32.or
                  i32.store16 offset=172
                  local.get 2
                  i32.load offset=24
                  local.set 7
                  local.get 2
                  i32.load offset=48
                  local.set 5
                  local.get 2
                  i32.load offset=40
                  local.set 4
                end
                block  ;; label = @7
                  local.get 5
                  local.get 7
                  local.get 4
                  i32.const 4
                  i32.eq
                  select
                  i32.const 33
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 2
                  i64.load offset=32
                  i64.const 8590020028
                  i64.lt_u
                  br_if 0 (;@7;)
                  local.get 1
                  local.get 1
                  i32.load16_u offset=172
                  i32.const 4096
                  i32.or
                  i32.store16 offset=172
                  local.get 2
                  i32.load offset=40
                  local.set 4
                end
                local.get 2
                i32.load offset=44
                local.set 0
                block  ;; label = @7
                  local.get 1
                  block (result i32)  ;; label = @8
                    block  ;; label = @9
                      local.get 4
                      br_if 0 (;@9;)
                      local.get 0
                      local.get 2
                      i32.load offset=20
                      local.get 4
                      i32.const 4
                      i32.eq
                      select
                      i32.const 3
                      i32.ne
                      br_if 0 (;@9;)
                      i32.const 1
                      br 1 (;@8;)
                    end
                    local.get 0
                    i32.const 3
                    i32.ne
                    br_if 1 (;@7;)
                    i32.const 2
                  end
                  i32.store offset=164
                end
                local.get 2
                i32.const 48
                i32.const 24
                local.get 4
                i32.const 4
                i32.eq
                select
                i32.add
                i32.load
                i32.const -2
                i32.and
                i32.const 34
                i32.eq
                if  ;; label = @7
                  local.get 12
                  i32.const 0
                  i32.store8 offset=18
                end
              end
              local.get 1
              i32.load offset=132
              local.set 3
              local.get 15
              i32.load8_u offset=4
              local.set 0
              local.get 2
              i32.load offset=12
              local.set 18
              local.get 1
              i32.const 1784
              i32.add
              i32.const 0
              i32.const 148
              memory.fill
              local.get 1
              v128.const i32x4 0x00008058 0x00001908 0x00001401 0x00000005
              v128.store offset=264 align=4
              local.get 1
              i32.const 1
              i32.store offset=252
              local.get 1
              i32.const 2
              i32.store offset=308
              local.get 1
              i32.const 6408
              i32.const 32856
              local.get 18
              i32.const 131072
              i32.lt_u
              local.tee 6
              local.get 0
              i32.or
              local.tee 14
              i32.const 1
              i32.and
              local.tee 0
              select
              i32.store offset=260
              local.get 1
              i32.const 6
              i32.const 2
              local.get 3
              select
              local.tee 11
              i32.const 17
              i32.or
              local.tee 20
              local.get 11
              i32.const 25
              i32.or
              local.get 0
              select
              i32.store offset=248
              i32.const 44
              call $allocate_or_abort_207
              local.tee 0
              i32.const 839922192
              i32.store offset=12 align=2
              local.get 0
              i64.const 0
              i64.store offset=4 align=4
              local.get 0
              i32.const 2
              i32.store
              local.get 0
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=16 align=4
              local.get 0
              i64.const 0
              i64.store offset=36 align=4
              local.get 0
              i32.const 839922192
              i32.store offset=32 align=2
              local.get 1
              i32.load offset=304
              local.set 8
              local.get 1
              local.get 0
              i32.const 4
              i32.add
              local.tee 5
              i32.store offset=304
              local.get 8
              if  ;; label = @6
                local.get 8
                i32.const 4
                i32.sub
                local.tee 3
                i32.load
                local.tee 0
                if  ;; label = @7
                  local.get 8
                  local.get 0
                  i32.const 20
                  i32.mul
                  i32.add
                  local.set 4
                  loop  ;; label = @8
                    local.get 4
                    i32.const 8
                    i32.sub
                    local.tee 0
                    i32.load
                    local.set 10
                    local.get 0
                    i32.const 0
                    i32.store
                    local.get 10
                    if  ;; label = @9
                      local.get 10
                      call $free
                    end
                    local.get 4
                    i32.const 20
                    i32.sub
                    local.tee 4
                    local.get 8
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 3
                call $free
                local.get 1
                i32.load offset=304
                local.set 5
              end
              local.get 5
              i64.const 12884901893
              i64.store align=4
              local.get 1
              i32.const 1
              i32.store offset=1804
              local.get 5
              i32.const 2
              i32.store offset=16
              i32.const 40
              call $allocate_or_abort_207
              local.tee 4
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store align=4
              local.get 4
              i64.const 0
              i64.store offset=32 align=4
              local.get 4
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=16 align=4
              local.get 5
              i32.load offset=12
              local.set 0
              local.get 5
              local.get 4
              i32.store offset=12
              local.get 0
              if  ;; label = @6
                local.get 0
                call $free
                local.get 5
                i32.load offset=12
                local.set 4
                local.get 1
                i32.load offset=304
                local.set 5
              end
              local.get 4
              i32.const 0
              i32.store offset=28
              local.get 4
              i64.const 21994527522825
              i64.store offset=20 align=4
              local.get 4
              v128.const i32x4 0x00000005 0x00001401 0x00001908 0x00001908
              v128.store align=4
              local.get 15
              i32.load8_u offset=6
              local.set 0
              local.get 4
              i32.const 1
              i32.store8 offset=36
              local.get 4
              i32.const 0
              i32.const 32993
              local.get 0
              select
              i32.store offset=32
              local.get 5
              i32.const 1
              i32.store offset=36
              local.get 5
              i32.const 21008
              i32.store16 offset=28
              local.get 5
              i64.const 4294967303
              i64.store offset=20 align=4
              i32.const 20
              call $allocate_or_abort_207
              local.tee 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store align=4
              local.get 3
              i32.const 0
              i32.store offset=16
              local.get 5
              i32.load offset=32
              local.set 0
              local.get 5
              local.get 3
              i32.store offset=32
              local.get 0
              if (result i32)  ;; label = @6
                local.get 0
                call $free
                local.get 5
                i32.load offset=32
              else
                local.get 3
              end
              v128.const i32x4 0x00000007 0x00001401 0x00001908 0x00001908
              v128.store align=4
              local.get 1
              v128.const i32x4 0x00008229 0x00001903 0x00001401 0x0000001f
              v128.store offset=328 align=4
              local.get 1
              i32.const 1
              i32.store offset=316
              local.get 15
              i32.load8_u offset=7
              local.get 2
              i32.load offset=12
              i32.const 131072
              i32.lt_u
              i32.or
              local.tee 0
              i32.const 1
              i32.and
              i32.eqz
              if  ;; label = @6
                local.get 1
                local.get 1
                i32.load offset=312
                local.get 20
                i32.or
                i32.store offset=312
              end
              local.get 1
              local.get 14
              i32.const 1
              i32.and
              if (result i32)  ;; label = @6
                i32.const 6403
              else
                local.get 1
                local.get 1
                i32.load offset=312
                i32.const 8
                i32.or
                i32.store offset=312
                i32.const 33321
              end
              i32.store offset=324
              local.get 0
              i32.const 1
              i32.and
              i32.eqz
              if  ;; label = @6
                local.get 1
                i32.const 3
                i32.store offset=372
                i32.const 64
                call $allocate_or_abort_207
                local.tee 0
                i32.const 839922192
                i32.store offset=12 align=2
                local.get 0
                i64.const 0
                i64.store offset=4 align=4
                local.get 0
                i32.const 3
                i32.store
                local.get 0
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=16 align=4
                local.get 0
                i32.const 839922192
                i32.store offset=32 align=2
                local.get 0
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=36 align=4
                local.get 0
                i64.const 0
                i64.store offset=56 align=4
                local.get 0
                i32.const 839922192
                i32.store offset=52 align=2
                local.get 1
                i32.load offset=368
                local.set 8
                local.get 1
                local.get 0
                i32.const 4
                i32.add
                local.tee 7
                i32.store offset=368
                local.get 8
                if  ;; label = @7
                  local.get 8
                  i32.const 4
                  i32.sub
                  local.tee 3
                  i32.load
                  local.tee 0
                  if  ;; label = @8
                    local.get 8
                    local.get 0
                    i32.const 20
                    i32.mul
                    i32.add
                    local.set 4
                    loop  ;; label = @9
                      local.get 4
                      i32.const 8
                      i32.sub
                      local.tee 0
                      i32.load
                      local.set 10
                      local.get 0
                      i32.const 0
                      i32.store
                      local.get 10
                      if  ;; label = @10
                        local.get 10
                        call $free
                      end
                      local.get 4
                      i32.const 20
                      i32.sub
                      local.tee 4
                      local.get 8
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 3
                  call $free
                  local.get 1
                  i32.load offset=368
                  local.set 7
                end
                local.get 7
                i64.const 12884901919
                i64.store align=4
                local.get 1
                i32.const 2
                i32.store offset=1908
                local.get 7
                i32.const 2
                i32.store offset=16
                i32.const 40
                call $allocate_or_abort_207
                local.tee 4
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store align=4
                local.get 4
                i64.const 0
                i64.store offset=32 align=4
                local.get 4
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=16 align=4
                local.get 7
                i32.load offset=12
                local.set 0
                local.get 7
                local.get 4
                i32.store offset=12
                local.get 0
                if  ;; label = @7
                  local.get 0
                  call $free
                  local.get 7
                  i32.load offset=12
                  local.set 4
                  local.get 1
                  i32.load offset=368
                  local.set 7
                end
                local.get 4
                v128.const i32x4 0x0000001d 0x00001401 0x00000000 0x00001908
                v128.store offset=20 align=4
                local.get 4
                i32.const 1
                i32.store8 offset=16
                local.get 4
                v128.const i32x4 0x0000001f 0x00001401 0x00001903 0x00001903
                v128.store align=4
                local.get 7
                i32.const 1145242692
                i32.store offset=28
                local.get 7
                i64.const 12884901889
                i64.store offset=20 align=4
                local.get 1
                i32.const 2
                i32.store offset=1788
                local.get 7
                i32.const 2
                i32.store offset=36
                i32.const 40
                call $allocate_or_abort_207
                local.tee 4
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store align=4
                local.get 4
                i64.const 0
                i64.store offset=32 align=4
                local.get 4
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=16 align=4
                local.get 7
                i32.load offset=32
                local.set 0
                local.get 7
                local.get 4
                i32.store offset=32
                local.get 0
                if  ;; label = @7
                  local.get 0
                  call $free
                  local.get 7
                  i32.load offset=32
                  local.set 4
                  local.get 1
                  i32.load offset=368
                  local.set 7
                end
                local.get 4
                v128.const i32x4 0x0000001a 0x00001401 0x00000000 0x00001908
                v128.store offset=20 align=4
                local.get 4
                i32.const 1
                i32.store8 offset=16
                local.get 4
                v128.const i32x4 0x00000001 0x00001401 0x00001903 0x00001903
                v128.store align=4
                local.get 7
                i32.const 20480
                i32.store16 offset=48
                local.get 7
                i64.const 4294967311
                i64.store offset=40 align=4
                local.get 1
                i32.const 2
                i32.store offset=1844
                local.get 7
                i32.const 2
                i32.store offset=56
                i32.const 40
                call $allocate_or_abort_207
                local.tee 4
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store align=4
                local.get 4
                i64.const 0
                i64.store offset=32 align=4
                local.get 4
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=16 align=4
                local.get 7
                i32.load offset=52
                local.set 0
                local.get 7
                local.get 4
                i32.store offset=52
                local.get 0
                if  ;; label = @7
                  local.get 0
                  call $free
                  local.get 7
                  i32.load offset=52
                  local.set 4
                end
                local.get 4
                v128.const i32x4 0x0000001c 0x00001401 0x00000000 0x00001908
                v128.store offset=20 align=4
                local.get 4
                i32.const 1
                i32.store8 offset=16
                local.get 4
                v128.const i32x4 0x0000000f 0x00001401 0x00001903 0x00001903
                v128.store align=4
              end
              local.get 1
              i32.const 1
              i32.store offset=404
              local.get 1
              i64.const 4294967313
              i64.store offset=376 align=4
              local.get 1
              i32.const 1
              i32.store offset=436
              local.get 1
              v128.const i32x4 0x00001906 0x0000803c 0x00001906 0x00001401
              v128.store offset=388 align=4
              i32.const 24
              call $allocate_or_abort_207
              local.tee 0
              i64.const 0
              i64.store offset=16 align=4
              local.get 0
              i32.const 839922192
              i32.store offset=12 align=2
              local.get 0
              i64.const 0
              i64.store offset=4 align=4
              local.get 0
              i32.const 1
              i32.store
              local.get 1
              i32.load offset=432
              local.set 8
              local.get 1
              local.get 0
              i32.const 4
              i32.add
              local.tee 5
              i32.store offset=432
              local.get 8
              if  ;; label = @6
                local.get 8
                i32.const 4
                i32.sub
                local.tee 3
                i32.load
                local.tee 0
                if  ;; label = @7
                  local.get 8
                  local.get 0
                  i32.const 20
                  i32.mul
                  i32.add
                  local.set 4
                  loop  ;; label = @8
                    local.get 4
                    i32.const 8
                    i32.sub
                    local.tee 0
                    i32.load
                    local.set 10
                    local.get 0
                    i32.const 0
                    i32.store
                    local.get 10
                    if  ;; label = @9
                      local.get 10
                      call $free
                    end
                    local.get 4
                    i32.const 20
                    i32.sub
                    local.tee 4
                    local.get 8
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 3
                call $free
                local.get 1
                i32.load offset=432
                local.set 5
              end
              local.get 5
              i64.const 12884901889
              i64.store align=4
              local.get 1
              i32.load offset=1788
              i32.eqz
              if  ;; label = @6
                local.get 1
                i32.const 3
                i32.store offset=1788
              end
              local.get 5
              i32.const 2
              i32.store offset=16
              i32.const 40
              call $allocate_or_abort_207
              local.tee 4
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store align=4
              local.get 4
              i64.const 0
              i64.store offset=32 align=4
              local.get 4
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=16 align=4
              local.get 5
              i32.load offset=12
              local.set 0
              local.get 5
              local.get 4
              i32.store offset=12
              local.get 0
              if  ;; label = @6
                local.get 0
                call $free
                local.get 5
                i32.load offset=12
                local.set 4
              end
              local.get 4
              v128.const i32x4 0x00000005 0x00001401 0x00000000 0x00001908
              v128.store offset=20 align=4
              local.get 4
              i32.const 1
              i32.store8 offset=16
              local.get 4
              v128.const i32x4 0x00000001 0x00001401 0x00001906 0x00001906
              v128.store align=4
              local.get 1
              i32.const 15
              i32.store offset=468
              local.get 1
              i64.const 4294967313
              i64.store offset=440 align=4
              local.get 1
              i32.const 1
              i32.store offset=500
              local.get 1
              v128.const i32x4 0x00001909 0x00008040 0x00001909 0x00001401
              v128.store offset=452 align=4
              i32.const 24
              call $allocate_or_abort_207
              local.tee 0
              i64.const 0
              i64.store offset=16 align=4
              local.get 0
              i32.const 839922192
              i32.store offset=12 align=2
              local.get 0
              i64.const 0
              i64.store offset=4 align=4
              local.get 0
              i32.const 1
              i32.store
              local.get 1
              i32.load offset=496
              local.set 8
              local.get 1
              local.get 0
              i32.const 4
              i32.add
              local.tee 5
              i32.store offset=496
              local.get 8
              if  ;; label = @6
                local.get 8
                i32.const 4
                i32.sub
                local.tee 3
                i32.load
                local.tee 0
                if  ;; label = @7
                  local.get 8
                  local.get 0
                  i32.const 20
                  i32.mul
                  i32.add
                  local.set 4
                  loop  ;; label = @8
                    local.get 4
                    i32.const 8
                    i32.sub
                    local.tee 0
                    i32.load
                    local.set 10
                    local.get 0
                    i32.const 0
                    i32.store
                    local.get 10
                    if  ;; label = @9
                      local.get 10
                      call $free
                    end
                    local.get 4
                    i32.const 20
                    i32.sub
                    local.tee 4
                    local.get 8
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 3
                call $free
                local.get 1
                i32.load offset=496
                local.set 5
              end
              local.get 5
              i64.const 4294967311
              i64.store align=4
              local.get 1
              i32.load offset=1844
              i32.eqz
              if  ;; label = @6
                local.get 1
                i32.const 4
                i32.store offset=1844
              end
              local.get 5
              i32.const 2
              i32.store offset=16
              i32.const 40
              call $allocate_or_abort_207
              local.tee 4
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store align=4
              local.get 4
              i64.const 0
              i64.store offset=32 align=4
              local.get 4
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=16 align=4
              local.get 5
              i32.load offset=12
              local.set 0
              local.get 5
              local.get 4
              i32.store offset=12
              local.get 0
              if  ;; label = @6
                local.get 0
                call $free
                local.get 5
                i32.load offset=12
                local.set 4
              end
              local.get 4
              v128.const i32x4 0x00000005 0x00001401 0x00000000 0x00001908
              v128.store offset=20 align=4
              local.get 4
              v128.const i32x4 0x0000000f 0x00001401 0x00001909 0x00000000
              v128.store align=4
              local.get 1
              i32.const 16
              i32.store offset=532
              local.get 1
              i64.const 4294967313
              i64.store offset=504 align=4
              local.get 1
              i32.const 1
              i32.store offset=564
              local.get 1
              v128.const i32x4 0x0000190a 0x00008045 0x0000190a 0x00001401
              v128.store offset=516 align=4
              i32.const 24
              call $allocate_or_abort_207
              local.tee 0
              i64.const 0
              i64.store offset=16 align=4
              local.get 0
              i32.const 839922192
              i32.store offset=12 align=2
              local.get 0
              i64.const 0
              i64.store offset=4 align=4
              local.get 0
              i32.const 1
              i32.store
              local.get 1
              i32.load offset=560
              local.set 8
              local.get 1
              local.get 0
              i32.const 4
              i32.add
              local.tee 5
              i32.store offset=560
              local.get 8
              if  ;; label = @6
                local.get 8
                i32.const 4
                i32.sub
                local.tee 3
                i32.load
                local.tee 0
                if  ;; label = @7
                  local.get 8
                  local.get 0
                  i32.const 20
                  i32.mul
                  i32.add
                  local.set 4
                  loop  ;; label = @8
                    local.get 4
                    i32.const 8
                    i32.sub
                    local.tee 0
                    i32.load
                    local.set 10
                    local.get 0
                    i32.const 0
                    i32.store
                    local.get 10
                    if  ;; label = @9
                      local.get 10
                      call $free
                    end
                    local.get 4
                    i32.const 20
                    i32.sub
                    local.tee 4
                    local.get 8
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 3
                call $free
                local.get 1
                i32.load offset=560
                local.set 5
              end
              local.get 5
              i64.const 4294967312
              i64.store align=4
              local.get 1
              i32.load offset=1848
              i32.eqz
              if  ;; label = @6
                local.get 1
                i32.const 5
                i32.store offset=1848
              end
              local.get 5
              i32.const 2
              i32.store offset=16
              i32.const 40
              call $allocate_or_abort_207
              local.tee 4
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store align=4
              local.get 4
              i64.const 0
              i64.store offset=32 align=4
              local.get 4
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=16 align=4
              local.get 5
              i32.load offset=12
              local.set 0
              local.get 5
              local.get 4
              i32.store offset=12
              local.get 0
              if  ;; label = @6
                local.get 0
                call $free
                local.get 5
                i32.load offset=12
                local.set 4
              end
              local.get 4
              v128.const i32x4 0x00000005 0x00001401 0x00000000 0x00001908
              v128.store offset=20 align=4
              local.get 4
              v128.const i32x4 0x00000010 0x00001401 0x0000190a 0x00000000
              v128.store align=4
              local.get 1
              i32.const 9
              i32.store offset=596
              local.get 1
              i64.const 21994527555809
              i64.store offset=588 align=4
              local.get 1
              i32.const 1
              i32.store offset=572
              local.get 1
              i32.const 32993
              i32.const 6408
              local.get 2
              i32.load offset=4
              i32.const 12
              i32.add
              i32.const 105053
              call $via_make_webgl_gr_context_307
              select
              i32.store offset=580
              local.get 1
              i32.load8_u offset=568
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 1
                i32.const 3
                i32.store offset=628
                i32.const 64
                call $allocate_or_abort_207
                local.tee 0
                i32.const 839922192
                i32.store offset=12 align=2
                local.get 0
                i64.const 0
                i64.store offset=4 align=4
                local.get 0
                i32.const 3
                i32.store
                local.get 0
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=16 align=4
                local.get 0
                i32.const 839922192
                i32.store offset=32 align=2
                local.get 0
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=36 align=4
                local.get 0
                i64.const 0
                i64.store offset=56 align=4
                local.get 0
                i32.const 839922192
                i32.store offset=52 align=2
                local.get 1
                i32.load offset=624
                local.set 8
                local.get 1
                local.get 0
                i32.const 4
                i32.add
                local.tee 7
                i32.store offset=624
                local.get 8
                if  ;; label = @7
                  local.get 8
                  i32.const 4
                  i32.sub
                  local.tee 3
                  i32.load
                  local.tee 0
                  if  ;; label = @8
                    local.get 8
                    local.get 0
                    i32.const 20
                    i32.mul
                    i32.add
                    local.set 4
                    loop  ;; label = @9
                      local.get 4
                      i32.const 8
                      i32.sub
                      local.tee 0
                      i32.load
                      local.set 10
                      local.get 0
                      i32.const 0
                      i32.store
                      local.get 10
                      if  ;; label = @10
                        local.get 10
                        call $free
                      end
                      local.get 4
                      i32.const 20
                      i32.sub
                      local.tee 4
                      local.get 8
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 3
                  call $free
                  local.get 1
                  i32.load offset=624
                  local.set 7
                end
                local.get 7
                i64.const 12884901897
                i64.store align=4
                local.get 1
                i32.const 6
                i32.store offset=1820
                local.get 7
                i32.const 2
                i32.store offset=16
                i32.const 40
                call $allocate_or_abort_207
                local.tee 4
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store align=4
                local.get 4
                i64.const 0
                i64.store offset=32 align=4
                local.get 4
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=16 align=4
                local.get 7
                i32.load offset=12
                local.set 0
                local.get 7
                local.get 4
                i32.store offset=12
                local.get 0
                if  ;; label = @7
                  local.get 0
                  call $free
                  local.get 7
                  i32.load offset=12
                  local.set 4
                  local.get 1
                  i32.load offset=624
                  local.set 7
                end
                local.get 4
                i32.const 32993
                i32.store offset=8
                local.get 4
                i64.const 21994527522825
                i64.store align=4
                local.get 15
                i32.load8_u offset=6
                local.set 0
                local.get 4
                v128.const i32x4 0x00000005 0x00001401 0x00000000 0x00001908
                v128.store offset=20 align=4
                local.get 4
                i32.const 1
                i32.store8 offset=16
                local.get 4
                i32.const 0
                i32.const 32993
                local.get 0
                select
                i32.store offset=12
                local.get 7
                i32.const 1
                i32.store offset=36
                local.get 7
                i32.const 21008
                i32.store16 offset=28
                local.get 7
                i64.const 4294967303
                i64.store offset=20 align=4
                i32.const 20
                call $allocate_or_abort_207
                local.tee 4
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store align=4
                local.get 4
                i32.const 0
                i32.store offset=16
                local.get 7
                i32.load offset=32
                local.set 0
                local.get 7
                local.get 4
                i32.store offset=32
                local.get 0
                if  ;; label = @7
                  local.get 0
                  call $free
                  local.get 7
                  i32.load offset=32
                  local.set 4
                  local.get 1
                  i32.load offset=624
                  local.set 7
                end
                local.get 4
                v128.const i32x4 0x00000007 0x00001401 0x00000000 0x00001908
                v128.store align=4
                local.get 7
                i32.const 21008
                i32.store16 offset=48
                local.get 7
                i64.const 4294967306
                i64.store offset=40 align=4
                local.get 1
                i32.const 6
                i32.store offset=1824
                local.get 7
                i32.const 2
                i32.store offset=56
                i32.const 40
                call $allocate_or_abort_207
                local.tee 4
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store align=4
                local.get 4
                i64.const 0
                i64.store offset=32 align=4
                local.get 4
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=16 align=4
                local.get 7
                i32.load offset=52
                local.set 0
                local.get 7
                local.get 4
                i32.store offset=52
                local.get 0
                if  ;; label = @7
                  local.get 0
                  call $free
                  local.get 7
                  i32.load offset=52
                  local.set 4
                end
                local.get 4
                i32.const 32993
                i32.store offset=8
                local.get 4
                i64.const 21994527522826
                i64.store align=4
                local.get 15
                i32.load8_u offset=6
                local.set 0
                local.get 4
                v128.const i32x4 0x00000007 0x00001401 0x00000000 0x00001908
                v128.store offset=20 align=4
                local.get 4
                i32.const 1
                i32.store8 offset=16
                local.get 4
                i32.const 0
                i32.const 32993
                local.get 0
                select
                i32.store offset=12
              end
              local.get 1
              i32.const 2
              i32.store offset=660
              local.get 1
              i32.const 1
              i32.store offset=636
              local.get 1
              i32.const 1
              i32.store offset=692
              local.get 1
              v128.const i32x4 0x00001907 0x00008d62 0x00001907 0x00008363
              v128.store offset=644 align=4
              local.get 1
              local.get 20
              i32.store offset=632
              i32.const 24
              call $allocate_or_abort_207
              local.tee 0
              i64.const 0
              i64.store offset=16 align=4
              local.get 0
              i32.const 839922192
              i32.store offset=12 align=2
              local.get 0
              i64.const 0
              i64.store offset=4 align=4
              local.get 0
              i32.const 1
              i32.store
              local.get 1
              i32.load offset=688
              local.set 8
              local.get 1
              local.get 0
              i32.const 4
              i32.add
              local.tee 5
              i32.store offset=688
              local.get 8
              if  ;; label = @6
                local.get 8
                i32.const 4
                i32.sub
                local.tee 3
                i32.load
                local.tee 0
                if  ;; label = @7
                  local.get 8
                  local.get 0
                  i32.const 20
                  i32.mul
                  i32.add
                  local.set 4
                  loop  ;; label = @8
                    local.get 4
                    i32.const 8
                    i32.sub
                    local.tee 0
                    i32.load
                    local.set 10
                    local.get 0
                    i32.const 0
                    i32.store
                    local.get 10
                    if  ;; label = @9
                      local.get 10
                      call $free
                    end
                    local.get 4
                    i32.const 20
                    i32.sub
                    local.tee 4
                    local.get 8
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 3
                call $free
                local.get 1
                i32.load offset=688
                local.set 5
              end
              local.get 5
              i64.const 12884901890
              i64.store align=4
              local.get 1
              i32.const 7
              i32.store offset=1792
              local.get 5
              i32.const 2
              i32.store offset=16
              i32.const 40
              call $allocate_or_abort_207
              local.tee 4
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store align=4
              local.get 4
              i64.const 0
              i64.store offset=32 align=4
              local.get 4
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=16 align=4
              local.get 5
              i32.load offset=12
              local.set 0
              local.get 5
              local.get 4
              i32.store offset=12
              local.get 0
              if  ;; label = @6
                local.get 0
                call $free
                local.get 5
                i32.load offset=12
                local.set 4
              end
              local.get 4
              v128.const i32x4 0x00000005 0x00001401 0x00000000 0x00001908
              v128.store offset=20 align=4
              local.get 4
              i32.const 1
              i32.store8 offset=16
              local.get 4
              v128.const i32x4 0x00000002 0x00008363 0x00001907 0x00001907
              v128.store align=4
              local.get 1
              i32.const 18
              i32.store offset=724
              local.get 1
              i32.const 36193
              i32.const 5131
              local.get 6
              select
              local.tee 8
              i32.store offset=720
              local.get 1
              i64.const 27522150467610
              i64.store offset=712 align=4
              local.get 1
              i32.const 2
              i32.store offset=700
              local.get 2
              i32.load offset=4
              i32.const 12
              i32.add
              local.set 0
              block  ;; label = @6
                block (result i32)  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 1
                        block (result i32)  ;; label = @11
                          local.get 1
                          block (result i32)  ;; label = @12
                            block  ;; label = @13
                              local.get 18
                              i32.const 131072
                              i32.ge_u
                              if  ;; label = @14
                                local.get 0
                                i32.const 31971
                                call $via_make_webgl_gr_context_307
                                br_if 1 (;@13;)
                                local.get 2
                                i32.load offset=4
                                i32.const 12
                                i32.add
                                i32.const 31974
                                call $via_make_webgl_gr_context_307
                                br_if 1 (;@13;)
                                local.get 2
                                i32.load offset=4
                                i32.const 12
                                i32.add
                                i32.const 31945
                                call $via_make_webgl_gr_context_307
                                br_if 1 (;@13;)
                                i32.const 17
                                local.get 2
                                i32.load offset=4
                                i32.const 12
                                i32.add
                                i32.const 31948
                                call $via_make_webgl_gr_context_307
                                i32.eqz
                                br_if 2 (;@12;)
                                drop
                                br 1 (;@13;)
                              end
                              block  ;; label = @14
                                local.get 0
                                i32.const 32002
                                call $via_make_webgl_gr_context_307
                                i32.eqz
                                if  ;; label = @15
                                  local.get 2
                                  i32.load offset=4
                                  i32.const 12
                                  i32.add
                                  i32.const 32005
                                  call $via_make_webgl_gr_context_307
                                  i32.eqz
                                  br_if 1 (;@14;)
                                end
                                local.get 2
                                i32.load offset=4
                                i32.const 12
                                i32.add
                                i32.const 42588
                                call $via_make_webgl_gr_context_307
                                i32.eqz
                                if  ;; label = @15
                                  local.get 2
                                  i32.load offset=4
                                  i32.const 12
                                  i32.add
                                  i32.const 42591
                                  call $via_make_webgl_gr_context_307
                                  i32.eqz
                                  br_if 1 (;@14;)
                                end
                                local.get 2
                                i32.load offset=4
                                i32.const 12
                                i32.add
                                i32.const 31971
                                call $via_make_webgl_gr_context_307
                                br_if 1 (;@13;)
                                local.get 2
                                i32.load offset=4
                                i32.const 12
                                i32.add
                                i32.const 31974
                                call $via_make_webgl_gr_context_307
                                br_if 1 (;@13;)
                                i32.const 6408
                                local.set 4
                                i32.const 17
                                br 3 (;@11;)
                              end
                              local.get 1
                              v128.const i32x4 0x0000822d 0x00001903 0x00008d61 0x00000021
                              v128.store offset=776 align=4
                              local.get 1
                              i32.const 2
                              i32.store offset=764
                              local.get 1
                              i32.const 6408
                              i32.store offset=708
                              br 4 (;@9;)
                            end
                            i32.const 19
                          end
                          local.tee 0
                          i32.store offset=696
                          i32.const 6408
                          local.set 4
                          local.get 14
                          local.get 15
                          i32.load8_u offset=1
                          i32.or
                          i32.const 1
                          i32.and
                          br_if 1 (;@10;)
                          i32.const 34842
                          local.set 4
                          local.get 0
                          i32.const 8
                          i32.or
                        end
                        i32.store offset=696
                      end
                      local.get 1
                      i32.const 3
                      i32.store offset=756
                      local.get 1
                      local.get 4
                      i32.store offset=708
                      i32.const 64
                      call $allocate_or_abort_207
                      local.tee 0
                      i32.const 839922192
                      i32.store offset=12 align=2
                      local.get 0
                      i64.const 0
                      i64.store offset=4 align=4
                      local.get 0
                      i32.const 3
                      i32.store
                      local.get 0
                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                      v128.store offset=16 align=4
                      local.get 0
                      i32.const 839922192
                      i32.store offset=32 align=2
                      local.get 0
                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                      v128.store offset=36 align=4
                      local.get 0
                      i64.const 0
                      i64.store offset=56 align=4
                      local.get 0
                      i32.const 839922192
                      i32.store offset=52 align=2
                      local.get 1
                      i32.load offset=752
                      local.set 10
                      local.get 1
                      local.get 0
                      i32.const 4
                      i32.add
                      local.tee 5
                      i32.store offset=752
                      local.get 10
                      if  ;; label = @10
                        local.get 10
                        i32.const 4
                        i32.sub
                        local.tee 3
                        i32.load
                        local.tee 0
                        if  ;; label = @11
                          local.get 10
                          local.get 0
                          i32.const 20
                          i32.mul
                          i32.add
                          local.set 4
                          loop  ;; label = @12
                            local.get 4
                            i32.const 8
                            i32.sub
                            local.tee 0
                            i32.load
                            local.set 6
                            local.get 0
                            i32.const 0
                            i32.store
                            local.get 6
                            if  ;; label = @13
                              local.get 6
                              call $free
                            end
                            local.get 4
                            i32.const 20
                            i32.sub
                            local.tee 4
                            local.get 10
                            i32.ne
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 3
                        call $free
                        local.get 1
                        i32.load offset=752
                        local.set 5
                      end
                      local.get 5
                      i64.const 12884901906
                      i64.store align=4
                      local.get 1
                      i32.const 8
                      i32.store offset=1856
                      local.get 5
                      i32.const 2
                      i32.store offset=16
                      i32.const 40
                      call $allocate_or_abort_207
                      local.tee 4
                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                      v128.store align=4
                      local.get 4
                      i64.const 0
                      i64.store offset=32 align=4
                      local.get 4
                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                      v128.store offset=16 align=4
                      local.get 5
                      i32.load offset=12
                      local.set 0
                      local.get 5
                      local.get 4
                      i32.store offset=12
                      local.get 0
                      if  ;; label = @10
                        local.get 0
                        call $free
                        local.get 5
                        i32.load offset=12
                        local.set 4
                        local.get 1
                        i32.load offset=752
                        local.set 5
                      end
                      local.get 4
                      v128.const i32x4 0x00000015 0x00001406 0x00000000 0x00001908
                      v128.store offset=20 align=4
                      local.get 4
                      i32.const 1
                      i32.store8 offset=16
                      local.get 4
                      i64.const 27522150439176
                      i64.store offset=8 align=4
                      local.get 4
                      local.get 8
                      i32.store offset=4
                      local.get 4
                      i32.const 18
                      i32.store
                      local.get 5
                      i64.const 12884901908
                      i64.store offset=20 align=4
                      local.get 1
                      i32.const 8
                      i32.store offset=1864
                      local.get 5
                      i32.const 2
                      i32.store offset=36
                      i32.const 40
                      call $allocate_or_abort_207
                      local.tee 4
                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                      v128.store align=4
                      local.get 4
                      i64.const 0
                      i64.store offset=32 align=4
                      local.get 4
                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                      v128.store offset=16 align=4
                      local.get 5
                      i32.load offset=32
                      local.set 0
                      local.get 5
                      local.get 4
                      i32.store offset=32
                      local.get 0
                      if  ;; label = @10
                        local.get 0
                        call $free
                        local.get 5
                        i32.load offset=32
                        local.set 4
                        local.get 1
                        i32.load offset=752
                        local.set 5
                      end
                      local.get 4
                      v128.const i32x4 0x00000015 0x00001406 0x00000000 0x00001908
                      v128.store offset=20 align=4
                      local.get 4
                      i32.const 1
                      i32.store8 offset=16
                      local.get 4
                      i64.const 27522150439176
                      i64.store offset=8 align=4
                      local.get 4
                      local.get 8
                      i32.store offset=4
                      local.get 4
                      i32.const 20
                      i32.store
                      local.get 5
                      i32.const 1376801296
                      i32.store offset=48
                      local.get 5
                      i64.const 4294967315
                      i64.store offset=40 align=4
                      local.get 1
                      i32.const 8
                      i32.store offset=1860
                      local.get 5
                      i32.const 2
                      i32.store offset=56
                      i32.const 40
                      call $allocate_or_abort_207
                      local.tee 4
                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                      v128.store align=4
                      local.get 4
                      i64.const 0
                      i64.store offset=32 align=4
                      local.get 4
                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                      v128.store offset=16 align=4
                      local.get 5
                      i32.load offset=52
                      local.set 0
                      local.get 5
                      local.get 4
                      i32.store offset=52
                      local.get 0
                      if  ;; label = @10
                        local.get 0
                        call $free
                        local.get 5
                        i32.load offset=52
                        local.set 4
                      end
                      local.get 4
                      v128.const i32x4 0x00000015 0x00001406 0x00000000 0x00001908
                      v128.store offset=20 align=4
                      local.get 4
                      i32.const 1
                      i32.store8 offset=16
                      local.get 4
                      i64.const 27522150439176
                      i64.store offset=8 align=4
                      local.get 4
                      local.get 8
                      i32.store offset=4
                      local.get 4
                      i32.const 19
                      i32.store
                      local.get 1
                      i32.const 33
                      i32.store offset=788
                      local.get 1
                      local.get 8
                      i32.store offset=784
                      local.get 1
                      i64.const 27500675629613
                      i64.store offset=776 align=4
                      local.get 1
                      i32.const 2
                      i32.store offset=764
                      local.get 18
                      i32.const 131072
                      i32.lt_u
                      br_if 0 (;@9;)
                      block (result i32)  ;; label = @10
                        local.get 2
                        i32.load offset=4
                        i32.const 12
                        i32.add
                        i32.const 31945
                        call $via_make_webgl_gr_context_307
                        i32.eqz
                        if  ;; label = @11
                          i32.const 17
                          local.get 2
                          i32.load offset=4
                          i32.const 12
                          i32.add
                          i32.const 31948
                          call $via_make_webgl_gr_context_307
                          i32.eqz
                          br_if 1 (;@10;)
                          drop
                        end
                        i32.const 19
                      end
                      local.set 3
                      local.get 1
                      i32.const 2
                      i32.store offset=820
                      local.get 1
                      i32.const 6403
                      i32.const 33325
                      local.get 14
                      i32.const 1
                      i32.and
                      local.tee 0
                      select
                      i32.store offset=772
                      local.get 1
                      local.get 3
                      local.get 3
                      i32.const 8
                      i32.or
                      local.get 0
                      select
                      i32.store offset=760
                      i32.const 44
                      call $allocate_or_abort_207
                      local.tee 0
                      i32.const 839922192
                      i32.store offset=12 align=2
                      local.get 0
                      i64.const 0
                      i64.store offset=4 align=4
                      local.get 0
                      i32.const 2
                      i32.store
                      local.get 0
                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                      v128.store offset=16 align=4
                      local.get 0
                      i64.const 0
                      i64.store offset=36 align=4
                      local.get 0
                      i32.const 839922192
                      i32.store offset=32 align=2
                      local.get 1
                      i32.load offset=816
                      local.set 10
                      local.get 1
                      local.get 0
                      i32.const 4
                      i32.add
                      local.tee 5
                      i32.store offset=816
                      local.get 10
                      if  ;; label = @10
                        local.get 10
                        i32.const 4
                        i32.sub
                        local.tee 3
                        i32.load
                        local.tee 0
                        if  ;; label = @11
                          local.get 10
                          local.get 0
                          i32.const 20
                          i32.mul
                          i32.add
                          local.set 4
                          loop  ;; label = @12
                            local.get 4
                            i32.const 8
                            i32.sub
                            local.tee 0
                            i32.load
                            local.set 6
                            local.get 0
                            i32.const 0
                            i32.store
                            local.get 6
                            if  ;; label = @13
                              local.get 6
                              call $free
                            end
                            local.get 4
                            i32.const 20
                            i32.sub
                            local.tee 4
                            local.get 10
                            i32.ne
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 3
                        call $free
                        local.get 1
                        i32.load offset=816
                        local.set 5
                      end
                      local.get 5
                      i32.const 1145242692
                      i32.store offset=8
                      local.get 5
                      i64.const 12884901905
                      i64.store align=4
                      local.get 1
                      i32.const 9
                      i32.store offset=1852
                      local.get 5
                      i32.const 2
                      i32.store offset=16
                      i32.const 40
                      call $allocate_or_abort_207
                      local.tee 4
                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                      v128.store align=4
                      local.get 4
                      i64.const 0
                      i64.store offset=32 align=4
                      local.get 4
                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                      v128.store offset=16 align=4
                      local.get 5
                      i32.load offset=12
                      local.set 0
                      local.get 5
                      local.get 4
                      i32.store offset=12
                      local.get 0
                      br_if 1 (;@8;)
                      local.get 5
                      br 2 (;@7;)
                    end
                    local.get 1
                    i32.const 6403
                    i32.store offset=772
                    br 2 (;@6;)
                  end
                  local.get 0
                  call $free
                  local.get 5
                  i32.load offset=12
                  local.set 4
                  local.get 1
                  i32.load offset=816
                end
                local.set 3
                local.get 4
                v128.const i32x4 0x0000001b 0x00001406 0x00000000 0x00001908
                v128.store offset=20 align=4
                local.get 4
                i32.const 1
                i32.store8 offset=16
                local.get 4
                i64.const 27500675602691
                i64.store offset=8 align=4
                local.get 4
                local.get 8
                i32.store offset=4
                local.get 4
                i32.const 17
                i32.store
                local.get 3
                i64.const 12884901921
                i64.store offset=20 align=4
                local.get 1
                i32.const 9
                i32.store offset=1916
                local.get 3
                i32.const 2
                i32.store offset=36
                i32.const 40
                call $allocate_or_abort_207
                local.tee 4
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store align=4
                local.get 4
                i64.const 0
                i64.store offset=32 align=4
                local.get 4
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=16 align=4
                local.get 3
                i32.load offset=32
                local.set 0
                local.get 3
                local.get 4
                i32.store offset=32
                local.get 0
                if  ;; label = @7
                  local.get 0
                  call $free
                  local.get 3
                  i32.load offset=32
                  local.set 4
                end
                local.get 4
                v128.const i32x4 0x00000015 0x00001406 0x00000000 0x00001908
                v128.store offset=20 align=4
                local.get 4
                i32.const 1
                i32.store8 offset=16
                local.get 4
                i64.const 27500675602691
                i64.store offset=8 align=4
                local.get 4
                local.get 8
                i32.store offset=4
                local.get 4
                i32.const 33
                i32.store
              end
              local.get 1
              i32.const 34
              i32.store offset=1748
              local.get 1
              local.get 8
              i32.store offset=1744
              local.get 1
              i64.const 27526445434910
              i64.store offset=1736 align=4
              local.get 1
              i32.const 2
              i32.store offset=1724
              local.get 1
              v128.const i32x4 0x000096ba 0x00001907 0x00001401 0x0000001e
              v128.store offset=904 align=4
              local.get 1
              i32.const 1
              i32.store offset=892
              local.get 1
              v128.const i32x4 0x00008051 0x00001907 0x00001401 0x0000001e
              v128.store offset=840 align=4
              local.get 1
              i32.const 1
              i32.store offset=828
              local.get 1
              i32.const 1
              i32.store offset=884
              local.get 1
              i32.const 6407
              i32.const 32849
              local.get 14
              i32.const 1
              i32.and
              local.tee 0
              select
              i32.store offset=836
              local.get 1
              local.get 20
              local.get 11
              i32.const 25
              i32.or
              local.get 0
              select
              i32.store offset=824
              i32.const 24
              call $allocate_or_abort_207
              local.tee 0
              i64.const 0
              i64.store offset=16 align=4
              local.get 0
              i32.const 839922192
              i32.store offset=12 align=2
              local.get 0
              i64.const 0
              i64.store offset=4 align=4
              local.get 0
              i32.const 1
              i32.store
              local.get 1
              i32.load offset=880
              local.set 10
              local.get 1
              local.get 0
              i32.const 4
              i32.add
              local.tee 5
              i32.store offset=880
              local.get 10
              if  ;; label = @6
                local.get 10
                i32.const 4
                i32.sub
                local.tee 3
                i32.load
                local.tee 0
                if  ;; label = @7
                  local.get 10
                  local.get 0
                  i32.const 20
                  i32.mul
                  i32.add
                  local.set 4
                  loop  ;; label = @8
                    local.get 4
                    i32.const 8
                    i32.sub
                    local.tee 0
                    i32.load
                    local.set 6
                    local.get 0
                    i32.const 0
                    i32.store
                    local.get 6
                    if  ;; label = @9
                      local.get 6
                      call $free
                    end
                    local.get 4
                    i32.const 20
                    i32.sub
                    local.tee 4
                    local.get 10
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 3
                call $free
                local.get 1
                i32.load offset=880
                local.set 5
              end
              local.get 5
              i64.const 12884901895
              i64.store align=4
              local.get 1
              i32.load offset=1812
              i32.eqz
              if  ;; label = @6
                local.get 1
                i32.const 10
                i32.store offset=1812
              end
              local.get 5
              i32.const 2
              i32.store offset=16
              i32.const 40
              call $allocate_or_abort_207
              local.tee 4
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store align=4
              local.get 4
              i64.const 0
              i64.store offset=32 align=4
              local.get 4
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=16 align=4
              local.get 5
              i32.load offset=12
              local.set 0
              local.get 5
              local.get 4
              i32.store offset=12
              local.get 0
              if  ;; label = @6
                local.get 0
                call $free
                local.get 5
                i32.load offset=12
                local.set 4
              end
              local.get 4
              v128.const i32x4 0x00000005 0x00001401 0x00000000 0x00001908
              v128.store offset=20 align=4
              local.get 4
              v128.const i32x4 0x0000001e 0x00001401 0x00001907 0x00000000
              v128.store align=4
              local.get 1
              v128.const i32x4 0x0000822b 0x00008227 0x00001401 0x00000008
              v128.store offset=968 align=4
              local.get 1
              i32.const 1
              i32.store offset=956
              local.get 1
              i32.load offset=952
              local.set 4
              block  ;; label = @6
                local.get 18
                i32.const 131072
                i32.lt_u
                br_if 0 (;@6;)
                local.get 1
                local.get 4
                local.get 20
                i32.or
                local.tee 4
                i32.store offset=952
                local.get 14
                i32.const 1
                i32.and
                br_if 0 (;@6;)
                local.get 1
                i32.const 33323
                i32.store offset=964
                local.get 1
                local.get 4
                i32.const 8
                i32.or
                local.tee 4
                i32.store offset=952
              end
              local.get 4
              i32.const 8
              i32.and
              i32.eqz
              if  ;; label = @6
                local.get 1
                i32.const 33319
                i32.store offset=964
              end
              block  ;; label = @6
                block  ;; label = @7
                  local.get 18
                  i32.const 131071
                  i32.le_u
                  if  ;; label = @8
                    local.get 1
                    v128.const i32x4 0x00008059 0x00001908 0x00008368 0x0000000b
                    v128.store offset=1032 align=4
                    local.get 1
                    i32.const 1
                    i32.store offset=1020
                    local.get 1
                    i32.const 1016
                    i32.add
                    local.set 7
                    br 1 (;@7;)
                  end
                  local.get 1
                  i32.const 1
                  i32.store offset=1012
                  i32.const 24
                  call $allocate_or_abort_207
                  local.tee 0
                  i64.const 0
                  i64.store offset=16 align=4
                  local.get 0
                  i32.const 839922192
                  i32.store offset=12 align=2
                  local.get 0
                  i64.const 0
                  i64.store offset=4 align=4
                  local.get 0
                  i32.const 1
                  i32.store
                  local.get 1
                  i32.load offset=1008
                  local.set 10
                  local.get 1
                  local.get 0
                  i32.const 4
                  i32.add
                  local.tee 5
                  i32.store offset=1008
                  local.get 10
                  if  ;; label = @8
                    local.get 10
                    i32.const 4
                    i32.sub
                    local.tee 3
                    i32.load
                    local.tee 0
                    if  ;; label = @9
                      local.get 10
                      local.get 0
                      i32.const 20
                      i32.mul
                      i32.add
                      local.set 4
                      loop  ;; label = @10
                        local.get 4
                        i32.const 8
                        i32.sub
                        local.tee 0
                        i32.load
                        local.set 6
                        local.get 0
                        i32.const 0
                        i32.store
                        local.get 6
                        if  ;; label = @11
                          local.get 6
                          call $free
                        end
                        local.get 4
                        i32.const 20
                        i32.sub
                        local.tee 4
                        local.get 10
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 3
                    call $free
                    local.get 1
                    i32.load offset=1008
                    local.set 5
                  end
                  local.get 5
                  i64.const 12884901896
                  i64.store align=4
                  local.get 1
                  i32.const 12
                  i32.store offset=1816
                  local.get 5
                  i32.const 2
                  i32.store offset=16
                  i32.const 40
                  call $allocate_or_abort_207
                  local.tee 4
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store align=4
                  local.get 4
                  i64.const 0
                  i64.store offset=32 align=4
                  local.get 4
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=16 align=4
                  local.get 5
                  i32.load offset=12
                  local.set 0
                  local.get 5
                  local.get 4
                  i32.store offset=12
                  local.get 0
                  if  ;; label = @8
                    local.get 0
                    call $free
                    local.get 5
                    i32.load offset=12
                    local.set 4
                  end
                  local.get 4
                  v128.const i32x4 0x00000005 0x00001401 0x00000000 0x00001908
                  v128.store offset=20 align=4
                  local.get 4
                  v128.const i32x4 0x00000008 0x00001401 0x00008227 0x00000000
                  v128.store align=4
                  local.get 1
                  v128.const i32x4 0x00008059 0x00001908 0x00008368 0x0000000b
                  v128.store offset=1032 align=4
                  local.get 1
                  i32.const 1
                  i32.store offset=1020
                  local.get 1
                  i32.const 1016
                  i32.add
                  local.set 7
                  local.get 14
                  i32.const 1
                  i32.and
                  br_if 0 (;@7;)
                  local.get 1
                  i32.const 32857
                  i32.store offset=1028
                  local.get 1
                  local.get 1
                  i32.load offset=1016
                  i32.const 8
                  i32.or
                  local.tee 4
                  i32.store offset=1016
                  br 1 (;@6;)
                end
                local.get 1
                i32.const 6408
                i32.store offset=1028
                local.get 1
                i32.load offset=1016
                local.set 4
              end
              local.get 4
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 7
                i32.const 2
                i32.store offset=60
                i32.const 44
                call $allocate_or_abort_207
                local.tee 0
                i32.const 839922192
                i32.store offset=12 align=2
                local.get 0
                i64.const 0
                i64.store offset=4 align=4
                local.get 0
                i32.const 2
                i32.store
                local.get 0
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=16 align=4
                local.get 0
                i64.const 0
                i64.store offset=36 align=4
                local.get 0
                i32.const 839922192
                i32.store offset=32 align=2
                local.get 7
                i32.load offset=56
                local.set 10
                local.get 7
                local.get 0
                i32.const 4
                i32.add
                local.tee 5
                i32.store offset=56
                local.get 10
                if  ;; label = @7
                  local.get 10
                  i32.const 4
                  i32.sub
                  local.tee 3
                  i32.load
                  local.tee 0
                  if  ;; label = @8
                    local.get 10
                    local.get 0
                    i32.const 20
                    i32.mul
                    i32.add
                    local.set 4
                    loop  ;; label = @9
                      local.get 4
                      i32.const 8
                      i32.sub
                      local.tee 0
                      i32.load
                      local.set 6
                      local.get 0
                      i32.const 0
                      i32.store
                      local.get 6
                      if  ;; label = @10
                        local.get 6
                        call $free
                      end
                      local.get 4
                      i32.const 20
                      i32.sub
                      local.tee 4
                      local.get 10
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 3
                  call $free
                  local.get 7
                  i32.load offset=56
                  local.set 5
                end
                local.get 5
                i64.const 12884901899
                i64.store align=4
                local.get 1
                i32.const 13
                i32.store offset=1828
                local.get 5
                i32.const 2
                i32.store offset=16
                i32.const 40
                call $allocate_or_abort_207
                local.tee 4
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store align=4
                local.get 4
                i64.const 0
                i64.store offset=32 align=4
                local.get 4
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=16 align=4
                local.get 5
                i32.load offset=12
                local.set 0
                local.get 5
                local.get 4
                i32.store offset=12
                local.get 0
                if  ;; label = @7
                  local.get 0
                  call $free
                  local.get 5
                  i32.load offset=12
                  local.set 4
                end
                local.get 4
                v128.const i32x4 0x00000005 0x00001401 0x00000000 0x00001908
                v128.store offset=20 align=4
                local.get 4
                i32.const 1
                i32.store8 offset=16
                local.get 4
                v128.const i32x4 0x0000000b 0x00008368 0x00001908 0x00001908
                v128.store align=4
                local.get 7
                i32.load offset=56
                local.tee 3
                i32.const 1376801296
                i32.store offset=28
                local.get 3
                i64.const 4294967309
                i64.store offset=20 align=4
                local.get 1
                i32.const 13
                i32.store offset=1836
                local.get 3
                i32.const 2
                i32.store offset=36
                i32.const 40
                call $allocate_or_abort_207
                local.tee 4
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store align=4
                local.get 4
                i64.const 0
                i64.store offset=32 align=4
                local.get 4
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=16 align=4
                local.get 3
                i32.load offset=32
                local.set 0
                local.get 3
                local.get 4
                i32.store offset=32
                local.get 0
                if  ;; label = @7
                  local.get 0
                  call $free
                  local.get 3
                  i32.load offset=32
                  local.set 4
                end
                local.get 4
                v128.const i32x4 0x00000005 0x00001401 0x00000000 0x00001908
                v128.store offset=20 align=4
                local.get 4
                i32.const 1
                i32.store8 offset=16
                local.get 4
                v128.const i32x4 0x0000000d 0x00008368 0x00001908 0x00001908
                v128.store align=4
              end
              local.get 1
              v128.const i32x4 0x00008056 0x00001908 0x00008033 0x00000004
              v128.store offset=1096 align=4
              local.get 1
              i32.const 1
              i32.store offset=1084
              local.get 1
              i32.const 1
              i32.store offset=1140
              local.get 1
              i32.const 6408
              i32.const 32854
              local.get 14
              i32.const 1
              i32.and
              local.tee 0
              select
              i32.store offset=1092
              local.get 1
              local.get 20
              local.get 11
              i32.const 25
              i32.or
              local.get 0
              select
              i32.store offset=1080
              i32.const 24
              call $allocate_or_abort_207
              local.tee 0
              i64.const 0
              i64.store offset=16 align=4
              local.get 0
              i32.const 839922192
              i32.store offset=12 align=2
              local.get 0
              i64.const 0
              i64.store offset=4 align=4
              local.get 0
              i32.const 1
              i32.store
              local.get 1
              i32.load offset=1136
              local.set 10
              local.get 1
              local.get 0
              i32.const 4
              i32.add
              local.tee 5
              i32.store offset=1136
              local.get 10
              if  ;; label = @6
                local.get 10
                i32.const 4
                i32.sub
                local.tee 3
                i32.load
                local.tee 0
                if  ;; label = @7
                  local.get 10
                  local.get 0
                  i32.const 20
                  i32.mul
                  i32.add
                  local.set 4
                  loop  ;; label = @8
                    local.get 4
                    i32.const 8
                    i32.sub
                    local.tee 0
                    i32.load
                    local.set 6
                    local.get 0
                    i32.const 0
                    i32.store
                    local.get 6
                    if  ;; label = @9
                      local.get 6
                      call $free
                    end
                    local.get 4
                    i32.const 20
                    i32.sub
                    local.tee 4
                    local.get 10
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 3
                call $free
                local.get 1
                i32.load offset=1136
                local.set 5
              end
              local.get 5
              i64.const 12884901892
              i64.store align=4
              local.get 1
              i32.const 14
              i32.store offset=1800
              local.get 5
              i32.const 2
              i32.store offset=16
              i32.const 40
              call $allocate_or_abort_207
              local.tee 4
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store align=4
              local.get 4
              i64.const 0
              i64.store offset=32 align=4
              local.get 4
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=16 align=4
              local.get 5
              i32.load offset=12
              local.set 0
              local.get 5
              local.get 4
              i32.store offset=12
              local.get 0
              if  ;; label = @6
                local.get 0
                call $free
                local.get 5
                i32.load offset=12
                local.set 4
              end
              local.get 4
              v128.const i32x4 0x00000005 0x00001401 0x00000000 0x00001908
              v128.store offset=20 align=4
              local.get 4
              i32.const 1
              i32.store8 offset=16
              local.get 4
              v128.const i32x4 0x00000004 0x00008033 0x00001908 0x00001908
              v128.store align=4
              local.get 1
              v128.const i32x4 0x00008c43 0x00001908 0x00001401 0x00000006
              v128.store offset=1160 align=4
              local.get 1
              i32.const 1
              i32.store offset=1148
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 1
                    block (result i32)  ;; label = @9
                      local.get 18
                      i32.const 131071
                      i32.le_u
                      if  ;; label = @10
                        local.get 2
                        i32.load offset=4
                        i32.const 12
                        i32.add
                        i32.const 79583
                        call $via_make_webgl_gr_context_307
                        i32.eqz
                        if  ;; label = @11
                          local.get 2
                          i32.load offset=4
                          i32.const 12
                          i32.add
                          i32.const 79586
                          call $via_make_webgl_gr_context_307
                          i32.eqz
                          br_if 4 (;@7;)
                        end
                        i32.const 35906
                        local.set 4
                        local.get 1
                        i32.const 35906
                        i32.store offset=1164
                        i32.const 19
                        local.get 20
                        local.get 15
                        i32.load8_u
                        select
                        br 1 (;@9;)
                      end
                      local.get 1
                      i32.const 19
                      local.get 20
                      local.get 15
                      i32.load8_u
                      select
                      local.tee 0
                      i32.store offset=1144
                      i32.const 35906
                      local.set 4
                      local.get 14
                      i32.const 1
                      i32.and
                      br_if 1 (;@8;)
                      i32.const 35907
                      local.set 4
                      local.get 0
                      i32.const 8
                      i32.or
                    end
                    i32.store offset=1144
                  end
                  local.get 1
                  i32.const 1
                  i32.store offset=1204
                  local.get 1
                  local.get 4
                  i32.store offset=1156
                  i32.const 24
                  call $allocate_or_abort_207
                  local.tee 0
                  i64.const 0
                  i64.store offset=16 align=4
                  local.get 0
                  i32.const 839922192
                  i32.store offset=12 align=2
                  local.get 0
                  i64.const 0
                  i64.store offset=4 align=4
                  local.get 0
                  i32.const 1
                  i32.store
                  local.get 1
                  i32.load offset=1200
                  local.set 10
                  local.get 1
                  local.get 0
                  i32.const 4
                  i32.add
                  local.tee 4
                  i32.store offset=1200
                  local.get 10
                  if  ;; label = @8
                    local.get 10
                    i32.const 4
                    i32.sub
                    local.tee 3
                    i32.load
                    local.tee 0
                    if  ;; label = @9
                      local.get 10
                      local.get 0
                      i32.const 20
                      i32.mul
                      i32.add
                      local.set 4
                      loop  ;; label = @10
                        local.get 4
                        i32.const 8
                        i32.sub
                        local.tee 0
                        i32.load
                        local.set 6
                        local.get 0
                        i32.const 0
                        i32.store
                        local.get 6
                        if  ;; label = @11
                          local.get 6
                          call $free
                        end
                        local.get 4
                        i32.const 20
                        i32.sub
                        local.tee 4
                        local.get 10
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 3
                    call $free
                    local.get 1
                    i32.load offset=1200
                    local.set 4
                  end
                  local.get 4
                  i64.const 12884901894
                  i64.store align=4
                  local.get 1
                  i32.const 15
                  i32.store offset=1808
                  local.get 4
                  i32.const 1
                  i32.store offset=16
                  i32.const 20
                  call $allocate_or_abort_207
                  local.tee 3
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store align=4
                  local.get 3
                  i32.const 0
                  i32.store offset=16
                  local.get 4
                  i32.load offset=12
                  local.set 0
                  local.get 4
                  local.get 3
                  i32.store offset=12
                  local.get 0
                  if (result i32)  ;; label = @8
                    local.get 0
                    call $free
                    local.get 4
                    i32.load offset=12
                  else
                    local.get 3
                  end
                  v128.const i32x4 0x00000006 0x00001401 0x00001908 0x00001908
                  v128.store align=4
                  br 1 (;@6;)
                end
                local.get 1
                i32.const 35906
                i32.store offset=1156
                local.get 1
                i32.const 35906
                i32.store offset=1164
              end
              local.get 1
              i32.const 33776
              i32.store offset=1348
              local.get 1
              i32.const 1
              i32.store offset=1340
              local.get 2
              i32.load offset=4
              i32.const 12
              i32.add
              i32.const 68483
              call $via_make_webgl_gr_context_307
              if  ;; label = @6
                local.get 1
                i32.const 1
                i32.store offset=1336
              end
              local.get 1
              i32.const 33777
              i32.store offset=1412
              local.get 1
              i32.const 1
              i32.store offset=1404
              local.get 2
              i32.load offset=4
              i32.const 12
              i32.add
              i32.const 68483
              call $via_make_webgl_gr_context_307
              if  ;; label = @6
                local.get 1
                i32.const 1
                i32.store offset=1400
              end
              local.get 1
              i32.const 37492
              i32.store offset=1284
              local.get 1
              i32.const 1
              i32.store offset=1276
              block  ;; label = @6
                local.get 15
                i32.load8_u offset=10
                br_if 0 (;@6;)
                local.get 2
                i32.load offset=4
                i32.const 12
                i32.add
                i32.const 68454
                call $via_make_webgl_gr_context_307
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                i32.const 1
                i32.store offset=1272
              end
              local.get 1
              i32.const 36196
              i32.store offset=1220
              local.get 1
              i32.const 1
              i32.store offset=1212
              local.get 2
              i32.load offset=4
              i32.const 12
              i32.add
              i32.const 106348
              call $via_make_webgl_gr_context_307
              if  ;; label = @6
                local.get 1
                i32.const 1
                i32.store offset=1208
              end
              local.get 1
              v128.const i32x4 0x0000822a 0x00001903 0x00001403 0x00000020
              v128.store offset=1480 align=4
              local.get 1
              i32.const 1
              i32.store offset=1468
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 14
                    i32.const 1
                    i32.and
                    i32.eqz
                    if  ;; label = @9
                      local.get 1
                      i32.const 23
                      i32.store offset=1556
                      local.get 1
                      i32.const 1
                      i32.store offset=1532
                      local.get 1
                      i32.const 33322
                      i32.store offset=1476
                      local.get 1
                      i32.const 25
                      i32.store offset=1620
                      local.get 1
                      i32.const 1
                      i32.store offset=1596
                      local.get 1
                      v128.const i32x4 0x0000822c 0x0000822c 0x00008227 0x00001403
                      v128.store offset=1540 align=4
                      local.get 1
                      v128.const i32x4 0x0000805b 0x0000805b 0x00001908 0x00001403
                      v128.store offset=1604 align=4
                      local.get 1
                      local.get 1
                      i32.load offset=1464
                      i32.const 8
                      i32.or
                      i32.store offset=1464
                      local.get 1
                      local.get 1
                      i32.load offset=1528
                      i32.const 8
                      i32.or
                      i32.store offset=1528
                      local.get 1
                      local.get 1
                      i32.load offset=1592
                      i32.const 8
                      i32.or
                      i32.store offset=1592
                      br 1 (;@8;)
                    end
                    local.get 1
                    i32.const 23
                    i32.store offset=1556
                    local.get 1
                    i32.const 1
                    i32.store offset=1532
                    local.get 1
                    i32.const 6403
                    i32.store offset=1476
                    local.get 1
                    i32.const 25
                    i32.store offset=1620
                    local.get 1
                    i32.const 1
                    i32.store offset=1596
                    local.get 1
                    v128.const i32x4 0x00008227 0x0000822c 0x00008227 0x00001403
                    v128.store offset=1540 align=4
                    local.get 1
                    v128.const i32x4 0x00001908 0x0000805b 0x00001908 0x00001403
                    v128.store offset=1604 align=4
                    local.get 18
                    i32.const 131072
                    i32.lt_u
                    br_if 1 (;@7;)
                  end
                  i32.const 19
                  local.set 4
                  block  ;; label = @8
                    local.get 2
                    i32.load offset=4
                    i32.const 12
                    i32.add
                    i32.const 31971
                    call $via_make_webgl_gr_context_307
                    br_if 0 (;@8;)
                    local.get 2
                    i32.load offset=4
                    i32.const 12
                    i32.add
                    i32.const 31974
                    call $via_make_webgl_gr_context_307
                    br_if 0 (;@8;)
                    local.get 2
                    i32.load offset=4
                    i32.const 12
                    i32.add
                    i32.const 31945
                    call $via_make_webgl_gr_context_307
                    br_if 0 (;@8;)
                    i32.const 19
                    i32.const 17
                    local.get 2
                    i32.load offset=4
                    i32.const 12
                    i32.add
                    i32.const 31948
                    call $via_make_webgl_gr_context_307
                    select
                    local.set 4
                  end
                  local.get 1
                  v128.const i32x4 0x0000822f 0x00008227 0x0000140b 0x00000018
                  v128.store offset=1672 align=4
                  local.get 1
                  i32.const 2
                  i32.store offset=1660
                  local.get 1
                  i32.const 1
                  i32.store offset=1716
                  local.get 1
                  i32.const 33319
                  i32.const 33327
                  local.get 14
                  i32.const 1
                  i32.and
                  local.tee 3
                  select
                  i32.store offset=1668
                  local.get 1
                  local.get 1
                  i32.load offset=1656
                  local.get 4
                  i32.or
                  local.tee 0
                  local.get 0
                  i32.const 8
                  i32.or
                  local.get 3
                  select
                  i32.store offset=1656
                  i32.const 24
                  call $allocate_or_abort_207
                  local.tee 0
                  i64.const 0
                  i64.store offset=16 align=4
                  local.get 0
                  i32.const 839922192
                  i32.store offset=12 align=2
                  local.get 0
                  i64.const 0
                  i64.store offset=4 align=4
                  local.get 0
                  i32.const 1
                  i32.store
                  local.get 1
                  i32.load offset=1712
                  local.set 10
                  local.get 1
                  local.get 0
                  i32.const 4
                  i32.add
                  local.tee 5
                  i32.store offset=1712
                  local.get 10
                  if  ;; label = @8
                    local.get 10
                    i32.const 4
                    i32.sub
                    local.tee 3
                    i32.load
                    local.tee 0
                    if  ;; label = @9
                      local.get 10
                      local.get 0
                      i32.const 20
                      i32.mul
                      i32.add
                      local.set 4
                      loop  ;; label = @10
                        local.get 4
                        i32.const 8
                        i32.sub
                        local.tee 0
                        i32.load
                        local.set 6
                        local.get 0
                        i32.const 0
                        i32.store
                        local.get 6
                        if  ;; label = @11
                          local.get 6
                          call $free
                        end
                        local.get 4
                        i32.const 20
                        i32.sub
                        local.tee 4
                        local.get 10
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 3
                    call $free
                    local.get 1
                    i32.load offset=1712
                    local.set 5
                  end
                  local.get 5
                  i64.const 12884901912
                  i64.store align=4
                  local.get 1
                  i32.const 23
                  i32.store offset=1880
                  local.get 5
                  i32.const 2
                  i32.store offset=16
                  i32.const 40
                  call $allocate_or_abort_207
                  local.tee 4
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store align=4
                  local.get 4
                  i64.const 0
                  i64.store offset=32 align=4
                  local.get 4
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=16 align=4
                  local.get 5
                  i32.load offset=12
                  local.set 0
                  local.get 5
                  local.get 4
                  i32.store offset=12
                  local.get 0
                  if  ;; label = @8
                    local.get 0
                    call $free
                    local.get 5
                    i32.load offset=12
                    local.set 4
                  end
                  local.get 4
                  v128.const i32x4 0x00000015 0x00001406 0x00000000 0x00001908
                  v128.store offset=20 align=4
                  local.get 4
                  i32.const 1
                  i32.store8 offset=16
                  local.get 4
                  i64.const 143104015368743
                  i64.store offset=8 align=4
                  local.get 4
                  local.get 8
                  i32.store offset=4
                  local.get 4
                  i32.const 24
                  i32.store
                  br 1 (;@6;)
                end
                local.get 1
                i32.const 24
                i32.store offset=1684
                local.get 1
                i32.const 2
                i32.store offset=1660
                local.get 1
                v128.const i32x4 0x00008227 0x0000822f 0x00008227 0x00008d61
                v128.store offset=1668 align=4
              end
              global.get 0
              i32.const 16
              i32.sub
              local.tee 10
              global.set 0
              local.get 10
              i32.const 1
              i32.store offset=12
              i32.const 37173
              local.set 4
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 1
                    i32.load offset=132
                    br_table 2 (;@6;) 0 (;@8;) 0 (;@8;) 1 (;@7;) 0 (;@8;)
                  end
                  i32.const 36183
                  local.set 4
                end
                local.get 10
                i32.const 0
                i32.store offset=12
                local.get 16
                i32.const 1632
                i32.add
                local.get 4
                local.get 10
                i32.const 12
                i32.add
                local.get 16
                i32.load offset=1628
                call_indirect (type 4)
              end
              local.get 10
              i32.const 1
              local.get 10
              i32.load offset=12
              local.tee 0
              local.get 0
              i32.const 1
              i32.le_s
              select
              i32.store offset=12
              local.get 1
              i32.const 184
              i32.add
              local.set 3
              i32.const 0
              local.set 5
              block  ;; label = @6
                block  ;; label = @7
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 3
                      local.get 5
                      i32.const 6
                      i32.shl
                      i32.add
                      local.tee 6
                      i32.load
                      local.tee 0
                      i32.const 4
                      i32.and
                      if  ;; label = @10
                        block  ;; label = @11
                          local.get 10
                          i32.load offset=12
                          local.tee 0
                          i32.const 7
                          i32.gt_s
                          if  ;; label = @12
                            i32.const 4
                            local.set 4
                            br 1 (;@11;)
                          end
                          i32.const 3
                          local.set 4
                          local.get 0
                          i32.const 3
                          i32.gt_s
                          br_if 0 (;@11;)
                          local.get 0
                          i32.const 1
                          i32.gt_s
                          if  ;; label = @12
                            i32.const 2
                            local.set 4
                            br 1 (;@11;)
                          end
                          i32.const 1
                          local.set 4
                          local.get 0
                          i32.const 1
                          i32.ne
                          br_if 2 (;@9;)
                        end
                        local.get 6
                        i32.const 40
                        i32.add
                        i32.const 875384
                        local.get 4
                        call $fn_1257
                        br 1 (;@9;)
                      end
                      local.get 0
                      i32.const 2
                      i32.and
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 6
                      i32.const 40
                      i32.add
                      i32.const 1
                      call $via_make_webgl_gr_context_934
                      local.get 6
                      i32.load offset=52
                      i32.const 0
                      i32.le_s
                      br_if 2 (;@7;)
                      local.get 6
                      i32.load offset=44
                      i32.const 1
                      i32.store
                    end
                    local.get 5
                    i32.const 1
                    i32.add
                    local.tee 5
                    i32.const 25
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  local.get 10
                  i32.const 16
                  i32.add
                  global.set 0
                  br 1 (;@6;)
                end
                unreachable
              end
              local.get 1
              i32.load offset=16
              local.tee 0
              i32.const 1024
              i32.and
              i32.eqz
              if  ;; label = @6
                local.get 1
                local.get 0
                i32.const 2048
                i32.or
                i32.store offset=16
              end
              global.get 0
              i32.const 16
              i32.sub
              local.tee 6
              global.set 0
              local.get 1
              i32.load offset=12
              local.set 0
              local.get 9
              i32.load8_u offset=98
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 0
                i32.const 1
                i32.store8 offset=79
              end
              local.get 1
              local.get 9
              local.get 1
              i32.load
              i32.load offset=88
              call_indirect (type 2)
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 9
                    i32.load offset=36
                    br_table 0 (;@8;) 1 (;@7;) 2 (;@6;)
                  end
                  local.get 1
                  local.get 1
                  i32.load offset=16
                  i32.const 1610612735
                  i32.and
                  i32.store offset=16
                  br 1 (;@6;)
                end
                local.get 1
                local.get 1
                i32.load offset=16
                i32.const -1610612736
                i32.or
                i32.store offset=16
              end
              local.get 1
              local.get 9
              i32.load offset=48
              local.tee 3
              local.get 1
              i32.load offset=52
              local.tee 0
              local.get 0
              local.get 3
              i32.gt_s
              select
              i32.store offset=52
              local.get 9
              i32.load8_u offset=94
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 1
                local.get 1
                i32.load offset=16
                i32.const -3
                i32.and
                i32.store offset=16
              end
              local.get 1
              i32.load offset=56
              local.tee 0
              i32.const 9
              i32.ge_s
              if  ;; label = @6
                local.get 6
                local.get 0
                i32.store offset=4
                local.get 6
                i32.const 8
                i32.store
                i32.const 120687
                local.get 6
                call $fn_423
                local.get 1
                i32.const 8
                i32.store offset=56
              end
              local.get 1
              local.get 9
              i32.load offset=60
              i32.store offset=60
              local.get 1
              local.get 1
              i32.load offset=20
              i32.const -513
              i32.and
              local.get 9
              i32.load8_u offset=90
              i32.const 9
              i32.shl
              i32.or
              i32.store offset=20
              local.get 1
              local.get 1
              i32.load8_u offset=84
              local.get 9
              i32.load8_u offset=76
              i32.or
              i32.store8 offset=84
              local.get 1
              local.get 1
              i32.load8_u offset=85
              local.get 9
              i32.load8_u offset=77
              i32.or
              i32.store8 offset=85
              local.get 1
              local.get 1
              i32.load8_u offset=86
              local.get 9
              i32.load8_u offset=78
              i32.or
              i32.store8 offset=86
              local.get 1
              local.get 1
              i32.load8_u offset=87
              local.get 9
              i32.load8_u offset=79
              i32.or
              i32.store8 offset=87
              local.get 1
              local.get 1
              i32.load8_u offset=88
              local.get 9
              i32.load8_u offset=80
              i32.or
              i32.store8 offset=88
              local.get 1
              local.get 1
              i32.load8_u offset=89
              local.get 9
              i32.load8_u offset=81
              i32.or
              i32.store8 offset=89
              local.get 1
              local.get 1
              i32.load8_u offset=90
              local.get 9
              i32.load8_u offset=82
              i32.or
              i32.store8 offset=90
              local.get 1
              local.get 1
              i32.load8_u offset=91
              local.get 9
              i32.load8_u offset=83
              i32.or
              i32.store8 offset=91
              local.get 1
              local.get 1
              i32.load8_u offset=92
              local.get 9
              i32.load8_u offset=84
              i32.or
              i32.store8 offset=92
              local.get 9
              i32.load8_u offset=95
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 1
                local.get 1
                i32.load offset=20
                i32.const 256
                i32.or
                i32.store offset=20
              end
              local.get 6
              i32.const 16
              i32.add
              global.set 0
              local.get 1
              local.get 1
              i32.load offset=52
              local.tee 3
              local.get 1
              i32.load offset=40
              local.tee 0
              local.get 0
              local.get 3
              i32.gt_s
              select
              local.tee 3
              i32.store offset=40
              local.get 1
              local.get 3
              local.get 1
              i32.load offset=44
              local.tee 0
              local.get 0
              local.get 3
              i32.gt_s
              select
              i32.store offset=44
              local.get 1
              local.get 1
              i32.load offset=12
              local.tee 0
              i32.load8_u offset=13
              local.get 0
              i32.load8_u offset=11
              local.get 0
              i32.load8_u offset=14
              i32.and
              i32.and
              local.get 0
              i32.load offset=4
              i32.const 3
              i32.gt_s
              i32.and
              i32.store offset=8
              local.get 1
              i32.const 512
              local.get 1
              i32.load offset=20
              local.tee 0
              i32.const 14
              i32.shr_u
              i32.const 512
              i32.and
              local.get 9
              i32.load8_u offset=90
              select
              local.get 0
              i32.const -513
              i32.and
              i32.or
              i32.store offset=20
              local.get 12
              local.get 12
              i32.load8_u offset=16
              i32.store8 offset=72
              local.get 15
              i32.const 16
              i32.add
              global.set 0
              local.get 2
              i32.load offset=84
              local.set 9
              local.get 2
              local.get 1
              i32.store offset=84
              block  ;; label = @6
                local.get 9
                i32.eqz
                br_if 0 (;@6;)
                local.get 9
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 9
                local.get 9
                i32.load
                i32.load offset=8
                call_indirect (type 0)
              end
              local.get 2
              i32.const 1850196
              i32.store
              local.get 13
              i32.load offset=72
              local.set 7
            end
            local.get 7
            i32.eqz
            br_if 0 (;@4;)
            local.get 7
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 7
            local.get 7
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 13
          i32.const 160
          i32.add
          global.set 0
          block  ;; label = @4
            local.get 22
            i32.load offset=8
            local.tee 9
            i32.eqz
            br_if 0 (;@4;)
            local.get 9
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 9
            local.get 9
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          block (result i32)  ;; label = @4
            i32.const 1000
            call $allocate_or_abort_207
            local.set 8
            global.get 0
            i32.const 16
            i32.sub
            local.tee 10
            global.set 0
            local.get 8
            local.get 17
            i32.store offset=16
            local.get 8
            i64.const -4294967296
            i64.store offset=8 align=4
            local.get 8
            i32.const 0
            i32.store offset=68
            local.get 8
            i32.const 0
            i32.store8 offset=64
            local.get 8
            i64.const 34359738368
            i64.store offset=56 align=4
            local.get 8
            local.get 8
            i32.const 20
            i32.add
            i32.store offset=52
            local.get 8
            i32.const 1835340
            i32.store
            local.get 8
            local.get 2
            i32.store offset=72
            local.get 8
            i32.const 1852552
            i32.store
            i32.const 0
            local.set 11
            i32.const 40
            call $allocate_or_abort_207
            local.set 2
            local.get 17
            i32.load offset=8
            i32.load offset=68
            local.set 9
            local.get 2
            i64.const 0
            i64.store offset=16 align=4
            local.get 2
            local.get 9
            i32.store offset=12
            local.get 2
            i32.const 1
            i32.store offset=4
            local.get 2
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=24 align=4
            local.get 2
            i32.const 1850696
            i32.store
            local.get 8
            i32.const 0
            i32.store offset=148
            local.get 8
            i32.const 0
            i32.store8 offset=144
            local.get 8
            local.get 2
            i32.store offset=76
            local.get 8
            i64.const 0
            i64.store offset=84 align=4
            local.get 8
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=92 align=4
            local.get 8
            i32.const 0
            i32.store8 offset=108
            local.get 8
            local.get 8
            i32.const 192
            i32.add
            i32.store offset=640
            local.get 8
            i32.const 0
            i32.store8 offset=657
            local.get 8
            i64.const 137438953472
            i64.store offset=644 align=4
            local.get 8
            i32.const 640
            i32.add
            i32.const 0
            call $via_make_webgl_gr_context_3682
            block  ;; label = @5
              local.get 8
              i32.load offset=644
              local.tee 6
              i32.const 0
              i32.gt_s
              if  ;; label = @6
                local.get 8
                i32.load offset=640
                local.set 3
                local.get 6
                i32.const 4
                i32.ge_u
                if  ;; label = @7
                  local.get 6
                  i32.const 2147483644
                  i32.and
                  local.set 9
                  i32.const 0
                  local.set 2
                  loop  ;; label = @8
                    local.get 3
                    local.get 11
                    i32.const 28
                    i32.mul
                    i32.add
                    local.tee 0
                    i32.const 0
                    i32.store
                    local.get 0
                    i64.const 4294967295
                    i64.store offset=24 align=4
                    local.get 0
                    i32.const 0
                    i32.store8 offset=4
                    local.get 0
                    i64.const 4294967295
                    i64.store offset=52 align=4
                    local.get 0
                    i32.const 0
                    i32.store8 offset=32
                    local.get 0
                    i32.const -1
                    i32.store offset=108
                    local.get 0
                    i64.const 4294967295
                    i64.store offset=80 align=4
                    local.get 0
                    i32.const 0
                    i32.store8 offset=60
                    local.get 0
                    i32.const 0
                    i32.store8 offset=88
                    local.get 11
                    i32.const 4
                    i32.add
                    local.set 11
                    local.get 2
                    i32.const 4
                    i32.add
                    local.tee 2
                    local.get 9
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 6
                i32.const 3
                i32.and
                local.tee 9
                if  ;; label = @7
                  i32.const 0
                  local.set 2
                  loop  ;; label = @8
                    local.get 3
                    local.get 11
                    i32.const 28
                    i32.mul
                    i32.add
                    local.tee 0
                    i32.const -1
                    i32.store offset=24
                    local.get 0
                    i32.const 0
                    i32.store
                    local.get 0
                    i32.const 0
                    i32.store8 offset=4
                    local.get 11
                    i32.const 1
                    i32.add
                    local.set 11
                    local.get 2
                    i32.const 1
                    i32.add
                    local.tee 2
                    local.get 9
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                i32.const 0
                local.set 2
                local.get 8
                i32.const 0
                i32.store8 offset=188
                local.get 8
                i32.const 0
                i32.store offset=660
                i32.const 0
                local.set 11
                local.get 6
                i32.const 4
                i32.ge_u
                if  ;; label = @7
                  local.get 6
                  i32.const 2147483644
                  i32.and
                  local.set 9
                  loop  ;; label = @8
                    local.get 3
                    local.get 11
                    i32.const 28
                    i32.mul
                    i32.add
                    local.tee 0
                    i32.const 0
                    i32.store
                    local.get 0
                    i64.const 4294967295
                    i64.store offset=24 align=4
                    local.get 0
                    i32.const 0
                    i32.store8 offset=4
                    local.get 0
                    i64.const 4294967295
                    i64.store offset=52 align=4
                    local.get 0
                    i32.const 0
                    i32.store8 offset=32
                    local.get 0
                    i32.const -1
                    i32.store offset=108
                    local.get 0
                    i64.const 4294967295
                    i64.store offset=80 align=4
                    local.get 0
                    i32.const 0
                    i32.store8 offset=60
                    local.get 0
                    i32.const 0
                    i32.store8 offset=88
                    local.get 11
                    i32.const 4
                    i32.add
                    local.set 11
                    local.get 23
                    i32.const 4
                    i32.add
                    local.tee 23
                    local.get 9
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 6
                i32.const 3
                i32.and
                local.tee 9
                i32.eqz
                br_if 1 (;@5;)
                loop  ;; label = @7
                  local.get 3
                  local.get 11
                  i32.const 28
                  i32.mul
                  i32.add
                  local.tee 0
                  i32.const -1
                  i32.store offset=24
                  local.get 0
                  i32.const 0
                  i32.store
                  local.get 0
                  i32.const 0
                  i32.store8 offset=4
                  local.get 11
                  i32.const 1
                  i32.add
                  local.set 11
                  local.get 2
                  i32.const 1
                  i32.add
                  local.tee 2
                  local.get 9
                  i32.ne
                  br_if 0 (;@7;)
                end
                br 1 (;@5;)
              end
              local.get 8
              i32.const 0
              i32.store8 offset=188
              local.get 8
              i32.const 0
              i32.store offset=660
            end
            local.get 8
            i64.const 0
            i64.store offset=820 align=4
            local.get 8
            i32.const 0
            i32.store offset=808
            local.get 8
            i32.const 31
            i32.store offset=772
            local.get 8
            i32.const 0
            i32.store offset=728
            local.get 8
            i32.const 0
            i32.store offset=716
            local.get 8
            i32.const 0
            i32.store offset=704
            local.get 8
            i32.const 0
            i32.store offset=692
            local.get 8
            i32.const 0
            i32.store offset=680
            local.get 8
            i32.const 0
            i32.store offset=668
            local.get 8
            i32.const 0
            i32.store8 offset=657
            local.get 8
            i32.const 844
            i32.add
            i32.const 0
            i32.const 108
            memory.fill
            local.get 8
            i32.const 0
            i32.store offset=976
            local.get 8
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=960 align=8
            local.get 8
            i32.const 980
            i32.add
            local.tee 2
            i32.const 0
            i32.store offset=12
            local.get 2
            local.get 8
            i32.store
            local.get 2
            local.get 2
            i32.const 4
            i32.add
            local.tee 9
            i32.store offset=8
            local.get 2
            local.get 9
            i32.store offset=4
            local.get 8
            i32.const 0
            i32.store16 offset=996
            loop  ;; label = @5
              local.get 8
              i32.load offset=72
              i32.load offset=4
              local.tee 9
              i32.const 1572
              i32.add
              local.get 9
              i32.load offset=1568
              call_indirect (type 1)
              local.tee 9
              i32.const 1285
              i32.ne
              if  ;; label = @6
                block  ;; label = @7
                  local.get 9
                  br_if 2 (;@5;)
                  local.get 8
                  i32.load8_u offset=64
                  i32.const 1
                  i32.eq
                  if  ;; label = @8
                    local.get 8
                    i32.const 0
                    i32.store8 offset=64
                  end
                  local.get 8
                  i32.load offset=72
                  i32.load offset=84
                  local.tee 9
                  if  ;; label = @8
                    local.get 9
                    i32.const 1
                    i32.atomic.rmw.add offset=4
                    drop
                  end
                  local.get 10
                  local.get 9
                  i32.store offset=12
                  local.get 8
                  local.get 10
                  i32.const 12
                  i32.add
                  call $fn_602
                  block  ;; label = @8
                    local.get 10
                    i32.load offset=12
                    local.tee 9
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 9
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 9
                    local.get 9
                    i32.load
                    i32.load offset=8
                    call_indirect (type 0)
                  end
                  block  ;; label = @8
                    local.get 8
                    i32.load offset=8
                    i32.load offset=12
                    i32.load offset=100
                    local.tee 6
                    i32.eqz
                    if  ;; label = @9
                      i32.const 0
                      local.set 23
                      br 1 (;@8;)
                    end
                    local.get 6
                    i32.const 178956971
                    i32.ge_u
                    br_if 1 (;@7;)
                    local.get 6
                    i32.const 24
                    i32.mul
                    local.tee 3
                    call $allocate_or_abort_207
                    local.tee 23
                    local.set 2
                    local.get 3
                    i32.const 24
                    i32.sub
                    local.tee 0
                    i32.const 24
                    i32.div_u
                    local.tee 9
                    i32.const 3
                    i32.and
                    i32.const 3
                    i32.ne
                    if  ;; label = @9
                      local.get 9
                      i32.const 1
                      i32.add
                      i32.const 3
                      i32.and
                      local.set 9
                      i32.const 0
                      local.set 11
                      loop  ;; label = @10
                        local.get 2
                        i32.const 0
                        i32.store8 offset=20
                        local.get 2
                        i32.const 0
                        i32.store offset=16
                        local.get 2
                        i32.const 0
                        i32.store8 offset=12
                        local.get 2
                        i32.const 0
                        i32.store offset=8
                        local.get 2
                        i32.const 0
                        i32.store8 offset=4
                        local.get 2
                        i32.const 0
                        i32.store
                        local.get 2
                        i32.const 24
                        i32.add
                        local.set 2
                        local.get 11
                        i32.const 1
                        i32.add
                        local.tee 11
                        local.get 9
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 0
                    i32.const 72
                    i32.lt_u
                    br_if 0 (;@8;)
                    local.get 3
                    local.get 23
                    i32.add
                    local.set 9
                    loop  ;; label = @9
                      local.get 2
                      i32.const 0
                      i32.store8 offset=92
                      local.get 2
                      i32.const 0
                      i32.store offset=88
                      local.get 2
                      i32.const 0
                      i32.store8 offset=84
                      local.get 2
                      i32.const 0
                      i32.store offset=80
                      local.get 2
                      i32.const 0
                      i32.store8 offset=76
                      local.get 2
                      i32.const 0
                      i32.store offset=72
                      local.get 2
                      i32.const 0
                      i32.store8 offset=68
                      local.get 2
                      i32.const 0
                      i32.store offset=64
                      local.get 2
                      i32.const 0
                      i32.store8 offset=60
                      local.get 2
                      i32.const 0
                      i32.store offset=56
                      local.get 2
                      i32.const 0
                      i32.store8 offset=52
                      local.get 2
                      i32.const 0
                      i32.store offset=48
                      local.get 2
                      i32.const 0
                      i32.store8 offset=44
                      local.get 2
                      i32.const 0
                      i32.store offset=40
                      local.get 2
                      i32.const 0
                      i32.store8 offset=36
                      local.get 2
                      i32.const 0
                      i32.store offset=32
                      local.get 2
                      i32.const 0
                      i32.store8 offset=28
                      local.get 2
                      i32.const 0
                      i32.store offset=24
                      local.get 2
                      i32.const 0
                      i32.store8 offset=20
                      local.get 2
                      i32.const 0
                      i32.store offset=16
                      local.get 2
                      i32.const 0
                      i32.store8 offset=12
                      local.get 2
                      i32.const 0
                      i32.store offset=8
                      local.get 2
                      i32.const 0
                      i32.store8 offset=4
                      local.get 2
                      i32.const 0
                      i32.store
                      local.get 2
                      i32.const 96
                      i32.add
                      local.tee 2
                      local.get 9
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 8
                  i32.load offset=820
                  local.set 9
                  local.get 8
                  local.get 23
                  i32.store offset=820
                  local.get 9
                  if  ;; label = @8
                    local.get 9
                    call $free
                  end
                  local.get 8
                  i32.const 36671
                  i32.store offset=688
                  local.get 8
                  i32.const 34963
                  i32.store offset=676
                  local.get 8
                  i32.const 34962
                  i32.store offset=664
                  local.get 8
                  local.get 6
                  i32.store offset=824
                  local.get 8
                  i32.load offset=72
                  i32.load offset=84
                  local.tee 2
                  i32.load offset=148
                  local.set 9
                  local.get 8
                  i32.const 0
                  i32.store offset=728
                  local.get 8
                  i32.const 0
                  i32.store8 offset=720
                  local.get 8
                  i32.const 0
                  i32.store offset=716
                  local.get 8
                  i32.const 0
                  i32.store offset=704
                  local.get 8
                  i32.const 0
                  i32.store8 offset=696
                  local.get 8
                  i32.const 0
                  i32.store offset=692
                  local.get 8
                  i32.const 0
                  i32.store offset=680
                  local.get 8
                  i32.const 0
                  i32.store8 offset=672
                  local.get 8
                  i32.const 0
                  i32.store offset=668
                  local.get 8
                  i32.const 30957
                  i32.const 35051
                  local.get 9
                  i32.const 3
                  i32.eq
                  local.tee 9
                  select
                  i32.store offset=712
                  local.get 8
                  i32.const 30956
                  i32.const 35052
                  local.get 9
                  select
                  i32.store offset=700
                  local.get 8
                  i32.const 0
                  i32.store8 offset=708
                  local.get 8
                  i32.const 0
                  i32.store8 offset=684
                  local.get 8
                  i32.const 0
                  i32.store8 offset=732
                  block  ;; label = @8
                    local.get 2
                    i32.load8_u offset=170
                    i32.const 8
                    i32.and
                    i32.eqz
                    br_if 0 (;@8;)
                    i32.const 40
                    call $allocate_or_abort_207
                    local.tee 3
                    i64.const 0
                    i64.store offset=4 align=4
                    local.get 3
                    i32.const 32
                    i32.store
                    local.get 3
                    local.get 8
                    i32.store offset=32
                    local.get 3
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    v128.store offset=12 align=4
                    local.get 3
                    local.get 2
                    i32.load offset=12
                    i32.load offset=100
                    local.tee 0
                    i32.store offset=36
                    i32.const -1
                    local.get 0
                    i32.const 3
                    i32.shl
                    local.tee 2
                    local.get 0
                    i32.const 536870911
                    i32.gt_u
                    select
                    call $allocate_or_abort_207
                    local.set 9
                    block  ;; label = @9
                      local.get 0
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 2
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 9
                      i32.const 0
                      local.get 2
                      memory.fill
                    end
                    local.get 3
                    local.get 9
                    i32.store offset=28
                    local.get 8
                    i32.load offset=968
                    local.set 2
                    local.get 8
                    local.get 3
                    i32.store offset=968
                    local.get 2
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 2
                    i32.load offset=28
                    local.set 9
                    local.get 2
                    i32.const 0
                    i32.store offset=28
                    local.get 9
                    if  ;; label = @9
                      local.get 9
                      call $free
                    end
                    local.get 2
                    call $via_make_webgl_gr_context_3681
                    call $free
                  end
                  local.get 10
                  i32.const 16
                  i32.add
                  global.set 0
                  local.get 8
                  br 3 (;@4;)
                end
              else
                local.get 8
                i32.const 1
                i32.store8 offset=64
                br 1 (;@5;)
              end
            end
            unreachable
          end
          local.set 23
        end
        local.get 22
        i32.const 16
        i32.add
        global.set 0
        local.get 17
        i32.load offset=60
        local.set 9
        local.get 17
        local.get 23
        i32.store offset=60
        local.get 9
        if  ;; label = @3
          local.get 9
          local.get 9
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        block  ;; label = @3
          local.get 21
          i32.load offset=4
          local.tee 9
          i32.eqz
          br_if 0 (;@3;)
          local.get 9
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 9
          local.get 9
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        block  ;; label = @3
          local.get 17
          local.get 17
          i32.load
          i32.load offset=16
          call_indirect (type 1)
          if  ;; label = @4
            local.get 19
            local.get 17
            i32.store offset=120
            br 1 (;@3;)
          end
          local.get 19
          i32.const 0
          i32.store offset=120
          local.get 17
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 17
          local.get 17
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 21
        i32.const 16
        i32.add
        global.set 0
        block  ;; label = @3
          local.get 19
          i32.load offset=116
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=4
          local.tee 9
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 2
          local.get 9
          i32.const 1
          i32.sub
          i32.store offset=4
          local.get 9
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 19
        i32.load offset=120
        local.tee 9
        if  ;; label = @3
          local.get 9
          i32.load offset=8
          i32.load offset=120
          local.tee 9
          local.get 9
          i32.load offset=20
          i32.const -4194305
          i32.and
          i32.store offset=20
          local.get 19
          i32.load offset=120
          local.set 24
        end
        block  ;; label = @3
          local.get 19
          i32.load offset=124
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=4
          local.tee 9
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 2
          local.get 9
          i32.const 1
          i32.sub
          i32.store offset=4
          local.get 9
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 19
        i32.const 128
        i32.add
        global.set 0
        local.get 24
        return
      end
      call $fn_479
      unreachable
    end
    call $fn_407
    unreachable)

  ;; Function 5900
  (func $fn_5900 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 1
    call $fn_537
    local.get 0
    local.get 3
    local.get 2
    call $fn_3624
    drop
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5901
  (func $fn_5901 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32)
    local.get 1
    i32.const 1
    i32.and
    local.set 6
    block (result i32)  ;; label = @1
      local.get 2
      i32.load8_u offset=55
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 1
        i32.const 8
        i32.shr_s
        local.tee 5
        local.get 6
        i32.eqz
        br_if 1 (;@1;)
        drop
        local.get 3
        i32.load
        local.get 5
        i32.add
        i32.load
        br 1 (;@1;)
      end
      local.get 1
      i32.const 8
      i32.shr_s
      local.get 6
      i32.eqz
      br_if 0 (;@1;)
      drop
      local.get 2
      local.get 0
      i32.load offset=4
      i32.store offset=56
      i32.const 0
      local.set 3
      i32.const 0
    end
    local.set 5
    local.get 0
    local.get 2
    local.get 3
    local.get 5
    i32.add
    local.get 4
    i32.const 2
    local.get 1
    i32.const 2
    i32.and
    select
    local.get 0
    i32.load
    i32.load offset=28
    call_indirect (type 6))
  ;; Function 5902
  (func $fn_5902 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 3
    global.set 0
    local.get 0
    local.get 0
    i32.load
    local.tee 4
    i32.const 8
    i32.sub
    i32.load
    local.tee 6
    i32.add
    local.set 5
    block  ;; label = @1
      local.get 4
      i32.const 4
      i32.sub
      i32.load
      local.tee 4
      i32.load offset=4
      local.get 2
      i32.load offset=4
      i32.eq
      if  ;; label = @2
        i32.const 0
        local.get 5
        local.get 6
        select
        local.set 0
        br 1 (;@1;)
      end
      local.get 0
      local.get 5
      i32.ge_s
      if  ;; label = @2
        local.get 3
        i32.const 0
        i32.store offset=16
        local.get 3
        local.get 2
        i32.store offset=12
        local.get 3
        local.get 0
        i32.store offset=8
        local.get 3
        local.get 4
        i32.store offset=4
        local.get 3
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=20 align=4
        local.get 3
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=36 align=4
        local.get 3
        i32.const 0
        i32.store offset=60
        local.get 3
        i64.const 72057594037927937
        i64.store offset=52 align=4
        local.get 4
        local.get 3
        i32.const 4
        i32.add
        local.get 5
        local.get 5
        i32.const 1
        i32.const 0
        local.get 4
        i32.load
        i32.load offset=20
        call_indirect (type 11)
        local.get 3
        i32.load offset=28
        br_if 1 (;@1;)
      end
      local.get 3
      i32.const 0
      i32.store offset=16
      local.get 3
      local.get 1
      i32.store offset=12
      local.get 3
      local.get 0
      i32.store offset=8
      local.get 3
      local.get 2
      i32.store offset=4
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=20 align=4
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=36 align=4
      local.get 3
      i64.const 0
      i64.store offset=51 align=1
      local.get 3
      i32.const 0
      i32.store offset=60
      local.get 3
      i32.const 1
      i32.store8 offset=59
      local.get 4
      local.get 3
      i32.const 4
      i32.add
      local.get 5
      i32.const 1
      i32.const 0
      local.get 4
      i32.load
      i32.load offset=24
      call_indirect (type 9)
      i32.const 0
      local.set 0
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.load offset=40
          br_table 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        local.get 3
        i32.load offset=24
        i32.const 0
        local.get 3
        i32.load offset=36
        i32.const 1
        i32.eq
        select
        i32.const 0
        local.get 3
        i32.load offset=32
        i32.const 1
        i32.eq
        select
        i32.const 0
        local.get 3
        i32.load offset=44
        i32.const 1
        i32.eq
        select
        local.set 0
        br 1 (;@1;)
      end
      local.get 3
      i32.load offset=28
      i32.const 1
      i32.ne
      if  ;; label = @2
        local.get 3
        i32.load offset=44
        br_if 1 (;@1;)
        local.get 3
        i32.load offset=32
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
        local.get 3
        i32.load offset=36
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
      end
      local.get 3
      i32.load offset=20
      local.set 0
    end
    local.get 3
    i32.const -64
    i32.sub
    global.set 0
    local.get 0)
  ;; Function 5903
  (func $fn_5903 (type 2) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    local.get 2
    i32.const 5
    i32.add
    local.tee 0
    local.get 0
    local.get 1
    call $fn_2138
    call $fn_2699
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5904
  ;; Inferred from instructions and callers
  (func $allocate_at_least_one_byte_5904 (type 1) (param $size i32) (result i32)
    i32.const 1
    local.get $size
    local.get $size
    i32.const 1
    i32.le_u
    select
    call $malloc)
  ;; Function 5905
  ;; Public source: is_leap | match: likely
  ;; Inferred from instructions and callers
  (func $is_leap_year_since_1900_5905 (type 1) (param $yearsSince1900 i32) (result i32)
    local.get $yearsSince1900
    i32.const 2000
    i32.sub
    local.get $yearsSince1900
    local.get $yearsSince1900
    i32.const 2147481747
    i32.gt_s
    select
    local.tee $yearsSince1900
    i32.const 3
    i32.and
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get $yearsSince1900
    i32.const 1900
    i32.add
    local.tee $yearsSince1900
    i32.const 100
    i32.rem_s
    if  ;; label = @1
      i32.const 1
      return
    end
    local.get $yearsSince1900
    i32.const 400
    i32.rem_s
    i32.eqz)
  ;; Function 5906
  (func $fn_5906 (type 1) (param i32) (result i32)
    (local i32 i32)
    i32.const 126303
    local.set 1
    block  ;; label = @1
      local.get 0
      i32.const 63
      i32.and
      local.tee 2
      i32.const 49
      i32.gt_u
      br_if 0 (;@1;)
      i32.const 907344
      local.set 1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 1
        local.tee 0
        i32.const 1
        i32.add
        local.set 1
        local.get 0
        i32.load8_u
        br_if 0 (;@2;)
        local.get 2
        i32.const 1
        i32.sub
        local.tee 2
        br_if 0 (;@2;)
      end
    end
    local.get 1)
  ;; Function 5907
  ;; Initial table slot: 9099
  (func $fn_5907 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 899784
    i32.store
    loop (result i32)  ;; label = @1
      local.get 0
      i32.load offset=12
      local.get 0
      i32.load offset=8
      local.tee 2
      i32.sub
      i32.const 2
      i32.shr_s
      local.get 1
      i32.le_u
      if (result i32)  ;; label = @2
        local.get 0
        i32.const 144
        i32.add
        call $fn_296
        drop
        local.get 0
        i32.load offset=8
        local.tee 1
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.store offset=12
          local.get 0
          i32.const 20
          i32.add
          local.get 1
          local.get 0
          i32.load offset=16
          local.get 1
          i32.sub
          i32.const 2
          i32.shr_s
          call $fn_5925
        end
        local.get 0
      else
        block  ;; label = @3
          local.get 2
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i32.load offset=4
          local.tee 3
          i32.const 1
          i32.sub
          i32.store offset=4
          local.get 3
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 1
        i32.const 1
        i32.add
        local.set 1
        br 1 (;@1;)
      end
    end)
  ;; Function 5908
  ;; Public source: std::__2::ctype<char>::~ctype() | match: exact
  ;; Initial table slot: 9102
  (func $fn_5908 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 899804
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=12
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      call $free
    end
    local.get 0)
  ;; Function 5909
  ;; Initial table slot: 9151, 9152
  (func $fn_5909 (type 15) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    local.get 4
    local.get 2
    i32.store
    local.get 7
    local.get 5
    i32.store
    i32.const 3)
  ;; Function 5910
  ;; Public source: std::__2::__libcpp_mb_cur_max_l[abi:nqn230103](__locale_struct*) | match: likely
  (func $fn_5910 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 1853172
    i32.load
    local.set 1
    local.get 0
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
    local.get 1
    local.get 1
    i32.const 1871736
    i32.eq
    select
    local.set 0
    i32.const 4
    i32.const 1
    i32.const 1853172
    i32.load
    i32.load
    select
    local.get 0
    if  ;; label = @1
      i32.const 1853172
      i32.const 1871736
      local.get 0
      local.get 0
      i32.const -1
      i32.eq
      select
      i32.store
    end)
  ;; Function 5911
  ;; Public source: set_ootf_Y(SkColorSpace const*, float*) | src/core/SkColorSpaceXformSteps.cpp | match: likely
  (func $fn_5911 (type 2) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 8
    i32.add
    i32.const 130172
    i32.const 130200
    call $fn_509
    local.get 0
    local.get 2
    i32.load offset=8
    local.get 2
    i32.const 12
    i32.add
    call $fn_5171
    block  ;; label = @1
      local.get 2
      i32.load offset=8
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      call $free
    end
    local.get 1
    local.get 2
    f32.load offset=12
    f32.const 0x1.0d013ap-2 (;=0.2627;)
    f32.mul
    f32.const 0x0p+0 (;=0;)
    f32.add
    local.get 2
    f32.load offset=24
    f32.const 0x1.5b22dp-1 (;=0.678;)
    f32.mul
    f32.add
    local.get 2
    f32.load offset=36
    f32.const 0x1.e5c91ep-5 (;=0.0593;)
    f32.mul
    f32.add
    f32.store
    local.get 1
    local.get 2
    f32.load offset=16
    f32.const 0x1.0d013ap-2 (;=0.2627;)
    f32.mul
    f32.const 0x0p+0 (;=0;)
    f32.add
    local.get 2
    f32.load offset=28
    f32.const 0x1.5b22dp-1 (;=0.678;)
    f32.mul
    f32.add
    local.get 2
    f32.load offset=40
    f32.const 0x1.e5c91ep-5 (;=0.0593;)
    f32.mul
    f32.add
    f32.store offset=4
    local.get 1
    local.get 2
    f32.load offset=20
    f32.const 0x1.0d013ap-2 (;=0.2627;)
    f32.mul
    f32.const 0x0p+0 (;=0;)
    f32.add
    local.get 2
    f32.load offset=32
    f32.const 0x1.5b22dp-1 (;=0.678;)
    f32.mul
    f32.add
    local.get 2
    f32.load offset=44
    f32.const 0x1.e5c91ep-5 (;=0.0593;)
    f32.mul
    f32.add
    f32.store offset=8
    local.get 2
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 5912
  ;; Public source: std::__2::__libcpp_mbrtowc_l[abi:nqn230103](wchar_t*, char const*, unsigned long, __mbstate_t*, __locale_struct*) | match: likely
  (func $fn_5912 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32)
    i32.const 1853172
    i32.load
    local.set 5
    local.get 4
    if  ;; label = @1
      i32.const 1853172
      i32.const 1871736
      local.get 4
      local.get 4
      i32.const -1
      i32.eq
      select
      i32.store
    end
    i32.const -1
    local.get 5
    local.get 5
    i32.const 1871736
    i32.eq
    select
    local.set 4
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    call $via_make_webgl_gr_context_2706
    local.get 4
    if  ;; label = @1
      i32.const 1853172
      i32.load
      drop
      local.get 4
      if  ;; label = @2
        i32.const 1853172
        i32.const 1871736
        local.get 4
        local.get 4
        i32.const -1
        i32.eq
        select
        i32.store
      end
    end)
  ;; Function 5913
  ;; Public source: std::__2::codecvt<wchar_t, char, __mbstate_t>::~codecvt() | match: exact
  ;; Initial table slot: 9112
  (func $fn_5913 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 900888
    i32.store
    local.get 0
    i32.load offset=8
    call $fn_478
    i32.ne
    if  ;; label = @1
      local.get 0
      i32.load offset=8
      call $fn_3658
    end
    local.get 0)
  ;; Function 5914
  ;; Initial table slot: 9164, 9172
  (func $fn_5914 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    i32.const 0
    local.set 1
    local.get 2
    local.set 0
    loop  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.get 3
        i32.ge_u
        br_if 0 (;@2;)
        local.get 1
        local.get 4
        i32.ge_u
        br_if 0 (;@2;)
        block (result i32)  ;; label = @3
          i32.const 1
          local.get 0
          i32.load8_s
          local.tee 5
          i32.const 0
          i32.ge_s
          br_if 0 (;@3;)
          drop
          local.get 5
          i32.const -62
          i32.lt_u
          br_if 1 (;@2;)
          local.get 5
          i32.const -33
          i32.le_u
          if  ;; label = @4
            local.get 3
            local.get 0
            i32.sub
            i32.const 2
            i32.lt_s
            br_if 2 (;@2;)
            local.get 0
            i32.load8_s offset=1
            i32.const -64
            i32.ge_s
            br_if 2 (;@2;)
            i32.const 2
            br 1 (;@3;)
          end
          local.get 5
          i32.const 255
          i32.and
          local.set 6
          local.get 5
          i32.const -17
          i32.le_u
          if  ;; label = @4
            local.get 3
            local.get 0
            i32.sub
            i32.const 3
            i32.lt_s
            br_if 2 (;@2;)
            local.get 0
            i32.load8_s offset=2
            local.get 0
            i32.load8_s offset=1
            local.set 5
            block  ;; label = @5
              block  ;; label = @6
                local.get 6
                i32.const 237
                i32.ne
                if  ;; label = @7
                  local.get 6
                  i32.const 224
                  i32.ne
                  br_if 1 (;@6;)
                  local.get 5
                  i32.const -32
                  i32.and
                  i32.const -96
                  i32.eq
                  br_if 2 (;@5;)
                  br 5 (;@2;)
                end
                local.get 5
                i32.const -96
                i32.ge_s
                br_if 4 (;@2;)
                br 1 (;@5;)
              end
              local.get 5
              i32.const -65
              i32.gt_s
              br_if 3 (;@2;)
            end
            i32.const -64
            i32.ge_s
            br_if 2 (;@2;)
            i32.const 3
            br 1 (;@3;)
          end
          local.get 5
          i32.const -12
          i32.gt_u
          br_if 1 (;@2;)
          local.get 3
          local.get 0
          i32.sub
          i32.const 4
          i32.lt_s
          br_if 1 (;@2;)
          local.get 4
          local.get 1
          i32.sub
          i32.const 2
          i32.lt_u
          br_if 1 (;@2;)
          local.get 0
          i32.load8_s offset=3
          local.get 0
          i32.load8_s offset=2
          local.get 0
          i32.load8_s offset=1
          local.set 5
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 6
                  i32.const 240
                  i32.sub
                  br_table 0 (;@7;) 2 (;@5;) 2 (;@5;) 2 (;@5;) 1 (;@6;) 2 (;@5;)
                end
                local.get 5
                i32.const 112
                i32.add
                i32.const 255
                i32.and
                i32.const 48
                i32.ge_u
                br_if 4 (;@2;)
                br 2 (;@4;)
              end
              local.get 5
              i32.const -112
              i32.ge_s
              br_if 3 (;@2;)
              br 1 (;@4;)
            end
            local.get 5
            i32.const -65
            i32.gt_s
            br_if 2 (;@2;)
          end
          i32.const -65
          i32.gt_s
          br_if 1 (;@2;)
          i32.const -65
          i32.gt_s
          br_if 1 (;@2;)
          local.get 6
          i32.const 18
          i32.shl
          i32.const 1835008
          i32.and
          local.get 5
          i32.const 48
          i32.and
          i32.const 12
          i32.shl
          i32.or
          i32.const 1114111
          i32.gt_u
          br_if 1 (;@2;)
          local.get 1
          i32.const 1
          i32.add
          local.set 1
          i32.const 4
        end
        local.set 5
        local.get 1
        i32.const 1
        i32.add
        local.set 1
        local.get 0
        local.get 5
        i32.add
        local.set 0
        br 1 (;@1;)
      end
    end
    local.get 0
    local.get 2
    i32.sub)
  ;; Function 5915
  ;; Initial table slot: 9160, 9168
  (func $fn_5915 (type 15) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    block (result i32)  ;; label = @1
      local.get 0
      local.get 2
      i32.store offset=12
      local.get 0
      local.get 5
      i32.store offset=8
      block  ;; label = @2
        block  ;; label = @3
          loop  ;; label = @4
            block  ;; label = @5
              local.get 2
              local.get 3
              i32.ge_u
              br_if 0 (;@5;)
              local.get 5
              local.get 6
              i32.ge_u
              br_if 0 (;@5;)
              local.get 0
              block (result i32)  ;; label = @6
                local.get 2
                i32.load8_s
                local.tee 1
                i32.const 0
                i32.ge_s
                if  ;; label = @7
                  local.get 5
                  local.get 1
                  i32.store16
                  i32.const 1
                  br 1 (;@6;)
                end
                local.get 1
                i32.const -62
                i32.lt_u
                br_if 4 (;@2;)
                local.get 1
                i32.const 255
                i32.and
                local.set 9
                local.get 1
                i32.const -33
                i32.le_u
                if  ;; label = @7
                  i32.const 1
                  local.get 3
                  local.get 2
                  i32.sub
                  i32.const 2
                  i32.lt_s
                  br_if 6 (;@1;)
                  drop
                  i32.const 2
                  local.set 1
                  local.get 2
                  i32.load8_u offset=1
                  local.tee 8
                  i32.const 192
                  i32.and
                  i32.const 128
                  i32.ne
                  br_if 4 (;@3;)
                  local.get 5
                  local.get 8
                  i32.const 63
                  i32.and
                  local.get 9
                  i32.const 6
                  i32.shl
                  i32.const 1984
                  i32.and
                  i32.or
                  i32.store16
                  i32.const 2
                  br 1 (;@6;)
                end
                local.get 1
                i32.const -17
                i32.le_u
                if  ;; label = @7
                  i32.const 1
                  local.set 1
                  local.get 3
                  local.get 2
                  i32.sub
                  local.tee 10
                  i32.const 2
                  i32.lt_s
                  br_if 4 (;@3;)
                  local.get 2
                  i32.load8_s offset=1
                  local.set 8
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 9
                      i32.const 237
                      i32.ne
                      if  ;; label = @10
                        local.get 9
                        i32.const 224
                        i32.ne
                        br_if 1 (;@9;)
                        local.get 8
                        i32.const -32
                        i32.and
                        i32.const -96
                        i32.ne
                        br_if 8 (;@2;)
                        br 2 (;@8;)
                      end
                      local.get 8
                      i32.const -96
                      i32.ge_s
                      br_if 7 (;@2;)
                      br 1 (;@8;)
                    end
                    local.get 8
                    i32.const -65
                    i32.gt_s
                    br_if 6 (;@2;)
                  end
                  local.get 10
                  i32.const 2
                  i32.eq
                  br_if 4 (;@3;)
                  i32.const 2
                  local.set 1
                  local.get 2
                  i32.load8_u offset=2
                  local.tee 10
                  i32.const 192
                  i32.and
                  i32.const 128
                  i32.ne
                  br_if 4 (;@3;)
                  local.get 5
                  local.get 10
                  i32.const 63
                  i32.and
                  local.get 8
                  i32.const 63
                  i32.and
                  i32.const 6
                  i32.shl
                  local.get 9
                  i32.const 12
                  i32.shl
                  i32.or
                  i32.or
                  i32.store16
                  i32.const 3
                  br 1 (;@6;)
                end
                local.get 1
                i32.const -12
                i32.gt_u
                br_if 4 (;@2;)
                i32.const 1
                local.set 1
                local.get 3
                local.get 2
                i32.sub
                local.tee 10
                i32.const 2
                i32.lt_s
                br_if 3 (;@3;)
                local.get 2
                i32.load8_u offset=1
                local.tee 11
                i32.extend8_s
                local.set 8
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 9
                        i32.const 240
                        i32.sub
                        br_table 0 (;@10;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 1 (;@9;) 2 (;@8;)
                      end
                      local.get 8
                      i32.const 112
                      i32.add
                      i32.const 255
                      i32.and
                      i32.const 48
                      i32.ge_u
                      br_if 7 (;@2;)
                      br 2 (;@7;)
                    end
                    local.get 8
                    i32.const -112
                    i32.ge_s
                    br_if 6 (;@2;)
                    br 1 (;@7;)
                  end
                  local.get 8
                  i32.const -65
                  i32.gt_s
                  br_if 5 (;@2;)
                end
                local.get 10
                i32.const 2
                i32.eq
                br_if 3 (;@3;)
                local.get 2
                i32.load8_u offset=2
                local.tee 8
                i32.const 192
                i32.and
                i32.const 128
                i32.ne
                br_if 4 (;@2;)
                local.get 10
                i32.const 3
                i32.eq
                br_if 3 (;@3;)
                local.get 2
                i32.load8_u offset=3
                local.tee 10
                i32.const 192
                i32.and
                i32.const 128
                i32.ne
                br_if 4 (;@2;)
                local.get 6
                local.get 5
                i32.sub
                i32.const 3
                i32.lt_s
                br_if 3 (;@3;)
                i32.const 2
                local.set 1
                local.get 11
                i32.const 12
                i32.shl
                i32.const 196608
                i32.and
                local.get 9
                i32.const 7
                i32.and
                local.tee 9
                i32.const 18
                i32.shl
                i32.or
                i32.const 1114111
                i32.gt_u
                br_if 3 (;@3;)
                local.get 5
                local.get 10
                i32.const 63
                i32.and
                local.get 8
                i32.const 6
                i32.shl
                i32.const 960
                i32.and
                i32.or
                i32.const 56320
                i32.or
                i32.store16 offset=2
                local.get 5
                local.get 8
                i32.const 4
                i32.shr_u
                i32.const 3
                i32.and
                local.get 11
                i32.const 2
                i32.shl
                local.tee 1
                i32.const 192
                i32.and
                local.get 9
                i32.const 8
                i32.shl
                i32.or
                local.get 1
                i32.const 60
                i32.and
                i32.or
                i32.or
                i32.const 16320
                i32.add
                i32.const 55296
                i32.or
                i32.store16
                local.get 5
                i32.const 2
                i32.add
                local.set 5
                i32.const 4
              end
              local.get 2
              i32.add
              local.tee 2
              i32.store offset=12
              local.get 0
              local.get 5
              i32.const 2
              i32.add
              local.tee 5
              i32.store offset=8
              br 1 (;@4;)
            end
          end
          local.get 2
          local.get 3
          i32.lt_u
          local.set 1
        end
        local.get 1
        br 1 (;@1;)
      end
      i32.const 2
    end
    local.get 4
    local.get 0
    i32.load offset=12
    i32.store
    local.get 7
    local.get 0
    i32.load offset=8
    i32.store
    local.get 0
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5916
  ;; Initial table slot: 9159, 9167
  (func $fn_5916 (type 15) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    block (result i32)  ;; label = @1
      local.get 0
      local.get 2
      i32.store offset=12
      local.get 0
      local.get 5
      i32.store offset=8
      block  ;; label = @2
        loop  ;; label = @3
          local.get 2
          local.get 3
          i32.ge_u
          if  ;; label = @4
            i32.const 0
            local.set 5
            br 2 (;@2;)
          end
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.load16_u
              local.tee 1
              i32.const 127
              i32.le_u
              if  ;; label = @6
                i32.const 1
                local.set 5
                local.get 6
                local.get 0
                i32.load offset=8
                local.tee 2
                i32.sub
                i32.const 0
                i32.le_s
                br_if 4 (;@2;)
                local.get 0
                local.get 2
                i32.const 1
                i32.add
                i32.store offset=8
                local.get 2
                local.get 1
                i32.store8
                br 1 (;@5;)
              end
              local.get 1
              i32.const 2047
              i32.le_u
              if  ;; label = @6
                local.get 6
                local.get 0
                i32.load offset=8
                local.tee 2
                i32.sub
                i32.const 2
                i32.lt_s
                br_if 2 (;@4;)
                local.get 0
                local.get 2
                i32.const 1
                i32.add
                i32.store offset=8
                local.get 2
                local.get 1
                i32.const 6
                i32.shr_u
                i32.const 192
                i32.or
                i32.store8
                local.get 0
                local.get 0
                i32.load offset=8
                local.tee 2
                i32.const 1
                i32.add
                i32.store offset=8
                local.get 2
                local.get 1
                i32.const 63
                i32.and
                i32.const 128
                i32.or
                i32.store8
                br 1 (;@5;)
              end
              local.get 1
              i32.const 55295
              i32.le_u
              if  ;; label = @6
                local.get 6
                local.get 0
                i32.load offset=8
                local.tee 2
                i32.sub
                i32.const 3
                i32.lt_s
                br_if 2 (;@4;)
                local.get 0
                local.get 2
                i32.const 1
                i32.add
                i32.store offset=8
                local.get 2
                local.get 1
                i32.const 12
                i32.shr_u
                i32.const 224
                i32.or
                i32.store8
                local.get 0
                local.get 0
                i32.load offset=8
                local.tee 2
                i32.const 1
                i32.add
                i32.store offset=8
                local.get 2
                local.get 1
                i32.const 6
                i32.shr_u
                i32.const 63
                i32.and
                i32.const 128
                i32.or
                i32.store8
                local.get 0
                local.get 0
                i32.load offset=8
                local.tee 2
                i32.const 1
                i32.add
                i32.store offset=8
                local.get 2
                local.get 1
                i32.const 63
                i32.and
                i32.const 128
                i32.or
                i32.store8
                br 1 (;@5;)
              end
              block  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  i32.const 56319
                  i32.le_u
                  if  ;; label = @8
                    i32.const 1
                    local.set 5
                    local.get 3
                    local.get 2
                    i32.sub
                    i32.const 3
                    i32.lt_s
                    br_if 6 (;@2;)
                    local.get 2
                    i32.load16_u offset=2
                    local.tee 8
                    i32.const 64512
                    i32.and
                    i32.const 56320
                    i32.ne
                    br_if 1 (;@7;)
                    local.get 6
                    local.get 0
                    i32.load offset=8
                    local.tee 9
                    i32.sub
                    i32.const 4
                    i32.lt_s
                    br_if 6 (;@2;)
                    local.get 0
                    local.get 2
                    i32.const 2
                    i32.add
                    i32.store offset=12
                    local.get 0
                    local.get 9
                    i32.const 1
                    i32.add
                    i32.store offset=8
                    local.get 9
                    local.get 1
                    i32.const 6
                    i32.shr_u
                    i32.const 15
                    i32.and
                    i32.const 1
                    i32.add
                    local.tee 2
                    i32.const 2
                    i32.shr_u
                    i32.const 240
                    i32.or
                    i32.store8
                    local.get 0
                    local.get 0
                    i32.load offset=8
                    local.tee 5
                    i32.const 1
                    i32.add
                    i32.store offset=8
                    local.get 5
                    local.get 2
                    i32.const 4
                    i32.shl
                    i32.const 48
                    i32.and
                    local.get 1
                    i32.const 2
                    i32.shr_u
                    i32.const 15
                    i32.and
                    i32.or
                    i32.const 128
                    i32.or
                    i32.store8
                    local.get 0
                    local.get 0
                    i32.load offset=8
                    local.tee 2
                    i32.const 1
                    i32.add
                    i32.store offset=8
                    local.get 2
                    local.get 8
                    i32.const 6
                    i32.shr_u
                    i32.const 15
                    i32.and
                    local.get 1
                    i32.const 4
                    i32.shl
                    i32.const 48
                    i32.and
                    i32.or
                    i32.const 128
                    i32.or
                    i32.store8
                    local.get 0
                    local.get 0
                    i32.load offset=8
                    local.tee 1
                    i32.const 1
                    i32.add
                    i32.store offset=8
                    local.get 1
                    local.get 8
                    i32.const 63
                    i32.and
                    i32.const 128
                    i32.or
                    i32.store8
                    br 3 (;@5;)
                  end
                  local.get 1
                  i32.const 57344
                  i32.ge_u
                  br_if 1 (;@6;)
                end
                i32.const 2
                br 5 (;@1;)
              end
              local.get 6
              local.get 0
              i32.load offset=8
              local.tee 2
              i32.sub
              i32.const 3
              i32.lt_s
              br_if 1 (;@4;)
              local.get 0
              local.get 2
              i32.const 1
              i32.add
              i32.store offset=8
              local.get 2
              local.get 1
              i32.const 12
              i32.shr_u
              i32.const 224
              i32.or
              i32.store8
              local.get 0
              local.get 0
              i32.load offset=8
              local.tee 2
              i32.const 1
              i32.add
              i32.store offset=8
              local.get 2
              local.get 1
              i32.const 6
              i32.shr_u
              i32.const 191
              i32.and
              i32.store8
              local.get 0
              local.get 0
              i32.load offset=8
              local.tee 2
              i32.const 1
              i32.add
              i32.store offset=8
              local.get 2
              local.get 1
              i32.const 63
              i32.and
              i32.const 128
              i32.or
              i32.store8
            end
            local.get 0
            local.get 0
            i32.load offset=12
            i32.const 2
            i32.add
            local.tee 2
            i32.store offset=12
            br 1 (;@3;)
          end
        end
        i32.const 1
        br 1 (;@1;)
      end
      local.get 5
    end
    local.get 4
    local.get 0
    i32.load offset=12
    i32.store
    local.get 7
    local.get 0
    i32.load offset=8
    i32.store
    local.get 0
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5917
  ;; Initial table slot: 9180, 9188
  (func $fn_5917 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    block (result i32)  ;; label = @1
      local.get 2
      local.set 0
      loop  ;; label = @2
        block (result i32)  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              local.get 3
              i32.ge_u
              br_if 0 (;@5;)
              local.get 4
              local.get 7
              i32.le_u
              br_if 0 (;@5;)
              i32.const 1
              local.get 0
              i32.load8_s
              local.tee 1
              i32.const 0
              i32.ge_s
              br_if 2 (;@3;)
              drop
              local.get 1
              i32.const -62
              i32.lt_u
              br_if 0 (;@5;)
              local.get 1
              i32.const -33
              i32.le_u
              if  ;; label = @6
                local.get 3
                local.get 0
                i32.sub
                i32.const 2
                i32.lt_s
                br_if 1 (;@5;)
                local.get 0
                i32.load8_s offset=1
                i32.const -64
                i32.ge_s
                br_if 1 (;@5;)
                i32.const 2
                br 3 (;@3;)
              end
              local.get 1
              i32.const 255
              i32.and
              local.set 6
              local.get 1
              i32.const -17
              i32.le_u
              if  ;; label = @6
                local.get 3
                local.get 0
                i32.sub
                i32.const 3
                i32.lt_s
                br_if 1 (;@5;)
                local.get 0
                i32.load8_s offset=2
                local.set 1
                local.get 0
                i32.load8_s offset=1
                local.set 5
                block  ;; label = @7
                  local.get 6
                  i32.const 237
                  i32.ne
                  if  ;; label = @8
                    local.get 6
                    i32.const 224
                    i32.ne
                    br_if 1 (;@7;)
                    local.get 5
                    i32.const -32
                    i32.and
                    i32.const -96
                    i32.ne
                    br_if 3 (;@5;)
                    local.get 1
                    i32.const -64
                    i32.ge_s
                    br_if 3 (;@5;)
                    br 4 (;@4;)
                  end
                  local.get 5
                  i32.const -97
                  i32.gt_s
                  br_if 2 (;@5;)
                  local.get 1
                  i32.const -64
                  i32.lt_s
                  br_if 3 (;@4;)
                  br 2 (;@5;)
                end
                local.get 5
                i32.const -65
                i32.gt_s
                br_if 1 (;@5;)
                local.get 1
                i32.const -64
                i32.lt_s
                br_if 2 (;@4;)
                br 1 (;@5;)
              end
              local.get 1
              i32.const -12
              i32.gt_u
              br_if 0 (;@5;)
              local.get 3
              local.get 0
              i32.sub
              i32.const 4
              i32.lt_s
              br_if 0 (;@5;)
              local.get 0
              i32.load8_s offset=3
              local.set 5
              local.get 0
              i32.load8_s offset=2
              local.set 8
              local.get 0
              i32.load8_s offset=1
              local.set 1
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 6
                      i32.const 240
                      i32.sub
                      br_table 0 (;@9;) 2 (;@7;) 2 (;@7;) 2 (;@7;) 1 (;@8;) 2 (;@7;)
                    end
                    local.get 1
                    i32.const 112
                    i32.add
                    i32.const 255
                    i32.and
                    i32.const 47
                    i32.gt_u
                    br_if 3 (;@5;)
                    local.get 8
                    i32.const -65
                    i32.gt_s
                    br_if 3 (;@5;)
                    local.get 5
                    i32.const -64
                    i32.ge_s
                    br_if 3 (;@5;)
                    br 2 (;@6;)
                  end
                  local.get 1
                  i32.const -113
                  i32.gt_s
                  br_if 2 (;@5;)
                  local.get 8
                  i32.const -65
                  i32.gt_s
                  br_if 2 (;@5;)
                  local.get 5
                  i32.const -64
                  i32.lt_s
                  br_if 1 (;@6;)
                  br 2 (;@5;)
                end
                local.get 1
                i32.const -65
                i32.gt_s
                br_if 1 (;@5;)
                local.get 8
                i32.const -65
                i32.gt_s
                br_if 1 (;@5;)
                local.get 5
                i32.const -65
                i32.gt_s
                br_if 1 (;@5;)
              end
              local.get 6
              i32.const 18
              i32.shl
              i32.const 1835008
              i32.and
              local.get 1
              i32.const 48
              i32.and
              i32.const 12
              i32.shl
              i32.or
              i32.const 1114111
              i32.gt_u
              br_if 0 (;@5;)
              i32.const 4
              br 2 (;@3;)
            end
            local.get 0
            local.get 2
            i32.sub
            br 3 (;@1;)
          end
          i32.const 3
        end
        local.set 1
        local.get 7
        i32.const 1
        i32.add
        local.set 7
        local.get 0
        local.get 1
        i32.add
        local.set 0
        br 0 (;@2;)
      end
      unreachable
    end)
  ;; Function 5918
  ;; Initial table slot: 9176, 9184
  (func $fn_5918 (type 15) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    block (result i32)  ;; label = @1
      local.get 0
      local.get 2
      i32.store offset=12
      local.get 0
      local.get 5
      i32.store offset=8
      block  ;; label = @2
        block  ;; label = @3
          loop  ;; label = @4
            block  ;; label = @5
              local.get 2
              local.get 3
              i32.ge_u
              br_if 0 (;@5;)
              local.get 5
              local.get 6
              i32.ge_u
              br_if 0 (;@5;)
              local.get 2
              i32.load8_s
              local.tee 8
              i32.const 255
              i32.and
              local.set 1
              block (result i32)  ;; label = @6
                i32.const 1
                local.get 8
                i32.const 0
                i32.ge_s
                br_if 0 (;@6;)
                drop
                local.get 8
                i32.const -62
                i32.lt_u
                br_if 4 (;@2;)
                local.get 8
                i32.const -33
                i32.le_u
                if  ;; label = @7
                  i32.const 1
                  local.get 3
                  local.get 2
                  i32.sub
                  i32.const 2
                  i32.lt_s
                  br_if 6 (;@1;)
                  drop
                  i32.const 2
                  local.set 8
                  local.get 2
                  i32.load8_u offset=1
                  local.tee 9
                  i32.const 192
                  i32.and
                  i32.const 128
                  i32.ne
                  br_if 4 (;@3;)
                  local.get 9
                  i32.const 63
                  i32.and
                  local.get 1
                  i32.const 6
                  i32.shl
                  i32.const 1984
                  i32.and
                  i32.or
                  local.set 1
                  i32.const 2
                  br 1 (;@6;)
                end
                local.get 8
                i32.const -17
                i32.le_u
                if  ;; label = @7
                  i32.const 1
                  local.set 8
                  local.get 3
                  local.get 2
                  i32.sub
                  local.tee 10
                  i32.const 2
                  i32.lt_s
                  br_if 4 (;@3;)
                  local.get 2
                  i32.load8_s offset=1
                  local.set 9
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 1
                      i32.const 237
                      i32.ne
                      if  ;; label = @10
                        local.get 1
                        i32.const 224
                        i32.ne
                        br_if 1 (;@9;)
                        local.get 9
                        i32.const -32
                        i32.and
                        i32.const -96
                        i32.ne
                        br_if 8 (;@2;)
                        br 2 (;@8;)
                      end
                      local.get 9
                      i32.const -96
                      i32.ge_s
                      br_if 7 (;@2;)
                      br 1 (;@8;)
                    end
                    local.get 9
                    i32.const -65
                    i32.gt_s
                    br_if 6 (;@2;)
                  end
                  local.get 10
                  i32.const 2
                  i32.eq
                  br_if 4 (;@3;)
                  i32.const 2
                  local.set 8
                  local.get 2
                  i32.load8_u offset=2
                  local.tee 10
                  i32.const 192
                  i32.and
                  i32.const 128
                  i32.ne
                  br_if 4 (;@3;)
                  local.get 10
                  i32.const 63
                  i32.and
                  local.get 1
                  i32.const 12
                  i32.shl
                  i32.const 61440
                  i32.and
                  local.get 9
                  i32.const 63
                  i32.and
                  i32.const 6
                  i32.shl
                  i32.or
                  i32.or
                  local.set 1
                  i32.const 3
                  br 1 (;@6;)
                end
                local.get 8
                i32.const -12
                i32.gt_u
                br_if 4 (;@2;)
                i32.const 1
                local.set 8
                local.get 3
                local.get 2
                i32.sub
                local.tee 10
                i32.const 2
                i32.lt_s
                br_if 3 (;@3;)
                local.get 2
                i32.load8_s offset=1
                local.set 9
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 1
                        i32.const 240
                        i32.sub
                        br_table 0 (;@10;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 1 (;@9;) 2 (;@8;)
                      end
                      local.get 9
                      i32.const 112
                      i32.add
                      i32.const 255
                      i32.and
                      i32.const 48
                      i32.ge_u
                      br_if 7 (;@2;)
                      br 2 (;@7;)
                    end
                    local.get 9
                    i32.const -112
                    i32.ge_s
                    br_if 6 (;@2;)
                    br 1 (;@7;)
                  end
                  local.get 9
                  i32.const -65
                  i32.gt_s
                  br_if 5 (;@2;)
                end
                local.get 10
                i32.const 2
                i32.eq
                br_if 3 (;@3;)
                local.get 2
                i32.load8_u offset=2
                local.tee 11
                i32.const 192
                i32.and
                i32.const 128
                i32.ne
                br_if 4 (;@2;)
                local.get 10
                i32.const 3
                i32.eq
                br_if 3 (;@3;)
                local.get 2
                i32.load8_u offset=3
                local.tee 10
                i32.const 192
                i32.and
                i32.const 128
                i32.ne
                br_if 4 (;@2;)
                i32.const 2
                local.set 8
                local.get 1
                i32.const 18
                i32.shl
                i32.const 1835008
                i32.and
                local.get 9
                i32.const 63
                i32.and
                i32.const 12
                i32.shl
                i32.or
                local.tee 1
                i32.const 1114111
                i32.gt_u
                br_if 3 (;@3;)
                local.get 11
                i32.const 6
                i32.shl
                i32.const 4032
                i32.and
                local.get 10
                i32.const 63
                i32.and
                i32.or
                local.get 1
                i32.or
                local.set 1
                i32.const 4
              end
              local.set 8
              local.get 5
              local.get 1
              i32.store
              local.get 0
              local.get 2
              local.get 8
              i32.add
              local.tee 2
              i32.store offset=12
              local.get 0
              local.get 5
              i32.const 4
              i32.add
              local.tee 5
              i32.store offset=8
              br 1 (;@4;)
            end
          end
          local.get 2
          local.get 3
          i32.lt_u
          local.set 8
        end
        local.get 8
        br 1 (;@1;)
      end
      i32.const 2
    end
    local.get 4
    local.get 0
    i32.load offset=12
    i32.store
    local.get 7
    local.get 0
    i32.load offset=8
    i32.store
    local.get 0
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5919
  ;; Initial table slot: 9175, 9183
  (func $fn_5919 (type 15) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    block (result i32)  ;; label = @1
      local.get 0
      local.get 2
      i32.store offset=12
      local.get 0
      local.get 5
      i32.store offset=8
      block  ;; label = @2
        loop  ;; label = @3
          local.get 2
          local.get 3
          i32.ge_u
          if  ;; label = @4
            i32.const 0
            local.set 5
            br 2 (;@2;)
          end
          i32.const 2
          local.set 5
          local.get 2
          i32.load
          local.tee 1
          i32.const 1114111
          i32.gt_u
          br_if 1 (;@2;)
          local.get 1
          i32.const -2048
          i32.and
          i32.const 55296
          i32.eq
          br_if 1 (;@2;)
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.const 127
              i32.le_u
              if  ;; label = @6
                i32.const 1
                local.set 5
                local.get 6
                local.get 0
                i32.load offset=8
                local.tee 2
                i32.sub
                i32.const 0
                i32.le_s
                br_if 4 (;@2;)
                local.get 0
                local.get 2
                i32.const 1
                i32.add
                i32.store offset=8
                local.get 2
                local.get 1
                i32.store8
                br 1 (;@5;)
              end
              local.get 1
              i32.const 2047
              i32.le_u
              if  ;; label = @6
                local.get 6
                local.get 0
                i32.load offset=8
                local.tee 2
                i32.sub
                i32.const 2
                i32.lt_s
                br_if 2 (;@4;)
                local.get 0
                local.get 2
                i32.const 1
                i32.add
                i32.store offset=8
                local.get 2
                local.get 1
                i32.const 6
                i32.shr_u
                i32.const 192
                i32.or
                i32.store8
                local.get 0
                local.get 0
                i32.load offset=8
                local.tee 2
                i32.const 1
                i32.add
                i32.store offset=8
                local.get 2
                local.get 1
                i32.const 63
                i32.and
                i32.const 128
                i32.or
                i32.store8
                br 1 (;@5;)
              end
              local.get 6
              local.get 0
              i32.load offset=8
              local.tee 2
              i32.sub
              local.set 5
              local.get 1
              i32.const 65535
              i32.le_u
              if  ;; label = @6
                local.get 5
                i32.const 3
                i32.lt_s
                br_if 2 (;@4;)
                local.get 0
                local.get 2
                i32.const 1
                i32.add
                i32.store offset=8
                local.get 2
                local.get 1
                i32.const 12
                i32.shr_u
                i32.const 224
                i32.or
                i32.store8
                local.get 0
                local.get 0
                i32.load offset=8
                local.tee 2
                i32.const 1
                i32.add
                i32.store offset=8
                local.get 2
                local.get 1
                i32.const 6
                i32.shr_u
                i32.const 63
                i32.and
                i32.const 128
                i32.or
                i32.store8
                local.get 0
                local.get 0
                i32.load offset=8
                local.tee 2
                i32.const 1
                i32.add
                i32.store offset=8
                local.get 2
                local.get 1
                i32.const 63
                i32.and
                i32.const 128
                i32.or
                i32.store8
                br 1 (;@5;)
              end
              local.get 5
              i32.const 4
              i32.lt_s
              br_if 1 (;@4;)
              local.get 0
              local.get 2
              i32.const 1
              i32.add
              i32.store offset=8
              local.get 2
              local.get 1
              i32.const 18
              i32.shr_u
              i32.const 240
              i32.or
              i32.store8
              local.get 0
              local.get 0
              i32.load offset=8
              local.tee 2
              i32.const 1
              i32.add
              i32.store offset=8
              local.get 2
              local.get 1
              i32.const 12
              i32.shr_u
              i32.const 63
              i32.and
              i32.const 128
              i32.or
              i32.store8
              local.get 0
              local.get 0
              i32.load offset=8
              local.tee 2
              i32.const 1
              i32.add
              i32.store offset=8
              local.get 2
              local.get 1
              i32.const 6
              i32.shr_u
              i32.const 63
              i32.and
              i32.const 128
              i32.or
              i32.store8
              local.get 0
              local.get 0
              i32.load offset=8
              local.tee 2
              i32.const 1
              i32.add
              i32.store offset=8
              local.get 2
              local.get 1
              i32.const 63
              i32.and
              i32.const 128
              i32.or
              i32.store8
            end
            local.get 0
            local.get 0
            i32.load offset=12
            i32.const 4
            i32.add
            local.tee 2
            i32.store offset=12
            br 1 (;@3;)
          end
        end
        i32.const 1
        br 1 (;@1;)
      end
      local.get 5
    end
    local.get 4
    local.get 0
    i32.load offset=12
    i32.store
    local.get 7
    local.get 0
    i32.load offset=8
    i32.store
    local.get 0
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5920
  ;; Public source: std::__2::numpunct<char>::~numpunct() | match: exact
  ;; Initial table slot: 9121
  (func $fn_5920 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 900936
    i32.store
    local.get 0
    i32.const 12
    i32.add
    call $fn_296
    drop
    local.get 0)
  ;; Function 5921
  ;; Public source: std::__2::numpunct<wchar_t>::~numpunct() | match: exact
  ;; Initial table slot: 9128
  (func $fn_5921 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 900976
    i32.store
    local.get 0
    i32.const 16
    i32.add
    call $fn_296
    drop
    local.get 0)
  ;; Function 5922
  ;; Initial table slot: 9275, 9278
  (func $fn_5922 (type 0) (param i32)
    local.get 0
    i32.const 8
    i32.add
    call $fn_5923
    local.get 0
    call $free)
  ;; Function 5923
  (func $fn_5923 (type 0) (param i32)
    local.get 0
    i32.load
    call $fn_478
    i32.ne
    if  ;; label = @1
      local.get 0
      i32.load
      call $fn_3658
    end)
  ;; Function 5924
  ;; Initial table slot: 9274, 9277
  (func $fn_5924 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 8
    i32.add
    call $fn_5923
    local.get 0)
  ;; Function 5925
  ;; Public source: std::__2::__sso_allocator<std::__2::locale::facet*, 30ul>::deallocate[abi:nqn230103](std::__2::locale::facet**, unsigned long) | match: exact
  (func $fn_5925 (type 4) (param i32 i32 i32)
    local.get 0
    local.get 1
    i32.eq
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store8 offset=120
      return
    end
    local.get 1
    call $free)
  ;; Function 5926
  (func $fn_5926 (type 1) (param i32) (result i32)
    block  ;; label = @1
      local.get 0
      i32.const 30
      i32.gt_u
      br_if 0 (;@1;)
      i32.const 1872068
      i32.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1872068
      i32.const 1
      i32.store8
      i32.const 1871948
      return
    end
    local.get 0
    i32.const 1073741824
    i32.lt_u
    if  ;; label = @1
      local.get 0
      i32.const 2
      i32.shl
      call $allocate_or_abort_207
      return
    end
    call $fn_1822
    unreachable)
  ;; Function 5927
  ;; Public source: std::__2::vector<std::__2::locale::facet*, std::__2::__sso_allocator<std::__2::locale::facet*, 30ul>>::__construct_at_end[abi:nqn230103](unsigned long) | match: likely
  (func $fn_5927 (type 0) (param i32)
    (local i32)
    i32.const 1871940
    i32.load
    local.tee 1
    local.get 0
    i32.const 2
    i32.shl
    i32.add
    local.set 0
    loop  ;; label = @1
      local.get 0
      local.get 1
      i32.eq
      if  ;; label = @2
        i32.const 1871940
        local.get 0
        i32.store
      else
        local.get 1
        i32.const 0
        i32.store
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        br 1 (;@1;)
      end
    end)
  ;; Function 5928
  (func $fn_5928 (type 70) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 2
    local.get 0
    i32.store
    i32.const 4
    i32.const 0
    local.get 7
    select
    local.set 20
    local.get 3
    i32.const 512
    i32.and
    local.set 21
    loop  ;; label = @1
      local.get 19
      i32.const 4
      i32.eq
      if  ;; label = @2
        local.get 13
        i32.load offset=4
        local.get 13
        i32.load8_s offset=11
        local.tee 4
        local.get 4
        i32.const 0
        i32.lt_s
        local.tee 6
        select
        local.tee 5
        i32.const 1
        i32.gt_u
        if  ;; label = @3
          local.get 2
          i32.load
          local.set 4
          local.get 5
          i32.const 2
          i32.shl
          i32.const 4
          i32.sub
          local.tee 5
          if  ;; label = @4
            local.get 4
            local.get 13
            i32.load
            local.get 13
            local.get 6
            select
            i32.const 4
            i32.add
            local.get 5
            memory.copy
          end
          local.get 2
          local.get 4
          local.get 5
          i32.add
          i32.store
        end
        local.get 3
        i32.const 176
        i32.and
        local.tee 3
        i32.const 16
        i32.ne
        if  ;; label = @3
          local.get 1
          local.get 3
          i32.const 32
          i32.eq
          if (result i32)  ;; label = @4
            local.get 2
            i32.load
          else
            local.get 0
          end
          i32.store
        end
      else
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 8
                    local.get 19
                    i32.add
                    i32.load8_u
                    br_table 0 (;@8;) 1 (;@7;) 3 (;@5;) 2 (;@6;) 4 (;@4;) 5 (;@3;)
                  end
                  local.get 1
                  local.get 2
                  i32.load
                  i32.store
                  br 4 (;@3;)
                end
                local.get 1
                local.get 2
                i32.load
                i32.store
                local.get 6
                i32.const 32
                local.get 6
                i32.load
                i32.load offset=44
                call_indirect (type 3)
                local.set 7
                local.get 2
                local.get 2
                i32.load
                local.tee 15
                i32.const 4
                i32.add
                i32.store
                local.get 15
                local.get 7
                i32.store
                br 3 (;@3;)
              end
              local.get 13
              i32.load offset=4
              local.get 13
              i32.load8_s offset=11
              local.tee 7
              local.get 7
              i32.const 0
              i32.lt_s
              local.tee 7
              select
              i32.eqz
              br_if 2 (;@3;)
              local.get 13
              i32.load
              local.get 13
              local.get 7
              select
              i32.load
              local.set 7
              local.get 2
              local.get 2
              i32.load
              local.tee 15
              i32.const 4
              i32.add
              i32.store
              local.get 15
              local.get 7
              i32.store
              br 2 (;@3;)
            end
            local.get 21
            i32.eqz
            br_if 1 (;@3;)
            local.get 12
            i32.load offset=4
            local.get 12
            i32.load8_s offset=11
            local.tee 7
            local.get 7
            i32.const 0
            i32.lt_s
            local.tee 16
            select
            local.tee 15
            i32.eqz
            br_if 1 (;@3;)
            local.get 2
            i32.load
            local.set 7
            local.get 15
            i32.const 2
            i32.shl
            local.tee 15
            if  ;; label = @5
              local.get 7
              local.get 12
              i32.load
              local.get 12
              local.get 16
              select
              local.get 15
              memory.copy
            end
            local.get 2
            local.get 7
            local.get 15
            i32.add
            i32.store
            br 1 (;@3;)
          end
          local.get 2
          i32.load
          local.get 4
          local.get 20
          i32.add
          local.tee 4
          local.set 7
          loop  ;; label = @4
            block  ;; label = @5
              local.get 5
              local.get 7
              i32.le_u
              br_if 0 (;@5;)
              local.get 6
              i32.const 64
              local.get 7
              i32.load
              local.get 6
              i32.load
              i32.load offset=12
              call_indirect (type 5)
              i32.eqz
              br_if 0 (;@5;)
              local.get 7
              i32.const 4
              i32.add
              local.set 7
              br 1 (;@4;)
            end
          end
          local.get 14
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            local.get 2
            i32.load
            local.set 15
            local.get 14
            local.set 16
            loop  ;; label = @5
              block  ;; label = @6
                local.get 4
                local.get 7
                i32.ge_u
                br_if 0 (;@6;)
                local.get 16
                i32.eqz
                br_if 0 (;@6;)
                local.get 16
                i32.const 1
                i32.sub
                local.set 16
                local.get 7
                i32.const 4
                i32.sub
                local.tee 7
                i32.load
                local.set 17
                local.get 2
                local.get 15
                i32.const 4
                i32.add
                local.tee 18
                i32.store
                local.get 15
                local.get 17
                i32.store
                local.get 18
                local.set 15
                br 1 (;@5;)
              end
            end
            local.get 16
            if (result i32)  ;; label = @5
              local.get 6
              i32.const 48
              local.get 6
              i32.load
              i32.load offset=44
              call_indirect (type 3)
            else
              i32.const 0
            end
            local.set 17
            local.get 2
            i32.load
            local.set 15
            loop  ;; label = @5
              local.get 16
              i32.const 0
              i32.le_s
              i32.eqz
              if  ;; label = @6
                local.get 2
                local.get 15
                i32.const 4
                i32.add
                local.tee 18
                i32.store
                local.get 15
                local.get 17
                i32.store
                local.get 16
                i32.const 1
                i32.sub
                local.set 16
                local.get 18
                local.set 15
                br 1 (;@5;)
              end
            end
            local.get 2
            local.get 2
            i32.load
            local.tee 15
            i32.const 4
            i32.add
            i32.store
            local.get 15
            local.get 9
            i32.store
          end
          block  ;; label = @4
            local.get 4
            local.get 7
            i32.eq
            if  ;; label = @5
              local.get 6
              i32.const 48
              local.get 6
              i32.load
              i32.load offset=44
              call_indirect (type 3)
              local.set 7
              local.get 2
              local.get 2
              i32.load
              local.tee 15
              i32.const 4
              i32.add
              i32.store
              local.get 15
              local.get 7
              i32.store
              br 1 (;@4;)
            end
            local.get 11
            i32.load offset=4
            local.get 11
            i32.load8_s offset=11
            local.tee 15
            local.get 15
            i32.const 0
            i32.lt_s
            local.tee 15
            select
            if (result i32)  ;; label = @5
              local.get 11
              i32.load
              local.get 11
              local.get 15
              select
              i32.load8_s
            else
              i32.const -1
            end
            local.set 17
            i32.const 0
            local.set 16
            i32.const 0
            local.set 18
            loop  ;; label = @5
              local.get 4
              local.get 7
              i32.eq
              br_if 1 (;@4;)
              block  ;; label = @6
                local.get 16
                local.get 17
                i32.ne
                if  ;; label = @7
                  local.get 16
                  local.set 15
                  br 1 (;@6;)
                end
                local.get 2
                local.get 2
                i32.load
                local.tee 15
                i32.const 4
                i32.add
                i32.store
                local.get 15
                local.get 10
                i32.store
                i32.const 0
                local.set 15
                local.get 18
                i32.const 1
                i32.add
                local.tee 18
                local.get 11
                i32.load offset=4
                local.get 11
                i32.load8_s offset=11
                local.tee 17
                local.get 17
                i32.const 0
                i32.lt_s
                select
                i32.ge_u
                if  ;; label = @7
                  local.get 16
                  local.set 17
                  br 1 (;@6;)
                end
                i32.const -1
                local.get 11
                i32.load
                local.get 11
                local.get 17
                i32.const 0
                i32.lt_s
                select
                local.get 18
                i32.add
                i32.load8_u
                local.tee 16
                local.get 16
                i32.const 127
                i32.eq
                select
                i32.extend8_s
                local.set 17
              end
              local.get 7
              i32.const 4
              i32.sub
              local.tee 7
              i32.load
              local.set 16
              local.get 2
              local.get 2
              i32.load
              local.tee 23
              i32.const 4
              i32.add
              i32.store
              local.get 23
              local.get 16
              i32.store
              local.get 15
              i32.const 1
              i32.add
              local.set 16
              br 0 (;@5;)
            end
            unreachable
          end
          local.get 2
          i32.load
          call $fn_3631
        end
        local.get 19
        i32.const 1
        i32.add
        local.set 19
        br 1 (;@1;)
      end
    end)
  ;; Function 5929
  ;; Public source: std::__2::__money_put<wchar_t>::__gather_info(bool, bool, std::__2::locale const&, std::__2::money_base::pattern&, wchar_t&, wchar_t&, std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>&, std::__2::basic_string<wchar_t, std::__2::char_traits<wchar_t>, std::__2::allocator<wchar_t>>&, std::__2::basic_string<wchar_t, std::__2::char_traits<wchar_t>, std::__2::allocator<wchar_t>>&, int&) | match: exact
  (func $fn_5929 (type 36) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 10
    global.set 0
    block (result i32)  ;; label = @1
      local.get 0
      if  ;; label = @2
        local.get 2
        i32.const 1871864
        call $fn_350
        br 1 (;@1;)
      end
      local.get 2
      i32.const 1871856
      call $fn_350
    end
    local.set 2
    block  ;; label = @1
      local.get 1
      if  ;; label = @2
        local.get 10
        i32.const 4
        i32.add
        local.tee 0
        local.get 2
        local.get 2
        i32.load
        i32.load offset=44
        call_indirect (type 2)
        local.get 3
        local.get 10
        i32.load offset=4
        i32.store align=1
        local.get 0
        local.get 2
        local.get 2
        i32.load
        i32.load offset=32
        call_indirect (type 2)
        br 1 (;@1;)
      end
      local.get 10
      i32.const 4
      i32.add
      local.tee 0
      local.get 2
      local.get 2
      i32.load
      i32.load offset=40
      call_indirect (type 2)
      local.get 3
      local.get 10
      i32.load offset=4
      i32.store align=1
      local.get 0
      local.get 2
      local.get 2
      i32.load
      i32.load offset=28
      call_indirect (type 2)
    end
    local.get 8
    local.get 0
    call $fn_2137
    local.get 0
    call $fn_296
    drop
    local.get 4
    local.get 2
    local.get 2
    i32.load
    i32.load offset=12
    call_indirect (type 1)
    i32.store
    local.get 5
    local.get 2
    local.get 2
    i32.load
    i32.load offset=16
    call_indirect (type 1)
    i32.store
    local.get 10
    i32.const 4
    i32.add
    local.tee 0
    local.get 2
    local.get 2
    i32.load
    i32.load offset=20
    call_indirect (type 2)
    local.get 6
    local.get 0
    call $fn_1254
    local.get 0
    call $fn_296
    drop
    local.get 0
    local.get 2
    local.get 2
    i32.load
    i32.load offset=24
    call_indirect (type 2)
    local.get 7
    local.get 0
    call $fn_2137
    local.get 0
    call $fn_296
    drop
    local.get 9
    local.get 2
    local.get 2
    i32.load
    i32.load offset=36
    call_indirect (type 1)
    i32.store
    local.get 10
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5930
  (func $fn_5930 (type 70) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 2
    local.get 0
    i32.store
    local.get 3
    i32.const 512
    i32.and
    local.set 21
    loop  ;; label = @1
      local.get 19
      i32.const 4
      i32.eq
      if  ;; label = @2
        local.get 13
        i32.load offset=4
        local.get 13
        i32.load8_s offset=11
        local.tee 4
        local.get 4
        i32.const 0
        i32.lt_s
        local.tee 6
        select
        local.tee 5
        i32.const 1
        i32.gt_u
        if  ;; label = @3
          local.get 2
          i32.load
          local.set 4
          local.get 5
          i32.const 1
          i32.sub
          local.tee 5
          if  ;; label = @4
            local.get 4
            local.get 13
            i32.load
            local.get 13
            local.get 6
            select
            i32.const 1
            i32.add
            local.get 5
            memory.copy
          end
          local.get 2
          local.get 4
          local.get 5
          i32.add
          i32.store
        end
        local.get 3
        i32.const 176
        i32.and
        local.tee 3
        i32.const 16
        i32.ne
        if  ;; label = @3
          local.get 1
          local.get 3
          i32.const 32
          i32.eq
          if (result i32)  ;; label = @4
            local.get 2
            i32.load
          else
            local.get 0
          end
          i32.store
        end
      else
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 8
                    local.get 19
                    i32.add
                    i32.load8_u
                    br_table 0 (;@8;) 1 (;@7;) 3 (;@5;) 2 (;@6;) 4 (;@4;) 5 (;@3;)
                  end
                  local.get 1
                  local.get 2
                  i32.load
                  i32.store
                  br 4 (;@3;)
                end
                local.get 1
                local.get 2
                i32.load
                i32.store
                local.get 6
                i32.const 32
                local.get 6
                i32.load
                i32.load offset=28
                call_indirect (type 3)
                local.set 15
                local.get 2
                local.get 2
                i32.load
                local.tee 16
                i32.const 1
                i32.add
                i32.store
                local.get 16
                local.get 15
                i32.store8
                br 3 (;@3;)
              end
              local.get 13
              i32.load offset=4
              local.get 13
              i32.load8_s offset=11
              local.tee 15
              local.get 15
              i32.const 0
              i32.lt_s
              local.tee 15
              select
              i32.eqz
              br_if 2 (;@3;)
              local.get 13
              i32.load
              local.get 13
              local.get 15
              select
              i32.load8_u
              local.set 15
              local.get 2
              local.get 2
              i32.load
              local.tee 16
              i32.const 1
              i32.add
              i32.store
              local.get 16
              local.get 15
              i32.store8
              br 2 (;@3;)
            end
            local.get 21
            i32.eqz
            br_if 1 (;@3;)
            local.get 12
            i32.load offset=4
            local.get 12
            i32.load8_s offset=11
            local.tee 15
            local.get 15
            i32.const 0
            i32.lt_s
            local.tee 18
            select
            local.tee 15
            i32.eqz
            br_if 1 (;@3;)
            local.get 2
            i32.load
            local.set 16
            local.get 15
            if  ;; label = @5
              local.get 16
              local.get 12
              i32.load
              local.get 12
              local.get 18
              select
              local.get 15
              memory.copy
            end
            local.get 2
            local.get 15
            local.get 16
            i32.add
            i32.store
            br 1 (;@3;)
          end
          local.get 6
          i32.load offset=8
          local.set 15
          local.get 2
          i32.load
          local.get 4
          local.get 7
          i32.add
          local.tee 4
          local.set 17
          loop  ;; label = @4
            block  ;; label = @5
              local.get 5
              local.get 17
              i32.le_u
              br_if 0 (;@5;)
              local.get 17
              i32.load8_s
              local.tee 16
              i32.const 0
              i32.lt_s
              br_if 0 (;@5;)
              local.get 15
              local.get 16
              i32.const 2
              i32.shl
              i32.add
              i32.load8_u
              i32.const 64
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 17
              i32.const 1
              i32.add
              local.set 17
              br 1 (;@4;)
            end
          end
          local.get 14
          local.tee 15
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            loop  ;; label = @5
              block  ;; label = @6
                local.get 4
                local.get 17
                i32.ge_u
                br_if 0 (;@6;)
                local.get 15
                i32.eqz
                br_if 0 (;@6;)
                local.get 15
                i32.const 1
                i32.sub
                local.set 15
                local.get 17
                i32.const 1
                i32.sub
                local.tee 17
                i32.load8_u
                local.set 16
                local.get 2
                local.get 2
                i32.load
                local.tee 18
                i32.const 1
                i32.add
                i32.store
                local.get 18
                local.get 16
                i32.store8
                br 1 (;@5;)
              end
            end
            local.get 15
            if (result i32)  ;; label = @5
              local.get 6
              i32.const 48
              local.get 6
              i32.load
              i32.load offset=28
              call_indirect (type 3)
            else
              i32.const 0
            end
            local.set 16
            loop  ;; label = @5
              local.get 2
              local.get 2
              i32.load
              local.tee 18
              i32.const 1
              i32.add
              i32.store
              local.get 15
              i32.const 0
              i32.le_s
              i32.eqz
              if  ;; label = @6
                local.get 18
                local.get 16
                i32.store8
                local.get 15
                i32.const 1
                i32.sub
                local.set 15
                br 1 (;@5;)
              end
            end
            local.get 18
            local.get 9
            i32.store8
          end
          block  ;; label = @4
            local.get 4
            local.get 17
            i32.eq
            if  ;; label = @5
              local.get 6
              i32.const 48
              local.get 6
              i32.load
              i32.load offset=28
              call_indirect (type 3)
              local.set 15
              local.get 2
              local.get 2
              i32.load
              local.tee 16
              i32.const 1
              i32.add
              i32.store
              local.get 16
              local.get 15
              i32.store8
              br 1 (;@4;)
            end
            local.get 11
            i32.load offset=4
            local.get 11
            i32.load8_s offset=11
            local.tee 15
            local.get 15
            i32.const 0
            i32.lt_s
            local.tee 15
            select
            if (result i32)  ;; label = @5
              local.get 11
              i32.load
              local.get 11
              local.get 15
              select
              i32.load8_s
            else
              i32.const -1
            end
            local.set 16
            i32.const 0
            local.set 15
            i32.const 0
            local.set 20
            loop  ;; label = @5
              local.get 4
              local.get 17
              i32.eq
              br_if 1 (;@4;)
              block  ;; label = @6
                local.get 15
                local.get 16
                i32.ne
                if  ;; label = @7
                  local.get 15
                  local.set 18
                  br 1 (;@6;)
                end
                local.get 2
                local.get 2
                i32.load
                local.tee 16
                i32.const 1
                i32.add
                i32.store
                local.get 16
                local.get 10
                i32.store8
                i32.const 0
                local.set 18
                local.get 20
                i32.const 1
                i32.add
                local.tee 20
                local.get 11
                i32.load offset=4
                local.get 11
                i32.load8_s offset=11
                local.tee 16
                local.get 16
                i32.const 0
                i32.lt_s
                select
                i32.ge_u
                if  ;; label = @7
                  local.get 15
                  local.set 16
                  br 1 (;@6;)
                end
                i32.const -1
                local.get 11
                i32.load
                local.get 11
                local.get 16
                i32.const 0
                i32.lt_s
                select
                local.get 20
                i32.add
                i32.load8_u
                local.tee 15
                local.get 15
                i32.const 127
                i32.eq
                select
                i32.extend8_s
                local.set 16
              end
              local.get 17
              i32.const 1
              i32.sub
              local.tee 17
              i32.load8_u
              local.set 15
              local.get 2
              local.get 2
              i32.load
              local.tee 23
              i32.const 1
              i32.add
              i32.store
              local.get 23
              local.get 15
              i32.store8
              local.get 18
              i32.const 1
              i32.add
              local.set 15
              br 0 (;@5;)
            end
            unreachable
          end
          local.get 2
          i32.load
          call $fn_1572
        end
        local.get 19
        i32.const 1
        i32.add
        local.set 19
        br 1 (;@1;)
      end
    end)
  ;; Function 5931
  ;; Public source: std::__2::__money_put<char>::__gather_info(bool, bool, std::__2::locale const&, std::__2::money_base::pattern&, char&, char&, std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>&, std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>&, std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>&, int&) | match: exact
  (func $fn_5931 (type 36) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 10
    global.set 0
    block (result i32)  ;; label = @1
      local.get 0
      if  ;; label = @2
        local.get 2
        i32.const 1871848
        call $fn_350
        br 1 (;@1;)
      end
      local.get 2
      i32.const 1871840
      call $fn_350
    end
    local.set 2
    block  ;; label = @1
      local.get 1
      if  ;; label = @2
        local.get 10
        i32.const 4
        i32.add
        local.tee 0
        local.get 2
        local.get 2
        i32.load
        i32.load offset=44
        call_indirect (type 2)
        local.get 3
        local.get 10
        i32.load offset=4
        i32.store align=1
        local.get 0
        local.get 2
        local.get 2
        i32.load
        i32.load offset=32
        call_indirect (type 2)
        br 1 (;@1;)
      end
      local.get 10
      i32.const 4
      i32.add
      local.tee 0
      local.get 2
      local.get 2
      i32.load
      i32.load offset=40
      call_indirect (type 2)
      local.get 3
      local.get 10
      i32.load offset=4
      i32.store align=1
      local.get 0
      local.get 2
      local.get 2
      i32.load
      i32.load offset=28
      call_indirect (type 2)
    end
    local.get 8
    local.get 0
    call $fn_1254
    local.get 0
    call $fn_296
    drop
    local.get 4
    local.get 2
    local.get 2
    i32.load
    i32.load offset=12
    call_indirect (type 1)
    i32.store8
    local.get 5
    local.get 2
    local.get 2
    i32.load
    i32.load offset=16
    call_indirect (type 1)
    i32.store8
    local.get 10
    i32.const 4
    i32.add
    local.tee 0
    local.get 2
    local.get 2
    i32.load
    i32.load offset=20
    call_indirect (type 2)
    local.get 6
    local.get 0
    call $fn_1254
    local.get 0
    call $fn_296
    drop
    local.get 0
    local.get 2
    local.get 2
    i32.load
    i32.load offset=24
    call_indirect (type 2)
    local.get 7
    local.get 0
    call $fn_1254
    local.get 0
    call $fn_296
    drop
    local.get 9
    local.get 2
    local.get 2
    i32.load
    i32.load offset=36
    call_indirect (type 1)
    i32.store
    local.get 10
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5932
  ;; Public source: std::__2::basic_string<wchar_t, std::__2::char_traits<wchar_t>, std::__2::allocator<wchar_t>>::__grow_by_and_replace(unsigned long, unsigned long, unsigned long, unsigned long, unsigned long, unsigned long, wchar_t const*) | match: likely
  (func $fn_5932 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    i32.const 1073741814
    local.get 1
    i32.sub
    local.get 2
    i32.ge_u
    if  ;; label = @1
      i32.const 1073741815
      local.set 9
      local.get 0
      i32.load
      local.get 0
      local.get 0
      i32.load8_s offset=11
      i32.const 0
      i32.lt_s
      select
      local.set 10
      local.get 1
      i32.const 536870898
      i32.le_u
      if  ;; label = @2
        local.get 1
        local.get 2
        i32.add
        local.tee 2
        local.get 1
        i32.const 1
        i32.shl
        local.tee 9
        local.get 2
        local.get 9
        i32.gt_u
        select
        i32.const 1
        i32.or
        i32.const 1
        i32.add
        local.set 9
      end
      local.get 9
      call $fn_1573
      local.set 2
      block  ;; label = @2
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.const 2
        i32.shl
        local.tee 8
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.get 10
        local.get 8
        memory.copy
      end
      block  ;; label = @2
        local.get 6
        i32.eqz
        br_if 0 (;@2;)
        local.get 6
        i32.const 2
        i32.shl
        local.tee 8
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        local.get 7
        local.get 8
        memory.copy
      end
      local.get 3
      local.get 4
      local.get 5
      i32.add
      local.tee 8
      i32.sub
      local.set 7
      block  ;; label = @2
        local.get 3
        local.get 8
        i32.eq
        br_if 0 (;@2;)
        local.get 7
        i32.const 2
        i32.shl
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.get 4
        i32.const 2
        i32.shl
        local.tee 8
        i32.add
        local.get 6
        i32.const 2
        i32.shl
        i32.add
        local.get 8
        local.get 10
        i32.add
        local.get 5
        i32.const 2
        i32.shl
        i32.add
        local.get 3
        memory.copy
      end
      local.get 1
      i32.const 1
      i32.ne
      if  ;; label = @2
        local.get 10
        call $free
      end
      local.get 0
      local.get 2
      i32.store
      local.get 0
      local.get 9
      i32.const -2147483648
      i32.or
      i32.store offset=8
      local.get 0
      local.get 4
      local.get 6
      i32.add
      local.get 7
      i32.add
      local.tee 0
      i32.store offset=4
      local.get 2
      local.get 0
      i32.const 2
      i32.shl
      i32.add
      i32.const 0
      i32.store
      return
    end
    call $fn_237
    unreachable)
  ;; Function 5933
  (func $fn_5933 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    i32.const 1073741814
    local.get 1
    i32.sub
    local.get 2
    i32.ge_u
    if  ;; label = @1
      local.get 0
      i32.load8_s offset=11
      i32.const 0
      i32.lt_s
      local.set 6
      local.get 0
      i32.load
      i32.const 1073741815
      local.set 5
      local.get 1
      i32.const 536870898
      i32.le_u
      if  ;; label = @2
        local.get 1
        local.get 2
        i32.add
        local.tee 2
        local.get 1
        i32.const 1
        i32.shl
        local.tee 5
        local.get 2
        local.get 5
        i32.gt_u
        select
        i32.const 1
        i32.or
        i32.const 1
        i32.add
        local.set 5
      end
      local.get 0
      local.get 6
      select
      local.set 2
      local.get 5
      call $fn_1573
      local.set 6
      block  ;; label = @2
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.const 2
        i32.shl
        local.tee 7
        i32.eqz
        br_if 0 (;@2;)
        local.get 6
        local.get 2
        local.get 7
        memory.copy
      end
      block  ;; label = @2
        local.get 3
        local.get 4
        i32.eq
        br_if 0 (;@2;)
        local.get 3
        local.get 4
        i32.sub
        i32.const 2
        i32.shl
        local.tee 7
        i32.eqz
        br_if 0 (;@2;)
        local.get 6
        local.get 4
        i32.const 2
        i32.shl
        local.tee 4
        i32.add
        local.get 2
        local.get 4
        i32.add
        local.get 7
        memory.copy
      end
      local.get 1
      i32.const 1
      i32.ne
      if  ;; label = @2
        local.get 2
        call $free
      end
      local.get 0
      local.get 6
      i32.store
      local.get 0
      local.get 3
      i32.store offset=4
      local.get 0
      local.get 5
      i32.const -2147483648
      i32.or
      i32.store offset=8
      return
    end
    call $fn_237
    unreachable)
  ;; Function 5934
  ;; Public source: std::__2::basic_string<wchar_t, std::__2::char_traits<wchar_t>, std::__2::allocator<wchar_t>>::push_back(wchar_t) | match: exact
  (func $fn_5934 (type 2) (param i32 i32)
    (local i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load8_s offset=11
          local.tee 2
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            i32.const 1
            local.set 3
            local.get 2
            i32.const 1
            i32.eq
            br_if 1 (;@3;)
            local.get 0
            local.get 2
            i32.const 1
            i32.add
            i32.const 127
            i32.and
            i32.store8 offset=11
            br 3 (;@1;)
          end
          local.get 0
          i32.load offset=4
          local.tee 2
          local.get 0
          i32.load offset=8
          i32.const 2147483647
          i32.and
          i32.const 1
          i32.sub
          local.tee 3
          i32.ne
          br_if 1 (;@2;)
        end
        local.get 0
        local.get 3
        i32.const 1
        local.get 3
        local.get 3
        call $fn_5933
        local.get 3
        local.set 2
      end
      local.get 0
      local.get 2
      i32.const 1
      i32.add
      i32.store offset=4
      local.get 0
      i32.load
      local.set 0
    end
    local.get 0
    local.get 2
    i32.const 2
    i32.shl
    i32.add
    local.tee 0
    i32.const 0
    i32.store offset=4
    local.get 0
    local.get 1
    i32.store)
  ;; Function 5935
  (func $fn_5935 (type 57) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 544
    i32.sub
    local.tee 11
    global.set 0
    local.get 11
    local.get 10
    i32.store offset=524
    local.get 11
    local.get 1
    i32.store offset=528
    block  ;; label = @1
      local.get 0
      local.get 11
      i32.const 528
      i32.add
      call $fn_426
      if  ;; label = @2
        local.get 5
        local.get 5
        i32.load
        i32.const 4
        i32.or
        i32.store
        i32.const 0
        local.set 0
        br 1 (;@1;)
      end
      local.get 11
      i32.const 9038
      i32.store offset=108
      local.get 11
      local.get 11
      i32.const 112
      i32.add
      local.tee 1
      i32.store offset=104
      local.get 11
      local.get 1
      i32.store offset=100
      local.get 11
      local.get 11
      i32.const 512
      i32.add
      i32.store offset=96
      local.get 11
      i32.const 0
      i32.store offset=88
      local.get 11
      i64.const 0
      i64.store offset=80
      local.get 11
      i32.const 0
      i32.store offset=72
      local.get 11
      i64.const 0
      i64.store offset=64
      local.get 11
      i32.const 0
      i32.store offset=56
      local.get 11
      i64.const 0
      i64.store offset=48
      local.get 11
      i32.const 0
      i32.store offset=40
      local.get 11
      i64.const 0
      i64.store offset=32
      local.get 11
      i32.const 0
      i32.store offset=24
      local.get 11
      i64.const 0
      i64.store offset=16
      block  ;; label = @2
        local.get 2
        if  ;; label = @3
          local.get 11
          i32.const 532
          i32.add
          local.tee 2
          local.get 3
          i32.const 1871864
          call $fn_350
          local.tee 1
          local.get 1
          i32.load
          i32.load offset=44
          call_indirect (type 2)
          br 1 (;@2;)
        end
        local.get 11
        i32.const 532
        i32.add
        local.tee 2
        local.get 3
        i32.const 1871856
        call $fn_350
        local.tee 1
        local.get 1
        i32.load
        i32.load offset=44
        call_indirect (type 2)
      end
      local.get 11
      i32.load offset=532
      local.set 3
      local.get 2
      local.get 1
      local.get 1
      i32.load
      i32.load offset=32
      call_indirect (type 2)
      local.get 11
      i32.const 32
      i32.add
      local.tee 10
      local.get 2
      call $fn_2137
      local.get 2
      call $fn_296
      drop
      local.get 2
      local.get 1
      local.get 1
      i32.load
      i32.load offset=28
      call_indirect (type 2)
      local.get 11
      i32.const 48
      i32.add
      local.tee 12
      local.get 2
      call $fn_2137
      local.get 2
      call $fn_296
      drop
      local.get 1
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 1)
      local.set 20
      local.get 1
      local.get 1
      i32.load
      i32.load offset=16
      call_indirect (type 1)
      local.set 21
      local.get 2
      local.get 1
      local.get 1
      i32.load
      i32.load offset=20
      call_indirect (type 2)
      local.get 11
      i32.const 80
      i32.add
      local.get 2
      call $fn_1254
      local.get 2
      call $fn_296
      drop
      local.get 2
      local.get 1
      local.get 1
      i32.load
      i32.load offset=24
      call_indirect (type 2)
      local.get 11
      i32.const -64
      i32.sub
      local.get 2
      call $fn_2137
      local.get 2
      call $fn_296
      drop
      local.get 11
      local.get 3
      i32.store offset=532
      local.get 1
      local.get 1
      i32.load
      i32.load offset=36
      call_indirect (type 1)
      local.set 15
      local.get 9
      local.get 8
      i32.load
      i32.store
      local.get 11
      i32.load offset=36
      local.get 11
      i32.load8_s offset=43
      local.tee 1
      local.get 1
      i32.const 0
      i32.lt_s
      local.tee 1
      select
      local.set 18
      local.get 4
      i32.const 512
      i32.and
      local.set 19
      local.get 11
      i32.load offset=32
      local.get 10
      local.get 1
      select
      local.set 22
      local.get 11
      i32.load offset=48
      local.get 12
      local.get 11
      i32.load8_s offset=59
      local.tee 1
      i32.const 0
      i32.lt_s
      local.tee 2
      select
      local.set 23
      local.get 11
      i32.load offset=52
      local.get 1
      local.get 2
      select
      local.tee 16
      i32.const 0
      i32.ne
      local.set 24
      local.get 3
      i32.const 16777215
      i32.gt_u
      local.set 25
      local.get 11
      i32.const 112
      i32.add
      local.tee 12
      local.set 10
      i32.const 0
      local.set 4
      loop  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block (result i32)  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 4
                        i32.const 4
                        i32.eq
                        br_if 0 (;@10;)
                        local.get 0
                        local.get 11
                        i32.const 528
                        i32.add
                        call $fn_426
                        br_if 0 (;@10;)
                        i32.const 0
                        local.set 1
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  local.get 11
                                  i32.const 532
                                  i32.add
                                  local.get 4
                                  i32.add
                                  local.tee 14
                                  i32.load8_u
                                  br_table 1 (;@14;) 0 (;@15;) 3 (;@12;) 2 (;@13;) 4 (;@11;) 12 (;@3;)
                                end
                                local.get 4
                                i32.const 3
                                i32.eq
                                br_if 11 (;@3;)
                                local.get 7
                                i32.const 1
                                block (result i32)  ;; label = @15
                                  local.get 0
                                  i32.load
                                  local.tee 1
                                  i32.load offset=12
                                  local.tee 2
                                  local.get 1
                                  i32.load offset=16
                                  i32.eq
                                  if  ;; label = @16
                                    local.get 1
                                    local.get 1
                                    i32.load
                                    i32.load offset=36
                                    call_indirect (type 1)
                                    br 1 (;@15;)
                                  end
                                  local.get 2
                                  i32.load
                                end
                                local.get 7
                                i32.load
                                i32.load offset=12
                                call_indirect (type 5)
                                br_if 5 (;@9;)
                                local.get 5
                                local.get 5
                                i32.load
                                i32.const 4
                                i32.or
                                i32.store
                                i32.const 0
                                local.set 0
                                br 9 (;@5;)
                              end
                              local.get 4
                              i32.const 3
                              i32.ne
                              br_if 5 (;@8;)
                              br 10 (;@3;)
                            end
                            block  ;; label = @13
                              local.get 16
                              i32.eqz
                              br_if 0 (;@13;)
                              block (result i32)  ;; label = @14
                                local.get 0
                                i32.load
                                local.tee 1
                                i32.load offset=12
                                local.tee 2
                                local.get 1
                                i32.load offset=16
                                i32.eq
                                if  ;; label = @15
                                  local.get 1
                                  local.get 1
                                  i32.load
                                  i32.load offset=36
                                  call_indirect (type 1)
                                  br 1 (;@14;)
                                end
                                local.get 2
                                i32.load
                              end
                              local.get 23
                              i32.load
                              i32.ne
                              br_if 0 (;@13;)
                              local.get 0
                              call $fn_1398
                              drop
                              local.get 6
                              i32.const 0
                              i32.store8
                              local.get 11
                              i32.const 48
                              i32.add
                              local.get 13
                              local.get 16
                              i32.const 1
                              i32.gt_u
                              select
                              local.set 13
                              br 10 (;@3;)
                            end
                            block  ;; label = @13
                              local.get 18
                              if  ;; label = @14
                                block (result i32)  ;; label = @15
                                  local.get 0
                                  i32.load
                                  local.tee 1
                                  i32.load offset=12
                                  local.tee 2
                                  local.get 1
                                  i32.load offset=16
                                  i32.eq
                                  if  ;; label = @16
                                    local.get 1
                                    local.get 1
                                    i32.load
                                    i32.load offset=36
                                    call_indirect (type 1)
                                    br 1 (;@15;)
                                  end
                                  local.get 2
                                  i32.load
                                end
                                local.get 22
                                i32.load
                                i32.ne
                                br_if 1 (;@13;)
                                local.get 0
                                call $fn_1398
                                drop
                                local.get 6
                                i32.const 1
                                i32.store8
                                local.get 11
                                i32.const 32
                                i32.add
                                local.get 13
                                local.get 18
                                i32.const 1
                                i32.gt_u
                                select
                                local.set 13
                                br 11 (;@3;)
                              end
                              local.get 16
                              i32.eqz
                              br_if 10 (;@3;)
                              br 9 (;@4;)
                            end
                            local.get 16
                            i32.eqz
                            br_if 8 (;@4;)
                            local.get 5
                            local.get 5
                            i32.load
                            i32.const 4
                            i32.or
                            i32.store
                            i32.const 0
                            local.set 0
                            br 7 (;@5;)
                          end
                          block  ;; label = @12
                            local.get 13
                            br_if 0 (;@12;)
                            local.get 4
                            i32.const 2
                            i32.lt_u
                            br_if 0 (;@12;)
                            local.get 19
                            br_if 0 (;@12;)
                            local.get 4
                            i32.const 2
                            i32.eq
                            local.get 25
                            i32.and
                            br_if 0 (;@12;)
                            i32.const 0
                            local.set 13
                            br 9 (;@3;)
                          end
                          local.get 11
                          i32.load offset=64
                          local.tee 3
                          local.get 11
                          i32.const -64
                          i32.sub
                          local.get 11
                          i32.load8_s offset=75
                          local.tee 2
                          i32.const 0
                          i32.lt_s
                          select
                          local.set 1
                          block  ;; label = @12
                            local.get 4
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 14
                            i32.const 1
                            i32.sub
                            i32.load8_u
                            i32.const 1
                            i32.gt_u
                            br_if 0 (;@12;)
                            loop  ;; label = @13
                              block  ;; label = @14
                                local.get 1
                                local.get 3
                                local.get 11
                                i32.const -64
                                i32.sub
                                local.get 2
                                i32.extend8_s
                                i32.const 0
                                i32.lt_s
                                local.tee 14
                                select
                                local.get 11
                                i32.load offset=68
                                local.get 2
                                i32.const 255
                                i32.and
                                local.get 14
                                select
                                i32.const 2
                                i32.shl
                                i32.add
                                i32.eq
                                br_if 0 (;@14;)
                                local.get 7
                                i32.const 1
                                local.get 1
                                i32.load
                                local.get 7
                                i32.load
                                i32.load offset=12
                                call_indirect (type 5)
                                local.get 11
                                i32.load offset=64
                                local.set 3
                                local.get 11
                                i32.load8_u offset=75
                                local.set 2
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 1
                                i32.const 4
                                i32.add
                                local.set 1
                                br 1 (;@13;)
                              end
                            end
                            local.get 1
                            local.get 3
                            local.get 11
                            i32.const -64
                            i32.sub
                            local.get 2
                            i32.extend8_s
                            i32.const 0
                            i32.lt_s
                            select
                            local.tee 14
                            i32.sub
                            local.tee 26
                            i32.const 2
                            i32.shr_s
                            local.tee 27
                            local.get 11
                            i32.load offset=20
                            local.get 11
                            i32.load8_s offset=27
                            local.tee 17
                            local.get 17
                            i32.const 0
                            i32.lt_s
                            local.tee 17
                            select
                            local.tee 28
                            i32.le_u
                            if  ;; label = @13
                              local.get 28
                              i32.const 2
                              i32.shl
                              local.get 11
                              i32.load offset=16
                              local.get 11
                              i32.const 16
                              i32.add
                              local.get 17
                              select
                              i32.add
                              local.get 27
                              i32.const 2
                              i32.shl
                              i32.sub
                              local.get 14
                              local.get 26
                              call $fn_219
                              i32.eqz
                              br_if 1 (;@12;)
                            end
                            local.get 14
                            local.set 1
                          end
                          loop  ;; label = @12
                            block  ;; label = @13
                              local.get 1
                              local.get 3
                              local.get 11
                              i32.const -64
                              i32.sub
                              local.get 2
                              i32.extend8_s
                              i32.const 0
                              i32.lt_s
                              local.tee 3
                              select
                              local.get 11
                              i32.load offset=68
                              local.get 2
                              i32.const 255
                              i32.and
                              local.get 3
                              select
                              i32.const 2
                              i32.shl
                              i32.add
                              i32.eq
                              br_if 0 (;@13;)
                              local.get 0
                              local.get 11
                              i32.const 528
                              i32.add
                              call $fn_426
                              br_if 0 (;@13;)
                              block (result i32)  ;; label = @14
                                local.get 0
                                i32.load
                                local.tee 2
                                i32.load offset=12
                                local.tee 3
                                local.get 2
                                i32.load offset=16
                                i32.eq
                                if  ;; label = @15
                                  local.get 2
                                  local.get 2
                                  i32.load
                                  i32.load offset=36
                                  call_indirect (type 1)
                                  br 1 (;@14;)
                                end
                                local.get 3
                                i32.load
                              end
                              local.get 1
                              i32.load
                              i32.ne
                              br_if 0 (;@13;)
                              local.get 0
                              call $fn_1398
                              drop
                              local.get 1
                              i32.const 4
                              i32.add
                              local.set 1
                              local.get 11
                              i32.load offset=64
                              local.set 3
                              local.get 11
                              i32.load8_u offset=75
                              local.set 2
                              br 1 (;@12;)
                            end
                          end
                          local.get 19
                          i32.eqz
                          br_if 8 (;@3;)
                          local.get 1
                          local.get 11
                          i32.load offset=64
                          local.get 11
                          i32.const -64
                          i32.sub
                          local.get 11
                          i32.load8_s offset=75
                          local.tee 2
                          i32.const 0
                          i32.lt_s
                          local.tee 3
                          select
                          local.get 11
                          i32.load offset=68
                          local.get 2
                          local.get 3
                          select
                          i32.const 2
                          i32.shl
                          i32.add
                          i32.eq
                          br_if 8 (;@3;)
                          local.get 5
                          local.get 5
                          i32.load
                          i32.const 4
                          i32.or
                          i32.store
                          i32.const 0
                          local.set 0
                          br 6 (;@5;)
                        end
                        loop  ;; label = @11
                          block  ;; label = @12
                            local.get 0
                            local.get 11
                            i32.const 528
                            i32.add
                            call $fn_426
                            br_if 0 (;@12;)
                            block (result i32)  ;; label = @13
                              local.get 7
                              i32.const 64
                              block (result i32)  ;; label = @14
                                local.get 0
                                i32.load
                                local.tee 2
                                i32.load offset=12
                                local.tee 3
                                local.get 2
                                i32.load offset=16
                                i32.eq
                                if  ;; label = @15
                                  local.get 2
                                  local.get 2
                                  i32.load
                                  i32.load offset=36
                                  call_indirect (type 1)
                                  br 1 (;@14;)
                                end
                                local.get 3
                                i32.load
                              end
                              local.tee 2
                              local.get 7
                              i32.load
                              i32.load offset=12
                              call_indirect (type 5)
                              if  ;; label = @14
                                local.get 9
                                i32.load
                                local.tee 3
                                local.get 11
                                i32.load offset=524
                                i32.eq
                                if  ;; label = @15
                                  local.get 8
                                  local.get 9
                                  local.get 11
                                  i32.const 524
                                  i32.add
                                  call $fn_1814
                                  local.get 9
                                  i32.load
                                  local.set 3
                                end
                                local.get 9
                                local.get 3
                                i32.const 4
                                i32.add
                                i32.store
                                local.get 3
                                local.get 2
                                i32.store
                                local.get 1
                                i32.const 1
                                i32.add
                                br 1 (;@13;)
                              end
                              local.get 11
                              i32.load offset=84
                              local.get 11
                              i32.load8_s offset=91
                              local.tee 3
                              local.get 3
                              i32.const 0
                              i32.lt_s
                              select
                              i32.eqz
                              br_if 1 (;@12;)
                              local.get 1
                              i32.eqz
                              br_if 1 (;@12;)
                              local.get 2
                              local.get 21
                              i32.ne
                              br_if 1 (;@12;)
                              local.get 11
                              i32.load offset=96
                              local.get 10
                              i32.eq
                              if  ;; label = @14
                                local.get 11
                                i32.const 104
                                i32.add
                                local.get 11
                                i32.const 100
                                i32.add
                                local.get 11
                                i32.const 96
                                i32.add
                                call $fn_1814
                                local.get 11
                                i32.load offset=100
                                local.set 10
                              end
                              local.get 11
                              local.get 10
                              i32.const 4
                              i32.add
                              local.tee 12
                              i32.store offset=100
                              local.get 10
                              local.get 1
                              i32.store
                              local.get 12
                              local.set 10
                              i32.const 0
                            end
                            local.set 1
                            local.get 0
                            call $fn_1398
                            drop
                            br 1 (;@11;)
                          end
                        end
                        block  ;; label = @11
                          local.get 11
                          i32.load offset=104
                          local.get 12
                          i32.eq
                          br_if 0 (;@11;)
                          local.get 1
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 11
                          i32.load offset=96
                          local.get 12
                          i32.eq
                          if  ;; label = @12
                            local.get 11
                            i32.const 104
                            i32.add
                            local.get 11
                            i32.const 100
                            i32.add
                            local.get 11
                            i32.const 96
                            i32.add
                            call $fn_1814
                            local.get 11
                            i32.load offset=100
                            local.set 12
                          end
                          local.get 11
                          local.get 12
                          i32.const 4
                          i32.add
                          local.tee 2
                          i32.store offset=100
                          local.get 12
                          local.get 1
                          i32.store
                          local.get 2
                          local.set 12
                        end
                        local.get 15
                        i32.const 0
                        i32.le_s
                        br_if 4 (;@6;)
                        block  ;; label = @11
                          local.get 0
                          local.get 11
                          i32.const 528
                          i32.add
                          call $fn_426
                          i32.eqz
                          if  ;; label = @12
                            block (result i32)  ;; label = @13
                              local.get 0
                              i32.load
                              local.tee 1
                              i32.load offset=12
                              local.tee 2
                              local.get 1
                              i32.load offset=16
                              i32.eq
                              if  ;; label = @14
                                local.get 1
                                local.get 1
                                i32.load
                                i32.load offset=36
                                call_indirect (type 1)
                                br 1 (;@13;)
                              end
                              local.get 2
                              i32.load
                            end
                            local.get 20
                            i32.eq
                            br_if 1 (;@11;)
                          end
                          local.get 5
                          local.get 5
                          i32.load
                          i32.const 4
                          i32.or
                          i32.store
                          i32.const 0
                          local.set 0
                          br 6 (;@5;)
                        end
                        loop  ;; label = @11
                          local.get 0
                          call $fn_1398
                          local.set 1
                          local.get 15
                          i32.const 0
                          i32.le_s
                          if  ;; label = @12
                            i32.const 0
                            local.set 15
                            br 6 (;@6;)
                          end
                          block  ;; label = @12
                            local.get 1
                            local.get 11
                            i32.const 528
                            i32.add
                            call $fn_426
                            i32.eqz
                            if  ;; label = @13
                              local.get 7
                              i32.const 64
                              block (result i32)  ;; label = @14
                                local.get 1
                                i32.load
                                local.tee 2
                                i32.load offset=12
                                local.tee 3
                                local.get 2
                                i32.load offset=16
                                i32.eq
                                if  ;; label = @15
                                  local.get 2
                                  local.get 2
                                  i32.load
                                  i32.load offset=36
                                  call_indirect (type 1)
                                  br 1 (;@14;)
                                end
                                local.get 3
                                i32.load
                              end
                              local.get 7
                              i32.load
                              i32.load offset=12
                              call_indirect (type 5)
                              br_if 1 (;@12;)
                            end
                            local.get 5
                            local.get 5
                            i32.load
                            i32.const 4
                            i32.or
                            i32.store
                            i32.const 0
                            local.set 0
                            br 7 (;@5;)
                          end
                          local.get 9
                          i32.load
                          local.get 11
                          i32.load offset=524
                          i32.eq
                          if  ;; label = @12
                            local.get 8
                            local.get 9
                            local.get 11
                            i32.const 524
                            i32.add
                            call $fn_1814
                          end
                          block (result i32)  ;; label = @12
                            local.get 1
                            i32.load
                            local.tee 1
                            i32.load offset=12
                            local.tee 2
                            local.get 1
                            i32.load offset=16
                            i32.eq
                            if  ;; label = @13
                              local.get 1
                              local.get 1
                              i32.load
                              i32.load offset=36
                              call_indirect (type 1)
                              br 1 (;@12;)
                            end
                            local.get 2
                            i32.load
                          end
                          local.set 1
                          local.get 9
                          local.get 9
                          i32.load
                          local.tee 2
                          i32.const 4
                          i32.add
                          i32.store
                          local.get 2
                          local.get 1
                          i32.store
                          local.get 15
                          i32.const 1
                          i32.sub
                          local.set 15
                          br 0 (;@11;)
                        end
                        unreachable
                      end
                      block  ;; label = @10
                        local.get 13
                        i32.eqz
                        br_if 0 (;@10;)
                        i32.const 1
                        local.set 7
                        loop  ;; label = @11
                          local.get 7
                          local.get 13
                          i32.load offset=4
                          local.get 13
                          i32.load8_s offset=11
                          local.tee 1
                          local.get 1
                          i32.const 0
                          i32.lt_s
                          select
                          i32.ge_u
                          br_if 1 (;@10;)
                          block  ;; label = @12
                            local.get 0
                            local.get 11
                            i32.const 528
                            i32.add
                            call $fn_426
                            i32.eqz
                            if  ;; label = @13
                              block (result i32)  ;; label = @14
                                local.get 0
                                i32.load
                                local.tee 1
                                i32.load offset=12
                                local.tee 2
                                local.get 1
                                i32.load offset=16
                                i32.eq
                                if  ;; label = @15
                                  local.get 1
                                  local.get 1
                                  i32.load
                                  i32.load offset=36
                                  call_indirect (type 1)
                                  br 1 (;@14;)
                                end
                                local.get 2
                                i32.load
                              end
                              local.get 7
                              i32.const 2
                              i32.shl
                              local.get 13
                              i32.load
                              local.get 13
                              local.get 13
                              i32.load8_s offset=11
                              i32.const 0
                              i32.lt_s
                              select
                              i32.add
                              i32.load
                              i32.eq
                              br_if 1 (;@12;)
                            end
                            local.get 5
                            local.get 5
                            i32.load
                            i32.const 4
                            i32.or
                            i32.store
                            i32.const 0
                            local.set 0
                            br 7 (;@5;)
                          end
                          local.get 0
                          call $fn_1398
                          drop
                          local.get 7
                          i32.const 1
                          i32.add
                          local.set 7
                          br 0 (;@11;)
                        end
                        unreachable
                      end
                      i32.const 1
                      local.set 0
                      local.get 11
                      i32.load offset=104
                      local.tee 1
                      local.get 12
                      i32.eq
                      br_if 4 (;@5;)
                      i32.const 0
                      local.set 0
                      local.get 11
                      i32.const 0
                      i32.store offset=12
                      local.get 11
                      i32.const 80
                      i32.add
                      local.get 1
                      local.get 12
                      local.get 11
                      i32.const 12
                      i32.add
                      call $fn_736
                      local.get 11
                      i32.load offset=12
                      if  ;; label = @10
                        local.get 5
                        local.get 5
                        i32.load
                        i32.const 4
                        i32.or
                        i32.store
                        br 5 (;@5;)
                      end
                      i32.const 1
                      local.set 0
                      br 4 (;@5;)
                    end
                    i32.const 0
                    br 1 (;@7;)
                  end
                  i32.const 1
                end
                local.set 1
                loop  ;; label = @7
                  local.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 11
                    i32.const 16
                    i32.add
                    local.get 0
                    i32.load
                    call $fn_835
                    call $fn_5934
                    i32.const 1
                    local.set 1
                    br 1 (;@7;)
                  end
                  local.get 0
                  local.get 11
                  i32.const 528
                  i32.add
                  call $fn_426
                  br_if 4 (;@3;)
                  local.get 7
                  i32.const 1
                  block (result i32)  ;; label = @8
                    local.get 0
                    i32.load
                    local.tee 1
                    i32.load offset=12
                    local.tee 2
                    local.get 1
                    i32.load offset=16
                    i32.eq
                    if  ;; label = @9
                      local.get 1
                      local.get 1
                      i32.load
                      i32.load offset=36
                      call_indirect (type 1)
                      br 1 (;@8;)
                    end
                    local.get 2
                    i32.load
                  end
                  local.get 7
                  i32.load
                  i32.load offset=12
                  call_indirect (type 5)
                  i32.eqz
                  br_if 4 (;@3;)
                  i32.const 0
                  local.set 1
                  br 0 (;@7;)
                end
                unreachable
              end
              local.get 12
              local.set 10
              local.get 9
              i32.load
              local.get 8
              i32.load
              i32.ne
              br_if 2 (;@3;)
              local.get 5
              local.get 5
              i32.load
              i32.const 4
              i32.or
              i32.store
              i32.const 0
              local.set 0
            end
            local.get 11
            i32.const 16
            i32.add
            call $fn_296
            drop
            local.get 11
            i32.const 32
            i32.add
            call $fn_296
            drop
            local.get 11
            i32.const 48
            i32.add
            call $fn_296
            drop
            local.get 11
            i32.const -64
            i32.sub
            call $fn_296
            drop
            local.get 11
            i32.const 80
            i32.add
            call $fn_296
            drop
            local.get 11
            i32.load offset=104
            local.tee 1
            i32.eqz
            br_if 3 (;@1;)
            local.get 1
            local.get 11
            i32.load offset=108
            call_indirect (type 0)
            br 3 (;@1;)
          end
          local.get 6
          local.get 24
          i32.store8
        end
        local.get 4
        i32.const 1
        i32.add
        local.set 4
        br 0 (;@2;)
      end
      unreachable
    end
    local.get 11
    i32.const 544
    i32.add
    global.set 0
    local.get 0)
  ;; Function 5936
  ;; Public source: void std::__2::__double_or_nothing[abi:nqn230103]<char>(std::__2::unique_ptr<char, void (*)(void*)>&, char*&, char*&) | match: exact
  (func $fn_5936 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.load
    local.set 7
    i32.const 0
    local.get 0
    i32.load
    local.tee 6
    local.get 0
    i32.load offset=4
    i32.const 9038
    i32.eq
    local.tee 4
    select
    i32.const -1
    i32.const 1
    local.get 2
    i32.load
    local.get 6
    i32.sub
    local.tee 5
    i32.const 1
    i32.shl
    local.tee 3
    local.get 3
    i32.const 1
    i32.le_u
    select
    local.get 5
    i32.const 2147483647
    i32.ge_u
    select
    local.tee 8
    call $fn_229
    local.tee 3
    if  ;; label = @1
      block  ;; label = @2
        local.get 4
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 3
          i32.store
          br 1 (;@2;)
        end
        local.get 0
        i32.load
        local.set 4
        local.get 5
        if  ;; label = @3
          local.get 3
          local.get 4
          local.get 5
          memory.copy
        end
        local.get 0
        local.get 3
        i32.store
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 0
        i32.load offset=4
        call_indirect (type 0)
        local.get 0
        i32.load
        local.set 3
      end
      local.get 0
      i32.const 9039
      i32.store offset=4
      local.get 1
      local.get 3
      local.get 7
      local.get 6
      i32.sub
      i32.add
      i32.store
      local.get 2
      local.get 0
      i32.load
      local.get 8
      i32.add
      i32.store
      return
    end
    call $fn_237
    unreachable)
  ;; Function 5937
  (func $fn_5937 (type 57) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 544
    i32.sub
    local.tee 11
    global.set 0
    local.get 11
    local.get 10
    i32.store offset=524
    local.get 11
    local.get 1
    i32.store offset=528
    block  ;; label = @1
      local.get 0
      local.get 11
      i32.const 528
      i32.add
      call $fn_411
      if  ;; label = @2
        local.get 5
        local.get 5
        i32.load
        i32.const 4
        i32.or
        i32.store
        i32.const 0
        local.set 0
        br 1 (;@1;)
      end
      local.get 11
      i32.const 9038
      i32.store offset=108
      local.get 11
      local.get 11
      i32.const 112
      i32.add
      local.tee 1
      i32.store offset=104
      local.get 11
      local.get 1
      i32.store offset=100
      local.get 11
      local.get 11
      i32.const 512
      i32.add
      i32.store offset=96
      local.get 11
      i32.const 0
      i32.store offset=88
      local.get 11
      i64.const 0
      i64.store offset=80
      local.get 11
      i32.const 0
      i32.store offset=72
      local.get 11
      i64.const 0
      i64.store offset=64
      local.get 11
      i32.const 0
      i32.store offset=56
      local.get 11
      i64.const 0
      i64.store offset=48
      local.get 11
      i32.const 0
      i32.store offset=40
      local.get 11
      i64.const 0
      i64.store offset=32
      local.get 11
      i32.const 0
      i32.store offset=24
      local.get 11
      i64.const 0
      i64.store offset=16
      block  ;; label = @2
        local.get 2
        if  ;; label = @3
          local.get 11
          i32.const 532
          i32.add
          local.tee 2
          local.get 3
          i32.const 1871848
          call $fn_350
          local.tee 1
          local.get 1
          i32.load
          i32.load offset=44
          call_indirect (type 2)
          br 1 (;@2;)
        end
        local.get 11
        i32.const 532
        i32.add
        local.tee 2
        local.get 3
        i32.const 1871840
        call $fn_350
        local.tee 1
        local.get 1
        i32.load
        i32.load offset=44
        call_indirect (type 2)
      end
      local.get 11
      i32.load offset=532
      local.set 3
      local.get 2
      local.get 1
      local.get 1
      i32.load
      i32.load offset=32
      call_indirect (type 2)
      local.get 11
      i32.const 32
      i32.add
      local.tee 13
      local.get 2
      call $fn_1254
      local.get 2
      call $fn_296
      drop
      local.get 2
      local.get 1
      local.get 1
      i32.load
      i32.load offset=28
      call_indirect (type 2)
      local.get 11
      i32.const 48
      i32.add
      local.tee 15
      local.get 2
      call $fn_1254
      local.get 2
      call $fn_296
      drop
      local.get 1
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 1)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=16
      call_indirect (type 1)
      local.set 12
      local.get 2
      local.get 1
      local.get 1
      i32.load
      i32.load offset=20
      call_indirect (type 2)
      local.get 11
      i32.const 80
      i32.add
      local.get 2
      call $fn_1254
      local.get 2
      call $fn_296
      drop
      local.get 2
      local.get 1
      local.get 1
      i32.load
      i32.load offset=24
      call_indirect (type 2)
      local.get 11
      i32.const -64
      i32.sub
      local.get 2
      call $fn_1254
      local.get 2
      call $fn_296
      drop
      local.get 11
      local.get 3
      i32.store offset=532
      local.get 1
      local.get 1
      i32.load
      i32.load offset=36
      call_indirect (type 1)
      local.set 16
      local.get 9
      local.get 8
      i32.load
      i32.store
      local.get 11
      i32.load offset=36
      local.get 11
      i32.load8_s offset=43
      local.tee 1
      local.get 1
      i32.const 0
      i32.lt_s
      local.tee 1
      select
      local.set 20
      local.get 4
      i32.const 512
      i32.and
      local.set 21
      local.get 11
      i32.load offset=32
      local.get 13
      local.get 1
      select
      local.set 22
      local.get 11
      i32.load offset=48
      local.get 15
      local.get 11
      i32.load8_s offset=59
      local.tee 1
      i32.const 0
      i32.lt_s
      local.tee 2
      select
      local.set 23
      local.get 11
      i32.load offset=52
      local.get 1
      local.get 2
      select
      local.tee 18
      i32.const 0
      i32.ne
      local.set 24
      local.get 3
      i32.const 16777215
      i32.gt_u
      local.set 25
      i32.const 255
      i32.and
      local.set 26
      local.get 12
      i32.const 255
      i32.and
      local.set 27
      local.get 11
      i32.const 112
      i32.add
      local.tee 3
      local.set 10
      i32.const 0
      local.set 4
      loop  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block (result i32)  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 4
                                i32.const 4
                                i32.eq
                                br_if 0 (;@14;)
                                local.get 0
                                local.get 11
                                i32.const 528
                                i32.add
                                call $fn_411
                                br_if 0 (;@14;)
                                i32.const 0
                                local.set 1
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          local.get 11
                                          i32.const 532
                                          i32.add
                                          local.get 4
                                          i32.add
                                          local.tee 13
                                          i32.load8_u
                                          br_table 1 (;@18;) 0 (;@19;) 3 (;@16;) 2 (;@17;) 4 (;@15;) 16 (;@3;)
                                        end
                                        local.get 4
                                        i32.const 3
                                        i32.eq
                                        br_if 15 (;@3;)
                                        block (result i32)  ;; label = @19
                                          local.get 0
                                          i32.load
                                          local.tee 1
                                          i32.load offset=12
                                          local.tee 2
                                          local.get 1
                                          i32.load offset=16
                                          i32.eq
                                          if  ;; label = @20
                                            local.get 1
                                            local.get 1
                                            i32.load
                                            i32.load offset=36
                                            call_indirect (type 1)
                                            br 1 (;@19;)
                                          end
                                          local.get 2
                                          i32.load8_u
                                        end
                                        local.tee 1
                                        i32.const 128
                                        i32.and
                                        i32.eqz
                                        if  ;; label = @19
                                          local.get 7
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
                                          br_if 6 (;@13;)
                                        end
                                        local.get 5
                                        local.get 5
                                        i32.load
                                        i32.const 4
                                        i32.or
                                        i32.store
                                        i32.const 0
                                        local.set 0
                                        br 13 (;@5;)
                                      end
                                      local.get 4
                                      i32.const 3
                                      i32.ne
                                      br_if 5 (;@12;)
                                      br 14 (;@3;)
                                    end
                                    block  ;; label = @17
                                      local.get 18
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      block (result i32)  ;; label = @18
                                        local.get 0
                                        i32.load
                                        local.tee 1
                                        i32.load offset=12
                                        local.tee 2
                                        local.get 1
                                        i32.load offset=16
                                        i32.eq
                                        if  ;; label = @19
                                          local.get 1
                                          local.get 1
                                          i32.load
                                          i32.load offset=36
                                          call_indirect (type 1)
                                          br 1 (;@18;)
                                        end
                                        local.get 2
                                        i32.load8_u
                                      end
                                      local.set 1
                                      local.get 23
                                      i32.load8_u
                                      local.get 1
                                      i32.const 255
                                      i32.and
                                      i32.ne
                                      br_if 0 (;@17;)
                                      local.get 0
                                      call $fn_1399
                                      drop
                                      local.get 6
                                      i32.const 0
                                      i32.store8
                                      local.get 11
                                      i32.const 48
                                      i32.add
                                      local.get 14
                                      local.get 18
                                      i32.const 1
                                      i32.gt_u
                                      select
                                      local.set 14
                                      br 14 (;@3;)
                                    end
                                    block  ;; label = @17
                                      local.get 20
                                      if  ;; label = @18
                                        block (result i32)  ;; label = @19
                                          local.get 0
                                          i32.load
                                          local.tee 1
                                          i32.load offset=12
                                          local.tee 2
                                          local.get 1
                                          i32.load offset=16
                                          i32.eq
                                          if  ;; label = @20
                                            local.get 1
                                            local.get 1
                                            i32.load
                                            i32.load offset=36
                                            call_indirect (type 1)
                                            br 1 (;@19;)
                                          end
                                          local.get 2
                                          i32.load8_u
                                        end
                                        local.set 1
                                        local.get 22
                                        i32.load8_u
                                        local.get 1
                                        i32.const 255
                                        i32.and
                                        i32.ne
                                        br_if 1 (;@17;)
                                        local.get 0
                                        call $fn_1399
                                        drop
                                        local.get 6
                                        i32.const 1
                                        i32.store8
                                        local.get 11
                                        i32.const 32
                                        i32.add
                                        local.get 14
                                        local.get 20
                                        i32.const 1
                                        i32.gt_u
                                        select
                                        local.set 14
                                        br 15 (;@3;)
                                      end
                                      local.get 18
                                      i32.eqz
                                      br_if 14 (;@3;)
                                      br 13 (;@4;)
                                    end
                                    local.get 18
                                    i32.eqz
                                    br_if 12 (;@4;)
                                    local.get 5
                                    local.get 5
                                    i32.load
                                    i32.const 4
                                    i32.or
                                    i32.store
                                    i32.const 0
                                    local.set 0
                                    br 11 (;@5;)
                                  end
                                  block  ;; label = @16
                                    local.get 14
                                    br_if 0 (;@16;)
                                    local.get 4
                                    i32.const 2
                                    i32.lt_u
                                    br_if 0 (;@16;)
                                    local.get 21
                                    br_if 0 (;@16;)
                                    local.get 4
                                    i32.const 2
                                    i32.eq
                                    local.get 25
                                    i32.and
                                    br_if 0 (;@16;)
                                    i32.const 0
                                    local.set 14
                                    br 13 (;@3;)
                                  end
                                  local.get 11
                                  i32.load offset=64
                                  local.tee 15
                                  local.get 11
                                  i32.const -64
                                  i32.sub
                                  local.get 11
                                  i32.load8_s offset=75
                                  local.tee 2
                                  i32.const 0
                                  i32.lt_s
                                  local.tee 1
                                  select
                                  local.set 12
                                  local.get 4
                                  i32.eqz
                                  br_if 8 (;@7;)
                                  local.get 13
                                  i32.const 1
                                  i32.sub
                                  i32.load8_u
                                  i32.const 1
                                  i32.gt_u
                                  br_if 8 (;@7;)
                                  local.get 12
                                  local.get 11
                                  i32.load offset=68
                                  local.get 2
                                  local.get 1
                                  select
                                  i32.add
                                  local.set 1
                                  local.get 7
                                  i32.load offset=8
                                  local.set 17
                                  local.get 12
                                  local.set 13
                                  loop  ;; label = @16
                                    local.get 1
                                    local.get 13
                                    i32.eq
                                    br_if 8 (;@8;)
                                    local.get 13
                                    i32.load8_s
                                    local.tee 19
                                    i32.const 0
                                    i32.lt_s
                                    br_if 7 (;@9;)
                                    local.get 17
                                    local.get 19
                                    i32.const 2
                                    i32.shl
                                    i32.add
                                    i32.load8_u
                                    i32.const 1
                                    i32.and
                                    i32.eqz
                                    br_if 7 (;@9;)
                                    local.get 13
                                    i32.const 1
                                    i32.add
                                    local.set 13
                                    br 0 (;@16;)
                                  end
                                  unreachable
                                end
                                loop  ;; label = @15
                                  block  ;; label = @16
                                    local.get 0
                                    local.get 11
                                    i32.const 528
                                    i32.add
                                    call $fn_411
                                    br_if 0 (;@16;)
                                    block (result i32)  ;; label = @17
                                      block  ;; label = @18
                                        block (result i32)  ;; label = @19
                                          local.get 0
                                          i32.load
                                          local.tee 2
                                          i32.load offset=12
                                          local.tee 12
                                          local.get 2
                                          i32.load offset=16
                                          i32.eq
                                          if  ;; label = @20
                                            local.get 2
                                            local.get 2
                                            i32.load
                                            i32.load offset=36
                                            call_indirect (type 1)
                                            br 1 (;@19;)
                                          end
                                          local.get 12
                                          i32.load8_u
                                        end
                                        local.tee 2
                                        i32.extend8_s
                                        i32.const 0
                                        i32.lt_s
                                        br_if 0 (;@18;)
                                        local.get 7
                                        i32.load offset=8
                                        local.get 2
                                        i32.const 127
                                        i32.and
                                        i32.const 2
                                        i32.shl
                                        i32.add
                                        i32.load8_u
                                        i32.const 64
                                        i32.and
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        local.get 9
                                        i32.load
                                        local.tee 15
                                        local.get 11
                                        i32.load offset=524
                                        i32.eq
                                        if  ;; label = @19
                                          local.get 8
                                          local.get 9
                                          local.get 11
                                          i32.const 524
                                          i32.add
                                          call $fn_5936
                                          local.get 9
                                          i32.load
                                          local.set 15
                                        end
                                        local.get 9
                                        local.get 15
                                        i32.const 1
                                        i32.add
                                        i32.store
                                        local.get 15
                                        local.get 2
                                        i32.store8
                                        local.get 1
                                        i32.const 1
                                        i32.add
                                        br 1 (;@17;)
                                      end
                                      local.get 11
                                      i32.load offset=84
                                      local.get 11
                                      i32.load8_s offset=91
                                      local.tee 12
                                      local.get 12
                                      i32.const 0
                                      i32.lt_s
                                      select
                                      i32.eqz
                                      br_if 1 (;@16;)
                                      local.get 1
                                      i32.eqz
                                      br_if 1 (;@16;)
                                      local.get 27
                                      local.get 2
                                      i32.const 255
                                      i32.and
                                      i32.ne
                                      br_if 1 (;@16;)
                                      local.get 11
                                      i32.load offset=96
                                      local.get 10
                                      i32.eq
                                      if  ;; label = @18
                                        local.get 11
                                        i32.const 104
                                        i32.add
                                        local.get 11
                                        i32.const 100
                                        i32.add
                                        local.get 11
                                        i32.const 96
                                        i32.add
                                        call $fn_1814
                                        local.get 11
                                        i32.load offset=100
                                        local.set 10
                                      end
                                      local.get 11
                                      local.get 10
                                      i32.const 4
                                      i32.add
                                      local.tee 3
                                      i32.store offset=100
                                      local.get 10
                                      local.get 1
                                      i32.store
                                      local.get 3
                                      local.set 10
                                      i32.const 0
                                    end
                                    local.set 1
                                    local.get 0
                                    call $fn_1399
                                    drop
                                    br 1 (;@15;)
                                  end
                                end
                                block  ;; label = @15
                                  local.get 11
                                  i32.load offset=104
                                  local.get 3
                                  i32.eq
                                  br_if 0 (;@15;)
                                  local.get 1
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 11
                                  i32.load offset=96
                                  local.get 3
                                  i32.eq
                                  if  ;; label = @16
                                    local.get 11
                                    i32.const 104
                                    i32.add
                                    local.get 11
                                    i32.const 100
                                    i32.add
                                    local.get 11
                                    i32.const 96
                                    i32.add
                                    call $fn_1814
                                    local.get 11
                                    i32.load offset=100
                                    local.set 3
                                  end
                                  local.get 11
                                  local.get 3
                                  i32.const 4
                                  i32.add
                                  local.tee 2
                                  i32.store offset=100
                                  local.get 3
                                  local.get 1
                                  i32.store
                                  local.get 2
                                  local.set 3
                                end
                                local.get 16
                                i32.const 0
                                i32.le_s
                                br_if 4 (;@10;)
                                block  ;; label = @15
                                  local.get 0
                                  local.get 11
                                  i32.const 528
                                  i32.add
                                  call $fn_411
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 26
                                    block (result i32)  ;; label = @17
                                      local.get 0
                                      i32.load
                                      local.tee 1
                                      i32.load offset=12
                                      local.tee 2
                                      local.get 1
                                      i32.load offset=16
                                      i32.eq
                                      if  ;; label = @18
                                        local.get 1
                                        local.get 1
                                        i32.load
                                        i32.load offset=36
                                        call_indirect (type 1)
                                        br 1 (;@17;)
                                      end
                                      local.get 2
                                      i32.load8_u
                                    end
                                    i32.const 255
                                    i32.and
                                    i32.eq
                                    br_if 1 (;@15;)
                                  end
                                  local.get 5
                                  local.get 5
                                  i32.load
                                  i32.const 4
                                  i32.or
                                  i32.store
                                  i32.const 0
                                  local.set 0
                                  br 10 (;@5;)
                                end
                                loop  ;; label = @15
                                  local.get 0
                                  call $fn_1399
                                  local.set 1
                                  local.get 16
                                  i32.const 0
                                  i32.le_s
                                  if  ;; label = @16
                                    i32.const 0
                                    local.set 16
                                    br 6 (;@10;)
                                  end
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      local.get 1
                                      local.get 11
                                      i32.const 528
                                      i32.add
                                      call $fn_411
                                      br_if 0 (;@17;)
                                      block (result i32)  ;; label = @18
                                        local.get 1
                                        i32.load
                                        local.tee 2
                                        i32.load offset=12
                                        local.tee 10
                                        local.get 2
                                        i32.load offset=16
                                        i32.eq
                                        if  ;; label = @19
                                          local.get 2
                                          local.get 2
                                          i32.load
                                          i32.load offset=36
                                          call_indirect (type 1)
                                          br 1 (;@18;)
                                        end
                                        local.get 10
                                        i32.load8_u
                                      end
                                      local.tee 2
                                      i32.const 128
                                      i32.and
                                      br_if 0 (;@17;)
                                      local.get 7
                                      i32.load offset=8
                                      local.get 2
                                      i32.const 127
                                      i32.and
                                      i32.const 2
                                      i32.shl
                                      i32.add
                                      i32.load8_u
                                      i32.const 64
                                      i32.and
                                      br_if 1 (;@16;)
                                    end
                                    local.get 5
                                    local.get 5
                                    i32.load
                                    i32.const 4
                                    i32.or
                                    i32.store
                                    i32.const 0
                                    local.set 0
                                    br 11 (;@5;)
                                  end
                                  local.get 9
                                  i32.load
                                  local.get 11
                                  i32.load offset=524
                                  i32.eq
                                  if  ;; label = @16
                                    local.get 8
                                    local.get 9
                                    local.get 11
                                    i32.const 524
                                    i32.add
                                    call $fn_5936
                                  end
                                  block (result i32)  ;; label = @16
                                    local.get 1
                                    i32.load
                                    local.tee 1
                                    i32.load offset=12
                                    local.tee 2
                                    local.get 1
                                    i32.load offset=16
                                    i32.eq
                                    if  ;; label = @17
                                      local.get 1
                                      local.get 1
                                      i32.load
                                      i32.load offset=36
                                      call_indirect (type 1)
                                      br 1 (;@16;)
                                    end
                                    local.get 2
                                    i32.load8_u
                                  end
                                  local.set 1
                                  local.get 9
                                  local.get 9
                                  i32.load
                                  local.tee 2
                                  i32.const 1
                                  i32.add
                                  i32.store
                                  local.get 2
                                  local.get 1
                                  i32.store8
                                  local.get 16
                                  i32.const 1
                                  i32.sub
                                  local.set 16
                                  br 0 (;@15;)
                                end
                                unreachable
                              end
                              block  ;; label = @14
                                local.get 14
                                i32.eqz
                                br_if 0 (;@14;)
                                i32.const 1
                                local.set 1
                                loop  ;; label = @15
                                  local.get 1
                                  local.get 14
                                  i32.load offset=4
                                  local.get 14
                                  i32.load8_s offset=11
                                  local.tee 2
                                  local.get 2
                                  i32.const 0
                                  i32.lt_s
                                  select
                                  i32.ge_u
                                  br_if 1 (;@14;)
                                  block  ;; label = @16
                                    local.get 0
                                    local.get 11
                                    i32.const 528
                                    i32.add
                                    call $fn_411
                                    i32.eqz
                                    if  ;; label = @17
                                      block (result i32)  ;; label = @18
                                        local.get 0
                                        i32.load
                                        local.tee 2
                                        i32.load offset=12
                                        local.tee 4
                                        local.get 2
                                        i32.load offset=16
                                        i32.eq
                                        if  ;; label = @19
                                          local.get 2
                                          local.get 2
                                          i32.load
                                          i32.load offset=36
                                          call_indirect (type 1)
                                          br 1 (;@18;)
                                        end
                                        local.get 4
                                        i32.load8_u
                                      end
                                      local.set 2
                                      local.get 14
                                      i32.load
                                      local.get 14
                                      local.get 14
                                      i32.load8_s offset=11
                                      i32.const 0
                                      i32.lt_s
                                      select
                                      local.get 1
                                      i32.add
                                      i32.load8_u
                                      local.get 2
                                      i32.const 255
                                      i32.and
                                      i32.eq
                                      br_if 1 (;@16;)
                                    end
                                    local.get 5
                                    local.get 5
                                    i32.load
                                    i32.const 4
                                    i32.or
                                    i32.store
                                    i32.const 0
                                    local.set 0
                                    br 11 (;@5;)
                                  end
                                  local.get 0
                                  call $fn_1399
                                  drop
                                  local.get 1
                                  i32.const 1
                                  i32.add
                                  local.set 1
                                  br 0 (;@15;)
                                end
                                unreachable
                              end
                              i32.const 1
                              local.set 0
                              local.get 11
                              i32.load offset=104
                              local.tee 1
                              local.get 3
                              i32.eq
                              br_if 8 (;@5;)
                              i32.const 0
                              local.set 0
                              local.get 11
                              i32.const 0
                              i32.store offset=12
                              local.get 11
                              i32.const 80
                              i32.add
                              local.get 1
                              local.get 3
                              local.get 11
                              i32.const 12
                              i32.add
                              call $fn_736
                              local.get 11
                              i32.load offset=12
                              if  ;; label = @14
                                local.get 5
                                local.get 5
                                i32.load
                                i32.const 4
                                i32.or
                                i32.store
                                br 9 (;@5;)
                              end
                              i32.const 1
                              local.set 0
                              br 8 (;@5;)
                            end
                            i32.const 0
                            br 1 (;@11;)
                          end
                          i32.const 1
                        end
                        local.set 1
                        loop  ;; label = @11
                          local.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 11
                            i32.const 16
                            i32.add
                            local.get 0
                            i32.load
                            call $fn_794
                            i32.extend8_s
                            call $fn_442
                            i32.const 1
                            local.set 1
                            br 1 (;@11;)
                          end
                          local.get 0
                          local.get 11
                          i32.const 528
                          i32.add
                          call $fn_411
                          br_if 8 (;@3;)
                          block (result i32)  ;; label = @12
                            local.get 0
                            i32.load
                            local.tee 1
                            i32.load offset=12
                            local.tee 2
                            local.get 1
                            i32.load offset=16
                            i32.eq
                            if  ;; label = @13
                              local.get 1
                              local.get 1
                              i32.load
                              i32.load offset=36
                              call_indirect (type 1)
                              br 1 (;@12;)
                            end
                            local.get 2
                            i32.load8_u
                          end
                          local.tee 1
                          i32.const 128
                          i32.and
                          br_if 8 (;@3;)
                          local.get 7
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
                          br_if 8 (;@3;)
                          i32.const 0
                          local.set 1
                          br 0 (;@11;)
                        end
                        unreachable
                      end
                      local.get 3
                      local.set 10
                      local.get 9
                      i32.load
                      local.get 8
                      i32.load
                      i32.ne
                      br_if 6 (;@3;)
                      local.get 5
                      local.get 5
                      i32.load
                      i32.const 4
                      i32.or
                      i32.store
                      i32.const 0
                      local.set 0
                      br 4 (;@5;)
                    end
                    local.get 13
                    local.set 1
                  end
                  local.get 1
                  local.get 12
                  i32.sub
                  local.tee 13
                  local.get 11
                  i32.load offset=20
                  local.get 11
                  i32.load8_s offset=27
                  local.tee 17
                  local.get 17
                  i32.const 0
                  i32.lt_s
                  local.tee 17
                  select
                  local.tee 19
                  i32.gt_u
                  br_if 0 (;@7;)
                  local.get 11
                  i32.load offset=16
                  local.get 11
                  i32.const 16
                  i32.add
                  local.get 17
                  select
                  local.get 19
                  i32.add
                  local.get 13
                  i32.sub
                  local.get 12
                  local.get 13
                  call $fn_219
                  i32.eqz
                  br_if 1 (;@6;)
                end
                local.get 12
                local.set 1
              end
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  local.get 15
                  local.get 11
                  i32.const -64
                  i32.sub
                  local.get 2
                  i32.extend8_s
                  i32.const 0
                  i32.lt_s
                  local.tee 12
                  select
                  local.get 11
                  i32.load offset=68
                  local.get 2
                  i32.const 255
                  i32.and
                  local.get 12
                  select
                  i32.add
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 11
                  i32.const 528
                  i32.add
                  call $fn_411
                  br_if 0 (;@7;)
                  block (result i32)  ;; label = @8
                    local.get 0
                    i32.load
                    local.tee 2
                    i32.load offset=12
                    local.tee 12
                    local.get 2
                    i32.load offset=16
                    i32.eq
                    if  ;; label = @9
                      local.get 2
                      local.get 2
                      i32.load
                      i32.load offset=36
                      call_indirect (type 1)
                      br 1 (;@8;)
                    end
                    local.get 12
                    i32.load8_u
                  end
                  local.set 2
                  local.get 1
                  i32.load8_u
                  local.get 2
                  i32.const 255
                  i32.and
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 0
                  call $fn_1399
                  drop
                  local.get 1
                  i32.const 1
                  i32.add
                  local.set 1
                  local.get 11
                  i32.load offset=64
                  local.set 15
                  local.get 11
                  i32.load8_u offset=75
                  local.set 2
                  br 1 (;@6;)
                end
              end
              local.get 21
              i32.eqz
              br_if 2 (;@3;)
              local.get 1
              local.get 11
              i32.load offset=64
              local.get 11
              i32.const -64
              i32.sub
              local.get 11
              i32.load8_s offset=75
              local.tee 2
              i32.const 0
              i32.lt_s
              local.tee 12
              select
              local.get 11
              i32.load offset=68
              local.get 2
              local.get 12
              select
              i32.add
              i32.eq
              br_if 2 (;@3;)
              local.get 5
              local.get 5
              i32.load
              i32.const 4
              i32.or
              i32.store
              i32.const 0
              local.set 0
            end
            local.get 11
            i32.const 16
            i32.add
            call $fn_296
            drop
            local.get 11
            i32.const 32
            i32.add
            call $fn_296
            drop
            local.get 11
            i32.const 48
            i32.add
            call $fn_296
            drop
            local.get 11
            i32.const -64
            i32.sub
            call $fn_296
            drop
            local.get 11
            i32.const 80
            i32.add
            call $fn_296
            drop
            local.get 11
            i32.load offset=104
            local.tee 1
            i32.eqz
            br_if 3 (;@1;)
            local.get 1
            local.get 11
            i32.load offset=108
            call_indirect (type 0)
            br 3 (;@1;)
          end
          local.get 6
          local.get 24
          i32.store8
        end
        local.get 4
        i32.const 1
        i32.add
        local.set 4
        br 0 (;@2;)
      end
      unreachable
    end
    local.get 11
    i32.const 544
    i32.add
    global.set 0
    local.get 0)
  ;; Function 5938
  ;; Initial table slot: 9306, 9316
  (func $fn_5938 (type 2) (param i32 i32)
    local.get 0
    i32.const 1
    i32.const 45
    call $fn_5951)
  ;; Function 5939
  ;; Initial table slot: 9286, 9296
  (func $fn_5939 (type 2) (param i32 i32)
    local.get 0
    i32.const 1
    i32.const 45
    call $fn_5955)
  ;; Function 5940
  ;; Public source: mbsrtowcs | match: close
  (func $fn_5940 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 1
    i32.load
    local.set 4
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block (result i32)  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 3
                          i32.load
                          local.tee 5
                          if  ;; label = @12
                            local.get 0
                            i32.eqz
                            if  ;; label = @13
                              local.get 2
                              local.set 3
                              br 3 (;@10;)
                            end
                            local.get 3
                            i32.const 0
                            i32.store
                            local.get 2
                            local.set 3
                            br 1 (;@11;)
                          end
                          block  ;; label = @12
                            i32.const 1853172
                            i32.load
                            i32.load
                            i32.eqz
                            if  ;; label = @13
                              local.get 0
                              i32.eqz
                              br_if 1 (;@12;)
                              local.get 2
                              i32.eqz
                              br_if 12 (;@1;)
                              local.get 2
                              local.set 5
                              loop  ;; label = @14
                                local.get 4
                                i32.load8_s
                                local.tee 3
                                if  ;; label = @15
                                  local.get 0
                                  local.get 3
                                  i32.const 57343
                                  i32.and
                                  i32.store
                                  local.get 0
                                  i32.const 4
                                  i32.add
                                  local.set 0
                                  local.get 4
                                  i32.const 1
                                  i32.add
                                  local.set 4
                                  local.get 5
                                  i32.const 1
                                  i32.sub
                                  local.tee 5
                                  br_if 1 (;@14;)
                                  br 14 (;@1;)
                                end
                              end
                              local.get 0
                              i32.const 0
                              i32.store
                              local.get 1
                              i32.const 0
                              i32.store
                              local.get 2
                              local.get 5
                              i32.sub
                              return
                            end
                            local.get 2
                            local.set 3
                            local.get 0
                            i32.eqz
                            br_if 3 (;@9;)
                            br 5 (;@7;)
                          end
                          local.get 4
                          call $fn_218
                          return
                        end
                        i32.const 1
                        local.set 7
                        br 3 (;@7;)
                      end
                      i32.const 0
                      br 1 (;@8;)
                    end
                    i32.const 1
                  end
                  local.set 7
                  loop  ;; label = @8
                    local.get 7
                    i32.eqz
                    if  ;; label = @9
                      local.get 4
                      i32.load8_u
                      i32.const 3
                      i32.shr_u
                      local.tee 6
                      i32.const 16
                      i32.sub
                      local.get 5
                      i32.const 26
                      i32.shr_s
                      local.get 6
                      i32.add
                      i32.or
                      i32.const 7
                      i32.gt_u
                      br_if 3 (;@6;)
                      block (result i32)  ;; label = @10
                        local.get 4
                        i32.const 1
                        i32.add
                        local.tee 6
                        local.get 5
                        i32.const 33554432
                        i32.and
                        i32.eqz
                        br_if 0 (;@10;)
                        drop
                        local.get 6
                        i32.load8_s
                        i32.const -64
                        i32.ge_s
                        if  ;; label = @11
                          local.get 4
                          i32.const 1
                          i32.sub
                          local.set 4
                          br 7 (;@4;)
                        end
                        local.get 4
                        i32.const 2
                        i32.add
                        local.tee 6
                        local.get 5
                        i32.const 524288
                        i32.and
                        i32.eqz
                        br_if 0 (;@10;)
                        drop
                        local.get 6
                        i32.load8_s
                        i32.const -64
                        i32.ge_s
                        if  ;; label = @11
                          local.get 4
                          i32.const 1
                          i32.sub
                          local.set 4
                          br 7 (;@4;)
                        end
                        local.get 4
                        i32.const 3
                        i32.add
                      end
                      local.set 4
                      local.get 3
                      i32.const 1
                      i32.sub
                      local.set 3
                      i32.const 1
                      local.set 7
                      br 1 (;@8;)
                    end
                    loop  ;; label = @9
                      block  ;; label = @10
                        local.get 4
                        i32.load8_s
                        local.tee 5
                        i32.const 0
                        i32.le_s
                        br_if 0 (;@10;)
                        local.get 4
                        i32.const 3
                        i32.and
                        br_if 0 (;@10;)
                        local.get 4
                        i32.load
                        local.tee 5
                        i32.const 16843009
                        i32.sub
                        local.get 5
                        i32.or
                        i32.const -2139062144
                        i32.and
                        br_if 0 (;@10;)
                        loop  ;; label = @11
                          local.get 3
                          i32.const 4
                          i32.sub
                          local.set 3
                          local.get 4
                          local.tee 5
                          i32.const 4
                          i32.add
                          local.set 4
                          local.get 5
                          i32.load offset=4
                          local.tee 5
                          i32.const 16843009
                          i32.sub
                          local.get 5
                          i32.or
                          i32.const -2139062144
                          i32.and
                          i32.eqz
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 5
                      i32.extend8_s
                      i32.const 0
                      i32.gt_s
                      if  ;; label = @10
                        local.get 3
                        i32.const 1
                        i32.sub
                        local.set 3
                        local.get 4
                        i32.const 1
                        i32.add
                        local.set 4
                        br 1 (;@9;)
                      end
                    end
                    local.get 5
                    i32.const 255
                    i32.and
                    i32.const 194
                    i32.sub
                    local.tee 6
                    i32.const 50
                    i32.gt_u
                    br_if 3 (;@5;)
                    local.get 4
                    i32.const 1
                    i32.add
                    local.set 4
                    local.get 6
                    i32.const 2
                    i32.shl
                    i32.load offset=907088
                    local.set 5
                    i32.const 0
                    local.set 7
                    br 0 (;@8;)
                  end
                  unreachable
                end
                loop  ;; label = @7
                  local.get 7
                  i32.eqz
                  if  ;; label = @8
                    local.get 3
                    i32.eqz
                    br_if 7 (;@1;)
                    loop  ;; label = @9
                      block  ;; label = @10
                        local.get 4
                        i32.load8_u
                        local.tee 7
                        i32.extend8_s
                        local.tee 5
                        i32.const 0
                        i32.le_s
                        br_if 0 (;@10;)
                        block  ;; label = @11
                          local.get 3
                          i32.const 5
                          i32.lt_u
                          br_if 0 (;@11;)
                          local.get 4
                          i32.const 3
                          i32.and
                          br_if 0 (;@11;)
                          block  ;; label = @12
                            loop  ;; label = @13
                              local.get 4
                              i32.load
                              local.tee 5
                              i32.const 16843009
                              i32.sub
                              local.get 5
                              i32.or
                              i32.const -2139062144
                              i32.and
                              br_if 1 (;@12;)
                              local.get 0
                              local.get 5
                              i32.const 255
                              i32.and
                              i32.store
                              local.get 0
                              local.get 4
                              i32.load8_u offset=1
                              i32.store offset=4
                              local.get 0
                              local.get 4
                              i32.load8_u offset=2
                              i32.store offset=8
                              local.get 0
                              local.get 4
                              i32.load8_u offset=3
                              i32.store offset=12
                              local.get 0
                              i32.const 16
                              i32.add
                              local.set 0
                              local.get 4
                              i32.const 4
                              i32.add
                              local.set 4
                              local.get 3
                              i32.const 4
                              i32.sub
                              local.tee 3
                              i32.const 4
                              i32.gt_u
                              br_if 0 (;@13;)
                            end
                            local.get 4
                            i32.load8_u
                            local.set 5
                          end
                          local.get 5
                          i32.const 255
                          i32.and
                          local.set 7
                          local.get 5
                          i32.extend8_s
                          i32.const 0
                          i32.le_s
                          br_if 1 (;@10;)
                        end
                        local.get 0
                        local.get 7
                        i32.store
                        local.get 0
                        i32.const 4
                        i32.add
                        local.set 0
                        local.get 4
                        i32.const 1
                        i32.add
                        local.set 4
                        local.get 3
                        i32.const 1
                        i32.sub
                        local.tee 3
                        br_if 1 (;@9;)
                        br 9 (;@1;)
                      end
                    end
                    local.get 7
                    i32.const 194
                    i32.sub
                    local.tee 6
                    i32.const 50
                    i32.gt_u
                    br_if 3 (;@5;)
                    local.get 4
                    i32.const 1
                    i32.add
                    local.set 4
                    local.get 6
                    i32.const 2
                    i32.shl
                    i32.load offset=907088
                    local.set 5
                    i32.const 1
                    local.set 7
                    br 1 (;@7;)
                  end
                  local.get 4
                  i32.load8_u
                  local.tee 8
                  i32.const 3
                  i32.shr_u
                  local.tee 6
                  i32.const 16
                  i32.sub
                  local.get 6
                  local.get 5
                  i32.const 26
                  i32.shr_s
                  i32.add
                  i32.or
                  i32.const 7
                  i32.gt_u
                  br_if 1 (;@6;)
                  block  ;; label = @8
                    block  ;; label = @9
                      block (result i32)  ;; label = @10
                        local.get 4
                        i32.const 1
                        i32.add
                        local.tee 6
                        local.get 8
                        i32.const 128
                        i32.sub
                        local.get 5
                        i32.const 6
                        i32.shl
                        i32.or
                        local.tee 7
                        i32.const 0
                        i32.ge_s
                        br_if 0 (;@10;)
                        drop
                        local.get 6
                        i32.load8_u
                        i32.const 128
                        i32.sub
                        local.tee 6
                        i32.const 63
                        i32.gt_u
                        br_if 1 (;@9;)
                        local.get 6
                        local.get 7
                        i32.const 6
                        i32.shl
                        local.tee 8
                        i32.or
                        local.set 7
                        local.get 4
                        i32.const 2
                        i32.add
                        local.tee 6
                        local.get 8
                        i32.const 0
                        i32.ge_s
                        br_if 0 (;@10;)
                        drop
                        local.get 6
                        i32.load8_u
                        i32.const 128
                        i32.sub
                        local.tee 6
                        i32.const 63
                        i32.gt_u
                        br_if 1 (;@9;)
                        local.get 6
                        local.get 7
                        i32.const 6
                        i32.shl
                        i32.or
                        local.set 7
                        local.get 4
                        i32.const 3
                        i32.add
                      end
                      local.set 4
                      local.get 0
                      local.get 7
                      i32.store
                      local.get 3
                      i32.const 1
                      i32.sub
                      local.set 3
                      local.get 0
                      i32.const 4
                      i32.add
                      local.set 0
                      br 1 (;@8;)
                    end
                    i32.const 1870720
                    i32.const 25
                    i32.store
                    local.get 4
                    i32.const 1
                    i32.sub
                    local.set 4
                    br 5 (;@3;)
                  end
                  i32.const 0
                  local.set 7
                  br 0 (;@7;)
                end
                unreachable
              end
              local.get 4
              i32.const 1
              i32.sub
              local.set 4
              local.get 5
              br_if 1 (;@4;)
              local.get 4
              i32.load8_u
              local.set 5
            end
            local.get 5
            i32.const 255
            i32.and
            br_if 0 (;@4;)
            local.get 0
            if  ;; label = @5
              local.get 0
              i32.const 0
              i32.store
              local.get 1
              i32.const 0
              i32.store
            end
            local.get 2
            local.get 3
            i32.sub
            return
          end
          i32.const 1870720
          i32.const 25
          i32.store
          local.get 0
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 1
        local.get 4
        i32.store
      end
      i32.const -1
      return
    end
    local.get 1
    local.get 4
    i32.store
    local.get 2)
  ;; Function 5941
  (func $fn_5941 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 7
    global.set 0
    local.get 1
    if  ;; label = @1
      block (result i32)  ;; label = @2
        loop  ;; label = @3
          block  ;; label = @4
            block (result i32)  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    i32.load8_u
                    local.tee 5
                    i32.const 37
                    i32.ne
                    if  ;; label = @9
                      local.get 5
                      br_if 1 (;@8;)
                      local.get 9
                      br 7 (;@2;)
                    end
                    i32.const 0
                    local.set 4
                    i32.const 1
                    local.set 8
                    block  ;; label = @9
                      local.get 2
                      i32.load8_u offset=1
                      local.tee 6
                      i32.const 45
                      i32.sub
                      br_table 2 (;@7;) 3 (;@6;) 3 (;@6;) 2 (;@7;) 0 (;@9;)
                    end
                    local.get 6
                    i32.const 95
                    i32.eq
                    br_if 1 (;@7;)
                    local.get 6
                    br_if 2 (;@6;)
                  end
                  local.get 0
                  local.get 9
                  i32.add
                  local.get 5
                  i32.store8
                  local.get 9
                  i32.const 1
                  i32.add
                  br 2 (;@5;)
                end
                local.get 6
                local.set 4
                local.get 2
                i32.load8_u offset=2
                local.set 6
                i32.const 2
                local.set 8
              end
              i32.const 0
              local.set 13
              block  ;; label = @6
                block (result i32)  ;; label = @7
                  local.get 2
                  local.get 8
                  i32.add
                  local.get 6
                  local.tee 17
                  i32.const 43
                  i32.eq
                  i32.add
                  local.tee 2
                  i32.load8_s
                  i32.const 48
                  i32.sub
                  i32.const 9
                  i32.le_u
                  if  ;; label = @8
                    local.get 2
                    local.get 7
                    i32.const 12
                    i32.add
                    call $fn_2144
                    local.set 8
                    local.get 7
                    i32.load offset=12
                    br 1 (;@7;)
                  end
                  local.get 7
                  local.get 2
                  i32.store offset=12
                  i32.const 0
                  local.set 8
                  local.get 2
                end
                local.tee 14
                i32.load8_u
                local.tee 5
                i32.const 67
                i32.sub
                local.tee 6
                i32.const 22
                i32.gt_u
                br_if 0 (;@6;)
                i32.const 1
                local.get 6
                i32.shl
                i32.const 4194329
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                local.get 8
                local.tee 13
                br_if 0 (;@6;)
                local.get 2
                local.get 14
                i32.ne
                local.set 13
              end
              block (result i32)  ;; label = @6
                local.get 5
                i32.const 79
                i32.ne
                if  ;; label = @7
                  local.get 14
                  local.get 5
                  i32.const 69
                  i32.ne
                  br_if 1 (;@6;)
                  drop
                end
                local.get 14
                i32.load8_u offset=1
                local.set 5
                local.get 14
                i32.const 1
                i32.add
              end
              local.set 2
              local.get 7
              i32.const 16
              i32.add
              local.set 6
              local.get 4
              local.set 8
              i32.const 0
              local.set 4
              global.get 0
              i32.const 80
              i32.sub
              local.tee 10
              global.set 0
              i32.const 25575
              local.set 12
              i32.const 48
              local.set 15
              i32.const 131112
              local.set 11
              block  ;; label = @6
                local.get 7
                block (result i32)  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block (result i32)  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                block  ;; label = @23
                                                  block  ;; label = @24
                                                    block (result i64)  ;; label = @25
                                                      block  ;; label = @26
                                                        block  ;; label = @27
                                                          block  ;; label = @28
                                                            block  ;; label = @29
                                                              block  ;; label = @30
                                                                block  ;; label = @31
                                                                  block  ;; label = @32
                                                                    block  ;; label = @33
                                                                      block  ;; label = @34
                                                                        block  ;; label = @35
                                                                          block  ;; label = @36
                                                                            block  ;; label = @37
                                                                              block  ;; label = @38
                                                                                block  ;; label = @39
                                                                                  block  ;; label = @40
                                                                                    block  ;; label = @41
                                                                                      block  ;; label = @42
                                                                                        block  ;; label = @43
                                                                                          block  ;; label = @44
                                                                                            block  ;; label = @45
                                                                                              block  ;; label = @46
                                                                                                block  ;; label = @47
                                                                                                  block  ;; label = @48
                                                                                                    block  ;; label = @49
                                                                                                      block  ;; label = @50
                                                                                                        block  ;; label = @51
                                                                                                          local.get 5
                                                                                                          i32.extend8_s
                                                                                                          local.tee 5
                                                                                                          i32.const 37
                                                                                                          i32.sub
                                                                                                          br_table 33 (;@18;) 45 (;@6;) 45 (;@6;) 45 (;@6;) 45 (;@6;) 45 (;@6;) 45 (;@6;) 45 (;@6;) 45 (;@6;) 45 (;@6;) 45 (;@6;) 45 (;@6;) 45 (;@6;) 45 (;@6;) 45 (;@6;) 45 (;@6;) 45 (;@6;) 45 (;@6;) 45 (;@6;) 45 (;@6;) 45 (;@6;) 45 (;@6;) 45 (;@6;) 45 (;@6;) 45 (;@6;) 45 (;@6;) 45 (;@6;) 45 (;@6;) 1 (;@50;) 3 (;@48;) 4 (;@47;) 39 (;@12;) 45 (;@6;) 7 (;@44;) 8 (;@43;) 9 (;@42;) 10 (;@41;) 45 (;@6;) 45 (;@6;) 45 (;@6;) 13 (;@38;) 45 (;@6;) 45 (;@6;) 45 (;@6;) 45 (;@6;) 16 (;@35;) 18 (;@33;) 20 (;@31;) 22 (;@29;) 24 (;@27;) 23 (;@28;) 28 (;@23;) 30 (;@21;) 32 (;@19;) 45 (;@6;) 45 (;@6;) 45 (;@6;) 45 (;@6;) 45 (;@6;) 45 (;@6;) 0 (;@51;) 2 (;@49;) 38 (;@13;) 6 (;@45;) 5 (;@46;) 45 (;@6;) 8 (;@43;) 2 (;@49;) 45 (;@6;) 11 (;@40;) 45 (;@6;) 45 (;@6;) 12 (;@39;) 14 (;@37;) 45 (;@6;) 15 (;@36;) 45 (;@6;) 37 (;@14;) 17 (;@34;) 19 (;@32;) 21 (;@30;) 45 (;@6;) 25 (;@26;) 27 (;@24;) 29 (;@22;) 31 (;@20;) 45 (;@6;)
                                                                                                        end
                                                                                                        local.get 3
                                                                                                        i32.load offset=24
                                                                                                        local.tee 4
                                                                                                        i32.const 6
                                                                                                        i32.le_u
                                                                                                        br_if 34 (;@16;)
                                                                                                        br 42 (;@8;)
                                                                                                      end
                                                                                                      local.get 3
                                                                                                      i32.load offset=24
                                                                                                      local.tee 4
                                                                                                      i32.const 6
                                                                                                      i32.gt_u
                                                                                                      br_if 41 (;@8;)
                                                                                                      local.get 4
                                                                                                      i32.const 131079
                                                                                                      i32.add
                                                                                                      br 34 (;@15;)
                                                                                                    end
                                                                                                    local.get 3
                                                                                                    i32.load offset=16
                                                                                                    local.tee 4
                                                                                                    i32.const 11
                                                                                                    i32.gt_u
                                                                                                    br_if 40 (;@8;)
                                                                                                    local.get 4
                                                                                                    i32.const 131086
                                                                                                    i32.add
                                                                                                    br 33 (;@15;)
                                                                                                  end
                                                                                                  local.get 3
                                                                                                  i32.load offset=16
                                                                                                  local.tee 4
                                                                                                  i32.const 11
                                                                                                  i32.gt_u
                                                                                                  br_if 39 (;@8;)
                                                                                                  local.get 4
                                                                                                  i32.const 131098
                                                                                                  i32.add
                                                                                                  br 32 (;@15;)
                                                                                                end
                                                                                                local.get 3
                                                                                                i64.load32_s offset=20
                                                                                                i64.const 1900
                                                                                                i64.add
                                                                                                i64.const 100
                                                                                                i64.div_s
                                                                                                local.set 19
                                                                                                br 35 (;@11;)
                                                                                              end
                                                                                              i32.const 95
                                                                                              local.set 15
                                                                                            end
                                                                                            local.get 3
                                                                                            i64.load32_s offset=12
                                                                                            local.set 19
                                                                                            br 33 (;@11;)
                                                                                          end
                                                                                          i32.const 67629
                                                                                          local.set 12
                                                                                          br 31 (;@12;)
                                                                                        end
                                                                                        local.get 3
                                                                                        i64.load32_s offset=20
                                                                                        local.tee 20
                                                                                        i64.const 1900
                                                                                        i64.add
                                                                                        local.set 19
                                                                                        block  ;; label = @43
                                                                                          local.get 3
                                                                                          i32.load offset=28
                                                                                          local.tee 4
                                                                                          i32.const 2
                                                                                          i32.le_s
                                                                                          if  ;; label = @44
                                                                                            local.get 19
                                                                                            local.get 20
                                                                                            i64.const 1899
                                                                                            i64.add
                                                                                            local.get 3
                                                                                            call $fn_3629
                                                                                            i32.const 1
                                                                                            i32.eq
                                                                                            select
                                                                                            local.set 19
                                                                                            br 1 (;@43;)
                                                                                          end
                                                                                          local.get 4
                                                                                          i32.const 361
                                                                                          i32.lt_u
                                                                                          br_if 0 (;@43;)
                                                                                          local.get 20
                                                                                          i64.const 1901
                                                                                          i64.add
                                                                                          local.get 19
                                                                                          local.get 3
                                                                                          call $fn_3629
                                                                                          i32.const 1
                                                                                          i32.eq
                                                                                          select
                                                                                          local.set 19
                                                                                        end
                                                                                        local.get 5
                                                                                        i32.const 103
                                                                                        i32.eq
                                                                                        br_if 25 (;@17;)
                                                                                        br 32 (;@10;)
                                                                                      end
                                                                                      local.get 3
                                                                                      i64.load32_s offset=8
                                                                                      local.set 19
                                                                                      br 30 (;@11;)
                                                                                    end
                                                                                    i32.const 2
                                                                                    local.set 4
                                                                                    local.get 3
                                                                                    i32.load offset=8
                                                                                    local.tee 5
                                                                                    i32.eqz
                                                                                    if  ;; label = @41
                                                                                      i64.const 12
                                                                                      local.set 19
                                                                                      br 32 (;@9;)
                                                                                    end
                                                                                    local.get 5
                                                                                    i64.extend_i32_s
                                                                                    local.tee 19
                                                                                    i64.const 12
                                                                                    i64.sub
                                                                                    local.get 19
                                                                                    local.get 5
                                                                                    i32.const 12
                                                                                    i32.gt_s
                                                                                    select
                                                                                    local.set 19
                                                                                    br 31 (;@9;)
                                                                                  end
                                                                                  local.get 3
                                                                                  i32.load offset=28
                                                                                  i32.const 1
                                                                                  i32.add
                                                                                  i64.extend_i32_s
                                                                                  local.set 19
                                                                                  i32.const 3
                                                                                  local.set 4
                                                                                  br 30 (;@9;)
                                                                                end
                                                                                local.get 3
                                                                                i32.load offset=16
                                                                                i32.const 1
                                                                                i32.add
                                                                                i64.extend_i32_s
                                                                                local.set 19
                                                                                br 27 (;@11;)
                                                                              end
                                                                              local.get 3
                                                                              i64.load32_s offset=4
                                                                              local.set 19
                                                                              br 26 (;@11;)
                                                                            end
                                                                            local.get 7
                                                                            i32.const 1
                                                                            i32.store offset=124
                                                                            i32.const 126299
                                                                            local.set 4
                                                                            br 30 (;@6;)
                                                                          end
                                                                          i32.const 131111
                                                                          i32.const 131110
                                                                          local.get 3
                                                                          i32.load offset=8
                                                                          i32.const 11
                                                                          i32.gt_s
                                                                          select
                                                                          br 20 (;@15;)
                                                                        end
                                                                        i32.const 76102
                                                                        local.set 12
                                                                        br 22 (;@12;)
                                                                      end
                                                                      i32.const 0
                                                                      local.set 16
                                                                      global.get 0
                                                                      i32.const 16
                                                                      i32.sub
                                                                      local.tee 12
                                                                      global.set 0
                                                                      local.get 3
                                                                      i64.load32_s offset=20
                                                                      local.set 19
                                                                      block (result i64)  ;; label = @34
                                                                        local.get 3
                                                                        i32.load offset=16
                                                                        local.tee 5
                                                                        i32.const 12
                                                                        i32.ge_u
                                                                        if  ;; label = @35
                                                                          local.get 5
                                                                          i32.const 12
                                                                          i32.div_s
                                                                          local.tee 11
                                                                          i32.const -12
                                                                          i32.mul
                                                                          local.get 5
                                                                          i32.add
                                                                          local.tee 4
                                                                          i32.const 12
                                                                          i32.add
                                                                          local.get 4
                                                                          local.get 4
                                                                          i32.const 0
                                                                          i32.lt_s
                                                                          select
                                                                          local.set 5
                                                                          local.get 11
                                                                          local.get 4
                                                                          i32.const 31
                                                                          i32.shr_s
                                                                          i32.add
                                                                          i64.extend_i32_s
                                                                          local.get 19
                                                                          i64.add
                                                                          local.set 19
                                                                        end
                                                                        local.get 19
                                                                        i64.const 2
                                                                        i64.sub
                                                                        i64.const 136
                                                                        i64.le_u
                                                                        if  ;; label = @35
                                                                          local.get 12
                                                                          local.get 19
                                                                          i32.wrap_i64
                                                                          local.tee 4
                                                                          i32.const 3
                                                                          i32.and
                                                                          i32.eqz
                                                                          local.tee 11
                                                                          i32.store offset=12
                                                                          local.get 4
                                                                          i32.const 31536000
                                                                          i32.mul
                                                                          local.get 4
                                                                          i32.const 68
                                                                          i32.sub
                                                                          i32.const 2
                                                                          i32.shr_u
                                                                          local.get 11
                                                                          i32.sub
                                                                          i32.const 86400
                                                                          i32.mul
                                                                          i32.add
                                                                          i32.const 2087447296
                                                                          i32.add
                                                                          i64.extend_i32_s
                                                                          br 1 (;@34;)
                                                                        end
                                                                        local.get 19
                                                                        i64.const 100
                                                                        i64.sub
                                                                        local.tee 19
                                                                        i64.const 400
                                                                        i64.div_s
                                                                        local.tee 21
                                                                        i64.const -400
                                                                        i64.mul
                                                                        local.get 19
                                                                        i64.add
                                                                        local.tee 20
                                                                        i64.const 63
                                                                        i64.shr_s
                                                                        i32.wrap_i64
                                                                        local.get 21
                                                                        i32.wrap_i64
                                                                        i32.add
                                                                        local.set 18
                                                                        local.get 12
                                                                        block (result i32)  ;; label = @35
                                                                          local.get 20
                                                                          i32.wrap_i64
                                                                          local.tee 4
                                                                          i32.const 400
                                                                          i32.add
                                                                          local.get 4
                                                                          local.get 20
                                                                          i64.const 0
                                                                          i64.lt_s
                                                                          select
                                                                          local.tee 4
                                                                          i32.eqz
                                                                          if  ;; label = @36
                                                                            i32.const 0
                                                                            local.set 11
                                                                            i32.const 1
                                                                            br 1 (;@35;)
                                                                          end
                                                                          i32.const 0
                                                                          block (result i32)  ;; label = @36
                                                                            local.get 4
                                                                            i32.const 200
                                                                            i32.ge_s
                                                                            if  ;; label = @37
                                                                              local.get 4
                                                                              i32.const 300
                                                                              i32.ge_u
                                                                              if  ;; label = @38
                                                                                i32.const 3
                                                                                local.set 11
                                                                                local.get 4
                                                                                i32.const 300
                                                                                i32.sub
                                                                                br 2 (;@36;)
                                                                              end
                                                                              i32.const 2
                                                                              local.set 11
                                                                              local.get 4
                                                                              i32.const 200
                                                                              i32.sub
                                                                              br 1 (;@36;)
                                                                            end
                                                                            local.get 4
                                                                            i32.const 100
                                                                            i32.sub
                                                                            local.get 4
                                                                            local.get 4
                                                                            i32.const 99
                                                                            i32.gt_s
                                                                            local.tee 11
                                                                            select
                                                                          end
                                                                          local.tee 4
                                                                          i32.eqz
                                                                          br_if 0 (;@35;)
                                                                          drop
                                                                          local.get 4
                                                                          i32.const 2
                                                                          i32.shr_u
                                                                          local.set 16
                                                                          local.get 4
                                                                          i32.const 3
                                                                          i32.and
                                                                          i32.eqz
                                                                        end
                                                                        local.tee 4
                                                                        i32.store offset=12
                                                                        local.get 19
                                                                        i64.const 31536000
                                                                        i64.mul
                                                                        local.get 16
                                                                        local.get 11
                                                                        i32.const 24
                                                                        i32.mul
                                                                        local.get 18
                                                                        i32.const 97
                                                                        i32.mul
                                                                        i32.add
                                                                        i32.add
                                                                        local.get 4
                                                                        i32.sub
                                                                        i64.extend_i32_s
                                                                        i64.const 86400
                                                                        i64.mul
                                                                        i64.add
                                                                        i64.const 946771200
                                                                        i64.add
                                                                      end
                                                                      local.set 19
                                                                      local.get 5
                                                                      i32.const 2
                                                                      i32.shl
                                                                      i32.const 907296
                                                                      i32.add
                                                                      i32.load
                                                                      local.tee 4
                                                                      i32.const 86400
                                                                      i32.add
                                                                      local.get 4
                                                                      local.get 12
                                                                      i32.load offset=12
                                                                      select
                                                                      local.get 4
                                                                      local.get 5
                                                                      i32.const 1
                                                                      i32.gt_s
                                                                      select
                                                                      local.set 4
                                                                      local.get 3
                                                                      i32.load offset=12
                                                                      local.set 5
                                                                      local.get 3
                                                                      i64.load32_s offset=8
                                                                      local.set 20
                                                                      local.get 3
                                                                      i64.load32_s offset=4
                                                                      local.set 21
                                                                      local.get 3
                                                                      i64.load32_s
                                                                      local.get 12
                                                                      i32.const 16
                                                                      i32.add
                                                                      global.set 0
                                                                      local.get 19
                                                                      local.get 4
                                                                      i64.extend_i32_s
                                                                      i64.add
                                                                      local.get 5
                                                                      i32.const 1
                                                                      i32.sub
                                                                      i64.extend_i32_s
                                                                      i64.const 86400
                                                                      i64.mul
                                                                      i64.add
                                                                      local.get 20
                                                                      i64.const 3600
                                                                      i64.mul
                                                                      i64.add
                                                                      local.get 21
                                                                      i64.const 60
                                                                      i64.mul
                                                                      i64.add
                                                                      i64.add
                                                                      local.get 3
                                                                      i64.load32_s offset=36
                                                                      i64.sub
                                                                      br 8 (;@25;)
                                                                    end
                                                                    local.get 3
                                                                    i64.load32_s
                                                                    local.set 19
                                                                    br 21 (;@11;)
                                                                  end
                                                                  local.get 7
                                                                  i32.const 1
                                                                  i32.store offset=124
                                                                  i32.const 126302
                                                                  local.set 4
                                                                  br 25 (;@6;)
                                                                end
                                                                i32.const 72622
                                                                local.set 12
                                                                br 18 (;@12;)
                                                              end
                                                              local.get 3
                                                              i32.load offset=24
                                                              local.tee 4
                                                              i32.const 7
                                                              local.get 4
                                                              select
                                                              i64.extend_i32_s
                                                              br 4 (;@25;)
                                                            end
                                                            local.get 3
                                                            i32.load offset=28
                                                            local.get 3
                                                            i32.load offset=24
                                                            i32.sub
                                                            i32.const 7
                                                            i32.add
                                                            i32.const 7
                                                            i32.div_u
                                                            i64.extend_i32_u
                                                            local.set 19
                                                            br 17 (;@11;)
                                                          end
                                                          local.get 3
                                                          i32.load offset=28
                                                          local.get 3
                                                          i32.load offset=24
                                                          i32.const 6
                                                          i32.add
                                                          i32.const 7
                                                          i32.rem_u
                                                          i32.sub
                                                          i32.const 7
                                                          i32.add
                                                          i32.const 7
                                                          i32.div_u
                                                          i64.extend_i32_u
                                                          local.set 19
                                                          br 16 (;@11;)
                                                        end
                                                        local.get 3
                                                        call $fn_3629
                                                        i64.extend_i32_u
                                                        local.set 19
                                                        br 15 (;@11;)
                                                      end
                                                      local.get 3
                                                      i64.load32_s offset=24
                                                    end
                                                    local.set 19
                                                    i32.const 1
                                                    local.set 4
                                                    br 15 (;@9;)
                                                  end
                                                  i32.const 131113
                                                  local.set 11
                                                  br 10 (;@13;)
                                                end
                                                i32.const 131114
                                                local.set 11
                                                br 9 (;@13;)
                                              end
                                              local.get 3
                                              i64.load32_s offset=20
                                              i64.const 1900
                                              i64.add
                                              i64.const 100
                                              i64.rem_s
                                              local.tee 19
                                              local.get 19
                                              i64.const 63
                                              i64.shr_s
                                              local.tee 19
                                              i64.xor
                                              local.get 19
                                              i64.sub
                                              local.set 19
                                              br 10 (;@11;)
                                            end
                                            local.get 3
                                            i64.load32_s offset=20
                                            local.tee 20
                                            i64.const 1900
                                            i64.add
                                            local.set 19
                                            local.get 20
                                            i64.const 8100
                                            i64.lt_s
                                            br_if 10 (;@10;)
                                            local.get 10
                                            local.get 19
                                            i64.store offset=48
                                            local.get 7
                                            local.get 6
                                            i32.const 100
                                            i32.const 64297
                                            local.get 10
                                            i32.const 48
                                            i32.add
                                            call $via_path_to_svg_796
                                            i32.store offset=124
                                            local.get 6
                                            local.set 4
                                            br 14 (;@6;)
                                          end
                                          local.get 3
                                          i32.load offset=32
                                          i32.const 0
                                          i32.lt_s
                                          if  ;; label = @20
                                            local.get 7
                                            i32.const 0
                                            i32.store offset=124
                                            i32.const 126303
                                            local.set 4
                                            br 14 (;@6;)
                                          end
                                          local.get 10
                                          local.get 3
                                          i32.load offset=36
                                          local.tee 4
                                          i32.const 3600
                                          i32.div_s
                                          local.tee 5
                                          i32.const 100
                                          i32.mul
                                          local.get 5
                                          i32.const 61936
                                          i32.mul
                                          local.get 4
                                          i32.add
                                          i32.extend16_s
                                          i32.const 60
                                          i32.div_s
                                          i32.extend16_s
                                          i32.add
                                          i32.store offset=64
                                          local.get 7
                                          local.get 6
                                          i32.const 100
                                          i32.const 64343
                                          local.get 10
                                          i32.const -64
                                          i32.sub
                                          call $via_path_to_svg_796
                                          i32.store offset=124
                                          local.get 6
                                          local.set 4
                                          br 13 (;@6;)
                                        end
                                        local.get 3
                                        i32.load offset=32
                                        i32.const 0
                                        i32.lt_s
                                        if  ;; label = @19
                                          local.get 7
                                          i32.const 0
                                          i32.store offset=124
                                          i32.const 126303
                                          local.set 4
                                          br 13 (;@6;)
                                        end
                                        local.get 3
                                        i32.load offset=40
                                        call $fn_6021
                                        br 11 (;@7;)
                                      end
                                      local.get 7
                                      i32.const 1
                                      i32.store offset=124
                                      i32.const 113993
                                      local.set 4
                                      br 11 (;@6;)
                                    end
                                    local.get 19
                                    i64.const 100
                                    i64.rem_s
                                    local.set 19
                                    br 5 (;@11;)
                                  end
                                  local.get 4
                                  i32.const 131072
                                  i32.or
                                end
                                call $fn_5906
                                br 7 (;@7;)
                              end
                              i32.const 131115
                              local.set 11
                            end
                            local.get 11
                            call $fn_5906
                            local.set 12
                          end
                          local.get 7
                          local.get 6
                          i32.const 100
                          local.get 12
                          local.get 3
                          call $fn_5941
                          local.tee 4
                          i32.store offset=124
                          local.get 6
                          i32.const 0
                          local.get 4
                          select
                          local.set 4
                          br 5 (;@6;)
                        end
                        i32.const 2
                        local.set 4
                        br 1 (;@9;)
                      end
                      i32.const 4
                      local.set 4
                    end
                    block  ;; label = @9
                      local.get 8
                      local.get 15
                      local.get 8
                      select
                      local.tee 5
                      i32.const 95
                      i32.ne
                      if  ;; label = @10
                        local.get 5
                        i32.const 45
                        i32.ne
                        br_if 1 (;@9;)
                        local.get 10
                        local.get 19
                        i64.store offset=16
                        local.get 7
                        local.get 6
                        i32.const 100
                        i32.const 64298
                        local.get 10
                        i32.const 16
                        i32.add
                        call $via_path_to_svg_796
                        i32.store offset=124
                        local.get 6
                        local.set 4
                        br 4 (;@6;)
                      end
                      local.get 10
                      local.get 19
                      i64.store offset=40
                      local.get 10
                      local.get 4
                      i32.store offset=32
                      local.get 7
                      local.get 6
                      i32.const 100
                      i32.const 64291
                      local.get 10
                      i32.const 32
                      i32.add
                      call $via_path_to_svg_796
                      i32.store offset=124
                      local.get 6
                      local.set 4
                      br 3 (;@6;)
                    end
                    local.get 10
                    local.get 19
                    i64.store offset=8
                    local.get 10
                    local.get 4
                    i32.store
                    local.get 7
                    local.get 6
                    i32.const 100
                    i32.const 64284
                    local.get 10
                    call $via_path_to_svg_796
                    i32.store offset=124
                    local.get 6
                    local.set 4
                    br 2 (;@6;)
                  end
                  i32.const 108463
                end
                local.tee 4
                call $fn_218
                i32.store offset=124
              end
              local.get 10
              i32.const 80
              i32.add
              global.set 0
              local.get 4
              i32.eqz
              br_if 1 (;@4;)
              block  ;; label = @6
                local.get 13
                i32.eqz
                if  ;; label = @7
                  local.get 7
                  i32.load offset=124
                  local.set 8
                  br 1 (;@6;)
                end
                block (result i32)  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 4
                      i32.load8_u
                      local.tee 5
                      i32.const 43
                      i32.sub
                      br_table 1 (;@8;) 0 (;@9;) 1 (;@8;) 0 (;@9;)
                    end
                    local.get 7
                    i32.load offset=124
                    br 1 (;@7;)
                  end
                  local.get 4
                  i32.load8_u offset=1
                  local.set 5
                  local.get 4
                  i32.const 1
                  i32.add
                  local.set 4
                  local.get 7
                  i32.load offset=124
                  i32.const 1
                  i32.sub
                end
                local.set 8
                block  ;; label = @7
                  local.get 5
                  i32.const 255
                  i32.and
                  i32.const 48
                  i32.ne
                  br_if 0 (;@7;)
                  loop  ;; label = @8
                    local.get 4
                    i32.load8_s offset=1
                    local.tee 6
                    i32.const 48
                    i32.sub
                    i32.const 9
                    i32.gt_u
                    br_if 1 (;@7;)
                    local.get 4
                    i32.const 1
                    i32.add
                    local.set 4
                    local.get 8
                    i32.const 1
                    i32.sub
                    local.set 8
                    local.get 6
                    i32.const 48
                    i32.eq
                    br_if 0 (;@8;)
                  end
                end
                local.get 7
                local.get 8
                i32.store offset=124
                i32.const 0
                local.set 5
                loop  ;; label = @7
                  local.get 5
                  local.tee 6
                  i32.const 1
                  i32.add
                  local.set 5
                  local.get 4
                  local.get 6
                  i32.add
                  i32.load8_s
                  i32.const 48
                  i32.sub
                  i32.const 10
                  i32.lt_u
                  br_if 0 (;@7;)
                end
                local.get 13
                local.get 8
                local.get 8
                local.get 13
                i32.lt_u
                select
                local.set 5
                block  ;; label = @7
                  local.get 0
                  local.get 9
                  i32.add
                  local.get 3
                  i32.load offset=20
                  i32.const -1900
                  i32.lt_s
                  if (result i32)  ;; label = @8
                    i32.const 45
                  else
                    local.get 17
                    i32.const 43
                    i32.ne
                    br_if 1 (;@7;)
                    local.get 5
                    local.get 8
                    i32.sub
                    local.get 6
                    i32.add
                    i32.const 3
                    i32.const 5
                    local.get 14
                    i32.load8_u
                    i32.const 67
                    i32.eq
                    select
                    i32.lt_u
                    br_if 1 (;@7;)
                    i32.const 43
                  end
                  i32.store8
                  local.get 5
                  i32.const 1
                  i32.sub
                  local.set 5
                  local.get 9
                  i32.const 1
                  i32.add
                  local.set 9
                end
                local.get 5
                local.get 8
                i32.le_u
                br_if 0 (;@6;)
                local.get 1
                local.get 9
                i32.le_u
                br_if 0 (;@6;)
                loop  ;; label = @7
                  local.get 0
                  local.get 9
                  i32.add
                  i32.const 48
                  i32.store8
                  local.get 9
                  i32.const 1
                  i32.add
                  local.set 9
                  local.get 5
                  i32.const 1
                  i32.sub
                  local.tee 5
                  local.get 8
                  i32.le_u
                  br_if 1 (;@6;)
                  local.get 1
                  local.get 9
                  i32.gt_u
                  br_if 0 (;@7;)
                end
              end
              local.get 7
              local.get 8
              local.get 1
              local.get 9
              i32.sub
              local.tee 6
              local.get 6
              local.get 8
              i32.gt_u
              select
              local.tee 6
              i32.store offset=124
              local.get 0
              local.get 9
              i32.add
              local.get 4
              local.get 6
              call $fn_1063
              local.get 7
              i32.load offset=124
              local.get 9
              i32.add
            end
            local.set 9
            local.get 2
            i32.const 1
            i32.add
            local.set 2
            local.get 1
            local.get 9
            i32.gt_u
            br_if 1 (;@3;)
          end
        end
        local.get 1
        i32.const 1
        i32.sub
        local.get 9
        local.get 1
        local.get 9
        i32.eq
        select
        local.set 9
        i32.const 0
      end
      local.set 5
      local.get 0
      local.get 9
      i32.add
      i32.const 0
      i32.store8
    end
    local.get 7
    i32.const 128
    i32.add
    global.set 0
    local.get 5)
  ;; Function 5942
  (func $fn_5942 (type 9) (param i32 i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    i32.const 0
    i32.store8 offset=15
    local.get 5
    local.get 4
    i32.store8 offset=14
    local.get 5
    local.get 3
    i32.store8 offset=13
    local.get 5
    i32.const 37
    i32.store8 offset=12
    local.get 4
    if  ;; label = @1
      local.get 5
      local.get 3
      i32.store8 offset=14
      local.get 5
      local.get 4
      i32.store8 offset=13
    end
    local.get 1
    local.get 0
    local.get 1
    i32.load
    local.get 0
    i32.sub
    local.get 5
    i32.const 12
    i32.add
    local.get 2
    call $fn_5941
    local.get 0
    i32.add
    i32.store
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5943
  (func $fn_5943 (type 9) (param i32 i32 i32 i32 i32)
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    i32.const 4
    call $fn_1144
    local.set 1
    local.get 3
    i32.load8_u
    i32.const 4
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.const 2000
      i32.add
      local.get 1
      i32.const 1900
      i32.add
      local.get 1
      local.get 1
      i32.const 100
      i32.lt_u
      select
      local.get 1
      i32.const 69
      i32.lt_s
      select
      i32.const 1900
      i32.sub
      i32.store
    end)
  ;; Function 5944
  (func $fn_5944 (type 11) (param i32 i32 i32 i32 i32 i32)
    local.get 2
    local.get 3
    local.get 0
    i32.const 8
    i32.add
    local.get 0
    i32.load offset=8
    i32.load offset=4
    call_indirect (type 1)
    local.tee 0
    local.get 0
    i32.const 288
    i32.add
    local.get 5
    local.get 4
    i32.const 0
    call $fn_2697
    local.get 0
    i32.sub
    local.tee 0
    i32.const 287
    i32.le_s
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.const 12
      i32.div_s
      i32.const 12
      i32.rem_s
      i32.store
    end)
  ;; Function 5945
  (func $fn_5945 (type 11) (param i32 i32 i32 i32 i32 i32)
    local.get 2
    local.get 3
    local.get 0
    i32.const 8
    i32.add
    local.get 0
    i32.load offset=8
    i32.load
    call_indirect (type 1)
    local.tee 0
    local.get 0
    i32.const 168
    i32.add
    local.get 5
    local.get 4
    i32.const 0
    call $fn_2697
    local.get 0
    i32.sub
    local.tee 0
    i32.const 167
    i32.le_s
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.const 12
      i32.div_s
      i32.const 7
      i32.rem_s
      i32.store
    end)
  ;; Function 5946
  (func $fn_5946 (type 9) (param i32 i32 i32 i32 i32)
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    i32.const 4
    call $fn_1145
    local.set 1
    local.get 3
    i32.load8_u
    i32.const 4
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.const 2000
      i32.add
      local.get 1
      i32.const 1900
      i32.add
      local.get 1
      local.get 1
      i32.const 100
      i32.lt_u
      select
      local.get 1
      i32.const 69
      i32.lt_s
      select
      i32.const 1900
      i32.sub
      i32.store
    end)
  ;; Function 5947
  (func $fn_5947 (type 11) (param i32 i32 i32 i32 i32 i32)
    local.get 2
    local.get 3
    local.get 0
    i32.const 8
    i32.add
    local.get 0
    i32.load offset=8
    i32.load offset=4
    call_indirect (type 1)
    local.tee 0
    local.get 0
    i32.const 288
    i32.add
    local.get 5
    local.get 4
    i32.const 0
    call $fn_2698
    local.get 0
    i32.sub
    local.tee 0
    i32.const 287
    i32.le_s
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.const 12
      i32.div_s
      i32.const 12
      i32.rem_s
      i32.store
    end)
  ;; Function 5948
  (func $fn_5948 (type 11) (param i32 i32 i32 i32 i32 i32)
    local.get 2
    local.get 3
    local.get 0
    i32.const 8
    i32.add
    local.get 0
    i32.load offset=8
    i32.load
    call_indirect (type 1)
    local.tee 0
    local.get 0
    i32.const 168
    i32.add
    local.get 5
    local.get 4
    i32.const 0
    call $fn_2698
    local.get 0
    i32.sub
    local.tee 0
    i32.const 167
    i32.le_s
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.const 12
      i32.div_s
      i32.const 7
      i32.rem_s
      i32.store
    end)
  ;; Function 5949
  (func $fn_5949 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 10
    global.set 0
    local.get 6
    i32.const 1872104
    call $fn_350
    local.set 9
    local.get 10
    i32.const 4
    i32.add
    local.get 6
    i32.const 1872176
    call $fn_350
    local.tee 12
    local.get 12
    i32.load
    i32.load offset=20
    call_indirect (type 2)
    local.get 5
    local.get 3
    i32.store
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.tee 8
        i32.load8_u
        local.tee 6
        i32.const 43
        i32.sub
        br_table 0 (;@2;) 1 (;@1;) 0 (;@2;) 1 (;@1;)
      end
      local.get 9
      local.get 6
      i32.extend8_s
      local.get 9
      i32.load
      i32.load offset=44
      call_indirect (type 3)
      local.set 6
      local.get 5
      local.get 5
      i32.load
      local.tee 7
      i32.const 4
      i32.add
      i32.store
      local.get 7
      local.get 6
      i32.store
      local.get 0
      i32.const 1
      i32.add
      local.set 8
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        local.get 8
        local.tee 6
        i32.sub
        i32.const 1
        i32.le_s
        br_if 0 (;@2;)
        local.get 6
        i32.load8_u
        i32.const 48
        i32.ne
        br_if 0 (;@2;)
        local.get 6
        i32.load8_u offset=1
        i32.const 32
        i32.or
        i32.const 120
        i32.ne
        br_if 0 (;@2;)
        local.get 9
        i32.const 48
        local.get 9
        i32.load
        i32.load offset=44
        call_indirect (type 3)
        local.set 7
        local.get 5
        local.get 5
        i32.load
        local.tee 8
        i32.const 4
        i32.add
        i32.store
        local.get 8
        local.get 7
        i32.store
        local.get 9
        local.get 6
        i32.load8_s offset=1
        local.get 9
        i32.load
        i32.load offset=44
        call_indirect (type 3)
        local.set 7
        local.get 5
        local.get 5
        i32.load
        local.tee 8
        i32.const 4
        i32.add
        i32.store
        local.get 8
        local.get 7
        i32.store
        local.get 6
        i32.const 2
        i32.add
        local.tee 8
        local.set 6
        loop  ;; label = @3
          local.get 2
          local.get 6
          i32.le_u
          br_if 2 (;@1;)
          local.get 6
          i32.load8_s
          local.set 7
          call $fn_478
          drop
          local.get 7
          i32.const 48
          i32.sub
          i32.const 10
          i32.lt_u
          local.get 7
          i32.const 32
          i32.or
          i32.const 97
          i32.sub
          i32.const 6
          i32.lt_u
          i32.or
          i32.eqz
          br_if 2 (;@1;)
          local.get 6
          i32.const 1
          i32.add
          local.set 6
          br 0 (;@3;)
        end
        unreachable
      end
      loop  ;; label = @2
        local.get 2
        local.get 6
        i32.le_u
        br_if 1 (;@1;)
        local.get 6
        i32.load8_s
        call $fn_478
        drop
        i32.const 48
        i32.sub
        i32.const 10
        i32.ge_u
        br_if 1 (;@1;)
        local.get 6
        i32.const 1
        i32.add
        local.set 6
        br 0 (;@2;)
      end
      unreachable
    end
    block  ;; label = @1
      local.get 10
      i32.load offset=8
      local.get 10
      i32.load8_s offset=15
      local.tee 7
      local.get 7
      i32.const 0
      i32.lt_s
      select
      i32.eqz
      if  ;; label = @2
        local.get 9
        local.get 8
        local.get 6
        local.get 5
        i32.load
        local.get 9
        i32.load
        i32.load offset=48
        call_indirect (type 8)
        drop
        local.get 5
        local.get 5
        i32.load
        local.get 6
        local.get 8
        i32.sub
        i32.const 2
        i32.shl
        i32.add
        i32.store
        br 1 (;@1;)
      end
      local.get 8
      local.get 6
      call $fn_1572
      local.get 12
      local.get 12
      i32.load
      i32.load offset=16
      call_indirect (type 1)
      local.set 15
      local.get 8
      local.set 7
      loop  ;; label = @2
        local.get 6
        local.get 7
        i32.le_u
        if  ;; label = @3
          local.get 3
          local.get 8
          local.get 0
          i32.sub
          i32.const 2
          i32.shl
          i32.add
          local.get 5
          i32.load
          call $fn_3631
        else
          block  ;; label = @4
            local.get 10
            i32.load offset=4
            local.get 10
            i32.const 4
            i32.add
            local.get 10
            i32.load8_s offset=15
            i32.const 0
            i32.lt_s
            select
            local.get 14
            i32.add
            i32.load8_s
            local.tee 13
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 11
            local.get 13
            i32.ne
            br_if 0 (;@4;)
            local.get 5
            local.get 5
            i32.load
            local.tee 11
            i32.const 4
            i32.add
            i32.store
            local.get 11
            local.get 15
            i32.store
            i32.const 0
            local.set 11
            local.get 14
            local.get 14
            local.get 10
            i32.load offset=8
            local.get 10
            i32.load8_s offset=15
            local.tee 13
            local.get 13
            i32.const 0
            i32.lt_s
            select
            i32.const 1
            i32.sub
            i32.lt_u
            i32.add
            local.set 14
          end
          local.get 9
          local.get 7
          i32.load8_s
          local.get 9
          i32.load
          i32.load offset=44
          call_indirect (type 3)
          local.set 13
          local.get 5
          local.get 5
          i32.load
          local.tee 16
          i32.const 4
          i32.add
          i32.store
          local.get 16
          local.get 13
          i32.store
          local.get 7
          i32.const 1
          i32.add
          local.set 7
          local.get 11
          i32.const 1
          i32.add
          local.set 11
          br 1 (;@2;)
        end
      end
    end
    block  ;; label = @1
      block  ;; label = @2
        loop  ;; label = @3
          local.get 2
          local.get 6
          i32.le_u
          br_if 1 (;@2;)
          local.get 6
          i32.const 1
          i32.add
          local.set 7
          local.get 6
          i32.load8_s
          local.tee 6
          i32.const 46
          i32.ne
          if  ;; label = @4
            local.get 9
            local.get 6
            local.get 9
            i32.load
            i32.load offset=44
            call_indirect (type 3)
            local.set 6
            local.get 5
            local.get 5
            i32.load
            local.tee 8
            i32.const 4
            i32.add
            i32.store
            local.get 8
            local.get 6
            i32.store
            local.get 7
            local.set 6
            br 1 (;@3;)
          end
        end
        local.get 12
        local.get 12
        i32.load
        i32.load offset=12
        call_indirect (type 1)
        local.set 6
        local.get 5
        local.get 5
        i32.load
        local.tee 8
        i32.const 4
        i32.add
        local.tee 11
        i32.store
        local.get 8
        local.get 6
        i32.store
        br 1 (;@1;)
      end
      local.get 5
      i32.load
      local.set 11
      local.get 6
      local.set 7
    end
    local.get 9
    local.get 7
    local.get 2
    local.get 11
    local.get 9
    i32.load
    i32.load offset=48
    call_indirect (type 8)
    drop
    local.get 5
    local.get 5
    i32.load
    local.get 2
    local.get 7
    i32.sub
    i32.const 2
    i32.shl
    i32.add
    local.tee 5
    i32.store
    local.get 4
    local.get 5
    local.get 3
    local.get 1
    local.get 0
    i32.sub
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    local.get 2
    i32.eq
    select
    i32.store
    local.get 10
    i32.const 4
    i32.add
    call $fn_296
    drop
    local.get 10
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5950
  (func $fn_5950 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 4
    global.set 0
    i32.const 8
    i32.const 16
    i32.const 10
    local.get 1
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
    local.get 4
    i32.const 131
    i32.add
    local.set 5
    block  ;; label = @1
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.const 512
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      if  ;; label = @2
        local.get 4
        i32.const 48
        i32.store8 offset=131
        local.get 4
        i32.const 132
        i32.add
        local.set 5
        br 1 (;@1;)
      end
      local.get 7
      i32.const 8
      i32.ne
      br_if 0 (;@1;)
      local.get 4
      i32.const 48
      i32.store8 offset=131
      local.get 4
      i32.const 88
      i32.const 120
      local.get 6
      i32.const 16384
      i32.and
      select
      i32.store8 offset=132
      local.get 4
      i32.const 133
      i32.add
      local.set 5
    end
    local.get 4
    i32.const 120
    i32.add
    local.get 5
    local.get 4
    i32.const 144
    i32.add
    local.get 3
    local.get 9
    call $fn_2695
    local.get 4
    i32.load offset=120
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
        local.tee 3
        i32.const 32
        i32.sub
        local.get 3
        local.get 3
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
    local.get 4
    i32.const 131
    i32.add
    local.get 7
    local.get 6
    call $fn_985
    local.set 5
    local.get 4
    local.get 1
    i32.load offset=28
    local.tee 3
    i32.store offset=4
    local.get 3
    i32.const 1871928
    i32.ne
    if  ;; label = @1
      local.get 3
      local.get 3
      i32.load offset=4
      i32.const 1
      i32.add
      i32.store offset=4
    end
    local.get 4
    i32.const 131
    i32.add
    local.get 5
    local.get 7
    local.get 4
    i32.const 16
    i32.add
    local.tee 5
    local.get 4
    i32.const 12
    i32.add
    local.get 4
    i32.const 8
    i32.add
    local.get 4
    i32.const 4
    i32.add
    call $fn_2690
    block  ;; label = @1
      local.get 3
      i32.const 1871928
      i32.eq
      br_if 0 (;@1;)
      local.get 3
      local.get 3
      i32.load offset=4
      local.tee 6
      i32.const 1
      i32.sub
      i32.store offset=4
      local.get 6
      br_if 0 (;@1;)
      local.get 3
      local.get 3
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 0
    local.get 5
    local.get 4
    i32.load offset=12
    local.get 4
    i32.load offset=8
    local.get 1
    local.get 2
    call $fn_1394
    local.get 4
    i32.const 144
    i32.add
    global.set 0)
  ;; Function 5951
  (func $fn_5951 (type 4) (param i32 i32 i32)
    (local i32 i32)
    local.get 1
    i32.const 1073741815
    i32.lt_u
    if  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.const 1
        i32.le_u
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.store8 offset=11
          br 1 (;@2;)
        end
        local.get 1
        i32.const 1
        i32.or
        local.tee 4
        i32.const 1
        i32.add
        call $fn_1573
        local.set 3
        local.get 0
        local.get 4
        i32.const 2147483647
        i32.sub
        i32.store offset=8
        local.get 0
        local.get 3
        i32.store
        local.get 0
        local.get 1
        i32.store offset=4
        local.get 3
        local.set 0
      end
      local.get 1
      local.set 3
      local.get 0
      local.set 4
      loop  ;; label = @2
        local.get 3
        if  ;; label = @3
          local.get 4
          local.get 2
          i32.store
          local.get 3
          i32.const 1
          i32.sub
          local.set 3
          local.get 4
          i32.const 4
          i32.add
          local.set 4
          br 1 (;@2;)
        end
      end
      local.get 0
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      i32.const 0
      i32.store
      return
    end
    call $fn_237
    unreachable)
  ;; Function 5952
  (func $fn_5952 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 10
    global.set 0
    local.get 6
    i32.const 1872112
    call $fn_350
    local.set 9
    local.get 10
    i32.const 4
    i32.add
    local.get 6
    i32.const 1872168
    call $fn_350
    local.tee 11
    local.get 11
    i32.load
    i32.load offset=20
    call_indirect (type 2)
    local.get 5
    local.get 3
    i32.store
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.tee 8
        i32.load8_u
        local.tee 6
        i32.const 43
        i32.sub
        br_table 0 (;@2;) 1 (;@1;) 0 (;@2;) 1 (;@1;)
      end
      local.get 9
      local.get 6
      i32.extend8_s
      local.get 9
      i32.load
      i32.load offset=28
      call_indirect (type 3)
      local.set 6
      local.get 5
      local.get 5
      i32.load
      local.tee 7
      i32.const 1
      i32.add
      i32.store
      local.get 7
      local.get 6
      i32.store8
      local.get 0
      i32.const 1
      i32.add
      local.set 8
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        local.get 8
        local.tee 6
        i32.sub
        i32.const 1
        i32.le_s
        br_if 0 (;@2;)
        local.get 6
        i32.load8_u
        i32.const 48
        i32.ne
        br_if 0 (;@2;)
        local.get 6
        i32.load8_u offset=1
        i32.const 32
        i32.or
        i32.const 120
        i32.ne
        br_if 0 (;@2;)
        local.get 9
        i32.const 48
        local.get 9
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        local.set 7
        local.get 5
        local.get 5
        i32.load
        local.tee 8
        i32.const 1
        i32.add
        i32.store
        local.get 8
        local.get 7
        i32.store8
        local.get 9
        local.get 6
        i32.load8_s offset=1
        local.get 9
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        local.set 7
        local.get 5
        local.get 5
        i32.load
        local.tee 8
        i32.const 1
        i32.add
        i32.store
        local.get 8
        local.get 7
        i32.store8
        local.get 6
        i32.const 2
        i32.add
        local.tee 8
        local.set 6
        loop  ;; label = @3
          local.get 2
          local.get 6
          i32.le_u
          br_if 2 (;@1;)
          local.get 6
          i32.load8_s
          local.set 7
          call $fn_478
          drop
          local.get 7
          i32.const 48
          i32.sub
          i32.const 10
          i32.lt_u
          local.get 7
          i32.const 32
          i32.or
          i32.const 97
          i32.sub
          i32.const 6
          i32.lt_u
          i32.or
          i32.eqz
          br_if 2 (;@1;)
          local.get 6
          i32.const 1
          i32.add
          local.set 6
          br 0 (;@3;)
        end
        unreachable
      end
      loop  ;; label = @2
        local.get 2
        local.get 6
        i32.le_u
        br_if 1 (;@1;)
        local.get 6
        i32.load8_s
        call $fn_478
        drop
        i32.const 48
        i32.sub
        i32.const 10
        i32.ge_u
        br_if 1 (;@1;)
        local.get 6
        i32.const 1
        i32.add
        local.set 6
        br 0 (;@2;)
      end
      unreachable
    end
    block  ;; label = @1
      local.get 10
      i32.load offset=8
      local.get 10
      i32.load8_s offset=15
      local.tee 7
      local.get 7
      i32.const 0
      i32.lt_s
      select
      i32.eqz
      if  ;; label = @2
        local.get 9
        local.get 8
        local.get 6
        local.get 5
        i32.load
        local.get 9
        i32.load
        i32.load offset=32
        call_indirect (type 8)
        drop
        local.get 5
        local.get 5
        i32.load
        local.get 6
        local.get 8
        i32.sub
        i32.add
        i32.store
        br 1 (;@1;)
      end
      local.get 8
      local.get 6
      call $fn_1572
      local.get 11
      local.get 11
      i32.load
      i32.load offset=16
      call_indirect (type 1)
      local.set 15
      local.get 8
      local.set 7
      loop  ;; label = @2
        local.get 6
        local.get 7
        i32.le_u
        if  ;; label = @3
          local.get 3
          local.get 8
          local.get 0
          i32.sub
          i32.add
          local.get 5
          i32.load
          call $fn_1572
        else
          block  ;; label = @4
            local.get 10
            i32.load offset=4
            local.get 10
            i32.const 4
            i32.add
            local.get 10
            i32.load8_s offset=15
            i32.const 0
            i32.lt_s
            select
            local.get 14
            i32.add
            i32.load8_s
            local.tee 12
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 12
            local.get 13
            i32.ne
            br_if 0 (;@4;)
            local.get 5
            local.get 5
            i32.load
            local.tee 13
            i32.const 1
            i32.add
            i32.store
            local.get 13
            local.get 15
            i32.store8
            i32.const 0
            local.set 13
            local.get 14
            local.get 14
            local.get 10
            i32.load offset=8
            local.get 10
            i32.load8_s offset=15
            local.tee 12
            local.get 12
            i32.const 0
            i32.lt_s
            select
            i32.const 1
            i32.sub
            i32.lt_u
            i32.add
            local.set 14
          end
          local.get 9
          local.get 7
          i32.load8_s
          local.get 9
          i32.load
          i32.load offset=28
          call_indirect (type 3)
          local.set 12
          local.get 5
          local.get 5
          i32.load
          local.tee 16
          i32.const 1
          i32.add
          i32.store
          local.get 16
          local.get 12
          i32.store8
          local.get 7
          i32.const 1
          i32.add
          local.set 7
          local.get 13
          i32.const 1
          i32.add
          local.set 13
          br 1 (;@2;)
        end
      end
    end
    loop  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          local.get 6
          i32.le_u
          if  ;; label = @4
            local.get 6
            local.set 7
            br 1 (;@3;)
          end
          local.get 6
          i32.const 1
          i32.add
          local.set 7
          local.get 6
          i32.load8_s
          local.tee 6
          i32.const 46
          i32.ne
          br_if 1 (;@2;)
          local.get 11
          local.get 11
          i32.load
          i32.load offset=12
          call_indirect (type 1)
          local.set 6
          local.get 5
          local.get 5
          i32.load
          local.tee 8
          i32.const 1
          i32.add
          i32.store
          local.get 8
          local.get 6
          i32.store8
        end
        local.get 9
        local.get 7
        local.get 2
        local.get 5
        i32.load
        local.get 9
        i32.load
        i32.load offset=32
        call_indirect (type 8)
        drop
        local.get 5
        local.get 5
        i32.load
        local.get 2
        local.get 7
        i32.sub
        i32.add
        local.tee 5
        i32.store
        local.get 4
        local.get 5
        local.get 3
        local.get 1
        local.get 0
        i32.sub
        i32.add
        local.get 1
        local.get 2
        i32.eq
        select
        i32.store
        local.get 10
        i32.const 4
        i32.add
        call $fn_296
        drop
        local.get 10
        i32.const 16
        i32.add
        global.set 0
        return
      end
      local.get 9
      local.get 6
      local.get 9
      i32.load
      i32.load offset=28
      call_indirect (type 3)
      local.set 6
      local.get 5
      local.get 5
      i32.load
      local.tee 8
      i32.const 1
      i32.add
      i32.store
      local.get 8
      local.get 6
      i32.store8
      local.get 7
      local.set 6
      br 0 (;@1;)
    end
    unreachable)
  ;; Function 5953
  (func $fn_5953 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 4
    global.set 0
    i32.const 8
    i32.const 16
    i32.const 10
    local.get 1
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
    local.get 4
    i32.const 51
    i32.add
    local.set 5
    block  ;; label = @1
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.const 512
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      if  ;; label = @2
        local.get 4
        i32.const 48
        i32.store8 offset=51
        local.get 4
        i32.const 52
        i32.add
        local.set 5
        br 1 (;@1;)
      end
      local.get 7
      i32.const 8
      i32.ne
      br_if 0 (;@1;)
      local.get 4
      i32.const 48
      i32.store8 offset=51
      local.get 4
      i32.const 88
      i32.const 120
      local.get 6
      i32.const 16384
      i32.and
      select
      i32.store8 offset=52
      local.get 4
      i32.const 53
      i32.add
      local.set 5
    end
    local.get 4
    i32.const 40
    i32.add
    local.get 5
    local.get 4
    i32.const -64
    i32.sub
    local.get 3
    local.get 9
    call $fn_2695
    local.get 4
    i32.load offset=40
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
        local.tee 3
        i32.const 32
        i32.sub
        local.get 3
        local.get 3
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
    local.get 4
    i32.const 51
    i32.add
    local.get 7
    local.get 6
    call $fn_985
    local.set 5
    local.get 4
    local.get 1
    i32.load offset=28
    local.tee 3
    i32.store offset=4
    local.get 3
    i32.const 1871928
    i32.ne
    if  ;; label = @1
      local.get 3
      local.get 3
      i32.load offset=4
      i32.const 1
      i32.add
      i32.store offset=4
    end
    local.get 4
    i32.const 51
    i32.add
    local.get 5
    local.get 7
    local.get 4
    i32.const 16
    i32.add
    local.tee 5
    local.get 4
    i32.const 12
    i32.add
    local.get 4
    i32.const 8
    i32.add
    local.get 4
    i32.const 4
    i32.add
    call $fn_2694
    block  ;; label = @1
      local.get 3
      i32.const 1871928
      i32.eq
      br_if 0 (;@1;)
      local.get 3
      local.get 3
      i32.load offset=4
      local.tee 6
      i32.const 1
      i32.sub
      i32.store offset=4
      local.get 6
      br_if 0 (;@1;)
      local.get 3
      local.get 3
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 0
    local.get 5
    local.get 4
    i32.load offset=12
    local.get 4
    i32.load offset=8
    local.get 1
    local.get 2
    call $fn_1396
    local.get 4
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 5954
  (func $fn_5954 (type 124) (param i32 i32 i32 i64)
    (local i32 i64)
    local.get 0
    block (result i32)  ;; label = @1
      local.get 2
      local.get 1
      i32.sub
      local.tee 4
      i32.const 19
      i32.le_s
      if  ;; label = @2
        i32.const 61
        local.get 4
        i32.const 64
        local.get 3
        i64.const 1
        i64.or
        i64.clz
        i32.wrap_i64
        i32.sub
        i32.const 1233
        i32.mul
        i32.const 12
        i32.shr_u
        local.tee 4
        local.get 3
        local.get 4
        i32.const 3
        i32.shl
        i64.load offset=907952
        i64.lt_u
        i32.sub
        i32.const 1
        i32.add
        i32.lt_s
        br_if 1 (;@1;)
        drop
      end
      local.get 3
      i64.const 4294967295
      i64.le_u
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.wrap_i64
        call $fn_2138
        local.set 2
        i32.const 0
        br 1 (;@1;)
      end
      local.get 3
      i64.const 10000000000
      i64.ge_u
      if  ;; label = @2
        local.get 3
        i64.const 10000000000
        i64.div_u
        local.tee 5
        i64.const -10000000000
        i64.mul
        local.get 3
        i64.add
        local.set 3
        local.get 1
        local.get 5
        i32.wrap_i64
        call $fn_2138
        local.set 1
      end
      local.get 1
      local.get 3
      i64.const 100000000
      i64.div_u
      local.tee 5
      i32.wrap_i64
      i32.const 1
      i32.shl
      i32.load16_u offset=907744
      i32.store16 align=1
      local.get 1
      i32.const 2
      i32.add
      local.get 5
      i64.const 4194967296
      i64.mul
      local.get 3
      i64.add
      i32.wrap_i64
      call $fn_2693
      local.set 2
      i32.const 0
    end
    i32.store offset=4
    local.get 0
    local.get 2
    i32.store)
  ;; Function 5955
  (func $fn_5955 (type 4) (param i32 i32 i32)
    (local i32 i32)
    local.get 1
    i32.const 2147483639
    i32.lt_u
    if  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.const 10
        i32.le_u
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.store8 offset=11
          br 1 (;@2;)
        end
        local.get 1
        i32.const 7
        i32.or
        local.tee 4
        i32.const 1
        i32.add
        call $allocate_or_abort_207
        local.set 3
        local.get 0
        local.get 4
        i32.const 2147483647
        i32.sub
        i32.store offset=8
        local.get 0
        local.get 3
        i32.store
        local.get 0
        local.get 1
        i32.store offset=4
        local.get 3
        local.set 0
      end
      local.get 1
      local.set 3
      local.get 0
      local.set 4
      loop  ;; label = @2
        local.get 3
        if  ;; label = @3
          local.get 4
          local.get 2
          i32.store8
          local.get 3
          i32.const 1
          i32.sub
          local.set 3
          local.get 4
          i32.const 1
          i32.add
          local.set 4
          br 1 (;@2;)
        end
      end
      local.get 0
      local.get 1
      i32.add
      i32.const 0
      i32.store8
      return
    end
    call $fn_237
    unreachable)
  ;; Function 5956
  ;; Public source: set_as_oval(SkPathRaw*, SkSpan<SkPoint, 4294967295ul>, SkRect const&, SkPathDirection, unsigned int) | src/core/SkPathRawShapes.cpp | match: close
  (func $fn_5956 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 80
    i32.sub
    local.set 6
    local.get 0
    i32.const 4
    i32.store offset=20
    local.get 0
    local.get 1
    i32.store
    local.get 0
    v128.const i32x4 0x00000009 0x0001edd9 0x00000006 0x0001ede0
    v128.store offset=4 align=4
    local.get 0
    local.get 3
    v128.load align=4
    v128.store offset=24 align=4
    local.get 0
    i32.const 0
    i32.store8 offset=40
    local.get 4
    local.set 7
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          br_table 1 (;@2;) 0 (;@3;) 2 (;@1;)
        end
        i32.const 1
        local.set 7
      end
      local.get 0
      i32.const 4
      i32.store8 offset=48
      local.get 0
      local.get 7
      i32.store offset=44
      local.get 3
      f32.load offset=4
      local.set 8
      local.get 3
      f32.load offset=8
      local.set 9
      local.get 3
      f32.load offset=12
      local.set 10
      local.get 6
      local.get 3
      f32.load
      local.tee 11
      f32.store offset=64
      local.get 6
      local.get 10
      f32.store offset=60
      local.get 6
      local.get 9
      f32.store offset=48
      local.get 6
      local.get 8
      f32.store offset=44
      local.get 6
      local.get 8
      f64.promote_f32
      local.get 10
      f64.promote_f32
      f64.add
      f64.const 0x1p-1 (;=0.5;)
      f64.mul
      f32.demote_f64
      local.tee 12
      f32.store offset=68
      local.get 6
      local.get 11
      f64.promote_f32
      local.get 9
      f64.promote_f32
      f64.add
      f64.const 0x1p-1 (;=0.5;)
      f64.mul
      f32.demote_f64
      local.tee 13
      f32.store offset=56
      local.get 6
      local.get 12
      f32.store offset=52
      local.get 6
      local.get 13
      f32.store offset=40
      local.get 6
      local.get 10
      f32.store offset=28
      local.get 6
      local.get 11
      f32.store offset=24
      local.get 6
      local.get 10
      f32.store offset=20
      local.get 6
      local.get 9
      f32.store offset=16
      local.get 6
      local.get 8
      f32.store offset=12
      local.get 6
      local.get 9
      f32.store offset=8
      local.get 6
      local.get 8
      f32.store offset=4
      local.get 6
      local.get 11
      f32.store
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 6
      i32.const 40
      i32.add
      local.tee 7
      local.get 5
      i32.const 3
      i32.and
      i32.const 3
      i32.shl
      i32.add
      i64.load align=4
      i64.store align=4
      local.get 2
      i32.const 1
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      local.get 6
      i32.const 3
      i32.const 1
      local.get 4
      select
      local.tee 0
      local.get 5
      local.get 4
      i32.const 0
      i32.ne
      i32.add
      i32.add
      local.tee 3
      i32.const 3
      i32.and
      i32.const 3
      i32.shl
      i32.add
      i64.load align=4
      i64.store offset=8 align=4
      local.get 2
      i32.const 2
      i32.le_u
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      local.get 5
      i32.add
      local.tee 4
      i32.const 3
      i32.and
      i32.const 3
      i32.shl
      local.get 7
      i32.add
      i64.load align=4
      i64.store offset=16 align=4
      local.get 2
      i32.const 3
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      local.get 6
      local.get 0
      local.get 3
      i32.add
      local.tee 3
      i32.const 3
      i32.and
      i32.const 3
      i32.shl
      i32.add
      i64.load align=4
      i64.store offset=24 align=4
      local.get 2
      i32.const 5
      i32.lt_u
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      local.get 4
      i32.add
      local.tee 4
      i32.const 3
      i32.and
      i32.const 3
      i32.shl
      local.get 7
      i32.add
      i64.load align=4
      i64.store offset=32 align=4
      local.get 2
      i32.const 5
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      local.get 6
      local.get 0
      local.get 3
      i32.add
      local.tee 3
      i32.const 3
      i32.and
      i32.const 3
      i32.shl
      i32.add
      i64.load align=4
      i64.store offset=40 align=4
      local.get 2
      i32.const 7
      i32.lt_u
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      local.get 4
      i32.add
      local.tee 4
      i32.const 3
      i32.and
      i32.const 3
      i32.shl
      local.get 7
      i32.add
      i64.load align=4
      i64.store offset=48 align=4
      local.get 2
      i32.const 7
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      local.get 6
      local.get 0
      local.get 3
      i32.add
      i32.const 3
      i32.and
      i32.const 3
      i32.shl
      i32.add
      i64.load align=4
      i64.store offset=56 align=4
      local.get 2
      i32.const 9
      i32.lt_u
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      local.get 4
      i32.add
      i32.const 3
      i32.and
      i32.const 3
      i32.shl
      local.get 7
      i32.add
      i64.load align=4
      i64.store offset=64 align=4
      return
    end
    unreachable)
  ;; Function 5957
  ;; Initial table slot: 9217, 9218
  (func $fn_5957 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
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
    call $fn_5964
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
  ;; Function 5958
  (func $fn_5958 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 2
    i32.store offset=12
    i32.const 1853172
    i32.load
    local.set 2
    local.get 1
    if  ;; label = @1
      i32.const 1853172
      i32.const 1871736
      local.get 1
      local.get 1
      i32.const -1
      i32.eq
      select
      i32.store
    end
    i32.const -1
    local.get 2
    local.get 2
    i32.const 1871736
    i32.eq
    select
    local.set 1
    local.get 0
    i32.const 46239
    local.get 3
    i32.load offset=12
    call $via_make_webgl_gr_context_6004
    local.get 1
    if  ;; label = @1
      i32.const 1853172
      i32.load
      drop
      local.get 1
      if  ;; label = @2
        i32.const 1853172
        i32.const 1871736
        local.get 1
        local.get 1
        i32.const -1
        i32.eq
        select
        i32.store
      end
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5959
  (func $fn_5959 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i64 i64 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          local.get 2
          i32.ne
          if  ;; label = @4
            i32.const 1870720
            i32.load
            local.set 7
            i32.const 1870720
            i32.const 0
            i32.store
            call $fn_478
            drop
            global.get 0
            i32.const 16
            i32.sub
            local.tee 5
            global.set 0
            global.get 0
            i32.const 16
            i32.sub
            local.tee 6
            global.set 0
            local.get 6
            local.get 1
            local.get 4
            i32.const 28
            i32.add
            i32.const 2
            call $via_path_make_from_svg_3654
            local.get 5
            local.get 6
            v128.load align=8
            v128.store align=8
            local.get 6
            i32.const 16
            i32.add
            global.set 0
            local.get 4
            local.get 5
            v128.load align=8
            v128.store offset=8 align=8
            local.get 5
            i32.const 16
            i32.add
            global.set 0
            local.get 4
            i64.load offset=16
            local.set 8
            local.get 4
            i64.load offset=8
            local.set 9
            i32.const 1870720
            i32.load
            local.tee 1
            i32.eqz
            br_if 1 (;@3;)
            local.get 4
            i32.load offset=28
            local.get 2
            i32.ne
            br_if 2 (;@2;)
            local.get 9
            local.set 10
            local.get 8
            local.set 11
            local.get 1
            i32.const 68
            i32.ne
            br_if 3 (;@1;)
            br 2 (;@2;)
          end
          local.get 3
          i32.const 4
          i32.store
          br 2 (;@1;)
        end
        i32.const 1870720
        local.get 7
        i32.store
        local.get 4
        i32.load offset=28
        local.get 2
        i32.eq
        br_if 1 (;@1;)
      end
      local.get 3
      i32.const 4
      i32.store
      local.get 10
      local.set 9
      local.get 11
      local.set 8
    end
    local.get 0
    local.get 9
    i64.store
    local.get 0
    local.get 8
    i64.store offset=8
    local.get 4
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 5960
  ;; Public source: double std::__2::__num_get_float[abi:nn190106]<double>(char const*, char const*, unsigned int&) | match: exact
  (func $fn_5960 (type 122) (param i32 i32 i32) (result f64)
    (local i32 i32 f64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.get 1
          i32.ne
          if  ;; label = @4
            i32.const 1870720
            i32.load
            local.set 4
            i32.const 1870720
            i32.const 0
            i32.store
            call $fn_478
            drop
            local.get 0
            local.get 3
            i32.const 12
            i32.add
            call $via_path_make_from_svg_2153
            local.set 5
            block  ;; label = @5
              i32.const 1870720
              i32.load
              local.tee 0
              if  ;; label = @6
                local.get 3
                i32.load offset=12
                local.get 1
                i32.eq
                br_if 1 (;@5;)
                br 3 (;@3;)
              end
              i32.const 1870720
              local.get 4
              i32.store
              local.get 3
              i32.load offset=12
              local.get 1
              i32.ne
              br_if 2 (;@3;)
              br 4 (;@1;)
            end
            local.get 0
            i32.const 68
            i32.ne
            br_if 3 (;@1;)
            br 2 (;@2;)
          end
          local.get 2
          i32.const 4
          i32.store
          br 2 (;@1;)
        end
        f64.const 0x0p+0 (;=0;)
        local.set 5
      end
      local.get 2
      i32.const 4
      i32.store
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 5)
  ;; Function 5961
  ;; Public source: SkRasterPipeline::appendSetRGB(SkArenaAlloc*, float const*) | src/core/SkRasterPipeline.cpp | match: exact
  (func $fn_5961 (type 4) (param i32 i32 i32)
    (local i32 i32 f32 f32)
    i32.const 0
    local.get 1
    i32.load offset=4
    local.tee 3
    i32.sub
    i32.const 3
    i32.and
    local.tee 4
    i32.const 12
    i32.or
    local.get 1
    i32.load offset=8
    local.get 3
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 1
      i32.const 12
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 1
      i32.load offset=4
      local.tee 3
      i32.sub
      i32.const 3
      i32.and
      local.set 4
    end
    local.get 1
    local.get 3
    local.get 4
    i32.add
    local.tee 3
    i32.const 12
    i32.add
    i32.store offset=4
    local.get 3
    local.get 2
    f32.load
    f32.store
    local.get 3
    local.get 2
    f32.load offset=4
    f32.store offset=4
    local.get 3
    local.get 2
    f32.load offset=8
    local.tee 6
    f32.store offset=8
    i32.const 113
    local.set 1
    block  ;; label = @1
      local.get 2
      f32.load
      local.tee 5
      f32.const 0x0p+0 (;=0;)
      f32.ge
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      f32.const 0x1p+0 (;=1;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      f32.load offset=4
      local.tee 5
      f32.const 0x0p+0 (;=0;)
      f32.ge
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      f32.const 0x1p+0 (;=1;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      i32.const 10
      i32.const 113
      local.get 6
      f32.const 0x1p+0 (;=1;)
      f32.le
      select
      i32.const 113
      local.get 6
      f32.const 0x0p+0 (;=0;)
      f32.ge
      select
      local.set 1
    end
    local.get 0
    local.get 1
    local.get 3
    call $via_image_encode_to_bytes_227)
  ;; Function 5962
  ;; Public source: float std::__2::__num_get_float[abi:nn190106]<float>(char const*, char const*, unsigned int&) | match: exact
  (func $fn_5962 (type 49) (param i32 i32 i32) (result f32)
    (local i32 i32 i32 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.get 1
          i32.ne
          if  ;; label = @4
            i32.const 1870720
            i32.load
            local.set 5
            i32.const 1870720
            i32.const 0
            i32.store
            call $fn_478
            drop
            global.get 0
            i32.const 16
            i32.sub
            local.tee 4
            global.set 0
            local.get 4
            local.get 0
            local.get 3
            i32.const 12
            i32.add
            i32.const 0
            call $via_path_make_from_svg_3654
            local.get 4
            i64.load
            local.get 4
            i64.load offset=8
            call $via_make_webgl_gr_context_6031
            local.set 6
            local.get 4
            i32.const 16
            i32.add
            global.set 0
            block  ;; label = @5
              i32.const 1870720
              i32.load
              local.tee 0
              if  ;; label = @6
                local.get 3
                i32.load offset=12
                local.get 1
                i32.eq
                br_if 1 (;@5;)
                br 3 (;@3;)
              end
              i32.const 1870720
              local.get 5
              i32.store
              local.get 3
              i32.load offset=12
              local.get 1
              i32.ne
              br_if 2 (;@3;)
              br 4 (;@1;)
            end
            local.get 0
            i32.const 68
            i32.ne
            br_if 3 (;@1;)
            br 2 (;@2;)
          end
          local.get 2
          i32.const 4
          i32.store
          br 2 (;@1;)
        end
        f32.const 0x0p+0 (;=0;)
        local.set 6
      end
      local.get 2
      i32.const 4
      i32.store
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 6)
  ;; Function 5963
  (func $fn_5963 (type 150) (param i32 i32 i32 i32) (result i64)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block (result i64)  ;; label = @1
      local.get 0
      local.get 1
      i32.ne
      if  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load8_u
            local.tee 5
            i32.const 45
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            i32.const 1
            i32.add
            local.tee 0
            local.get 1
            i32.ne
            br_if 0 (;@4;)
            br 1 (;@3;)
          end
          i32.const 1870720
          i32.load
          local.set 6
          i32.const 1870720
          i32.const 0
          i32.store
          call $fn_478
          drop
          local.get 0
          local.get 4
          i32.const 12
          i32.add
          local.get 3
          i64.const -1
          call $fn_1401
          local.set 7
          block  ;; label = @4
            i32.const 1870720
            i32.load
            local.tee 0
            if  ;; label = @5
              local.get 4
              i32.load offset=12
              local.get 1
              i32.ne
              br_if 2 (;@3;)
              local.get 0
              i32.const 68
              i32.ne
              br_if 1 (;@4;)
              local.get 2
              i32.const 4
              i32.store
              i64.const -1
              br 4 (;@1;)
            end
            i32.const 1870720
            local.get 6
            i32.store
            local.get 4
            i32.load offset=12
            local.get 1
            i32.eq
            br_if 0 (;@4;)
            br 1 (;@3;)
          end
          i64.const 0
          local.get 7
          i64.sub
          local.get 7
          local.get 5
          i32.const 45
          i32.eq
          select
          br 2 (;@1;)
        end
      end
      local.get 2
      i32.const 4
      i32.store
      i64.const 0
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5964
  (func $fn_5964 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.get 1
        i32.ne
        if  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load8_u
              local.tee 5
              i32.const 45
              i32.ne
              br_if 0 (;@5;)
              local.get 0
              i32.const 1
              i32.add
              local.tee 0
              local.get 1
              i32.ne
              br_if 0 (;@5;)
              br 1 (;@4;)
            end
            i32.const 1870720
            i32.load
            local.set 6
            i32.const 1870720
            i32.const 0
            i32.store
            call $fn_478
            drop
            local.get 0
            local.get 4
            i32.const 12
            i32.add
            local.get 3
            i64.const -1
            call $fn_1401
            local.set 7
            block  ;; label = @5
              i32.const 1870720
              i32.load
              local.tee 0
              if  ;; label = @6
                local.get 4
                i32.load offset=12
                local.get 1
                i32.ne
                br_if 2 (;@4;)
                local.get 7
                i64.const 4294967295
                i64.gt_u
                br_if 1 (;@5;)
                local.get 0
                i32.const 68
                i32.eq
                br_if 1 (;@5;)
                br 4 (;@2;)
              end
              i32.const 1870720
              local.get 6
              i32.store
              local.get 1
              local.get 4
              i32.load offset=12
              i32.ne
              br_if 1 (;@4;)
              local.get 7
              i64.const 4294967296
              i64.lt_u
              br_if 3 (;@2;)
            end
            local.get 2
            i32.const 4
            i32.store
            i32.const -1
            br 3 (;@1;)
          end
        end
        local.get 2
        i32.const 4
        i32.store
        i32.const 0
        br 1 (;@1;)
      end
      i32.const 0
      local.get 7
      i32.wrap_i64
      local.tee 0
      i32.sub
      local.get 0
      local.get 5
      i32.const 45
      i32.eq
      select
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5965
  ;; Initial table slot: 9205, 9206
  (func $fn_5965 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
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
    call $fn_5964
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
  ;; Function 5966
  (func $fn_5966 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.get 1
        i32.ne
        if  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load8_u
              local.tee 5
              i32.const 45
              i32.ne
              br_if 0 (;@5;)
              local.get 0
              i32.const 1
              i32.add
              local.tee 0
              local.get 1
              i32.ne
              br_if 0 (;@5;)
              br 1 (;@4;)
            end
            i32.const 1870720
            i32.load
            local.set 6
            i32.const 1870720
            i32.const 0
            i32.store
            call $fn_478
            drop
            local.get 0
            local.get 4
            i32.const 12
            i32.add
            local.get 3
            i64.const -1
            call $fn_1401
            local.set 7
            block  ;; label = @5
              i32.const 1870720
              i32.load
              local.tee 0
              if  ;; label = @6
                local.get 4
                i32.load offset=12
                local.get 1
                i32.ne
                br_if 2 (;@4;)
                local.get 7
                i64.const 65535
                i64.gt_u
                br_if 1 (;@5;)
                local.get 0
                i32.const 68
                i32.eq
                br_if 1 (;@5;)
                br 4 (;@2;)
              end
              i32.const 1870720
              local.get 6
              i32.store
              local.get 1
              local.get 4
              i32.load offset=12
              i32.ne
              br_if 1 (;@4;)
              local.get 7
              i64.const 65536
              i64.lt_u
              br_if 3 (;@2;)
            end
            local.get 2
            i32.const 4
            i32.store
            i32.const 65535
            br 3 (;@1;)
          end
        end
        local.get 2
        i32.const 4
        i32.store
        i32.const 0
        br 1 (;@1;)
      end
      i32.const 0
      local.get 7
      i32.wrap_i64
      local.tee 0
      i32.sub
      local.get 0
      local.get 5
      i32.const 45
      i32.eq
      select
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    i32.const 65535
    i32.and)
  ;; Function 5967
  (func $fn_5967 (type 150) (param i32 i32 i32 i32) (result i64)
    (local i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.ne
      if  ;; label = @2
        i32.const 1870720
        i32.load
        local.set 5
        i32.const 1870720
        i32.const 0
        i32.store
        call $fn_478
        drop
        local.get 0
        local.get 4
        i32.const 12
        i32.add
        local.get 3
        i64.const -9223372036854775808
        call $fn_1401
        local.set 6
        block  ;; label = @3
          i32.const 1870720
          i32.load
          local.tee 0
          if  ;; label = @4
            local.get 4
            i32.load offset=12
            local.get 1
            i32.ne
            br_if 1 (;@3;)
            local.get 0
            i32.const 68
            i32.ne
            br_if 3 (;@1;)
            local.get 2
            i32.const 4
            i32.store
            i64.const 9223372036854775807
            i64.const -9223372036854775808
            local.get 6
            i64.const 0
            i64.gt_s
            select
            local.set 6
            br 3 (;@1;)
          end
          i32.const 1870720
          local.get 5
          i32.store
          local.get 4
          i32.load offset=12
          local.get 1
          i32.eq
          br_if 2 (;@1;)
        end
      end
      local.get 2
      i32.const 4
      i32.store
      i64.const 0
      local.set 6
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 6)
  ;; Function 5968
  (func $fn_5968 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.get 1
        i32.ne
        if  ;; label = @3
          block  ;; label = @4
            i32.const 1870720
            i32.load
            local.set 5
            i32.const 1870720
            i32.const 0
            i32.store
            call $fn_478
            drop
            local.get 0
            local.get 4
            i32.const 12
            i32.add
            local.get 3
            i64.const -9223372036854775808
            call $fn_1401
            local.set 6
            block  ;; label = @5
              i32.const 1870720
              i32.load
              local.tee 0
              if  ;; label = @6
                local.get 4
                i32.load offset=12
                local.get 1
                i32.ne
                br_if 2 (;@4;)
                local.get 0
                i32.const 68
                i32.ne
                br_if 1 (;@5;)
                local.get 2
                i32.const 4
                i32.store
                i32.const 2147483647
                local.get 6
                i64.const 0
                i64.gt_s
                br_if 5 (;@1;)
                drop
                br 4 (;@2;)
              end
              i32.const 1870720
              local.get 5
              i32.store
              local.get 4
              i32.load offset=12
              local.get 1
              i32.eq
              br_if 0 (;@5;)
              br 1 (;@4;)
            end
            local.get 6
            i64.const -2147483649
            i64.le_s
            if  ;; label = @5
              local.get 2
              i32.const 4
              i32.store
              br 3 (;@2;)
            end
            local.get 6
            i64.const 2147483648
            i64.ge_s
            if  ;; label = @5
              local.get 2
              i32.const 4
              i32.store
              i32.const 2147483647
              br 4 (;@1;)
            end
            local.get 6
            i32.wrap_i64
            br 3 (;@1;)
          end
        end
        local.get 2
        i32.const 4
        i32.store
        i32.const 0
        br 1 (;@1;)
      end
      i32.const -2147483648
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5969
  ;; Public source: SkRasterPipeline::tailPointer() | src/core/SkRasterPipeline.cpp | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_5969 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=12
    local.tee 1
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 2
      i32.load offset=8
      local.get 2
      i32.load offset=4
      local.tee 1
      i32.eq
      if  ;; label = @2
        local.get 2
        i32.const 1
        i32.const 1
        call $fn_232
        local.get 2
        i32.load offset=4
        local.set 1
      end
      local.get 2
      local.get 1
      i32.const 1
      i32.add
      i32.store offset=4
      local.get 1
      i32.const 255
      i32.store8
      local.get 0
      local.get 1
      i32.store offset=12
    end
    local.get 1)
  ;; Function 5970
  ;; Public source: std::__2::ios_base::init(void*) | match: exact
  (func $fn_5970 (type 2) (param i32 i32)
    local.get 0
    i32.const 0
    i32.store offset=20
    local.get 0
    local.get 1
    i32.store offset=24
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 0
    i64.const 25769807874
    i64.store offset=4 align=4
    local.get 0
    local.get 1
    i32.eqz
    i32.store offset=16
    local.get 0
    i32.const 32
    i32.add
    i32.const 0
    i32.const 40
    memory.fill
    local.get 0
    i32.const 28
    i32.add
    call $fn_3650
    drop)
  ;; Function 5971
  ;; Public source: std::__2::ios_base::imbue(std::__2::locale const&) | match: likely
  (func $fn_5971 (type 4) (param i32 i32 i32)
    local.get 0
    local.get 1
    i32.load offset=28
    local.tee 0
    i32.store
    local.get 0
    i32.const 1871928
    i32.ne
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load offset=4
      i32.const 1
      i32.add
      i32.store offset=4
    end
    local.get 1
    i32.const 28
    i32.add
    local.get 2
    call $fn_3642
    local.get 1
    i32.const 1
    call $fn_5972)
  ;; Function 5972
  ;; Public source: std::__2::ios_base::__call_callbacks(std::__2::ios_base::event) | match: exact
  (func $fn_5972 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 0
    i32.load offset=40
    local.set 2
    loop  ;; label = @1
      local.get 2
      if  ;; label = @2
        local.get 1
        local.get 0
        local.get 2
        i32.const 1
        i32.sub
        local.tee 2
        i32.const 2
        i32.shl
        local.tee 3
        local.get 0
        i32.load offset=36
        i32.add
        i32.load
        local.get 0
        i32.load offset=32
        local.get 3
        i32.add
        i32.load
        call_indirect (type 4)
        br 1 (;@1;)
      end
    end)
  ;; Function 5973
  ;; Public source: std::__2::istreambuf_iterator<wchar_t, std::__2::char_traits<wchar_t>>::__test_for_eof[abi:nn190106]() const | match: exact
  (func $fn_5973 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load
    local.tee 1
    if  ;; label = @1
      block (result i32)  ;; label = @2
        local.get 1
        i32.load offset=12
        local.tee 2
        local.get 1
        i32.load offset=16
        i32.eq
        if  ;; label = @3
          local.get 1
          local.get 1
          i32.load
          i32.load offset=36
          call_indirect (type 1)
          br 1 (;@2;)
        end
        local.get 2
        i32.load
      end
      i32.const -1
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.load
        i32.eqz
        return
      end
      local.get 0
      i32.const 0
      i32.store
    end
    i32.const 1)
  ;; Function 5974
  ;; Public source: SkRasterPipeline::addMemoryContext(SkRasterPipelineContexts::MemoryCtx*, int, bool, bool) | src/core/SkRasterPipeline.cpp | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_5974 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.load offset=44
    local.tee 3
    local.get 0
    i32.load offset=48
    local.tee 6
    i32.const 12
    i32.mul
    i32.add
    local.set 5
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 6
          i32.eqz
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 3
            i32.load
            local.get 1
            i32.eq
            br_if 1 (;@3;)
            local.get 3
            i32.const 12
            i32.add
            local.tee 3
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        local.get 3
        local.get 5
        i32.eq
        br_if 0 (;@2;)
        local.get 3
        local.get 3
        i32.load8_u offset=8
        i32.const 1
        i32.or
        i32.store8 offset=8
        local.get 3
        local.get 3
        i32.load8_u offset=9
        i32.store8 offset=9
        br 1 (;@1;)
      end
      local.get 4
      i32.const 0
      i32.store8 offset=13
      local.get 4
      i32.const 1
      i32.store8 offset=12
      local.get 4
      local.get 2
      i32.store offset=8
      local.get 4
      local.get 1
      i32.store offset=4
      local.get 0
      i32.const 44
      i32.add
      local.get 4
      i32.const 4
      i32.add
      call $via_image_encode_to_bytes_3641
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5975
  (func $fn_5975 (type 2) (param i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 2
        i32.load offset=24
        local.tee 3
        local.get 2
        i32.load offset=28
        i32.eq
        if  ;; label = @3
          local.get 2
          local.get 1
          local.get 2
          i32.load
          i32.load offset=52
          call_indirect (type 3)
          local.set 1
          br 1 (;@2;)
        end
        local.get 3
        local.get 1
        i32.store
        local.get 2
        local.get 3
        i32.const 4
        i32.add
        i32.store offset=24
      end
      local.get 1
      i32.const -1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.store
    end)
  ;; Function 5976
  ;; Public source: std::__2::ostreambuf_iterator<char, std::__2::char_traits<char>>::operator=[abi:nn190106](char) | match: exact
  (func $fn_5976 (type 2) (param i32 i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 1
      call $fn_5979
      i32.const -1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.store
    end)
  ;; Function 5977
  ;; Public source: std::__2::basic_ostream<char, std::__2::char_traits<char>>::operator<<(float) | match: likely
  (func $fn_5977 (type 20) (param i32 f32)
    (local i32 i32 i32 i32 i32 i32 i32 f64)
    local.get 1
    f64.promote_f32
    local.set 9
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 8
    i32.add
    local.get 0
    call $fn_5980
    block  ;; label = @1
      local.get 4
      i32.load8_u offset=8
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 4
      local.get 0
      local.get 0
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i32.load offset=28
      local.tee 2
      i32.store offset=4
      local.get 2
      i32.const 1871928
      i32.ne
      if  ;; label = @2
        local.get 2
        local.get 2
        i32.load offset=4
        i32.const 1
        i32.add
        i32.store offset=4
      end
      local.get 4
      i32.const 4
      i32.add
      i32.const 1871792
      call $fn_350
      local.set 7
      block  ;; label = @2
        local.get 2
        i32.const 1871928
        i32.eq
        br_if 0 (;@2;)
        local.get 2
        local.get 2
        i32.load offset=4
        local.tee 3
        i32.const 1
        i32.sub
        i32.store offset=4
        local.get 3
        br_if 0 (;@2;)
        local.get 2
        local.get 2
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 7
      local.get 0
      local.get 0
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 2
      i32.load offset=24
      local.get 2
      global.get 0
      i32.const 16
      i32.sub
      local.tee 6
      global.set 0
      block  ;; label = @2
        local.get 2
        i32.load8_u offset=80
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 2
          i32.load offset=76
          local.set 5
          br 1 (;@2;)
        end
        local.get 6
        local.get 2
        i32.load offset=28
        local.tee 3
        i32.store offset=12
        local.get 3
        i32.const 1871928
        i32.ne
        if  ;; label = @3
          local.get 3
          local.get 3
          i32.load offset=4
          i32.const 1
          i32.add
          i32.store offset=4
        end
        local.get 6
        i32.const 12
        i32.add
        i32.const 1872112
        call $fn_350
        local.tee 5
        i32.const 32
        local.get 5
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        local.set 5
        block  ;; label = @3
          local.get 3
          i32.const 1871928
          i32.eq
          br_if 0 (;@3;)
          local.get 3
          local.get 3
          i32.load offset=4
          local.tee 8
          i32.const 1
          i32.sub
          i32.store offset=4
          local.get 8
          br_if 0 (;@3;)
          local.get 3
          local.get 3
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 2
        local.get 5
        i32.store offset=76
        local.get 2
        i32.const 1
        i32.store8 offset=80
      end
      local.get 6
      i32.const 16
      i32.add
      global.set 0
      local.get 5
      i32.extend8_s
      local.get 9
      local.get 7
      i32.load
      i32.load offset=32
      call_indirect (type 116)
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i32.const 5
      call $fn_1574
    end
    local.get 4
    i32.const 8
    i32.add
    call $fn_5981
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5978
  ;; Public source: std::__2::basic_ostream<char, std::__2::char_traits<char>>::~basic_ostream() | match: exact
  ;; Initial table slot: 9094
  (func $fn_5978 (type 0) (param i32)
    local.get 0
    i32.const 4
    i32.add
    call $fn_876
    drop
    local.get 0
    call $free)
  ;; Function 5979
  ;; Public source: std::__2::basic_streambuf<char, std::__2::char_traits<char>>::sputc[abi:nn190106](char) | match: likely
  (func $fn_5979 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=24
    local.tee 2
    local.get 0
    i32.load offset=28
    i32.eq
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.const 255
      i32.and
      local.get 0
      i32.load
      i32.load offset=52
      call_indirect (type 3)
      return
    end
    local.get 2
    local.get 1
    i32.store8
    local.get 0
    local.get 0
    i32.load offset=24
    i32.const 1
    i32.add
    i32.store offset=24
    local.get 1
    i32.const 255
    i32.and)
  ;; Function 5980
  ;; Public source: std::__2::basic_ostream<char, std::__2::char_traits<char>>::sentry::sentry(std::__2::basic_ostream<char, std::__2::char_traits<char>>&) | match: exact
  (func $fn_5980 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    i32.const 0
    i32.store8
    local.get 1
    local.get 1
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.tee 1
    i32.load offset=16
    i32.eqz
    if  ;; label = @1
      local.get 1
      i32.load offset=72
      local.tee 1
      if  ;; label = @2
        local.get 1
        call $fn_5983
      end
      local.get 0
      i32.const 1
      i32.store8
    end)
  ;; Function 5981
  ;; Public source: std::__2::basic_ostream<char, std::__2::char_traits<char>>::sentry::~sentry() | match: likely
  (func $fn_5981 (type 0) (param i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 1
      local.get 1
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 1
      i32.load offset=24
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=16
      br_if 0 (;@1;)
      local.get 1
      i32.load8_u offset=5
      i32.const 32
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 2
      i32.load
      i32.load offset=24
      call_indirect (type 1)
      i32.const -1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.tee 0
      local.get 0
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i32.const 1
      call $fn_1574
    end)
  ;; Function 5982
  ;; Public source: std::__2::istreambuf_iterator<char, std::__2::char_traits<char>>::__test_for_eof[abi:nn190106]() const | match: exact
  (func $fn_5982 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load
    local.tee 1
    if  ;; label = @1
      block (result i32)  ;; label = @2
        local.get 1
        i32.load offset=12
        local.tee 2
        local.get 1
        i32.load offset=16
        i32.eq
        if  ;; label = @3
          local.get 1
          local.get 1
          i32.load
          i32.load offset=36
          call_indirect (type 1)
          br 1 (;@2;)
        end
        local.get 2
        i32.load8_u
      end
      i32.const -1
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.load
        i32.eqz
        return
      end
      local.get 0
      i32.const 0
      i32.store
    end
    i32.const 1)
  ;; Function 5983
  ;; Public source: std::__2::basic_ostream<char, std::__2::char_traits<char>>::flush() | match: close
  (func $fn_5983 (type 0) (param i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.load offset=24
    if  ;; label = @1
      local.get 1
      i32.const 8
      i32.add
      local.get 0
      call $fn_5980
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=8
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.load offset=24
        local.tee 2
        local.get 2
        i32.load
        i32.load offset=24
        call_indirect (type 1)
        i32.const -1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.const 1
        call $fn_1574
      end
      local.get 1
      i32.const 8
      i32.add
      call $fn_5981
    end
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5984
  ;; Public source: std::__2::basic_istream<char, std::__2::char_traits<char>>::~basic_istream() | match: exact
  ;; Initial table slot: 9090
  (func $fn_5984 (type 0) (param i32)
    local.get 0
    i32.const 8
    i32.add
    call $fn_876
    drop
    local.get 0
    call $free)
  ;; Function 5985
  ;; Public source: std::__2::basic_streambuf<char, std::__2::char_traits<char>>::basic_streambuf() | match: likely
  (func $fn_5985 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 898616
    i32.store
    local.get 0
    i32.const 4
    i32.add
    call $fn_3650
    drop
    local.get 0
    i64.const 0
    i64.store offset=24 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=8 align=4
    local.get 0)
  ;; Function 5986
  ;; Direct call path from pencil_typeface_provider_register_font
  (func $via_typeface_provider_register_font_5986 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 1
    local.get 0
    i32.sub
    i32.const 2
    i32.shr_s
    local.set 1
    loop  ;; label = @1
      local.get 1
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.const 1
        i32.shr_u
        local.tee 3
        i32.const -1
        i32.xor
        i32.add
        local.get 3
        local.get 0
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.tee 3
        i32.load
        local.get 2
        i32.lt_u
        local.tee 4
        select
        local.set 1
        local.get 3
        i32.const 4
        i32.add
        local.get 0
        local.get 4
        select
        local.set 0
        br 1 (;@1;)
      end
    end
    local.get 0)
  ;; Function 5987
  ;; Public source: bool std::__2::__insertion_sort_incomplete[abi:nqn230103]<std::__2::_ClassicAlgPolicy, std::__2::ranges::less, float*>(float*, float*, std::__2::ranges::less) | match: exact
  (func $fn_5987 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 f32 f32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                local.get 0
                i32.sub
                i32.const 2
                i32.shr_s
                br_table 5 (;@1;) 5 (;@1;) 0 (;@6;) 4 (;@2;) 1 (;@5;) 2 (;@4;) 3 (;@3;)
              end
              local.get 1
              i32.const 4
              i32.sub
              local.tee 1
              f32.load
              local.tee 6
              local.get 0
              f32.load
              local.tee 7
              f32.lt
              i32.eqz
              br_if 4 (;@1;)
              local.get 0
              local.get 6
              f32.store
              local.get 1
              local.get 7
              f32.store
              i32.const 1
              return
            end
            local.get 0
            local.get 0
            i32.const 4
            i32.add
            local.get 0
            i32.const 8
            i32.add
            local.get 1
            i32.const 4
            i32.sub
            call $fn_5990
            i32.const 1
            return
          end
          local.get 0
          local.get 0
          i32.const 4
          i32.add
          local.get 0
          i32.const 8
          i32.add
          local.get 0
          i32.const 12
          i32.add
          local.get 1
          i32.const 4
          i32.sub
          call $fn_5989
          i32.const 1
          return
        end
        local.get 0
        local.get 0
        i32.const 4
        i32.add
        local.get 0
        i32.const 8
        i32.add
        local.tee 3
        call $fn_1400
        local.get 0
        i32.const 12
        i32.add
        local.set 2
        loop  ;; label = @3
          local.get 2
          local.tee 4
          local.get 1
          i32.eq
          br_if 2 (;@1;)
          block  ;; label = @4
            local.get 4
            f32.load
            local.tee 6
            local.get 3
            f32.load
            local.tee 7
            f32.lt
            i32.eqz
            br_if 0 (;@4;)
            loop  ;; label = @5
              block  ;; label = @6
                local.get 2
                local.get 7
                f32.store
                local.get 0
                local.get 3
                local.tee 2
                i32.eq
                if  ;; label = @7
                  local.get 0
                  local.set 2
                  br 1 (;@6;)
                end
                local.get 6
                local.get 2
                i32.const 4
                i32.sub
                local.tee 3
                f32.load
                local.tee 7
                f32.lt
                br_if 1 (;@5;)
              end
            end
            local.get 2
            local.get 6
            f32.store
            local.get 5
            i32.const 1
            i32.add
            local.tee 5
            i32.const 8
            i32.ne
            br_if 0 (;@4;)
            local.get 4
            i32.const 4
            i32.add
            local.get 1
            i32.eq
            return
          end
          local.get 4
          i32.const 4
          i32.add
          local.set 2
          local.get 4
          local.set 3
          br 0 (;@3;)
        end
        unreachable
      end
      local.get 0
      local.get 0
      i32.const 4
      i32.add
      local.get 1
      i32.const 4
      i32.sub
      call $fn_1400
    end
    i32.const 1)
  ;; Function 5988
  ;; Public source: void std::__2::__swap_bitmap_pos[abi:nqn230103]<std::__2::_ClassicAlgPolicy, float*>(float*, float*, unsigned long long&, unsigned long long&) | match: exact
  (func $fn_5988 (type 6) (param i32 i32 i32 i32)
    (local i64 i64 i32 f32)
    loop  ;; label = @1
      block  ;; label = @2
        local.get 2
        i64.load
        local.tee 4
        i64.eqz
        br_if 0 (;@2;)
        local.get 3
        i64.load
        i64.eqz
        br_if 0 (;@2;)
        local.get 2
        local.get 4
        i64.const 1
        i64.sub
        local.get 4
        i64.and
        i64.store
        local.get 3
        local.get 3
        i64.load
        local.tee 5
        i64.const 1
        i64.sub
        local.get 5
        i64.and
        i64.store
        local.get 0
        local.get 4
        i64.ctz
        i32.wrap_i64
        i32.const 2
        i32.shl
        i32.add
        local.tee 6
        f32.load
        local.set 7
        local.get 6
        local.get 1
        local.get 5
        i64.ctz
        i32.wrap_i64
        i32.const 2
        i32.shl
        i32.sub
        local.tee 6
        f32.load
        f32.store
        local.get 6
        local.get 7
        f32.store
        br 1 (;@1;)
      end
    end)
  ;; Function 5989
  ;; Public source: void std::__2::__sort5[abi:nqn230103]<std::__2::_ClassicAlgPolicy, std::__2::ranges::less, float*, 0>(float*, float*, float*, float*, float*, std::__2::ranges::less) | match: exact
  (func $fn_5989 (type 9) (param i32 i32 i32 i32 i32)
    (local f32 f32 i32)
    local.get 1
    local.get 1
    f32.load
    local.tee 5
    local.get 0
    f32.load
    local.tee 6
    local.get 5
    local.get 6
    f32.gt
    local.tee 7
    select
    f32.store
    local.get 0
    local.get 6
    local.get 5
    local.get 7
    select
    f32.store
    local.get 4
    local.get 4
    f32.load
    local.tee 5
    local.get 3
    f32.load
    local.tee 6
    local.get 5
    local.get 6
    f32.gt
    local.tee 7
    select
    f32.store
    local.get 3
    local.get 6
    local.get 5
    local.get 7
    select
    f32.store
    local.get 2
    local.get 3
    local.get 4
    call $fn_2702
    local.get 4
    local.get 4
    f32.load
    local.tee 5
    local.get 1
    f32.load
    local.tee 6
    local.get 5
    local.get 6
    f32.gt
    local.tee 4
    select
    f32.store
    local.get 1
    local.get 6
    local.get 5
    local.get 4
    select
    f32.store
    local.get 0
    local.get 2
    local.get 3
    call $fn_2702
    local.get 1
    local.get 2
    local.get 3
    call $fn_2702)
  ;; Function 5990
  ;; Public source: void std::__2::__sort4[abi:nqn230103]<std::__2::_ClassicAlgPolicy, std::__2::ranges::less, float*, 0>(float*, float*, float*, float*, std::__2::ranges::less) | match: exact
  (func $fn_5990 (type 6) (param i32 i32 i32 i32)
    (local f32 f32 i32)
    local.get 2
    local.get 2
    f32.load
    local.tee 4
    local.get 0
    f32.load
    local.tee 5
    local.get 4
    local.get 5
    f32.gt
    local.tee 6
    select
    f32.store
    local.get 0
    local.get 5
    local.get 4
    local.get 6
    select
    f32.store
    local.get 3
    local.get 3
    f32.load
    local.tee 4
    local.get 1
    f32.load
    local.tee 5
    local.get 4
    local.get 5
    f32.gt
    local.tee 6
    select
    f32.store
    local.get 1
    local.get 5
    local.get 4
    local.get 6
    select
    local.tee 4
    f32.store
    local.get 1
    local.get 4
    local.get 0
    f32.load
    local.tee 5
    local.get 4
    local.get 5
    f32.gt
    local.tee 6
    select
    f32.store
    local.get 0
    local.get 5
    local.get 4
    local.get 6
    select
    f32.store
    local.get 3
    local.get 3
    f32.load
    local.tee 4
    local.get 2
    f32.load
    local.tee 5
    local.get 4
    local.get 5
    f32.gt
    local.tee 0
    select
    f32.store
    local.get 2
    local.get 5
    local.get 4
    local.get 0
    select
    local.tee 4
    f32.store
    local.get 2
    local.get 4
    local.get 1
    f32.load
    local.tee 5
    local.get 4
    local.get 5
    f32.gt
    local.tee 0
    select
    f32.store
    local.get 1
    local.get 5
    local.get 4
    local.get 0
    select
    f32.store)
  ;; Function 5991
  (func $fn_5991 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 i64 i64 i64 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 8
    global.set 0
    loop  ;; label = @1
      local.get 1
      i32.const 12
      i32.sub
      local.set 9
      local.get 1
      i32.const 8
      i32.sub
      local.set 10
      local.get 1
      i32.const 4
      i32.sub
      local.set 6
      local.get 0
      local.set 5
      block  ;; label = @2
        loop  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 1
                      local.get 5
                      i32.sub
                      i32.const 2
                      i32.shr_s
                      local.tee 7
                      br_table 7 (;@2;) 7 (;@2;) 0 (;@9;) 4 (;@5;) 1 (;@8;) 2 (;@7;) 3 (;@6;)
                    end
                    local.get 6
                    f32.load
                    local.tee 14
                    local.get 5
                    f32.load
                    local.tee 15
                    f32.lt
                    i32.eqz
                    br_if 6 (;@2;)
                    local.get 5
                    local.get 14
                    f32.store
                    local.get 6
                    local.get 15
                    f32.store
                    br 6 (;@2;)
                  end
                  local.get 5
                  local.get 5
                  i32.const 4
                  i32.add
                  local.get 5
                  i32.const 8
                  i32.add
                  local.get 6
                  call $fn_5990
                  br 5 (;@2;)
                end
                local.get 5
                local.get 5
                i32.const 4
                i32.add
                local.get 5
                i32.const 8
                i32.add
                local.get 5
                i32.const 12
                i32.add
                local.get 6
                call $fn_5989
                br 4 (;@2;)
              end
              local.get 7
              i32.const 23
              i32.le_s
              if  ;; label = @6
                local.get 3
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 1
                  local.get 5
                  i32.eq
                  br_if 5 (;@2;)
                  local.get 5
                  local.set 2
                  loop  ;; label = @8
                    local.get 2
                    local.tee 4
                    i32.const 4
                    i32.add
                    local.tee 2
                    local.get 1
                    i32.eq
                    br_if 6 (;@2;)
                    local.get 2
                    local.set 6
                    local.get 4
                    f32.load offset=4
                    local.tee 15
                    local.get 4
                    f32.load
                    local.tee 14
                    f32.lt
                    i32.eqz
                    br_if 0 (;@8;)
                    loop  ;; label = @9
                      block  ;; label = @10
                        local.get 6
                        local.get 14
                        f32.store
                        local.get 5
                        local.get 4
                        local.tee 0
                        i32.eq
                        if  ;; label = @11
                          local.get 5
                          local.set 0
                          br 1 (;@10;)
                        end
                        local.get 0
                        local.set 6
                        local.get 15
                        local.get 0
                        i32.const 4
                        i32.sub
                        local.tee 4
                        f32.load
                        local.tee 14
                        f32.lt
                        br_if 1 (;@9;)
                      end
                    end
                    local.get 0
                    local.get 15
                    f32.store
                    br 0 (;@8;)
                  end
                  unreachable
                end
                local.get 1
                local.get 5
                i32.eq
                br_if 4 (;@2;)
                loop  ;; label = @7
                  local.get 5
                  local.tee 0
                  i32.const 4
                  i32.add
                  local.tee 5
                  local.get 1
                  i32.eq
                  br_if 5 (;@2;)
                  local.get 5
                  local.set 4
                  local.get 0
                  f32.load offset=4
                  local.tee 15
                  local.get 0
                  f32.load
                  local.tee 14
                  f32.lt
                  i32.eqz
                  br_if 0 (;@7;)
                  loop  ;; label = @8
                    local.get 4
                    local.get 14
                    f32.store
                    local.get 15
                    local.get 0
                    local.tee 4
                    i32.const 4
                    i32.sub
                    local.tee 0
                    f32.load
                    local.tee 14
                    f32.lt
                    br_if 0 (;@8;)
                  end
                  local.get 4
                  local.get 15
                  f32.store
                  br 0 (;@7;)
                end
                unreachable
              end
              local.get 2
              br_if 1 (;@4;)
              local.get 1
              local.get 5
              i32.eq
              br_if 3 (;@2;)
              local.get 7
              i32.const 2
              i32.sub
              i32.const 1
              i32.shr_u
              local.set 0
              loop  ;; label = @6
                local.get 0
                i32.const 0
                i32.lt_s
                if  ;; label = @7
                  loop  ;; label = @8
                    local.get 7
                    i32.const 2
                    i32.lt_s
                    br_if 6 (;@2;)
                    local.get 7
                    i32.const 2
                    i32.sub
                    i32.const 1
                    i32.shr_u
                    local.set 10
                    local.get 5
                    f32.load
                    local.set 14
                    i32.const 0
                    local.set 0
                    local.get 5
                    local.set 4
                    loop  ;; label = @9
                      local.get 0
                      i32.const 1
                      i32.shl
                      local.tee 6
                      i32.const 1
                      i32.or
                      local.set 2
                      local.get 4
                      local.tee 3
                      local.get 0
                      i32.const 2
                      i32.shl
                      i32.add
                      local.tee 9
                      i32.const 4
                      i32.add
                      local.set 4
                      block  ;; label = @10
                        local.get 7
                        local.get 6
                        i32.const 2
                        i32.add
                        local.tee 6
                        i32.le_s
                        if  ;; label = @11
                          local.get 2
                          local.set 0
                          br 1 (;@10;)
                        end
                        local.get 2
                        local.set 0
                        local.get 9
                        f32.load offset=4
                        local.get 9
                        i32.const 8
                        i32.add
                        local.tee 2
                        f32.load
                        f32.lt
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 2
                        local.set 4
                        local.get 6
                        local.set 0
                      end
                      local.get 3
                      local.get 4
                      f32.load
                      f32.store
                      local.get 0
                      local.get 10
                      i32.le_s
                      br_if 0 (;@9;)
                    end
                    block  ;; label = @9
                      local.get 1
                      i32.const 4
                      i32.sub
                      local.tee 1
                      local.get 4
                      i32.eq
                      if  ;; label = @10
                        local.get 4
                        local.get 14
                        f32.store
                        br 1 (;@9;)
                      end
                      local.get 4
                      local.get 1
                      f32.load
                      f32.store
                      local.get 1
                      local.get 14
                      f32.store
                      local.get 4
                      local.get 5
                      i32.sub
                      i32.const 4
                      i32.add
                      i32.const 2
                      i32.shr_s
                      local.tee 0
                      i32.const 2
                      i32.lt_s
                      br_if 0 (;@9;)
                      local.get 5
                      local.get 0
                      i32.const 2
                      i32.sub
                      i32.const 1
                      i32.shr_u
                      local.tee 0
                      i32.const 2
                      i32.shl
                      i32.add
                      local.tee 6
                      f32.load
                      local.tee 14
                      local.get 4
                      f32.load
                      local.tee 15
                      f32.lt
                      i32.eqz
                      br_if 0 (;@9;)
                      loop  ;; label = @10
                        block  ;; label = @11
                          local.get 6
                          local.set 2
                          local.get 4
                          local.get 14
                          f32.store
                          local.get 0
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 6
                          local.set 4
                          local.get 5
                          local.get 0
                          i32.const 1
                          i32.sub
                          i32.const 1
                          i32.shr_u
                          local.tee 0
                          i32.const 2
                          i32.shl
                          i32.add
                          local.tee 6
                          f32.load
                          local.tee 14
                          local.get 15
                          f32.lt
                          br_if 1 (;@10;)
                        end
                      end
                      local.get 2
                      local.get 15
                      f32.store
                    end
                    local.get 7
                    i32.const 1
                    i32.sub
                    local.set 7
                    br 0 (;@8;)
                  end
                  unreachable
                else
                  local.get 5
                  local.get 0
                  i32.const 2
                  i32.shl
                  i32.add
                  local.set 2
                  block  ;; label = @8
                    local.get 7
                    i32.const 2
                    i32.lt_s
                    br_if 0 (;@8;)
                    local.get 7
                    i32.const 2
                    i32.sub
                    i32.const 1
                    i32.shr_u
                    local.tee 9
                    local.get 2
                    local.get 5
                    i32.sub
                    local.tee 3
                    i32.const 2
                    i32.shr_s
                    i32.lt_s
                    br_if 0 (;@8;)
                    local.get 5
                    local.get 3
                    i32.const 1
                    i32.shr_s
                    local.tee 3
                    i32.const 1
                    i32.add
                    local.tee 6
                    i32.const 2
                    i32.shl
                    i32.add
                    local.set 4
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 3
                        i32.const 2
                        i32.add
                        local.tee 3
                        local.get 7
                        i32.ge_s
                        br_if 0 (;@10;)
                        local.get 4
                        f32.load
                        local.get 4
                        f32.load offset=4
                        f32.lt
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 4
                        i32.const 4
                        i32.add
                        local.set 4
                        br 1 (;@9;)
                      end
                      local.get 6
                      local.set 3
                    end
                    local.get 4
                    f32.load
                    local.tee 14
                    local.get 2
                    f32.load
                    local.tee 15
                    f32.lt
                    br_if 0 (;@8;)
                    loop  ;; label = @9
                      block  ;; label = @10
                        local.get 2
                        local.get 4
                        local.set 2
                        local.get 14
                        f32.store
                        local.get 3
                        local.get 9
                        i32.gt_s
                        br_if 0 (;@10;)
                        local.get 5
                        local.get 3
                        i32.const 1
                        i32.shl
                        local.tee 3
                        i32.const 1
                        i32.or
                        local.tee 6
                        i32.const 2
                        i32.shl
                        i32.add
                        local.set 4
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 3
                            i32.const 2
                            i32.add
                            local.tee 3
                            local.get 7
                            i32.ge_s
                            br_if 0 (;@12;)
                            local.get 4
                            f32.load
                            local.get 4
                            f32.load offset=4
                            f32.lt
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 4
                            i32.const 4
                            i32.add
                            local.set 4
                            br 1 (;@11;)
                          end
                          local.get 6
                          local.set 3
                        end
                        local.get 4
                        f32.load
                        local.tee 14
                        local.get 15
                        f32.lt
                        i32.eqz
                        br_if 1 (;@9;)
                      end
                    end
                    local.get 2
                    local.get 15
                    f32.store
                  end
                  local.get 0
                  i32.const 1
                  i32.sub
                  local.set 0
                  br 1 (;@6;)
                end
                unreachable
              end
              unreachable
            end
            local.get 5
            local.get 5
            i32.const 4
            i32.add
            local.get 6
            call $fn_1400
            br 2 (;@2;)
          end
          local.get 5
          local.get 7
          i32.const 1
          i32.shl
          i32.const -4
          i32.and
          i32.add
          local.set 0
          block  ;; label = @4
            local.get 7
            i32.const 129
            i32.ge_u
            if  ;; label = @5
              local.get 5
              local.get 0
              local.get 6
              call $fn_1400
              local.get 5
              i32.const 4
              i32.add
              local.get 0
              i32.const 4
              i32.sub
              local.tee 4
              local.get 10
              call $fn_1400
              local.get 5
              i32.const 8
              i32.add
              local.get 0
              i32.const 4
              i32.add
              local.tee 7
              local.get 9
              call $fn_1400
              local.get 4
              local.get 0
              local.get 7
              call $fn_1400
              local.get 5
              f32.load
              local.set 14
              local.get 5
              local.get 0
              f32.load
              f32.store
              local.get 0
              local.get 14
              f32.store
              br 1 (;@4;)
            end
            local.get 0
            local.get 5
            local.get 6
            call $fn_1400
          end
          local.get 2
          i32.const 1
          i32.sub
          local.set 2
          local.get 5
          f32.load
          local.set 14
          block  ;; label = @4
            local.get 3
            i32.const 1
            i32.and
            local.tee 12
            br_if 0 (;@4;)
            local.get 5
            i32.const 4
            i32.sub
            f32.load
            local.get 14
            f32.lt
            br_if 0 (;@4;)
            local.get 5
            local.set 0
            block  ;; label = @5
              local.get 6
              f32.load
              local.get 14
              f32.gt
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 0
                  local.tee 3
                  i32.const 4
                  i32.add
                  local.set 0
                  local.get 14
                  local.get 3
                  f32.load offset=4
                  f32.lt
                  i32.eqz
                  br_if 0 (;@7;)
                  br 2 (;@5;)
                end
                unreachable
              end
              loop  ;; label = @6
                local.get 0
                i32.const 4
                i32.add
                local.tee 0
                local.get 1
                i32.ge_u
                br_if 1 (;@5;)
                local.get 14
                local.get 0
                f32.load
                f32.lt
                i32.eqz
                br_if 0 (;@6;)
              end
            end
            local.get 1
            local.tee 4
            local.get 0
            i32.gt_u
            if  ;; label = @5
              loop  ;; label = @6
                local.get 14
                local.get 4
                i32.const 4
                i32.sub
                local.tee 4
                f32.load
                f32.lt
                br_if 0 (;@6;)
              end
            end
            loop  ;; label = @5
              local.get 0
              local.get 4
              i32.lt_u
              if  ;; label = @6
                local.get 0
                f32.load
                local.set 15
                local.get 0
                local.get 4
                f32.load
                f32.store
                local.get 4
                local.get 15
                f32.store
                loop  ;; label = @7
                  local.get 0
                  local.tee 3
                  i32.const 4
                  i32.add
                  local.set 0
                  local.get 14
                  local.get 3
                  f32.load offset=4
                  f32.lt
                  i32.eqz
                  br_if 0 (;@7;)
                end
                loop  ;; label = @7
                  local.get 14
                  local.get 4
                  i32.const 4
                  i32.sub
                  local.tee 4
                  f32.load
                  f32.lt
                  br_if 0 (;@7;)
                end
                br 1 (;@5;)
              end
            end
            local.get 0
            i32.const 4
            i32.sub
            local.tee 3
            local.get 5
            i32.ne
            if  ;; label = @5
              local.get 5
              local.get 3
              f32.load
              f32.store
            end
            local.get 3
            local.get 14
            f32.store
            i32.const 0
            local.set 3
            local.get 0
            local.set 5
            br 1 (;@3;)
          end
        end
        local.get 5
        local.set 7
        block  ;; label = @3
          local.get 6
          f32.load
          local.get 14
          f32.gt
          if  ;; label = @4
            loop  ;; label = @5
              local.get 7
              local.tee 0
              i32.const 4
              i32.add
              local.set 7
              local.get 14
              local.get 0
              f32.load offset=4
              f32.lt
              i32.eqz
              br_if 0 (;@5;)
              br 2 (;@3;)
            end
            unreachable
          end
          loop  ;; label = @4
            local.get 7
            i32.const 4
            i32.add
            local.tee 7
            local.get 1
            i32.ge_u
            br_if 1 (;@3;)
            local.get 14
            local.get 7
            f32.load
            f32.lt
            i32.eqz
            br_if 0 (;@4;)
          end
        end
        local.get 1
        local.set 10
        local.get 1
        local.get 7
        i32.gt_u
        if  ;; label = @3
          loop  ;; label = @4
            local.get 14
            local.get 10
            i32.const 4
            i32.sub
            local.tee 10
            f32.load
            f32.lt
            br_if 0 (;@4;)
          end
        end
        local.get 10
        local.get 7
        local.tee 4
        i32.gt_u
        if  ;; label = @3
          local.get 4
          f32.load
          local.set 15
          local.get 4
          local.get 10
          f32.load
          f32.store
          local.get 10
          local.get 15
          f32.store
          local.get 4
          i32.const 4
          i32.add
          local.set 4
        end
        i64.const 0
        local.set 18
        local.get 8
        i64.const 0
        i64.store offset=8
        local.get 8
        i64.const 0
        i64.store
        local.get 10
        i32.const 4
        i32.sub
        local.set 6
        i64.const 0
        local.set 19
        loop  ;; label = @3
          local.get 6
          local.get 4
          i32.sub
          local.tee 0
          i32.const 505
          i32.ge_s
          if  ;; label = @4
            i64.const 0
            local.set 16
            i64.const 0
            local.set 17
            local.get 4
            local.set 0
            local.get 18
            i64.eqz
            if  ;; label = @5
              loop  ;; label = @6
                local.get 16
                i64.const 64
                i64.ne
                if  ;; label = @7
                  local.get 0
                  f32.load
                  local.get 14
                  f32.lt
                  i32.eqz
                  i64.extend_i32_u
                  local.get 16
                  i64.shl
                  local.get 17
                  i64.or
                  local.set 17
                  local.get 16
                  i64.const 1
                  i64.add
                  local.set 16
                  local.get 0
                  i32.const 4
                  i32.add
                  local.set 0
                  br 1 (;@6;)
                end
              end
              local.get 8
              local.get 17
              i64.store offset=8
            end
            i64.const 0
            local.set 16
            i64.const 0
            local.set 17
            local.get 6
            local.set 0
            local.get 19
            i64.eqz
            if  ;; label = @5
              loop  ;; label = @6
                local.get 16
                i64.const 64
                i64.ne
                if  ;; label = @7
                  local.get 0
                  f32.load
                  local.get 14
                  f32.lt
                  i64.extend_i32_u
                  local.get 16
                  i64.shl
                  local.get 17
                  i64.or
                  local.set 17
                  local.get 16
                  i64.const 1
                  i64.add
                  local.set 16
                  local.get 0
                  i32.const 4
                  i32.sub
                  local.set 0
                  br 1 (;@6;)
                end
              end
              local.get 8
              local.get 17
              i64.store
            end
            local.get 4
            local.get 6
            local.get 8
            i32.const 8
            i32.add
            local.get 8
            call $fn_5988
            local.get 6
            i32.const -256
            i32.const 0
            local.get 8
            i64.load
            local.tee 19
            i64.eqz
            select
            i32.add
            local.set 6
            local.get 4
            i32.const 256
            i32.const 0
            local.get 8
            i64.load offset=8
            local.tee 18
            i64.eqz
            select
            i32.add
            local.set 4
            br 1 (;@3;)
          end
        end
        local.get 0
        i32.const 2
        i32.shr_s
        local.set 0
        block (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 18
            local.get 19
            i64.or
            i64.eqz
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.add
              local.tee 0
              local.get 0
              i32.const 2
              i32.div_s
              local.tee 11
              i32.sub
              local.set 9
              br 1 (;@4;)
            end
            i32.const 64
            local.set 9
            local.get 0
            i32.const 63
            i32.sub
            local.tee 11
            local.get 18
            i64.const 0
            i64.ne
            br_if 1 (;@3;)
            drop
          end
          local.get 9
          local.get 11
          i32.const 0
          local.get 11
          i32.const 0
          i32.gt_s
          select
          i64.extend_i32_u
          local.set 20
          i64.const 0
          local.set 16
          i64.const 0
          local.set 17
          local.get 4
          local.set 0
          loop  ;; label = @4
            local.get 16
            local.get 20
            i64.ne
            if  ;; label = @5
              local.get 0
              f32.load
              local.get 14
              f32.lt
              i32.eqz
              i64.extend_i32_u
              local.get 16
              i64.shl
              local.set 18
              local.get 16
              i64.const 1
              i64.add
              local.set 16
              local.get 17
              local.get 18
              i64.or
              local.tee 18
              local.set 17
              local.get 0
              i32.const 4
              i32.add
              local.set 0
              br 1 (;@4;)
            end
          end
          local.get 8
          local.get 18
          i64.store offset=8
          local.get 11
          local.set 9
        end
        local.set 11
        local.get 19
        i64.eqz
        if  ;; label = @3
          local.get 11
          i32.const 0
          local.get 11
          i32.const 0
          i32.gt_s
          select
          i64.extend_i32_u
          local.set 18
          i64.const 0
          local.set 16
          i64.const 0
          local.set 17
          local.get 6
          local.set 0
          loop  ;; label = @4
            local.get 16
            local.get 18
            i64.ne
            if  ;; label = @5
              local.get 0
              f32.load
              local.get 14
              f32.lt
              i64.extend_i32_u
              local.get 16
              i64.shl
              local.get 17
              i64.or
              local.set 17
              local.get 16
              i64.const 1
              i64.add
              local.set 16
              local.get 0
              i32.const 4
              i32.sub
              local.set 0
              br 1 (;@4;)
            end
          end
          local.get 8
          local.get 17
          i64.store
        end
        local.get 4
        local.get 6
        local.get 8
        i32.const 8
        i32.add
        local.get 8
        call $fn_5988
        local.get 6
        local.get 11
        i32.const 0
        local.get 8
        i64.load
        local.tee 17
        i64.eqz
        local.tee 11
        select
        i32.const 2
        i32.shl
        i32.sub
        local.set 6
        local.get 4
        local.get 9
        i32.const 0
        local.get 8
        i64.load offset=8
        local.tee 16
        i64.eqz
        local.tee 9
        select
        i32.const 2
        i32.shl
        i32.add
        local.set 0
        block  ;; label = @3
          block  ;; label = @4
            local.get 9
            i32.eqz
            if  ;; label = @5
              loop  ;; label = @6
                local.get 16
                i64.eqz
                br_if 2 (;@4;)
                i64.const -1
                local.get 16
                i64.clz
                i32.wrap_i64
                i32.const 63
                i32.xor
                local.tee 4
                i64.extend_i32_u
                i64.shl
                i64.const -1
                i64.xor
                local.set 17
                local.get 6
                local.get 0
                local.get 4
                i32.const 2
                i32.shl
                i32.add
                local.tee 4
                i32.ne
                if  ;; label = @7
                  local.get 4
                  f32.load
                  local.set 15
                  local.get 4
                  local.get 6
                  f32.load
                  f32.store
                  local.get 6
                  local.get 15
                  f32.store
                end
                local.get 16
                local.get 17
                i64.and
                local.set 16
                local.get 6
                i32.const 4
                i32.sub
                local.set 6
                br 0 (;@6;)
              end
              unreachable
            end
            local.get 11
            br_if 1 (;@3;)
            loop  ;; label = @5
              local.get 17
              i64.eqz
              br_if 2 (;@3;)
              i64.const 9223372036854775807
              local.get 17
              i64.clz
              local.tee 16
              i64.shr_u
              local.set 18
              local.get 0
              local.get 6
              local.get 16
              i32.wrap_i64
              i32.const 2
              i32.shl
              i32.add
              i32.const 252
              i32.sub
              local.tee 4
              i32.ne
              if  ;; label = @6
                local.get 4
                f32.load
                local.set 15
                local.get 4
                local.get 0
                f32.load
                f32.store
                local.get 0
                local.get 15
                f32.store
              end
              local.get 17
              local.get 18
              i64.and
              local.set 17
              local.get 0
              i32.const 4
              i32.add
              local.set 0
              br 0 (;@5;)
            end
            unreachable
          end
          local.get 6
          i32.const 4
          i32.add
          local.set 0
        end
        local.get 0
        i32.const 4
        i32.sub
        local.tee 4
        local.get 5
        i32.ne
        if  ;; label = @3
          local.get 5
          local.get 4
          f32.load
          f32.store
        end
        local.get 4
        local.get 14
        f32.store
        local.get 7
        local.get 10
        i32.ge_u
        if  ;; label = @3
          local.get 5
          local.get 4
          call $fn_5987
          local.set 6
          local.get 0
          local.get 1
          call $fn_5987
          if  ;; label = @4
            local.get 4
            local.set 1
            local.get 5
            local.set 0
            local.get 6
            i32.eqz
            br_if 3 (;@1;)
            br 2 (;@2;)
          end
          local.get 6
          br_if 2 (;@1;)
        end
        local.get 5
        local.get 4
        local.get 2
        local.get 12
        call $fn_5991
        i32.const 0
        local.set 3
        br 1 (;@1;)
      end
    end
    local.get 8
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5992
  (func $fn_5992 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    i32.ne
    if  ;; label = @1
      local.get 0
      local.get 1
      local.get 1
      local.get 0
      i32.sub
      i32.const 2
      i32.shr_s
      i32.clz
      i32.const 1
      i32.shl
      i32.const 62
      i32.xor
      i32.const 1
      call $fn_5991
    end)
  ;; Function 5993
  ;; Public source: store_int | match: exact
  ;; Direct call path from pencil_make_webgl_gr_context
  (func $via_make_webgl_gr_context_5993 (type 240) (param i32 i32 i64)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.const 2
              i32.add
              br_table 0 (;@5;) 1 (;@4;) 2 (;@3;) 2 (;@3;) 4 (;@1;) 3 (;@2;) 4 (;@1;)
            end
            local.get 0
            local.get 2
            i64.store8
            return
          end
          local.get 0
          local.get 2
          i64.store16
          return
        end
        local.get 0
        local.get 2
        i64.store32
        return
      end
      local.get 0
      local.get 2
      i64.store
    end)
  ;; Function 5994
  ;; Public source: pop_arg | match: exact
  (func $fn_5994 (type 6) (param i32 i32 i32 i32)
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
                        block  ;; label = @11
                          local.get 1
                          i32.const 9
                          i32.sub
                          br_table 0 (;@11;) 8 (;@3;) 9 (;@2;) 10 (;@1;) 8 (;@3;) 9 (;@2;) 1 (;@10;) 2 (;@9;) 3 (;@8;) 4 (;@7;) 10 (;@1;) 9 (;@2;) 10 (;@1;) 10 (;@1;) 8 (;@3;) 9 (;@2;) 5 (;@6;) 6 (;@5;) 7 (;@4;)
                        end
                        local.get 2
                        local.get 2
                        i32.load
                        local.tee 1
                        i32.const 4
                        i32.add
                        i32.store
                        local.get 0
                        local.get 1
                        i32.load
                        i32.store
                        return
                      end
                      local.get 2
                      local.get 2
                      i32.load
                      local.tee 1
                      i32.const 4
                      i32.add
                      i32.store
                      local.get 0
                      local.get 1
                      i64.load16_s
                      i64.store
                      return
                    end
                    local.get 2
                    local.get 2
                    i32.load
                    local.tee 1
                    i32.const 4
                    i32.add
                    i32.store
                    local.get 0
                    local.get 1
                    i64.load16_u
                    i64.store
                    return
                  end
                  local.get 2
                  local.get 2
                  i32.load
                  local.tee 1
                  i32.const 4
                  i32.add
                  i32.store
                  local.get 0
                  local.get 1
                  i64.load8_s
                  i64.store
                  return
                end
                local.get 2
                local.get 2
                i32.load
                local.tee 1
                i32.const 4
                i32.add
                i32.store
                local.get 0
                local.get 1
                i64.load8_u
                i64.store
                return
              end
              local.get 2
              local.get 2
              i32.load
              i32.const 7
              i32.add
              i32.const -8
              i32.and
              local.tee 1
              i32.const 8
              i32.add
              i32.store
              local.get 0
              local.get 1
              f64.load
              f64.store
              return
            end
            local.get 0
            local.get 2
            local.get 3
            call_indirect (type 2)
          end
          return
        end
        local.get 2
        local.get 2
        i32.load
        local.tee 1
        i32.const 4
        i32.add
        i32.store
        local.get 0
        local.get 1
        i64.load32_s
        i64.store
        return
      end
      local.get 2
      local.get 2
      i32.load
      local.tee 1
      i32.const 4
      i32.add
      i32.store
      local.get 0
      local.get 1
      i64.load32_u
      i64.store
      return
    end
    local.get 2
    local.get 2
    i32.load
    i32.const 7
    i32.add
    i32.const -8
    i32.and
    local.tee 1
    i32.const 8
    i32.add
    i32.store
    local.get 0
    local.get 1
    i64.load
    i64.store)
  ;; Function 5995
  ;; Public source: getint | match: exact
  (func $fn_5995 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.load
    local.tee 3
    i32.load8_s
    i32.const 48
    i32.sub
    local.tee 1
    i32.const 9
    i32.gt_u
    if  ;; label = @1
      i32.const 0
      return
    end
    loop  ;; label = @1
      i32.const -1
      local.set 4
      local.get 2
      i32.const 214748364
      i32.le_u
      if  ;; label = @2
        i32.const -1
        local.get 1
        local.get 2
        i32.const 10
        i32.mul
        local.tee 5
        i32.add
        local.get 1
        local.get 5
        i32.const 2147483647
        i32.xor
        i32.gt_u
        select
        local.set 4
      end
      local.get 0
      local.get 3
      i32.const 1
      i32.add
      local.tee 5
      i32.store
      local.get 3
      i32.load8_s offset=1
      local.get 4
      local.set 2
      local.get 5
      local.set 3
      i32.const 48
      i32.sub
      local.tee 1
      i32.const 10
      i32.lt_u
      br_if 0 (;@1;)
    end
    local.get 2)
  ;; Function 5996
  ;; Public source: printf_core | match: close
  (func $fn_5996 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 8
    global.set 0
    local.get 8
    local.get 1
    i32.store offset=60
    local.get 8
    i32.const 41
    i32.add
    local.set 23
    local.get 8
    i32.const 39
    i32.add
    local.set 24
    local.get 8
    i32.const 40
    i32.add
    local.set 17
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            loop  ;; label = @5
              i32.const 0
              local.set 7
              loop  ;; label = @6
                local.get 1
                local.set 13
                local.get 7
                local.get 14
                i32.const 2147483647
                i32.xor
                i32.gt_s
                br_if 2 (;@4;)
                local.get 7
                local.get 14
                i32.add
                local.set 14
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 1
                        local.tee 7
                        i32.load8_u
                        local.tee 11
                        if  ;; label = @11
                          loop  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 11
                                i32.const 255
                                i32.and
                                local.tee 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 7
                                  local.set 1
                                  br 1 (;@14;)
                                end
                                local.get 1
                                i32.const 37
                                i32.ne
                                br_if 1 (;@13;)
                                local.get 7
                                local.set 11
                                loop  ;; label = @15
                                  local.get 11
                                  i32.load8_u offset=1
                                  i32.const 37
                                  i32.ne
                                  if  ;; label = @16
                                    local.get 11
                                    local.set 1
                                    br 2 (;@14;)
                                  end
                                  local.get 7
                                  i32.const 1
                                  i32.add
                                  local.set 7
                                  local.get 11
                                  i32.load8_u offset=2
                                  local.get 11
                                  i32.const 2
                                  i32.add
                                  local.tee 1
                                  local.set 11
                                  i32.const 37
                                  i32.eq
                                  br_if 0 (;@15;)
                                end
                              end
                              local.get 7
                              local.get 13
                              i32.sub
                              local.tee 7
                              local.get 14
                              i32.const 2147483647
                              i32.xor
                              local.tee 25
                              i32.gt_s
                              br_if 9 (;@4;)
                              local.get 0
                              if  ;; label = @14
                                local.get 0
                                local.get 13
                                local.get 7
                                call $fn_703
                              end
                              local.get 7
                              br_if 7 (;@6;)
                              local.get 8
                              local.get 1
                              i32.store offset=60
                              local.get 1
                              i32.const 1
                              i32.add
                              local.set 7
                              i32.const -1
                              local.set 16
                              block  ;; label = @14
                                local.get 1
                                i32.load8_s offset=1
                                i32.const 48
                                i32.sub
                                local.tee 10
                                i32.const 9
                                i32.gt_u
                                br_if 0 (;@14;)
                                local.get 1
                                i32.load8_u offset=2
                                i32.const 36
                                i32.ne
                                br_if 0 (;@14;)
                                local.get 1
                                i32.const 3
                                i32.add
                                local.set 7
                                i32.const 1
                                local.set 18
                                local.get 10
                                local.set 16
                              end
                              local.get 8
                              local.get 7
                              i32.store offset=60
                              i32.const 0
                              local.set 12
                              block  ;; label = @14
                                local.get 7
                                i32.load8_s
                                local.tee 11
                                i32.const 32
                                i32.sub
                                local.tee 1
                                i32.const 31
                                i32.gt_u
                                if  ;; label = @15
                                  local.get 7
                                  local.set 10
                                  br 1 (;@14;)
                                end
                                local.get 7
                                local.set 10
                                i32.const 1
                                local.get 1
                                i32.shl
                                local.tee 1
                                i32.const 75913
                                i32.and
                                i32.eqz
                                br_if 0 (;@14;)
                                loop  ;; label = @15
                                  local.get 8
                                  local.get 7
                                  i32.const 1
                                  i32.add
                                  local.tee 10
                                  i32.store offset=60
                                  local.get 1
                                  local.get 12
                                  i32.or
                                  local.set 12
                                  local.get 7
                                  i32.load8_s offset=1
                                  local.tee 11
                                  i32.const 32
                                  i32.sub
                                  local.tee 1
                                  i32.const 32
                                  i32.ge_u
                                  br_if 1 (;@14;)
                                  local.get 10
                                  local.set 7
                                  i32.const 1
                                  local.get 1
                                  i32.shl
                                  local.tee 1
                                  i32.const 75913
                                  i32.and
                                  br_if 0 (;@15;)
                                end
                              end
                              block  ;; label = @14
                                local.get 11
                                i32.const 42
                                i32.eq
                                if  ;; label = @15
                                  block (result i32)  ;; label = @16
                                    block  ;; label = @17
                                      local.get 10
                                      i32.load8_s offset=1
                                      i32.const 48
                                      i32.sub
                                      local.tee 1
                                      i32.const 9
                                      i32.gt_u
                                      br_if 0 (;@17;)
                                      local.get 10
                                      i32.load8_u offset=2
                                      i32.const 36
                                      i32.ne
                                      br_if 0 (;@17;)
                                      block (result i32)  ;; label = @18
                                        local.get 0
                                        i32.eqz
                                        if  ;; label = @19
                                          local.get 4
                                          local.get 1
                                          i32.const 2
                                          i32.shl
                                          i32.add
                                          i32.const 10
                                          i32.store
                                          i32.const 0
                                          br 1 (;@18;)
                                        end
                                        local.get 3
                                        local.get 1
                                        i32.const 3
                                        i32.shl
                                        i32.add
                                        i32.load
                                      end
                                      local.set 15
                                      local.get 10
                                      i32.const 3
                                      i32.add
                                      local.set 1
                                      i32.const 1
                                      br 1 (;@16;)
                                    end
                                    local.get 18
                                    br_if 6 (;@10;)
                                    local.get 10
                                    i32.const 1
                                    i32.add
                                    local.set 1
                                    local.get 0
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 8
                                      local.get 1
                                      i32.store offset=60
                                      i32.const 0
                                      local.set 18
                                      i32.const 0
                                      local.set 15
                                      br 3 (;@14;)
                                    end
                                    local.get 2
                                    local.get 2
                                    i32.load
                                    local.tee 7
                                    i32.const 4
                                    i32.add
                                    i32.store
                                    local.get 7
                                    i32.load
                                    local.set 15
                                    i32.const 0
                                  end
                                  local.set 18
                                  local.get 8
                                  local.get 1
                                  i32.store offset=60
                                  local.get 15
                                  i32.const 0
                                  i32.ge_s
                                  br_if 1 (;@14;)
                                  i32.const 0
                                  local.get 15
                                  i32.sub
                                  local.set 15
                                  local.get 12
                                  i32.const 8192
                                  i32.or
                                  local.set 12
                                  br 1 (;@14;)
                                end
                                local.get 8
                                i32.const 60
                                i32.add
                                call $fn_5995
                                local.tee 15
                                i32.const 0
                                i32.lt_s
                                br_if 10 (;@4;)
                                local.get 8
                                i32.load offset=60
                                local.set 1
                              end
                              i32.const 0
                              local.set 7
                              i32.const -1
                              local.set 9
                              block (result i32)  ;; label = @14
                                i32.const 0
                                local.get 1
                                i32.load8_u
                                i32.const 46
                                i32.ne
                                br_if 0 (;@14;)
                                drop
                                local.get 1
                                i32.load8_u offset=1
                                i32.const 42
                                i32.eq
                                if  ;; label = @15
                                  block (result i32)  ;; label = @16
                                    block  ;; label = @17
                                      local.get 1
                                      i32.load8_s offset=2
                                      i32.const 48
                                      i32.sub
                                      local.tee 10
                                      i32.const 9
                                      i32.gt_u
                                      br_if 0 (;@17;)
                                      local.get 1
                                      i32.load8_u offset=3
                                      i32.const 36
                                      i32.ne
                                      br_if 0 (;@17;)
                                      local.get 1
                                      i32.const 4
                                      i32.add
                                      local.set 1
                                      block (result i32)  ;; label = @18
                                        local.get 0
                                        i32.eqz
                                        if  ;; label = @19
                                          local.get 4
                                          local.get 10
                                          i32.const 2
                                          i32.shl
                                          i32.add
                                          i32.const 10
                                          i32.store
                                          i32.const 0
                                          br 1 (;@18;)
                                        end
                                        local.get 3
                                        local.get 10
                                        i32.const 3
                                        i32.shl
                                        i32.add
                                        i32.load
                                      end
                                      br 1 (;@16;)
                                    end
                                    local.get 18
                                    br_if 6 (;@10;)
                                    local.get 1
                                    i32.const 2
                                    i32.add
                                    local.set 1
                                    i32.const 0
                                    local.get 0
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    drop
                                    local.get 2
                                    local.get 2
                                    i32.load
                                    local.tee 10
                                    i32.const 4
                                    i32.add
                                    i32.store
                                    local.get 10
                                    i32.load
                                  end
                                  local.set 9
                                  local.get 8
                                  local.get 1
                                  i32.store offset=60
                                  local.get 9
                                  i32.const 0
                                  i32.ge_s
                                  br 1 (;@14;)
                                end
                                local.get 8
                                local.get 1
                                i32.const 1
                                i32.add
                                i32.store offset=60
                                local.get 8
                                i32.const 60
                                i32.add
                                call $fn_5995
                                local.set 9
                                local.get 8
                                i32.load offset=60
                                local.set 1
                                i32.const 1
                              end
                              local.set 20
                              loop  ;; label = @14
                                local.get 7
                                local.set 21
                                i32.const 28
                                local.set 10
                                local.get 1
                                local.tee 19
                                i32.load8_s
                                local.tee 7
                                i32.const 123
                                i32.sub
                                i32.const -58
                                i32.lt_u
                                br_if 11 (;@3;)
                                local.get 1
                                i32.const 1
                                i32.add
                                local.set 1
                                local.get 21
                                i32.const 58
                                i32.mul
                                local.get 7
                                i32.add
                                i32.const 897407
                                i32.add
                                i32.load8_u
                                local.tee 7
                                i32.const 1
                                i32.sub
                                i32.const 255
                                i32.and
                                i32.const 8
                                i32.lt_u
                                br_if 0 (;@14;)
                              end
                              local.get 8
                              local.get 1
                              i32.store offset=60
                              block  ;; label = @14
                                local.get 7
                                i32.const 27
                                i32.ne
                                if  ;; label = @15
                                  local.get 7
                                  i32.eqz
                                  br_if 12 (;@3;)
                                  local.get 16
                                  i32.const 0
                                  i32.ge_s
                                  if  ;; label = @16
                                    local.get 0
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 4
                                      local.get 16
                                      i32.const 2
                                      i32.shl
                                      i32.add
                                      local.get 7
                                      i32.store
                                      br 12 (;@5;)
                                    end
                                    local.get 8
                                    local.get 3
                                    local.get 16
                                    i32.const 3
                                    i32.shl
                                    i32.add
                                    i64.load
                                    i64.store offset=48
                                    br 2 (;@14;)
                                  end
                                  local.get 0
                                  i32.eqz
                                  br_if 8 (;@7;)
                                  local.get 8
                                  i32.const 48
                                  i32.add
                                  local.get 7
                                  local.get 2
                                  local.get 6
                                  call $fn_5994
                                  br 1 (;@14;)
                                end
                                local.get 16
                                i32.const 0
                                i32.ge_s
                                br_if 11 (;@3;)
                                i32.const 0
                                local.set 7
                                local.get 0
                                i32.eqz
                                br_if 8 (;@6;)
                              end
                              local.get 0
                              i32.load8_u
                              i32.const 32
                              i32.and
                              br_if 11 (;@2;)
                              local.get 12
                              i32.const -65537
                              i32.and
                              local.tee 11
                              local.get 12
                              local.get 12
                              i32.const 8192
                              i32.and
                              select
                              local.set 12
                              i32.const 0
                              local.set 16
                              i32.const 26474
                              local.set 22
                              local.get 17
                              local.set 10
                              block  ;; label = @14
                                block  ;; label = @15
                                  block (result i32)  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                block (result i32)  ;; label = @23
                                                  block  ;; label = @24
                                                    block  ;; label = @25
                                                      block  ;; label = @26
                                                        block  ;; label = @27
                                                          block  ;; label = @28
                                                            block  ;; label = @29
                                                              block  ;; label = @30
                                                                local.get 19
                                                                i32.load8_u
                                                                local.tee 7
                                                                i32.extend8_s
                                                                local.tee 19
                                                                i32.const -45
                                                                i32.and
                                                                local.get 19
                                                                local.get 7
                                                                i32.const 15
                                                                i32.and
                                                                i32.const 3
                                                                i32.eq
                                                                select
                                                                local.get 19
                                                                local.get 21
                                                                select
                                                                local.tee 7
                                                                i32.const 88
                                                                i32.sub
                                                                br_table 4 (;@26;) 22 (;@8;) 22 (;@8;) 22 (;@8;) 22 (;@8;) 22 (;@8;) 22 (;@8;) 22 (;@8;) 22 (;@8;) 16 (;@14;) 22 (;@8;) 9 (;@21;) 6 (;@24;) 16 (;@14;) 16 (;@14;) 16 (;@14;) 22 (;@8;) 6 (;@24;) 22 (;@8;) 22 (;@8;) 22 (;@8;) 22 (;@8;) 2 (;@28;) 5 (;@25;) 3 (;@27;) 22 (;@8;) 22 (;@8;) 10 (;@20;) 22 (;@8;) 1 (;@29;) 22 (;@8;) 22 (;@8;) 4 (;@26;) 0 (;@30;)
                                                              end
                                                              block  ;; label = @30
                                                                local.get 7
                                                                i32.const 65
                                                                i32.sub
                                                                br_table 16 (;@14;) 22 (;@8;) 11 (;@19;) 22 (;@8;) 16 (;@14;) 16 (;@14;) 16 (;@14;) 0 (;@30;)
                                                              end
                                                              local.get 7
                                                              i32.const 83
                                                              i32.eq
                                                              br_if 11 (;@18;)
                                                              br 21 (;@8;)
                                                            end
                                                            local.get 8
                                                            i64.load offset=48
                                                            local.set 26
                                                            i32.const 26474
                                                            br 5 (;@23;)
                                                          end
                                                          i32.const 0
                                                          local.set 7
                                                          block  ;; label = @28
                                                            block  ;; label = @29
                                                              block  ;; label = @30
                                                                block  ;; label = @31
                                                                  block  ;; label = @32
                                                                    block  ;; label = @33
                                                                      block  ;; label = @34
                                                                        local.get 21
                                                                        br_table 0 (;@34;) 1 (;@33;) 2 (;@32;) 3 (;@31;) 4 (;@30;) 28 (;@6;) 5 (;@29;) 6 (;@28;) 28 (;@6;)
                                                                      end
                                                                      local.get 8
                                                                      i32.load offset=48
                                                                      local.get 14
                                                                      i32.store
                                                                      br 27 (;@6;)
                                                                    end
                                                                    local.get 8
                                                                    i32.load offset=48
                                                                    local.get 14
                                                                    i32.store
                                                                    br 26 (;@6;)
                                                                  end
                                                                  local.get 8
                                                                  i32.load offset=48
                                                                  local.get 14
                                                                  i64.extend_i32_s
                                                                  i64.store
                                                                  br 25 (;@6;)
                                                                end
                                                                local.get 8
                                                                i32.load offset=48
                                                                local.get 14
                                                                i32.store16
                                                                br 24 (;@6;)
                                                              end
                                                              local.get 8
                                                              i32.load offset=48
                                                              local.get 14
                                                              i32.store8
                                                              br 23 (;@6;)
                                                            end
                                                            local.get 8
                                                            i32.load offset=48
                                                            local.get 14
                                                            i32.store
                                                            br 22 (;@6;)
                                                          end
                                                          local.get 8
                                                          i32.load offset=48
                                                          local.get 14
                                                          i64.extend_i32_s
                                                          i64.store
                                                          br 21 (;@6;)
                                                        end
                                                        i32.const 8
                                                        local.get 9
                                                        local.get 9
                                                        i32.const 8
                                                        i32.le_u
                                                        select
                                                        local.set 9
                                                        local.get 12
                                                        i32.const 8
                                                        i32.or
                                                        local.set 12
                                                        i32.const 120
                                                        local.set 7
                                                      end
                                                      local.get 17
                                                      local.set 1
                                                      local.get 7
                                                      i32.const 32
                                                      i32.and
                                                      local.set 13
                                                      local.get 8
                                                      i64.load offset=48
                                                      local.tee 26
                                                      local.tee 27
                                                      i64.const 0
                                                      i64.ne
                                                      if  ;; label = @26
                                                        loop  ;; label = @27
                                                          local.get 1
                                                          i32.const 1
                                                          i32.sub
                                                          local.tee 1
                                                          local.get 27
                                                          i32.wrap_i64
                                                          i32.const 15
                                                          i32.and
                                                          i32.load8_u offset=897936
                                                          local.get 13
                                                          i32.or
                                                          i32.store8
                                                          local.get 27
                                                          i64.const 4
                                                          i64.shr_u
                                                          local.tee 27
                                                          i64.const 0
                                                          i64.ne
                                                          br_if 0 (;@27;)
                                                        end
                                                      end
                                                      local.get 1
                                                      local.set 13
                                                      local.get 26
                                                      i64.eqz
                                                      br_if 3 (;@22;)
                                                      local.get 12
                                                      i32.const 8
                                                      i32.and
                                                      i32.eqz
                                                      br_if 3 (;@22;)
                                                      local.get 7
                                                      i32.const 4
                                                      i32.shr_u
                                                      i32.const 26474
                                                      i32.add
                                                      local.set 22
                                                      i32.const 2
                                                      local.set 16
                                                      br 3 (;@22;)
                                                    end
                                                    local.get 17
                                                    local.set 1
                                                    local.get 8
                                                    i64.load offset=48
                                                    local.tee 26
                                                    local.tee 27
                                                    i64.const 0
                                                    i64.ne
                                                    if  ;; label = @25
                                                      loop  ;; label = @26
                                                        local.get 1
                                                        i32.const 1
                                                        i32.sub
                                                        local.tee 1
                                                        local.get 27
                                                        i32.wrap_i64
                                                        i32.const 7
                                                        i32.and
                                                        i32.const 48
                                                        i32.or
                                                        i32.store8
                                                        local.get 27
                                                        i64.const 3
                                                        i64.shr_u
                                                        local.tee 27
                                                        i64.const 0
                                                        i64.ne
                                                        br_if 0 (;@26;)
                                                      end
                                                    end
                                                    local.get 1
                                                    local.set 13
                                                    local.get 12
                                                    i32.const 8
                                                    i32.and
                                                    i32.eqz
                                                    br_if 2 (;@22;)
                                                    local.get 9
                                                    local.get 23
                                                    local.get 1
                                                    i32.sub
                                                    local.tee 1
                                                    local.get 1
                                                    local.get 9
                                                    i32.lt_s
                                                    select
                                                    local.set 9
                                                    br 2 (;@22;)
                                                  end
                                                  local.get 8
                                                  i64.load offset=48
                                                  local.tee 26
                                                  i64.const 0
                                                  i64.lt_s
                                                  if  ;; label = @24
                                                    local.get 8
                                                    i64.const 0
                                                    local.get 26
                                                    i64.sub
                                                    local.tee 26
                                                    i64.store offset=48
                                                    i32.const 1
                                                    local.set 16
                                                    i32.const 26474
                                                    br 1 (;@23;)
                                                  end
                                                  local.get 12
                                                  i32.const 2048
                                                  i32.and
                                                  if  ;; label = @24
                                                    i32.const 1
                                                    local.set 16
                                                    i32.const 26475
                                                    br 1 (;@23;)
                                                  end
                                                  i32.const 26476
                                                  i32.const 26474
                                                  local.get 12
                                                  i32.const 1
                                                  i32.and
                                                  local.tee 16
                                                  select
                                                end
                                                local.set 22
                                                local.get 26
                                                local.get 17
                                                call $fn_1820
                                                local.set 13
                                              end
                                              local.get 20
                                              local.get 9
                                              i32.const 0
                                              i32.lt_s
                                              i32.and
                                              br_if 17 (;@4;)
                                              local.get 12
                                              i32.const -65537
                                              i32.and
                                              local.get 12
                                              local.get 20
                                              select
                                              local.set 12
                                              block  ;; label = @22
                                                local.get 26
                                                i64.const 0
                                                i64.ne
                                                br_if 0 (;@22;)
                                                local.get 9
                                                br_if 0 (;@22;)
                                                local.get 17
                                                local.set 13
                                                i32.const 0
                                                local.set 9
                                                br 14 (;@8;)
                                              end
                                              local.get 9
                                              local.get 26
                                              i64.eqz
                                              local.get 17
                                              local.get 13
                                              i32.sub
                                              i32.add
                                              local.tee 1
                                              local.get 1
                                              local.get 9
                                              i32.lt_s
                                              select
                                              local.set 9
                                              br 13 (;@8;)
                                            end
                                            local.get 8
                                            i32.load8_u offset=48
                                            local.set 7
                                            br 11 (;@9;)
                                          end
                                          local.get 8
                                          i32.load offset=48
                                          local.tee 1
                                          i32.const 109284
                                          local.get 1
                                          select
                                          local.tee 13
                                          i32.const 0
                                          i32.const 2147483647
                                          local.get 9
                                          local.get 9
                                          i32.const 2147483647
                                          i32.ge_u
                                          select
                                          local.tee 7
                                          call $fn_471
                                          local.tee 1
                                          local.get 13
                                          i32.sub
                                          local.get 7
                                          local.get 1
                                          select
                                          local.tee 1
                                          local.get 13
                                          i32.add
                                          local.set 10
                                          local.get 9
                                          i32.const 0
                                          i32.ge_s
                                          if  ;; label = @20
                                            local.get 11
                                            local.set 12
                                            local.get 1
                                            local.set 9
                                            br 12 (;@8;)
                                          end
                                          local.get 11
                                          local.set 12
                                          local.get 1
                                          local.set 9
                                          local.get 10
                                          i32.load8_u
                                          br_if 15 (;@4;)
                                          br 11 (;@8;)
                                        end
                                        local.get 8
                                        i64.load offset=48
                                        local.tee 27
                                        i64.const 0
                                        i64.ne
                                        br_if 1 (;@17;)
                                        i32.const 0
                                        local.set 7
                                        br 9 (;@9;)
                                      end
                                      local.get 9
                                      if  ;; label = @18
                                        local.get 8
                                        i32.load offset=48
                                        br 2 (;@16;)
                                      end
                                      i32.const 0
                                      local.set 7
                                      local.get 0
                                      i32.const 32
                                      local.get 15
                                      i32.const 0
                                      local.get 12
                                      call $fn_737
                                      br 2 (;@15;)
                                    end
                                    local.get 8
                                    i32.const 0
                                    i32.store offset=12
                                    local.get 8
                                    local.get 27
                                    i64.store32 offset=8
                                    local.get 8
                                    local.get 8
                                    i32.const 8
                                    i32.add
                                    local.tee 7
                                    i32.store offset=48
                                    i32.const -1
                                    local.set 9
                                    local.get 7
                                  end
                                  local.set 11
                                  i32.const 0
                                  local.set 7
                                  loop  ;; label = @16
                                    block  ;; label = @17
                                      local.get 11
                                      i32.load
                                      local.tee 13
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      local.get 8
                                      i32.const 4
                                      i32.add
                                      local.get 13
                                      call $fn_2704
                                      local.tee 13
                                      i32.const 0
                                      i32.lt_s
                                      br_if 15 (;@2;)
                                      local.get 13
                                      local.get 9
                                      local.get 7
                                      i32.sub
                                      i32.gt_u
                                      br_if 0 (;@17;)
                                      local.get 11
                                      i32.const 4
                                      i32.add
                                      local.set 11
                                      local.get 7
                                      local.get 13
                                      i32.add
                                      local.tee 7
                                      local.get 9
                                      i32.lt_u
                                      br_if 1 (;@16;)
                                    end
                                  end
                                  i32.const 61
                                  local.set 10
                                  local.get 7
                                  i32.const 0
                                  i32.lt_s
                                  br_if 12 (;@3;)
                                  local.get 0
                                  i32.const 32
                                  local.get 15
                                  local.get 7
                                  local.get 12
                                  call $fn_737
                                  local.get 7
                                  i32.eqz
                                  if  ;; label = @16
                                    i32.const 0
                                    local.set 7
                                    br 1 (;@15;)
                                  end
                                  i32.const 0
                                  local.set 10
                                  local.get 8
                                  i32.load offset=48
                                  local.set 11
                                  loop  ;; label = @16
                                    local.get 11
                                    i32.load
                                    local.tee 13
                                    i32.eqz
                                    br_if 1 (;@15;)
                                    local.get 8
                                    i32.const 4
                                    i32.add
                                    local.tee 9
                                    local.get 13
                                    call $fn_2704
                                    local.tee 13
                                    local.get 10
                                    i32.add
                                    local.tee 10
                                    local.get 7
                                    i32.gt_u
                                    br_if 1 (;@15;)
                                    local.get 0
                                    local.get 9
                                    local.get 13
                                    call $fn_703
                                    local.get 11
                                    i32.const 4
                                    i32.add
                                    local.set 11
                                    local.get 7
                                    local.get 10
                                    i32.gt_u
                                    br_if 0 (;@16;)
                                  end
                                end
                                local.get 0
                                i32.const 32
                                local.get 15
                                local.get 7
                                local.get 12
                                i32.const 8192
                                i32.xor
                                call $fn_737
                                local.get 15
                                local.get 7
                                local.get 7
                                local.get 15
                                i32.lt_s
                                select
                                local.set 7
                                br 8 (;@6;)
                              end
                              local.get 20
                              local.get 9
                              i32.const 0
                              i32.lt_s
                              i32.and
                              br_if 9 (;@4;)
                              i32.const 61
                              local.set 10
                              local.get 0
                              local.get 8
                              f64.load offset=48
                              local.get 15
                              local.get 9
                              local.get 12
                              local.get 7
                              local.get 5
                              call_indirect (type 151)
                              local.tee 7
                              i32.const 0
                              i32.ge_s
                              br_if 7 (;@6;)
                              br 10 (;@3;)
                            end
                            local.get 7
                            i32.load8_u offset=1
                            local.set 11
                            local.get 7
                            i32.const 1
                            i32.add
                            local.set 7
                            br 0 (;@12;)
                          end
                          unreachable
                        end
                        local.get 0
                        br_if 9 (;@1;)
                        local.get 18
                        i32.eqz
                        br_if 3 (;@7;)
                        i32.const 1
                        local.set 7
                        loop  ;; label = @11
                          local.get 4
                          local.get 7
                          i32.const 2
                          i32.shl
                          i32.add
                          i32.load
                          local.tee 0
                          if  ;; label = @12
                            local.get 3
                            local.get 7
                            i32.const 3
                            i32.shl
                            i32.add
                            local.get 0
                            local.get 2
                            local.get 6
                            call $fn_5994
                            i32.const 1
                            local.set 14
                            local.get 7
                            i32.const 1
                            i32.add
                            local.tee 7
                            i32.const 10
                            i32.ne
                            br_if 1 (;@11;)
                            br 11 (;@1;)
                          end
                        end
                        local.get 7
                        i32.const 10
                        i32.ge_u
                        if  ;; label = @11
                          i32.const 1
                          local.set 14
                          br 10 (;@1;)
                        end
                        loop  ;; label = @11
                          local.get 4
                          local.get 7
                          i32.const 2
                          i32.shl
                          i32.add
                          i32.load
                          br_if 1 (;@10;)
                          i32.const 1
                          local.set 14
                          local.get 7
                          i32.const 1
                          i32.add
                          local.tee 7
                          i32.const 10
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        br 9 (;@1;)
                      end
                      i32.const 28
                      local.set 10
                      br 6 (;@3;)
                    end
                    local.get 8
                    local.get 7
                    i32.store8 offset=39
                    i32.const 1
                    local.set 9
                    local.get 24
                    local.set 13
                    local.get 11
                    local.set 12
                  end
                  local.get 9
                  local.get 10
                  local.get 13
                  i32.sub
                  local.tee 11
                  local.get 9
                  local.get 11
                  i32.gt_s
                  select
                  local.tee 1
                  local.get 16
                  i32.const 2147483647
                  i32.xor
                  i32.gt_s
                  br_if 3 (;@4;)
                  i32.const 61
                  local.set 10
                  local.get 15
                  local.get 1
                  local.get 16
                  i32.add
                  local.tee 9
                  local.get 9
                  local.get 15
                  i32.lt_s
                  select
                  local.tee 7
                  local.get 25
                  i32.gt_u
                  br_if 4 (;@3;)
                  local.get 0
                  i32.const 32
                  local.get 7
                  local.get 9
                  local.get 12
                  call $fn_737
                  local.get 0
                  local.get 22
                  local.get 16
                  call $fn_703
                  local.get 0
                  i32.const 48
                  local.get 7
                  local.get 9
                  local.get 12
                  i32.const 65536
                  i32.xor
                  call $fn_737
                  local.get 0
                  i32.const 48
                  local.get 1
                  local.get 11
                  i32.const 0
                  call $fn_737
                  local.get 0
                  local.get 13
                  local.get 11
                  call $fn_703
                  local.get 0
                  i32.const 32
                  local.get 7
                  local.get 9
                  local.get 12
                  i32.const 8192
                  i32.xor
                  call $fn_737
                  local.get 8
                  i32.load offset=60
                  local.set 1
                  br 1 (;@6;)
                end
              end
            end
            i32.const 0
            local.set 14
            br 3 (;@1;)
          end
          i32.const 61
          local.set 10
        end
        i32.const 1870720
        local.get 10
        i32.store
      end
      i32.const -1
      local.set 14
    end
    local.get 8
    i32.const -64
    i32.sub
    global.set 0
    local.get 14)
  ;; Function 5997
  ;; Public source: tanhf | match: exact
  (func $fn_5997 (type 52) (param f32) (result f32)
    (local f32 i32)
    block  ;; label = @1
      local.get 0
      f32.abs
      local.tee 1
      i32.reinterpret_f32
      local.tee 2
      i32.const 1057791829
      i32.ge_u
      if  ;; label = @2
        local.get 2
        i32.const 1092616193
        i32.ge_u
        if  ;; label = @3
          f32.const 0x0p+0 (;=0;)
          local.get 1
          f32.div
          f32.const 0x1p+0 (;=1;)
          f32.add
          local.set 1
          br 2 (;@1;)
        end
        f32.const 0x1p+0 (;=1;)
        f32.const 0x1p+1 (;=2;)
        local.get 1
        local.get 1
        f32.add
        call $fn_3653
        f32.const 0x1p+1 (;=2;)
        f32.add
        f32.div
        f32.sub
        local.set 1
        br 1 (;@1;)
      end
      local.get 2
      i32.const 1048757625
      i32.ge_u
      if  ;; label = @2
        local.get 1
        local.get 1
        f32.add
        call $fn_3653
        local.tee 1
        local.get 1
        f32.const 0x1p+1 (;=2;)
        f32.add
        f32.div
        local.set 1
        br 1 (;@1;)
      end
      local.get 2
      i32.const 8388608
      i32.lt_u
      br_if 0 (;@1;)
      local.get 1
      f32.const -0x1p+1 (;=-2;)
      f32.mul
      call $fn_3653
      local.tee 1
      f32.neg
      local.get 1
      f32.const 0x1p+1 (;=2;)
      f32.add
      f32.div
      local.set 1
    end
    local.get 1
    f32.neg
    local.get 1
    local.get 0
    i32.reinterpret_f32
    i32.const 0
    i32.lt_s
    select)
  ;; Function 5998
  ;; Public source: __tan | match: exact
  (func $fn_5998 (type 130) (param f64 f64 i32) (result f64)
    (local f64 f64 i64 i32 i32)
    local.get 0
    i64.reinterpret_f64
    local.tee 5
    i64.const 9223372002495037440
    i64.and
    i64.const 4604249089280835585
    i64.lt_u
    local.tee 6
    i32.eqz
    if  ;; label = @1
      f64.const 0x1.921fb54442d18p-1 (;=0.785398;)
      local.get 0
      f64.abs
      f64.sub
      f64.const 0x1.1a62633145c07p-55 (;=3.06162e-17;)
      local.get 1
      local.get 1
      f64.neg
      local.get 5
      i64.const 0
      i64.ge_s
      local.tee 7
      select
      f64.sub
      f64.add
      local.set 0
      f64.const 0x0p+0 (;=0;)
      local.set 1
    end
    local.get 0
    local.get 0
    local.get 0
    local.get 0
    f64.mul
    local.tee 4
    f64.mul
    local.tee 3
    f64.const 0x1.5555555555563p-2 (;=0.333333;)
    f64.mul
    local.get 4
    local.get 3
    local.get 4
    local.get 4
    f64.mul
    local.tee 3
    local.get 3
    local.get 3
    local.get 3
    local.get 3
    f64.const -0x1.375cbdb605373p-16 (;=-1.85586e-05;)
    f64.mul
    f64.const 0x1.47e88a03792a6p-14 (;=7.81794e-05;)
    f64.add
    f64.mul
    f64.const 0x1.344d8f2f26501p-11 (;=0.000588041;)
    f64.add
    f64.mul
    f64.const 0x1.d6d22c9560328p-9 (;=0.00359208;)
    f64.add
    f64.mul
    f64.const 0x1.664f48406d637p-6 (;=0.0218695;)
    f64.add
    f64.mul
    f64.const 0x1.111111110fe7ap-3 (;=0.133333;)
    f64.add
    local.get 4
    local.get 3
    local.get 3
    local.get 3
    local.get 3
    local.get 3
    f64.const 0x1.b2a7074bf7ad4p-16 (;=2.59073e-05;)
    f64.mul
    f64.const 0x1.2b80f32f0a7e9p-14 (;=7.14072e-05;)
    f64.add
    f64.mul
    f64.const 0x1.026f71a8d1068p-12 (;=0.000246463;)
    f64.add
    f64.mul
    f64.const 0x1.7dbc8fee08315p-10 (;=0.00145621;)
    f64.add
    f64.mul
    f64.const 0x1.226e3e96e8493p-7 (;=0.00886324;)
    f64.add
    f64.mul
    f64.const 0x1.ba1ba1bb341fep-5 (;=0.0539683;)
    f64.add
    f64.mul
    f64.add
    f64.mul
    local.get 1
    f64.add
    f64.mul
    local.get 1
    f64.add
    f64.add
    local.tee 3
    f64.add
    local.set 1
    local.get 6
    i32.eqz
    if  ;; label = @1
      i32.const 1
      local.get 2
      i32.const 1
      i32.shl
      i32.sub
      f64.convert_i32_s
      local.tee 4
      local.get 0
      local.get 3
      local.get 1
      local.get 1
      f64.mul
      local.get 1
      local.get 4
      f64.add
      f64.div
      f64.sub
      f64.add
      local.tee 0
      local.get 0
      f64.add
      f64.sub
      local.tee 0
      local.get 0
      f64.neg
      local.get 7
      select
      return
    end
    local.get 2
    if (result f64)  ;; label = @1
      f64.const -0x1p+0 (;=-1;)
      local.get 1
      f64.div
      local.tee 4
      local.get 4
      i64.reinterpret_f64
      i64.const -4294967296
      i64.and
      f64.reinterpret_i64
      local.tee 4
      local.get 3
      local.get 1
      i64.reinterpret_f64
      i64.const -4294967296
      i64.and
      f64.reinterpret_i64
      local.tee 1
      local.get 0
      f64.sub
      f64.sub
      f64.mul
      local.get 4
      local.get 1
      f64.mul
      f64.const 0x1p+0 (;=1;)
      f64.add
      f64.add
      f64.mul
      local.get 4
      f64.add
    else
      local.get 1
    end)
  ;; Function 5999
  ;; Public source: scalbnl | match: likely
  (func $fn_5999 (type 103) (param i32 i64 i64 i32)
    (local i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 3
      i32.const 16384
      i32.ge_s
      if  ;; label = @2
        local.get 4
        i32.const 32
        i32.add
        local.get 1
        local.get 2
        i64.const 0
        i64.const 9222809086901354496
        call $fn_480
        local.get 4
        i64.load offset=40
        local.set 2
        local.get 4
        i64.load offset=32
        local.set 1
        local.get 3
        i32.const 32767
        i32.lt_u
        if  ;; label = @3
          local.get 3
          i32.const 16383
          i32.sub
          local.set 3
          br 2 (;@1;)
        end
        local.get 4
        i32.const 16
        i32.add
        local.get 1
        local.get 2
        i64.const 0
        i64.const 9222809086901354496
        call $fn_480
        i32.const 49149
        local.get 3
        local.get 3
        i32.const 49149
        i32.ge_u
        select
        i32.const 32766
        i32.sub
        local.set 3
        local.get 4
        i64.load offset=24
        local.set 2
        local.get 4
        i64.load offset=16
        local.set 1
        br 1 (;@1;)
      end
      local.get 3
      i32.const -16383
      i32.gt_s
      br_if 0 (;@1;)
      local.get 4
      i32.const -64
      i32.sub
      local.get 1
      local.get 2
      i64.const 0
      i64.const 32088147345014784
      call $fn_480
      local.get 4
      i64.load offset=72
      local.set 2
      local.get 4
      i64.load offset=64
      local.set 1
      local.get 3
      i32.const -32652
      i32.gt_u
      if  ;; label = @2
        local.get 3
        i32.const 16269
        i32.add
        local.set 3
        br 1 (;@1;)
      end
      local.get 4
      i32.const 48
      i32.add
      local.get 1
      local.get 2
      i64.const 0
      i64.const 32088147345014784
      call $fn_480
      i32.const -48920
      local.get 3
      local.get 3
      i32.const -48920
      i32.le_u
      select
      i32.const 32538
      i32.add
      local.set 3
      local.get 4
      i64.load offset=56
      local.set 2
      local.get 4
      i64.load offset=48
      local.set 1
    end
    local.get 4
    local.get 1
    local.get 2
    i64.const 0
    local.get 3
    i32.const 16383
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    call $fn_480
    local.get 0
    local.get 4
    v128.load
    v128.store align=8
    local.get 4
    i32.const 80
    i32.add
    global.set 0)

  ;; Function 11200
  ;; Public source: std::__2::basic_streambuf<char, std::__2::char_traits<char>>::xsgetn(char*, long) | match: close
  ;; Initial table slot: 9064
  (func $fn_11200 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    loop  ;; label = @1
      block  ;; label = @2
        local.get 2
        local.get 4
        i32.le_s
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 0
          i32.load offset=12
          local.tee 5
          local.get 0
          i32.load offset=16
          local.tee 3
          i32.lt_u
          if  ;; label = @4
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
            if (result i32)  ;; label = @5
              local.get 3
              if  ;; label = @6
                local.get 1
                local.get 5
                local.get 3
                memory.copy
              end
              local.get 0
              i32.load offset=12
            else
              local.get 5
            end
            local.get 3
            i32.add
            i32.store offset=12
            br 1 (;@3;)
          end
          local.get 0
          local.get 0
          i32.load
          i32.load offset=40
          call_indirect (type 1)
          local.tee 3
          i32.const -1
          i32.eq
          br_if 1 (;@2;)
          local.get 1
          local.get 3
          i32.store8
          i32.const 1
          local.set 3
        end
        local.get 1
        local.get 3
        i32.add
        local.set 1
        local.get 3
        local.get 4
        i32.add
        local.set 4
        br 1 (;@1;)
      end
    end
    local.get 4)
  ;; Function 11201
  ;; Public source: std::__2::basic_streambuf<char, std::__2::char_traits<char>>::seekpos(std::__2::fpos<__mbstate_t>, unsigned int) | match: exact
  ;; Initial table slot: 9061
  (func $fn_11201 (type 6) (param i32 i32 i32 i32)
    local.get 0
    i64.const -1
    i64.store offset=8
    local.get 0
    i64.const 0
    i64.store)
  ;; Function 11202
  ;; Public source: std::__2::basic_streambuf<char, std::__2::char_traits<char>>::seekoff(long long, std::__2::ios_base::seekdir, unsigned int) | match: exact
  ;; Initial table slot: 9060
  (func $fn_11202 (type 118) (param i32 i32 i64 i32 i32)
    local.get 0
    i64.const -1
    i64.store offset=8
    local.get 0
    i64.const 0
    i64.store)
  ;; Function 11203
  ;; Public source: std::__2::basic_streambuf<char, std::__2::char_traits<char>>::setbuf(char*, long) | match: exact
  ;; Initial table slot: 9059
  (func $fn_11203 (type 5) (param i32 i32 i32) (result i32)
    local.get 0)
  ;; Function 11204
  ;; Public source: std::__2::basic_streambuf<char, std::__2::char_traits<char>>::~basic_streambuf() | match: likely
  ;; Initial table slot: 9057
  (func $fn_11204 (type 0) (param i32)
    local.get 0
    call $fn_1819
    call $free)
  ;; Function 11205
  ;; Public source: portable::lowp::debug_g_255(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 838
  (func $fn_11205 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
    local.get 4
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.min_u
    i32.const 8
    i16x8.shl
    local.tee 12
    i32x4.extend_high_i16x8_u
    v128.const i32x4 0xff000000 0xff000000 0xff000000 0xff000000
    v128.or
    v128.store offset=16 align=4
    local.get 11
    local.get 12
    i32x4.extend_low_i16x8_u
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
  ;; Function 11206
  ;; Public source: portable::lowp::debug_r_255(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 837
  (func $fn_11206 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
    local.get 3
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.min_u
    local.tee 12
    i32x4.extend_high_i16x8_u
    v128.const i32x4 0xff000000 0xff000000 0xff000000 0xff000000
    v128.or
    v128.store offset=16 align=4
    local.get 11
    local.get 12
    i32x4.extend_low_i16x8_u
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
  ;; Function 11207
  ;; Initial table slot: 836
  (func $fn_11207 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
    local.get 6
    i8x16.shuffle 1 0 3 2 5 4 7 6 9 8 11 10 13 12 15 14
    local.tee 12
    i32x4.extend_high_i16x8_u
    v128.store offset=16 align=4
    local.get 11
    local.get 12
    i32x4.extend_low_i16x8_u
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
  ;; Function 11208
  ;; Public source: string_read | match: exact
  ;; Initial table slot: 9034
  (func $fn_11208 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 1
    local.get 0
    i32.load offset=84
    local.tee 1
    local.get 1
    i32.const 0
    local.get 2
    i32.const 256
    i32.add
    local.tee 3
    call $fn_471
    local.tee 4
    local.get 1
    i32.sub
    local.get 3
    local.get 4
    select
    local.tee 3
    local.get 2
    local.get 2
    local.get 3
    i32.gt_u
    select
    local.tee 2
    call $fn_1063
    local.get 0
    local.get 1
    local.get 3
    i32.add
    local.tee 3
    i32.store offset=84
    local.get 0
    local.get 3
    i32.store offset=8
    local.get 0
    local.get 1
    local.get 2
    i32.add
    i32.store offset=4
    local.get 2)
  ;; Function 11209
  ;; Public source: sn_write | match: exact
  ;; Initial table slot: 9033
  (func $fn_11209 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=84
    local.tee 3
    i32.load
    local.set 5
    local.get 3
    i32.load offset=4
    local.tee 4
    local.get 0
    i32.load offset=20
    local.get 0
    i32.load offset=28
    local.tee 7
    i32.sub
    local.tee 6
    local.get 4
    local.get 6
    i32.lt_u
    select
    local.tee 6
    if  ;; label = @1
      local.get 5
      local.get 7
      local.get 6
      call $fn_1063
      local.get 3
      local.get 3
      i32.load
      local.get 6
      i32.add
      local.tee 5
      i32.store
      local.get 3
      local.get 3
      i32.load offset=4
      local.get 6
      i32.sub
      local.tee 4
      i32.store offset=4
    end
    local.get 4
    local.get 2
    local.get 2
    local.get 4
    i32.gt_u
    select
    local.tee 4
    if  ;; label = @1
      local.get 5
      local.get 1
      local.get 4
      call $fn_1063
      local.get 3
      local.get 3
      i32.load
      local.get 4
      i32.add
      local.tee 5
      i32.store
      local.get 3
      local.get 3
      i32.load offset=4
      local.get 4
      i32.sub
      i32.store offset=4
    end
    local.get 5
    i32.const 0
    i32.store8
    local.get 0
    local.get 0
    i32.load offset=44
    local.tee 1
    i32.store offset=28
    local.get 0
    local.get 1
    i32.store offset=20
    local.get 2)
  ;; Function 11210
  ;; Public source: pop_arg_long_double | match: exact
  ;; Initial table slot: 9036
  (func $fn_11210 (type 2) (param i32 i32)
    local.get 1
    local.get 1
    i32.load
    i32.const 7
    i32.add
    i32.const -8
    i32.and
    local.tee 1
    i32.const 16
    i32.add
    i32.store
    local.get 0
    local.get 1
    i64.load
    local.get 1
    i64.load offset=8
    call $fn_3671
    f64.store)
  ;; Function 11211
  ;; Initial table slot: 9035
  (func $fn_11211 (type 151) (param i32 f64 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f64 i64 i64 i64)
    global.get 0
    i32.const 560
    i32.sub
    local.tee 12
    global.set 0
    local.get 12
    i32.const 0
    i32.store offset=44
    block  ;; label = @1
      local.get 1
      i64.reinterpret_f64
      local.tee 25
      i64.const 0
      i64.lt_s
      if  ;; label = @2
        i32.const 1
        local.set 16
        i32.const 26484
        local.set 20
        local.get 1
        f64.neg
        local.tee 1
        i64.reinterpret_f64
        local.set 25
        br 1 (;@1;)
      end
      local.get 4
      i32.const 2048
      i32.and
      if  ;; label = @2
        i32.const 1
        local.set 16
        i32.const 26487
        local.set 20
        br 1 (;@1;)
      end
      i32.const 26490
      i32.const 26485
      local.get 4
      i32.const 1
      i32.and
      local.tee 16
      select
      local.set 20
      local.get 16
      i32.eqz
      local.set 23
    end
    block  ;; label = @1
      local.get 25
      i64.const 9218868437227405312
      i64.and
      i64.const 9218868437227405312
      i64.eq
      if  ;; label = @2
        local.get 0
        i32.const 32
        local.get 2
        local.get 16
        i32.const 3
        i32.add
        local.tee 6
        local.get 4
        i32.const -65537
        i32.and
        call $fn_737
        local.get 0
        local.get 20
        local.get 16
        call $fn_703
        local.get 0
        i32.const 49545
        i32.const 75919
        local.get 5
        i32.const 32
        i32.and
        local.tee 3
        select
        i32.const 57674
        i32.const 77915
        local.get 3
        select
        local.get 1
        local.get 1
        f64.ne
        select
        i32.const 3
        call $fn_703
        local.get 0
        i32.const 32
        local.get 2
        local.get 6
        local.get 4
        i32.const 8192
        i32.xor
        call $fn_737
        local.get 2
        local.get 6
        local.get 2
        local.get 6
        i32.gt_s
        select
        local.set 13
        br 1 (;@1;)
      end
      local.get 12
      i32.const 16
      i32.add
      local.set 17
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            local.get 12
            i32.const 44
            i32.add
            call $fn_6015
            local.tee 1
            local.get 1
            f64.add
            local.tee 1
            f64.const 0x0p+0 (;=0;)
            f64.ne
            if  ;; label = @5
              local.get 12
              local.get 12
              i32.load offset=44
              local.tee 6
              i32.const 1
              i32.sub
              i32.store offset=44
              local.get 5
              i32.const 32
              i32.or
              local.tee 21
              i32.const 97
              i32.ne
              br_if 1 (;@4;)
              br 3 (;@2;)
            end
            local.get 5
            i32.const 32
            i32.or
            local.tee 21
            i32.const 97
            i32.eq
            br_if 2 (;@2;)
            local.get 12
            i32.load offset=44
            local.set 11
            br 1 (;@3;)
          end
          local.get 12
          local.get 6
          i32.const 29
          i32.sub
          local.tee 11
          i32.store offset=44
          local.get 1
          f64.const 0x1p+28 (;=2.68435e+08;)
          f64.mul
          local.set 1
        end
        i32.const 6
        local.get 3
        local.get 3
        i32.const 0
        i32.lt_s
        select
        local.set 10
        local.get 12
        i32.const 48
        i32.add
        i32.const 288
        i32.const 0
        local.get 11
        i32.const 0
        i32.ge_s
        select
        i32.add
        local.tee 14
        local.set 7
        loop  ;; label = @3
          local.get 7
          local.get 1
          i32.trunc_sat_f64_u
          local.tee 3
          i32.store
          local.get 7
          i32.const 4
          i32.add
          local.set 7
          local.get 1
          local.get 3
          f64.convert_i32_u
          f64.sub
          f64.const 0x1.dcd65p+29 (;=1e+09;)
          f64.mul
          local.tee 1
          f64.const 0x0p+0 (;=0;)
          f64.ne
          br_if 0 (;@3;)
        end
        block  ;; label = @3
          local.get 11
          i32.const 0
          i32.le_s
          if  ;; label = @4
            local.get 11
            local.set 9
            local.get 7
            local.set 6
            local.get 14
            local.set 8
            br 1 (;@3;)
          end
          local.get 14
          local.set 8
          local.get 11
          local.set 9
          loop  ;; label = @4
            i32.const 29
            local.get 9
            local.get 9
            i32.const 29
            i32.ge_u
            select
            local.set 3
            block  ;; label = @5
              local.get 7
              i32.const 4
              i32.sub
              local.tee 6
              local.get 8
              i32.lt_u
              br_if 0 (;@5;)
              local.get 3
              i64.extend_i32_u
              local.set 27
              i64.const 0
              local.set 25
              loop  ;; label = @6
                local.get 6
                local.get 6
                i64.load32_u
                local.get 27
                i64.shl
                local.get 25
                i64.add
                local.tee 26
                local.get 26
                i64.const 1000000000
                i64.div_u
                local.tee 25
                i64.const 3294967296
                i64.mul
                i64.add
                i64.store32
                local.get 6
                i32.const 4
                i32.sub
                local.tee 6
                local.get 8
                i32.ge_u
                br_if 0 (;@6;)
              end
              local.get 26
              i64.const 1000000000
              i64.lt_u
              br_if 0 (;@5;)
              local.get 8
              i32.const 4
              i32.sub
              local.tee 8
              local.get 25
              i64.store32
            end
            loop  ;; label = @5
              local.get 8
              local.get 7
              local.tee 6
              i32.lt_u
              if  ;; label = @6
                local.get 6
                i32.const 4
                i32.sub
                local.tee 7
                i32.load
                i32.eqz
                br_if 1 (;@5;)
              end
            end
            local.get 12
            local.get 12
            i32.load offset=44
            local.get 3
            i32.sub
            local.tee 9
            i32.store offset=44
            local.get 6
            local.set 7
            local.get 9
            i32.const 0
            i32.gt_s
            br_if 0 (;@4;)
          end
        end
        local.get 9
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 10
          i32.const 25
          i32.add
          i32.const 9
          i32.div_u
          i32.const 1
          i32.add
          local.set 18
          local.get 21
          i32.const 102
          i32.eq
          local.set 19
          loop  ;; label = @4
            i32.const 9
            i32.const 0
            local.get 9
            i32.sub
            local.tee 3
            local.get 3
            i32.const 9
            i32.ge_u
            select
            local.set 13
            block  ;; label = @5
              local.get 6
              local.get 8
              i32.le_u
              if  ;; label = @6
                i32.const 0
                i32.const 4
                local.get 8
                i32.load
                select
                local.set 7
                br 1 (;@5;)
              end
              i32.const 1000000000
              local.get 13
              i32.shr_u
              local.set 22
              i32.const -1
              local.get 13
              i32.shl
              i32.const -1
              i32.xor
              local.set 15
              i32.const 0
              local.set 9
              local.get 8
              local.set 7
              loop  ;; label = @6
                local.get 7
                local.get 7
                i32.load
                local.tee 3
                local.get 13
                i32.shr_u
                local.get 9
                i32.add
                i32.store
                local.get 3
                local.get 15
                i32.and
                local.get 22
                i32.mul
                local.set 9
                local.get 7
                i32.const 4
                i32.add
                local.tee 7
                local.get 6
                i32.lt_u
                br_if 0 (;@6;)
              end
              i32.const 0
              i32.const 4
              local.get 8
              i32.load
              select
              local.set 7
              local.get 9
              i32.eqz
              br_if 0 (;@5;)
              local.get 6
              local.get 9
              i32.store
              local.get 6
              i32.const 4
              i32.add
              local.set 6
            end
            local.get 12
            local.get 12
            i32.load offset=44
            local.get 13
            i32.add
            local.tee 9
            i32.store offset=44
            local.get 14
            local.get 7
            local.get 8
            i32.add
            local.tee 8
            local.get 19
            select
            local.tee 3
            local.get 18
            i32.const 2
            i32.shl
            i32.add
            local.get 6
            local.get 6
            local.get 3
            i32.sub
            i32.const 2
            i32.shr_s
            local.get 18
            i32.gt_s
            select
            local.set 6
            local.get 9
            i32.const 0
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        i32.const 0
        local.set 9
        block  ;; label = @3
          local.get 6
          local.get 8
          i32.le_u
          br_if 0 (;@3;)
          local.get 14
          local.get 8
          i32.sub
          i32.const 2
          i32.shr_s
          i32.const 9
          i32.mul
          local.set 9
          i32.const 10
          local.set 7
          local.get 8
          i32.load
          local.tee 3
          i32.const 10
          i32.lt_u
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 9
            i32.const 1
            i32.add
            local.set 9
            local.get 3
            local.get 7
            i32.const 10
            i32.mul
            local.tee 7
            i32.ge_u
            br_if 0 (;@4;)
          end
        end
        local.get 10
        local.get 9
        i32.const 0
        local.get 21
        i32.const 102
        i32.ne
        select
        i32.sub
        local.get 21
        i32.const 103
        i32.eq
        local.get 10
        i32.const 0
        i32.ne
        i32.and
        i32.sub
        local.tee 3
        local.get 6
        local.get 14
        i32.sub
        i32.const 2
        i32.shr_s
        i32.const 9
        i32.mul
        i32.const 9
        i32.sub
        i32.lt_s
        if  ;; label = @3
          local.get 12
          i32.const 48
          i32.add
          i32.const -4092
          i32.const -3804
          local.get 11
          i32.const 0
          i32.lt_s
          select
          i32.add
          local.get 3
          i32.const 9216
          i32.add
          local.tee 11
          i32.const 9
          i32.div_s
          local.tee 3
          i32.const 2
          i32.shl
          i32.add
          local.set 13
          i32.const 10
          local.set 7
          local.get 3
          i32.const -9
          i32.mul
          local.get 11
          i32.add
          local.tee 3
          i32.const 7
          i32.le_s
          if  ;; label = @4
            loop  ;; label = @5
              local.get 7
              i32.const 10
              i32.mul
              local.set 7
              local.get 3
              i32.const 1
              i32.add
              local.tee 3
              i32.const 8
              i32.ne
              br_if 0 (;@5;)
            end
          end
          block  ;; label = @4
            local.get 13
            i32.load
            local.tee 11
            local.get 11
            local.get 7
            i32.div_u
            local.tee 18
            local.get 7
            i32.mul
            local.tee 15
            i32.eq
            local.get 13
            i32.const 4
            i32.add
            local.tee 3
            local.get 6
            i32.eq
            i32.and
            br_if 0 (;@4;)
            local.get 11
            local.get 15
            i32.sub
            local.set 11
            block  ;; label = @5
              local.get 18
              i32.const 1
              i32.and
              i32.eqz
              if  ;; label = @6
                f64.const 0x1p+53 (;=9.0072e+15;)
                local.set 1
                local.get 7
                i32.const 1000000000
                i32.ne
                br_if 1 (;@5;)
                local.get 8
                local.get 13
                i32.ge_u
                br_if 1 (;@5;)
                local.get 13
                i32.const 4
                i32.sub
                i32.load8_u
                i32.const 1
                i32.and
                i32.eqz
                br_if 1 (;@5;)
              end
              f64.const 0x1.0000000000001p+53 (;=9.0072e+15;)
              local.set 1
            end
            f64.const 0x1p-1 (;=0.5;)
            f64.const 0x1p+0 (;=1;)
            f64.const 0x1.8p+0 (;=1.5;)
            local.get 3
            local.get 6
            i32.eq
            select
            f64.const 0x1.8p+0 (;=1.5;)
            local.get 11
            local.get 7
            i32.const 1
            i32.shr_u
            local.tee 3
            i32.eq
            select
            local.get 3
            local.get 11
            i32.gt_u
            select
            local.set 24
            block  ;; label = @5
              local.get 23
              br_if 0 (;@5;)
              local.get 20
              i32.load8_u
              i32.const 45
              i32.ne
              br_if 0 (;@5;)
              local.get 24
              f64.neg
              local.set 24
              local.get 1
              f64.neg
              local.set 1
            end
            local.get 13
            local.get 15
            i32.store
            local.get 1
            local.get 24
            f64.add
            local.get 1
            f64.eq
            br_if 0 (;@4;)
            local.get 13
            local.get 7
            local.get 15
            i32.add
            local.tee 3
            i32.store
            local.get 3
            i32.const 1000000000
            i32.ge_u
            if  ;; label = @5
              loop  ;; label = @6
                local.get 13
                i32.const 0
                i32.store
                local.get 8
                local.get 13
                i32.const 4
                i32.sub
                local.tee 13
                i32.gt_u
                if  ;; label = @7
                  local.get 8
                  i32.const 4
                  i32.sub
                  local.tee 8
                  i32.const 0
                  i32.store
                end
                local.get 13
                local.get 13
                i32.load
                i32.const 1
                i32.add
                local.tee 3
                i32.store
                local.get 3
                i32.const 999999999
                i32.gt_u
                br_if 0 (;@6;)
              end
            end
            local.get 14
            local.get 8
            i32.sub
            i32.const 2
            i32.shr_s
            i32.const 9
            i32.mul
            local.set 9
            i32.const 10
            local.set 7
            local.get 8
            i32.load
            local.tee 3
            i32.const 10
            i32.lt_u
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 9
              i32.const 1
              i32.add
              local.set 9
              local.get 3
              local.get 7
              i32.const 10
              i32.mul
              local.tee 7
              i32.ge_u
              br_if 0 (;@5;)
            end
          end
          local.get 13
          i32.const 4
          i32.add
          local.tee 3
          local.get 6
          local.get 3
          local.get 6
          i32.lt_u
          select
          local.set 6
        end
        loop  ;; label = @3
          local.get 6
          local.tee 11
          local.get 8
          i32.le_u
          local.tee 7
          i32.eqz
          if  ;; label = @4
            local.get 6
            i32.const 4
            i32.sub
            local.tee 6
            i32.load
            i32.eqz
            br_if 1 (;@3;)
          end
        end
        block  ;; label = @3
          local.get 21
          i32.const 103
          i32.ne
          if  ;; label = @4
            local.get 4
            i32.const 8
            i32.and
            local.set 19
            br 1 (;@3;)
          end
          local.get 9
          i32.const -1
          i32.xor
          i32.const -1
          local.get 10
          i32.const 1
          local.get 10
          select
          local.tee 6
          local.get 9
          i32.gt_s
          local.get 9
          i32.const -5
          i32.gt_s
          i32.and
          local.tee 3
          select
          local.get 6
          i32.add
          local.set 10
          i32.const -1
          i32.const -2
          local.get 3
          select
          local.get 5
          i32.add
          local.set 5
          local.get 4
          i32.const 8
          i32.and
          local.tee 19
          br_if 0 (;@3;)
          i32.const -9
          local.set 6
          block  ;; label = @4
            local.get 7
            br_if 0 (;@4;)
            local.get 11
            i32.const 4
            i32.sub
            i32.load
            local.tee 15
            i32.eqz
            br_if 0 (;@4;)
            i32.const 10
            local.set 3
            i32.const 0
            local.set 6
            local.get 15
            i32.const 10
            i32.rem_u
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 6
              local.tee 7
              i32.const 1
              i32.add
              local.set 6
              local.get 15
              local.get 3
              i32.const 10
              i32.mul
              local.tee 3
              i32.rem_u
              i32.eqz
              br_if 0 (;@5;)
            end
            local.get 7
            i32.const -1
            i32.xor
            local.set 6
          end
          local.get 11
          local.get 14
          i32.sub
          i32.const 2
          i32.shr_s
          i32.const 9
          i32.mul
          local.set 3
          local.get 5
          i32.const -33
          i32.and
          i32.const 70
          i32.eq
          if  ;; label = @4
            i32.const 0
            local.set 19
            local.get 10
            local.get 3
            local.get 6
            i32.add
            i32.const 9
            i32.sub
            local.tee 3
            i32.const 0
            local.get 3
            i32.const 0
            i32.gt_s
            select
            local.tee 3
            local.get 3
            local.get 10
            i32.gt_s
            select
            local.set 10
            br 1 (;@3;)
          end
          i32.const 0
          local.set 19
          local.get 10
          local.get 3
          local.get 9
          i32.add
          local.get 6
          i32.add
          i32.const 9
          i32.sub
          local.tee 3
          i32.const 0
          local.get 3
          i32.const 0
          i32.gt_s
          select
          local.tee 3
          local.get 3
          local.get 10
          i32.gt_s
          select
          local.set 10
        end
        i32.const -1
        local.set 13
        local.get 10
        i32.const 2147483645
        i32.const 2147483646
        local.get 10
        local.get 19
        i32.or
        local.tee 15
        select
        i32.gt_s
        br_if 1 (;@1;)
        local.get 10
        local.get 15
        i32.const 0
        i32.ne
        i32.add
        i32.const 1
        i32.add
        local.set 22
        block  ;; label = @3
          local.get 5
          i32.const -33
          i32.and
          local.tee 7
          i32.const 70
          i32.eq
          if  ;; label = @4
            local.get 9
            local.get 22
            i32.const 2147483647
            i32.xor
            i32.gt_s
            br_if 3 (;@1;)
            local.get 9
            i32.const 0
            local.get 9
            i32.const 0
            i32.gt_s
            select
            local.set 6
            br 1 (;@3;)
          end
          local.get 17
          local.get 9
          local.get 9
          i32.const 31
          i32.shr_s
          local.tee 3
          i32.xor
          local.get 3
          i32.sub
          i64.extend_i32_u
          local.get 17
          call $fn_1820
          local.tee 6
          i32.sub
          i32.const 1
          i32.le_s
          if  ;; label = @4
            loop  ;; label = @5
              local.get 6
              i32.const 1
              i32.sub
              local.tee 6
              i32.const 48
              i32.store8
              local.get 17
              local.get 6
              i32.sub
              i32.const 2
              i32.lt_s
              br_if 0 (;@5;)
            end
          end
          local.get 6
          i32.const 2
          i32.sub
          local.tee 18
          local.get 5
          i32.store8
          local.get 6
          i32.const 1
          i32.sub
          i32.const 45
          i32.const 43
          local.get 9
          i32.const 0
          i32.lt_s
          select
          i32.store8
          local.get 17
          local.get 18
          i32.sub
          local.tee 6
          local.get 22
          i32.const 2147483647
          i32.xor
          i32.gt_s
          br_if 2 (;@1;)
        end
        local.get 6
        local.get 22
        i32.add
        local.tee 3
        local.get 16
        i32.const 2147483647
        i32.xor
        i32.gt_s
        br_if 1 (;@1;)
        local.get 0
        i32.const 32
        local.get 2
        local.get 3
        local.get 16
        i32.add
        local.tee 9
        local.get 4
        call $fn_737
        local.get 0
        local.get 20
        local.get 16
        call $fn_703
        local.get 0
        i32.const 48
        local.get 2
        local.get 9
        local.get 4
        i32.const 65536
        i32.xor
        call $fn_737
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 7
              i32.const 70
              i32.eq
              if  ;; label = @6
                local.get 12
                i32.const 16
                i32.add
                i32.const 9
                i32.or
                local.set 5
                local.get 14
                local.get 8
                local.get 8
                local.get 14
                i32.gt_u
                select
                local.tee 3
                local.set 8
                loop  ;; label = @7
                  local.get 8
                  i64.load32_u
                  local.get 5
                  call $fn_1820
                  local.set 6
                  block  ;; label = @8
                    local.get 3
                    local.get 8
                    i32.ne
                    if  ;; label = @9
                      local.get 6
                      local.get 12
                      i32.const 16
                      i32.add
                      i32.le_u
                      br_if 1 (;@8;)
                      loop  ;; label = @10
                        local.get 6
                        i32.const 1
                        i32.sub
                        local.tee 6
                        i32.const 48
                        i32.store8
                        local.get 6
                        local.get 12
                        i32.const 16
                        i32.add
                        i32.gt_u
                        br_if 0 (;@10;)
                      end
                      br 1 (;@8;)
                    end
                    local.get 5
                    local.get 6
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 6
                    i32.const 1
                    i32.sub
                    local.tee 6
                    i32.const 48
                    i32.store8
                  end
                  local.get 0
                  local.get 6
                  local.get 5
                  local.get 6
                  i32.sub
                  call $fn_703
                  local.get 8
                  i32.const 4
                  i32.add
                  local.tee 8
                  local.get 14
                  i32.le_u
                  br_if 0 (;@7;)
                end
                local.get 15
                if  ;; label = @7
                  local.get 0
                  i32.const 108403
                  i32.const 1
                  call $fn_703
                end
                local.get 8
                local.get 11
                i32.ge_u
                br_if 1 (;@5;)
                local.get 10
                i32.const 0
                i32.le_s
                br_if 1 (;@5;)
                loop  ;; label = @7
                  local.get 8
                  i64.load32_u
                  local.get 5
                  call $fn_1820
                  local.tee 6
                  local.get 12
                  i32.const 16
                  i32.add
                  i32.gt_u
                  if  ;; label = @8
                    loop  ;; label = @9
                      local.get 6
                      i32.const 1
                      i32.sub
                      local.tee 6
                      i32.const 48
                      i32.store8
                      local.get 6
                      local.get 12
                      i32.const 16
                      i32.add
                      i32.gt_u
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 0
                  local.get 6
                  i32.const 9
                  local.get 10
                  local.get 10
                  i32.const 9
                  i32.ge_s
                  select
                  call $fn_703
                  local.get 10
                  i32.const 9
                  i32.sub
                  local.set 6
                  local.get 8
                  i32.const 4
                  i32.add
                  local.tee 8
                  local.get 11
                  i32.ge_u
                  br_if 3 (;@4;)
                  local.get 10
                  i32.const 9
                  i32.gt_s
                  local.get 6
                  local.set 10
                  br_if 0 (;@7;)
                end
                br 2 (;@4;)
              end
              block  ;; label = @6
                local.get 10
                i32.const 0
                i32.lt_s
                br_if 0 (;@6;)
                local.get 11
                local.get 8
                i32.const 4
                i32.add
                local.get 8
                local.get 11
                i32.lt_u
                select
                local.set 3
                local.get 12
                i32.const 16
                i32.add
                i32.const 9
                i32.or
                local.set 11
                local.get 8
                local.set 7
                loop  ;; label = @7
                  local.get 11
                  local.get 7
                  i64.load32_u
                  local.get 11
                  call $fn_1820
                  local.tee 6
                  i32.eq
                  if  ;; label = @8
                    local.get 6
                    i32.const 1
                    i32.sub
                    local.tee 6
                    i32.const 48
                    i32.store8
                  end
                  block  ;; label = @8
                    local.get 7
                    local.get 8
                    i32.ne
                    if  ;; label = @9
                      local.get 6
                      local.get 12
                      i32.const 16
                      i32.add
                      i32.le_u
                      br_if 1 (;@8;)
                      loop  ;; label = @10
                        local.get 6
                        i32.const 1
                        i32.sub
                        local.tee 6
                        i32.const 48
                        i32.store8
                        local.get 6
                        local.get 12
                        i32.const 16
                        i32.add
                        i32.gt_u
                        br_if 0 (;@10;)
                      end
                      br 1 (;@8;)
                    end
                    local.get 0
                    local.get 6
                    i32.const 1
                    call $fn_703
                    local.get 6
                    i32.const 1
                    i32.add
                    local.set 6
                    local.get 10
                    local.get 19
                    i32.or
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    i32.const 108403
                    i32.const 1
                    call $fn_703
                  end
                  local.get 0
                  local.get 6
                  local.get 11
                  local.get 6
                  i32.sub
                  local.tee 5
                  local.get 10
                  local.get 5
                  local.get 10
                  i32.lt_s
                  select
                  call $fn_703
                  local.get 10
                  local.get 5
                  i32.sub
                  local.set 10
                  local.get 7
                  i32.const 4
                  i32.add
                  local.tee 7
                  local.get 3
                  i32.ge_u
                  br_if 1 (;@6;)
                  local.get 10
                  i32.const 0
                  i32.ge_s
                  br_if 0 (;@7;)
                end
              end
              local.get 0
              i32.const 48
              local.get 10
              i32.const 18
              i32.add
              i32.const 18
              i32.const 0
              call $fn_737
              local.get 0
              local.get 18
              local.get 17
              local.get 18
              i32.sub
              call $fn_703
              br 2 (;@3;)
            end
            local.get 10
            local.set 6
          end
          local.get 0
          i32.const 48
          local.get 6
          i32.const 9
          i32.add
          i32.const 9
          i32.const 0
          call $fn_737
        end
        local.get 0
        i32.const 32
        local.get 2
        local.get 9
        local.get 4
        i32.const 8192
        i32.xor
        call $fn_737
        local.get 2
        local.get 9
        local.get 2
        local.get 9
        i32.gt_s
        select
        local.set 13
        br 1 (;@1;)
      end
      local.get 20
      local.get 5
      i32.const 26
      i32.shl
      i32.const 31
      i32.shr_s
      i32.const 9
      i32.and
      i32.add
      local.set 10
      block  ;; label = @2
        local.get 3
        i32.const 11
        i32.gt_u
        br_if 0 (;@2;)
        i32.const 12
        local.get 3
        i32.sub
        local.set 6
        f64.const 0x1p+4 (;=16;)
        local.set 24
        loop  ;; label = @3
          local.get 24
          f64.const 0x1p+4 (;=16;)
          f64.mul
          local.set 24
          local.get 6
          i32.const 1
          i32.sub
          local.tee 6
          br_if 0 (;@3;)
        end
        local.get 10
        i32.load8_u
        i32.const 45
        i32.eq
        if  ;; label = @3
          local.get 24
          local.get 1
          f64.neg
          local.get 24
          f64.sub
          f64.add
          f64.neg
          local.set 1
          br 1 (;@2;)
        end
        local.get 1
        local.get 24
        f64.add
        local.get 24
        f64.sub
        local.set 1
      end
      local.get 17
      local.get 12
      i32.load offset=44
      local.tee 7
      local.get 7
      i32.const 31
      i32.shr_s
      local.tee 6
      i32.xor
      local.get 6
      i32.sub
      i64.extend_i32_u
      local.get 17
      call $fn_1820
      local.tee 6
      i32.eq
      if  ;; label = @2
        local.get 6
        i32.const 1
        i32.sub
        local.tee 6
        i32.const 48
        i32.store8
        local.get 12
        i32.load offset=44
        local.set 7
      end
      local.get 5
      i32.const 32
      i32.and
      local.set 11
      local.get 6
      i32.const 2
      i32.sub
      local.tee 14
      local.get 5
      i32.const 15
      i32.add
      i32.store8
      local.get 6
      i32.const 1
      i32.sub
      i32.const 45
      i32.const 43
      local.get 7
      i32.const 0
      i32.lt_s
      select
      i32.store8
      local.get 4
      i32.const 8
      i32.and
      i32.eqz
      local.get 3
      i32.const 0
      i32.le_s
      i32.and
      local.set 8
      local.get 12
      i32.const 16
      i32.add
      local.set 7
      loop  ;; label = @2
        local.get 7
        local.tee 5
        local.get 1
        i32.trunc_sat_f64_s
        local.tee 6
        i32.const 897936
        i32.add
        i32.load8_u
        local.get 11
        i32.or
        i32.store8
        local.get 1
        local.get 6
        f64.convert_i32_s
        f64.sub
        f64.const 0x1p+4 (;=16;)
        f64.mul
        local.set 1
        block  ;; label = @3
          local.get 7
          i32.const 1
          i32.add
          local.tee 7
          local.get 12
          i32.const 16
          i32.add
          i32.sub
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          f64.const 0x0p+0 (;=0;)
          f64.eq
          local.get 8
          i32.and
          br_if 0 (;@3;)
          local.get 5
          i32.const 46
          i32.store8 offset=1
          local.get 5
          i32.const 2
          i32.add
          local.set 7
        end
        local.get 1
        f64.const 0x0p+0 (;=0;)
        f64.ne
        br_if 0 (;@2;)
      end
      i32.const -1
      local.set 13
      local.get 3
      i32.const 2147483643
      local.get 16
      local.get 17
      local.get 14
      i32.sub
      local.tee 8
      i32.add
      i32.sub
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      i32.const 32
      local.get 2
      local.get 3
      i32.const 2
      i32.add
      local.get 7
      local.get 12
      i32.const 16
      i32.add
      local.tee 6
      i32.sub
      local.tee 11
      local.get 11
      i32.const 2
      i32.sub
      local.get 3
      i32.lt_s
      select
      local.get 11
      local.get 3
      select
      local.tee 5
      local.get 8
      local.get 16
      i32.const 2
      i32.or
      local.tee 3
      i32.add
      i32.add
      local.tee 7
      local.get 4
      call $fn_737
      local.get 0
      local.get 10
      local.get 3
      call $fn_703
      local.get 0
      i32.const 48
      local.get 2
      local.get 7
      local.get 4
      i32.const 65536
      i32.xor
      call $fn_737
      local.get 0
      local.get 6
      local.get 11
      call $fn_703
      local.get 0
      i32.const 48
      local.get 5
      local.get 11
      i32.sub
      i32.const 0
      i32.const 0
      call $fn_737
      local.get 0
      local.get 14
      local.get 8
      call $fn_703
      local.get 0
      i32.const 32
      local.get 2
      local.get 7
      local.get 4
      i32.const 8192
      i32.xor
      call $fn_737
      local.get 2
      local.get 7
      local.get 2
      local.get 7
      i32.gt_s
      select
      local.set 13
    end
    local.get 12
    i32.const 560
    i32.add
    global.set 0
    local.get 13)
  ;; Function 11212
  ;; Initial table slot: 835
  (func $fn_11212 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
    local.get 5
    i8x16.shuffle 1 0 3 2 5 4 7 6 9 8 11 10 13 12 15 14
    local.tee 12
    i32x4.extend_high_i16x8_u
    v128.store offset=16 align=4
    local.get 11
    local.get 12
    i32x4.extend_low_i16x8_u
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
  ;; Function 11213
  ;; Initial table slot: 834
  (func $fn_11213 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
    local.get 4
    local.get 4
    i8x16.shuffle 1 0 3 2 5 4 7 6 9 8 11 10 13 12 15 14
    local.tee 12
    i32x4.extend_high_i16x8_u
    v128.store offset=16 align=4
    local.get 11
    local.get 12
    i32x4.extend_low_i16x8_u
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
  ;; Function 11214
  ;; Initial table slot: 833
  (func $fn_11214 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
    local.get 3
    local.get 3
    i8x16.shuffle 1 0 3 2 5 4 7 6 9 8 11 10 13 12 15 14
    local.tee 12
    i32x4.extend_high_i16x8_u
    v128.store offset=16 align=4
    local.get 11
    local.get 12
    i32x4.extend_low_i16x8_u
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
  ;; Function 11215
  ;; Initial table slot: 9054
  (func $fn_11215 (type 0) (param i32)
    call $host_Va
    local.get 0
    i32.const 128
    i32.add
    call $host_Ua
    unreachable)
  ;; Function 11216
  ;; Initial table slot: 9055
  (func $fn_11216 (type 0) (param i32)
    call $fn_225
    unreachable)
  ;; Function 11217
  ;; Initial table slot: 832
  (func $fn_11217 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    i32.load
    local.get 12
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
    local.tee 12
    local.get 6
    f32x4.abs
    local.tee 11
    v128.const i32x4 0x3b800000 0x3b800000 0x3b800000 0x3b800000
    f32x4.mul
    i32x4.trunc_sat_f32x4_u
    v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
    v128.and
    local.get 11
    i32x4.trunc_sat_f32x4_u
    i32.const 8
    i32x4.shl
    v128.const i32x4 0x0000ff00 0x0000ff00 0x0000ff00 0x0000ff00
    v128.and
    v128.or
    local.get 11
    v128.const i32x4 0x43800000 0x43800000 0x43800000 0x43800000
    f32x4.mul
    i32x4.trunc_sat_f32x4_u
    i32.const 16
    i32x4.shl
    v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
    v128.and
    v128.or
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    local.get 6
    v128.const i32x4 0xc3800000 0xc3800000 0xc3800000 0xc3800000
    f32x4.mul
    v128.const i32x4 0x43800000 0x43800000 0x43800000 0x43800000
    f32x4.mul
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.pmax
    f32x4.pmin
    i32x4.trunc_sat_f32x4_u
    i32.const 24
    i32x4.shl
    v128.or
    v128.store offset=16 align=4
    local.get 12
    local.get 5
    f32x4.abs
    local.tee 11
    v128.const i32x4 0x3b800000 0x3b800000 0x3b800000 0x3b800000
    f32x4.mul
    i32x4.trunc_sat_f32x4_u
    v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
    v128.and
    local.get 11
    i32x4.trunc_sat_f32x4_u
    i32.const 8
    i32x4.shl
    v128.const i32x4 0x0000ff00 0x0000ff00 0x0000ff00 0x0000ff00
    v128.and
    v128.or
    local.get 11
    v128.const i32x4 0x43800000 0x43800000 0x43800000 0x43800000
    f32x4.mul
    i32x4.trunc_sat_f32x4_u
    i32.const 16
    i32x4.shl
    v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
    v128.and
    v128.or
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    local.get 5
    v128.const i32x4 0xc3800000 0xc3800000 0xc3800000 0xc3800000
    f32x4.mul
    v128.const i32x4 0x43800000 0x43800000 0x43800000 0x43800000
    f32x4.mul
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.pmax
    f32x4.pmin
    i32x4.trunc_sat_f32x4_u
    i32.const 24
    i32x4.shl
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
  ;; Function 11218
  ;; Initial table slot: 831
  (func $fn_11218 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    i32.load
    local.get 12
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
    local.tee 12
    local.get 4
    f32x4.abs
    local.tee 11
    v128.const i32x4 0x3b800000 0x3b800000 0x3b800000 0x3b800000
    f32x4.mul
    i32x4.trunc_sat_f32x4_u
    v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
    v128.and
    local.get 11
    i32x4.trunc_sat_f32x4_u
    i32.const 8
    i32x4.shl
    v128.const i32x4 0x0000ff00 0x0000ff00 0x0000ff00 0x0000ff00
    v128.and
    v128.or
    local.get 11
    v128.const i32x4 0x43800000 0x43800000 0x43800000 0x43800000
    f32x4.mul
    i32x4.trunc_sat_f32x4_u
    i32.const 16
    i32x4.shl
    v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
    v128.and
    v128.or
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    local.get 4
    v128.const i32x4 0xc3800000 0xc3800000 0xc3800000 0xc3800000
    f32x4.mul
    v128.const i32x4 0x43800000 0x43800000 0x43800000 0x43800000
    f32x4.mul
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.pmax
    f32x4.pmin
    i32x4.trunc_sat_f32x4_u
    i32.const 24
    i32x4.shl
    v128.or
    v128.store offset=16 align=4
    local.get 12
    local.get 3
    f32x4.abs
    local.tee 11
    v128.const i32x4 0x3b800000 0x3b800000 0x3b800000 0x3b800000
    f32x4.mul
    i32x4.trunc_sat_f32x4_u
    v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
    v128.and
    local.get 11
    i32x4.trunc_sat_f32x4_u
    i32.const 8
    i32x4.shl
    v128.const i32x4 0x0000ff00 0x0000ff00 0x0000ff00 0x0000ff00
    v128.and
    v128.or
    local.get 11
    v128.const i32x4 0x43800000 0x43800000 0x43800000 0x43800000
    f32x4.mul
    i32x4.trunc_sat_f32x4_u
    i32.const 16
    i32x4.shl
    v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
    v128.and
    v128.or
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    local.get 3
    v128.const i32x4 0xc3800000 0xc3800000 0xc3800000 0xc3800000
    f32x4.mul
    v128.const i32x4 0x43800000 0x43800000 0x43800000 0x43800000
    f32x4.mul
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.pmax
    f32x4.pmin
    i32x4.trunc_sat_f32x4_u
    i32.const 24
    i32x4.shl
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
  ;; Function 11219
  ;; Public source: portable::lowp::swizzle(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 830
  (func $fn_11219 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 v128 v128 i32 i32)
    local.get 3
    local.set 11
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.load offset=4
                  local.tee 14
                  i32.const 255
                  i32.and
                  local.tee 15
                  i32.const 97
                  i32.sub
                  br_table 3 (;@4;) 2 (;@5;) 6 (;@1;) 6 (;@1;) 6 (;@1;) 6 (;@1;) 1 (;@6;) 0 (;@7;)
                end
                local.get 15
                i32.const 48
                i32.sub
                br_table 3 (;@3;) 4 (;@2;) 5 (;@1;)
              end
              local.get 4
              local.set 11
              br 4 (;@1;)
            end
            local.get 5
            local.set 11
            br 3 (;@1;)
          end
          local.get 6
          local.set 11
          br 2 (;@1;)
        end
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.set 11
        br 1 (;@1;)
      end
      v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
      local.set 11
    end
    local.get 4
    local.set 12
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 14
              i32.const 8
              i32.shr_u
              i32.const 255
              i32.and
              local.tee 15
              i32.const 97
              i32.sub
              br_table 1 (;@4;) 2 (;@3;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 3 (;@2;) 0 (;@5;)
            end
            block  ;; label = @5
              block  ;; label = @6
                local.get 15
                i32.const 48
                i32.sub
                br_table 1 (;@5;) 0 (;@6;) 5 (;@1;)
              end
              v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
              local.set 12
              br 4 (;@1;)
            end
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.set 12
            br 3 (;@1;)
          end
          local.get 6
          local.set 12
          br 2 (;@1;)
        end
        local.get 5
        local.set 12
        br 1 (;@1;)
      end
      local.get 3
      local.set 12
    end
    local.get 5
    local.set 13
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 14
              i32.const 16
              i32.shr_u
              i32.const 255
              i32.and
              local.tee 15
              i32.const 97
              i32.sub
              br_table 1 (;@4;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 2 (;@3;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 3 (;@2;) 0 (;@5;)
            end
            block  ;; label = @5
              block  ;; label = @6
                local.get 15
                i32.const 48
                i32.sub
                br_table 1 (;@5;) 0 (;@6;) 5 (;@1;)
              end
              v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
              local.set 13
              br 4 (;@1;)
            end
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.set 13
            br 3 (;@1;)
          end
          local.get 6
          local.set 13
          br 2 (;@1;)
        end
        local.get 4
        local.set 13
        br 1 (;@1;)
      end
      local.get 3
      local.set 13
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 14
              i32.const 24
              i32.shr_u
              local.tee 14
              i32.const 98
              i32.sub
              br_table 1 (;@4;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 2 (;@3;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 3 (;@2;) 0 (;@5;)
            end
            block  ;; label = @5
              block  ;; label = @6
                local.get 14
                i32.const 48
                i32.sub
                br_table 1 (;@5;) 0 (;@6;) 5 (;@1;)
              end
              v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
              local.set 6
              br 4 (;@1;)
            end
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.set 6
            br 3 (;@1;)
          end
          local.get 5
          local.set 6
          br 2 (;@1;)
        end
        local.get 4
        local.set 6
        br 1 (;@1;)
      end
      local.get 3
      local.set 6
    end
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 11
    local.get 12
    local.get 13
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11220
  ;; Public source: portable::lowp::emboss(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 829
  (func $fn_11220 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 11
    i32.load
    local.get 11
    i32.load offset=4
    local.get 2
    i32.mul
    i32.add
    local.get 1
    i32.add
    v128.load8x8_u align=1
    local.tee 3
    i16x8.mul
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 11
    i32.load offset=8
    local.get 11
    i32.load offset=12
    local.get 2
    i32.mul
    i32.add
    local.get 1
    i32.add
    v128.load8x8_u align=1
    local.tee 12
    i16x8.add
    local.get 6
    i16x8.min_u
    local.get 4
    local.get 3
    i16x8.mul
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 12
    i16x8.add
    local.get 6
    i16x8.min_u
    local.get 5
    local.get 3
    i16x8.mul
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 12
    i16x8.add
    local.get 6
    i16x8.min_u
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11221
  ;; Public source: __stdio_close | match: exact
  ;; Initial table slot: 9032
  (func $fn_11221 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=60
    call $host_j
    local.tee 0
    if (result i32)  ;; label = @1
      i32.const 1870720
      local.get 0
      i32.store
      i32.const -1
    else
      i32.const 0
    end)
  ;; Function 11222
  ;; Public source: __stdio_read | match: exact
  ;; Initial table slot: 9031
  (func $fn_11222 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get 1
    i32.store offset=16
    local.get 4
    local.get 2
    local.get 0
    i32.load offset=48
    local.tee 3
    i32.const 0
    i32.ne
    i32.sub
    i32.store offset=20
    local.get 0
    i32.load offset=44
    local.set 5
    local.get 4
    local.get 3
    i32.store offset=28
    local.get 4
    local.get 5
    i32.store offset=24
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.get 0
        i32.load offset=60
        local.get 4
        i32.const 16
        i32.add
        i32.const 2
        local.get 4
        i32.const 12
        i32.add
        call $host_ib
        local.tee 3
        if (result i32)  ;; label = @3
          i32.const 1870720
          local.get 3
          i32.store
          i32.const -1
        else
          i32.const 0
        end
        if (result i32)  ;; label = @3
          i32.const 32
        else
          local.get 4
          i32.load offset=12
          local.tee 3
          i32.const 0
          i32.gt_s
          br_if 1 (;@2;)
          i32.const 32
          i32.const 16
          local.get 3
          select
        end
        local.get 0
        i32.load
        i32.or
        i32.store
        br 1 (;@1;)
      end
      local.get 4
      i32.load offset=20
      local.tee 5
      local.get 3
      local.tee 6
      i32.ge_u
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load offset=44
      local.tee 3
      i32.store offset=4
      local.get 0
      local.get 3
      local.get 6
      local.get 5
      i32.sub
      i32.add
      i32.store offset=8
      local.get 0
      i32.load offset=48
      if  ;; label = @2
        local.get 0
        local.get 3
        i32.const 1
        i32.add
        i32.store offset=4
        local.get 1
        local.get 2
        i32.add
        i32.const 1
        i32.sub
        local.get 3
        i32.load8_u
        i32.store8
      end
      local.get 2
      local.set 6
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0
    local.get 6)
  ;; Function 11223
  ;; Initial table slot: 9030
  (func $fn_11223 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 0
    i32.load offset=28
    local.tee 4
    i32.store offset=16
    local.get 0
    i32.load offset=20
    local.set 5
    local.get 3
    local.get 2
    i32.store offset=28
    local.get 3
    local.get 1
    i32.store offset=24
    local.get 3
    local.get 5
    local.get 4
    i32.sub
    local.tee 1
    i32.store offset=20
    local.get 1
    local.get 2
    i32.add
    local.set 5
    i32.const 2
    local.set 6
    local.get 3
    i32.const 16
    i32.add
    local.set 1
    block (result i32)  ;; label = @1
      loop  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=60
              local.get 1
              local.get 6
              local.get 3
              i32.const 12
              i32.add
              call $host_hb
              local.tee 4
              if (result i32)  ;; label = @6
                i32.const 1870720
                local.get 4
                i32.store
                i32.const -1
              else
                i32.const 0
              end
              i32.eqz
              if  ;; label = @6
                local.get 5
                local.get 3
                i32.load offset=12
                local.tee 7
                i32.eq
                br_if 1 (;@5;)
                local.get 7
                i32.const 0
                i32.ge_s
                br_if 2 (;@4;)
                br 3 (;@3;)
              end
              local.get 5
              i32.const -1
              i32.ne
              br_if 2 (;@3;)
            end
            local.get 0
            local.get 0
            i32.load offset=44
            local.tee 1
            i32.store offset=28
            local.get 0
            local.get 1
            i32.store offset=20
            local.get 0
            local.get 1
            local.get 0
            i32.load offset=48
            i32.add
            i32.store offset=16
            local.get 2
            br 3 (;@1;)
          end
          local.get 1
          i32.const 8
          i32.const 0
          local.get 7
          local.get 1
          i32.load offset=4
          local.tee 8
          i32.gt_u
          local.tee 9
          select
          i32.add
          local.tee 4
          local.get 7
          local.get 8
          i32.const 0
          local.get 9
          select
          i32.sub
          local.tee 8
          local.get 4
          i32.load
          i32.add
          i32.store
          local.get 1
          i32.const 12
          i32.const 4
          local.get 9
          select
          i32.add
          local.tee 1
          local.get 1
          i32.load
          local.get 8
          i32.sub
          i32.store
          local.get 5
          local.get 7
          i32.sub
          local.set 5
          local.get 6
          local.get 9
          i32.sub
          local.set 6
          local.get 4
          local.set 1
          br 1 (;@2;)
        end
      end
      local.get 0
      i32.const 0
      i32.store offset=28
      local.get 0
      i64.const 0
      i64.store offset=16
      local.get 0
      local.get 0
      i32.load
      i32.const 32
      i32.or
      i32.store
      i32.const 0
      local.get 6
      i32.const 2
      i32.eq
      br_if 0 (;@1;)
      drop
      local.get 2
      local.get 1
      i32.load offset=4
      i32.sub
    end
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 11224
  ;; Public source: __stdio_seek | match: exact
  ;; Initial table slot: 9029
  (func $fn_11224 (type 94) (param i32 i64 i32) (result i64)
    (local i32)
    local.get 0
    i32.load offset=60
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 1
    local.get 2
    i32.const 255
    i32.and
    local.get 0
    i32.const 8
    i32.add
    call $host_dollara
    local.tee 2
    if (result i32)  ;; label = @1
      i32.const 1870720
      local.get 2
      i32.store
      i32.const -1
    else
      i32.const 0
    end
    local.set 2
    local.get 0
    i64.load offset=8
    local.set 1
    local.get 0
    i32.const 16
    i32.add
    global.set 0
    i64.const -1
    local.get 1
    local.get 2
    select)
  ;; Function 11225
  ;; Public source: portable::lowp::xy_to_radius(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 828
  (func $fn_11225 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 3
    f32x4.mul
    local.get 5
    local.get 5
    f32x4.mul
    f32x4.add
    f32x4.sqrt
    local.get 4
    local.get 4
    f32x4.mul
    local.get 6
    local.get 6
    f32x4.mul
    f32x4.add
    f32x4.sqrt
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11226
  ;; Public source: portable::lowp::xy_to_unit_angle(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 827
  (func $fn_11226 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    v128.const i32x4 0x3e800000 0x3e800000 0x3e800000 0x3e800000
    local.get 5
    f32x4.abs
    local.tee 12
    local.get 3
    f32x4.abs
    local.tee 11
    f32x4.pmin
    local.get 11
    local.get 12
    f32x4.pmax
    f32x4.div
    local.tee 13
    local.get 13
    local.get 13
    f32x4.mul
    local.tee 13
    local.get 13
    local.get 13
    v128.const i32x4 0xbbe72b6f 0xbbe72b6f 0xbbe72b6f 0xbbe72b6f
    f32x4.mul
    v128.const i32x4 0x3ccad79f 0x3ccad79f 0x3ccad79f 0x3ccad79f
    f32x4.add
    f32x4.mul
    v128.const i32x4 0xbd5464d4 0xbd5464d4 0xbd5464d4 0xbd5464d4
    f32x4.add
    f32x4.mul
    v128.const i32x4 0x3e22f0a9 0x3e22f0a9 0x3e22f0a9 0x3e22f0a9
    f32x4.add
    f32x4.mul
    local.tee 13
    f32x4.sub
    local.get 13
    local.get 11
    local.get 12
    f32x4.lt
    v128.bitselect
    local.tee 12
    f32x4.sub
    local.get 12
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.lt
    v128.bitselect
    local.tee 3
    f32x4.sub
    local.get 3
    local.get 5
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.lt
    v128.bitselect
    local.tee 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 3
    local.get 3
    f32x4.eq
    v128.bitselect
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    v128.const i32x4 0x3e800000 0x3e800000 0x3e800000 0x3e800000
    local.get 6
    f32x4.abs
    local.tee 3
    local.get 4
    f32x4.abs
    local.tee 12
    f32x4.pmin
    local.get 12
    local.get 3
    f32x4.pmax
    f32x4.div
    local.tee 11
    local.get 11
    local.get 11
    f32x4.mul
    local.tee 11
    local.get 11
    local.get 11
    v128.const i32x4 0xbbe72b6f 0xbbe72b6f 0xbbe72b6f 0xbbe72b6f
    f32x4.mul
    v128.const i32x4 0x3ccad79f 0x3ccad79f 0x3ccad79f 0x3ccad79f
    f32x4.add
    f32x4.mul
    v128.const i32x4 0xbd5464d4 0xbd5464d4 0xbd5464d4 0xbd5464d4
    f32x4.add
    f32x4.mul
    v128.const i32x4 0x3e22f0a9 0x3e22f0a9 0x3e22f0a9 0x3e22f0a9
    f32x4.add
    f32x4.mul
    local.tee 11
    f32x4.sub
    local.get 11
    local.get 12
    local.get 3
    f32x4.lt
    v128.bitselect
    local.tee 3
    f32x4.sub
    local.get 3
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.lt
    v128.bitselect
    local.tee 3
    f32x4.sub
    local.get 3
    local.get 6
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.lt
    v128.bitselect
    local.tee 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 3
    local.get 3
    f32x4.eq
    v128.bitselect
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11227
  ;; Public source: portable::lowp::evenly_spaced_2_stop_gradient(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 826
  (func $fn_11227 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 0
    i32.load offset=4
    local.tee 1
    v128.load32_splat offset=16
    local.tee 5
    local.get 3
    local.get 1
    v128.load32_splat
    local.tee 6
    f32x4.mul
    f32x4.add
    f32x4.pmax
    local.tee 11
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    f32x4.mul
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    f32x4.add
    v128.const i32x4 0x437f8000 0x437f8000 0x437f8000 0x437f8000
    local.get 11
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_s
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 5
    local.get 4
    local.get 6
    f32x4.mul
    f32x4.add
    f32x4.pmax
    local.tee 5
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    f32x4.mul
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    f32x4.add
    v128.const i32x4 0x437f8000 0x437f8000 0x437f8000 0x437f8000
    local.get 5
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_s
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 1
    v128.load32_splat offset=20
    local.tee 5
    local.get 3
    local.get 1
    v128.load32_splat offset=4
    local.tee 6
    f32x4.mul
    f32x4.add
    f32x4.pmax
    local.tee 11
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    f32x4.mul
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    f32x4.add
    v128.const i32x4 0x437f8000 0x437f8000 0x437f8000 0x437f8000
    local.get 11
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_s
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 5
    local.get 4
    local.get 6
    f32x4.mul
    f32x4.add
    f32x4.pmax
    local.tee 5
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    f32x4.mul
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    f32x4.add
    v128.const i32x4 0x437f8000 0x437f8000 0x437f8000 0x437f8000
    local.get 5
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_s
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 1
    v128.load32_splat offset=24
    local.tee 5
    local.get 3
    local.get 1
    v128.load32_splat offset=8
    local.tee 6
    f32x4.mul
    f32x4.add
    f32x4.pmax
    local.tee 11
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    f32x4.mul
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    f32x4.add
    v128.const i32x4 0x437f8000 0x437f8000 0x437f8000 0x437f8000
    local.get 11
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_s
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 5
    local.get 4
    local.get 6
    f32x4.mul
    f32x4.add
    f32x4.pmax
    local.tee 5
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    f32x4.mul
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    f32x4.add
    v128.const i32x4 0x437f8000 0x437f8000 0x437f8000 0x437f8000
    local.get 5
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_s
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    local.get 1
    v128.load32_splat offset=28
    local.tee 5
    local.get 3
    local.get 1
    v128.load32_splat offset=12
    local.tee 3
    f32x4.mul
    f32x4.add
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    f32x4.mul
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    f32x4.add
    i32x4.trunc_sat_f32x4_s
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    local.get 5
    local.get 4
    local.get 3
    f32x4.mul
    f32x4.add
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    f32x4.mul
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    f32x4.add
    i32x4.trunc_sat_f32x4_s
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))

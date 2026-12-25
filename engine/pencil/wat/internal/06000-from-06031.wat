  ;; Function 6031
  ;; Public source: __trunctfsf2 | match: close
  ;; Direct call path from pencil_make_webgl_gr_context
  (func $via_make_webgl_gr_context_6031 (type 242) (param i64 i64) (result f32)
    (local i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 1
    i64.const 281474976710655
    i64.and
    local.set 7
    block  ;; label = @1
      local.get 1
      i64.const 48
      i64.shr_u
      i64.const 32767
      i64.and
      local.tee 8
      i32.wrap_i64
      local.tee 3
      i32.const 16257
      i32.sub
      i32.const 253
      i32.le_u
      if  ;; label = @2
        local.get 7
        i64.const 25
        i64.shr_u
        i32.wrap_i64
        local.set 2
        block  ;; label = @3
          local.get 0
          i64.eqz
          local.get 1
          i64.const 33554431
          i64.and
          local.tee 7
          i64.const 16777216
          i64.lt_u
          local.get 7
          i64.const 16777216
          i64.eq
          select
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.const 1
            i32.add
            local.set 2
            br 1 (;@3;)
          end
          local.get 0
          local.get 7
          i64.const 16777216
          i64.xor
          i64.or
          i64.const 0
          i64.ne
          br_if 0 (;@3;)
          local.get 2
          i32.const 1
          i32.and
          local.get 2
          i32.add
          local.set 2
        end
        i32.const 0
        local.get 2
        local.get 2
        i32.const 8388607
        i32.gt_u
        local.tee 5
        select
        local.set 2
        i32.const -16255
        i32.const -16256
        local.get 5
        select
        local.get 3
        i32.add
        local.set 3
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 0
        local.get 7
        i64.or
        i64.eqz
        br_if 0 (;@2;)
        local.get 8
        i64.const 32767
        i64.ne
        br_if 0 (;@2;)
        local.get 7
        i64.const 25
        i64.shr_u
        i32.wrap_i64
        i32.const 4194304
        i32.or
        local.set 2
        i32.const 255
        local.set 3
        br 1 (;@1;)
      end
      local.get 3
      i32.const 16510
      i32.gt_u
      if  ;; label = @2
        i32.const 255
        local.set 3
        br 1 (;@1;)
      end
      i32.const 16256
      i32.const 16257
      local.get 8
      i64.eqz
      local.tee 5
      select
      local.tee 6
      local.get 3
      i32.sub
      local.tee 2
      i32.const 112
      i32.gt_s
      if  ;; label = @2
        i32.const 0
        local.set 2
        i32.const 0
        local.set 3
        br 1 (;@1;)
      end
      local.get 7
      local.get 7
      i64.const 281474976710656
      i64.or
      local.get 5
      select
      local.set 7
      i32.const 0
      local.set 5
      local.get 3
      local.get 6
      i32.ne
      if  ;; label = @2
        local.get 4
        i32.const 16
        i32.add
        local.get 0
        local.get 7
        i32.const 128
        local.get 2
        i32.sub
        call $fn_739
        local.get 4
        i64.load offset=16
        local.get 4
        i64.load offset=24
        i64.or
        i64.const 0
        i64.ne
        local.set 5
      end
      local.get 4
      local.get 0
      local.get 7
      local.get 2
      call $fn_1578
      local.get 4
      i64.load offset=8
      local.tee 0
      i64.const 25
      i64.shr_u
      i32.wrap_i64
      local.set 2
      block  ;; label = @2
        local.get 4
        i64.load
        local.get 5
        i64.extend_i32_u
        i64.or
        local.tee 7
        i64.eqz
        local.get 0
        i64.const 33554431
        i64.and
        local.tee 0
        i64.const 16777216
        i64.lt_u
        local.get 0
        i64.const 16777216
        i64.eq
        select
        i32.eqz
        if  ;; label = @3
          local.get 2
          i32.const 1
          i32.add
          local.set 2
          br 1 (;@2;)
        end
        local.get 7
        local.get 0
        i64.const 16777216
        i64.xor
        i64.or
        i64.const 0
        i64.ne
        br_if 0 (;@2;)
        local.get 2
        i32.const 1
        i32.and
        local.get 2
        i32.add
        local.set 2
      end
      local.get 2
      i32.const 8388608
      i32.xor
      local.get 2
      local.get 2
      i32.const 8388607
      i32.gt_u
      local.tee 3
      select
      local.set 2
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0
    local.get 1
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    i32.const -2147483648
    i32.and
    local.get 3
    i32.const 23
    i32.shl
    i32.or
    local.get 2
    i32.or
    f32.reinterpret_i32)
  ;; Function 6032
  ;; Public source: __divtf3 | match: close
  (func $fn_6032 (type 73) (param i32 i64 i64 i64 i64)
    (local i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64)
    global.get 0
    i32.const 336
    i32.sub
    local.tee 5
    global.set 0
    local.get 4
    i64.const 281474976710655
    i64.and
    local.set 11
    local.get 2
    i64.const 281474976710655
    i64.and
    local.set 10
    local.get 2
    local.get 4
    i64.xor
    i64.const -9223372036854775808
    i64.and
    local.set 12
    local.get 4
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    i32.const 32767
    i32.and
    local.set 7
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i64.const 48
        i64.shr_u
        i32.wrap_i64
        i32.const 32767
        i32.and
        local.tee 8
        i32.const 32767
        i32.sub
        i32.const -32766
        i32.ge_u
        if  ;; label = @3
          local.get 7
          i32.const 32767
          i32.sub
          i32.const -32767
          i32.gt_u
          br_if 1 (;@2;)
        end
        local.get 1
        i64.eqz
        local.get 2
        i64.const 9223372036854775807
        i64.and
        local.tee 14
        i64.const 9223090561878065152
        i64.lt_u
        local.get 14
        i64.const 9223090561878065152
        i64.eq
        select
        i32.eqz
        if  ;; label = @3
          local.get 2
          i64.const 140737488355328
          i64.or
          local.set 12
          br 2 (;@1;)
        end
        local.get 3
        i64.eqz
        local.get 4
        i64.const 9223372036854775807
        i64.and
        local.tee 2
        i64.const 9223090561878065152
        i64.lt_u
        local.get 2
        i64.const 9223090561878065152
        i64.eq
        select
        i32.eqz
        if  ;; label = @3
          local.get 4
          i64.const 140737488355328
          i64.or
          local.set 12
          local.get 3
          local.set 1
          br 2 (;@1;)
        end
        local.get 1
        local.get 14
        i64.const 9223090561878065152
        i64.xor
        i64.or
        i64.eqz
        if  ;; label = @3
          local.get 3
          local.get 2
          i64.const 9223090561878065152
          i64.xor
          i64.or
          i64.eqz
          if  ;; label = @4
            i64.const 0
            local.set 1
            i64.const 9223231299366420480
            local.set 12
            br 3 (;@1;)
          end
          local.get 12
          i64.const 9223090561878065152
          i64.or
          local.set 12
          i64.const 0
          local.set 1
          br 2 (;@1;)
        end
        local.get 3
        local.get 2
        i64.const 9223090561878065152
        i64.xor
        i64.or
        i64.eqz
        if  ;; label = @3
          i64.const 0
          local.set 1
          br 2 (;@1;)
        end
        local.get 1
        local.get 14
        i64.or
        i64.eqz
        if  ;; label = @3
          i64.const 9223231299366420480
          local.get 12
          local.get 2
          local.get 3
          i64.or
          i64.eqz
          select
          local.set 12
          i64.const 0
          local.set 1
          br 2 (;@1;)
        end
        local.get 2
        local.get 3
        i64.or
        i64.eqz
        if  ;; label = @3
          local.get 12
          i64.const 9223090561878065152
          i64.or
          local.set 12
          i64.const 0
          local.set 1
          br 2 (;@1;)
        end
        local.get 14
        i64.const 281474976710655
        i64.le_u
        if  ;; label = @3
          local.get 5
          i32.const 320
          i32.add
          local.get 1
          local.get 10
          local.get 1
          local.get 10
          local.get 10
          i64.eqz
          local.tee 6
          select
          i64.clz
          i64.const 64
          i64.const 0
          local.get 6
          select
          i64.add
          i32.wrap_i64
          local.tee 6
          i32.const 15
          i32.sub
          call $fn_739
          i32.const 16
          local.get 6
          i32.sub
          local.set 6
          local.get 5
          i64.load offset=328
          local.set 10
          local.get 5
          i64.load offset=320
          local.set 1
        end
        local.get 2
        i64.const 281474976710655
        i64.gt_u
        br_if 0 (;@2;)
        local.get 5
        i32.const 304
        i32.add
        local.get 3
        local.get 11
        local.get 3
        local.get 11
        local.get 11
        i64.eqz
        local.tee 9
        select
        i64.clz
        i64.const 64
        i64.const 0
        local.get 9
        select
        i64.add
        i32.wrap_i64
        local.tee 9
        i32.const 15
        i32.sub
        call $fn_739
        local.get 6
        local.get 9
        i32.add
        i32.const 16
        i32.sub
        local.set 6
        local.get 5
        i64.load offset=312
        local.set 11
        local.get 5
        i64.load offset=304
        local.set 3
      end
      local.get 5
      i32.const 288
      i32.add
      local.get 11
      i64.const 281474976710656
      i64.or
      local.tee 18
      i64.const 15
      i64.shl
      local.get 3
      i64.const 49
      i64.shr_u
      i64.or
      local.tee 2
      i64.const 0
      i64.const 8432131802713292800
      local.get 2
      i64.sub
      local.tee 4
      i64.const 0
      call $fn_534
      local.get 5
      i32.const 272
      i32.add
      i64.const 0
      local.get 5
      i64.load offset=296
      i64.sub
      i64.const 0
      local.get 4
      i64.const 0
      call $fn_534
      local.get 5
      i32.const 256
      i32.add
      local.get 5
      i64.load offset=280
      i64.const 1
      i64.shl
      local.get 5
      i64.load offset=272
      i64.const 63
      i64.shr_u
      i64.or
      local.tee 4
      i64.const 0
      local.get 2
      i64.const 0
      call $fn_534
      local.get 5
      i32.const 240
      i32.add
      local.get 4
      i64.const 0
      i64.const 0
      local.get 5
      i64.load offset=264
      i64.sub
      i64.const 0
      call $fn_534
      local.get 5
      i32.const 224
      i32.add
      local.get 5
      i64.load offset=248
      i64.const 1
      i64.shl
      local.get 5
      i64.load offset=240
      i64.const 63
      i64.shr_u
      i64.or
      local.tee 4
      i64.const 0
      local.get 2
      i64.const 0
      call $fn_534
      local.get 5
      i32.const 208
      i32.add
      local.get 4
      i64.const 0
      i64.const 0
      local.get 5
      i64.load offset=232
      i64.sub
      i64.const 0
      call $fn_534
      local.get 5
      i32.const 192
      i32.add
      local.get 5
      i64.load offset=216
      i64.const 1
      i64.shl
      local.get 5
      i64.load offset=208
      i64.const 63
      i64.shr_u
      i64.or
      local.tee 4
      i64.const 0
      local.get 2
      i64.const 0
      call $fn_534
      local.get 5
      i32.const 176
      i32.add
      local.get 4
      i64.const 0
      i64.const 0
      local.get 5
      i64.load offset=200
      i64.sub
      i64.const 0
      call $fn_534
      local.get 5
      i32.const 160
      i32.add
      local.get 2
      i64.const 0
      local.get 5
      i64.load offset=184
      i64.const 1
      i64.shl
      local.get 5
      i64.load offset=176
      i64.const 63
      i64.shr_u
      i64.or
      i64.const 1
      i64.sub
      local.tee 2
      i64.const 0
      call $fn_534
      local.get 5
      i32.const 144
      i32.add
      local.get 3
      i64.const 15
      i64.shl
      i64.const 0
      local.get 2
      i64.const 0
      call $fn_534
      local.get 5
      i32.const 112
      i32.add
      local.get 2
      i64.const 0
      i64.const 0
      local.get 5
      i64.load offset=168
      local.get 5
      i64.load offset=160
      local.tee 14
      local.get 5
      i64.load offset=152
      i64.add
      local.tee 4
      local.get 14
      i64.lt_u
      i64.extend_i32_u
      i64.add
      local.get 4
      i64.const 1
      i64.gt_u
      i64.extend_i32_u
      i64.add
      i64.sub
      i64.const 0
      call $fn_534
      local.get 5
      i32.const 128
      i32.add
      i64.const 1
      local.get 4
      i64.sub
      i64.const 0
      local.get 2
      i64.const 0
      call $fn_534
      local.get 6
      local.get 8
      local.get 7
      i32.sub
      i32.add
      local.tee 8
      i32.const 16383
      i32.add
      local.set 6
      block (result i64)  ;; label = @2
        local.get 5
        i64.load offset=112
        local.tee 19
        i64.const 1
        i64.shl
        local.tee 13
        local.get 5
        i64.load offset=136
        local.tee 15
        i64.const 1
        i64.shl
        local.get 5
        i64.load offset=128
        i64.const 63
        i64.shr_u
        i64.or
        i64.add
        local.tee 16
        i64.const 13927
        i64.sub
        local.tee 20
        i64.const 32
        i64.shr_u
        local.tee 2
        local.get 10
        i64.const 281474976710656
        i64.or
        local.tee 21
        i64.const 1
        i64.shl
        local.tee 22
        i64.const 32
        i64.shr_u
        local.tee 4
        i64.mul
        local.tee 17
        local.get 1
        i64.const 1
        i64.shl
        local.tee 14
        i64.const 32
        i64.shr_u
        local.tee 11
        local.get 16
        local.get 20
        i64.gt_u
        i64.extend_i32_u
        local.get 13
        local.get 16
        i64.gt_u
        i64.extend_i32_u
        local.get 5
        i64.load offset=120
        i64.const 1
        i64.shl
        local.get 19
        i64.const 63
        i64.shr_u
        i64.or
        local.get 15
        i64.const 63
        i64.shr_u
        i64.add
        i64.add
        i64.add
        i64.const 1
        i64.sub
        local.tee 19
        i64.const 32
        i64.shr_u
        local.tee 16
        i64.mul
        i64.add
        local.tee 13
        local.get 17
        i64.lt_u
        i64.extend_i32_u
        local.get 13
        local.get 13
        local.get 19
        i64.const 4294967295
        i64.and
        local.tee 19
        local.get 1
        i64.const 63
        i64.shr_u
        local.tee 23
        local.get 10
        i64.const 1
        i64.shl
        i64.or
        i64.const 4294967295
        i64.and
        local.tee 10
        i64.mul
        i64.add
        local.tee 13
        i64.gt_u
        i64.extend_i32_u
        i64.add
        local.get 4
        local.get 16
        i64.mul
        i64.add
        local.get 4
        local.get 19
        i64.mul
        local.tee 17
        local.get 10
        local.get 16
        i64.mul
        i64.add
        local.tee 15
        local.get 17
        i64.lt_u
        i64.extend_i32_u
        i64.const 32
        i64.shl
        local.get 15
        i64.const 32
        i64.shr_u
        i64.or
        i64.add
        local.get 13
        local.get 15
        i64.const 32
        i64.shl
        i64.add
        local.tee 15
        local.get 13
        i64.lt_u
        i64.extend_i32_u
        i64.add
        local.get 15
        local.get 15
        local.get 20
        i64.const 4294967295
        i64.and
        local.tee 20
        local.get 10
        i64.mul
        local.tee 13
        local.get 2
        local.get 11
        i64.mul
        i64.add
        local.tee 17
        local.get 13
        i64.lt_u
        i64.extend_i32_u
        local.get 17
        local.get 17
        local.get 19
        local.get 14
        i64.const 4294967294
        i64.and
        local.tee 13
        i64.mul
        i64.add
        local.tee 17
        i64.gt_u
        i64.extend_i32_u
        i64.add
        i64.add
        local.tee 15
        i64.gt_u
        i64.extend_i32_u
        i64.add
        local.get 15
        local.get 4
        local.get 20
        i64.mul
        local.tee 24
        local.get 13
        local.get 16
        i64.mul
        i64.add
        local.tee 4
        local.get 2
        local.get 10
        i64.mul
        i64.add
        local.tee 10
        local.get 11
        local.get 19
        i64.mul
        i64.add
        local.tee 16
        i64.const 32
        i64.shr_u
        local.get 10
        local.get 16
        i64.gt_u
        i64.extend_i32_u
        local.get 4
        local.get 24
        i64.lt_u
        i64.extend_i32_u
        local.get 4
        local.get 10
        i64.gt_u
        i64.extend_i32_u
        i64.add
        i64.add
        i64.const 32
        i64.shl
        i64.or
        i64.add
        local.tee 4
        local.get 15
        i64.lt_u
        i64.extend_i32_u
        i64.add
        local.get 4
        local.get 4
        local.get 17
        local.get 2
        local.get 13
        i64.mul
        local.tee 10
        local.get 11
        local.get 20
        i64.mul
        i64.add
        local.tee 2
        i64.const 32
        i64.shr_u
        local.get 2
        local.get 10
        i64.lt_u
        i64.extend_i32_u
        i64.const 32
        i64.shl
        i64.or
        i64.add
        local.tee 10
        local.get 17
        i64.lt_u
        i64.extend_i32_u
        local.get 10
        local.get 10
        local.get 16
        i64.const 32
        i64.shl
        i64.add
        local.tee 10
        i64.gt_u
        i64.extend_i32_u
        i64.add
        i64.add
        local.tee 4
        i64.gt_u
        i64.extend_i32_u
        i64.add
        local.get 4
        local.get 4
        local.get 10
        local.get 2
        i64.const 32
        i64.shl
        local.tee 2
        local.get 13
        local.get 20
        i64.mul
        i64.add
        local.get 2
        i64.lt_u
        i64.extend_i32_u
        i64.const -1
        i64.xor
        local.tee 2
        i64.gt_u
        local.get 2
        local.get 10
        i64.ne
        i32.and
        i64.extend_i32_u
        i64.add
        local.tee 4
        i64.gt_u
        i64.extend_i32_u
        i64.add
        local.tee 2
        i64.const 562949953421311
        i64.le_u
        if  ;; label = @3
          local.get 22
          local.get 23
          i64.or
          local.set 21
          local.get 5
          i32.const 80
          i32.add
          local.get 4
          local.get 2
          i64.const 281474976710656
          i64.lt_u
          local.tee 7
          i64.extend_i32_u
          local.tee 11
          i64.shl
          local.tee 10
          local.get 2
          local.get 11
          i64.shl
          local.get 4
          i64.const 1
          i64.shr_u
          local.get 7
          i32.const 63
          i32.xor
          i64.extend_i32_u
          i64.shr_u
          i64.or
          local.tee 4
          local.get 3
          local.get 18
          call $fn_534
          local.get 8
          i32.const 16382
          i32.add
          local.get 6
          local.get 7
          select
          i32.const 1
          i32.sub
          local.set 6
          local.get 1
          i64.const 49
          i64.shl
          local.get 5
          i64.load offset=88
          i64.sub
          local.get 5
          i64.load offset=80
          local.tee 1
          i64.const 0
          i64.ne
          i64.extend_i32_u
          i64.sub
          local.set 11
          i64.const 0
          local.get 1
          i64.sub
          br 1 (;@2;)
        end
        local.get 5
        i32.const 96
        i32.add
        local.get 2
        i64.const 63
        i64.shl
        local.get 4
        i64.const 1
        i64.shr_u
        i64.or
        local.tee 10
        local.get 2
        i64.const 1
        i64.shr_u
        local.tee 4
        local.get 3
        local.get 18
        call $fn_534
        local.get 1
        i64.const 48
        i64.shl
        local.get 5
        i64.load offset=104
        i64.sub
        local.get 5
        i64.load offset=96
        local.tee 2
        i64.const 0
        i64.ne
        i64.extend_i32_u
        i64.sub
        local.set 11
        local.get 1
        local.set 14
        i64.const 0
        local.get 2
        i64.sub
      end
      local.set 2
      local.get 6
      i32.const 32767
      i32.ge_s
      if  ;; label = @2
        local.get 12
        i64.const 9223090561878065152
        i64.or
        local.set 12
        i64.const 0
        local.set 1
        br 1 (;@1;)
      end
      block (result i64)  ;; label = @2
        local.get 6
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 11
          i64.const 1
          i64.shl
          local.get 2
          i64.const 63
          i64.shr_u
          i64.or
          local.set 1
          local.get 4
          i64.const 281474976710655
          i64.and
          local.get 6
          i64.extend_i32_u
          i64.const 48
          i64.shl
          i64.or
          local.set 11
          local.get 2
          i64.const 1
          i64.shl
          br 1 (;@2;)
        end
        local.get 6
        i32.const -113
        i32.le_s
        if  ;; label = @3
          i64.const 0
          local.set 1
          br 2 (;@1;)
        end
        local.get 5
        i32.const -64
        i32.sub
        local.get 10
        local.get 4
        i32.const 1
        local.get 6
        i32.sub
        call $fn_1578
        local.get 5
        i32.const 48
        i32.add
        local.get 14
        local.get 21
        local.get 6
        i32.const 112
        i32.add
        call $fn_739
        local.get 5
        i32.const 32
        i32.add
        local.get 3
        local.get 18
        local.get 5
        i64.load offset=64
        local.tee 10
        local.get 5
        i64.load offset=72
        local.tee 11
        call $fn_534
        local.get 5
        i64.load offset=56
        local.get 5
        i64.load offset=40
        i64.const 1
        i64.shl
        local.get 5
        i64.load offset=32
        local.tee 1
        i64.const 63
        i64.shr_u
        i64.or
        i64.sub
        local.get 5
        i64.load offset=48
        local.tee 2
        local.get 1
        i64.const 1
        i64.shl
        local.tee 4
        i64.lt_u
        i64.extend_i32_u
        i64.sub
        local.set 1
        local.get 2
        local.get 4
        i64.sub
      end
      local.set 2
      local.get 5
      i32.const 16
      i32.add
      local.get 3
      local.get 18
      i64.const 3
      i64.const 0
      call $fn_534
      local.get 5
      local.get 3
      local.get 18
      i64.const 5
      i64.const 0
      call $fn_534
      local.get 11
      local.get 10
      local.get 3
      local.get 10
      i64.const 1
      i64.and
      local.tee 3
      local.get 2
      i64.add
      local.tee 2
      i64.lt_u
      local.get 1
      local.get 2
      local.get 3
      i64.lt_u
      i64.extend_i32_u
      i64.add
      local.tee 1
      local.get 18
      i64.gt_u
      local.get 1
      local.get 18
      i64.eq
      select
      i64.extend_i32_u
      i64.add
      local.tee 3
      local.get 10
      i64.lt_u
      i64.extend_i32_u
      i64.add
      local.tee 4
      local.get 3
      local.get 3
      local.get 4
      i64.const 9223090561878065152
      i64.lt_u
      local.get 2
      local.get 5
      i64.load offset=16
      i64.gt_u
      local.get 1
      local.get 5
      i64.load offset=24
      local.tee 4
      i64.gt_u
      local.get 1
      local.get 4
      i64.eq
      select
      i32.and
      i64.extend_i32_u
      i64.add
      local.tee 3
      i64.gt_u
      i64.extend_i32_u
      i64.add
      local.tee 4
      local.get 3
      local.get 4
      i64.const 9223090561878065152
      i64.lt_u
      local.get 2
      local.get 5
      i64.load
      i64.gt_u
      local.get 1
      local.get 5
      i64.load offset=8
      local.tee 2
      i64.gt_u
      local.get 1
      local.get 2
      i64.eq
      select
      i32.and
      i64.extend_i32_u
      i64.add
      local.tee 1
      local.get 3
      i64.lt_u
      i64.extend_i32_u
      i64.add
      local.get 12
      i64.or
      local.set 12
    end
    local.get 0
    local.get 1
    i64.store
    local.get 0
    local.get 12
    i64.store offset=8
    local.get 5
    i32.const 336
    i32.add
    global.set 0)
  ;; Function 6033
  ;; Public source: __getf2 | match: exact
  (func $fn_6033 (type 243) (param i64 i64 i64) (result i32)
    (local i32 i64 i64)
    i32.const -1
    local.set 3
    block  ;; label = @1
      local.get 0
      i64.const 0
      i64.ne
      local.get 1
      i64.const 9223372036854775807
      i64.and
      local.tee 4
      i64.const 9223090561878065152
      i64.gt_u
      local.get 4
      i64.const 9223090561878065152
      i64.eq
      select
      br_if 0 (;@1;)
      local.get 2
      i64.const 9223372036854775807
      i64.and
      local.tee 5
      i64.const 9223090561878065152
      i64.gt_u
      local.get 5
      i64.const 9223090561878065152
      i64.ne
      i32.and
      br_if 0 (;@1;)
      local.get 0
      local.get 4
      local.get 5
      i64.or
      i64.or
      i64.eqz
      if  ;; label = @2
        i32.const 0
        return
      end
      local.get 1
      local.get 2
      i64.and
      i64.const 0
      i64.ge_s
      if  ;; label = @2
        local.get 1
        local.get 2
        i64.ne
        local.get 1
        local.get 2
        i64.lt_s
        i32.and
        br_if 1 (;@1;)
        local.get 0
        local.get 1
        local.get 2
        i64.xor
        i64.or
        i64.const 0
        i64.ne
        return
      end
      local.get 0
      i64.const 0
      i64.ne
      local.get 1
      local.get 2
      i64.gt_s
      local.get 1
      local.get 2
      i64.eq
      select
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      local.get 2
      i64.xor
      i64.or
      i64.const 0
      i64.ne
      local.set 3
    end
    local.get 3)
  ;; Function 6034
  ;; Public source: fmodl | match: close
  (func $fn_6034 (type 73) (param i32 i64 i64 i64 i64)
    (local i32 i32 i32 i32 i64 i64 i64)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          local.get 4
          i64.const 0
          i64.const 0
          call $fn_1579
          i32.eqz
          br_if 0 (;@3;)
          block (result i32)  ;; label = @4
            local.get 4
            i64.const 281474976710655
            i64.and
            local.set 10
            block (result i32)  ;; label = @5
              local.get 4
              i64.const 48
              i64.shr_u
              i32.wrap_i64
              i32.const 32767
              i32.and
              local.tee 7
              i32.const 32767
              i32.ne
              if  ;; label = @6
                i32.const 4
                local.get 7
                br_if 1 (;@5;)
                drop
                i32.const 2
                i32.const 3
                local.get 3
                local.get 10
                i64.or
                i64.eqz
                select
                br 2 (;@4;)
              end
              local.get 3
              local.get 10
              i64.or
              i64.eqz
            end
          end
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i64.const 48
          i64.shr_u
          i32.wrap_i64
          local.tee 8
          i32.const 32767
          i32.and
          local.tee 6
          i32.const 32767
          i32.ne
          br_if 1 (;@2;)
        end
        local.get 5
        i32.const 16
        i32.add
        local.get 1
        local.get 2
        local.get 3
        local.get 4
        call $fn_480
        local.get 5
        local.get 5
        i64.load offset=16
        local.tee 2
        local.get 5
        i64.load offset=24
        local.tee 1
        local.get 2
        local.get 1
        call $fn_6032
        local.get 5
        i64.load offset=8
        local.set 2
        local.get 5
        i64.load
        local.set 4
        br 1 (;@1;)
      end
      local.get 1
      local.get 2
      i64.const 9223372036854775807
      i64.and
      local.tee 10
      local.get 3
      local.get 4
      i64.const 9223372036854775807
      i64.and
      local.tee 9
      call $fn_1579
      i32.const 0
      i32.le_s
      if  ;; label = @2
        local.get 1
        local.get 10
        local.get 3
        local.get 9
        call $fn_1579
        if  ;; label = @3
          local.get 1
          local.set 4
          br 2 (;@1;)
        end
        local.get 5
        i32.const 112
        i32.add
        local.get 1
        local.get 2
        i64.const 0
        i64.const 0
        call $fn_480
        local.get 5
        i64.load offset=120
        local.set 2
        local.get 5
        i64.load offset=112
        local.set 4
        br 1 (;@1;)
      end
      local.get 4
      i64.const 48
      i64.shr_u
      i32.wrap_i64
      i32.const 32767
      i32.and
      local.set 7
      local.get 6
      if (result i64)  ;; label = @2
        local.get 1
      else
        local.get 5
        i32.const 96
        i32.add
        local.get 1
        local.get 10
        i64.const 0
        i64.const 4645181540655955968
        call $fn_480
        local.get 5
        i64.load offset=104
        local.tee 10
        i64.const 48
        i64.shr_u
        i32.wrap_i64
        i32.const 120
        i32.sub
        local.set 6
        local.get 5
        i64.load offset=96
      end
      local.set 4
      local.get 7
      i32.eqz
      if  ;; label = @2
        local.get 5
        i32.const 80
        i32.add
        local.get 3
        local.get 9
        i64.const 0
        i64.const 4645181540655955968
        call $fn_480
        local.get 5
        i64.load offset=88
        local.tee 9
        i64.const 48
        i64.shr_u
        i32.wrap_i64
        i32.const 120
        i32.sub
        local.set 7
        local.get 5
        i64.load offset=80
        local.set 3
      end
      local.get 9
      i64.const 281474976710655
      i64.and
      i64.const 281474976710656
      i64.or
      local.set 11
      local.get 10
      i64.const 281474976710655
      i64.and
      i64.const 281474976710656
      i64.or
      local.set 10
      local.get 6
      local.get 7
      i32.gt_s
      if  ;; label = @2
        loop  ;; label = @3
          block (result i64)  ;; label = @4
            local.get 10
            local.get 11
            i64.sub
            local.get 3
            local.get 4
            i64.gt_u
            i64.extend_i32_u
            i64.sub
            local.tee 9
            i64.const 0
            i64.ge_s
            if  ;; label = @5
              local.get 9
              local.get 4
              local.get 3
              i64.sub
              local.tee 4
              i64.or
              i64.eqz
              if  ;; label = @6
                local.get 5
                i32.const 32
                i32.add
                local.get 1
                local.get 2
                i64.const 0
                i64.const 0
                call $fn_480
                local.get 5
                i64.load offset=40
                local.set 2
                local.get 5
                i64.load offset=32
                local.set 4
                br 5 (;@1;)
              end
              local.get 9
              i64.const 1
              i64.shl
              local.get 4
              i64.const 63
              i64.shr_u
              i64.or
              br 1 (;@4;)
            end
            local.get 10
            i64.const 1
            i64.shl
            local.get 4
            i64.const 63
            i64.shr_u
            i64.or
          end
          local.set 10
          local.get 4
          i64.const 1
          i64.shl
          local.set 4
          local.get 6
          i32.const 1
          i32.sub
          local.tee 6
          local.get 7
          i32.gt_s
          br_if 0 (;@3;)
        end
        local.get 7
        local.set 6
      end
      block  ;; label = @2
        local.get 10
        local.get 11
        i64.sub
        local.get 3
        local.get 4
        i64.gt_u
        i64.extend_i32_u
        i64.sub
        local.tee 9
        i64.const 0
        i64.lt_s
        if  ;; label = @3
          local.get 10
          local.set 9
          br 1 (;@2;)
        end
        local.get 9
        local.get 4
        local.get 3
        i64.sub
        local.tee 4
        i64.or
        i64.const 0
        i64.ne
        br_if 0 (;@2;)
        local.get 5
        i32.const 48
        i32.add
        local.get 1
        local.get 2
        i64.const 0
        i64.const 0
        call $fn_480
        local.get 5
        i64.load offset=56
        local.set 2
        local.get 5
        i64.load offset=48
        local.set 4
        br 1 (;@1;)
      end
      local.get 9
      i64.const 281474976710655
      i64.le_u
      if  ;; label = @2
        loop  ;; label = @3
          local.get 4
          i64.const 63
          i64.shr_u
          local.get 6
          i32.const 1
          i32.sub
          local.set 6
          local.get 4
          i64.const 1
          i64.shl
          local.set 4
          local.get 9
          i64.const 1
          i64.shl
          i64.or
          local.tee 9
          i64.const 281474976710656
          i64.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 8
      i32.const 32768
      i32.and
      local.set 7
      local.get 6
      i32.const 0
      i32.le_s
      if  ;; label = @2
        local.get 5
        i32.const -64
        i32.sub
        local.get 4
        local.get 9
        i64.const 281474976710655
        i64.and
        local.get 6
        i32.const 120
        i32.add
        local.get 7
        i32.or
        i64.extend_i32_u
        i64.const 48
        i64.shl
        i64.or
        i64.const 0
        i64.const 4577627546245398528
        call $fn_480
        local.get 5
        i64.load offset=72
        local.set 2
        local.get 5
        i64.load offset=64
        local.set 4
        br 1 (;@1;)
      end
      local.get 9
      i64.const 281474976710655
      i64.and
      local.get 6
      local.get 7
      i32.or
      i64.extend_i32_u
      i64.const 48
      i64.shl
      i64.or
      local.set 2
    end
    local.get 0
    local.get 4
    i64.store
    local.get 0
    local.get 2
    i64.store offset=8
    local.get 5
    i32.const 128
    i32.add
    global.set 0)
  ;; Function 6035
  ;; Public source: checkint | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_6035 (type 244) (param i64) (result i32)
    (local i32 i64)
    block (result i32)  ;; label = @1
      i32.const 0
      local.get 0
      i64.const 52
      i64.shr_u
      i32.wrap_i64
      i32.const 2047
      i32.and
      local.tee 1
      i32.const 1023
      i32.lt_u
      br_if 0 (;@1;)
      drop
      i32.const 2
      local.get 1
      i32.const 1075
      i32.gt_u
      br_if 0 (;@1;)
      drop
      i32.const 0
      i64.const 1
      i32.const 1075
      local.get 1
      i32.sub
      i64.extend_i32_u
      i64.shl
      local.tee 2
      i64.const 1
      i64.sub
      local.get 0
      i64.and
      i64.const 0
      i64.ne
      br_if 0 (;@1;)
      drop
      i32.const 2
      i32.const 1
      local.get 0
      local.get 2
      i64.and
      i64.eqz
      select
    end)
  ;; Function 6036
  ;; Public source: fwrite | match: likely
  (func $fn_6036 (type 8) (param i32 i32 i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 2
    i32.mul
    local.tee 0
    local.get 3
    call $fn_6037
    local.tee 3
    local.get 0
    i32.eq
    if  ;; label = @1
      local.get 2
      i32.const 0
      local.get 1
      select
      return
    end
    local.get 3
    local.get 1
    i32.div_u)
  ;; Function 6037
  ;; Public source: __fwritex | match: exact
  (func $fn_6037 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.load offset=16
      local.tee 3
      if (result i32)  ;; label = @2
        local.get 3
      else
        local.get 2
        call $fn_3673
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=16
      end
      local.get 2
      i32.load offset=20
      local.tee 4
      i32.sub
      local.get 1
      i32.lt_u
      if  ;; label = @2
        local.get 2
        local.get 0
        local.get 1
        local.get 2
        i32.load offset=36
        call_indirect (type 5)
        return
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load offset=80
          i32.const 0
          i32.lt_s
          br_if 0 (;@3;)
          local.get 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          local.set 3
          loop  ;; label = @4
            local.get 0
            local.get 3
            i32.add
            local.tee 5
            i32.const 1
            i32.sub
            i32.load8_u
            i32.const 10
            i32.ne
            if  ;; label = @5
              local.get 3
              i32.const 1
              i32.sub
              local.tee 3
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
          end
          local.get 2
          local.get 0
          local.get 3
          local.get 2
          i32.load offset=36
          call_indirect (type 5)
          local.tee 4
          local.get 3
          i32.lt_u
          br_if 2 (;@1;)
          local.get 1
          local.get 3
          i32.sub
          local.set 1
          local.get 2
          i32.load offset=20
          local.set 4
          br 1 (;@2;)
        end
        local.get 0
        local.set 5
        i32.const 0
        local.set 3
      end
      local.get 4
      local.get 5
      local.get 1
      call $fn_1063
      local.get 2
      local.get 2
      i32.load offset=20
      local.get 1
      i32.add
      i32.store offset=20
      local.get 1
      local.get 3
      i32.add
      local.set 4
    end
    local.get 4)
  ;; Function 6038
  ;; Public source: __overflow | match: exact
  (func $fn_6038 (type 0) (param i32)
    (local i32 i32)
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
          call $fn_3673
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
      call_indirect (type 5)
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
  ;; Function 6039
  ;; Initial table slot: 9013
  (func $fn_6039 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 1852928
    i32.store
    local.get 0
    i32.load offset=32
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=28
      local.tee 1
      local.get 2
      i32.const 12
      i32.mul
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 1
        i32.load8_s offset=11
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 1
          i32.load offset=8
          drop
          local.get 1
          i32.load
          call $free
        end
        local.get 1
        i32.const 12
        i32.add
        local.tee 1
        local.get 2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=36
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=28
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load offset=16
    local.tee 1
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        i32.load
        block  ;; label = @3
          local.get 1
          i32.load offset=20
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          local.get 3
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 1
        i32.load8_s offset=19
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 1
          i32.load offset=16
          drop
          local.get 1
          i32.load offset=8
          call $free
        end
        local.get 1
        call $free
        local.tee 1
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load offset=8
    local.set 2
    local.get 0
    i32.const 0
    i32.store offset=8
    local.get 2
    if  ;; label = @1
      local.get 0
      i32.load offset=12
      drop
      local.get 2
      call $free
    end
    local.get 0)
  ;; Function 6040
  ;; Direct call path from pencil_typeface_provider_register_font
  ;; Direct callers in the API: pencil_typeface_provider_register_font
  (func $via_typeface_provider_register_font_6040 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 7
    global.set 0
    block  ;; label = @1
      local.get 2
      i32.load
      local.tee 3
      i32.load
      if  ;; label = @2
        local.get 7
        local.get 3
        i32.const 8
        i32.add
        local.tee 8
        i32.store offset=28
        local.get 8
        call $fn_218
        local.tee 5
        i32.const 2147483640
        i32.ge_u
        br_if 1 (;@1;)
        local.get 0
        i32.const 8
        i32.add
        local.set 10
        block  ;; label = @3
          block  ;; label = @4
            local.get 5
            i32.const 11
            i32.ge_u
            if  ;; label = @5
              local.get 5
              i32.const 7
              i32.or
              local.tee 4
              i32.const 1
              i32.add
              call $allocate_or_abort_207
              local.set 3
              local.get 7
              local.get 4
              i32.const 2147483647
              i32.sub
              i32.store offset=24
              local.get 7
              local.get 3
              i32.store offset=16
              local.get 7
              local.get 5
              i32.store offset=20
              br 1 (;@4;)
            end
            local.get 7
            local.get 5
            i32.store8 offset=27
            local.get 7
            i32.const 16
            i32.add
            local.set 3
            local.get 5
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          local.get 8
          local.get 5
          memory.copy
        end
        local.get 3
        local.get 5
        i32.add
        i32.const 0
        i32.store8
        block (result i32)  ;; label = @3
          local.get 7
          i32.const 16
          i32.add
          local.tee 3
          i32.load offset=4
          local.get 3
          i32.load8_s offset=11
          local.tee 5
          local.get 5
          i32.const 0
          i32.lt_s
          local.tee 5
          select
          local.tee 8
          local.set 6
          local.get 3
          i32.load
          local.get 3
          local.get 5
          select
          local.tee 9
          local.set 4
          block  ;; label = @4
            local.get 8
            local.tee 3
            i32.const 4
            i32.lt_u
            br_if 0 (;@4;)
            block (result i32)  ;; label = @5
              local.get 3
              i32.const 4
              i32.sub
              local.tee 3
              i32.const 4
              i32.and
              if  ;; label = @6
                local.get 8
                local.set 5
                local.get 9
                br 1 (;@5;)
              end
              local.get 9
              i32.load align=1
              i32.const 1540483477
              i32.mul
              local.tee 5
              i32.const 24
              i32.shr_u
              local.get 5
              i32.xor
              i32.const 1540483477
              i32.mul
              local.get 8
              i32.const 1540483477
              i32.mul
              i32.xor
              local.set 6
              local.get 3
              local.set 5
              local.get 9
              i32.const 4
              i32.add
            end
            local.set 4
            local.get 3
            i32.const 4
            i32.lt_u
            br_if 0 (;@4;)
            local.get 5
            local.set 3
            loop  ;; label = @5
              local.get 4
              i32.load offset=4 align=1
              i32.const 1540483477
              i32.mul
              local.tee 5
              i32.const 24
              i32.shr_u
              local.get 5
              i32.xor
              i32.const 1540483477
              i32.mul
              local.get 4
              i32.load align=1
              i32.const 1540483477
              i32.mul
              local.tee 5
              i32.const 24
              i32.shr_u
              local.get 5
              i32.xor
              i32.const 1540483477
              i32.mul
              local.get 6
              i32.const 1540483477
              i32.mul
              i32.xor
              i32.const 1540483477
              i32.mul
              i32.xor
              local.set 6
              local.get 4
              i32.const 8
              i32.add
              local.set 4
              local.get 3
              i32.const 8
              i32.sub
              local.tee 3
              i32.const 3
              i32.gt_u
              br_if 0 (;@5;)
            end
          end
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 3
                  i32.const 1
                  i32.sub
                  br_table 2 (;@5;) 1 (;@6;) 0 (;@7;) 3 (;@4;)
                end
                local.get 4
                i32.load8_u offset=2
                i32.const 16
                i32.shl
                local.get 6
                i32.xor
                local.set 6
              end
              local.get 4
              i32.load8_u offset=1
              i32.const 8
              i32.shl
              local.get 6
              i32.xor
              local.set 6
            end
            local.get 6
            local.get 4
            i32.load8_u
            i32.xor
            i32.const 1540483477
            i32.mul
            local.set 6
          end
          i32.const 0
          local.set 3
          block  ;; label = @4
            local.get 10
            i32.load offset=4
            local.tee 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 10
            i32.load
            block (result i32)  ;; label = @5
              local.get 6
              i32.const 13
              i32.shr_u
              local.get 6
              i32.xor
              i32.const 1540483477
              i32.mul
              local.tee 4
              i32.const 15
              i32.shr_u
              local.get 4
              i32.xor
              local.tee 6
              local.get 5
              i32.const 1
              i32.sub
              i32.and
              local.get 5
              i32.popcnt
              local.tee 13
              i32.const 1
              i32.le_u
              br_if 0 (;@5;)
              drop
              local.get 6
              local.get 5
              local.get 6
              i32.gt_u
              br_if 0 (;@5;)
              drop
              local.get 6
              local.get 5
              i32.rem_u
            end
            local.tee 11
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            i32.load
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            block  ;; label = @5
              block  ;; label = @6
                local.get 13
                i32.const 1
                i32.le_u
                if  ;; label = @7
                  local.get 5
                  i32.const 1
                  i32.sub
                  local.set 3
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 6
                      local.get 4
                      i32.load offset=4
                      local.tee 5
                      i32.ne
                      if  ;; label = @10
                        local.get 3
                        local.get 5
                        i32.and
                        local.get 11
                        i32.ne
                        br_if 4 (;@6;)
                        br 1 (;@9;)
                      end
                      local.get 4
                      i32.load offset=12
                      local.get 4
                      i32.load8_s offset=19
                      local.tee 5
                      local.get 5
                      i32.const 0
                      i32.lt_s
                      local.tee 5
                      select
                      local.get 8
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 4
                      i32.load offset=8
                      local.get 4
                      i32.const 8
                      i32.add
                      local.get 5
                      select
                      local.get 9
                      local.get 8
                      call $fn_219
                      i32.eqz
                      br_if 4 (;@5;)
                    end
                    local.get 4
                    i32.load
                    local.tee 4
                    br_if 0 (;@8;)
                  end
                  br 1 (;@6;)
                end
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 6
                    local.get 4
                    i32.load offset=4
                    local.tee 3
                    i32.ne
                    if  ;; label = @9
                      local.get 3
                      local.get 5
                      i32.ge_u
                      if (result i32)  ;; label = @10
                        local.get 3
                        local.get 5
                        i32.rem_u
                      else
                        local.get 3
                      end
                      local.get 11
                      i32.ne
                      br_if 3 (;@6;)
                      br 1 (;@8;)
                    end
                    local.get 4
                    i32.load offset=12
                    local.get 4
                    i32.load8_s offset=19
                    local.tee 3
                    local.get 3
                    i32.const 0
                    i32.lt_s
                    local.tee 3
                    select
                    local.get 8
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 4
                    i32.load offset=8
                    local.get 4
                    i32.const 8
                    i32.add
                    local.get 3
                    select
                    local.get 9
                    local.get 8
                    call $fn_219
                    i32.eqz
                    br_if 3 (;@5;)
                  end
                  local.get 4
                  i32.load
                  local.tee 4
                  br_if 0 (;@7;)
                end
              end
              i32.const 0
              br 2 (;@3;)
            end
            local.get 4
            local.set 3
          end
          local.get 3
        end
        local.set 3
        local.get 7
        i32.load8_s offset=27
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 7
          i32.load offset=24
          drop
          local.get 7
          i32.load offset=16
          call $free
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.eqz
            if  ;; label = @5
              i32.const 28
              call $allocate_or_abort_207
              local.tee 8
              i64.const 4294967296
              i64.store offset=12 align=4
              local.get 8
              i64.const 1
              i64.store offset=4 align=4
              local.get 8
              i32.const 1852892
              i32.store
              block  ;; label = @6
                local.get 2
                i32.load
                local.tee 2
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                i32.const 1853300
                i32.eq
                br_if 0 (;@6;)
                local.get 2
                i32.const 1
                i32.atomic.rmw.add offset=4
                drop
              end
              local.get 8
              local.get 2
              i32.store offset=20
              local.get 8
              i32.const 1853300
              i32.store offset=24
              local.get 7
              i32.load offset=28
              local.tee 5
              call $fn_218
              local.tee 2
              i32.const 2147483640
              i32.ge_u
              br_if 4 (;@1;)
              block  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  i32.const 11
                  i32.ge_u
                  if  ;; label = @8
                    local.get 2
                    i32.const 7
                    i32.or
                    local.tee 4
                    i32.const 1
                    i32.add
                    call $allocate_or_abort_207
                    local.set 3
                    local.get 7
                    local.get 4
                    i32.const 2147483647
                    i32.sub
                    i32.store offset=24
                    local.get 7
                    local.get 3
                    i32.store offset=16
                    local.get 7
                    local.get 2
                    i32.store offset=20
                    br 1 (;@7;)
                  end
                  local.get 7
                  local.get 2
                  i32.store8 offset=27
                  local.get 7
                  i32.const 16
                  i32.add
                  local.set 3
                  local.get 2
                  i32.eqz
                  br_if 1 (;@6;)
                end
                local.get 2
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                local.get 5
                local.get 2
                memory.copy
              end
              i32.const 0
              local.set 13
              local.get 2
              local.get 3
              i32.add
              i32.const 0
              i32.store8
              local.get 7
              local.get 7
              i32.const 16
              i32.add
              local.tee 2
              i32.store offset=36
              i32.const 0
              local.set 9
              local.get 2
              i32.load offset=4
              local.get 2
              i32.load8_s offset=11
              local.tee 3
              local.get 3
              i32.const 0
              i32.lt_s
              local.tee 3
              select
              local.tee 5
              local.set 6
              local.get 2
              i32.load
              local.get 2
              local.get 3
              select
              local.tee 11
              local.set 4
              block  ;; label = @6
                local.get 5
                local.tee 2
                i32.const 4
                i32.lt_u
                br_if 0 (;@6;)
                block (result i32)  ;; label = @7
                  local.get 2
                  i32.const 4
                  i32.sub
                  local.tee 2
                  i32.const 4
                  i32.and
                  if  ;; label = @8
                    local.get 5
                    local.set 3
                    local.get 11
                    br 1 (;@7;)
                  end
                  local.get 11
                  i32.load align=1
                  i32.const 1540483477
                  i32.mul
                  local.tee 3
                  i32.const 24
                  i32.shr_u
                  local.get 3
                  i32.xor
                  i32.const 1540483477
                  i32.mul
                  local.get 5
                  i32.const 1540483477
                  i32.mul
                  i32.xor
                  local.set 6
                  local.get 2
                  local.set 3
                  local.get 11
                  i32.const 4
                  i32.add
                end
                local.set 4
                local.get 2
                i32.const 4
                i32.lt_u
                br_if 0 (;@6;)
                local.get 3
                local.set 2
                loop  ;; label = @7
                  local.get 4
                  i32.load offset=4 align=1
                  i32.const 1540483477
                  i32.mul
                  local.tee 3
                  i32.const 24
                  i32.shr_u
                  local.get 3
                  i32.xor
                  i32.const 1540483477
                  i32.mul
                  local.get 4
                  i32.load align=1
                  i32.const 1540483477
                  i32.mul
                  local.tee 3
                  i32.const 24
                  i32.shr_u
                  local.get 3
                  i32.xor
                  i32.const 1540483477
                  i32.mul
                  local.get 6
                  i32.const 1540483477
                  i32.mul
                  i32.xor
                  i32.const 1540483477
                  i32.mul
                  i32.xor
                  local.set 6
                  local.get 4
                  i32.const 8
                  i32.add
                  local.set 4
                  local.get 2
                  i32.const 8
                  i32.sub
                  local.tee 2
                  i32.const 3
                  i32.gt_u
                  br_if 0 (;@7;)
                end
              end
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      i32.const 1
                      i32.sub
                      br_table 2 (;@7;) 1 (;@8;) 0 (;@9;) 3 (;@6;)
                    end
                    local.get 4
                    i32.load8_u offset=2
                    i32.const 16
                    i32.shl
                    local.get 6
                    i32.xor
                    local.set 6
                  end
                  local.get 4
                  i32.load8_u offset=1
                  i32.const 8
                  i32.shl
                  local.get 6
                  i32.xor
                  local.set 6
                end
                local.get 6
                local.get 4
                i32.load8_u
                i32.xor
                i32.const 1540483477
                i32.mul
                local.set 6
              end
              local.get 6
              i32.const 13
              i32.shr_u
              local.get 6
              i32.xor
              i32.const 1540483477
              i32.mul
              local.tee 2
              i32.const 15
              i32.shr_u
              local.get 2
              i32.xor
              local.set 2
              local.get 7
              block (result i32)  ;; label = @6
                block  ;; label = @7
                  local.get 10
                  i32.load offset=4
                  local.tee 6
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 10
                  i32.load
                  block (result i32)  ;; label = @8
                    local.get 2
                    local.get 6
                    i32.const 1
                    i32.sub
                    i32.and
                    local.get 6
                    i32.popcnt
                    local.tee 3
                    i32.const 1
                    i32.le_u
                    br_if 0 (;@8;)
                    drop
                    local.get 2
                    local.get 2
                    local.get 6
                    i32.lt_u
                    br_if 0 (;@8;)
                    drop
                    local.get 2
                    local.get 6
                    i32.rem_u
                  end
                  local.tee 9
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.tee 4
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 4
                  i32.load
                  local.tee 4
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 3
                  i32.const 1
                  i32.le_u
                  if  ;; label = @8
                    local.get 6
                    i32.const 1
                    i32.sub
                    local.set 3
                    loop  ;; label = @9
                      block  ;; label = @10
                        local.get 2
                        local.get 4
                        i32.load offset=4
                        local.tee 12
                        i32.ne
                        if  ;; label = @11
                          local.get 3
                          local.get 12
                          i32.and
                          local.get 9
                          i32.eq
                          br_if 1 (;@10;)
                          br 4 (;@7;)
                        end
                        local.get 4
                        i32.load offset=12
                        local.get 4
                        i32.load8_s offset=19
                        local.tee 12
                        local.get 12
                        i32.const 0
                        i32.lt_s
                        local.tee 12
                        select
                        local.get 5
                        i32.ne
                        br_if 0 (;@10;)
                        i32.const 0
                        local.get 4
                        i32.load offset=8
                        local.get 4
                        i32.const 8
                        i32.add
                        local.get 12
                        select
                        local.get 11
                        local.get 5
                        call $fn_219
                        i32.eqz
                        br_if 4 (;@6;)
                        drop
                      end
                      local.get 4
                      i32.load
                      local.tee 4
                      br_if 0 (;@9;)
                    end
                    br 1 (;@7;)
                  end
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      local.get 4
                      i32.load offset=4
                      local.tee 3
                      i32.ne
                      if  ;; label = @10
                        local.get 3
                        local.get 6
                        i32.ge_u
                        if (result i32)  ;; label = @11
                          local.get 3
                          local.get 6
                          i32.rem_u
                        else
                          local.get 3
                        end
                        local.get 9
                        i32.eq
                        br_if 1 (;@9;)
                        br 3 (;@7;)
                      end
                      local.get 4
                      i32.load offset=12
                      local.get 4
                      i32.load8_s offset=19
                      local.tee 3
                      local.get 3
                      i32.const 0
                      i32.lt_s
                      local.tee 3
                      select
                      local.get 5
                      i32.ne
                      br_if 0 (;@9;)
                      i32.const 0
                      local.get 4
                      i32.load offset=8
                      local.get 4
                      i32.const 8
                      i32.add
                      local.get 3
                      select
                      local.get 11
                      local.get 5
                      call $fn_219
                      i32.eqz
                      br_if 3 (;@6;)
                      drop
                    end
                    local.get 4
                    i32.load
                    local.tee 4
                    br_if 0 (;@8;)
                  end
                end
                i32.const 24
                call $allocate_or_abort_207
                local.tee 4
                local.get 2
                i32.store offset=4
                local.get 4
                i32.const 0
                i32.store
                local.get 4
                local.get 7
                i32.load offset=36
                local.tee 3
                i64.load align=4
                i64.store offset=8 align=4
                local.get 4
                local.get 3
                i32.load offset=8
                i32.store offset=16
                local.get 3
                i64.const 0
                i64.store align=4
                local.get 3
                i32.const 0
                i32.store offset=8
                local.get 4
                i32.const 0
                i32.store offset=20
                local.get 10
                f32.load offset=16
                local.set 14
                local.get 10
                i32.load offset=12
                i32.const 1
                i32.add
                f32.convert_i32_u
                local.set 15
                block  ;; label = @7
                  local.get 6
                  if  ;; label = @8
                    local.get 14
                    local.get 6
                    f32.convert_i32_u
                    f32.mul
                    local.get 15
                    f32.lt
                    i32.eqz
                    br_if 1 (;@7;)
                  end
                  block  ;; label = @8
                    block (result i32)  ;; label = @9
                      i32.const 2
                      local.get 6
                      local.get 6
                      i32.const 1
                      i32.sub
                      i32.and
                      i32.const 0
                      i32.ne
                      local.get 6
                      i32.const 3
                      i32.lt_u
                      i32.or
                      local.get 6
                      i32.const 1
                      i32.shl
                      i32.or
                      local.tee 3
                      local.get 15
                      local.get 14
                      f32.div
                      f32.ceil
                      i32.trunc_sat_f32_u
                      local.tee 5
                      local.get 3
                      local.get 5
                      i32.gt_u
                      select
                      local.tee 3
                      i32.const 1
                      i32.eq
                      br_if 0 (;@9;)
                      drop
                      local.get 3
                      local.get 3
                      local.get 3
                      i32.const 1
                      i32.sub
                      i32.and
                      i32.eqz
                      br_if 0 (;@9;)
                      drop
                      local.get 3
                      call $via_typeface_provider_register_font_795
                    end
                    local.tee 3
                    local.get 10
                    i32.load offset=4
                    local.tee 5
                    i32.le_u
                    if  ;; label = @9
                      local.get 3
                      local.get 5
                      i32.ge_u
                      br_if 1 (;@8;)
                      local.get 10
                      i32.load offset=12
                      f32.convert_i32_u
                      local.get 10
                      f32.load offset=16
                      f32.div
                      f32.ceil
                      i32.trunc_sat_f32_u
                      local.set 9
                      local.get 5
                      local.get 3
                      block (result i32)  ;; label = @10
                        block  ;; label = @11
                          local.get 5
                          i32.const 3
                          i32.lt_u
                          br_if 0 (;@11;)
                          local.get 5
                          i32.popcnt
                          i32.const 1
                          i32.gt_u
                          br_if 0 (;@11;)
                          local.get 9
                          i32.const 1
                          i32.const 32
                          local.get 9
                          i32.const 1
                          i32.sub
                          i32.clz
                          i32.sub
                          i32.shl
                          local.get 9
                          i32.const 2
                          i32.lt_u
                          select
                          br 1 (;@10;)
                        end
                        local.get 9
                        call $via_typeface_provider_register_font_795
                      end
                      local.tee 9
                      local.get 3
                      local.get 9
                      i32.gt_u
                      select
                      local.tee 3
                      i32.le_u
                      br_if 1 (;@8;)
                    end
                    local.get 10
                    local.get 3
                    call $via_typeface_provider_register_font_1301
                  end
                  local.get 10
                  i32.load offset=4
                  local.tee 6
                  local.get 6
                  i32.const 1
                  i32.sub
                  local.tee 3
                  i32.and
                  i32.eqz
                  if  ;; label = @8
                    local.get 2
                    local.get 3
                    i32.and
                    local.set 9
                    br 1 (;@7;)
                  end
                  local.get 2
                  local.get 6
                  i32.lt_u
                  if  ;; label = @8
                    local.get 2
                    local.set 9
                    br 1 (;@7;)
                  end
                  local.get 2
                  local.get 6
                  i32.rem_u
                  local.set 9
                end
                block  ;; label = @7
                  local.get 10
                  i32.load
                  local.tee 3
                  local.get 9
                  i32.const 2
                  i32.shl
                  i32.add
                  local.tee 5
                  i32.load
                  local.tee 2
                  i32.eqz
                  if  ;; label = @8
                    local.get 4
                    local.get 10
                    i32.const 8
                    i32.add
                    local.tee 2
                    i32.load
                    i32.store
                    local.get 10
                    local.get 4
                    i32.store offset=8
                    local.get 5
                    local.get 2
                    i32.store
                    local.get 4
                    i32.load
                    local.tee 2
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 2
                    i32.load offset=4
                    local.set 2
                    block  ;; label = @9
                      local.get 6
                      local.get 6
                      i32.const 1
                      i32.sub
                      local.tee 5
                      i32.and
                      i32.eqz
                      if  ;; label = @10
                        local.get 2
                        local.get 5
                        i32.and
                        local.set 2
                        br 1 (;@9;)
                      end
                      local.get 2
                      local.get 6
                      i32.lt_u
                      br_if 0 (;@9;)
                      local.get 2
                      local.get 6
                      i32.rem_u
                      local.set 2
                    end
                    local.get 3
                    local.get 2
                    i32.const 2
                    i32.shl
                    i32.add
                    local.get 4
                    i32.store
                    br 1 (;@7;)
                  end
                  local.get 4
                  local.get 2
                  i32.load
                  i32.store
                  local.get 2
                  local.get 4
                  i32.store
                end
                local.get 10
                local.get 10
                i32.load offset=12
                i32.const 1
                i32.add
                i32.store offset=12
                i32.const 1
              end
              i32.store8 offset=44
              local.get 7
              local.get 4
              i32.store offset=40
              local.get 7
              i32.load offset=40
              local.tee 3
              i32.load offset=20
              local.set 2
              local.get 3
              local.get 8
              i32.store offset=20
              block  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.eq
                  if  ;; label = @8
                    local.get 2
                    local.get 2
                    i32.load
                    i32.load offset=8
                    call_indirect (type 0)
                  end
                  local.get 3
                  i32.load offset=20
                  local.tee 8
                  br_if 0 (;@7;)
                  i32.const 0
                  local.set 8
                  i32.const 1
                  local.set 13
                  br 1 (;@6;)
                end
                local.get 8
                i32.const 1
                i32.atomic.rmw.add offset=4
                drop
              end
              local.get 7
              i32.load8_s offset=27
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 7
                i32.load offset=24
                drop
                local.get 7
                i32.load offset=16
                call $free
              end
              local.get 0
              i32.const 28
              i32.add
              local.get 7
              i32.const 28
              i32.add
              call $via_typeface_provider_register_font_3687
              local.get 1
              i32.load
              local.set 0
              local.get 1
              i32.const 0
              i32.store
              local.get 7
              local.get 0
              i32.store offset=12
              block  ;; label = @6
                local.get 0
                i32.eqz
                br_if 0 (;@6;)
                local.get 8
                i32.const 8
                i32.add
                local.get 7
                i32.const 12
                i32.add
                call $fn_311
                drop
                local.get 7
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
              local.get 13
              br_if 2 (;@3;)
              local.get 8
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.eq
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
            local.get 3
            i32.load offset=20
            local.get 1
            i32.load
            local.set 0
            local.get 1
            i32.const 0
            i32.store
            local.get 7
            local.get 0
            i32.store offset=8
            local.get 0
            i32.eqz
            br_if 1 (;@3;)
            i32.const 8
            i32.add
            local.get 7
            i32.const 8
            i32.add
            call $fn_311
            drop
            local.get 7
            i32.load offset=8
            local.tee 8
            i32.eqz
            br_if 1 (;@3;)
            local.get 8
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 1 (;@3;)
          end
          local.get 8
          local.get 8
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
      end
      local.get 7
      i32.const 48
      i32.add
      global.set 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 6041
  ;; Public source: std::__2::__hash_const_iterator<std::__2::__hash_node<std::__2::__hash_value_type<std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>, sk_sp<skia::textlayout::TypefaceFontStyleSet>>, void*>*> std::__2::__hash_table<std::__2::__hash_value_type<std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>, sk_sp<skia::textlayout::TypefaceFontStyleSet>>, std::__2::__unordered_map_hasher<std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>, std::__2::__hash_value_type<std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>, sk_sp<skia::textlayout::TypefaceFontStyleSet>>, std::__2::hash<std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>>, std::__2::equal_to<std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>>, true>, std::__2::__unordered_map_equal<std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>, std::__2::__hash_value_type<std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>, sk_sp<skia::textlayout::TypefaceFontStyleSet>>, std::__2::equal_to<std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>>, std::__2::hash<std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>>, true>, std::__2::allocator<std::__2::__hash_value_type<std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>, sk_sp<skia::textlayout::TypefaceFontStyleSet>>>>::find<std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>>(std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>> const&) const | modules/skparagraph/src/TypefaceFontProvider.cpp | match: exact
  (func $fn_6041 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.load offset=4
    local.get 1
    i32.load8_s offset=11
    local.tee 4
    local.get 4
    i32.const 0
    i32.lt_s
    local.tee 4
    select
    local.tee 5
    local.set 2
    local.get 1
    i32.load
    local.get 1
    local.get 4
    select
    local.tee 7
    local.set 1
    block  ;; label = @1
      local.get 5
      local.tee 3
      i32.const 4
      i32.lt_u
      br_if 0 (;@1;)
      block (result i32)  ;; label = @2
        local.get 3
        i32.const 4
        i32.sub
        local.tee 3
        i32.const 4
        i32.and
        if  ;; label = @3
          local.get 5
          local.set 4
          local.get 7
          br 1 (;@2;)
        end
        local.get 7
        i32.load align=1
        i32.const 1540483477
        i32.mul
        local.tee 1
        i32.const 24
        i32.shr_u
        local.get 1
        i32.xor
        i32.const 1540483477
        i32.mul
        local.get 5
        i32.const 1540483477
        i32.mul
        i32.xor
        local.set 2
        local.get 3
        local.set 4
        local.get 7
        i32.const 4
        i32.add
      end
      local.set 1
      local.get 3
      i32.const 4
      i32.lt_u
      br_if 0 (;@1;)
      local.get 4
      local.set 3
      loop  ;; label = @2
        local.get 1
        i32.load offset=4 align=1
        i32.const 1540483477
        i32.mul
        local.tee 4
        i32.const 24
        i32.shr_u
        local.get 4
        i32.xor
        i32.const 1540483477
        i32.mul
        local.get 1
        i32.load align=1
        i32.const 1540483477
        i32.mul
        local.tee 4
        i32.const 24
        i32.shr_u
        local.get 4
        i32.xor
        i32.const 1540483477
        i32.mul
        local.get 2
        i32.const 1540483477
        i32.mul
        i32.xor
        i32.const 1540483477
        i32.mul
        i32.xor
        local.set 2
        local.get 1
        i32.const 8
        i32.add
        local.set 1
        local.get 3
        i32.const 8
        i32.sub
        local.tee 3
        i32.const 3
        i32.gt_u
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.const 1
            i32.sub
            br_table 2 (;@2;) 1 (;@3;) 0 (;@4;) 3 (;@1;)
          end
          local.get 1
          i32.load8_u offset=2
          i32.const 16
          i32.shl
          local.get 2
          i32.xor
          local.set 2
        end
        local.get 1
        i32.load8_u offset=1
        i32.const 8
        i32.shl
        local.get 2
        i32.xor
        local.set 2
      end
      local.get 2
      local.get 1
      i32.load8_u
      i32.xor
      i32.const 1540483477
      i32.mul
      local.set 2
    end
    i32.const 0
    local.set 3
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 13
      i32.shr_u
      local.get 2
      i32.xor
      i32.const 1540483477
      i32.mul
      local.tee 1
      i32.const 15
      i32.shr_u
      local.get 1
      i32.xor
      local.set 2
      local.get 0
      i32.load
      block (result i32)  ;; label = @2
        local.get 2
        local.get 6
        i32.const 1
        i32.sub
        i32.and
        local.get 6
        i32.popcnt
        local.tee 8
        i32.const 1
        i32.le_u
        br_if 0 (;@2;)
        drop
        local.get 2
        local.get 2
        local.get 6
        i32.lt_u
        br_if 0 (;@2;)
        drop
        local.get 2
        local.get 6
        i32.rem_u
      end
      local.tee 4
      i32.const 2
      i32.shl
      i32.add
      i32.load
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 8
          i32.const 1
          i32.le_u
          if  ;; label = @4
            local.get 6
            i32.const 1
            i32.sub
            local.set 3
            loop  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.load offset=4
                local.tee 0
                local.get 2
                i32.ne
                if  ;; label = @7
                  local.get 0
                  local.get 3
                  i32.and
                  local.get 4
                  i32.ne
                  br_if 4 (;@3;)
                  br 1 (;@6;)
                end
                local.get 1
                i32.load offset=12
                local.get 1
                i32.load8_s offset=19
                local.tee 0
                local.get 0
                i32.const 0
                i32.lt_s
                local.tee 0
                select
                local.get 5
                i32.ne
                br_if 0 (;@6;)
                local.get 1
                i32.load offset=8
                local.get 1
                i32.const 8
                i32.add
                local.get 0
                select
                local.get 7
                local.get 5
                call $fn_219
                i32.eqz
                br_if 4 (;@2;)
              end
              local.get 1
              i32.load
              local.tee 1
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          loop  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.load offset=4
              local.tee 3
              local.get 2
              i32.ne
              if  ;; label = @6
                local.get 3
                local.get 6
                i32.ge_u
                if (result i32)  ;; label = @7
                  local.get 3
                  local.get 6
                  i32.rem_u
                else
                  local.get 3
                end
                local.get 4
                i32.ne
                br_if 3 (;@3;)
                br 1 (;@5;)
              end
              local.get 1
              i32.load offset=12
              local.get 1
              i32.load8_s offset=19
              local.tee 0
              local.get 0
              i32.const 0
              i32.lt_s
              local.tee 0
              select
              local.get 5
              i32.ne
              br_if 0 (;@5;)
              local.get 1
              i32.load offset=8
              local.get 1
              i32.const 8
              i32.add
              local.get 0
              select
              local.get 7
              local.get 5
              call $fn_219
              i32.eqz
              br_if 3 (;@2;)
            end
            local.get 1
            i32.load
            local.tee 1
            br_if 0 (;@4;)
          end
        end
        i32.const 0
        return
      end
      local.get 1
      local.set 3
    end
    local.get 3)
  ;; Function 6042
  ;; Public source: GrGLGpu::getTimerQueryResult(unsigned int) | src/gpu/ganesh/gl/GrGLGpu.cpp | match: likely
  (func $fn_6042 (type 58) (param i32 i32) (result i64)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 1
    i32.store offset=12
    local.get 0
    i32.load offset=72
    i32.load offset=4
    local.tee 3
    i32.const 1772
    i32.add
    local.get 1
    i32.const 34919
    local.get 2
    i32.const 8
    i32.add
    local.get 3
    i32.load offset=1768
    call_indirect (type 6)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load offset=8
          local.tee 4
          i32.eqz
          if  ;; label = @4
            i32.const 120790
            i32.const 0
            call $fn_423
            local.get 0
            i32.load offset=72
            local.tee 3
            i32.load offset=84
            i32.load offset=156
            i32.const 2
            i32.eq
            br_if 1 (;@3;)
            local.get 2
            i64.const 0
            i64.store
            br 3 (;@1;)
          end
          local.get 0
          i32.load offset=72
          local.tee 3
          i32.load offset=84
          i32.load offset=156
          i32.const 2
          i32.ne
          br_if 1 (;@2;)
        end
        local.get 2
        i32.const 0
        i32.store
        local.get 3
        i32.load offset=4
        local.tee 3
        i32.const 1632
        i32.add
        i32.const 36795
        local.get 2
        local.get 3
        i32.load offset=1628
        call_indirect (type 4)
        local.get 2
        i32.load
        if  ;; label = @3
          i32.const 120470
          i32.const 0
          call $fn_423
          local.get 2
          i64.const 0
          i64.store
          br 2 (;@1;)
        end
        local.get 2
        i64.const 0
        i64.store
        local.get 4
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=72
        local.set 3
      end
      local.get 2
      i64.const 0
      i64.store
      local.get 3
      i32.load offset=4
      local.tee 3
      i32.const 1752
      i32.add
      local.get 1
      i32.const 34918
      local.get 2
      local.get 3
      i32.load offset=1748
      call_indirect (type 6)
    end
    local.get 0
    i32.load offset=72
    i32.load offset=4
    local.tee 0
    i32.const 792
    i32.add
    i32.const 1
    local.get 2
    i32.const 12
    i32.add
    local.get 0
    i32.load offset=788
    call_indirect (type 4)
    local.get 2
    i64.load
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 6043
  ;; Public source: GrGLGpu::flushScissorRect(SkIRect const&, int, GrSurfaceOrigin) | src/gpu/ganesh/gl/GrGLGpu.cpp | match: close
  (func $fn_6043 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 1
    i32.load offset=12
    local.set 6
    local.get 1
    i32.load offset=4
    local.set 7
    local.get 1
    i32.load offset=8
    local.set 5
    local.get 4
    local.get 1
    i32.load
    local.tee 1
    i32.store
    local.get 4
    local.get 5
    local.get 1
    i32.sub
    local.tee 5
    i32.store offset=8
    local.get 4
    local.get 6
    local.get 7
    i32.sub
    local.tee 8
    i32.store offset=12
    local.get 4
    local.get 2
    local.get 6
    i32.sub
    local.get 7
    local.get 3
    i32.const 1
    i32.eq
    select
    local.tee 2
    i32.store offset=4
    local.get 0
    i32.const 116
    i32.add
    local.get 4
    i32.const 16
    call $fn_219
    if  ;; label = @1
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 3
      i32.const 2772
      i32.add
      local.get 1
      local.get 2
      local.get 5
      local.get 8
      local.get 3
      i32.load offset=2768
      call_indirect (type 9)
      local.get 0
      local.get 4
      v128.load align=4
      v128.store offset=116 align=4
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 6044
  ;; Public source: GrGLGpu::getCompatibleStencilIndex(GrGLFormat) | src/gpu/ganesh/gl/GrGLGpu.cpp | match: likely
  (func $fn_6044 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 4
    global.set 0
    i32.const -1
    local.set 2
    block  ;; label = @1
      local.get 0
      i32.load offset=72
      i32.load offset=84
      local.tee 3
      i32.load8_u offset=21
      i32.const 2
      i32.and
      br_if 0 (;@1;)
      local.get 3
      local.get 1
      i32.const 6
      i32.shl
      local.tee 9
      i32.add
      i32.load offset=220
      local.tee 2
      i32.const -1
      i32.ne
      br_if 0 (;@1;)
      local.get 4
      i32.const 4
      i32.store offset=32
      local.get 4
      i32.const 69999
      i32.store offset=28
      local.get 4
      i64.const 68719476752
      i64.store offset=36 align=4
      local.get 4
      i64.const 68719476752
      i64.store offset=8
      local.get 4
      local.get 4
      i64.load offset=28 align=4
      i64.store
      local.get 4
      local.get 0
      local.get 4
      i32.const 8
      i32.add
      local.get 1
      i32.const 3553
      i32.const 1
      i32.const 0
      i32.const 1
      i32.const 0
      local.get 4
      call $fn_3679
      local.tee 2
      i32.store offset=44
      local.get 2
      i32.eqz
      if  ;; label = @2
        i32.const -1
        local.set 2
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 3
      i32.const 232
      i32.add
      i32.const 3553
      i32.const 0
      local.get 3
      i32.load offset=228
      call_indirect (type 4)
      local.get 4
      i32.const 0
      i32.store offset=24
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 3
      i32.const 1412
      i32.add
      i32.const 1
      local.get 4
      i32.const 24
      i32.add
      local.get 3
      i32.load offset=1408
      call_indirect (type 4)
      local.get 4
      i32.load offset=24
      local.set 3
      block  ;; label = @2
        local.get 0
        i32.load offset=104
        local.tee 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 5
        i32.eq
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=72
        i32.load offset=4
        local.tee 6
        i32.const 172
        i32.add
        i32.const 36160
        local.get 5
        local.get 6
        i32.load offset=168
        call_indirect (type 4)
      end
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 5
      i32.const 172
      i32.add
      i32.const 36160
      local.get 3
      local.get 5
      i32.load offset=168
      call_indirect (type 4)
      local.get 0
      local.get 3
      i32.store offset=844
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=997
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=8
        i32.load8_u offset=88
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=72
            local.tee 3
            i32.load offset=84
            i32.load offset=152
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 3
            i32.load offset=4
            local.tee 3
            i32.const 3812
            i32.add
            i32.const 37143
            i32.const 0
            local.get 3
            i32.load offset=3808
            call_indirect (type 5)
            local.set 5
            local.get 0
            i32.load offset=72
            local.set 3
            local.get 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.load offset=4
            local.tee 3
            i32.const 3852
            i32.add
            local.get 5
            i32.const 1
            i32.const 0
            i32.const 0
            local.get 3
            i32.load offset=3848
            call_indirect (type 10)
            drop
            local.get 0
            i32.load offset=72
            i32.load offset=4
            local.tee 3
            i32.const 3892
            i32.add
            local.get 5
            local.get 3
            i32.load offset=3888
            call_indirect (type 2)
            br 1 (;@3;)
          end
          local.get 3
          i32.load offset=4
          local.tee 3
          i32.const 1212
          i32.add
          local.get 3
          i32.load offset=1208
          call_indirect (type 0)
        end
        local.get 0
        i32.const 0
        i32.store8 offset=997
      end
      local.get 0
      i32.const 0
      i32.store offset=808
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 3
      i32.const 1312
      i32.add
      i32.const 36160
      i32.const 36064
      i32.const 3553
      local.get 2
      i32.const 0
      local.get 3
      i32.load offset=1308
      call_indirect (type 11)
      local.get 4
      i32.const 0
      i32.store offset=20
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 3
      i32.const 1472
      i32.add
      i32.const 1
      local.get 4
      i32.const 20
      i32.add
      local.get 3
      i32.load offset=1468
      call_indirect (type 4)
      local.get 0
      i32.load offset=72
      local.set 2
      block  ;; label = @2
        local.get 4
        i32.load offset=20
        local.tee 3
        i32.eqz
        if  ;; label = @3
          i32.const -1
          local.set 5
          br 1 (;@2;)
        end
        local.get 2
        i32.load offset=84
        i32.load offset=104
        local.set 7
        local.get 2
        i32.load offset=4
        local.tee 5
        i32.const 192
        i32.add
        i32.const 36161
        local.get 3
        local.get 5
        i32.load offset=188
        call_indirect (type 4)
        i32.const -1
        local.set 5
        block  ;; label = @3
          local.get 7
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 4
          i32.load offset=20
          i32.eqz
          br_if 0 (;@3;)
          i32.const 0
          local.set 3
          loop  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 3
                  local.get 0
                  i32.load offset=72
                  local.tee 2
                  i32.load offset=84
                  local.tee 8
                  i32.load offset=104
                  i32.ge_s
                  br_if 0 (;@7;)
                  local.get 8
                  i32.load offset=100
                  local.get 3
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.set 6
                  local.get 8
                  i32.load8_u offset=171
                  i32.const 2
                  i32.and
                  if  ;; label = @8
                    local.get 6
                    i32.const 28
                    i32.ge_u
                    br_if 1 (;@7;)
                    local.get 2
                    i32.load offset=4
                    local.tee 2
                    i32.const 2592
                    i32.add
                    i32.const 36161
                    local.get 6
                    i32.const 2
                    i32.shl
                    i32.const 879140
                    i32.add
                    i32.load
                    i32.const 16
                    i32.const 16
                    local.get 2
                    i32.load offset=2588
                    call_indirect (type 9)
                    br 2 (;@6;)
                  end
                  loop  ;; label = @8
                    local.get 2
                    i32.load offset=4
                    local.tee 2
                    i32.const 1572
                    i32.add
                    local.get 2
                    i32.load offset=1568
                    call_indirect (type 1)
                    local.tee 2
                    i32.const 1285
                    i32.ne
                    if  ;; label = @9
                      local.get 2
                      if  ;; label = @10
                        local.get 0
                        i32.load offset=72
                        local.set 2
                        br 2 (;@8;)
                      end
                    else
                      local.get 0
                      i32.const 1
                      i32.store8 offset=64
                      local.get 0
                      i32.load offset=72
                      local.set 2
                      br 1 (;@8;)
                    end
                  end
                  local.get 6
                  i32.const 28
                  i32.ge_u
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load offset=72
                  i32.load offset=4
                  local.tee 2
                  i32.const 2592
                  i32.add
                  i32.const 36161
                  local.get 6
                  i32.const 2
                  i32.shl
                  i32.const 879140
                  i32.add
                  i32.load
                  i32.const 16
                  i32.const 16
                  local.get 2
                  i32.load offset=2588
                  call_indirect (type 9)
                  local.get 0
                  i32.load offset=72
                  i32.load offset=4
                  local.tee 2
                  i32.const 1572
                  i32.add
                  local.get 2
                  i32.load offset=1568
                  call_indirect (type 1)
                  local.tee 2
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 2
                  i32.const 1285
                  i32.ne
                  br_if 2 (;@5;)
                  local.get 0
                  i32.const 1
                  i32.store8 offset=64
                  br 2 (;@5;)
                end
                unreachable
              end
              local.get 0
              i32.load offset=72
              i32.load offset=4
              local.tee 2
              i32.const 1292
              i32.add
              i32.const 36160
              i32.const 36128
              i32.const 36161
              local.get 4
              i32.load offset=20
              local.get 2
              i32.load offset=1288
              call_indirect (type 9)
              local.get 0
              i32.load offset=72
              i32.load offset=4
              local.tee 2
              i32.const 1292
              i32.add
              i32.const 36160
              i32.const 36096
              i32.const 36161
              local.get 4
              i32.load offset=20
              i32.const 0
              local.get 6
              i32.const 27
              i32.eq
              select
              local.get 2
              i32.load offset=1288
              call_indirect (type 9)
              local.get 0
              i32.load offset=72
              i32.load offset=4
              local.tee 2
              i32.const 412
              i32.add
              i32.const 36160
              local.get 2
              i32.load offset=408
              call_indirect (type 3)
              i32.const 36053
              i32.eq
              if  ;; label = @6
                local.get 3
                local.set 5
                br 3 (;@3;)
              end
              local.get 0
              i32.load offset=72
              i32.load offset=4
              local.tee 2
              i32.const 1292
              i32.add
              i32.const 36160
              i32.const 36128
              i32.const 36161
              i32.const 0
              local.get 2
              i32.load offset=1288
              call_indirect (type 9)
              local.get 6
              i32.const 27
              i32.ne
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=72
              i32.load offset=4
              local.tee 2
              i32.const 1292
              i32.add
              i32.const 36160
              i32.const 36096
              i32.const 36161
              i32.const 0
              local.get 2
              i32.load offset=1288
              call_indirect (type 9)
            end
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            local.get 7
            i32.ge_s
            br_if 1 (;@3;)
            local.get 4
            i32.load offset=20
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.load offset=72
        i32.load offset=4
        local.tee 3
        i32.const 812
        i32.add
        i32.const 1
        local.get 4
        i32.const 20
        i32.add
        local.get 3
        i32.load offset=808
        call_indirect (type 4)
        local.get 0
        i32.load offset=72
        local.set 2
      end
      local.get 2
      i32.load offset=4
      local.tee 3
      i32.const 872
      i32.add
      i32.const 1
      local.get 4
      i32.const 44
      i32.add
      local.get 3
      i32.load offset=868
      call_indirect (type 4)
      local.get 0
      i32.load offset=104
      local.tee 3
      if  ;; label = @2
        local.get 0
        i32.load offset=72
        i32.load offset=4
        local.tee 2
        i32.const 172
        i32.add
        i32.const 36160
        local.get 3
        local.get 2
        i32.load offset=168
        call_indirect (type 4)
      end
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 3
      i32.const 172
      i32.add
      i32.const 36160
      i32.const 0
      local.get 3
      i32.load offset=168
      call_indirect (type 4)
      local.get 0
      i32.const 0
      i32.store offset=844
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=997
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=8
        i32.load8_u offset=88
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=72
            local.tee 2
            i32.load offset=84
            i32.load offset=152
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            i32.load offset=4
            local.tee 3
            i32.const 3812
            i32.add
            i32.const 37143
            i32.const 0
            local.get 3
            i32.load offset=3808
            call_indirect (type 5)
            local.set 3
            local.get 0
            i32.load offset=72
            local.set 2
            local.get 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.load offset=4
            local.tee 2
            i32.const 3852
            i32.add
            local.get 3
            i32.const 1
            i32.const 0
            i32.const 0
            local.get 2
            i32.load offset=3848
            call_indirect (type 10)
            drop
            local.get 0
            i32.load offset=72
            i32.load offset=4
            local.tee 2
            i32.const 3892
            i32.add
            local.get 3
            local.get 2
            i32.load offset=3888
            call_indirect (type 2)
            br 1 (;@3;)
          end
          local.get 2
          i32.load offset=4
          local.tee 3
          i32.const 1212
          i32.add
          local.get 3
          i32.load offset=1208
          call_indirect (type 0)
        end
        local.get 0
        i32.const 0
        i32.store8 offset=997
      end
      local.get 0
      local.get 4
      i32.load offset=24
      call $fn_933
      local.get 0
      i32.load offset=72
      i32.load offset=84
      local.get 1
      i32.const 6
      i32.shl
      i32.add
      i32.const -2
      local.get 5
      local.get 5
      i32.const 0
      i32.lt_s
      select
      i32.store offset=220
      local.get 0
      i32.load offset=72
      i32.load offset=84
      local.get 9
      i32.add
      i32.load offset=220
      local.set 2
    end
    local.get 4
    i32.const 48
    i32.add
    global.set 0
    local.get 2)
  ;; Function 6045
  (func $fn_6045 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const 0
      i32.store offset=44
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 1
      i32.const 1512
      i32.add
      i32.const 1
      local.get 4
      i32.const 44
      i32.add
      local.get 1
      i32.load offset=1508
      call_indirect (type 4)
      local.get 4
      i32.load offset=44
      local.tee 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      i32.load offset=12
      i32.load offset=100
      local.tee 5
      i32.const 1
      i32.sub
      local.tee 1
      local.get 0
      i32.load offset=80
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.load offset=72
        i32.load offset=4
        local.tee 7
        i32.const 32
        i32.add
        local.get 5
        i32.const 33983
        i32.add
        local.get 7
        i32.load offset=28
        call_indirect (type 2)
        local.get 0
        local.get 1
        i32.store offset=80
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=824
        local.get 1
        i32.gt_u
        if  ;; label = @3
          local.get 0
          i32.load offset=820
          local.get 1
          i32.const 24
          i32.mul
          i32.add
          local.tee 1
          i32.const 1
          i32.store8 offset=4
          local.get 1
          i32.const 0
          i32.store
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.tee 1
          i32.const 232
          i32.add
          i32.const 3553
          local.get 6
          local.get 1
          i32.load offset=228
          call_indirect (type 4)
          local.get 0
          local.get 4
          i32.load offset=44
          i32.const 69999
          i32.const 4
          call $fn_6047
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.set 1
          local.get 4
          i32.const 0
          i32.store8 offset=28
          local.get 4
          i32.const 1065353216
          i32.store offset=24
          local.get 4
          i64.const 4934256345034129408
          i64.store offset=16 align=4
          local.get 4
          v128.const i32x4 0x00002702 0x00002601 0x00002901 0x00002901
          v128.store align=4
          local.get 4
          v128.const i32x4 0x00002600 0x00002600 0x0000812f 0x0000812f
          v128.store
          local.get 1
          i32.const 3072
          i32.add
          local.tee 5
          i32.const 3553
          i32.const 10240
          i32.const 9728
          local.get 1
          i32.load offset=3068
          call_indirect (type 6)
          local.get 5
          i32.const 3553
          i32.const 10241
          local.get 4
          i32.load
          local.get 1
          i32.load offset=3068
          call_indirect (type 6)
          local.get 5
          i32.const 3553
          i32.const 10242
          local.get 4
          i32.load offset=8
          local.get 1
          i32.load offset=3068
          call_indirect (type 6)
          local.get 5
          i32.const 3553
          i32.const 10243
          local.get 4
          i32.load offset=12
          local.get 1
          i32.load offset=3068
          call_indirect (type 6)
          local.get 3
          local.get 4
          i64.load offset=21 align=1
          i64.store offset=21 align=1
          local.get 3
          local.get 4
          i64.load offset=16 align=4
          i64.store offset=16 align=4
          local.get 3
          local.get 4
          v128.load align=4
          v128.store align=4
          local.get 2
          if  ;; label = @4
            local.get 0
            i32.load offset=72
            local.tee 1
            i32.load offset=4
            local.set 0
            local.get 1
            i32.load offset=84
            i32.load8_u offset=22
            i32.const 128
            i32.and
            i32.eqz
            br_if 2 (;@2;)
            local.get 0
            i32.const 3072
            i32.add
            i32.const 3553
            i32.const 35834
            i32.const 1
            local.get 0
            i32.load offset=3068
            call_indirect (type 6)
          end
          local.get 4
          i32.load offset=44
          local.set 5
          br 2 (;@1;)
        end
        unreachable
      end
      local.get 0
      i32.const 872
      i32.add
      i32.const 1
      local.get 4
      i32.const 44
      i32.add
      local.get 0
      i32.load offset=868
      call_indirect (type 4)
      i32.const 0
      local.set 5
    end
    local.get 4
    i32.const 48
    i32.add
    global.set 0
    local.get 5)
  ;; Function 6046
  ;; Public source: GrGLGpu::flushScissorTest(GrScissorTest) | src/gpu/ganesh/gl/GrGLGpu.cpp | match: likely
  (func $fn_6046 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 0
    i32.load offset=112
    local.set 2
    block  ;; label = @1
      block (result i32)  ;; label = @2
        local.get 1
        if  ;; label = @3
          i32.const 1
          local.set 1
          local.get 2
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          i32.const 1148
          local.set 3
          i32.const 1152
          br 1 (;@2;)
        end
        local.get 2
        i32.eqz
        br_if 1 (;@1;)
        i32.const 0
        local.set 1
        i32.const 928
        local.set 3
        i32.const 932
      end
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 2
      i32.add
      i32.const 3089
      local.get 2
      local.get 3
      i32.add
      i32.load
      call_indirect (type 2)
      local.get 0
      local.get 1
      i32.store offset=112
    end)
  ;; Function 6047
  ;; Public source: set_khr_debug_label(GrGLGpu*, unsigned int, std::__2::basic_string_view<char, std::__2::char_traits<char>>) | src/gpu/ganesh/gl/GrGLGpu.cpp | match: close
  (func $fn_6047 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.eqz
        if  ;; label = @3
          local.get 4
          i32.const 0
          i32.store8 offset=8
          local.get 4
          i32.const 1634298707
          i32.store offset=4
          local.get 4
          i32.const 4
          i32.store8 offset=15
          br 1 (;@2;)
        end
        local.get 3
        i32.const 2147483640
        i32.ge_u
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 3
          i32.const 11
          i32.ge_u
          if  ;; label = @4
            local.get 3
            i32.const 7
            i32.or
            local.tee 6
            i32.const 1
            i32.add
            call $allocate_or_abort_207
            local.set 5
            local.get 4
            local.get 6
            i32.const 2147483647
            i32.sub
            i32.store offset=12
            local.get 4
            local.get 5
            i32.store offset=4
            local.get 4
            local.get 3
            i32.store offset=8
            br 1 (;@3;)
          end
          local.get 4
          local.get 3
          i32.store8 offset=15
          local.get 4
          i32.const 4
          i32.add
          local.set 5
        end
        local.get 3
        if  ;; label = @3
          local.get 5
          local.get 2
          local.get 3
          memory.copy
        end
        local.get 3
        local.get 5
        i32.add
        i32.const 0
        i32.store8
      end
      local.get 0
      i32.load offset=72
      local.tee 0
      i32.load offset=84
      i32.load8_u offset=168
      i32.const 16
      i32.and
      if  ;; label = @2
        local.get 0
        i32.load offset=4
        local.tee 0
        i32.const 4052
        i32.add
        i32.const 5890
        local.get 1
        i32.const -1
        local.get 4
        i32.load offset=4
        local.get 4
        i32.const 4
        i32.add
        local.get 4
        i32.load8_s offset=15
        i32.const 0
        i32.lt_s
        select
        local.get 0
        i32.load offset=4048
        call_indirect (type 9)
      end
      local.get 4
      i32.load8_s offset=15
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 4
        i32.load offset=12
        drop
        local.get 4
        i32.load offset=4
        call $free
      end
      local.get 4
      i32.const 16
      i32.add
      global.set 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 6048
  (func $fn_6048 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 8
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=72
      i32.load offset=84
      local.tee 6
      local.get 2
      i32.const 6
      i32.shl
      local.tee 2
      i32.add
      i32.load offset=196
      local.tee 12
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 6
      i32.add
      i32.load8_u offset=184
      i32.const 8
      i32.and
      i32.const 3
      i32.shr_u
      i32.const 1
      local.set 7
      local.get 4
      if  ;; label = @2
        local.get 3
        i64.load align=4
        local.tee 15
        i32.wrap_i64
        local.get 15
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        call $fn_1024
        i32.const 1
        i32.add
        local.set 7
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=72
        local.tee 4
        i32.load offset=84
        i32.load offset=148
        i32.const 1
        i32.sub
        i32.const 1
        i32.gt_u
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=708
        br_if 0 (;@2;)
        local.get 4
        i32.load offset=4
        local.tee 4
        i32.const 112
        i32.add
        local.get 0
        i32.load offset=700
        i32.const 0
        local.get 4
        i32.load offset=108
        call_indirect (type 4)
        local.get 0
        i32.const 1
        i32.store8 offset=708
        local.get 0
        i32.const 0
        i32.store offset=704
      end
      i32.eqz
      if  ;; label = @2
        i32.const 1
        local.set 13
        local.get 7
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        i32.const 0
        local.set 4
        i32.const 0
        local.set 6
        loop  ;; label = @3
          local.get 8
          local.get 3
          i64.load align=4
          local.tee 15
          i64.store offset=8
          local.get 8
          local.get 15
          i64.store offset=16
          local.get 4
          local.get 5
          i32.add
          local.set 14
          local.get 1
          local.get 8
          i32.const 8
          i32.add
          call $fn_5824
          local.set 9
          local.get 15
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          local.set 10
          local.get 15
          i32.wrap_i64
          local.set 11
          block  ;; label = @4
            local.get 0
            i32.load offset=72
            local.tee 2
            i32.load offset=84
            i32.load8_u offset=171
            i32.const 2
            i32.and
            if  ;; label = @5
              local.get 2
              i32.load offset=4
              local.tee 2
              i32.const 572
              i32.add
              i32.const 3553
              local.get 6
              local.get 12
              local.get 11
              local.get 10
              i32.const 0
              local.get 9
              local.get 14
              local.get 2
              i32.load offset=568
              call_indirect (type 21)
              br 1 (;@4;)
            end
            loop  ;; label = @5
              local.get 2
              i32.load offset=4
              local.tee 2
              i32.const 1572
              i32.add
              local.get 2
              i32.load offset=1568
              call_indirect (type 1)
              local.tee 2
              i32.const 1285
              i32.ne
              if  ;; label = @6
                local.get 2
                if  ;; label = @7
                  local.get 0
                  i32.load offset=72
                  local.set 2
                  br 2 (;@5;)
                end
              else
                local.get 0
                i32.const 1
                i32.store8 offset=64
                local.get 0
                i32.load offset=72
                local.set 2
                br 1 (;@5;)
              end
            end
            i32.const 0
            local.set 13
            local.get 0
            i32.load offset=72
            i32.load offset=4
            local.tee 2
            i32.const 572
            i32.add
            i32.const 3553
            local.get 6
            local.get 12
            local.get 11
            local.get 10
            i32.const 0
            local.get 9
            local.get 14
            local.get 2
            i32.load offset=568
            call_indirect (type 21)
            local.get 0
            i32.load offset=72
            i32.load offset=4
            local.tee 2
            i32.const 1572
            i32.add
            local.get 2
            i32.load offset=1568
            call_indirect (type 1)
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const 1285
            i32.ne
            br_if 3 (;@1;)
            local.get 0
            i32.const 1
            i32.store8 offset=64
            br 3 (;@1;)
          end
          i32.const 1
          local.set 13
          local.get 3
          i32.const 1
          local.get 10
          i32.const 2
          i32.div_s
          local.tee 2
          local.get 2
          i32.const 1
          i32.le_s
          select
          i32.store offset=4
          local.get 3
          i32.const 1
          local.get 11
          i32.const 2
          i32.div_s
          local.tee 2
          local.get 2
          i32.const 1
          i32.le_s
          select
          i32.store
          local.get 4
          local.get 9
          i32.add
          local.set 4
          local.get 6
          i32.const 1
          i32.add
          local.tee 6
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=72
        local.tee 2
        i32.load offset=84
        i32.load8_u offset=171
        i32.const 2
        i32.and
        if  ;; label = @3
          local.get 2
          i32.load offset=4
          local.tee 2
          i32.const 3132
          i32.add
          i32.const 3553
          local.get 7
          local.get 12
          local.get 3
          i32.load
          local.get 3
          i32.load offset=4
          local.get 2
          i32.load offset=3128
          call_indirect (type 11)
          br 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 2
          i32.load offset=4
          local.tee 2
          i32.const 1572
          i32.add
          local.get 2
          i32.load offset=1568
          call_indirect (type 1)
          local.tee 2
          i32.const 1285
          i32.ne
          if  ;; label = @4
            local.get 2
            if  ;; label = @5
              local.get 0
              i32.load offset=72
              local.set 2
              br 2 (;@3;)
            end
          else
            local.get 0
            i32.const 1
            i32.store8 offset=64
            local.get 0
            i32.load offset=72
            local.set 2
            br 1 (;@3;)
          end
        end
        local.get 0
        i32.load offset=72
        i32.load offset=4
        local.tee 2
        i32.const 3132
        i32.add
        i32.const 3553
        local.get 7
        local.get 12
        local.get 3
        i32.load
        local.get 3
        i32.load offset=4
        local.get 2
        i32.load offset=3128
        call_indirect (type 11)
        local.get 0
        i32.load offset=72
        i32.load offset=4
        local.tee 2
        i32.const 1572
        i32.add
        local.get 2
        i32.load offset=1568
        call_indirect (type 1)
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const 1285
        i32.ne
        br_if 1 (;@1;)
        local.get 0
        i32.const 1
        i32.store8 offset=64
        br 1 (;@1;)
      end
      i32.const 1
      local.set 13
      local.get 7
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 0
      local.set 4
      i32.const 0
      local.set 6
      loop  ;; label = @2
        local.get 8
        local.get 3
        i64.load align=4
        local.tee 15
        i64.store
        local.get 8
        local.get 15
        i64.store offset=24
        local.get 1
        local.get 8
        call $fn_5824
        local.set 9
        local.get 15
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.set 10
        local.get 15
        i32.wrap_i64
        local.set 11
        block  ;; label = @3
          local.get 0
          i32.load offset=72
          local.tee 2
          i32.load offset=84
          i32.load8_u offset=171
          i32.const 2
          i32.and
          if  ;; label = @4
            local.get 2
            i32.load offset=4
            local.tee 2
            i32.const 592
            i32.add
            i32.const 3553
            local.get 4
            i32.const 0
            i32.const 0
            local.get 11
            local.get 10
            local.get 12
            local.get 9
            local.get 5
            local.get 6
            i32.add
            local.get 2
            i32.load offset=588
            call_indirect (type 36)
            br 1 (;@3;)
          end
          loop  ;; label = @4
            local.get 2
            i32.load offset=4
            local.tee 2
            i32.const 1572
            i32.add
            local.get 2
            i32.load offset=1568
            call_indirect (type 1)
            local.tee 2
            i32.const 1285
            i32.ne
            if  ;; label = @5
              local.get 2
              if  ;; label = @6
                local.get 0
                i32.load offset=72
                local.set 2
                br 2 (;@4;)
              end
            else
              local.get 0
              i32.const 1
              i32.store8 offset=64
              local.get 0
              i32.load offset=72
              local.set 2
              br 1 (;@4;)
            end
          end
          i32.const 0
          local.set 13
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.tee 2
          i32.const 592
          i32.add
          i32.const 3553
          local.get 4
          i32.const 0
          i32.const 0
          local.get 11
          local.get 10
          local.get 12
          local.get 9
          local.get 5
          local.get 6
          i32.add
          local.get 2
          i32.load offset=588
          call_indirect (type 36)
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.tee 2
          i32.const 1572
          i32.add
          local.get 2
          i32.load offset=1568
          call_indirect (type 1)
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const 1285
          i32.ne
          br_if 2 (;@1;)
          local.get 0
          i32.const 1
          i32.store8 offset=64
          br 2 (;@1;)
        end
        i32.const 1
        local.set 13
        local.get 3
        i32.const 1
        local.get 10
        i32.const 2
        i32.div_s
        local.tee 2
        local.get 2
        i32.const 1
        i32.le_s
        select
        i32.store offset=4
        local.get 3
        i32.const 1
        local.get 11
        i32.const 2
        i32.div_s
        local.tee 2
        local.get 2
        i32.const 1
        i32.le_s
        select
        i32.store
        local.get 6
        local.get 9
        i32.add
        local.set 6
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 7
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 8
    i32.const 32
    i32.add
    global.set 0
    local.get 13)
  ;; Function 6049
  (func $fn_6049 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 320
    i32.sub
    local.tee 8
    global.set 0
    local.get 8
    local.get 0
    i32.load offset=72
    i32.load offset=84
    local.get 1
    i32.const 6
    i32.shl
    i32.add
    local.tee 1
    i32.load offset=208
    i32.store offset=308
    local.get 8
    local.get 1
    i32.load offset=204
    i32.store offset=312
    local.get 8
    local.get 1
    i32.load offset=212
    i32.store offset=316
    block  ;; label = @1
      local.get 8
      i32.load offset=316
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i64.load align=4
      local.tee 21
      i32.wrap_i64
      local.tee 13
      local.get 21
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      local.tee 1
      call $fn_1024
      local.set 17
      local.get 8
      i64.const 137438953472
      i64.store offset=300 align=4
      i32.const 1
      local.set 18
      local.get 8
      local.get 8
      i32.const 104
      i32.add
      i32.store offset=296
      global.get 0
      i32.const 32
      i32.sub
      local.tee 10
      global.set 0
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 17
            i32.const 1
            i32.add
            local.tee 6
            local.get 8
            i32.const 296
            i32.add
            local.tee 7
            i32.load offset=4
            local.tee 9
            i32.gt_s
            if  ;; label = @5
              block  ;; label = @6
                local.get 9
                br_if 0 (;@6;)
                i32.const 0
                local.set 9
                local.get 7
                i32.load offset=8
                i32.const 1
                i32.shr_u
                local.get 6
                i32.ge_s
                br_if 0 (;@6;)
                local.get 6
                i32.const 357913942
                i32.ge_u
                if  ;; label = @7
                  call $fn_230
                  local.get 7
                  i32.load offset=4
                  local.set 9
                end
                local.get 10
                i64.const 357913941
                i64.store offset=24
                local.get 10
                i32.const 12
                i32.store offset=16
                local.get 10
                i32.const 8
                i32.add
                local.get 10
                i32.const 16
                i32.add
                local.get 6
                local.get 9
                i32.add
                f64.const 0x1p+0 (;=1;)
                call $fn_220
                local.get 10
                i32.load offset=12
                local.set 14
                local.get 10
                i32.load offset=8
                local.set 9
                block  ;; label = @7
                  local.get 7
                  i32.load offset=4
                  i32.const 12
                  i32.mul
                  local.tee 15
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 15
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 9
                  local.get 7
                  i32.load
                  local.get 15
                  memory.copy
                end
                local.get 7
                i32.load8_u offset=8
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 7
                  i32.load
                  call $free_if_nonzero_208
                end
                local.get 7
                local.get 9
                i32.store
                local.get 7
                local.get 14
                i32.const 12
                i32.div_u
                i32.const 1
                i32.shl
                i32.const 1
                i32.or
                i32.store offset=8
                local.get 7
                i32.load offset=4
                local.set 9
              end
              local.get 7
              local.get 6
              local.get 9
              i32.sub
              local.tee 9
              call $fn_6301
              local.get 9
              i32.const 0
              i32.le_s
              br_if 1 (;@4;)
              local.get 9
              i32.const 12
              i32.mul
              local.tee 9
              i32.eqz
              br_if 1 (;@4;)
              i32.const 0
              local.get 9
              memory.fill
              br 1 (;@4;)
            end
            local.get 6
            local.get 9
            i32.ge_s
            br_if 0 (;@4;)
            local.get 6
            local.get 9
            i32.sub
            local.set 15
            local.get 9
            local.set 6
            loop  ;; label = @5
              local.get 6
              i32.const 0
              i32.le_s
              br_if 2 (;@3;)
              local.get 6
              local.get 9
              i32.gt_s
              br_if 2 (;@3;)
              block  ;; label = @6
                local.get 7
                i32.load
                local.get 6
                i32.const 1
                i32.sub
                local.tee 6
                i32.const 12
                i32.mul
                i32.add
                i32.load offset=8
                local.tee 9
                i32.eqz
                br_if 0 (;@6;)
                local.get 9
                i32.const -1
                i32.atomic.rmw.add
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 9
                i32.load offset=4
                local.tee 14
                if  ;; label = @7
                  local.get 9
                  i32.load offset=12
                  local.get 9
                  i32.load offset=8
                  local.get 14
                  call_indirect (type 2)
                end
                local.get 9
                call $free
              end
              local.get 6
              local.get 15
              local.get 7
              i32.load offset=4
              local.tee 9
              i32.add
              local.tee 14
              i32.gt_s
              br_if 0 (;@5;)
            end
            local.get 7
            local.get 14
            i32.store offset=4
          end
          local.get 10
          i32.const 32
          i32.add
          global.set 0
          br 1 (;@2;)
        end
        unreachable
      end
      local.get 8
      local.get 21
      i64.store offset=96
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 8
            local.get 17
            i32.const 0
            i32.ge_s
            if (result i32)  ;; label = @5
              i32.const 0
              local.set 1
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 5
                  local.get 1
                  local.tee 9
                  i32.shr_u
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 12
                  i32.eqz
                  if  ;; label = @8
                    local.get 8
                    i32.const 0
                    i32.store offset=68
                    local.get 8
                    i32.const 72
                    i32.add
                    local.get 8
                    i32.load offset=316
                    i32.const 3
                    local.get 8
                    i32.const 68
                    i32.add
                    local.get 8
                    i32.const 96
                    i32.add
                    call $fn_938
                    local.set 6
                    block  ;; label = @9
                      local.get 8
                      i32.load offset=68
                      local.tee 1
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 1
                      i32.const -1
                      i32.atomic.rmw.add
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 1
                      call $free
                    end
                    i32.const 1
                    local.set 1
                    i32.const 1
                    local.set 12
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    local.get 8
                                    i32.load offset=80
                                    local.tee 7
                                    br_table 0 (;@16;) 6 (;@10;) 5 (;@11;) 5 (;@11;) 5 (;@11;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 5 (;@11;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 2 (;@14;) 6 (;@10;) 5 (;@11;) 5 (;@11;) 2 (;@14;) 2 (;@14;) 2 (;@14;) 3 (;@13;) 5 (;@11;) 1 (;@15;) 1 (;@15;) 2 (;@14;) 1 (;@15;) 3 (;@13;) 1 (;@15;) 1 (;@15;) 4 (;@12;) 6 (;@10;) 5 (;@11;) 5 (;@11;) 5 (;@11;) 5 (;@11;) 5 (;@11;) 12 (;@4;)
                                  end
                                  i32.const 0
                                  local.set 1
                                  local.get 8
                                  i32.load offset=88
                                  local.set 11
                                  i32.const 0
                                  call $allocate_or_abort_207
                                  local.set 12
                                  br 6 (;@9;)
                                end
                                i32.const 4
                                local.set 12
                                br 4 (;@10;)
                              end
                              i32.const 8
                              local.set 12
                              br 3 (;@10;)
                            end
                            i32.const 16
                            local.set 12
                            br 2 (;@10;)
                          end
                          i32.const 3
                          local.set 1
                          local.get 8
                          i32.load offset=88
                          local.tee 11
                          local.get 8
                          i32.load offset=100
                          i32.mul
                          i32.const 3
                          i32.mul
                          call $allocate_or_abort_207
                          local.set 12
                          br 2 (;@9;)
                        end
                        i32.const 2
                        local.set 12
                      end
                      local.get 8
                      i32.load offset=100
                      local.get 8
                      i32.load offset=88
                      local.tee 11
                      local.get 12
                      i32.mul
                      i32.mul
                      call $allocate_or_abort_207
                      local.set 12
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 7
                                i32.const 2
                                i32.sub
                                br_table 0 (;@14;) 0 (;@14;) 0 (;@14;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 0 (;@14;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 2 (;@12;) 5 (;@9;) 0 (;@14;) 0 (;@14;) 2 (;@12;) 2 (;@12;) 2 (;@12;) 3 (;@11;) 0 (;@14;) 1 (;@13;) 1 (;@13;) 2 (;@12;) 1 (;@13;) 3 (;@11;) 1 (;@13;) 1 (;@13;) 4 (;@10;) 5 (;@9;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 0 (;@14;) 5 (;@9;)
                              end
                              i32.const 2
                              local.set 1
                              br 4 (;@9;)
                            end
                            i32.const 4
                            local.set 1
                            br 3 (;@9;)
                          end
                          i32.const 8
                          local.set 1
                          br 2 (;@9;)
                        end
                        i32.const 16
                        local.set 1
                        br 1 (;@9;)
                      end
                      i32.const 3
                      local.set 1
                    end
                    local.get 8
                    local.get 4
                    v128.load align=4
                    v128.store offset=24 align=8
                    local.get 1
                    local.get 11
                    i32.mul
                    local.set 14
                    local.get 8
                    i32.const 24
                    i32.add
                    local.set 16
                    i32.const 0
                    local.set 10
                    i32.const 0
                    local.set 15
                    global.get 0
                    i32.const 448
                    i32.sub
                    local.tee 11
                    global.set 0
                    block  ;; label = @9
                      local.get 6
                      local.tee 1
                      i32.load offset=8
                      local.tee 13
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 1
                      i32.load offset=12
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 1
                      i32.load offset=16
                      local.tee 7
                      i32.const 0
                      i32.le_s
                      br_if 0 (;@9;)
                      local.get 12
                      i32.eqz
                      br_if 0 (;@9;)
                      i32.const 1
                      local.set 6
                      local.get 1
                      i32.load offset=20
                      i32.const 0
                      i32.le_s
                      br_if 0 (;@9;)
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        local.get 13
                                        i32.const 1
                                        i32.sub
                                        br_table 4 (;@14;) 3 (;@15;) 3 (;@15;) 3 (;@15;) 0 (;@18;) 0 (;@18;) 0 (;@18;) 3 (;@15;) 0 (;@18;) 0 (;@18;) 0 (;@18;) 0 (;@18;) 0 (;@18;) 1 (;@17;) 4 (;@14;) 3 (;@15;) 3 (;@15;) 1 (;@17;) 1 (;@17;) 1 (;@17;) 2 (;@16;) 3 (;@15;) 0 (;@18;) 0 (;@18;) 1 (;@17;) 0 (;@18;) 2 (;@16;) 0 (;@18;) 0 (;@18;) 5 (;@13;) 4 (;@14;) 3 (;@15;) 3 (;@15;) 3 (;@15;) 3 (;@15;) 3 (;@15;) 7 (;@11;)
                                      end
                                      i32.const 4
                                      local.set 6
                                      br 3 (;@14;)
                                    end
                                    i32.const 8
                                    local.set 6
                                    br 2 (;@14;)
                                  end
                                  i32.const 16
                                  local.set 6
                                  br 1 (;@14;)
                                end
                                i32.const 2
                                local.set 6
                              end
                              local.get 14
                              local.get 6
                              local.get 7
                              i32.mul
                              i32.lt_u
                              br_if 4 (;@9;)
                              local.get 13
                              i32.const 30
                              i32.eq
                              br_if 3 (;@10;)
                              i32.const 12816
                              local.set 7
                              i32.const 20
                              local.set 6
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
                                                                                                local.get 13
                                                                                                i32.const 2
                                                                                                i32.sub
                                                                                                br_table 2 (;@44;) 1 (;@45;) 5 (;@41;) 25 (;@21;) 32 (;@14;) 22 (;@24;) 6 (;@40;) 21 (;@25;) 23 (;@23;) 9 (;@37;) 7 (;@39;) 8 (;@38;) 10 (;@36;) 29 (;@17;) 30 (;@16;) 15 (;@31;) 17 (;@29;) 16 (;@30;) 17 (;@29;) 20 (;@26;) 0 (;@46;) 11 (;@35;) 14 (;@32;) 12 (;@34;) 18 (;@28;) 19 (;@27;) 31 (;@15;) 24 (;@22;) 35 (;@11;) 26 (;@20;) 27 (;@19;) 13 (;@33;) 28 (;@18;) 4 (;@42;) 3 (;@43;) 34 (;@12;)
                                                                                              end
                                                                                              i32.const 124
                                                                                              local.set 6
                                                                                              br 33 (;@12;)
                                                                                            end
                                                                                            i32.const 20498
                                                                                            local.set 7
                                                                                          end
                                                                                          i32.const 24
                                                                                          local.set 6
                                                                                          br 31 (;@12;)
                                                                                        end
                                                                                        i32.const 12306
                                                                                        local.set 7
                                                                                        i32.const 28
                                                                                        local.set 6
                                                                                        br 30 (;@12;)
                                                                                      end
                                                                                      i32.const 8451
                                                                                      local.set 7
                                                                                    end
                                                                                    i32.const 28
                                                                                    local.set 6
                                                                                    br 28 (;@12;)
                                                                                  end
                                                                                  i32.const 36
                                                                                  local.set 6
                                                                                  br 27 (;@12;)
                                                                                end
                                                                                i32.const 12306
                                                                                local.set 7
                                                                                i32.const 156
                                                                                local.set 6
                                                                                br 26 (;@12;)
                                                                              end
                                                                              i32.const 21008
                                                                              local.set 7
                                                                            end
                                                                            i32.const 156
                                                                            local.set 6
                                                                            br 24 (;@12;)
                                                                          end
                                                                          i32.const 164
                                                                          local.set 6
                                                                          br 23 (;@12;)
                                                                        end
                                                                        i32.const 132
                                                                        local.set 6
                                                                        br 22 (;@12;)
                                                                      end
                                                                      i32.const 120
                                                                      local.set 6
                                                                      br 21 (;@12;)
                                                                    end
                                                                    i32.const 144
                                                                    local.set 6
                                                                    br 20 (;@12;)
                                                                  end
                                                                  i32.const 148
                                                                  local.set 6
                                                                  br 19 (;@12;)
                                                                end
                                                                i32.const 140
                                                                local.set 6
                                                                br 18 (;@12;)
                                                              end
                                                              i32.const 21008
                                                              local.set 7
                                                            end
                                                            i32.const 136
                                                            local.set 6
                                                            br 16 (;@12;)
                                                          end
                                                          i32.const 17475
                                                          local.set 7
                                                          i32.const 32
                                                          local.set 6
                                                          br 15 (;@12;)
                                                        end
                                                        i32.const 17475
                                                        local.set 7
                                                      end
                                                      i32.const 152
                                                      local.set 6
                                                      br 13 (;@12;)
                                                    end
                                                    i32.const 12306
                                                    local.set 7
                                                    i32.const 32
                                                    local.set 6
                                                    br 12 (;@12;)
                                                  end
                                                  i32.const 21008
                                                  local.set 7
                                                  i32.const 32
                                                  local.set 6
                                                  br 11 (;@12;)
                                                end
                                                i32.const 20498
                                                local.set 7
                                                i32.const 32
                                                local.set 6
                                                br 10 (;@12;)
                                              end
                                              i32.const 21568
                                              local.set 7
                                            end
                                            i32.const 32
                                            local.set 6
                                            br 8 (;@12;)
                                          end
                                          i32.const 531
                                          local.set 7
                                          br 7 (;@12;)
                                        end
                                        i32.const 21568
                                        local.set 7
                                        i32.const 128
                                        local.set 6
                                        br 6 (;@12;)
                                      end
                                      i32.const 140
                                      local.set 6
                                    end
                                    i32.const 2
                                    local.set 10
                                    br 4 (;@12;)
                                  end
                                  i32.const 8496
                                  local.set 7
                                  i32.const 36
                                  local.set 6
                                  i32.const 1
                                  local.set 10
                                  br 3 (;@12;)
                                end
                                i32.const 17472
                                local.set 7
                                i32.const 32
                                local.set 6
                                i32.const 1
                                local.set 10
                                br 2 (;@12;)
                              end
                              i32.const 32
                              local.set 6
                              i32.const 1
                              local.set 15
                              br 1 (;@12;)
                            end
                            local.get 14
                            local.get 7
                            i32.const 3
                            i32.mul
                            i32.ge_u
                            br_if 2 (;@10;)
                            br 3 (;@9;)
                          end
                          local.get 11
                          local.get 7
                          i32.store16 offset=446
                          local.get 11
                          i32.const 352
                          i32.add
                          local.get 11
                          i32.const 368
                          i32.add
                          i32.const 64
                          i32.const 1024
                          call $fn_375
                          local.set 19
                          local.get 11
                          i32.const 16
                          i32.add
                          local.tee 7
                          local.get 11
                          i32.const 328
                          i32.add
                          local.tee 13
                          i32.store
                          local.get 7
                          i64.const 17179869184
                          i64.store offset=48 align=4
                          local.get 7
                          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                          v128.store offset=4 align=4
                          local.get 7
                          local.get 7
                          i32.const 20
                          i32.add
                          i32.store offset=44
                          local.get 13
                          local.get 11
                          i32.const 72
                          i32.add
                          i32.const 256
                          i32.const 256
                          call $fn_375
                          local.get 7
                          local.get 19
                          local.get 16
                          call $fn_1397
                          i32.const 44
                          local.set 13
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 10
                                i32.const 1
                                i32.sub
                                br_table 1 (;@13;) 0 (;@14;) 2 (;@12;)
                              end
                              i32.const 43
                              local.set 13
                            end
                            local.get 7
                            local.get 13
                            i32.const 0
                            call $via_image_encode_to_bytes_227
                          end
                          local.get 15
                          if  ;; label = @12
                            local.get 7
                            i32.const 128464
                            call $via_image_encode_to_bytes_1253
                          end
                          local.get 11
                          i32.const 446
                          i32.add
                          local.get 7
                          call $fn_2217
                          local.get 11
                          local.get 12
                          i32.store offset=8
                          local.get 1
                          i32.load offset=8
                          i32.const 1
                          i32.sub
                          local.tee 10
                          i32.const 36
                          i32.ge_u
                          br_if 0 (;@11;)
                          local.get 11
                          local.get 14
                          local.get 10
                          i32.const 2
                          i32.shl
                          i32.const 859576
                          i32.add
                          i32.load
                          i32.div_u
                          i32.store offset=12
                          local.get 7
                          local.get 6
                          local.get 11
                          i32.const 8
                          i32.add
                          call $via_image_encode_to_bytes_227
                          local.get 7
                          local.get 1
                          i32.load offset=16
                          local.get 1
                          i32.load offset=20
                          call $via_image_encode_to_bytes_1054
                          call $fn_280
                          drop
                          i32.const 1
                          local.set 10
                          local.get 7
                          i32.load8_u offset=52
                          i32.const 1
                          i32.and
                          if  ;; label = @12
                            local.get 7
                            i32.load offset=44
                            call $free_if_nonzero_208
                          end
                          local.get 19
                          call $fn_280
                          drop
                          br 2 (;@9;)
                        end
                        unreachable
                      end
                      local.get 11
                      local.get 16
                      v128.load align=4
                      v128.store offset=16
                      local.get 11
                      i32.const 16
                      i32.add
                      call $fn_449
                      local.set 7
                      i32.const 1
                      local.set 10
                      local.get 1
                      i32.load offset=20
                      local.tee 6
                      i32.const 0
                      i32.le_s
                      br_if 0 (;@9;)
                      local.get 1
                      i32.load offset=16
                      local.tee 13
                      i32.const 0
                      i32.le_s
                      br_if 0 (;@9;)
                      local.get 7
                      i32.const 16
                      i32.shr_u
                      local.set 16
                      loop  ;; label = @10
                        local.get 13
                        i32.const 0
                        i32.gt_s
                        if  ;; label = @11
                          local.get 12
                          local.get 14
                          local.get 15
                          i32.mul
                          i32.add
                          local.set 10
                          i32.const 0
                          local.set 6
                          loop  ;; label = @12
                            local.get 10
                            local.get 7
                            i32.store16 align=1
                            local.get 10
                            local.get 16
                            i32.store8 offset=2
                            local.get 10
                            i32.const 3
                            i32.add
                            local.set 10
                            local.get 6
                            i32.const 1
                            i32.add
                            local.tee 6
                            local.get 1
                            i32.load offset=16
                            local.tee 13
                            i32.lt_s
                            br_if 0 (;@12;)
                          end
                          local.get 1
                          i32.load offset=20
                          local.set 6
                        end
                        i32.const 1
                        local.set 10
                        local.get 15
                        i32.const 1
                        i32.add
                        local.tee 15
                        local.get 6
                        i32.lt_s
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 11
                    i32.const 448
                    i32.add
                    global.set 0
                    local.get 10
                    i32.eqz
                    br_if 5 (;@3;)
                    local.get 8
                    i32.load offset=80
                    local.tee 6
                    i32.const 37
                    i32.ge_u
                    br_if 4 (;@4;)
                    local.get 1
                    call $fn_251
                    local.get 6
                    i32.const 2
                    i32.shl
                    i32.const 878848
                    i32.add
                    i32.load
                    local.set 11
                  end
                  local.get 9
                  local.get 8
                  i32.load offset=300
                  i32.ge_s
                  br_if 3 (;@4;)
                  local.get 8
                  i32.load offset=296
                  local.get 9
                  i32.const 12
                  i32.mul
                  i32.add
                  local.tee 6
                  local.get 8
                  i32.load offset=96
                  local.get 11
                  i32.mul
                  i32.store offset=4
                  local.get 6
                  local.get 12
                  i32.store
                  local.get 6
                  i32.load offset=8
                  local.set 1
                  local.get 6
                  i32.const 0
                  i32.store offset=8
                  local.get 1
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 1
                  i32.const -1
                  i32.atomic.rmw.add
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 1
                  i32.load offset=4
                  local.tee 6
                  if  ;; label = @8
                    local.get 1
                    i32.load offset=12
                    local.get 1
                    i32.load offset=8
                    local.get 6
                    call_indirect (type 2)
                  end
                  local.get 1
                  call $free
                end
                local.get 8
                i32.const 1
                local.get 8
                i32.load offset=100
                i32.const 1
                i32.shr_s
                local.tee 1
                local.get 1
                i32.const 1
                i32.le_s
                select
                i32.store offset=100
                local.get 8
                i32.const 1
                local.get 8
                i32.load offset=96
                i32.const 1
                i32.shr_s
                local.tee 1
                local.get 1
                i32.const 1
                i32.le_s
                select
                i32.store offset=96
                local.get 9
                i32.const 1
                i32.add
                local.set 1
                local.get 9
                local.get 17
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 2
              i64.load align=4
              local.tee 21
              i64.const 32
              i64.shr_u
              i32.wrap_i64
              local.set 1
              local.get 21
              i32.wrap_i64
            else
              local.get 13
            end
            i32.store offset=48
            local.get 8
            local.get 1
            i32.store offset=52
            local.get 8
            local.get 8
            i64.load offset=48 align=4
            i64.store offset=8
            local.get 8
            i64.const 0
            i64.store offset=40 align=4
            local.get 8
            local.get 21
            i64.store offset=56
            local.get 8
            local.get 21
            i64.store offset=16
            local.get 8
            i64.const 0
            i64.store
            local.get 0
            local.get 3
            local.get 8
            local.get 8
            i32.load offset=312
            local.get 8
            i32.load offset=308
            local.get 11
            local.get 8
            i32.load offset=296
            local.get 8
            i32.load offset=300
            call $fn_6051
            br 2 (;@2;)
          end
          unreachable
        end
        local.get 1
        call $fn_251
        i32.const 0
        local.set 18
      end
      local.get 8
      i32.load offset=300
      local.tee 0
      if  ;; label = @2
        local.get 8
        i32.load offset=296
        local.tee 1
        local.get 0
        i32.const 12
        i32.mul
        i32.add
        local.set 2
        loop  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=8
            local.tee 0
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=4
            local.tee 3
            if  ;; label = @5
              local.get 0
              i32.load offset=12
              local.get 0
              i32.load offset=8
              local.get 3
              call_indirect (type 2)
            end
            local.get 0
            call $free
          end
          local.get 1
          i32.const 12
          i32.add
          local.tee 1
          local.get 2
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 8
      i32.load8_u offset=304
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 8
        i32.load offset=296
        call $free_if_nonzero_208
      end
      local.get 12
      i32.eqz
      br_if 0 (;@1;)
      local.get 12
      call $free
    end
    local.get 8
    i32.const 320
    i32.add
    global.set 0
    local.get 18)
  ;; Function 6050
  ;; Public source: GrGLGpu::readOrTransferPixelsFrom(GrSurface*, SkIRect, GrColorType, GrColorType, void*, int) | src/gpu/ganesh/gl/GrGLGpu.cpp | match: close
  (func $fn_6050 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 9
    global.set 0
    local.get 9
    i32.const 8
    i32.add
    local.tee 7
    local.get 1
    local.get 1
    i32.load
    i32.load offset=44
    call_indirect (type 2)
    local.get 7
    call $fn_485
    local.set 8
    local.get 7
    i32.load8_u offset=80
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 7
      local.get 7
      i32.load
      i32.load
      call_indirect (type 1)
      drop
    end
    local.get 7
    i32.const 0
    i32.store8 offset=80
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=56
        call_indirect (type 1)
        local.tee 11
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=72
        i32.load offset=84
        local.get 8
        call $fn_2724
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        br 1 (;@1;)
      end
      local.get 9
      i32.const 0
      i32.store offset=8
      local.get 9
      i32.const 0
      i32.store offset=4
      local.get 9
      block (result i32)  ;; label = @2
        i32.const 0
        local.get 0
        i32.load offset=72
        i32.load offset=84
        local.get 8
        i32.const 6
        i32.shl
        i32.add
        local.tee 8
        i32.load offset=244
        local.tee 12
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        drop
        local.get 8
        i32.load offset=240
        local.set 13
        i32.const 0
        local.set 7
        block  ;; label = @3
          loop  ;; label = @4
            local.get 13
            local.get 7
            i32.const 20
            i32.mul
            i32.add
            local.tee 10
            i32.load
            local.get 3
            i32.eq
            br_if 1 (;@3;)
            local.get 7
            i32.const 1
            i32.add
            local.tee 7
            local.get 12
            i32.ne
            br_if 0 (;@4;)
          end
          i32.const 0
          br 1 (;@2;)
        end
        i32.const 0
        local.get 10
        i32.load offset=16
        local.tee 12
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        drop
        local.get 8
        i32.load8_u offset=216
        local.set 13
        local.get 10
        i32.load offset=12
        local.set 14
        i32.const 0
        local.set 7
        block  ;; label = @3
          loop  ;; label = @4
            local.get 14
            local.get 7
            i32.const 20
            i32.mul
            i32.add
            local.tee 10
            i32.load
            local.get 4
            i32.eq
            br_if 1 (;@3;)
            local.get 7
            i32.const 1
            i32.add
            local.tee 7
            local.get 12
            i32.ne
            br_if 0 (;@4;)
          end
          i32.const 0
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 13
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          local.get 10
          i32.load8_u offset=16
          i32.eqz
          br_if 0 (;@3;)
          i32.const 0
          br 1 (;@2;)
        end
        local.get 10
        i32.load offset=12
      end
      i32.store offset=8
      block  ;; label = @2
        block  ;; label = @3
          local.get 9
          local.get 8
          i32.load offset=244
          local.tee 10
          i32.const 0
          i32.gt_s
          if (result i32)  ;; label = @4
            local.get 8
            i32.load offset=240
            local.set 12
            i32.const 0
            local.set 7
            block  ;; label = @5
              loop  ;; label = @6
                local.get 12
                local.get 7
                i32.const 20
                i32.mul
                i32.add
                local.tee 8
                i32.load
                local.get 3
                i32.eq
                br_if 1 (;@5;)
                local.get 7
                i32.const 1
                i32.add
                local.tee 7
                local.get 10
                i32.ne
                br_if 0 (;@6;)
              end
              br 2 (;@3;)
            end
            local.get 8
            i32.load offset=16
            local.tee 3
            i32.const 0
            i32.le_s
            br_if 1 (;@3;)
            local.get 8
            i32.load offset=12
            local.set 8
            i32.const 0
            local.set 7
            block  ;; label = @5
              loop  ;; label = @6
                local.get 8
                local.get 7
                i32.const 20
                i32.mul
                i32.add
                local.tee 10
                i32.load
                local.get 4
                i32.eq
                br_if 1 (;@5;)
                local.get 7
                i32.const 1
                i32.add
                local.tee 7
                local.get 3
                i32.ne
                br_if 0 (;@6;)
              end
              br 2 (;@3;)
            end
            local.get 10
            i32.load offset=4
          else
            i32.const 0
          end
          i32.store offset=4
          br 1 (;@2;)
        end
        local.get 9
        i32.const 0
        i32.store offset=4
      end
      local.get 9
      i32.load offset=8
      i32.eqz
      br_if 0 (;@1;)
      local.get 9
      i32.load offset=4
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 11
        if  ;; label = @3
          local.get 11
          i32.load offset=12
          i32.const 2
          i32.ge_s
          if  ;; label = @4
            local.get 11
            i32.load offset=24
            i32.eqz
            br_if 3 (;@1;)
          end
          local.get 0
          local.get 11
          i32.const 0
          call $fn_1826
          br 1 (;@2;)
        end
        local.get 0
        local.get 1
        i32.const 0
        i32.const 36160
        i32.const 0
        call $fn_1582
        local.get 0
        i32.const 0
        i32.store offset=808
      end
      local.get 6
      local.get 2
      i32.load offset=8
      local.get 2
      i32.load
      local.tee 3
      i32.sub
      local.tee 4
      i32.eq
      local.tee 7
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=72
        i32.load offset=4
        local.tee 8
        i32.const 2452
        i32.add
        i32.const 3330
        local.get 6
        local.get 8
        i32.load offset=2448
        call_indirect (type 4)
      end
      i32.const 1
      local.set 15
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 6
      i32.const 2452
      i32.add
      i32.const 3333
      i32.const 1
      local.get 6
      i32.load offset=2448
      call_indirect (type 4)
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 6
      i32.const 2572
      i32.add
      local.get 3
      local.get 2
      i32.load offset=4
      local.tee 3
      local.get 4
      local.get 2
      i32.load offset=12
      local.get 3
      i32.sub
      local.get 9
      i32.load offset=8
      local.get 9
      i32.load offset=4
      local.get 5
      local.get 6
      i32.load offset=2568
      call_indirect (type 18)
      local.get 7
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=72
        i32.load offset=4
        local.tee 2
        i32.const 2452
        i32.add
        i32.const 3330
        i32.const 0
        local.get 2
        i32.load offset=2448
        call_indirect (type 4)
      end
      local.get 11
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=56
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=48
      call_indirect (type 1)
      call $fn_568
      local.set 1
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 0
      i32.const 1312
      i32.add
      i32.const 36160
      i32.const 36064
      local.get 1
      i32.const 0
      i32.const 0
      local.get 0
      i32.load offset=1308
      call_indirect (type 11)
    end
    local.get 9
    i32.const 112
    i32.add
    global.set 0
    local.get 15)
  ;; Function 6051
  (func $fn_6051 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=72
      local.tee 8
      i32.load offset=84
      local.tee 13
      i32.load offset=148
      i32.const 1
      i32.sub
      i32.const 1
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=708
      br_if 0 (;@1;)
      local.get 8
      i32.load offset=4
      local.tee 8
      i32.const 112
      i32.add
      local.get 0
      i32.load offset=700
      i32.const 0
      local.get 8
      i32.load offset=108
      call_indirect (type 4)
      local.get 0
      i32.const 1
      i32.store8 offset=708
      local.get 0
      i32.const 0
      i32.store offset=704
      local.get 0
      i32.load offset=72
      local.set 8
    end
    local.get 8
    i32.load offset=4
    local.tee 8
    i32.const 2452
    i32.add
    i32.const 3317
    i32.const 1
    local.get 8
    i32.load offset=2448
    call_indirect (type 4)
    block  ;; label = @1
      local.get 7
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=8
      local.get 2
      i32.load
      local.tee 14
      i32.sub
      local.set 8
      local.get 2
      i32.load offset=12
      local.get 2
      i32.load offset=4
      local.tee 15
      i32.sub
      local.set 9
      i32.const 0
      local.set 2
      loop  ;; label = @2
        local.get 6
        local.get 2
        i32.const 12
        i32.mul
        i32.add
        local.tee 11
        i32.load
        local.tee 12
        if  ;; label = @3
          block  ;; label = @4
            local.get 13
            i32.load8_u offset=20
            i32.const 8
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 11
            i32.load offset=4
            local.tee 16
            local.get 5
            local.get 8
            i32.mul
            i32.ne
            local.get 10
            i32.or
            i32.const 0
            local.set 10
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=72
            i32.load offset=4
            local.tee 10
            i32.const 2452
            i32.add
            i32.const 3314
            local.get 16
            local.get 5
            i32.div_u
            local.get 10
            i32.load offset=2448
            call_indirect (type 4)
            local.get 11
            i32.load
            local.set 12
            i32.const 1
            local.set 10
          end
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.tee 11
          i32.const 3112
          i32.add
          local.get 1
          local.get 2
          local.get 14
          local.get 15
          local.get 8
          local.get 9
          local.get 3
          local.get 4
          local.get 12
          local.get 11
          i32.load offset=3108
          call_indirect (type 36)
        end
        i32.const 1
        local.get 9
        i32.const 1
        i32.shr_s
        local.tee 9
        local.get 9
        i32.const 1
        i32.le_s
        select
        local.set 9
        i32.const 1
        local.get 8
        i32.const 1
        i32.shr_s
        local.tee 8
        local.get 8
        i32.const 1
        i32.le_s
        select
        local.set 8
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 7
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 10
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 0
      i32.const 2452
      i32.add
      i32.const 3314
      i32.const 0
      local.get 0
      i32.load offset=2448
      call_indirect (type 4)
    end)
  ;; Function 6052
  (func $fn_6052 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 5
    global.set 0
    local.get 5
    local.get 3
    i32.store offset=60
    local.get 3
    i32.const 0
    i32.store offset=16
    local.get 3
    i32.const 1
    i32.store8 offset=4
    local.get 3
    i32.const 0
    i32.store
    local.get 3
    i64.const 0
    i64.store offset=8 align=4
    local.get 5
    local.get 0
    i32.store offset=16
    local.get 5
    i32.const 1852800
    i32.store offset=8
    local.get 5
    i32.const 1852800
    i32.store offset=32
    local.get 5
    local.get 5
    i32.const 60
    i32.add
    i32.store offset=12
    local.get 5
    local.get 5
    i64.load offset=12 align=4
    i64.store offset=36 align=4
    local.get 5
    local.get 5
    i32.const 8
    i32.add
    i32.store offset=24
    local.get 5
    local.get 5
    i32.const 32
    i32.add
    i32.store offset=48
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=16
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=72
        local.set 4
        local.get 2
        i32.const 2
        i32.ge_s
        if  ;; label = @3
          local.get 4
          i32.load offset=84
          i32.load offset=132
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 4
        i32.load offset=4
        local.tee 4
        i32.const 1412
        i32.add
        i32.const 1
        local.get 3
        i32.const 8
        i32.add
        local.get 4
        i32.load offset=1408
        call_indirect (type 4)
        local.get 5
        i32.load offset=60
        local.tee 3
        i32.load offset=8
        local.tee 7
        i32.eqz
        br_if 0 (;@2;)
        block (result i32)  ;; label = @3
          local.get 2
          i32.const 1
          i32.le_s
          if  ;; label = @4
            local.get 3
            i32.const 0
            i32.store
            local.get 0
            i32.load offset=72
            local.set 6
            i32.const 0
            br 1 (;@3;)
          end
          block  ;; label = @4
            local.get 0
            i32.load offset=72
            local.tee 6
            i32.load offset=84
            local.tee 4
            i32.load8_u offset=17
            i32.const 64
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            i32.load offset=132
            i32.const 3
            i32.sub
            i32.const 1
            i32.gt_u
            br_if 0 (;@4;)
            local.get 3
            local.get 7
            i32.store
            i32.const 0
            br 1 (;@3;)
          end
          local.get 6
          i32.load offset=4
          local.tee 4
          i32.const 1412
          i32.add
          i32.const 1
          local.get 3
          local.get 4
          i32.load offset=1408
          call_indirect (type 4)
          local.get 5
          i32.load offset=60
          local.tee 4
          i32.load
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.tee 3
          i32.const 1472
          i32.add
          i32.const 1
          local.get 4
          i32.const 12
          i32.add
          local.get 3
          i32.load offset=1468
          call_indirect (type 4)
          local.get 5
          i32.load offset=60
          local.tee 3
          i32.load offset=12
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=72
          local.tee 6
          i32.load offset=84
          local.get 1
          i32.load offset=16
          i32.const 6
          i32.shl
          i32.add
          i32.load offset=200
        end
        local.set 4
        local.get 0
        i32.const 0
        i32.store offset=808
        local.get 3
        i32.load offset=12
        local.tee 7
        if  ;; label = @3
          local.get 6
          i32.load offset=4
          local.tee 3
          i32.const 192
          i32.add
          i32.const 36161
          local.get 7
          local.get 3
          i32.load offset=188
          call_indirect (type 4)
          block (result i32)  ;; label = @4
            local.get 1
            i32.load
            local.set 6
            local.get 1
            i32.load offset=4
            local.set 7
            i32.const 0
            local.set 3
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 0
                        i32.load offset=72
                        i32.load offset=84
                        i32.load offset=132
                        br_table 5 (;@5;) 0 (;@10;) 1 (;@9;) 2 (;@8;) 2 (;@8;) 4 (;@6;)
                      end
                      local.get 0
                      i32.load offset=72
                      local.tee 3
                      i32.load offset=84
                      i32.load8_u offset=171
                      i32.const 2
                      i32.and
                      if  ;; label = @10
                        local.get 3
                        i32.load offset=4
                        local.tee 3
                        i32.const 2652
                        i32.add
                        i32.const 36161
                        local.get 2
                        local.get 4
                        local.get 6
                        local.get 7
                        local.get 3
                        i32.load offset=2648
                        call_indirect (type 11)
                        i32.const 1
                        br 6 (;@4;)
                      end
                      loop  ;; label = @10
                        local.get 3
                        i32.load offset=4
                        local.tee 3
                        i32.const 1572
                        i32.add
                        local.get 3
                        i32.load offset=1568
                        call_indirect (type 1)
                        local.tee 3
                        i32.const 1285
                        i32.ne
                        if  ;; label = @11
                          local.get 3
                          if  ;; label = @12
                            local.get 0
                            i32.load offset=72
                            local.set 3
                            br 2 (;@10;)
                          end
                        else
                          local.get 0
                          i32.const 1
                          i32.store8 offset=64
                          local.get 0
                          i32.load offset=72
                          local.set 3
                          br 1 (;@10;)
                        end
                      end
                      local.get 0
                      i32.load offset=72
                      i32.load offset=4
                      local.tee 3
                      i32.const 2652
                      i32.add
                      i32.const 36161
                      local.get 2
                      local.get 4
                      local.get 6
                      local.get 7
                      local.get 3
                      i32.load offset=2648
                      call_indirect (type 11)
                      br 2 (;@7;)
                    end
                    local.get 0
                    i32.load offset=72
                    local.tee 3
                    i32.load offset=84
                    i32.load8_u offset=171
                    i32.const 2
                    i32.and
                    if  ;; label = @9
                      local.get 3
                      i32.load offset=4
                      local.tee 3
                      i32.const 2632
                      i32.add
                      i32.const 36161
                      local.get 2
                      local.get 4
                      local.get 6
                      local.get 7
                      local.get 3
                      i32.load offset=2628
                      call_indirect (type 11)
                      i32.const 1
                      br 5 (;@4;)
                    end
                    loop  ;; label = @9
                      local.get 3
                      i32.load offset=4
                      local.tee 3
                      i32.const 1572
                      i32.add
                      local.get 3
                      i32.load offset=1568
                      call_indirect (type 1)
                      local.tee 3
                      i32.const 1285
                      i32.ne
                      if  ;; label = @10
                        local.get 3
                        if  ;; label = @11
                          local.get 0
                          i32.load offset=72
                          local.set 3
                          br 2 (;@9;)
                        end
                      else
                        local.get 0
                        i32.const 1
                        i32.store8 offset=64
                        local.get 0
                        i32.load offset=72
                        local.set 3
                        br 1 (;@9;)
                      end
                    end
                    local.get 0
                    i32.load offset=72
                    i32.load offset=4
                    local.tee 3
                    i32.const 2632
                    i32.add
                    i32.const 36161
                    local.get 2
                    local.get 4
                    local.get 6
                    local.get 7
                    local.get 3
                    i32.load offset=2628
                    call_indirect (type 11)
                    br 1 (;@7;)
                  end
                  local.get 0
                  i32.load offset=72
                  local.tee 3
                  i32.load offset=84
                  i32.load8_u offset=171
                  i32.const 2
                  i32.and
                  if  ;; label = @8
                    local.get 3
                    i32.load offset=4
                    local.tee 3
                    i32.const 2612
                    i32.add
                    i32.const 36161
                    local.get 2
                    local.get 4
                    local.get 6
                    local.get 7
                    local.get 3
                    i32.load offset=2608
                    call_indirect (type 11)
                    i32.const 1
                    br 4 (;@4;)
                  end
                  loop  ;; label = @8
                    local.get 3
                    i32.load offset=4
                    local.tee 3
                    i32.const 1572
                    i32.add
                    local.get 3
                    i32.load offset=1568
                    call_indirect (type 1)
                    local.tee 3
                    i32.const 1285
                    i32.ne
                    if  ;; label = @9
                      local.get 3
                      if  ;; label = @10
                        local.get 0
                        i32.load offset=72
                        local.set 3
                        br 2 (;@8;)
                      end
                    else
                      local.get 0
                      i32.const 1
                      i32.store8 offset=64
                      local.get 0
                      i32.load offset=72
                      local.set 3
                      br 1 (;@8;)
                    end
                  end
                  local.get 0
                  i32.load offset=72
                  i32.load offset=4
                  local.tee 3
                  i32.const 2612
                  i32.add
                  i32.const 36161
                  local.get 2
                  local.get 4
                  local.get 6
                  local.get 7
                  local.get 3
                  i32.load offset=2608
                  call_indirect (type 11)
                end
                local.get 0
                i32.load offset=72
                i32.load offset=4
                local.tee 3
                i32.const 1572
                i32.add
                local.get 3
                i32.load offset=1568
                call_indirect (type 1)
                local.tee 3
                i32.const 1285
                i32.ne
                br_if 0 (;@6;)
                local.get 0
                i32.const 1
                i32.store8 offset=64
                i32.const 1285
                local.set 3
              end
              local.get 3
              i32.eqz
              br 1 (;@4;)
            end
            unreachable
          end
          i32.eqz
          br_if 1 (;@2;)
          local.get 5
          i32.load offset=60
          i32.load
          local.set 7
          block  ;; label = @4
            local.get 0
            i32.load offset=104
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            local.get 7
            i32.eq
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=72
            i32.load offset=4
            local.tee 3
            i32.const 172
            i32.add
            i32.const 36160
            local.get 4
            local.get 3
            i32.load offset=168
            call_indirect (type 4)
          end
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.tee 3
          i32.const 172
          i32.add
          i32.const 36160
          local.get 7
          local.get 3
          i32.load offset=168
          call_indirect (type 4)
          local.get 0
          local.get 7
          i32.store offset=844
          block  ;; label = @4
            local.get 0
            i32.load8_u offset=997
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=8
            i32.load8_u offset=88
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load offset=72
                local.tee 3
                i32.load offset=84
                i32.load offset=152
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 3
                i32.load offset=4
                local.tee 3
                i32.const 3812
                i32.add
                i32.const 37143
                i32.const 0
                local.get 3
                i32.load offset=3808
                call_indirect (type 5)
                local.set 4
                local.get 0
                i32.load offset=72
                local.set 3
                local.get 4
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                i32.load offset=4
                local.tee 3
                i32.const 3852
                i32.add
                local.get 4
                i32.const 1
                i32.const 0
                i32.const 0
                local.get 3
                i32.load offset=3848
                call_indirect (type 10)
                drop
                local.get 0
                i32.load offset=72
                i32.load offset=4
                local.tee 3
                i32.const 3892
                i32.add
                local.get 4
                local.get 3
                i32.load offset=3888
                call_indirect (type 2)
                br 1 (;@5;)
              end
              local.get 3
              i32.load offset=4
              local.tee 3
              i32.const 1212
              i32.add
              local.get 3
              i32.load offset=1208
              call_indirect (type 0)
            end
            local.get 0
            i32.const 0
            i32.store8 offset=997
          end
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.tee 3
          i32.const 1292
          i32.add
          i32.const 36160
          i32.const 36064
          i32.const 36161
          local.get 5
          i32.load offset=60
          i32.load offset=12
          local.get 3
          i32.load offset=1288
          call_indirect (type 9)
          block  ;; label = @4
            local.get 0
            i32.load offset=72
            local.tee 6
            i32.load offset=84
            i32.load8_u offset=171
            i32.const 2
            i32.and
            br_if 0 (;@4;)
            local.get 6
            i32.load offset=4
            local.tee 3
            i32.const 412
            i32.add
            i32.const 36160
            local.get 3
            i32.load offset=408
            call_indirect (type 3)
            i32.const 36053
            i32.ne
            br_if 2 (;@2;)
            local.get 0
            i32.load offset=72
            local.tee 6
            i32.load offset=84
            i32.load8_u offset=173
            i32.const 2
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 6
            i32.load offset=4
            local.tee 3
            i32.const 1292
            i32.add
            i32.const 36160
            i32.const 36064
            i32.const 36161
            i32.const 0
            local.get 3
            i32.load offset=1288
            call_indirect (type 9)
            local.get 0
            i32.load offset=72
            i32.load offset=4
            local.tee 3
            i32.const 1292
            i32.add
            i32.const 36160
            i32.const 36064
            i32.const 36161
            local.get 5
            i32.load offset=60
            i32.load offset=12
            local.get 3
            i32.load offset=1288
            call_indirect (type 9)
            local.get 0
            i32.load offset=72
            local.set 6
          end
          local.get 5
          i32.load offset=60
          local.tee 3
          local.get 3
          i32.load offset=16
          local.get 2
          i32.add
          i32.store offset=16
        end
        local.get 3
        i32.load offset=8
        local.set 4
        block  ;; label = @3
          local.get 0
          i32.load offset=104
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          local.get 4
          i32.eq
          br_if 0 (;@3;)
          local.get 6
          i32.load offset=4
          local.tee 2
          i32.const 172
          i32.add
          i32.const 36160
          local.get 3
          local.get 2
          i32.load offset=168
          call_indirect (type 4)
          local.get 0
          i32.load offset=72
          local.set 6
        end
        local.get 6
        i32.load offset=4
        local.tee 2
        i32.const 172
        i32.add
        i32.const 36160
        local.get 4
        local.get 2
        i32.load offset=168
        call_indirect (type 4)
        local.get 0
        local.get 4
        i32.store offset=844
        block  ;; label = @3
          local.get 0
          i32.load8_u offset=997
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=8
          i32.load8_u offset=88
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=72
              local.tee 3
              i32.load offset=84
              i32.load offset=152
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 3
              i32.load offset=4
              local.tee 2
              i32.const 3812
              i32.add
              i32.const 37143
              i32.const 0
              local.get 2
              i32.load offset=3808
              call_indirect (type 5)
              local.set 4
              local.get 0
              i32.load offset=72
              local.set 3
              local.get 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.load offset=4
              local.tee 2
              i32.const 3852
              i32.add
              local.get 4
              i32.const 1
              i32.const 0
              i32.const 0
              local.get 2
              i32.load offset=3848
              call_indirect (type 10)
              drop
              local.get 0
              i32.load offset=72
              i32.load offset=4
              local.tee 2
              i32.const 3892
              i32.add
              local.get 4
              local.get 2
              i32.load offset=3888
              call_indirect (type 2)
              br 1 (;@4;)
            end
            local.get 3
            i32.load offset=4
            local.tee 2
            i32.const 1212
            i32.add
            local.get 2
            i32.load offset=1208
            call_indirect (type 0)
          end
          local.get 0
          i32.const 0
          i32.store8 offset=997
        end
        local.get 0
        i32.load offset=72
        i32.load offset=4
        local.tee 2
        i32.const 1312
        i32.add
        i32.const 36160
        i32.const 36064
        local.get 1
        i32.load offset=8
        local.get 1
        i32.load offset=12
        i32.const 0
        local.get 2
        i32.load offset=1308
        call_indirect (type 11)
        block  ;; label = @3
          local.get 0
          i32.load offset=72
          local.tee 2
          i32.load offset=84
          i32.load8_u offset=171
          i32.const 2
          i32.and
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=4
          local.tee 2
          i32.const 412
          i32.add
          i32.const 36160
          local.get 2
          i32.load offset=408
          call_indirect (type 3)
          i32.const 36053
          i32.ne
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=72
          local.tee 2
          i32.load offset=84
          i32.load8_u offset=173
          i32.const 2
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=4
          local.tee 2
          i32.const 1312
          i32.add
          i32.const 36160
          i32.const 36064
          local.get 1
          i32.load offset=8
          i32.const 0
          i32.const 0
          local.get 2
          i32.load offset=1308
          call_indirect (type 11)
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.tee 0
          i32.const 1312
          i32.add
          i32.const 36160
          i32.const 36064
          local.get 1
          i32.load offset=8
          local.get 1
          i32.load offset=12
          i32.const 0
          local.get 0
          i32.load offset=1308
          call_indirect (type 11)
        end
        i32.const 1
        local.set 8
        local.get 5
        i32.load offset=60
        local.tee 0
        local.get 0
        i32.load offset=16
        i32.const 1
        i32.add
        i32.store offset=16
        local.get 5
        i32.load offset=48
        local.set 0
        local.get 5
        i32.const 0
        i32.store offset=48
        local.get 0
        local.get 5
        i32.const 32
        i32.add
        local.get 0
        i32.eq
        if (result i32)  ;; label = @3
          i32.const 16
        else
          local.get 0
          i32.eqz
          br_if 2 (;@1;)
          i32.const 20
        end
        local.get 0
        i32.load
        i32.add
        i32.load
        call_indirect (type 0)
      end
      local.get 5
      i32.load offset=48
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=24
      call_indirect (type 0)
      local.get 5
      i32.load offset=48
      local.tee 1
      local.get 5
      i32.const 32
      i32.add
      i32.eq
      if (result i32)  ;; label = @2
        i32.const 16
      else
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
        i32.const 20
      end
      local.set 0
      local.get 1
      local.get 1
      i32.load
      local.get 0
      i32.add
      i32.load
      call_indirect (type 0)
    end
    local.get 5
    i32.const -64
    i32.sub
    global.set 0
    local.get 8)
  ;; Function 6053
  ;; Initial table slot: 8944
  (func $fn_6053 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=896
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=896
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      call $fn_241
    end
    local.get 0
    i32.load offset=948
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=948
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      call $fn_241
    end
    local.get 0
    i32.load offset=76
    local.tee 1
    if  ;; label = @1
      local.get 1
      call $fn_6061
    end
    local.get 0
    i32.load offset=88
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=88
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=84
    if  ;; label = @1
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 1
      i32.const 3632
      i32.add
      i32.const 0
      local.get 1
      i32.load offset=3628
      call_indirect (type 2)
    end
    local.get 0
    i32.load offset=92
    local.tee 1
    if  ;; label = @1
      local.get 0
      local.get 1
      call $fn_933
    end
    local.get 0
    i32.load offset=96
    local.tee 1
    if  ;; label = @1
      local.get 0
      local.get 1
      call $fn_933
    end
    local.get 0
    i32.load offset=100
    local.tee 1
    if  ;; label = @1
      local.get 0
      local.get 1
      call $fn_933
    end
    local.get 0
    i32.load offset=848
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 2
      i32.const 772
      i32.add
      local.get 1
      local.get 2
      i32.load offset=768
      call_indirect (type 2)
    end
    local.get 0
    i32.load offset=864
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 2
      i32.const 772
      i32.add
      local.get 1
      local.get 2
      i32.load offset=768
      call_indirect (type 2)
    end
    local.get 0
    i32.load offset=880
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 2
      i32.const 772
      i32.add
      local.get 1
      local.get 2
      i32.load offset=768
      call_indirect (type 2)
    end
    local.get 0
    i32.load offset=900
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 2
      i32.const 772
      i32.add
      local.get 1
      local.get 2
      i32.load offset=768
      call_indirect (type 2)
    end
    local.get 0
    i32.load offset=912
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 2
      i32.const 772
      i32.add
      local.get 1
      local.get 2
      i32.load offset=768
      call_indirect (type 2)
    end
    local.get 0
    i32.load offset=924
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 2
      i32.const 772
      i32.add
      local.get 1
      local.get 2
      i32.load offset=768
      call_indirect (type 2)
    end
    local.get 0
    i32.load offset=936
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 2
      i32.const 772
      i32.add
      local.get 1
      local.get 2
      i32.load offset=768
      call_indirect (type 2)
    end
    local.get 0
    i32.load offset=968
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=968
    local.get 1
    if  ;; label = @1
      local.get 1
      i32.load offset=28
      local.set 2
      local.get 1
      i32.const 0
      i32.store offset=28
      local.get 2
      if  ;; label = @2
        local.get 2
        call $free
      end
      local.get 1
      call $via_make_webgl_gr_context_3681
      call $free
    end
    local.get 0
    i32.const 980
    i32.add
    local.tee 1
    i32.const 1
    call $fn_2721
    local.get 1
    i32.const 1
    call $fn_2721
    block  ;; label = @1
      local.get 1
      i32.load offset=12
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=8
      local.tee 2
      i32.load
      local.tee 4
      local.get 1
      i32.load offset=4
      i32.load offset=4
      local.tee 3
      i32.store offset=4
      local.get 3
      local.get 4
      i32.store
      local.get 1
      i32.const 0
      i32.store offset=12
      local.get 2
      local.get 1
      i32.const 4
      i32.add
      local.tee 4
      i32.eq
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 2
        local.tee 1
        i32.load offset=4
        local.set 2
        block  ;; label = @3
          local.get 1
          i32.load offset=20
          local.tee 3
          if  ;; label = @4
            local.get 1
            i32.load offset=24
            local.get 1
            i32.load8_u offset=28
            local.get 1
            i32.const 32
            i32.add
            local.get 3
            call_indirect (type 4)
            br 1 (;@3;)
          end
          local.get 1
          i32.load offset=12
          local.tee 3
          if  ;; label = @4
            local.get 1
            i32.load offset=24
            local.get 1
            i32.const 32
            i32.add
            local.get 3
            call_indirect (type 2)
            br 1 (;@3;)
          end
          local.get 1
          i32.load offset=16
          local.tee 3
          if  ;; label = @4
            local.get 1
            i32.load offset=24
            local.get 1
            i32.load8_u offset=28
            local.get 3
            call_indirect (type 2)
            br 1 (;@3;)
          end
          local.get 1
          i32.load offset=8
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=24
          local.get 3
          call_indirect (type 0)
        end
        local.get 1
        call $free
        local.get 2
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load offset=976
    local.set 4
    local.get 0
    i32.const 0
    i32.store offset=976
    local.get 4
    if  ;; label = @1
      local.get 4
      i32.load
      local.tee 1
      if  ;; label = @2
        local.get 1
        local.set 2
        local.get 4
        i32.load offset=4
        local.tee 3
        local.get 1
        i32.ne
        if  ;; label = @3
          loop  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.const 12
              i32.sub
              local.tee 3
              i32.load
              local.tee 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              call $fn_241
            end
            local.get 1
            local.get 3
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 4
          i32.load
          local.set 2
        end
        local.get 4
        local.get 1
        i32.store offset=4
        local.get 4
        i32.load offset=8
        drop
        local.get 2
        call $free
      end
      local.get 4
      call $free
    end
    local.get 0
    i32.load offset=972
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=972
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=968
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=968
    local.get 1
    if  ;; label = @1
      local.get 1
      i32.load offset=28
      local.set 2
      local.get 1
      i32.const 0
      i32.store offset=28
      local.get 2
      if  ;; label = @2
        local.get 2
        call $free
      end
      local.get 1
      call $via_make_webgl_gr_context_3681
      call $free
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=948
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      call $fn_241
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=896
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      call $fn_241
    end
    local.get 0
    i32.load offset=820
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=820
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free
    end
    local.get 0
    i32.load offset=660
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=660
    local.get 1
    if  ;; label = @1
      local.get 1
      i32.load8_u offset=460
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 1
        i32.load offset=452
        call $free_if_nonzero_208
      end
      local.get 1
      call $free
    end
    local.get 0
    i32.load8_u offset=648
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=640
      call $free_if_nonzero_208
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=148
      i32.const 2
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=152
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.const 1
      i32.sub
      local.tee 2
      i32.store
      local.get 2
      br_if 0 (;@1;)
      local.get 1
      call $free
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=88
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=76
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=72
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=72
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    call $fn_3924)
  ;; Function 6054
  ;; Public source: GrGLOpsRenderPass::rebaseVertexBufferForDrawArrays(int) | src/gpu/ganesh/gl/GrGLOpsRenderPass.cpp | match: exact
  (func $fn_6054 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=16
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          local.get 3
          i32.load
          i32.load offset=20
          call_indirect (type 1)
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=32
          local.set 2
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=32
        local.tee 2
        i32.load offset=72
        i32.load offset=84
        i32.load8_u offset=171
        i32.const 32
        i32.and
        br_if 0 (;@2;)
        local.get 1
        local.set 3
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=16
      local.set 6
      local.get 2
      i32.load offset=12
      local.tee 3
      if  ;; label = @2
        local.get 2
        local.get 3
        local.get 2
        i32.load
        i32.load offset=152
        call_indirect (type 2)
        local.get 2
        i32.const 0
        i32.store offset=12
      end
      i32.const 0
      local.set 3
      local.get 2
      i32.load offset=88
      local.tee 2
      i32.load offset=68
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=60
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 5
      i32.mul
      local.set 7
      i32.const 0
      local.set 1
      loop  ;; label = @2
        local.get 0
        i32.load offset=92
        local.get 0
        i32.load offset=32
        local.get 2
        i32.load offset=56
        local.get 1
        i32.const 4
        i32.shl
        i32.add
        local.tee 4
        i32.load offset=12
        local.get 6
        local.get 4
        i32.load
        local.get 4
        i32.load8_s offset=4
        local.get 5
        local.get 4
        i32.load offset=8
        local.get 7
        i32.add
        i32.const 0
        call $fn_1150
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 2
        i32.load offset=60
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 3)
  ;; Function 6055
  (func $fn_6055 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 4
    i64.load align=4
    local.set 7
    local.get 5
    i32.const 0
    i32.store offset=20
    local.get 5
    local.get 7
    i64.store offset=24
    local.get 5
    local.get 7
    i64.store offset=8
    local.get 0
    i32.const 1851504
    local.get 2
    local.get 5
    i32.const 20
    i32.add
    call $fn_3862
    local.set 0
    block  ;; label = @1
      local.get 5
      i32.load offset=20
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      call $fn_241
    end
    local.get 0
    i32.const 1851500
    i32.load
    local.tee 2
    i32.store
    local.get 0
    local.get 2
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.const 1851512
    i32.load
    i32.store
    local.get 0
    i32.const 0
    i32.store8 offset=38
    local.get 0
    i32.const 0
    i32.store16 offset=36
    local.get 0
    i32.const 0
    i32.store offset=16
    local.get 0
    local.get 3
    i32.load
    local.tee 2
    i32.store offset=20
    local.get 0
    local.get 3
    i32.load offset=8
    local.tee 4
    i32.store offset=24
    local.get 0
    local.get 3
    i32.load offset=12
    i32.store offset=28
    local.get 3
    i32.load8_u offset=4
    local.set 6
    local.get 0
    local.get 1
    i32.store offset=32
    local.get 0
    local.get 6
    i32.store8 offset=39
    local.get 0
    local.get 3
    i32.load offset=16
    i32.store offset=40
    local.get 2
    local.get 4
    i32.or
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 1
      local.get 1
      i32.load offset=148
      i32.const 2
      i32.or
      i32.store offset=148
    end
    local.get 5
    i32.const 32
    i32.add
    global.set 0
    local.get 0)
  ;; Function 6056
  (func $fn_6056 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.load offset=72
                  local.tee 5
                  i32.load offset=84
                  local.tee 6
                  i32.load offset=132
                  br_table 3 (;@4;) 0 (;@7;) 1 (;@6;) 2 (;@5;) 2 (;@5;) 6 (;@1;)
                end
                local.get 6
                i32.load8_u offset=171
                i32.const 2
                i32.and
                i32.eqz
                br_if 3 (;@3;)
                local.get 5
                i32.load offset=4
                local.tee 0
                i32.const 2652
                i32.add
                i32.const 36161
                local.get 1
                local.get 2
                local.get 3
                local.get 4
                local.get 0
                i32.load offset=2648
                call_indirect (type 11)
                i32.const 1
                return
              end
              local.get 6
              i32.load8_u offset=171
              i32.const 2
              i32.and
              if  ;; label = @6
                local.get 5
                i32.load offset=4
                local.tee 0
                i32.const 2632
                i32.add
                i32.const 36161
                local.get 1
                local.get 2
                local.get 3
                local.get 4
                local.get 0
                i32.load offset=2628
                call_indirect (type 11)
                i32.const 1
                return
              end
              local.get 0
              call $fn_1583
              local.get 0
              i32.load offset=72
              i32.load offset=4
              local.tee 5
              i32.const 2632
              i32.add
              i32.const 36161
              local.get 1
              local.get 2
              local.get 3
              local.get 4
              local.get 5
              i32.load offset=2628
              call_indirect (type 11)
              br 3 (;@2;)
            end
            local.get 6
            i32.load8_u offset=171
            i32.const 2
            i32.and
            if  ;; label = @5
              local.get 5
              i32.load offset=4
              local.tee 0
              i32.const 2612
              i32.add
              i32.const 36161
              local.get 1
              local.get 2
              local.get 3
              local.get 4
              local.get 0
              i32.load offset=2608
              call_indirect (type 11)
              i32.const 1
              return
            end
            local.get 0
            call $fn_1583
            local.get 0
            i32.load offset=72
            i32.load offset=4
            local.tee 5
            i32.const 2612
            i32.add
            i32.const 36161
            local.get 1
            local.get 2
            local.get 3
            local.get 4
            local.get 5
            i32.load offset=2608
            call_indirect (type 11)
            br 2 (;@2;)
          end
          unreachable
        end
        local.get 0
        call $fn_1583
        local.get 0
        i32.load offset=72
        i32.load offset=4
        local.tee 5
        i32.const 2652
        i32.add
        i32.const 36161
        local.get 1
        local.get 2
        local.get 3
        local.get 4
        local.get 5
        i32.load offset=2648
        call_indirect (type 11)
      end
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 1
      i32.const 1572
      i32.add
      local.get 1
      i32.load offset=1568
      call_indirect (type 1)
      local.tee 1
      i32.const 1285
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.const 1
        i32.store8 offset=64
      end
      local.get 1
      local.set 7
    end
    local.get 7
    i32.eqz)
  ;; Function 6057
  (func $fn_6057 (type 0) (param i32)
    (local i32 i32 i32 i64)
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 0
        i32.load
        local.set 3
        local.get 0
        i32.load offset=8
        i32.load offset=48
        local.set 2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 1
        global.set 0
        block (result i32)  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 3
                  i32.load offset=72
                  local.tee 3
                  i32.load offset=84
                  i32.load offset=152
                  br_table 0 (;@7;) 1 (;@6;) 3 (;@4;) 2 (;@5;)
                end
                local.get 1
                i32.const 4467
                i32.store offset=4
                local.get 1
                i32.const 43103
                i32.store
                i32.const 123775
                local.get 1
                call $fn_231
                unreachable
              end
              local.get 3
              i32.load offset=4
              local.tee 3
              i32.const 3852
              i32.add
              local.get 2
              i32.const 0
              i32.const 0
              i32.const 0
              local.get 3
              i32.load offset=3848
              call_indirect (type 10)
              local.tee 2
              i32.const 37148
              i32.eq
              local.get 2
              i32.const 37146
              i32.eq
              i32.or
              br 2 (;@3;)
            end
            unreachable
          end
          local.get 3
          i32.load offset=4
          local.tee 3
          i32.const 2952
          i32.add
          local.get 2
          local.get 3
          i32.load offset=2948
          call_indirect (type 3)
          i32.const 1
          i32.eq
        end
        local.get 1
        i32.const 16
        i32.add
        global.set 0
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=8
        local.tee 1
        i32.load offset=48
        local.tee 2
        if  ;; label = @3
          local.get 0
          i32.load
          local.get 2
          call $fn_2716
        end
        block  ;; label = @3
          local.get 1
          i32.load offset=52
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load
          local.get 2
          call $fn_6042
          local.set 4
          local.get 1
          i32.load offset=12
          local.get 1
          i32.load offset=20
          i32.or
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i64.const 0
          i64.store offset=40
          local.get 1
          local.get 4
          i64.store offset=32
        end
        local.get 0
        i32.load offset=8
        local.tee 1
        i32.load
        local.tee 2
        local.get 1
        i32.load offset=4
        local.tee 3
        i32.store offset=4
        local.get 3
        local.get 2
        i32.store
        local.get 0
        local.get 0
        i32.load offset=12
        i32.const 1
        i32.sub
        i32.store offset=12
        block  ;; label = @3
          local.get 1
          i32.load offset=20
          local.tee 2
          if  ;; label = @4
            local.get 1
            i32.load offset=24
            local.get 1
            i32.load8_u offset=28
            local.get 1
            i32.const 32
            i32.add
            local.get 2
            call_indirect (type 4)
            br 1 (;@3;)
          end
          local.get 1
          i32.load offset=12
          local.tee 2
          if  ;; label = @4
            local.get 1
            i32.load offset=24
            local.get 1
            i32.const 32
            i32.add
            local.get 2
            call_indirect (type 2)
            br 1 (;@3;)
          end
          local.get 1
          i32.load offset=16
          local.tee 2
          if  ;; label = @4
            local.get 1
            i32.load offset=24
            local.get 1
            i32.load8_u offset=28
            local.get 2
            call_indirect (type 2)
            br 1 (;@3;)
          end
          local.get 1
          i32.load offset=8
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=24
          local.get 2
          call_indirect (type 0)
        end
        local.get 1
        call $free
        local.get 0
        i32.load offset=12
        br_if 0 (;@2;)
      end
    end)
  ;; Function 6058
  ;; Public source: skia_private::THashTable<SkLRUCache<GrProgramDesc const, GrProgramInfo const*, GrDDLContext::ProgramInfoMap::DescHash, SkNoOpPurge>::Entry*, GrProgramDesc const, SkLRUCache<GrProgramDesc const, GrProgramInfo const*, GrDDLContext::ProgramInfoMap::DescHash, SkNoOpPurge>::Traits>::resize(int) | src/gpu/ganesh/GrDDLContext.cpp | match: exact
  (func $fn_6058 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.const 0
    i32.store
    local.get 0
    i32.load offset=4
    local.set 12
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    i32.load offset=8
    local.set 6
    i32.const -1
    local.get 1
    i32.const 3
    i32.shl
    local.tee 4
    i32.const 4
    i32.or
    local.get 1
    i32.const 536870911
    i32.gt_u
    select
    call $allocate_or_abort_207
    local.tee 3
    local.get 1
    i32.store
    local.get 3
    i32.const 4
    i32.add
    local.set 3
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.set 2
      local.get 1
      i32.const 7
      i32.and
      local.tee 7
      if  ;; label = @2
        loop  ;; label = @3
          local.get 2
          i32.const 0
          i32.store
          local.get 2
          i32.const 8
          i32.add
          local.set 2
          local.get 8
          i32.const 1
          i32.add
          local.tee 8
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 1
      i32.const 1
      i32.sub
      i32.const 536870911
      i32.and
      i32.const 7
      i32.lt_u
      br_if 0 (;@1;)
      local.get 3
      local.get 4
      i32.add
      local.set 1
      loop  ;; label = @2
        local.get 2
        i32.const 0
        i32.store offset=56
        local.get 2
        i32.const 0
        i32.store offset=48
        local.get 2
        i32.const 0
        i32.store offset=40
        local.get 2
        i32.const 0
        i32.store offset=32
        local.get 2
        i32.const 0
        i32.store offset=24
        local.get 2
        i32.const 0
        i32.store offset=16
        local.get 2
        i32.const 0
        i32.store offset=8
        local.get 2
        i32.const 0
        i32.store
        local.get 2
        i32.const -64
        i32.sub
        local.tee 2
        local.get 1
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 3
    i32.store offset=8
    i32.const 0
    local.set 2
    block  ;; label = @1
      block  ;; label = @2
        local.get 12
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          loop  ;; label = @4
            local.get 6
            local.get 2
            i32.const 3
            i32.shl
            i32.add
            local.tee 15
            i32.load
            if  ;; label = @5
              block  ;; label = @6
                i32.const 0
                local.set 13
                local.get 15
                i32.load offset=4
                local.tee 16
                i32.load offset=136
                local.get 16
                i32.load offset=140
                i32.const 2
                i32.shl
                i32.const 0
                call $fn_250
                local.set 1
                block  ;; label = @7
                  local.get 0
                  i32.load offset=4
                  local.tee 5
                  i32.const 0
                  i32.gt_s
                  if  ;; label = @8
                    i32.const 1
                    local.get 1
                    local.get 1
                    i32.const 1
                    i32.le_u
                    select
                    local.tee 9
                    local.get 5
                    i32.const 1
                    i32.sub
                    i32.and
                    local.set 14
                    local.get 0
                    i32.load offset=8
                    local.set 7
                    loop  ;; label = @9
                      local.get 7
                      local.get 14
                      i32.const 3
                      i32.shl
                      i32.add
                      local.tee 10
                      i32.load
                      local.tee 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 15
                        i32.load offset=4
                        local.set 1
                        local.get 10
                        local.get 9
                        i32.store
                        local.get 10
                        local.get 1
                        i32.store offset=4
                        local.get 0
                        local.get 0
                        i32.load
                        i32.const 1
                        i32.add
                        i32.store
                        br 4 (;@6;)
                      end
                      block  ;; label = @10
                        local.get 1
                        local.get 9
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 16
                        i32.load offset=140
                        local.tee 4
                        local.get 10
                        i32.load offset=4
                        local.tee 1
                        i32.load offset=140
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 4
                        i32.const 0
                        i32.le_s
                        br_if 3 (;@7;)
                        local.get 1
                        i32.load offset=136
                        local.set 8
                        local.get 16
                        i32.load offset=136
                        local.set 3
                        i32.const 0
                        local.set 11
                        loop  ;; label = @11
                          local.get 3
                          local.get 11
                          i32.const 2
                          i32.shl
                          local.tee 1
                          i32.add
                          i32.load
                          local.get 1
                          local.get 8
                          i32.add
                          i32.load
                          i32.ne
                          br_if 1 (;@10;)
                          local.get 4
                          local.get 11
                          i32.const 1
                          i32.add
                          local.tee 11
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        br 3 (;@7;)
                      end
                      local.get 14
                      local.get 5
                      i32.const 0
                      local.get 14
                      i32.const 0
                      i32.le_s
                      select
                      i32.add
                      i32.const 1
                      i32.sub
                      local.set 14
                      local.get 13
                      i32.const 1
                      i32.add
                      local.tee 13
                      local.get 5
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  br 1 (;@6;)
                end
                local.get 15
                i32.load offset=4
                local.set 1
                local.get 10
                local.get 9
                i32.store
                local.get 10
                local.get 1
                i32.store offset=4
              end
            end
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            local.get 12
            i32.ne
            br_if 0 (;@4;)
            br 2 (;@2;)
          end
          unreachable
        end
        local.get 6
        i32.eqz
        br_if 1 (;@1;)
      end
      block  ;; label = @2
        local.get 6
        i32.const 4
        i32.sub
        local.tee 9
        i32.load
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 6
        local.get 0
        i32.const 3
        i32.shl
        i32.add
        local.set 2
        local.get 0
        i32.const 1
        i32.sub
        i32.const 536870911
        i32.and
        local.tee 0
        i32.const 3
        i32.ge_u
        if  ;; label = @3
          local.get 2
          i32.const 32
          i32.sub
          local.set 11
          local.get 2
          i32.const 24
          i32.sub
          local.set 12
          local.get 2
          i32.const 16
          i32.sub
          local.set 13
          local.get 2
          i32.const 8
          i32.sub
          local.set 4
          local.get 2
          local.get 0
          i32.const 1
          i32.add
          local.tee 7
          i32.const 1073741820
          i32.and
          local.tee 5
          i32.const 3
          i32.shl
          i32.sub
          local.set 2
          loop  ;; label = @4
            local.get 11
            local.get 17
            i32.const 3
            i32.shl
            local.tee 0
            i32.sub
            local.tee 8
            local.get 12
            local.get 0
            i32.sub
            local.tee 3
            local.get 13
            local.get 0
            i32.sub
            local.tee 1
            local.get 4
            local.get 0
            i32.sub
            local.tee 0
            v128.load32_zero
            v128.load32_lane 1
            v128.load32_lane 2
            v128.load32_lane 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            i32x4.ne
            local.tee 18
            i32x4.extract_lane 0
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 0
              i32.const 0
              i32.store
            end
            local.get 18
            i32x4.extract_lane 1
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 1
              i32.const 0
              i32.store
            end
            local.get 18
            i32x4.extract_lane 2
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 3
              i32.const 0
              i32.store
            end
            local.get 18
            i32x4.extract_lane 3
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 8
              i32.const 0
              i32.store
            end
            local.get 17
            i32.const 4
            i32.add
            local.tee 17
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 5
          local.get 7
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 2
          i32.const 8
          i32.sub
          local.tee 2
          i32.load
          if  ;; label = @4
            local.get 2
            i32.const 0
            i32.store
          end
          local.get 2
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 9
      call $free
    end)
  ;; Function 6059
  (func $fn_6059 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    i32.const 164
    call $allocate_or_abort_207
    local.tee 3
    i64.const 292057776128
    i64.store offset=140 align=4
    local.get 3
    local.get 3
    i32.store offset=136
    local.get 3
    i32.const 136
    i32.add
    local.get 1
    i32.const 136
    i32.add
    call $fn_1789
    local.get 3
    local.get 1
    i32.load offset=148
    i32.store offset=148
    local.get 2
    i32.load
    local.set 1
    local.get 2
    i32.const 0
    i32.store
    local.get 3
    i64.const 0
    i64.store offset=156 align=4
    local.get 3
    local.get 1
    i32.store offset=152
    local.get 0
    i32.const 4
    i32.add
    local.tee 1
    i32.load offset=4
    local.tee 2
    i32.const 3
    i32.mul
    local.get 1
    i32.load
    i32.const 2
    i32.shl
    i32.le_s
    if  ;; label = @1
      local.get 1
      i32.const 4
      local.get 2
      i32.const 1
      i32.shl
      local.get 2
      i32.const 0
      i32.le_s
      select
      call $fn_6058
    end
    local.get 3
    i32.load offset=136
    local.get 3
    i32.load offset=140
    i32.const 2
    i32.shl
    i32.const 0
    call $fn_250
    local.set 2
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=4
        local.tee 4
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          i32.const 1
          local.get 2
          local.get 2
          i32.const 1
          i32.le_u
          select
          local.tee 6
          local.get 4
          i32.const 1
          i32.sub
          i32.and
          local.set 2
          local.get 1
          i32.load offset=8
          local.set 9
          loop  ;; label = @4
            local.get 9
            local.get 2
            i32.const 3
            i32.shl
            i32.add
            local.tee 7
            i32.load
            local.tee 5
            i32.eqz
            if  ;; label = @5
              local.get 7
              local.get 6
              i32.store
              local.get 7
              local.get 3
              i32.store offset=4
              local.get 1
              local.get 1
              i32.load
              i32.const 1
              i32.add
              i32.store
              br 4 (;@1;)
            end
            block  ;; label = @5
              local.get 5
              local.get 6
              i32.ne
              br_if 0 (;@5;)
              local.get 3
              i32.load offset=140
              local.tee 8
              local.get 7
              i32.load offset=4
              local.tee 5
              i32.load offset=140
              i32.ne
              br_if 0 (;@5;)
              local.get 8
              i32.const 0
              i32.le_s
              br_if 3 (;@2;)
              local.get 5
              i32.load offset=136
              local.set 10
              local.get 3
              i32.load offset=136
              local.set 11
              i32.const 0
              local.set 5
              loop  ;; label = @6
                local.get 11
                local.get 5
                i32.const 2
                i32.shl
                local.tee 12
                i32.add
                i32.load
                local.get 10
                local.get 12
                i32.add
                i32.load
                i32.ne
                br_if 1 (;@5;)
                local.get 8
                local.get 5
                i32.const 1
                i32.add
                local.tee 5
                i32.ne
                br_if 0 (;@6;)
              end
              br 3 (;@2;)
            end
            local.get 2
            local.get 4
            i32.const 0
            local.get 2
            i32.const 0
            i32.le_s
            select
            i32.add
            i32.const 1
            i32.sub
            local.set 2
            local.get 13
            i32.const 1
            i32.add
            local.tee 13
            local.get 4
            i32.ne
            br_if 0 (;@4;)
          end
        end
        br 1 (;@1;)
      end
      local.get 7
      local.get 6
      i32.store
      local.get 7
      local.get 3
      i32.store offset=4
    end
    local.get 3
    i32.const 0
    i32.store offset=156
    local.get 3
    local.get 0
    i32.load offset=16
    local.tee 1
    i32.store offset=160
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 3
      i32.store offset=156
    end
    local.get 0
    local.get 3
    i32.store offset=16
    local.get 0
    i32.load offset=20
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 3
      i32.store offset=20
    end
    local.get 0
    i32.load offset=4
    local.get 0
    i32.load
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        local.get 0
        i32.const 4
        i32.add
        local.tee 8
        local.get 0
        i32.load offset=20
        local.tee 2
        call $fn_3686
        i32.load
        local.set 9
        i32.const 0
        local.set 5
        local.get 2
        i32.load offset=136
        local.get 2
        i32.load offset=140
        i32.const 2
        i32.shl
        i32.const 0
        call $fn_250
        local.set 1
        block  ;; label = @3
          local.get 8
          i32.load offset=4
          local.tee 4
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          i32.const 1
          local.get 1
          local.get 1
          i32.const 1
          i32.le_u
          select
          local.tee 11
          local.get 4
          i32.const 1
          i32.sub
          i32.and
          local.set 1
          local.get 8
          i32.load offset=8
          local.set 10
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.load offset=140
              local.tee 7
              i32.const 0
              i32.le_s
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 10
                  local.get 1
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 6
                  i32.load
                  local.tee 2
                  i32.eqz
                  br_if 4 (;@3;)
                  local.get 2
                  local.get 11
                  i32.eq
                  if  ;; label = @8
                    local.get 7
                    local.get 6
                    i32.load offset=4
                    i32.load offset=140
                    i32.eq
                    br_if 3 (;@5;)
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
                  local.get 5
                  i32.const 1
                  i32.add
                  local.tee 5
                  local.get 4
                  i32.ne
                  br_if 0 (;@7;)
                  br 3 (;@4;)
                end
                unreachable
              end
              local.get 2
              i32.load offset=136
              local.set 12
              loop  ;; label = @6
                local.get 10
                local.get 1
                i32.const 3
                i32.shl
                i32.add
                local.tee 6
                i32.load
                local.tee 2
                i32.eqz
                br_if 3 (;@3;)
                block  ;; label = @7
                  local.get 2
                  local.get 11
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 7
                  local.get 6
                  i32.load offset=4
                  local.tee 2
                  i32.load offset=140
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 2
                  i32.load offset=136
                  local.set 13
                  i32.const 0
                  local.set 2
                  loop  ;; label = @8
                    local.get 12
                    local.get 2
                    i32.const 2
                    i32.shl
                    local.tee 14
                    i32.add
                    i32.load
                    local.get 13
                    local.get 14
                    i32.add
                    i32.load
                    i32.ne
                    br_if 1 (;@7;)
                    local.get 7
                    local.get 2
                    i32.const 1
                    i32.add
                    local.tee 2
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  br 2 (;@5;)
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
                local.get 5
                i32.const 1
                i32.add
                local.tee 5
                local.get 4
                i32.ne
                br_if 0 (;@6;)
              end
              br 1 (;@4;)
            end
            local.get 8
            local.get 8
            i32.load
            i32.const 1
            i32.sub
            i32.store
            local.get 10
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
            local.tee 2
            i32.const 3
            i32.shl
            i32.add
            local.set 5
            loop  ;; label = @5
              block  ;; label = @6
                local.get 5
                i32.load
                local.tee 11
                if  ;; label = @7
                  local.get 1
                  local.set 7
                  local.get 4
                  i32.const 1
                  i32.sub
                  local.set 12
                  local.get 2
                  local.set 1
                  loop  ;; label = @8
                    local.get 7
                    local.get 11
                    local.get 12
                    i32.and
                    local.tee 2
                    i32.gt_s
                    local.get 1
                    local.get 2
                    i32.le_s
                    local.tee 13
                    i32.and
                    i32.eqz
                    if  ;; label = @9
                      local.get 1
                      local.get 7
                      i32.le_s
                      br_if 3 (;@6;)
                      local.get 2
                      local.get 7
                      i32.lt_s
                      local.get 13
                      i32.or
                      i32.eqz
                      br_if 3 (;@6;)
                    end
                    local.get 10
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
                    local.tee 1
                    i32.const 3
                    i32.shl
                    i32.add
                    local.tee 5
                    i32.load
                    local.tee 11
                    br_if 0 (;@8;)
                  end
                end
                local.get 6
                i32.load
                if  ;; label = @7
                  local.get 6
                  i32.const 0
                  i32.store
                end
                local.get 4
                i32.const 5
                i32.ge_s
                if  ;; label = @7
                  local.get 8
                  i32.load
                  i32.const 2
                  i32.shl
                  local.get 4
                  i32.gt_s
                  br_if 3 (;@4;)
                  local.get 8
                  local.get 4
                  i32.const 1
                  i32.shr_u
                  call $fn_6058
                end
                br 3 (;@3;)
              end
              local.get 1
              local.get 7
              i32.ne
              if  ;; label = @6
                block  ;; label = @7
                  local.get 6
                  i32.load
                  if  ;; label = @8
                    local.get 6
                    local.get 5
                    i32.load offset=4
                    i32.store offset=4
                    local.get 8
                    i32.load offset=8
                    local.set 10
                    br 1 (;@7;)
                  end
                  local.get 6
                  local.get 5
                  i32.load offset=4
                  i32.store offset=4
                end
                local.get 6
                local.get 11
                i32.store
                local.get 8
                i32.load offset=4
                local.set 4
              end
              local.get 10
              local.get 1
              i32.const 3
              i32.shl
              i32.add
              local.set 6
              local.get 10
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
              local.tee 2
              i32.const 3
              i32.shl
              i32.add
              local.set 5
              br 0 (;@5;)
            end
            unreachable
          end
        end
        local.get 9
        i32.load offset=160
        local.set 1
        block  ;; label = @3
          local.get 9
          i32.load offset=156
          local.tee 2
          if  ;; label = @4
            local.get 2
            local.get 1
            i32.store offset=160
            br 1 (;@3;)
          end
          local.get 0
          local.get 1
          i32.store offset=16
        end
        block  ;; label = @3
          local.get 1
          if  ;; label = @4
            local.get 1
            local.get 2
            i32.store offset=156
            br 1 (;@3;)
          end
          local.get 0
          local.get 2
          i32.store offset=20
        end
        local.get 9
        i32.const 0
        i32.store offset=160
        local.get 9
        i32.load offset=152
        local.set 1
        local.get 9
        i64.const 0
        i64.store offset=152 align=4
        local.get 1
        if  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            local.get 2
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 1
          call $free
        end
        local.get 9
        i32.load8_u offset=144
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 9
          i32.load offset=136
          call $free_if_nonzero_208
        end
        local.get 9
        call $free
        local.get 0
        i32.load offset=4
        local.get 0
        i32.load
        i32.gt_s
        br_if 0 (;@2;)
      end
    end
    local.get 3
    i32.const 152
    i32.add)
  ;; Function 6060
  (func $fn_6060 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 5
    i32.const 0
    i32.store
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.const 16
          i32.add
          local.get 3
          call $fn_3686
          local.tee 8
          if  ;; label = @4
            block  ;; label = @5
              local.get 8
              i32.load
              local.tee 7
              local.get 1
              i32.load offset=28
              local.tee 11
              i32.eq
              br_if 0 (;@5;)
              local.get 7
              i32.load offset=160
              local.tee 9
              local.set 8
              local.get 7
              i32.load offset=156
              local.tee 10
              if  ;; label = @6
                local.get 10
                local.get 9
                i32.store offset=160
                local.get 11
                local.set 8
              end
              block  ;; label = @6
                local.get 9
                if  ;; label = @7
                  local.get 9
                  local.get 10
                  i32.store offset=156
                  br 1 (;@6;)
                end
                local.get 1
                local.get 10
                i32.store offset=32
              end
              local.get 7
              local.get 8
              i32.store offset=160
              local.get 7
              i32.const 0
              i32.store offset=156
              local.get 8
              if  ;; label = @6
                local.get 8
                local.get 7
                i32.store offset=156
              end
              local.get 1
              local.get 7
              i32.store offset=28
              local.get 1
              i32.load offset=32
              br_if 0 (;@5;)
              local.get 1
              local.get 7
              i32.store offset=32
            end
            local.get 7
            i32.load offset=152
            local.tee 8
            i32.load
            local.tee 1
            br_if 1 (;@3;)
            local.get 6
            i32.const 12
            i32.add
            local.get 2
            local.get 3
            local.get 4
            local.get 8
            i32.const 4
            i32.add
            call $fn_6066
            local.get 7
            i32.load offset=152
            local.set 2
            local.get 6
            i32.load offset=12
            local.set 3
            local.get 6
            i32.const 0
            i32.store offset=12
            local.get 2
            i32.load
            local.set 1
            local.get 2
            local.get 3
            i32.store
            block  ;; label = @5
              local.get 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 1
              local.get 1
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            block  ;; label = @5
              local.get 6
              i32.load offset=12
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 1
              local.get 1
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 7
            i32.load offset=152
            i32.load
            local.tee 1
            if  ;; label = @5
              local.get 5
              i32.const 2
              i32.store
              br 2 (;@3;)
            end
            local.get 0
            i32.const 0
            i32.store
            br 3 (;@1;)
          end
          local.get 6
          i32.const 8
          i32.add
          local.get 2
          local.get 3
          local.get 4
          i32.const 0
          call $fn_6066
          local.get 6
          i32.load offset=8
          local.tee 4
          if  ;; label = @4
            i32.const 12
            call $allocate_or_abort_207
            local.set 2
            local.get 6
            i32.const 0
            i32.store offset=8
            local.get 2
            i64.const 0
            i64.store offset=4 align=4
            local.get 2
            local.get 4
            i32.store
            local.get 6
            local.get 2
            i32.store offset=4
            local.get 1
            i32.const 12
            i32.add
            local.get 3
            local.get 6
            i32.const 4
            i32.add
            call $fn_6059
            local.get 6
            i32.load offset=4
            local.set 1
            local.get 6
            i32.const 0
            i32.store offset=4
            local.get 1
            if  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.load
                local.tee 2
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 2
                local.get 2
                i32.load
                i32.load offset=8
                call_indirect (type 0)
              end
              local.get 1
              call $free
            end
            local.get 5
            i32.const 1
            i32.store
            block  ;; label = @5
              local.get 6
              i32.load offset=8
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 1
              local.get 1
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            i32.load
            i32.load
            local.tee 1
            br_if 1 (;@3;)
            i32.const 0
            local.set 1
            br 2 (;@2;)
          end
          local.get 0
          i32.const 0
          i32.store
          br 2 (;@1;)
        end
        local.get 1
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 0
      local.get 1
      i32.store
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 6061
  (func $fn_6061 (type 0) (param i32)
    local.get 0
    i32.const 12
    i32.add
    call $fn_6062)
  ;; Function 6062
  (func $fn_6062 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    i32.load offset=12
    local.set 3
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 3
    if  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.const 4
        i32.sub
        local.tee 6
        i32.load
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        local.set 1
        local.get 2
        i32.const 1
        i32.sub
        i32.const 536870911
        i32.and
        local.tee 2
        i32.const 3
        i32.ge_u
        if  ;; label = @3
          local.get 1
          i32.const 32
          i32.sub
          local.set 7
          local.get 1
          i32.const 24
          i32.sub
          local.set 8
          local.get 1
          i32.const 16
          i32.sub
          local.set 9
          local.get 1
          i32.const 8
          i32.sub
          local.set 10
          local.get 1
          local.get 2
          i32.const 1
          i32.add
          local.tee 11
          i32.const 1073741820
          i32.and
          local.tee 5
          i32.const 3
          i32.shl
          i32.sub
          local.set 1
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 7
            local.get 2
            i32.const 3
            i32.shl
            local.tee 4
            i32.sub
            local.tee 12
            local.get 8
            local.get 4
            i32.sub
            local.tee 13
            local.get 9
            local.get 4
            i32.sub
            local.tee 14
            local.get 10
            local.get 4
            i32.sub
            local.tee 4
            v128.load32_zero
            v128.load32_lane 1
            v128.load32_lane 2
            v128.load32_lane 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            i32x4.ne
            local.tee 15
            i32x4.extract_lane 0
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 4
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 1
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 14
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 2
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 13
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 3
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 12
              i32.const 0
              i32.store
            end
            local.get 2
            i32.const 4
            i32.add
            local.tee 2
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 5
          local.get 11
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 1
          i32.const 8
          i32.sub
          local.tee 1
          i32.load
          if  ;; label = @4
            local.get 1
            i32.const 0
            i32.store
          end
          local.get 1
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 6
      call $free
    end
    local.get 0
    i32.load offset=16
    local.tee 1
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        i32.load offset=160
        local.set 3
        block  ;; label = @3
          local.get 1
          i32.load offset=156
          local.tee 2
          if  ;; label = @4
            local.get 2
            local.get 3
            i32.store offset=160
            br 1 (;@3;)
          end
          local.get 0
          local.get 3
          i32.store offset=16
        end
        block  ;; label = @3
          local.get 3
          if  ;; label = @4
            local.get 3
            local.get 2
            i32.store offset=156
            br 1 (;@3;)
          end
          local.get 0
          local.get 2
          i32.store offset=20
        end
        local.get 1
        i32.const 0
        i32.store offset=160
        local.get 1
        i32.load offset=152
        local.set 3
        local.get 1
        i64.const 0
        i64.store offset=152 align=4
        local.get 3
        if  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.load
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            local.get 2
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 3
          call $free
        end
        local.get 1
        i32.load8_u offset=144
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 1
          i32.load offset=136
          call $free_if_nonzero_208
        end
        local.get 1
        call $free
        local.get 0
        i32.load offset=16
        local.tee 1
        br_if 0 (;@2;)
      end
    end)
  ;; Function 6063
  ;; Public source: SkLRUCache<GrProgramDesc, std::__2::unique_ptr<GrGLGpu::ProgramCache::Entry, std::__2::default_delete<GrGLGpu::ProgramCache::Entry>>, GrGLGpu::ProgramCache::DescHash, SkNoOpPurge>::~SkLRUCache() | src/gpu/ganesh/gl/GrGLGpuProgramCache.cpp | match: close
  (func $fn_6063 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.load offset=16
    local.tee 1
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        i32.load offset=160
        local.set 2
        block  ;; label = @3
          local.get 1
          i32.load offset=156
          local.tee 3
          if  ;; label = @4
            local.get 3
            local.get 2
            i32.store offset=160
            br 1 (;@3;)
          end
          local.get 0
          local.get 2
          i32.store offset=16
        end
        block  ;; label = @3
          local.get 2
          if  ;; label = @4
            local.get 2
            local.get 3
            i32.store offset=156
            br 1 (;@3;)
          end
          local.get 0
          local.get 3
          i32.store offset=20
        end
        local.get 1
        i32.const 0
        i32.store offset=160
        local.get 1
        i32.load offset=152
        local.set 2
        local.get 1
        i64.const 0
        i64.store offset=152 align=4
        local.get 2
        if  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.load
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 3
            local.get 3
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 2
          call $free
        end
        local.get 1
        i32.load8_u offset=144
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 1
          i32.load offset=136
          call $free_if_nonzero_208
        end
        local.get 1
        call $free
        local.get 0
        i32.load offset=16
        local.tee 1
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load offset=12
    local.set 2
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 2
    if  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 4
        i32.sub
        local.tee 5
        i32.load
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.get 0
        i32.const 3
        i32.shl
        i32.add
        local.set 1
        local.get 0
        i32.const 1
        i32.sub
        i32.const 536870911
        i32.and
        local.tee 0
        i32.const 3
        i32.ge_u
        if  ;; label = @3
          local.get 1
          i32.const 32
          i32.sub
          local.set 6
          local.get 1
          i32.const 24
          i32.sub
          local.set 7
          local.get 1
          i32.const 16
          i32.sub
          local.set 8
          local.get 1
          i32.const 8
          i32.sub
          local.set 9
          local.get 1
          local.get 0
          i32.const 1
          i32.add
          local.tee 10
          i32.const 1073741820
          i32.and
          local.tee 4
          i32.const 3
          i32.shl
          i32.sub
          local.set 1
          i32.const 0
          local.set 0
          loop  ;; label = @4
            local.get 6
            local.get 0
            i32.const 3
            i32.shl
            local.tee 3
            i32.sub
            local.tee 11
            local.get 7
            local.get 3
            i32.sub
            local.tee 12
            local.get 8
            local.get 3
            i32.sub
            local.tee 13
            local.get 9
            local.get 3
            i32.sub
            local.tee 3
            v128.load32_zero
            v128.load32_lane 1
            v128.load32_lane 2
            v128.load32_lane 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            i32x4.ne
            local.tee 14
            i32x4.extract_lane 0
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 3
              i32.const 0
              i32.store
            end
            local.get 14
            i32x4.extract_lane 1
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 13
              i32.const 0
              i32.store
            end
            local.get 14
            i32x4.extract_lane 2
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 12
              i32.const 0
              i32.store
            end
            local.get 14
            i32x4.extract_lane 3
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 11
              i32.const 0
              i32.store
            end
            local.get 0
            i32.const 4
            i32.add
            local.tee 0
            local.get 4
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 4
          local.get 10
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 1
          i32.const 8
          i32.sub
          local.tee 1
          i32.load
          if  ;; label = @4
            local.get 1
            i32.const 0
            i32.store
          end
          local.get 1
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 5
      call $free
    end)
  ;; Function 6064
  ;; Initial table slot: 8834, 8835
  (func $fn_6064 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 1104
    i32.add)
  ;; Function 6065
  (func $fn_6065 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i64.const 0
    i64.store offset=24
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=8 align=8
    local.get 4
    i32.const 0
    i32.store offset=4
    block  ;; label = @1
      block (result i32)  ;; label = @2
        i32.const 0
        local.get 0
        i32.load
        i32.load
        i32.load offset=8
        i32.load offset=12
        local.get 2
        local.get 1
        local.get 0
        i32.load offset=4
        local.get 4
        i32.const 8
        i32.add
        local.tee 1
        local.get 4
        i32.const 4
        i32.add
        local.get 0
        i32.load offset=8
        i32.load
        call $fn_1584
        i32.eqz
        br_if 0 (;@2;)
        drop
        local.get 0
        i32.load
        i32.load
        local.tee 2
        i32.load offset=72
        local.set 5
        local.get 2
        i32.load offset=76
        drop
        i32.const 0
        local.get 5
        local.get 0
        i32.load offset=12
        i32.load
        local.get 3
        local.get 1
        i32.const 0
        local.get 0
        i32.load offset=8
        i32.load
        call $fn_1585
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        drop
        local.get 0
        i32.load offset=16
        local.tee 0
        call $fn_238
        local.get 0
        i32.load offset=12
        local.tee 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=4
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.const 4
        i32.sub
        local.get 1
        i32.store
        i32.const 1
      end
      local.get 4
      i32.load offset=20
      local.tee 0
      if  ;; label = @2
        local.get 4
        local.get 0
        i32.store offset=24
        local.get 4
        i32.load offset=28
        drop
        local.get 0
        call $free
      end
      local.get 4
      i32.load8_s offset=19
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 4
        i32.load offset=16
        drop
        local.get 4
        i32.load offset=8
        call $free
      end
      local.get 4
      i32.const 32
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 6066
  (func $fn_6066 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 v128 f32 f32)
    global.get 0
    i32.const 1328
    i32.sub
    local.tee 32
    global.set 0
    call $fn_6009
    local.tee 38
    if  ;; label = @1
      i32.const 1853172
      i32.load
      local.set 9
      local.get 38
      if  ;; label = @2
        i32.const 1853172
        i32.const 1871736
        local.get 38
        local.get 38
        i32.const -1
        i32.eq
        select
        i32.store
      end
      i32.const -1
      local.get 9
      local.get 9
      i32.const 1871736
      i32.eq
      select
      local.set 42
    end
    local.get 1
    i32.load offset=60
    local.set 7
    local.get 32
    i32.const 16
    i32.add
    local.tee 5
    i32.const 1836840
    i32.store
    local.get 5
    i32.const 8
    i32.add
    local.get 5
    call $fn_3896
    i32.const 1835784
    i32.store
    local.get 5
    i32.const 344
    i32.add
    local.get 5
    call $fn_3896
    local.get 5
    i32.const 1835808
    i32.store offset=320
    local.get 5
    i32.const 0
    i32.store offset=324
    i32.const 1835884
    i32.store
    local.get 5
    i32.const 0
    i32.store offset=332
    local.get 5
    i32.const 1835848
    i32.store offset=328
    local.get 5
    i32.const 0
    i32.store8 offset=336
    local.get 5
    i32.const -1
    i32.store offset=672
    local.get 5
    i64.const -1
    i64.store offset=664
    local.get 5
    local.get 3
    i32.store offset=660
    local.get 5
    local.get 2
    i32.store offset=656
    local.get 5
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=676 align=4
    local.get 5
    i64.const -4294967296
    i64.store offset=692 align=4
    local.get 5
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=704 align=8
    local.get 5
    i64.const 0
    i64.store offset=732 align=4
    local.get 5
    i32.const 0
    i32.store8 offset=728
    local.get 5
    i64.const 4575657221408423936
    i64.store offset=720
    local.get 5
    i32.const 1853300
    i32.store offset=740
    local.get 5
    i32.const 1853300
    i32.store offset=744
    local.get 5
    i32.const 1853300
    i32.store offset=748
    local.get 5
    i64.const 4294967296
    i64.store offset=760
    local.get 5
    i64.const 4294967295
    i64.store offset=752
    local.get 5
    local.get 7
    i32.store offset=768
    local.get 5
    i32.const 1850656
    i32.store offset=776
    local.get 5
    i32.const 1850620
    i32.store
    local.get 5
    i32.const 784
    i32.add
    i32.const 0
    i32.const 120
    i32.const 12
    call $fn_825
    drop
    local.get 5
    i32.const 840
    i32.add
    i32.const 0
    i32.const 216
    i32.const 24
    call $fn_825
    drop
    local.get 5
    i32.const 904
    i32.add
    i32.const 0
    i32.const 216
    i32.const 24
    call $fn_825
    drop
    local.get 5
    i32.const 968
    i32.add
    i32.const 0
    i32.const 216
    i32.const 24
    call $fn_825
    drop
    local.get 5
    i32.const 1032
    i32.add
    i32.const 0
    i32.const 216
    i32.const 24
    call $fn_825
    drop
    local.get 5
    i32.const 0
    i32.store offset=1100
    local.get 5
    i32.const 1850676
    i32.store offset=776
    local.get 5
    i32.const 1850552
    i32.store offset=1104
    local.get 5
    local.get 5
    i32.store offset=1096
    local.get 5
    local.get 5
    i32.store offset=1108
    local.get 5
    i32.const 1112
    i32.add
    i32.const 0
    i32.const 344
    i32.const 40
    call $fn_825
    drop
    local.get 5
    i32.const 1192
    i32.add
    i32.const 0
    i32.const 344
    i32.const 40
    call $fn_825
    drop
    local.get 5
    i64.const 0
    i64.store offset=1288
    local.get 5
    i32.const 1
    i32.store offset=1280
    local.get 5
    i64.const 0
    i64.store offset=1272
    local.get 5
    i32.const 1296
    i32.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=8
    block  ;; label = @1
      local.get 4
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=80
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 32
      i32.const 12
      i32.add
      local.get 2
      i32.load offset=136
      local.get 2
      i32.load offset=140
      i32.const 2
      i32.shl
      i32.const 14
      i32.const 0
      call $fn_687
      local.get 32
      i32.const 8
      i32.add
      local.get 1
      local.get 32
      i32.load offset=12
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 4)
      local.get 32
      i32.load offset=8
      local.set 1
      local.get 32
      i32.const 0
      i32.store offset=8
      local.get 5
      i32.load offset=1308
      local.set 2
      local.get 5
      local.get 1
      i32.store offset=1308
      block  ;; label = @2
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 2
          i32.load offset=4
          local.tee 1
          if  ;; label = @4
            local.get 2
            i32.load offset=12
            local.get 2
            i32.load offset=8
            local.get 1
            call_indirect (type 2)
          end
          local.get 2
          call $free
        end
        local.get 32
        i32.load offset=8
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=4
        local.tee 1
        if  ;; label = @3
          local.get 2
          i32.load offset=12
          local.get 2
          i32.load offset=8
          local.get 1
          call_indirect (type 2)
        end
        local.get 2
        call $free
      end
      local.get 32
      i32.load offset=12
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=4
      local.tee 1
      if  ;; label = @2
        local.get 2
        i32.load offset=12
        local.get 2
        i32.load offset=8
        local.get 1
        call_indirect (type 2)
      end
      local.get 2
      call $free
    end
    global.get 0
    i32.const 16
    i32.sub
    local.tee 29
    global.set 0
    block  ;; label = @1
      block (result i32)  ;; label = @2
        local.get 29
        i32.const 12
        i32.add
        local.tee 34
        i32.const 1853300
        i32.store
        local.get 29
        i32.const 8
        i32.add
        local.tee 35
        i32.const 1853300
        i32.store
        global.get 0
        i32.const 144
        i32.sub
        local.tee 14
        global.set 0
        local.get 5
        i32.load offset=660
        i32.load offset=132
        local.set 23
        local.get 5
        local.get 5
        i32.load offset=752
        i32.const 1
        i32.add
        i32.store offset=752
        local.get 5
        i32.const 320
        i32.add
        local.tee 8
        local.get 5
        i32.load offset=320
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 1
        i32.const 84
        i32.add
        i32.const 1
        call $fn_408
        i32.const 1853300
        i32.store
        local.get 1
        local.get 1
        i32.load offset=300
        i32.const 1
        i32.add
        i32.store offset=300
        local.get 34
        i32.load
        i32.load
        i32.eqz
        if  ;; label = @3
          local.get 14
          i32.const 32
          i32.add
          local.tee 3
          local.get 5
          i32.const 0
          i32.const 39183
          i32.const 1
          call $fn_995
          local.get 34
          i32.load
          local.tee 2
          local.get 3
          i32.load
          local.tee 1
          i32.ne
          if  ;; label = @4
            local.get 34
            local.get 1
            i32.store
            local.get 3
            local.get 2
            i32.store
          end
          local.get 3
          call $fn_209
          drop
        end
        local.get 35
        i32.load
        i32.load
        i32.eqz
        if  ;; label = @3
          local.get 14
          i32.const 32
          i32.add
          local.tee 3
          local.get 5
          i32.const 0
          i32.const 61972
          i32.const 1
          call $fn_995
          local.get 35
          i32.load
          local.tee 2
          local.get 3
          i32.load
          local.tee 1
          i32.ne
          if  ;; label = @4
            local.get 35
            local.get 1
            i32.store
            local.get 3
            local.get 2
            i32.store
          end
          local.get 3
          call $fn_209
          drop
        end
        local.get 5
        local.get 5
        local.get 5
        i32.load
        i32.load offset=12
        call_indirect (type 1)
        local.tee 1
        i32.const 0
        i32.const 1
        i32.const 16
        i32.const 316572
        i32.const 0
        i32.const 0
        i32.const 0
        local.get 1
        i32.load
        i32.load offset=52
        call_indirect (type 15)
        i32.store offset=664
        local.get 23
        local.get 5
        local.get 5
        i32.load
        i32.load offset=8
        call_indirect (type 1)
        i32.load offset=12
        local.get 23
        i32.load
        i32.load offset=16
        call_indirect (type 3)
        local.set 1
        local.get 5
        i32.load offset=676
        local.set 2
        local.get 5
        local.get 1
        i32.store offset=676
        local.get 2
        if  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 23
        i32.load offset=40
        local.set 1
        local.get 14
        i32.const 0
        i32.store offset=140
        local.get 14
        i32.const 0
        i32.store offset=116
        block  ;; label = @3
          block (result i32)  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.eqz
              br_if 0 (;@5;)
              i32.const 0
              call $free_if_nonzero_208
              block  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  i32.const 6
                  i32.ge_s
                  if  ;; label = @8
                    local.get 1
                    i32.const 4
                    call $fn_277
                    local.set 2
                    local.get 14
                    local.get 1
                    i32.store offset=140
                    local.get 14
                    local.get 2
                    i32.store offset=116
                    br 1 (;@7;)
                  end
                  local.get 14
                  local.get 1
                  i32.store offset=140
                  local.get 14
                  local.get 14
                  i32.const 120
                  i32.add
                  local.tee 2
                  i32.const 0
                  local.get 1
                  i32.const 0
                  i32.gt_s
                  select
                  i32.store offset=116
                  local.get 1
                  i32.const 0
                  i32.le_s
                  br_if 1 (;@6;)
                end
                local.get 2
                i32.const -1
                i32.xor
                local.get 1
                i32.const 2
                i32.shl
                local.get 2
                i32.add
                local.tee 3
                local.get 2
                i32.const 4
                i32.add
                local.tee 1
                local.get 1
                local.get 3
                i32.lt_u
                select
                i32.add
                i32.const -4
                i32.and
                i32.const 4
                i32.add
                local.tee 1
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                i32.const 255
                local.get 1
                memory.fill
              end
              local.get 23
              i32.load offset=40
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              i32.const 0
              local.set 1
              loop  ;; label = @6
                local.get 14
                i32.const 80
                i32.add
                local.tee 6
                i32.const 1853300
                i32.store
                local.get 14
                local.get 1
                i32.store offset=16
                local.get 6
                i32.const 67073
                local.get 14
                i32.const 16
                i32.add
                call $fn_586
                local.get 14
                local.get 23
                local.get 1
                local.get 23
                i32.load
                i32.load offset=20
                call_indirect (type 3)
                local.tee 11
                v128.load align=8
                v128.store offset=32 align=8
                local.get 6
                i32.load
                local.set 9
                local.get 5
                local.get 5
                i32.load offset=704
                i32.const 1
                i32.add
                i32.store offset=704
                local.get 5
                local.get 5
                i32.load
                i32.load offset=12
                call_indirect (type 1)
                local.set 7
                local.get 5
                local.get 5
                i32.load
                i32.load offset=8
                call_indirect (type 1)
                i32.load offset=12
                local.set 3
                local.get 7
                i32.load
                i32.load offset=44
                local.set 2
                local.get 14
                local.get 14
                v128.load offset=32 align=8
                v128.store align=8
                local.get 7
                local.get 11
                i32.const 16
                i32.add
                local.get 14
                local.get 11
                i32.const 120
                i32.add
                local.get 9
                i32.const 8
                i32.add
                local.get 3
                local.get 2
                call_indirect (type 12)
                local.set 2
                local.get 1
                local.get 14
                i32.load offset=140
                i32.ge_s
                br_if 3 (;@3;)
                local.get 14
                i32.load offset=116
                local.get 1
                i32.const 2
                i32.shl
                i32.add
                local.get 2
                i32.store
                local.get 1
                local.get 14
                i32.load offset=140
                i32.ge_s
                br_if 3 (;@3;)
                local.get 6
                call $fn_209
                drop
                local.get 2
                i32.const -1
                i32.ne
                if  ;; label = @7
                  local.get 1
                  i32.const 1
                  i32.add
                  local.tee 1
                  local.get 23
                  i32.load offset=40
                  i32.ge_s
                  br_if 2 (;@5;)
                  br 1 (;@6;)
                end
              end
              i32.const 0
              br 1 (;@4;)
            end
            local.get 5
            local.get 5
            i32.load
            i32.load offset=20
            call_indirect (type 1)
            local.set 7
            local.get 5
            local.get 5
            i32.load
            i32.load offset=12
            call_indirect (type 1)
            local.set 9
            local.get 5
            local.get 5
            i32.load
            i32.load offset=8
            call_indirect (type 1)
            i32.load offset=12
            local.set 3
            local.get 34
            i32.load
            local.set 2
            local.get 35
            i32.load
            local.set 1
            local.get 14
            local.get 14
            i32.load offset=116
            i32.store offset=112
            local.get 14
            local.get 23
            i32.store offset=100
            local.get 14
            local.get 3
            i32.store offset=96
            local.get 14
            local.get 9
            i32.store offset=92
            local.get 14
            local.get 7
            i32.store offset=88
            local.get 14
            local.get 8
            i32.store offset=84
            local.get 14
            local.get 5
            i32.const 8
            i32.add
            i32.store offset=80
            local.get 14
            local.get 1
            i32.const 8
            i32.add
            i32.store offset=108
            local.get 14
            local.get 2
            i32.const 8
            i32.add
            i32.store offset=104
            local.get 14
            i32.const 32
            i32.add
            local.set 13
            local.get 5
            i32.load offset=676
            local.set 6
            local.get 5
            i32.load offset=660
            i32.load offset=124
            local.set 7
            global.get 0
            i32.const 80
            i32.sub
            local.tee 15
            global.set 0
            local.get 15
            i64.const 0
            i64.store offset=32 align=4
            local.get 15
            i32.const 0
            i32.store8 offset=28
            local.get 15
            i32.const 40
            i32.add
            local.tee 19
            i32.const 1853300
            i32.store
            local.get 15
            i32.const 44
            i32.add
            local.tee 11
            i32.const 1853300
            i32.store
            local.get 15
            i32.const 48
            i32.add
            local.tee 8
            i32.const 1853300
            i32.store
            local.get 15
            i64.const 0
            i64.store offset=56 align=4
            local.get 15
            i32.const 0
            i32.store8 offset=52
            local.get 15
            i32.const -64
            i32.sub
            local.tee 18
            i32.const 1853300
            i32.store
            local.get 15
            i32.const 68
            i32.add
            local.tee 21
            i32.const 1853300
            i32.store
            local.get 15
            i32.const 72
            i32.add
            local.tee 23
            i32.const 1853300
            i32.store
            local.get 15
            i32.const 0
            i32.store offset=76
            local.get 6
            local.get 14
            i32.const 80
            i32.add
            local.get 15
            i32.const 28
            i32.add
            local.tee 9
            local.get 6
            i32.load
            i32.load offset=12
            call_indirect (type 4)
            local.get 14
            i32.load offset=80
            local.set 3
            local.get 14
            i32.load offset=88
            local.set 2
            local.get 15
            i32.load offset=76
            local.set 1
            global.get 0
            i32.const 96
            i32.sub
            local.tee 17
            global.set 0
            local.get 17
            local.get 2
            i32.store offset=88
            local.get 17
            local.get 3
            i32.store offset=92
            local.get 17
            local.get 1
            i32.store offset=84
            local.get 17
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=48 align=8
            local.get 17
            local.get 15
            i32.const 52
            i32.add
            local.tee 3
            i32.store offset=68
            local.get 17
            local.get 17
            i32.const 92
            i32.add
            i32.store offset=76
            local.get 17
            local.get 17
            i32.const 88
            i32.add
            local.tee 2
            i32.store offset=72
            local.get 17
            local.get 17
            i32.const 84
            i32.add
            local.tee 1
            i32.store offset=64
            local.get 17
            local.get 15
            i32.load8_u offset=28
            i32.const 0
            i32.ne
            i32.store8 offset=47
            local.get 15
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=8 align=4
            local.get 15
            i32.const 1065353216
            i32.store offset=24
            local.get 17
            local.get 3
            i32.store offset=40
            local.get 17
            local.get 6
            i32.store offset=32
            local.get 17
            local.get 15
            i32.const 8
            i32.add
            i32.store offset=20
            local.get 17
            local.get 9
            i32.store offset=16
            local.get 17
            i32.const 0
            i32.store offset=8
            local.get 17
            local.get 2
            i32.store offset=36
            local.get 17
            local.get 17
            i32.const 48
            i32.add
            i32.store offset=28
            local.get 17
            local.get 17
            i32.const 47
            i32.add
            i32.store offset=24
            local.get 17
            local.get 1
            i32.store offset=12
            block  ;; label = @5
              local.get 15
              i32.load8_u offset=52
              local.tee 1
              i32.const 41
              i32.lt_u
              if  ;; label = @6
                local.get 7
                i32.load offset=92
                i32.const 0
                i32.gt_s
                if  ;; label = @7
                  i64.const 9131034760
                  local.get 1
                  i64.extend_i32_u
                  i64.shr_u
                  i32.wrap_i64
                  i32.const 1
                  i32.and
                  local.set 3
                  i32.const 0
                  local.set 1
                  loop  ;; label = @8
                    local.get 17
                    i32.const 8
                    i32.add
                    local.tee 2
                    local.get 2
                    local.get 7
                    i32.load offset=72
                    local.get 1
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    local.get 3
                    i32.const 0
                    i32.const -1
                    i32.const 1
                    call $fn_3914
                    local.get 1
                    i32.const 1
                    i32.add
                    local.tee 1
                    local.get 7
                    i32.load offset=92
                    i32.lt_s
                    br_if 0 (;@8;)
                  end
                end
                local.get 17
                i32.const 96
                i32.add
                global.set 0
                br 1 (;@5;)
              end
              unreachable
            end
            block  ;; label = @5
              block  ;; label = @6
                local.get 14
                i32.load offset=80
                local.tee 2
                i32.load offset=300
                local.tee 1
                i32.const 0
                i32.lt_s
                br_if 0 (;@6;)
                local.get 1
                local.get 2
                i32.load offset=88
                i32.ge_s
                br_if 0 (;@6;)
                local.get 2
                i32.load offset=84
                local.get 1
                i32.const 2
                i32.shl
                i32.add
                local.set 9
                local.get 19
                i32.load
                i32.const 8
                i32.add
                local.set 3
                local.get 15
                i32.load8_s offset=28
                local.set 1
                global.get 0
                i32.const -64
                i32.add
                local.tee 7
                global.set 0
                block  ;; label = @7
                  local.get 2
                  i32.load offset=4
                  i32.load offset=660
                  i32.load offset=124
                  i32.load8_u offset=64
                  i32.const 8
                  i32.and
                  if  ;; label = @8
                    block  ;; label = @9
                      local.get 1
                      i32.const 15
                      i32.eq
                      if  ;; label = @10
                        local.get 7
                        local.get 3
                        i32.store offset=36
                        local.get 7
                        local.get 3
                        i32.store offset=32
                        local.get 9
                        i32.const 80959
                        local.get 7
                        i32.const 32
                        i32.add
                        call $fn_291
                        br 1 (;@9;)
                      end
                      local.get 7
                      local.get 3
                      i32.store offset=48
                      local.get 9
                      i32.const 83872
                      local.get 7
                      i32.const 48
                      i32.add
                      call $fn_291
                    end
                    local.get 9
                    i32.const 11329
                    i32.const 0
                    call $fn_291
                    br 1 (;@7;)
                  end
                  local.get 1
                  i32.const 15
                  i32.eq
                  if  ;; label = @8
                    local.get 7
                    local.get 3
                    i32.store
                    local.get 9
                    i32.const 80738
                    local.get 7
                    call $fn_291
                    br 1 (;@7;)
                  end
                  local.get 7
                  local.get 3
                  i32.store offset=16
                  local.get 9
                  i32.const 89909
                  local.get 7
                  i32.const 16
                  i32.add
                  call $fn_291
                end
                local.get 7
                i32.const -64
                i32.sub
                global.set 0
                local.get 15
                i32.load8_u offset=28
                i32.const 14
                i32.eq
                if  ;; label = @7
                  local.get 14
                  i32.load offset=88
                  local.tee 3
                  i32.load offset=320
                  local.tee 1
                  local.get 1
                  i32.load
                  i32.load offset=8
                  call_indirect (type 1)
                  i32.load offset=12
                  local.tee 1
                  i32.load8_u offset=18
                  i32.const 1
                  i32.eq
                  if  ;; label = @8
                    local.get 1
                    i32.load offset=88
                    local.tee 2
                    if  ;; label = @9
                      local.get 3
                      i32.load offset=320
                      i32.const 8
                      i32.add
                      i32.const 16
                      local.get 2
                      call $fn_1423
                      local.get 3
                      i32.load offset=320
                      local.tee 1
                      i32.const 320
                      i32.add
                      local.get 1
                      i32.load offset=320
                      i32.const 12
                      i32.sub
                      i32.load
                      i32.add
                      i32.const 16
                      local.get 2
                      call $fn_1423
                    end
                    local.get 3
                    i32.const 58495
                    i32.store offset=324
                  end
                end
                global.get 0
                i32.const 16
                i32.sub
                local.tee 17
                global.set 0
                local.get 13
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store align=4
                local.get 13
                local.get 15
                i32.load offset=24
                i32.store offset=16
                i32.const 2
                local.set 2
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 15
                    i32.load offset=12
                    local.tee 1
                    i32.const 1
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 1
                    local.get 1
                    i32.const 1
                    i32.sub
                    i32.and
                    if  ;; label = @9
                      local.get 1
                      call $via_typeface_provider_register_font_795
                      local.set 1
                      local.get 13
                      i32.load offset=4
                      local.set 20
                    end
                    local.get 1
                    local.get 20
                    i32.gt_u
                    if  ;; label = @9
                      local.get 1
                      local.set 2
                      br 1 (;@8;)
                    end
                    local.get 1
                    local.get 20
                    i32.ge_u
                    br_if 1 (;@7;)
                    local.get 13
                    i32.load offset=12
                    f32.convert_i32_u
                    local.get 13
                    f32.load offset=16
                    f32.div
                    f32.ceil
                    i32.trunc_sat_f32_u
                    local.set 2
                    local.get 1
                    block (result i32)  ;; label = @9
                      block  ;; label = @10
                        local.get 20
                        i32.const 3
                        i32.lt_u
                        br_if 0 (;@10;)
                        local.get 20
                        i32.popcnt
                        i32.const 1
                        i32.gt_u
                        br_if 0 (;@10;)
                        local.get 2
                        i32.const 1
                        i32.const 32
                        local.get 2
                        i32.const 1
                        i32.sub
                        i32.clz
                        i32.sub
                        i32.shl
                        local.get 2
                        i32.const 2
                        i32.lt_u
                        select
                        br 1 (;@9;)
                      end
                      local.get 2
                      call $via_typeface_provider_register_font_795
                    end
                    local.tee 2
                    local.get 1
                    local.get 2
                    i32.gt_u
                    select
                    local.tee 2
                    local.get 20
                    i32.ge_u
                    br_if 1 (;@7;)
                  end
                  local.get 13
                  local.get 2
                  call $via_typeface_provider_register_font_1301
                end
                local.get 15
                i32.load offset=16
                local.tee 1
                if  ;; label = @7
                  loop  ;; label = @8
                    i32.const 0
                    local.set 2
                    local.get 1
                    i32.load offset=8
                    local.tee 6
                    i32.const 1540483477
                    i32.mul
                    local.tee 3
                    i32.const 24
                    i32.shr_u
                    local.get 3
                    i32.xor
                    i32.const 1540483477
                    i32.mul
                    i32.const 1866966612
                    i32.xor
                    local.tee 3
                    i32.const 13
                    i32.shr_u
                    local.get 3
                    i32.xor
                    i32.const 1540483477
                    i32.mul
                    local.tee 3
                    i32.const 15
                    i32.shr_u
                    local.get 3
                    i32.xor
                    local.set 3
                    local.get 17
                    block (result i32)  ;; label = @9
                      block  ;; label = @10
                        local.get 13
                        i32.load offset=4
                        local.tee 16
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 13
                        i32.load
                        block (result i32)  ;; label = @11
                          local.get 3
                          local.get 16
                          i32.const 1
                          i32.sub
                          i32.and
                          local.get 16
                          i32.popcnt
                          local.tee 7
                          i32.const 1
                          i32.le_u
                          br_if 0 (;@11;)
                          drop
                          local.get 3
                          local.get 3
                          local.get 16
                          i32.lt_u
                          br_if 0 (;@11;)
                          drop
                          local.get 3
                          local.get 16
                          i32.rem_u
                        end
                        local.tee 2
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.load
                        local.tee 9
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 9
                        i32.load
                        local.tee 20
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 7
                        i32.const 1
                        i32.le_u
                        if  ;; label = @11
                          local.get 16
                          i32.const 1
                          i32.sub
                          local.set 7
                          loop  ;; label = @12
                            block  ;; label = @13
                              local.get 3
                              local.get 20
                              i32.load offset=4
                              local.tee 9
                              i32.ne
                              if  ;; label = @14
                                local.get 7
                                local.get 9
                                i32.and
                                local.get 2
                                i32.ne
                                br_if 4 (;@10;)
                                br 1 (;@13;)
                              end
                              local.get 20
                              i32.load offset=8
                              local.get 6
                              i32.ne
                              br_if 0 (;@13;)
                              i32.const 0
                              br 4 (;@9;)
                            end
                            local.get 20
                            i32.load
                            local.tee 20
                            br_if 0 (;@12;)
                          end
                          br 1 (;@10;)
                        end
                        loop  ;; label = @11
                          block  ;; label = @12
                            local.get 3
                            local.get 20
                            i32.load offset=4
                            local.tee 9
                            i32.ne
                            if  ;; label = @13
                              local.get 9
                              local.get 16
                              i32.ge_u
                              if (result i32)  ;; label = @14
                                local.get 9
                                local.get 16
                                i32.rem_u
                              else
                                local.get 9
                              end
                              local.get 2
                              i32.ne
                              br_if 3 (;@10;)
                              br 1 (;@12;)
                            end
                            local.get 20
                            i32.load offset=8
                            local.get 6
                            i32.ne
                            br_if 0 (;@12;)
                            i32.const 0
                            br 3 (;@9;)
                          end
                          local.get 20
                          i32.load
                          local.tee 20
                          br_if 0 (;@11;)
                        end
                      end
                      i32.const 40
                      call $allocate_or_abort_207
                      local.tee 20
                      local.get 3
                      i32.store offset=4
                      local.get 20
                      i32.const 0
                      i32.store
                      local.get 20
                      local.get 1
                      i32.load offset=8
                      i32.store offset=8
                      local.get 20
                      local.get 1
                      i64.load offset=12 align=4
                      i64.store offset=12 align=4
                      local.get 20
                      local.get 1
                      i32.load offset=20
                      i32.store offset=20
                      block  ;; label = @10
                        local.get 1
                        i32.load offset=24
                        local.tee 9
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 9
                        i32.const 1853300
                        i32.eq
                        br_if 0 (;@10;)
                        local.get 9
                        i32.const 1
                        i32.atomic.rmw.add offset=4
                        drop
                      end
                      local.get 20
                      local.get 9
                      i32.store offset=24
                      block  ;; label = @10
                        local.get 1
                        i32.load offset=28
                        local.tee 9
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 9
                        i32.const 1853300
                        i32.eq
                        br_if 0 (;@10;)
                        local.get 9
                        i32.const 1
                        i32.atomic.rmw.add offset=4
                        drop
                      end
                      local.get 20
                      local.get 9
                      i32.store offset=28
                      block  ;; label = @10
                        local.get 1
                        i32.load offset=32
                        local.tee 9
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 9
                        i32.const 1853300
                        i32.eq
                        br_if 0 (;@10;)
                        local.get 9
                        i32.const 1
                        i32.atomic.rmw.add offset=4
                        drop
                      end
                      local.get 20
                      local.get 9
                      i32.store offset=32
                      local.get 20
                      local.get 1
                      i32.load8_u offset=36
                      i32.store8 offset=36
                      local.get 13
                      f32.load offset=16
                      local.set 45
                      local.get 13
                      i32.load offset=12
                      i32.const 1
                      i32.add
                      f32.convert_i32_u
                      local.set 46
                      block  ;; label = @10
                        local.get 16
                        if  ;; label = @11
                          local.get 45
                          local.get 16
                          f32.convert_i32_u
                          f32.mul
                          local.get 46
                          f32.lt
                          i32.eqz
                          br_if 1 (;@10;)
                        end
                        block  ;; label = @11
                          block (result i32)  ;; label = @12
                            i32.const 2
                            local.get 16
                            local.get 16
                            i32.const 1
                            i32.sub
                            i32.and
                            i32.const 0
                            i32.ne
                            local.get 16
                            i32.const 3
                            i32.lt_u
                            i32.or
                            local.get 16
                            i32.const 1
                            i32.shl
                            i32.or
                            local.tee 9
                            local.get 46
                            local.get 45
                            f32.div
                            f32.ceil
                            i32.trunc_sat_f32_u
                            local.tee 2
                            local.get 2
                            local.get 9
                            i32.lt_u
                            select
                            local.tee 2
                            i32.const 1
                            i32.eq
                            br_if 0 (;@12;)
                            drop
                            local.get 2
                            local.get 2
                            local.get 2
                            i32.const 1
                            i32.sub
                            i32.and
                            i32.eqz
                            br_if 0 (;@12;)
                            drop
                            local.get 2
                            call $via_typeface_provider_register_font_795
                          end
                          local.tee 2
                          local.get 13
                          i32.load offset=4
                          local.tee 7
                          i32.le_u
                          if  ;; label = @12
                            local.get 2
                            local.get 7
                            i32.ge_u
                            br_if 1 (;@11;)
                            local.get 13
                            i32.load offset=12
                            f32.convert_i32_u
                            local.get 13
                            f32.load offset=16
                            f32.div
                            f32.ceil
                            i32.trunc_sat_f32_u
                            local.set 9
                            local.get 7
                            local.get 2
                            block (result i32)  ;; label = @13
                              block  ;; label = @14
                                local.get 7
                                i32.const 3
                                i32.lt_u
                                br_if 0 (;@14;)
                                local.get 7
                                i32.popcnt
                                i32.const 1
                                i32.gt_u
                                br_if 0 (;@14;)
                                local.get 9
                                i32.const 1
                                i32.const 32
                                local.get 9
                                i32.const 1
                                i32.sub
                                i32.clz
                                i32.sub
                                i32.shl
                                local.get 9
                                i32.const 2
                                i32.lt_u
                                select
                                br 1 (;@13;)
                              end
                              local.get 9
                              call $via_typeface_provider_register_font_795
                            end
                            local.tee 9
                            local.get 2
                            local.get 9
                            i32.gt_u
                            select
                            local.tee 2
                            i32.le_u
                            br_if 1 (;@11;)
                          end
                          local.get 13
                          local.get 2
                          call $via_typeface_provider_register_font_1301
                        end
                        local.get 13
                        i32.load offset=4
                        local.tee 16
                        local.get 16
                        i32.const 1
                        i32.sub
                        local.tee 2
                        i32.and
                        i32.eqz
                        if  ;; label = @11
                          local.get 2
                          local.get 3
                          i32.and
                          local.set 2
                          br 1 (;@10;)
                        end
                        local.get 3
                        local.get 16
                        i32.lt_u
                        if  ;; label = @11
                          local.get 3
                          local.set 2
                          br 1 (;@10;)
                        end
                        local.get 3
                        local.get 16
                        i32.rem_u
                        local.set 2
                      end
                      block  ;; label = @10
                        local.get 13
                        i32.load
                        local.tee 9
                        local.get 2
                        i32.const 2
                        i32.shl
                        i32.add
                        local.tee 3
                        i32.load
                        local.tee 2
                        i32.eqz
                        if  ;; label = @11
                          local.get 20
                          local.get 13
                          i32.const 8
                          i32.add
                          local.tee 2
                          i32.load
                          i32.store
                          local.get 13
                          local.get 20
                          i32.store offset=8
                          local.get 3
                          local.get 2
                          i32.store
                          local.get 20
                          i32.load
                          local.tee 2
                          i32.eqz
                          br_if 1 (;@10;)
                          local.get 2
                          i32.load offset=4
                          local.set 2
                          block  ;; label = @12
                            local.get 16
                            local.get 16
                            i32.const 1
                            i32.sub
                            local.tee 3
                            i32.and
                            i32.eqz
                            if  ;; label = @13
                              local.get 2
                              local.get 3
                              i32.and
                              local.set 2
                              br 1 (;@12;)
                            end
                            local.get 2
                            local.get 16
                            i32.lt_u
                            br_if 0 (;@12;)
                            local.get 2
                            local.get 16
                            i32.rem_u
                            local.set 2
                          end
                          local.get 9
                          local.get 2
                          i32.const 2
                          i32.shl
                          i32.add
                          local.get 20
                          i32.store
                          br 1 (;@10;)
                        end
                        local.get 20
                        local.get 2
                        i32.load
                        i32.store
                        local.get 2
                        local.get 20
                        i32.store
                      end
                      local.get 13
                      local.get 13
                      i32.load offset=12
                      i32.const 1
                      i32.add
                      i32.store offset=12
                      i32.const 1
                    end
                    i32.store8 offset=12
                    local.get 17
                    local.get 20
                    i32.store offset=8
                    local.get 1
                    i32.load
                    local.tee 1
                    br_if 0 (;@8;)
                  end
                end
                local.get 17
                i32.const 16
                i32.add
                global.set 0
                local.get 13
                local.get 15
                i32.load offset=60
                i32.store offset=28
                local.get 13
                local.get 15
                i64.load offset=52 align=4
                i64.store offset=20 align=4
                block  ;; label = @7
                  local.get 18
                  i32.load
                  local.tee 1
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 1
                  i32.const 1853300
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 1
                  i32.const 1
                  i32.atomic.rmw.add offset=4
                  drop
                end
                local.get 13
                local.get 1
                i32.store offset=32
                block  ;; label = @7
                  local.get 21
                  i32.load
                  local.tee 1
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 1
                  i32.const 1853300
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 1
                  i32.const 1
                  i32.atomic.rmw.add offset=4
                  drop
                end
                local.get 13
                local.get 1
                i32.store offset=36
                block  ;; label = @7
                  local.get 23
                  i32.load
                  local.tee 1
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 1
                  i32.const 1853300
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 1
                  i32.const 1
                  i32.atomic.rmw.add offset=4
                  drop
                end
                local.get 13
                local.get 1
                i32.store offset=40
                local.get 15
                i32.load offset=16
                local.tee 2
                if  ;; label = @7
                  loop  ;; label = @8
                    local.get 2
                    i32.load
                    local.get 2
                    i32.const 32
                    i32.add
                    call $fn_209
                    drop
                    local.get 2
                    i32.const 28
                    i32.add
                    call $fn_209
                    drop
                    local.get 2
                    i32.const 24
                    i32.add
                    call $fn_209
                    drop
                    local.get 2
                    call $free
                    local.tee 2
                    br_if 0 (;@8;)
                  end
                end
                local.get 15
                i32.load offset=8
                local.set 1
                local.get 15
                i32.const 0
                i32.store offset=8
                local.get 1
                if  ;; label = @7
                  local.get 15
                  i32.load offset=12
                  drop
                  local.get 1
                  call $free
                end
                local.get 23
                call $fn_209
                drop
                local.get 21
                call $fn_209
                drop
                local.get 18
                call $fn_209
                drop
                local.get 8
                call $fn_209
                drop
                local.get 11
                call $fn_209
                drop
                local.get 19
                call $fn_209
                drop
                local.get 15
                i32.const 80
                i32.add
                global.set 0
                br 1 (;@5;)
              end
              unreachable
            end
            local.get 5
            i32.const 708
            i32.add
            local.tee 7
            i32.load offset=12
            if  ;; label = @5
              local.get 7
              i32.load offset=8
              local.tee 1
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 1
                  i32.load
                  local.get 1
                  i32.const 32
                  i32.add
                  call $fn_209
                  drop
                  local.get 1
                  i32.const 28
                  i32.add
                  call $fn_209
                  drop
                  local.get 1
                  i32.const 24
                  i32.add
                  call $fn_209
                  drop
                  local.get 1
                  call $free
                  local.tee 1
                  br_if 0 (;@7;)
                end
              end
              local.get 7
              i32.const 0
              i32.store offset=8
              block  ;; label = @6
                local.get 7
                i32.load offset=4
                local.tee 1
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                i32.const 2
                i32.shl
                local.tee 1
                i32.eqz
                br_if 0 (;@6;)
                local.get 7
                i32.load
                i32.const 0
                local.get 1
                memory.fill
              end
              local.get 7
              i32.const 0
              i32.store offset=12
            end
            local.get 14
            i32.load offset=32
            local.set 1
            local.get 14
            i32.const 0
            i32.store offset=32
            local.get 7
            i32.load
            local.set 2
            local.get 7
            local.get 1
            i32.store
            local.get 2
            if  ;; label = @5
              local.get 7
              i32.load offset=4
              drop
              local.get 2
              call $free
            end
            local.get 7
            local.get 14
            i32.load offset=36
            i32.store offset=4
            local.get 14
            i32.const 0
            i32.store offset=36
            local.get 7
            local.get 14
            i32.load offset=44
            local.tee 2
            i32.store offset=12
            local.get 7
            local.get 14
            f32.load offset=48
            f32.store offset=16
            local.get 7
            local.get 14
            i32.load offset=40
            local.tee 1
            i32.store offset=8
            local.get 2
            if  ;; label = @5
              local.get 7
              i32.const 8
              i32.add
              local.set 3
              local.get 1
              i32.load offset=4
              local.set 1
              block  ;; label = @6
                local.get 7
                i32.load offset=4
                local.tee 9
                local.get 9
                i32.const 1
                i32.sub
                local.tee 2
                i32.and
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  local.get 2
                  i32.and
                  local.set 1
                  br 1 (;@6;)
                end
                local.get 1
                local.get 9
                i32.lt_u
                br_if 0 (;@6;)
                local.get 1
                local.get 9
                i32.rem_u
                local.set 1
              end
              local.get 7
              i32.load
              local.get 1
              i32.const 2
              i32.shl
              i32.add
              local.get 3
              i32.store
              local.get 14
              i64.const 0
              i64.store offset=40 align=4
            end
            local.get 5
            local.get 14
            i32.load offset=60
            i32.store offset=736
            local.get 5
            local.get 14
            i64.load offset=52 align=4
            i64.store offset=728 align=4
            local.get 5
            i32.load offset=740
            local.tee 2
            local.get 14
            i32.const -64
            i32.sub
            local.tee 7
            i32.load
            local.tee 1
            i32.ne
            if  ;; label = @5
              local.get 5
              local.get 1
              i32.store offset=740
              local.get 7
              local.get 2
              i32.store
            end
            local.get 5
            i32.load offset=744
            local.tee 2
            local.get 14
            i32.const 68
            i32.add
            local.tee 9
            i32.load
            local.tee 1
            i32.ne
            if  ;; label = @5
              local.get 5
              local.get 1
              i32.store offset=744
              local.get 9
              local.get 2
              i32.store
            end
            local.get 5
            i32.load offset=748
            local.tee 2
            local.get 14
            i32.const 72
            i32.add
            local.tee 3
            i32.load
            local.tee 1
            i32.ne
            if  ;; label = @5
              local.get 5
              local.get 1
              i32.store offset=748
              local.get 3
              local.get 2
              i32.store
            end
            local.get 3
            call $fn_209
            drop
            local.get 9
            call $fn_209
            drop
            local.get 7
            call $fn_209
            drop
            local.get 14
            i32.load offset=40
            local.tee 1
            if  ;; label = @5
              loop  ;; label = @6
                local.get 1
                i32.load
                local.get 1
                i32.const 32
                i32.add
                call $fn_209
                drop
                local.get 1
                i32.const 28
                i32.add
                call $fn_209
                drop
                local.get 1
                i32.const 24
                i32.add
                call $fn_209
                drop
                local.get 1
                call $free
                local.tee 1
                br_if 0 (;@6;)
              end
            end
            local.get 14
            i32.load offset=32
            local.set 1
            local.get 14
            i32.const 0
            i32.store offset=32
            local.get 1
            if  ;; label = @5
              local.get 14
              i32.load offset=36
              drop
              local.get 1
              call $free
            end
            i32.const 1
          end
          block  ;; label = @4
            local.get 14
            i32.load offset=140
            i32.eqz
            br_if 0 (;@4;)
            local.get 14
            i32.load offset=116
            local.tee 1
            local.get 14
            i32.const 120
            i32.add
            i32.eq
            br_if 0 (;@4;)
            local.get 1
            call $free_if_nonzero_208
          end
          local.get 14
          i32.const 144
          i32.add
          global.set 0
          br 1 (;@2;)
        end
        unreachable
      end
      i32.eqz
      br_if 0 (;@1;)
      block (result i32)  ;; label = @2
        global.get 0
        i32.const 144
        i32.sub
        local.tee 6
        global.set 0
        local.get 5
        i32.const 0
        i32.store offset=700
        local.get 5
        i32.load offset=660
        i32.load offset=124
        local.tee 8
        i32.load offset=36
        i32.const 2
        i32.and
        local.set 1
        block  ;; label = @3
          block (result i32)  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 8
                i32.load
                local.tee 2
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                br_if 0 (;@6;)
                local.get 2
                if (result i32)  ;; label = @7
                  local.get 2
                  local.get 2
                  i32.load
                  i32.load offset=12
                  call_indirect (type 1)
                else
                  i32.const 0
                end
                local.set 7
                local.get 6
                local.get 8
                i32.load16_u offset=8
                i32.store16 offset=126
                local.get 7
                i32.load
                i32.const 12
                i32.sub
                i32.load
                local.set 3
                local.get 6
                i64.const 4294967296
                i64.store offset=136
                local.get 6
                i64.const 0
                i64.store offset=128
                local.get 5
                local.get 5
                i32.load offset=704
                i32.const 1
                i32.add
                i32.store offset=704
                local.get 5
                local.get 5
                i32.load
                i32.load offset=12
                call_indirect (type 1)
                local.set 9
                local.get 5
                local.get 5
                i32.load
                i32.load offset=8
                call_indirect (type 1)
                i32.load offset=12
                local.set 2
                local.get 9
                i32.load
                i32.load offset=44
                local.set 1
                local.get 6
                local.get 6
                v128.load offset=128 align=8
                v128.store offset=80 align=8
                local.get 5
                local.get 9
                local.get 3
                local.get 7
                i32.add
                i32.const 16
                i32.add
                local.get 6
                i32.const 80
                i32.add
                local.get 6
                i32.const 126
                i32.add
                i32.const 40986
                local.get 2
                local.get 1
                call_indirect (type 12)
                local.tee 1
                i32.store offset=696
                local.get 1
                i32.const -1
                i32.eq
                br_if 1 (;@5;)
                local.get 5
                local.get 8
                i32.load offset=4
                i32.store offset=700
                local.get 5
                local.get 5
                local.get 5
                i32.load
                i32.load offset=12
                call_indirect (type 1)
                local.tee 1
                i32.const 0
                i32.const 2
                i32.const 23
                i32.const 36960
                i32.const 1
                i32.const 0
                local.get 6
                i32.const 128
                i32.add
                local.get 1
                i32.load
                i32.load offset=52
                call_indirect (type 15)
                i32.store offset=672
                local.get 5
                i32.const 320
                i32.add
                local.tee 3
                local.get 5
                i32.load offset=320
                i32.const 12
                i32.sub
                i32.load
                i32.add
                local.set 1
                local.get 6
                i32.load offset=128
                local.set 2
                block  ;; label = @7
                  local.get 7
                  local.get 7
                  i32.load
                  i32.const 12
                  i32.sub
                  i32.load
                  i32.add
                  i32.load offset=108
                  i32.const 1
                  i32.eq
                  if  ;; label = @8
                    local.get 6
                    local.get 2
                    i32.store offset=36
                    local.get 6
                    local.get 2
                    i32.store offset=32
                    local.get 1
                    i32.const 119008
                    local.get 6
                    i32.const 32
                    i32.add
                    call $fn_213
                    local.get 5
                    i32.load offset=700
                    i32.const 1
                    i32.ne
                    br_if 1 (;@7;)
                    local.get 3
                    local.get 3
                    i32.load
                    i32.const 12
                    i32.sub
                    i32.load
                    i32.add
                    local.tee 2
                    i32.load offset=300
                    local.tee 1
                    i32.const 0
                    i32.lt_s
                    br_if 5 (;@3;)
                    local.get 1
                    local.get 2
                    i32.load offset=88
                    i32.ge_s
                    br_if 5 (;@3;)
                    local.get 2
                    i32.load offset=84
                    local.get 1
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.const 118937
                    call $fn_224
                    br 1 (;@7;)
                  end
                  local.get 6
                  local.get 2
                  i32.store offset=64
                  local.get 1
                  i32.const 118817
                  local.get 6
                  i32.const -64
                  i32.sub
                  call $fn_213
                  local.get 5
                  i32.load offset=700
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 3
                  i32.load
                  i32.const 12
                  i32.sub
                  i32.load
                  local.get 6
                  local.get 6
                  i32.load offset=128
                  i32.store offset=48
                  local.get 3
                  i32.add
                  i32.const 118896
                  local.get 6
                  i32.const 48
                  i32.add
                  call $fn_213
                end
                local.get 6
                local.get 5
                i32.const 320
                i32.add
                local.tee 9
                call $fn_2831
                local.tee 3
                i32.store offset=16
                local.get 6
                i32.const 120
                i32.add
                local.tee 2
                i32.const 84103
                local.get 6
                i32.const 16
                i32.add
                call $fn_373
                local.get 9
                local.get 5
                i32.load offset=320
                i32.const 12
                i32.sub
                i32.load
                i32.add
                local.tee 1
                i32.load offset=88
                i32.const 1
                i32.le_s
                br_if 3 (;@3;)
                local.get 1
                i32.load offset=84
                i32.const 4
                i32.add
                local.get 6
                i32.load offset=120
                i32.const 8
                i32.add
                call $fn_224
                local.get 5
                i32.load offset=320
                i32.const 12
                i32.sub
                i32.load
                local.get 6
                local.get 3
                i32.store
                local.get 9
                i32.add
                i32.const 115185
                local.get 6
                call $fn_213
                local.get 9
                local.get 5
                i32.load offset=320
                i32.const 12
                i32.sub
                i32.load
                i32.add
                local.get 5
                i32.load offset=696
                i32.const 63804
                call $fn_940
                local.get 9
                local.get 5
                i32.load offset=320
                i32.const 12
                i32.sub
                i32.load
                i32.add
                local.tee 3
                i32.load offset=300
                local.tee 1
                i32.const 0
                i32.lt_s
                br_if 3 (;@3;)
                local.get 1
                local.get 3
                i32.load offset=88
                i32.ge_s
                br_if 3 (;@3;)
                local.get 3
                i32.load offset=84
                local.get 1
                i32.const 2
                i32.shl
                i32.add
                i32.const 120322
                call $fn_224
                local.get 2
                call $fn_209
                drop
                i32.const 1
                br 2 (;@4;)
              end
              i32.const 1
              local.get 1
              i32.eqz
              br_if 1 (;@4;)
              drop
              local.get 6
              local.get 8
              i32.load16_u offset=8
              i32.store16 offset=120
              local.get 5
              local.get 5
              local.get 5
              i32.load
              i32.load offset=12
              call_indirect (type 1)
              local.tee 1
              local.get 6
              i32.const 120
              i32.add
              i32.const 28542
              local.get 1
              i32.load
              i32.load offset=48
              call_indirect (type 5)
              local.tee 1
              i32.store offset=696
              local.get 1
              i32.const -1
              i32.eq
              br_if 0 (;@5;)
              local.get 6
              local.get 5
              i32.const 320
              i32.add
              local.tee 7
              call $fn_2831
              local.tee 3
              i32.store offset=112
              local.get 6
              i32.const 128
              i32.add
              local.tee 2
              i32.const 84103
              local.get 6
              i32.const 112
              i32.add
              call $fn_373
              local.get 7
              local.get 5
              i32.load offset=320
              i32.const 12
              i32.sub
              i32.load
              i32.add
              local.tee 1
              i32.load offset=88
              i32.const 1
              i32.le_s
              br_if 2 (;@3;)
              local.get 1
              i32.load offset=84
              i32.const 4
              i32.add
              local.get 6
              i32.load offset=128
              i32.const 8
              i32.add
              call $fn_224
              local.get 5
              i32.load offset=320
              i32.const 12
              i32.sub
              i32.load
              local.get 6
              local.get 3
              i32.store offset=96
              local.get 7
              i32.add
              i32.const 115185
              local.get 6
              i32.const 96
              i32.add
              call $fn_213
              local.get 7
              local.get 5
              i32.load offset=320
              i32.const 12
              i32.sub
              i32.load
              i32.add
              local.set 8
              local.get 5
              i32.load offset=696
              local.set 3
              global.get 0
              i32.const 32
              i32.sub
              local.tee 11
              global.set 0
              local.get 8
              i32.load offset=4
              local.tee 1
              local.get 1
              i32.load
              i32.load offset=16
              call_indirect (type 1)
              local.tee 1
              local.get 3
              local.get 1
              i32.load
              i32.load offset=36
              call_indirect (type 3)
              local.set 1
              local.get 11
              i32.const 20
              i32.add
              local.tee 9
              i32.const 1853300
              i32.store
              local.get 11
              local.get 1
              i32.store offset=16
              local.get 9
              i32.const 109096
              local.get 11
              i32.const 16
              i32.add
              call $fn_291
              local.get 11
              local.get 8
              i32.load offset=4
              local.tee 1
              local.get 1
              i32.load
              i32.load offset=16
              call_indirect (type 1)
              local.tee 1
              local.get 3
              local.get 1
              i32.load
              i32.load offset=40
              call_indirect (type 3)
              local.tee 1
              i32.store16 offset=30
              local.get 1
              i32.const 65535
              i32.and
              i32.const 12816
              i32.ne
              if  ;; label = @6
                local.get 11
                i32.const 24
                i32.add
                local.tee 1
                local.get 11
                i32.const 30
                i32.add
                call $fn_1862
                local.get 11
                local.get 11
                i32.load offset=24
                i32.const 8
                i32.add
                i32.store
                local.get 9
                i32.const 37968
                local.get 11
                call $fn_291
                local.get 1
                call $fn_209
                drop
              end
              block  ;; label = @6
                local.get 8
                i32.load offset=300
                local.tee 1
                i32.const 0
                i32.ge_s
                if  ;; label = @7
                  local.get 1
                  local.get 8
                  i32.load offset=88
                  i32.lt_s
                  br_if 1 (;@6;)
                end
                unreachable
              end
              local.get 8
              i32.load offset=84
              local.get 1
              i32.const 2
              i32.shl
              i32.add
              local.get 9
              i32.load
              i32.const 8
              i32.add
              call $fn_224
              local.get 9
              call $fn_209
              drop
              local.get 11
              i32.const 32
              i32.add
              global.set 0
              local.get 7
              local.get 5
              i32.load offset=320
              i32.const 12
              i32.sub
              i32.load
              i32.add
              local.tee 3
              i32.load offset=300
              local.tee 1
              i32.const 0
              i32.lt_s
              br_if 2 (;@3;)
              local.get 1
              local.get 3
              i32.load offset=88
              i32.ge_s
              br_if 2 (;@3;)
              local.get 3
              i32.load offset=84
              local.get 1
              i32.const 2
              i32.shl
              i32.add
              i32.const 120322
              call $fn_224
              local.get 2
              call $fn_209
              drop
              i32.const 1
              br 1 (;@4;)
            end
            i32.const 0
          end
          local.get 6
          i32.const 144
          i32.add
          global.set 0
          br 1 (;@2;)
        end
        unreachable
      end
      i32.eqz
      br_if 0 (;@1;)
      block (result i32)  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 18
        global.set 0
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 5
                  i32.load offset=660
                  i32.load offset=124
                  i32.load offset=92
                  local.tee 21
                  local.get 5
                  i32.load offset=692
                  local.get 5
                  i32.load offset=684
                  local.tee 9
                  i32.sub
                  i32.const 2
                  i32.shr_s
                  i32.gt_u
                  if  ;; label = @8
                    local.get 21
                    i32.const 1073741824
                    i32.ge_u
                    br_if 3 (;@5;)
                    local.get 5
                    i32.load offset=688
                    local.get 21
                    i32.const 2
                    i32.shl
                    local.tee 1
                    call $allocate_or_abort_207
                    local.set 3
                    local.get 9
                    i32.sub
                    local.tee 2
                    if  ;; label = @9
                      local.get 3
                      local.get 9
                      local.get 2
                      memory.copy
                    end
                    local.get 5
                    local.get 1
                    local.get 3
                    i32.add
                    i32.store offset=692
                    local.get 5
                    local.get 2
                    local.get 3
                    i32.add
                    i32.store offset=688
                    local.get 5
                    local.get 3
                    i32.store offset=684
                    local.get 9
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 9
                    call $free
                    br 1 (;@7;)
                  end
                  i32.const 1
                  local.set 1
                  local.get 21
                  i32.const 0
                  i32.le_s
                  br_if 1 (;@6;)
                end
                i32.const 0
                local.set 19
                loop  ;; label = @7
                  local.get 5
                  i32.load offset=660
                  i32.load offset=124
                  i32.load offset=96
                  local.set 9
                  local.get 18
                  i32.const 12
                  i32.add
                  local.tee 17
                  i32.const 1853300
                  i32.store
                  local.get 19
                  local.get 5
                  i32.load offset=660
                  i32.load offset=124
                  local.tee 1
                  i32.load offset=92
                  i32.ge_s
                  br_if 3 (;@4;)
                  local.get 1
                  i32.load offset=72
                  local.get 19
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.tee 23
                  call $fn_2822
                  local.set 8
                  block  ;; label = @8
                    local.get 5
                    i32.load offset=688
                    local.tee 2
                    local.get 5
                    i32.load offset=692
                    local.tee 1
                    i32.lt_u
                    if  ;; label = @9
                      local.get 2
                      local.get 8
                      i32.store
                      local.get 2
                      i32.const 4
                      i32.add
                      local.set 2
                      br 1 (;@8;)
                    end
                    local.get 2
                    local.get 5
                    i32.load offset=684
                    local.tee 6
                    i32.sub
                    local.tee 11
                    i32.const 2
                    i32.shr_s
                    local.tee 3
                    i32.const 1
                    i32.add
                    local.tee 7
                    i32.const 1073741824
                    i32.ge_u
                    br_if 3 (;@5;)
                    local.get 11
                    i32.const 1073741823
                    local.get 1
                    local.get 6
                    i32.sub
                    local.tee 2
                    i32.const 1
                    i32.shr_s
                    local.tee 1
                    local.get 7
                    local.get 1
                    local.get 7
                    i32.gt_u
                    select
                    local.get 2
                    i32.const 2147483644
                    i32.ge_u
                    select
                    local.tee 7
                    if (result i32)  ;; label = @9
                      local.get 7
                      i32.const 1073741824
                      i32.ge_u
                      br_if 6 (;@3;)
                      local.get 7
                      i32.const 2
                      i32.shl
                      call $allocate_or_abort_207
                    else
                      i32.const 0
                    end
                    local.tee 1
                    i32.add
                    local.tee 2
                    local.get 8
                    i32.store
                    local.get 2
                    local.get 3
                    i32.const 2
                    i32.shl
                    i32.sub
                    local.set 3
                    local.get 11
                    if  ;; label = @9
                      local.get 3
                      local.get 6
                      local.get 11
                      memory.copy
                    end
                    local.get 5
                    local.get 1
                    local.get 7
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.store offset=692
                    local.get 5
                    local.get 2
                    i32.const 4
                    i32.add
                    local.tee 2
                    i32.store offset=688
                    local.get 5
                    local.get 3
                    i32.store offset=684
                    local.get 6
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 6
                    call $free
                  end
                  local.get 5
                  local.get 2
                  i32.store offset=688
                  local.get 2
                  i32.const 4
                  i32.sub
                  i32.load
                  local.set 8
                  local.get 18
                  i32.const 4
                  i32.add
                  local.set 16
                  block  ;; label = @8
                    local.get 17
                    i32.load
                    local.tee 1
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 1
                    i32.const 1853300
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 1
                    i32.const 1
                    i32.atomic.rmw.add offset=4
                    drop
                  end
                  local.get 16
                  local.get 1
                  i32.store
                  global.get 0
                  i32.const 128
                  i32.sub
                  local.tee 13
                  global.set 0
                  local.get 5
                  local.get 5
                  i32.load offset=752
                  i32.const 1
                  i32.add
                  i32.store offset=752
                  local.get 5
                  i32.const 320
                  i32.add
                  local.tee 3
                  local.get 5
                  i32.load offset=320
                  i32.const 12
                  i32.sub
                  i32.load
                  i32.add
                  local.tee 1
                  i32.const 84
                  i32.add
                  i32.const 1
                  call $fn_408
                  i32.const 1853300
                  i32.store
                  local.get 1
                  local.get 1
                  i32.load offset=300
                  i32.const 1
                  i32.add
                  i32.store offset=300
                  local.get 16
                  i32.load
                  local.tee 2
                  i32.load
                  i32.eqz
                  if  ;; label = @8
                    local.get 13
                    i32.const 96
                    i32.add
                    local.tee 7
                    local.get 5
                    i32.const 0
                    i32.const 28515
                    i32.const 1
                    call $fn_995
                    local.get 16
                    i32.load
                    local.tee 2
                    local.get 7
                    i32.load
                    local.tee 1
                    i32.ne
                    if  ;; label = @9
                      local.get 16
                      local.get 1
                      i32.store
                      local.get 7
                      local.get 2
                      i32.store
                    end
                    local.get 7
                    call $fn_209
                    drop
                    local.get 16
                    i32.load
                    local.set 2
                  end
                  local.get 18
                  i32.const 8
                  i32.add
                  local.set 6
                  local.get 34
                  local.get 35
                  local.get 9
                  local.get 19
                  i32.gt_s
                  select
                  local.set 7
                  local.get 5
                  i32.load offset=320
                  i32.const 12
                  i32.sub
                  i32.load
                  local.get 13
                  local.get 2
                  i32.const 8
                  i32.add
                  i32.store offset=80
                  local.get 3
                  i32.add
                  i32.const 84103
                  local.get 13
                  i32.const 80
                  i32.add
                  call $fn_213
                  local.get 13
                  i32.const 0
                  i32.store offset=92
                  local.get 13
                  local.get 13
                  i32.const 92
                  i32.add
                  i32.store offset=124
                  local.get 13
                  i32.const 1
                  i32.store8 offset=123
                  local.get 13
                  local.get 5
                  i32.store offset=104
                  local.get 13
                  i32.const 1836876
                  i32.store offset=96
                  local.get 13
                  local.get 13
                  i32.const 96
                  i32.add
                  local.tee 1
                  i32.store offset=112
                  local.get 13
                  local.get 13
                  i32.const 123
                  i32.add
                  i32.store offset=108
                  local.get 13
                  local.get 13
                  i32.const 124
                  i32.add
                  i32.store offset=100
                  local.get 23
                  local.get 1
                  local.get 8
                  call $fn_1858
                  block  ;; label = @8
                    local.get 1
                    local.get 13
                    i32.load offset=112
                    local.tee 2
                    i32.eq
                    if (result i32)  ;; label = @9
                      i32.const 16
                    else
                      local.get 2
                      i32.eqz
                      br_if 1 (;@8;)
                      i32.const 20
                    end
                    local.set 1
                    local.get 2
                    local.get 2
                    i32.load
                    local.get 1
                    i32.add
                    i32.load
                    call_indirect (type 0)
                  end
                  block  ;; label = @8
                    local.get 13
                    i32.load8_u offset=123
                    i32.eqz
                    if  ;; label = @9
                      local.get 6
                      i32.const 1853300
                      i32.store
                      br 1 (;@8;)
                    end
                    local.get 5
                    local.get 23
                    local.get 8
                    call $fn_2828
                    local.get 16
                    i32.load
                    i32.const 8
                    i32.add
                    local.set 2
                    local.get 3
                    local.get 5
                    i32.load offset=320
                    i32.const 12
                    i32.sub
                    i32.load
                    i32.add
                    local.get 5
                    i32.load offset=740
                    i32.const 8
                    i32.add
                    local.set 9
                    local.get 7
                    i32.load
                    i32.const 8
                    i32.add
                    local.set 11
                    local.get 5
                    local.get 23
                    call $fn_2215
                    local.set 3
                    local.get 8
                    i32.load offset=4
                    i32.const 8
                    i32.add
                    local.set 8
                    block  ;; label = @9
                      local.get 23
                      i32.load offset=32
                      i32.const 32
                      i32.and
                      if  ;; label = @10
                        local.get 3
                        if  ;; label = @11
                          local.get 13
                          local.get 9
                          i32.store offset=60
                          local.get 13
                          local.get 11
                          i32.store offset=52
                          local.get 13
                          local.get 8
                          i32.store offset=48
                          local.get 13
                          i32.const 110494
                          i32.store offset=56
                          local.get 13
                          i32.const 96
                          i32.add
                          i32.const 109161
                          local.get 13
                          i32.const 48
                          i32.add
                          call $fn_421
                          br 2 (;@9;)
                        end
                        local.get 13
                        local.get 11
                        i32.store offset=68
                        local.get 13
                        local.get 8
                        i32.store offset=64
                        local.get 13
                        i32.const 110494
                        i32.store offset=72
                        local.get 13
                        i32.const 96
                        i32.add
                        i32.const 109112
                        local.get 13
                        i32.const -64
                        i32.sub
                        call $fn_421
                        br 1 (;@9;)
                      end
                      local.get 3
                      if  ;; label = @10
                        local.get 13
                        local.get 9
                        i32.store offset=24
                        local.get 13
                        local.get 11
                        i32.store offset=20
                        local.get 13
                        local.get 8
                        i32.store offset=16
                        local.get 13
                        i32.const 96
                        i32.add
                        i32.const 109112
                        local.get 13
                        i32.const 16
                        i32.add
                        call $fn_421
                        br 1 (;@9;)
                      end
                      local.get 13
                      local.get 11
                      i32.store offset=36
                      local.get 13
                      local.get 8
                      i32.store offset=32
                      local.get 13
                      i32.const 96
                      i32.add
                      i32.const 109089
                      local.get 13
                      i32.const 32
                      i32.add
                      call $fn_421
                    end
                    local.get 13
                    local.get 2
                    i32.store
                    local.get 13
                    local.get 13
                    i32.load offset=96
                    local.get 13
                    i32.const 96
                    i32.add
                    local.get 13
                    i32.load8_s offset=107
                    i32.const 0
                    i32.lt_s
                    select
                    i32.store offset=4
                    i32.const 83820
                    local.get 13
                    call $fn_213
                    local.get 13
                    i32.load8_s offset=107
                    i32.const 0
                    i32.lt_s
                    if  ;; label = @9
                      local.get 13
                      i32.load offset=104
                      drop
                      local.get 13
                      i32.load offset=96
                      call $free
                    end
                    local.get 6
                    local.get 16
                    call $fn_234
                    drop
                  end
                  local.get 13
                  i32.const 128
                  i32.add
                  global.set 0
                  local.get 17
                  i32.load
                  local.tee 2
                  local.get 6
                  i32.load
                  local.tee 1
                  i32.ne
                  if  ;; label = @8
                    local.get 17
                    local.get 1
                    i32.store
                    local.get 6
                    local.get 2
                    i32.store
                  end
                  local.get 6
                  call $fn_209
                  drop
                  local.get 16
                  call $fn_209
                  drop
                  local.get 17
                  i32.load
                  local.tee 2
                  i32.load
                  if  ;; label = @8
                    local.get 2
                    local.get 7
                    i32.load
                    local.tee 1
                    i32.ne
                    if  ;; label = @9
                      local.get 7
                      local.get 2
                      i32.store
                      local.get 17
                      local.get 1
                      i32.store
                    end
                    local.get 17
                    call $fn_209
                    drop
                    i32.const 1
                    local.set 1
                    local.get 19
                    i32.const 1
                    i32.add
                    local.tee 19
                    local.get 21
                    i32.ne
                    br_if 1 (;@7;)
                    br 2 (;@6;)
                  end
                end
                local.get 17
                call $fn_209
                drop
                i32.const 0
                local.set 1
              end
              local.get 18
              i32.const 16
              i32.add
              global.set 0
              local.get 1
              br 3 (;@2;)
            end
            call $fn_225
          end
          unreachable
        end
        call $fn_237
        unreachable
      end
      i32.eqz
      br_if 0 (;@1;)
      global.get 0
      i32.const -64
      i32.add
      local.tee 18
      global.set 0
      local.get 5
      local.get 5
      i32.load offset=752
      i32.const 1
      i32.add
      i32.store offset=752
      local.get 5
      i32.const 320
      i32.add
      local.tee 21
      local.get 5
      i32.load offset=320
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 1
      i32.const 84
      i32.add
      i32.const 1
      call $fn_408
      i32.const 1853300
      i32.store
      local.get 1
      local.get 1
      i32.load offset=300
      i32.const 1
      i32.add
      i32.store offset=300
      local.get 5
      i32.load offset=660
      i32.load offset=124
      i32.load offset=68
      local.tee 1
      i32.eqz
      if  ;; label = @2
        call $fn_1424
        local.set 1
      end
      local.get 1
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 1)
      local.set 2
      local.get 5
      i32.load offset=680
      local.set 3
      local.get 5
      local.get 2
      i32.store offset=680
      local.get 3
      if  ;; label = @2
        local.get 3
        local.get 3
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 1
      i32.load8_u offset=12
      if (result i32)  ;; label = @2
        i32.const 0
      else
        local.get 1
        local.get 1
        i32.load
        i32.load offset=24
        call_indirect (type 1)
      end
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 11
        global.set 0
        local.get 21
        i32.const 1
        i32.store8 offset=14
        local.get 21
        local.get 21
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.load offset=4
        local.tee 2
        local.get 2
        i32.load
        i32.load offset=8
        call_indirect (type 1)
        i32.load offset=12
        local.tee 3
        i32.load offset=84
        local.tee 2
        if  ;; label = @3
          local.get 21
          local.get 21
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          i32.const 4
          local.get 2
          call $fn_1423
        end
        local.get 3
        i32.load offset=4
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 21
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.get 11
          i32.const 28740
          i32.store offset=12
          local.get 11
          i32.const 23
          i32.store8 offset=11
          local.get 11
          i32.const 1
          i32.store offset=4
          global.get 0
          i32.const 16
          i32.sub
          local.tee 7
          global.set 0
          local.get 21
          i32.add
          i32.const 192
          i32.add
          local.tee 3
          i32.load
          local.tee 20
          i32.load offset=12
          i32.const 3
          i32.add
          i32.const -4
          i32.and
          local.tee 24
          i32.const 24
          i32.add
          local.tee 2
          local.get 20
          i32.load offset=8
          i32.gt_s
          if  ;; label = @4
            local.get 3
            i32.const 48
            i32.const 536870936
            call $fn_604
            local.get 3
            i32.load
            local.tee 20
            i32.load offset=12
            i32.const 3
            i32.add
            i32.const -4
            i32.and
            local.tee 24
            i32.const 24
            i32.add
            local.set 2
          end
          local.get 20
          local.get 24
          i32.store offset=16
          local.get 20
          local.get 2
          i32.store offset=12
          local.get 3
          local.get 3
          i32.load offset=36
          i32.const 1
          i32.add
          i32.store offset=36
          local.get 11
          i32.load8_u offset=11
          local.set 3
          local.get 11
          i32.load offset=4
          local.set 2
          local.get 7
          i32.const 12
          i32.add
          local.get 11
          i32.load offset=12
          call $fn_236
          local.set 9
          local.get 20
          local.get 24
          i32.add
          local.tee 8
          i32.const 0
          i32.store offset=8
          local.get 8
          local.get 2
          i32.store offset=4
          local.get 8
          local.get 3
          i32.store8
          local.get 8
          i32.const 12
          i32.add
          local.get 9
          call $fn_234
          drop
          local.get 8
          i32.const 1853300
          i32.store offset=16
          local.get 8
          i32.const 1853300
          i32.store offset=20
          local.get 9
          call $fn_209
          drop
          local.get 7
          i32.const 16
          i32.add
          global.set 0
          local.get 21
          local.get 21
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.tee 2
          i32.load offset=4
          local.tee 3
          local.get 2
          i32.load offset=192
          local.tee 2
          local.get 2
          i32.load offset=16
          i32.add
          local.get 3
          i32.load
          i32.load offset=24
          call_indirect (type 2)
        end
        local.get 11
        i32.const 16
        i32.add
        global.set 0
      end
      local.get 18
      i32.const 60
      i32.add
      local.tee 23
      i32.const 1853300
      i32.store
      local.get 23
      i32.const 116187
      i32.const 0
      call $fn_586
      block  ;; label = @2
        block  ;; label = @3
          local.get 21
          local.get 21
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.tee 3
          i32.load offset=300
          local.tee 2
          i32.const 0
          i32.lt_s
          br_if 0 (;@3;)
          local.get 2
          local.get 3
          i32.load offset=88
          i32.ge_s
          br_if 0 (;@3;)
          local.get 3
          i32.load offset=84
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          local.get 23
          i32.load
          i32.const 8
          i32.add
          call $fn_224
          block  ;; label = @4
            local.get 34
            i32.load
            local.tee 2
            i32.load
            if  ;; label = @5
              block  ;; label = @6
                local.get 2
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                i32.const 1853300
                i32.eq
                br_if 0 (;@6;)
                local.get 2
                i32.const 1
                i32.atomic.rmw.add offset=4
                drop
              end
              local.get 18
              local.get 2
              i32.store offset=56
              br 1 (;@4;)
            end
            local.get 18
            i32.const 56
            i32.add
            i32.const 110484
            call $fn_236
            drop
          end
          local.get 5
          local.get 5
          i32.load
          i32.load offset=12
          call_indirect (type 1)
          local.set 6
          local.get 5
          local.get 5
          i32.load
          i32.load offset=8
          call_indirect (type 1)
          i32.load offset=12
          local.set 11
          local.get 35
          i32.load
          local.tee 8
          i32.load
          local.set 7
          local.get 18
          i32.load offset=56
          local.set 9
          local.get 21
          local.get 21
          i32.load
          i32.load offset=16
          call_indirect (type 1)
          if (result i32)  ;; label = @4
            i32.const 28740
            i32.const 39283
            local.get 21
            local.get 21
            i32.load
            i32.const 12
            i32.sub
            i32.load
            i32.add
            i32.load offset=4
            local.tee 2
            local.get 2
            i32.load
            i32.load offset=8
            call_indirect (type 1)
            i32.load offset=12
            i32.load offset=4
            i32.const 0
            i32.gt_s
            select
          else
            i32.const 0
          end
          local.set 3
          local.get 5
          i32.load offset=660
          i32.load offset=124
          local.set 2
          local.get 5
          i64.load offset=696
          local.set 43
          local.get 18
          local.get 6
          i32.store offset=16
          local.get 18
          local.get 11
          i32.store offset=20
          local.get 18
          local.get 1
          i32.store offset=24
          local.get 18
          local.get 9
          i32.const 8
          i32.add
          i32.store offset=28
          local.get 18
          local.get 8
          i32.const 8
          i32.add
          i32.const 110484
          local.get 7
          select
          i32.store offset=32
          local.get 18
          i32.const 39387
          i32.store offset=36
          local.get 18
          local.get 3
          i32.store offset=40
          local.get 18
          local.get 43
          i64.store offset=44 align=4
          local.get 18
          local.get 5
          i32.const 328
          i32.add
          i32.store offset=12
          local.get 18
          local.get 2
          i32.load16_u offset=100
          i32.store16 offset=52
          local.get 5
          i32.load offset=680
          local.set 7
          global.get 0
          i32.const -64
          i32.add
          local.tee 11
          global.set 0
          block  ;; label = @4
            local.get 18
            i32.const 12
            i32.add
            local.tee 6
            i32.load offset=12
            local.tee 1
            i32.load8_u offset=12
            i32.eqz
            if  ;; label = @5
              block  ;; label = @6
                local.get 6
                i32.load offset=20
                local.tee 3
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                i32.load8_u offset=13
                i32.const 1
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                local.get 6
                i32.load
                local.tee 2
                i32.load
                i32.const 12
                i32.sub
                i32.load
                local.get 11
                local.get 3
                i32.store offset=60
                local.get 11
                local.get 3
                i32.store offset=56
                local.get 11
                local.get 3
                i32.store offset=52
                local.get 11
                local.get 3
                i32.store offset=48
                local.get 2
                i32.add
                i32.const 97776
                local.get 11
                i32.const 48
                i32.add
                call $fn_213
              end
              local.get 7
              local.get 6
              local.get 7
              i32.load
              i32.load offset=8
              call_indirect (type 2)
              br 1 (;@4;)
            end
            local.get 6
            i32.load offset=4
            local.set 9
            local.get 6
            i32.load
            local.tee 8
            local.get 8
            i32.load
            i32.load offset=4
            call_indirect (type 1)
            local.set 3
            block (result i32)  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 6
                  i32.load offset=32
                  i32.const -1
                  i32.ne
                  if  ;; label = @8
                    local.get 6
                    i32.load offset=20
                    local.tee 2
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 8
                    i32.load
                    i32.const 12
                    i32.sub
                    i32.load
                    local.get 11
                    local.get 2
                    i32.store offset=32
                    local.get 8
                    i32.add
                    i32.const 6395
                    local.get 11
                    i32.const 32
                    i32.add
                    call $fn_213
                    br 1 (;@7;)
                  end
                  local.get 6
                  i32.load offset=8
                  i32.load8_u offset=80
                  br_if 1 (;@6;)
                end
                local.get 6
                i32.load offset=24
                local.set 24
                i32.const 0
                br 1 (;@5;)
              end
              local.get 8
              i32.load
              i32.const 12
              i32.sub
              i32.load
              local.get 11
              i32.const 28760
              local.tee 24
              i32.store offset=16
              local.get 8
              i32.add
              i32.const 84103
              local.get 11
              i32.const 16
              i32.add
              call $fn_213
              i32.const 1
            end
            local.get 7
            local.get 8
            local.get 9
            local.get 6
            i32.load offset=16
            local.get 6
            i32.load offset=20
            local.get 3
            local.get 24
            local.get 6
            i32.load offset=28
            local.get 6
            i32.load offset=12
            local.get 7
            i32.load
            i32.load offset=12
            call_indirect (type 21)
            i32.eqz
            br_if 0 (;@4;)
            local.get 8
            i32.load
            i32.const 12
            i32.sub
            i32.load
            local.get 6
            i32.load offset=24
            local.set 1
            local.get 11
            local.get 24
            i32.store offset=4
            local.get 11
            local.get 1
            i32.store
            local.get 8
            i32.add
            i32.const 83820
            local.get 11
            call $fn_213
          end
          local.get 7
          local.get 6
          i32.load
          local.get 6
          i32.const 40
          i32.add
          local.get 6
          i32.load offset=24
          local.get 6
          i32.load offset=28
          local.get 7
          i32.load
          i32.load offset=16
          call_indirect (type 9)
          local.get 11
          i32.const -64
          i32.sub
          global.set 0
          local.get 21
          local.get 5
          i32.load offset=320
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.tee 2
          i32.load offset=300
          local.tee 1
          i32.const 0
          i32.lt_s
          br_if 0 (;@3;)
          local.get 1
          local.get 2
          i32.load offset=88
          i32.ge_s
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=84
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          i32.const 23794
          call $fn_224
          local.get 18
          i32.const 56
          i32.add
          call $fn_209
          drop
          local.get 23
          call $fn_209
          drop
          local.get 18
          i32.const -64
          i32.sub
          global.set 0
          br 1 (;@2;)
        end
        unreachable
      end
      local.get 5
      i32.load offset=676
      local.set 33
      local.get 5
      i32.const 8
      i32.add
      local.set 28
      local.get 5
      local.get 5
      i32.load
      i32.load offset=12
      call_indirect (type 1)
      local.set 24
      i32.const 0
      local.set 9
      global.get 0
      i32.const 224
      i32.sub
      local.tee 12
      global.set 0
      local.get 12
      i32.const 0
      i32.store offset=112
      local.get 12
      i64.const 0
      i64.store offset=104 align=4
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 33
            i32.load offset=12
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 12
            i32.const 216
            i32.add
            local.set 19
            local.get 12
            i32.const 212
            i32.add
            local.set 18
            local.get 12
            i32.const 208
            i32.add
            local.set 21
            local.get 12
            i32.const 160
            i32.add
            local.set 23
            local.get 12
            i32.const 156
            i32.add
            local.set 6
            local.get 12
            i32.const 152
            i32.add
            local.set 11
            loop  ;; label = @5
              local.get 12
              local.get 2
              i32.load offset=8
              i32.store offset=120
              local.get 12
              local.get 2
              v128.load offset=12 align=4
              v128.store offset=124 align=4
              local.get 12
              local.get 2
              i32.load offset=36
              i32.store offset=148
              local.get 12
              local.get 2
              i64.load offset=28 align=4
              i64.store offset=140 align=4
              block  ;; label = @6
                local.get 2
                i32.load offset=40
                local.tee 1
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                i32.const 1853300
                i32.eq
                br_if 0 (;@6;)
                local.get 1
                i32.const 1
                i32.atomic.rmw.add offset=4
                drop
              end
              local.get 11
              local.get 1
              i32.store
              block  ;; label = @6
                local.get 2
                i32.load offset=44
                local.tee 1
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                i32.const 1853300
                i32.eq
                br_if 0 (;@6;)
                local.get 1
                i32.const 1
                i32.atomic.rmw.add offset=4
                drop
              end
              local.get 6
              local.get 1
              i32.store
              block  ;; label = @6
                local.get 2
                i32.load offset=48
                local.tee 1
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                i32.const 1853300
                i32.eq
                br_if 0 (;@6;)
                local.get 1
                i32.const 1
                i32.atomic.rmw.add offset=4
                drop
              end
              local.get 23
              local.get 1
              i32.store
              local.get 12
              local.get 2
              i32.load offset=52
              i32.store offset=164
              local.get 12
              local.get 12
              i32.load offset=120
              i32.store offset=176
              local.get 12
              local.get 12
              v128.load offset=124 align=4
              v128.store offset=180 align=4
              local.get 12
              local.get 12
              i32.load offset=148
              i32.store offset=204
              local.get 12
              local.get 12
              i64.load offset=140 align=4
              i64.store offset=196 align=4
              block  ;; label = @6
                local.get 11
                i32.load
                local.tee 1
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                i32.const 1853300
                i32.eq
                br_if 0 (;@6;)
                local.get 1
                i32.const 1
                i32.atomic.rmw.add offset=4
                drop
              end
              local.get 21
              local.get 1
              i32.store
              block  ;; label = @6
                local.get 6
                i32.load
                local.tee 1
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                i32.const 1853300
                i32.eq
                br_if 0 (;@6;)
                local.get 1
                i32.const 1
                i32.atomic.rmw.add offset=4
                drop
              end
              local.get 18
              local.get 1
              i32.store
              block  ;; label = @6
                local.get 23
                i32.load
                local.tee 1
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                i32.const 1853300
                i32.eq
                br_if 0 (;@6;)
                local.get 1
                i32.const 1
                i32.atomic.rmw.add offset=4
                drop
              end
              local.get 19
              local.get 1
              i32.store
              local.get 12
              local.get 12
              i32.load offset=164
              i32.store offset=220
              local.get 12
              block (result i32)  ;; label = @6
                local.get 12
                i32.load offset=108
                local.tee 1
                local.get 12
                i32.load offset=112
                i32.lt_u
                if  ;; label = @7
                  local.get 1
                  local.get 12
                  i32.load offset=176
                  i32.store
                  local.get 1
                  local.get 12
                  v128.load offset=180 align=4
                  v128.store offset=4 align=4
                  local.get 1
                  local.get 12
                  i64.load offset=196 align=4
                  i64.store offset=20 align=4
                  local.get 1
                  local.get 12
                  i32.load offset=204
                  i32.store offset=28
                  local.get 1
                  i32.const 32
                  i32.add
                  local.get 21
                  call $fn_234
                  drop
                  local.get 1
                  i32.const 36
                  i32.add
                  local.get 18
                  call $fn_234
                  drop
                  local.get 1
                  i32.const 40
                  i32.add
                  local.get 19
                  call $fn_234
                  drop
                  local.get 1
                  local.get 12
                  i32.load offset=220
                  i32.store offset=44
                  local.get 1
                  i32.const 48
                  i32.add
                  br 1 (;@6;)
                end
                block (result i32)  ;; label = @7
                  local.get 12
                  i32.const 176
                  i32.add
                  local.set 8
                  global.get 0
                  i32.const 32
                  i32.sub
                  local.tee 16
                  global.set 0
                  block  ;; label = @8
                    local.get 12
                    i32.const 104
                    i32.add
                    local.tee 17
                    i32.load offset=4
                    local.get 17
                    i32.load
                    local.tee 3
                    i32.sub
                    local.tee 9
                    i32.const 48
                    i32.div_s
                    i32.const 1
                    i32.add
                    local.tee 7
                    i32.const 89478486
                    i32.lt_u
                    if  ;; label = @9
                      local.get 17
                      i32.load offset=8
                      local.set 1
                      local.get 16
                      local.get 17
                      i32.const 8
                      i32.add
                      i32.store offset=28
                      local.get 16
                      i32.const 89478485
                      local.get 1
                      local.get 3
                      i32.sub
                      i32.const 48
                      i32.div_s
                      local.tee 3
                      i32.const 1
                      i32.shl
                      local.tee 1
                      local.get 7
                      local.get 1
                      local.get 7
                      i32.gt_u
                      select
                      local.get 3
                      i32.const 44739242
                      i32.ge_u
                      select
                      local.tee 3
                      if (result i32)  ;; label = @10
                        local.get 3
                        i32.const 89478486
                        i32.ge_u
                        br_if 2 (;@8;)
                        local.get 3
                        i32.const 48
                        i32.mul
                        call $allocate_or_abort_207
                      else
                        i32.const 0
                      end
                      local.tee 1
                      i32.store offset=12
                      local.get 16
                      local.get 1
                      local.get 3
                      i32.const 48
                      i32.mul
                      i32.add
                      i32.store offset=24
                      local.get 16
                      local.get 1
                      local.get 9
                      i32.add
                      local.tee 1
                      i32.store offset=16
                      local.get 1
                      local.get 8
                      i32.load
                      i32.store
                      local.get 1
                      local.get 8
                      v128.load offset=4 align=4
                      v128.store offset=4 align=4
                      local.get 1
                      local.get 8
                      i64.load offset=20 align=4
                      i64.store offset=20 align=4
                      local.get 1
                      local.get 8
                      i32.load offset=28
                      i32.store offset=28
                      local.get 1
                      i32.const 32
                      i32.add
                      local.get 8
                      i32.const 32
                      i32.add
                      call $fn_234
                      drop
                      local.get 1
                      i32.const 36
                      i32.add
                      local.get 8
                      i32.const 36
                      i32.add
                      call $fn_234
                      drop
                      local.get 1
                      i32.const 40
                      i32.add
                      local.get 8
                      i32.const 40
                      i32.add
                      call $fn_234
                      drop
                      local.get 1
                      local.get 8
                      i32.load offset=44
                      i32.store offset=44
                      local.get 16
                      local.get 1
                      i32.const 48
                      i32.add
                      i32.store offset=20
                      local.get 16
                      i32.load offset=16
                      local.get 17
                      i32.load offset=4
                      local.tee 8
                      local.get 17
                      i32.load
                      local.tee 1
                      i32.sub
                      i32.const -48
                      i32.div_s
                      i32.const 48
                      i32.mul
                      i32.add
                      local.set 7
                      local.get 1
                      local.get 8
                      i32.ne
                      if  ;; label = @10
                        local.get 1
                        local.set 9
                        local.get 7
                        local.set 3
                        loop  ;; label = @11
                          local.get 3
                          local.get 9
                          i32.load
                          i32.store
                          local.get 3
                          local.get 9
                          v128.load offset=4 align=4
                          v128.store offset=4 align=4
                          local.get 3
                          local.get 9
                          i64.load offset=20 align=4
                          i64.store offset=20 align=4
                          local.get 3
                          local.get 9
                          i32.load offset=28
                          i32.store offset=28
                          local.get 3
                          i32.const 32
                          i32.add
                          local.get 9
                          i32.const 32
                          i32.add
                          call $fn_234
                          drop
                          local.get 3
                          i32.const 36
                          i32.add
                          local.get 9
                          i32.const 36
                          i32.add
                          call $fn_234
                          drop
                          local.get 3
                          i32.const 40
                          i32.add
                          local.get 9
                          i32.const 40
                          i32.add
                          call $fn_234
                          drop
                          local.get 3
                          local.get 9
                          i32.load offset=44
                          i32.store offset=44
                          local.get 3
                          i32.const 48
                          i32.add
                          local.set 3
                          local.get 9
                          i32.const 48
                          i32.add
                          local.tee 9
                          local.get 8
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        loop  ;; label = @11
                          local.get 1
                          i32.const 40
                          i32.add
                          call $fn_209
                          drop
                          local.get 1
                          i32.const 36
                          i32.add
                          call $fn_209
                          drop
                          local.get 1
                          i32.const 32
                          i32.add
                          call $fn_209
                          drop
                          local.get 1
                          i32.const 48
                          i32.add
                          local.tee 1
                          local.get 8
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        local.get 17
                        i32.load
                        local.set 1
                      end
                      local.get 16
                      local.get 7
                      i32.store offset=16
                      local.get 17
                      local.get 1
                      i32.store offset=4
                      local.get 17
                      local.get 16
                      i32.load offset=16
                      i32.store
                      local.get 16
                      local.get 1
                      i32.store offset=16
                      local.get 17
                      i32.load offset=4
                      local.set 1
                      local.get 17
                      local.get 16
                      i32.load offset=20
                      i32.store offset=4
                      local.get 16
                      local.get 1
                      i32.store offset=20
                      local.get 17
                      i32.load offset=8
                      local.set 1
                      local.get 17
                      local.get 16
                      i32.load offset=24
                      i32.store offset=8
                      local.get 16
                      local.get 1
                      i32.store offset=24
                      local.get 16
                      local.get 16
                      i32.load offset=16
                      i32.store offset=12
                      local.get 17
                      i32.load offset=4
                      local.get 16
                      i32.load offset=16
                      local.tee 3
                      local.get 16
                      i32.load offset=20
                      local.tee 1
                      i32.ne
                      if  ;; label = @10
                        loop  ;; label = @11
                          local.get 16
                          local.get 1
                          i32.const 48
                          i32.sub
                          i32.store offset=20
                          local.get 1
                          i32.const 8
                          i32.sub
                          call $fn_209
                          drop
                          local.get 1
                          i32.const 12
                          i32.sub
                          call $fn_209
                          drop
                          local.get 1
                          i32.const 16
                          i32.sub
                          call $fn_209
                          drop
                          local.get 3
                          local.get 16
                          i32.load offset=20
                          local.tee 1
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 16
                      i32.load offset=12
                      local.tee 1
                      if  ;; label = @10
                        local.get 16
                        i32.load offset=24
                        drop
                        local.get 1
                        call $free
                      end
                      local.get 16
                      i32.const 32
                      i32.add
                      global.set 0
                      br 2 (;@7;)
                    end
                    call $fn_225
                    unreachable
                  end
                  call $fn_237
                  unreachable
                end
              end
              local.tee 3
              i32.store offset=108
              local.get 12
              i32.load offset=104
              local.tee 1
              local.get 3
              local.get 3
              local.get 1
              i32.sub
              i32.const 48
              i32.div_s
              call $fn_3912
              local.get 19
              call $fn_209
              drop
              local.get 18
              call $fn_209
              drop
              local.get 21
              call $fn_209
              drop
              local.get 23
              call $fn_209
              drop
              local.get 6
              call $fn_209
              drop
              local.get 11
              call $fn_209
              drop
              local.get 2
              i32.load
              local.tee 2
              br_if 0 (;@5;)
            end
            local.get 12
            i32.load offset=104
            local.tee 9
            local.get 12
            i32.load offset=108
            i32.eq
            br_if 0 (;@4;)
            local.get 12
            i32.const 216
            i32.add
            local.set 18
            local.get 12
            i32.const 212
            i32.add
            local.set 21
            local.get 12
            i32.const 208
            i32.add
            local.set 23
            local.get 12
            i32.const 196
            i32.add
            local.set 36
            local.get 12
            i32.const 192
            i32.add
            local.set 6
            local.get 12
            i32.const 92
            i32.add
            local.set 39
            local.get 12
            i32.const 88
            i32.add
            local.set 40
            local.get 12
            i32.const 84
            i32.add
            local.set 16
            local.get 12
            i32.const 140
            i32.add
            local.set 26
            local.get 12
            i32.const 136
            i32.add
            local.set 14
            local.get 12
            i32.const 132
            i32.add
            local.set 37
            local.get 12
            i32.const 188
            i32.add
            local.set 17
            loop  ;; label = @5
              local.get 12
              i32.const 176
              i32.add
              local.get 24
              local.get 9
              i32.load
              i32.load offset=28
              local.get 12
              i32.const 100
              i32.add
              i32.const 25711
              call $fn_236
              local.tee 1
              call $fn_3917
              local.get 1
              call $fn_209
              drop
              local.get 12
              i32.const 96
              i32.add
              local.set 19
              block  ;; label = @6
                local.get 17
                i32.load
                local.tee 1
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                i32.const 1853300
                i32.eq
                br_if 0 (;@6;)
                local.get 1
                i32.const 1
                i32.atomic.rmw.add offset=4
                drop
              end
              local.get 19
              local.get 1
              i32.store
              local.get 12
              local.get 9
              i32.load offset=28
              i32.store offset=128
              local.get 12
              local.get 9
              i64.load offset=20 align=4
              i64.store offset=120
              block  ;; label = @6
                local.get 9
                i32.load offset=32
                local.tee 1
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                i32.const 1853300
                i32.eq
                br_if 0 (;@6;)
                local.get 1
                i32.const 1
                i32.atomic.rmw.add offset=4
                drop
              end
              local.get 37
              local.get 1
              i32.store
              block  ;; label = @6
                local.get 9
                i32.load offset=36
                local.tee 1
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                i32.const 1853300
                i32.eq
                br_if 0 (;@6;)
                local.get 1
                i32.const 1
                i32.atomic.rmw.add offset=4
                drop
              end
              local.get 14
              local.get 1
              i32.store
              block  ;; label = @6
                local.get 9
                i32.load offset=40
                local.tee 1
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                i32.const 1853300
                i32.eq
                br_if 0 (;@6;)
                local.get 1
                i32.const 1
                i32.atomic.rmw.add offset=4
                drop
              end
              local.get 26
              local.get 1
              i32.store
              block  ;; label = @6
                local.get 9
                i32.load
                i32.load offset=28
                local.tee 1
                i32.eqz
                br_if 0 (;@6;)
                loop  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 33
                      i32.load offset=8
                      local.tee 7
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 33
                      i32.load offset=4
                      block (result i32)  ;; label = @10
                        local.get 1
                        i32.const 1540483477
                        i32.mul
                        local.tee 2
                        i32.const 24
                        i32.shr_u
                        local.get 2
                        i32.xor
                        i32.const 1540483477
                        i32.mul
                        i32.const 1866966612
                        i32.xor
                        local.tee 2
                        i32.const 13
                        i32.shr_u
                        local.get 2
                        i32.xor
                        i32.const 1540483477
                        i32.mul
                        local.tee 2
                        i32.const 15
                        i32.shr_u
                        local.get 2
                        i32.xor
                        local.tee 11
                        local.get 7
                        i32.const 1
                        i32.sub
                        i32.and
                        local.get 7
                        i32.popcnt
                        i32.const 1
                        i32.gt_u
                        local.tee 3
                        i32.eqz
                        br_if 0 (;@10;)
                        drop
                        local.get 11
                        local.get 7
                        local.get 11
                        i32.gt_u
                        br_if 0 (;@10;)
                        drop
                        local.get 11
                        local.get 7
                        i32.rem_u
                      end
                      local.tee 8
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      local.tee 2
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 2
                      i32.load
                      local.tee 2
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 3
                      i32.eqz
                      if  ;; label = @10
                        local.get 7
                        i32.const 1
                        i32.sub
                        local.set 7
                        loop  ;; label = @11
                          block  ;; label = @12
                            local.get 11
                            local.get 2
                            i32.load offset=4
                            local.tee 3
                            i32.ne
                            if  ;; label = @13
                              local.get 3
                              local.get 7
                              i32.and
                              local.get 8
                              i32.eq
                              br_if 1 (;@12;)
                              br 4 (;@9;)
                            end
                            local.get 2
                            i32.load offset=8
                            local.get 1
                            i32.eq
                            br_if 4 (;@8;)
                          end
                          local.get 2
                          i32.load
                          local.tee 2
                          br_if 0 (;@11;)
                        end
                        br 1 (;@9;)
                      end
                      loop  ;; label = @10
                        block  ;; label = @11
                          local.get 11
                          local.get 2
                          i32.load offset=4
                          local.tee 3
                          i32.ne
                          if  ;; label = @12
                            local.get 3
                            local.get 7
                            i32.ge_u
                            if (result i32)  ;; label = @13
                              local.get 3
                              local.get 7
                              i32.rem_u
                            else
                              local.get 3
                            end
                            local.get 8
                            i32.eq
                            br_if 1 (;@11;)
                            br 3 (;@9;)
                          end
                          local.get 2
                          i32.load offset=8
                          local.get 1
                          i32.eq
                          br_if 3 (;@8;)
                        end
                        local.get 2
                        i32.load
                        local.tee 2
                        br_if 0 (;@10;)
                      end
                    end
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 1
                        i32.load offset=36
                        i32.const 2
                        i32.sub
                        br_table 0 (;@10;) 4 (;@6;) 1 (;@9;)
                      end
                      local.get 12
                      i32.const 72
                      i32.add
                      local.get 24
                      local.get 1
                      i32.load offset=28
                      local.get 12
                      i32.const 68
                      i32.add
                      i32.const 25711
                      call $fn_236
                      local.tee 2
                      call $fn_3917
                      local.get 2
                      call $fn_209
                      drop
                      local.get 12
                      local.get 12
                      i32.load offset=84
                      i32.const 8
                      i32.add
                      i32.store offset=64
                      local.get 19
                      i32.const 38164
                      local.get 12
                      i32.const -64
                      i32.sub
                      call $fn_291
                      local.get 39
                      call $fn_209
                      drop
                      local.get 40
                      call $fn_209
                      drop
                      local.get 16
                      call $fn_209
                      drop
                    end
                    local.get 1
                    i32.load offset=28
                    local.tee 1
                    br_if 1 (;@7;)
                    br 2 (;@6;)
                  end
                end
                local.get 2
                i32.load8_u offset=12
                local.set 1
                local.get 12
                i32.const 172
                i32.add
                local.get 2
                i32.load offset=20
                call $fn_236
                local.set 2
                local.get 12
                i64.const 1
                i64.store offset=76 align=4
                local.get 12
                local.get 1
                i32.store8 offset=72
                local.get 16
                local.get 2
                call $fn_234
                local.set 3
                local.get 40
                i32.const 1853300
                i32.store
                local.get 39
                i32.const 1853300
                i32.store
                local.get 2
                call $fn_209
                drop
                local.get 12
                local.get 12
                i32.load offset=80
                i32.store offset=128
                local.get 12
                local.get 12
                i64.load offset=72 align=4
                i64.store offset=120
                local.get 37
                i32.load
                local.tee 2
                local.get 3
                i32.load
                local.tee 1
                i32.ne
                if  ;; label = @7
                  local.get 37
                  local.get 1
                  i32.store
                  local.get 3
                  local.get 2
                  i32.store
                end
                local.get 14
                i32.load
                local.tee 2
                local.get 40
                i32.load
                local.tee 1
                i32.ne
                if  ;; label = @7
                  local.get 14
                  local.get 1
                  i32.store
                  local.get 40
                  local.get 2
                  i32.store
                end
                local.get 26
                i32.load
                local.tee 2
                local.get 39
                i32.load
                local.tee 1
                i32.ne
                if  ;; label = @7
                  local.get 26
                  local.get 1
                  i32.store
                  local.get 39
                  local.get 2
                  i32.store
                end
                local.get 39
                call $fn_209
                drop
                local.get 40
                call $fn_209
                drop
                local.get 3
                call $fn_209
                drop
              end
              local.get 12
              i32.const 72
              i32.add
              local.tee 8
              i32.const 1853300
              i32.store
              block  ;; label = @6
                local.get 12
                i32.load8_u offset=120
                i32.const 14
                i32.eq
                if  ;; label = @7
                  local.get 12
                  local.get 37
                  i32.load
                  i32.const 8
                  i32.add
                  i32.store offset=48
                  local.get 12
                  i32.const 172
                  i32.add
                  local.tee 3
                  i32.const 106255
                  local.get 12
                  i32.const 48
                  i32.add
                  call $fn_373
                  local.get 8
                  i32.load
                  local.tee 2
                  local.get 3
                  i32.load
                  local.tee 1
                  i32.ne
                  if  ;; label = @8
                    local.get 8
                    local.get 1
                    i32.store
                    local.get 3
                    local.get 2
                    i32.store
                  end
                  local.get 3
                  call $fn_209
                  drop
                  br 1 (;@6;)
                end
                local.get 8
                local.get 37
                call $fn_550
              end
              local.get 28
              i32.load offset=300
              local.tee 1
              i32.const 0
              i32.lt_s
              br_if 2 (;@3;)
              local.get 1
              local.get 28
              i32.load offset=88
              i32.ge_s
              br_if 2 (;@3;)
              local.get 28
              i32.load offset=84
              local.get 1
              i32.const 2
              i32.shl
              i32.add
              i32.const 116187
              call $fn_224
              block  ;; label = @6
                local.get 9
                i32.load8_u offset=4
                i32.const 14
                i32.eq
                if  ;; label = @7
                  local.get 28
                  i32.load offset=4
                  local.tee 1
                  local.get 1
                  i32.load
                  i32.load offset=8
                  call_indirect (type 1)
                  local.get 8
                  i32.load
                  i32.const 8
                  i32.add
                  local.set 7
                  local.get 19
                  i32.load
                  i32.const 8
                  i32.add
                  local.set 3
                  local.get 9
                  i32.load offset=12
                  local.set 2
                  i32.load offset=12
                  i32.load8_u offset=14
                  i32.const 1
                  i32.eq
                  if  ;; label = @8
                    local.get 12
                    local.get 7
                    i32.store offset=8
                    local.get 12
                    local.get 3
                    i32.store offset=4
                    local.get 12
                    local.get 2
                    i32.store
                    local.get 28
                    i32.const 38147
                    local.get 12
                    call $fn_213
                    br 2 (;@6;)
                  end
                  local.get 12
                  local.get 7
                  i32.store offset=24
                  local.get 12
                  local.get 3
                  i32.store offset=20
                  local.get 12
                  local.get 2
                  i32.store offset=16
                  local.get 28
                  i32.const 24541
                  local.get 12
                  i32.const 16
                  i32.add
                  call $fn_213
                  br 1 (;@6;)
                end
                local.get 19
                i32.load
                local.set 2
                local.get 8
                i32.load
                local.set 1
                local.get 12
                local.get 9
                i32.load offset=12
                i32.store offset=32
                local.get 12
                local.get 1
                i32.const 8
                i32.add
                i32.store offset=40
                local.get 12
                local.get 2
                i32.const 8
                i32.add
                i32.store offset=36
                local.get 28
                i32.const 38134
                local.get 12
                i32.const 32
                i32.add
                call $fn_213
              end
              local.get 28
              i32.load offset=300
              local.tee 1
              i32.const 0
              i32.lt_s
              br_if 2 (;@3;)
              local.get 1
              local.get 28
              i32.load offset=88
              i32.ge_s
              br_if 2 (;@3;)
              local.get 28
              i32.load offset=84
              local.get 1
              i32.const 2
              i32.shl
              i32.add
              i32.const 120322
              call $fn_224
              local.get 28
              i32.load offset=300
              local.tee 1
              i32.const 0
              i32.lt_s
              br_if 2 (;@3;)
              local.get 1
              local.get 28
              i32.load offset=88
              i32.ge_s
              br_if 2 (;@3;)
              local.get 28
              i32.load offset=84
              local.get 1
              i32.const 2
              i32.shl
              i32.add
              i32.const 116095
              call $fn_224
              local.get 8
              call $fn_209
              drop
              local.get 26
              call $fn_209
              drop
              local.get 14
              call $fn_209
              drop
              local.get 37
              call $fn_209
              drop
              local.get 19
              call $fn_209
              drop
              local.get 36
              call $fn_209
              drop
              local.get 6
              call $fn_209
              drop
              local.get 17
              call $fn_209
              drop
              local.get 12
              i32.load offset=108
              local.tee 30
              local.get 12
              i32.load offset=104
              local.tee 7
              i32.sub
              local.tee 1
              i32.const 48
              i32.div_s
              local.set 19
              local.get 1
              i32.const 49
              i32.ge_s
              if  ;; label = @6
                local.get 12
                local.get 7
                i32.load
                i32.store offset=176
                local.get 12
                local.get 7
                v128.load offset=4 align=4
                v128.store offset=180 align=4
                local.get 36
                local.get 7
                i32.load offset=28
                i32.store offset=8
                local.get 36
                local.get 7
                i64.load offset=20 align=4
                i64.store align=4
                local.get 23
                local.get 7
                i32.const 32
                i32.add
                call $fn_234
                local.set 41
                local.get 21
                local.get 7
                i32.const 36
                i32.add
                call $fn_234
                local.set 10
                local.get 18
                local.get 7
                i32.const 40
                i32.add
                call $fn_234
                local.set 25
                local.get 12
                local.get 7
                i32.load offset=44
                i32.store offset=220
                local.get 19
                i32.const 2
                i32.sub
                i32.const 1
                i32.shr_u
                local.set 11
                i32.const 0
                local.set 3
                local.get 7
                local.set 1
                loop  ;; label = @7
                  local.get 3
                  i32.const 1
                  i32.shl
                  local.tee 8
                  i32.const 1
                  i32.or
                  local.set 9
                  local.get 1
                  local.get 3
                  i32.const 48
                  i32.mul
                  i32.add
                  local.tee 13
                  i32.const 48
                  i32.add
                  local.set 2
                  block  ;; label = @8
                    local.get 19
                    local.get 8
                    i32.const 2
                    i32.add
                    local.tee 3
                    i32.le_s
                    if  ;; label = @9
                      local.get 9
                      local.set 3
                      br 1 (;@8;)
                    end
                    local.get 3
                    local.get 9
                    local.get 13
                    i32.load offset=92
                    local.get 13
                    i32.load offset=140
                    i32.gt_s
                    local.tee 9
                    select
                    local.set 3
                    local.get 13
                    i32.const 96
                    i32.add
                    local.get 2
                    local.get 9
                    select
                    local.set 2
                  end
                  local.get 1
                  local.get 2
                  i32.load
                  i32.store
                  local.get 1
                  local.get 2
                  v128.load offset=4 align=4
                  v128.store offset=4 align=4
                  local.get 1
                  local.get 2
                  i64.load offset=20 align=4
                  i64.store offset=20 align=4
                  local.get 1
                  local.get 2
                  i32.load offset=28
                  i32.store offset=28
                  local.get 1
                  i32.load offset=32
                  local.tee 8
                  local.get 2
                  i32.load offset=32
                  local.tee 9
                  i32.ne
                  if  ;; label = @8
                    local.get 1
                    local.get 9
                    i32.store offset=32
                    local.get 2
                    local.get 8
                    i32.store offset=32
                  end
                  local.get 1
                  i32.load offset=36
                  local.tee 8
                  local.get 2
                  i32.load offset=36
                  local.tee 9
                  i32.ne
                  if  ;; label = @8
                    local.get 1
                    local.get 9
                    i32.store offset=36
                    local.get 2
                    local.get 8
                    i32.store offset=36
                  end
                  local.get 1
                  i32.load offset=40
                  local.tee 8
                  local.get 2
                  i32.load offset=40
                  local.tee 9
                  i32.ne
                  if  ;; label = @8
                    local.get 1
                    local.get 9
                    i32.store offset=40
                    local.get 2
                    local.get 8
                    i32.store offset=40
                  end
                  local.get 1
                  local.get 2
                  i32.load offset=44
                  i32.store offset=44
                  local.get 2
                  local.set 1
                  local.get 3
                  local.get 11
                  i32.le_s
                  br_if 0 (;@7;)
                end
                block  ;; label = @7
                  local.get 1
                  local.get 30
                  i32.const 48
                  i32.sub
                  local.tee 11
                  i32.eq
                  if  ;; label = @8
                    local.get 1
                    local.get 12
                    i32.load offset=176
                    i32.store
                    local.get 1
                    local.get 12
                    v128.load offset=180 align=4
                    v128.store offset=4 align=4
                    local.get 1
                    local.get 36
                    i32.load offset=8
                    i32.store offset=28
                    local.get 1
                    local.get 36
                    i64.load align=4
                    i64.store offset=20 align=4
                    local.get 1
                    i32.load offset=32
                    local.tee 3
                    local.get 41
                    i32.load
                    local.tee 2
                    i32.ne
                    if  ;; label = @9
                      local.get 1
                      local.get 2
                      i32.store offset=32
                      local.get 41
                      local.get 3
                      i32.store
                    end
                    local.get 1
                    i32.load offset=36
                    local.tee 3
                    local.get 10
                    i32.load
                    local.tee 2
                    i32.ne
                    if  ;; label = @9
                      local.get 1
                      local.get 2
                      i32.store offset=36
                      local.get 10
                      local.get 3
                      i32.store
                    end
                    local.get 1
                    i32.load offset=40
                    local.tee 3
                    local.get 25
                    i32.load
                    local.tee 2
                    i32.ne
                    if  ;; label = @9
                      local.get 1
                      local.get 2
                      i32.store offset=40
                      local.get 25
                      local.get 3
                      i32.store
                    end
                    local.get 1
                    local.get 12
                    i32.load offset=220
                    i32.store offset=44
                    br 1 (;@7;)
                  end
                  local.get 1
                  local.get 11
                  i32.load
                  i32.store
                  local.get 1
                  local.get 30
                  i32.const 44
                  i32.sub
                  local.tee 8
                  v128.load align=4
                  v128.store offset=4 align=4
                  local.get 1
                  local.get 30
                  i32.const 28
                  i32.sub
                  local.tee 20
                  i32.load offset=8
                  i32.store offset=28
                  local.get 1
                  local.get 20
                  i64.load align=4
                  i64.store offset=20 align=4
                  local.get 1
                  i32.load offset=32
                  local.tee 3
                  local.get 30
                  i32.const 16
                  i32.sub
                  local.tee 15
                  i32.load
                  local.tee 2
                  i32.ne
                  if  ;; label = @8
                    local.get 1
                    local.get 2
                    i32.store offset=32
                    local.get 15
                    local.get 3
                    i32.store
                  end
                  local.get 1
                  i32.load offset=36
                  local.tee 3
                  local.get 30
                  i32.const 12
                  i32.sub
                  local.tee 13
                  i32.load
                  local.tee 2
                  i32.ne
                  if  ;; label = @8
                    local.get 1
                    local.get 2
                    i32.store offset=36
                    local.get 13
                    local.get 3
                    i32.store
                  end
                  local.get 1
                  i32.load offset=40
                  local.tee 3
                  local.get 30
                  i32.const 8
                  i32.sub
                  local.tee 19
                  i32.load
                  local.tee 2
                  i32.ne
                  if  ;; label = @8
                    local.get 1
                    local.get 2
                    i32.store offset=40
                    local.get 19
                    local.get 3
                    i32.store
                  end
                  local.get 1
                  local.get 30
                  i32.const 4
                  i32.sub
                  local.tee 9
                  i32.load
                  i32.store offset=44
                  local.get 11
                  local.get 12
                  i32.load offset=176
                  i32.store
                  local.get 8
                  local.get 12
                  v128.load offset=180 align=4
                  v128.store align=4
                  local.get 20
                  local.get 36
                  i64.load align=4
                  i64.store align=4
                  local.get 20
                  local.get 36
                  i32.load offset=8
                  i32.store offset=8
                  local.get 15
                  i32.load
                  local.tee 3
                  local.get 41
                  i32.load
                  local.tee 2
                  i32.ne
                  if  ;; label = @8
                    local.get 15
                    local.get 2
                    i32.store
                    local.get 41
                    local.get 3
                    i32.store
                  end
                  local.get 13
                  i32.load
                  local.tee 3
                  local.get 10
                  i32.load
                  local.tee 2
                  i32.ne
                  if  ;; label = @8
                    local.get 13
                    local.get 2
                    i32.store
                    local.get 10
                    local.get 3
                    i32.store
                  end
                  local.get 19
                  i32.load
                  local.tee 3
                  local.get 25
                  i32.load
                  local.tee 2
                  i32.ne
                  if  ;; label = @8
                    local.get 19
                    local.get 2
                    i32.store
                    local.get 25
                    local.get 3
                    i32.store
                  end
                  local.get 9
                  local.get 12
                  i32.load offset=220
                  i32.store
                  local.get 7
                  local.get 1
                  i32.const 48
                  i32.add
                  local.tee 1
                  local.get 1
                  local.get 7
                  i32.sub
                  i32.const 48
                  i32.div_s
                  call $fn_3912
                end
                local.get 25
                call $fn_209
                drop
                local.get 10
                call $fn_209
                drop
                local.get 41
                call $fn_209
                drop
                local.get 12
                i32.load offset=108
                local.set 30
              end
              local.get 30
              i32.const 8
              i32.sub
              call $fn_209
              drop
              local.get 30
              i32.const 12
              i32.sub
              call $fn_209
              drop
              local.get 30
              i32.const 16
              i32.sub
              call $fn_209
              drop
              local.get 12
              local.get 30
              i32.const 48
              i32.sub
              local.tee 1
              i32.store offset=108
              local.get 12
              i32.load offset=104
              local.tee 9
              local.get 1
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 33
          i32.load offset=16
          if  ;; label = @4
            local.get 33
            i32.load offset=12
            local.tee 2
            if  ;; label = @5
              loop  ;; label = @6
                local.get 2
                i32.load
                local.get 2
                i32.const 48
                i32.add
                call $fn_209
                drop
                local.get 2
                i32.const 44
                i32.add
                call $fn_209
                drop
                local.get 2
                i32.const 40
                i32.add
                call $fn_209
                drop
                local.get 2
                call $free
                local.tee 2
                br_if 0 (;@6;)
              end
            end
            local.get 33
            i32.const 0
            i32.store offset=12
            block  ;; label = @5
              local.get 33
              i32.load offset=8
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.const 2
              i32.shl
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 33
              i32.load offset=4
              i32.const 0
              local.get 1
              memory.fill
            end
            local.get 33
            i32.const 0
            i32.store offset=16
            local.get 12
            i32.load offset=104
            local.set 9
          end
          local.get 9
          if  ;; label = @4
            local.get 9
            local.tee 1
            local.get 12
            i32.load offset=108
            local.tee 2
            i32.ne
            if  ;; label = @5
              loop  ;; label = @6
                local.get 2
                i32.const 8
                i32.sub
                call $fn_209
                drop
                local.get 2
                i32.const 12
                i32.sub
                call $fn_209
                drop
                local.get 2
                i32.const 16
                i32.sub
                call $fn_209
                drop
                local.get 9
                local.get 2
                i32.const 48
                i32.sub
                local.tee 2
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 12
              i32.load offset=104
              local.set 1
            end
            local.get 12
            local.get 9
            i32.store offset=108
            local.get 12
            i32.load offset=112
            drop
            local.get 1
            call $free
          end
          local.get 12
          i32.const 224
          i32.add
          global.set 0
          br 1 (;@2;)
        end
        unreachable
      end
      local.get 5
      local.get 5
      i32.load
      i32.load offset=8
      call_indirect (type 1)
      local.set 1
      local.get 5
      i32.load offset=704
      local.get 1
      i32.load offset=12
      i32.load offset=100
      i32.le_s
      local.set 24
    end
    local.get 35
    call $fn_209
    drop
    local.get 34
    call $fn_209
    drop
    local.get 29
    i32.const 16
    i32.add
    global.set 0
    block  ;; label = @1
      local.get 24
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 0
      local.set 9
      global.get 0
      i32.const 304
      i32.sub
      local.tee 10
      global.set 0
      block  ;; label = @2
        block (result i32)  ;; label = @3
          local.get 4
          if  ;; label = @4
            local.get 4
            i32.load
            br 1 (;@3;)
          end
          local.get 5
          i32.load offset=768
          i32.load offset=72
          i32.load offset=4
          local.tee 0
          i32.const 652
          i32.add
          local.get 0
          i32.load offset=648
          call_indirect (type 1)
        end
        local.tee 25
        i32.eqz
        if  ;; label = @3
          local.get 9
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 5
          i32.load offset=768
          local.tee 1
          i32.load offset=72
          local.tee 0
          i32.load offset=84
          i32.load offset=168
          i32.const 196608
          i32.and
          i32.const 196608
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=16
          i32.load offset=80
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=4
          local.tee 0
          i32.const 2192
          i32.add
          local.get 25
          i32.const 33367
          i32.const 1
          local.get 0
          i32.load offset=2188
          call_indirect (type 6)
        end
        local.get 5
        local.get 5
        i32.load
        i32.load offset=20
        call_indirect (type 1)
        local.set 29
        global.get 0
        i32.const 16
        i32.sub
        local.tee 14
        global.set 0
        local.get 29
        i32.load offset=24
        local.set 0
        block  ;; label = @3
          block  ;; label = @4
            local.get 29
            i32.load offset=40
            local.tee 16
            if  ;; label = @5
              local.get 29
              i32.const 24
              i32.add
              local.set 1
              br 1 (;@4;)
            end
            local.get 0
            i32.eqz
            br_if 1 (;@3;)
            loop  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load
                local.set 2
                local.get 0
                i32.load offset=16
                local.tee 16
                br_if 0 (;@6;)
                local.get 2
                local.tee 0
                br_if 1 (;@5;)
                br 3 (;@3;)
              end
            end
            local.get 0
            local.set 1
            local.get 2
            local.set 0
          end
          local.get 29
          i32.const 192
          i32.add
          local.set 15
          local.get 29
          i32.const 128
          i32.add
          local.set 13
          loop  ;; label = @4
            i32.const 24
            local.set 17
            loop  ;; label = @5
              i32.const 32158
              local.get 29
              i32.load offset=324
              local.get 1
              local.get 17
              i32.add
              local.tee 20
              i32.load8_u offset=1
              select
              local.set 19
              local.get 20
              i32.load offset=8
              local.tee 2
              i32.const 1
              i32.and
              if (result i32)  ;; label = @6
                local.get 14
                i32.const 1
                i32.store offset=12
                local.get 14
                i32.const 8
                i32.add
                local.tee 23
                i32.const 1853300
                i32.store
                local.get 14
                i32.const 4
                i32.add
                local.get 19
                call $fn_236
                local.set 6
                global.get 0
                i32.const 16
                i32.sub
                local.tee 18
                global.set 0
                local.get 13
                i32.load
                local.tee 26
                i32.load offset=12
                i32.const 3
                i32.add
                i32.const -4
                i32.and
                local.tee 24
                i32.const 24
                i32.add
                local.tee 2
                local.get 26
                i32.load offset=8
                i32.gt_s
                if  ;; label = @7
                  local.get 13
                  i32.const 48
                  i32.const 536870936
                  call $fn_604
                  local.get 13
                  i32.load
                  local.tee 26
                  i32.load offset=12
                  i32.const 3
                  i32.add
                  i32.const -4
                  i32.and
                  local.tee 24
                  i32.const 24
                  i32.add
                  local.set 2
                end
                local.get 26
                local.get 24
                i32.store offset=16
                local.get 26
                local.get 2
                i32.store offset=12
                local.get 13
                local.get 13
                i32.load offset=36
                i32.const 1
                i32.add
                i32.store offset=36
                local.get 18
                i32.const 12
                i32.add
                local.set 21
                block  ;; label = @7
                  local.get 20
                  i32.load offset=4
                  local.tee 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  i32.const 1853300
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 2
                  i32.const 1
                  i32.atomic.rmw.add offset=4
                  drop
                end
                local.get 21
                local.get 2
                i32.store
                local.get 20
                i32.load8_u
                local.set 7
                local.get 14
                i32.load offset=12
                local.set 3
                i32.const 858728
                i32.load
                local.set 2
                local.get 18
                i32.const 8
                i32.add
                local.get 23
                call $fn_234
                local.set 11
                local.get 18
                i32.const 4
                i32.add
                local.get 6
                call $fn_234
                local.set 8
                local.get 24
                local.get 26
                i32.add
                local.tee 24
                local.get 2
                i32.store offset=8
                local.get 24
                local.get 3
                i32.store offset=4
                local.get 24
                local.get 7
                i32.store8
                local.get 24
                i32.const 12
                i32.add
                local.get 21
                call $fn_234
                drop
                local.get 24
                i32.const 16
                i32.add
                local.get 11
                call $fn_234
                drop
                local.get 24
                i32.const 20
                i32.add
                local.get 8
                call $fn_234
                drop
                local.get 8
                call $fn_209
                drop
                local.get 11
                call $fn_209
                drop
                local.get 21
                call $fn_209
                drop
                local.get 18
                i32.const 16
                i32.add
                global.set 0
                local.get 6
                call $fn_209
                drop
                local.get 23
                call $fn_209
                drop
                local.get 20
                i32.load offset=8
              else
                local.get 2
              end
              i32.const 2
              i32.and
              if  ;; label = @6
                local.get 14
                i32.const 12
                i32.add
                local.get 20
                i32.load offset=4
                i32.const 8
                i32.add
                call $fn_236
                local.set 18
                local.get 14
                i32.const 2
                i32.store offset=8
                local.get 14
                i32.const 4
                i32.add
                local.tee 21
                i32.const 1853300
                i32.store
                local.get 14
                local.get 19
                call $fn_236
                local.set 23
                global.get 0
                i32.const 16
                i32.sub
                local.tee 19
                global.set 0
                local.get 15
                i32.load
                local.tee 26
                i32.load offset=12
                i32.const 3
                i32.add
                i32.const -4
                i32.and
                local.tee 24
                i32.const 24
                i32.add
                local.tee 2
                local.get 26
                i32.load offset=8
                i32.gt_s
                if  ;; label = @7
                  local.get 15
                  i32.const 48
                  i32.const 536870936
                  call $fn_604
                  local.get 15
                  i32.load
                  local.tee 26
                  i32.load offset=12
                  i32.const 3
                  i32.add
                  i32.const -4
                  i32.and
                  local.tee 24
                  i32.const 24
                  i32.add
                  local.set 2
                end
                local.get 26
                local.get 24
                i32.store offset=16
                local.get 26
                local.get 2
                i32.store offset=12
                local.get 15
                local.get 15
                i32.load offset=36
                i32.const 1
                i32.add
                i32.store offset=36
                local.get 19
                i32.const 12
                i32.add
                local.get 18
                call $fn_234
                local.set 6
                local.get 20
                i32.load8_u
                local.set 7
                local.get 14
                i32.load offset=8
                local.set 3
                i32.const 858728
                i32.load
                local.set 2
                local.get 19
                i32.const 8
                i32.add
                local.get 21
                call $fn_234
                local.set 11
                local.get 19
                i32.const 4
                i32.add
                local.get 23
                call $fn_234
                local.set 8
                local.get 24
                local.get 26
                i32.add
                local.tee 24
                local.get 2
                i32.store offset=8
                local.get 24
                local.get 3
                i32.store offset=4
                local.get 24
                local.get 7
                i32.store8
                local.get 24
                i32.const 12
                i32.add
                local.get 6
                call $fn_234
                drop
                local.get 24
                i32.const 16
                i32.add
                local.get 11
                call $fn_234
                drop
                local.get 24
                i32.const 20
                i32.add
                local.get 8
                call $fn_234
                drop
                local.get 8
                call $fn_209
                drop
                local.get 11
                call $fn_209
                drop
                local.get 6
                call $fn_209
                drop
                local.get 19
                i32.const 16
                i32.add
                global.set 0
                local.get 23
                call $fn_209
                drop
                local.get 21
                call $fn_209
                drop
                local.get 18
                call $fn_209
                drop
              end
              local.get 17
              i32.const 12
              i32.add
              local.tee 17
              local.get 16
              i32.le_s
              br_if 0 (;@5;)
            end
            loop  ;; label = @5
              local.get 0
              local.tee 1
              i32.eqz
              br_if 2 (;@3;)
              local.get 1
              i32.load
              local.set 0
              local.get 1
              i32.load offset=16
              local.tee 16
              i32.eqz
              br_if 0 (;@5;)
            end
            br 0 (;@4;)
          end
          unreachable
        end
        local.get 29
        local.get 29
        i32.load
        i32.load offset=8
        call_indirect (type 0)
        local.get 14
        i32.const 16
        i32.add
        global.set 0
        local.get 5
        i32.const 8
        i32.add
        i32.const 1
        call $fn_3889
        local.get 5
        i32.load offset=320
        i32.const 12
        i32.sub
        i32.load
        local.get 5
        i32.const 320
        i32.add
        i32.add
        i32.const 2
        call $fn_3889
        local.get 10
        local.get 5
        i32.load offset=768
        i32.load offset=16
        i32.store offset=12
        local.get 10
        i32.load offset=12
        i32.load offset=8
        i32.load offset=28
        local.tee 26
        i32.eqz
        if  ;; label = @3
          i32.const 1835116
          local.set 26
        end
        local.get 5
        i32.load offset=660
        i32.load offset=132
        local.set 16
        local.get 10
        i32.const 1
        i32.store8 offset=296
        local.get 10
        i32.const 0
        i32.store offset=292
        local.get 10
        i64.const 281474976710706
        i64.store offset=284 align=4
        local.get 10
        i32.const 1
        i32.store8 offset=282
        local.get 10
        i32.const 257
        i32.store16 offset=280
        local.get 10
        i64.const 0
        i64.store offset=272
        local.get 10
        v128.const i32x4 0x00000000 0xffffffff 0xffffffff 0xffffffff
        v128.store offset=256
        local.get 10
        local.get 5
        i32.load offset=768
        i32.load offset=16
        i32.load offset=8
        i32.load8_u offset=103
        i32.store8 offset=258
        local.get 10
        local.get 5
        i32.const 320
        i32.add
        local.tee 0
        i32.load8_u offset=12
        i32.store8 offset=256
        local.get 10
        i32.const 0
        i32.store offset=252
        local.get 10
        i32.const 236
        i32.add
        local.tee 15
        i32.const 0
        i32.store offset=12
        local.get 15
        i64.const 0
        i64.store offset=4 align=4
        local.get 15
        i32.const 4
        i32.store
        local.get 5
        i32.load offset=1308
        local.set 2
        local.get 10
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=208
        local.get 10
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=192
        local.get 10
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=176
        local.get 10
        local.get 5
        i32.const 16
        i32.add
        i32.store offset=168
        local.get 10
        local.get 0
        local.get 5
        i32.load offset=320
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.const 8
        i32.add
        i32.store offset=172
        local.get 10
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=144
        local.get 10
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=128
        local.get 10
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=112
        block  ;; label = @3
          block  ;; label = @4
            local.get 4
            if  ;; label = @5
              local.get 4
              i32.load8_u offset=4
              local.tee 0
              local.get 0
              i32.const 254
              i32.and
              local.get 5
              i32.load offset=768
              i32.load offset=72
              i32.load offset=84
              i32.load offset=12
              i32.load8_u offset=34
              select
              if  ;; label = @6
                local.get 5
                local.get 5
                local.get 5
                i32.load
                i32.load offset=12
                call_indirect (type 1)
                local.tee 0
                i32.const 0
                i32.const 2
                i32.const 14
                i32.const 45430
                i32.const 0
                i32.const 0
                i32.const 0
                local.get 0
                i32.load
                i32.load offset=52
                call_indirect (type 15)
                i32.store offset=668
              end
              local.get 2
              i32.const 0
              i32.ne
              local.set 31
              local.get 5
              local.get 25
              local.get 16
              i32.const 0
              call $fn_3689
              i32.const 1
              local.set 13
              br 1 (;@4;)
            end
            block  ;; label = @5
              block  ;; label = @6
                local.get 2
                i32.eqz
                if  ;; label = @7
                  local.get 10
                  i32.const 200
                  i32.add
                  local.set 1
                  br 1 (;@6;)
                end
                local.get 2
                i32.load offset=16
                local.set 1
                local.get 2
                i32.load offset=12
                local.set 0
                local.get 10
                i32.const 12
                i32.add
                local.tee 2
                i32.const 0
                i32.const 80
                memory.fill
                i32.const 1
                local.set 31
                local.get 10
                i32.const 1
                i32.store16 offset=108
                local.get 10
                i32.const 100
                i32.store offset=104
                local.get 10
                i64.const 0
                i64.store offset=96 align=4
                local.get 10
                i32.const 1
                i32.store8 offset=92
                local.get 2
                local.get 0
                local.get 1
                call $fn_3278
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    call $fn_6074
                    local.tee 0
                    i32.const 1397445452
                    i32.ne
                    if  ;; label = @9
                      local.get 0
                      i32.const 1196184396
                      i32.ne
                      if  ;; label = @10
                        local.get 0
                        i32.const 1196183618
                        i32.ne
                        br_if 2 (;@8;)
                        local.get 5
                        i32.load offset=768
                        i32.load offset=72
                        i32.load offset=84
                        i32.load8_u offset=170
                        i32.const 1
                        i32.and
                        i32.eqz
                        if  ;; label = @11
                          i32.const 0
                          local.set 31
                          br 4 (;@7;)
                        end
                        local.get 10
                        i32.const 12
                        i32.add
                        local.tee 0
                        local.get 10
                        i32.const 252
                        i32.add
                        call $fn_5097
                        local.get 0
                        call $fn_269
                        local.set 8
                        local.get 0
                        local.get 0
                        call $fn_269
                        local.tee 7
                        call $fn_906
                        local.set 3
                        local.get 10
                        i32.load8_u offset=109
                        br_if 3 (;@7;)
                        local.get 7
                        i32.const 0
                        i32.le_s
                        if  ;; label = @11
                          i32.const 0
                          local.set 31
                          br 4 (;@7;)
                        end
                        i32.const 0
                        local.set 31
                        local.get 5
                        i32.load offset=768
                        i32.load offset=72
                        i32.load offset=84
                        local.tee 11
                        i32.load offset=112
                        local.tee 2
                        local.get 8
                        local.get 11
                        i32.load offset=116
                        local.tee 1
                        call $fn_2703
                        local.tee 0
                        local.get 2
                        local.get 1
                        i32.const 2
                        i32.shl
                        i32.add
                        local.get 0
                        select
                        local.get 11
                        i32.load offset=112
                        local.get 11
                        i32.load offset=116
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.eq
                        br_if 3 (;@7;)
                        local.get 5
                        i32.load offset=768
                        i32.load offset=72
                        i32.load offset=4
                        local.tee 0
                        i32.const 2172
                        i32.add
                        local.get 25
                        local.get 8
                        local.get 3
                        local.get 7
                        local.get 0
                        i32.load offset=2168
                        call_indirect (type 9)
                        local.get 5
                        i32.load offset=768
                        local.get 25
                        i32.const 1
                        i32.const 0
                        i32.const 0
                        i32.const 0
                        call $fn_2723
                        i32.eqz
                        br_if 3 (;@7;)
                        local.get 10
                        i32.load8_u offset=252
                        local.tee 0
                        local.get 0
                        i32.const 254
                        i32.and
                        local.get 5
                        i32.load offset=768
                        i32.load offset=72
                        i32.load offset=84
                        i32.load offset=12
                        i32.load8_u offset=34
                        select
                        if  ;; label = @11
                          local.get 5
                          local.get 5
                          local.get 5
                          i32.load
                          i32.load offset=12
                          call_indirect (type 1)
                          local.tee 0
                          i32.const 0
                          i32.const 2
                          i32.const 14
                          i32.const 45430
                          i32.const 0
                          i32.const 0
                          i32.const 0
                          local.get 0
                          i32.load
                          i32.load offset=52
                          call_indirect (type 15)
                          i32.store offset=668
                        end
                        local.get 5
                        local.get 25
                        local.get 16
                        i32.const 0
                        call $fn_3689
                        i32.const 1
                        local.set 27
                        i32.const 1
                        local.set 31
                        br 3 (;@7;)
                      end
                      local.get 10
                      i32.const 12
                      i32.add
                      local.get 10
                      i32.const 176
                      i32.add
                      local.get 10
                      i32.const 252
                      i32.add
                      i32.const 0
                      call $fn_3694
                      drop
                      br 2 (;@7;)
                    end
                    local.get 10
                    i32.const 12
                    i32.add
                    local.get 10
                    i32.const 112
                    i32.add
                    local.tee 0
                    local.get 10
                    i32.const 252
                    i32.add
                    i32.const 0
                    call $fn_3694
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 10
                    local.get 10
                    i32.const 136
                    i32.add
                    i32.store offset=172
                    local.get 10
                    local.get 0
                    i32.store offset=168
                    br 1 (;@7;)
                  end
                  local.get 10
                  i32.load8_u offset=109
                  i32.eqz
                  if  ;; label = @8
                    local.get 10
                    i32.const 1
                    i32.store8 offset=109
                    local.get 10
                    local.get 10
                    i32.load offset=16
                    i32.store offset=12
                  end
                end
                local.get 10
                i32.load offset=32
                local.set 24
                local.get 10
                i32.const 0
                i32.store offset=32
                i32.const 1
                local.set 13
                local.get 10
                i32.load8_u offset=109
                i32.const 1
                i32.xor
                local.get 24
                if  ;; label = @7
                  block  ;; label = @8
                    local.get 24
                    i32.const 4
                    i32.sub
                    local.tee 18
                    i32.load
                    local.tee 0
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 24
                    local.get 0
                    i32.const 12
                    i32.mul
                    local.tee 0
                    i32.add
                    local.set 1
                    local.get 0
                    i32.const 12
                    i32.sub
                    local.tee 2
                    i32.const 12
                    i32.div_u
                    local.set 0
                    local.get 2
                    i32.const 36
                    i32.ge_u
                    if  ;; label = @9
                      local.get 1
                      i32.const 48
                      i32.sub
                      local.set 21
                      local.get 1
                      i32.const 36
                      i32.sub
                      local.set 23
                      local.get 1
                      i32.const 24
                      i32.sub
                      local.set 6
                      local.get 1
                      i32.const 12
                      i32.sub
                      local.set 11
                      local.get 1
                      local.get 0
                      i32.const 1
                      i32.add
                      local.tee 8
                      i32.const 1073741820
                      i32.and
                      local.tee 17
                      i32.const -12
                      i32.mul
                      i32.add
                      local.set 1
                      loop  ;; label = @10
                        local.get 21
                        local.get 22
                        i32.const -12
                        i32.mul
                        local.tee 0
                        i32.add
                        local.tee 7
                        local.get 0
                        local.get 23
                        i32.add
                        local.tee 3
                        local.get 0
                        local.get 6
                        i32.add
                        local.tee 2
                        local.get 0
                        local.get 11
                        i32.add
                        local.tee 0
                        v128.load32_zero
                        v128.load32_lane 1
                        v128.load32_lane 2
                        v128.load32_lane 3
                        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                        i32x4.ne
                        local.tee 44
                        i32x4.extract_lane 0
                        i32.const 1
                        i32.and
                        if  ;; label = @11
                          local.get 0
                          i32.const 0
                          i32.store
                        end
                        local.get 44
                        i32x4.extract_lane 1
                        i32.const 1
                        i32.and
                        if  ;; label = @11
                          local.get 2
                          i32.const 0
                          i32.store
                        end
                        local.get 44
                        i32x4.extract_lane 2
                        i32.const 1
                        i32.and
                        if  ;; label = @11
                          local.get 3
                          i32.const 0
                          i32.store
                        end
                        local.get 44
                        i32x4.extract_lane 3
                        i32.const 1
                        i32.and
                        if  ;; label = @11
                          local.get 7
                          i32.const 0
                          i32.store
                        end
                        local.get 22
                        i32.const 4
                        i32.add
                        local.tee 22
                        local.get 17
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      local.get 8
                      local.get 17
                      i32.eq
                      br_if 1 (;@8;)
                    end
                    loop  ;; label = @9
                      local.get 1
                      i32.const 12
                      i32.sub
                      local.tee 1
                      i32.load
                      if  ;; label = @10
                        local.get 1
                        i32.const 0
                        i32.store
                      end
                      local.get 1
                      local.get 24
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 18
                  call $free
                end
                local.get 31
                i32.and
                local.set 31
                local.get 27
                br_if 2 (;@4;)
                local.get 10
                i32.const 200
                i32.add
                local.set 1
                local.get 10
                i32.load offset=204
                local.get 10
                i32.load8_u offset=211
                local.tee 0
                local.get 0
                i32.extend8_s
                i32.const 0
                i32.lt_s
                select
                i32.eqz
                br_if 0 (;@6;)
                local.get 5
                i32.load offset=768
                local.set 22
                br 1 (;@5;)
              end
              local.get 5
              i32.load8_u offset=336
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 10
                i32.const 1
                i32.store8 offset=257
              end
              local.get 5
              i32.load offset=768
              i32.load offset=8
              i32.load offset=12
              local.get 10
              i32.load offset=172
              i32.const 0
              local.get 10
              i32.const 256
              i32.add
              local.get 1
              local.get 10
              i32.const 252
              i32.add
              local.get 26
              call $fn_1584
              local.get 5
              i32.load offset=768
              local.set 22
              br_if 0 (;@5;)
              local.get 22
              i32.load offset=72
              i32.load offset=4
              local.tee 0
              i32.const 772
              i32.add
              local.get 25
              local.get 0
              i32.load offset=768
              call_indirect (type 2)
              local.get 15
              i32.load offset=12
              i32.const 0
              i32.gt_s
              if  ;; label = @6
                i32.const 0
                local.set 1
                loop  ;; label = @7
                  local.get 22
                  i32.load offset=72
                  i32.load offset=4
                  local.tee 0
                  i32.const 852
                  i32.add
                  local.get 15
                  i32.load offset=4
                  local.get 1
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.get 0
                  i32.load offset=848
                  call_indirect (type 2)
                  local.get 1
                  i32.const 1
                  i32.add
                  local.tee 1
                  local.get 15
                  i32.load offset=12
                  i32.lt_s
                  br_if 0 (;@7;)
                end
              end
              local.get 9
              i32.const 0
              i32.store
              br 2 (;@3;)
            end
            local.get 10
            i32.load8_u offset=252
            local.tee 0
            local.get 0
            i32.const 254
            i32.and
            local.get 22
            i32.load offset=72
            local.tee 0
            i32.load offset=84
            i32.load offset=12
            i32.load8_u offset=34
            select
            if  ;; label = @5
              local.get 5
              local.get 5
              local.get 5
              i32.load
              i32.load offset=12
              call_indirect (type 1)
              local.tee 0
              i32.const 0
              i32.const 2
              i32.const 14
              i32.const 45430
              i32.const 0
              i32.const 0
              i32.const 0
              local.get 0
              i32.load
              i32.load offset=52
              call_indirect (type 15)
              i32.store offset=668
              local.get 5
              i32.load offset=768
              local.tee 22
              i32.load offset=72
              local.set 0
            end
            local.get 22
            i32.load offset=76
            drop
            local.get 0
            local.get 25
            i32.const 35632
            local.get 1
            local.get 31
            local.get 26
            call $fn_1585
            local.tee 0
            i32.eqz
            if  ;; label = @5
              local.get 5
              i32.load offset=768
              local.tee 2
              i32.load offset=72
              i32.load offset=4
              local.tee 0
              i32.const 772
              i32.add
              local.get 25
              local.get 0
              i32.load offset=768
              call_indirect (type 2)
              local.get 15
              i32.load offset=12
              i32.const 0
              i32.gt_s
              if  ;; label = @6
                i32.const 0
                local.set 1
                loop  ;; label = @7
                  local.get 2
                  i32.load offset=72
                  i32.load offset=4
                  local.tee 0
                  i32.const 852
                  i32.add
                  local.get 15
                  i32.load offset=4
                  local.get 1
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.get 0
                  i32.load offset=848
                  call_indirect (type 2)
                  local.get 1
                  i32.const 1
                  i32.add
                  local.tee 1
                  local.get 15
                  i32.load offset=12
                  i32.lt_s
                  br_if 0 (;@7;)
                end
              end
              local.get 9
              i32.const 0
              i32.store
              br 2 (;@3;)
            end
            local.get 15
            call $fn_238
            local.get 15
            i32.load offset=4
            local.get 15
            i32.load offset=12
            i32.const 2
            i32.shl
            i32.add
            i32.const 4
            i32.sub
            local.get 0
            i32.store
            block  ;; label = @5
              local.get 10
              i32.load offset=180
              local.get 10
              i32.load8_s offset=187
              local.tee 0
              local.get 0
              i32.const 0
              i32.lt_s
              select
              br_if 0 (;@5;)
              local.get 10
              i32.const 0
              i32.store offset=12
              local.get 5
              i32.load offset=768
              i32.load offset=8
              i32.load offset=12
              local.get 10
              i32.load offset=168
              i32.const 1
              local.get 10
              i32.const 256
              i32.add
              local.get 10
              i32.const 176
              i32.add
              local.get 10
              i32.const 12
              i32.add
              local.get 26
              call $fn_1584
              br_if 0 (;@5;)
              local.get 5
              i32.load offset=768
              local.tee 2
              i32.load offset=72
              i32.load offset=4
              local.tee 0
              i32.const 772
              i32.add
              local.get 25
              local.get 0
              i32.load offset=768
              call_indirect (type 2)
              local.get 15
              i32.load offset=12
              i32.const 0
              i32.gt_s
              if  ;; label = @6
                i32.const 0
                local.set 1
                loop  ;; label = @7
                  local.get 2
                  i32.load offset=72
                  i32.load offset=4
                  local.tee 0
                  i32.const 852
                  i32.add
                  local.get 15
                  i32.load offset=4
                  local.get 1
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.get 0
                  i32.load offset=848
                  call_indirect (type 2)
                  local.get 1
                  i32.const 1
                  i32.add
                  local.tee 1
                  local.get 15
                  i32.load offset=12
                  i32.lt_s
                  br_if 0 (;@7;)
                end
              end
              local.get 9
              i32.const 0
              i32.store
              br 2 (;@3;)
            end
            local.get 5
            i32.load offset=768
            local.tee 1
            i32.load offset=72
            local.get 1
            i32.load offset=76
            drop
            local.get 25
            i32.const 35633
            local.get 10
            i32.const 176
            i32.add
            local.get 31
            local.get 26
            call $fn_1585
            local.tee 0
            i32.eqz
            if  ;; label = @5
              local.get 5
              i32.load offset=768
              local.tee 2
              i32.load offset=72
              i32.load offset=4
              local.tee 0
              i32.const 772
              i32.add
              local.get 25
              local.get 0
              i32.load offset=768
              call_indirect (type 2)
              local.get 15
              i32.load offset=12
              i32.const 0
              i32.gt_s
              if  ;; label = @6
                i32.const 0
                local.set 1
                loop  ;; label = @7
                  local.get 2
                  i32.load offset=72
                  i32.load offset=4
                  local.tee 0
                  i32.const 852
                  i32.add
                  local.get 15
                  i32.load offset=4
                  local.get 1
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.get 0
                  i32.load offset=848
                  call_indirect (type 2)
                  local.get 1
                  i32.const 1
                  i32.add
                  local.tee 1
                  local.get 15
                  i32.load offset=12
                  i32.lt_s
                  br_if 0 (;@7;)
                end
              end
              local.get 9
              i32.const 0
              i32.store
              br 2 (;@3;)
            end
            local.get 15
            call $fn_238
            local.get 15
            i32.load offset=4
            local.get 15
            i32.load offset=12
            i32.const 2
            i32.shl
            i32.add
            i32.const 4
            i32.sub
            local.get 0
            i32.store
            local.get 5
            local.get 25
            local.get 16
            i32.const 1
            call $fn_3689
            local.get 5
            i32.const 1104
            i32.add
            local.set 8
            block  ;; label = @5
              local.get 5
              i32.load offset=768
              i32.load offset=72
              i32.load offset=84
              i32.load8_u offset=169
              i32.const 8
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 8
              i32.load offset=24
              local.set 1
              block  ;; label = @6
                block  ;; label = @7
                  local.get 8
                  i32.load offset=40
                  local.tee 2
                  if  ;; label = @8
                    local.get 8
                    i32.const 24
                    i32.add
                    local.set 0
                    br 1 (;@7;)
                  end
                  i32.const 0
                  local.set 13
                  local.get 1
                  i32.eqz
                  br_if 1 (;@6;)
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 1
                      i32.load
                      local.set 3
                      local.get 1
                      i32.load offset=16
                      local.tee 2
                      br_if 0 (;@9;)
                      local.get 3
                      local.tee 1
                      br_if 1 (;@8;)
                      br 3 (;@6;)
                    end
                  end
                  local.get 1
                  local.set 0
                  local.get 3
                  local.set 1
                end
                i32.const 0
                local.set 13
                loop  ;; label = @7
                  i32.const 24
                  local.set 22
                  loop  ;; label = @8
                    local.get 8
                    i32.load offset=4
                    i32.load offset=768
                    i32.load offset=72
                    i32.load offset=4
                    local.tee 7
                    i32.const 2672
                    i32.add
                    local.get 25
                    local.get 13
                    local.get 0
                    local.get 22
                    i32.add
                    local.tee 3
                    i32.load offset=12
                    i32.const 8
                    i32.add
                    local.get 7
                    i32.load offset=2668
                    call_indirect (type 6)
                    local.get 3
                    local.get 13
                    i32.store offset=36
                    local.get 13
                    i32.const 1
                    i32.add
                    local.set 13
                    local.get 22
                    i32.const 40
                    i32.add
                    local.tee 22
                    local.get 2
                    i32.le_s
                    br_if 0 (;@8;)
                  end
                  loop  ;; label = @8
                    local.get 1
                    local.tee 0
                    i32.eqz
                    br_if 2 (;@6;)
                    local.get 1
                    i32.load
                    local.set 1
                    local.get 0
                    i32.load offset=16
                    local.tee 2
                    i32.eqz
                    br_if 0 (;@8;)
                  end
                  br 0 (;@7;)
                end
                unreachable
              end
              local.get 8
              i32.load offset=104
              local.set 0
              block  ;; label = @6
                local.get 8
                i32.load offset=120
                local.tee 1
                if  ;; label = @7
                  local.get 8
                  i32.const 104
                  i32.add
                  local.set 2
                  br 1 (;@6;)
                end
                local.get 0
                i32.eqz
                br_if 1 (;@5;)
                local.get 0
                local.set 2
                loop  ;; label = @7
                  local.get 2
                  i32.load
                  local.set 0
                  local.get 2
                  i32.load offset=16
                  local.tee 1
                  br_if 1 (;@6;)
                  local.get 0
                  local.tee 2
                  br_if 0 (;@7;)
                end
                br 1 (;@5;)
              end
              loop  ;; label = @6
                i32.const 24
                local.set 22
                loop  ;; label = @7
                  local.get 8
                  i32.load offset=4
                  i32.load offset=768
                  i32.load offset=72
                  i32.load offset=4
                  local.tee 7
                  i32.const 2672
                  i32.add
                  local.get 25
                  local.get 13
                  local.get 2
                  local.get 22
                  i32.add
                  local.tee 3
                  i32.load offset=12
                  i32.const 8
                  i32.add
                  local.get 7
                  i32.load offset=2668
                  call_indirect (type 6)
                  local.get 3
                  local.get 13
                  i32.store offset=36
                  local.get 13
                  i32.const 1
                  i32.add
                  local.set 13
                  local.get 22
                  i32.const 40
                  i32.add
                  local.tee 22
                  local.get 1
                  i32.le_s
                  br_if 0 (;@7;)
                end
                local.get 0
                i32.eqz
                br_if 1 (;@5;)
                loop  ;; label = @7
                  local.get 0
                  i32.load
                  local.set 3
                  local.get 0
                  i32.load offset=16
                  local.tee 1
                  if  ;; label = @8
                    local.get 0
                    local.set 2
                    local.get 3
                    local.set 0
                    br 2 (;@6;)
                  end
                  local.get 3
                  local.tee 0
                  br_if 0 (;@7;)
                end
              end
            end
            block  ;; label = @5
              local.get 5
              i32.load offset=768
              local.tee 1
              i32.load offset=72
              local.tee 0
              i32.load offset=84
              i32.load8_u offset=169
              i32.const 4
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=4
              local.tee 0
              i32.const 132
              i32.add
              local.get 25
              i32.const 0
              i32.const 39387
              local.get 0
              i32.load offset=128
              call_indirect (type 6)
              local.get 5
              i32.load offset=768
              local.set 1
              local.get 5
              i32.load8_u offset=334
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 1
              i32.load offset=72
              i32.load offset=4
              local.tee 0
              i32.const 152
              i32.add
              local.get 25
              i32.const 0
              i32.const 1
              i32.const 28740
              local.get 0
              i32.load offset=148
              call_indirect (type 9)
              local.get 5
              i32.load offset=768
              local.set 1
            end
            local.get 1
            i32.load offset=72
            i32.load offset=4
            local.tee 0
            i32.const 2152
            i32.add
            local.get 25
            local.get 0
            i32.load offset=2148
            call_indirect (type 2)
            i32.const 0
            local.set 13
            local.get 5
            i32.load offset=768
            local.get 25
            local.get 31
            local.get 26
            local.get 10
            i32.const 168
            i32.add
            local.get 10
            i32.const 176
            i32.add
            call $fn_2723
            br_if 0 (;@4;)
            local.get 5
            i32.load offset=768
            local.tee 2
            i32.load offset=72
            i32.load offset=4
            local.tee 0
            i32.const 772
            i32.add
            local.get 25
            local.get 0
            i32.load offset=768
            call_indirect (type 2)
            local.get 15
            i32.load offset=12
            i32.const 0
            i32.gt_s
            if  ;; label = @5
              i32.const 0
              local.set 1
              loop  ;; label = @6
                local.get 2
                i32.load offset=72
                i32.load offset=4
                local.tee 0
                i32.const 852
                i32.add
                local.get 15
                i32.load offset=4
                local.get 1
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.get 0
                i32.load offset=848
                call_indirect (type 2)
                local.get 1
                i32.const 1
                i32.add
                local.tee 1
                local.get 15
                i32.load offset=12
                i32.lt_s
                br_if 0 (;@6;)
              end
            end
            local.get 9
            i32.const 0
            i32.store
            br 1 (;@3;)
          end
          local.get 5
          i32.const 1104
          i32.add
          local.set 8
          local.get 5
          i32.load offset=768
          i32.load offset=72
          i32.load offset=84
          local.set 0
          block  ;; label = @4
            local.get 13
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.load offset=168
              i32.const 2048
              i32.and
              br_if 1 (;@4;)
            end
            local.get 8
            i32.load offset=24
            local.set 1
            block  ;; label = @5
              block  ;; label = @6
                local.get 8
                i32.load offset=40
                local.tee 2
                if  ;; label = @7
                  local.get 8
                  i32.const 24
                  i32.add
                  local.set 0
                  br 1 (;@6;)
                end
                local.get 1
                i32.eqz
                br_if 1 (;@5;)
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 1
                    i32.load
                    local.set 3
                    local.get 1
                    i32.load offset=16
                    local.tee 2
                    br_if 0 (;@8;)
                    local.get 3
                    local.tee 1
                    br_if 1 (;@7;)
                    br 3 (;@5;)
                  end
                end
                local.get 1
                local.set 0
                local.get 3
                local.set 1
              end
              loop  ;; label = @6
                i32.const 24
                local.set 22
                loop  ;; label = @7
                  local.get 0
                  local.get 22
                  i32.add
                  local.tee 7
                  local.get 8
                  i32.load offset=4
                  i32.load offset=768
                  i32.load offset=72
                  i32.load offset=4
                  local.tee 3
                  i32.const 1952
                  i32.add
                  local.get 25
                  local.get 7
                  i32.load offset=12
                  i32.const 8
                  i32.add
                  local.get 3
                  i32.load offset=1948
                  call_indirect (type 5)
                  i32.store offset=36
                  local.get 22
                  i32.const 40
                  i32.add
                  local.tee 22
                  local.get 2
                  i32.le_s
                  br_if 0 (;@7;)
                end
                loop  ;; label = @7
                  local.get 1
                  local.tee 0
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 1
                  i32.load
                  local.set 1
                  local.get 0
                  i32.load offset=16
                  local.tee 2
                  i32.eqz
                  br_if 0 (;@7;)
                end
                br 0 (;@6;)
              end
              unreachable
            end
            local.get 8
            i32.load offset=104
            local.set 0
            block  ;; label = @5
              local.get 8
              i32.load offset=120
              local.tee 1
              if  ;; label = @6
                local.get 8
                i32.const 104
                i32.add
                local.set 2
                br 1 (;@5;)
              end
              local.get 0
              i32.eqz
              br_if 1 (;@4;)
              local.get 0
              local.set 2
              loop  ;; label = @6
                local.get 2
                i32.load
                local.set 0
                local.get 2
                i32.load offset=16
                local.tee 1
                br_if 1 (;@5;)
                local.get 0
                local.tee 2
                br_if 0 (;@6;)
              end
              br 1 (;@4;)
            end
            loop  ;; label = @5
              i32.const 24
              local.set 22
              loop  ;; label = @6
                local.get 2
                local.get 22
                i32.add
                local.tee 7
                local.get 8
                i32.load offset=4
                i32.load offset=768
                i32.load offset=72
                i32.load offset=4
                local.tee 3
                i32.const 1952
                i32.add
                local.get 25
                local.get 7
                i32.load offset=12
                i32.const 8
                i32.add
                local.get 3
                i32.load offset=1948
                call_indirect (type 5)
                i32.store offset=36
                local.get 22
                i32.const 40
                i32.add
                local.tee 22
                local.get 1
                i32.le_s
                br_if 0 (;@6;)
              end
              local.get 0
              i32.eqz
              br_if 1 (;@4;)
              loop  ;; label = @6
                local.get 0
                i32.load
                local.set 3
                local.get 0
                i32.load offset=16
                local.tee 1
                if  ;; label = @7
                  local.get 0
                  local.set 2
                  local.get 3
                  local.set 0
                  br 2 (;@5;)
                end
                local.get 3
                local.tee 0
                br_if 0 (;@6;)
              end
            end
          end
          local.get 15
          i32.load offset=12
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            local.get 5
            i32.load offset=768
            local.set 2
            i32.const 0
            local.set 1
            loop  ;; label = @5
              local.get 2
              i32.load offset=72
              i32.load offset=4
              local.tee 0
              i32.const 852
              i32.add
              local.get 15
              i32.load offset=4
              local.get 1
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.get 0
              i32.load offset=848
              call_indirect (type 2)
              local.get 1
              i32.const 1
              i32.add
              local.tee 1
              local.get 15
              i32.load offset=12
              i32.lt_s
              br_if 0 (;@5;)
            end
          end
          local.get 4
          i32.const 0
          i32.ne
          local.get 31
          i32.or
          i32.eqz
          if  ;; label = @4
            local.get 5
            i32.load offset=768
            i32.load offset=16
            i32.load offset=8
            i32.load offset=56
            local.tee 0
            i32.eqz
            if  ;; label = @5
              local.get 10
              i32.const 12
              i32.add
              local.get 10
              i32.load offset=168
              call $fn_3930
              local.get 10
              i32.load8_s offset=187
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 10
                i32.load offset=184
                drop
                local.get 10
                i32.load offset=176
                call $free
              end
              local.get 10
              local.get 10
              i64.load offset=12 align=4
              i64.store offset=176
              local.get 10
              local.get 10
              i32.load offset=20
              i32.store offset=184
              local.get 10
              i32.const 12
              i32.add
              local.get 10
              i32.load offset=172
              call $fn_3930
              local.get 10
              i32.load8_s offset=211
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 10
                i32.load offset=208
                drop
                local.get 10
                i32.load offset=200
                call $free
              end
              local.get 10
              local.get 10
              i64.load offset=12 align=4
              i64.store offset=200 align=4
              local.get 10
              local.get 10
              i32.load offset=20
              i32.store offset=208
            end
            local.get 10
            i32.const 176
            i32.add
            local.set 8
            local.get 0
            i32.eqz
            local.set 3
            local.get 10
            i32.const 256
            i32.add
            local.set 2
            global.get 0
            i32.const 2176
            i32.sub
            local.tee 6
            global.set 0
            block  ;; label = @5
              local.get 5
              i32.load offset=768
              i32.load offset=16
              i32.load offset=80
              i32.eqz
              br_if 0 (;@5;)
              local.get 6
              i32.const 2172
              i32.add
              local.get 5
              i32.load offset=656
              local.tee 0
              i32.load offset=136
              local.get 0
              i32.load offset=140
              i32.const 2
              i32.shl
              i32.const 14
              i32.const 0
              call $fn_687
              local.get 5
              i32.load offset=660
              local.set 1
              local.get 5
              i32.load offset=768
              i32.load offset=8
              local.set 0
              global.get 0
              i32.const 176
              i32.sub
              local.tee 7
              global.set 0
              local.get 7
              i32.const 0
              i32.store offset=172
              local.get 7
              i64.const 292057776128
              i64.store offset=164 align=4
              local.get 7
              local.get 7
              i32.const 24
              i32.add
              i32.store offset=160
              local.get 7
              i64.const 0
              i64.store offset=12 align=4
              local.get 7
              local.get 7
              i32.const 160
              i32.add
              i32.store offset=8
              local.get 7
              i32.const 1845816
              i32.store offset=4
              local.get 7
              i32.const 20
              i32.add
              local.tee 4
              i32.const 1853300
              i32.store
              local.get 7
              i32.const 4
              i32.add
              local.get 1
              local.get 0
              call $fn_6211
              local.get 7
              i32.load offset=16
              if  ;; label = @6
                local.get 7
                i32.load offset=8
                local.get 7
                i32.const 12
                i32.add
                call $fn_645
                local.get 7
                i64.const 0
                i64.store offset=12 align=4
              end
              local.get 6
              i32.const 2168
              i32.add
              block  ;; label = @6
                local.get 4
                i32.load
                local.tee 1
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                i32.const 1853300
                i32.eq
                br_if 0 (;@6;)
                local.get 1
                i32.const 1
                i32.atomic.rmw.add offset=4
                drop
              end
              local.get 1
              i32.store
              local.get 7
              i32.const 1845816
              i32.store offset=4
              local.get 4
              call $fn_209
              drop
              local.get 7
              i32.load8_u offset=168
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 7
                i32.load offset=160
                call $free_if_nonzero_208
              end
              local.get 7
              i32.const 176
              i32.add
              global.set 0
              block  ;; label = @6
                local.get 5
                i32.load offset=768
                i32.load offset=72
                local.tee 0
                i32.load offset=84
                i32.load8_u offset=170
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 6
                  i32.const 0
                  i32.store offset=24
                  local.get 0
                  i32.load offset=4
                  local.tee 0
                  i32.const 1712
                  i32.add
                  local.get 25
                  i32.const 34625
                  local.get 6
                  i32.const 24
                  i32.add
                  local.get 0
                  i32.load offset=1708
                  call_indirect (type 6)
                  local.get 6
                  i32.load offset=24
                  i32.const 0
                  i32.le_s
                  br_if 1 (;@6;)
                  local.get 6
                  i64.const 0
                  i64.store offset=56
                  local.get 6
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=40 align=8
                  local.get 6
                  i32.const 2100
                  i32.add
                  local.get 6
                  i32.const 40
                  i32.add
                  call $fn_2655
                  local.tee 8
                  i32.const 13
                  call $fn_734
                  local.get 8
                  i32.const 1196183618
                  call $fn_734
                  local.get 8
                  i32.load offset=48
                  local.tee 0
                  i32.const 4
                  i32.add
                  local.tee 1
                  local.get 8
                  i32.load offset=44
                  i32.gt_u
                  if  ;; label = @8
                    local.get 8
                    i32.const 36
                    i32.add
                    local.get 1
                    call $fn_247
                  end
                  local.get 8
                  local.get 1
                  i32.store offset=48
                  local.get 8
                  i32.load offset=40
                  local.get 0
                  i32.add
                  local.get 10
                  i32.load offset=252 align=1
                  i32.store align=1
                  local.get 6
                  i64.const 8796093022208
                  i64.store offset=40
                  i32.const 0
                  local.set 4
                  local.get 6
                  i32.load offset=24
                  local.tee 2
                  i32.const 2049
                  i32.ge_u
                  if  ;; label = @8
                    local.get 6
                    local.get 2
                    i32.const 2
                    call $fn_313
                    local.tee 4
                    i32.store offset=40
                    local.get 6
                    local.get 2
                    i32.store offset=44
                    local.get 6
                    i32.load offset=24
                    local.set 2
                  end
                  local.get 5
                  i32.load offset=768
                  i32.load offset=72
                  i32.load offset=4
                  local.tee 0
                  i32.const 1672
                  i32.add
                  local.get 25
                  local.get 2
                  local.get 6
                  i32.const 24
                  i32.add
                  local.get 6
                  i32.const 12
                  i32.add
                  local.get 4
                  local.get 6
                  i32.const 48
                  i32.add
                  local.tee 3
                  local.get 4
                  select
                  local.get 0
                  i32.load offset=1668
                  call_indirect (type 11)
                  local.get 8
                  local.get 6
                  i32.load offset=12
                  call $fn_734
                  local.get 8
                  local.get 6
                  i32.load offset=24
                  call $fn_734
                  local.get 6
                  i32.load offset=40
                  local.set 7
                  local.get 6
                  i32.load offset=24
                  local.tee 22
                  i32.const 3
                  i32.add
                  local.tee 2
                  i32.const -4
                  i32.and
                  local.tee 1
                  local.get 8
                  i32.load offset=48
                  local.tee 0
                  i32.add
                  local.tee 4
                  local.get 8
                  i32.load offset=44
                  i32.gt_u
                  if  ;; label = @8
                    local.get 8
                    i32.const 36
                    i32.add
                    local.get 4
                    call $fn_247
                  end
                  local.get 8
                  local.get 4
                  i32.store offset=48
                  local.get 8
                  i32.load offset=40
                  local.get 0
                  i32.add
                  local.set 4
                  local.get 1
                  local.get 22
                  i32.ne
                  if  ;; label = @8
                    local.get 4
                    local.get 2
                    i32.const -4
                    i32.and
                    i32.add
                    i32.const 4
                    i32.sub
                    i32.const 0
                    i32.store
                  end
                  block  ;; label = @8
                    local.get 22
                    i32.eqz
                    local.tee 0
                    br_if 0 (;@8;)
                    local.get 0
                    br_if 0 (;@8;)
                    local.get 4
                    local.get 7
                    local.get 3
                    local.get 7
                    select
                    local.get 22
                    memory.copy
                  end
                  local.get 6
                  i32.const 36
                  i32.add
                  local.get 8
                  i32.const 36
                  i32.add
                  call $via_picture_serialize_2656
                  local.get 5
                  i32.load offset=768
                  i32.load offset=16
                  i32.load offset=80
                  local.tee 0
                  local.get 6
                  i32.load offset=2172
                  local.get 6
                  i32.load offset=36
                  local.get 6
                  i32.const 2168
                  i32.add
                  local.get 0
                  i32.load
                  i32.load offset=16
                  call_indirect (type 6)
                  block  ;; label = @8
                    local.get 6
                    i32.load offset=36
                    local.tee 1
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 1
                    i32.const -1
                    i32.atomic.rmw.add
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 1
                    i32.load offset=4
                    local.tee 0
                    if  ;; label = @9
                      local.get 1
                      i32.load offset=12
                      local.get 1
                      i32.load offset=8
                      local.get 0
                      call_indirect (type 2)
                    end
                    local.get 1
                    call $free
                  end
                  local.get 6
                  i32.load offset=40
                  local.set 0
                  local.get 6
                  i32.const 0
                  i32.store offset=40
                  local.get 0
                  if  ;; label = @8
                    local.get 0
                    call $free_if_nonzero_208
                  end
                  local.get 8
                  call $fn_2117
                  drop
                  br 1 (;@6;)
                end
                local.get 6
                i32.const 0
                i32.store offset=60
                local.get 6
                i32.const 1
                i32.store offset=52
                local.get 6
                i64.const 0
                i64.store offset=44 align=4
                local.get 6
                local.get 2
                i32.store offset=40
                local.get 6
                local.get 5
                i32.load8_u offset=334
                i32.store8 offset=56
                local.get 6
                i32.const 24
                i32.add
                local.get 5
                i32.load offset=660
                i32.load offset=132
                i32.const 8
                i32.add
                call $fn_1426
                local.get 6
                i64.const 0
                i64.store offset=12 align=4
                local.get 6
                i32.const 0
                i32.store offset=20
                local.get 6
                i32.const 44
                i32.add
                local.set 1
                local.get 6
                i32.load offset=24
                local.get 6
                i32.load offset=12
                i32.ne
                if  ;; label = @7
                  loop  ;; label = @8
                    local.get 6
                    i32.const 2100
                    i32.add
                    local.get 6
                    i32.const 24
                    i32.add
                    local.tee 0
                    call $fn_1166
                    local.get 6
                    local.get 6
                    i32.load offset=2100
                    i32.store offset=36
                    local.get 1
                    local.get 6
                    i32.const 36
                    i32.add
                    call $via_typeface_provider_register_font_3687
                    local.get 0
                    call $fn_1165
                    local.get 6
                    i32.load offset=24
                    local.get 6
                    i32.load offset=12
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 6
                i32.const 24
                i32.add
                local.get 5
                i32.load offset=660
                i32.load offset=132
                i32.const 24
                i32.add
                call $fn_1426
                local.get 6
                i64.const 0
                i64.store offset=12 align=4
                local.get 6
                i32.const 0
                i32.store offset=20
                local.get 6
                i32.load offset=24
                local.get 6
                i32.load offset=12
                i32.ne
                if  ;; label = @7
                  loop  ;; label = @8
                    local.get 6
                    i32.const 2100
                    i32.add
                    local.get 6
                    i32.const 24
                    i32.add
                    local.tee 0
                    call $fn_1166
                    local.get 6
                    local.get 6
                    i32.load offset=2100
                    i32.store offset=36
                    local.get 1
                    local.get 6
                    i32.const 36
                    i32.add
                    call $via_typeface_provider_register_font_3687
                    local.get 0
                    call $fn_1165
                    local.get 6
                    i32.load offset=24
                    local.get 6
                    i32.load offset=12
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                global.get 0
                i32.const 96
                i32.sub
                local.tee 22
                global.set 0
                local.get 22
                i64.const 0
                i64.store offset=16
                local.get 22
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store align=8
                local.get 22
                i32.const 28
                i32.add
                local.get 22
                call $fn_2655
                local.tee 11
                i32.const 13
                call $fn_734
                local.get 11
                i32.const 1397445452
                i32.const 1196184396
                local.get 3
                select
                call $fn_734
                block  ;; label = @7
                  local.get 8
                  i32.load offset=12
                  local.tee 1
                  local.get 8
                  i32.load offset=16
                  local.tee 0
                  i32.ne
                  if  ;; label = @8
                    local.get 11
                    local.get 1
                    local.get 0
                    local.get 1
                    i32.sub
                    call $fn_1558
                    br 1 (;@7;)
                  end
                  local.get 11
                  local.get 8
                  i32.load
                  local.get 8
                  local.get 8
                  i32.load8_s offset=11
                  local.tee 1
                  i32.const 0
                  i32.lt_s
                  local.tee 0
                  select
                  local.get 8
                  i32.load offset=4
                  local.get 1
                  local.get 0
                  select
                  call $fn_1558
                end
                local.get 11
                i32.const 36
                i32.add
                local.set 7
                local.get 11
                i32.load offset=48
                local.tee 0
                i32.const 4
                i32.add
                local.tee 1
                local.get 11
                i32.load offset=44
                i32.gt_u
                if  ;; label = @7
                  local.get 7
                  local.get 1
                  call $fn_247
                end
                local.get 11
                local.get 1
                i32.store offset=48
                local.get 11
                i32.load offset=40
                local.get 0
                i32.add
                local.get 10
                i32.load offset=252 align=1
                i32.store align=1
                block  ;; label = @7
                  local.get 8
                  i32.load offset=36
                  local.tee 1
                  local.get 8
                  i32.load offset=40
                  local.tee 0
                  i32.ne
                  if  ;; label = @8
                    local.get 11
                    local.get 1
                    local.get 0
                    local.get 1
                    i32.sub
                    call $fn_1558
                    br 1 (;@7;)
                  end
                  local.get 11
                  local.get 8
                  i32.load offset=24
                  local.get 8
                  i32.const 24
                  i32.add
                  local.get 8
                  i32.load8_s offset=35
                  local.tee 1
                  i32.const 0
                  i32.lt_s
                  local.tee 0
                  select
                  local.get 8
                  i32.load offset=28
                  local.get 1
                  local.get 0
                  select
                  call $fn_1558
                end
                local.get 11
                i32.load offset=48
                local.tee 0
                i32.const 4
                i32.add
                local.tee 1
                local.get 11
                i32.load offset=44
                i32.gt_u
                if  ;; label = @7
                  local.get 7
                  local.get 1
                  call $fn_247
                end
                local.get 6
                i32.const 2100
                i32.add
                local.get 11
                local.get 1
                i32.store offset=48
                local.get 11
                i32.load offset=40
                local.get 0
                i32.add
                local.get 10
                i32.load offset=252 align=1
                i32.store align=1
                local.get 11
                local.get 6
                i32.const 40
                i32.add
                local.tee 8
                i32.const 0
                i32.ne
                call $fn_734
                block  ;; label = @7
                  local.get 8
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 11
                  local.get 8
                  i32.load
                  i32.const 0
                  i32.ne
                  call $fn_734
                  local.get 8
                  i32.load
                  local.tee 0
                  if  ;; label = @8
                    local.get 11
                    local.get 0
                    i32.load8_u offset=3
                    call $fn_734
                    local.get 11
                    local.get 8
                    i32.load
                    i32.load8_u
                    call $fn_734
                    local.get 11
                    local.get 8
                    i32.load
                    i32.load8_u offset=1
                    call $fn_734
                    local.get 11
                    local.get 8
                    i32.load
                    i32.load8_u offset=35
                    call $fn_734
                  end
                  local.get 11
                  local.get 8
                  i32.load offset=8
                  call $fn_734
                  local.get 8
                  i32.load offset=8
                  local.tee 0
                  if  ;; label = @8
                    local.get 8
                    i32.load offset=4
                    local.tee 4
                    local.get 0
                    i32.const 12
                    i32.mul
                    i32.add
                    local.set 2
                    loop  ;; label = @9
                      local.get 11
                      local.get 4
                      i32.load
                      local.get 4
                      local.get 4
                      i32.load8_s offset=11
                      local.tee 1
                      i32.const 0
                      i32.lt_s
                      local.tee 0
                      select
                      local.get 4
                      i32.load offset=4
                      local.get 1
                      local.get 0
                      select
                      call $fn_1558
                      local.get 4
                      i32.const 12
                      i32.add
                      local.tee 4
                      local.get 2
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 11
                  local.get 8
                  i32.load8_u offset=16
                  call $fn_734
                  local.get 8
                  i32.load offset=20
                  local.tee 0
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 11
                  local.get 0
                  i32.load offset=12
                  local.get 0
                  i32.load offset=16
                  call $fn_1558
                end
                local.get 7
                call $via_picture_serialize_2656
                local.get 11
                call $fn_2117
                drop
                local.get 22
                i32.const 96
                i32.add
                global.set 0
                local.get 5
                i32.load offset=768
                i32.load offset=16
                i32.load offset=80
                local.tee 0
                local.get 6
                i32.load offset=2172
                local.get 6
                i32.load offset=2100
                local.get 6
                i32.const 2168
                i32.add
                local.get 0
                i32.load
                i32.load offset=16
                call_indirect (type 6)
                block  ;; label = @7
                  local.get 6
                  i32.load offset=2100
                  local.tee 1
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 1
                  i32.const -1
                  i32.atomic.rmw.add
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 1
                  i32.load offset=4
                  local.tee 0
                  if  ;; label = @8
                    local.get 1
                    i32.load offset=12
                    local.get 1
                    i32.load offset=8
                    local.get 0
                    call_indirect (type 2)
                  end
                  local.get 1
                  call $free
                end
                block  ;; label = @7
                  local.get 6
                  i32.load offset=60
                  local.tee 1
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 1
                  i32.const -1
                  i32.atomic.rmw.add
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 1
                  i32.load offset=4
                  local.tee 0
                  if  ;; label = @8
                    local.get 1
                    i32.load offset=12
                    local.get 1
                    i32.load offset=8
                    local.get 0
                    call_indirect (type 2)
                  end
                  local.get 1
                  call $free
                end
                local.get 6
                i32.load offset=48
                local.tee 0
                if  ;; label = @7
                  local.get 6
                  i32.load offset=44
                  local.tee 1
                  local.get 0
                  i32.const 12
                  i32.mul
                  i32.add
                  local.set 0
                  loop  ;; label = @8
                    local.get 1
                    i32.load8_s offset=11
                    i32.const 0
                    i32.lt_s
                    if  ;; label = @9
                      local.get 1
                      i32.load offset=8
                      drop
                      local.get 1
                      i32.load
                      call $free
                    end
                    local.get 1
                    i32.const 12
                    i32.add
                    local.tee 1
                    local.get 0
                    i32.lt_u
                    br_if 0 (;@8;)
                  end
                end
                local.get 6
                i32.load8_u offset=52
                i32.const 1
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                local.get 6
                i32.load offset=44
                call $free_if_nonzero_208
              end
              local.get 6
              i32.const 2168
              i32.add
              call $fn_209
              drop
              local.get 6
              i32.load offset=2172
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.const -1
              i32.atomic.rmw.add
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 1
              i32.load offset=4
              local.tee 0
              if  ;; label = @6
                local.get 1
                i32.load offset=12
                local.get 1
                i32.load offset=8
                local.get 0
                call_indirect (type 2)
              end
              local.get 1
              call $free
            end
            local.get 6
            i32.const 2176
            i32.add
            global.set 0
          end
          global.get 0
          i32.const 16
          i32.sub
          local.tee 19
          global.set 0
          local.get 5
          i32.load offset=680
          local.set 8
          local.get 5
          i32.load offset=676
          local.set 22
          local.get 5
          i32.load offset=768
          local.set 18
          local.get 19
          local.get 5
          i32.load offset=684
          i32.store offset=4
          local.get 19
          local.get 5
          i32.load offset=688
          i32.store offset=8
          local.get 19
          local.get 5
          i32.load offset=692
          i32.store offset=12
          local.get 5
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=676 align=4
          local.get 5
          i32.const 0
          i32.store offset=692
          local.get 5
          i32.load offset=1288
          local.set 7
          local.get 5
          i32.const 0
          i32.store offset=1288
          local.get 5
          i32.const 1192
          i32.add
          local.set 23
          local.get 5
          i32.load offset=1292
          local.set 4
          local.get 5
          i32.load offset=1296
          local.set 3
          local.get 5
          i32.load offset=1300
          local.set 2
          local.get 5
          i32.load offset=1304
          local.set 1
          global.get 0
          i32.const 16
          i32.sub
          local.tee 21
          global.set 0
          i32.const 104
          call $allocate_or_abort_207
          local.set 27
          local.get 19
          i32.load offset=12
          local.set 0
          local.get 19
          i32.const 0
          i32.store offset=12
          local.get 19
          i64.load offset=4 align=4
          local.set 43
          local.get 19
          i64.const 0
          i64.store offset=4 align=4
          local.get 27
          v128.const i32x4 0x00000001 0xffffffff 0xffffffff 0xffffffff
          v128.store offset=4 align=4
          local.get 27
          i32.const 1850316
          i32.store
          local.get 27
          local.get 5
          i64.load offset=664 align=4
          i64.store offset=20 align=4
          local.get 27
          local.get 5
          i32.load offset=672
          i32.store offset=28
          local.get 27
          local.get 18
          i32.store offset=76
          local.get 27
          local.get 1
          i32.store offset=72
          local.get 27
          local.get 2
          i32.store offset=68
          local.get 27
          local.get 3
          i32.store offset=64
          local.get 27
          local.get 4
          i32.store offset=60
          local.get 27
          local.get 7
          i32.store offset=56
          local.get 27
          local.get 0
          i32.store offset=52
          local.get 27
          local.get 43
          i64.store offset=44 align=4
          local.get 27
          local.get 8
          i32.store offset=40
          local.get 27
          local.get 22
          i32.store offset=36
          local.get 27
          local.get 25
          i32.store offset=32
          local.get 27
          i32.const 80
          i32.add
          local.tee 4
          local.get 18
          i32.store offset=16
          i32.const 1
          local.set 3
          local.get 4
          i32.const 1
          i32.store offset=12
          local.get 4
          i64.const 0
          i64.store offset=4 align=4
          local.get 4
          i32.const 1850212
          i32.store
          local.get 4
          i32.const 4
          i32.add
          local.get 5
          i32.const 1112
          i32.add
          local.tee 1
          i32.load offset=36
          call $fn_408
          drop
          local.get 1
          i32.load offset=16
          local.set 0
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.load offset=32
              local.tee 11
              if  ;; label = @6
                local.get 1
                i32.const 16
                i32.add
                local.set 2
                br 1 (;@5;)
              end
              local.get 0
              i32.eqz
              br_if 1 (;@4;)
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.load
                  local.set 1
                  local.get 0
                  i32.load offset=16
                  local.tee 11
                  br_if 0 (;@7;)
                  local.get 1
                  local.tee 0
                  br_if 1 (;@6;)
                  br 3 (;@4;)
                end
              end
              local.get 0
              local.set 2
              local.get 1
              local.set 0
            end
            local.get 4
            i32.load offset=8
            local.tee 1
            i32.const 0
            i32.gt_s
            if  ;; label = @5
              i32.const 0
              local.set 22
              local.get 1
              i32.const 0
              local.get 1
              i32.const 0
              i32.gt_s
              select
              local.set 8
              local.get 4
              i32.load offset=4
              local.set 7
              i32.const 24
              local.set 6
              loop  ;; label = @6
                local.get 3
                local.set 4
                local.get 7
                local.get 22
                i32.const 2
                i32.shl
                i32.add
                local.get 2
                local.get 6
                i32.add
                i32.load offset=36
                i32.store
                block  ;; label = @7
                  local.get 6
                  i32.const 40
                  i32.add
                  local.tee 6
                  local.get 11
                  i32.le_s
                  br_if 0 (;@7;)
                  local.get 0
                  i32.eqz
                  br_if 3 (;@4;)
                  loop  ;; label = @8
                    local.get 0
                    i32.load
                    local.set 1
                    local.get 0
                    i32.load offset=16
                    local.tee 11
                    if  ;; label = @9
                      i32.const 24
                      local.set 6
                      local.get 0
                      local.set 2
                      local.get 1
                      local.set 0
                      br 2 (;@7;)
                    end
                    local.get 1
                    local.tee 0
                    br_if 0 (;@8;)
                  end
                  br 3 (;@4;)
                end
                local.get 4
                i32.const 1
                i32.add
                local.set 3
                local.get 4
                local.tee 22
                local.get 8
                i32.ne
                br_if 0 (;@6;)
              end
            end
            unreachable
          end
          local.get 27
          local.get 23
          i32.load offset=36
          i32.store offset=100
          local.get 9
          local.get 27
          i32.store
          local.get 27
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
          local.get 21
          local.get 27
          i32.store offset=12
          local.get 18
          i32.load offset=88
          local.set 0
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 21
                i32.load offset=12
                local.tee 1
                i32.eqz
                if  ;; label = @7
                  i32.const 0
                  local.set 2
                  local.get 18
                  i32.const 0
                  i32.store offset=88
                  local.get 0
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 0
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.eq
                  br_if 1 (;@6;)
                  br 2 (;@5;)
                end
                local.get 0
                local.get 1
                i32.eq
                br_if 2 (;@4;)
                local.get 18
                i32.load offset=72
                i32.load offset=4
                local.tee 0
                i32.const 3632
                i32.add
                local.get 1
                i32.load offset=32
                local.tee 2
                local.get 0
                i32.load offset=3628
                call_indirect (type 2)
                local.get 21
                i32.load offset=12
                local.set 1
                local.get 21
                i32.const 0
                i32.store offset=12
                local.get 18
                i32.load offset=88
                local.set 0
                local.get 18
                local.get 1
                i32.store offset=88
                local.get 0
                i32.eqz
                br_if 1 (;@5;)
                local.get 0
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 1 (;@5;)
              end
              local.get 0
              local.get 0
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 18
            local.get 2
            i32.store offset=84
          end
          block  ;; label = @4
            local.get 21
            i32.load offset=12
            local.tee 0
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            local.get 0
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 9
          i32.load
          local.set 22
          local.get 23
          i32.load offset=16
          local.set 1
          block  ;; label = @4
            block  ;; label = @5
              local.get 23
              i32.load offset=32
              local.tee 2
              if  ;; label = @6
                local.get 23
                i32.const 16
                i32.add
                local.set 3
                br 1 (;@5;)
              end
              local.get 1
              i32.eqz
              br_if 1 (;@4;)
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  i32.load
                  local.set 0
                  local.get 1
                  i32.load offset=16
                  local.tee 2
                  br_if 0 (;@7;)
                  local.get 0
                  local.tee 1
                  br_if 1 (;@6;)
                  br 3 (;@4;)
                end
              end
              local.get 1
              local.set 3
              local.get 0
              local.set 1
            end
            i32.const 0
            local.set 0
            loop  ;; label = @5
              local.get 3
              i32.const 36
              i32.add
              local.set 7
              i32.const 24
              local.set 3
              loop  ;; label = @6
                local.get 3
                local.get 7
                i32.add
                i32.load
                local.tee 9
                i32.const -1
                i32.ne
                if  ;; label = @7
                  local.get 22
                  i32.load offset=96
                  i32.load offset=72
                  i32.load offset=4
                  local.tee 4
                  i32.const 3212
                  i32.add
                  local.get 9
                  local.get 0
                  local.get 4
                  i32.load offset=3208
                  call_indirect (type 4)
                end
                local.get 0
                i32.const 1
                i32.add
                local.set 0
                local.get 3
                i32.const 40
                i32.add
                local.tee 3
                local.get 2
                i32.le_s
                br_if 0 (;@6;)
              end
              loop  ;; label = @6
                local.get 1
                local.tee 3
                i32.eqz
                br_if 2 (;@4;)
                local.get 1
                i32.load
                local.set 1
                local.get 3
                i32.load offset=16
                local.tee 2
                i32.eqz
                br_if 0 (;@6;)
              end
              br 0 (;@5;)
            end
            unreachable
          end
          local.get 21
          i32.const 16
          i32.add
          global.set 0
          local.get 19
          i32.load offset=4
          local.tee 0
          if  ;; label = @4
            local.get 0
            local.tee 1
            local.get 19
            i32.load offset=8
            local.tee 3
            i32.ne
            if  ;; label = @5
              loop  ;; label = @6
                local.get 3
                i32.const 4
                i32.sub
                local.tee 3
                i32.load
                local.set 1
                local.get 3
                i32.const 0
                i32.store
                local.get 1
                if  ;; label = @7
                  local.get 1
                  local.get 1
                  i32.load
                  i32.load offset=4
                  call_indirect (type 0)
                end
                local.get 0
                local.get 3
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 19
              i32.load offset=4
              local.set 1
            end
            local.get 19
            local.get 0
            i32.store offset=8
            local.get 19
            i32.load offset=12
            drop
            local.get 1
            call $free
          end
          local.get 19
          i32.const 16
          i32.add
          global.set 0
        end
        local.get 10
        i32.load offset=148
        local.tee 0
        if  ;; label = @3
          local.get 10
          local.get 0
          i32.store offset=152
          local.get 10
          i32.load offset=156
          drop
          local.get 0
          call $free
        end
        local.get 10
        i32.load8_s offset=147
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 10
          i32.load offset=144
          drop
          local.get 10
          i32.load offset=136
          call $free
        end
        local.get 10
        i32.load offset=124
        local.tee 0
        if  ;; label = @3
          local.get 10
          local.get 0
          i32.store offset=128
          local.get 10
          i32.load offset=132
          drop
          local.get 0
          call $free
        end
        local.get 10
        i32.load8_s offset=123
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 10
          i32.load offset=120
          drop
          local.get 10
          i32.load offset=112
          call $free
        end
        local.get 10
        i32.load offset=212
        local.tee 0
        if  ;; label = @3
          local.get 10
          local.get 0
          i32.store offset=216
          local.get 10
          i32.load offset=220
          drop
          local.get 0
          call $free
        end
        local.get 10
        i32.load8_s offset=211
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 10
          i32.load offset=208
          drop
          local.get 10
          i32.load offset=200
          call $free
        end
        local.get 10
        i32.load offset=188
        local.tee 0
        if  ;; label = @3
          local.get 10
          local.get 0
          i32.store offset=192
          local.get 10
          i32.load offset=196
          drop
          local.get 0
          call $free
        end
        local.get 10
        i32.load8_s offset=187
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 10
          i32.load offset=184
          drop
          local.get 10
          i32.load offset=176
          call $free
        end
        local.get 15
        call $fn_264
        drop
      end
      local.get 10
      i32.const 304
      i32.add
      global.set 0
    end
    local.get 5
    call $fn_3690
    drop
    local.get 38
    if  ;; label = @1
      i32.const 1853172
      i32.load
      drop
      local.get 42
      if  ;; label = @2
        i32.const 1853172
        i32.const 1871736
        local.get 42
        local.get 42
        i32.const -1
        i32.eq
        select
        i32.store
      end
      local.get 38
      call $fn_3658
    end
    local.get 32
    i32.const 1328
    i32.add
    global.set 0)
  ;; Function 6067
  ;; Public source: SkTBlockList<GrGLProgramDataManager::GLUniformInfo, 1>::push_back(GrGLProgramDataManager::GLUniformInfo const&) | src/gpu/ganesh/gl/GrGLUniformHandler.cpp | match: likely
  (func $fn_6067 (type 2) (param i32 i32)
    (local i32 i32 i32)
    local.get 0
    i32.load
    local.tee 2
    i32.load offset=12
    i32.const 3
    i32.add
    i32.const -4
    i32.and
    local.tee 3
    i32.const 40
    i32.add
    local.tee 4
    local.get 2
    i32.load offset=8
    i32.gt_s
    if  ;; label = @1
      local.get 0
      i32.const 64
      i32.const 536870936
      call $fn_604
      local.get 0
      i32.load
      local.tee 2
      i32.load offset=12
      i32.const 3
      i32.add
      i32.const -4
      i32.and
      local.tee 3
      i32.const 40
      i32.add
      local.set 4
    end
    local.get 2
    local.get 3
    i32.store offset=16
    local.get 2
    local.get 4
    i32.store offset=12
    local.get 0
    local.get 0
    i32.load offset=36
    i32.const 1
    i32.add
    i32.store offset=36
    local.get 2
    local.get 3
    i32.add
    local.tee 0
    local.get 1
    i32.load offset=8
    i32.store offset=8
    local.get 0
    local.get 1
    i64.load align=4
    i64.store align=4
    local.get 0
    i32.const 12
    i32.add
    block  ;; label = @1
      local.get 1
      i32.load offset=12
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 1853300
      i32.eq
      br_if 0 (;@1;)
      local.get 2
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 2
    i32.store
    local.get 0
    i32.const 16
    i32.add
    block  ;; label = @1
      local.get 1
      i32.load offset=16
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 1853300
      i32.eq
      br_if 0 (;@1;)
      local.get 2
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 2
    i32.store
    local.get 0
    i32.const 20
    i32.add
    block  ;; label = @1
      local.get 1
      i32.load offset=20
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 1853300
      i32.eq
      br_if 0 (;@1;)
      local.get 2
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 2
    i32.store
    local.get 0
    local.get 1
    i64.load offset=24 align=4
    i64.store offset=24 align=4
    local.get 0
    i32.const 32
    i32.add
    block  ;; label = @1
      local.get 1
      i32.load offset=32
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 1853300
      i32.eq
      br_if 0 (;@1;)
      local.get 2
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 2
    i32.store
    local.get 0
    local.get 1
    i32.load offset=36
    i32.store offset=36)
  ;; Function 6068
  ;; Public source: SkTDStorage::calculateSizeOrDie(int)::$_1::operator()() const | src/core/SkTDArray.cpp | match: likely
  (func $fn_6068 (type 25)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 227
    i32.store offset=4
    local.get 0
    i32.const 108801
    i32.store offset=8
    local.get 0
    i32.const 43074
    i32.store
    i32.const 125774
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 6069
  ;; Initial table slot: 8830
  (func $fn_6069 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 224
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=24 align=4
    local.get 3
    i64.const 0
    i64.store offset=16 align=4
    local.get 3
    i32.const 908872
    i32.store offset=12
    local.get 3
    i32.const 1836984
    i32.store offset=8
    local.get 0
    i32.load
    local.tee 4
    i32.load
    local.set 5
    local.get 0
    i32.load offset=8
    i32.load offset=8
    local.tee 6
    local.get 4
    i32.load offset=4
    local.get 4
    i32.load8_s offset=11
    local.tee 7
    local.get 7
    i32.const 0
    i32.lt_s
    local.tee 7
    select
    i32.store offset=8
    local.get 6
    local.get 5
    local.get 4
    local.get 7
    select
    i32.store offset=4
    local.get 3
    local.get 0
    i32.store offset=44
    local.get 3
    i32.const 1850532
    i32.store offset=40
    local.get 0
    i32.load offset=8
    local.tee 4
    i32.load
    local.set 5
    local.get 4
    i32.load offset=8
    local.set 4
    local.get 3
    i64.const 0
    i64.store offset=60 align=4
    local.get 3
    local.get 4
    i32.store offset=56
    local.get 3
    i32.const 0
    i32.store offset=52
    local.get 3
    local.get 5
    i32.store offset=48
    local.get 3
    local.get 1
    i32.store offset=68
    local.get 3
    local.get 3
    i32.const 8
    i32.add
    local.tee 5
    i32.store offset=72
    local.get 3
    local.get 3
    i32.load offset=44
    local.tee 1
    i32.load offset=4
    i32.store offset=52
    local.get 3
    local.get 1
    i32.load offset=8
    i32.load offset=12
    i32.store offset=60
    local.get 1
    i32.load offset=20
    local.set 1
    local.get 3
    i32.const 0
    i32.store16 offset=220
    local.get 3
    i64.const 0
    i64.store offset=185 align=1
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=172 align=4
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=156 align=4
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=124 align=4
    local.get 3
    i64.const 0
    i64.store offset=212 align=4
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=92 align=4
    local.get 3
    local.get 1
    i32.store offset=64
    local.get 3
    i32.const 1836984
    i32.store offset=140
    local.get 3
    i32.const 908872
    i32.store offset=144
    local.get 3
    i64.const 0
    i64.store offset=148 align=4
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=196 align=4
    local.get 3
    i32.const 1836984
    i32.store offset=108
    local.get 3
    i32.const 908872
    i32.store offset=112
    local.get 3
    i64.const 0
    i64.store offset=116 align=4
    local.get 3
    i32.const 1850408
    i32.store offset=40
    local.get 3
    i32.const 1836984
    i32.store offset=76
    local.get 3
    i32.const 908872
    i32.store offset=80
    local.get 3
    i64.const 0
    i64.store offset=84 align=4
    local.get 3
    i32.const 40
    i32.add
    local.tee 1
    call $fn_6070
    local.set 4
    local.get 0
    i32.load offset=8
    i32.load offset=8
    i64.const 0
    i64.store offset=4 align=4
    local.get 1
    call $fn_3692
    drop
    block  ;; label = @1
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 5
      call $fn_993
      local.tee 0
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.load8_s offset=11
      local.set 1
      local.get 2
      i32.load8_s offset=11
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 1
        i32.const 0
        i32.ge_s
        if  ;; label = @3
          local.get 2
          local.get 0
          i64.load align=4
          i64.store align=4
          local.get 2
          local.get 0
          i32.load offset=8
          i32.store offset=8
          br 2 (;@1;)
        end
        local.get 2
        local.get 0
        i32.load
        local.get 0
        i32.load offset=4
        call $fn_2686
        br 1 (;@1;)
      end
      local.get 0
      i32.load
      local.get 0
      local.get 1
      i32.const 0
      i32.lt_s
      local.tee 6
      select
      local.set 5
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        local.get 1
        local.get 6
        select
        local.tee 0
        local.get 2
        i32.load offset=8
        i32.const 2147483647
        i32.and
        local.tee 1
        i32.lt_u
        if  ;; label = @3
          local.get 2
          local.get 0
          i32.store offset=4
          local.get 2
          i32.load
          local.set 1
          block  ;; label = @4
            local.get 0
            i32.eqz
            local.tee 2
            br_if 0 (;@4;)
            local.get 2
            br_if 0 (;@4;)
            local.get 1
            local.get 5
            local.get 0
            memory.copy
          end
          local.get 0
          local.get 1
          i32.add
          i32.const 0
          i32.store8
          br 1 (;@2;)
        end
        local.get 2
        local.get 1
        i32.const 1
        i32.sub
        local.get 0
        local.get 1
        i32.sub
        i32.const 1
        i32.add
        local.get 2
        i32.load offset=4
        local.tee 1
        i32.const 0
        local.get 1
        local.get 0
        local.get 5
        call $fn_2133
      end
    end
    local.get 3
    i32.const 1836984
    i32.store offset=8
    local.get 3
    i32.load8_s offset=39
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 3
      i32.load offset=36
      drop
      local.get 3
      i32.load offset=28
      call $free
    end
    local.get 3
    i32.const 12
    i32.add
    call $fn_341
    drop
    local.get 3
    i32.const 224
    i32.add
    global.set 0
    local.get 4)
  ;; Function 6070
  ;; Public source: SkSL::GLSLCodeGenerator::generateCode() | src/sksl/codegen/SkSLGLSLCodeGenerator.cpp | match: exact
  ;; Initial table slot: 8812
  (func $fn_6070 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 1
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=28
      i32.load offset=48
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=152
      local.set 4
      block  ;; label = @2
        local.get 2
        call $fn_218
        local.tee 5
        if  ;; label = @3
          block  ;; label = @4
            local.get 4
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load8_u offset=166
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=148
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 0
              i32.load offset=32
              local.tee 4
              i32.const 115965
              local.get 4
              i32.load
              i32.load offset=8
              call_indirect (type 2)
              local.get 3
              i32.const 1
              i32.add
              local.tee 3
              local.get 0
              i32.load offset=148
              i32.lt_s
              br_if 0 (;@5;)
            end
          end
          local.get 0
          i32.load offset=32
          local.tee 4
          local.get 2
          local.get 5
          local.get 4
          i32.load
          i32.load offset=12
          call_indirect (type 4)
          local.get 0
          i32.const 0
          i32.store8 offset=152
          br 1 (;@2;)
        end
        local.get 4
        i32.const 1
        i32.and
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=32
      local.tee 2
      i32.const 126299
      local.get 2
      i32.load
      i32.load offset=8
      call_indirect (type 2)
      local.get 0
      i32.const 1
      i32.store8 offset=152
    end
    local.get 0
    i32.load offset=32
    local.set 7
    local.get 1
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=128 align=4
    local.get 1
    i64.const 0
    i64.store offset=120 align=4
    local.get 1
    i32.const 908872
    i32.store offset=116
    local.get 1
    i32.const 1836984
    i32.store offset=112
    local.get 0
    local.get 1
    i32.const 112
    i32.add
    i32.store offset=32
    local.get 0
    i32.load offset=4
    local.tee 5
    i32.load offset=44
    local.set 6
    local.get 5
    i32.load offset=40
    local.set 2
    block  ;; label = @1
      local.get 5
      i32.load offset=28
      local.tee 3
      local.get 5
      i32.load offset=32
      local.tee 8
      i32.eq
      if  ;; label = @2
        local.get 2
        local.set 4
        local.get 2
        local.get 6
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 3
        local.get 2
        local.get 2
        local.get 6
        i32.eq
        local.tee 4
        select
        i32.load
        local.tee 5
        i32.load offset=8
        i32.const 1
        i32.ne
        if  ;; label = @3
          local.get 0
          local.get 5
          call $fn_6071
        end
        local.get 2
        i32.const 0
        i32.const 4
        local.get 4
        select
        i32.add
        local.set 2
        local.get 3
        i32.const 4
        i32.const 0
        local.get 4
        select
        i32.add
        local.tee 3
        local.get 8
        i32.ne
        br_if 0 (;@2;)
        local.get 2
        local.get 6
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 0
      i32.load offset=4
      local.tee 5
      i32.load offset=40
      local.tee 4
      local.get 5
      i32.load offset=44
      local.tee 2
      i32.eq
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 4
        i32.load
        local.tee 3
        i32.load offset=8
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 0
          local.get 3
          i32.load offset=12
          call $fn_3693
          block  ;; label = @4
            local.get 0
            i32.load8_u offset=152
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            i32.load8_u offset=166
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            i32.const 0
            local.set 3
            local.get 0
            i32.load offset=148
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 0
              i32.load offset=32
              local.tee 5
              i32.const 115965
              local.get 5
              i32.load
              i32.load offset=8
              call_indirect (type 2)
              local.get 3
              i32.const 1
              i32.add
              local.tee 3
              local.get 0
              i32.load offset=148
              i32.lt_s
              br_if 0 (;@5;)
            end
          end
          local.get 0
          i32.load offset=32
          local.tee 3
          i32.const 104767
          i32.const 1
          local.get 3
          i32.load
          i32.load offset=12
          call_indirect (type 4)
          local.get 0
          i32.const 0
          i32.store8 offset=152
          local.get 0
          i32.load offset=32
          local.tee 3
          i32.const 126299
          local.get 3
          i32.load
          i32.load offset=8
          call_indirect (type 2)
          local.get 0
          i32.const 1
          i32.store8 offset=152
        end
        local.get 4
        i32.const 4
        i32.add
        local.tee 4
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 0
      i32.load offset=4
      local.tee 5
      i32.load offset=44
      local.set 2
      local.get 5
      i32.load offset=40
      local.set 4
    end
    local.get 5
    i32.load offset=28
    local.tee 3
    local.get 5
    i32.load offset=32
    local.tee 6
    i32.eq
    local.get 2
    local.get 4
    i32.eq
    i32.and
    i32.eqz
    if  ;; label = @1
      loop  ;; label = @2
        local.get 3
        local.get 4
        local.get 2
        local.get 4
        i32.eq
        local.tee 5
        select
        i32.load
        local.tee 8
        i32.load offset=8
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 0
          local.get 8
          call $fn_6071
        end
        local.get 4
        i32.const 0
        i32.const 4
        local.get 5
        select
        i32.add
        local.set 4
        local.get 3
        i32.const 4
        i32.const 0
        local.get 5
        select
        i32.add
        local.tee 3
        local.get 6
        i32.ne
        br_if 0 (;@2;)
        local.get 2
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 7
    i32.store offset=32
    local.get 0
    i32.const 36
    i32.add
    local.get 7
    call $fn_2210
    local.get 0
    i32.load offset=4
    i32.load8_u offset=52
    local.tee 2
    local.get 2
    i32.const 254
    i32.and
    local.get 0
    i32.load offset=28
    local.tee 2
    i32.load8_u offset=34
    select
    if  ;; label = @1
      local.get 2
      i32.load8_u offset=9
      local.set 2
      local.get 0
      i32.const 72
      i32.add
      local.tee 4
      i32.const 114501
      i32.const 8
      local.get 0
      i32.load offset=72
      i32.load offset=8
      call_indirect (type 5)
      drop
      local.get 4
      i32.const 114339
      i32.const 126303
      local.get 2
      select
      i32.const 6
      i32.const 0
      local.get 2
      select
      local.get 0
      i32.load offset=72
      i32.load offset=8
      call_indirect (type 5)
      drop
      local.get 4
      i32.const 119417
      i32.const 17
      local.get 0
      i32.load offset=72
      i32.load offset=8
      call_indirect (type 5)
      drop
    end
    local.get 0
    i32.const 68
    i32.add
    local.get 7
    call $fn_2210
    block  ;; label = @1
      local.get 0
      i32.load offset=28
      local.tee 2
      i32.load8_u offset=34
      if (result i32)  ;; label = @2
        local.get 2
      else
        local.get 1
        i64.const -1
        i64.store offset=72 align=4
        local.get 1
        i64.const -1
        i64.store offset=80 align=4
        local.get 1
        i64.const -1
        i64.store offset=88 align=4
        local.get 1
        i64.const -1
        i64.store offset=96 align=4
        local.get 1
        i64.const -1
        i64.store offset=104 align=4
        local.get 1
        i64.const -1
        i64.store offset=64 align=4
        local.get 1
        i32.const 0
        i32.store offset=60
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load offset=4
                i32.load offset=4
                i32.load8_u offset=1
                br_table 1 (;@5;) 0 (;@6;) 3 (;@3;) 1 (;@5;) 0 (;@6;) 3 (;@3;)
              end
              local.get 0
              local.get 1
              i32.const 60
              i32.add
              i32.const 32
              i32.const 1
              call $fn_1406
              local.get 0
              i32.load8_u offset=152
              local.get 0
              i32.load8_u offset=166
              i32.and
              local.set 2
              local.get 0
              i32.load offset=28
              i32.load8_u offset=9
              i32.const 1
              i32.eq
              if  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load offset=148
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  i32.const 0
                  local.set 3
                  loop  ;; label = @8
                    local.get 0
                    i32.load offset=32
                    local.tee 2
                    i32.const 115965
                    local.get 2
                    i32.load
                    i32.load offset=8
                    call_indirect (type 2)
                    local.get 3
                    i32.const 1
                    i32.add
                    local.tee 3
                    local.get 0
                    i32.load offset=148
                    i32.lt_s
                    br_if 0 (;@8;)
                  end
                end
                local.get 0
                i32.load offset=32
                local.tee 2
                i32.const 114339
                i32.const 6
                local.get 2
                i32.load
                i32.load offset=12
                call_indirect (type 4)
                local.get 0
                i32.const 0
                i32.store8 offset=152
                br 2 (;@4;)
              end
              local.get 2
              i32.const 1
              i32.and
              i32.eqz
              br_if 1 (;@4;)
              local.get 0
              i32.load offset=148
              i32.const 0
              i32.le_s
              br_if 1 (;@4;)
              i32.const 0
              local.set 3
              loop  ;; label = @6
                local.get 0
                i32.load offset=32
                local.tee 2
                i32.const 115965
                local.get 2
                i32.load
                i32.load offset=8
                call_indirect (type 2)
                local.get 3
                i32.const 1
                i32.add
                local.tee 3
                local.get 0
                i32.load offset=148
                i32.lt_s
                br_if 0 (;@6;)
              end
              br 1 (;@4;)
            end
            local.get 0
            local.get 1
            i32.const 60
            i32.add
            i32.const 16
            i32.const 1
            call $fn_1406
            local.get 0
            i32.load8_u offset=152
            local.get 0
            i32.load8_u offset=166
            i32.and
            local.set 2
            local.get 0
            i32.load offset=28
            i32.load8_u offset=9
            i32.const 1
            i32.eq
            if  ;; label = @5
              block  ;; label = @6
                local.get 2
                i32.const 1
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=148
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                i32.const 0
                local.set 3
                loop  ;; label = @7
                  local.get 0
                  i32.load offset=32
                  local.tee 2
                  i32.const 115965
                  local.get 2
                  i32.load
                  i32.load offset=8
                  call_indirect (type 2)
                  local.get 3
                  i32.const 1
                  i32.add
                  local.tee 3
                  local.get 0
                  i32.load offset=148
                  i32.lt_s
                  br_if 0 (;@7;)
                end
              end
              local.get 0
              i32.load offset=32
              local.tee 2
              i32.const 114339
              i32.const 6
              local.get 2
              i32.load
              i32.load offset=12
              call_indirect (type 4)
              local.get 0
              i32.const 0
              i32.store8 offset=152
              br 1 (;@4;)
            end
            local.get 2
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=148
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            i32.const 0
            local.set 3
            loop  ;; label = @5
              local.get 0
              i32.load offset=32
              local.tee 2
              i32.const 115965
              local.get 2
              i32.load
              i32.load offset=8
              call_indirect (type 2)
              local.get 3
              i32.const 1
              i32.add
              local.tee 3
              local.get 0
              i32.load offset=148
              i32.lt_s
              br_if 0 (;@5;)
            end
          end
          local.get 0
          i32.load offset=32
          local.tee 2
          i32.const 119550
          i32.const 30
          local.get 2
          i32.load
          i32.load offset=12
          call_indirect (type 4)
          local.get 0
          i32.const 0
          i32.store8 offset=152
        end
        local.get 0
        i32.load offset=28
      end
      i32.load8_u offset=9
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.const 45441
      i32.const 45372
      local.get 0
      i32.load offset=4
      i32.load offset=4
      i32.load8_u offset=5
      select
      local.tee 2
      i32.store offset=48
      local.get 1
      i32.const 60
      i32.add
      local.tee 3
      i32.const 119191
      local.get 1
      i32.const 48
      i32.add
      call $fn_421
      local.get 1
      i32.load offset=64
      local.get 1
      i32.load8_s offset=71
      local.tee 4
      local.get 4
      i32.const 0
      i32.lt_s
      local.tee 5
      select
      local.tee 6
      if (result i32)  ;; label = @2
        local.get 1
        i32.load offset=60
        local.get 3
        local.get 5
        select
        local.set 4
        block  ;; label = @3
          local.get 0
          i32.load8_u offset=152
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load8_u offset=166
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=148
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 0
            i32.load offset=32
            local.tee 5
            i32.const 115965
            local.get 5
            i32.load
            i32.load offset=8
            call_indirect (type 2)
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            local.get 0
            i32.load offset=148
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.load offset=32
        local.tee 3
        local.get 4
        local.get 6
        local.get 3
        i32.load
        i32.load offset=12
        call_indirect (type 4)
        local.get 0
        i32.const 0
        i32.store8 offset=152
        local.get 1
        i32.load8_u offset=71
      else
        local.get 4
      end
      i32.extend8_s
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 1
        i32.load offset=68
        drop
        local.get 1
        i32.load offset=60
        call $free
      end
      local.get 1
      local.get 2
      i32.store offset=32
      local.get 1
      i32.const 60
      i32.add
      local.tee 3
      i32.const 119741
      local.get 1
      i32.const 32
      i32.add
      call $fn_421
      local.get 1
      i32.load offset=64
      local.get 1
      i32.load8_s offset=71
      local.tee 4
      local.get 4
      i32.const 0
      i32.lt_s
      local.tee 5
      select
      local.tee 6
      if (result i32)  ;; label = @2
        local.get 1
        i32.load offset=60
        local.get 3
        local.get 5
        select
        local.set 4
        block  ;; label = @3
          local.get 0
          i32.load8_u offset=152
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load8_u offset=166
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=148
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 0
            i32.load offset=32
            local.tee 5
            i32.const 115965
            local.get 5
            i32.load
            i32.load offset=8
            call_indirect (type 2)
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            local.get 0
            i32.load offset=148
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.load offset=32
        local.tee 3
        local.get 4
        local.get 6
        local.get 3
        i32.load
        i32.load offset=12
        call_indirect (type 4)
        local.get 0
        i32.const 0
        i32.store8 offset=152
        local.get 1
        i32.load8_u offset=71
      else
        local.get 4
      end
      i32.extend8_s
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 1
        i32.load offset=68
        drop
        local.get 1
        i32.load offset=60
        call $free
      end
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=161
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=28
        i32.load8_u offset=36
        br_if 0 (;@2;)
        local.get 1
        local.get 2
        i32.store offset=16
        local.get 1
        i32.const 60
        i32.add
        local.tee 3
        i32.const 119707
        local.get 1
        i32.const 16
        i32.add
        call $fn_421
        local.get 1
        i32.load offset=64
        local.get 1
        i32.load8_s offset=71
        local.tee 4
        local.get 4
        i32.const 0
        i32.lt_s
        local.tee 5
        select
        local.tee 6
        if (result i32)  ;; label = @3
          local.get 1
          i32.load offset=60
          local.get 3
          local.get 5
          select
          local.set 4
          block  ;; label = @4
            local.get 0
            i32.load8_u offset=152
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            i32.load8_u offset=166
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=148
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            i32.const 0
            local.set 3
            loop  ;; label = @5
              local.get 0
              i32.load offset=32
              local.tee 5
              i32.const 115965
              local.get 5
              i32.load
              i32.load offset=8
              call_indirect (type 2)
              local.get 3
              i32.const 1
              i32.add
              local.tee 3
              local.get 0
              i32.load offset=148
              i32.lt_s
              br_if 0 (;@5;)
            end
          end
          local.get 0
          i32.load offset=32
          local.tee 3
          local.get 4
          local.get 6
          local.get 3
          i32.load
          i32.load offset=12
          call_indirect (type 4)
          local.get 0
          i32.const 0
          i32.store8 offset=152
          local.get 1
          i32.load8_u offset=71
        else
          local.get 4
        end
        i32.extend8_s
        i32.const 0
        i32.ge_s
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=68
        drop
        local.get 1
        i32.load offset=60
        call $free
      end
      local.get 0
      i32.load8_u offset=162
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.store
      local.get 1
      i32.const 60
      i32.add
      local.tee 4
      i32.const 119162
      local.get 1
      call $fn_421
      local.get 1
      i32.load offset=64
      local.get 1
      i32.load8_s offset=71
      local.tee 2
      local.get 2
      i32.const 0
      i32.lt_s
      local.tee 3
      select
      local.tee 5
      if (result i32)  ;; label = @2
        local.get 1
        i32.load offset=60
        local.get 4
        local.get 3
        select
        local.set 2
        block  ;; label = @3
          local.get 0
          i32.load8_u offset=152
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load8_u offset=166
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=148
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 0
            i32.load offset=32
            local.tee 4
            i32.const 115965
            local.get 4
            i32.load
            i32.load offset=8
            call_indirect (type 2)
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            local.get 0
            i32.load offset=148
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.load offset=32
        local.tee 4
        local.get 2
        local.get 5
        local.get 4
        i32.load
        i32.load offset=12
        call_indirect (type 4)
        local.get 0
        i32.const 0
        i32.store8 offset=152
        local.get 1
        i32.load8_u offset=71
      else
        local.get 2
      end
      i32.extend8_s
      i32.const 0
      i32.ge_s
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=68
      drop
      local.get 1
      i32.load offset=60
      call $free
    end
    local.get 0
    i32.const 100
    i32.add
    local.get 7
    call $fn_2210
    local.get 1
    i32.const 112
    i32.add
    local.get 7
    call $fn_2210
    local.get 0
    i32.load offset=16
    i32.load offset=12
    local.get 1
    i32.const 1836984
    i32.store offset=112
    local.get 1
    i32.load8_s offset=143
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 1
      i32.load offset=140
      drop
      local.get 1
      i32.load offset=132
      call $free
    end
    local.get 1
    i32.const 116
    i32.add
    call $fn_341
    drop
    local.get 1
    i32.const 144
    i32.add
    global.set 0
    i32.eqz)
  ;; Function 6071
  ;; Public source: SkSL::GLSLCodeGenerator::writeProgramElement(SkSL::ProgramElement const&) | src/sksl/codegen/SkSLGLSLCodeGenerator.cpp | match: exact
  (func $fn_6071 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 1
                      i32.load offset=8
                      br_table 0 (;@9;) 3 (;@6;) 4 (;@5;) 1 (;@8;) 2 (;@7;) 5 (;@4;) 6 (;@3;) 7 (;@2;)
                    end
                    local.get 1
                    i64.load offset=12 align=4
                    local.set 9
                    local.get 0
                    i32.const 40
                    i32.add
                    local.tee 1
                    i32.const 114364
                    i32.const 11
                    local.get 0
                    i32.load offset=40
                    i32.load offset=8
                    call_indirect (type 5)
                    drop
                    local.get 1
                    local.get 9
                    i32.wrap_i64
                    local.get 9
                    i64.const 32
                    i64.shr_u
                    i32.wrap_i64
                    call $fn_396
                    drop
                    local.get 1
                    i32.const 118063
                    i32.const 11
                    local.get 0
                    i32.load offset=40
                    i32.load offset=8
                    call_indirect (type 5)
                    drop
                    return
                  end
                  block  ;; label = @8
                    local.get 1
                    i32.load offset=12
                    local.tee 1
                    i32.load offset=12
                    local.tee 2
                    local.get 2
                    i32.load
                    i32.load offset=12
                    call_indirect (type 1)
                    i32.load offset=32
                    local.tee 2
                    i32.const 10001
                    i32.ne
                    if  ;; label = @9
                      local.get 2
                      i32.const -1
                      i32.ne
                      br_if 1 (;@8;)
                      local.get 0
                      local.get 1
                      i32.const 1
                      call $fn_6072
                      local.get 0
                      i32.load8_u offset=152
                      br_if 1 (;@8;)
                      local.get 0
                      i32.load offset=32
                      local.tee 1
                      i32.const 126299
                      local.get 1
                      i32.load
                      i32.load offset=8
                      call_indirect (type 2)
                      local.get 0
                      i32.const 1
                      i32.store8 offset=152
                      br 1 (;@8;)
                    end
                    local.get 0
                    i32.load offset=28
                    i32.load offset=4
                    i32.const 0
                    i32.le_s
                    br_if 0 (;@8;)
                    local.get 0
                    i32.load8_u offset=152
                    local.get 0
                    i32.load8_u offset=166
                    i32.and
                    local.set 1
                    block  ;; label = @9
                      local.get 0
                      i32.load offset=4
                      i32.load offset=4
                      i32.load8_u offset=4
                      i32.const 1
                      i32.eq
                      if  ;; label = @10
                        block  ;; label = @11
                          local.get 1
                          i32.const 1
                          i32.and
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 0
                          i32.load offset=148
                          i32.const 0
                          i32.le_s
                          br_if 0 (;@11;)
                          i32.const 0
                          local.set 1
                          loop  ;; label = @12
                            local.get 0
                            i32.load offset=32
                            local.tee 2
                            i32.const 115965
                            local.get 2
                            i32.load
                            i32.load offset=8
                            call_indirect (type 2)
                            local.get 1
                            i32.const 1
                            i32.add
                            local.tee 1
                            local.get 0
                            i32.load offset=148
                            i32.lt_s
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 0
                        i32.load offset=32
                        local.tee 1
                        i32.const 114154
                        i32.const 6
                        local.get 1
                        i32.load
                        i32.load offset=12
                        call_indirect (type 4)
                        br 1 (;@9;)
                      end
                      block  ;; label = @10
                        local.get 1
                        i32.const 1
                        i32.and
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 0
                        i32.load offset=148
                        i32.const 0
                        i32.le_s
                        br_if 0 (;@10;)
                        i32.const 0
                        local.set 1
                        loop  ;; label = @11
                          local.get 0
                          i32.load offset=32
                          local.tee 2
                          i32.const 115965
                          local.get 2
                          i32.load
                          i32.load offset=8
                          call_indirect (type 2)
                          local.get 1
                          i32.const 1
                          i32.add
                          local.tee 1
                          local.get 0
                          i32.load offset=148
                          i32.lt_s
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 0
                      i32.load offset=32
                      local.tee 1
                      i32.const 114156
                      i32.const 4
                      local.get 1
                      i32.load
                      i32.load offset=12
                      call_indirect (type 4)
                    end
                    local.get 0
                    i32.const 0
                    i32.store8 offset=152
                    local.get 0
                    i32.load offset=28
                    i32.load8_u offset=9
                    i32.const 1
                    i32.eq
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=32
                      local.tee 1
                      i32.const 114330
                      i32.const 8
                      local.get 1
                      i32.load
                      i32.load offset=12
                      call_indirect (type 4)
                      local.get 0
                      i32.const 0
                      i32.store8 offset=152
                    end
                    local.get 0
                    i32.load offset=32
                    local.tee 1
                    i32.const 84731
                    i32.const 18
                    local.get 1
                    i32.load
                    i32.load offset=12
                    call_indirect (type 4)
                    local.get 0
                    i32.const 0
                    i32.store8 offset=152
                    local.get 0
                    i32.load offset=32
                    local.tee 1
                    i32.const 126299
                    local.get 1
                    i32.load
                    i32.load offset=8
                    call_indirect (type 2)
                    local.get 0
                    i32.const 1
                    i32.store8 offset=152
                  end
                  return
                end
                global.get 0
                i32.const 80
                i32.sub
                local.tee 2
                global.set 0
                block  ;; label = @7
                  local.get 1
                  i32.load offset=12
                  i32.load offset=20
                  local.tee 3
                  local.get 3
                  i32.load
                  i32.load offset=40
                  call_indirect (type 1)
                  i64.load offset=12 align=4
                  local.tee 9
                  i64.const -4294967296
                  i64.and
                  i64.const 51539607552
                  i64.eq
                  if  ;; label = @8
                    local.get 9
                    i32.wrap_i64
                    i32.const 25959
                    i32.const 12
                    call $fn_219
                    i32.eqz
                    br_if 1 (;@7;)
                  end
                  local.get 1
                  i32.load offset=12
                  i32.load offset=20
                  local.tee 3
                  local.get 3
                  i32.load
                  i32.load offset=40
                  call_indirect (type 1)
                  local.set 4
                  local.get 0
                  local.get 1
                  i32.load offset=12
                  local.tee 3
                  local.get 3
                  i32.load
                  i32.load offset=12
                  call_indirect (type 1)
                  local.get 1
                  i32.load offset=12
                  i32.load offset=28
                  i32.const 1
                  call $fn_1406
                  local.get 2
                  i32.const 60
                  i32.add
                  local.tee 3
                  local.get 0
                  local.get 4
                  call $fn_672
                  local.get 2
                  local.get 2
                  i32.load offset=64
                  local.get 2
                  i32.load8_s offset=71
                  local.tee 5
                  local.get 5
                  i32.const 0
                  i32.lt_s
                  local.tee 5
                  select
                  i32.store offset=76
                  local.get 2
                  local.get 2
                  i32.load offset=60
                  local.get 3
                  local.get 5
                  select
                  i32.store offset=72
                  local.get 2
                  local.get 2
                  i64.load offset=72 align=4
                  i64.store offset=24
                  local.get 0
                  local.get 2
                  i32.const 24
                  i32.add
                  call $fn_673
                  local.get 2
                  i32.load8_s offset=71
                  i32.const 0
                  i32.lt_s
                  if  ;; label = @8
                    local.get 2
                    i32.load offset=68
                    drop
                    local.get 2
                    i32.load offset=60
                    call $free
                  end
                  block  ;; label = @8
                    local.get 0
                    i32.load8_u offset=152
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 0
                    i32.load8_u offset=166
                    i32.const 1
                    i32.and
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    i32.load offset=148
                    i32.const 0
                    i32.le_s
                    br_if 0 (;@8;)
                    i32.const 0
                    local.set 3
                    loop  ;; label = @9
                      local.get 0
                      i32.load offset=32
                      local.tee 5
                      i32.const 115965
                      local.get 5
                      i32.load
                      i32.load offset=8
                      call_indirect (type 2)
                      local.get 3
                      i32.const 1
                      i32.add
                      local.tee 3
                      local.get 0
                      i32.load offset=148
                      i32.lt_s
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 0
                  i32.load offset=32
                  local.tee 3
                  i32.const 24234
                  i32.const 2
                  local.get 3
                  i32.load
                  i32.load offset=12
                  call_indirect (type 4)
                  local.get 0
                  i32.const 0
                  i32.store8 offset=152
                  local.get 0
                  i32.load offset=32
                  local.tee 3
                  i32.const 126299
                  local.get 3
                  i32.load
                  i32.load offset=8
                  call_indirect (type 2)
                  local.get 0
                  i32.const 1
                  i32.store8 offset=152
                  local.get 0
                  local.get 0
                  i32.load offset=148
                  i32.const 1
                  i32.add
                  i32.store offset=148
                  local.get 2
                  i32.const 52
                  i32.add
                  local.get 4
                  local.get 4
                  i32.load
                  i32.load offset=72
                  call_indirect (type 2)
                  block  ;; label = @8
                    local.get 2
                    i32.load offset=56
                    local.tee 3
                    if  ;; label = @9
                      local.get 2
                      i32.load offset=52
                      local.tee 4
                      local.get 3
                      i32.const 72
                      i32.mul
                      i32.add
                      local.set 5
                      loop  ;; label = @10
                        local.get 0
                        local.get 4
                        i32.const 4
                        i32.add
                        local.get 4
                        i32.load offset=56
                        i32.const 0
                        call $fn_1406
                        local.get 0
                        local.get 4
                        i32.load offset=68
                        call $fn_1152
                        local.tee 6
                        call $fn_218
                        local.tee 7
                        if  ;; label = @11
                          block  ;; label = @12
                            local.get 0
                            i32.load8_u offset=152
                            i32.const 1
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 0
                            i32.load8_u offset=166
                            i32.const 1
                            i32.and
                            i32.eqz
                            br_if 0 (;@12;)
                            i32.const 0
                            local.set 3
                            local.get 0
                            i32.load offset=148
                            i32.const 0
                            i32.le_s
                            br_if 0 (;@12;)
                            loop  ;; label = @13
                              local.get 0
                              i32.load offset=32
                              local.tee 8
                              i32.const 115965
                              local.get 8
                              i32.load
                              i32.load offset=8
                              call_indirect (type 2)
                              local.get 3
                              i32.const 1
                              i32.add
                              local.tee 3
                              local.get 0
                              i32.load offset=148
                              i32.lt_s
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 0
                          i32.load offset=32
                          local.tee 3
                          local.get 6
                          local.get 7
                          local.get 3
                          i32.load
                          i32.load offset=12
                          call_indirect (type 4)
                          local.get 0
                          i32.const 0
                          i32.store8 offset=152
                        end
                        local.get 2
                        i32.const 60
                        i32.add
                        local.tee 3
                        local.get 0
                        local.get 4
                        i32.load offset=68
                        call $fn_672
                        local.get 2
                        local.get 2
                        i32.load offset=64
                        local.get 2
                        i32.load8_s offset=71
                        local.tee 6
                        local.get 6
                        i32.const 0
                        i32.lt_s
                        local.tee 6
                        select
                        i32.store offset=76
                        local.get 2
                        local.get 2
                        i32.load offset=60
                        local.get 3
                        local.get 6
                        select
                        i32.store offset=72
                        local.get 2
                        local.get 2
                        i64.load offset=72 align=4
                        i64.store offset=16
                        local.get 0
                        local.get 2
                        i32.const 16
                        i32.add
                        call $fn_673
                        local.get 2
                        i32.load8_s offset=71
                        i32.const 0
                        i32.lt_s
                        if  ;; label = @11
                          local.get 2
                          i32.load offset=68
                          drop
                          local.get 2
                          i32.load offset=60
                          call $free
                        end
                        block  ;; label = @11
                          local.get 0
                          i32.load8_u offset=152
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 0
                          i32.load8_u offset=166
                          i32.const 1
                          i32.and
                          i32.eqz
                          br_if 0 (;@11;)
                          i32.const 0
                          local.set 3
                          local.get 0
                          i32.load offset=148
                          i32.const 0
                          i32.le_s
                          br_if 0 (;@11;)
                          loop  ;; label = @12
                            local.get 0
                            i32.load offset=32
                            local.tee 6
                            i32.const 115965
                            local.get 6
                            i32.load
                            i32.load offset=8
                            call_indirect (type 2)
                            local.get 3
                            i32.const 1
                            i32.add
                            local.tee 3
                            local.get 0
                            i32.load offset=148
                            i32.lt_s
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 0
                        i32.load offset=32
                        local.tee 3
                        i32.const 115968
                        i32.const 1
                        local.get 3
                        i32.load
                        i32.load offset=12
                        call_indirect (type 4)
                        i32.const 0
                        local.set 3
                        local.get 0
                        i32.const 0
                        i32.store8 offset=152
                        local.get 2
                        local.get 4
                        i64.load offset=60 align=4
                        local.tee 9
                        i64.store offset=8
                        local.get 2
                        local.get 9
                        i64.store offset=40
                        local.get 0
                        local.get 2
                        i32.const 8
                        i32.add
                        call $fn_673
                        block  ;; label = @11
                          local.get 0
                          i32.load8_u offset=152
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 0
                          i32.load8_u offset=166
                          i32.const 1
                          i32.and
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 0
                          i32.load offset=148
                          i32.const 0
                          i32.le_s
                          br_if 0 (;@11;)
                          loop  ;; label = @12
                            local.get 0
                            i32.load offset=32
                            local.tee 6
                            i32.const 115965
                            local.get 6
                            i32.load
                            i32.load offset=8
                            call_indirect (type 2)
                            local.get 3
                            i32.const 1
                            i32.add
                            local.tee 3
                            local.get 0
                            i32.load offset=148
                            i32.lt_s
                            br_if 0 (;@12;)
                          end
                        end
                        i32.const 1
                        local.set 3
                        local.get 0
                        i32.load offset=32
                        local.tee 6
                        i32.const 104767
                        i32.const 1
                        local.get 6
                        i32.load
                        i32.load offset=12
                        call_indirect (type 4)
                        local.get 0
                        i32.const 0
                        i32.store8 offset=152
                        local.get 0
                        i32.load offset=32
                        local.tee 6
                        i32.const 126299
                        local.get 6
                        i32.load
                        i32.load offset=8
                        call_indirect (type 2)
                        local.get 0
                        i32.const 1
                        i32.store8 offset=152
                        local.get 4
                        i32.const 72
                        i32.add
                        local.tee 4
                        local.get 5
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      br 1 (;@8;)
                    end
                    local.get 0
                    i32.load8_u offset=152
                    local.set 3
                  end
                  local.get 0
                  local.get 0
                  i32.load offset=148
                  local.tee 4
                  i32.const 1
                  i32.sub
                  i32.store offset=148
                  block  ;; label = @8
                    local.get 3
                    i32.const 1
                    i32.and
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    i32.load8_u offset=166
                    i32.const 1
                    i32.and
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 4
                    i32.const 2
                    i32.lt_s
                    br_if 0 (;@8;)
                    i32.const 0
                    local.set 3
                    loop  ;; label = @9
                      local.get 0
                      i32.load offset=32
                      local.tee 4
                      i32.const 115965
                      local.get 4
                      i32.load
                      i32.load offset=8
                      call_indirect (type 2)
                      local.get 3
                      i32.const 1
                      i32.add
                      local.tee 3
                      local.get 0
                      i32.load offset=148
                      i32.lt_s
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 0
                  i32.load offset=32
                  local.tee 3
                  i32.const 23794
                  i32.const 1
                  local.get 3
                  i32.load
                  i32.load offset=12
                  call_indirect (type 4)
                  local.get 0
                  i32.const 0
                  i32.store8 offset=152
                  block  ;; label = @8
                    local.get 1
                    i32.load offset=12
                    i64.load offset=12 align=4
                    i64.const 4294967296
                    i64.lt_u
                    br_if 0 (;@8;)
                    local.get 0
                    i32.load offset=32
                    local.tee 3
                    i32.const 115968
                    i32.const 1
                    local.get 3
                    i32.load
                    i32.load offset=12
                    call_indirect (type 4)
                    local.get 0
                    i32.const 0
                    i32.store8 offset=152
                    local.get 2
                    local.get 1
                    i32.load offset=12
                    i64.load offset=12 align=4
                    local.tee 9
                    i64.store
                    local.get 2
                    local.get 9
                    i64.store offset=32
                    local.get 0
                    local.get 2
                    call $fn_673
                    block  ;; label = @9
                      local.get 1
                      i32.load offset=12
                      i32.load offset=20
                      local.tee 3
                      local.get 3
                      i32.load
                      i32.load offset=112
                      call_indirect (type 1)
                      i32.eqz
                      if  ;; label = @10
                        local.get 0
                        i32.load8_u offset=152
                        local.set 3
                        br 1 (;@9;)
                      end
                      local.get 1
                      i32.load offset=12
                      i32.load offset=20
                      local.tee 3
                      local.get 3
                      i32.load
                      i32.load offset=48
                      call_indirect (type 1)
                      local.get 0
                      i32.load8_u offset=152
                      local.set 3
                      i32.const 0
                      i32.le_s
                      br_if 0 (;@9;)
                      block  ;; label = @10
                        local.get 3
                        i32.const 1
                        i32.and
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 0
                        i32.load8_u offset=166
                        i32.const 1
                        i32.and
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 0
                        i32.load offset=148
                        i32.const 0
                        i32.le_s
                        br_if 0 (;@10;)
                        i32.const 0
                        local.set 3
                        loop  ;; label = @11
                          local.get 0
                          i32.load offset=32
                          local.tee 4
                          i32.const 115965
                          local.get 4
                          i32.load
                          i32.load offset=8
                          call_indirect (type 2)
                          local.get 3
                          i32.const 1
                          i32.add
                          local.tee 3
                          local.get 0
                          i32.load offset=148
                          i32.lt_s
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 0
                      i32.load offset=32
                      local.tee 3
                      i32.const 70310
                      i32.const 1
                      local.get 3
                      i32.load
                      i32.load offset=12
                      call_indirect (type 4)
                      local.get 0
                      i32.const 0
                      i32.store8 offset=152
                      local.get 2
                      i32.const 60
                      i32.add
                      local.tee 3
                      local.get 1
                      i32.load offset=12
                      i32.load offset=20
                      local.tee 4
                      local.get 4
                      i32.load
                      i32.load offset=112
                      call_indirect (type 1)
                      if (result i32)  ;; label = @10
                        local.get 1
                        i32.load offset=12
                        i32.load offset=20
                        local.tee 1
                        local.get 1
                        i32.load
                        i32.load offset=48
                        call_indirect (type 1)
                      else
                        i32.const 0
                      end
                      call $fn_383
                      local.get 2
                      i32.load offset=64
                      local.get 2
                      i32.load8_s offset=71
                      local.tee 1
                      local.get 1
                      i32.const 0
                      i32.lt_s
                      local.tee 4
                      select
                      local.tee 5
                      if (result i32)  ;; label = @10
                        local.get 2
                        i32.load offset=60
                        local.get 3
                        local.get 4
                        select
                        local.set 1
                        block  ;; label = @11
                          local.get 0
                          i32.load8_u offset=152
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 0
                          i32.load8_u offset=166
                          i32.const 1
                          i32.and
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 0
                          i32.load offset=148
                          i32.const 0
                          i32.le_s
                          br_if 0 (;@11;)
                          i32.const 0
                          local.set 3
                          loop  ;; label = @12
                            local.get 0
                            i32.load offset=32
                            local.tee 4
                            i32.const 115965
                            local.get 4
                            i32.load
                            i32.load offset=8
                            call_indirect (type 2)
                            local.get 3
                            i32.const 1
                            i32.add
                            local.tee 3
                            local.get 0
                            i32.load offset=148
                            i32.lt_s
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 0
                        i32.load offset=32
                        local.tee 3
                        local.get 1
                        local.get 5
                        local.get 3
                        i32.load
                        i32.load offset=12
                        call_indirect (type 4)
                        local.get 0
                        i32.const 0
                        i32.store8 offset=152
                        local.get 2
                        i32.load8_u offset=71
                      else
                        local.get 1
                      end
                      i32.extend8_s
                      i32.const 0
                      i32.lt_s
                      if  ;; label = @10
                        local.get 2
                        i32.load offset=68
                        drop
                        local.get 2
                        i32.load offset=60
                        call $free
                      end
                      block  ;; label = @10
                        local.get 0
                        i32.load8_u offset=152
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 0
                        i32.load8_u offset=166
                        i32.const 1
                        i32.and
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 0
                        i32.load offset=148
                        i32.const 0
                        i32.le_s
                        br_if 0 (;@10;)
                        i32.const 0
                        local.set 3
                        loop  ;; label = @11
                          local.get 0
                          i32.load offset=32
                          local.tee 1
                          i32.const 115965
                          local.get 1
                          i32.load
                          i32.load offset=8
                          call_indirect (type 2)
                          local.get 3
                          i32.const 1
                          i32.add
                          local.tee 3
                          local.get 0
                          i32.load offset=148
                          i32.lt_s
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 0
                      i32.load offset=32
                      local.tee 1
                      i32.const 70302
                      i32.const 1
                      local.get 1
                      i32.load
                      i32.load offset=12
                      call_indirect (type 4)
                      local.get 0
                      i32.const 0
                      i32.store8 offset=152
                      br 1 (;@8;)
                    end
                    local.get 3
                    i32.const 1
                    i32.and
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    i32.load8_u offset=166
                    i32.const 1
                    i32.and
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    i32.load offset=148
                    i32.const 0
                    i32.le_s
                    br_if 0 (;@8;)
                    i32.const 0
                    local.set 3
                    loop  ;; label = @9
                      local.get 0
                      i32.load offset=32
                      local.tee 1
                      i32.const 115965
                      local.get 1
                      i32.load
                      i32.load offset=8
                      call_indirect (type 2)
                      local.get 3
                      i32.const 1
                      i32.add
                      local.tee 3
                      local.get 0
                      i32.load offset=148
                      i32.lt_s
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 0
                  i32.load offset=32
                  local.tee 1
                  i32.const 104767
                  i32.const 1
                  local.get 1
                  i32.load
                  i32.load offset=12
                  call_indirect (type 4)
                  local.get 0
                  i32.const 0
                  i32.store8 offset=152
                  local.get 0
                  i32.load offset=32
                  local.tee 1
                  i32.const 126299
                  local.get 1
                  i32.load
                  i32.load offset=8
                  call_indirect (type 2)
                  local.get 0
                  i32.const 1
                  i32.store8 offset=152
                end
                local.get 2
                i32.const 80
                i32.add
                global.set 0
                return
              end
              global.get 0
              i32.const 32
              i32.sub
              local.tee 3
              global.set 0
              local.get 0
              i32.const 0
              i32.store8 offset=165
              local.get 0
              i32.const 0
              i32.store16 offset=163 align=1
              local.get 0
              local.get 1
              i32.load offset=12
              local.tee 2
              i32.store offset=156
              local.get 0
              local.get 2
              call $fn_3693
              block  ;; label = @6
                local.get 0
                i32.load8_u offset=152
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 0
                i32.load8_u offset=166
                i32.const 1
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=148
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                i32.const 0
                local.set 2
                loop  ;; label = @7
                  local.get 0
                  i32.load offset=32
                  local.tee 4
                  i32.const 115965
                  local.get 4
                  i32.load
                  i32.load offset=8
                  call_indirect (type 2)
                  local.get 2
                  i32.const 1
                  i32.add
                  local.tee 2
                  local.get 0
                  i32.load offset=148
                  i32.lt_s
                  br_if 0 (;@7;)
                end
              end
              local.get 0
              i32.load offset=32
              local.tee 2
              i32.const 24234
              i32.const 2
              local.get 2
              i32.load
              i32.load offset=12
              call_indirect (type 4)
              local.get 0
              i32.const 0
              i32.store8 offset=152
              local.get 0
              i32.load offset=32
              local.tee 2
              i32.const 126299
              local.get 2
              i32.load
              i32.load offset=8
              call_indirect (type 2)
              local.get 0
              i32.const 1
              i32.store8 offset=152
              local.get 0
              local.get 0
              i32.load offset=148
              i32.const 1
              i32.add
              i32.store offset=148
              block  ;; label = @6
                local.get 0
                i32.load8_s offset=143
                i32.const 0
                i32.lt_s
                if  ;; label = @7
                  local.get 0
                  i32.load offset=132
                  i32.const 0
                  i32.store8
                  local.get 0
                  i32.const 0
                  i32.store offset=136
                  br 1 (;@6;)
                end
                local.get 0
                i32.const 0
                i32.store8 offset=143
                local.get 0
                i32.const 0
                i32.store8 offset=132
              end
              local.get 0
              i32.load offset=32
              local.set 4
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=16 align=4
              local.get 3
              i64.const 0
              i64.store offset=8 align=4
              local.get 3
              i32.const 908872
              i32.store offset=4
              local.get 3
              i32.const 1836984
              i32.store
              local.get 0
              local.get 3
              i32.store offset=32
              local.get 1
              i32.load offset=16
              local.tee 2
              i32.load offset=28
              local.tee 5
              if  ;; label = @6
                local.get 2
                i32.load offset=24
                local.tee 2
                local.get 5
                i32.const 2
                i32.shl
                i32.add
                local.set 5
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    i32.load
                    local.tee 6
                    local.get 6
                    i32.load
                    i32.load offset=12
                    call_indirect (type 1)
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 2
                    i32.load
                    call $fn_1151
                    local.get 0
                    i32.load8_u offset=152
                    br_if 0 (;@8;)
                    local.get 0
                    i32.load offset=32
                    local.tee 6
                    i32.const 126299
                    local.get 6
                    i32.load
                    i32.load offset=8
                    call_indirect (type 2)
                    local.get 0
                    i32.const 1
                    i32.store8 offset=152
                  end
                  local.get 2
                  i32.const 4
                  i32.add
                  local.tee 2
                  local.get 5
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              block  ;; label = @6
                local.get 1
                i32.load offset=12
                local.tee 1
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                i32.load8_u offset=54
                br_if 0 (;@6;)
                local.get 1
                i32.load offset=44
                i32.load8_u offset=28
                i32.const 12
                i32.ne
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=28
                i32.load8_u offset=26
                br_if 0 (;@6;)
                block  ;; label = @7
                  local.get 0
                  i32.load8_u offset=152
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load8_u offset=166
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load offset=148
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  i32.const 0
                  local.set 2
                  loop  ;; label = @8
                    local.get 0
                    i32.load offset=32
                    local.tee 1
                    i32.const 115965
                    local.get 1
                    i32.load
                    i32.load offset=8
                    call_indirect (type 2)
                    local.get 2
                    i32.const 1
                    i32.add
                    local.tee 2
                    local.get 0
                    i32.load offset=148
                    i32.lt_s
                    br_if 0 (;@8;)
                  end
                end
                local.get 0
                i32.load offset=32
                local.tee 1
                i32.const 90364
                i32.const 11
                local.get 1
                i32.load
                i32.load offset=12
                call_indirect (type 4)
                local.get 0
                i32.const 0
                i32.store8 offset=152
                local.get 0
                i32.load offset=32
                local.tee 1
                i32.const 126299
                local.get 1
                i32.load
                i32.load offset=8
                call_indirect (type 2)
                local.get 0
                i32.const 1
                i32.store8 offset=152
              end
              local.get 0
              local.get 0
              i32.load offset=148
              local.tee 1
              i32.const 1
              i32.sub
              i32.store offset=148
              block  ;; label = @6
                local.get 0
                i32.load8_u offset=152
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 0
                i32.load8_u offset=166
                i32.const 1
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                i32.const 2
                i32.lt_s
                br_if 0 (;@6;)
                i32.const 0
                local.set 2
                loop  ;; label = @7
                  local.get 0
                  i32.load offset=32
                  local.tee 1
                  i32.const 115965
                  local.get 1
                  i32.load
                  i32.load offset=8
                  call_indirect (type 2)
                  local.get 2
                  i32.const 1
                  i32.add
                  local.tee 2
                  local.get 0
                  i32.load offset=148
                  i32.lt_s
                  br_if 0 (;@7;)
                end
              end
              local.get 0
              i32.load offset=32
              local.tee 1
              i32.const 23794
              i32.const 1
              local.get 1
              i32.load
              i32.load offset=12
              call_indirect (type 4)
              i32.const 0
              local.set 2
              local.get 0
              i32.const 0
              i32.store8 offset=152
              local.get 0
              i32.load offset=32
              local.tee 1
              i32.const 126299
              local.get 1
              i32.load
              i32.load offset=8
              call_indirect (type 2)
              local.get 0
              local.get 4
              i32.store offset=32
              local.get 0
              i32.const 1
              i32.store8 offset=152
              local.get 0
              i32.load offset=136
              local.get 0
              i32.load8_s offset=143
              local.tee 1
              local.get 1
              i32.const 0
              i32.lt_s
              local.tee 1
              select
              local.tee 5
              if  ;; label = @6
                local.get 0
                i32.load offset=132
                local.get 0
                i32.const 132
                i32.add
                local.get 1
                select
                local.set 1
                block  ;; label = @7
                  local.get 0
                  i32.load8_u offset=166
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load offset=148
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  loop  ;; label = @8
                    local.get 0
                    i32.load offset=32
                    local.tee 4
                    i32.const 115965
                    local.get 4
                    i32.load
                    i32.load offset=8
                    call_indirect (type 2)
                    local.get 2
                    i32.const 1
                    i32.add
                    local.tee 2
                    local.get 0
                    i32.load offset=148
                    i32.lt_s
                    br_if 0 (;@8;)
                  end
                  local.get 0
                  i32.load offset=32
                  local.set 4
                end
                local.get 4
                local.get 1
                local.get 5
                local.get 4
                i32.load
                i32.load offset=12
                call_indirect (type 4)
                local.get 0
                i32.const 0
                i32.store8 offset=152
              end
              i32.const 0
              local.set 2
              local.get 3
              call $fn_993
              local.tee 1
              i32.load offset=4
              local.get 1
              i32.load8_s offset=11
              local.tee 4
              local.get 4
              i32.const 0
              i32.lt_s
              local.tee 4
              select
              local.tee 5
              if  ;; label = @6
                local.get 1
                i32.load
                local.get 1
                local.get 4
                select
                local.set 1
                block  ;; label = @7
                  local.get 0
                  i32.load8_u offset=152
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load8_u offset=166
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load offset=148
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  loop  ;; label = @8
                    local.get 0
                    i32.load offset=32
                    local.tee 4
                    i32.const 115965
                    local.get 4
                    i32.load
                    i32.load offset=8
                    call_indirect (type 2)
                    local.get 2
                    i32.const 1
                    i32.add
                    local.tee 2
                    local.get 0
                    i32.load offset=148
                    i32.lt_s
                    br_if 0 (;@8;)
                  end
                end
                local.get 0
                i32.load offset=32
                local.tee 2
                local.get 1
                local.get 5
                local.get 2
                i32.load
                i32.load offset=12
                call_indirect (type 4)
                local.get 0
                i32.const 0
                i32.store8 offset=152
              end
              local.get 0
              i32.const 0
              i32.store offset=156
              local.get 3
              i32.const 1836984
              i32.store
              local.get 3
              i32.load8_s offset=31
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 3
                i32.load offset=28
                drop
                local.get 3
                i32.load offset=20
                call $free
              end
              local.get 3
              i32.const 4
              i32.add
              call $fn_341
              drop
              local.get 3
              i32.const 32
              i32.add
              global.set 0
              return
            end
            local.get 0
            local.get 1
            i32.load offset=12
            call $fn_3693
            br 3 (;@1;)
          end
          local.get 0
          local.get 1
          i32.const 12
          i32.add
          local.get 1
          i32.load offset=64
          i32.const 1
          call $fn_1406
          br 2 (;@1;)
        end
        global.get 0
        i32.const 96
        i32.sub
        local.tee 2
        global.set 0
        local.get 1
        i32.load offset=12
        local.set 3
        block  ;; label = @3
          local.get 0
          i32.load8_u offset=152
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load8_u offset=166
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=148
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          i32.const 0
          local.set 1
          loop  ;; label = @4
            local.get 0
            i32.load offset=32
            local.tee 4
            i32.const 115965
            local.get 4
            i32.load
            i32.load offset=8
            call_indirect (type 2)
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            local.get 0
            i32.load offset=148
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.load offset=32
        local.tee 1
        i32.const 114199
        i32.const 7
        local.get 1
        i32.load
        i32.load offset=12
        call_indirect (type 4)
        local.get 0
        i32.const 0
        i32.store8 offset=152
        local.get 2
        local.get 3
        i64.load offset=12 align=4
        local.tee 9
        i64.store offset=16
        local.get 2
        local.get 9
        i64.store offset=72
        local.get 0
        local.get 2
        i32.const 16
        i32.add
        call $fn_673
        block  ;; label = @3
          local.get 0
          i32.load8_u offset=152
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load8_u offset=166
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=148
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          i32.const 0
          local.set 1
          loop  ;; label = @4
            local.get 0
            i32.load offset=32
            local.tee 4
            i32.const 115965
            local.get 4
            i32.load
            i32.load offset=8
            call_indirect (type 2)
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            local.get 0
            i32.load offset=148
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.load offset=32
        local.tee 1
        i32.const 24234
        i32.const 2
        local.get 1
        i32.load
        i32.load offset=12
        call_indirect (type 4)
        local.get 0
        i32.const 0
        i32.store8 offset=152
        local.get 0
        i32.load offset=32
        local.tee 1
        i32.const 126299
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 2)
        local.get 0
        i32.const 1
        i32.store8 offset=152
        local.get 0
        local.get 0
        i32.load offset=148
        i32.const 1
        i32.add
        i32.store offset=148
        local.get 2
        i32.const -64
        i32.sub
        local.get 3
        local.get 3
        i32.load
        i32.load offset=72
        call_indirect (type 2)
        block  ;; label = @3
          local.get 2
          i32.load offset=68
          local.tee 1
          if  ;; label = @4
            local.get 2
            i32.load offset=64
            local.tee 3
            local.get 1
            i32.const 72
            i32.mul
            i32.add
            local.set 4
            loop  ;; label = @5
              local.get 0
              local.get 3
              i32.const 4
              i32.add
              local.get 3
              i32.load offset=56
              i32.const 0
              call $fn_1406
              local.get 0
              local.get 3
              i32.load offset=68
              call $fn_1152
              local.tee 5
              call $fn_218
              local.tee 6
              if  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.load8_u offset=152
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load8_u offset=166
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  i32.const 0
                  local.set 1
                  local.get 0
                  i32.load offset=148
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  loop  ;; label = @8
                    local.get 0
                    i32.load offset=32
                    local.tee 7
                    i32.const 115965
                    local.get 7
                    i32.load
                    i32.load offset=8
                    call_indirect (type 2)
                    local.get 1
                    i32.const 1
                    i32.add
                    local.tee 1
                    local.get 0
                    i32.load offset=148
                    i32.lt_s
                    br_if 0 (;@8;)
                  end
                end
                local.get 0
                i32.load offset=32
                local.tee 1
                local.get 5
                local.get 6
                local.get 1
                i32.load
                i32.load offset=12
                call_indirect (type 4)
                local.get 0
                i32.const 0
                i32.store8 offset=152
              end
              local.get 3
              i32.load offset=68
              local.tee 1
              local.get 1
              i32.load
              i32.load offset=112
              call_indirect (type 1)
              local.set 5
              local.get 3
              i32.load offset=68
              local.set 1
              local.get 2
              i32.const 80
              i32.add
              local.tee 6
              local.get 0
              local.get 5
              if (result i32)  ;; label = @6
                local.get 1
                local.get 1
                i32.load
                i32.load offset=40
                call_indirect (type 1)
              else
                local.get 1
              end
              call $fn_672
              local.get 2
              local.get 2
              i32.load offset=84
              local.get 2
              i32.load8_s offset=91
              local.tee 1
              local.get 1
              i32.const 0
              i32.lt_s
              local.tee 1
              select
              i32.store offset=44
              local.get 2
              local.get 2
              i32.load offset=80
              local.get 6
              local.get 1
              select
              i32.store offset=40
              local.get 2
              local.get 2
              i64.load offset=40 align=4
              i64.store offset=8
              local.get 0
              local.get 2
              i32.const 8
              i32.add
              call $fn_673
              local.get 2
              i32.load8_s offset=91
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 2
                i32.load offset=88
                drop
                local.get 2
                i32.load offset=80
                call $free
              end
              block  ;; label = @6
                local.get 0
                i32.load8_u offset=152
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 0
                i32.load8_u offset=166
                i32.const 1
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                i32.const 0
                local.set 1
                local.get 0
                i32.load offset=148
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                loop  ;; label = @7
                  local.get 0
                  i32.load offset=32
                  local.tee 5
                  i32.const 115965
                  local.get 5
                  i32.load
                  i32.load offset=8
                  call_indirect (type 2)
                  local.get 1
                  i32.const 1
                  i32.add
                  local.tee 1
                  local.get 0
                  i32.load offset=148
                  i32.lt_s
                  br_if 0 (;@7;)
                end
              end
              local.get 0
              i32.load offset=32
              local.tee 1
              i32.const 115968
              i32.const 1
              local.get 1
              i32.load
              i32.load offset=12
              call_indirect (type 4)
              local.get 0
              i32.const 0
              i32.store8 offset=152
              local.get 2
              local.get 3
              i64.load offset=60 align=4
              local.tee 9
              i64.store
              local.get 2
              local.get 9
              i64.store offset=56
              local.get 0
              local.get 2
              call $fn_673
              block  ;; label = @6
                local.get 3
                i32.load offset=68
                local.tee 1
                local.get 1
                i32.load
                i32.load offset=112
                call_indirect (type 1)
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                i32.const 28
                i32.add
                local.tee 1
                local.get 3
                i32.load offset=68
                local.tee 5
                local.get 5
                i32.load
                i32.load offset=48
                call_indirect (type 1)
                call $fn_383
                local.get 2
                local.get 1
                i32.const 70310
                i32.const 1
                call $fn_260
                local.tee 1
                i32.load offset=8
                i32.store offset=48
                local.get 2
                local.get 1
                i64.load align=4
                i64.store offset=40
                local.get 1
                i64.const 0
                i64.store align=4
                local.get 1
                i32.const 0
                i32.store offset=8
                local.get 2
                local.get 2
                i32.const 40
                i32.add
                i32.const 70302
                i32.const 1
                call $fn_212
                local.tee 1
                i32.load offset=8
                i32.store offset=88
                local.get 2
                local.get 1
                i64.load align=4
                i64.store offset=80
                local.get 1
                i64.const 0
                i64.store align=4
                local.get 1
                i32.const 0
                i32.store offset=8
                local.get 2
                i32.load offset=84
                local.get 2
                i32.load8_s offset=91
                local.tee 1
                local.get 1
                i32.const 0
                i32.lt_s
                local.tee 5
                select
                local.tee 6
                if (result i32)  ;; label = @7
                  local.get 2
                  i32.load offset=80
                  local.get 2
                  i32.const 80
                  i32.add
                  local.get 5
                  select
                  local.set 5
                  block  ;; label = @8
                    local.get 0
                    i32.load8_u offset=152
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 0
                    i32.load8_u offset=166
                    i32.const 1
                    i32.and
                    i32.eqz
                    br_if 0 (;@8;)
                    i32.const 0
                    local.set 1
                    local.get 0
                    i32.load offset=148
                    i32.const 0
                    i32.le_s
                    br_if 0 (;@8;)
                    loop  ;; label = @9
                      local.get 0
                      i32.load offset=32
                      local.tee 7
                      i32.const 115965
                      local.get 7
                      i32.load
                      i32.load offset=8
                      call_indirect (type 2)
                      local.get 1
                      i32.const 1
                      i32.add
                      local.tee 1
                      local.get 0
                      i32.load offset=148
                      i32.lt_s
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 0
                  i32.load offset=32
                  local.tee 1
                  local.get 5
                  local.get 6
                  local.get 1
                  i32.load
                  i32.load offset=12
                  call_indirect (type 4)
                  local.get 0
                  i32.const 0
                  i32.store8 offset=152
                  local.get 2
                  i32.load8_u offset=91
                else
                  local.get 1
                end
                i32.extend8_s
                i32.const 0
                i32.lt_s
                if  ;; label = @7
                  local.get 2
                  i32.load offset=88
                  drop
                  local.get 2
                  i32.load offset=80
                  call $free
                end
                local.get 2
                i32.load8_s offset=51
                i32.const 0
                i32.lt_s
                if  ;; label = @7
                  local.get 2
                  i32.load offset=48
                  drop
                  local.get 2
                  i32.load offset=40
                  call $free
                end
                local.get 2
                i32.load8_s offset=39
                i32.const 0
                i32.ge_s
                br_if 0 (;@6;)
                local.get 2
                i32.load offset=36
                drop
                local.get 2
                i32.load offset=28
                call $free
              end
              block  ;; label = @6
                local.get 0
                i32.load8_u offset=152
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 0
                i32.load8_u offset=166
                i32.const 1
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                i32.const 0
                local.set 1
                local.get 0
                i32.load offset=148
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                loop  ;; label = @7
                  local.get 0
                  i32.load offset=32
                  local.tee 5
                  i32.const 115965
                  local.get 5
                  i32.load
                  i32.load offset=8
                  call_indirect (type 2)
                  local.get 1
                  i32.const 1
                  i32.add
                  local.tee 1
                  local.get 0
                  i32.load offset=148
                  i32.lt_s
                  br_if 0 (;@7;)
                end
              end
              i32.const 1
              local.set 1
              local.get 0
              i32.load offset=32
              local.tee 5
              i32.const 104767
              i32.const 1
              local.get 5
              i32.load
              i32.load offset=12
              call_indirect (type 4)
              local.get 0
              i32.const 0
              i32.store8 offset=152
              local.get 0
              i32.load offset=32
              local.tee 5
              i32.const 126299
              local.get 5
              i32.load
              i32.load offset=8
              call_indirect (type 2)
              local.get 0
              i32.const 1
              i32.store8 offset=152
              local.get 3
              i32.const 72
              i32.add
              local.tee 3
              local.get 4
              i32.ne
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          local.get 0
          i32.load8_u offset=152
          local.set 1
        end
        local.get 0
        local.get 0
        i32.load offset=148
        local.tee 3
        i32.const 1
        i32.sub
        i32.store offset=148
        block  ;; label = @3
          local.get 1
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load8_u offset=166
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.const 2
          i32.lt_s
          br_if 0 (;@3;)
          i32.const 0
          local.set 1
          loop  ;; label = @4
            local.get 0
            i32.load offset=32
            local.tee 3
            i32.const 115965
            local.get 3
            i32.load
            i32.load offset=8
            call_indirect (type 2)
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            local.get 0
            i32.load offset=148
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.load offset=32
        local.tee 1
        i32.const 80439
        i32.const 2
        local.get 1
        i32.load
        i32.load offset=12
        call_indirect (type 4)
        local.get 0
        i32.const 0
        i32.store8 offset=152
        local.get 0
        i32.load offset=32
        local.tee 1
        i32.const 126299
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 2)
        local.get 0
        i32.const 1
        i32.store8 offset=152
        local.get 2
        i32.const 96
        i32.add
        global.set 0
      end
      return
    end
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=152
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=166
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=148
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 0
      local.set 1
      loop  ;; label = @2
        local.get 0
        i32.load offset=32
        local.tee 2
        i32.const 115965
        local.get 2
        i32.load
        i32.load offset=8
        call_indirect (type 2)
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 0
        i32.load offset=148
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load offset=32
    local.tee 1
    i32.const 104767
    i32.const 1
    local.get 1
    i32.load
    i32.load offset=12
    call_indirect (type 4)
    local.get 0
    i32.const 0
    i32.store8 offset=152
    local.get 0
    i32.load offset=32
    local.tee 1
    i32.const 126299
    local.get 1
    i32.load
    i32.load offset=8
    call_indirect (type 2)
    local.get 0
    i32.const 1
    i32.store8 offset=152)
  ;; Function 6072
  ;; Public source: SkSL::GLSLCodeGenerator::writeVarDeclaration(SkSL::VarDeclaration const&, bool) | src/sksl/codegen/SkSLGLSLCodeGenerator.cpp | match: close
  (func $fn_6072 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    local.get 1
    i32.load offset=12
    local.tee 5
    local.get 5
    i32.load
    i32.load offset=12
    call_indirect (type 1)
    local.get 5
    i32.load offset=28
    local.get 2
    call $fn_1406
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.load8_u offset=28
      i32.const 8
      i32.and
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=16
      i32.load8_u offset=28
      local.tee 2
      i32.const 10
      i32.gt_u
      br_if 0 (;@1;)
      i32.const 1
      local.get 2
      i32.shl
      i32.const 1216
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=152
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=166
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=148
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          i32.load offset=32
          local.tee 4
          i32.const 115965
          local.get 4
          i32.load
          i32.load offset=8
          call_indirect (type 2)
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          local.get 0
          i32.load offset=148
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load offset=32
      local.tee 2
      i32.const 114501
      i32.const 8
      local.get 2
      i32.load
      i32.load offset=12
      call_indirect (type 4)
      local.get 0
      i32.const 0
      i32.store8 offset=152
    end
    local.get 0
    local.get 1
    i32.load offset=16
    call $fn_1152
    local.tee 4
    call $fn_218
    local.tee 6
    if  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=152
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=166
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=148
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          i32.load offset=32
          local.tee 7
          i32.const 115965
          local.get 7
          i32.load
          i32.load offset=8
          call_indirect (type 2)
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          local.get 0
          i32.load offset=148
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load offset=32
      local.tee 2
      local.get 4
      local.get 6
      local.get 2
      i32.load
      i32.load offset=12
      call_indirect (type 4)
      local.get 0
      i32.const 0
      i32.store8 offset=152
    end
    local.get 3
    i32.const 60
    i32.add
    local.tee 2
    local.get 0
    local.get 1
    i32.load offset=16
    call $fn_672
    local.get 3
    local.get 3
    i32.load offset=64
    local.get 3
    i32.load8_s offset=71
    local.tee 4
    local.get 4
    i32.const 0
    i32.lt_s
    local.tee 4
    select
    i32.store offset=76
    local.get 3
    local.get 3
    i32.load offset=60
    local.get 2
    local.get 4
    select
    i32.store offset=72
    local.get 3
    local.get 3
    i64.load offset=72 align=4
    i64.store offset=32
    local.get 0
    local.get 3
    i32.const 32
    i32.add
    call $fn_673
    local.get 3
    i32.load8_s offset=71
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 3
      i32.load offset=68
      drop
      local.get 3
      i32.load offset=60
      call $free
    end
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=152
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=166
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=148
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 0
      local.set 2
      loop  ;; label = @2
        local.get 0
        i32.load offset=32
        local.tee 4
        i32.const 115965
        local.get 4
        i32.load
        i32.load offset=8
        call_indirect (type 2)
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 0
        i32.load offset=148
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load offset=32
    local.tee 2
    i32.const 115968
    i32.const 1
    local.get 2
    i32.load
    i32.load offset=12
    call_indirect (type 4)
    local.get 0
    i32.const 0
    i32.store8 offset=152
    local.get 3
    i32.const 52
    i32.add
    local.get 5
    local.get 5
    i32.load
    i32.load offset=28
    call_indirect (type 2)
    local.get 3
    local.get 3
    i64.load offset=52 align=4
    i64.store offset=24
    local.get 0
    local.get 3
    i32.const 24
    i32.add
    call $fn_673
    local.get 1
    i32.load offset=20
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=152
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=166
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=148
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          i32.load offset=32
          local.tee 4
          i32.const 115965
          local.get 4
          i32.load
          i32.load offset=8
          call_indirect (type 2)
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          local.get 0
          i32.load offset=148
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load offset=32
      local.tee 2
      i32.const 70310
      i32.const 1
      local.get 2
      i32.load
      i32.load offset=12
      call_indirect (type 4)
      local.get 0
      i32.const 0
      i32.store8 offset=152
      local.get 3
      i32.const 60
      i32.add
      local.tee 4
      local.get 1
      i32.load offset=20
      call $fn_383
      local.get 3
      i32.load offset=64
      local.get 3
      i32.load8_s offset=71
      local.tee 2
      local.get 2
      i32.const 0
      i32.lt_s
      local.tee 6
      select
      local.tee 7
      if (result i32)  ;; label = @2
        local.get 3
        i32.load offset=60
        local.get 4
        local.get 6
        select
        local.set 4
        block  ;; label = @3
          local.get 0
          i32.load8_u offset=152
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load8_u offset=166
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=148
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 0
            i32.load offset=32
            local.tee 6
            i32.const 115965
            local.get 6
            i32.load
            i32.load offset=8
            call_indirect (type 2)
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            local.get 0
            i32.load offset=148
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.load offset=32
        local.tee 2
        local.get 4
        local.get 7
        local.get 2
        i32.load
        i32.load offset=12
        call_indirect (type 4)
        local.get 0
        i32.const 0
        i32.store8 offset=152
        local.get 3
        i32.load8_u offset=71
      else
        local.get 2
      end
      i32.extend8_s
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 3
        i32.load offset=68
        drop
        local.get 3
        i32.load offset=60
        call $free
      end
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=152
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=166
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=148
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          i32.load offset=32
          local.tee 4
          i32.const 115965
          local.get 4
          i32.load
          i32.load offset=8
          call_indirect (type 2)
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          local.get 0
          i32.load offset=148
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load offset=32
      local.tee 2
      i32.const 70302
      i32.const 1
      local.get 2
      i32.load
      i32.load offset=12
      call_indirect (type 4)
      local.get 0
      i32.const 0
      i32.store8 offset=152
    end
    local.get 1
    i32.load offset=24
    if  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=152
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=166
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=148
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          i32.load offset=32
          local.tee 4
          i32.const 115965
          local.get 4
          i32.load
          i32.load offset=8
          call_indirect (type 2)
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          local.get 0
          i32.load offset=148
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load offset=32
      local.tee 2
      i32.const 115490
      i32.const 3
      local.get 2
      i32.load
      i32.load offset=12
      call_indirect (type 4)
      local.get 0
      i32.const 0
      i32.store8 offset=152
      local.get 0
      local.get 1
      i32.load offset=24
      i32.const 17
      call $fn_369
    end
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=161
      br_if 0 (;@1;)
      local.get 5
      i32.load offset=20
      local.tee 2
      local.get 0
      i32.load offset=8
      i32.load offset=340
      local.get 2
      i32.load
      i32.load offset=28
      call_indirect (type 3)
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=28
      local.tee 2
      i32.load8_u offset=20
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        local.get 1
        i32.load offset=4
        local.set 1
        local.get 3
        i32.const 39
        i32.store offset=44
        local.get 3
        i32.const 65931
        i32.store offset=40
        local.get 3
        local.get 1
        i32.store offset=48
        local.get 3
        local.get 1
        i32.store offset=20
        local.get 3
        local.get 3
        i64.load offset=40 align=4
        i64.store offset=8
        local.get 3
        i32.const 20
        i32.add
        local.get 3
        i32.const 8
        i32.add
        call $fn_233
        br 1 (;@1;)
      end
      local.get 2
      i32.load offset=56
      local.tee 1
      if (result i32)  ;; label = @2
        local.get 1
        call $fn_218
        local.set 4
        local.get 0
        i32.const 40
        i32.add
        local.tee 2
        i32.const 114364
        i32.const 11
        local.get 0
        i32.load offset=40
        i32.load offset=8
        call_indirect (type 5)
        drop
        local.get 2
        local.get 1
        local.get 4
        call $fn_396
        drop
        local.get 2
        i32.const 118063
        i32.const 11
        local.get 0
        i32.load offset=40
        i32.load offset=8
        call_indirect (type 5)
        drop
        local.get 0
        i32.load offset=28
      else
        local.get 2
      end
      i32.load offset=60
      local.tee 1
      if  ;; label = @2
        local.get 1
        call $fn_218
        local.set 4
        local.get 0
        i32.const 40
        i32.add
        local.tee 2
        i32.const 114364
        i32.const 11
        local.get 0
        i32.load offset=40
        i32.load offset=8
        call_indirect (type 5)
        drop
        local.get 2
        local.get 1
        local.get 4
        call $fn_396
        drop
        local.get 2
        i32.const 118063
        i32.const 11
        local.get 0
        i32.load offset=40
        i32.load offset=8
        call_indirect (type 5)
        drop
      end
      local.get 0
      i32.const 1
      i32.store8 offset=161
    end
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=162
      br_if 0 (;@1;)
      local.get 5
      i32.load offset=20
      local.tee 1
      local.get 0
      i32.load offset=8
      i32.load offset=344
      local.get 1
      i32.load
      i32.load offset=28
      call_indirect (type 3)
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.store8 offset=162
    end
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=152
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=166
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=148
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 0
      local.set 2
      loop  ;; label = @2
        local.get 0
        i32.load offset=32
        local.tee 1
        i32.const 115965
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 2)
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 0
        i32.load offset=148
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load offset=32
    local.tee 1
    i32.const 104767
    i32.const 1
    local.get 1
    i32.load
    i32.load offset=12
    call_indirect (type 4)
    local.get 0
    i32.const 0
    i32.store8 offset=152
    local.get 3
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 6073
  ;; Public source: SkSL::GLSLCodeGenerator::writeMinAbsHack(SkSL::Expression&, SkSL::Expression&) | src/sksl/codegen/SkSLGLSLCodeGenerator.cpp | match: exact
  (func $fn_6073 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    local.get 0
    i32.load offset=144
    local.tee 4
    i32.const 1
    i32.add
    i32.store offset=144
    local.get 3
    i32.const 112
    i32.add
    local.tee 5
    local.get 4
    call $fn_383
    local.get 3
    local.get 5
    i32.const 42690
    i32.const 13
    call $fn_260
    local.tee 4
    i32.load offset=8
    i32.store offset=136
    local.get 3
    local.get 4
    i64.load align=4
    i64.store offset=128
    local.get 4
    i64.const 0
    i64.store align=4
    local.get 4
    i32.const 0
    i32.store offset=8
    local.get 3
    i32.load8_s offset=123
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 3
      i32.load offset=120
      drop
      local.get 3
      i32.load offset=112
      call $free
    end
    local.get 0
    local.get 0
    i32.load offset=144
    local.tee 4
    i32.const 1
    i32.add
    i32.store offset=144
    local.get 3
    i32.const 96
    i32.add
    local.tee 5
    local.get 4
    call $fn_383
    local.get 3
    local.get 5
    i32.const 42690
    i32.const 13
    call $fn_260
    local.tee 4
    i32.load offset=8
    i32.store offset=120
    local.get 3
    local.get 4
    i64.load align=4
    i64.store offset=112
    local.get 4
    i64.const 0
    i64.store align=4
    local.get 4
    i32.const 0
    i32.store offset=8
    local.get 3
    i32.load8_s offset=107
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 3
      i32.load offset=104
      drop
      local.get 3
      i32.load offset=96
      call $free
    end
    local.get 3
    i32.const 0
    i32.store8 offset=24
    local.get 3
    i32.const 538976288
    i32.store offset=20
    local.get 3
    i32.const 4
    i32.store8 offset=31
    local.get 3
    local.get 3
    i32.const 20
    i32.add
    local.get 0
    local.get 1
    i32.load offset=12
    call $fn_1152
    local.tee 4
    local.get 4
    call $fn_218
    call $fn_212
    local.tee 4
    i32.load offset=8
    i32.store offset=40
    local.get 3
    local.get 4
    i64.load align=4
    i64.store offset=32
    local.get 4
    i64.const 0
    i64.store align=4
    local.get 4
    i32.const 0
    i32.store offset=8
    local.get 3
    i32.const 8
    i32.add
    local.tee 4
    local.get 0
    local.get 1
    i32.load offset=12
    call $fn_672
    local.get 3
    local.get 3
    i32.const 32
    i32.add
    local.get 3
    i32.load offset=8
    local.get 4
    local.get 3
    i32.load8_s offset=19
    local.tee 4
    i32.const 0
    i32.lt_s
    local.tee 5
    select
    local.get 3
    i32.load offset=12
    local.get 4
    local.get 5
    select
    call $fn_212
    local.tee 4
    i32.load offset=8
    i32.store offset=56
    local.get 3
    local.get 4
    i64.load align=4
    i64.store offset=48
    local.get 4
    i64.const 0
    i64.store align=4
    local.get 4
    i32.const 0
    i32.store offset=8
    local.get 3
    local.get 3
    i32.const 48
    i32.add
    i32.const 115968
    i32.const 1
    call $fn_212
    local.tee 4
    i32.load offset=8
    i32.store offset=72
    local.get 3
    local.get 4
    i64.load align=4
    i64.store offset=64
    local.get 4
    i64.const 0
    i64.store align=4
    local.get 4
    i32.const 0
    i32.store offset=8
    local.get 3
    local.get 3
    i32.const -64
    i32.sub
    local.get 3
    i32.load offset=128
    local.get 3
    i32.const 128
    i32.add
    local.get 3
    i32.load8_s offset=139
    local.tee 4
    i32.const 0
    i32.lt_s
    local.tee 5
    select
    local.get 3
    i32.load offset=132
    local.get 4
    local.get 5
    select
    call $fn_212
    local.tee 4
    i32.load offset=8
    i32.store offset=88
    local.get 3
    local.get 4
    i64.load align=4
    i64.store offset=80
    local.get 4
    i64.const 0
    i64.store align=4
    local.get 4
    i32.const 0
    i32.store offset=8
    local.get 3
    local.get 3
    i32.const 80
    i32.add
    i32.const 120322
    i32.const 2
    call $fn_212
    local.tee 4
    i32.load offset=8
    i32.store offset=104
    local.get 3
    local.get 4
    i64.load align=4
    i64.store offset=96
    local.get 4
    i64.const 0
    i64.store align=4
    local.get 4
    i32.const 0
    i32.store offset=8
    local.get 0
    i32.const 132
    i32.add
    local.tee 5
    local.get 3
    i32.load offset=96
    local.get 3
    i32.const 96
    i32.add
    local.get 3
    i32.load8_s offset=107
    local.tee 4
    i32.const 0
    i32.lt_s
    local.tee 6
    select
    local.get 3
    i32.load offset=100
    local.get 4
    local.get 6
    select
    call $fn_212
    drop
    local.get 3
    i32.load8_s offset=107
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 3
      i32.load offset=104
      drop
      local.get 3
      i32.load offset=96
      call $free
    end
    local.get 3
    i32.load8_s offset=91
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 3
      i32.load offset=88
      drop
      local.get 3
      i32.load offset=80
      call $free
    end
    local.get 3
    i32.load8_s offset=75
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 3
      i32.load offset=72
      drop
      local.get 3
      i32.load offset=64
      call $free
    end
    local.get 3
    i32.load8_s offset=59
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 3
      i32.load offset=56
      drop
      local.get 3
      i32.load offset=48
      call $free
    end
    local.get 3
    i32.load8_s offset=19
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 3
      i32.load offset=16
      drop
      local.get 3
      i32.load offset=8
      call $free
    end
    local.get 3
    i32.load8_s offset=43
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 3
      i32.load offset=40
      drop
      local.get 3
      i32.load offset=32
      call $free
    end
    local.get 3
    i32.load8_s offset=31
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 3
      i32.load offset=28
      drop
      local.get 3
      i32.load offset=20
      call $free
    end
    local.get 3
    i32.const 0
    i32.store8 offset=24
    local.get 3
    i32.const 538976288
    i32.store offset=20
    local.get 3
    i32.const 4
    i32.store8 offset=31
    local.get 3
    local.get 3
    i32.const 20
    i32.add
    local.get 0
    local.get 2
    i32.load offset=12
    call $fn_1152
    local.tee 4
    local.get 4
    call $fn_218
    call $fn_212
    local.tee 4
    i32.load offset=8
    i32.store offset=40
    local.get 3
    local.get 4
    i64.load align=4
    i64.store offset=32
    local.get 4
    i64.const 0
    i64.store align=4
    local.get 4
    i32.const 0
    i32.store offset=8
    local.get 3
    i32.const 8
    i32.add
    local.tee 4
    local.get 0
    local.get 2
    i32.load offset=12
    call $fn_672
    local.get 3
    local.get 3
    i32.const 32
    i32.add
    local.get 3
    i32.load offset=8
    local.get 4
    local.get 3
    i32.load8_s offset=19
    local.tee 4
    i32.const 0
    i32.lt_s
    local.tee 6
    select
    local.get 3
    i32.load offset=12
    local.get 4
    local.get 6
    select
    call $fn_212
    local.tee 4
    i32.load offset=8
    i32.store offset=56
    local.get 3
    local.get 4
    i64.load align=4
    i64.store offset=48
    local.get 4
    i64.const 0
    i64.store align=4
    local.get 4
    i32.const 0
    i32.store offset=8
    local.get 3
    local.get 3
    i32.const 48
    i32.add
    i32.const 115968
    i32.const 1
    call $fn_212
    local.tee 4
    i32.load offset=8
    i32.store offset=72
    local.get 3
    local.get 4
    i64.load align=4
    i64.store offset=64
    local.get 4
    i64.const 0
    i64.store align=4
    local.get 4
    i32.const 0
    i32.store offset=8
    local.get 3
    local.get 3
    i32.const -64
    i32.sub
    local.get 3
    i32.load offset=112
    local.get 3
    i32.const 112
    i32.add
    local.get 3
    i32.load8_s offset=123
    local.tee 4
    i32.const 0
    i32.lt_s
    local.tee 6
    select
    local.get 3
    i32.load offset=116
    local.get 4
    local.get 6
    select
    call $fn_212
    local.tee 4
    i32.load offset=8
    i32.store offset=88
    local.get 3
    local.get 4
    i64.load align=4
    i64.store offset=80
    local.get 4
    i64.const 0
    i64.store align=4
    local.get 4
    i32.const 0
    i32.store offset=8
    local.get 3
    local.get 3
    i32.const 80
    i32.add
    i32.const 120322
    i32.const 2
    call $fn_212
    local.tee 4
    i32.load offset=8
    i32.store offset=104
    local.get 3
    local.get 4
    i64.load align=4
    i64.store offset=96
    local.get 4
    i64.const 0
    i64.store align=4
    local.get 4
    i32.const 0
    i32.store offset=8
    local.get 5
    local.get 3
    i32.load offset=96
    local.get 3
    i32.const 96
    i32.add
    local.get 3
    i32.load8_s offset=107
    local.tee 4
    i32.const 0
    i32.lt_s
    local.tee 5
    select
    local.get 3
    i32.load offset=100
    local.get 4
    local.get 5
    select
    call $fn_212
    drop
    local.get 3
    i32.load8_s offset=107
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 3
      i32.load offset=104
      drop
      local.get 3
      i32.load offset=96
      call $free
    end
    local.get 3
    i32.load8_s offset=91
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 3
      i32.load offset=88
      drop
      local.get 3
      i32.load offset=80
      call $free
    end
    local.get 3
    i32.load8_s offset=75
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 3
      i32.load offset=72
      drop
      local.get 3
      i32.load offset=64
      call $free
    end
    local.get 3
    i32.load8_s offset=59
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 3
      i32.load offset=56
      drop
      local.get 3
      i32.load offset=48
      call $free
    end
    local.get 3
    i32.load8_s offset=19
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 3
      i32.load offset=16
      drop
      local.get 3
      i32.load offset=8
      call $free
    end
    local.get 3
    i32.load8_s offset=43
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 3
      i32.load offset=40
      drop
      local.get 3
      i32.load offset=32
      call $free
    end
    local.get 3
    i32.load8_s offset=31
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 3
      i32.load offset=28
      drop
      local.get 3
      i32.load offset=20
      call $free
    end
    block  ;; label = @1
      local.get 3
      i32.load offset=132
      local.get 3
      i32.load8_s offset=139
      local.tee 7
      local.get 7
      i32.const 0
      i32.lt_s
      select
      local.tee 5
      i32.const 2
      i32.add
      local.tee 4
      i32.const 2147483640
      i32.ge_u
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          i32.const 11
          i32.ge_u
          if  ;; label = @4
            local.get 4
            i32.const 7
            i32.or
            local.tee 8
            i32.const 1
            i32.add
            call $allocate_or_abort_207
            local.set 6
            local.get 3
            local.get 4
            i32.store offset=84
            local.get 3
            local.get 6
            i32.store offset=80
            local.get 3
            local.get 8
            i32.const 2147483647
            i32.sub
            i32.store offset=88
            local.get 6
            i32.const 10280
            i32.store16 align=1
            local.get 6
            i32.const 2
            i32.add
            local.set 4
            br 1 (;@3;)
          end
          local.get 3
          i32.const 0
          i32.store offset=88
          local.get 3
          i64.const 0
          i64.store offset=80
          local.get 3
          i32.const 10280
          i32.store16 offset=80
          local.get 3
          local.get 4
          i32.store8 offset=91
          local.get 3
          i32.const 80
          i32.add
          i32.const 2
          i32.or
          local.set 4
          local.get 5
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 3
        i32.load offset=128
        local.get 3
        i32.const 128
        i32.add
        local.get 7
        i32.const 0
        i32.lt_s
        select
        local.get 5
        memory.copy
      end
      local.get 4
      local.get 5
      i32.add
      i32.const 0
      i32.store8
      local.get 3
      local.get 3
      i32.const 80
      i32.add
      i32.const 115490
      i32.const 3
      call $fn_212
      local.tee 4
      i32.load offset=8
      i32.store offset=104
      local.get 3
      local.get 4
      i64.load align=4
      i64.store offset=96
      local.get 4
      i64.const 0
      i64.store align=4
      local.get 4
      i32.const 0
      i32.store offset=8
      local.get 3
      i32.load offset=100
      local.get 3
      i32.load8_s offset=107
      local.tee 4
      local.get 4
      i32.const 0
      i32.lt_s
      local.tee 5
      select
      local.tee 6
      if (result i32)  ;; label = @2
        local.get 3
        i32.load offset=96
        local.get 3
        i32.const 96
        i32.add
        local.get 5
        select
        local.set 5
        block  ;; label = @3
          local.get 0
          i32.load8_u offset=152
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load8_u offset=166
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=148
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          i32.const 0
          local.set 4
          loop  ;; label = @4
            local.get 0
            i32.load offset=32
            local.tee 7
            i32.const 115965
            local.get 7
            i32.load
            i32.load offset=8
            call_indirect (type 2)
            local.get 4
            i32.const 1
            i32.add
            local.tee 4
            local.get 0
            i32.load offset=148
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.load offset=32
        local.tee 4
        local.get 5
        local.get 6
        local.get 4
        i32.load
        i32.load offset=12
        call_indirect (type 4)
        local.get 0
        i32.const 0
        i32.store8 offset=152
        local.get 3
        i32.load8_u offset=107
      else
        local.get 4
      end
      i32.extend8_s
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 3
        i32.load offset=104
        drop
        local.get 3
        i32.load offset=96
        call $free
      end
      local.get 3
      i32.load8_s offset=91
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 3
        i32.load offset=88
        drop
        local.get 3
        i32.load offset=80
        call $free
      end
      local.get 0
      local.get 1
      i32.const 16
      call $fn_369
      local.get 3
      i32.load offset=116
      local.get 3
      i32.load8_s offset=123
      local.tee 6
      local.get 6
      i32.const 0
      i32.lt_s
      select
      local.tee 1
      i32.const 5
      i32.add
      local.tee 4
      i32.const 2147483640
      i32.ge_u
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          i32.const 11
          i32.ge_u
          if  ;; label = @4
            local.get 4
            i32.const 7
            i32.or
            local.tee 7
            i32.const 1
            i32.add
            call $allocate_or_abort_207
            local.set 5
            local.get 3
            local.get 4
            i32.store offset=84
            local.get 3
            local.get 5
            i32.store offset=80
            local.get 3
            local.get 7
            i32.const 2147483647
            i32.sub
            i32.store offset=88
            local.get 5
            i32.const 111600
            i32.load8_u
            i32.store8 offset=4
            local.get 5
            i32.const 111596
            i32.load align=1
            i32.store align=1
            local.get 5
            i32.const 5
            i32.add
            local.set 4
            br 1 (;@3;)
          end
          local.get 3
          i64.const 0
          i64.store offset=84 align=4
          local.get 3
          i32.const 111600
          i32.load8_u
          i32.store8 offset=84
          local.get 3
          local.get 4
          i32.store8 offset=91
          local.get 3
          i32.const 111596
          i32.load align=1
          i32.store offset=80
          local.get 3
          i32.const 85
          i32.add
          local.set 4
          local.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 3
        i32.load offset=112
        local.get 3
        i32.const 112
        i32.add
        local.get 6
        i32.const 0
        i32.lt_s
        select
        local.get 1
        memory.copy
      end
      local.get 1
      local.get 4
      i32.add
      i32.const 0
      i32.store8
      local.get 3
      local.get 3
      i32.const 80
      i32.add
      i32.const 115490
      i32.const 3
      call $fn_212
      local.tee 1
      i32.load offset=8
      i32.store offset=104
      local.get 3
      local.get 1
      i64.load align=4
      i64.store offset=96
      local.get 1
      i64.const 0
      i64.store align=4
      local.get 1
      i32.const 0
      i32.store offset=8
      local.get 3
      i32.load offset=100
      local.get 3
      i32.load8_s offset=107
      local.tee 1
      local.get 1
      i32.const 0
      i32.lt_s
      local.tee 4
      select
      local.tee 5
      if (result i32)  ;; label = @2
        local.get 3
        i32.load offset=96
        local.get 3
        i32.const 96
        i32.add
        local.get 4
        select
        local.set 1
        block  ;; label = @3
          local.get 0
          i32.load8_u offset=152
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load8_u offset=166
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=148
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          i32.const 0
          local.set 4
          loop  ;; label = @4
            local.get 0
            i32.load offset=32
            local.tee 6
            i32.const 115965
            local.get 6
            i32.load
            i32.load offset=8
            call_indirect (type 2)
            local.get 4
            i32.const 1
            i32.add
            local.tee 4
            local.get 0
            i32.load offset=148
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.load offset=32
        local.tee 4
        local.get 1
        local.get 5
        local.get 4
        i32.load
        i32.load offset=12
        call_indirect (type 4)
        local.get 0
        i32.const 0
        i32.store8 offset=152
        local.get 3
        i32.load8_u offset=107
      else
        local.get 1
      end
      i32.extend8_s
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 3
        i32.load offset=104
        drop
        local.get 3
        i32.load offset=96
        call $free
      end
      local.get 3
      i32.load8_s offset=91
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 3
        i32.load offset=88
        drop
        local.get 3
        i32.load offset=80
        call $free
      end
      local.get 0
      local.get 2
      i32.const 16
      call $fn_369
      local.get 3
      i32.load offset=132
      local.get 3
      i32.load8_s offset=139
      local.tee 5
      local.get 5
      i32.const 0
      i32.lt_s
      select
      local.tee 1
      i32.const 4
      i32.add
      local.tee 2
      i32.const 2147483640
      i32.ge_u
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.const 11
          i32.ge_u
          if  ;; label = @4
            local.get 2
            i32.const 7
            i32.or
            local.tee 6
            i32.const 1
            i32.add
            call $allocate_or_abort_207
            local.set 4
            local.get 3
            local.get 2
            i32.store offset=52
            local.get 3
            local.get 4
            i32.store offset=48
            local.get 3
            local.get 6
            i32.const 2147483647
            i32.sub
            i32.store offset=56
            local.get 4
            i32.const 541007913
            i32.store align=1
            local.get 4
            i32.const 4
            i32.add
            local.set 4
            br 1 (;@3;)
          end
          local.get 3
          i64.const 0
          i64.store offset=52 align=4
          local.get 3
          i32.const 541007913
          i32.store offset=48
          local.get 3
          local.get 2
          i32.store8 offset=59
          local.get 3
          i32.const 52
          i32.add
          local.set 4
          local.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 3
        i32.load offset=128
        local.get 3
        i32.const 128
        i32.add
        local.get 5
        i32.const 0
        i32.lt_s
        select
        local.get 1
        memory.copy
      end
      local.get 1
      local.get 4
      i32.add
      i32.const 0
      i32.store8
      local.get 3
      local.get 3
      i32.const 48
      i32.add
      i32.const 115623
      i32.const 3
      call $fn_212
      local.tee 1
      i32.load offset=8
      i32.store offset=72
      local.get 3
      local.get 1
      i64.load align=4
      i64.store offset=64
      local.get 1
      i64.const 0
      i64.store align=4
      local.get 1
      i32.const 0
      i32.store offset=8
      local.get 3
      local.get 3
      i32.const -64
      i32.sub
      local.get 3
      i32.load offset=112
      local.get 3
      i32.const 112
      i32.add
      local.get 3
      i32.load8_s offset=123
      local.tee 1
      i32.const 0
      i32.lt_s
      local.tee 2
      select
      local.get 3
      i32.load offset=116
      local.get 1
      local.get 2
      select
      call $fn_212
      local.tee 1
      i32.load offset=8
      i32.store offset=88
      local.get 3
      local.get 1
      i64.load align=4
      i64.store offset=80
      local.get 1
      i64.const 0
      i64.store align=4
      local.get 1
      i32.const 0
      i32.store offset=8
      local.get 3
      local.get 3
      i32.const 80
      i32.add
      i32.const 111313
      i32.const 1
      call $fn_212
      local.tee 1
      i32.load offset=8
      i32.store offset=104
      local.get 3
      local.get 1
      i64.load align=4
      i64.store offset=96
      local.get 1
      i64.const 0
      i64.store align=4
      local.get 1
      i32.const 0
      i32.store offset=8
      local.get 3
      i32.load offset=100
      local.get 3
      i32.load8_s offset=107
      local.tee 1
      local.get 1
      i32.const 0
      i32.lt_s
      local.tee 2
      select
      local.tee 5
      if (result i32)  ;; label = @2
        local.get 3
        i32.load offset=96
        local.get 3
        i32.const 96
        i32.add
        local.get 2
        select
        local.set 1
        block  ;; label = @3
          local.get 0
          i32.load8_u offset=152
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load8_u offset=166
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=148
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          i32.const 0
          local.set 4
          loop  ;; label = @4
            local.get 0
            i32.load offset=32
            local.tee 2
            i32.const 115965
            local.get 2
            i32.load
            i32.load offset=8
            call_indirect (type 2)
            local.get 4
            i32.const 1
            i32.add
            local.tee 4
            local.get 0
            i32.load offset=148
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.load offset=32
        local.tee 2
        local.get 1
        local.get 5
        local.get 2
        i32.load
        i32.load offset=12
        call_indirect (type 4)
        local.get 0
        i32.const 0
        i32.store8 offset=152
        local.get 3
        i32.load8_u offset=107
      else
        local.get 1
      end
      i32.extend8_s
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 3
        i32.load offset=104
        drop
        local.get 3
        i32.load offset=96
        call $free
      end
      local.get 3
      i32.load8_s offset=91
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 3
        i32.load offset=88
        drop
        local.get 3
        i32.load offset=80
        call $free
      end
      local.get 3
      i32.load8_s offset=75
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 3
        i32.load offset=72
        drop
        local.get 3
        i32.load offset=64
        call $free
      end
      local.get 3
      i32.load8_s offset=59
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 3
        i32.load offset=56
        drop
        local.get 3
        i32.load offset=48
        call $free
      end
      local.get 3
      i32.load8_s offset=123
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 3
        i32.load offset=120
        drop
        local.get 3
        i32.load offset=112
        call $free
      end
      local.get 3
      i32.load8_s offset=139
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 3
        i32.load offset=136
        drop
        local.get 3
        i32.load offset=128
        call $free
      end
      local.get 3
      i32.const 144
      i32.add
      global.set 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 6074
  ;; Public source: GrPersistentCacheUtils::GetType(SkReadBuffer*) | src/gpu/ganesh/GrPersistentCacheUtils.cpp | match: exact
  (func $fn_6074 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    call $fn_269
    local.get 0
    call $fn_269
    local.set 2
    i32.const 13
    i32.ne
    if  ;; label = @1
      local.get 0
      i32.load8_u offset=97
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 1
        i32.store8 offset=97
        local.get 0
        local.get 0
        i32.load offset=4
        i32.store
      end
    end
    i32.const -1
    local.get 2
    local.get 0
    i32.load8_u offset=97
    select)
  ;; Function 6075
  ;; Public source: GrGLProgram::~GrGLProgram() | src/gpu/ganesh/gl/GrGLProgram.cpp | match: exact
  ;; Initial table slot: 8796
  (func $fn_6075 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 1850316
    i32.store
    local.get 0
    i32.load offset=32
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=76
      i32.load offset=72
      i32.load offset=4
      local.tee 2
      i32.const 772
      i32.add
      local.get 1
      local.get 2
      i32.load offset=768
      call_indirect (type 2)
    end
    local.get 0
    i32.const 1850212
    i32.store offset=80
    local.get 0
    i32.load8_u offset=92
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=84
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load offset=56
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=56
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free
    end
    local.get 0
    i32.load offset=44
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.tee 2
      local.get 0
      i32.load offset=48
      local.tee 3
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          local.get 3
          i32.const 4
          i32.sub
          local.tee 3
          i32.load
          local.set 2
          local.get 3
          i32.const 0
          i32.store
          local.get 2
          if  ;; label = @4
            local.get 2
            local.get 2
            i32.load
            i32.load offset=4
            call_indirect (type 0)
          end
          local.get 1
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 0
        i32.load offset=44
        local.set 2
      end
      local.get 0
      local.get 1
      i32.store offset=48
      local.get 0
      i32.load offset=52
      drop
      local.get 2
      call $free
    end
    local.get 0
    i32.load offset=40
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=40
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=36
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=36
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0)
  ;; Function 6076
  ;; Public source: GrGLProgramDataManager::set4fv(GrResourceHandle<GrGLSLProgramDataManager::UniformHandleKind>, int, float const*) const | src/gpu/ganesh/gl/GrGLProgramDataManager.cpp | match: close
  ;; Initial table slot: 8789
  (func $fn_6076 (type 6) (param i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=8
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      i32.load
      local.tee 1
      i32.const -1
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        i32.load offset=72
        i32.load offset=4
        local.tee 0
        i32.const 3472
        i32.add
        local.get 1
        local.get 2
        local.get 3
        local.get 0
        i32.load offset=3468
        call_indirect (type 6)
      end
      return
    end
    unreachable)
  ;; Function 6077
  ;; Public source: GrGLProgramDataManager::set2fv(GrResourceHandle<GrGLSLProgramDataManager::UniformHandleKind>, int, float const*) const | src/gpu/ganesh/gl/GrGLProgramDataManager.cpp | match: close
  ;; Initial table slot: 8781
  (func $fn_6077 (type 6) (param i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=8
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      i32.load
      local.tee 1
      i32.const -1
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        i32.load offset=72
        i32.load offset=4
        local.tee 0
        i32.const 3312
        i32.add
        local.get 1
        local.get 2
        local.get 3
        local.get 0
        i32.load offset=3308
        call_indirect (type 6)
      end
      return
    end
    unreachable)
  ;; Function 6078
  ;; Initial table slot: 8769, 8771
  (func $fn_6078 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1850180
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=84
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 0
    call $free)
  ;; Function 6079
  ;; Initial table slot: 8768, 8770
  (func $fn_6079 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1850180
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=84
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 0)
  ;; Function 6080
  ;; Initial table slot: 8740
  (func $fn_6080 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.const 1850044
    i32.store
    i32.const 1784
    local.set 3
    loop  ;; label = @1
      local.get 0
      local.get 3
      i32.add
      local.tee 5
      i32.const 8
      i32.sub
      local.tee 1
      i32.load
      local.set 2
      local.get 1
      i32.const 0
      i32.store
      local.get 2
      if  ;; label = @2
        local.get 2
        i32.const 4
        i32.sub
        local.tee 6
        i32.load
        local.tee 1
        if  ;; label = @3
          local.get 2
          local.get 1
          i32.const 20
          i32.mul
          i32.add
          local.set 1
          loop  ;; label = @4
            local.get 1
            i32.const 8
            i32.sub
            local.tee 7
            i32.load
            local.set 4
            local.get 7
            i32.const 0
            i32.store
            local.get 4
            if  ;; label = @5
              local.get 4
              call $free
            end
            local.get 1
            i32.const 20
            i32.sub
            local.tee 1
            local.get 2
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 6
        call $free
      end
      local.get 5
      i32.const 24
      i32.sub
      call $fn_264
      drop
      local.get 3
      i32.const -64
      i32.add
      local.tee 3
      i32.const 184
      i32.ne
      br_if 0 (;@1;)
    end
    local.get 0
    i32.load8_u offset=120
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=112
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load8_u offset=108
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=100
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load offset=12
    local.set 2
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 0
    i32.const 1834868
    i32.store
    local.get 2
    if  ;; label = @1
      local.get 2
      call $free
    end
    local.get 0)
  ;; Function 6081
  ;; Public source: GrGLCaps::getRenderTargetSampleCount(int, GrGLFormat) const | src/gpu/ganesh/gl/GrGLCaps.cpp | match: exact
  (func $fn_6081 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.get 2
        i32.const 6
        i32.shl
        i32.add
        local.tee 2
        i32.load offset=236
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 1
        i32.gt_s
        local.tee 4
        i32.eqz
        if  ;; label = @3
          local.get 3
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 2
          i32.load offset=228
          i32.load
          i32.const 1
          i32.eq
          return
        end
        local.get 1
        i32.const 1
        local.get 4
        select
        local.set 4
        local.get 2
        i32.load offset=228
        local.tee 2
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.set 3
        loop  ;; label = @3
          local.get 4
          local.get 2
          i32.load
          local.tee 1
          i32.gt_s
          if  ;; label = @4
            local.get 2
            i32.const 4
            i32.add
            local.tee 2
            local.get 3
            i32.ne
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
        end
        i32.const 4
        local.get 1
        local.get 1
        i32.const 4
        i32.ge_s
        select
        local.get 1
        local.get 0
        i32.load8_u offset=90
        select
        local.set 5
      end
      local.get 5
      return
    end
    unreachable)
  ;; Function 6082
  ;; Public source: GrGLCaps::canCopyAsDraw(GrGLFormat, bool, bool) const | src/gpu/ganesh/gl/GrGLCaps.cpp | match: exact
  (func $fn_6082 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    local.get 1
    i32.const 6
    i32.shl
    i32.add
    local.tee 5
    i32.load offset=236
    local.tee 1
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 1
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        i32.const 4
        local.get 5
        i32.load offset=228
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        i32.const 4
        i32.sub
        i32.load
        local.tee 1
        local.get 1
        i32.const 4
        i32.ge_s
        select
        local.get 1
        local.get 0
        i32.load8_u offset=90
        select
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=173
        i32.const 16
        i32.and
        i32.eqz
        local.get 3
        i32.const 1
        i32.xor
        i32.or
        local.set 4
      end
      local.get 4
      return
    end
    unreachable)
  ;; Function 6083
  ;; Public source: GrGLCaps::canCopyAsBlit(GrGLFormat, int, GrTextureType const*, GrGLFormat, int, GrTextureType const*, SkRect const&, bool, SkIRect const&, SkIRect const&) const | src/gpu/ganesh/gl/GrGLCaps.cpp | match: exact
  (func $fn_6083 (type 57) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.const 184
      i32.add
      local.tee 11
      local.get 1
      i32.const 6
      i32.shl
      i32.add
      i32.load8_u
      i32.const 2
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 11
      local.get 4
      i32.const 6
      i32.shl
      i32.add
      i32.load8_u
      i32.const 2
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=180
      local.set 11
      block  ;; label = @2
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.load
        i32.const 3
        i32.ne
        br_if 0 (;@2;)
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 6
        if  ;; label = @3
          local.get 6
          i32.load
          i32.const 3
          i32.eq
          br_if 2 (;@1;)
          local.get 11
          i32.const 1
          i32.and
          i32.eqz
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 11
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 2
        i32.const 2
        i32.lt_s
        br_if 0 (;@2;)
        local.get 2
        local.get 5
        i32.eq
        br_if 0 (;@2;)
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 9
            i32.load offset=8
            local.tee 6
            local.get 9
            i32.load
            local.tee 12
            i32.sub
            local.get 10
            i32.load offset=8
            local.tee 13
            local.get 10
            i32.load
            local.tee 14
            i32.sub
            i32.eq
            if  ;; label = @5
              local.get 9
              i32.load offset=12
              local.tee 15
              local.get 9
              i32.load offset=4
              local.tee 16
              i32.sub
              local.get 10
              i32.load offset=12
              local.get 10
              i32.load offset=4
              i32.sub
              i32.eq
              br_if 1 (;@4;)
            end
            local.get 11
            i32.const 2
            i32.and
            br_if 3 (;@1;)
            i32.const 0
            local.set 3
            local.get 5
            i32.const 1
            i32.gt_s
            br_if 2 (;@2;)
            local.get 0
            i32.load offset=168
            i32.const 0
            i32.lt_s
            br_if 2 (;@2;)
            br 1 (;@3;)
          end
          local.get 5
          i32.const 1
          i32.gt_s
          local.set 3
          local.get 5
          i32.const 2
          i32.lt_s
          br_if 0 (;@3;)
          local.get 11
          i32.const 4
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          local.get 7
          f32.load
          local.get 12
          f32.convert_i32_s
          f32.ne
          br_if 2 (;@1;)
          local.get 7
          f32.load offset=4
          local.get 16
          f32.convert_i32_s
          f32.ne
          br_if 2 (;@1;)
          local.get 7
          f32.load offset=8
          local.get 6
          f32.convert_i32_s
          f32.ne
          br_if 2 (;@1;)
          local.get 8
          i32.eqz
          br_if 2 (;@1;)
          i32.const 1
          local.set 3
          local.get 7
          f32.load offset=12
          local.get 15
          f32.convert_i32_s
          f32.eq
          br_if 0 (;@3;)
          br 2 (;@1;)
        end
        block  ;; label = @3
          local.get 2
          i32.const 2
          i32.lt_s
          br_if 0 (;@3;)
          local.get 11
          i32.const 8
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          br 2 (;@1;)
        end
        block  ;; label = @3
          local.get 11
          i32.const 16
          i32.and
          if  ;; label = @4
            local.get 1
            local.get 4
            i32.eq
            br_if 1 (;@3;)
            br 3 (;@1;)
          end
          local.get 11
          i32.const 5
          i32.shr_u
          local.get 1
          local.get 4
          i32.ne
          i32.and
          local.get 3
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          br 2 (;@1;)
        end
        local.get 11
        i32.const 64
        i32.and
        i32.eqz
        local.get 3
        i32.const 1
        i32.xor
        i32.or
        i32.eqz
        if  ;; label = @3
          local.get 12
          local.get 14
          i32.ne
          br_if 2 (;@1;)
          local.get 6
          local.get 13
          i32.ne
          br_if 2 (;@1;)
          local.get 10
          i32.load offset=4
          local.get 9
          i32.load offset=4
          i32.ne
          br_if 2 (;@1;)
          i32.const 0
          local.set 3
          local.get 10
          i32.load offset=12
          local.get 9
          i32.load offset=12
          i32.ne
          br_if 1 (;@2;)
        end
        i32.const 1
        local.set 3
      end
      local.get 3
      return
    end
    i32.const 0)
  ;; Function 6084
  ;; Public source: GrGLCaps::getTexSubImageExternalFormatAndType(GrGLFormat, GrColorType, GrColorType, unsigned int*, unsigned int*) const | src/gpu/ganesh/gl/GrGLCaps.cpp | match: exact
  (func $fn_6084 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    local.get 0
    local.get 1
    i32.const 6
    i32.shl
    i32.add
    local.set 0
    local.get 4
    block (result i32)  ;; label = @1
      i32.const 0
      local.get 0
      i32.load offset=244
      local.tee 7
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      drop
      local.get 0
      i32.load offset=240
      local.set 8
      i32.const 0
      local.set 1
      block  ;; label = @2
        loop  ;; label = @3
          local.get 8
          local.get 1
          i32.const 20
          i32.mul
          i32.add
          local.tee 4
          i32.load
          local.get 2
          i32.eq
          br_if 1 (;@2;)
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
        i32.const 0
        br 1 (;@1;)
      end
      i32.const 0
      local.get 4
      i32.load offset=16
      local.tee 7
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      drop
      local.get 4
      i32.load offset=12
      local.set 4
      i32.const 0
      local.set 1
      block  ;; label = @2
        loop  ;; label = @3
          local.get 4
          local.get 1
          i32.const 20
          i32.mul
          i32.add
          local.tee 8
          i32.load
          local.get 3
          i32.eq
          br_if 1 (;@2;)
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
        i32.const 0
        br 1 (;@1;)
      end
      local.get 8
      i32.load offset=8
    end
    i32.store
    block  ;; label = @1
      local.get 5
      local.get 0
      i32.load offset=244
      local.tee 4
      i32.const 0
      i32.gt_s
      if (result i32)  ;; label = @2
        local.get 0
        i32.load offset=240
        local.set 6
        i32.const 0
        local.set 1
        block  ;; label = @3
          loop  ;; label = @4
            local.get 6
            local.get 1
            i32.const 20
            i32.mul
            i32.add
            local.tee 0
            i32.load
            local.get 2
            i32.eq
            br_if 1 (;@3;)
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            local.get 4
            i32.ne
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        local.get 0
        i32.load offset=16
        local.tee 2
        i32.const 0
        i32.le_s
        if  ;; label = @3
          br 2 (;@1;)
        end
        local.get 0
        i32.load offset=12
        local.set 0
        i32.const 0
        local.set 1
        block  ;; label = @3
          loop  ;; label = @4
            local.get 0
            local.get 1
            i32.const 20
            i32.mul
            i32.add
            local.tee 4
            i32.load
            local.get 3
            i32.eq
            br_if 1 (;@3;)
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            local.get 2
            i32.ne
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        local.get 4
        i32.load offset=4
      else
        i32.const 0
      end
      i32.store
      return
    end
    local.get 5
    i32.const 0
    i32.store)
  ;; Function 6085
  ;; Initial table slot: 8725, 8909
  (func $fn_6085 (type 0) (param i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 48
    i32.sub
    i32.load
    i32.add
    call $fn_2725)
  ;; Function 6086
  (func $fn_6086 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 8
    global.set 0
    i32.const 192
    call $allocate_or_abort_207
    local.set 9
    local.get 4
    i32.load
    local.set 10
    local.get 4
    i32.const 0
    i32.store
    local.get 8
    local.get 10
    i32.store offset=28
    local.get 8
    local.get 7
    i64.load align=4
    local.tee 11
    i64.store offset=8
    local.get 8
    local.get 11
    i64.store offset=16
    local.get 0
    global.get 0
    i32.const 48
    i32.sub
    local.tee 4
    global.set 0
    local.get 3
    i32.load8_u offset=21
    local.set 0
    local.get 4
    local.get 8
    i64.load offset=8 align=4
    local.tee 12
    i64.store offset=24
    local.get 4
    local.get 12
    i64.store offset=40
    local.get 9
    i32.const 32
    i32.add
    local.get 1
    local.get 4
    i32.const 24
    i32.add
    call $fn_1260
    local.tee 1
    i32.const 1835004
    i32.store
    local.get 3
    i64.load align=4
    local.set 11
    local.get 9
    i32.const 0
    i32.store offset=188
    local.get 9
    local.get 0
    i32.store8 offset=184
    local.get 9
    i32.const 0
    i32.store offset=180
    local.get 9
    local.get 11
    i64.store offset=172 align=4
    local.get 3
    i32.load8_u offset=21
    drop
    block (result i32)  ;; label = @1
      i32.const 1
      local.get 3
      i32.load offset=8
      local.tee 0
      i32.const 3553
      i32.eq
      br_if 0 (;@1;)
      drop
      local.get 0
      i32.const 36197
      i32.ne
      if  ;; label = @2
        i32.const 2
        local.get 0
        i32.const 34037
        i32.eq
        br_if 1 (;@1;)
        drop
        local.get 4
        i32.const 43
        i32.store offset=4
        local.get 4
        i32.const 44570
        i32.store
        i32.const 121184
        local.get 4
        call $fn_231
        unreachable
      end
      i32.const 3
    end
    local.set 0
    local.get 4
    local.get 12
    i64.store offset=16
    local.get 4
    local.get 12
    i64.store offset=32
    local.get 9
    i32.const 1849800
    local.get 0
    local.get 2
    call $fn_2837
    local.tee 2
    i32.const 1849600
    i32.store
    local.get 1
    i32.const 1849728
    i32.store
    local.get 8
    i32.load offset=28
    local.set 0
    local.get 8
    i32.const 0
    i32.store offset=28
    local.get 2
    i32.const 0
    i32.store8 offset=29
    local.get 2
    local.get 0
    i32.store offset=16
    local.get 2
    local.get 3
    i32.load offset=12
    i32.store offset=20
    local.get 2
    local.get 3
    i32.load offset=16
    i32.store offset=24
    local.get 2
    local.get 3
    i32.load8_u offset=20
    i32.store8 offset=28
    local.get 1
    local.get 5
    call $fn_3703
    local.get 6
    i32.eqz
    if  ;; label = @1
      local.get 2
      local.get 2
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 0
      local.get 0
      i32.load offset=148
      i32.const 1
      i32.or
      i32.store offset=148
    end
    local.get 4
    i32.const 48
    i32.add
    global.set 0
    local.get 2
    i32.store
    block  ;; label = @1
      local.get 8
      i32.load offset=28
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
    local.get 8
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 6087
  ;; Initial table slot: 8726, 8910
  (func $fn_6087 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    local.get 1
    i32.load
    i32.const 52
    i32.sub
    i32.load
    i32.add
    call $fn_2726)
  ;; Function 6088
  (func $fn_6088 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 1
    i32.load8_u offset=21
    drop
    block (result i32)  ;; label = @1
      i32.const 1
      local.get 1
      i32.load offset=8
      local.tee 6
      i32.const 3553
      i32.eq
      br_if 0 (;@1;)
      drop
      local.get 6
      i32.const 36197
      i32.ne
      if  ;; label = @2
        i32.const 2
        local.get 6
        i32.const 34037
        i32.eq
        br_if 1 (;@1;)
        drop
        local.get 5
        i32.const 43
        i32.store offset=4
        local.get 5
        i32.const 44570
        i32.store
        i32.const 121184
        local.get 5
        call $fn_231
        unreachable
      end
      i32.const 3
    end
    local.set 6
    local.get 5
    local.get 4
    i64.load align=4
    local.tee 7
    i64.store offset=16
    local.get 5
    local.get 7
    i64.store offset=24
    local.get 0
    i32.const 1851488
    local.get 6
    local.get 3
    call $fn_2837
    local.tee 0
    i32.const 1851484
    i32.load
    local.tee 3
    i32.store
    local.get 0
    local.get 3
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.const 1851496
    i32.load
    i32.store
    local.get 0
    i32.const 0
    i32.store8 offset=29
    local.get 0
    i32.const 0
    i32.store offset=16
    block  ;; label = @1
      local.get 2
      i32.load
      local.tee 3
      if  ;; label = @2
        local.get 2
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      i32.const 56
      call $allocate_or_abort_207
      local.tee 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=8
      local.get 3
      i64.const 0
      i64.store offset=48
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=32 align=8
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=16 align=8
      local.get 3
      i32.const 1
      i32.store
      local.get 3
      i32.const 4
      i32.add
      i32.const 0
      i32.store8 offset=28
      local.get 3
      i32.const 1065353216
      i32.store offset=28
      local.get 3
      i64.const 4934256345034129408
      i64.store offset=20 align=4
      local.get 3
      v128.const i32x4 0x00002702 0x00002601 0x00002901 0x00002901
      v128.store offset=4 align=4
      local.get 3
      i32.const 36
      i32.add
      i32.const 1
      i32.store8 offset=8
      local.get 3
      i64.const 4294967296000
      i64.store offset=36 align=4
      local.get 3
      i64.const 0
      i64.store offset=48
    end
    local.get 0
    i32.load offset=16
    local.set 2
    local.get 0
    local.get 3
    i32.store offset=16
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      call $free
    end
    local.get 0
    local.get 1
    i32.load offset=12
    i32.store offset=20
    local.get 0
    local.get 1
    i32.load offset=16
    i32.store offset=24
    local.get 0
    local.get 1
    i32.load8_u offset=20
    i32.store8 offset=28
    local.get 5
    i32.const 32
    i32.add
    global.set 0
    local.get 0)
  ;; Function 6089
  (func $fn_6089 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i64 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 6
    global.set 0
    local.get 3
    i32.load8_u offset=21
    local.set 7
    local.get 6
    local.get 5
    i64.load align=4
    local.tee 8
    i64.store offset=24
    local.get 6
    local.get 8
    i64.store offset=40
    local.get 0
    i32.const 32
    i32.add
    local.get 1
    local.get 6
    i32.const 24
    i32.add
    call $fn_1260
    local.tee 5
    i32.const 1835004
    i32.store
    local.get 3
    i64.load align=4
    local.set 9
    local.get 0
    i32.const 0
    i32.store offset=188
    local.get 0
    local.get 7
    i32.store8 offset=184
    local.get 0
    i32.const 0
    i32.store offset=180
    local.get 0
    local.get 9
    i64.store offset=172 align=4
    local.get 3
    i32.load8_u offset=21
    drop
    block (result i32)  ;; label = @1
      i32.const 1
      local.get 3
      i32.load offset=8
      local.tee 1
      i32.const 3553
      i32.eq
      br_if 0 (;@1;)
      drop
      local.get 1
      i32.const 36197
      i32.ne
      if  ;; label = @2
        i32.const 2
        local.get 1
        i32.const 34037
        i32.eq
        br_if 1 (;@1;)
        drop
        local.get 6
        i32.const 43
        i32.store offset=4
        local.get 6
        i32.const 44570
        i32.store
        i32.const 121184
        local.get 6
        call $fn_231
        unreachable
      end
      i32.const 3
    end
    local.set 1
    local.get 6
    local.get 8
    i64.store offset=16
    local.get 6
    local.get 8
    i64.store offset=32
    local.get 0
    i32.const 1849800
    local.get 1
    local.get 4
    call $fn_2837
    local.tee 0
    i32.const 1849600
    i32.store
    local.get 5
    i32.const 1849728
    i32.store
    i32.const 56
    call $allocate_or_abort_207
    local.tee 1
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=8
    local.get 1
    i64.const 0
    i64.store offset=48
    local.get 1
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=32 align=8
    local.get 1
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=8
    local.get 1
    i32.const 1
    i32.store
    local.get 1
    i32.const 4
    i32.add
    local.tee 4
    i32.const 0
    i32.store8 offset=28
    local.get 4
    i32.const 1065353216
    i32.store offset=24
    local.get 4
    i64.const 4934256345034129408
    i64.store offset=16 align=4
    local.get 4
    v128.const i32x4 0x00002702 0x00002601 0x00002901 0x00002901
    v128.store align=4
    local.get 1
    i32.const 36
    i32.add
    local.tee 4
    i32.const 1
    i32.store8 offset=8
    local.get 4
    i64.const 4294967296000
    i64.store align=4
    local.get 1
    i64.const 0
    i64.store offset=48
    local.get 0
    i32.const 0
    i32.store8 offset=29
    local.get 0
    local.get 1
    i32.store offset=16
    local.get 0
    local.get 3
    i32.load offset=12
    i32.store offset=20
    local.get 0
    local.get 3
    i32.load offset=16
    i32.store offset=24
    local.get 0
    local.get 3
    i32.load8_u offset=20
    i32.store8 offset=28
    local.get 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.get 2
    call $fn_1830
    local.get 3
    i32.load offset=16
    local.tee 1
    i32.const 28
    i32.ge_u
    if  ;; label = @1
      unreachable
    end
    i32.const 983040
    local.get 1
    i32.shr_u
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 1
      local.get 1
      i32.load offset=148
      i32.const 1
      i32.or
      i32.store offset=148
    end
    local.get 6
    i32.const 48
    i32.add
    global.set 0
    local.get 0)
  ;; Function 6090
  ;; Public source: GrBackendRenderTargets::GetGLFramebufferInfo(GrBackendRenderTarget const&, GrGLFramebufferInfo*) | src/gpu/ganesh/gl/GrGLBackendSurface.cpp | match: exact
  (func $fn_6090 (type 3) (param i32 i32) (result i32)
    (local i32 i64)
    local.get 0
    i32.load8_u
    local.get 0
    i32.load offset=20
    i32.eqz
    i32.and
    local.tee 2
    if  ;; label = @1
      local.get 0
      i64.load offset=28 align=4
      local.set 3
      local.get 1
      local.get 0
      i32.load8_u offset=36
      i32.store8 offset=8
      local.get 1
      local.get 3
      i64.store align=4
    end
    local.get 2)
  ;; Function 6091
  ;; Public source: GrBackendRenderTargets::MakeGL(int, int, int, int, GrGLFramebufferInfo const&) | src/gpu/ganesh/gl/GrGLBackendSurface.cpp | match: exact
  ;; Direct call path from pencil_make_onscreen_gl_surface
  ;; Direct callers in the API: pencil_make_onscreen_gl_surface
  (func $via_make_onscreen_gl_surface_6091 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    i32.const 1849560
    i32.store
    local.get 6
    local.get 5
    i32.load offset=8
    i32.store offset=12
    local.get 6
    local.get 5
    i64.load align=4
    i64.store offset=4 align=4
    local.get 0
    i32.const 1849560
    i32.store offset=24
    local.get 0
    i32.const 0
    i32.store offset=20
    local.get 0
    local.get 4
    i32.store offset=16
    local.get 0
    i32.const 1
    local.get 3
    local.get 3
    i32.const 1
    i32.le_s
    select
    i32.store offset=12
    local.get 0
    local.get 2
    i32.store offset=8
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    i32.const 1
    i32.store16
    local.get 0
    local.get 5
    i64.load align=4
    i64.store offset=28 align=4
    local.get 0
    local.get 5
    i32.load offset=8
    i32.store offset=36
    local.get 0
    i32.const 1
    i32.store8 offset=200
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 6092
  ;; Direct callers in the API: pencil_gr_context_adopt_texture, pencil_surface_make_image_from_texture
  (func $fn_6092 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 7
    global.set 0
    local.get 5
    i64.load align=4
    local.set 8
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          i32.load
          local.tee 6
          i32.const 34036
          i32.le_s
          if  ;; label = @4
            local.get 6
            i32.eqz
            br_if 3 (;@1;)
            local.get 6
            i32.const 3553
            i32.ne
            br_if 1 (;@3;)
            i32.const 1
            local.set 6
            br 3 (;@1;)
          end
          local.get 6
          i32.const 34037
          i32.eq
          br_if 1 (;@2;)
          local.get 6
          i32.const 36197
          i32.ne
          br_if 0 (;@3;)
          i32.const 3
          local.set 6
          br 2 (;@1;)
        end
        unreachable
      end
      i32.const 2
      local.set 6
    end
    i32.const 56
    call $allocate_or_abort_207
    local.tee 5
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=8
    local.get 5
    i64.const 0
    i64.store offset=48
    local.get 5
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=32 align=8
    local.get 5
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=8
    local.get 5
    i32.const 1
    i32.store
    local.get 5
    i32.const 0
    i32.store8 offset=32
    local.get 5
    i32.const 1065353216
    i32.store offset=28
    local.get 5
    i64.const 4934256345034129408
    i64.store offset=20 align=4
    local.get 5
    v128.const i32x4 0x00002702 0x00002601 0x00002901 0x00002901
    v128.store offset=4 align=4
    local.get 5
    i32.const 1
    i32.store8 offset=44
    local.get 5
    i64.const 4294967296000
    i64.store offset=36 align=4
    local.get 5
    i64.const 0
    i64.store offset=48
    local.get 7
    i32.const 1849468
    i32.store offset=8
    local.get 5
    i32.const 1
    i32.atomic.rmw.add
    drop
    local.get 7
    local.get 4
    v128.load align=4
    v128.store offset=12 align=4
    local.get 7
    local.get 5
    i32.store offset=28
    local.get 0
    local.get 2
    i32.store offset=8
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    i32.const 1
    i32.store8
    local.get 8
    i64.const 9223372002495037440
    i64.lt_u
    if  ;; label = @1
      local.get 8
      i64.const 32
      i64.shr_u
      local.tee 9
      i32.wrap_i64
      local.set 1
      block  ;; label = @2
        block  ;; label = @3
          local.get 8
          i64.const 47244640256
          i64.ge_u
          if  ;; label = @4
            local.get 1
            i32.const 7
            i32.or
            local.tee 4
            i32.const 1
            i32.add
            call $allocate_or_abort_207
            local.set 2
            local.get 0
            local.get 4
            i32.const 2147483647
            i32.sub
            i32.store offset=20
            local.get 0
            local.get 2
            i32.store offset=12
            local.get 0
            local.get 1
            i32.store offset=16
            br 1 (;@3;)
          end
          local.get 0
          i32.const 12
          i32.add
          local.set 2
          local.get 0
          local.get 9
          i64.store8 offset=23
          local.get 8
          i64.const 4294967296
          i64.lt_u
          br_if 1 (;@2;)
        end
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.get 8
        i32.wrap_i64
        local.get 1
        memory.copy
      end
      local.get 1
      local.get 2
      i32.add
      i32.const 0
      i32.store8
      local.get 0
      i32.const 1849468
      i32.store offset=40
      local.get 0
      local.get 6
      i32.store offset=32
      local.get 0
      i32.const 0
      i32.store offset=28
      local.get 0
      local.get 3
      i32.store8 offset=24
      local.get 0
      local.get 7
      v128.load offset=12 align=4
      v128.store offset=44 align=4
      block  ;; label = @2
        local.get 7
        i32.load offset=28
        local.tee 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 1
          i32.store8 offset=216
          local.get 0
          i32.const 0
          i32.store offset=60
          local.get 0
          i32.const 60
          i32.add
          local.set 4
          br 1 (;@2;)
        end
        local.get 1
        i32.const 1
        i32.atomic.rmw.add
        drop
        local.get 0
        i32.const 1
        i32.store8 offset=216
        local.get 0
        local.get 1
        i32.store offset=60
        local.get 0
        i32.const 60
        i32.add
        local.set 4
        local.get 1
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        call $free
      end
      local.get 5
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 5
        call $free
      end
      block  ;; label = @2
        local.get 0
        i32.load8_u
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=28
        br_if 0 (;@2;)
        local.get 4
        i32.load
        call $fn_6093
      end
      local.get 7
      i32.const 32
      i32.add
      global.set 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 6093
  ;; Public source: GrGLTextureParameters::invalidate() | src/gpu/ganesh/gl/GrGLTypesPriv.cpp | match: exact
  (func $fn_6093 (type 0) (param i32)
    local.get 0
    i64.const -1
    i64.store offset=4 align=4
    local.get 0
    i32.const 0
    i32.store8 offset=44
    local.get 0
    i32.const 1
    i32.store8 offset=32
    local.get 0
    i32.const -1082130432
    i32.store offset=28
    local.get 0
    i64.const 9205357640488583168
    i64.store offset=20 align=4
    local.get 0
    i64.const -1
    i64.store offset=36 align=4
    local.get 0
    i64.const -1
    i64.store offset=12 align=4)
  ;; Function 6094
  ;; Public source: skia_private::THashTable<GrThreadSafeCache::Entry*, skgpu::UniqueKey, SkTDynamicHash<GrThreadSafeCache::Entry, skgpu::UniqueKey, GrThreadSafeCache::Entry>::AdaptedTraits>::resize(int) | src/gpu/ganesh/GrThreadSafeCache.cpp | match: exact
  (func $fn_6094 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.const 0
    i32.store
    local.get 0
    i32.load offset=4
    local.set 10
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    i32.load offset=8
    local.set 7
    i32.const -1
    local.get 1
    i32.const 3
    i32.shl
    local.tee 8
    i32.const 4
    i32.or
    local.get 1
    i32.const 536870911
    i32.gt_u
    select
    call $allocate_or_abort_207
    local.tee 3
    local.get 1
    i32.store
    local.get 3
    i32.const 4
    i32.add
    local.set 3
    block  ;; label = @1
      local.get 1
      if  ;; label = @2
        local.get 3
        local.set 2
        local.get 1
        i32.const 7
        i32.and
        local.tee 4
        if  ;; label = @3
          loop  ;; label = @4
            local.get 2
            i32.const 0
            i32.store
            local.get 2
            i32.const 8
            i32.add
            local.set 2
            local.get 5
            i32.const 1
            i32.add
            local.tee 5
            local.get 4
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 1
        i32.const 1
        i32.sub
        i32.const 536870911
        i32.and
        i32.const 7
        i32.ge_u
        if  ;; label = @3
          local.get 3
          local.get 8
          i32.add
          local.set 4
          loop  ;; label = @4
            local.get 2
            i32.const 0
            i32.store offset=56
            local.get 2
            i32.const 0
            i32.store offset=48
            local.get 2
            i32.const 0
            i32.store offset=40
            local.get 2
            i32.const 0
            i32.store offset=32
            local.get 2
            i32.const 0
            i32.store offset=24
            local.get 2
            i32.const 0
            i32.store offset=16
            local.get 2
            i32.const 0
            i32.store offset=8
            local.get 2
            i32.const 0
            i32.store
            local.get 2
            i32.const -64
            i32.sub
            local.tee 2
            local.get 4
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 0
        local.get 3
        i32.store offset=8
        local.get 10
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 1
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 1
        i32.const 1
        i32.sub
        local.set 13
        loop  ;; label = @3
          block  ;; label = @4
            local.get 7
            local.get 11
            i32.const 3
            i32.shl
            i32.add
            local.tee 2
            i32.load
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.load offset=4
            local.tee 12
            i32.load offset=16
            local.tee 14
            i32.const 8
            i32.add
            local.set 8
            local.get 13
            i32.const 1
            local.get 14
            i32.load
            local.tee 2
            local.get 2
            i32.const 1
            i32.le_u
            select
            local.tee 6
            i32.and
            local.set 2
            i32.const 0
            local.set 5
            block  ;; label = @5
              loop  ;; label = @6
                local.get 3
                local.get 2
                i32.const 3
                i32.shl
                i32.add
                local.tee 9
                i32.load
                local.tee 4
                i32.eqz
                br_if 1 (;@5;)
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 4
                    local.get 6
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 14
                    i64.load align=1
                    local.get 9
                    i32.load offset=4
                    i32.load offset=16
                    local.tee 4
                    i64.load align=1
                    i64.ne
                    br_if 0 (;@8;)
                    local.get 8
                    local.get 4
                    i32.const 8
                    i32.add
                    local.get 14
                    i32.load16_u offset=6
                    i32.const 2
                    i32.shl
                    call $fn_219
                    i32.eqz
                    br_if 1 (;@7;)
                  end
                  local.get 2
                  local.get 1
                  i32.const 0
                  local.get 2
                  i32.const 0
                  i32.le_s
                  select
                  i32.add
                  i32.const 1
                  i32.sub
                  local.set 2
                  local.get 5
                  i32.const 1
                  i32.add
                  local.tee 5
                  local.get 1
                  i32.ne
                  br_if 1 (;@6;)
                  br 3 (;@4;)
                end
              end
              local.get 9
              local.get 6
              i32.store
              local.get 9
              local.get 12
              i32.store offset=4
              br 1 (;@4;)
            end
            local.get 9
            local.get 6
            i32.store
            local.get 9
            local.get 12
            i32.store offset=4
            local.get 0
            local.get 15
            i32.const 1
            i32.add
            local.tee 15
            i32.store
          end
          local.get 11
          i32.const 1
          i32.add
          local.tee 11
          local.get 10
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 0
      local.get 3
      i32.store offset=8
    end
    local.get 7
    if  ;; label = @1
      block  ;; label = @2
        local.get 7
        i32.const 4
        i32.sub
        local.tee 10
        i32.load
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 7
        local.get 0
        i32.const 3
        i32.shl
        i32.add
        local.set 2
        local.get 0
        i32.const 1
        i32.sub
        i32.const 536870911
        i32.and
        local.tee 0
        i32.const 3
        i32.ge_u
        if  ;; label = @3
          local.get 2
          i32.const 32
          i32.sub
          local.set 11
          local.get 2
          i32.const 24
          i32.sub
          local.set 12
          local.get 2
          i32.const 16
          i32.sub
          local.set 13
          local.get 2
          i32.const 8
          i32.sub
          local.set 8
          local.get 2
          local.get 0
          i32.const 1
          i32.add
          local.tee 4
          i32.const 1073741820
          i32.and
          local.tee 6
          i32.const 3
          i32.shl
          i32.sub
          local.set 2
          i32.const 0
          local.set 5
          loop  ;; label = @4
            local.get 11
            local.get 5
            i32.const 3
            i32.shl
            local.tee 0
            i32.sub
            local.tee 15
            local.get 12
            local.get 0
            i32.sub
            local.tee 3
            local.get 13
            local.get 0
            i32.sub
            local.tee 1
            local.get 8
            local.get 0
            i32.sub
            local.tee 0
            v128.load32_zero
            v128.load32_lane 1
            v128.load32_lane 2
            v128.load32_lane 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            i32x4.ne
            local.tee 16
            i32x4.extract_lane 0
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 0
              i32.const 0
              i32.store
            end
            local.get 16
            i32x4.extract_lane 1
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 1
              i32.const 0
              i32.store
            end
            local.get 16
            i32x4.extract_lane 2
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 3
              i32.const 0
              i32.store
            end
            local.get 16
            i32x4.extract_lane 3
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 15
              i32.const 0
              i32.store
            end
            local.get 5
            i32.const 4
            i32.add
            local.tee 5
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 4
          local.get 6
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 2
          i32.const 8
          i32.sub
          local.tee 2
          i32.load
          if  ;; label = @4
            local.get 2
            i32.const 0
            i32.store
          end
          local.get 2
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 10
      call $free
    end)
  ;; Function 6095
  (func $fn_6095 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 176
    i32.sub
    local.tee 4
    global.set 0
    local.get 1
    i32.load offset=32
    local.set 5
    local.get 4
    i32.const -64
    i32.sub
    local.get 1
    i32.load offset=8
    i32.load offset=120
    i32.const 1
    i32.const 1
    call $fn_2225
    local.get 4
    i32.const 72
    i32.add
    local.set 9
    block  ;; label = @1
      local.get 4
      i32.load offset=64
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store offset=12
        local.get 0
        i32.const 12816
        i32.store16 offset=8
        local.get 0
        i64.const 0
        i64.store align=4
        br 1 (;@1;)
      end
      i32.const 12
      call $allocate_or_abort_207
      local.tee 8
      i64.const 1
      i64.store offset=4 align=4
      local.get 8
      i32.const 1849388
      i32.store
      local.get 4
      i64.const 4294967296
      i64.store offset=56
      local.get 8
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
      i32.const 8
      call $allocate_or_abort_207
      local.tee 7
      local.get 8
      i32.store offset=4
      local.get 7
      i32.const 1849408
      i32.store
      local.get 4
      local.get 7
      i32.store offset=40
      local.get 4
      local.get 2
      i64.load align=4
      local.tee 14
      i64.store offset=8
      local.get 4
      local.get 14
      i64.store offset=16
      local.get 4
      i32.const 24
      i32.add
      local.set 11
      local.get 9
      local.set 2
      local.get 4
      i32.const 56
      i32.add
      local.set 12
      i32.const 0
      local.set 7
      global.get 0
      i32.const -64
      i32.add
      local.tee 6
      global.set 0
      block  ;; label = @2
        local.get 5
        i32.load
        local.tee 10
        local.get 10
        i32.load
        i32.load offset=32
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 5
        i32.load
        i32.load offset=8
        i32.load offset=120
        i32.load offset=40
        local.tee 10
        local.get 4
        i32.load offset=8
        i32.lt_s
        br_if 0 (;@2;)
        local.get 10
        local.get 4
        i32.load offset=12
        i32.lt_s
        br_if 0 (;@2;)
        local.get 12
        if  ;; label = @3
          i32.const 296
          call $allocate_or_abort_207
          local.get 5
          i32.load
          i32.load offset=8
          i32.load offset=120
          local.get 6
          local.get 4
          i64.load offset=8 align=4
          i64.store offset=56
          local.get 12
          i32.load8_u
          local.set 7
          local.get 5
          i32.load
          local.tee 5
          local.get 5
          i32.load
          i32.load offset=12
          call_indirect (type 1)
          local.set 5
          local.get 6
          i32.const 41
          i32.store offset=52
          local.get 6
          i32.const 24452
          i32.store offset=48
          local.get 6
          local.get 6
          i64.load offset=56
          i64.store offset=24
          local.get 6
          local.get 6
          i64.load offset=48 align=4
          i64.store offset=16
          local.get 11
          local.get 2
          local.get 6
          i32.const 24
          i32.add
          i32.const 1
          local.get 7
          local.get 3
          i32.const 0
          i32.const 1
          local.get 5
          i32.eqz
          local.get 6
          i32.const 16
          i32.add
          call $fn_6123
          local.set 7
          br 1 (;@2;)
        end
        i32.const 224
        call $allocate_or_abort_207
        local.set 7
        local.get 4
        i64.load offset=8 align=4
        local.set 14
        local.get 6
        i32.const 39
        i32.store offset=36
        local.get 6
        i32.const 24412
        i32.store offset=32
        local.get 6
        local.get 14
        i64.store offset=40
        local.get 6
        local.get 14
        i64.store offset=8
        local.get 6
        local.get 6
        i64.load offset=32 align=4
        i64.store
        global.get 0
        i32.const 32
        i32.sub
        local.tee 5
        global.set 0
        local.get 5
        local.get 6
        i64.load offset=8 align=4
        local.tee 15
        i64.store offset=24
        local.get 5
        local.get 6
        i64.load align=4
        local.tee 14
        i64.store offset=16
        local.get 5
        local.get 15
        i64.store offset=8
        local.get 5
        local.get 14
        i64.store
        local.get 7
        i32.const 32
        i32.add
        local.get 11
        local.get 2
        local.get 5
        i32.const 8
        i32.add
        local.get 3
        i32.const 1
        i32.const 0
        i32.const 1
        local.get 5
        call $fn_3713
        local.get 7
        i32.const 1841012
        i32.store
        i32.const 1841092
        i32.store
        local.get 7
        i32.const 0
        i32.store8 offset=6
        local.get 7
        i32.const 0
        i32.store8 offset=5
        local.get 7
        i32.const 1
        i32.store8 offset=4
        local.get 7
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=8 align=4
        local.get 7
        i32.const 0
        i32.store offset=24
        local.get 5
        i32.const 32
        i32.add
        global.set 0
      end
      local.get 4
      local.get 7
      i32.store offset=52
      local.get 6
      i32.const -64
      i32.sub
      global.set 0
      block  ;; label = @2
        local.get 11
        local.get 4
        i32.load offset=40
        local.tee 5
        i32.eq
        if (result i32)  ;; label = @3
          i32.const 16
        else
          local.get 5
          i32.eqz
          br_if 1 (;@2;)
          i32.const 20
        end
        local.set 3
        local.get 5
        local.get 5
        i32.load
        local.get 3
        i32.add
        i32.load
        call_indirect (type 0)
      end
      local.get 1
      i32.load offset=8
      i32.load offset=120
      local.set 3
      local.get 4
      i32.load offset=64
      local.set 1
      local.get 2
      i32.load8_u offset=96
      i32.const 1
      i32.eq
      if (result i32)  ;; label = @2
        local.get 9
        local.get 9
        i32.load
        i32.load offset=8
        call_indirect (type 1)
      else
        i32.const 0
      end
      if (result i32)  ;; label = @2
        i32.const 12816
      else
        local.get 3
        local.get 9
        local.get 1
        local.get 3
        i32.load
        i32.load offset=120
        call_indirect (type 5)
      end
      local.set 1
      local.get 4
      i32.load offset=52
      local.set 2
      local.get 4
      i32.const 0
      i32.store offset=52
      block  ;; label = @2
        local.get 2
        if  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.tee 2
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
          local.get 0
          local.get 1
          i32.store16 offset=8
          local.get 0
          i32.const 0
          i32.store offset=4
          local.get 0
          local.get 2
          i32.store
          local.get 8
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
          local.get 0
          local.get 8
          i32.store offset=12
          local.get 2
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 1 (;@2;)
          local.get 2
          local.get 2
          i32.load
          i32.load offset=4
          call_indirect (type 0)
          br 1 (;@2;)
        end
        local.get 0
        local.get 1
        i32.store16 offset=8
        local.get 0
        i32.const 0
        i32.store offset=4
        local.get 0
        i32.const 0
        i32.store
        local.get 8
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
        local.get 0
        local.get 8
        i32.store offset=12
      end
      block  ;; label = @2
        local.get 4
        i32.load offset=52
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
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
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 8
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 8
      local.get 8
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 9
    i32.load8_u offset=80
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 9
      local.get 9
      i32.load
      i32.load
      call_indirect (type 1)
      drop
    end
    local.get 9
    i32.const 0
    i32.store8 offset=80
    local.get 4
    i32.const 176
    i32.add
    global.set 0)
  ;; Function 6096
  (func $fn_6096 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 1
    i32.const 1
    i32.atomic.rmw8.xchg_u
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 1
      call $fn_435
    end
    local.get 3
    i32.load
    local.set 5
    local.get 3
    i32.const 0
    i32.store
    local.get 6
    local.get 5
    i32.store offset=12
    local.get 0
    local.set 3
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load offset=8
          local.tee 7
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 2
          i32.load
          local.tee 8
          i32.const 8
          i32.add
          local.set 11
          i32.const 1
          local.get 8
          i32.load
          local.tee 0
          local.get 0
          i32.const 1
          i32.le_u
          select
          local.tee 12
          local.get 7
          i32.const 1
          i32.sub
          i32.and
          local.set 4
          local.get 1
          i32.load offset=12
          local.set 13
          loop  ;; label = @4
            local.get 13
            local.get 4
            i32.const 3
            i32.shl
            i32.add
            local.tee 0
            i32.load
            local.tee 9
            i32.eqz
            br_if 1 (;@3;)
            block  ;; label = @5
              local.get 9
              local.get 12
              i32.ne
              br_if 0 (;@5;)
              local.get 8
              i64.load align=1
              local.get 0
              i32.load offset=4
              local.tee 0
              i32.load offset=16
              local.tee 9
              i64.load align=1
              i64.ne
              br_if 0 (;@5;)
              local.get 11
              local.get 9
              i32.const 8
              i32.add
              local.get 8
              i32.load16_u offset=6
              i32.const 2
              i32.shl
              call $fn_219
              i32.eqz
              br_if 3 (;@2;)
            end
            local.get 4
            local.get 7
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
            local.get 7
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 6
        i32.load offset=12
        local.set 0
        local.get 6
        i32.const 0
        i32.store offset=12
        local.get 5
        local.get 0
        i32.store offset=12
        block  ;; label = @3
          local.get 1
          i32.load offset=5160
          local.tee 0
          if  ;; label = @4
            local.get 1
            local.get 0
            i32.load offset=12
            i32.store offset=5160
            local.get 0
            i32.const 0
            i32.store offset=12
            local.get 5
            i32.load offset=12
            local.set 4
            local.get 5
            i32.const 0
            i32.store offset=12
            local.get 0
            i32.const 16
            i32.add
            local.get 2
            call $fn_655
            local.get 0
            i32.load offset=60
            local.set 2
            local.get 0
            local.get 4
            i32.store offset=60
            local.get 2
            i32.eqz
            br_if 1 (;@3;)
            local.get 2
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 1 (;@3;)
            local.get 2
            call $fn_1829
            block  ;; label = @5
              local.get 2
              i32.load offset=16
              local.tee 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 4
              call $fn_241
            end
            local.get 2
            call $free
            br 1 (;@3;)
          end
          local.get 1
          i32.const 5144
          i32.add
          local.tee 4
          i32.const 85
          i32.const 8
          call $fn_261
          local.set 0
          local.get 1
          i32.load offset=5148
          local.set 7
          local.get 1
          local.get 0
          i32.const 80
          i32.add
          i32.store offset=5148
          local.get 4
          i32.const 8665
          local.get 0
          local.get 7
          i32.sub
          call $fn_262
          local.get 5
          i32.load offset=12
          local.set 4
          local.get 5
          i32.const 0
          i32.store offset=12
          local.get 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=8
          local.get 0
          i32.const 0
          i32.store offset=52
          local.get 0
          i64.const 0
          i64.store offset=20 align=4
          local.get 0
          local.get 0
          i32.const 20
          i32.add
          i32.store offset=16
          local.get 0
          i32.const 16
          i32.add
          local.get 2
          call $fn_655
          local.get 0
          local.get 4
          i32.store offset=60
        end
        local.get 0
        i32.const 2
        i32.store offset=72
        call $fn_1575
        local.set 14
        local.get 0
        i32.const 0
        i32.store offset=8
        local.get 0
        local.get 14
        i64.store
        local.get 0
        local.get 1
        i32.load offset=16
        local.tee 2
        i32.store offset=12
        local.get 2
        if  ;; label = @3
          local.get 2
          local.get 0
          i32.store offset=8
        end
        local.get 1
        local.get 0
        i32.store offset=16
        local.get 1
        i32.load offset=20
        i32.eqz
        if  ;; label = @3
          local.get 1
          local.get 0
          i32.store offset=20
        end
        local.get 1
        i32.const 4
        i32.add
        local.get 0
        call $fn_6099
        local.get 5
        i32.load offset=12
        local.tee 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
        local.get 2
        call $fn_1829
        block  ;; label = @3
          local.get 2
          i32.load offset=16
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          call $fn_241
        end
        local.get 2
        call $free
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=52
      local.get 2
      i32.load offset=36
      call $fn_6166
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.load offset=12
      local.set 4
      local.get 6
      i32.const 0
      i32.store offset=12
      local.get 0
      i32.const 16
      i32.add
      local.get 2
      call $fn_655
      local.get 0
      i32.load offset=60
      local.set 2
      local.get 0
      local.get 4
      i32.store offset=60
      block  ;; label = @2
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 2
        call $fn_1829
        block  ;; label = @3
          local.get 2
          i32.load offset=16
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          call $fn_241
        end
        local.get 2
        call $free
      end
      local.get 0
      i32.const 2
      i32.store offset=72
    end
    local.get 0
    i32.load offset=60
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 0
    i32.load offset=52
    local.tee 0
    if  ;; label = @1
      local.get 0
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 3
    local.get 0
    i32.store offset=4
    local.get 3
    local.get 2
    i32.store
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    block  ;; label = @1
      local.get 6
      i32.load offset=12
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
      call $fn_1829
      block  ;; label = @2
        local.get 0
        i32.load offset=16
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 2
        call $fn_241
      end
      local.get 0
      call $free
    end
    local.get 1
    i32.const 0
    i32.atomic.store8
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 6097
  (func $fn_6097 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.const 1
    i32.atomic.rmw8.xchg_u
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 1
      call $fn_435
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=8
        local.tee 5
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 2
        i32.load
        local.tee 6
        i32.const 8
        i32.add
        local.set 8
        i32.const 1
        local.get 6
        i32.load
        local.tee 2
        local.get 2
        i32.const 1
        i32.le_u
        select
        local.tee 9
        local.get 5
        i32.const 1
        i32.sub
        i32.and
        local.set 3
        local.get 1
        i32.load offset=12
        local.set 10
        loop  ;; label = @3
          local.get 10
          local.get 3
          i32.const 3
          i32.shl
          i32.add
          local.tee 2
          i32.load
          local.tee 4
          i32.eqz
          br_if 1 (;@2;)
          block  ;; label = @4
            block  ;; label = @5
              local.get 4
              local.get 9
              i32.ne
              br_if 0 (;@5;)
              local.get 6
              i64.load align=1
              local.get 2
              i32.load offset=4
              local.tee 2
              i32.load offset=16
              local.tee 4
              i64.load align=1
              i64.ne
              br_if 0 (;@5;)
              local.get 8
              local.get 4
              i32.const 8
              i32.add
              local.get 6
              i32.load16_u offset=6
              i32.const 2
              i32.shl
              call $fn_219
              i32.eqz
              br_if 1 (;@4;)
            end
            i32.const 0
            local.set 4
            local.get 3
            local.get 5
            i32.const 0
            local.get 3
            i32.const 0
            i32.le_s
            select
            i32.add
            i32.const 1
            i32.sub
            local.set 3
            i32.const 0
            local.set 2
            local.get 7
            i32.const 1
            i32.add
            local.tee 7
            local.get 5
            i32.ne
            br_if 1 (;@3;)
            br 3 (;@1;)
          end
        end
        local.get 2
        call $fn_1575
        i64.store
        local.get 2
        i32.load offset=12
        local.set 3
        block  ;; label = @3
          local.get 2
          i32.load offset=8
          local.tee 4
          if  ;; label = @4
            local.get 4
            local.get 3
            i32.store offset=12
            br 1 (;@3;)
          end
          local.get 1
          local.get 3
          i32.store offset=16
        end
        block  ;; label = @3
          local.get 3
          if  ;; label = @4
            local.get 3
            local.get 4
            i32.store offset=8
            br 1 (;@3;)
          end
          local.get 1
          local.get 4
          i32.store offset=20
        end
        local.get 2
        i64.const 0
        i64.store offset=8
        local.get 2
        local.get 1
        i32.load offset=16
        local.tee 3
        i32.store offset=12
        local.get 3
        if  ;; label = @3
          local.get 3
          local.get 2
          i32.store offset=8
        end
        local.get 1
        local.get 2
        i32.store offset=16
        local.get 1
        i32.load offset=20
        i32.eqz
        if  ;; label = @3
          local.get 1
          local.get 2
          i32.store offset=20
        end
        local.get 2
        i32.load offset=60
        local.tee 4
        if  ;; label = @3
          local.get 4
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 2
        i32.load offset=52
        local.tee 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        i32.const 1
        i32.atomic.rmw.add
        drop
        br 1 (;@1;)
      end
      i32.const 0
      local.set 4
      i32.const 0
      local.set 2
    end
    local.get 0
    local.get 2
    i32.store offset=4
    local.get 0
    local.get 4
    i32.store
    local.get 1
    i32.const 0
    i32.atomic.store8)
  ;; Function 6098
  (func $fn_6098 (type 6) (param i32 i32 i32 i32)
    (local i32)
    i32.const 24
    call $allocate_or_abort_207
    local.tee 4
    i64.const 0
    i64.store offset=16 align=4
    local.get 4
    local.get 3
    i32.store offset=12
    local.get 4
    local.get 2
    i32.store offset=8
    local.get 4
    local.get 1
    i32.store offset=4
    local.get 4
    i32.const 1
    i32.store
    local.get 0
    local.get 4
    i32.store)
  ;; Function 6099
  ;; Public source: skia_private::THashTable<GrThreadSafeCache::Entry*, skgpu::UniqueKey, SkTDynamicHash<GrThreadSafeCache::Entry, skgpu::UniqueKey, GrThreadSafeCache::Entry>::AdaptedTraits>::set(GrThreadSafeCache::Entry*) | src/gpu/ganesh/GrThreadSafeCache.cpp | match: exact
  (func $fn_6099 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 2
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
      local.get 2
      i32.const 1
      i32.shl
      local.get 2
      i32.const 0
      i32.le_s
      select
      call $fn_6094
      local.get 0
      i32.load offset=4
      local.set 2
    end
    local.get 2
    i32.const 0
    i32.le_s
    if  ;; label = @1
      return
    end
    local.get 1
    i32.load offset=16
    local.tee 5
    i32.const 8
    i32.add
    local.set 8
    i32.const 1
    local.get 5
    i32.load
    local.tee 3
    local.get 3
    i32.const 1
    i32.le_u
    select
    local.tee 6
    local.get 2
    i32.const 1
    i32.sub
    i32.and
    local.set 4
    local.get 0
    i32.load offset=8
    local.set 9
    loop  ;; label = @1
      local.get 9
      local.get 4
      i32.const 3
      i32.shl
      i32.add
      local.tee 3
      i32.load
      local.tee 7
      i32.eqz
      if  ;; label = @2
        local.get 3
        local.get 6
        i32.store
        local.get 3
        local.get 1
        i32.store offset=4
        local.get 0
        local.get 0
        i32.load
        i32.const 1
        i32.add
        i32.store
        return
      end
      block  ;; label = @2
        local.get 6
        local.get 7
        i32.ne
        br_if 0 (;@2;)
        local.get 5
        i64.load align=1
        local.get 3
        i32.load offset=4
        i32.load offset=16
        local.tee 7
        i64.load align=1
        i64.ne
        br_if 0 (;@2;)
        local.get 8
        local.get 7
        i32.const 8
        i32.add
        local.get 5
        i32.load16_u offset=6
        i32.const 2
        i32.shl
        call $fn_219
        br_if 0 (;@2;)
        local.get 3
        local.get 6
        i32.store
        local.get 3
        local.get 1
        i32.store offset=4
        return
      end
      local.get 4
      local.get 2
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
      local.get 2
      i32.ne
      br_if 0 (;@1;)
    end)

  ;; Function 2700
  ;; Public source: std::__2::basic_stringstream<char, std::__2::char_traits<char>, std::__2::allocator<char>>::~basic_stringstream() | match: likely
  ;; Initial table slot: 9077
  (func $fn_2700 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 899208
    i32.store offset=64
    local.get 0
    i32.const 899168
    i32.store
    local.get 0
    i32.const 899188
    i32.store offset=8
    local.get 0
    i32.const 12
    i32.add
    call $fn_3644
    drop
    local.get 0
    i32.const -64
    i32.sub
    call $fn_876
    drop
    local.get 0)
  ;; Function 2701
  ;; Public source: SkPathRawShapes::Oval::Oval(SkRect const&, SkPathDirection, unsigned int) | src/core/SkPathRawShapes.cpp | match: exact
  (func $fn_2701 (type 8) (param i32 i32 i32 i32) (result i32)
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 0
    i64.const 0
    i64.store offset=32 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 0
    local.get 0
    i32.const 52
    i32.add
    i32.const 9
    local.get 1
    local.get 2
    local.get 3
    call $fn_5956
    local.get 0)
  ;; Function 2702
  ;; Public source: bool std::__2::__partially_sorted_swap[abi:nqn230103]<std::__2::ranges::less, float*>(float*, float*, float*, std::__2::ranges::less) | match: exact
  (func $fn_2702 (type 4) (param i32 i32 i32)
    (local f32 f32 f32)
    local.get 2
    local.get 0
    f32.load
    local.tee 3
    local.get 2
    f32.load
    local.tee 4
    local.get 3
    local.get 4
    f32.gt
    local.tee 2
    select
    f32.store
    local.get 0
    local.get 0
    f32.load
    local.get 1
    f32.load
    local.tee 5
    local.get 4
    local.get 3
    local.get 2
    select
    local.tee 3
    local.get 5
    f32.lt
    local.tee 0
    select
    f32.store
    local.get 1
    local.get 1
    f32.load
    local.get 3
    local.get 0
    select
    f32.store)
  ;; Function 2703
  ;; Public source: wmemchr | match: exact
  (func $fn_2703 (type 5) (param i32 i32 i32) (result i32)
    local.get 2
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        local.get 0
        i32.load
        i32.eq
        if  ;; label = @3
          local.get 0
          return
        end
        local.get 0
        i32.const 4
        i32.add
        local.set 0
        local.get 2
        i32.const 1
        i32.sub
        local.tee 2
        br_if 0 (;@2;)
      end
    end
    i32.const 0)
  ;; Function 2704
  ;; Public source: wcrtomb | match: close
  (func $fn_2704 (type 3) (param i32 i32) (result i32)
    block  ;; label = @1
      local.get 0
      if (result i32)  ;; label = @2
        local.get 1
        i32.const 127
        i32.le_u
        br_if 1 (;@1;)
        block  ;; label = @3
          i32.const 1853172
          i32.load
          i32.load
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.const -128
            i32.and
            i32.const 57216
            i32.eq
            br_if 3 (;@1;)
            br 1 (;@3;)
          end
          local.get 1
          i32.const 2047
          i32.le_u
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.const 63
            i32.and
            i32.const 128
            i32.or
            i32.store8 offset=1
            local.get 0
            local.get 1
            i32.const 6
            i32.shr_u
            i32.const 192
            i32.or
            i32.store8
            i32.const 2
            return
          end
          local.get 1
          i32.const -8192
          i32.and
          i32.const 57344
          i32.ne
          local.get 1
          i32.const 55296
          i32.ge_u
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.const 63
            i32.and
            i32.const 128
            i32.or
            i32.store8 offset=2
            local.get 0
            local.get 1
            i32.const 12
            i32.shr_u
            i32.const 224
            i32.or
            i32.store8
            local.get 0
            local.get 1
            i32.const 6
            i32.shr_u
            i32.const 63
            i32.and
            i32.const 128
            i32.or
            i32.store8 offset=1
            i32.const 3
            return
          end
          local.get 1
          i32.const 65536
          i32.sub
          i32.const 1048575
          i32.le_u
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.const 63
            i32.and
            i32.const 128
            i32.or
            i32.store8 offset=3
            local.get 0
            local.get 1
            i32.const 18
            i32.shr_u
            i32.const 240
            i32.or
            i32.store8
            local.get 0
            local.get 1
            i32.const 6
            i32.shr_u
            i32.const 63
            i32.and
            i32.const 128
            i32.or
            i32.store8 offset=2
            local.get 0
            local.get 1
            i32.const 12
            i32.shr_u
            i32.const 63
            i32.and
            i32.const 128
            i32.or
            i32.store8 offset=1
            i32.const 4
            return
          end
        end
        i32.const 1870720
        i32.const 25
        i32.store
        i32.const -1
      else
        i32.const 1
      end
      return
    end
    local.get 0
    local.get 1
    i32.store8
    i32.const 1)
  ;; Function 2705
  ;; Public source: wcslen | match: exact
  (func $fn_2705 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    local.set 1
    loop  ;; label = @1
      local.get 1
      local.tee 2
      i32.const 4
      i32.add
      local.set 1
      local.get 2
      i32.load
      br_if 0 (;@1;)
    end
    local.get 2
    local.get 0
    i32.sub
    i32.const 2
    i32.shr_s)
  ;; Function 2706
  ;; Public source: mbrtowc | match: close
  ;; Direct call path from pencil_make_webgl_gr_context
  (func $via_make_webgl_gr_context_2706 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 3
    i32.load
    local.set 4
    block  ;; label = @1
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.eqz
          if  ;; label = @4
            local.get 4
            br_if 1 (;@3;)
            i32.const 0
            return
          end
          i32.const -2
          local.get 2
          i32.eqz
          br_if 1 (;@2;)
          drop
          block  ;; label = @4
            local.get 4
            if  ;; label = @5
              local.get 2
              local.set 5
              br 1 (;@4;)
            end
            local.get 1
            i32.load8_u
            local.tee 5
            i32.extend8_s
            local.tee 4
            i32.const 0
            i32.ge_s
            if  ;; label = @5
              local.get 0
              if  ;; label = @6
                local.get 0
                local.get 5
                i32.store
              end
              local.get 4
              i32.const 0
              i32.ne
              return
            end
            i32.const 1853172
            i32.load
            i32.load
            i32.eqz
            if  ;; label = @5
              i32.const 1
              local.get 0
              i32.eqz
              br_if 3 (;@2;)
              drop
              local.get 0
              local.get 4
              i32.const 57343
              i32.and
              i32.store
              i32.const 1
              return
            end
            local.get 5
            i32.const 194
            i32.sub
            local.tee 5
            i32.const 50
            i32.gt_u
            br_if 1 (;@3;)
            local.get 5
            i32.const 2
            i32.shl
            i32.load offset=907088
            local.set 4
            local.get 2
            i32.const 1
            i32.sub
            local.tee 5
            i32.eqz
            br_if 3 (;@1;)
            local.get 1
            i32.const 1
            i32.add
            local.set 1
          end
          local.get 1
          i32.load8_u
          local.tee 6
          i32.const 3
          i32.shr_u
          local.tee 7
          i32.const 16
          i32.sub
          local.get 4
          i32.const 26
          i32.shr_s
          local.get 7
          i32.add
          i32.or
          i32.const 7
          i32.gt_u
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 5
            i32.const 1
            i32.sub
            local.set 5
            local.get 6
            i32.const 255
            i32.and
            i32.const 128
            i32.sub
            local.get 4
            i32.const 6
            i32.shl
            i32.or
            local.tee 4
            i32.const 0
            i32.ge_s
            if  ;; label = @5
              local.get 3
              i32.const 0
              i32.store
              local.get 0
              if  ;; label = @6
                local.get 0
                local.get 4
                i32.store
              end
              local.get 2
              local.get 5
              i32.sub
              return
            end
            local.get 5
            i32.eqz
            br_if 3 (;@1;)
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            i32.load8_s
            local.tee 6
            i32.const -64
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        local.get 3
        i32.const 0
        i32.store
        i32.const 1870720
        i32.const 25
        i32.store
        i32.const -1
      end
      return
    end
    local.get 3
    local.get 4
    i32.store
    i32.const -2)
  ;; Function 2707
  ;; Public source: shl | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_2707 (type 2) (param i32 i32)
    (local i32 i32)
    block (result i32)  ;; label = @1
      local.get 1
      i32.const 31
      i32.le_u
      if  ;; label = @2
        local.get 0
        i32.load
        local.set 2
        local.get 0
        i32.const 4
        i32.add
        br 1 (;@1;)
      end
      local.get 1
      i32.const 32
      i32.sub
      local.set 1
      local.get 0
    end
    i32.load
    local.set 3
    local.get 0
    local.get 2
    local.get 1
    i32.shl
    i32.store
    local.get 0
    local.get 3
    local.get 1
    i32.shl
    local.get 2
    i32.const 32
    local.get 1
    i32.sub
    i32.shr_u
    i32.or
    i32.store offset=4)
  ;; Function 2708
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_2708 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 240
    i32.sub
    local.tee 8
    global.set 0
    local.get 8
    local.get 4
    i32.store offset=236
    local.get 8
    local.get 3
    i32.store offset=232
    local.get 8
    local.get 0
    i32.store
    i32.const 0
    local.get 1
    i32.sub
    local.set 14
    local.get 6
    i32.eqz
    local.set 11
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.const 1
            i32.ne
            if  ;; label = @5
              local.get 0
              local.set 9
              i32.const 1
              local.set 10
              br 1 (;@4;)
            end
            local.get 0
            local.set 9
            i32.const 1
            local.set 10
            local.get 4
            br_if 0 (;@4;)
            local.get 0
            local.set 6
            br 1 (;@3;)
          end
          loop  ;; label = @4
            local.get 9
            local.get 7
            local.get 5
            i32.const 2
            i32.shl
            i32.add
            local.tee 12
            i32.load
            i32.sub
            local.tee 6
            local.get 0
            local.get 2
            call_indirect (type 3)
            i32.const 0
            i32.le_s
            if  ;; label = @5
              local.get 9
              local.set 6
              br 2 (;@3;)
            end
            local.get 11
            i32.const -1
            i32.xor
            local.set 13
            i32.const 1
            local.set 11
            block  ;; label = @5
              local.get 13
              local.get 5
              i32.const 2
              i32.lt_s
              i32.or
              i32.const 1
              i32.and
              i32.eqz
              if  ;; label = @6
                local.get 12
                i32.const 8
                i32.sub
                i32.load
                local.set 12
                local.get 9
                local.get 14
                i32.add
                local.tee 13
                local.get 6
                local.get 2
                call_indirect (type 3)
                i32.const 0
                i32.ge_s
                br_if 1 (;@5;)
                local.get 13
                local.get 12
                i32.sub
                local.get 6
                local.get 2
                call_indirect (type 3)
                i32.const 0
                i32.ge_s
                br_if 1 (;@5;)
              end
              local.get 8
              local.get 10
              i32.const 2
              i32.shl
              i32.add
              local.get 6
              i32.store
              local.get 8
              i32.const 232
              i32.add
              local.get 3
              local.get 4
              call $via_image_encode_to_bytes_6006
              local.tee 3
              call $via_image_encode_to_bytes_2709
              local.get 10
              i32.const 1
              i32.add
              local.set 10
              local.get 3
              local.get 5
              i32.add
              local.set 5
              local.get 8
              i32.load offset=236
              local.set 4
              local.get 6
              local.set 9
              local.get 8
              i32.load offset=232
              local.tee 3
              i32.const 1
              i32.ne
              br_if 1 (;@4;)
              local.get 4
              br_if 1 (;@4;)
              br 3 (;@2;)
            end
          end
          local.get 9
          local.set 6
          br 1 (;@2;)
        end
        local.get 11
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 1
      local.get 8
      local.get 10
      call $via_image_encode_to_bytes_6005
      local.get 6
      local.get 1
      local.get 2
      local.get 5
      local.get 7
      call $via_image_encode_to_bytes_3655
    end
    local.get 8
    i32.const 240
    i32.add
    global.set 0)
  ;; Function 2709
  ;; Public source: shr | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_2709 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 0
    i32.load offset=4
    local.set 2
    local.get 0
    block (result i32)  ;; label = @1
      local.get 1
      i32.const 31
      i32.le_u
      if  ;; label = @2
        local.get 0
        i32.load
        local.set 3
        local.get 2
        br 1 (;@1;)
      end
      local.get 1
      i32.const 32
      i32.sub
      local.set 1
      local.get 2
      local.set 3
      i32.const 0
    end
    local.tee 2
    local.get 1
    i32.shr_u
    i32.store offset=4
    local.get 0
    local.get 2
    i32.const 32
    local.get 1
    i32.sub
    i32.shl
    local.get 3
    local.get 1
    i32.shr_u
    i32.or
    i32.store)
  ;; Function 2710
  ;; Public source: ilogbf | match: exact
  (func $fn_2710 (type 63) (param f32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.reinterpret_f32
        local.tee 1
        i32.const 23
        i32.shr_u
        local.tee 2
        i32.const 255
        i32.and
        local.tee 3
        i32.const 255
        i32.ne
        if  ;; label = @3
          local.get 3
          br_if 1 (;@2;)
          local.get 1
          i32.const 9
          i32.shl
          local.tee 2
          i32.eqz
          if  ;; label = @4
            i32.const -2147483648
            return
          end
          i32.const -127
          local.set 1
          local.get 2
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          loop  ;; label = @4
            local.get 1
            i32.const 1
            i32.sub
            local.set 1
            local.get 2
            i32.const 1
            i32.shl
            local.tee 2
            i32.const 0
            i32.ge_s
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        i32.const -2147483648
        i32.const 2147483647
        local.get 1
        i32.const 8388607
        i32.and
        select
        return
      end
      local.get 2
      i32.const 255
      i32.and
      i32.const 127
      i32.sub
      local.set 1
    end
    local.get 1)
  ;; Function 2711
  ;; Public source: ftell | match: exact
  (func $fn_2711 (type 1) (param i32) (result i32)
    (local i32 i64)
    local.get 0
    i32.load offset=40
    local.set 1
    block  ;; label = @1
      local.get 0
      i64.const 0
      local.get 0
      i32.load8_u
      i32.const 128
      i32.and
      if (result i32)  ;; label = @2
        i32.const 1
        i32.const 2
        local.get 0
        i32.load offset=20
        local.get 0
        i32.load offset=28
        i32.eq
        select
      else
        i32.const 1
      end
      local.get 1
      call_indirect (type 94)
      local.tee 2
      i64.const 0
      i64.lt_s
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.load offset=8
      local.tee 1
      if (result i32)  ;; label = @2
        i32.const 4
      else
        local.get 0
        i32.load offset=28
        local.tee 1
        i32.eqz
        br_if 1 (;@1;)
        i32.const 20
      end
      local.get 0
      i32.add
      i32.load
      local.get 1
      i32.sub
      i64.extend_i32_s
      i64.add
      local.set 2
    end
    local.get 2
    i64.const 2147483648
    i64.ge_s
    if  ;; label = @1
      i32.const 1870720
      i32.const 61
      i32.store
      i32.const -1
      return
    end
    local.get 2
    i32.wrap_i64)
  ;; Function 2712
  ;; Public source: dispose_chunk | match: close
  (func $fn_2712 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    local.get 1
    i32.add
    local.set 5
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        local.tee 2
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        local.get 2
        i32.const 2
        i32.and
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load
        local.tee 2
        local.get 1
        i32.add
        local.set 1
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              local.get 2
              i32.sub
              local.tee 0
              i32.const 1870744
              i32.load
              i32.ne
              if  ;; label = @6
                local.get 0
                i32.load offset=12
                local.set 3
                local.get 2
                i32.const 255
                i32.le_u
                if  ;; label = @7
                  local.get 3
                  local.get 0
                  i32.load offset=8
                  local.tee 4
                  i32.ne
                  br_if 2 (;@5;)
                  i32.const 1870724
                  i32.const 1870724
                  i32.load
                  i32.const -2
                  local.get 2
                  i32.const 3
                  i32.shr_u
                  i32.rotl
                  i32.and
                  i32.store
                  br 5 (;@2;)
                end
                local.get 0
                i32.load offset=24
                local.set 6
                local.get 0
                local.get 3
                i32.ne
                if  ;; label = @7
                  local.get 0
                  i32.load offset=8
                  local.tee 2
                  local.get 3
                  i32.store offset=12
                  local.get 3
                  local.get 2
                  i32.store offset=8
                  br 4 (;@3;)
                end
                local.get 0
                i32.load offset=20
                local.tee 4
                if (result i32)  ;; label = @7
                  local.get 0
                  i32.const 20
                  i32.add
                else
                  local.get 0
                  i32.load offset=16
                  local.tee 4
                  i32.eqz
                  br_if 3 (;@4;)
                  local.get 0
                  i32.const 16
                  i32.add
                end
                local.set 2
                loop  ;; label = @7
                  local.get 2
                  local.set 7
                  local.get 4
                  local.tee 3
                  i32.const 20
                  i32.add
                  local.set 2
                  local.get 3
                  i32.load offset=20
                  local.tee 4
                  br_if 0 (;@7;)
                  local.get 3
                  i32.const 16
                  i32.add
                  local.set 2
                  local.get 3
                  i32.load offset=16
                  local.tee 4
                  br_if 0 (;@7;)
                end
                local.get 7
                i32.const 0
                i32.store
                br 3 (;@3;)
              end
              local.get 5
              i32.load offset=4
              local.tee 2
              i32.const 3
              i32.and
              i32.const 3
              i32.ne
              br_if 3 (;@2;)
              i32.const 1870732
              local.get 1
              i32.store
              local.get 5
              local.get 2
              i32.const -2
              i32.and
              i32.store offset=4
              local.get 0
              local.get 1
              i32.const 1
              i32.or
              i32.store offset=4
              local.get 5
              local.get 1
              i32.store
              return
            end
            local.get 4
            local.get 3
            i32.store offset=12
            local.get 3
            local.get 4
            i32.store offset=8
            br 2 (;@2;)
          end
          i32.const 0
          local.set 3
        end
        local.get 6
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 0
          i32.load offset=28
          local.tee 2
          i32.const 2
          i32.shl
          local.tee 4
          i32.load offset=1871028
          local.get 0
          i32.eq
          if  ;; label = @4
            local.get 4
            i32.const 1871028
            i32.add
            local.get 3
            i32.store
            local.get 3
            br_if 1 (;@3;)
            i32.const 1870728
            i32.const 1870728
            i32.load
            i32.const -2
            local.get 2
            i32.rotl
            i32.and
            i32.store
            br 2 (;@2;)
          end
          block  ;; label = @4
            local.get 0
            local.get 6
            i32.load offset=16
            i32.eq
            if  ;; label = @5
              local.get 6
              local.get 3
              i32.store offset=16
              br 1 (;@4;)
            end
            local.get 6
            local.get 3
            i32.store offset=20
          end
          local.get 3
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 3
        local.get 6
        i32.store offset=24
        local.get 0
        i32.load offset=16
        local.tee 2
        if  ;; label = @3
          local.get 3
          local.get 2
          i32.store offset=16
          local.get 2
          local.get 3
          i32.store offset=24
        end
        local.get 0
        i32.load offset=20
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 2
        i32.store offset=20
        local.get 2
        local.get 3
        i32.store offset=24
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 5
              i32.load offset=4
              local.tee 2
              i32.const 2
              i32.and
              i32.eqz
              if  ;; label = @6
                i32.const 1870748
                i32.load
                local.get 5
                i32.eq
                if  ;; label = @7
                  i32.const 1870748
                  local.get 0
                  i32.store
                  i32.const 1870736
                  i32.const 1870736
                  i32.load
                  local.get 1
                  i32.add
                  local.tee 1
                  i32.store
                  local.get 0
                  local.get 1
                  i32.const 1
                  i32.or
                  i32.store offset=4
                  local.get 0
                  i32.const 1870744
                  i32.load
                  i32.ne
                  br_if 6 (;@1;)
                  i32.const 1870732
                  i32.const 0
                  i32.store
                  i32.const 1870744
                  i32.const 0
                  i32.store
                  return
                end
                i32.const 1870744
                i32.load
                local.tee 8
                local.get 5
                i32.eq
                if  ;; label = @7
                  i32.const 1870744
                  local.get 0
                  i32.store
                  i32.const 1870732
                  i32.const 1870732
                  i32.load
                  local.get 1
                  i32.add
                  local.tee 1
                  i32.store
                  local.get 0
                  local.get 1
                  i32.const 1
                  i32.or
                  i32.store offset=4
                  local.get 0
                  local.get 1
                  i32.add
                  local.get 1
                  i32.store
                  return
                end
                local.get 2
                i32.const -8
                i32.and
                local.get 1
                i32.add
                local.set 1
                local.get 5
                i32.load offset=12
                local.set 3
                local.get 2
                i32.const 255
                i32.le_u
                if  ;; label = @7
                  local.get 5
                  i32.load offset=8
                  local.tee 4
                  local.get 3
                  i32.eq
                  if  ;; label = @8
                    i32.const 1870724
                    i32.const 1870724
                    i32.load
                    i32.const -2
                    local.get 2
                    i32.const 3
                    i32.shr_u
                    i32.rotl
                    i32.and
                    i32.store
                    br 5 (;@3;)
                  end
                  local.get 4
                  local.get 3
                  i32.store offset=12
                  local.get 3
                  local.get 4
                  i32.store offset=8
                  br 4 (;@3;)
                end
                local.get 5
                i32.load offset=24
                local.set 6
                local.get 3
                local.get 5
                i32.ne
                if  ;; label = @7
                  local.get 5
                  i32.load offset=8
                  local.tee 2
                  local.get 3
                  i32.store offset=12
                  local.get 3
                  local.get 2
                  i32.store offset=8
                  br 3 (;@4;)
                end
                local.get 5
                i32.load offset=20
                local.tee 4
                if (result i32)  ;; label = @7
                  local.get 5
                  i32.const 20
                  i32.add
                else
                  local.get 5
                  i32.load offset=16
                  local.tee 4
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 5
                  i32.const 16
                  i32.add
                end
                local.set 2
                loop  ;; label = @7
                  local.get 2
                  local.set 7
                  local.get 4
                  local.tee 3
                  i32.const 20
                  i32.add
                  local.set 2
                  local.get 3
                  i32.load offset=20
                  local.tee 4
                  br_if 0 (;@7;)
                  local.get 3
                  i32.const 16
                  i32.add
                  local.set 2
                  local.get 3
                  i32.load offset=16
                  local.tee 4
                  br_if 0 (;@7;)
                end
                local.get 7
                i32.const 0
                i32.store
                br 2 (;@4;)
              end
              local.get 5
              local.get 2
              i32.const -2
              i32.and
              i32.store offset=4
              local.get 0
              local.get 1
              i32.const 1
              i32.or
              i32.store offset=4
              local.get 0
              local.get 1
              i32.add
              local.get 1
              i32.store
              br 3 (;@2;)
            end
            i32.const 0
            local.set 3
          end
          local.get 6
          i32.eqz
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 5
            i32.load offset=28
            local.tee 2
            i32.const 2
            i32.shl
            local.tee 4
            i32.load offset=1871028
            local.get 5
            i32.eq
            if  ;; label = @5
              local.get 4
              i32.const 1871028
              i32.add
              local.get 3
              i32.store
              local.get 3
              br_if 1 (;@4;)
              i32.const 1870728
              i32.const 1870728
              i32.load
              i32.const -2
              local.get 2
              i32.rotl
              i32.and
              i32.store
              br 2 (;@3;)
            end
            block  ;; label = @5
              local.get 5
              local.get 6
              i32.load offset=16
              i32.eq
              if  ;; label = @6
                local.get 6
                local.get 3
                i32.store offset=16
                br 1 (;@5;)
              end
              local.get 6
              local.get 3
              i32.store offset=20
            end
            local.get 3
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 3
          local.get 6
          i32.store offset=24
          local.get 5
          i32.load offset=16
          local.tee 2
          if  ;; label = @4
            local.get 3
            local.get 2
            i32.store offset=16
            local.get 2
            local.get 3
            i32.store offset=24
          end
          local.get 5
          i32.load offset=20
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          local.get 2
          i32.store offset=20
          local.get 2
          local.get 3
          i32.store offset=24
        end
        local.get 0
        local.get 1
        i32.const 1
        i32.or
        i32.store offset=4
        local.get 0
        local.get 1
        i32.add
        local.get 1
        i32.store
        local.get 0
        local.get 8
        i32.ne
        br_if 0 (;@2;)
        i32.const 1870732
        local.get 1
        i32.store
        return
      end
      local.get 1
      i32.const 255
      i32.le_u
      if  ;; label = @2
        local.get 1
        i32.const 248
        i32.and
        i32.const 1870764
        i32.add
        local.set 2
        block (result i32)  ;; label = @3
          i32.const 1870724
          i32.load
          local.tee 3
          i32.const 1
          local.get 1
          i32.const 3
          i32.shr_u
          i32.shl
          local.tee 1
          i32.and
          i32.eqz
          if  ;; label = @4
            i32.const 1870724
            local.get 1
            local.get 3
            i32.or
            i32.store
            local.get 2
            br 1 (;@3;)
          end
          local.get 2
          i32.load offset=8
        end
        local.set 1
        local.get 2
        local.get 0
        i32.store offset=8
        local.get 1
        local.get 0
        i32.store offset=12
        local.get 0
        local.get 2
        i32.store offset=12
        local.get 0
        local.get 1
        i32.store offset=8
        return
      end
      i32.const 31
      local.set 3
      local.get 1
      i32.const 16777215
      i32.le_u
      if  ;; label = @2
        local.get 1
        i32.const 38
        local.get 1
        i32.const 8
        i32.shr_u
        i32.clz
        local.tee 2
        i32.sub
        i32.shr_u
        i32.const 1
        i32.and
        local.get 2
        i32.const 1
        i32.shl
        i32.or
        i32.const 62
        i32.xor
        local.set 3
      end
      local.get 0
      local.get 3
      i32.store offset=28
      local.get 0
      i64.const 0
      i64.store offset=16 align=4
      local.get 3
      i32.const 2
      i32.shl
      i32.const 1871028
      i32.add
      local.set 2
      block  ;; label = @2
        block  ;; label = @3
          i32.const 1870728
          i32.load
          local.tee 4
          i32.const 1
          local.get 3
          i32.shl
          local.tee 7
          i32.and
          i32.eqz
          if  ;; label = @4
            i32.const 1870728
            local.get 4
            local.get 7
            i32.or
            i32.store
            local.get 2
            local.get 0
            i32.store
            local.get 0
            local.get 2
            i32.store offset=24
            br 1 (;@3;)
          end
          local.get 1
          i32.const 25
          local.get 3
          i32.const 1
          i32.shr_u
          i32.sub
          i32.const 0
          local.get 3
          i32.const 31
          i32.ne
          select
          i32.shl
          local.set 3
          local.get 2
          i32.load
          local.set 2
          loop  ;; label = @4
            local.get 2
            local.tee 4
            i32.load offset=4
            i32.const -8
            i32.and
            local.get 1
            i32.eq
            br_if 2 (;@2;)
            local.get 3
            i32.const 29
            i32.shr_u
            local.set 2
            local.get 3
            i32.const 1
            i32.shl
            local.set 3
            local.get 4
            local.get 2
            i32.const 4
            i32.and
            i32.add
            local.tee 7
            i32.load offset=16
            local.tee 2
            br_if 0 (;@4;)
          end
          local.get 7
          local.get 0
          i32.store offset=16
          local.get 0
          local.get 4
          i32.store offset=24
        end
        local.get 0
        local.get 0
        i32.store offset=12
        local.get 0
        local.get 0
        i32.store offset=8
        return
      end
      local.get 4
      i32.load offset=8
      local.tee 1
      local.get 0
      i32.store offset=12
      local.get 4
      local.get 0
      i32.store offset=8
      local.get 0
      i32.const 0
      i32.store offset=24
      local.get 0
      local.get 4
      i32.store offset=12
      local.get 0
      local.get 1
      i32.store offset=8
    end)
  ;; Function 2713
  ;; Public source: do_putc | match: exact
  (func $fn_2713 (type 0) (param i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=76
      local.tee 1
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
        i32.const 1871428
        i32.load
        local.get 1
        i32.const 1073741823
        i32.and
        i32.ne
        br_if 1 (;@1;)
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=80
        i32.const 10
        i32.eq
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=20
        local.tee 1
        local.get 0
        i32.load offset=16
        i32.eq
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.const 1
        i32.add
        i32.store offset=20
        local.get 1
        i32.const 10
        i32.store8
        return
      end
      local.get 0
      call $fn_6038
      return
    end
    local.get 0
    i32.const 76
    i32.add
    local.tee 1
    local.get 1
    i32.load
    local.tee 2
    i32.const 1073741823
    local.get 2
    select
    i32.store
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=80
        i32.const 10
        i32.eq
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=20
        local.tee 2
        local.get 0
        i32.load offset=16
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
      call $fn_6038
    end
    local.get 1
    i32.load
    drop
    local.get 1
    i32.const 0
    i32.store)
  ;; Function 2714
  ;; Public source: exp | match: close
  (func $fn_2714 (type 53) (param f64) (result f64)
    (local f64 f64 f64 i32 i32 i64 i64)
    block (result f64)  ;; label = @1
      block  ;; label = @2
        local.get 0
        i64.reinterpret_f64
        i64.const 52
        i64.shr_u
        i32.wrap_i64
        i32.const 2047
        i32.and
        local.tee 5
        i32.const 969
        i32.sub
        i32.const 63
        i32.lt_u
        if  ;; label = @3
          local.get 5
          local.set 4
          br 1 (;@2;)
        end
        local.get 5
        i32.const 969
        i32.lt_u
        if  ;; label = @3
          local.get 0
          f64.const 0x1p+0 (;=1;)
          f64.add
          return
        end
        local.get 5
        i32.const 1033
        i32.lt_u
        br_if 0 (;@2;)
        f64.const 0x0p+0 (;=0;)
        local.get 0
        i64.reinterpret_f64
        local.tee 6
        i64.const -4503599627370496
        i64.eq
        br_if 1 (;@1;)
        drop
        local.get 5
        i32.const 2047
        i32.ge_u
        if  ;; label = @3
          local.get 0
          f64.const 0x1p+0 (;=1;)
          f64.add
          return
        end
        local.get 6
        i64.const 0
        i64.lt_s
        if  ;; label = @3
          global.get 0
          i32.const 16
          i32.sub
          local.tee 4
          f64.const 0x1p-767 (;=1.28823e-231;)
          f64.store offset=8
          local.get 4
          f64.load offset=8
          f64.const 0x1p-767 (;=1.28823e-231;)
          f64.mul
          return
        end
        global.get 0
        i32.const 16
        i32.sub
        local.tee 4
        f64.const 0x1p+769 (;=3.10504e+231;)
        f64.store offset=8
        local.get 4
        f64.load offset=8
        f64.const 0x1p+769 (;=3.10504e+231;)
        f64.mul
        return
      end
      local.get 0
      i32.const 879584
      f64.load
      f64.mul
      i32.const 879592
      f64.load
      local.tee 1
      f64.add
      local.tee 2
      local.get 1
      f64.sub
      local.tee 1
      i32.const 879608
      f64.load
      f64.mul
      local.get 1
      i32.const 879600
      f64.load
      f64.mul
      local.get 0
      f64.add
      f64.add
      local.tee 1
      local.get 1
      f64.mul
      local.tee 0
      local.get 0
      f64.mul
      local.get 1
      i32.const 879640
      f64.load
      f64.mul
      i32.const 879632
      f64.load
      f64.add
      f64.mul
      local.get 0
      local.get 1
      i32.const 879624
      f64.load
      f64.mul
      i32.const 879616
      f64.load
      f64.add
      f64.mul
      local.get 2
      i64.reinterpret_f64
      local.tee 6
      i32.wrap_i64
      i32.const 4
      i32.shl
      i32.const 2032
      i32.and
      local.tee 5
      f64.load offset=879696
      local.get 1
      f64.add
      f64.add
      f64.add
      local.set 1
      local.get 5
      i64.load offset=879704
      local.get 6
      i64.const 45
      i64.shl
      i64.add
      local.set 7
      local.get 4
      i32.eqz
      if  ;; label = @2
        block (result f64)  ;; label = @3
          local.get 6
          i64.const 2147483648
          i64.and
          i64.eqz
          if  ;; label = @4
            local.get 7
            i64.const 4544132024016830464
            i64.sub
            f64.reinterpret_i64
            local.tee 0
            local.get 1
            f64.mul
            local.get 0
            f64.add
            f64.const 0x1p+1009 (;=5.48612e+303;)
            f64.mul
            br 1 (;@3;)
          end
          local.get 7
          i64.const 4602678819172646912
          i64.add
          f64.reinterpret_i64
          local.tee 2
          local.get 1
          f64.mul
          local.tee 1
          local.get 2
          f64.add
          local.tee 3
          f64.const 0x1p+0 (;=1;)
          f64.lt
          if (result f64)  ;; label = @4
            global.get 0
            i32.const 16
            i32.sub
            local.tee 4
            local.get 4
            i64.const 4503599627370496
            i64.store offset=8
            local.get 4
            f64.load offset=8
            f64.const 0x1p-1022 (;=2.22507e-308;)
            f64.mul
            f64.store offset=8
            f64.const 0x0p+0 (;=0;)
            local.get 3
            f64.const 0x1p+0 (;=1;)
            f64.add
            local.tee 0
            local.get 1
            local.get 2
            local.get 3
            f64.sub
            f64.add
            local.get 3
            f64.const 0x1p+0 (;=1;)
            local.get 0
            f64.sub
            f64.add
            f64.add
            f64.add
            f64.const -0x1p+0 (;=-1;)
            f64.add
            local.tee 0
            local.get 0
            f64.const 0x0p+0 (;=0;)
            f64.eq
            select
          else
            local.get 3
          end
          f64.const 0x1p-1022 (;=2.22507e-308;)
          f64.mul
        end
        return
      end
      local.get 7
      f64.reinterpret_i64
      local.tee 0
      local.get 1
      f64.mul
      local.get 0
      f64.add
    end)
  ;; Function 2715
  ;; Public source: SkUTF::UTF16ToUTF8(char*, int, unsigned short const*, unsigned long) | src/core/SkUTF.cpp | match: close
  (func $fn_2715 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.set 7
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.const 0
          local.get 0
          select
          i32.add
          local.set 10
          local.get 2
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          local.set 11
          local.get 7
          i32.const 9
          i32.add
          local.set 14
          loop  ;; label = @4
            local.get 2
            i32.eqz
            br_if 3 (;@1;)
            local.get 11
            local.get 2
            i32.const 2
            i32.add
            local.tee 1
            i32.lt_u
            br_if 3 (;@1;)
            local.get 2
            i32.const 1
            i32.and
            br_if 3 (;@1;)
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  i32.load16_u
                  local.tee 3
                  i32.const 64512
                  i32.and
                  local.tee 4
                  i32.const 55296
                  i32.ne
                  if  ;; label = @8
                    local.get 4
                    i32.const 56320
                    i32.ne
                    br_if 1 (;@7;)
                    br 7 (;@1;)
                  end
                  local.get 11
                  local.get 2
                  i32.const 4
                  i32.add
                  local.tee 2
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 1
                  i32.load16_u
                  local.tee 1
                  i32.const 64512
                  i32.and
                  i32.const 56320
                  i32.eq
                  br_if 1 (;@6;)
                  br 6 (;@1;)
                end
                local.get 1
                local.set 2
                br 1 (;@5;)
              end
              local.get 3
              i32.const 10
              i32.shl
              local.get 1
              i32.add
              i32.const 56613888
              i32.sub
              local.tee 3
              i32.const 0
              i32.lt_s
              br_if 4 (;@1;)
              local.get 3
              i32.const 1114111
              i32.gt_u
              br_if 3 (;@2;)
            end
            block  ;; label = @5
              local.get 3
              i32.const 127
              i32.le_u
              if  ;; label = @6
                local.get 7
                local.get 3
                i32.store8 offset=8
                i32.const 1
                local.set 6
                br 1 (;@5;)
              end
              i32.const 1
              local.set 6
              local.get 7
              i32.const 12
              i32.add
              local.set 4
              loop  ;; label = @6
                local.get 4
                local.tee 12
                local.get 3
                i32.const 63
                i32.and
                i32.const 128
                i32.or
                i32.store8
                local.get 4
                i32.const 1
                i32.add
                local.set 4
                local.get 3
                i32.const 6
                i32.shr_u
                local.tee 3
                i32.const 127
                local.get 6
                local.tee 1
                i32.const 1
                i32.add
                local.tee 6
                i32.shr_u
                i32.gt_u
                br_if 0 (;@6;)
              end
              local.get 7
              i32.const 8
              i32.add
              local.get 6
              i32.add
              local.set 5
              block  ;; label = @6
                local.get 7
                i32.const 12
                i32.add
                local.tee 4
                local.get 1
                i32.add
                local.tee 8
                local.get 4
                i32.le_u
                br_if 0 (;@6;)
                block  ;; label = @7
                  local.get 1
                  i32.const 16
                  i32.lt_u
                  br_if 0 (;@7;)
                  local.get 4
                  local.get 5
                  i32.lt_u
                  local.get 8
                  local.get 14
                  i32.gt_u
                  i32.and
                  br_if 0 (;@7;)
                  local.get 5
                  i32.const 16
                  i32.sub
                  local.set 15
                  local.get 5
                  local.get 1
                  i32.const -16
                  i32.and
                  local.tee 13
                  i32.sub
                  local.set 5
                  local.get 4
                  local.get 13
                  i32.add
                  local.set 4
                  i32.const 0
                  local.set 8
                  loop  ;; label = @8
                    local.get 15
                    local.get 8
                    i32.sub
                    local.get 7
                    i32.const 12
                    i32.add
                    local.get 8
                    i32.add
                    v128.load align=1
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    i8x16.shuffle 15 14 13 12 11 10 9 8 7 6 5 4 3 2 1 0
                    v128.store align=1
                    local.get 8
                    i32.const 16
                    i32.add
                    local.tee 8
                    local.get 13
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  local.get 1
                  local.get 13
                  i32.eq
                  br_if 1 (;@6;)
                end
                loop  ;; label = @7
                  local.get 5
                  i32.const 1
                  i32.sub
                  local.tee 5
                  local.get 4
                  i32.load8_u
                  i32.store8
                  local.get 4
                  local.get 12
                  i32.ne
                  local.get 4
                  i32.const 1
                  i32.add
                  local.set 4
                  br_if 0 (;@7;)
                end
              end
              local.get 5
              i32.const 1
              i32.sub
              local.get 3
              i32.const -256
              local.get 6
              i32.shr_s
              i32.or
              i32.store8
              local.get 6
              i32.eqz
              br_if 3 (;@2;)
            end
            block  ;; label = @5
              local.get 0
              i32.eqz
              if  ;; label = @6
                i32.const 0
                local.set 0
                br 1 (;@5;)
              end
              local.get 0
              local.get 10
              i32.ge_u
              br_if 0 (;@5;)
              local.get 7
              i32.const 8
              i32.add
              local.set 3
              block  ;; label = @6
                local.get 10
                local.get 0
                i32.const -1
                i32.xor
                i32.add
                local.tee 1
                local.get 6
                i32.const 1
                i32.sub
                local.tee 4
                local.get 1
                local.get 4
                i32.lt_u
                select
                i32.const 1
                i32.add
                local.tee 8
                i32.const 16
                i32.lt_u
                if  ;; label = @7
                  local.get 6
                  local.set 4
                  br 1 (;@6;)
                end
                local.get 0
                local.get 7
                i32.const 8
                i32.add
                i32.sub
                i32.const 16
                i32.lt_u
                if  ;; label = @7
                  local.get 6
                  local.set 4
                  br 1 (;@6;)
                end
                local.get 0
                local.get 8
                i32.const -16
                i32.and
                local.tee 5
                i32.add
                local.get 6
                local.get 5
                i32.sub
                local.set 4
                local.get 7
                i32.const 8
                i32.add
                local.get 5
                i32.add
                local.set 3
                i32.const 0
                local.set 1
                loop  ;; label = @7
                  local.get 0
                  local.get 1
                  i32.add
                  local.get 7
                  i32.const 8
                  i32.add
                  local.get 1
                  i32.add
                  v128.load align=1
                  v128.store align=1
                  local.get 1
                  i32.const 16
                  i32.add
                  local.tee 1
                  local.get 5
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.set 0
                local.get 5
                local.get 8
                i32.eq
                br_if 1 (;@5;)
              end
              loop  ;; label = @6
                local.get 0
                local.get 3
                i32.load8_u
                i32.store8
                local.get 0
                i32.const 1
                i32.add
                local.tee 0
                local.get 10
                i32.ge_u
                br_if 1 (;@5;)
                local.get 3
                i32.const 1
                i32.add
                local.set 3
                local.get 4
                i32.const 1
                i32.sub
                local.tee 4
                br_if 0 (;@6;)
              end
            end
            local.get 6
            local.get 9
            i32.add
            local.set 9
            local.get 2
            local.get 11
            i32.lt_u
            br_if 0 (;@4;)
          end
        end
        local.get 9
        return
      end
      i32.const -1
      return
    end
    i32.const -1)
  ;; Function 2716
  ;; Public source: GrGLGpu::deleteSync(__GLsync*) | src/gpu/ganesh/gl/GrGLGpu.cpp | match: likely
  (func $fn_2716 (type 2) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=72
            local.tee 0
            i32.load offset=84
            i32.load offset=152
            br_table 0 (;@4;) 2 (;@2;) 1 (;@3;) 3 (;@1;)
          end
          local.get 2
          i32.const 4492
          i32.store offset=4
          local.get 2
          i32.const 43103
          i32.store
          i32.const 123852
          local.get 2
          call $fn_231
          unreachable
        end
        local.get 2
        local.get 1
        i32.store offset=12
        local.get 0
        i32.load offset=4
        local.tee 0
        i32.const 732
        i32.add
        i32.const 1
        local.get 2
        i32.const 12
        i32.add
        local.get 0
        i32.load offset=728
        call_indirect (type 4)
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=4
      local.tee 0
      i32.const 3892
      i32.add
      local.get 1
      local.get 0
      i32.load offset=3888
      call_indirect (type 2)
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2717
  ;; Public source: GrGLGpu::resolveRenderFBOs(GrGLRenderTarget*, SkIRect const&, GrGLRenderTarget::ResolveDirection, bool) | src/gpu/ganesh/gl/GrGLGpu.cpp | match: likely
  (func $fn_2717 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    i32.load offset=12
    local.tee 7
    if  ;; label = @1
      local.get 0
      local.get 7
      local.get 0
      i32.load
      i32.load offset=152
      call_indirect (type 2)
      local.get 0
      i32.const 0
      i32.store offset=12
    end
    local.get 1
    i32.const 36008
    local.get 3
    call $fn_2160
    local.get 1
    i32.const 36009
    local.get 3
    i32.const 1
    i32.xor
    call $fn_2160
    local.get 0
    i32.load offset=72
    local.tee 8
    i32.load offset=84
    local.set 7
    local.get 0
    i32.const 0
    i32.store offset=808
    block  ;; label = @1
      local.get 7
      i32.load offset=132
      i32.const 2
      i32.eq
      if  ;; label = @2
        local.get 5
        local.get 1
        local.get 1
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i64.load offset=140 align=4
        local.tee 12
        i64.store32 offset=24
        local.get 5
        i64.const 0
        i64.store offset=16
        local.get 5
        local.get 12
        i64.store offset=8
        local.get 5
        local.get 12
        i64.const 32
        i64.shr_u
        i64.store32 offset=28
        local.get 5
        i32.const 16
        i32.add
        local.tee 6
        local.get 6
        local.get 2
        call $fn_248
        i32.eqz
        if  ;; label = @3
          local.get 6
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=8
        end
        local.get 0
        local.get 5
        i32.const 8
        i32.add
        local.get 1
        local.get 1
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.load offset=144
        i32.const 0
        call $fn_3677
        block  ;; label = @3
          local.get 0
          i32.load offset=8
          i32.load offset=56
          i32.eqz
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 0
            i32.load offset=132
            i32.const -1
            i32.eq
            br_if 0 (;@4;)
            local.get 0
            i32.load8_u offset=144
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=148
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.tee 2
          i32.const 4072
          i32.add
          i32.const 36625
          i32.const 0
          i32.const 0
          local.get 2
          i32.load offset=4068
          call_indirect (type 6)
          local.get 0
          i32.const 0
          i32.store8 offset=144
          local.get 0
          i32.const 0
          i32.store offset=132
          block  ;; label = @4
            local.get 0
            i32.load offset=148
            i32.const 2
            i32.lt_s
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=152
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            local.get 2
            i32.load
            i32.const 1
            i32.sub
            local.tee 6
            i32.store
            local.get 6
            br_if 0 (;@4;)
            local.get 2
            call $free
          end
          local.get 0
          i32.const 0
          i32.store offset=148
        end
        local.get 0
        i32.load offset=72
        i32.load offset=4
        local.tee 2
        i32.const 2692
        i32.add
        local.get 2
        i32.load offset=2688
        call_indirect (type 0)
        br 1 (;@1;)
      end
      local.get 2
      i32.load offset=12
      local.set 6
      local.get 2
      i32.load offset=8
      local.set 9
      local.get 2
      i32.load offset=4
      local.set 10
      local.get 2
      i32.load
      local.set 11
      local.get 0
      i32.load offset=112
      if  ;; label = @2
        local.get 8
        i32.load offset=4
        local.tee 2
        i32.const 932
        i32.add
        i32.const 3089
        local.get 2
        i32.load offset=928
        call_indirect (type 2)
        local.get 0
        i32.const 0
        i32.store offset=112
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=8
        i32.load offset=56
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 0
          i32.load offset=132
          i32.const -1
          i32.eq
          br_if 0 (;@3;)
          local.get 0
          i32.load8_u offset=144
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=148
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 0
        i32.load offset=72
        i32.load offset=4
        local.tee 2
        i32.const 4072
        i32.add
        i32.const 36625
        i32.const 0
        i32.const 0
        local.get 2
        i32.load offset=4068
        call_indirect (type 6)
        local.get 0
        i32.const 0
        i32.store8 offset=144
        local.get 0
        i32.const 0
        i32.store offset=132
        block  ;; label = @3
          local.get 0
          i32.load offset=148
          i32.const 2
          i32.lt_s
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=152
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i32.load
          i32.const 1
          i32.sub
          local.tee 8
          i32.store
          local.get 8
          br_if 0 (;@3;)
          local.get 2
          call $free
        end
        local.get 0
        i32.const 0
        i32.store offset=148
      end
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 2
      i32.const 352
      i32.add
      local.get 11
      local.get 10
      local.get 9
      local.get 6
      local.get 11
      local.get 10
      local.get 9
      local.get 6
      i32.const 16384
      i32.const 9728
      local.get 2
      i32.load offset=348
      call_indirect (type 51)
    end
    block  ;; label = @1
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 7
      i32.load offset=136
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.const 36064
      i32.const 6144
      local.get 1
      i32.const 20
      i32.const 24
      local.get 3
      select
      i32.add
      i32.load
      select
      i32.store offset=8
      block (result i32)  ;; label = @2
        local.get 2
        i32.const 2
        i32.eq
        if  ;; label = @3
          i32.const 36008
          local.set 2
          i32.const 2028
          local.set 3
          i32.const 2032
          br 1 (;@2;)
        end
        i32.const 36160
        local.set 2
        local.get 1
        i32.const 36160
        local.get 3
        call $fn_2160
        i32.const 3168
        local.set 3
        i32.const 3172
      end
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 0
      i32.add
      local.get 2
      i32.const 1
      local.get 5
      i32.const 8
      i32.add
      local.get 0
      local.get 3
      i32.add
      i32.load
      call_indirect (type 6)
    end
    local.get 5
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 2718
  (func $fn_2718 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 f32 f32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.load8_u offset=20
    local.set 5
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=72
        local.tee 8
        i32.load offset=84
        i32.load8_u offset=172
        i32.const 4
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        local.get 3
        i32.const 0
        i32.store16 offset=24
        local.get 3
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=28 align=4
        local.get 3
        i32.const 1
        i32.store8 offset=44
        local.get 3
        i32.const 1
        i32.store8 offset=26
        local.get 0
        local.get 3
        i32.const 24
        i32.add
        local.get 2
        call $fn_2718
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=760
      local.set 9
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=2
        local.tee 6
        i32.eqz
        local.get 1
        i32.load8_u offset=1
        local.tee 7
        i32.const 1
        i32.eq
        i32.and
        local.get 1
        i32.load8_u
        local.tee 4
        i32.const 2
        i32.lt_u
        i32.and
        i32.eqz
        local.get 5
        i32.const 1
        i32.and
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 9
          i32.eqz
          br_if 1 (;@2;)
          local.get 8
          i32.load offset=4
          local.tee 2
          i32.const 932
          i32.add
          i32.const 3042
          local.get 2
          i32.load offset=928
          call_indirect (type 2)
          block  ;; label = @4
            local.get 0
            i32.load offset=72
            local.tee 2
            i32.const 44
            i32.const 20
            local.get 2
            i32.load offset=40
            i32.const 4
            i32.eq
            select
            i32.add
            i32.load
            br_if 0 (;@4;)
            local.get 0
            i32.load8_u offset=736
            local.tee 4
            i32.const 18
            i32.le_u
            i32.const 0
            i32.const 1
            local.get 4
            i32.shl
            i32.const 262151
            i32.and
            select
            br_if 0 (;@4;)
            local.get 2
            i32.load offset=4
            local.tee 2
            i32.const 312
            i32.add
            i32.const 32774
            local.get 2
            i32.load offset=308
            call_indirect (type 2)
            local.get 0
            i32.const 0
            i32.store8 offset=736
            local.get 0
            i32.load offset=72
            local.set 2
          end
          block  ;; label = @4
            local.get 2
            i32.load offset=84
            i32.load8_u offset=172
            i32.const 128
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            block  ;; label = @5
              local.get 0
              i32.load8_u offset=737
              local.tee 4
              i32.const 252
              i32.and
              i32.const 12
              i32.eq
              br_if 0 (;@5;)
              local.get 0
              i32.load8_u offset=738
              local.tee 6
              i32.const 16
              i32.eq
              br_if 0 (;@5;)
              local.get 4
              i32.const 16
              i32.eq
              br_if 0 (;@5;)
              local.get 6
              i32.const 252
              i32.and
              i32.const 12
              i32.ne
              br_if 1 (;@4;)
            end
            local.get 2
            i32.load offset=4
            local.tee 2
            i32.const 332
            i32.add
            i32.const 1
            i32.const 0
            local.get 2
            i32.load offset=328
            call_indirect (type 4)
            local.get 0
            i32.const 1
            i32.store16 offset=737 align=1
          end
          local.get 0
          i32.const 0
          i32.store offset=760
          br 1 (;@2;)
        end
        local.get 9
        i32.const 1
        i32.ne
        if  ;; label = @3
          local.get 8
          i32.load offset=4
          local.tee 5
          i32.const 1152
          i32.add
          i32.const 3042
          local.get 5
          i32.load offset=1148
          call_indirect (type 2)
          local.get 0
          i32.const 1
          i32.store offset=760
        end
        local.get 4
        local.get 0
        i32.load8_u offset=736
        i32.ne
        if  ;; label = @3
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.tee 5
          i32.const 312
          i32.add
          local.get 4
          i32.const 2
          i32.shl
          i32.const 878584
          i32.add
          i32.load
          local.get 5
          i32.load offset=308
          call_indirect (type 2)
          local.get 0
          local.get 4
          i32.store8 offset=736
        end
        local.get 4
        i32.const 18
        i32.le_u
        i32.const 0
        i32.const 1
        local.get 4
        i32.shl
        i32.const 262151
        i32.and
        select
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.load offset=804
          local.set 2
          local.get 1
          i32.load8_u offset=20
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.eqz
            br_if 3 (;@1;)
            local.get 0
            i32.load offset=72
            i32.load offset=4
            local.tee 1
            i32.const 532
            i32.add
            i32.const 0
            i32.const 0
            i32.const 0
            i32.const 0
            local.get 1
            i32.load offset=528
            call_indirect (type 9)
            local.get 0
            i32.const 0
            i32.store offset=804
            br 3 (;@1;)
          end
          local.get 2
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.tee 1
          i32.const 532
          i32.add
          i32.const 1
          i32.const 1
          i32.const 1
          i32.const 1
          local.get 1
          i32.load offset=528
          call_indirect (type 9)
          local.get 0
          i32.const 1
          i32.store offset=804
          br 2 (;@1;)
        end
        block  ;; label = @3
          local.get 7
          local.get 0
          i32.load8_u offset=737
          i32.eq
          if  ;; label = @4
            local.get 0
            i32.load8_u offset=738
            local.get 6
            i32.eq
            br_if 1 (;@3;)
          end
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.tee 4
          i32.const 332
          i32.add
          local.get 7
          i32.const 2
          i32.shl
          i32.const 878660
          i32.add
          i32.load
          local.get 6
          i32.const 2
          i32.shl
          i32.const 878660
          i32.add
          i32.load
          local.get 4
          i32.load offset=328
          call_indirect (type 4)
          local.get 0
          local.get 6
          i32.store8 offset=738
          local.get 0
          local.get 7
          i32.store8 offset=737
        end
        local.get 7
        i32.const 254
        i32.and
        i32.const 10
        i32.ne
        local.get 6
        i32.const 254
        i32.and
        i32.const 10
        i32.ne
        i32.and
        br_if 0 (;@2;)
        local.get 3
        local.get 1
        v128.load offset=4 align=4
        v128.store offset=8 align=8
        local.get 3
        i32.const 24
        i32.add
        local.get 2
        local.get 3
        i32.const 8
        i32.add
        call $fn_3872
        block  ;; label = @3
          local.get 0
          i32.load8_u offset=756
          i32.eqz
          if  ;; label = @4
            local.get 3
            f32.load offset=36
            local.set 11
            local.get 3
            f32.load offset=24
            local.set 10
            br 1 (;@3;)
          end
          local.get 3
          f32.load offset=24
          local.set 10
          local.get 3
          f32.load offset=36
          local.tee 11
          local.get 0
          f32.load offset=752
          f32.ne
          br_if 0 (;@3;)
          local.get 0
          f32.load offset=740
          local.get 10
          f32.ne
          br_if 0 (;@3;)
          local.get 0
          f32.load offset=744
          local.get 3
          f32.load offset=28
          f32.ne
          br_if 0 (;@3;)
          local.get 0
          f32.load offset=748
          local.get 3
          f32.load offset=32
          f32.eq
          br_if 1 (;@2;)
        end
        local.get 0
        i32.load offset=72
        i32.load offset=4
        local.tee 2
        i32.const 292
        i32.add
        local.get 10
        local.get 3
        f32.load offset=28
        local.get 3
        f32.load offset=32
        local.get 11
        local.get 2
        i32.load offset=288
        call_indirect (type 46)
        local.get 0
        local.get 3
        v128.load offset=24 align=4
        v128.store offset=740 align=4
        local.get 0
        i32.const 1
        i32.store8 offset=756
      end
      local.get 0
      i32.load offset=804
      local.set 2
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=20
        i32.eqz
        if  ;; label = @3
          local.get 2
          i32.eqz
          br_if 2 (;@1;)
          i32.const 0
          local.set 1
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.tee 2
          i32.const 532
          i32.add
          i32.const 0
          i32.const 0
          i32.const 0
          i32.const 0
          local.get 2
          i32.load offset=528
          call_indirect (type 9)
          br 1 (;@2;)
        end
        i32.const 1
        local.set 1
        local.get 2
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=72
        i32.load offset=4
        local.tee 2
        i32.const 532
        i32.add
        i32.const 1
        i32.const 1
        i32.const 1
        i32.const 1
        local.get 2
        i32.load offset=528
        call_indirect (type 9)
      end
      local.get 0
      local.get 1
      i32.store offset=804
    end
    local.get 3
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 2719
  ;; Public source: GrGLRenderTarget::onAbandon() | src/gpu/ganesh/gl/GrGLRenderTarget.cpp | match: exact
  ;; Initial table slot: 8859
  (func $fn_2719 (type 0) (param i32)
    local.get 0
    i32.const 0
    i32.store offset=28
    local.get 0
    i64.const 0
    i64.store offset=20 align=4
    local.get 0
    call $fn_1612)
  ;; Function 2720
  ;; Public source: GrGLRenderTarget::onRelease() | src/gpu/ganesh/gl/GrGLRenderTarget.cpp | match: exact
  ;; Initial table slot: 8860
  (func $fn_2720 (type 0) (param i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=39
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i32.load offset=112
      local.set 1
      local.get 0
      i32.load offset=24
      local.tee 2
      if (result i32)  ;; label = @2
        local.get 1
        local.get 2
        call $fn_933
        local.get 0
        i32.load offset=24
      else
        i32.const 0
      end
      local.set 2
      block  ;; label = @2
        local.get 0
        i32.load offset=20
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.get 3
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        local.get 3
        call $fn_933
      end
      local.get 0
      i32.load offset=28
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i32.load offset=112
      i32.load offset=72
      i32.load offset=4
      local.tee 1
      i32.const 812
      i32.add
      i32.const 1
      local.get 0
      i32.const 28
      i32.add
      local.get 1
      i32.load offset=808
      call_indirect (type 4)
    end
    local.get 0
    i32.const 0
    i32.store offset=28
    local.get 0
    i64.const 0
    i64.store offset=20 align=4
    local.get 0
    call $fn_1612)
  ;; Function 2721
  ;; Public source: GrGLFinishCallbacks::callAll(bool) | src/gpu/ganesh/gl/GrGLFinishCallbacks.cpp | match: exact
  (func $fn_2721 (type 2) (param i32 i32)
    (local i32 i32 i32 i64)
    local.get 0
    i32.load offset=12
    if  ;; label = @1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=8
          local.tee 2
          i32.load offset=48
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load
          local.get 3
          call $fn_2716
          local.get 2
          i32.load offset=52
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load
          local.get 3
          call $fn_6042
          local.set 5
          local.get 2
          i32.load offset=12
          local.get 2
          i32.load offset=20
          i32.or
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i64.const 0
          i64.store offset=40
          local.get 2
          local.get 5
          i64.store offset=32
        end
        local.get 0
        i32.load offset=8
        local.tee 2
        i32.load
        local.tee 3
        local.get 2
        i32.load offset=4
        local.tee 4
        i32.store offset=4
        local.get 4
        local.get 3
        i32.store
        local.get 0
        local.get 0
        i32.load offset=12
        i32.const 1
        i32.sub
        i32.store offset=12
        block  ;; label = @3
          local.get 2
          i32.load offset=20
          local.tee 3
          if  ;; label = @4
            local.get 2
            i32.load offset=24
            local.get 2
            i32.load8_u offset=28
            local.get 2
            i32.const 32
            i32.add
            local.get 3
            call_indirect (type 4)
            br 1 (;@3;)
          end
          local.get 2
          i32.load offset=12
          local.tee 3
          if  ;; label = @4
            local.get 2
            i32.load offset=24
            local.get 2
            i32.const 32
            i32.add
            local.get 3
            call_indirect (type 2)
            br 1 (;@3;)
          end
          local.get 2
          i32.load offset=16
          local.tee 3
          if  ;; label = @4
            local.get 2
            i32.load offset=24
            local.get 2
            i32.load8_u offset=28
            local.get 3
            call_indirect (type 2)
            br 1 (;@3;)
          end
          local.get 2
          i32.load offset=8
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=24
          local.get 3
          call_indirect (type 0)
        end
        local.get 2
        call $free
        local.get 0
        i32.load offset=12
        br_if 0 (;@2;)
      end
    end)
  ;; Function 2722
  ;; Public source: SkSL::GLSLCodeGenerator::writeAnyConstructor(SkSL::AnyConstructor const&, SkSL::OperatorPrecedence) | src/sksl/codegen/SkSLGLSLCodeGenerator.cpp | match: close
  (func $fn_2722 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 24
    i32.add
    local.tee 2
    local.get 0
    local.get 1
    i32.load offset=12
    call $fn_672
    local.get 3
    local.get 3
    i32.load offset=28
    local.get 3
    i32.load8_s offset=35
    local.tee 4
    local.get 4
    i32.const 0
    i32.lt_s
    local.tee 4
    select
    i32.store offset=20
    local.get 3
    local.get 3
    i32.load offset=24
    local.get 2
    local.get 4
    select
    i32.store offset=16
    local.get 3
    local.get 3
    i64.load offset=16 align=4
    i64.store offset=8
    local.get 0
    local.get 3
    i32.const 8
    i32.add
    call $fn_673
    local.get 3
    i32.load8_s offset=35
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 3
      i32.load offset=32
      drop
      local.get 3
      i32.load offset=24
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
    i32.const 111612
    i32.const 1
    local.get 2
    i32.load
    i32.load offset=12
    call_indirect (type 4)
    local.get 0
    i32.const 0
    i32.store8 offset=152
    block  ;; label = @1
      i32.const 1853644
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853644
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const 0
      i32.store offset=32
      local.get 3
      i64.const 0
      i64.store offset=24
      local.get 3
      i32.const 36
      i32.add
      i32.const 115773
      call $fn_862
      drop
      local.get 3
      i32.const 24
      i32.add
      local.tee 2
      call $fn_919
      local.get 2
      call $fn_918
      i32.const 1853644
      i32.const 257
      i32.store16 align=1
    end
    local.get 3
    i32.const 1
    i32.store8 offset=16
    local.get 3
    i32.const 24
    i32.add
    local.get 1
    local.get 1
    i32.load
    i32.load offset=36
    call_indirect (type 2)
    local.get 3
    i32.load offset=28
    local.tee 2
    if  ;; label = @1
      local.get 3
      i32.load offset=24
      local.tee 1
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      local.set 4
      local.get 3
      i32.load8_u offset=16
      local.set 2
      loop  ;; label = @2
        i32.const 1853624
        i32.const 1853636
        local.get 2
        i32.const 1
        i32.and
        local.tee 2
        select
        i32.load
        i32.const 1853631
        i32.const 1853643
        local.get 2
        select
        i32.load8_s
        local.tee 5
        local.get 5
        i32.const 0
        i32.lt_s
        local.tee 5
        select
        local.tee 6
        if  ;; label = @3
          i32.const 1853620
          i32.const 1853632
          local.get 2
          select
          local.tee 2
          i32.load
          local.get 2
          local.get 5
          select
          local.set 5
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
            local.set 2
            local.get 0
            i32.load offset=148
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            loop  ;; label = @5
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
              br_if 0 (;@5;)
            end
          end
          local.get 0
          i32.load offset=32
          local.tee 2
          local.get 5
          local.get 6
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
        i32.load
        i32.const 17
        call $fn_369
        i32.const 0
        local.set 2
        local.get 1
        i32.const 4
        i32.add
        local.tee 1
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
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
    i32.const 111313
    i32.const 1
    local.get 1
    i32.load
    i32.load offset=12
    call_indirect (type 4)
    local.get 0
    i32.const 0
    i32.store8 offset=152
    local.get 3
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 2723
  (func $fn_2723 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 6
    global.set 0
    local.get 0
    i32.load offset=72
    i32.load offset=4
    local.set 0
    local.get 6
    i32.const 0
    i32.store offset=44
    local.get 0
    i32.const 1712
    i32.add
    local.tee 8
    local.get 1
    i32.const 35714
    local.get 6
    i32.const 44
    i32.add
    local.get 0
    i32.load offset=1708
    call_indirect (type 6)
    local.get 6
    i32.load offset=44
    local.set 7
    block  ;; label = @1
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 7
      br_if 0 (;@1;)
      local.get 6
      i32.const 0
      i32.store offset=40
      local.get 6
      i64.const 0
      i64.store offset=32
      local.get 4
      if  ;; label = @2
        local.get 4
        i32.load
        local.tee 7
        i32.load
        local.set 9
        local.get 7
        i32.load8_s offset=11
        local.set 10
        local.get 6
        local.get 4
        i32.load offset=4
        local.tee 4
        i32.load
        local.get 4
        local.get 4
        i32.load8_s offset=11
        i32.const 0
        i32.lt_s
        select
        i32.store offset=20
        local.get 6
        local.get 9
        local.get 7
        local.get 10
        i32.const 0
        i32.lt_s
        select
        i32.store offset=16
        local.get 6
        i32.const 32
        i32.add
        i32.const 116772
        local.get 6
        i32.const 16
        i32.add
        call $fn_1770
      end
      local.get 5
      if  ;; label = @2
        local.get 5
        i32.load
        local.set 4
        local.get 5
        i32.load8_s offset=11
        local.set 7
        local.get 6
        local.get 5
        i32.load offset=24
        local.get 5
        i32.const 24
        i32.add
        local.get 5
        i32.load8_s offset=35
        i32.const 0
        i32.lt_s
        select
        i32.store offset=4
        local.get 6
        local.get 4
        local.get 5
        local.get 7
        i32.const 0
        i32.lt_s
        select
        i32.store
        local.get 6
        i32.const 32
        i32.add
        i32.const 116772
        local.get 6
        call $fn_1770
      end
      local.get 6
      i32.const 0
      i32.store offset=28
      local.get 8
      local.get 1
      i32.const 35716
      local.get 6
      i32.const 28
      i32.add
      local.get 0
      i32.load offset=1708
      call_indirect (type 6)
      block (result i32)  ;; label = @2
        local.get 6
        i32.load offset=28
        i32.const 1
        i32.add
        local.tee 4
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 5
          i32.const 57134
          br 1 (;@2;)
        end
        local.get 4
        i32.const 2
        call $fn_313
        local.set 5
        i32.const 57134
        local.get 6
        i32.load offset=28
        local.tee 4
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        drop
        local.get 6
        i32.const 0
        i32.store offset=24
        local.get 0
        i32.const 1692
        i32.add
        local.get 1
        local.get 4
        i32.const 1
        i32.add
        local.get 6
        i32.const 24
        i32.add
        local.get 5
        local.get 0
        i32.load offset=1688
        call_indirect (type 9)
        i32.const 57134
        local.get 5
        local.get 6
        i32.load offset=28
        i32.const 0
        i32.le_s
        select
      end
      local.set 0
      local.get 3
      local.get 6
      i32.load offset=32
      local.get 6
      i32.const 32
      i32.add
      local.get 6
      i32.load8_s offset=43
      i32.const 0
      i32.lt_s
      select
      local.get 0
      local.get 2
      local.get 3
      i32.load
      i32.load offset=12
      call_indirect (type 6)
      local.get 5
      if  ;; label = @2
        local.get 5
        call $free_if_nonzero_208
      end
      local.get 6
      i32.load8_s offset=43
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 6
        i32.load offset=40
        drop
        local.get 6
        i32.load offset=32
        call $free
      end
      local.get 6
      i32.load offset=44
      local.set 7
    end
    local.get 6
    i32.const 48
    i32.add
    global.set 0
    local.get 7
    i32.const 0
    i32.ne)
  ;; Function 2724
  ;; Public source: GrGLCaps::maxRenderTargetSampleCount(GrGLFormat) const | src/gpu/ganesh/gl/GrGLCaps.cpp | match: exact
  (func $fn_2724 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    local.get 1
    i32.const 6
    i32.shl
    i32.add
    local.tee 2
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
      i32.const 4
      local.get 2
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
      return
    end
    unreachable)
  ;; Function 2725
  ;; Initial table slot: 8717
  (func $fn_2725 (type 0) (param i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 1
    global.set 0
    block  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 2
      i32.load8_s offset=139
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 1
        local.get 2
        i32.load offset=136
        i32.store offset=24
        local.get 1
        local.get 2
        i64.load offset=128 align=4
        i64.store offset=16
        br 1 (;@1;)
      end
      local.get 1
      i32.const 16
      i32.add
      local.get 2
      i32.load offset=128
      local.get 2
      i32.load offset=132
      call $fn_612
    end
    local.get 1
    i32.load offset=20
    local.get 1
    i32.load8_s offset=27
    local.tee 2
    local.get 2
    i32.const 0
    i32.lt_s
    local.tee 2
    select
    local.set 3
    local.get 2
    if  ;; label = @1
      local.get 1
      i32.load offset=24
      drop
      local.get 1
      i32.load offset=16
      call $free
    end
    block  ;; label = @1
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 2
        i32.load8_s offset=139
        i32.const 0
        i32.ge_s
        if  ;; label = @3
          local.get 1
          local.get 2
          i32.load offset=136
          i32.store offset=8
          local.get 1
          local.get 2
          i64.load offset=128 align=4
          i64.store
          br 1 (;@2;)
        end
        local.get 1
        local.get 2
        i32.load offset=128
        local.get 2
        i32.load offset=132
        call $fn_612
      end
      local.get 1
      local.get 1
      i32.const 70213
      i32.const 6
      call $fn_260
      local.tee 2
      i32.load offset=8
      i32.store offset=24
      local.get 1
      local.get 2
      i64.load align=4
      i64.store offset=16
      local.get 2
      i64.const 0
      i64.store align=4
      local.get 2
      i32.const 0
      i32.store offset=8
      local.get 1
      i32.load8_s offset=11
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 1
        i32.load offset=8
        drop
        local.get 1
        i32.load
        call $free
      end
      local.get 0
      local.get 0
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i32.load offset=112
      i32.load offset=72
      local.tee 2
      i32.load offset=84
      i32.load8_u offset=168
      i32.const 16
      i32.and
      if  ;; label = @2
        local.get 2
        i32.load offset=4
        local.tee 2
        i32.const 4052
        i32.add
        i32.const 5890
        local.get 0
        i32.load offset=20
        i32.const -1
        local.get 1
        i32.load offset=16
        local.get 1
        i32.const 16
        i32.add
        local.get 1
        i32.load8_s offset=27
        i32.const 0
        i32.lt_s
        select
        local.get 2
        i32.load offset=4048
        call_indirect (type 9)
      end
      local.get 1
      i32.load8_s offset=27
      i32.const 0
      i32.ge_s
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=24
      drop
      local.get 1
      i32.load offset=16
      call $free
    end
    local.get 1
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 2726
  ;; Initial table slot: 8713
  (func $fn_2726 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=24
      local.tee 3
      i32.const 28
      i32.lt_u
      if  ;; label = @2
        local.get 1
        i32.load offset=4
        i32.const 1
        i32.sub
        local.tee 1
        i32.const 3
        i32.ge_u
        br_if 1 (;@1;)
        local.get 0
        local.get 3
        i32.const 2
        i32.shl
        i32.const 875260
        i32.add
        i32.load
        local.get 1
        i32.const 2
        i32.shl
        i32.const 875372
        i32.add
        i32.load
        call $fn_1154
        local.get 2
        i32.const 16
        i32.add
        global.set 0
        return
      end
      unreachable
    end
    local.get 2
    i32.const 55
    i32.store offset=4
    local.get 2
    i32.const 44570
    i32.store
    i32.const 121184
    local.get 2
    call $fn_231
    unreachable)
  ;; Function 2727
  ;; Public source: GrGLTexture::onAbandon() | src/gpu/ganesh/gl/GrGLTexture.cpp | match: exact
  ;; Initial table slot: 8715
  (func $fn_2727 (type 0) (param i32)
    local.get 0
    i32.const 0
    i32.store offset=20
    local.get 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    call $fn_941)
  ;; Function 2728
  ;; Public source: GrGLTexture::onRelease() | src/gpu/ganesh/gl/GrGLTexture.cpp | match: exact
  ;; Initial table slot: 8716
  (func $fn_2728 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.load offset=20
    if  ;; label = @1
      local.get 0
      i32.const 20
      i32.add
      local.set 1
      local.get 0
      i32.load8_u offset=28
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.load offset=112
        i32.load offset=72
        i32.load offset=4
        local.tee 2
        i32.const 872
        i32.add
        i32.const 1
        local.get 1
        local.get 2
        i32.load offset=868
        call_indirect (type 4)
      end
      local.get 1
      i32.const 0
      i32.store
    end
    local.get 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    call $fn_941)
  ;; Function 2729
  ;; Public source: GrThreadSafeCache::remove(skgpu::UniqueKey const&) | src/gpu/ganesh/GrThreadSafeCache.cpp | match: likely
  (func $fn_2729 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.const 1
    i32.atomic.rmw8.xchg_u
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      call $fn_435
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.const 4
      i32.add
      local.get 1
      i32.load
      local.tee 5
      i32.const 8
      i32.add
      local.set 9
      i32.const 1
      local.get 5
      i32.load
      local.tee 2
      local.get 2
      i32.const 1
      i32.le_u
      select
      local.tee 10
      local.get 4
      i32.const 1
      i32.sub
      i32.and
      local.set 3
      local.get 0
      i32.load offset=12
      local.set 11
      loop  ;; label = @2
        local.get 11
        local.get 3
        i32.const 3
        i32.shl
        i32.add
        local.tee 2
        i32.load
        local.tee 6
        i32.eqz
        br_if 1 (;@1;)
        block  ;; label = @3
          block  ;; label = @4
            local.get 6
            local.get 10
            i32.ne
            br_if 0 (;@4;)
            local.get 5
            i64.load align=1
            local.get 2
            i32.load offset=4
            local.tee 2
            i32.load offset=16
            local.tee 6
            i64.load align=1
            i64.ne
            br_if 0 (;@4;)
            local.get 9
            local.get 6
            i32.const 8
            i32.add
            local.get 5
            i32.load16_u offset=6
            i32.const 2
            i32.shl
            call $fn_219
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 3
          local.get 4
          i32.const 0
          local.get 3
          i32.const 0
          i32.le_s
          select
          i32.add
          i32.const 1
          i32.sub
          local.set 3
          local.get 7
          i32.const 1
          i32.add
          local.tee 7
          local.get 4
          i32.ne
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      local.get 1
      call $fn_2732
      local.get 2
      i32.load offset=12
      local.set 1
      block  ;; label = @2
        local.get 2
        i32.load offset=8
        local.tee 3
        if  ;; label = @3
          local.get 3
          local.get 1
          i32.store offset=12
          br 1 (;@2;)
        end
        local.get 0
        local.get 1
        i32.store offset=16
      end
      block  ;; label = @2
        local.get 1
        if  ;; label = @3
          local.get 1
          local.get 3
          i32.store offset=8
          br 1 (;@2;)
        end
        local.get 0
        local.get 3
        i32.store offset=20
      end
      local.get 2
      i64.const 0
      i64.store offset=8
      local.get 2
      call $fn_1828
      local.get 2
      local.get 0
      i32.load offset=5160
      i32.store offset=12
      local.get 0
      local.get 2
      i32.store offset=5160
    end
    local.get 0
    i32.const 0
    i32.atomic.store8)
  ;; Function 2730
  ;; Public source: GrThreadSafeCache::internalAdd(skgpu::UniqueKey const&, GrSurfaceProxyView const&) | src/gpu/ganesh/GrThreadSafeCache.cpp | match: likely
  (func $fn_2730 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=8
        local.tee 7
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 2
        i32.load
        local.tee 8
        i32.const 8
        i32.add
        local.set 10
        i32.const 1
        local.get 8
        i32.load
        local.tee 4
        local.get 4
        i32.const 1
        i32.le_u
        select
        local.tee 11
        local.get 7
        i32.const 1
        i32.sub
        i32.and
        local.set 5
        local.get 1
        i32.load offset=12
        local.set 12
        loop  ;; label = @3
          local.get 12
          local.get 5
          i32.const 3
          i32.shl
          i32.add
          local.tee 4
          i32.load
          local.tee 9
          i32.eqz
          br_if 1 (;@2;)
          block  ;; label = @4
            local.get 9
            local.get 11
            i32.ne
            br_if 0 (;@4;)
            local.get 8
            i64.load align=1
            local.get 4
            i32.load offset=4
            local.tee 4
            i32.load offset=16
            local.tee 9
            i64.load align=1
            i64.ne
            br_if 0 (;@4;)
            local.get 10
            local.get 9
            i32.const 8
            i32.add
            local.get 8
            i32.load16_u offset=6
            i32.const 2
            i32.shl
            call $fn_219
            i32.eqz
            br_if 3 (;@1;)
          end
          local.get 5
          local.get 7
          i32.const 0
          local.get 5
          i32.const 0
          i32.le_s
          select
          i32.add
          i32.const 1
          i32.sub
          local.set 5
          local.get 13
          i32.const 1
          i32.add
          local.tee 13
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
      end
      block  ;; label = @2
        local.get 1
        i32.load offset=5160
        local.tee 4
        if  ;; label = @3
          local.get 1
          local.get 4
          i32.load offset=12
          i32.store offset=5160
          local.get 4
          i32.const 0
          i32.store offset=12
          local.get 4
          i32.const 16
          i32.add
          local.get 2
          call $fn_655
          local.get 4
          i32.const 60
          i32.add
          local.get 3
          i32.eq
          br_if 1 (;@2;)
          local.get 3
          i32.load
          local.tee 5
          if  ;; label = @4
            local.get 5
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 4
          i32.load offset=60
          local.set 2
          local.get 4
          local.get 5
          i32.store offset=60
          local.get 2
          i32.eqz
          br_if 1 (;@2;)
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
        local.get 1
        i32.const 5144
        i32.add
        local.tee 5
        i32.const 85
        i32.const 8
        call $fn_261
        local.set 4
        local.get 1
        i32.load offset=5148
        local.set 7
        local.get 1
        local.get 4
        i32.const 80
        i32.add
        i32.store offset=5148
        local.get 5
        i32.const 8664
        local.get 4
        local.get 7
        i32.sub
        call $fn_262
        local.get 4
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=8
        local.get 4
        i32.const 0
        i32.store offset=52
        local.get 4
        i64.const 0
        i64.store offset=20 align=4
        local.get 4
        local.get 4
        i32.const 20
        i32.add
        i32.store offset=16
        local.get 4
        i32.const 16
        i32.add
        local.get 2
        call $fn_655
        local.get 3
        i32.load
        local.tee 2
        if  ;; label = @3
          local.get 2
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 4
        local.get 2
        i32.store offset=60
      end
      local.get 4
      local.get 3
      i32.load offset=4
      i32.store offset=64
      local.get 4
      local.get 3
      i32.load16_u offset=8
      i32.store16 offset=68
      local.get 4
      i32.const 1
      i32.store offset=72
      call $fn_1575
      local.set 14
      local.get 4
      i32.const 0
      i32.store offset=8
      local.get 4
      local.get 14
      i64.store
      local.get 4
      local.get 1
      i32.load offset=16
      local.tee 2
      i32.store offset=12
      local.get 2
      if  ;; label = @2
        local.get 2
        local.get 4
        i32.store offset=8
      end
      local.get 1
      local.get 4
      i32.store offset=16
      local.get 1
      i32.load offset=20
      i32.eqz
      if  ;; label = @2
        local.get 1
        local.get 4
        i32.store offset=20
      end
      local.get 1
      i32.const 4
      i32.add
      local.get 4
      call $fn_6099
    end
    local.get 4
    i32.load offset=60
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 6
    local.get 4
    i32.load16_u offset=68
    i32.store16 offset=12
    local.get 6
    local.get 4
    i32.load offset=64
    i32.store offset=8
    local.get 4
    i32.load offset=52
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 0
    local.get 1
    i32.store
    local.get 0
    local.get 6
    i32.load offset=8
    i32.store offset=4
    local.get 0
    local.get 6
    i32.load16_u offset=12
    i32.store16 offset=8
    local.get 0
    local.get 2
    i32.store offset=12
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2731
  (func $fn_2731 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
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
          local.tee 4
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 2
          i32.load
          local.tee 6
          i32.const 8
          i32.add
          local.set 9
          i32.const 1
          local.get 6
          i32.load
          local.tee 2
          local.get 2
          i32.const 1
          i32.le_u
          select
          local.tee 10
          local.get 4
          i32.const 1
          i32.sub
          i32.and
          local.set 2
          local.get 1
          i32.load offset=12
          local.set 11
          loop  ;; label = @4
            local.get 11
            local.get 2
            i32.const 3
            i32.shl
            i32.add
            local.tee 3
            i32.load
            local.tee 7
            i32.eqz
            br_if 1 (;@3;)
            block  ;; label = @5
              local.get 7
              local.get 10
              i32.ne
              br_if 0 (;@5;)
              local.get 6
              i64.load align=1
              local.get 3
              i32.load offset=4
              local.tee 3
              i32.load offset=16
              local.tee 7
              i64.load align=1
              i64.ne
              br_if 0 (;@5;)
              local.get 9
              local.get 7
              i32.const 8
              i32.add
              local.get 6
              i32.load16_u offset=6
              i32.const 2
              i32.shl
              call $fn_219
              i32.eqz
              br_if 3 (;@2;)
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
            local.get 8
            i32.const 1
            i32.add
            local.tee 8
            local.get 4
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 0
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=4
        local.get 0
        i32.const 12816
        i32.store16 offset=8
        br 1 (;@1;)
      end
      local.get 3
      call $fn_1575
      i64.store
      local.get 3
      i32.load offset=12
      local.set 2
      block  ;; label = @2
        local.get 3
        i32.load offset=8
        local.tee 4
        if  ;; label = @3
          local.get 4
          local.get 2
          i32.store offset=12
          br 1 (;@2;)
        end
        local.get 1
        local.get 2
        i32.store offset=16
      end
      block  ;; label = @2
        local.get 2
        if  ;; label = @3
          local.get 2
          local.get 4
          i32.store offset=8
          br 1 (;@2;)
        end
        local.get 1
        local.get 4
        i32.store offset=20
      end
      local.get 3
      i64.const 0
      i64.store offset=8
      local.get 3
      local.get 1
      i32.load offset=16
      local.tee 2
      i32.store offset=12
      local.get 2
      if  ;; label = @2
        local.get 2
        local.get 3
        i32.store offset=8
      end
      local.get 1
      local.get 3
      i32.store offset=16
      local.get 1
      i32.load offset=20
      i32.eqz
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.store offset=20
      end
      local.get 3
      i32.load offset=60
      local.tee 1
      if  ;; label = @2
        local.get 1
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 5
      local.get 3
      i32.load16_u offset=68
      i32.store16 offset=12
      local.get 5
      local.get 3
      i32.load offset=64
      i32.store offset=8
      local.get 3
      i32.load offset=52
      local.tee 2
      if  ;; label = @2
        local.get 2
        i32.const 1
        i32.atomic.rmw.add
        drop
      end
      local.get 0
      local.get 1
      i32.store
      local.get 0
      local.get 5
      i32.load offset=8
      i32.store offset=4
      local.get 0
      local.get 5
      i32.load16_u offset=12
      i32.store16 offset=8
      local.get 0
      local.get 2
      i32.store offset=12
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2732
  ;; Public source: skia_private::THashTable<GrThreadSafeCache::Entry*, skgpu::UniqueKey, SkTDynamicHash<GrThreadSafeCache::Entry, skgpu::UniqueKey, GrThreadSafeCache::Entry>::AdaptedTraits>::removeIfExists(skgpu::UniqueKey const&) | src/gpu/ganesh/GrThreadSafeCache.cpp | match: exact
  (func $fn_2732 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 2
    i32.const 0
    i32.le_s
    if  ;; label = @1
      return
    end
    local.get 1
    i32.load
    local.tee 3
    i32.const 8
    i32.add
    local.set 6
    i32.const 1
    local.get 3
    i32.load
    local.tee 1
    local.get 1
    i32.const 1
    i32.le_u
    select
    local.tee 9
    local.get 2
    i32.const 1
    i32.sub
    i32.and
    local.set 1
    local.get 0
    i32.load offset=8
    local.set 7
    loop  ;; label = @1
      local.get 7
      local.get 1
      i32.const 3
      i32.shl
      i32.add
      local.tee 5
      i32.load
      local.set 4
      local.get 4
      i32.eqz
      if  ;; label = @2
        return
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          local.get 9
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          i64.load align=1
          local.get 5
          i32.load offset=4
          i32.load offset=16
          local.tee 4
          i64.load align=1
          i64.ne
          br_if 0 (;@3;)
          local.get 6
          local.get 4
          i32.const 8
          i32.add
          local.get 3
          i32.load16_u offset=6
          i32.const 2
          i32.shl
          call $fn_219
          br_if 0 (;@3;)
          local.get 0
          local.get 0
          i32.load
          i32.const 1
          i32.sub
          i32.store
          local.get 7
          local.get 1
          local.get 2
          i32.const 0
          local.get 1
          i32.const 0
          i32.le_s
          select
          i32.add
          i32.const 1
          i32.sub
          local.tee 3
          i32.const 3
          i32.shl
          i32.add
          local.set 6
          loop  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 6
                i32.load
                local.tee 8
                if  ;; label = @7
                  local.get 1
                  local.set 4
                  local.get 2
                  i32.const 1
                  i32.sub
                  local.set 9
                  local.get 3
                  local.set 1
                  loop  ;; label = @8
                    local.get 4
                    local.get 8
                    local.get 9
                    i32.and
                    local.tee 3
                    i32.gt_s
                    local.get 1
                    local.get 3
                    i32.le_s
                    local.tee 10
                    i32.and
                    i32.eqz
                    if  ;; label = @9
                      local.get 1
                      local.get 4
                      i32.le_s
                      br_if 3 (;@6;)
                      local.get 3
                      local.get 4
                      i32.lt_s
                      local.get 10
                      i32.or
                      i32.eqz
                      br_if 3 (;@6;)
                    end
                    local.get 7
                    local.get 1
                    local.get 2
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
                    local.tee 6
                    i32.load
                    local.tee 8
                    br_if 0 (;@8;)
                  end
                end
                local.get 5
                i32.load
                if  ;; label = @7
                  local.get 5
                  i32.const 0
                  i32.store
                end
                local.get 2
                i32.const 5
                i32.ge_s
                br_if 1 (;@5;)
                return
              end
              local.get 1
              local.get 4
              i32.ne
              if  ;; label = @6
                block  ;; label = @7
                  local.get 5
                  i32.load
                  if  ;; label = @8
                    local.get 5
                    local.get 6
                    i32.load offset=4
                    i32.store offset=4
                    local.get 0
                    i32.load offset=8
                    local.set 7
                    br 1 (;@7;)
                  end
                  local.get 5
                  local.get 6
                  i32.load offset=4
                  i32.store offset=4
                end
                local.get 5
                local.get 8
                i32.store
                local.get 0
                i32.load offset=4
                local.set 2
              end
              local.get 7
              local.get 1
              i32.const 3
              i32.shl
              i32.add
              local.set 5
              local.get 7
              local.get 1
              local.get 2
              i32.const 0
              local.get 1
              i32.const 0
              i32.le_s
              select
              i32.add
              i32.const 1
              i32.sub
              local.tee 3
              i32.const 3
              i32.shl
              i32.add
              local.set 6
              br 1 (;@4;)
            end
          end
          local.get 0
          i32.load
          i32.const 2
          i32.shl
          local.get 2
          i32.gt_s
          br_if 1 (;@2;)
          local.get 0
          local.get 2
          i32.const 1
          i32.shr_u
          call $fn_6094
          return
        end
        local.get 1
        local.get 2
        i32.const 0
        local.get 1
        i32.const 0
        i32.le_s
        select
        i32.add
        i32.const 1
        i32.sub
        local.set 1
        local.get 8
        i32.const 1
        i32.add
        local.tee 8
        local.get 2
        i32.ne
        br_if 1 (;@1;)
      end
    end)
  ;; Function 2733
  ;; Public source: GrGpuResource::isPurgeable() const | src/gpu/ganesh/GrGpuResource.cpp | match: likely
  (func $fn_2733 (type 1) (param i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.atomic.load offset=4
      br_if 0 (;@1;)
      local.get 0
      i32.atomic.load offset=8
      br_if 0 (;@1;)
      i32.const 1
      local.set 1
      local.get 0
      i32.load8_u offset=120
      i32.const 2
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=68
      i32.load16_u offset=4
      i32.eqz
      local.set 1
    end
    local.get 1)
  ;; Function 2734
  ;; Public source: GrResourceCache::refAndMakeResourceMRU(GrGpuResource*) | src/gpu/ganesh/GrResourceCache.cpp | match: close
  (func $fn_2734 (type 2) (param i32 i32)
    (local i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        call $fn_2733
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=116
        local.tee 2
        i32.const -1
        i32.eq
        if  ;; label = @3
          local.get 1
          local.get 1
          local.get 1
          i32.load
          i32.load offset=36
          call_indirect (type 1)
          local.tee 2
          i32.store offset=116
        end
        local.get 0
        local.get 0
        i32.load offset=88
        local.get 2
        i32.sub
        i32.store offset=88
        block  ;; label = @3
          local.get 1
          i32.load offset=12
          local.tee 2
          local.get 0
          i32.load offset=24
          local.tee 3
          i32.const 1
          i32.sub
          local.tee 4
          i32.eq
          if  ;; label = @4
            local.get 0
            local.get 2
            i32.store offset=24
            br 1 (;@3;)
          end
          local.get 3
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 2
          local.get 3
          i32.ge_u
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=16
          local.tee 3
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          local.get 3
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 3
          i32.store
          local.get 0
          local.get 4
          i32.store offset=24
          local.get 2
          local.get 4
          i32.ge_u
          br_if 2 (;@1;)
          local.get 3
          local.get 2
          i32.store offset=12
          local.get 0
          i32.const 12
          i32.add
          local.tee 4
          local.get 2
          call $fn_2736
          br_if 0 (;@3;)
          local.get 4
          local.get 2
          call $fn_3706
        end
        local.get 0
        i32.load offset=40
        local.set 2
        local.get 0
        i32.const 28
        i32.add
        call $fn_238
        local.get 0
        i32.load offset=32
        local.get 0
        i32.load offset=40
        i32.const 2
        i32.shl
        i32.add
        i32.const 4
        i32.sub
        local.get 1
        i32.store
        local.get 1
        local.get 2
        i32.store offset=12
        local.get 1
        i32.load8_u offset=121
        br_if 0 (;@2;)
        local.get 1
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 1)
        drop
        local.get 1
        i32.load offset=116
        i32.const -1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        local.get 1
        local.get 1
        i32.load
        i32.load offset=36
        call_indirect (type 1)
        i32.store offset=116
      end
      local.get 1
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
      local.get 1
      local.get 0
      call $fn_3707
      i32.store offset=16
      return
    end
    unreachable)
  ;; Function 2735
  ;; Public source: SkTDStorage::erase(int, int) | src/core/SkTDArray.cpp | match: exact
  ;; Direct call path from pencil_path_contains
  (func $via_path_contains_2735 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 2
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 2
        i32.const 1
        i32.sub
        local.tee 3
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 2
          local.get 1
          i32.const 1
          i32.add
          local.tee 4
          i32.eq
          br_if 0 (;@3;)
          local.get 0
          i32.load
          local.tee 5
          local.get 2
          local.get 4
          i32.sub
          i32.mul
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=4
          local.tee 7
          local.get 1
          local.get 5
          i32.mul
          i32.add
          local.get 7
          local.get 4
          local.get 5
          i32.mul
          i32.add
          local.get 2
          memory.copy
        end
        local.get 0
        i32.load offset=8
        local.get 3
        i32.lt_s
        if  ;; label = @3
          i32.const 2147483647
          local.set 1
          local.get 3
          i32.const 2147483642
          i32.le_u
          if  ;; label = @4
            i32.const 2147483647
            local.get 3
            i32.const 4
            i32.add
            i32.const 2
            i32.shr_u
            i32.const 4
            i32.add
            local.tee 1
            local.get 3
            i32.add
            local.get 3
            i32.const 2147483647
            i32.xor
            local.get 1
            i32.le_u
            select
            local.set 1
          end
          local.get 0
          local.get 1
          i32.const 15
          i32.add
          i32.const -16
          i32.and
          local.get 1
          local.get 0
          i32.load
          local.tee 1
          i32.const 1
          i32.eq
          select
          local.tee 2
          i32.store offset=8
          local.get 1
          i64.extend_i32_u
          local.get 2
          i64.extend_i32_u
          i64.mul
          i64.const 32
          i64.shr_u
          i64.const 0
          i64.ne
          if  ;; label = @4
            call $fn_2176
          end
          local.get 0
          local.get 0
          i32.load offset=4
          local.get 1
          local.get 2
          i32.mul
          call $fn_588
          i32.store offset=4
        end
        local.get 0
        local.get 3
        i32.store offset=12
        local.get 6
        i32.const 16
        i32.add
        global.set 0
        return
      end
      call $fn_3695
      unreachable
    end
    call $fn_6068
    unreachable)
  ;; Function 2736
  ;; Public source: SkTDPQueue<GrGpuResource*, &GrResourceCache::CompareTimestamp(GrGpuResource* const&, GrGpuResource* const&), &GrResourceCache::AccessResourceIndex(GrGpuResource* const&)>::percolateUpIfNecessary(int) | src/gpu/ganesh/GrResourceCache.cpp | match: exact
  (func $fn_2736 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 1
        local.get 0
        i32.load offset=12
        local.tee 3
        i32.ge_s
        br_if 1 (;@1;)
        local.get 1
        i32.const 1
        i32.sub
        i32.const 1
        i32.shr_s
        local.tee 2
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 2
        local.get 3
        i32.ge_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=4
        local.tee 7
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.tee 6
        i32.load
        local.tee 4
        i32.load offset=16
        local.get 7
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        local.tee 5
        i32.load
        local.tee 3
        i32.load offset=16
        i32.ge_u
        if  ;; label = @3
          local.get 4
          local.get 1
          i32.store offset=12
          i32.const 0
          return
        end
        local.get 6
        local.get 3
        i32.store
        local.get 5
        local.get 4
        i32.store
        local.get 6
        i32.load
        local.get 1
        i32.store offset=12
        local.get 1
        i32.const 2
        i32.le_u
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 2
          local.get 0
          i32.load offset=12
          local.tee 5
          i32.ge_s
          br_if 2 (;@1;)
          local.get 2
          i32.const 1
          i32.sub
          local.tee 8
          i32.const 1
          i32.shr_s
          local.tee 3
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 3
          local.get 5
          i32.ge_s
          br_if 2 (;@1;)
          local.get 4
          i32.load offset=16
          local.get 7
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          local.tee 9
          i32.load
          local.tee 6
          i32.load offset=16
          i32.ge_u
          if  ;; label = @4
            local.get 4
            local.get 2
            i32.store offset=12
            i32.const 1
            return
          end
          local.get 7
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          local.tee 5
          local.get 6
          i32.store
          local.get 9
          local.get 4
          i32.store
          local.get 5
          i32.load
          local.get 2
          i32.store offset=12
          local.get 3
          local.set 2
          local.get 8
          i32.const 2
          i32.ge_u
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load offset=12
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      i32.load
      i32.const 0
      i32.store offset=12
      local.get 1
      i32.const 0
      i32.ne
      return
    end
    unreachable)
  ;; Function 2737
  (func $fn_2737 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 2
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.load offset=4
      local.get 1
      call $fn_6118
      local.set 2
    end
    local.get 0
    i32.load
    local.tee 5
    local.get 5
    i32.load
    i32.load offset=12
    call_indirect (type 1)
    local.tee 5
    if  ;; label = @1
      local.get 4
      i32.const 12
      i32.add
      local.get 5
      i32.load offset=68
      local.get 1
      call $fn_883
      local.get 4
      i32.load offset=12
      local.set 3
    end
    local.get 2
    if  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 0
      i32.const 1
      i32.atomic.rmw8.xchg_u offset=8
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        i32.const 8
        i32.add
        call $fn_435
      end
      local.get 0
      i32.const 12
      i32.add
      local.get 1
      call $fn_6117
      local.get 0
      i32.const 0
      i32.atomic.store8 offset=8
      local.get 2
      i32.load offset=16
      local.tee 1
      local.get 2
      i32.const 20
      i32.add
      local.tee 0
      i32.ne
      if  ;; label = @2
        local.get 1
        call $free_if_nonzero_208
      end
      local.get 2
      i64.const 0
      i64.store offset=20 align=4
      local.get 2
      local.get 0
      i32.store offset=16
      local.get 2
      i32.load offset=60
      local.set 0
      local.get 2
      i32.const 0
      i32.store offset=60
      block  ;; label = @2
        local.get 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
    end
    block  ;; label = @1
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=112
      local.tee 0
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        i32.load offset=64
        local.set 1
        local.get 3
        i32.load offset=68
        local.tee 2
        i32.load16_u offset=4
        if  ;; label = @3
          local.get 1
          i32.const 60
          i32.add
          local.get 3
          i32.const 68
          i32.add
          call $fn_2166
          local.get 3
          i32.load offset=68
          local.set 2
        end
        local.get 3
        i32.const 72
        i32.add
        local.tee 0
        local.get 2
        i32.ne
        if  ;; label = @3
          local.get 2
          call $free_if_nonzero_208
        end
        local.get 3
        i64.const 0
        i64.store offset=72 align=4
        local.get 3
        local.get 0
        i32.store offset=68
        block  ;; label = @3
          local.get 3
          i32.load offset=32
          i32.load16_u offset=4
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.load8_u offset=120
          br_if 0 (;@3;)
          local.get 3
          i32.atomic.load offset=4
          br_if 0 (;@3;)
          local.get 1
          i32.const 44
          i32.add
          local.get 3
          i32.const 32
          i32.add
          local.get 3
          call $fn_2164
        end
      end
      local.get 3
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      call $fn_241
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2738
  (func $fn_2738 (type 51) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 v128)
    global.get 0
    i32.const 272
    i32.sub
    local.tee 11
    global.set 0
    local.get 11
    block (result i32)  ;; label = @1
      local.get 9
      if  ;; label = @2
        local.get 5
        i32.load
        local.set 13
        local.get 2
        i32.load
        i64.load offset=120
        local.tee 20
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.tee 9
        local.set 17
        local.get 20
        i32.wrap_i64
        local.tee 12
        local.set 18
        local.get 5
        i32.load offset=4
        br 1 (;@1;)
      end
      local.get 5
      i32.load offset=12
      local.get 5
      i32.load offset=4
      i32.sub
      local.set 17
      local.get 5
      i32.load offset=8
      local.get 5
      i32.load
      i32.sub
      local.set 18
      local.get 2
      i32.load
      i64.load offset=120
      local.tee 20
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      local.set 9
      local.get 20
      i32.wrap_i64
      local.set 12
      i32.const 0
    end
    i32.store offset=268
    local.get 11
    local.get 13
    i32.store offset=264
    local.get 11
    local.get 9
    i32.store offset=172
    local.get 11
    local.get 12
    i32.store offset=168
    local.get 11
    i64.const 0
    i64.store offset=160 align=4
    block  ;; label = @1
      local.get 5
      local.get 5
      local.get 11
      i32.const 160
      i32.add
      call $fn_248
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 11
      i32.const 160
      i32.add
      local.get 2
      i32.load
      i32.const 16
      i32.add
      call $fn_3933
      block  ;; label = @2
        local.get 2
        i32.load
        local.tee 9
        i32.load offset=108
        i32.const 3
        i32.ne
        if  ;; label = @3
          local.get 11
          i32.const 0
          i32.store offset=132
          local.get 11
          local.get 17
          i32.store offset=128
          local.get 11
          local.get 18
          i32.store offset=124
          local.get 11
          i32.const 136
          i32.add
          i32.const 0
          i32.const 0
          local.get 11
          i32.const 132
          i32.add
          local.get 11
          i32.const 124
          i32.add
          call $fn_938
          local.set 13
          block  ;; label = @4
            local.get 11
            i32.load offset=132
            local.tee 9
            i32.eqz
            br_if 0 (;@4;)
            local.get 9
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 9
            call $free
          end
          local.get 11
          local.get 1
          i32.store offset=124
          local.get 11
          local.get 8
          i64.load align=4
          local.tee 20
          i64.store offset=112
          local.get 2
          i32.load
          i32.load8_u offset=171
          local.set 16
          local.get 11
          local.get 20
          i64.store offset=48
          local.get 11
          i32.const 160
          i32.add
          local.set 12
          global.get 0
          i32.const -64
          i32.add
          local.tee 9
          global.set 0
          block  ;; label = @4
            local.get 11
            i32.const 124
            i32.add
            local.tee 15
            i32.load
            local.tee 19
            local.get 19
            i32.load
            i32.load offset=32
            call_indirect (type 1)
            br_if 0 (;@4;)
            local.get 15
            i32.load
            i32.load offset=32
            local.set 19
            local.get 9
            local.get 13
            i64.load offset=16 align=4
            local.tee 20
            i64.store offset=48
            local.get 9
            local.get 11
            i64.load offset=48 align=4
            local.tee 21
            i64.store offset=40
            local.get 9
            local.get 20
            i64.store offset=16
            local.get 9
            local.get 21
            i64.store offset=8
            local.get 9
            i32.const 60
            i32.add
            local.get 19
            local.get 12
            local.get 9
            i32.const 16
            i32.add
            i32.const 0
            i32.const 1
            local.get 4
            local.get 6
            local.get 7
            local.get 16
            local.get 9
            i32.const 8
            i32.add
            i32.const 1
            call $fn_1261
            local.get 9
            i32.load offset=60
            i32.eqz
            br_if 0 (;@4;)
            i32.const 12816
            local.set 14
            block  ;; label = @5
              local.get 13
              i32.load offset=8
              i32.eqz
              br_if 0 (;@5;)
              local.get 15
              i32.load
              i32.load offset=8
              i32.load offset=120
              drop
              local.get 12
              i32.load8_u offset=96
              i32.const 1
              i32.eq
              if (result i32)  ;; label = @6
                local.get 12
                local.get 12
                i32.load
                i32.load offset=8
                call_indirect (type 1)
              else
                i32.const 0
              end
              br_if 0 (;@5;)
              local.get 15
              i32.load
              i32.load offset=8
              i32.load offset=120
              local.set 14
              local.get 13
              i32.load offset=8
              local.set 16
              local.get 12
              i32.load8_u offset=96
              i32.const 1
              i32.eq
              if (result i32)  ;; label = @6
                local.get 12
                local.get 12
                i32.load
                i32.load offset=8
                call_indirect (type 1)
              else
                i32.const 0
              end
              if (result i32)  ;; label = @6
                i32.const 12816
              else
                local.get 14
                local.get 12
                local.get 16
                local.get 14
                i32.load
                i32.load offset=120
                call_indirect (type 5)
              end
              local.set 14
            end
            local.get 9
            i32.load offset=60
            local.set 12
            i32.const 0
            local.set 16
            local.get 9
            i32.const 0
            i32.store offset=60
            local.get 12
            if  ;; label = @5
              local.get 12
              local.get 12
              i32.load
              i32.const 12
              i32.sub
              i32.load
              i32.add
              local.set 16
            end
            local.get 9
            local.get 14
            i32.store16 offset=36
            local.get 9
            local.get 3
            i32.store offset=32
            local.get 9
            local.get 16
            i32.store offset=28
            local.get 15
            local.get 9
            i32.const 28
            i32.add
            local.get 13
            call $fn_1590
            local.set 14
            block  ;; label = @5
              local.get 9
              i32.load offset=28
              local.tee 12
              i32.eqz
              br_if 0 (;@5;)
              local.get 12
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 12
              local.get 12
              i32.load
              i32.load offset=4
              call_indirect (type 0)
            end
            local.get 9
            i32.load offset=60
            local.tee 12
            i32.eqz
            br_if 0 (;@4;)
            local.get 12
            local.get 12
            i32.load
            i32.const 12
            i32.sub
            i32.load
            i32.add
            local.tee 12
            i32.const 4
            i32.add
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 12
            local.get 12
            i32.load
            i32.load offset=4
            call_indirect (type 0)
          end
          local.get 9
          i32.const -64
          i32.sub
          global.set 0
          local.get 14
          local.tee 12
          if  ;; label = @4
            local.get 2
            i32.load
            local.tee 9
            if  ;; label = @5
              local.get 9
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
            end
            local.get 11
            local.get 9
            i32.store offset=108
            local.get 11
            local.get 11
            i64.load offset=264
            local.tee 20
            i64.store offset=96
            local.get 5
            v128.load align=4
            local.set 22
            local.get 11
            local.get 20
            i64.store offset=24
            local.get 11
            local.get 22
            v128.store offset=32 align=8
            local.get 11
            i32.const 124
            i32.add
            local.get 12
            local.get 11
            i32.const 108
            i32.add
            local.get 11
            i32.const 32
            i32.add
            local.get 11
            i32.const 24
            i32.add
            call $fn_6149
            local.get 11
            i32.load offset=124
            local.set 9
            local.get 11
            i32.const 0
            i32.store offset=124
            block  ;; label = @5
              local.get 11
              i32.load offset=108
              local.tee 15
              i32.eqz
              br_if 0 (;@5;)
              local.get 15
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 15
              local.get 15
              i32.load
              i32.load offset=4
              call_indirect (type 0)
            end
            local.get 9
            if  ;; label = @5
              block  ;; label = @6
                local.get 10
                i32.eqz
                br_if 0 (;@6;)
                local.get 10
                i32.load
                local.set 1
                local.get 10
                local.get 9
                i32.store
                i32.const 0
                local.set 9
                local.get 1
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 1
                local.get 1
                i32.load
                i32.load offset=8
                call_indirect (type 0)
              end
              local.get 12
              i32.load offset=8
              local.tee 1
              if  ;; label = @6
                local.get 1
                i32.const 1
                i32.atomic.rmw.add offset=4
                drop
              end
              local.get 0
              local.get 1
              i32.store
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
              local.get 12
              local.get 12
              i32.load
              i32.load offset=4
              call_indirect (type 0)
              local.get 13
              call $fn_251
              br 3 (;@2;)
            end
            local.get 12
            local.get 12
            i32.load
            i32.load offset=4
            call_indirect (type 0)
          end
          local.get 13
          call $fn_251
          local.get 2
          i32.load
          local.set 9
        end
        block  ;; label = @3
          local.get 9
          local.get 9
          i32.load
          i32.load offset=12
          call_indirect (type 1)
          i32.eqz
          br_if 0 (;@3;)
          local.get 11
          i32.const 0
          i32.store offset=92
          local.get 11
          local.get 1
          i32.store offset=136
          local.get 11
          local.get 17
          i32.store offset=88
          local.get 11
          local.get 18
          i32.store offset=84
          local.get 2
          i32.load
          i32.load8_u offset=171
          local.set 9
          local.get 11
          local.get 8
          i64.load align=4
          local.tee 20
          i64.store offset=72
          local.get 11
          local.get 11
          i64.load offset=84 align=4
          i64.store offset=16
          local.get 11
          local.get 20
          i64.store offset=8
          global.get 0
          i32.const 144
          i32.sub
          local.tee 1
          global.set 0
          local.get 11
          i32.load offset=136
          i32.load offset=32
          local.set 13
          local.get 1
          local.get 11
          i32.const 16
          i32.add
          local.tee 12
          i64.load align=4
          local.tee 20
          i64.store offset=80
          local.get 1
          local.get 11
          i64.load offset=8 align=4
          local.tee 21
          i64.store offset=72
          local.get 1
          local.get 20
          i64.store offset=32
          local.get 1
          local.get 21
          i64.store offset=24
          i32.const 0
          local.set 8
          local.get 1
          i32.const 92
          i32.add
          local.get 13
          local.get 11
          i32.const 160
          i32.add
          local.get 1
          i32.const 32
          i32.add
          i32.const 1
          i32.const 1
          local.get 4
          local.get 6
          local.get 7
          local.get 9
          local.get 1
          i32.const 24
          i32.add
          i32.const 1
          call $fn_1261
          block  ;; label = @4
            local.get 1
            i32.load offset=92
            i32.eqz
            br_if 0 (;@4;)
            local.get 11
            i32.load offset=92
            local.set 4
            i32.const 0
            local.set 7
            local.get 11
            i32.const 0
            i32.store offset=92
            local.get 1
            local.get 4
            i32.store offset=44
            local.get 1
            i32.const 48
            i32.add
            i32.const 0
            i32.const 0
            local.get 1
            i32.const 44
            i32.add
            local.get 12
            call $fn_938
            local.set 9
            block  ;; label = @5
              local.get 1
              i32.load offset=44
              local.tee 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              i32.const -1
              i32.atomic.rmw.add
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 4
              call $free
            end
            block (result i32)  ;; label = @5
              i32.const 0
              local.get 1
              i32.load offset=92
              local.tee 4
              i32.eqz
              br_if 0 (;@5;)
              drop
              local.get 4
              local.get 4
              i32.load
              i32.const 12
              i32.sub
              i32.load
              i32.add
              i32.const 4
              i32.add
              i32.const 1
              i32.atomic.rmw.add
              drop
              local.get 4
              i32.load
              i32.const 12
              i32.sub
              i32.load
              local.set 7
              local.get 1
              i32.load offset=92
              local.set 6
              local.get 1
              i32.const 0
              i32.store offset=92
              local.get 4
              local.get 7
              i32.add
              local.set 7
              i32.const 0
              local.get 6
              i32.eqz
              br_if 0 (;@5;)
              drop
              local.get 6
              local.get 6
              i32.load
              i32.const 12
              i32.sub
              i32.load
              i32.add
            end
            local.set 4
            local.get 11
            i32.load offset=136
            local.set 6
            i32.const 52
            call $allocate_or_abort_207
            local.get 1
            i32.const 12816
            i32.store16 offset=140
            local.get 1
            local.get 3
            i32.store offset=136
            local.get 1
            local.get 7
            i32.store offset=132
            local.get 1
            i32.const 12816
            i32.store16 offset=128
            local.get 1
            local.get 3
            i32.store offset=124
            local.get 1
            local.get 4
            i32.store offset=120
            local.get 6
            local.get 1
            i32.const 132
            i32.add
            local.get 1
            i32.const 120
            i32.add
            local.get 9
            call $fn_2781
            local.set 8
            block  ;; label = @5
              local.get 1
              i32.load offset=120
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
              local.get 4
              i32.load
              i32.load offset=4
              call_indirect (type 0)
            end
            block  ;; label = @5
              local.get 1
              i32.load offset=132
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
              local.get 4
              i32.load
              i32.load offset=4
              call_indirect (type 0)
            end
            local.get 8
            call $fn_3788
            local.get 9
            call $fn_251
            local.get 1
            i32.load offset=92
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            local.get 4
            i32.load
            i32.const 12
            i32.sub
            i32.load
            i32.add
            local.tee 4
            i32.const 4
            i32.add
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 4
            local.get 4
            i32.load
            i32.load offset=4
            call_indirect (type 0)
          end
          local.get 1
          i32.const 144
          i32.add
          global.set 0
          local.get 8
          local.set 1
          block  ;; label = @4
            local.get 11
            i32.load offset=92
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 4
            call $free
          end
          local.get 2
          i32.load
          local.set 13
          local.get 2
          i32.const 0
          i32.store
          block  ;; label = @4
            local.get 1
            if  ;; label = @5
              local.get 11
              i32.const 12816
              i32.store16 offset=68
              local.get 11
              local.get 3
              i32.store offset=64
              local.get 11
              local.get 13
              i32.store offset=60
              local.get 1
              local.get 11
              i32.const 60
              i32.add
              local.get 5
              local.get 11
              i32.const 264
              i32.add
              call $fn_6379
              local.set 3
              block  ;; label = @6
                block  ;; label = @7
                  local.get 11
                  i32.load offset=60
                  local.tee 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 2
                  local.get 2
                  i32.load
                  i32.load offset=4
                  call_indirect (type 0)
                  local.get 3
                  br_if 1 (;@6;)
                  local.get 1
                  local.set 13
                  br 3 (;@4;)
                end
                local.get 3
                br_if 0 (;@6;)
                local.get 1
                local.set 13
                br 2 (;@4;)
              end
              block  ;; label = @6
                local.get 10
                i32.eqz
                br_if 0 (;@6;)
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 1
                    i32.load offset=48
                    local.tee 2
                    if  ;; label = @9
                      local.get 2
                      i32.load8_u offset=52
                      i32.const 1
                      i32.and
                      i32.eqz
                      br_if 1 (;@8;)
                    end
                    local.get 1
                    call $fn_1160
                    drop
                    local.get 1
                    i32.load offset=48
                    local.tee 2
                    br_if 0 (;@8;)
                    local.get 11
                    i32.const 0
                    i32.store offset=136
                    br 1 (;@7;)
                  end
                  local.get 2
                  i32.const 1
                  i32.atomic.rmw.add offset=4
                  drop
                  local.get 11
                  local.get 2
                  i32.store offset=136
                end
                local.get 11
                i32.load offset=136
                local.set 3
                local.get 11
                i32.const 0
                i32.store offset=136
                local.get 10
                i32.load
                local.set 2
                local.get 10
                local.get 3
                i32.store
                local.get 2
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 2
                  local.get 2
                  i32.load
                  i32.load offset=8
                  call_indirect (type 0)
                end
                local.get 11
                i32.load offset=136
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
              i32.load offset=8
              local.tee 2
              if  ;; label = @6
                local.get 2
                i32.const 1
                i32.atomic.rmw.add offset=4
                drop
              end
              local.get 0
              local.get 2
              i32.store
              local.get 1
              local.get 1
              i32.load
              i32.load offset=4
              call_indirect (type 0)
              br 3 (;@2;)
            end
            local.get 13
            i32.eqz
            br_if 1 (;@3;)
            local.get 13
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 1 (;@3;)
          end
          local.get 13
          local.get 13
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 0
        i32.const 0
        i32.store
      end
      local.get 11
      i32.const 160
      i32.add
      local.tee 0
      i32.load8_u offset=80
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.load
        call_indirect (type 1)
        drop
      end
      local.get 0
      i32.const 0
      i32.store8 offset=80
    end
    local.get 11
    i32.const 272
    i32.add
    global.set 0)
  ;; Function 2739
  ;; Public source: GrSurfaceProxy::LazyCallbackResult::LazyCallbackResult(sk_sp<GrTexture>) | src/gpu/ganesh/GrSurfaceProxy.cpp | match: likely
  (func $fn_2739 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 1
    i32.load
    local.set 2
    local.get 1
    i32.const 0
    i32.store
    local.get 2
    if  ;; label = @1
      local.get 2
      local.get 2
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.set 3
    end
    local.get 0
    i32.const 1
    i32.store8 offset=8
    local.get 0
    i32.const 1
    i32.store offset=4
    local.get 0
    local.get 3
    i32.store)
  ;; Function 2740
  (func $fn_2740 (type 51) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i64)
    block  ;; label = @1
      local.get 1
      i32.load
      local.set 11
      global.get 0
      i32.const 48
      i32.sub
      local.tee 1
      global.set 0
      block  ;; label = @2
        block  ;; label = @3
          local.get 11
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.const 0
            i32.store
            br 1 (;@3;)
          end
          local.get 3
          i32.load offset=4
          local.tee 13
          i32.const 30
          i32.ge_u
          br_if 1 (;@2;)
          local.get 3
          i32.load
          local.tee 12
          if  ;; label = @4
            local.get 12
            i32.const 1
            i32.atomic.rmw.add
            drop
          end
          local.get 1
          i32.const 44
          i32.add
          local.tee 14
          local.get 12
          i32.store
          local.get 3
          i64.load offset=12 align=4
          local.set 15
          local.get 1
          i32.const 10
          i32.store offset=28
          local.get 1
          i32.const 63230
          i32.store offset=24
          local.get 1
          local.get 15
          i64.store offset=32
          local.get 1
          local.get 15
          i64.store offset=16
          local.get 1
          local.get 1
          i64.load offset=24 align=4
          i64.store offset=8
          local.get 11
          local.get 13
          i32.const 2
          i32.shl
          i32.const 872272
          i32.add
          i32.load
          local.get 14
          local.get 4
          local.get 1
          i32.const 16
          i32.add
          local.get 9
          local.get 1
          i32.const 8
          i32.add
          local.get 5
          local.get 6
          local.get 7
          local.get 8
          local.get 2
          call $fn_1417
          local.set 4
          block  ;; label = @4
            local.get 1
            i32.load offset=44
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            call $free
          end
          local.get 0
          local.get 4
          local.get 3
          i32.load offset=8
          local.get 10
          call $fn_3744
        end
        local.get 1
        i32.const 48
        i32.add
        global.set 0
        br 1 (;@1;)
      end
      unreachable
    end)
  ;; Function 2741
  (func $fn_2741 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    i32.const 64
    call $allocate_or_abort_207
    local.tee 3
    i32.const 0
    i32.store8 offset=8
    local.get 3
    i32.const 1
    i32.store offset=4
    local.get 3
    i32.const 908536
    i32.store
    local.get 3
    i32.const 0
    i32.store offset=48
    local.get 3
    i64.const 0
    i64.store offset=16 align=4
    local.get 3
    i32.const 1848324
    i32.store
    local.get 3
    local.get 3
    i32.const 16
    i32.add
    i32.store offset=12
    local.get 3
    i32.const 12
    i32.add
    local.get 1
    call $fn_655
    local.get 3
    i32.const 0
    i32.store8 offset=60
    local.get 3
    local.get 2
    i32.store offset=56
    i32.const 4
    call $allocate_or_abort_207
    local.set 2
    local.get 3
    i32.const 1
    i32.atomic.rmw.add offset=4
    drop
    local.get 2
    local.get 3
    i32.store
    local.get 4
    i32.const 12
    i32.add
    local.get 2
    i32.const 4
    i32.const 8567
    i32.const 0
    call $fn_687
    local.get 4
    i32.load offset=12
    local.set 5
    local.get 4
    i32.const 0
    i32.store offset=12
    local.get 1
    i32.load offset=36
    local.set 2
    local.get 1
    local.get 5
    i32.store offset=36
    block  ;; label = @1
      local.get 2
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 3
        i32.store
        br 1 (;@1;)
      end
      local.get 2
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.eq
      if  ;; label = @2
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
      local.get 4
      i32.load offset=12
      local.set 1
      local.get 0
      local.get 3
      i32.store
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=4
      local.tee 0
      if  ;; label = @2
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
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2742
  ;; Public source: GrFragmentProcessors::Make(SkBlenderBase const*, std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>, std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>, GrFPArgs const&) | src/gpu/ganesh/GrFragmentProcessors.cpp | match: likely
  (func $fn_2742 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i64)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        if  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                local.get 0
                i32.load
                i32.load offset=40
                call_indirect (type 1)
                br_table 0 (;@6;) 1 (;@5;) 2 (;@4;)
              end
              local.get 1
              local.get 2
              local.get 0
              i32.load offset=8
              i32.const 1
              call $fn_766
              local.set 0
              br 4 (;@1;)
            end
            local.get 3
            i32.load
            i32.load offset=4
            i32.load offset=8
            i32.load offset=120
            local.set 5
            block  ;; label = @5
              local.get 0
              i32.load offset=8
              local.tee 6
              i32.eqz
              if  ;; label = @6
                i32.const 20
                i32.load
                i32.load offset=4
                i32.load offset=48
                local.get 5
                i32.load offset=8
                i32.le_s
                br_if 1 (;@5;)
                br 4 (;@2;)
              end
              local.get 6
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
              local.get 6
              i32.load offset=20
              i32.load offset=4
              i32.load offset=48
              local.get 5
              i32.load offset=8
              i32.le_s
              local.get 6
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 6
                local.get 6
                i32.load
                i32.load offset=8
                call_indirect (type 0)
              end
              i32.eqz
              br_if 3 (;@2;)
            end
            local.get 0
            i32.load offset=8
            local.tee 6
            if  ;; label = @5
              local.get 6
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
            end
            local.get 6
            i32.load offset=40
            local.set 5
            local.get 4
            local.get 6
            i32.load offset=36
            local.tee 7
            i32.store offset=68
            local.get 4
            local.get 5
            local.get 7
            i32.sub
            i32.const 24
            i32.div_s
            i32.store offset=72
            local.get 0
            i32.load offset=12
            local.tee 5
            if  ;; label = @5
              local.get 5
              i32.const 1
              i32.atomic.rmw.add
              drop
            end
            local.get 4
            local.get 5
            i32.store offset=64
            local.get 3
            i32.load offset=4
            i32.load
            local.set 5
            local.get 4
            local.get 4
            i64.load offset=68 align=4
            i64.store offset=16
            local.get 4
            i32.const 76
            i32.add
            local.get 4
            i32.const 16
            i32.add
            local.get 4
            i32.const -64
            i32.sub
            local.get 5
            call $fn_2528
            block  ;; label = @5
              local.get 4
              i32.load offset=64
              local.tee 5
              i32.eqz
              br_if 0 (;@5;)
              local.get 5
              i32.const -1
              i32.atomic.rmw.add
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 5
              i32.load offset=4
              local.tee 7
              if  ;; label = @6
                local.get 5
                i32.load offset=12
                local.get 5
                i32.load offset=8
                local.get 7
                call_indirect (type 2)
              end
              local.get 5
              call $free
            end
            local.get 6
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 6
              local.get 6
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 3
            i64.load align=4
            local.set 8
            local.get 3
            i32.load offset=8
            local.set 3
            local.get 4
            i32.const 1
            i32.store offset=60
            local.get 4
            local.get 3
            i32.store offset=56
            local.get 4
            local.get 8
            i64.store offset=48 align=4
            local.get 0
            i32.load offset=8
            local.tee 3
            if  ;; label = @5
              local.get 3
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
            end
            local.get 4
            local.get 3
            i32.store offset=36
            local.get 4
            i32.load offset=76
            local.set 3
            local.get 4
            i32.const 0
            i32.store offset=76
            local.get 4
            local.get 3
            i32.store offset=32
            local.get 0
            i32.load offset=20
            local.set 3
            local.get 4
            local.get 0
            i32.load offset=16
            local.tee 0
            i32.store offset=24
            local.get 4
            local.get 3
            local.get 0
            i32.sub
            i32.const 2
            i32.shr_s
            i32.store offset=28
            local.get 4
            local.get 4
            i64.load offset=24 align=4
            i64.store offset=8
            local.get 4
            i32.const 40
            i32.add
            local.get 4
            i32.const 36
            i32.add
            i32.const 41706
            local.get 4
            i32.const 32
            i32.add
            local.get 1
            local.get 2
            local.get 4
            i32.const 8
            i32.add
            local.get 4
            i32.const 48
            i32.add
            call $fn_3723
            block  ;; label = @5
              local.get 4
              i32.load offset=32
              local.tee 0
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.const -1
              i32.atomic.rmw.add
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=4
              local.tee 1
              if  ;; label = @6
                local.get 0
                i32.load offset=12
                local.get 0
                i32.load offset=8
                local.get 1
                call_indirect (type 2)
              end
              local.get 0
              call $free
            end
            block  ;; label = @5
              local.get 4
              i32.load offset=36
              local.tee 0
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 0
              local.get 0
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 4
            i32.load offset=44
            local.set 1
            block  ;; label = @5
              local.get 4
              i32.load8_u offset=40
              if  ;; label = @6
                local.get 1
                local.set 0
                br 1 (;@5;)
              end
              i32.const 0
              local.set 0
              local.get 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              local.get 1
              i32.load
              i32.load offset=4
              call_indirect (type 0)
            end
            local.get 4
            i32.load offset=76
            local.tee 1
            i32.eqz
            br_if 3 (;@1;)
            local.get 1
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 3 (;@1;)
            local.get 1
            i32.load offset=4
            local.tee 2
            if  ;; label = @5
              local.get 1
              i32.load offset=12
              local.get 1
              i32.load offset=8
              local.get 2
              call_indirect (type 2)
            end
            local.get 1
            call $free
            br 3 (;@1;)
          end
          unreachable
        end
        local.get 2
        if  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        i32.const 0
        local.set 0
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        local.get 1
        i32.load
        i32.load offset=4
        call_indirect (type 0)
        br 1 (;@1;)
      end
      local.get 2
      if  ;; label = @2
        local.get 2
        local.get 2
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      i32.const 0
      local.set 0
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 4
    i32.const 80
    i32.add
    global.set 0
    local.get 0)
  ;; Function 2743
  (func $fn_2743 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 v128 v128 i64)
    global.get 0
    i32.const 2736
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 4
          br 1 (;@2;)
        end
        local.get 5
        i32.const 1648
        i32.add
        local.get 2
        local.get 4
        local.get 0
        i32.const 8
        i32.add
        local.get 4
        select
        call $fn_1736
        block  ;; label = @3
          local.get 5
          i32.load8_u offset=1688
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 4
            br 1 (;@3;)
          end
          local.get 5
          i32.const 1648
          i32.add
          local.get 3
          call $fn_675
          local.set 19
          i32.const 1
          local.set 14
          local.get 5
          i32.const 256
          i32.add
          local.get 0
          local.get 1
          i32.load offset=4
          i32.load
          i32.const 1
          call $fn_5526
          local.tee 15
          i32.load offset=104
          local.set 16
          local.get 15
          i32.load offset=64
          local.set 17
          block  ;; label = @4
            local.get 15
            i32.load offset=68
            local.tee 13
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            i32.const 1
            local.set 3
            local.get 13
            i32.const 1
            i32.and
            block  ;; label = @5
              local.get 13
              i32.const 1
              i32.eq
              if  ;; label = @6
                i32.const 0
                local.set 4
                br 1 (;@5;)
              end
              local.get 13
              i32.const 2147483646
              i32.and
              local.set 9
              i32.const 0
              local.set 4
              i32.const 0
              local.set 2
              loop  ;; label = @6
                block (result i32)  ;; label = @7
                  i32.const 0
                  local.get 3
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  drop
                  i32.const 0
                  local.get 17
                  local.get 4
                  i32.const 4
                  i32.shl
                  i32.add
                  local.tee 3
                  f32.load offset=12
                  f32.const -0x1p+0 (;=-1;)
                  f32.add
                  f32.abs
                  f32.const 0x1p-12 (;=0.000244141;)
                  f32.le
                  i32.eqz
                  br_if 0 (;@7;)
                  drop
                  local.get 3
                  f32.load offset=28
                  f32.const -0x1p+0 (;=-1;)
                  f32.add
                  f32.abs
                  f32.const 0x1p-12 (;=0.000244141;)
                  f32.le
                end
                local.set 3
                local.get 4
                i32.const 2
                i32.add
                local.set 4
                local.get 2
                i32.const 2
                i32.add
                local.tee 2
                local.get 9
                i32.ne
                br_if 0 (;@6;)
              end
            end
            i32.eqz
            local.tee 2
            local.get 3
            i32.and
            local.set 14
            local.get 2
            br_if 0 (;@4;)
            local.get 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 17
            local.get 4
            i32.const 4
            i32.shl
            i32.add
            f32.load offset=12
            f32.const -0x1p+0 (;=-1;)
            f32.add
            f32.abs
            f32.const 0x1p-12 (;=0.000244141;)
            f32.le
            local.set 14
          end
          local.get 0
          i32.const 148
          i32.add
          local.set 18
          local.get 17
          i32.const 16
          i32.const 0
          local.get 16
          f32.load
          local.get 16
          f32.load offset=4
          f32.sub
          f32.abs
          f32.const 0x1p-12 (;=0.000244141;)
          f32.le
          local.tee 2
          select
          i32.add
          local.set 7
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  local.get 13
                                  local.get 2
                                  i32.sub
                                  local.get 16
                                  local.get 13
                                  i32.const 2
                                  i32.shl
                                  i32.add
                                  local.tee 3
                                  i32.const 8
                                  i32.sub
                                  f32.load
                                  local.get 3
                                  i32.const 4
                                  i32.sub
                                  f32.load
                                  f32.sub
                                  f32.abs
                                  f32.const 0x1p-12 (;=0.000244141;)
                                  f32.le
                                  i32.sub
                                  local.tee 3
                                  i32.const 2
                                  i32.eq
                                  if  ;; label = @16
                                    block  ;; label = @17
                                      i32.const 1870024
                                      i32.atomic.load8_u
                                      i32.const 1
                                      i32.and
                                      br_if 0 (;@17;)
                                      i32.const 1870024
                                      call $fn_215
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      local.get 5
                                      i32.const 0
                                      i32.store8 offset=626
                                      local.get 5
                                      i32.const 0
                                      i32.store8 offset=635
                                      local.get 5
                                      i32.const 0
                                      i32.store16 offset=624
                                      local.get 5
                                      i32.const 1663
                                      i32.add
                                      i32.const 0
                                      i32.store8
                                      local.get 5
                                      i64.const 0
                                      i64.store offset=627 align=1
                                      local.get 5
                                      i32.const 1656
                                      i32.add
                                      local.get 5
                                      i32.load offset=631 align=1
                                      i32.store align=1
                                      local.get 5
                                      i32.const 0
                                      i32.store16 offset=1661 align=1
                                      local.get 5
                                      i32.const 0
                                      i32.store8 offset=1648
                                      local.get 5
                                      local.get 5
                                      i64.load offset=624 align=2
                                      i64.store offset=1649 align=1
                                      local.get 5
                                      i64.const 0
                                      i64.store offset=1664
                                      local.get 5
                                      i32.const 1
                                      i32.store8 offset=1660
                                      local.get 5
                                      i32.const 368
                                      i32.add
                                      local.get 5
                                      i32.const 2672
                                      i32.add
                                      i32.const 20821
                                      call $fn_236
                                      local.tee 2
                                      local.get 5
                                      i32.const 1648
                                      i32.add
                                      call $fn_460
                                      local.get 2
                                      call $fn_209
                                      drop
                                      local.get 5
                                      i32.load offset=368
                                      local.tee 3
                                      i32.eqz
                                      br_if 2 (;@15;)
                                      local.get 5
                                      i32.const 0
                                      i32.store offset=368
                                      local.get 5
                                      i32.const 372
                                      i32.add
                                      call $fn_209
                                      drop
                                      block  ;; label = @18
                                        local.get 5
                                        i32.load offset=368
                                        local.tee 2
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        local.get 2
                                        i32.const -1
                                        i32.atomic.rmw.add offset=4
                                        i32.const 1
                                        i32.ne
                                        br_if 0 (;@18;)
                                        local.get 2
                                        local.get 2
                                        i32.load
                                        i32.load offset=8
                                        call_indirect (type 0)
                                      end
                                      i32.const 1870020
                                      local.get 3
                                      i32.store
                                      i32.const 1870024
                                      i32.const 257
                                      i32.store16 align=1
                                    end
                                    i32.const 1870020
                                    i32.load
                                    local.tee 2
                                    call $fn_361
                                    local.get 2
                                    i32.load offset=40
                                    local.get 2
                                    i32.load offset=36
                                    i32.sub
                                    i32.const 24
                                    i32.div_s
                                    i32.add
                                    call $fn_432
                                    local.get 2
                                    i32.const 1
                                    i32.atomic.rmw.add offset=4
                                    drop
                                    local.get 5
                                    local.get 2
                                    i32.store offset=1648
                                    local.get 5
                                    i32.const 1648
                                    i32.add
                                    i32.const 39627
                                    i32.const 0
                                    call $fn_447
                                    local.set 2
                                    block  ;; label = @17
                                      local.get 5
                                      i32.load offset=1648
                                      local.tee 3
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      local.get 3
                                      i32.const -1
                                      i32.atomic.rmw.add offset=4
                                      i32.const 1
                                      i32.ne
                                      br_if 0 (;@17;)
                                      local.get 3
                                      local.get 3
                                      i32.load
                                      i32.load offset=8
                                      call_indirect (type 0)
                                    end
                                    local.get 2
                                    local.get 7
                                    v128.load align=1
                                    v128.store offset=72 align=1
                                    local.get 2
                                    local.get 7
                                    v128.load offset=16 align=1
                                    v128.store offset=88 align=1
                                    br 9 (;@7;)
                                  end
                                  local.get 16
                                  i32.const 4
                                  i32.add
                                  local.get 16
                                  local.get 2
                                  select
                                  local.set 9
                                  local.get 3
                                  i32.const 128
                                  i32.const 16
                                  local.get 1
                                  i32.load
                                  i32.load offset=4
                                  i32.load offset=8
                                  i32.load offset=120
                                  i32.load offset=12
                                  local.tee 10
                                  i32.load8_u offset=75
                                  local.tee 2
                                  select
                                  i32.gt_s
                                  br_if 5 (;@10;)
                                  block  ;; label = @16
                                    local.get 10
                                    i32.load8_u
                                    local.tee 8
                                    br_if 0 (;@16;)
                                    i32.const 1
                                    local.get 3
                                    local.get 3
                                    i32.const 1
                                    i32.le_s
                                    select
                                    i32.const 1
                                    i32.sub
                                    local.set 6
                                    i32.const 0
                                    local.set 4
                                    loop  ;; label = @17
                                      local.get 4
                                      local.get 6
                                      i32.eq
                                      br_if 1 (;@16;)
                                      local.get 9
                                      local.get 4
                                      i32.const 2
                                      i32.shl
                                      i32.add
                                      f32.load
                                      local.get 9
                                      local.get 4
                                      i32.const 1
                                      i32.add
                                      local.tee 4
                                      i32.const 2
                                      i32.shl
                                      i32.add
                                      f32.load
                                      f32.sub
                                      f32.abs
                                      local.tee 25
                                      f32.const 0x1.47ae14p-7 (;=0.01;)
                                      f32.le
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      local.get 25
                                      f32.const 0x1p-12 (;=0.000244141;)
                                      f32.gt
                                      i32.eqz
                                      br_if 0 (;@17;)
                                    end
                                    br 6 (;@10;)
                                  end
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          block (result i32)  ;; label = @20
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                local.get 3
                                                i32.const 3
                                                i32.sub
                                                br_table 0 (;@22;) 1 (;@21;) 3 (;@19;)
                                              end
                                              local.get 7
                                              local.get 7
                                              i32.const 16
                                              i32.add
                                              local.tee 2
                                              local.get 2
                                              local.get 7
                                              i32.const 32
                                              i32.add
                                              local.get 9
                                              f32.load offset=4
                                              call $fn_6137
                                              br 1 (;@20;)
                                            end
                                            local.get 9
                                            f32.load offset=4
                                            local.tee 25
                                            local.get 9
                                            f32.load offset=8
                                            f32.sub
                                            f32.abs
                                            f32.const 0x1p-12 (;=0.000244141;)
                                            f32.le
                                            i32.eqz
                                            br_if 2 (;@18;)
                                            local.get 7
                                            local.get 7
                                            i32.const 16
                                            i32.add
                                            local.get 7
                                            i32.const 32
                                            i32.add
                                            local.get 7
                                            i32.const 48
                                            i32.add
                                            local.get 25
                                            call $fn_6137
                                          end
                                          local.tee 2
                                          br_if 12 (;@7;)
                                          local.get 3
                                          i32.const 1
                                          i32.sub
                                          local.set 6
                                          local.get 10
                                          i32.load8_u offset=75
                                          i32.const 1
                                          i32.and
                                          i32.eqz
                                          br_if 2 (;@17;)
                                          br 6 (;@13;)
                                        end
                                        local.get 2
                                        br_if 4 (;@14;)
                                        local.get 3
                                        i32.const 16
                                        i32.gt_s
                                        br_if 8 (;@10;)
                                        local.get 5
                                        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                        v128.store offset=384
                                        local.get 5
                                        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                        v128.store offset=368
                                        i32.const 0
                                        local.set 2
                                        local.get 3
                                        i32.const 1
                                        i32.le_s
                                        br_if 7 (;@11;)
                                        local.get 3
                                        i32.const 1
                                        i32.sub
                                        local.set 6
                                        br 2 (;@16;)
                                      end
                                      i32.const 3
                                      local.set 6
                                      local.get 2
                                      br_if 4 (;@13;)
                                    end
                                    local.get 5
                                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                    v128.store offset=384
                                    local.get 5
                                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                    v128.store offset=368
                                  end
                                  local.get 9
                                  f32.load
                                  local.set 25
                                  i32.const 0
                                  local.set 4
                                  i32.const 0
                                  local.set 2
                                  loop  ;; label = @16
                                    local.get 9
                                    local.get 2
                                    i32.const 1
                                    i32.add
                                    local.tee 8
                                    i32.const 2
                                    i32.shl
                                    i32.add
                                    f32.load
                                    local.tee 26
                                    local.get 25
                                    f32.sub
                                    local.tee 27
                                    f32.abs
                                    f32.const 0x1p-12 (;=0.000244141;)
                                    f32.le
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 7
                                      local.get 8
                                      i32.const 4
                                      i32.shl
                                      i32.add
                                      v128.load align=1
                                      local.set 31
                                      local.get 7
                                      local.get 2
                                      i32.const 4
                                      i32.shl
                                      i32.add
                                      v128.load align=1
                                      local.set 32
                                      local.get 5
                                      i32.const 368
                                      i32.add
                                      local.get 4
                                      i32.const 2
                                      i32.shl
                                      i32.add
                                      local.get 26
                                      f32.store
                                      local.get 4
                                      i32.const 4
                                      i32.shl
                                      local.tee 2
                                      local.get 5
                                      i32.const 1648
                                      i32.add
                                      i32.add
                                      local.get 31
                                      local.get 32
                                      f32x4.sub
                                      local.get 27
                                      f32x4.splat
                                      f32x4.div
                                      local.tee 31
                                      v128.store align=4
                                      local.get 5
                                      i32.const 624
                                      i32.add
                                      local.get 2
                                      i32.add
                                      local.get 32
                                      local.get 25
                                      f32x4.splat
                                      local.get 31
                                      f32x4.mul
                                      f32x4.sub
                                      v128.store align=4
                                      local.get 4
                                      i32.const 1
                                      i32.add
                                      local.set 4
                                    end
                                    local.get 6
                                    local.get 8
                                    i32.gt_s
                                    if  ;; label = @17
                                      local.get 26
                                      local.set 25
                                      local.get 8
                                      local.set 2
                                      local.get 4
                                      i32.const 8
                                      i32.lt_u
                                      br_if 1 (;@16;)
                                    end
                                  end
                                  i32.const 0
                                  local.set 2
                                  local.get 6
                                  local.get 8
                                  i32.gt_s
                                  br_if 4 (;@11;)
                                  local.get 4
                                  i32.const 0
                                  i32.le_s
                                  br_if 4 (;@11;)
                                  local.get 5
                                  f32.load offset=392
                                  local.set 25
                                  local.get 5
                                  f32.load offset=388
                                  local.set 26
                                  local.get 5
                                  f32.load offset=384
                                  local.set 27
                                  local.get 5
                                  v128.load offset=368
                                  local.set 32
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        local.get 4
                                        i32.const 1
                                        i32.sub
                                        local.tee 8
                                        i32.const 1870164
                                        i32.add
                                        i32.atomic.load8_u
                                        br_table 0 (;@18;) 1 (;@17;) 2 (;@16;) 1 (;@17;)
                                      end
                                      local.get 8
                                      i32.const 1870164
                                      i32.add
                                      i32.const 0
                                      i32.const 1
                                      i32.atomic.rmw8.cmpxchg_u
                                      br_if 0 (;@17;)
                                      local.get 5
                                      i32.const 2716
                                      i32.add
                                      local.tee 2
                                      i32.const 1853300
                                      i32.store
                                      local.get 2
                                      i32.const 89848
                                      call $fn_224
                                      local.get 5
                                      local.get 4
                                      i32.store offset=240
                                      local.get 2
                                      i32.const 86714
                                      local.get 5
                                      i32.const 240
                                      i32.add
                                      call $fn_291
                                      local.get 5
                                      local.get 4
                                      i32.store offset=224
                                      local.get 2
                                      i32.const 86689
                                      local.get 5
                                      i32.const 224
                                      i32.add
                                      call $fn_291
                                      local.get 5
                                      i32.const 126303
                                      i32.const 86740
                                      local.get 4
                                      i32.const 8
                                      i32.lt_u
                                      select
                                      i32.store offset=216
                                      local.get 5
                                      i32.const 126303
                                      i32.const 86767
                                      local.get 4
                                      i32.const 7
                                      i32.lt_u
                                      select
                                      i32.store offset=212
                                      local.get 5
                                      local.get 4
                                      i32.store offset=208
                                      local.get 5
                                      i32.const 126303
                                      i32.const 86811
                                      local.get 4
                                      i32.const 6
                                      i32.lt_u
                                      select
                                      i32.store offset=204
                                      local.get 5
                                      i32.const 126303
                                      i32.const 86875
                                      local.get 4
                                      i32.const 5
                                      i32.lt_u
                                      select
                                      i32.store offset=200
                                      local.get 5
                                      local.get 4
                                      i32.store offset=196
                                      local.get 5
                                      local.get 4
                                      i32.store offset=192
                                      local.get 5
                                      i32.const 126303
                                      i32.const 87030
                                      local.get 4
                                      i32.const 4
                                      i32.lt_u
                                      select
                                      i32.store offset=188
                                      local.get 5
                                      i32.const 126303
                                      i32.const 87074
                                      local.get 4
                                      i32.const 3
                                      i32.lt_u
                                      select
                                      i32.store offset=184
                                      local.get 5
                                      local.get 4
                                      i32.store offset=180
                                      local.get 5
                                      i32.const 126303
                                      i32.const 87118
                                      local.get 4
                                      i32.const 2
                                      i32.lt_u
                                      select
                                      i32.store offset=176
                                      local.get 5
                                      i32.const 87162
                                      i32.store offset=172
                                      local.get 5
                                      local.get 4
                                      i32.store offset=168
                                      local.get 5
                                      local.get 4
                                      i32.store offset=164
                                      local.get 5
                                      local.get 4
                                      i32.store offset=160
                                      local.get 2
                                      i32.const 6452
                                      local.get 5
                                      i32.const 160
                                      i32.add
                                      call $fn_291
                                      local.get 5
                                      i32.const 2708
                                      i32.add
                                      local.get 5
                                      i32.const 2732
                                      i32.add
                                      local.get 2
                                      call $fn_234
                                      local.tee 11
                                      call $fn_234
                                      local.set 6
                                      local.get 5
                                      i32.const 2688
                                      i32.add
                                      i64.const 0
                                      i64.store
                                      local.get 5
                                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                      v128.store offset=2672 align=8
                                      local.get 5
                                      i32.const 2696
                                      i32.add
                                      local.get 6
                                      local.get 5
                                      i32.const 2672
                                      i32.add
                                      call $fn_460
                                      local.get 6
                                      call $fn_209
                                      drop
                                      local.get 11
                                      call $fn_209
                                      drop
                                      local.get 8
                                      i32.const 2
                                      i32.shl
                                      i32.const 1870172
                                      i32.add
                                      local.get 5
                                      i32.load offset=2696
                                      i32.store
                                      local.get 5
                                      i32.const 0
                                      i32.store offset=2696
                                      local.get 5
                                      i32.const 2700
                                      i32.add
                                      call $fn_209
                                      drop
                                      block  ;; label = @18
                                        local.get 5
                                        i32.load offset=2696
                                        local.tee 6
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        local.get 6
                                        i32.const -1
                                        i32.atomic.rmw.add offset=4
                                        i32.const 1
                                        i32.ne
                                        br_if 0 (;@18;)
                                        local.get 6
                                        local.get 6
                                        i32.load
                                        i32.load offset=8
                                        call_indirect (type 0)
                                      end
                                      local.get 2
                                      call $fn_209
                                      drop
                                      local.get 8
                                      i32.const 1870164
                                      i32.add
                                      i32.const 2
                                      i32.atomic.store8
                                      br 1 (;@16;)
                                    end
                                    loop  ;; label = @17
                                      local.get 8
                                      i32.const 1870164
                                      i32.add
                                      i32.atomic.load8_u
                                      i32.const 2
                                      i32.ne
                                      br_if 0 (;@17;)
                                    end
                                  end
                                  local.get 8
                                  i32.const 2
                                  i32.shl
                                  i32.const 1870172
                                  i32.add
                                  i32.load
                                  local.tee 2
                                  call $fn_361
                                  local.get 2
                                  i32.load offset=40
                                  local.get 2
                                  i32.load offset=36
                                  i32.sub
                                  i32.const 24
                                  i32.div_s
                                  i32.add
                                  call $fn_432
                                  local.get 2
                                  i32.const 1
                                  i32.atomic.rmw.add offset=4
                                  drop
                                  local.get 5
                                  local.get 2
                                  i32.store offset=2672
                                  local.get 5
                                  i32.const 2672
                                  i32.add
                                  i32.const 39555
                                  i32.const 0
                                  call $fn_447
                                  local.set 2
                                  block  ;; label = @16
                                    local.get 5
                                    i32.load offset=2672
                                    local.tee 8
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    local.get 8
                                    i32.const -1
                                    i32.atomic.rmw.add offset=4
                                    i32.const 1
                                    i32.ne
                                    br_if 0 (;@16;)
                                    local.get 8
                                    local.get 8
                                    i32.load
                                    i32.load offset=8
                                    call_indirect (type 0)
                                  end
                                  local.get 2
                                  i32.const 0
                                  i32.store offset=100 align=1
                                  local.get 2
                                  local.get 25
                                  f32.store offset=96 align=1
                                  local.get 2
                                  local.get 26
                                  f32.store offset=92 align=1
                                  local.get 2
                                  local.get 27
                                  f32.store offset=88 align=1
                                  local.get 2
                                  local.get 32
                                  v128.store offset=72 align=1
                                  local.get 2
                                  i32.const 104
                                  i32.add
                                  local.set 8
                                  local.get 4
                                  i32.const 4
                                  i32.shl
                                  local.tee 4
                                  i32.eqz
                                  local.tee 6
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 8
                                    local.get 5
                                    i32.const 1648
                                    i32.add
                                    local.get 4
                                    memory.copy
                                  end
                                  local.get 6
                                  br_if 4 (;@11;)
                                  local.get 4
                                  local.get 8
                                  i32.add
                                  local.get 5
                                  i32.const 624
                                  i32.add
                                  local.get 4
                                  memory.copy
                                  br 4 (;@11;)
                                end
                                local.get 5
                                i32.const 219
                                i32.store offset=84
                                local.get 5
                                i32.const 56062
                                i32.store offset=80
                                local.get 5
                                local.get 5
                                i32.load offset=372
                                i32.const 8
                                i32.add
                                i32.store offset=88
                                i32.const 121689
                                local.get 5
                                i32.const 80
                                i32.add
                                call $fn_231
                                unreachable
                              end
                              local.get 3
                              i32.const 128
                              i32.le_s
                              if  ;; label = @14
                                i32.const 0
                                local.set 2
                                local.get 5
                                i32.const 368
                                i32.add
                                i32.const 0
                                i32.const 256
                                memory.fill
                                local.get 3
                                i32.const 1
                                i32.le_s
                                br_if 3 (;@11;)
                                local.get 3
                                i32.const 1
                                i32.sub
                                local.set 6
                                br 2 (;@12;)
                              end
                              local.get 8
                              br_if 5 (;@8;)
                              br 4 (;@9;)
                            end
                            local.get 5
                            i32.const 368
                            i32.add
                            i32.const 0
                            i32.const 256
                            memory.fill
                          end
                          local.get 9
                          f32.load
                          local.set 25
                          i32.const 0
                          local.set 4
                          i32.const 0
                          local.set 2
                          loop  ;; label = @12
                            local.get 9
                            local.get 2
                            i32.const 1
                            i32.add
                            local.tee 8
                            i32.const 2
                            i32.shl
                            i32.add
                            f32.load
                            local.tee 26
                            local.get 25
                            f32.sub
                            local.tee 27
                            f32.abs
                            f32.const 0x1p-12 (;=0.000244141;)
                            f32.le
                            i32.eqz
                            if  ;; label = @13
                              local.get 7
                              local.get 8
                              i32.const 4
                              i32.shl
                              i32.add
                              v128.load align=1
                              local.set 31
                              local.get 7
                              local.get 2
                              i32.const 4
                              i32.shl
                              i32.add
                              v128.load align=1
                              local.set 32
                              local.get 5
                              i32.const 368
                              i32.add
                              local.get 4
                              i32.const 2
                              i32.shl
                              i32.add
                              local.get 26
                              f32.store
                              local.get 4
                              i32.const 4
                              i32.shl
                              local.tee 2
                              local.get 5
                              i32.const 1648
                              i32.add
                              i32.add
                              local.get 31
                              local.get 32
                              f32x4.sub
                              local.get 27
                              f32x4.splat
                              f32x4.div
                              local.tee 31
                              v128.store align=4
                              local.get 5
                              i32.const 624
                              i32.add
                              local.get 2
                              i32.add
                              local.get 32
                              local.get 25
                              f32x4.splat
                              local.get 31
                              f32x4.mul
                              f32x4.sub
                              v128.store align=4
                              local.get 4
                              i32.const 1
                              i32.add
                              local.set 4
                            end
                            local.get 6
                            local.get 8
                            i32.gt_s
                            if  ;; label = @13
                              local.get 26
                              local.set 25
                              local.get 8
                              local.set 2
                              local.get 4
                              i32.const 64
                              i32.lt_u
                              br_if 1 (;@12;)
                            end
                          end
                          i32.const 0
                          local.set 2
                          local.get 6
                          local.get 8
                          i32.gt_s
                          br_if 0 (;@11;)
                          local.get 4
                          i32.const 0
                          i32.le_s
                          br_if 0 (;@11;)
                          i32.const 4
                          i32.const 1
                          i32.const 32
                          local.get 4
                          i32.const 1
                          i32.sub
                          local.tee 8
                          i32.clz
                          i32.sub
                          i32.shl
                          local.tee 2
                          local.get 2
                          i32.const 4
                          i32.le_s
                          select
                          local.tee 2
                          local.get 4
                          i32.gt_u
                          if  ;; label = @12
                            local.get 5
                            i32.const 368
                            i32.add
                            local.get 8
                            i32.const 2
                            i32.shl
                            i32.add
                            f32.load
                            local.set 25
                            loop  ;; label = @13
                              local.get 5
                              i32.const 368
                              i32.add
                              local.get 4
                              i32.const 2
                              i32.shl
                              i32.add
                              local.get 25
                              f32.store
                              local.get 4
                              i32.const 4
                              i32.shl
                              local.tee 8
                              local.get 5
                              i32.const 1648
                              i32.add
                              local.tee 6
                              i32.add
                              local.get 6
                              local.get 8
                              i32.const 16
                              i32.sub
                              local.tee 11
                              i32.add
                              v128.load align=4
                              v128.store align=4
                              local.get 8
                              local.get 5
                              i32.const 624
                              i32.add
                              local.tee 6
                              i32.add
                              local.get 6
                              local.get 11
                              i32.add
                              v128.load align=4
                              v128.store align=4
                              local.get 4
                              i32.const 1
                              i32.add
                              local.tee 4
                              local.get 2
                              i32.ne
                              br_if 0 (;@13;)
                            end
                            local.get 2
                            local.set 4
                          end
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 4
                                i32.const 2
                                i32.shr_u
                                local.tee 11
                                i32.const 1
                                i32.sub
                                local.tee 8
                                i32.const 3
                                i32.shl
                                i32.const 1870036
                                i32.add
                                local.tee 2
                                i32.atomic.load8_u
                                br_table 0 (;@14;) 1 (;@13;) 2 (;@12;) 1 (;@13;)
                              end
                              local.get 2
                              i32.const 0
                              i32.const 1
                              i32.atomic.rmw8.cmpxchg_u
                              br_if 0 (;@13;)
                              local.get 5
                              i32.const 2716
                              i32.add
                              local.tee 6
                              i32.const 1853300
                              i32.store
                              local.get 5
                              local.get 8
                              i32.store offset=140
                              local.get 5
                              local.get 8
                              i32.const 1
                              i32.shr_u
                              i32.store offset=144
                              local.get 5
                              i32.const 32
                              local.get 8
                              i32.clz
                              i32.sub
                              local.tee 8
                              i32.store offset=152
                              local.get 5
                              local.get 8
                              i32.store offset=148
                              local.get 5
                              local.get 4
                              i32.store offset=136
                              local.get 5
                              local.get 4
                              i32.store offset=132
                              local.get 5
                              local.get 11
                              i32.store offset=128
                              local.get 6
                              i32.const 8021
                              local.get 5
                              i32.const 128
                              i32.add
                              call $fn_291
                              local.get 5
                              i32.const 2708
                              i32.add
                              local.get 5
                              i32.const 2732
                              i32.add
                              local.get 6
                              call $fn_234
                              local.tee 12
                              call $fn_234
                              local.set 8
                              local.get 5
                              i32.const 2688
                              i32.add
                              i64.const 0
                              i64.store
                              local.get 5
                              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                              v128.store offset=2672 align=8
                              local.get 5
                              i32.const 2696
                              i32.add
                              local.get 8
                              local.get 5
                              i32.const 2672
                              i32.add
                              call $fn_460
                              local.get 8
                              call $fn_209
                              drop
                              local.get 12
                              call $fn_209
                              drop
                              local.get 5
                              i32.load offset=2696
                              local.set 8
                              local.get 5
                              i32.const 0
                              i32.store offset=2696
                              local.get 2
                              local.get 8
                              i32.store offset=4
                              local.get 5
                              i32.const 2700
                              i32.add
                              call $fn_209
                              drop
                              block  ;; label = @14
                                local.get 5
                                i32.load offset=2696
                                local.tee 8
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 8
                                i32.const -1
                                i32.atomic.rmw.add offset=4
                                i32.const 1
                                i32.ne
                                br_if 0 (;@14;)
                                local.get 8
                                local.get 8
                                i32.load
                                i32.load offset=8
                                call_indirect (type 0)
                              end
                              local.get 6
                              call $fn_209
                              drop
                              local.get 2
                              i32.const 2
                              i32.atomic.store8
                              br 1 (;@12;)
                            end
                            loop  ;; label = @13
                              local.get 2
                              i32.atomic.load8_u
                              i32.const 2
                              i32.ne
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 2
                          i32.load offset=4
                          local.tee 2
                          call $fn_361
                          local.get 2
                          i32.load offset=40
                          local.get 2
                          i32.load offset=36
                          i32.sub
                          i32.const 24
                          i32.div_s
                          i32.add
                          call $fn_432
                          local.get 2
                          i32.const 1
                          i32.atomic.rmw.add offset=4
                          drop
                          local.get 5
                          local.get 2
                          i32.store offset=2672
                          local.get 5
                          i32.const 2672
                          i32.add
                          i32.const 39532
                          i32.const 0
                          call $fn_447
                          local.set 2
                          block  ;; label = @12
                            local.get 5
                            i32.load offset=2672
                            local.tee 8
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 8
                            i32.const -1
                            i32.atomic.rmw.add offset=4
                            i32.const 1
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 8
                            local.get 8
                            i32.load
                            i32.load offset=8
                            call_indirect (type 0)
                          end
                          local.get 2
                          i32.const 72
                          i32.add
                          local.set 8
                          local.get 11
                          i32.const 4
                          i32.shl
                          local.tee 6
                          if  ;; label = @12
                            local.get 8
                            local.get 5
                            i32.const 368
                            i32.add
                            local.get 6
                            memory.copy
                          end
                          local.get 6
                          local.get 8
                          i32.add
                          local.set 8
                          local.get 4
                          i32.const 4
                          i32.shl
                          local.tee 4
                          i32.eqz
                          local.tee 6
                          i32.eqz
                          if  ;; label = @12
                            local.get 8
                            local.get 5
                            i32.const 1648
                            i32.add
                            local.get 4
                            memory.copy
                          end
                          local.get 6
                          br_if 0 (;@11;)
                          local.get 4
                          local.get 8
                          i32.add
                          local.get 5
                          i32.const 624
                          i32.add
                          local.get 4
                          memory.copy
                        end
                        local.get 2
                        br_if 3 (;@7;)
                      end
                      local.get 3
                      i32.const 129
                      i32.lt_s
                      br_if 4 (;@5;)
                      local.get 10
                      i32.load8_u offset=75
                      i32.const 1
                      i32.and
                      i32.eqz
                      br_if 4 (;@5;)
                      local.get 10
                      i32.load8_u
                      i32.const 1
                      i32.and
                      br_if 1 (;@8;)
                    end
                    local.get 3
                    i32.const 1
                    i32.sub
                    local.set 2
                    i32.const 0
                    local.set 4
                    loop  ;; label = @9
                      local.get 2
                      local.get 4
                      i32.ne
                      if  ;; label = @10
                        local.get 9
                        local.get 4
                        i32.const 2
                        i32.shl
                        i32.add
                        f32.load
                        local.get 9
                        local.get 4
                        i32.const 1
                        i32.add
                        local.tee 4
                        i32.const 2
                        i32.shl
                        i32.add
                        f32.load
                        f32.sub
                        f32.abs
                        local.tee 25
                        f32.const 0x1.47ae14p-7 (;=0.01;)
                        f32.le
                        i32.eqz
                        br_if 1 (;@9;)
                        local.get 25
                        f32.const 0x1p-12 (;=0.000244141;)
                        f32.gt
                        i32.eqz
                        br_if 1 (;@9;)
                        br 5 (;@5;)
                      end
                    end
                    local.get 3
                    i32.const 2
                    i32.lt_s
                    br_if 3 (;@5;)
                  end
                  local.get 3
                  local.get 1
                  i32.load
                  i32.load offset=4
                  i32.load offset=8
                  i32.load offset=120
                  i32.load offset=52
                  i32.gt_s
                  br_if 2 (;@5;)
                  local.get 3
                  i32.const 1
                  i32.sub
                  local.tee 11
                  i32.const 16777215
                  i32.gt_u
                  br_if 2 (;@5;)
                  local.get 5
                  i32.const 624
                  i32.add
                  local.set 10
                  local.get 7
                  local.set 8
                  global.get 0
                  i32.const 128
                  i32.sub
                  local.tee 6
                  global.set 0
                  local.get 6
                  i32.const 96
                  i32.add
                  local.tee 2
                  i32.const 0
                  i32.store offset=8
                  local.get 2
                  i64.const 0
                  i64.store align=4
                  local.get 2
                  i64.const 0
                  i64.store offset=16 align=4
                  local.get 2
                  i32.const 0
                  i32.store offset=12
                  local.get 2
                  i64.const 0
                  i64.store offset=24 align=4
                  local.get 6
                  i32.const 76
                  i32.add
                  local.tee 7
                  local.get 3
                  local.tee 4
                  i32.const 2
                  i32.const 16
                  i32.const 2
                  call $via_image_encode_to_bytes_560
                  local.get 7
                  i32.load offset=4
                  local.tee 12
                  i32.const 30
                  i32.ge_u
                  if  ;; label = @8
                    unreachable
                  end
                  local.get 2
                  local.tee 3
                  local.get 7
                  local.get 6
                  i64.load32_s offset=88
                  local.get 12
                  i32.const 2
                  i32.shl
                  i32.const 129996
                  i32.add
                  i64.load32_s
                  i64.mul
                  local.tee 33
                  i32.wrap_i64
                  i32.const 0
                  local.get 33
                  i64.const 2147483648
                  i64.lt_u
                  select
                  call $via_image_encode_to_bytes_623
                  local.set 2
                  local.get 7
                  call $fn_211
                  drop
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      if  ;; label = @10
                        local.get 4
                        i32.const 0
                        i32.gt_s
                        if  ;; label = @11
                          local.get 4
                          i32.const 1
                          i32.sub
                          f32.convert_i32_u
                          local.set 30
                          i32.const 0
                          local.set 2
                          loop  ;; label = @12
                            f32.const 0x0p+0 (;=0;)
                            local.set 27
                            f32.const 0x0p+0 (;=0;)
                            local.set 28
                            f32.const 0x0p+0 (;=0;)
                            local.set 29
                            f32.const 0x0p+0 (;=0;)
                            local.set 25
                            local.get 8
                            local.get 2
                            i32.const 4
                            i32.shl
                            i32.add
                            local.tee 7
                            f32.load offset=12
                            local.tee 26
                            f32.const 0x0p+0 (;=0;)
                            f32.ne
                            if  ;; label = @13
                              f32.const 0x1p+0 (;=1;)
                              local.get 26
                              f32.div
                              local.tee 25
                              local.get 7
                              f32.load offset=8
                              f32.mul
                              local.set 29
                              local.get 25
                              local.get 7
                              f32.load offset=4
                              f32.mul
                              local.set 28
                              local.get 25
                              local.get 7
                              f32.load
                              f32.mul
                              local.set 27
                              local.get 26
                              local.set 25
                            end
                            local.get 6
                            local.get 29
                            f32.store offset=68
                            local.get 6
                            local.get 25
                            f32.store offset=72
                            local.get 6
                            local.get 6
                            i64.load offset=68 align=4
                            i64.store offset=32
                            local.get 6
                            local.get 28
                            f32.store offset=64
                            local.get 6
                            local.get 27
                            f32.store offset=60
                            local.get 6
                            local.get 6
                            i64.load offset=60 align=4
                            i64.store offset=24
                            local.get 6
                            i32.const 0
                            i32.store offset=80
                            local.get 6
                            local.get 2
                            i32.store offset=76
                            local.get 6
                            i32.const 1
                            i32.store offset=88
                            local.get 6
                            local.get 2
                            i32.const 1
                            i32.add
                            local.tee 7
                            i32.store offset=84
                            local.get 3
                            local.get 6
                            i32.const 24
                            i32.add
                            local.get 6
                            i32.const 76
                            i32.add
                            call $fn_5105
                            block (result f32)  ;; label = @13
                              local.get 9
                              if  ;; label = @14
                                local.get 9
                                local.get 2
                                i32.const 2
                                i32.shl
                                i32.add
                                f32.load
                                br 1 (;@13;)
                              end
                              local.get 2
                              f32.convert_i32_u
                              local.get 30
                              f32.div
                            end
                            local.get 6
                            i32.const 20
                            i32.add
                            call $fn_3657
                            local.set 25
                            local.get 6
                            i32.load offset=20
                            local.tee 12
                            f32.convert_i32_s
                            local.tee 26
                            call $fn_4906
                            call $fn_1017
                            i32.trunc_sat_f32_s
                            local.get 12
                            i32.ne
                            br_if 3 (;@9;)
                            local.get 6
                            i64.const 4575657221408423936
                            i64.store offset=52 align=4
                            local.get 6
                            i64.const 4575657221408423936
                            i64.store offset=8
                            local.get 6
                            local.get 26
                            f32.store offset=48
                            local.get 6
                            local.get 25
                            f32.store offset=44
                            local.get 6
                            local.get 6
                            i64.load offset=44 align=4
                            i64.store
                            local.get 6
                            i32.const 2
                            i32.store offset=88
                            local.get 6
                            i32.const 1
                            i32.store offset=80
                            local.get 6
                            local.get 2
                            i32.store offset=76
                            local.get 6
                            local.get 7
                            i32.store offset=84
                            local.get 3
                            local.get 6
                            local.get 6
                            i32.const 76
                            i32.add
                            call $fn_5105
                            local.get 7
                            local.tee 2
                            local.get 4
                            i32.ne
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 10
                        local.get 3
                        call $fn_1491
                        drop
                        br 2 (;@8;)
                      end
                      local.get 10
                      i32.const 0
                      i32.store offset=8
                      local.get 10
                      i64.const 0
                      i64.store align=4
                      local.get 10
                      i64.const 0
                      i64.store offset=16 align=4
                      local.get 10
                      i32.const 0
                      i32.store offset=12
                      local.get 10
                      i64.const 0
                      i64.store offset=24 align=4
                      br 1 (;@8;)
                    end
                    local.get 10
                    i32.const 0
                    i32.store offset=8
                    local.get 10
                    i64.const 0
                    i64.store align=4
                    local.get 10
                    i64.const 0
                    i64.store offset=16 align=4
                    local.get 10
                    i32.const 0
                    i32.store offset=12
                    local.get 10
                    i64.const 0
                    i64.store offset=24 align=4
                  end
                  local.get 3
                  call $fn_246
                  local.get 6
                  i32.const 128
                  i32.add
                  global.set 0
                  local.get 5
                  i32.load offset=648
                  i32.const 0
                  i32.le_s
                  br_if 1 (;@6;)
                  local.get 5
                  i32.load offset=652
                  i32.const 0
                  i32.le_s
                  br_if 1 (;@6;)
                  local.get 10
                  i32.load
                  local.tee 2
                  if  ;; label = @8
                    local.get 2
                    i32.const 2
                    i32.store8 offset=85
                  end
                  local.get 1
                  i32.load
                  i32.load offset=4
                  local.set 3
                  local.get 5
                  i32.const 1648
                  i32.add
                  local.get 5
                  i32.const 368
                  i32.add
                  local.get 10
                  call $fn_320
                  local.tee 7
                  call $fn_320
                  local.tee 2
                  i32.const 0
                  i32.store offset=32
                  local.get 5
                  i32.const 25
                  i32.store offset=2712
                  local.get 5
                  i32.const 39579
                  i32.store offset=2708
                  local.get 5
                  local.get 5
                  i64.load offset=2708 align=4
                  i64.store offset=120
                  local.get 5
                  i32.const 2672
                  i32.add
                  local.get 3
                  local.get 2
                  i32.const 0
                  call $fn_1591
                  local.get 5
                  i32.const 2720
                  i32.add
                  local.get 5
                  i32.const 2680
                  i32.add
                  i32.load16_u
                  i32.store16
                  local.get 5
                  local.get 5
                  i32.load offset=2676
                  i32.store offset=2716
                  local.get 5
                  i32.load offset=2672
                  local.set 3
                  local.get 5
                  i32.const 0
                  i32.store offset=2672
                  local.get 2
                  i32.load offset=32
                  local.tee 9
                  if  ;; label = @8
                    local.get 9
                    i32.const 0
                    call $via_image_make_copy_with_default_mipmaps_287
                  end
                  local.get 2
                  call $fn_246
                  local.get 7
                  call $fn_246
                  local.get 3
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 11
                  i32.clz
                  local.set 7
                  local.get 5
                  i32.const 2704
                  i32.add
                  local.get 5
                  i32.const 2720
                  i32.add
                  i32.load16_u
                  i32.store16
                  local.get 5
                  local.get 3
                  i32.store offset=2696
                  local.get 5
                  local.get 5
                  i32.load offset=2716
                  i32.store offset=2700
                  local.get 5
                  i32.const 2696
                  i32.add
                  i32.const 2
                  i32.const 908636
                  i32.const 0
                  call $fn_535
                  local.set 9
                  block  ;; label = @8
                    local.get 5
                    i32.load offset=2696
                    local.tee 2
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 2
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 2
                    local.get 2
                    i32.load
                    i32.load offset=4
                    call_indirect (type 0)
                  end
                  i32.const 32
                  local.get 7
                  i32.sub
                  local.set 3
                  block  ;; label = @8
                    i32.const 1870404
                    i32.atomic.load8_u
                    i32.const 1
                    i32.and
                    br_if 0 (;@8;)
                    i32.const 1870404
                    call $fn_215
                    i32.eqz
                    br_if 0 (;@8;)
                    i32.const 1870396
                    i32.const 0
                    i32.store8
                    i32.const 1870388
                    i32.const 0
                    i32.store8
                    i32.const 1870380
                    i32.const 0
                    i32.store8
                    i32.const 1870372
                    i32.const 0
                    i32.store8
                    i32.const 1870364
                    i32.const 0
                    i32.store8
                    i32.const 1870356
                    i32.const 0
                    i32.store8
                    i32.const 1870348
                    i32.const 0
                    i32.store8
                    i32.const 1870340
                    i32.const 0
                    i32.store8
                    i32.const 1870332
                    i32.const 0
                    i32.store8
                    i32.const 1870324
                    i32.const 0
                    i32.store8
                    i32.const 1870316
                    i32.const 0
                    i32.store8
                    i32.const 1870308
                    i32.const 0
                    i32.store8
                    i32.const 1870300
                    i32.const 0
                    i32.store8
                    i32.const 1870292
                    i32.const 0
                    i32.store8
                    i32.const 1870284
                    i32.const 0
                    i32.store8
                    i32.const 1870276
                    i32.const 0
                    i32.store8
                    i32.const 1870268
                    i32.const 0
                    i32.store8
                    i32.const 1870260
                    i32.const 0
                    i32.store8
                    i32.const 1870252
                    i32.const 0
                    i32.store8
                    i32.const 1870244
                    i32.const 0
                    i32.store8
                    i32.const 1870236
                    i32.const 0
                    i32.store8
                    i32.const 1870228
                    i32.const 0
                    i32.store8
                    i32.const 1870220
                    i32.const 0
                    i32.store8
                    i32.const 1870212
                    i32.const 0
                    i32.store8
                    i32.const 1870204
                    i32.const 0
                    i32.store8
                    i32.const 1870404
                    i32.const 257
                    i32.store16 align=1
                  end
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 3
                        i32.const 3
                        i32.shl
                        i32.const 1870204
                        i32.add
                        local.tee 2
                        i32.atomic.load8_u
                        br_table 0 (;@10;) 1 (;@9;) 2 (;@8;) 1 (;@9;)
                      end
                      local.get 2
                      i32.const 0
                      i32.const 1
                      i32.atomic.rmw8.cmpxchg_u
                      br_if 0 (;@9;)
                      local.get 5
                      local.get 3
                      i32.store offset=112
                      local.get 5
                      i32.const 2728
                      i32.add
                      local.tee 3
                      i32.const 22273
                      local.get 5
                      i32.const 112
                      i32.add
                      call $fn_373
                      local.get 5
                      i32.const 2732
                      i32.add
                      local.get 5
                      i32.const 2724
                      i32.add
                      local.get 3
                      call $fn_234
                      local.tee 7
                      call $fn_234
                      local.set 3
                      local.get 5
                      i32.const 1664
                      i32.add
                      i64.const 0
                      i64.store
                      local.get 5
                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                      v128.store offset=1648 align=8
                      local.get 5
                      i32.const 2672
                      i32.add
                      local.get 3
                      local.get 5
                      i32.const 1648
                      i32.add
                      call $fn_460
                      local.get 3
                      call $fn_209
                      drop
                      local.get 7
                      call $fn_209
                      drop
                      local.get 5
                      i32.load offset=2672
                      local.set 3
                      local.get 5
                      i32.const 0
                      i32.store offset=2672
                      local.get 2
                      local.get 3
                      i32.store offset=4
                      local.get 5
                      i32.const 2676
                      i32.add
                      call $fn_209
                      drop
                      block  ;; label = @10
                        local.get 5
                        i32.load offset=2672
                        local.tee 3
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 3
                        i32.const -1
                        i32.atomic.rmw.add offset=4
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 3
                        local.get 3
                        i32.load
                        i32.load offset=8
                        call_indirect (type 0)
                      end
                      local.get 5
                      i32.const 2728
                      i32.add
                      call $fn_209
                      drop
                      local.get 2
                      i32.const 2
                      i32.atomic.store8
                      br 1 (;@8;)
                    end
                    loop  ;; label = @9
                      local.get 2
                      i32.atomic.load8_u
                      i32.const 2
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 2
                  i32.load offset=4
                  local.tee 2
                  call $fn_361
                  local.get 2
                  i32.load offset=40
                  local.get 2
                  i32.load offset=36
                  i32.sub
                  i32.const 24
                  i32.div_s
                  i32.add
                  call $fn_432
                  local.get 2
                  i32.const 1
                  i32.atomic.rmw.add offset=4
                  drop
                  local.get 5
                  local.get 2
                  i32.store offset=1648
                  local.get 4
                  f32.convert_i32_u
                  local.set 25
                  local.get 5
                  i32.const 1648
                  i32.add
                  i32.const 39579
                  i32.const 0
                  call $fn_447
                  local.set 2
                  block  ;; label = @8
                    local.get 5
                    i32.load offset=1648
                    local.tee 3
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 3
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 3
                    local.get 3
                    i32.load
                    i32.load offset=8
                    call_indirect (type 0)
                  end
                  local.get 2
                  local.get 9
                  i32.const 1
                  call $fn_801
                  local.get 2
                  local.get 25
                  f32.store offset=72 align=1
                  local.get 5
                  i32.const 624
                  i32.add
                  call $fn_246
                end
                local.get 1
                i32.load offset=4
                local.set 9
                local.get 15
                i32.load offset=108
                local.set 8
                block  ;; label = @7
                  i32.const 1870412
                  i32.atomic.load8_u
                  i32.const 1
                  i32.and
                  br_if 0 (;@7;)
                  i32.const 1870412
                  call $fn_215
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 5
                  i32.const 0
                  i32.store8 offset=626
                  local.get 5
                  i32.const 0
                  i32.store8 offset=635
                  local.get 5
                  i32.const 0
                  i32.store16 offset=624
                  local.get 5
                  i32.const 1663
                  i32.add
                  i32.const 0
                  i32.store8
                  local.get 5
                  i64.const 0
                  i64.store offset=627 align=1
                  local.get 5
                  i32.const 1656
                  i32.add
                  local.get 5
                  i32.load offset=631 align=1
                  i32.store align=1
                  local.get 5
                  i32.const 0
                  i32.store16 offset=1661 align=1
                  local.get 5
                  i32.const 0
                  i32.store8 offset=1648
                  local.get 5
                  local.get 5
                  i64.load offset=624 align=2
                  i64.store offset=1649 align=1
                  local.get 5
                  i64.const 0
                  i64.store offset=1664
                  local.get 5
                  i32.const 1
                  i32.store8 offset=1660
                  local.get 5
                  i32.const 368
                  i32.add
                  local.get 5
                  i32.const 2672
                  i32.add
                  i32.const 13905
                  call $fn_236
                  local.tee 3
                  local.get 5
                  i32.const 1648
                  i32.add
                  call $fn_720
                  local.get 3
                  call $fn_209
                  drop
                  local.get 5
                  i32.load offset=368
                  local.tee 4
                  i32.eqz
                  br_if 6 (;@1;)
                  local.get 5
                  i32.const 0
                  i32.store offset=368
                  local.get 5
                  i32.const 372
                  i32.add
                  call $fn_209
                  drop
                  block  ;; label = @8
                    local.get 5
                    i32.load offset=368
                    local.tee 3
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 3
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 3
                    local.get 3
                    i32.load
                    i32.load offset=8
                    call_indirect (type 0)
                  end
                  i32.const 1870408
                  local.get 4
                  i32.store
                  i32.const 1870412
                  i32.const 257
                  i32.store16 align=1
                end
                local.get 0
                i32.load8_u offset=148
                local.set 4
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 0
                    i32.load8_u offset=149
                    local.tee 7
                    i32.const 2
                    i32.sub
                    i32.const 6
                    i32.lt_u
                    br_if 0 (;@8;)
                    local.get 7
                    i32.const 9
                    i32.sub
                    i32.const 1
                    i32.le_u
                    br_if 0 (;@8;)
                    local.get 2
                    local.set 3
                    br 1 (;@7;)
                  end
                  i32.const 1870408
                  i32.load
                  local.tee 3
                  call $fn_361
                  local.get 3
                  i32.load offset=40
                  local.get 3
                  i32.load offset=36
                  i32.sub
                  i32.const 24
                  i32.div_s
                  i32.add
                  call $fn_432
                  local.get 3
                  i32.const 1
                  i32.atomic.rmw.add offset=4
                  drop
                  local.get 5
                  local.get 3
                  i32.store offset=1648
                  local.get 14
                  i32.eqz
                  local.get 4
                  i32.and
                  local.set 10
                  local.get 5
                  i32.const 1648
                  i32.add
                  i32.const 72564
                  i32.const 3
                  call $fn_447
                  local.set 3
                  block  ;; label = @8
                    local.get 5
                    i32.load offset=1648
                    local.tee 4
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 4
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 4
                    local.get 4
                    i32.load
                    i32.load offset=8
                    call_indirect (type 0)
                  end
                  local.get 3
                  i32.load offset=52
                  local.get 3
                  i32.const 72
                  i32.add
                  i32.add
                  local.tee 4
                  i32.const 1
                  i32.store8
                  local.get 3
                  local.get 7
                  i32.store offset=72 align=1
                  local.get 4
                  i32.const 1
                  i32.store8 offset=1
                  local.get 3
                  local.get 10
                  i32.store offset=76 align=1
                  local.get 3
                  local.get 2
                  call $fn_1164
                  i32.const 0
                  local.set 4
                end
                local.get 3
                local.get 8
                i32.const 3
                i32.const 2
                i32.const 3
                local.get 4
                i32.const 1
                i32.and
                select
                local.get 14
                select
                block (result i32)  ;; label = @7
                  local.get 9
                  i32.load
                  local.tee 2
                  if  ;; label = @8
                    local.get 2
                    br 1 (;@7;)
                  end
                  call $fn_508
                end
                i32.const 3
                i32.const 2
                local.get 14
                select
                call $fn_1275
                local.set 2
                br 2 (;@4;)
              end
              local.get 5
              i32.const 624
              i32.add
              call $fn_246
            end
            local.get 15
            i32.load offset=108
            local.set 22
            local.get 1
            i32.load offset=4
            i32.load
            local.set 6
            block  ;; label = @5
              i32.const 1870448
              i32.atomic.load8_u
              i32.const 1
              i32.and
              br_if 0 (;@5;)
              i32.const 1870448
              call $fn_215
              i32.eqz
              br_if 0 (;@5;)
              i32.const 1870436
              i32.const 256
              i32.store
              i32.const 1870432
              i32.const 32
              i32.store
              i32.const 1870420
              i32.const 0
              i32.store8
              i32.const 1870416
              i32.const 1
              i32.store
              i32.const 1870424
              i64.const 0
              i64.store align=4
              i32.const 1870440
              i64.const 0
              i64.store align=4
              i32.const 1870448
              i32.const 257
              i32.store16 align=1
            end
            i32.const 4
            local.set 3
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  i32.load offset=4
                  i32.load offset=8
                  br_table 2 (;@5;) 2 (;@5;) 2 (;@5;) 2 (;@5;) 2 (;@5;) 2 (;@5;) 2 (;@5;) 2 (;@5;) 2 (;@5;) 2 (;@5;) 2 (;@5;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 2 (;@5;) 2 (;@5;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 2 (;@5;) 1 (;@6;) 2 (;@5;) 2 (;@5;) 2 (;@5;) 2 (;@5;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 2 (;@5;) 2 (;@5;) 0 (;@7;)
                end
                unreachable
              end
              local.get 5
              i32.const 1648
              i32.add
              local.tee 2
              local.get 1
              i32.load
              i32.load offset=4
              i32.load offset=8
              i32.load offset=120
              i32.const 18
              i32.const 0
              call $fn_553
              i32.const 16
              i32.const 4
              local.get 5
              i32.load8_u offset=1744
              select
              local.set 3
              local.get 2
              i32.load8_u offset=80
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 2
                local.get 2
                i32.load
                i32.load
                call_indirect (type 1)
                drop
              end
              local.get 2
              i32.const 0
              i32.store8 offset=80
            end
            i32.const 2
            i32.const 3
            local.get 18
            i32.load8_u
            select
            local.set 10
            local.get 5
            i32.const 624
            i32.add
            local.tee 4
            i32.const 0
            i32.store offset=8
            local.get 4
            i64.const 0
            i64.store align=4
            local.get 4
            i64.const 0
            i64.store offset=16 align=4
            local.get 4
            i32.const 0
            i32.store offset=12
            local.get 4
            i64.const 0
            i64.store offset=24 align=4
            i32.const 0
            local.set 11
            global.get 0
            i32.const 288
            i32.sub
            local.tee 8
            global.set 0
            local.get 8
            block (result i32)  ;; label = @5
              local.get 13
              local.get 13
              i32.const 4
              i32.shl
              local.tee 2
              i32.const 2
              i32.shr_u
              i32.add
              i32.const 2
              i32.const 0
              local.get 6
              select
              i32.add
              i32.const 4
              i32.add
              local.tee 12
              i32.const 65
              i32.ge_u
              if  ;; label = @6
                local.get 12
                i32.const 4
                call $fn_277
                br 1 (;@5;)
              end
              local.get 8
              i32.const 32
              i32.add
              i32.const 0
              local.get 12
              select
            end
            local.tee 7
            i32.store offset=28
            local.get 7
            local.get 13
            i32.store
            local.get 7
            i32.const 4
            i32.add
            local.set 9
            local.get 2
            if  ;; label = @5
              local.get 9
              local.get 17
              local.get 2
              memory.copy
            end
            local.get 3
            local.set 7
            local.get 2
            local.get 9
            i32.add
            local.set 3
            block  ;; label = @5
              local.get 13
              i32.const 3
              i32.lt_s
              if  ;; label = @6
                local.get 3
                local.set 2
                br 1 (;@5;)
              end
              block  ;; label = @6
                local.get 13
                i32.const 2
                i32.sub
                local.tee 20
                i32.const 4
                i32.lt_u
                if  ;; label = @7
                  local.get 3
                  local.set 2
                  i32.const 1
                  local.set 9
                  br 1 (;@6;)
                end
                local.get 16
                i32.const 4
                i32.add
                local.set 23
                local.get 20
                i32.const -4
                i32.and
                local.tee 21
                i32.const 1
                i32.or
                local.set 9
                local.get 3
                local.get 21
                i32.const 2
                i32.shl
                i32.add
                local.set 2
                loop  ;; label = @7
                  local.get 3
                  local.get 11
                  i32.const 2
                  i32.shl
                  local.tee 24
                  i32.add
                  local.get 23
                  local.get 24
                  i32.add
                  v128.load align=4
                  v128.store align=4
                  local.get 11
                  i32.const 4
                  i32.add
                  local.tee 11
                  local.get 21
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 20
                local.get 21
                i32.eq
                br_if 1 (;@5;)
              end
              loop  ;; label = @6
                local.get 2
                local.get 16
                local.get 9
                i32.const 2
                i32.shl
                i32.add
                i32.load
                i32.store
                local.get 2
                i32.const 4
                i32.add
                local.set 2
                local.get 9
                local.get 20
                i32.eq
                local.get 9
                i32.const 1
                i32.add
                local.set 9
                i32.eqz
                br_if 0 (;@6;)
              end
            end
            local.get 2
            local.get 7
            i32.store offset=4
            local.get 2
            local.get 10
            i32.store
            local.get 2
            local.get 18
            i32.load8_u
            i32.store offset=8
            local.get 2
            local.get 18
            i32.load8_u offset=1
            i32.store offset=12
            local.get 2
            local.get 18
            i32.load8_u offset=2
            i32.store offset=16
            local.get 6
            if  ;; label = @5
              local.get 2
              local.get 6
              i32.load offset=8
              i32.store offset=20
              local.get 2
              local.get 6
              i32.load offset=4
              i32.store offset=24
            end
            i32.const 1870416
            i32.const 1
            i32.atomic.rmw.sub
            i32.const 0
            i32.le_s
            if  ;; label = @5
              i32.const 1870416
              call $fn_253
            end
            local.get 4
            local.set 3
            local.get 12
            i32.const 2
            i32.shl
            local.set 2
            block  ;; label = @5
              i32.const 1870440
              i32.load
              local.tee 9
              if  ;; label = @6
                local.get 8
                i32.load offset=28
                local.set 4
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 9
                    i32.load offset=12
                    local.get 2
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 9
                    i32.load offset=8
                    local.get 4
                    local.get 2
                    call $fn_219
                    br_if 0 (;@8;)
                    local.get 3
                    if  ;; label = @9
                      local.get 3
                      local.get 9
                      i32.const 16
                      i32.add
                      call $fn_2016
                    end
                    local.get 9
                    i32.load offset=4
                    local.set 2
                    block  ;; label = @9
                      local.get 9
                      i32.load
                      local.tee 4
                      if  ;; label = @10
                        local.get 4
                        local.get 2
                        i32.store offset=4
                        br 1 (;@9;)
                      end
                      i32.const 1870440
                      local.get 2
                      i32.store
                    end
                    block  ;; label = @9
                      local.get 2
                      if  ;; label = @10
                        local.get 2
                        local.get 4
                        i32.store
                        br 1 (;@9;)
                      end
                      i32.const 1870444
                      local.get 4
                      i32.store
                    end
                    local.get 9
                    i32.const 0
                    i32.store
                    local.get 9
                    i32.const 1870440
                    i32.load
                    local.tee 2
                    i32.store offset=4
                    local.get 2
                    if  ;; label = @9
                      local.get 2
                      local.get 9
                      i32.store
                      i32.const 1870440
                      local.get 9
                      i32.store
                      br 4 (;@5;)
                    end
                    i32.const 1870444
                    local.get 9
                    i32.store
                    i32.const 1870440
                    local.get 9
                    i32.store
                    br 3 (;@5;)
                  end
                  local.get 9
                  i32.load offset=4
                  local.tee 9
                  br_if 0 (;@7;)
                end
              end
              local.get 8
              i32.const 8
              i32.add
              local.tee 11
              i32.const 1870436
              i32.load
              i32.const 1
              local.get 7
              local.get 10
              call $via_image_encode_to_bytes_560
              local.get 3
              local.get 11
              call $fn_1204
              global.get 0
              i32.const 128
              i32.sub
              local.tee 7
              global.set 0
              local.get 7
              i32.const 56
              i32.add
              local.tee 4
              local.get 7
              i32.const 112
              i32.add
              i32.const 0
              i32.const 0
              i32.const 0
              call $fn_375
              local.tee 9
              i32.store
              local.get 4
              i64.const 17179869184
              i64.store offset=48 align=4
              local.get 4
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=4 align=4
              local.get 4
              local.get 4
              i32.const 20
              i32.add
              i32.store offset=44
              local.get 3
              i32.load offset=4
              local.set 12
              local.get 7
              i32.const 0
              i32.store offset=52
              local.get 7
              local.get 12
              i32.store offset=48
              local.get 4
              i32.const 17
              i32.const 0
              call $via_image_encode_to_bytes_227
              local.get 3
              i32.load offset=24
              local.set 12
              local.get 7
              i64.const 69784829952
              i64.store offset=32
              local.get 7
              v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
              v128.store offset=16
              local.get 7
              v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
              v128.store
              local.get 7
              f32.const 0x1p+0 (;=1;)
              local.get 12
              f32.convert_i32_s
              f32.div
              f32.const 0x1p+0 (;=1;)
              call $fn_462
              local.get 4
              local.get 9
              local.get 7
              call $fn_2696
              local.get 4
              local.get 9
              local.get 17
              local.get 16
              local.get 13
              call $fn_5527
              local.get 4
              local.get 9
              local.get 14
              local.get 18
              local.get 22
              local.get 6
              call $fn_3450
              local.get 4
              local.get 3
              i32.load offset=16
              local.get 7
              i32.const 48
              i32.add
              call $via_image_encode_to_bytes_1252
              local.get 4
              local.get 3
              i32.load offset=24
              i32.const 1
              call $via_image_encode_to_bytes_1054
              local.get 4
              i32.load8_u offset=52
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 4
                i32.load offset=44
                call $free_if_nonzero_208
              end
              local.get 9
              call $fn_280
              drop
              local.get 7
              i32.const 128
              i32.add
              global.set 0
              local.get 3
              i32.load
              local.tee 4
              if  ;; label = @6
                local.get 4
                i32.const 2
                i32.store8 offset=85
              end
              local.get 8
              i32.load offset=28
              local.set 6
              i32.const 1870428
              i32.load
              i32.const 1870432
              i32.load
              i32.eq
              if  ;; label = @6
                i32.const 1870444
                i32.load
                local.tee 4
                i32.load offset=4
                local.set 7
                block  ;; label = @7
                  local.get 4
                  i32.load
                  local.tee 9
                  if  ;; label = @8
                    local.get 9
                    local.get 7
                    i32.store offset=4
                    br 1 (;@7;)
                  end
                  i32.const 1870440
                  local.get 7
                  i32.store
                end
                block  ;; label = @7
                  local.get 7
                  if  ;; label = @8
                    local.get 7
                    local.get 9
                    i32.store
                    br 1 (;@7;)
                  end
                  i32.const 1870444
                  local.get 9
                  i32.store
                end
                local.get 4
                i32.const 16
                i32.add
                call $fn_246
                local.get 4
                i32.load offset=8
                local.set 7
                local.get 4
                i32.const 0
                i32.store offset=8
                local.get 7
                if  ;; label = @7
                  local.get 7
                  call $free_if_nonzero_208
                end
                local.get 4
                call $free
                i32.const 1870428
                i32.const 1870428
                i32.load
                i32.const 1
                i32.sub
                i32.store
              end
              i32.const 48
              call $allocate_or_abort_207
              local.tee 4
              i64.const 0
              i64.store align=4
              local.get 2
              i32.const 2
              call $fn_313
              local.set 7
              local.get 4
              local.get 2
              i32.store offset=12
              local.get 4
              local.get 7
              i32.store offset=8
              local.get 4
              i32.const 16
              i32.add
              local.get 3
              call $fn_320
              drop
              local.get 2
              if  ;; label = @6
                local.get 4
                i32.load offset=8
                local.get 6
                local.get 2
                memory.copy
              end
              local.get 4
              i32.const 0
              i32.store
              local.get 4
              i32.const 1870440
              i32.load
              local.tee 2
              i32.store offset=4
              block  ;; label = @6
                local.get 2
                if  ;; label = @7
                  local.get 2
                  local.get 4
                  i32.store
                  br 1 (;@6;)
                end
                i32.const 1870444
                local.get 4
                i32.store
              end
              i32.const 1870440
              local.get 4
              i32.store
              i32.const 1870428
              i32.const 1870428
              i32.load
              i32.const 1
              i32.add
              i32.store
              local.get 11
              call $fn_211
              drop
            end
            i32.const 1870416
            i32.const 1
            i32.atomic.rmw.add
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              i32.const 1870416
              i32.const 1
              call $fn_255
            end
            local.get 8
            i32.load offset=28
            local.tee 2
            local.get 8
            i32.const 32
            i32.add
            i32.ne
            if  ;; label = @5
              local.get 2
              call $free_if_nonzero_208
            end
            local.get 8
            i32.const 288
            i32.add
            global.set 0
            local.get 1
            i32.load
            i32.load offset=4
            local.set 4
            local.get 5
            i32.const 1648
            i32.add
            local.get 5
            i32.const 368
            i32.add
            local.get 3
            call $fn_320
            local.tee 7
            call $fn_320
            local.tee 2
            i32.const 0
            i32.store offset=32
            local.get 5
            i32.const 21
            i32.store offset=2700
            local.get 5
            i32.const 39651
            i32.store offset=2696
            local.get 5
            local.get 5
            i64.load offset=2696 align=4
            i64.store offset=104
            local.get 5
            i32.const 2672
            i32.add
            local.get 4
            local.get 2
            i32.const 0
            call $fn_1591
            local.get 5
            i32.const 2712
            i32.add
            local.get 5
            i32.const 2680
            i32.add
            i32.load16_u
            i32.store16
            local.get 5
            local.get 5
            i32.load offset=2676
            i32.store offset=2708
            local.get 5
            i32.load offset=2672
            local.set 4
            local.get 5
            i32.const 0
            i32.store offset=2672
            local.get 2
            i32.load offset=32
            local.tee 9
            if  ;; label = @5
              local.get 9
              i32.const 0
              call $via_image_make_copy_with_default_mipmaps_287
            end
            local.get 2
            call $fn_246
            local.get 7
            call $fn_246
            block  ;; label = @5
              local.get 4
              i32.eqz
              if  ;; label = @6
                i32.const 0
                local.set 2
                i32.const 107591
                i32.const 0
                call $fn_423
                br 1 (;@5;)
              end
              local.get 4
              i32.load offset=120
              local.set 2
              local.get 5
              i64.const 69784829952
              i64.store offset=1680
              local.get 5
              v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
              v128.store offset=1664
              local.get 5
              v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
              v128.store offset=1648
              local.get 5
              i32.const 1648
              i32.add
              local.tee 7
              local.get 2
              f32.convert_i32_s
              f32.const 0x1p+0 (;=1;)
              call $fn_462
              local.get 5
              i32.const 2680
              i32.add
              local.get 5
              i32.const 2712
              i32.add
              i32.load16_u
              i32.store16
              local.get 5
              local.get 4
              i32.store offset=2672
              local.get 5
              local.get 5
              i32.load offset=2708
              i32.store offset=2676
              local.get 5
              i32.const 2672
              i32.add
              local.get 10
              local.get 7
              i32.const 1
              call $fn_535
              local.set 2
              local.get 5
              i32.load offset=2672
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
              local.get 4
              i32.load
              i32.load offset=4
              call_indirect (type 0)
            end
            local.get 3
            call $fn_246
          end
          i32.const 0
          local.set 4
          block  ;; label = @4
            local.get 2
            if  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 0
                        i32.load offset=48
                        br_table 2 (;@8;) 0 (;@10;) 1 (;@9;) 3 (;@7;) 4 (;@6;)
                      end
                      i32.const 0
                      local.set 3
                      local.get 1
                      local.get 2
                      local.get 19
                      i32.const 0
                      local.get 14
                      call $fn_6136
                      local.set 4
                      br 5 (;@4;)
                    end
                    i32.const 0
                    local.set 3
                    local.get 1
                    local.get 2
                    local.get 19
                    i32.const 1
                    local.get 14
                    call $fn_6136
                    local.set 4
                    br 4 (;@4;)
                  end
                  local.get 5
                  local.get 17
                  v128.load align=4
                  v128.store offset=624
                  local.get 5
                  local.get 17
                  local.get 13
                  i32.const 4
                  i32.shl
                  i32.add
                  i32.const 16
                  i32.sub
                  v128.load align=4
                  v128.store offset=640
                  i32.const 0
                  local.set 3
                  local.get 5
                  i32.const 1648
                  i32.add
                  local.tee 0
                  local.get 5
                  i32.const 368
                  i32.add
                  i32.const 0
                  i32.const 0
                  i32.const 0
                  call $fn_375
                  local.tee 7
                  i32.store
                  local.get 0
                  i64.const 17179869184
                  i64.store offset=48 align=4
                  local.get 0
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=4 align=4
                  local.get 0
                  local.get 0
                  i32.const 20
                  i32.add
                  i32.store offset=44
                  local.get 5
                  i32.const 0
                  i32.store offset=2676
                  local.get 5
                  local.get 5
                  i32.const 624
                  i32.add
                  i32.store offset=2672
                  local.get 0
                  i32.const 150
                  local.get 5
                  i32.const 2672
                  i32.add
                  local.tee 4
                  call $via_image_encode_to_bytes_227
                  local.get 0
                  local.get 7
                  local.get 14
                  local.get 18
                  local.get 15
                  i32.load offset=108
                  local.get 1
                  i32.load offset=4
                  i32.load
                  call $fn_3450
                  local.get 0
                  i32.const 152
                  local.get 4
                  call $via_image_encode_to_bytes_227
                  local.get 0
                  i32.const 2
                  i32.const 1
                  call $via_image_encode_to_bytes_1054
                  local.get 5
                  local.get 5
                  v128.load offset=624
                  v128.store offset=16 align=8
                  local.get 5
                  local.get 5
                  v128.load offset=640
                  v128.store align=8
                  local.get 2
                  local.get 19
                  local.get 5
                  i32.const 16
                  i32.add
                  local.get 5
                  local.get 14
                  call $fn_6135
                  local.set 4
                  local.get 0
                  i32.load8_u offset=52
                  i32.const 1
                  i32.and
                  if  ;; label = @8
                    local.get 0
                    i32.load offset=44
                    call $free_if_nonzero_208
                  end
                  local.get 7
                  call $fn_280
                  drop
                  br 3 (;@4;)
                end
                local.get 5
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=48 align=8
                local.get 5
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=32 align=8
                i32.const 0
                local.set 3
                local.get 2
                local.get 19
                local.get 5
                i32.const 48
                i32.add
                local.get 5
                i32.const 32
                i32.add
                i32.const 0
                call $fn_6135
                local.set 4
                br 2 (;@4;)
              end
              local.get 2
              local.get 2
              i32.load
              i32.load offset=4
              call_indirect (type 0)
            end
            local.get 19
            local.set 3
          end
          block  ;; label = @4
            local.get 15
            i32.load offset=108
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
            call $free
          end
          local.get 15
          i32.load8_u offset=100
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 15
            i32.load offset=92
            call $free_if_nonzero_208
          end
          local.get 15
          i32.load8_u offset=72
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 15
            i32.load offset=64
            call $free_if_nonzero_208
          end
          local.get 3
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 3
        local.get 3
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 5
      i32.const 2736
      i32.add
      global.set 0
      local.get 4
      return
    end
    local.get 5
    i32.const 219
    i32.store offset=68
    local.get 5
    i32.const 56062
    i32.store offset=64
    local.get 5
    local.get 5
    i32.load offset=372
    i32.const 8
    i32.add
    i32.store offset=72
    i32.const 121689
    local.get 5
    i32.const -64
    i32.sub
    call $fn_231
    unreachable)
  ;; Function 2744
  ;; Public source: skgpu::TAsyncReadResult<GrGpuBuffer, GrDirectContext::DirectContextID, skgpu::ganesh::SurfaceContext::PixelTransferResult>::addTransferResult(skgpu::ganesh::SurfaceContext::PixelTransferResult const&, SkISize, unsigned long, skgpu::TClientMappedBufferManager<GrGpuBuffer, GrDirectContext::DirectContextID>*) | src/gpu/ganesh/SurfaceContext.cpp | match: likely
  (func $fn_2744 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load
        call $fn_1279
        local.tee 7
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=32
        if  ;; label = @3
          local.get 5
          i32.const 20
          i32.add
          i32.const 0
          local.get 2
          i32.load offset=4
          local.get 3
          i32.mul
          call $fn_395
          local.get 5
          local.get 5
          i32.load offset=20
          i32.load offset=12
          i32.store offset=32
          local.get 5
          local.get 7
          i32.store offset=24
          local.get 1
          i32.load offset=32
          local.tee 2
          i32.eqz
          br_if 2 (;@1;)
          local.get 2
          local.get 5
          i32.const 32
          i32.add
          local.get 5
          i32.const 24
          i32.add
          local.get 2
          i32.load
          i32.load offset=24
          call_indirect (type 4)
          local.get 5
          i32.load offset=20
          local.set 2
          local.get 5
          i32.const 0
          i32.store offset=20
          local.get 0
          i32.const 52
          i32.add
          local.set 6
          block  ;; label = @4
            local.get 0
            i32.load offset=56
            local.tee 4
            local.get 0
            i32.load offset=60
            i32.const 1
            i32.shr_u
            i32.lt_s
            if  ;; label = @5
              local.get 6
              i32.load
              local.get 4
              i32.const 12
              i32.mul
              i32.add
              local.tee 6
              local.get 3
              i32.store offset=8
              local.get 6
              i32.const 0
              i32.store offset=4
              local.get 6
              local.get 2
              i32.store
              br 1 (;@4;)
            end
            local.get 4
            i32.const 357913941
            i32.ge_u
            if  ;; label = @5
              call $fn_230
              local.get 0
              i32.load offset=56
              local.set 4
            end
            local.get 5
            i64.const 357913941
            i64.store offset=40
            local.get 5
            i32.const 12
            i32.store offset=32
            local.get 5
            i32.const 24
            i32.add
            local.get 5
            i32.const 32
            i32.add
            local.get 4
            i32.const 1
            i32.add
            f64.const 0x1.8p+0 (;=1.5;)
            call $fn_220
            local.get 5
            i32.load offset=24
            local.get 0
            i32.load offset=56
            i32.const 12
            i32.mul
            i32.add
            local.tee 4
            local.get 3
            i32.store offset=8
            local.get 4
            i32.const 0
            i32.store offset=4
            local.get 4
            local.get 2
            i32.store
            local.get 5
            local.get 5
            i64.load offset=24
            local.tee 9
            i64.store offset=32
            local.get 5
            local.get 9
            i64.store offset=8
            local.get 6
            local.get 5
            i32.const 8
            i32.add
            call $fn_2747
            local.get 0
            i32.load offset=56
            local.set 4
          end
          local.get 0
          local.get 4
          i32.const 1
          i32.add
          i32.store offset=56
          local.get 1
          i32.load
          local.tee 0
          i32.load offset=112
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load offset=156
            i32.const 4
            i32.ne
            local.get 0
            i32.load
            i32.load offset=64
            call_indirect (type 2)
            local.get 0
            i32.const 0
            i32.store offset=144
          end
          local.get 5
          i32.load offset=20
          local.tee 0
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=4
          local.tee 1
          if  ;; label = @4
            local.get 0
            i32.load offset=12
            local.get 0
            i32.load offset=8
            local.get 1
            call_indirect (type 2)
          end
          local.get 0
          call $free
          br 1 (;@2;)
        end
        local.get 1
        i32.load
        local.tee 6
        if (result i32)  ;; label = @3
          local.get 6
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
          local.get 1
          i32.load
        else
          i32.const 0
        end
        local.set 2
        local.get 4
        i32.load offset=28
        local.set 8
        i32.const 8
        call $allocate_or_abort_207
        local.tee 1
        local.get 6
        i32.store offset=4
        local.get 1
        local.get 8
        i32.store
        local.get 4
        local.get 1
        i32.store offset=28
        local.get 2
        if  ;; label = @3
          local.get 2
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 0
        i32.const 52
        i32.add
        local.set 4
        block  ;; label = @3
          local.get 0
          i32.load offset=56
          local.tee 1
          local.get 0
          i32.load offset=60
          i32.const 1
          i32.shr_u
          i32.lt_s
          if  ;; label = @4
            local.get 4
            i32.load
            local.get 1
            i32.const 12
            i32.mul
            i32.add
            local.tee 4
            local.get 3
            i32.store offset=8
            local.get 4
            local.get 2
            i32.store offset=4
            local.get 4
            i32.const 0
            i32.store
            br 1 (;@3;)
          end
          local.get 1
          i32.const 357913941
          i32.ge_u
          if  ;; label = @4
            call $fn_230
            local.get 0
            i32.load offset=56
            local.set 1
          end
          local.get 5
          i64.const 357913941
          i64.store offset=40
          local.get 5
          i32.const 12
          i32.store offset=32
          local.get 5
          i32.const 24
          i32.add
          local.get 5
          i32.const 32
          i32.add
          local.get 1
          i32.const 1
          i32.add
          f64.const 0x1.8p+0 (;=1.5;)
          call $fn_220
          local.get 5
          i32.load offset=24
          local.get 0
          i32.load offset=56
          i32.const 12
          i32.mul
          i32.add
          local.tee 1
          local.get 3
          i32.store offset=8
          local.get 1
          local.get 2
          i32.store offset=4
          local.get 1
          i32.const 0
          i32.store
          local.get 5
          local.get 5
          i64.load offset=24
          local.tee 9
          i64.store offset=32
          local.get 5
          local.get 9
          i64.store
          local.get 4
          local.get 5
          call $fn_2747
          local.get 0
          i32.load offset=56
          local.set 1
        end
        local.get 0
        local.get 1
        i32.const 1
        i32.add
        i32.store offset=56
      end
      local.get 5
      i32.const 48
      i32.add
      global.set 0
      local.get 7
      i32.const 0
      i32.ne
      return
    end
    call $fn_237
    unreachable)
  ;; Function 2745
  (func $fn_2745 (type 2) (param i32 i32)
    (local i32 i32 i32)
    local.get 1
    i32.load
    local.set 3
    local.get 1
    i32.const 0
    i32.store
    local.get 0
    i32.load
    local.set 2
    local.get 0
    local.get 3
    i32.store
    block  ;; label = @1
      local.get 2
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
    local.get 1
    i32.load offset=4
    i32.store offset=4
    local.get 1
    i32.load offset=8
    local.set 3
    local.get 1
    i32.const 0
    i32.store offset=8
    local.get 0
    i32.load offset=8
    local.set 2
    local.get 0
    local.get 3
    i32.store offset=8
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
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
    local.get 0
    i32.load offset=32
    local.set 2
    local.get 0
    i32.const 0
    i32.store offset=32
    i32.const 16
    local.set 3
    block  ;; label = @1
      local.get 0
      i32.const 16
      i32.add
      local.tee 4
      local.get 2
      i32.ne
      if  ;; label = @2
        i32.const 20
        local.set 3
        local.get 2
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 2
      local.get 2
      i32.load
      local.get 3
      i32.add
      i32.load
      call_indirect (type 0)
    end
    local.get 1
    i32.load offset=32
    local.tee 2
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=32
      return
    end
    local.get 1
    i32.const 16
    i32.add
    local.get 2
    i32.eq
    if  ;; label = @1
      local.get 0
      local.get 4
      i32.store offset=32
      local.get 1
      i32.load offset=32
      local.tee 0
      local.get 4
      local.get 0
      i32.load
      i32.load offset=12
      call_indirect (type 2)
      return
    end
    local.get 0
    local.get 2
    i32.store offset=32
    local.get 1
    i32.const 0
    i32.store offset=32)
  ;; Function 2746
  (func $fn_2746 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.const 52
    i32.add
    local.set 5
    block  ;; label = @1
      local.get 0
      i32.load offset=56
      local.tee 4
      local.get 0
      i32.load offset=60
      i32.const 1
      i32.shr_u
      i32.lt_s
      if  ;; label = @2
        local.get 1
        i32.load
        local.set 6
        local.get 5
        i32.load
        local.get 1
        i32.const 0
        i32.store
        local.get 4
        i32.const 12
        i32.mul
        i32.add
        local.tee 1
        local.get 2
        i32.store offset=8
        local.get 1
        i32.const 0
        i32.store offset=4
        local.get 1
        local.get 6
        i32.store
        br 1 (;@1;)
      end
      local.get 4
      i32.const 357913941
      i32.ge_u
      if  ;; label = @2
        call $fn_230
        local.get 0
        i32.load offset=56
        local.set 4
      end
      local.get 3
      i64.const 357913941
      i64.store offset=24
      local.get 3
      i32.const 12
      i32.store offset=16
      local.get 3
      i32.const 8
      i32.add
      local.get 3
      i32.const 16
      i32.add
      local.get 4
      i32.const 1
      i32.add
      f64.const 0x1.8p+0 (;=1.5;)
      call $fn_220
      local.get 1
      i32.load
      local.set 4
      local.get 0
      i32.load offset=56
      local.set 6
      local.get 3
      i32.load offset=8
      local.get 1
      i32.const 0
      i32.store
      local.get 6
      i32.const 12
      i32.mul
      i32.add
      local.tee 1
      local.get 2
      i32.store offset=8
      local.get 1
      i32.const 0
      i32.store offset=4
      local.get 1
      local.get 4
      i32.store
      local.get 3
      local.get 3
      i64.load offset=8
      local.tee 8
      i64.store offset=16
      local.get 3
      local.get 8
      i64.store
      local.get 5
      local.get 3
      call $fn_2747
      local.get 0
      i32.load offset=56
      local.set 4
    end
    local.get 0
    local.get 4
    i32.const 1
    i32.add
    i32.store offset=56
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 2747
  ;; Public source: skia_private::TArray<skgpu::TAsyncReadResult<GrGpuBuffer, GrDirectContext::DirectContextID, skgpu::ganesh::SurfaceContext::PixelTransferResult>::Plane, false>::installDataAndUpdateCapacity(SkSpan<std::byte, 4294967295ul>) | src/gpu/ganesh/SurfaceContext.cpp | match: likely
  (func $fn_2747 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i64)
    local.get 0
    i32.load offset=4
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      i32.load
      local.set 6
      loop  ;; label = @2
        local.get 5
        i32.const 12
        i32.mul
        local.tee 3
        local.get 0
        i32.load
        i32.add
        local.tee 2
        i32.load
        local.set 4
        local.get 2
        i32.const 0
        i32.store
        local.get 3
        local.get 6
        i32.add
        local.tee 3
        local.get 4
        i32.store
        local.get 2
        i32.load offset=4
        local.set 4
        local.get 2
        i32.const 0
        i32.store offset=4
        local.get 3
        local.get 4
        i32.store offset=4
        local.get 3
        local.get 2
        i32.load offset=8
        i32.store offset=8
        block  ;; label = @3
          local.get 2
          i32.load offset=4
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
          call $fn_241
        end
        block  ;; label = @3
          local.get 2
          i32.load
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=4
          local.tee 3
          if  ;; label = @4
            local.get 2
            i32.load offset=12
            local.get 2
            i32.load offset=8
            local.get 3
            call_indirect (type 2)
          end
          local.get 2
          call $free
        end
        local.get 5
        i32.const 1
        i32.add
        local.tee 5
        local.get 0
        i32.load offset=4
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=8
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load
      call $free_if_nonzero_208
    end
    local.get 0
    local.get 1
    i64.load align=4
    local.tee 7
    i64.store32
    local.get 0
    local.get 7
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    i32.const 12
    i32.div_u
    i32.const 1
    i32.shl
    i32.const 1
    i32.or
    i32.store offset=8)
  ;; Function 2748
  (func $fn_2748 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 v128)
    global.get 0
    i32.const 432
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 2
      i32.load offset=8
      local.tee 7
      i64.extend_i32_s
      local.get 2
      i32.load
      local.tee 10
      i64.extend_i32_s
      i64.sub
      local.tee 21
      i64.const 0
      i64.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=12
      local.tee 13
      i64.extend_i32_s
      local.get 2
      i32.load offset=4
      local.tee 9
      i64.extend_i32_s
      i64.sub
      local.tee 22
      i64.const 0
      i64.le_s
      br_if 0 (;@1;)
      local.get 21
      local.get 22
      i64.or
      i64.const 2147483647
      i64.gt_u
      br_if 0 (;@1;)
      local.get 7
      local.get 1
      i32.load offset=8
      i64.load offset=120
      local.tee 21
      i32.wrap_i64
      i32.gt_s
      br_if 0 (;@1;)
      local.get 9
      local.get 10
      i32.or
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 21
      i64.const 32
      i64.shr_s
      local.tee 22
      i64.const 0
      i64.le_s
      br_if 0 (;@1;)
      local.get 21
      i64.extend32_s
      local.tee 23
      i64.const 0
      i64.le_s
      br_if 0 (;@1;)
      local.get 22
      local.get 23
      i64.or
      i64.const 2147483647
      i64.gt_u
      br_if 0 (;@1;)
      local.get 13
      local.get 21
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      i32.gt_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load offset=8
        local.tee 8
        if (result i32)  ;; label = @3
          local.get 8
          local.get 8
          i32.load
          i32.load offset=20
          call_indirect (type 1)
        else
          i32.const 0
        end
        local.tee 8
        i32.eqz
        br_if 0 (;@2;)
        local.get 8
        i32.load8_u offset=6
        i32.eqz
        br_if 0 (;@2;)
        i32.const 0
        local.set 8
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=8
      local.tee 8
      i32.load8_u offset=12
      i32.const 8
      i32.and
      if  ;; label = @2
        i32.const 0
        local.set 8
        br 1 (;@1;)
      end
      local.get 8
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
      local.get 7
      local.get 10
      i32.sub
      local.tee 16
      local.get 3
      i32.load offset=8
      local.get 3
      i32.load
      i32.sub
      i32.ne
      local.get 13
      local.get 9
      i32.sub
      local.tee 13
      local.get 3
      i32.load offset=12
      local.get 3
      i32.load offset=4
      i32.sub
      i32.ne
      i32.or
      local.set 15
      local.get 0
      i32.load16_u offset=16
      local.set 9
      local.get 0
      i32.load offset=12
      local.set 12
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 15
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.const 20
            i32.add
            local.tee 11
            i32.load
            i32.eqz
            br_if 0 (;@4;)
            local.get 11
            i32.load
            call $fn_2026
            br_if 0 (;@4;)
            local.get 8
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
            local.get 6
            local.get 9
            i32.store16 offset=300
            local.get 6
            local.get 12
            i32.store offset=296
            local.get 6
            local.get 8
            i32.store offset=292
            local.get 6
            local.get 3
            v128.load align=4
            v128.store offset=96 align=8
            local.get 6
            i32.const 384
            i32.add
            local.get 0
            local.get 6
            i32.const 292
            i32.add
            local.get 6
            i32.const 96
            i32.add
            call $fn_3726
            local.get 6
            i32.load offset=384
            local.set 7
            local.get 6
            i32.const 0
            i32.store offset=384
            local.get 8
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 8
              local.get 8
              i32.load
              i32.load offset=4
              call_indirect (type 0)
            end
            local.get 6
            i32.load16_u offset=392
            local.set 9
            local.get 6
            i32.load offset=388
            local.set 12
            local.get 3
            local.get 6
            v128.load offset=396 align=4
            v128.store align=4
            block  ;; label = @5
              local.get 6
              i32.load offset=384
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
              local.get 4
              i32.load
              i32.load offset=4
              call_indirect (type 0)
            end
            block  ;; label = @5
              local.get 6
              i32.load offset=292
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
              local.get 4
              i32.load
              i32.load offset=4
              call_indirect (type 0)
            end
            local.get 7
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 8
              br 4 (;@1;)
            end
            local.get 6
            i32.const 320
            i32.add
            local.get 11
            i32.load
            call $fn_5170
            local.get 1
            i32.load offset=32
            local.set 4
            local.get 6
            local.get 6
            i32.load offset=320
            i32.store offset=288
            local.get 6
            i32.const 0
            i32.store offset=320
            local.get 3
            i32.load
            local.set 8
            local.get 3
            i32.load offset=8
            local.set 10
            local.get 6
            local.get 3
            i32.load offset=12
            local.get 3
            i32.load offset=4
            i32.sub
            i32.store offset=388
            local.get 6
            local.get 10
            local.get 8
            i32.sub
            i32.store offset=384
            local.get 6
            i32.const 344
            i32.add
            i32.const 18
            local.get 4
            local.get 6
            i32.const 288
            i32.add
            local.get 6
            i32.const 384
            i32.add
            call $fn_938
            local.set 8
            block  ;; label = @5
              local.get 6
              i32.load offset=288
              local.tee 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              i32.const -1
              i32.atomic.rmw.add
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 4
              call $free
            end
            local.get 6
            local.get 0
            i32.load offset=4
            i32.store offset=384
            local.get 6
            i32.const 384
            i32.add
            local.tee 4
            local.get 6
            i32.const 264
            i32.add
            local.get 8
            call $fn_347
            local.tee 14
            i32.const 0
            local.get 7
            i32.load8_u offset=171
            local.get 1
            i32.load offset=12
            call $fn_1157
            local.set 10
            local.get 14
            call $fn_251
            local.get 10
            if  ;; label = @5
              local.get 6
              local.get 9
              i32.store16 offset=260
              local.get 6
              local.get 12
              i32.store offset=256
              local.get 6
              local.get 7
              i32.store offset=252
              local.get 0
              i32.load offset=32
              local.set 7
              local.get 6
              local.get 3
              i32.load
              i32.store offset=244
              local.get 6
              local.get 3
              i32.load offset=4
              i32.store offset=248
              local.get 6
              local.get 6
              i64.load offset=244 align=4
              i64.store offset=88
              local.get 6
              i32.load offset=88
              local.set 9
              local.get 6
              i32.load offset=92
              local.set 12
              local.get 4
              i64.const 69784829952
              i64.store offset=32 align=4
              local.get 4
              v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
              v128.store offset=16 align=4
              local.get 4
              v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
              v128.store align=4
              local.get 4
              local.get 9
              f32.convert_i32_s
              local.get 12
              f32.convert_i32_s
              call $fn_292
              local.get 6
              i32.const 252
              i32.add
              local.get 7
              local.get 4
              i32.const 0
              call $fn_535
              local.set 7
              block  ;; label = @6
                local.get 6
                i32.load offset=252
                local.tee 4
                i32.eqz
                br_if 0 (;@6;)
                local.get 4
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 4
                local.get 4
                i32.load
                i32.load offset=4
                call_indirect (type 0)
              end
              local.get 10
              local.get 7
              local.get 11
              local.get 10
              i32.const 20
              i32.add
              call $fn_1274
              call $fn_2171
              local.get 10
              i32.load offset=8
              local.tee 7
              if  ;; label = @6
                local.get 7
                i32.const 1
                i32.atomic.rmw.add offset=4
                drop
              end
              local.get 10
              i32.load16_u offset=16
              local.set 9
              local.get 10
              i32.load offset=12
              local.set 12
              local.get 3
              i32.load offset=4
              local.set 4
              local.get 3
              i32.const 0
              i32.store offset=4
              local.get 3
              i32.load
              local.set 11
              local.get 3
              i32.const 0
              i32.store
              local.get 3
              local.get 3
              i32.load offset=12
              local.get 4
              i32.sub
              i32.store offset=12
              local.get 3
              local.get 3
              i32.load offset=8
              local.get 11
              i32.sub
              i32.store offset=8
              local.get 8
              call $fn_251
              local.get 6
              i32.load offset=320
              local.tee 4
              i32.eqz
              br_if 2 (;@3;)
              local.get 4
              i32.const -1
              i32.atomic.rmw.add
              i32.const 1
              i32.ne
              br_if 2 (;@3;)
              local.get 4
              call $free
              br 2 (;@3;)
            end
            local.get 8
            call $fn_251
            block  ;; label = @5
              local.get 6
              i32.load offset=320
              local.tee 0
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.const -1
              i32.atomic.rmw.add
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 0
              call $free
            end
            i32.const 0
            local.set 8
            br 2 (;@2;)
          end
          local.get 8
          local.set 7
          i32.const 0
          local.set 10
        end
        local.get 1
        i32.const 20
        i32.add
        local.set 18
        local.get 5
        i32.const 0
        local.get 15
        select
        local.tee 15
        i32.const 0
        i32.ne
        local.set 17
        local.get 16
        i64.extend_i32_u
        local.get 13
        i64.extend_i32_u
        i64.const 32
        i64.shl
        i64.or
        local.set 21
        local.get 15
        i32.const 2
        i32.lt_u
        local.set 19
        local.get 15
        i32.const 3
        i32.eq
        local.set 20
        block (result i32)  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              loop  ;; label = @6
                local.get 6
                local.get 21
                i64.store offset=232
                local.get 13
                local.set 5
                local.get 16
                local.set 8
                block  ;; label = @7
                  local.get 19
                  br_if 0 (;@7;)
                  block  ;; label = @8
                    local.get 6
                    block (result i32)  ;; label = @9
                      local.get 8
                      local.get 3
                      i32.load offset=8
                      local.get 3
                      i32.load
                      i32.sub
                      local.tee 4
                      i32.lt_s
                      if  ;; label = @10
                        local.get 4
                        i32.const 1
                        i32.add
                        i32.const 2
                        i32.div_s
                        local.tee 4
                        local.get 8
                        local.get 4
                        local.get 8
                        i32.gt_s
                        select
                        br 1 (;@9;)
                      end
                      local.get 4
                      local.get 16
                      i32.ge_s
                      br_if 1 (;@8;)
                      local.get 8
                      local.get 4
                      i32.const 1
                      i32.shl
                      local.tee 4
                      local.get 4
                      local.get 8
                      i32.gt_s
                      select
                    end
                    local.tee 8
                    i32.store offset=232
                  end
                  local.get 6
                  block (result i32)  ;; label = @8
                    local.get 13
                    local.get 3
                    i32.load offset=12
                    local.get 3
                    i32.load offset=4
                    i32.sub
                    local.tee 4
                    i32.lt_s
                    if  ;; label = @9
                      local.get 4
                      i32.const 1
                      i32.add
                      i32.const 2
                      i32.div_s
                      local.tee 4
                      local.get 13
                      local.get 4
                      local.get 13
                      i32.gt_s
                      select
                      br 1 (;@8;)
                    end
                    local.get 4
                    local.get 13
                    i32.ge_s
                    br_if 1 (;@7;)
                    local.get 13
                    local.get 4
                    i32.const 1
                    i32.shl
                    local.tee 4
                    local.get 4
                    local.get 13
                    i32.gt_s
                    select
                  end
                  local.tee 5
                  i32.store offset=236
                end
                local.get 6
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=208
                local.get 10
                local.get 0
                local.get 10
                select
                local.set 11
                block (result i32)  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block (result i32)  ;; label = @12
                            block (result i32)  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    local.get 8
                                    local.get 16
                                    i32.ne
                                    br_if 0 (;@16;)
                                    local.get 5
                                    local.get 13
                                    i32.ne
                                    br_if 0 (;@16;)
                                    local.get 6
                                    local.get 2
                                    v128.load align=4
                                    v128.store offset=208
                                    local.get 6
                                    i32.const 384
                                    i32.add
                                    local.get 11
                                    i32.const 20
                                    i32.add
                                    local.get 18
                                    call $fn_1856
                                    local.get 6
                                    i32.load offset=384
                                    local.set 4
                                    local.get 20
                                    i32.eqz
                                    br_if 5 (;@11;)
                                    i32.const 0
                                    local.set 5
                                    local.get 7
                                    i32.eqz
                                    br_if 1 (;@15;)
                                    local.get 1
                                    br 3 (;@13;)
                                  end
                                  local.get 6
                                  i32.const 384
                                  i32.add
                                  local.get 11
                                  i32.const 20
                                  i32.add
                                  local.get 6
                                  i32.const 232
                                  i32.add
                                  call $fn_2811
                                  local.set 4
                                  local.get 6
                                  local.get 0
                                  i32.load offset=4
                                  i32.store offset=344
                                  local.get 6
                                  i32.const 344
                                  i32.add
                                  local.get 6
                                  i32.const 184
                                  i32.add
                                  local.get 4
                                  call $fn_347
                                  local.tee 8
                                  i32.const 0
                                  local.get 7
                                  i32.load8_u offset=171
                                  i32.const 0
                                  call $fn_1157
                                  local.set 5
                                  local.get 8
                                  call $fn_251
                                  local.get 5
                                  i32.eqz
                                  br_if 11 (;@4;)
                                  local.get 6
                                  local.get 5
                                  i32.load offset=8
                                  i64.load offset=120
                                  local.tee 22
                                  i64.store32 offset=216
                                  local.get 6
                                  i64.const 0
                                  i64.store offset=208
                                  local.get 6
                                  local.get 22
                                  i64.const 32
                                  i64.shr_u
                                  i64.store32 offset=220
                                  local.get 4
                                  call $fn_251
                                  local.get 15
                                  i32.const 3
                                  i32.eq
                                  br_if 1 (;@14;)
                                  local.get 5
                                  local.set 8
                                  br 5 (;@10;)
                                end
                                local.get 1
                                local.set 8
                                i32.const 1
                                br 2 (;@12;)
                              end
                              i32.const 0
                              local.set 4
                              local.get 5
                            end
                            local.set 8
                            local.get 7
                            i32.const 1
                            i32.atomic.rmw.add offset=4
                            drop
                            i32.const 0
                          end
                          local.set 14
                          local.get 6
                          local.get 9
                          i32.store16 offset=180
                          local.get 6
                          local.get 12
                          i32.store offset=176
                          local.get 6
                          local.get 7
                          i32.store offset=172
                          local.get 6
                          local.get 3
                          v128.load align=4
                          v128.store offset=8 align=8
                          local.get 6
                          i32.const 384
                          i32.add
                          local.get 0
                          local.get 6
                          i32.const 172
                          i32.add
                          local.get 6
                          i32.const 8
                          i32.add
                          call $fn_3726
                          local.get 6
                          i32.load offset=384
                          local.set 12
                          local.get 6
                          i32.const 0
                          i32.store offset=384
                          block  ;; label = @12
                            local.get 14
                            if  ;; label = @13
                              local.get 6
                              i32.load16_u offset=392
                              local.set 9
                              local.get 6
                              i32.load offset=388
                              local.set 14
                              local.get 3
                              local.get 6
                              v128.load offset=396 align=4
                              v128.store align=4
                              br 1 (;@12;)
                            end
                            local.get 7
                            i32.const -1
                            i32.atomic.rmw.add offset=4
                            i32.const 1
                            i32.eq
                            if  ;; label = @13
                              local.get 7
                              local.get 7
                              i32.load
                              i32.load offset=4
                              call_indirect (type 0)
                            end
                            local.get 6
                            i32.load16_u offset=392
                            local.set 9
                            local.get 6
                            i32.load offset=388
                            local.set 14
                            local.get 6
                            i32.load offset=384
                            local.set 7
                            local.get 3
                            local.get 6
                            v128.load offset=396 align=4
                            v128.store align=4
                            local.get 7
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 7
                            i32.const -1
                            i32.atomic.rmw.add offset=4
                            i32.const 1
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 7
                            local.get 7
                            i32.load
                            i32.load offset=4
                            call_indirect (type 0)
                          end
                          block  ;; label = @12
                            local.get 6
                            i32.load offset=172
                            local.tee 7
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 7
                            i32.const -1
                            i32.atomic.rmw.add offset=4
                            i32.const 1
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 7
                            local.get 7
                            i32.load
                            i32.load offset=4
                            call_indirect (type 0)
                          end
                          local.get 12
                          i32.eqz
                          br_if 6 (;@5;)
                          local.get 6
                          local.get 9
                          i32.store16 offset=168
                          local.get 6
                          local.get 14
                          i32.store offset=164
                          local.get 6
                          local.get 12
                          i32.store offset=160
                          local.get 11
                          i32.load offset=32
                          local.set 7
                          local.get 6
                          i32.load offset=232
                          local.set 9
                          local.get 6
                          i32.load offset=236
                          local.set 12
                          local.get 6
                          local.get 3
                          v128.load align=4
                          local.tee 24
                          f32x4.convert_i32x4_s
                          v128.store offset=384
                          local.get 0
                          i32.load offset=4
                          i32.load offset=8
                          i32.load offset=120
                          local.set 11
                          local.get 6
                          i32.const 873032
                          i64.load align=4
                          i64.store
                          local.get 6
                          i32.const 160
                          i32.add
                          local.get 7
                          i32.const 908636
                          i32.const 0
                          i32.const 0
                          local.get 6
                          i32.const 384
                          i32.add
                          local.get 6
                          i32.const 1
                          i32.const 2
                          i32.const 0
                          local.get 12
                          local.get 24
                          i32x4.extract_lane 3
                          local.get 24
                          i32x4.extract_lane 1
                          i32.sub
                          i32.ne
                          select
                          local.get 9
                          local.get 24
                          i32x4.extract_lane 2
                          local.get 24
                          i32x4.extract_lane 0
                          i32.sub
                          i32.eq
                          select
                          local.get 11
                          call $fn_3748
                          local.set 7
                          local.get 6
                          i32.load offset=160
                          local.tee 9
                          i32.eqz
                          br_if 3 (;@8;)
                          local.get 9
                          i32.const -1
                          i32.atomic.rmw.add offset=4
                          i32.const 1
                          i32.ne
                          br_if 3 (;@8;)
                          local.get 9
                          local.get 9
                          i32.load
                          i32.load offset=4
                          call_indirect (type 0)
                          br 3 (;@8;)
                        end
                        i32.const 0
                        local.set 5
                        local.get 1
                        local.set 8
                        local.get 4
                        br_if 1 (;@9;)
                      end
                      i32.const 0
                      local.set 4
                      local.get 12
                      local.get 8
                      i32.load offset=12
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 7
                      if  ;; label = @10
                        local.get 7
                        i32.const 1
                        i32.atomic.rmw.add offset=4
                        drop
                      end
                      local.get 6
                      local.get 7
                      i32.store offset=156
                      local.get 6
                      local.get 3
                      v128.load align=4
                      v128.store offset=72 align=8
                      local.get 6
                      local.get 6
                      v128.load offset=208
                      v128.store offset=56 align=8
                      local.get 6
                      i32.const 384
                      i32.add
                      local.get 8
                      local.get 6
                      i32.const 156
                      i32.add
                      local.get 6
                      i32.const 72
                      i32.add
                      local.get 6
                      i32.const 56
                      i32.add
                      local.get 17
                      call $fn_6146
                      block  ;; label = @10
                        local.get 6
                        i32.load offset=384
                        local.tee 11
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 11
                        i32.const -1
                        i32.atomic.rmw.add offset=4
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 11
                        local.get 11
                        i32.load
                        i32.load offset=8
                        call_indirect (type 0)
                      end
                      block  ;; label = @10
                        local.get 6
                        i32.load offset=156
                        local.tee 14
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 14
                        i32.const -1
                        i32.atomic.rmw.add offset=4
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 14
                        local.get 14
                        i32.load
                        i32.load offset=4
                        call_indirect (type 0)
                      end
                      local.get 11
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 7
                      br 2 (;@7;)
                    end
                    local.get 7
                    if  ;; label = @9
                      local.get 7
                      i32.const 1
                      i32.atomic.rmw.add offset=4
                      drop
                    end
                    local.get 6
                    local.get 9
                    i32.store16 offset=152
                    local.get 6
                    local.get 12
                    i32.store offset=148
                    local.get 6
                    local.get 7
                    i32.store offset=144
                    local.get 6
                    local.get 3
                    v128.load align=4
                    v128.store offset=40 align=8
                    local.get 6
                    i32.const 384
                    i32.add
                    local.get 0
                    local.get 6
                    i32.const 144
                    i32.add
                    local.get 6
                    i32.const 40
                    i32.add
                    call $fn_3726
                    local.get 6
                    i32.load offset=384
                    local.set 11
                    local.get 6
                    i32.const 0
                    i32.store offset=384
                    block  ;; label = @9
                      local.get 7
                      i32.eqz
                      if  ;; label = @10
                        local.get 6
                        i32.load16_u offset=392
                        local.set 12
                        local.get 6
                        i32.load offset=388
                        local.set 9
                        local.get 3
                        local.get 6
                        v128.load offset=396 align=4
                        v128.store align=4
                        br 1 (;@9;)
                      end
                      local.get 7
                      i32.const -1
                      i32.atomic.rmw.add offset=4
                      i32.const 1
                      i32.eq
                      if  ;; label = @10
                        local.get 7
                        local.get 7
                        i32.load
                        i32.load offset=4
                        call_indirect (type 0)
                      end
                      local.get 6
                      i32.load16_u offset=392
                      local.set 12
                      local.get 6
                      i32.load offset=388
                      local.set 9
                      local.get 6
                      i32.load offset=384
                      local.set 7
                      local.get 3
                      local.get 6
                      v128.load offset=396 align=4
                      v128.store align=4
                      local.get 7
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 7
                      i32.const -1
                      i32.atomic.rmw.add offset=4
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 7
                      local.get 7
                      i32.load
                      i32.load offset=4
                      call_indirect (type 0)
                    end
                    block  ;; label = @9
                      local.get 6
                      i32.load offset=144
                      local.tee 7
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 7
                      i32.const -1
                      i32.atomic.rmw.add offset=4
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 7
                      local.get 7
                      i32.load
                      i32.load offset=4
                      call_indirect (type 0)
                    end
                    local.get 11
                    i32.eqz
                    br_if 3 (;@5;)
                    local.get 3
                    v128.load align=4
                    local.set 24
                    local.get 6
                    local.get 12
                    i32.store16 offset=140
                    local.get 6
                    local.get 9
                    i32.store offset=136
                    local.get 6
                    local.get 11
                    i32.store offset=132
                    local.get 6
                    local.get 24
                    f32x4.convert_i32x4_s
                    v128.store offset=384
                    local.get 0
                    i32.load offset=32
                    local.set 7
                    local.get 6
                    i64.const 4294967296
                    i64.store offset=124 align=4
                    local.get 6
                    local.get 17
                    i32.store offset=120
                    local.get 6
                    i32.const 0
                    i32.store16 offset=116
                    local.get 0
                    i32.load offset=4
                    i32.load offset=8
                    i32.load offset=120
                    local.set 9
                    local.get 6
                    local.get 6
                    v128.load offset=116 align=4
                    v128.store offset=24 align=8
                    local.get 6
                    i32.const 132
                    i32.add
                    local.get 7
                    i32.const 908636
                    local.get 6
                    i32.const 24
                    i32.add
                    local.get 6
                    i32.const 384
                    i32.add
                    local.tee 7
                    local.get 7
                    local.get 9
                    i32.const 874240
                    call $fn_1073
                    local.set 7
                    local.get 6
                    i32.load offset=132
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
                    i32.load offset=4
                    call_indirect (type 0)
                  end
                  block  ;; label = @8
                    local.get 4
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 6
                    local.get 4
                    i32.store offset=112
                    local.get 7
                    local.get 6
                    i32.const 112
                    i32.add
                    call $fn_2813
                    local.set 7
                    local.get 6
                    i32.load offset=112
                    local.tee 4
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 4
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 4
                    local.get 4
                    i32.load
                    i32.load offset=8
                    call_indirect (type 0)
                  end
                  i32.const 0
                  local.get 7
                  i32.eqz
                  br_if 0 (;@7;)
                  drop
                  local.get 6
                  local.get 3
                  v128.load align=4
                  f32x4.convert_i32x4_s
                  v128.store offset=304
                  local.get 6
                  local.get 6
                  v128.load offset=208
                  f32x4.convert_i32x4_s
                  v128.store offset=320
                  local.get 6
                  i32.const 384
                  i32.add
                  local.tee 4
                  local.get 6
                  i32.const 320
                  i32.add
                  local.get 6
                  i32.const 304
                  i32.add
                  call $via_image_filter_make_image_495
                  local.get 6
                  local.get 4
                  i32.const 908636
                  local.get 6
                  i32.load8_u offset=424
                  select
                  local.tee 4
                  v128.load offset=8 align=4
                  v128.store offset=352 align=8
                  local.get 6
                  local.get 4
                  v128.load offset=24 align=4
                  v128.store offset=368 align=8
                  local.get 6
                  local.get 4
                  i64.load align=4
                  i64.store offset=344
                  local.get 8
                  local.get 6
                  i32.const 208
                  i32.add
                  local.get 6
                  i32.const 344
                  i32.add
                  local.get 7
                  call $fn_2780
                  i32.const 0
                end
                local.set 4
                local.get 8
                i32.load offset=8
                local.tee 7
                if  ;; label = @7
                  local.get 7
                  i32.const 1
                  i32.atomic.rmw.add offset=4
                  drop
                end
                local.get 8
                i32.load16_u offset=16
                local.set 9
                local.get 8
                i32.load offset=12
                local.set 12
                block  ;; label = @7
                  local.get 4
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 4
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 4
                  local.get 4
                  i32.load
                  i32.load offset=4
                  call_indirect (type 0)
                end
                local.get 10
                if  ;; label = @7
                  local.get 10
                  local.get 10
                  i32.load
                  i32.load offset=4
                  call_indirect (type 0)
                end
                local.get 6
                i32.load offset=232
                local.set 4
                local.get 3
                local.get 6
                i32.load offset=236
                local.tee 8
                i32.store offset=12
                local.get 3
                local.get 4
                i32.store offset=8
                local.get 3
                i64.const 0
                i64.store align=4
                local.get 5
                local.set 10
                local.get 4
                local.get 16
                i32.ne
                br_if 0 (;@6;)
                local.get 8
                local.get 13
                i32.ne
                br_if 0 (;@6;)
              end
              i32.const 1
              br 2 (;@3;)
            end
            block  ;; label = @5
              local.get 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 4
              local.get 4
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 5
            if  ;; label = @5
              local.get 5
              local.get 5
              i32.load
              i32.load offset=4
              call_indirect (type 0)
            end
            i32.const 0
            local.set 7
            i32.const 0
            br 1 (;@3;)
          end
          local.get 4
          call $fn_251
          i32.const 0
        end
        local.set 8
        local.get 10
        if  ;; label = @3
          local.get 10
          local.get 10
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 7
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 7
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 7
      local.get 7
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 6
    i32.const 432
    i32.add
    global.set 0
    local.get 8)
  ;; Function 2749
  ;; Public source: GrPixmap::operator=(GrPixmap&&) | src/gpu/ganesh/SurfaceContext.cpp | match: likely
  (func $fn_2749 (type 2) (param i32 i32)
    (local i32)
    local.get 0
    local.get 1
    i64.load align=4
    i64.store align=4
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    i32.const 8
    i32.add
    call $fn_1422
    local.get 1
    i32.load offset=32
    local.set 2
    local.get 1
    i32.const 0
    i32.store offset=32
    local.get 0
    i32.load offset=32
    local.set 1
    local.get 0
    local.get 2
    i32.store offset=32
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=4
      local.tee 0
      if  ;; label = @2
        local.get 1
        i32.load offset=12
        local.get 1
        i32.load offset=8
        local.get 0
        call_indirect (type 2)
      end
      local.get 1
      call $free
    end)
  ;; Function 2750
  (func $fn_2750 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=44
      local.tee 4
      br_if 0 (;@1;)
      i32.const 52
      call $allocate_or_abort_207
      local.get 0
      i32.load
      local.get 0
      i32.const 36
      i32.add
      call $fn_3733
      local.set 4
      local.get 0
      i32.load offset=44
      local.set 5
      local.get 0
      local.get 4
      i32.store offset=44
      local.get 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.load offset=36
      local.tee 6
      if  ;; label = @2
        local.get 5
        i32.load offset=32
        local.tee 4
        local.get 6
        i32.const 2
        i32.shl
        i32.add
        local.set 7
        loop  ;; label = @3
          block  ;; label = @4
            local.get 4
            i32.load
            local.tee 6
            i32.eqz
            br_if 0 (;@4;)
            local.get 6
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 6
            local.get 6
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 4
          i32.const 4
          i32.add
          local.tee 4
          local.get 7
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 5
      i32.load8_u offset=40
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 5
        i32.load offset=32
        call $free_if_nonzero_208
      end
      local.get 5
      call $free
      local.get 0
      i32.load offset=44
      local.set 4
    end
    block (result i32)  ;; label = @1
      i32.const 0
      local.set 5
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.const 3
          i32.sub
          i32.const -2
          i32.ge_u
          if  ;; label = @4
            local.get 1
            i32.load offset=16
            local.tee 0
            i32.const 56
            i32.add
            call $fn_263
            i32.const 1
            i32.ne
            br_if 2 (;@2;)
            local.get 0
            i32.load offset=72
            br_if 2 (;@2;)
            local.get 4
            i32.load offset=36
            local.tee 6
            i32.eqz
            br_if 2 (;@2;)
            local.get 4
            i32.load offset=32
            local.tee 0
            local.get 6
            i32.const 2
            i32.shl
            i32.add
            local.set 4
            local.get 3
            br_if 1 (;@3;)
            loop  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load
                local.tee 3
                local.get 1
                i32.load offset=16
                local.get 3
                i32.load
                i32.load offset=16
                call_indirect (type 3)
                local.get 2
                i32.lt_s
                br_if 0 (;@6;)
                local.get 0
                i32.load
                local.tee 3
                local.get 1
                local.get 3
                i32.load
                i32.load offset=24
                call_indirect (type 3)
                local.tee 3
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                i32.const 1
                i32.eq
                i32.const 0
                local.get 5
                select
                br_if 0 (;@6;)
                local.get 0
                i32.load
                local.set 5
                local.get 3
                i32.const 2
                i32.eq
                br_if 4 (;@2;)
              end
              local.get 0
              i32.const 4
              i32.add
              local.tee 0
              local.get 4
              i32.ne
              br_if 0 (;@5;)
            end
            br 2 (;@2;)
          end
          i32.const 0
          local.get 4
          i32.load offset=36
          local.tee 2
          i32.eqz
          br_if 2 (;@1;)
          drop
          local.get 4
          i32.load offset=32
          local.tee 0
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          local.set 2
          local.get 3
          i32.eqz
          if  ;; label = @4
            loop  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load
                local.tee 3
                local.get 1
                local.get 3
                i32.load
                i32.load offset=24
                call_indirect (type 3)
                local.tee 3
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                i32.const 1
                i32.eq
                i32.const 0
                local.get 5
                select
                br_if 0 (;@6;)
                local.get 0
                i32.load
                local.set 5
                local.get 3
                i32.const 2
                i32.eq
                br_if 4 (;@2;)
              end
              local.get 0
              i32.const 4
              i32.add
              local.tee 0
              local.get 2
              i32.ne
              br_if 0 (;@5;)
              br 3 (;@2;)
            end
            unreachable
          end
          loop  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load
              local.tee 4
              local.get 1
              local.get 4
              i32.load
              i32.load offset=24
              call_indirect (type 3)
              local.tee 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              i32.const 1
              i32.eq
              i32.const 0
              local.get 5
              select
              br_if 0 (;@5;)
              local.get 3
              i32.const 0
              i32.store
              local.get 0
              i32.load
              local.set 5
              local.get 4
              i32.const 2
              i32.eq
              br_if 3 (;@2;)
            end
            local.get 0
            i32.const 4
            i32.add
            local.tee 0
            local.get 2
            i32.ne
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        loop  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load
            local.tee 6
            local.get 1
            i32.load offset=16
            local.get 6
            i32.load
            i32.load offset=16
            call_indirect (type 3)
            local.tee 7
            local.get 2
            i32.lt_s
            br_if 0 (;@4;)
            local.get 0
            i32.load
            local.tee 6
            local.get 1
            local.get 6
            i32.load
            i32.load offset=24
            call_indirect (type 3)
            local.tee 6
            i32.eqz
            br_if 0 (;@4;)
            local.get 6
            i32.const 1
            i32.eq
            i32.const 0
            local.get 5
            select
            br_if 0 (;@4;)
            local.get 3
            local.get 7
            i32.store
            local.get 0
            i32.load
            local.set 5
            local.get 6
            i32.const 2
            i32.eq
            br_if 2 (;@2;)
          end
          local.get 0
          i32.const 4
          i32.add
          local.tee 0
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 5
    end)
  ;; Function 2751
  ;; Public source: GrDrawingManager::~GrDrawingManager() | src/gpu/ganesh/GrDrawingManager.cpp | match: close
  (func $fn_2751 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.load offset=12
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 1
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 1
        i32.load
        local.tee 3
        if  ;; label = @3
          local.get 3
          local.get 0
          i32.load
          call $fn_799
        end
        local.get 1
        i32.const 4
        i32.add
        local.tee 1
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    call $fn_3731
    local.get 0
    i32.load offset=96
    local.set 2
    local.get 0
    i32.const 0
    i32.store offset=96
    local.get 2
    if  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 4
        i32.sub
        local.tee 6
        i32.load
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.get 1
        i32.const 12
        i32.mul
        local.tee 3
        i32.add
        local.set 1
        local.get 3
        i32.const 12
        i32.sub
        local.tee 3
        i32.const 12
        i32.div_u
        local.set 4
        local.get 3
        i32.const 36
        i32.ge_u
        if  ;; label = @3
          local.get 1
          i32.const 48
          i32.sub
          local.set 7
          local.get 1
          i32.const 36
          i32.sub
          local.set 8
          local.get 1
          i32.const 24
          i32.sub
          local.set 9
          local.get 1
          i32.const 12
          i32.sub
          local.set 10
          local.get 1
          local.get 4
          i32.const 1
          i32.add
          local.tee 11
          i32.const 1073741820
          i32.and
          local.tee 5
          i32.const -12
          i32.mul
          i32.add
          local.set 1
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 7
            local.get 3
            i32.const -12
            i32.mul
            local.tee 4
            i32.add
            local.tee 12
            local.get 4
            local.get 8
            i32.add
            local.tee 13
            local.get 4
            local.get 9
            i32.add
            local.tee 14
            local.get 4
            local.get 10
            i32.add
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
            local.get 3
            i32.const 4
            i32.add
            local.tee 3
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
          i32.const 12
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
      local.get 6
      call $free
    end
    local.get 0
    i32.load8_u offset=84
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=76
      call $free_if_nonzero_208
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=48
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
    i32.load offset=44
    local.set 2
    local.get 0
    i32.const 0
    i32.store offset=44
    local.get 2
    if  ;; label = @1
      local.get 2
      i32.load offset=36
      local.tee 3
      if  ;; label = @2
        local.get 2
        i32.load offset=32
        local.tee 1
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.set 4
        loop  ;; label = @3
          block  ;; label = @4
            local.get 1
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
          local.get 1
          i32.const 4
          i32.add
          local.tee 1
          local.get 4
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 2
      i32.load8_u offset=40
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 2
        i32.load offset=32
        call $free_if_nonzero_208
      end
      local.get 2
      call $free
    end
    local.get 0
    i32.load offset=20
    local.tee 1
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.store offset=24
      local.get 0
      i32.load offset=28
      drop
      local.get 1
      call $free
    end
    local.get 0
    i32.load offset=12
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 1
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      local.set 3
      loop  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load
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
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 1
        i32.const 4
        i32.add
        local.tee 1
        local.get 3
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=16
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=8
      call $free_if_nonzero_208
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 2
      i32.load
      i32.const 1
      i32.sub
      local.tee 1
      i32.store
      local.get 1
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=4
      local.set 3
      local.get 2
      i32.const 0
      i32.store offset=4
      local.get 3
      if  ;; label = @2
        local.get 3
        i32.const 4
        i32.sub
        local.tee 5
        i32.load
        local.tee 1
        if  ;; label = @3
          local.get 3
          local.get 1
          i32.const 3
          i32.shl
          i32.add
          local.set 1
          loop  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.const 8
              i32.sub
              local.tee 1
              i32.load
              local.tee 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              local.get 4
              i32.load offset=4
              i32.const 1
              i32.sub
              local.tee 6
              i32.store offset=4
              local.get 6
              br_if 0 (;@5;)
              local.get 4
              call $free_if_nonzero_208
            end
            local.get 1
            local.get 3
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 5
        call $free
      end
      local.get 2
      call $free
    end
    local.get 0)
  ;; Function 2752
  ;; Public source: GrTriangulator::Vertex* SkArenaAlloc::make<GrTriangulator::Vertex, SkPoint&, int>(SkPoint&, int&&) | src/gpu/ganesh/geometry/GrAATriangulator.cpp | match: exact
  (func $fn_2752 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    i32.const 0
    local.get 0
    i32.load offset=4
    local.tee 3
    i32.sub
    i32.const 3
    i32.and
    local.tee 4
    i32.const 48
    i32.or
    local.get 0
    i32.load offset=8
    local.get 3
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 48
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 0
      i32.load offset=4
      local.tee 3
      i32.sub
      i32.const 3
      i32.and
      local.set 4
    end
    local.get 0
    local.get 3
    local.get 4
    i32.add
    local.tee 0
    i32.const 48
    i32.add
    i32.store offset=4
    local.get 2
    i32.load
    local.set 2
    local.get 0
    local.get 1
    i64.load align=4
    i64.store align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=8 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=24 align=4
    local.get 0
    i32.const 0
    i32.store offset=40
    local.get 0
    i32.const 0
    i32.store8 offset=45
    local.get 0
    local.get 2
    i32.store8 offset=44
    local.get 0)
  ;; Function 2753
  ;; Public source: std::__2::pair<std::__2::__hash_iterator<std::__2::__hash_node<std::__2::__hash_value_type<GrTriangulator::Vertex*, SSVertex*>, void*>*>, bool> std::__2::__hash_table<std::__2::__hash_value_type<GrTriangulator::Vertex*, SSVertex*>, std::__2::__unordered_map_hasher<GrTriangulator::Vertex*, std::__2::__hash_value_type<GrTriangulator::Vertex*, SSVertex*>, std::__2::hash<GrTriangulator::Vertex*>, std::__2::equal_to<GrTriangulator::Vertex*>, true>, std::__2::__unordered_map_equal<GrTriangulator::Vertex*, std::__2::__hash_value_type<GrTriangulator::Vertex*, SSVertex*>, std::__2::equal_to<GrTriangulator::Vertex*>, std::__2::hash<GrTriangulator::Vertex*>, true>, std::__2::allocator<std::__2::__hash_value_type<GrTriangulator::Vertex*, SSVertex*>>>::__emplace_unique_key_args<GrTriangulator::Vertex*, std::__2::piecewise_construct_t const&, std::__2::tuple<GrTriangulator::Vertex* const&>, std::__2::tuple<>>(GrTriangulator::Vertex* const&, std::__2::piecewise_construct_t const&, std::__2::tuple<GrTriangulator::Vertex* const&>&&, std::__2::tuple<>&&) | src/gpu/ganesh/geometry/GrAATriangulator.cpp | match: exact
  (func $fn_2753 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 f32 f32)
    local.get 2
    i32.load
    local.tee 8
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
    local.set 6
    local.get 0
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=4
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load
        block (result i32)  ;; label = @3
          local.get 6
          local.get 4
          i32.const 1
          i32.sub
          i32.and
          local.get 4
          i32.popcnt
          local.tee 7
          i32.const 1
          i32.le_u
          br_if 0 (;@3;)
          drop
          local.get 6
          local.get 4
          local.get 6
          i32.gt_u
          br_if 0 (;@3;)
          drop
          local.get 6
          local.get 4
          i32.rem_u
        end
        local.tee 5
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 7
        i32.const 1
        i32.le_u
        if  ;; label = @3
          local.get 4
          i32.const 1
          i32.sub
          local.set 7
          loop  ;; label = @4
            block  ;; label = @5
              local.get 6
              local.get 2
              i32.load offset=4
              local.tee 9
              i32.ne
              if  ;; label = @6
                local.get 7
                local.get 9
                i32.and
                local.get 5
                i32.ne
                br_if 4 (;@2;)
                br 1 (;@5;)
              end
              local.get 2
              i32.load offset=8
              local.get 8
              i32.ne
              br_if 0 (;@5;)
              i32.const 0
              br 4 (;@1;)
            end
            local.get 2
            i32.load
            local.tee 2
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        loop  ;; label = @3
          block  ;; label = @4
            local.get 6
            local.get 2
            i32.load offset=4
            local.tee 7
            i32.ne
            if  ;; label = @5
              local.get 4
              local.get 7
              i32.le_u
              if (result i32)  ;; label = @6
                local.get 7
                local.get 4
                i32.rem_u
              else
                local.get 7
              end
              local.get 5
              i32.ne
              br_if 3 (;@2;)
              br 1 (;@4;)
            end
            local.get 2
            i32.load offset=8
            local.get 8
            i32.ne
            br_if 0 (;@4;)
            i32.const 0
            br 3 (;@1;)
          end
          local.get 2
          i32.load
          local.tee 2
          br_if 0 (;@3;)
        end
      end
      i32.const 16
      call $allocate_or_abort_207
      local.tee 2
      local.get 6
      i32.store offset=4
      local.get 2
      i32.const 0
      i32.store
      local.get 3
      i32.load
      i32.load
      local.set 3
      local.get 2
      i32.const 0
      i32.store offset=12
      local.get 2
      local.get 3
      i32.store offset=8
      local.get 1
      f32.load offset=16
      local.set 10
      local.get 1
      i32.load offset=12
      i32.const 1
      i32.add
      f32.convert_i32_u
      local.set 11
      block  ;; label = @2
        local.get 4
        if  ;; label = @3
          local.get 10
          local.get 4
          f32.convert_i32_u
          f32.mul
          local.get 11
          f32.lt
          i32.eqz
          br_if 1 (;@2;)
        end
        i32.const 2
        local.set 5
        block  ;; label = @3
          local.get 4
          local.get 4
          i32.const 1
          i32.sub
          i32.and
          i32.const 0
          i32.ne
          local.get 4
          i32.const 3
          i32.lt_u
          i32.or
          local.get 4
          i32.const 1
          i32.shl
          i32.or
          local.tee 3
          local.get 11
          local.get 10
          f32.div
          f32.ceil
          i32.trunc_sat_f32_u
          local.tee 7
          local.get 3
          local.get 7
          i32.gt_u
          select
          local.tee 3
          i32.const 1
          i32.eq
          br_if 0 (;@3;)
          local.get 3
          local.get 3
          i32.const 1
          i32.sub
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 3
            local.set 5
            br 1 (;@3;)
          end
          local.get 3
          call $via_typeface_provider_register_font_795
          local.set 5
          local.get 1
          i32.load offset=4
          local.set 4
        end
        block  ;; label = @3
          local.get 4
          local.get 5
          i32.ge_u
          if  ;; label = @4
            local.get 4
            local.get 5
            i32.le_u
            br_if 1 (;@3;)
            local.get 1
            i32.load offset=12
            f32.convert_i32_u
            local.get 1
            f32.load offset=16
            f32.div
            f32.ceil
            i32.trunc_sat_f32_u
            local.set 3
            local.get 5
            block (result i32)  ;; label = @5
              block  ;; label = @6
                local.get 4
                i32.const 3
                i32.lt_u
                br_if 0 (;@6;)
                local.get 4
                i32.popcnt
                i32.const 1
                i32.gt_u
                br_if 0 (;@6;)
                local.get 3
                i32.const 1
                i32.const 32
                local.get 3
                i32.const 1
                i32.sub
                i32.clz
                i32.sub
                i32.shl
                local.get 3
                i32.const 2
                i32.lt_u
                select
                br 1 (;@5;)
              end
              local.get 3
              call $via_typeface_provider_register_font_795
            end
            local.tee 3
            local.get 3
            local.get 5
            i32.lt_u
            select
            local.tee 5
            local.get 4
            i32.ge_u
            br_if 1 (;@3;)
          end
          local.get 1
          local.get 5
          call $via_typeface_provider_register_font_1301
        end
        local.get 1
        i32.load offset=4
        local.tee 4
        local.get 4
        i32.const 1
        i32.sub
        local.tee 3
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 3
          local.get 6
          i32.and
          local.set 5
          br 1 (;@2;)
        end
        local.get 4
        local.get 6
        i32.gt_u
        if  ;; label = @3
          local.get 6
          local.set 5
          br 1 (;@2;)
        end
        local.get 6
        local.get 4
        i32.rem_u
        local.set 5
      end
      block  ;; label = @2
        local.get 1
        i32.load
        local.tee 6
        local.get 5
        i32.const 2
        i32.shl
        i32.add
        local.tee 5
        i32.load
        local.tee 3
        i32.eqz
        if  ;; label = @3
          local.get 2
          local.get 1
          i32.const 8
          i32.add
          local.tee 3
          i32.load
          i32.store
          local.get 1
          local.get 2
          i32.store offset=8
          local.get 5
          local.get 3
          i32.store
          local.get 2
          i32.load
          local.tee 3
          i32.eqz
          br_if 1 (;@2;)
          local.get 3
          i32.load offset=4
          local.set 3
          block  ;; label = @4
            local.get 4
            local.get 4
            i32.const 1
            i32.sub
            local.tee 5
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 3
              local.get 5
              i32.and
              local.set 3
              br 1 (;@4;)
            end
            local.get 3
            local.get 4
            i32.lt_u
            br_if 0 (;@4;)
            local.get 3
            local.get 4
            i32.rem_u
            local.set 3
          end
          local.get 6
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          local.get 2
          i32.store
          br 1 (;@2;)
        end
        local.get 2
        local.get 3
        i32.load
        i32.store
        local.get 3
        local.get 2
        i32.store
      end
      local.get 1
      local.get 1
      i32.load offset=12
      i32.const 1
      i32.add
      i32.store offset=12
      i32.const 1
    end
    i32.store8 offset=4
    local.get 0
    local.get 2
    i32.store)
  ;; Function 2754
  ;; Public source: GrAAConvexTessellator::createOuterRing(GrAAConvexTessellator::Ring const&, float, float, GrAAConvexTessellator::Ring*) | src/gpu/ganesh/geometry/GrAAConvexTessellator.cpp | match: exact
  (func $fn_2754 (type 50) (param i32 i32 f32 f32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 f32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=12
        local.tee 16
        i32.eqz
        br_if 0 (;@2;)
        local.get 16
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 2
        local.get 0
        f32.load offset=192
        f32.mul
        local.tee 26
        local.get 26
        f32.mul
        local.set 30
        local.get 2
        local.get 2
        f32.mul
        local.set 31
        local.get 0
        i32.const 100
        i32.add
        local.set 7
        local.get 0
        i32.const 32
        i32.add
        local.set 17
        local.get 0
        i32.const 16
        i32.add
        local.set 18
        local.get 0
        i32.const 48
        i32.add
        local.set 19
        local.get 2
        f32.neg
        local.set 32
        local.get 16
        i32.const 1
        i32.sub
        local.tee 23
        local.set 12
        i32.const -1
        local.set 9
        i32.const -1
        local.set 14
        loop  ;; label = @3
          local.get 1
          i32.load offset=12
          local.tee 5
          local.get 13
          i32.le_s
          br_if 2 (;@1;)
          local.get 12
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 5
          local.get 12
          i32.le_s
          br_if 2 (;@1;)
          local.get 1
          i32.load offset=4
          local.tee 5
          local.get 13
          i32.const 24
          i32.mul
          local.tee 11
          i32.add
          i32.load offset=16
          local.set 8
          local.get 5
          local.get 12
          i32.const 24
          i32.mul
          local.tee 24
          i32.add
          local.tee 5
          f32.load offset=4
          local.set 26
          local.get 5
          f32.load
          local.set 28
          local.get 6
          local.get 5
          i64.load align=4
          i64.store offset=24
          local.get 6
          i32.const 24
          i32.add
          local.tee 5
          f32.load
          local.set 27
          local.get 5
          local.get 2
          local.get 5
          f32.load offset=4
          f32.mul
          f32.store offset=4
          local.get 5
          local.get 2
          local.get 27
          f32.mul
          f32.store
          local.get 8
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 8
          local.get 0
          i32.load offset=12
          i32.ge_s
          br_if 2 (;@1;)
          local.get 6
          local.get 8
          i32.const 3
          i32.shl
          local.tee 20
          local.get 0
          i32.load offset=4
          i32.add
          local.tee 5
          f32.load
          local.get 6
          f32.load offset=24
          f32.add
          f32.store offset=24
          local.get 6
          local.get 5
          f32.load offset=4
          local.get 6
          f32.load offset=28
          f32.add
          f32.store offset=28
          local.get 13
          local.get 1
          i32.load offset=12
          i32.ge_s
          br_if 2 (;@1;)
          local.get 1
          i32.load offset=4
          local.get 11
          i32.add
          local.tee 5
          f32.load offset=4
          local.set 27
          local.get 5
          f32.load
          local.set 29
          local.get 6
          local.get 5
          i64.load align=4
          i64.store offset=16
          local.get 6
          i32.const 16
          i32.add
          local.tee 5
          f32.load
          local.set 33
          local.get 5
          local.get 2
          local.get 5
          f32.load offset=4
          f32.mul
          f32.store offset=4
          local.get 5
          local.get 2
          local.get 33
          f32.mul
          f32.store
          local.get 8
          local.get 0
          i32.load offset=12
          local.tee 5
          i32.ge_s
          br_if 2 (;@1;)
          local.get 6
          local.get 0
          i32.load offset=4
          local.get 20
          i32.add
          local.tee 10
          f32.load
          local.get 6
          f32.load offset=16
          f32.add
          f32.store offset=16
          local.get 6
          local.get 10
          f32.load offset=4
          local.get 6
          f32.load offset=20
          f32.add
          f32.store offset=20
          local.get 8
          local.get 0
          i32.load offset=60
          i32.ge_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=52
          local.get 8
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.set 15
          local.get 0
          call $fn_238
          local.get 0
          i32.load offset=4
          local.get 0
          i32.load offset=12
          i32.const 3
          i32.shl
          i32.add
          i32.const 8
          i32.sub
          local.get 6
          i64.load offset=24
          i64.store align=4
          local.get 18
          call $fn_238
          local.get 0
          i32.load offset=20
          local.get 0
          i32.load offset=28
          i32.const 2
          i32.shl
          i32.add
          i32.const 4
          i32.sub
          local.get 3
          f32.store
          local.get 17
          call $fn_238
          local.get 0
          i32.load offset=36
          local.get 0
          i32.load offset=44
          i32.add
          i32.const 1
          i32.sub
          i32.const 0
          i32.store8
          local.get 19
          call $fn_238
          local.get 0
          i32.load offset=52
          local.get 0
          i32.load offset=60
          i32.const 2
          i32.shl
          i32.add
          i32.const 4
          i32.sub
          local.get 15
          i32.store
          local.get 4
          call $fn_238
          local.get 4
          i32.load offset=4
          local.get 4
          i32.load offset=12
          i32.const 24
          i32.mul
          i32.add
          local.tee 10
          i32.const 4
          i32.sub
          local.get 8
          i32.store
          local.get 10
          i32.const 8
          i32.sub
          local.get 5
          i32.store
          local.get 5
          local.get 0
          i32.load offset=12
          local.tee 10
          i32.ge_s
          br_if 2 (;@1;)
          local.get 9
          local.set 21
          local.get 5
          local.set 9
          local.get 6
          v128.load64_zero offset=16
          local.get 5
          i32.const 3
          i32.shl
          local.tee 22
          local.get 0
          i32.load offset=4
          i32.add
          v128.load64_zero align=4
          f32x4.sub
          local.tee 25
          local.get 25
          f32x4.mul
          local.tee 25
          f32x4.extract_lane 0
          local.get 25
          f32x4.extract_lane 1
          f32.add
          f32.const 0x1p-8 (;=0.00390625;)
          f32.lt
          i32.eqz
          if  ;; label = @4
            local.get 0
            call $fn_238
            local.get 0
            i32.load offset=4
            local.get 0
            i32.load offset=12
            i32.const 3
            i32.shl
            i32.add
            i32.const 8
            i32.sub
            local.get 6
            i64.load offset=16
            i64.store align=4
            local.get 18
            call $fn_238
            local.get 0
            i32.load offset=20
            local.get 0
            i32.load offset=28
            i32.const 2
            i32.shl
            i32.add
            i32.const 4
            i32.sub
            local.get 3
            f32.store
            local.get 17
            call $fn_238
            local.get 0
            i32.load offset=36
            local.get 0
            i32.load offset=44
            i32.add
            i32.const 1
            i32.sub
            i32.const 0
            i32.store8
            local.get 19
            call $fn_238
            local.get 0
            i32.load offset=52
            local.get 0
            i32.load offset=60
            i32.const 2
            i32.shl
            i32.add
            i32.const 4
            i32.sub
            local.get 15
            i32.store
            block  ;; label = @5
              local.get 15
              i32.const 2
              i32.eq
              if  ;; label = @6
                local.get 28
                local.get 29
                f32.mul
                local.get 26
                local.get 27
                f32.mul
                f32.add
                f32.const 0x1.99999ap-1 (;=0.8;)
                f32.lt
                if  ;; label = @7
                  local.get 13
                  local.get 1
                  i32.load offset=12
                  i32.ge_s
                  br_if 6 (;@1;)
                  local.get 6
                  local.get 1
                  i32.load offset=4
                  local.get 11
                  i32.add
                  i64.load offset=8 align=4
                  i64.store offset=8
                  local.get 6
                  i32.const 8
                  i32.add
                  local.get 32
                  call $fn_636
                  drop
                  local.get 8
                  local.get 0
                  i32.load offset=12
                  local.tee 9
                  i32.ge_s
                  br_if 6 (;@1;)
                  local.get 6
                  local.get 0
                  i32.load offset=4
                  local.tee 11
                  local.get 20
                  i32.add
                  v128.load64_zero align=4
                  local.get 6
                  v128.load64_zero offset=8
                  f32x4.add
                  local.tee 25
                  f32x4.extract_lane 1
                  f32.store offset=12
                  local.get 6
                  local.get 25
                  f32x4.extract_lane 0
                  f32.store offset=8
                  local.get 5
                  local.get 9
                  i32.ge_u
                  br_if 6 (;@1;)
                  local.get 25
                  local.get 11
                  local.get 22
                  i32.add
                  v128.load64_zero align=4
                  f32x4.sub
                  local.tee 25
                  local.get 25
                  f32x4.mul
                  local.tee 25
                  f32x4.extract_lane 0
                  local.get 25
                  f32x4.extract_lane 1
                  f32.add
                  f32.const 0x1p-8 (;=0.00390625;)
                  f32.lt
                  br_if 2 (;@5;)
                  local.get 0
                  call $fn_238
                  local.get 0
                  i32.load offset=4
                  local.get 0
                  i32.load offset=12
                  i32.const 3
                  i32.shl
                  i32.add
                  i32.const 8
                  i32.sub
                  local.get 6
                  i64.load offset=8
                  i64.store align=4
                  local.get 18
                  call $fn_238
                  local.get 0
                  i32.load offset=20
                  local.get 0
                  i32.load offset=28
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.const 4
                  i32.sub
                  local.get 3
                  f32.store
                  local.get 17
                  call $fn_238
                  local.get 0
                  i32.load offset=36
                  local.get 0
                  i32.load offset=44
                  i32.add
                  i32.const 1
                  i32.sub
                  i32.const 0
                  i32.store8
                  local.get 19
                  call $fn_238
                  local.get 0
                  i32.load offset=52
                  local.get 0
                  i32.load offset=60
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.const 4
                  i32.sub
                  i32.const 0
                  i32.store
                  local.get 4
                  call $fn_238
                  local.get 4
                  i32.load offset=4
                  local.get 4
                  i32.load offset=12
                  i32.const 24
                  i32.mul
                  i32.add
                  local.tee 11
                  i32.const 4
                  i32.sub
                  local.get 8
                  i32.store
                  local.get 11
                  i32.const 8
                  i32.sub
                  local.get 9
                  i32.store
                  local.get 7
                  call $fn_238
                  local.get 0
                  i32.load offset=104
                  local.get 0
                  i32.load offset=112
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.const 4
                  i32.sub
                  local.get 8
                  i32.store
                  local.get 7
                  call $fn_238
                  local.get 0
                  i32.load offset=104
                  local.get 0
                  i32.load offset=112
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.const 4
                  i32.sub
                  local.get 5
                  i32.store
                  local.get 7
                  call $fn_238
                  local.get 0
                  i32.load offset=104
                  local.get 0
                  i32.load offset=112
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.const 4
                  i32.sub
                  local.get 9
                  i32.store
                  local.get 9
                  local.get 10
                  i32.eq
                  br_if 2 (;@5;)
                  local.get 7
                  call $fn_238
                  local.get 0
                  i32.load offset=104
                  local.get 0
                  i32.load offset=112
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.const 4
                  i32.sub
                  local.get 8
                  i32.store
                  local.get 7
                  call $fn_238
                  local.get 0
                  i32.load offset=104
                  local.get 0
                  i32.load offset=112
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.const 4
                  i32.sub
                  local.get 9
                  i32.store
                  local.get 7
                  call $fn_238
                  local.get 0
                  i32.load offset=104
                  local.get 0
                  i32.load offset=112
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.const 4
                  i32.sub
                  local.get 10
                  i32.store
                  br 2 (;@5;)
                end
                local.get 7
                call $fn_238
                local.get 0
                i32.load offset=104
                local.get 0
                i32.load offset=112
                i32.const 2
                i32.shl
                i32.add
                i32.const 4
                i32.sub
                local.get 8
                i32.store
                local.get 7
                call $fn_238
                local.get 0
                i32.load offset=104
                local.get 0
                i32.load offset=112
                i32.const 2
                i32.shl
                i32.add
                i32.const 4
                i32.sub
                local.get 5
                i32.store
                local.get 7
                call $fn_238
                local.get 0
                i32.load offset=104
                local.get 0
                i32.load offset=112
                i32.const 2
                i32.shl
                i32.add
                i32.const 4
                i32.sub
                local.get 10
                i32.store
                br 1 (;@5;)
              end
              block  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.load8_u offset=188
                  br_table 0 (;@7;) 2 (;@5;) 1 (;@6;) 2 (;@5;)
                end
                local.get 13
                local.get 1
                i32.load offset=12
                i32.ge_s
                br_if 5 (;@1;)
                local.get 6
                local.get 1
                i32.load offset=4
                local.get 11
                i32.add
                i64.load offset=8 align=4
                i64.store offset=8
                block  ;; label = @7
                  local.get 31
                  f32.const 0x0p+0 (;=0;)
                  local.get 28
                  local.get 29
                  f32.mul
                  local.get 26
                  local.get 27
                  f32.mul
                  f32.add
                  f32.const 0x1p+0 (;=1;)
                  f32.add
                  f32.const 0x1p-1 (;=0.5;)
                  f32.mul
                  local.tee 26
                  local.get 26
                  f32.const 0x0p+0 (;=0;)
                  f32.lt
                  select
                  f32.div
                  local.tee 26
                  local.get 30
                  f32.gt
                  br_if 0 (;@7;)
                  local.get 6
                  i32.const 8
                  i32.add
                  local.get 26
                  f32.sqrt
                  f32.neg
                  call $fn_636
                  drop
                  local.get 8
                  local.get 0
                  i32.load offset=12
                  local.tee 11
                  i32.ge_s
                  br_if 6 (;@1;)
                  local.get 6
                  local.get 20
                  local.get 0
                  i32.load offset=4
                  local.tee 15
                  i32.add
                  v128.load64_zero align=4
                  local.get 6
                  v128.load64_zero offset=8
                  f32x4.add
                  local.tee 25
                  f32x4.extract_lane 1
                  f32.store offset=12
                  local.get 6
                  local.get 25
                  f32x4.extract_lane 0
                  f32.store offset=8
                  local.get 5
                  local.get 11
                  i32.ge_u
                  br_if 6 (;@1;)
                  local.get 25
                  local.get 15
                  local.get 22
                  i32.add
                  v128.load64_zero align=4
                  f32x4.sub
                  local.tee 25
                  local.get 25
                  f32x4.mul
                  local.tee 25
                  f32x4.extract_lane 0
                  local.get 25
                  f32x4.extract_lane 1
                  f32.add
                  f32.const 0x1p-8 (;=0.00390625;)
                  f32.lt
                  br_if 0 (;@7;)
                  local.get 0
                  call $fn_238
                  local.get 0
                  i32.load offset=4
                  local.get 0
                  i32.load offset=12
                  i32.const 3
                  i32.shl
                  i32.add
                  i32.const 8
                  i32.sub
                  local.get 6
                  i64.load offset=8
                  i64.store align=4
                  local.get 18
                  call $fn_238
                  local.get 0
                  i32.load offset=20
                  local.get 0
                  i32.load offset=28
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.const 4
                  i32.sub
                  local.get 3
                  f32.store
                  local.get 17
                  call $fn_238
                  local.get 0
                  i32.load offset=36
                  local.get 0
                  i32.load offset=44
                  i32.add
                  i32.const 1
                  i32.sub
                  i32.const 0
                  i32.store8
                  local.get 19
                  call $fn_238
                  local.get 0
                  i32.load offset=52
                  local.get 0
                  i32.load offset=60
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.const 4
                  i32.sub
                  i32.const 0
                  i32.store
                  local.get 4
                  call $fn_238
                  local.get 4
                  i32.load offset=4
                  local.get 4
                  i32.load offset=12
                  i32.const 24
                  i32.mul
                  i32.add
                  local.tee 9
                  i32.const 4
                  i32.sub
                  local.get 8
                  i32.store
                  local.get 9
                  i32.const 8
                  i32.sub
                  local.get 11
                  i32.store
                  local.get 7
                  call $fn_238
                  local.get 0
                  i32.load offset=104
                  local.get 0
                  i32.load offset=112
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.const 4
                  i32.sub
                  local.get 8
                  i32.store
                  local.get 7
                  call $fn_238
                  local.get 0
                  i32.load offset=104
                  local.get 0
                  i32.load offset=112
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.const 4
                  i32.sub
                  local.get 5
                  i32.store
                  local.get 7
                  call $fn_238
                  local.get 0
                  i32.load offset=104
                  local.get 0
                  i32.load offset=112
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.const 4
                  i32.sub
                  local.get 11
                  i32.store
                  local.get 11
                  local.tee 9
                  local.get 10
                  i32.eq
                  br_if 2 (;@5;)
                end
                local.get 7
                call $fn_238
                local.get 0
                i32.load offset=104
                local.get 0
                i32.load offset=112
                i32.const 2
                i32.shl
                i32.add
                i32.const 4
                i32.sub
                local.get 8
                i32.store
                local.get 7
                call $fn_238
                local.get 0
                i32.load offset=104
                local.get 0
                i32.load offset=112
                i32.const 2
                i32.shl
                i32.add
                i32.const 4
                i32.sub
                local.get 9
                i32.store
                local.get 7
                call $fn_238
                local.get 0
                i32.load offset=104
                local.get 0
                i32.load offset=112
                i32.const 2
                i32.shl
                i32.add
                i32.const 4
                i32.sub
                local.get 10
                i32.store
                br 1 (;@5;)
              end
              local.get 7
              call $fn_238
              local.get 0
              i32.load offset=104
              local.get 0
              i32.load offset=112
              i32.const 2
              i32.shl
              i32.add
              i32.const 4
              i32.sub
              local.get 8
              i32.store
              local.get 7
              call $fn_238
              local.get 0
              i32.load offset=104
              local.get 0
              i32.load offset=112
              i32.const 2
              i32.shl
              i32.add
              i32.const 4
              i32.sub
              local.get 5
              i32.store
              local.get 7
              call $fn_238
              local.get 0
              i32.load offset=104
              local.get 0
              i32.load offset=112
              i32.const 2
              i32.shl
              i32.add
              i32.const 4
              i32.sub
              local.get 10
              i32.store
            end
            local.get 4
            call $fn_238
            local.get 4
            i32.load offset=4
            local.get 4
            i32.load offset=12
            i32.const 24
            i32.mul
            i32.add
            local.tee 9
            i32.const 4
            i32.sub
            local.get 8
            i32.store
            local.get 9
            i32.const 8
            i32.sub
            local.get 10
            i32.store
            local.get 10
            local.set 9
          end
          block  ;; label = @4
            local.get 13
            i32.eqz
            if  ;; label = @5
              local.get 5
              local.set 14
              br 1 (;@4;)
            end
            local.get 12
            local.get 1
            i32.load offset=12
            i32.ge_s
            br_if 3 (;@1;)
            block  ;; label = @5
              local.get 1
              i32.load offset=4
              local.get 24
              i32.add
              i32.load offset=16
              local.tee 10
              local.get 5
              i32.eq
              local.tee 12
              br_if 0 (;@5;)
              local.get 8
              local.get 10
              i32.eq
              br_if 0 (;@5;)
              local.get 7
              call $fn_238
              local.get 0
              i32.load offset=104
              local.get 0
              i32.load offset=112
              i32.const 2
              i32.shl
              i32.add
              i32.const 4
              i32.sub
              local.get 10
              i32.store
              local.get 7
              call $fn_238
              local.get 0
              i32.load offset=104
              local.get 0
              i32.load offset=112
              i32.const 2
              i32.shl
              i32.add
              i32.const 4
              i32.sub
              local.get 5
              i32.store
              local.get 7
              call $fn_238
              local.get 0
              i32.load offset=104
              local.get 0
              i32.load offset=112
              i32.const 2
              i32.shl
              i32.add
              i32.const 4
              i32.sub
              local.get 8
              i32.store
            end
            local.get 12
            br_if 0 (;@4;)
            local.get 5
            local.get 21
            i32.eq
            br_if 0 (;@4;)
            local.get 10
            local.get 21
            i32.eq
            br_if 0 (;@4;)
            local.get 7
            call $fn_238
            local.get 0
            i32.load offset=104
            local.get 0
            i32.load offset=112
            i32.const 2
            i32.shl
            i32.add
            i32.const 4
            i32.sub
            local.get 10
            i32.store
            local.get 7
            call $fn_238
            local.get 0
            i32.load offset=104
            local.get 0
            i32.load offset=112
            i32.const 2
            i32.shl
            i32.add
            i32.const 4
            i32.sub
            local.get 21
            i32.store
            local.get 7
            call $fn_238
            local.get 0
            i32.load offset=104
            local.get 0
            i32.load offset=112
            i32.const 2
            i32.shl
            i32.add
            i32.const 4
            i32.sub
            local.get 5
            i32.store
          end
          local.get 13
          local.tee 12
          i32.const 1
          i32.add
          local.tee 13
          local.get 16
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 16
        local.get 1
        i32.load offset=12
        i32.gt_s
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 1
          i32.load offset=4
          local.tee 4
          local.get 23
          i32.const 24
          i32.mul
          i32.add
          i32.load offset=16
          local.tee 1
          local.get 14
          i32.eq
          local.tee 10
          br_if 0 (;@3;)
          local.get 14
          local.get 4
          i32.load offset=16
          local.tee 4
          i32.eq
          br_if 0 (;@3;)
          local.get 1
          local.get 4
          i32.eq
          br_if 0 (;@3;)
          local.get 0
          i32.const 100
          i32.add
          local.tee 5
          call $fn_238
          local.get 0
          i32.load offset=104
          local.get 0
          i32.load offset=112
          i32.const 2
          i32.shl
          i32.add
          i32.const 4
          i32.sub
          local.get 1
          i32.store
          local.get 5
          call $fn_238
          local.get 0
          i32.load offset=104
          local.get 0
          i32.load offset=112
          i32.const 2
          i32.shl
          i32.add
          i32.const 4
          i32.sub
          local.get 14
          i32.store
          local.get 5
          call $fn_238
          local.get 0
          i32.load offset=104
          local.get 0
          i32.load offset=112
          i32.const 2
          i32.shl
          i32.add
          i32.const 4
          i32.sub
          local.get 4
          i32.store
        end
        local.get 10
        br_if 0 (;@2;)
        local.get 9
        local.get 14
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        local.get 9
        i32.eq
        br_if 0 (;@2;)
        local.get 0
        i32.const 100
        i32.add
        local.tee 4
        call $fn_238
        local.get 0
        i32.load offset=104
        local.get 0
        i32.load offset=112
        i32.const 2
        i32.shl
        i32.add
        i32.const 4
        i32.sub
        local.get 1
        i32.store
        local.get 4
        call $fn_238
        local.get 0
        i32.load offset=104
        local.get 0
        i32.load offset=112
        i32.const 2
        i32.shl
        i32.add
        i32.const 4
        i32.sub
        local.get 9
        i32.store
        local.get 4
        call $fn_238
        local.get 0
        i32.load offset=104
        local.get 0
        i32.load offset=112
        i32.const 2
        i32.shl
        i32.add
        i32.const 4
        i32.sub
        local.get 14
        i32.store
      end
      local.get 6
      i32.const 32
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 2755
  ;; Public source: GrAAConvexTessellator::createInsetRings(GrAAConvexTessellator::Ring&, float, float, float, float, GrAAConvexTessellator::Ring**) | src/gpu/ganesh/geometry/GrAAConvexTessellator.cpp | match: exact
  (func $fn_2755 (type 199) (param i32 i32 f32 f32 f32 f32 i32) (result i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=12
        i32.const 3
        i32.lt_s
        br_if 0 (;@2;)
        local.get 0
        i32.const 132
        i32.add
        local.tee 8
        local.get 1
        local.get 8
        i32.eq
        local.tee 9
        i32.const 4
        i32.shl
        i32.add
        local.tee 7
        local.get 0
        i32.load offset=128
        call $fn_444
        local.get 7
        i32.const 0
        i32.store offset=12
        local.get 0
        local.get 1
        local.get 7
        local.get 2
        local.get 3
        local.get 4
        local.get 5
        i32.const 1
        call $fn_1411
        br_if 1 (;@1;)
        local.get 7
        local.get 0
        call $fn_1070
        local.get 7
        local.get 0
        call $fn_1069
        local.get 8
        local.get 1
        local.get 8
        i32.ne
        local.tee 10
        i32.const 4
        i32.shl
        i32.add
        local.tee 1
        local.get 0
        i32.load offset=128
        call $fn_444
        local.get 1
        i32.const 0
        i32.store offset=12
        local.get 0
        local.get 7
        local.get 1
        local.get 2
        local.get 3
        local.get 4
        local.get 5
        i32.const 0
        call $fn_1411
        if  ;; label = @3
          local.get 1
          local.set 7
          br 2 (;@1;)
        end
        local.get 1
        local.get 0
        call $fn_1070
        local.get 1
        local.get 0
        call $fn_1069
        local.get 8
        local.get 9
        i32.const 4
        i32.shl
        i32.add
        local.tee 7
        local.get 0
        i32.load offset=128
        call $fn_444
        local.get 7
        i32.const 0
        i32.store offset=12
        local.get 0
        local.get 1
        local.get 7
        local.get 2
        local.get 3
        local.get 4
        local.get 5
        i32.const 0
        call $fn_1411
        br_if 1 (;@1;)
        local.get 7
        local.get 0
        call $fn_1070
        local.get 7
        local.get 0
        call $fn_1069
        local.get 8
        local.get 10
        i32.const 4
        i32.shl
        i32.add
        local.tee 1
        local.get 0
        i32.load offset=128
        call $fn_444
        local.get 1
        i32.const 0
        i32.store offset=12
        local.get 0
        local.get 7
        local.get 1
        local.get 2
        local.get 3
        local.get 4
        local.get 5
        i32.const 0
        call $fn_1411
        if  ;; label = @3
          local.get 1
          local.set 7
          br 2 (;@1;)
        end
        local.get 1
        local.get 0
        call $fn_1070
        local.get 1
        local.get 0
        call $fn_1069
        local.get 8
        local.get 9
        i32.const 4
        i32.shl
        i32.add
        local.tee 7
        local.get 0
        i32.load offset=128
        call $fn_444
        local.get 7
        i32.const 0
        i32.store offset=12
        local.get 0
        local.get 1
        local.get 7
        local.get 2
        local.get 3
        local.get 4
        local.get 5
        i32.const 0
        call $fn_1411
        br_if 1 (;@1;)
        local.get 7
        local.get 0
        call $fn_1070
        local.get 7
        local.get 0
        call $fn_1069
        local.get 8
        local.get 10
        i32.const 4
        i32.shl
        i32.add
        local.tee 1
        local.get 0
        i32.load offset=128
        call $fn_444
        local.get 1
        i32.const 0
        i32.store offset=12
        local.get 0
        local.get 7
        local.get 1
        local.get 2
        local.get 3
        local.get 4
        local.get 5
        i32.const 0
        call $fn_1411
        if  ;; label = @3
          local.get 1
          local.set 7
          br 2 (;@1;)
        end
        local.get 1
        local.get 0
        call $fn_1070
        local.get 1
        local.get 0
        call $fn_1069
        local.get 8
        local.get 9
        i32.const 4
        i32.shl
        i32.add
        local.tee 7
        local.get 0
        i32.load offset=128
        call $fn_444
        local.get 7
        i32.const 0
        i32.store offset=12
        local.get 0
        local.get 1
        local.get 7
        local.get 2
        local.get 3
        local.get 4
        local.get 5
        i32.const 0
        call $fn_1411
        br_if 1 (;@1;)
        local.get 7
        local.get 0
        call $fn_1070
        local.get 7
        local.get 0
        call $fn_1069
        local.get 8
        local.get 10
        i32.const 4
        i32.shl
        i32.add
        local.tee 1
        local.get 0
        i32.load offset=128
        call $fn_444
        local.get 1
        i32.const 0
        i32.store offset=12
        local.get 0
        local.get 7
        local.get 1
        local.get 2
        local.get 3
        local.get 4
        local.get 5
        i32.const 0
        call $fn_1411
        if  ;; label = @3
          local.get 1
          local.set 7
          br 2 (;@1;)
        end
        local.get 1
        local.get 0
        call $fn_1070
        local.get 1
        local.get 0
        call $fn_1069
        local.get 0
        i32.load offset=184
        i32.const 2
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=12
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        call $fn_3738
      end
      i32.const 0
      return
    end
    local.get 7
    i32.load offset=12
    local.tee 1
    i32.const 3
    i32.ge_s
    if  ;; label = @1
      local.get 7
      local.get 0
      call $fn_1070
      local.get 7
      local.get 0
      call $fn_1069
    end
    local.get 6
    local.get 7
    i32.store
    local.get 1
    i32.const 2
    i32.gt_s)
  ;; Function 2756
  ;; Public source: (anonymous namespace)::gather_lines_and_quads(SkPath const&, SkMatrix const&, SkIRect const&, float, bool, skia_private::TArray<SkPoint, true>*, skia_private::TArray<SkPoint, true>*, skia_private::TArray<SkPoint, true>*, skia_private::TArray<int, true>*, skia_private::TArray<float, true>*)::$_0::operator()(SkPoint const*, SkPoint const*, bool) const | src/gpu/ganesh/ops/AAHairLinePathRenderer.cpp | match: exact
  (func $fn_2756 (type 6) (param i32 i32 i32 i32)
    (local f32 f32 f32 i32 i32 i32 v128 i64 i64 i64 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 7
    global.set 0
    local.get 0
    i32.load
    local.set 8
    local.get 7
    i32.const 3
    i32.store offset=28
    local.get 7
    local.get 2
    i32.store offset=24
    local.get 7
    local.get 7
    i64.load offset=24 align=4
    i64.store
    local.get 7
    i32.const 32
    i32.add
    local.tee 9
    local.get 7
    call $fn_458
    local.get 7
    local.get 7
    v128.load offset=32
    v128.const i32x4 0xbf800000 0xbf800000 0x3f800000 0x3f800000
    f32x4.add
    v128.const i32x4 0xbf800000 0xbf800000 0x3f800000 0x3f800000
    local.get 7
    i32.load8_u offset=48
    select
    local.tee 10
    f32x4.extract_lane 3
    f32.ceil
    local.tee 4
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    local.get 4
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    f32.lt
    select
    local.tee 4
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    local.get 4
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    f32.gt
    select
    i32.trunc_sat_f32_s
    i32.store offset=20
    local.get 7
    local.get 10
    f32x4.extract_lane 2
    f32.ceil
    local.tee 4
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    local.get 4
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    f32.lt
    select
    local.tee 4
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    local.get 4
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    f32.gt
    select
    i32.trunc_sat_f32_s
    i32.store offset=16
    local.get 7
    local.get 10
    f32x4.extract_lane 1
    f32.floor
    local.tee 4
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    local.get 4
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    f32.lt
    select
    local.tee 4
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    local.get 4
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    f32.gt
    select
    i32.trunc_sat_f32_s
    i32.store offset=12
    local.get 7
    local.get 10
    f32x4.extract_lane 0
    f32.floor
    local.tee 4
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    local.get 4
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    f32.lt
    select
    local.tee 4
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    local.get 4
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    f32.gt
    select
    i32.trunc_sat_f32_s
    i32.store offset=8
    local.get 7
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=32 align=8
    block  ;; label = @1
      local.get 9
      local.get 8
      local.get 7
      i32.const 8
      i32.add
      call $fn_248
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 2
        f32.load
        local.get 2
        f32.load offset=8
        local.tee 4
        f32.sub
        local.tee 5
        local.get 5
        f32.mul
        local.get 2
        f32.load offset=4
        local.get 2
        f32.load offset=12
        local.tee 5
        f32.sub
        local.tee 6
        local.get 6
        f32.mul
        f32.add
        f32.const 0x1p-4 (;=0.0625;)
        f32.lt
        br_if 0 (;@2;)
        local.get 4
        local.get 2
        f32.load offset=16
        f32.sub
        local.tee 4
        local.get 4
        f32.mul
        local.get 5
        local.get 2
        f32.load offset=20
        f32.sub
        local.tee 4
        local.get 4
        f32.mul
        f32.add
        f32.const 0x1p-4 (;=0.0625;)
        f32.lt
        br_if 0 (;@2;)
        local.get 2
        i32.const 8
        i32.add
        local.tee 8
        local.get 2
        local.get 2
        i32.const 16
        i32.add
        local.tee 9
        call $fn_1913
        local.tee 4
        f32.const 0x1p-4 (;=0.0625;)
        f32.lt
        br_if 0 (;@2;)
        local.get 9
        local.get 8
        local.get 2
        call $fn_1913
        f32.const 0x1p-4 (;=0.0625;)
        f32.lt
        br_if 0 (;@2;)
        i32.const 0
        local.set 3
        local.get 4
        f32.const 0x1.de84p+14 (;=30625;)
        f32.le
        i32.eqz
        if  ;; label = @3
          i32.const 4
          local.get 4
          f32.const 0x1.de84p+14 (;=30625;)
          f32.div
          i32.reinterpret_f32
          i32.const 23
          i32.shr_u
          i32.const 255
          i32.and
          local.tee 3
          i32.const 126
          i32.sub
          local.tee 8
          i32.const 0
          local.get 3
          local.get 8
          i32.ge_u
          select
          local.tee 3
          local.get 3
          i32.const 4
          i32.ge_u
          select
          local.set 3
        end
        local.get 0
        i32.load offset=20
        i32.load8_u
        local.set 9
        local.get 0
        i32.load offset=24
        i32.load
        i32.const 3
        call $fn_470
        local.tee 8
        local.get 1
        local.get 2
        local.get 9
        select
        local.tee 1
        i64.load align=4
        i64.store align=4
        local.get 8
        local.get 1
        i64.load offset=8 align=4
        i64.store offset=8 align=4
        local.get 8
        local.get 1
        i64.load offset=16 align=4
        i64.store offset=16 align=4
        local.get 0
        i32.load offset=28
        i32.load
        i32.const 1
        call $fn_408
        local.get 3
        i32.store
        local.get 0
        i32.load offset=32
        local.tee 0
        local.get 0
        i32.load
        i32.const 1
        local.get 3
        i32.shl
        i32.add
        i32.store
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=8
      i32.load
      i32.const 4
      call $fn_470
      local.tee 1
      local.get 2
      i64.load align=4
      local.tee 11
      i64.store align=4
      local.get 1
      local.get 2
      i64.load offset=8 align=4
      local.tee 12
      i64.store offset=8 align=4
      local.get 1
      local.get 2
      i64.load offset=8 align=4
      local.tee 13
      i64.store offset=16 align=4
      local.get 1
      local.get 2
      i64.load offset=16 align=4
      local.tee 14
      i64.store offset=24 align=4
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 11
      i32.wrap_i64
      f32.reinterpret_i32
      local.get 12
      i32.wrap_i64
      f32.reinterpret_i32
      f32.ne
      br_if 0 (;@1;)
      local.get 11
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      f32.reinterpret_i32
      local.get 12
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      f32.reinterpret_i32
      f32.ne
      br_if 0 (;@1;)
      local.get 13
      i32.wrap_i64
      f32.reinterpret_i32
      local.get 14
      i32.wrap_i64
      f32.reinterpret_i32
      f32.ne
      br_if 0 (;@1;)
      local.get 13
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      f32.reinterpret_i32
      local.get 14
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      f32.reinterpret_i32
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      i32.const 1
      i32.store8
      local.get 0
      i32.load offset=16
      local.get 1
      i64.load align=4
      i64.store align=4
    end
    local.get 7
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 2757
  ;; Public source: GrOpFlushState::~GrOpFlushState() | src/gpu/ganesh/GrOpFlushState.cpp | match: exact
  ;; Initial table slot: 8215
  (func $fn_2757 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i64)
    local.get 0
    i32.const 36
    i32.add
    local.tee 2
    call $fn_1163
    local.get 0
    i32.const 76
    i32.add
    local.tee 3
    call $fn_1163
    local.get 0
    i32.const 116
    i32.add
    local.tee 4
    call $fn_1163
    local.get 0
    i64.const 0
    i64.store offset=172 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=156 align=4
    local.get 0
    i32.const 8
    i32.add
    local.tee 5
    call $fn_1972
    local.get 0
    i32.const 0
    i32.store8 offset=192
    local.get 0
    i64.const 0
    i64.store offset=184
    local.get 0
    i32.load offset=212
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i64.load
      i64.const 1
      i64.add
      local.tee 6
      i64.store offset=8
      local.get 1
      local.get 6
      i64.store
    end
    local.get 4
    call $fn_1270
    drop
    local.get 3
    call $fn_1270
    drop
    local.get 2
    call $fn_1270
    drop
    local.get 5
    call $fn_280
    drop
    local.get 0)
  ;; Function 2758
  ;; Public source: GrOpFlushState::reset() | src/gpu/ganesh/GrOpFlushState.cpp | match: exact
  (func $fn_2758 (type 0) (param i32)
    (local i64)
    local.get 0
    i32.const 36
    i32.add
    call $fn_1163
    local.get 0
    i32.const 76
    i32.add
    call $fn_1163
    local.get 0
    i32.const 116
    i32.add
    call $fn_1163
    local.get 0
    i64.const 0
    i64.store offset=172 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=156 align=4
    local.get 0
    i32.const 8
    i32.add
    call $fn_1972
    local.get 0
    i32.const 0
    i32.store8 offset=192
    local.get 0
    i64.const 0
    i64.store offset=184
    local.get 0
    i32.load offset=212
    local.tee 0
    if  ;; label = @1
      local.get 0
      local.get 0
      i64.load
      i64.const 1
      i64.add
      local.tee 1
      i64.store offset=8
      local.get 0
      local.get 1
      i64.store
    end)
  ;; Function 2759
  ;; Public source: SkLatticeIter::~SkLatticeIter() | src/gpu/ganesh/Device.cpp (shared by several files) | match: exact
  (func $fn_2759 (type 1) (param i32) (result i32)
    local.get 0
    i32.load8_u offset=68
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=60
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load8_u offset=56
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=48
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load8_u offset=44
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=36
      call $free_if_nonzero_208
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
    i32.load8_u offset=20
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=12
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load8_u offset=8
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load
      call $free_if_nonzero_208
    end
    local.get 0)
  ;; Function 2760
  ;; Public source: GrStyledShape::GrStyledShape(SkRRect const&, SkPathDirection, unsigned int, bool, GrStyle const&, GrStyledShape::DoSimplify) | src/gpu/ganesh/Device.cpp (shared by several files) | match: close
  (func $fn_2760 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.const 65539
    i32.store offset=52
    local.get 0
    local.get 1
    i32.load offset=48
    i32.store offset=48
    local.get 0
    local.get 1
    v128.load offset=32 align=4
    v128.store offset=32 align=4
    local.get 0
    local.get 1
    v128.load offset=16 align=4
    v128.store offset=16 align=4
    local.get 0
    local.get 1
    v128.load align=4
    v128.store align=4
    local.get 0
    local.get 3
    v128.load align=4
    v128.store offset=56 align=4
    local.get 3
    i32.load offset=16
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 0
    i32.const 0
    i32.store offset=108
    local.get 0
    i64.const 0
    i64.store offset=80
    local.get 0
    local.get 1
    i32.store offset=72
    local.get 0
    local.get 3
    i32.load offset=20
    i32.store offset=76
    local.get 0
    local.get 3
    f32.load offset=24
    f32.store offset=80
    block  ;; label = @1
      local.get 3
      i32.load offset=52
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      i32.const 0
      call $free_if_nonzero_208
      block (result i32)  ;; label = @2
        local.get 1
        i32.const 6
        i32.ge_s
        if  ;; label = @3
          local.get 1
          i32.const 4
          call $fn_277
          br 1 (;@2;)
        end
        local.get 0
        i32.const 88
        i32.add
        i32.const 0
        local.get 1
        i32.const 0
        i32.gt_s
        select
      end
      local.set 5
      local.get 0
      local.get 1
      i32.store offset=108
      local.get 0
      local.get 5
      i32.store offset=84
      local.get 3
      i32.load offset=52
      i32.const 2
      i32.shl
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      local.get 3
      i32.load offset=28
      local.get 1
      memory.copy
    end
    local.get 0
    i32.const 0
    i32.store offset=176
    local.get 0
    i32.const 0
    i32.store offset=136
    local.get 0
    i32.const 0
    i32.store8 offset=132
    local.get 0
    i32.const 0
    i32.store8 offset=124
    local.get 0
    i32.const 0
    i32.store16 offset=120
    local.get 0
    i64.const 0
    i64.store offset=112
    local.get 0
    local.get 2
    i32.store8 offset=53
    local.get 0
    i32.const 1
    i32.store8 offset=54
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=52
      i32.const 4
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.load8_u offset=4
        local.tee 1
        i32.const 2
        i32.and
        i32.const 1
        i32.shr_u
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        local.get 1
        i32.const 2
        i32.xor
        i32.store8 offset=4
        br 1 (;@1;)
      end
      local.get 0
      i32.const 0
      i32.store8 offset=55
    end
    local.get 4
    if  ;; label = @1
      local.get 0
      call $fn_1743
    end
    local.get 0)
  ;; Function 2761
  (func $fn_2761 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 11
    global.set 0
    local.get 0
    i32.load
    local.tee 6
    i32.load
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 0
      i32.load offset=12
      local.set 4
      local.get 11
      i32.const 28
      i32.add
      local.get 11
      i32.const 12
      i32.add
      local.get 0
      i32.load offset=4
      i32.load
      local.get 0
      i32.load offset=8
      i32.load
      i32.const 52
      i32.mul
      i32.add
      i32.load
      i32.const 8
      i32.add
      call $fn_939
      local.tee 6
      local.get 4
      i32.load offset=296
      i32.const 20
      i32.add
      call $fn_1856
      local.get 6
      call $fn_251
      local.get 4
      i32.load offset=296
      local.set 6
      local.get 0
      i32.load offset=32
      i32.load
      local.set 16
      local.get 0
      i32.load offset=28
      i32.load
      local.set 19
      local.get 0
      i32.load offset=24
      i32.load
      local.set 17
      local.get 0
      i32.load offset=20
      i32.load
      local.set 8
      local.get 0
      i32.load
      i32.load
      local.set 7
      local.get 0
      i32.load offset=16
      i32.load
      local.get 0
      i32.load offset=8
      i32.load
      local.get 11
      local.get 11
      i32.load offset=28
      i32.store offset=8
      local.get 11
      i32.const 0
      i32.store offset=28
      local.get 4
      i32.const 304
      i32.add
      local.set 10
      i32.const 76
      i32.mul
      i32.add
      local.set 5
      local.get 4
      i32.const 236
      i32.add
      local.set 3
      global.get 0
      i32.const 16
      i32.sub
      local.tee 13
      global.set 0
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 6
            i32.load offset=4
            local.tee 4
            local.get 4
            i32.load
            i32.load offset=32
            call_indirect (type 1)
            br_if 0 (;@4;)
            local.get 6
            i32.load offset=4
            i32.load offset=16
            local.tee 4
            i32.load8_u offset=64
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 4
              i32.const 48
              i32.add
              local.get 13
              i32.const 12
              i32.add
              i32.const 31181
              call $fn_236
              local.tee 4
              call $fn_352
              local.get 4
              call $fn_209
              drop
            end
            local.get 6
            i32.load offset=8
            local.tee 4
            if (result i32)  ;; label = @5
              local.get 4
              local.get 4
              i32.load
              i32.load offset=20
              call_indirect (type 1)
            else
              i32.const 0
            end
            local.get 6
            i32.load offset=28
            local.tee 15
            i32.const 37
            i32.ge_u
            br_if 1 (;@3;)
            local.get 6
            i32.load offset=4
            local.set 14
            i32.load8_s offset=4
            local.set 9
            local.get 6
            i32.load8_u offset=68
            local.set 12
            local.get 11
            i32.load offset=8
            local.set 4
            local.get 11
            i32.const 0
            i32.store offset=8
            local.get 13
            local.get 4
            i32.store offset=8
            local.get 6
            local.set 4
            local.get 5
            local.set 6
            local.get 8
            local.set 5
            i64.const 1048576
            local.get 15
            i64.extend_i32_u
            i64.shr_u
            i32.wrap_i64
            i32.const 1
            i32.and
            local.set 18
            i32.const 2
            i32.const 2
            i32.const 1
            local.get 12
            i32.const 1
            i32.and
            select
            local.get 9
            i32.const 1
            i32.gt_s
            select
            local.set 15
            local.get 3
            local.set 8
            global.get 0
            i32.const 352
            i32.sub
            local.tee 3
            global.set 0
            block  ;; label = @5
              block  ;; label = @6
                local.get 19
                i32.const 3
                i32.eq
                if  ;; label = @7
                  local.get 14
                  i32.load offset=8
                  i32.load offset=120
                  i32.load8_u offset=22
                  i32.const 64
                  i32.and
                  br_if 1 (;@6;)
                end
                local.get 7
                i32.const 0
                i32.le_s
                br_if 1 (;@5;)
                i32.const 0
                local.set 2
                loop  ;; label = @7
                  local.get 3
                  local.get 8
                  i64.load offset=32 align=4
                  i64.store offset=288
                  local.get 3
                  local.get 8
                  v128.load offset=16 align=4
                  v128.store offset=272 align=8
                  local.get 3
                  local.get 8
                  v128.load align=4
                  v128.store offset=256 align=8
                  local.get 6
                  local.get 2
                  i32.const 76
                  i32.mul
                  i32.add
                  local.tee 5
                  i32.load offset=52
                  local.tee 9
                  if  ;; label = @8
                    local.get 3
                    i32.const 256
                    i32.add
                    local.get 9
                    call $via_picture_recorder_finish_589
                  end
                  local.get 3
                  i32.const 0
                  i32.store offset=244
                  local.get 3
                  v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
                  v128.store offset=228 align=4
                  local.get 3
                  i32.const 0
                  i32.store offset=192
                  local.get 3
                  v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
                  v128.store offset=176 align=4
                  local.get 3
                  local.get 5
                  i32.load offset=72
                  i32.store offset=248
                  block  ;; label = @8
                    local.get 5
                    i32.load offset=48
                    local.tee 12
                    if  ;; label = @9
                      local.get 3
                      i32.const 88
                      i32.add
                      local.tee 9
                      local.get 12
                      local.get 3
                      i32.const 256
                      i32.add
                      call $fn_881
                      local.get 3
                      local.get 3
                      i32.load offset=136
                      i32.store offset=192
                      local.get 3
                      local.get 3
                      v128.load offset=120 align=4
                      v128.store offset=176 align=8
                      local.get 3
                      local.get 3
                      v128.load offset=104 align=4
                      v128.store offset=160 align=8
                      local.get 3
                      local.get 3
                      v128.load offset=88 align=4
                      v128.store offset=144 align=8
                      local.get 5
                      i32.load offset=48
                      local.set 20
                      local.get 9
                      local.get 5
                      i32.const 32
                      i32.add
                      local.get 5
                      i32.const 16
                      i32.add
                      call $via_image_filter_make_image_495
                      local.get 3
                      local.get 9
                      i32.const 908636
                      local.get 3
                      i32.load8_u offset=128
                      select
                      local.tee 12
                      v128.load offset=8 align=4
                      v128.store offset=320 align=8
                      local.get 3
                      local.get 12
                      v128.load offset=24 align=4
                      v128.store offset=336 align=8
                      local.get 12
                      i64.load align=4
                      local.set 25
                      local.get 3
                      local.get 20
                      i32.store offset=296
                      local.get 3
                      i32.const 4
                      i32.store offset=300
                      local.get 3
                      i32.const 4
                      i32.store offset=308
                      local.get 3
                      local.get 25
                      i64.store offset=312
                      local.get 3
                      local.get 3
                      i64.load offset=296 align=4
                      i64.store offset=8
                      local.get 3
                      local.get 3
                      i32.const 48
                      i32.add
                      local.tee 12
                      i32.store offset=304
                      local.get 3
                      local.get 3
                      i64.load offset=304 align=4
                      i64.store offset=16
                      local.get 3
                      i32.const 312
                      i32.add
                      local.get 3
                      i32.const 16
                      i32.add
                      local.get 3
                      i32.const 8
                      i32.add
                      call $fn_362
                      local.get 9
                      local.get 12
                      i32.const 908636
                      call $fn_881
                      local.get 3
                      local.get 3
                      i32.load offset=136
                      i32.store offset=244
                      local.get 3
                      local.get 3
                      v128.load offset=120 align=4
                      v128.store offset=228 align=4
                      local.get 3
                      local.get 3
                      v128.load offset=104 align=4
                      v128.store offset=212 align=4
                      local.get 3
                      local.get 3
                      v128.load offset=88 align=4
                      v128.store offset=196 align=4
                      br 1 (;@8;)
                    end
                    local.get 3
                    i32.const 88
                    i32.add
                    local.get 5
                    i32.const 32
                    i32.add
                    local.get 3
                    i32.const 256
                    i32.add
                    call $fn_446
                    local.get 3
                    local.get 3
                    i32.load offset=136
                    i32.store offset=192
                    local.get 3
                    local.get 3
                    v128.load offset=120 align=4
                    v128.store offset=176 align=8
                    local.get 3
                    local.get 3
                    v128.load offset=104 align=4
                    v128.store offset=160 align=8
                    local.get 3
                    local.get 3
                    v128.load offset=88 align=4
                    v128.store offset=144 align=8
                    local.get 5
                    f32.load offset=16
                    local.set 21
                    local.get 5
                    f32.load offset=24
                    local.set 22
                    local.get 5
                    f32.load offset=20
                    local.set 23
                    local.get 5
                    f32.load offset=28
                    local.set 24
                    local.get 3
                    i32.const 0
                    i32.store offset=244
                    local.get 3
                    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
                    v128.store offset=228 align=4
                    local.get 3
                    local.get 24
                    f32.store offset=224
                    local.get 3
                    local.get 23
                    f32.store offset=220
                    local.get 3
                    local.get 24
                    f32.store offset=216
                    local.get 3
                    local.get 23
                    f32.store offset=212
                    local.get 3
                    local.get 22
                    f32.store offset=208
                    local.get 3
                    local.get 22
                    f32.store offset=204
                    local.get 3
                    local.get 21
                    f32.store offset=200
                    local.get 3
                    local.get 21
                    f32.store offset=196
                  end
                  local.get 5
                  i32.load
                  local.tee 9
                  if  ;; label = @8
                    local.get 9
                    i32.const 1
                    i32.atomic.rmw.add offset=4
                    drop
                  end
                  local.get 3
                  local.get 9
                  i32.store offset=36
                  local.get 3
                  local.get 5
                  i32.load16_u offset=8
                  i32.store16 offset=44
                  local.get 3
                  local.get 5
                  i32.load offset=4
                  i32.store offset=40
                  local.get 5
                  i32.load offset=12
                  local.set 12
                  local.get 13
                  i32.load offset=8
                  local.tee 9
                  if  ;; label = @8
                    local.get 9
                    i32.const 1
                    i32.atomic.rmw.add offset=4
                    drop
                  end
                  local.get 3
                  local.get 9
                  i32.store offset=32
                  local.get 14
                  local.get 3
                  i32.const 36
                  i32.add
                  local.get 12
                  local.get 3
                  i32.const 32
                  i32.add
                  local.get 17
                  local.get 5
                  i32.const 56
                  i32.add
                  local.get 18
                  local.get 19
                  local.get 15
                  local.get 3
                  i32.const 144
                  i32.add
                  i32.const 0
                  local.get 5
                  i32.const 16
                  i32.add
                  local.get 16
                  select
                  call $fn_6351
                  local.set 9
                  block  ;; label = @8
                    local.get 3
                    i32.load offset=32
                    local.tee 5
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 5
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 5
                    local.get 5
                    i32.load
                    i32.load offset=8
                    call_indirect (type 0)
                  end
                  block  ;; label = @8
                    local.get 3
                    i32.load offset=36
                    local.tee 5
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 5
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 5
                    local.get 5
                    i32.load
                    i32.load offset=4
                    call_indirect (type 0)
                  end
                  local.get 3
                  i32.const 0
                  i32.store offset=104
                  local.get 4
                  local.get 10
                  local.get 9
                  local.get 3
                  i32.const 88
                  i32.add
                  local.tee 9
                  call $fn_454
                  block  ;; label = @8
                    local.get 9
                    local.get 3
                    i32.load offset=104
                    local.tee 5
                    i32.eq
                    if (result i32)  ;; label = @9
                      i32.const 16
                    else
                      local.get 5
                      i32.eqz
                      br_if 1 (;@8;)
                      i32.const 20
                    end
                    local.set 9
                    local.get 5
                    local.get 5
                    i32.load
                    local.get 9
                    i32.add
                    i32.load
                    call_indirect (type 0)
                  end
                  local.get 2
                  i32.const 1
                  i32.add
                  local.tee 2
                  local.get 7
                  i32.ne
                  br_if 0 (;@7;)
                end
                br 1 (;@5;)
              end
              block  ;; label = @6
                local.get 2
                br_if 0 (;@6;)
                local.get 7
                i32.const 512
                i32.gt_s
                br_if 0 (;@6;)
                local.get 13
                i32.load offset=8
                local.set 2
                local.get 13
                i32.const 0
                i32.store offset=8
                local.get 3
                local.get 2
                i32.store offset=28
                local.get 6
                local.get 7
                local.get 5
                local.get 17
                i32.const 0
                local.get 18
                local.get 15
                local.get 16
                local.get 8
                local.get 3
                i32.const 28
                i32.add
                call $fn_6348
                local.set 6
                block  ;; label = @7
                  local.get 3
                  i32.load offset=28
                  local.tee 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 2
                  local.get 2
                  i32.load
                  i32.load offset=8
                  call_indirect (type 0)
                end
                local.get 3
                i32.const 0
                i32.store offset=160
                local.get 4
                local.get 10
                local.get 6
                local.get 3
                i32.const 144
                i32.add
                local.tee 6
                call $fn_454
                local.get 6
                local.get 3
                i32.load offset=160
                local.tee 2
                i32.eq
                if (result i32)  ;; label = @7
                  i32.const 16
                else
                  local.get 2
                  i32.eqz
                  br_if 2 (;@5;)
                  i32.const 20
                end
                local.set 6
                local.get 2
                local.get 2
                i32.load
                local.get 6
                i32.add
                i32.load
                call_indirect (type 0)
                br 1 (;@5;)
              end
              local.get 13
              i32.load offset=8
              local.set 2
              local.get 13
              i32.const 0
              i32.store offset=8
              local.get 3
              local.get 8
              i32.store offset=172
              local.get 3
              local.get 16
              i32.store offset=168
              local.get 3
              local.get 18
              i32.store8 offset=164
              local.get 3
              i32.const 0
              i32.store offset=160
              local.get 3
              local.get 17
              i32.store offset=156
              local.get 3
              local.get 14
              i32.store offset=152
              local.get 3
              local.get 10
              i32.store offset=148
              local.get 3
              local.get 4
              i32.store offset=144
              block  ;; label = @6
                local.get 2
                i32.eqz
                if  ;; label = @7
                  local.get 3
                  i32.const 0
                  i32.store offset=184
                  local.get 3
                  local.get 7
                  i32.store offset=180
                  local.get 3
                  i32.const 0
                  i32.store offset=176
                  br 1 (;@6;)
                end
                local.get 2
                i32.const 1
                i32.atomic.rmw.add offset=4
                drop
                local.get 3
                i32.const 0
                i32.store offset=184
                local.get 3
                local.get 7
                i32.store offset=180
                local.get 3
                local.get 2
                i32.store offset=176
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
              block  ;; label = @6
                local.get 15
                i32.const -3
                i32.and
                i32.eqz
                if  ;; label = @7
                  local.get 3
                  i32.load offset=180
                  i32.const 0
                  i32.le_s
                  br_if 1 (;@6;)
                  loop  ;; label = @8
                    i32.const 0
                    local.set 4
                    i32.const 0
                    local.set 2
                    local.get 3
                    i32.load offset=172
                    local.tee 7
                    i32.load offset=36
                    local.tee 8
                    i32.const 192
                    i32.and
                    i32.const 128
                    i32.eq
                    if  ;; label = @9
                      local.get 7
                      i32.const 15
                      i32.const 15
                      i32.const 15
                      i32.const 192
                      local.get 7
                      f32.load offset=32
                      f32.const 0x1p+0 (;=1;)
                      f32.ne
                      select
                      local.get 7
                      f32.load offset=28
                      f32.const 0x0p+0 (;=0;)
                      f32.ne
                      select
                      local.get 7
                      f32.load offset=24
                      f32.const 0x0p+0 (;=0;)
                      f32.ne
                      select
                      local.tee 8
                      i32.store offset=36
                    end
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 3
                        i32.load offset=180
                        i32.const 0
                        i32.le_s
                        br_if 0 (;@10;)
                        i32.const 0
                        local.set 7
                        local.get 8
                        i32.const 8
                        i32.and
                        i32.eqz
                        if  ;; label = @11
                          loop  ;; label = @12
                            local.get 6
                            local.get 3
                            i32.load offset=184
                            i32.const 76
                            i32.mul
                            i32.add
                            local.get 7
                            i32.const 76
                            i32.mul
                            i32.add
                            i32.load offset=52
                            local.tee 4
                            if (result i32)  ;; label = @13
                              local.get 4
                              i32.load offset=36
                              local.tee 8
                              i32.const 192
                              i32.and
                              i32.const 128
                              i32.eq
                              if  ;; label = @14
                                local.get 4
                                i32.const 15
                                i32.const 15
                                i32.const 15
                                i32.const 192
                                local.get 4
                                f32.load offset=32
                                f32.const 0x1p+0 (;=1;)
                                f32.ne
                                select
                                local.get 4
                                f32.load offset=28
                                f32.const 0x0p+0 (;=0;)
                                f32.ne
                                select
                                local.get 4
                                f32.load offset=24
                                f32.const 0x0p+0 (;=0;)
                                f32.ne
                                select
                                local.tee 8
                                i32.store offset=36
                              end
                              i32.const 2
                              i32.const 1
                              local.get 8
                              i32.const 8
                              i32.and
                              select
                            else
                              i32.const 1
                            end
                            local.get 2
                            i32.add
                            local.tee 2
                            i32.const 4096
                            i32.gt_s
                            br_if 3 (;@9;)
                            local.get 7
                            i32.const 1
                            i32.add
                            local.tee 7
                            local.get 3
                            i32.load offset=180
                            i32.lt_s
                            br_if 0 (;@12;)
                          end
                          br 1 (;@10;)
                        end
                        loop  ;; label = @11
                          block  ;; label = @12
                            local.get 6
                            local.get 3
                            i32.load offset=184
                            i32.const 76
                            i32.mul
                            i32.add
                            local.get 7
                            i32.const 76
                            i32.mul
                            i32.add
                            i32.load offset=52
                            local.tee 2
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 2
                            i32.load offset=36
                            i32.const 192
                            i32.and
                            i32.const 128
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 2
                            i32.const 15
                            i32.const 15
                            i32.const 15
                            i32.const 192
                            local.get 2
                            f32.load offset=32
                            f32.const 0x1p+0 (;=1;)
                            f32.ne
                            select
                            local.get 2
                            f32.load offset=28
                            f32.const 0x0p+0 (;=0;)
                            f32.ne
                            select
                            local.get 2
                            f32.load offset=24
                            f32.const 0x0p+0 (;=0;)
                            f32.ne
                            select
                            i32.store offset=36
                          end
                          local.get 4
                          i32.const 2
                          i32.add
                          local.tee 4
                          i32.const 4096
                          i32.gt_s
                          br_if 2 (;@9;)
                          local.get 7
                          i32.const 1
                          i32.add
                          local.tee 7
                          local.get 3
                          i32.load offset=180
                          i32.lt_s
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 3
                      i32.load offset=180
                      local.set 7
                    end
                    local.get 3
                    i32.const 144
                    i32.add
                    local.get 6
                    local.get 7
                    local.get 15
                    call $fn_1601
                    local.get 3
                    i32.load offset=180
                    i32.const 0
                    i32.gt_s
                    br_if 0 (;@8;)
                  end
                  br 1 (;@6;)
                end
                local.get 8
                i32.load offset=36
                local.tee 2
                i32.const 192
                i32.and
                i32.const 128
                i32.eq
                if  ;; label = @7
                  local.get 8
                  i32.const 15
                  i32.const 15
                  i32.const 15
                  i32.const 192
                  local.get 8
                  f32.load offset=32
                  f32.const 0x1p+0 (;=1;)
                  f32.ne
                  select
                  local.get 8
                  f32.load offset=28
                  f32.const 0x0p+0 (;=0;)
                  f32.ne
                  select
                  local.get 8
                  f32.load offset=24
                  f32.const 0x0p+0 (;=0;)
                  f32.ne
                  select
                  local.tee 2
                  i32.store offset=36
                end
                local.get 3
                i32.load offset=180
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                i32.const 0
                local.set 8
                local.get 2
                i32.const 8
                i32.and
                i32.eqz
                if  ;; label = @7
                  i32.const 0
                  local.set 4
                  i32.const 0
                  local.set 2
                  loop  ;; label = @8
                    local.get 6
                    local.get 3
                    i32.load offset=184
                    i32.const 76
                    i32.mul
                    i32.add
                    local.get 8
                    i32.const 76
                    i32.mul
                    i32.add
                    local.tee 14
                    i32.load offset=52
                    local.tee 10
                    if (result i32)  ;; label = @9
                      local.get 10
                      i32.load offset=36
                      local.tee 7
                      i32.const 192
                      i32.and
                      i32.const 128
                      i32.eq
                      if  ;; label = @10
                        local.get 10
                        i32.const 15
                        i32.const 15
                        i32.const 15
                        i32.const 192
                        local.get 10
                        f32.load offset=32
                        f32.const 0x1p+0 (;=1;)
                        f32.ne
                        select
                        local.get 10
                        f32.load offset=28
                        f32.const 0x0p+0 (;=0;)
                        f32.ne
                        select
                        local.get 10
                        f32.load offset=24
                        f32.const 0x0p+0 (;=0;)
                        f32.ne
                        select
                        local.tee 7
                        i32.store offset=36
                      end
                      i32.const 2
                      i32.const 1
                      local.get 7
                      i32.const 8
                      i32.and
                      select
                    else
                      i32.const 1
                    end
                    local.get 4
                    i32.add
                    local.set 4
                    block  ;; label = @9
                      block  ;; label = @10
                        block (result i32)  ;; label = @11
                          block  ;; label = @12
                            local.get 2
                            i32.const 1
                            i32.ne
                            if  ;; label = @13
                              local.get 14
                              i32.load offset=72
                              i32.eqz
                              br_if 1 (;@12;)
                            end
                            i32.const 1
                            local.get 4
                            i32.const 512
                            i32.le_s
                            br_if 1 (;@11;)
                            drop
                            local.get 3
                            i32.const 144
                            i32.add
                            local.get 6
                            local.get 8
                            local.get 2
                            call $fn_1601
                            br 3 (;@9;)
                          end
                          local.get 4
                          i32.const 4096
                          i32.gt_s
                          br_if 1 (;@10;)
                          i32.const 0
                        end
                        local.set 2
                        local.get 8
                        i32.const 1
                        i32.add
                        local.tee 8
                        local.get 3
                        i32.load offset=180
                        local.tee 7
                        i32.lt_s
                        br_if 2 (;@8;)
                        local.get 3
                        i32.const 144
                        i32.add
                        local.get 6
                        local.get 7
                        local.get 2
                        call $fn_1601
                        br 1 (;@9;)
                      end
                      local.get 3
                      i32.const 144
                      i32.add
                      local.get 6
                      local.get 8
                      i32.const 0
                      call $fn_1601
                    end
                    i32.const 0
                    local.set 8
                    i32.const 0
                    local.set 4
                    i32.const 0
                    local.set 2
                    local.get 3
                    i32.load offset=180
                    i32.const 0
                    i32.gt_s
                    br_if 0 (;@8;)
                  end
                  br 1 (;@6;)
                end
                i32.const 0
                local.set 4
                i32.const 0
                local.set 2
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 6
                    local.get 3
                    i32.load offset=184
                    i32.const 76
                    i32.mul
                    i32.add
                    local.get 8
                    i32.const 76
                    i32.mul
                    i32.add
                    local.tee 10
                    i32.load offset=52
                    local.tee 7
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 7
                    i32.load offset=36
                    i32.const 192
                    i32.and
                    i32.const 128
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 7
                    i32.const 15
                    i32.const 15
                    i32.const 15
                    i32.const 192
                    local.get 7
                    f32.load offset=32
                    f32.const 0x1p+0 (;=1;)
                    f32.ne
                    select
                    local.get 7
                    f32.load offset=28
                    f32.const 0x0p+0 (;=0;)
                    f32.ne
                    select
                    local.get 7
                    f32.load offset=24
                    f32.const 0x0p+0 (;=0;)
                    f32.ne
                    select
                    i32.store offset=36
                  end
                  local.get 4
                  i32.const 2
                  i32.add
                  local.set 4
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block (result i32)  ;; label = @11
                          block  ;; label = @12
                            local.get 2
                            i32.const 1
                            i32.eq
                            br_if 0 (;@12;)
                            local.get 10
                            i32.load offset=72
                            br_if 0 (;@12;)
                            local.get 4
                            i32.const 4096
                            i32.gt_s
                            br_if 2 (;@10;)
                            i32.const 0
                            br 1 (;@11;)
                          end
                          local.get 4
                          i32.const 512
                          i32.gt_s
                          br_if 2 (;@9;)
                          i32.const 1
                        end
                        local.set 2
                        local.get 8
                        i32.const 1
                        i32.add
                        local.tee 8
                        local.get 3
                        i32.load offset=180
                        local.tee 7
                        i32.lt_s
                        br_if 3 (;@7;)
                        local.get 3
                        i32.const 144
                        i32.add
                        local.get 6
                        local.get 7
                        local.get 2
                        call $fn_1601
                        br 2 (;@8;)
                      end
                      local.get 3
                      i32.const 144
                      i32.add
                      local.get 6
                      local.get 8
                      i32.const 0
                      call $fn_1601
                      br 1 (;@8;)
                    end
                    local.get 3
                    i32.const 144
                    i32.add
                    local.get 6
                    local.get 8
                    local.get 2
                    call $fn_1601
                  end
                  i32.const 0
                  local.set 8
                  i32.const 0
                  local.set 4
                  i32.const 0
                  local.set 2
                  local.get 3
                  i32.load offset=180
                  i32.const 0
                  i32.gt_s
                  br_if 0 (;@7;)
                end
              end
              local.get 3
              i32.load offset=176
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
              local.get 2
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 3
            i32.const 352
            i32.add
            global.set 0
            local.get 13
            i32.load offset=8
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
          local.get 13
          i32.const 16
          i32.add
          global.set 0
          br 1 (;@2;)
        end
        unreachable
      end
      block  ;; label = @2
        local.get 11
        i32.load offset=8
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
        local.get 2
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      block  ;; label = @2
        local.get 11
        i32.load offset=28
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
        local.get 2
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 0
      i32.load
      local.set 6
    end
    local.get 0
    i32.load offset=8
    local.get 1
    i32.store
    local.get 6
    i32.const 0
    i32.store
    local.get 0
    i32.load offset=20
    i32.const 0
    i32.store
    local.get 11
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 2762
  (func $fn_2762 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 7
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            local.get 1
            i32.load
            i32.load offset=32
            call_indirect (type 1)
            br_if 0 (;@4;)
            local.get 4
            i32.load
            local.tee 8
            if (result i32)  ;; label = @5
              local.get 8
              local.get 8
              i32.load
              i32.load offset=12
              call_indirect (type 1)
            else
              i32.const 0
            end
            br_if 1 (;@3;)
          end
          local.get 0
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        local.get 5
        i32.load offset=8
        local.tee 8
        i32.const 37
        i32.ge_u
        br_if 1 (;@1;)
        local.get 5
        i32.load offset=12
        local.set 9
        local.get 5
        i32.load
        local.tee 5
        if  ;; label = @3
          local.get 5
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 7
        local.get 5
        i32.store offset=8
        local.get 8
        i32.const 2
        i32.shl
        i32.const 871740
        i32.add
        i32.load
        local.set 8
        local.get 7
        i32.load offset=8
        local.set 10
        local.get 7
        i32.const 0
        i32.store offset=8
        local.get 7
        i32.const 12
        i32.add
        local.tee 5
        local.get 9
        i32.store offset=8
        local.get 5
        local.get 8
        i32.store offset=4
        local.get 5
        local.get 10
        i32.store
        i32.const 72
        call $allocate_or_abort_207
        local.get 4
        i32.load
        local.set 9
        local.get 4
        i32.const 0
        i32.store
        local.get 7
        local.get 4
        i32.load16_u offset=8
        i32.store16 offset=28
        local.get 7
        local.get 4
        i32.load offset=4
        i32.store offset=24
        local.tee 4
        i32.const 1
        i32.store offset=4
        local.get 4
        i32.const 938648
        i32.store
        local.get 4
        local.get 2
        v128.load align=4
        v128.store offset=8 align=4
        local.get 4
        local.get 3
        if (result i32)  ;; label = @3
          local.get 3
        else
          call $fn_1205
        end
        i32.store offset=24
        local.get 5
        i32.load
        local.tee 2
        if  ;; label = @3
          local.get 2
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 4
        local.get 2
        i32.store offset=28
        local.get 4
        local.get 5
        i64.load offset=4 align=4
        i64.store offset=32 align=4
        local.get 4
        local.get 6
        v128.load align=4
        v128.store offset=40 align=4
        local.get 4
        local.get 9
        i32.store offset=60
        local.get 4
        local.get 1
        i32.store offset=56
        local.get 4
        i32.const 1845140
        i32.store
        local.get 4
        local.get 7
        i32.load offset=24
        i32.store offset=64
        local.get 4
        local.get 7
        i32.load16_u offset=28
        i32.store16 offset=68
        local.get 0
        local.get 4
        i32.store
        local.get 5
        call $fn_211
        drop
        local.get 7
        i32.load offset=8
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        call $free
      end
      local.get 7
      i32.const 32
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 2763
  ;; Public source: SkCubicClipper::ChopMonoAtY(SkSpan<SkPoint const, 4ul>, float, float*) | src/core/SkCubicClipper.cpp | match: exact
  ;; Direct call path from pencil_path_contains
  (func $via_path_contains_2763 (type 67) (param i32 f32 i32) (result i32)
    (local f32 f32 f32 f32 f32 f32 f32 f32 f32 f32)
    local.get 0
    f32.load offset=28
    local.get 1
    f32.sub
    local.set 4
    local.get 0
    f32.load offset=20
    local.set 5
    local.get 0
    f32.load offset=12
    local.set 8
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          f32.load offset=4
          local.get 1
          f32.sub
          local.tee 9
          f32.const 0x0p+0 (;=0;)
          f32.lt
          if  ;; label = @4
            local.get 4
            f32.const 0x0p+0 (;=0;)
            f32.lt
            i32.eqz
            if  ;; label = @5
              f32.const 0x1p+0 (;=1;)
              local.set 7
              br 2 (;@3;)
            end
            i32.const 0
            return
          end
          local.get 9
          f32.const 0x0p+0 (;=0;)
          f32.gt
          i32.eqz
          br_if 1 (;@2;)
          local.get 4
          f32.const 0x0p+0 (;=0;)
          f32.gt
          br_if 2 (;@1;)
          f32.const 0x1p+0 (;=1;)
          local.set 6
        end
        local.get 4
        local.get 5
        local.get 1
        f32.sub
        local.tee 4
        f32.sub
        local.set 11
        local.get 4
        local.get 8
        local.get 1
        f32.sub
        local.tee 1
        f32.sub
        local.set 8
        local.get 1
        local.get 9
        f32.sub
        local.set 12
        loop  ;; label = @3
          local.get 9
          local.get 12
          local.get 7
          local.get 6
          f32.add
          f32.const 0x1p-1 (;=0.5;)
          f32.mul
          local.tee 3
          f32.mul
          f32.add
          local.tee 10
          local.get 3
          local.get 1
          local.get 8
          local.get 3
          f32.mul
          f32.add
          local.tee 5
          local.get 10
          f32.sub
          f32.mul
          f32.add
          local.tee 10
          local.get 3
          local.get 5
          local.get 3
          local.get 4
          local.get 11
          local.get 3
          f32.mul
          f32.add
          local.get 5
          f32.sub
          f32.mul
          f32.add
          local.get 10
          f32.sub
          f32.mul
          f32.add
          local.tee 5
          f32.const 0x0p+0 (;=0;)
          f32.eq
          br_if 1 (;@2;)
          local.get 7
          local.get 3
          local.get 5
          f32.const 0x0p+0 (;=0;)
          f32.lt
          local.tee 0
          select
          local.tee 7
          local.get 3
          local.get 6
          local.get 0
          select
          local.tee 6
          f32.sub
          f32.abs
          f32.const 0x1p-16 (;=1.52588e-05;)
          f32.le
          i32.eqz
          br_if 0 (;@3;)
        end
        local.get 6
        local.get 7
        f32.add
        f32.const 0x1p-1 (;=0.5;)
        f32.mul
        local.set 3
      end
      local.get 2
      local.get 3
      f32.store
      i32.const 1
      return
    end
    i32.const 0)
  ;; Function 2764
  ;; Public source: GrBlurUtils::DrawShapeWithMaskFilter(GrRecordingContext*, skgpu::ganesh::SurfaceDrawContext*, GrClip const*, SkPaint const&, SkMatrix const&, GrStyledShape const&) | src/gpu/ganesh/GrBlurUtils.cpp | match: close
  (func $fn_2764 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 224
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=32
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 6
      i32.const 1
      i32.store8 offset=204
      local.get 6
      i32.const 0
      i32.store offset=200
      local.get 6
      i64.const 0
      i64.store offset=192 align=4
      local.get 6
      i32.const 865840
      v128.load align=4
      v128.store offset=208 align=4
      block  ;; label = @2
        local.get 1
        local.get 3
        local.get 4
        local.get 6
        i32.const 192
        i32.add
        local.tee 8
        call $fn_740
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 3
          i32.load offset=8
          local.tee 7
          i32.eqz
          br_if 0 (;@3;)
          local.get 7
          call $fn_3725
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          local.get 2
          local.get 8
          local.get 4
          local.get 7
          local.get 5
          call $fn_6239
          br 1 (;@2;)
        end
        local.get 1
        local.get 2
        local.get 6
        i32.const 192
        i32.add
        local.get 3
        i32.load offset=48
        i32.const 1
        i32.and
        local.get 1
        i32.load offset=52
        i32.const 2
        i32.and
        i32.or
        i32.const 0
        i32.ne
        local.get 4
        local.get 6
        i32.const 8
        i32.add
        local.get 5
        call $fn_915
        local.tee 0
        call $fn_2183
        local.get 0
        i32.load offset=176
        if  ;; label = @3
          local.get 0
          i32.load offset=136
          local.tee 1
          local.get 0
          i32.const 140
          i32.add
          i32.ne
          if  ;; label = @4
            local.get 1
            call $free_if_nonzero_208
          end
          local.get 0
          i32.const 0
          i32.store offset=176
          local.get 0
          i32.const 0
          i32.store offset=136
        end
        local.get 0
        i32.load8_u offset=132
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.const 124
          i32.add
          call $fn_217
          drop
        end
        local.get 0
        i32.load offset=108
        if  ;; label = @3
          local.get 0
          i32.load offset=84
          local.tee 1
          local.get 0
          i32.const 88
          i32.add
          i32.ne
          if  ;; label = @4
            local.get 1
            call $free_if_nonzero_208
          end
          local.get 0
          i32.const 0
          i32.store offset=108
          local.get 0
          i32.const 0
          i32.store offset=84
        end
        block  ;; label = @3
          local.get 0
          i32.load offset=72
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          local.get 1
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 0
        i32.load8_u offset=52
        i32.const 4
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load8_u offset=4
        i32.const 1
        i32.shr_u
        i32.const 1
        i32.and
        i32.store8 offset=55
        local.get 0
        call $fn_217
        drop
      end
      local.get 6
      i32.load offset=200
      local.set 0
      local.get 6
      i32.const 0
      i32.store offset=200
      local.get 0
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 6
      i32.load offset=196
      local.set 0
      local.get 6
      i32.const 0
      i32.store offset=196
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 6
    i32.const 224
    i32.add
    global.set 0)
  ;; Function 2765
  ;; Initial table slot: 8004
  (func $fn_2765 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=504
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=400
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load offset=4
          local.tee 1
          if  ;; label = @4
            i32.const 0
            local.get 1
            local.get 1
            i32.load offset=12
            i32.const 0
            i32.lt_s
            local.tee 3
            select
            local.set 1
            local.get 2
            i32.load offset=16
            local.tee 4
            i32.eqz
            br_if 1 (;@3;)
            local.get 1
            local.set 3
            br 2 (;@2;)
          end
          local.get 2
          i32.load offset=16
          local.tee 4
          i32.eqz
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 3
        br_if 1 (;@1;)
        block (result i32)  ;; label = @3
          block  ;; label = @4
            loop  ;; label = @5
              local.get 1
              i32.load offset=4
              local.tee 2
              i32.eqz
              br_if 1 (;@4;)
              local.get 2
              i32.load offset=12
              local.set 3
              local.get 1
              i32.load offset=16
              local.tee 4
              i32.eqz
              if  ;; label = @6
                local.get 2
                local.set 1
                local.get 3
                i32.const 0
                i32.lt_s
                br_if 5 (;@1;)
                br 1 (;@5;)
              end
            end
            local.get 2
            i32.const 0
            local.get 3
            i32.const 0
            i32.ge_s
            select
            br 1 (;@3;)
          end
          local.get 1
          i32.load offset=16
          local.tee 4
          i32.eqz
          br_if 2 (;@1;)
          i32.const 0
        end
        local.set 3
        local.get 1
        local.set 2
      end
      loop  ;; label = @2
        local.get 3
        local.set 5
        loop  ;; label = @3
          local.get 0
          i32.load offset=504
          local.get 2
          local.get 4
          i32.add
          local.tee 1
          i32.const 0
          call $fn_2737
          local.get 1
          i32.load
          local.tee 3
          local.get 1
          i32.const 4
          i32.add
          local.tee 6
          i32.ne
          if  ;; label = @4
            local.get 3
            call $free_if_nonzero_208
          end
          local.get 1
          i64.const 0
          i64.store offset=4 align=4
          local.get 1
          local.get 6
          i32.store
          local.get 4
          i32.const -64
          i32.add
          local.tee 4
          i32.const 23
          i32.gt_s
          br_if 0 (;@3;)
        end
        local.get 5
        i32.eqz
        br_if 1 (;@1;)
        local.get 5
        i32.load offset=4
        local.tee 1
        if  ;; label = @3
          i32.const 0
          local.get 1
          local.get 1
          i32.load offset=12
          i32.const 0
          i32.lt_s
          local.tee 6
          select
          local.set 3
          local.get 5
          local.tee 2
          i32.load offset=16
          local.tee 4
          br_if 1 (;@2;)
          local.get 6
          br_if 2 (;@1;)
          block  ;; label = @4
            loop  ;; label = @5
              local.get 1
              i32.load offset=4
              local.tee 2
              i32.eqz
              br_if 1 (;@4;)
              i32.const 0
              local.get 2
              local.get 2
              i32.load offset=12
              i32.const 0
              i32.lt_s
              local.tee 2
              select
              local.set 3
              local.get 1
              i32.load offset=16
              local.tee 4
              i32.eqz
              if  ;; label = @6
                local.get 3
                local.set 1
                local.get 2
                br_if 5 (;@1;)
                br 1 (;@5;)
              end
            end
            local.get 1
            local.set 2
            br 2 (;@2;)
          end
          i32.const 0
          local.set 3
          local.get 1
          local.tee 2
          i32.load offset=16
          local.tee 4
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        i32.const 0
        local.set 3
        local.get 5
        local.tee 2
        i32.load offset=16
        local.tee 4
        br_if 0 (;@2;)
      end
    end
    i32.const 0
    local.set 5
    block  ;; label = @1
      local.get 0
      i32.const 400
      i32.add
      local.tee 6
      i32.load
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load offset=4
          local.tee 1
          if  ;; label = @4
            i32.const 0
            local.get 1
            local.get 1
            i32.load offset=12
            i32.const 0
            i32.lt_s
            local.tee 3
            select
            local.set 1
            local.get 2
            i32.load offset=16
            local.tee 4
            i32.eqz
            br_if 1 (;@3;)
            local.get 1
            local.set 5
            br 2 (;@2;)
          end
          local.get 2
          i32.load offset=16
          local.tee 4
          i32.eqz
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 3
        br_if 1 (;@1;)
        block  ;; label = @3
          loop  ;; label = @4
            local.get 1
            i32.load offset=4
            local.tee 2
            i32.eqz
            br_if 1 (;@3;)
            local.get 2
            i32.load offset=12
            local.set 3
            local.get 1
            i32.load offset=16
            local.tee 4
            i32.eqz
            if  ;; label = @5
              local.get 2
              local.set 1
              local.get 3
              i32.const 0
              i32.lt_s
              br_if 4 (;@1;)
              br 1 (;@4;)
            end
          end
          local.get 2
          i32.const 0
          local.get 3
          i32.const 0
          i32.ge_s
          select
          local.set 5
          local.get 1
          local.set 2
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=16
        local.tee 4
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        local.set 2
      end
      local.get 5
      local.set 3
      loop  ;; label = @2
        block  ;; label = @3
          local.get 2
          local.get 4
          i32.add
          local.tee 5
          i32.load offset=36
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=4
          local.tee 7
          if  ;; label = @4
            local.get 1
            i32.load offset=12
            local.get 1
            i32.load offset=8
            local.get 7
            call_indirect (type 2)
          end
          local.get 1
          call $free
        end
        local.get 5
        i32.load
        local.tee 1
        local.get 5
        i32.const 4
        i32.add
        i32.ne
        if  ;; label = @3
          local.get 1
          call $free_if_nonzero_208
        end
        local.get 4
        i32.const -64
        i32.add
        local.tee 4
        i32.const 23
        i32.gt_s
        br_if 0 (;@2;)
        local.get 3
        i32.eqz
        br_if 1 (;@1;)
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.load offset=4
            local.tee 1
            if  ;; label = @5
              i32.const 0
              local.get 1
              local.get 1
              i32.load offset=12
              i32.const 0
              i32.lt_s
              local.tee 7
              select
              local.set 5
              local.get 3
              local.tee 2
              i32.load offset=16
              local.tee 4
              i32.eqz
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
            i32.const 0
            local.set 5
            local.get 3
            local.tee 2
            i32.load offset=16
            local.tee 4
            br_if 1 (;@3;)
            br 3 (;@1;)
          end
          local.get 7
          br_if 2 (;@1;)
          block  ;; label = @4
            loop  ;; label = @5
              local.get 1
              i32.load offset=4
              local.tee 2
              i32.eqz
              br_if 1 (;@4;)
              i32.const 0
              local.get 2
              local.get 2
              i32.load offset=12
              i32.const 0
              i32.lt_s
              local.tee 2
              select
              local.set 3
              local.get 1
              i32.load offset=16
              local.tee 4
              i32.eqz
              if  ;; label = @6
                local.get 3
                local.set 1
                local.get 2
                br_if 5 (;@1;)
                br 1 (;@5;)
              end
            end
            local.get 1
            local.set 2
            br 2 (;@2;)
          end
          i32.const 0
          local.set 5
          local.get 1
          local.tee 2
          i32.load offset=16
          local.tee 4
          i32.eqz
          br_if 2 (;@1;)
        end
        local.get 5
        local.set 3
        br 0 (;@2;)
      end
      unreachable
    end
    local.get 6
    call $fn_520
    local.get 6
    call $fn_520
    i32.const 0
    local.set 3
    block  ;; label = @1
      local.get 0
      i32.const 232
      i32.add
      local.tee 6
      i32.load
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load offset=4
          local.tee 1
          if  ;; label = @4
            i32.const 0
            local.get 1
            local.get 1
            i32.load offset=12
            i32.const 0
            i32.lt_s
            local.tee 3
            select
            local.set 1
            local.get 2
            i32.load offset=16
            local.tee 4
            i32.eqz
            br_if 1 (;@3;)
            local.get 1
            local.set 3
            br 2 (;@2;)
          end
          local.get 2
          i32.load offset=16
          local.tee 4
          i32.eqz
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 3
        br_if 1 (;@1;)
        block  ;; label = @3
          loop  ;; label = @4
            local.get 1
            i32.load offset=4
            local.tee 2
            i32.eqz
            br_if 1 (;@3;)
            local.get 2
            i32.load offset=12
            local.set 3
            local.get 1
            i32.load offset=16
            local.tee 4
            i32.eqz
            if  ;; label = @5
              local.get 2
              local.set 1
              local.get 3
              i32.const 0
              i32.lt_s
              br_if 4 (;@1;)
              br 1 (;@4;)
            end
          end
          local.get 2
          i32.const 0
          local.get 3
          i32.const 0
          i32.ge_s
          select
          local.set 3
          local.get 1
          local.set 2
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=16
        local.tee 4
        i32.eqz
        br_if 1 (;@1;)
        i32.const 0
        local.set 3
        local.get 1
        local.set 2
      end
      loop  ;; label = @2
        local.get 3
        local.set 5
        local.get 2
        i32.const 32
        i32.add
        local.set 2
        loop  ;; label = @3
          block  ;; label = @4
            local.get 2
            local.get 4
            i32.add
            i32.load
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            local.get 1
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 4
          i32.const -64
          i32.add
          local.tee 4
          i32.const 23
          i32.gt_s
          br_if 0 (;@3;)
        end
        local.get 5
        i32.eqz
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 5
          i32.load offset=4
          local.tee 1
          if  ;; label = @4
            i32.const 0
            local.get 1
            local.get 1
            i32.load offset=12
            i32.const 0
            i32.lt_s
            local.tee 7
            select
            local.set 3
            local.get 5
            local.tee 2
            i32.load offset=16
            local.tee 4
            i32.eqz
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          i32.const 0
          local.set 3
          local.get 5
          local.tee 2
          i32.load offset=16
          local.tee 4
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 7
        br_if 1 (;@1;)
        block  ;; label = @3
          loop  ;; label = @4
            local.get 1
            i32.load offset=4
            local.tee 2
            i32.eqz
            br_if 1 (;@3;)
            i32.const 0
            local.get 2
            local.get 2
            i32.load offset=12
            i32.const 0
            i32.lt_s
            local.tee 2
            select
            local.set 3
            local.get 1
            i32.load offset=16
            local.tee 4
            i32.eqz
            if  ;; label = @5
              local.get 3
              local.set 1
              local.get 2
              br_if 4 (;@1;)
              br 1 (;@4;)
            end
          end
          local.get 1
          local.set 2
          br 1 (;@2;)
        end
        i32.const 0
        local.set 3
        local.get 1
        local.tee 2
        i32.load offset=16
        local.tee 4
        br_if 0 (;@2;)
      end
    end
    local.get 6
    call $fn_520
    local.get 6
    call $fn_520
    i32.const 0
    local.set 3
    block  ;; label = @1
      local.get 0
      i32.const 8
      i32.add
      local.tee 6
      i32.load
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load offset=4
          local.tee 1
          if  ;; label = @4
            i32.const 0
            local.get 1
            local.get 1
            i32.load offset=12
            i32.const 0
            i32.lt_s
            local.tee 3
            select
            local.set 1
            local.get 2
            i32.load offset=16
            local.tee 4
            i32.eqz
            br_if 1 (;@3;)
            local.get 1
            local.set 3
            br 2 (;@2;)
          end
          local.get 2
          i32.load offset=16
          local.tee 4
          i32.eqz
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 3
        br_if 1 (;@1;)
        block  ;; label = @3
          loop  ;; label = @4
            local.get 1
            i32.load offset=4
            local.tee 2
            i32.eqz
            br_if 1 (;@3;)
            local.get 2
            i32.load offset=12
            local.set 3
            local.get 1
            i32.load offset=16
            local.tee 4
            i32.eqz
            if  ;; label = @5
              local.get 2
              local.set 1
              local.get 3
              i32.const 0
              i32.lt_s
              br_if 4 (;@1;)
              br 1 (;@4;)
            end
          end
          local.get 2
          i32.const 0
          local.get 3
          i32.const 0
          i32.ge_s
          select
          local.set 3
          local.get 1
          local.set 2
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=16
        local.tee 4
        i32.eqz
        br_if 1 (;@1;)
        i32.const 0
        local.set 3
        local.get 1
        local.set 2
      end
      loop  ;; label = @2
        local.get 2
        local.get 4
        i32.add
        local.tee 1
        i32.load8_u offset=52
        i32.const 4
        i32.eq
        if  ;; label = @3
          local.get 1
          local.get 1
          i32.load8_u offset=4
          i32.const 1
          i32.shr_u
          i32.const 1
          i32.and
          i32.store8 offset=55
          local.get 1
          call $fn_217
          drop
        end
        local.get 1
        i32.const 65536
        i32.store offset=52
        local.get 4
        i32.const 180
        i32.sub
        local.tee 4
        i32.const 23
        i32.gt_s
        br_if 0 (;@2;)
        local.get 3
        i32.eqz
        br_if 1 (;@1;)
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.load offset=4
            local.tee 1
            if  ;; label = @5
              i32.const 0
              local.get 1
              local.get 1
              i32.load offset=12
              i32.const 0
              i32.lt_s
              local.tee 7
              select
              local.set 5
              local.get 3
              local.tee 2
              i32.load offset=16
              local.tee 4
              i32.eqz
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
            i32.const 0
            local.set 5
            local.get 3
            local.tee 2
            i32.load offset=16
            local.tee 4
            br_if 1 (;@3;)
            br 3 (;@1;)
          end
          local.get 7
          br_if 2 (;@1;)
          block  ;; label = @4
            loop  ;; label = @5
              local.get 1
              i32.load offset=4
              local.tee 2
              i32.eqz
              br_if 1 (;@4;)
              i32.const 0
              local.get 2
              local.get 2
              i32.load offset=12
              i32.const 0
              i32.lt_s
              local.tee 2
              select
              local.set 3
              local.get 1
              i32.load offset=16
              local.tee 4
              i32.eqz
              if  ;; label = @6
                local.get 3
                local.set 1
                local.get 2
                br_if 5 (;@1;)
                br 1 (;@5;)
              end
            end
            local.get 1
            local.set 2
            br 2 (;@2;)
          end
          i32.const 0
          local.set 5
          local.get 1
          local.tee 2
          i32.load offset=16
          local.tee 4
          i32.eqz
          br_if 2 (;@1;)
        end
        local.get 5
        local.set 3
        br 0 (;@2;)
      end
      unreachable
    end
    local.get 6
    call $fn_520
    local.get 6
    call $fn_520
    local.get 0)
  ;; Function 2766
  ;; Public source: (anonymous namespace)::draw_stencil_rect(skgpu::ganesh::SurfaceDrawContext*, GrHardClip const&, GrUserStencilSettings const*, SkMatrix const&, SkRect const&, GrAA) | src/gpu/ganesh/StencilMaskHelper.cpp | match: exact
  (func $fn_2766 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 f32 f32)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    i64.const 0
    i64.store offset=8 align=4
    local.get 6
    i32.const 0
    i32.store8 offset=16
    local.get 6
    i32.const 1845624
    i32.store offset=4
    local.get 6
    i32.const 865824
    v128.load align=4
    v128.store offset=20 align=4
    local.get 6
    i32.const 36
    i32.add
    local.tee 7
    local.get 4
    local.get 3
    call $fn_446
    local.get 6
    local.get 4
    f32.load
    local.tee 8
    f32.store offset=92
    local.get 6
    local.get 8
    f32.store offset=88
    local.get 6
    local.get 4
    f32.load offset=8
    local.tee 8
    f32.store offset=100
    local.get 6
    local.get 8
    f32.store offset=96
    local.get 6
    local.get 4
    f32.load offset=4
    local.tee 9
    f32.store offset=104
    local.get 4
    f32.load offset=12
    local.set 8
    local.get 6
    i32.const 15
    i32.const 0
    local.get 5
    select
    i32.store offset=140
    local.get 6
    i32.const 0
    i32.store offset=136
    local.get 6
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    v128.store offset=120 align=4
    local.get 6
    local.get 8
    f32.store offset=116
    local.get 6
    local.get 9
    f32.store offset=112
    local.get 6
    local.get 8
    f32.store offset=108
    local.get 0
    local.get 1
    local.get 6
    i32.const 4
    i32.add
    local.get 7
    local.get 2
    call $fn_705
    local.get 6
    i32.load offset=12
    local.set 0
    local.get 6
    i32.const 0
    i32.store offset=12
    local.get 0
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 6
    i32.load offset=8
    local.set 0
    local.get 6
    i32.const 0
    i32.store offset=8
    local.get 0
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 6
    i32.const 144
    i32.add
    global.set 0)
  ;; Function 2767
  (func $fn_2767 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 2
    global.set 0
    local.get 1
    i32.load
    local.set 3
    local.get 0
    local.get 1
    i32.load offset=4
    local.tee 4
    f32.convert_i32_s
    f32.neg
    f32.store offset=4
    local.get 0
    local.get 3
    f32.convert_i32_s
    f32.neg
    f32.store
    local.get 1
    i32.load offset=8
    local.set 5
    local.get 1
    i32.load offset=12
    local.set 1
    local.get 2
    i64.const 0
    i64.store offset=32 align=4
    local.get 2
    local.get 1
    local.get 4
    i32.sub
    local.tee 4
    i32.store offset=44
    local.get 2
    local.get 5
    local.get 3
    i32.sub
    local.tee 3
    i32.store offset=40
    local.get 2
    i32.const 12
    i32.add
    local.tee 1
    i64.const 8589934593
    i64.store offset=4 align=4
    local.get 1
    i32.const 0
    i32.store
    local.get 1
    local.get 3
    i64.extend_i32_u
    local.get 4
    i64.extend_i32_u
    i64.const 32
    i64.shl
    i64.or
    i64.store offset=12 align=4
    local.get 0
    i32.load offset=40
    local.get 1
    call $fn_2110
    local.tee 3
    if  ;; label = @1
      local.get 2
      local.get 0
      i32.load offset=40
      local.tee 1
      i64.load offset=20 align=4
      i64.store offset=56 align=4
      local.get 2
      i64.const 0
      i64.store offset=48 align=4
      local.get 1
      i32.const 0
      local.get 2
      i32.const 48
      i32.add
      call $fn_5900
      local.get 0
      i32.const 1412
      i32.store offset=76
      local.get 0
      local.get 0
      i32.load offset=40
      local.tee 1
      i64.load align=4
      i64.store offset=48 align=4
      local.get 0
      i32.const 56
      i32.add
      local.get 1
      i32.const 8
      i32.add
      call $fn_360
      local.get 0
      local.get 1
      i64.load offset=20 align=4
      i64.store offset=68 align=4
      local.get 0
      i32.const 92
      i32.add
      local.tee 1
      local.get 2
      i32.const 32
      i32.add
      call $fn_1567
      local.get 0
      local.get 1
      i32.store offset=84
    end
    local.get 2
    i32.const 12
    i32.add
    call $fn_211
    drop
    local.get 2
    i32.const -64
    i32.sub
    global.set 0
    local.get 3)
  ;; Function 2768
  ;; Public source: GrMippedBitmap::Make(SkImageInfo, void const*, unsigned long, void (*)(void*, void*), void*) | src/gpu/ganesh/image/GrMippedBitmap.cpp | match: close
  (func $fn_2768 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 7
    global.set 0
    local.get 7
    i32.const 80
    i32.add
    local.tee 6
    i32.const 0
    i32.store offset=8
    local.get 6
    i64.const 0
    i64.store align=4
    local.get 6
    i64.const 0
    i64.store offset=16 align=4
    local.get 6
    i32.const 0
    i32.store offset=12
    local.get 6
    i64.const 0
    i64.store offset=24 align=4
    block  ;; label = @1
      local.get 6
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      local.get 5
      call $fn_714
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store8 offset=36
        local.get 0
        i32.const 0
        i32.store8
        br 1 (;@1;)
      end
      local.get 6
      i32.load
      local.tee 1
      if  ;; label = @2
        local.get 1
        i32.const 2
        i32.store8 offset=85
      end
      local.get 7
      i32.const 44
      i32.add
      local.get 7
      i32.const 12
      i32.add
      local.get 6
      call $fn_320
      local.tee 2
      call $fn_320
      local.tee 1
      i32.const 0
      i32.store offset=32
      local.get 0
      local.get 1
      call $fn_1491
      local.set 0
      local.get 1
      i32.load offset=32
      local.set 3
      local.get 1
      i32.const 0
      i32.store offset=32
      local.get 0
      i32.const 1
      i32.store8 offset=36
      local.get 0
      local.get 3
      i32.store offset=32
      local.get 1
      call $fn_246
      local.get 2
      call $fn_246
    end
    local.get 6
    call $fn_246
    local.get 7
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 2769
  ;; Public source: void merge_sort<&sweep_lt_vert(SkPoint const&, SkPoint const&)>(GrTriangulator::VertexList*) | src/gpu/ganesh/geometry/GrTriangulator.cpp | match: exact
  (func $fn_2769 (type 0) (param i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=12
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.set 3
      loop  ;; label = @2
        local.get 4
        i32.load offset=12
        local.tee 4
        if  ;; label = @3
          local.get 3
          i32.load offset=12
          local.set 3
          local.get 4
          i32.load offset=12
          local.tee 4
          br_if 1 (;@2;)
        end
      end
      local.get 1
      local.get 3
      i32.store offset=12
      local.get 1
      local.get 2
      i32.store offset=8
      local.get 3
      i32.load offset=12
      local.set 2
      local.get 1
      local.get 0
      i32.load offset=4
      i32.store offset=4
      local.get 1
      local.get 2
      i32.store
      local.get 2
      i32.const 0
      i32.store offset=8
      local.get 3
      i32.const 0
      i32.store offset=12
      local.get 1
      i32.const 8
      i32.add
      local.tee 2
      call $fn_2769
      local.get 1
      call $fn_2769
      local.get 0
      i64.const 0
      i64.store align=4
      local.get 2
      local.get 1
      local.get 0
      call $fn_6279
    end
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2770
  ;; Public source: void merge_sort<&sweep_lt_horiz(SkPoint const&, SkPoint const&)>(GrTriangulator::VertexList*) | src/gpu/ganesh/geometry/GrTriangulator.cpp | match: exact
  (func $fn_2770 (type 0) (param i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=12
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.set 3
      loop  ;; label = @2
        local.get 4
        i32.load offset=12
        local.tee 4
        if  ;; label = @3
          local.get 3
          i32.load offset=12
          local.set 3
          local.get 4
          i32.load offset=12
          local.tee 4
          br_if 1 (;@2;)
        end
      end
      local.get 1
      local.get 3
      i32.store offset=12
      local.get 1
      local.get 2
      i32.store offset=8
      local.get 3
      i32.load offset=12
      local.set 2
      local.get 1
      local.get 0
      i32.load offset=4
      i32.store offset=4
      local.get 1
      local.get 2
      i32.store
      local.get 2
      i32.const 0
      i32.store offset=8
      local.get 3
      i32.const 0
      i32.store offset=12
      local.get 1
      i32.const 8
      i32.add
      local.tee 2
      call $fn_2770
      local.get 1
      call $fn_2770
      local.get 0
      i64.const 0
      i64.store align=4
      local.get 2
      local.get 1
      local.get 0
      call $fn_6280
    end
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2771
  ;; Public source: GrTriangulator::simplify(GrTriangulator::VertexList*, GrTriangulator::Comparator const&) | src/gpu/ganesh/geometry/GrTriangulator.cpp | match: close
  (func $fn_2771 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f64 f64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load
      local.tee 6
      if  ;; label = @2
        local.get 0
        i32.load offset=20
        local.get 6
        local.set 4
        loop  ;; label = @3
          local.get 3
          i32.const 1
          i32.add
          local.set 3
          local.get 4
          i32.load offset=12
          local.tee 4
          br_if 0 (;@3;)
        end
        local.get 7
        i64.const 0
        i64.store offset=8 align=4
        local.get 7
        local.get 6
        i32.store offset=4
        i32.const 170
        i32.mul
        local.set 13
        local.get 3
        i32.const 170
        i32.mul
        local.set 14
        i32.const 1
        local.set 5
        loop  ;; label = @3
          local.get 6
          i32.load offset=16
          local.get 6
          i32.load offset=24
          i32.or
          if  ;; label = @4
            local.get 13
            local.get 0
            i32.load offset=20
            i32.lt_s
            if  ;; label = @5
              i32.const 0
              local.set 5
              br 4 (;@1;)
            end
            local.get 11
            local.get 14
            i32.ge_u
            if  ;; label = @5
              i32.const 0
              local.set 5
              br 4 (;@1;)
            end
            loop  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 7
                  i32.load offset=4
                  local.tee 6
                  i32.load offset=16
                  local.tee 3
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 6
                  i32.load offset=20
                  local.tee 4
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 3
                  i32.load offset=4
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 3
                  i32.load offset=8
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 4
                  i32.load offset=4
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 4
                  i32.load offset=8
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 4
                  i32.load offset=20
                  local.set 4
                  local.get 3
                  i32.load offset=16
                  local.set 3
                  br 1 (;@6;)
                end
                local.get 7
                i32.load offset=12
                local.tee 3
                i32.eqz
                if  ;; label = @7
                  i32.const 0
                  local.set 3
                  i32.const 0
                  local.set 4
                  br 1 (;@6;)
                end
                local.get 6
                f32.load offset=4
                local.tee 15
                f64.promote_f32
                local.set 17
                local.get 6
                f32.load
                local.tee 16
                f64.promote_f32
                local.set 18
                i32.const 0
                local.set 4
                loop  ;; label = @7
                  local.get 4
                  local.set 9
                  block (result i32)  ;; label = @8
                    block  ;; label = @9
                      local.get 3
                      i32.load offset=4
                      local.tee 8
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 3
                      i32.load offset=8
                      local.tee 10
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 8
                      f32.load
                      local.get 16
                      f32.eq
                      if  ;; label = @10
                        local.get 3
                        local.get 15
                        local.get 8
                        f32.load offset=4
                        f32.eq
                        br_if 2 (;@8;)
                        drop
                      end
                      local.get 10
                      f32.load
                      local.get 16
                      f32.eq
                      if  ;; label = @10
                        local.get 3
                        local.get 15
                        local.get 10
                        f32.load offset=4
                        f32.eq
                        br_if 2 (;@8;)
                        drop
                      end
                      local.get 3
                      local.get 3
                      f64.load offset=88
                      local.get 3
                      f64.load offset=72
                      local.get 18
                      f64.mul
                      local.get 3
                      f64.load offset=80
                      local.get 17
                      f64.mul
                      f64.add
                      f64.add
                      f64.const 0x0p+0 (;=0;)
                      f64.gt
                      i32.eqz
                      br_if 1 (;@8;)
                      drop
                      local.get 9
                      local.set 4
                      br 3 (;@6;)
                    end
                    local.get 9
                  end
                  local.set 4
                  local.get 3
                  i32.load offset=16
                  local.tee 3
                  br_if 0 (;@7;)
                end
                i32.const 0
                local.set 3
              end
              local.get 6
              local.get 4
              i32.store offset=36
              local.get 6
              local.get 3
              i32.store offset=32
              block  ;; label = @6
                block  ;; label = @7
                  local.get 6
                  i32.load offset=24
                  local.tee 6
                  if  ;; label = @8
                    loop  ;; label = @9
                      i32.const 2
                      local.set 9
                      local.get 0
                      local.get 3
                      local.get 6
                      local.get 7
                      i32.const 8
                      i32.add
                      local.get 7
                      i32.const 4
                      i32.add
                      local.get 1
                      local.get 2
                      call $fn_3763
                      local.tee 8
                      if  ;; label = @10
                        i32.const 1
                        local.set 4
                        local.get 8
                        i32.const 2
                        i32.ne
                        br_if 3 (;@7;)
                        i32.const 0
                        local.set 5
                        br 9 (;@1;)
                      end
                      local.get 0
                      local.get 6
                      local.get 4
                      local.get 7
                      i32.const 8
                      i32.add
                      local.get 7
                      i32.const 4
                      i32.add
                      local.get 1
                      local.get 2
                      call $fn_3763
                      local.tee 8
                      if  ;; label = @10
                        i32.const 1
                        local.set 4
                        local.get 8
                        i32.const 2
                        i32.ne
                        br_if 3 (;@7;)
                        i32.const 0
                        local.set 5
                        br 9 (;@1;)
                      end
                      local.get 6
                      i32.load offset=36
                      local.tee 6
                      br_if 0 (;@9;)
                    end
                    local.get 5
                    local.set 9
                    local.get 12
                    i32.const 500000
                    i32.le_s
                    br_if 2 (;@6;)
                    i32.const 0
                    local.set 5
                    br 7 (;@1;)
                  end
                  local.get 0
                  local.get 3
                  local.get 4
                  local.get 7
                  i32.const 8
                  i32.add
                  local.get 7
                  i32.const 4
                  i32.add
                  local.get 1
                  local.get 2
                  call $fn_3763
                  local.tee 4
                  i32.const 2
                  i32.eq
                  if  ;; label = @8
                    i32.const 0
                    local.set 5
                    br 7 (;@1;)
                  end
                  i32.const 2
                  local.get 5
                  local.get 4
                  i32.const 1
                  i32.eq
                  local.tee 4
                  select
                  local.set 9
                end
                local.get 4
                local.get 12
                i32.add
                local.tee 12
                i32.const 500000
                i32.gt_s
                if  ;; label = @7
                  i32.const 0
                  local.set 5
                  br 6 (;@1;)
                end
                local.get 9
                local.set 5
                local.get 4
                br_if 1 (;@5;)
              end
            end
            local.get 7
            i32.load offset=8
            local.set 5
            local.get 7
            i32.load offset=4
            local.tee 6
            i32.load offset=16
            local.tee 4
            if  ;; label = @5
              loop  ;; label = @6
                local.get 4
                i32.load offset=20
                local.set 8
                block (result i32)  ;; label = @7
                  block  ;; label = @8
                    local.get 4
                    i32.load offset=16
                    local.tee 10
                    i32.eqz
                    if  ;; label = @9
                      local.get 8
                      br_if 1 (;@8;)
                      local.get 4
                      local.get 5
                      i32.eq
                      br_if 1 (;@8;)
                      i32.const 0
                      local.set 5
                      br 8 (;@1;)
                    end
                    local.get 10
                    local.get 8
                    i32.store offset=20
                    local.get 4
                    i32.load offset=16
                    br 1 (;@7;)
                  end
                  local.get 7
                  local.get 8
                  i32.store offset=8
                  local.get 8
                  local.set 5
                  i32.const 0
                end
                local.set 10
                block  ;; label = @7
                  local.get 8
                  if  ;; label = @8
                    local.get 8
                    local.get 10
                    i32.store offset=16
                    br 1 (;@7;)
                  end
                  local.get 7
                  local.get 10
                  i32.store offset=12
                end
                local.get 4
                i64.const 0
                i64.store offset=16 align=4
                local.get 4
                i32.load offset=28
                local.tee 4
                br_if 0 (;@6;)
              end
            end
            local.get 6
            i32.load offset=24
            local.tee 4
            if  ;; label = @5
              loop  ;; label = @6
                local.get 3
                local.set 8
                local.get 4
                local.tee 3
                i32.load offset=4
                i32.eqz
                if  ;; label = @7
                  i32.const 0
                  local.set 5
                  br 6 (;@1;)
                end
                local.get 3
                i32.load offset=8
                i32.eqz
                if  ;; label = @7
                  i32.const 0
                  local.set 5
                  br 6 (;@1;)
                end
                block  ;; label = @7
                  local.get 3
                  i32.load offset=16
                  br_if 0 (;@7;)
                  local.get 3
                  i32.load offset=20
                  br_if 0 (;@7;)
                  local.get 3
                  local.get 5
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 8
                  if  ;; label = @8
                    local.get 3
                    local.get 8
                    i32.load offset=20
                    local.tee 4
                    i32.store offset=20
                    local.get 3
                    local.get 8
                    i32.store offset=16
                    local.get 8
                    local.get 3
                    i32.store offset=20
                    local.get 4
                    if  ;; label = @9
                      local.get 4
                      local.get 3
                      i32.store offset=16
                      br 2 (;@7;)
                    end
                    local.get 7
                    local.get 3
                    i32.store offset=12
                    br 1 (;@7;)
                  end
                  local.get 3
                  local.get 5
                  i32.store offset=20
                  local.get 3
                  i32.const 0
                  i32.store offset=16
                  local.get 7
                  local.get 3
                  i32.store offset=8
                  block  ;; label = @8
                    local.get 5
                    if  ;; label = @9
                      local.get 5
                      local.get 3
                      i32.store offset=16
                      br 1 (;@8;)
                    end
                    local.get 7
                    local.get 3
                    i32.store offset=12
                  end
                  local.get 3
                  local.set 5
                end
                local.get 3
                i32.load offset=36
                local.tee 4
                br_if 0 (;@6;)
              end
            end
            local.get 9
            local.set 5
          end
          local.get 11
          i32.const 1
          i32.add
          local.set 11
          local.get 7
          local.get 6
          i32.load offset=12
          local.tee 6
          i32.store offset=4
          local.get 6
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      i32.const 1
      local.set 5
    end
    local.get 7
    i32.const 16
    i32.add
    global.set 0
    local.get 5)
  ;; Function 2772
  ;; Public source: GrTriangulator::setTop(GrTriangulator::Edge*, GrTriangulator::Vertex*, GrTriangulator::EdgeList*, GrTriangulator::Vertex**, GrTriangulator::Comparator const&) const | src/gpu/ganesh/geometry/GrTriangulator.cpp | match: exact
  (func $fn_2772 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f64 f64 f64 f64 i64 i64 i64)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.eqz
          br_if 0 (;@3;)
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.load offset=4
              local.tee 7
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.load offset=8
              local.tee 9
              br_if 1 (;@4;)
            end
            local.get 3
            i32.eqz
            br_if 1 (;@3;)
            local.get 1
            i32.load offset=20
            local.set 0
            local.get 1
            i32.load offset=16
            local.tee 2
            br_if 2 (;@2;)
            local.get 0
            i32.eqz
            if  ;; label = @5
              local.get 3
              i32.load
              local.get 1
              i32.ne
              br_if 2 (;@3;)
            end
            local.get 3
            local.get 0
            i32.store
            br 3 (;@1;)
          end
          block  ;; label = @4
            local.get 1
            i32.load offset=32
            local.tee 8
            if  ;; label = @5
              local.get 8
              local.get 1
              i32.load offset=36
              local.tee 8
              i32.store offset=36
              br 1 (;@4;)
            end
            local.get 7
            local.get 1
            i32.load offset=36
            local.tee 8
            i32.store offset=24
          end
          local.get 1
          i32.load offset=32
          local.set 6
          block  ;; label = @4
            local.get 8
            if  ;; label = @5
              local.get 8
              local.get 6
              i32.store offset=32
              br 1 (;@4;)
            end
            local.get 7
            local.get 6
            i32.store offset=28
          end
          local.get 1
          i64.const 0
          i64.store offset=32 align=4
          block  ;; label = @4
            local.get 0
            i32.load8_u offset=31
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 7
            i64.load align=4
            local.tee 27
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            local.tee 6
            f32.reinterpret_i32
            local.set 18
            local.get 9
            i64.load align=4
            local.tee 28
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            local.tee 7
            f32.reinterpret_i32
            local.set 20
            local.get 2
            i64.load align=4
            local.set 26
            local.get 1
            i32.load
            local.set 10
            local.get 0
            i32.load offset=12
            local.set 11
            local.get 27
            i32.wrap_i64
            local.tee 9
            f32.reinterpret_i32
            local.tee 19
            local.get 28
            i32.wrap_i64
            local.tee 8
            f32.reinterpret_i32
            local.tee 21
            f32.eq
            local.get 18
            local.get 20
            f32.eq
            i32.and
            br_if 0 (;@4;)
            local.get 19
            local.get 26
            i32.wrap_i64
            local.tee 16
            f32.reinterpret_i32
            local.tee 19
            f32.eq
            local.get 18
            local.get 26
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            local.tee 17
            f32.reinterpret_i32
            local.tee 18
            f32.eq
            i32.and
            br_if 0 (;@4;)
            local.get 10
            i32.eqz
            br_if 0 (;@4;)
            local.get 19
            local.get 21
            f32.eq
            local.get 18
            local.get 20
            f32.eq
            i32.and
            br_if 0 (;@4;)
            block  ;; label = @5
              local.get 10
              i32.const 0
              i32.ge_s
              if  ;; label = @6
                local.get 8
                local.set 14
                local.get 7
                local.set 15
                local.get 6
                local.set 7
                local.get 9
                local.set 8
                br 1 (;@5;)
              end
              i32.const 0
              local.get 10
              i32.sub
              local.set 10
              local.get 9
              local.set 14
              local.get 6
              local.set 15
            end
            i32.const 0
            local.set 9
            loop  ;; label = @5
              i32.const 0
              local.get 11
              i32.load offset=4
              local.tee 6
              i32.sub
              i32.const 3
              i32.and
              local.tee 12
              i32.const 28
              i32.or
              local.get 11
              i32.load offset=8
              local.get 6
              i32.sub
              i32.gt_u
              if  ;; label = @6
                local.get 11
                i32.const 28
                i32.const 4
                call $fn_232
                i32.const 0
                local.get 11
                i32.load offset=4
                local.tee 6
                i32.sub
                i32.const 3
                i32.and
                local.set 12
              end
              local.get 11
              local.get 6
              local.get 12
              i32.add
              local.tee 6
              i32.const 28
              i32.add
              i32.store offset=4
              local.get 6
              i32.const 0
              i32.store offset=24
              local.get 6
              local.get 17
              i32.store offset=20
              local.get 6
              local.get 16
              i32.store offset=16
              local.get 6
              local.get 15
              i32.store offset=12
              local.get 6
              local.get 14
              i32.store offset=8
              local.get 6
              local.get 7
              i32.store offset=4
              local.get 6
              local.get 8
              i32.store
              local.get 0
              i32.load offset=36
              local.get 6
              i32.store
              local.get 0
              local.get 6
              i32.const 24
              i32.add
              i32.store offset=36
              local.get 9
              i32.const 1
              i32.add
              local.tee 9
              local.get 10
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 0
            local.get 0
            i32.load offset=40
            local.get 10
            i32.add
            i32.store offset=40
          end
          local.get 1
          local.get 2
          i32.store offset=4
          local.get 2
          f32.load
          f64.promote_f32
          local.set 23
          local.get 2
          f32.load offset=4
          f64.promote_f32
          local.set 24
          block (result f64)  ;; label = @4
            local.get 1
            i32.load offset=8
            local.tee 7
            i32.eqz
            if  ;; label = @5
              f64.const 0x0p+0 (;=0;)
              br 1 (;@4;)
            end
            local.get 7
            f32.load
            f64.promote_f32
            local.set 22
            local.get 7
            f32.load offset=4
            f64.promote_f32
          end
          local.set 25
          local.get 1
          local.get 23
          local.get 22
          f64.sub
          f64.store offset=80
          local.get 1
          local.get 25
          local.get 24
          f64.sub
          f64.store offset=72
          local.get 1
          local.get 22
          local.get 24
          f64.mul
          local.get 25
          local.get 23
          f64.mul
          f64.sub
          f64.store offset=88
          local.get 1
          local.get 2
          local.get 5
          call $fn_3765
          local.get 1
          local.get 3
          local.get 4
          local.get 5
          call $fn_6287
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          local.get 3
          local.get 4
          local.get 5
          call $fn_2182
          local.set 13
        end
        local.get 13
        return
      end
      local.get 2
      local.get 0
      i32.store offset=20
    end
    local.get 1
    i32.load offset=16
    local.set 2
    block  ;; label = @1
      local.get 0
      if  ;; label = @2
        local.get 0
        local.get 2
        i32.store offset=16
        br 1 (;@1;)
      end
      local.get 3
      local.get 2
      i32.store offset=4
    end
    local.get 1
    i64.const 0
    i64.store offset=16 align=4
    i32.const 0)
  ;; Function 2773
  ;; Public source: GrTessellationShader::MakePipeline(GrTessellationShader::ProgramArgs const&, GrAAType, GrAppliedClip&&, GrProcessorSet&&) | src/gpu/ganesh/tessellate/GrTessellationShader.cpp | match: likely
  (func $fn_2773 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 3
    global.set 0
    local.get 3
    i32.const 0
    i32.store offset=20
    local.get 3
    i32.const 0
    i32.store8 offset=12
    local.get 3
    local.get 0
    i32.load offset=24
    i32.store offset=16
    local.get 0
    i32.load offset=12
    local.tee 4
    local.get 3
    i32.const 20
    i32.add
    i32.ne
    if  ;; label = @1
      local.get 4
      i32.load
      local.tee 5
      if  ;; label = @2
        local.get 5
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 3
      local.get 5
      i32.store offset=20
    end
    local.get 3
    local.get 4
    i32.load offset=4
    i32.store offset=24
    local.get 3
    local.get 4
    i32.load16_u offset=8
    i32.store16 offset=28
    local.get 3
    local.get 4
    i64.load offset=12 align=4
    i64.store offset=32 align=4
    local.get 3
    local.get 4
    v128.load offset=20 align=4
    v128.store offset=40 align=4
    local.get 3
    local.get 4
    i32.load offset=36
    i32.store offset=56
    local.get 3
    local.get 0
    i32.load offset=4
    i32.load16_u offset=8
    i32.store16 offset=60
    local.get 0
    i32.load
    local.tee 0
    i32.const 109
    i32.const 4
    call $fn_261
    local.set 4
    local.get 0
    i32.load offset=4
    local.set 5
    local.get 0
    local.get 4
    i32.const 104
    i32.add
    i32.store offset=4
    local.get 0
    i32.const 7392
    local.get 4
    local.get 5
    i32.sub
    call $fn_262
    local.get 4
    local.get 3
    i32.const 12
    i32.add
    local.get 2
    local.get 1
    call $fn_1608
    block  ;; label = @1
      local.get 3
      i32.load offset=20
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 3
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 2774
  ;; Public source: skgpu::ganesh::SurfaceDrawContext::drawPaint(GrClip const*, GrPaint&&, SkMatrix const&) | src/gpu/ganesh/SurfaceDrawContext.cpp | match: exact
  (func $fn_2774 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 176
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 2
      i32.load offset=4
      local.get 2
      i32.load offset=8
      i32.or
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=8
        i64.load offset=120
        local.set 7
        local.get 4
        i64.const 0
        i64.store offset=52 align=4
        local.get 4
        local.get 7
        i32.wrap_i64
        f32.convert_i32_s
        f32.store offset=60
        local.get 4
        local.get 7
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        f32.convert_i32_s
        f32.store offset=64
        local.get 0
        local.get 1
        local.get 2
        i32.const 0
        i32.const 908636
        local.get 4
        i32.const 52
        i32.add
        local.tee 0
        local.get 0
        call $fn_1599
        br 1 (;@1;)
      end
      local.get 4
      i32.const 8
      i32.add
      local.tee 5
      local.get 3
      call $fn_303
      local.get 4
      i32.load8_u offset=48
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      i64.load offset=120
      local.set 7
      local.get 4
      i64.const 0
      i64.store offset=160 align=4
      local.get 4
      local.get 7
      i32.wrap_i64
      f32.convert_i32_s
      f32.store offset=168
      local.get 4
      local.get 7
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      f32.convert_i32_s
      f32.store offset=172
      local.get 4
      i32.const 52
      i32.add
      local.tee 3
      local.get 4
      i32.const 160
      i32.add
      local.tee 6
      i32.const 908636
      call $fn_446
      local.get 4
      i32.const 104
      i32.add
      local.get 6
      local.get 5
      call $fn_446
      local.get 4
      i32.const 0
      i32.store offset=156
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      i32.const 0
      call $fn_705
    end
    local.get 4
    i32.const 176
    i32.add
    global.set 0)
  ;; Function 2775
  (func $fn_2775 (type 33) (param i32 i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i64)
    global.get 0
    i32.const 160
    i32.sub
    local.tee 9
    global.set 0
    local.get 9
    i32.const 48
    i32.add
    local.get 0
    i32.load offset=8
    i32.load offset=120
    local.get 1
    local.get 6
    call $fn_2225
    block  ;; label = @1
      local.get 9
      i32.load offset=48
      local.tee 1
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 0
        br 1 (;@1;)
      end
      local.get 2
      i32.load
      local.tee 2
      if  ;; label = @2
        local.get 2
        i32.const 1
        i32.atomic.rmw.add
        drop
      end
      local.get 9
      local.get 2
      i32.store offset=44
      local.get 4
      i64.load align=4
      local.set 10
      local.get 9
      i32.const 34
      i32.store offset=28
      local.get 9
      i32.const 53732
      i32.store offset=24
      local.get 9
      local.get 10
      i64.store offset=32
      local.get 9
      local.get 10
      i64.store offset=16
      local.get 9
      local.get 9
      i64.load offset=24 align=4
      i64.store offset=8
      local.get 0
      local.get 1
      local.get 9
      i32.const 44
      i32.add
      local.get 3
      local.get 9
      i32.const 16
      i32.add
      local.get 5
      local.get 9
      i32.const 8
      i32.add
      local.get 6
      i32.const 0
      local.get 7
      local.get 8
      i32.const 1
      call $fn_1417
      local.set 0
      local.get 9
      i32.load offset=44
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      call $free
    end
    local.get 9
    i32.const 56
    i32.add
    local.tee 1
    i32.load8_u offset=80
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load
      call_indirect (type 1)
      drop
    end
    local.get 1
    i32.const 0
    i32.store8 offset=80
    local.get 9
    i32.const 160
    i32.add
    global.set 0
    local.get 0)
  ;; Function 2776
  ;; Public source: SkConic::chopIntoQuadsPOW2(SkPoint*, int) const | src/core/SkGeometry.cpp | match: exact
  ;; Direct callers in the API: pencil_path_get_segments
  (func $fn_2776 (type 5) (param i32 i32 i32) (result i32)
    (local f32 f32 f32 f32 f32 f32 f32 f32 i32 i32 i32 i32 i32 i32 i32 i64)
    local.get 0
    f32.load offset=24
    local.set 3
    local.get 1
    local.get 0
    i64.load align=4
    local.tee 18
    i64.store align=4
    block  ;; label = @1
      block  ;; label = @2
        i32.const 0
        local.get 2
        i32.const 0
        local.get 3
        local.get 3
        f32.sub
        local.tee 4
        local.get 4
        f32.eq
        select
        local.get 3
        f32.const 0x0p+0 (;=0;)
        f32.lt
        select
        local.tee 15
        i32.const 5
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        f32.load
        f32.const 0x1p+0 (;=1;)
        local.get 0
        f32.load offset=24
        local.tee 4
        f32.const 0x1p+0 (;=1;)
        f32.add
        f32.div
        local.tee 3
        f32.mul
        local.tee 5
        local.get 0
        f32.load offset=8
        local.get 4
        local.get 3
        f32.mul
        local.tee 6
        f32.mul
        local.tee 8
        f32.add
        local.tee 4
        local.get 5
        f32.const 0x1p-1 (;=0.5;)
        f32.mul
        local.get 8
        f32.add
        local.get 3
        local.get 0
        f32.load offset=16
        f32.mul
        local.tee 9
        f32.const 0x1p-1 (;=0.5;)
        f32.mul
        f32.add
        local.tee 10
        f32.sub
        f32.abs
        f32.const 0x1p-12 (;=0.000244141;)
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        f32.load offset=4
        local.get 3
        f32.mul
        local.tee 7
        local.get 6
        local.get 0
        f32.load offset=12
        f32.mul
        local.tee 6
        f32.add
        local.tee 5
        local.get 7
        f32.const 0x1p-1 (;=0.5;)
        f32.mul
        local.get 6
        f32.add
        local.get 3
        local.get 0
        f32.load offset=20
        f32.mul
        local.tee 3
        f32.const 0x1p-1 (;=0.5;)
        f32.mul
        f32.add
        local.tee 7
        f32.sub
        f32.abs
        f32.const 0x1p-12 (;=0.000244141;)
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 10
        local.get 8
        local.get 9
        f32.add
        f32.sub
        f32.abs
        f32.const 0x1p-12 (;=0.000244141;)
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 7
        local.get 6
        local.get 3
        f32.add
        f32.sub
        f32.abs
        f32.const 0x1p-12 (;=0.000244141;)
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 18
        i32.wrap_i64
        f32.reinterpret_i32
        local.set 3
        local.get 0
        i64.load offset=16 align=4
        local.set 18
        local.get 1
        local.get 5
        f32.store offset=28
        local.get 1
        local.get 4
        f32.store offset=24
        local.get 1
        local.get 5
        f32.store offset=20
        local.get 1
        local.get 4
        f32.store offset=16
        local.get 1
        local.get 18
        i64.store offset=32 align=4
        local.get 1
        local.get 5
        f32.store offset=12
        local.get 1
        local.get 4
        f32.store offset=8
        i32.const 1
        local.set 15
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      i32.const 8
      i32.add
      local.get 15
      call $fn_3774
      drop
      local.get 1
      f32.load
      local.set 3
    end
    local.get 3
    local.get 3
    f32.sub
    local.set 3
    i32.const 4
    local.get 15
    i32.shl
    local.tee 12
    i32.const 0
    i32.ge_s
    if  ;; label = @1
      block  ;; label = @2
        local.get 15
        i32.const 29
        i32.gt_u
        if  ;; label = @3
          i32.const 1
          local.set 2
          br 1 (;@2;)
        end
        local.get 1
        i32.const 12
        i32.add
        local.set 14
        local.get 1
        i32.const 8
        i32.add
        local.set 16
        local.get 1
        i32.const 4
        i32.add
        local.set 17
        i32.const 1
        local.set 2
        loop  ;; label = @3
          local.get 3
          local.get 1
          local.get 2
          i32.const 2
          i32.shl
          local.tee 11
          i32.add
          f32.load
          f32.mul
          local.get 11
          local.get 17
          i32.add
          f32.load
          f32.mul
          local.get 11
          local.get 16
          i32.add
          f32.load
          f32.mul
          local.get 11
          local.get 14
          i32.add
          f32.load
          f32.mul
          local.set 3
          local.get 2
          i32.const 4
          i32.add
          local.set 2
          local.get 13
          i32.const 4
          i32.add
          local.tee 13
          local.get 12
          i32.ne
          br_if 0 (;@3;)
        end
      end
      i32.const 0
      local.set 11
      loop  ;; label = @2
        local.get 11
        local.tee 12
        i32.const 1
        i32.add
        local.set 11
        local.get 3
        local.get 1
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        f32.load
        f32.mul
        local.set 3
        local.get 2
        i32.const 1
        i32.add
        local.set 2
        local.get 12
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 3
      local.get 3
      f32.eq
      br_if 0 (;@1;)
      i32.const 2
      local.get 15
      i32.shl
      local.tee 14
      i32.const 2
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      i32.const 8
      i32.add
      local.set 12
      i32.const 1
      local.set 11
      block  ;; label = @2
        local.get 14
        i32.const 11
        i32.lt_u
        br_if 0 (;@2;)
        local.get 1
        i32.const 8
        i32.add
        local.tee 13
        local.get 0
        i32.const 16
        i32.add
        i32.lt_u
        local.get 12
        local.get 1
        i32.const 16
        local.get 15
        i32.shl
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 14
        i32.const 4
        i32.sub
        local.set 0
        local.get 14
        i32.const 1
        i32.sub
        local.set 11
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 13
          local.get 2
          i32.const 3
          i32.shl
          i32.add
          local.get 12
          v128.load align=4
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          i8x16.shuffle 0 1 2 3 4 5 6 7 0 1 2 3 4 5 6 7
          v128.store align=4
          local.get 0
          local.get 2
          i32.ne
          local.get 2
          i32.const 2
          i32.add
          local.set 2
          br_if 0 (;@3;)
        end
      end
      local.get 14
      local.get 11
      local.tee 2
      i32.sub
      i32.const 3
      i32.and
      local.tee 0
      if  ;; label = @2
        i32.const 0
        local.set 13
        loop  ;; label = @3
          local.get 1
          local.get 2
          i32.const 3
          i32.shl
          i32.add
          local.get 12
          i64.load align=4
          i64.store align=4
          local.get 2
          i32.const 1
          i32.add
          local.set 2
          local.get 13
          i32.const 1
          i32.add
          local.tee 13
          local.get 0
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 11
      local.get 14
      i32.sub
      i32.const -4
      i32.gt_u
      br_if 0 (;@1;)
      local.get 1
      i32.const 24
      i32.add
      local.set 11
      local.get 1
      i32.const 16
      i32.add
      local.set 13
      local.get 1
      i32.const 8
      i32.add
      local.set 16
      loop  ;; label = @2
        local.get 1
        local.get 2
        i32.const 3
        i32.shl
        local.tee 0
        i32.add
        local.get 12
        i64.load align=4
        i64.store align=4
        local.get 0
        local.get 16
        i32.add
        local.get 12
        i64.load align=4
        i64.store align=4
        local.get 0
        local.get 13
        i32.add
        local.get 12
        i64.load align=4
        i64.store align=4
        local.get 0
        local.get 11
        i32.add
        local.get 12
        i64.load align=4
        i64.store align=4
        local.get 2
        i32.const 4
        i32.add
        local.tee 2
        local.get 14
        i32.ne
        br_if 0 (;@2;)
      end
    end
    i32.const 1
    local.get 15
    i32.shl)
  ;; Function 2777
  (func $fn_2777 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 v128)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 36
    call $allocate_or_abort_207
    local.tee 8
    i32.store offset=68
    local.get 4
    local.get 8
    i32.const 36
    i32.add
    i32.store offset=76
    local.get 4
    i64.const 1
    i64.store offset=56
    i32.const 8
    local.set 12
    local.get 4
    i32.const -64
    i32.sub
    i32.const 34174
    call $fn_236
    local.set 16
    local.get 8
    local.get 4
    i64.load offset=56
    i64.store align=4
    local.get 8
    i32.const 8
    i32.add
    local.get 16
    call $fn_234
    drop
    local.get 4
    local.get 8
    i32.const 12
    i32.add
    i32.store offset=72
    local.get 16
    call $fn_209
    drop
    local.get 4
    i32.const 0
    i32.store offset=64
    local.get 4
    i64.const 0
    i64.store offset=56 align=4
    block  ;; label = @1
      local.get 4
      i32.load offset=76
      local.get 4
      i32.load offset=68
      local.tee 16
      i32.sub
      i32.const 12
      i32.div_s
      i32.const 1
      i32.gt_u
      br_if 0 (;@1;)
      local.get 4
      i32.load offset=72
      local.set 10
      i32.const 24
      call $allocate_or_abort_207
      local.tee 17
      local.get 10
      local.get 16
      i32.sub
      local.tee 8
      i32.add
      local.tee 11
      local.get 8
      i32.const -12
      i32.div_s
      i32.const 12
      i32.mul
      i32.add
      local.set 8
      local.get 10
      local.get 16
      i32.ne
      if  ;; label = @2
        local.get 16
        local.set 3
        local.get 8
        local.set 6
        loop  ;; label = @3
          local.get 6
          local.get 3
          i64.load align=4
          i64.store align=4
          local.get 6
          i32.const 8
          i32.add
          local.get 3
          i32.const 8
          i32.add
          call $fn_234
          drop
          local.get 6
          i32.const 12
          i32.add
          local.set 6
          local.get 3
          i32.const 12
          i32.add
          local.tee 3
          local.get 10
          i32.ne
          br_if 0 (;@3;)
        end
        loop  ;; label = @3
          local.get 16
          i32.const 8
          i32.add
          call $fn_209
          drop
          local.get 16
          i32.const 12
          i32.add
          local.tee 16
          local.get 10
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 4
        i32.load offset=76
        drop
        local.get 4
        i32.load offset=68
        local.set 16
      end
      local.get 4
      local.get 17
      i32.const 24
      i32.add
      i32.store offset=76
      local.get 4
      local.get 11
      i32.store offset=72
      local.get 4
      local.get 8
      i32.store offset=68
      local.get 16
      i32.eqz
      br_if 0 (;@1;)
      local.get 16
      call $free
    end
    local.get 4
    i32.const 52
    i32.add
    i32.const 82776
    call $fn_236
    local.set 16
    local.get 4
    i32.const 48
    i32.add
    i32.const 115633
    call $fn_236
    local.tee 8
    local.get 0
    if (result i32)  ;; label = @1
      local.get 4
      i64.const 34359738372
      i64.store offset=32
      local.get 4
      i32.const 40
      i32.add
      i32.const 39168
      call $fn_236
      local.set 0
      local.get 4
      block (result i32)  ;; label = @2
        local.get 4
        i32.load offset=72
        local.tee 6
        local.get 4
        i32.load offset=76
        i32.lt_u
        if  ;; label = @3
          local.get 6
          local.get 4
          i64.load offset=32
          i64.store align=4
          local.get 6
          i32.const 8
          i32.add
          local.get 0
          call $fn_234
          drop
          local.get 6
          i32.const 12
          i32.add
          br 1 (;@2;)
        end
        local.get 4
        i32.const 68
        i32.add
        local.get 4
        i32.const 32
        i32.add
        call $fn_6329
      end
      i32.store offset=72
      local.get 0
      call $fn_209
      drop
      local.get 4
      i32.const 7
      i32.store offset=32
      local.get 4
      i32.const 36
      i32.add
      i32.const 39168
      call $fn_236
      local.set 0
      local.get 4
      block (result i32)  ;; label = @2
        local.get 4
        i32.load offset=60
        local.tee 6
        local.get 4
        i32.load offset=64
        i32.lt_u
        if  ;; label = @3
          local.get 6
          local.get 4
          i32.load offset=32
          i32.store
          local.get 6
          i32.const 4
          i32.add
          local.get 0
          call $fn_234
          drop
          local.get 6
          i32.const 8
          i32.add
          br 1 (;@2;)
        end
        local.get 4
        i32.const 56
        i32.add
        local.get 4
        i32.const 32
        i32.add
        call $fn_6328
      end
      i32.store offset=60
      local.get 0
      call $fn_209
      drop
      local.get 16
      i32.const 119384
      call $fn_224
      i32.const 12
      local.set 12
      i32.const 120000
    else
      i32.const 116164
    end
    call $fn_224
    block  ;; label = @1
      local.get 1
      if  ;; label = @2
        local.get 4
        local.get 12
        i32.store offset=36
        local.get 4
        i32.const 1
        i32.store offset=32
        local.get 4
        i32.const 40
        i32.add
        i32.const 25968
        call $fn_236
        local.set 0
        local.get 4
        block (result i32)  ;; label = @3
          local.get 4
          i32.load offset=72
          local.tee 1
          local.get 4
          i32.load offset=76
          i32.lt_u
          if  ;; label = @4
            local.get 1
            local.get 4
            i64.load offset=32
            i64.store align=4
            local.get 1
            i32.const 8
            i32.add
            local.get 0
            call $fn_234
            drop
            local.get 1
            i32.const 12
            i32.add
            br 1 (;@3;)
          end
          local.get 4
          i32.const 68
          i32.add
          local.get 4
          i32.const 32
          i32.add
          call $fn_6329
        end
        i32.store offset=72
        local.get 0
        call $fn_209
        drop
        local.get 4
        i32.const 1
        i32.store offset=32
        local.get 4
        i32.const 36
        i32.add
        i32.const 25968
        call $fn_236
        local.set 0
        local.get 4
        block (result i32)  ;; label = @3
          local.get 4
          i32.load offset=60
          local.tee 1
          local.get 4
          i32.load offset=64
          i32.lt_u
          if  ;; label = @4
            local.get 1
            local.get 4
            i32.load offset=32
            i32.store
            local.get 1
            i32.const 4
            i32.add
            local.get 0
            call $fn_234
            drop
            local.get 1
            i32.const 8
            i32.add
            br 1 (;@3;)
          end
          local.get 4
          i32.const 56
          i32.add
          local.get 4
          i32.const 32
          i32.add
          call $fn_6328
        end
        i32.store offset=60
        local.get 0
        call $fn_209
        drop
        local.get 16
        i32.const 118992
        call $fn_224
        local.get 8
        i32.const 118977
        call $fn_224
        local.get 12
        i32.const 8
        i32.add
        local.set 12
        br 1 (;@1;)
      end
      local.get 8
      i32.const 119435
      call $fn_224
    end
    local.get 16
    i32.const 23764
    call $fn_224
    local.get 8
    i32.const 23794
    call $fn_224
    local.get 4
    local.get 4
    i32.load offset=68
    local.tee 0
    i32.store offset=24
    local.get 4
    local.get 4
    i32.load offset=72
    local.get 0
    i32.sub
    i32.const 12
    i32.div_s
    i32.store offset=28
    local.get 4
    local.get 4
    i32.load offset=56
    local.tee 0
    i32.store offset=16
    local.get 4
    local.get 4
    i32.load offset=60
    local.get 0
    i32.sub
    i32.const 3
    i32.shr_s
    i32.store offset=20
    local.get 4
    local.get 4
    i64.load offset=24 align=4
    i64.store offset=8
    local.get 4
    local.get 4
    i64.load offset=16 align=4
    i64.store
    local.get 4
    i32.const 32
    i32.add
    local.set 0
    local.get 8
    local.set 1
    global.get 0
    i32.const 48
    i32.sub
    local.tee 19
    global.set 0
    local.get 19
    local.get 4
    i64.load offset=8 align=4
    i64.store offset=40
    local.get 19
    local.get 4
    i64.load align=4
    i64.store offset=32
    local.get 19
    i32.const 28
    i32.add
    call $fn_414
    local.get 19
    local.get 19
    i64.load offset=40
    i64.store offset=16
    local.get 19
    local.get 19
    i64.load offset=32
    i64.store offset=8
    global.get 0
    i32.const 160
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    i32.const 156
    i32.add
    i32.const 116117
    call $fn_236
    local.set 23
    block  ;; label = @1
      block  ;; label = @2
        local.get 19
        i32.load offset=20
        local.tee 8
        if  ;; label = @3
          local.get 19
          i32.load offset=16
          local.tee 13
          local.get 8
          i32.const 12
          i32.mul
          i32.add
          local.set 6
          loop  ;; label = @4
            local.get 13
            i32.load
            local.tee 8
            i32.const 5
            i32.ge_u
            br_if 2 (;@2;)
            local.get 5
            local.get 13
            i32.load offset=8
            i32.const 8
            i32.add
            i32.store offset=52
            local.get 5
            local.get 8
            i32.const 2
            i32.shl
            i32.const 936900
            i32.add
            i32.load
            i32.store offset=48
            local.get 23
            i32.const 119212
            local.get 5
            i32.const 48
            i32.add
            call $fn_291
            local.get 13
            i32.const 12
            i32.add
            local.tee 13
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 23
        i32.const 118786
        call $fn_224
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 19
                    i32.load offset=12
                    local.tee 14
                    if  ;; label = @9
                      local.get 19
                      i32.load offset=8
                      local.tee 13
                      local.get 14
                      i32.const 3
                      i32.shl
                      i32.add
                      local.set 8
                      loop  ;; label = @10
                        local.get 13
                        i32.const 4
                        i32.add
                        i32.const 47230
                        call $fn_3503
                        if  ;; label = @11
                          i32.const 1
                          local.set 7
                          local.get 13
                          i32.load
                          i32.const 1
                          i32.ne
                          br_if 4 (;@7;)
                        end
                        local.get 13
                        i32.const 8
                        i32.add
                        local.tee 13
                        local.get 8
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      local.get 5
                      i64.const 51539607552
                      i64.store offset=148 align=4
                      local.get 5
                      local.get 5
                      i32.const 96
                      i32.add
                      i32.store offset=144
                      local.get 7
                      if  ;; label = @10
                        local.get 19
                        i32.load offset=8
                        local.set 13
                        br 5 (;@5;)
                      end
                      local.get 14
                      i32.const 6
                      i32.lt_u
                      br_if 1 (;@8;)
                      local.get 0
                      i32.const 0
                      i32.store
                      local.get 5
                      i32.const 6
                      i32.store offset=32
                      local.get 0
                      i32.const 4
                      i32.add
                      i32.const 107869
                      local.get 5
                      i32.const 32
                      i32.add
                      call $fn_373
                      br 5 (;@4;)
                    end
                    local.get 5
                    i64.const 51539607552
                    i64.store offset=148 align=4
                    local.get 5
                    local.get 5
                    i32.const 96
                    i32.add
                    i32.store offset=144
                    local.get 5
                    i32.const 144
                    i32.add
                    local.set 7
                    br 2 (;@6;)
                  end
                  local.get 5
                  i32.const 144
                  i32.add
                  local.set 7
                  local.get 19
                  i32.load offset=8
                  local.tee 13
                  local.get 14
                  i32.const 3
                  i32.shl
                  i32.add
                  local.set 3
                  loop  ;; label = @8
                    global.get 0
                    i32.const 32
                    i32.sub
                    local.tee 10
                    global.set 0
                    block  ;; label = @9
                      local.get 5
                      i32.load offset=148
                      local.tee 14
                      local.get 5
                      i32.load offset=152
                      i32.const 1
                      i32.shr_u
                      i32.lt_s
                      if  ;; label = @10
                        local.get 5
                        i32.load offset=144
                        local.get 14
                        i32.const 3
                        i32.shl
                        i32.add
                        local.tee 8
                        local.get 13
                        i32.load
                        i32.store
                        block  ;; label = @11
                          local.get 13
                          i32.load offset=4
                          local.tee 6
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 6
                          i32.const 1853300
                          i32.eq
                          br_if 0 (;@11;)
                          local.get 6
                          i32.const 1
                          i32.atomic.rmw.add offset=4
                          drop
                        end
                        local.get 8
                        local.get 6
                        i32.store offset=4
                        br 1 (;@9;)
                      end
                      local.get 14
                      i32.const 536870911
                      i32.ge_u
                      if  ;; label = @10
                        call $fn_230
                        local.get 5
                        i32.load offset=148
                        local.set 14
                      end
                      local.get 10
                      i64.const 536870911
                      i64.store offset=24
                      local.get 10
                      i32.const 8
                      i32.store offset=16
                      local.get 10
                      i32.const 8
                      i32.add
                      local.get 10
                      i32.const 16
                      i32.add
                      local.get 14
                      i32.const 1
                      i32.add
                      f64.const 0x1.8p+0 (;=1.5;)
                      call $fn_220
                      local.get 10
                      i32.load offset=8
                      local.get 5
                      i32.load offset=148
                      i32.const 3
                      i32.shl
                      i32.add
                      local.tee 8
                      local.get 13
                      i32.load
                      i32.store
                      block  ;; label = @10
                        local.get 13
                        i32.load offset=4
                        local.tee 6
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 6
                        i32.const 1853300
                        i32.eq
                        br_if 0 (;@10;)
                        local.get 6
                        i32.const 1
                        i32.atomic.rmw.add offset=4
                        drop
                      end
                      local.get 8
                      local.get 6
                      i32.store offset=4
                      local.get 10
                      i64.load offset=8
                      local.tee 24
                      i32.wrap_i64
                      local.set 17
                      local.get 5
                      i32.load offset=148
                      i32.const 0
                      i32.gt_s
                      if  ;; label = @10
                        i32.const 0
                        local.set 14
                        loop  ;; label = @11
                          local.get 17
                          local.get 14
                          i32.const 3
                          i32.shl
                          local.tee 11
                          i32.add
                          local.tee 6
                          local.get 5
                          i32.load offset=144
                          local.get 11
                          i32.add
                          local.tee 8
                          i32.load
                          i32.store
                          local.get 6
                          i32.const 4
                          i32.add
                          local.get 8
                          i32.const 4
                          i32.add
                          call $fn_234
                          drop
                          local.get 5
                          i32.load offset=144
                          local.get 11
                          i32.add
                          i32.const 4
                          i32.add
                          call $fn_209
                          drop
                          local.get 14
                          i32.const 1
                          i32.add
                          local.tee 14
                          local.get 5
                          i32.load offset=148
                          i32.lt_s
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 5
                      i32.load8_u offset=152
                      i32.const 1
                      i32.and
                      if  ;; label = @10
                        local.get 5
                        i32.load offset=144
                        call $free_if_nonzero_208
                      end
                      local.get 5
                      local.get 17
                      i32.store offset=144
                      local.get 5
                      local.get 24
                      i64.const 34
                      i64.shr_u
                      i32.wrap_i64
                      i32.const 1
                      i32.or
                      i32.store offset=152
                    end
                    local.get 5
                    local.get 5
                    i32.load offset=148
                    i32.const 1
                    i32.add
                    i32.store offset=148
                    local.get 10
                    i32.const 32
                    i32.add
                    global.set 0
                    local.get 13
                    i32.const 8
                    i32.add
                    local.tee 13
                    local.get 3
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  br 1 (;@6;)
                end
                local.get 0
                i32.const 0
                i32.store
                local.get 0
                i32.const 4
                i32.add
                i32.const 108283
                call $fn_236
                drop
                br 3 (;@3;)
              end
              local.get 5
              i32.const 1
              i32.store offset=88
              local.get 5
              i32.const 92
              i32.add
              i32.const 47230
              call $fn_236
              local.get 5
              i32.const 88
              i32.add
              local.set 6
              global.get 0
              i32.const 32
              i32.sub
              local.tee 10
              global.set 0
              block  ;; label = @6
                local.get 7
                i32.load offset=4
                local.tee 14
                local.get 7
                i32.load offset=8
                i32.const 1
                i32.shr_u
                i32.lt_s
                if  ;; label = @7
                  local.get 7
                  i32.load
                  local.get 14
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 8
                  local.get 6
                  i32.load
                  i32.store
                  local.get 8
                  i32.const 4
                  i32.add
                  local.get 6
                  i32.const 4
                  i32.add
                  call $fn_234
                  drop
                  br 1 (;@6;)
                end
                local.get 14
                i32.const 536870911
                i32.ge_u
                if  ;; label = @7
                  call $fn_230
                  local.get 7
                  i32.load offset=4
                  local.set 14
                end
                local.get 10
                i64.const 536870911
                i64.store offset=24
                local.get 10
                i32.const 8
                i32.store offset=16
                local.get 10
                i32.const 8
                i32.add
                local.get 10
                i32.const 16
                i32.add
                local.get 14
                i32.const 1
                i32.add
                f64.const 0x1.8p+0 (;=1.5;)
                call $fn_220
                local.get 10
                i32.load offset=8
                local.get 7
                i32.load offset=4
                i32.const 3
                i32.shl
                i32.add
                local.tee 8
                local.get 6
                i32.load
                i32.store
                local.get 8
                i32.const 4
                i32.add
                local.get 6
                i32.const 4
                i32.add
                call $fn_234
                drop
                local.get 10
                i64.load offset=8
                local.tee 24
                i32.wrap_i64
                local.set 17
                local.get 7
                i32.load offset=4
                i32.const 0
                i32.gt_s
                if  ;; label = @7
                  i32.const 0
                  local.set 14
                  loop  ;; label = @8
                    local.get 17
                    local.get 14
                    i32.const 3
                    i32.shl
                    local.tee 11
                    i32.add
                    local.tee 6
                    local.get 7
                    i32.load
                    local.get 11
                    i32.add
                    local.tee 8
                    i32.load
                    i32.store
                    local.get 6
                    i32.const 4
                    i32.add
                    local.get 8
                    i32.const 4
                    i32.add
                    call $fn_234
                    drop
                    local.get 7
                    i32.load
                    local.get 11
                    i32.add
                    i32.const 4
                    i32.add
                    call $fn_209
                    drop
                    local.get 14
                    i32.const 1
                    i32.add
                    local.tee 14
                    local.get 7
                    i32.load offset=4
                    i32.lt_s
                    br_if 0 (;@8;)
                  end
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
                local.get 17
                i32.store
                local.get 7
                local.get 24
                i64.const 34
                i64.shr_u
                i32.wrap_i64
                i32.const 1
                i32.or
                i32.store offset=8
              end
              local.get 7
              local.get 7
              i32.load offset=4
              i32.const 1
              i32.add
              i32.store offset=4
              local.get 10
              i32.const 32
              i32.add
              global.set 0
              call $fn_209
              drop
              local.get 5
              i32.load offset=144
              local.set 13
              local.get 19
              local.get 5
              i32.load offset=148
              local.tee 14
              i32.store offset=12
              local.get 19
              local.get 13
              i32.store offset=8
            end
            local.get 5
            i32.const 88
            i32.add
            i32.const 116098
            call $fn_236
            local.set 22
            local.get 14
            if  ;; label = @5
              local.get 13
              local.get 14
              i32.const 3
              i32.shl
              i32.add
              local.set 6
              loop  ;; label = @6
                local.get 13
                i32.load
                local.tee 8
                i32.const 8
                i32.ge_u
                br_if 4 (;@2;)
                local.get 5
                local.get 13
                i32.load offset=4
                i32.const 8
                i32.add
                i32.store offset=20
                local.get 5
                local.get 8
                i32.const 2
                i32.shl
                i32.const 936920
                i32.add
                i32.load
                i32.store offset=16
                local.get 22
                i32.const 119212
                local.get 5
                i32.const 16
                i32.add
                call $fn_291
                local.get 13
                i32.const 8
                i32.add
                local.tee 13
                local.get 6
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 22
            i32.const 118786
            call $fn_224
            local.get 5
            i32.const 84
            i32.add
            local.tee 8
            i32.const 1853300
            i32.store
            local.get 8
            local.get 22
            i32.load
            i32.const 8
            i32.add
            call $fn_224
            local.get 8
            local.get 23
            i32.load
            i32.const 8
            i32.add
            call $fn_224
            local.get 8
            local.get 16
            i32.load
            i32.const 8
            i32.add
            call $fn_224
            local.get 5
            i32.const 80
            i32.add
            local.tee 14
            i32.const 1853300
            i32.store
            local.get 14
            local.get 22
            i32.load
            i32.const 8
            i32.add
            call $fn_224
            local.get 14
            local.get 1
            i32.load
            i32.const 8
            i32.add
            call $fn_224
            local.get 5
            local.get 19
            i64.load offset=16 align=4
            i64.store offset=72
            local.get 5
            local.get 19
            i64.load offset=8 align=4
            i64.store offset=64
            local.get 19
            i32.load offset=28
            local.set 6
            local.get 19
            i32.const 0
            i32.store offset=28
            local.get 5
            local.get 6
            i32.store offset=60
            local.get 5
            local.get 5
            i64.load offset=72
            i64.store offset=8
            local.get 5
            local.get 5
            i64.load offset=64
            i64.store
            local.get 0
            local.set 6
            global.get 0
            i32.const 336
            i32.sub
            local.tee 2
            global.set 0
            local.get 2
            local.get 5
            i64.load offset=8 align=4
            local.tee 24
            i64.store offset=96
            local.get 2
            local.get 24
            i64.store offset=328
            local.get 2
            i32.const 248
            i32.add
            local.set 17
            global.get 0
            i32.const -64
            i32.add
            local.tee 7
            global.set 0
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  i32.load offset=100
                  local.tee 11
                  i32.eqz
                  if  ;; label = @8
                    local.get 7
                    i32.const 60
                    i32.add
                    local.tee 3
                    i32.const 107947
                    i32.const 0
                    call $fn_373
                    local.get 17
                    i32.const 0
                    i32.store8
                    br 1 (;@7;)
                  end
                  local.get 11
                  i32.const 9
                  i32.ge_u
                  if  ;; label = @8
                    local.get 7
                    i32.const 8
                    i32.store
                    local.get 7
                    i32.const 60
                    i32.add
                    local.tee 3
                    i32.const 107907
                    local.get 7
                    call $fn_373
                    local.get 17
                    i32.const 0
                    i32.store8
                    br 1 (;@7;)
                  end
                  i32.const 0
                  local.get 12
                  local.get 12
                  i32.const 3
                  i32.and
                  select
                  i32.eqz
                  if  ;; label = @8
                    local.get 7
                    i32.const 4
                    i32.store offset=48
                    local.get 7
                    i32.const 60
                    i32.add
                    local.tee 3
                    i32.const 106924
                    local.get 7
                    i32.const 48
                    i32.add
                    call $fn_373
                    local.get 17
                    i32.const 0
                    i32.store8
                    br 1 (;@7;)
                  end
                  local.get 12
                  i32.const 1025
                  i32.ge_u
                  if  ;; label = @8
                    local.get 7
                    i32.const 1024
                    i32.store offset=16
                    local.get 7
                    i32.const 60
                    i32.add
                    local.tee 3
                    i32.const 107018
                    local.get 7
                    i32.const 16
                    i32.add
                    call $fn_373
                    local.get 17
                    i32.const 0
                    i32.store8
                    br 1 (;@7;)
                  end
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      i32.load offset=96
                      local.tee 10
                      i32.load offset=4
                      local.tee 3
                      i32.const 3
                      i32.and
                      br_if 0 (;@9;)
                      local.get 3
                      local.get 12
                      i32.ge_u
                      br_if 1 (;@8;)
                      local.get 10
                      i32.load
                      local.tee 0
                      i32.const 5
                      i32.ge_u
                      br_if 3 (;@6;)
                      local.get 0
                      i32.const 2
                      i32.shl
                      i32.const 361324
                      i32.add
                      i32.load
                      local.get 3
                      i32.add
                      local.get 12
                      i32.gt_u
                      br_if 1 (;@8;)
                      block  ;; label = @10
                        local.get 11
                        i32.const 1
                        i32.eq
                        br_if 0 (;@10;)
                        local.get 10
                        i32.load offset=16
                        local.tee 3
                        i32.const 3
                        i32.and
                        br_if 1 (;@9;)
                        local.get 3
                        local.get 12
                        i32.ge_u
                        br_if 2 (;@8;)
                        local.get 10
                        i32.load offset=12
                        local.tee 0
                        i32.const 4
                        i32.gt_u
                        br_if 4 (;@6;)
                        local.get 0
                        i32.const 2
                        i32.shl
                        i32.const 361324
                        i32.add
                        i32.load
                        local.get 3
                        i32.add
                        local.get 12
                        i32.gt_u
                        br_if 2 (;@8;)
                        local.get 11
                        i32.const 2
                        i32.eq
                        br_if 0 (;@10;)
                        local.get 10
                        i32.load offset=28
                        local.tee 3
                        i32.const 3
                        i32.and
                        br_if 1 (;@9;)
                        local.get 3
                        local.get 12
                        i32.ge_u
                        br_if 2 (;@8;)
                        local.get 10
                        i32.load offset=24
                        local.tee 0
                        i32.const 4
                        i32.gt_u
                        br_if 4 (;@6;)
                        local.get 0
                        i32.const 2
                        i32.shl
                        i32.const 361324
                        i32.add
                        i32.load
                        local.get 3
                        i32.add
                        local.get 12
                        i32.gt_u
                        br_if 2 (;@8;)
                        local.get 11
                        i32.const 3
                        i32.eq
                        br_if 0 (;@10;)
                        local.get 10
                        i32.load offset=40
                        local.tee 3
                        i32.const 3
                        i32.and
                        br_if 1 (;@9;)
                        local.get 3
                        local.get 12
                        i32.ge_u
                        br_if 2 (;@8;)
                        local.get 10
                        i32.load offset=36
                        local.tee 0
                        i32.const 4
                        i32.gt_u
                        br_if 4 (;@6;)
                        local.get 0
                        i32.const 2
                        i32.shl
                        i32.const 361324
                        i32.add
                        i32.load
                        local.get 3
                        i32.add
                        local.get 12
                        i32.gt_u
                        br_if 2 (;@8;)
                        local.get 11
                        i32.const 4
                        i32.eq
                        br_if 0 (;@10;)
                        local.get 10
                        i32.load offset=52
                        local.tee 3
                        i32.const 3
                        i32.and
                        br_if 1 (;@9;)
                        local.get 3
                        local.get 12
                        i32.ge_u
                        br_if 2 (;@8;)
                        local.get 10
                        i32.load offset=48
                        local.tee 0
                        i32.const 4
                        i32.gt_u
                        br_if 4 (;@6;)
                        local.get 0
                        i32.const 2
                        i32.shl
                        i32.const 361324
                        i32.add
                        i32.load
                        local.get 3
                        i32.add
                        local.get 12
                        i32.gt_u
                        br_if 2 (;@8;)
                        local.get 11
                        i32.const 5
                        i32.eq
                        br_if 0 (;@10;)
                        local.get 10
                        i32.load offset=64
                        local.tee 3
                        i32.const 3
                        i32.and
                        br_if 1 (;@9;)
                        local.get 3
                        local.get 12
                        i32.ge_u
                        br_if 2 (;@8;)
                        local.get 10
                        i32.load offset=60
                        local.tee 0
                        i32.const 4
                        i32.gt_u
                        br_if 4 (;@6;)
                        local.get 0
                        i32.const 2
                        i32.shl
                        i32.const 361324
                        i32.add
                        i32.load
                        local.get 3
                        i32.add
                        local.get 12
                        i32.gt_u
                        br_if 2 (;@8;)
                        local.get 11
                        i32.const 6
                        i32.eq
                        br_if 0 (;@10;)
                        local.get 10
                        i32.load offset=76
                        local.tee 3
                        i32.const 3
                        i32.and
                        br_if 1 (;@9;)
                        local.get 3
                        local.get 12
                        i32.ge_u
                        br_if 2 (;@8;)
                        local.get 10
                        i32.load offset=72
                        local.tee 0
                        i32.const 4
                        i32.gt_u
                        br_if 4 (;@6;)
                        local.get 0
                        i32.const 2
                        i32.shl
                        i32.const 361324
                        i32.add
                        i32.load
                        local.get 3
                        i32.add
                        local.get 12
                        i32.gt_u
                        br_if 2 (;@8;)
                        local.get 11
                        i32.const 7
                        i32.eq
                        br_if 0 (;@10;)
                        local.get 10
                        i32.load offset=88
                        local.tee 3
                        i32.const 3
                        i32.and
                        br_if 1 (;@9;)
                        local.get 3
                        local.get 12
                        i32.ge_u
                        br_if 2 (;@8;)
                        local.get 10
                        i32.load offset=84
                        local.tee 0
                        i32.const 4
                        i32.gt_u
                        br_if 4 (;@6;)
                        local.get 0
                        i32.const 2
                        i32.shl
                        i32.const 361324
                        i32.add
                        i32.load
                        local.get 3
                        i32.add
                        local.get 12
                        i32.gt_u
                        br_if 2 (;@8;)
                      end
                      local.get 7
                      i32.const 60
                      i32.add
                      local.tee 3
                      i32.const 1853300
                      i32.store
                      local.get 17
                      i32.const 1
                      i32.store8
                      br 2 (;@7;)
                    end
                    local.get 7
                    i32.const 4
                    i32.store offset=32
                    local.get 7
                    i32.const 60
                    i32.add
                    local.tee 3
                    i32.const 106974
                    local.get 7
                    i32.const 32
                    i32.add
                    call $fn_373
                    local.get 17
                    i32.const 0
                    i32.store8
                    br 1 (;@7;)
                  end
                  local.get 7
                  i32.const 60
                  i32.add
                  local.tee 3
                  i32.const 107796
                  i32.const 0
                  call $fn_373
                  local.get 17
                  i32.const 0
                  i32.store8
                end
                local.get 17
                i32.const 4
                i32.add
                local.get 3
                call $fn_234
                drop
                local.get 3
                call $fn_209
                drop
                local.get 7
                i32.const -64
                i32.sub
                global.set 0
                br 1 (;@5;)
              end
              unreachable
            end
            local.get 2
            i32.const 252
            i32.add
            local.set 3
            block  ;; label = @5
              local.get 2
              i32.load8_u offset=248
              i32.eqz
              if  ;; label = @6
                local.get 6
                i32.const 0
                i32.store
                block  ;; label = @7
                  local.get 3
                  i32.load
                  local.tee 0
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.const 1853300
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 0
                  i32.const 1
                  i32.atomic.rmw.add offset=4
                  drop
                end
                local.get 6
                local.get 0
                i32.store offset=4
                local.get 3
                call $fn_209
                drop
                br 1 (;@5;)
              end
              local.get 3
              call $fn_209
              drop
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 24
                    i64.const 4294967296
                    i64.ge_u
                    if  ;; label = @9
                      local.get 24
                      i32.wrap_i64
                      local.tee 0
                      local.get 24
                      i64.const 32
                      i64.shr_u
                      i32.wrap_i64
                      i32.const 12
                      i32.mul
                      i32.add
                      local.set 11
                      loop  ;; label = @10
                        i32.const 0
                        local.set 18
                        local.get 0
                        i32.load offset=8
                        local.tee 15
                        i32.load
                        local.tee 3
                        i32.eqz
                        br_if 3 (;@7;)
                        loop  ;; label = @11
                          local.get 15
                          local.get 18
                          i32.add
                          i32.load8_s offset=8
                          local.tee 17
                          i32.const 95
                          i32.ne
                          if  ;; label = @12
                            call $fn_2134
                            i32.const 1872112
                            call $fn_350
                            local.get 17
                            i32.const 0
                            i32.lt_s
                            br_if 4 (;@8;)
                            i32.load offset=8
                            local.get 17
                            i32.const 2
                            i32.shl
                            i32.add
                            i32.load8_u
                            i32.const 96
                            i32.and
                            i32.eqz
                            br_if 4 (;@8;)
                            local.get 0
                            i32.load offset=8
                            local.tee 15
                            i32.load
                            local.set 3
                          end
                          local.get 18
                          i32.const 1
                          i32.add
                          local.tee 18
                          local.get 3
                          i32.lt_u
                          br_if 0 (;@11;)
                        end
                        local.get 0
                        i32.const 12
                        i32.add
                        local.tee 0
                        local.get 11
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 5
                    i32.load offset=4
                    local.tee 3
                    i32.const 7
                    i32.lt_u
                    br_if 2 (;@6;)
                    local.get 6
                    i32.const 0
                    i32.store
                    local.get 2
                    i32.const 6
                    i32.store
                    local.get 6
                    i32.const 4
                    i32.add
                    i32.const 107869
                    local.get 2
                    call $fn_373
                    br 3 (;@5;)
                  end
                  local.get 0
                  i32.load offset=8
                  local.set 15
                end
                local.get 6
                i32.const 0
                i32.store
                local.get 2
                local.get 15
                i32.const 8
                i32.add
                i32.store offset=80
                local.get 6
                i32.const 4
                i32.add
                i32.const 107737
                local.get 2
                i32.const 80
                i32.add
                call $fn_373
                br 1 (;@5;)
              end
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 3
                              if  ;; label = @14
                                local.get 5
                                i32.load
                                local.tee 0
                                local.get 3
                                i32.const 3
                                i32.shl
                                i32.add
                                local.set 11
                                loop  ;; label = @15
                                  i32.const 0
                                  local.set 18
                                  local.get 0
                                  i32.load offset=4
                                  local.tee 15
                                  i32.load
                                  local.tee 3
                                  i32.eqz
                                  br_if 3 (;@12;)
                                  loop  ;; label = @16
                                    local.get 15
                                    local.get 18
                                    i32.add
                                    i32.load8_s offset=8
                                    local.tee 17
                                    i32.const 95
                                    i32.ne
                                    if  ;; label = @17
                                      call $fn_2134
                                      i32.const 1872112
                                      call $fn_350
                                      local.get 17
                                      i32.const 0
                                      i32.lt_s
                                      br_if 4 (;@13;)
                                      i32.load offset=8
                                      local.get 17
                                      i32.const 2
                                      i32.shl
                                      i32.add
                                      i32.load8_u
                                      i32.const 96
                                      i32.and
                                      i32.eqz
                                      br_if 4 (;@13;)
                                      local.get 0
                                      i32.load offset=4
                                      local.tee 15
                                      i32.load
                                      local.set 3
                                    end
                                    local.get 18
                                    i32.const 1
                                    i32.add
                                    local.tee 18
                                    local.get 3
                                    i32.lt_u
                                    br_if 0 (;@16;)
                                  end
                                  local.get 0
                                  i32.const 8
                                  i32.add
                                  local.tee 0
                                  local.get 11
                                  i32.ne
                                  br_if 0 (;@15;)
                                end
                              end
                              local.get 2
                              i32.const 0
                              i32.store offset=324
                              local.get 2
                              i64.const 0
                              i64.store offset=316 align=4
                              local.get 2
                              i32.const 0
                              i32.store offset=312
                              local.get 2
                              i64.const 0
                              i64.store offset=304 align=4
                              local.get 2
                              i32.const 0
                              i32.store offset=300
                              local.get 2
                              i32.const 248
                              i32.add
                              call $fn_2049
                              local.set 13
                              local.get 2
                              i32.const 0
                              i32.store8 offset=232
                              local.get 2
                              i32.const 0
                              i32.store offset=228
                              local.get 2
                              i64.const 281474976710706
                              i64.store offset=220 align=4
                              local.get 2
                              i32.const 1
                              i32.store8 offset=218
                              local.get 2
                              i32.const 257
                              i32.store16 offset=216
                              local.get 2
                              i64.const 0
                              i64.store offset=208
                              local.get 2
                              v128.const i32x4 0x00000000 0xffffffff 0xffffffff 0xffffffff
                              v128.store offset=192
                              local.get 8
                              i32.load
                              i32.const 8
                              i32.add
                              local.tee 3
                              call $fn_218
                              local.tee 11
                              i32.const 2147483640
                              i32.ge_u
                              br_if 5 (;@8;)
                              local.get 11
                              i32.const 11
                              i32.lt_u
                              br_if 2 (;@11;)
                              local.get 11
                              i32.const 7
                              i32.or
                              local.tee 0
                              i32.const 1
                              i32.add
                              call $allocate_or_abort_207
                              local.set 15
                              local.get 2
                              local.get 0
                              i32.const 2147483647
                              i32.sub
                              i32.store offset=188
                              local.get 2
                              local.get 15
                              i32.store offset=180
                              local.get 2
                              local.get 11
                              i32.store offset=184
                              br 3 (;@10;)
                            end
                            local.get 0
                            i32.load offset=4
                            local.set 15
                          end
                          local.get 6
                          i32.const 0
                          i32.store
                          local.get 2
                          local.get 15
                          i32.const 8
                          i32.add
                          i32.store offset=64
                          local.get 6
                          i32.const 4
                          i32.add
                          i32.const 107703
                          local.get 2
                          i32.const -64
                          i32.sub
                          call $fn_373
                          br 6 (;@5;)
                        end
                        local.get 2
                        local.get 11
                        i32.store8 offset=191
                        local.get 2
                        i32.const 180
                        i32.add
                        local.set 15
                        local.get 11
                        i32.eqz
                        br_if 1 (;@9;)
                      end
                      local.get 11
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 15
                      local.get 3
                      local.get 11
                      memory.copy
                    end
                    local.get 11
                    local.get 15
                    i32.add
                    i32.const 0
                    i32.store8
                    local.get 13
                    i32.const 11
                    local.get 2
                    i32.const 180
                    i32.add
                    local.get 2
                    i32.const 192
                    i32.add
                    call $fn_2048
                    local.set 21
                    local.get 2
                    i32.load8_s offset=191
                    i32.const 0
                    i32.lt_s
                    if  ;; label = @9
                      local.get 2
                      i32.load offset=188
                      drop
                      local.get 2
                      i32.load offset=180
                      call $free
                    end
                    local.get 21
                    i32.eqz
                    if  ;; label = @9
                      local.get 6
                      i32.const 0
                      i32.store
                      local.get 2
                      i32.const 168
                      i32.add
                      local.tee 0
                      local.get 13
                      call $fn_2540
                      local.get 2
                      local.get 2
                      i32.load offset=168
                      local.get 0
                      local.get 2
                      i32.load8_s offset=179
                      i32.const 0
                      i32.lt_s
                      select
                      i32.store offset=16
                      local.get 6
                      i32.const 4
                      i32.add
                      i32.const 38115
                      local.get 2
                      i32.const 16
                      i32.add
                      call $fn_373
                      local.get 2
                      i32.load8_s offset=179
                      i32.const 0
                      i32.ge_s
                      br_if 3 (;@6;)
                      local.get 2
                      i32.load offset=176
                      drop
                      local.get 2
                      i32.load offset=168
                      call $free
                      br 3 (;@6;)
                    end
                    local.get 2
                    i32.const 168
                    i32.add
                    local.get 21
                    local.get 2
                    i32.const 316
                    i32.add
                    local.get 2
                    i32.const 304
                    i32.add
                    i32.const 4
                    local.get 2
                    i32.const 300
                    i32.add
                    call $fn_5294
                    local.get 2
                    i32.const 172
                    i32.add
                    local.set 0
                    block  ;; label = @9
                      local.get 2
                      i32.load8_u offset=168
                      i32.eqz
                      if  ;; label = @10
                        local.get 6
                        i32.const 0
                        i32.store
                        local.get 6
                        i32.const 4
                        i32.add
                        local.get 0
                        call $fn_234
                        drop
                        local.get 0
                        call $fn_209
                        drop
                        br 1 (;@9;)
                      end
                      local.get 0
                      call $fn_209
                      drop
                      local.get 21
                      call $fn_3402
                      if  ;; label = @10
                        local.get 6
                        i32.const 0
                        i32.store
                        local.get 6
                        i32.const 4
                        i32.add
                        i32.const 33958
                        i32.const 0
                        call $fn_373
                        br 1 (;@9;)
                      end
                      local.get 2
                      local.get 13
                      i32.const 12
                      local.get 2
                      i32.const 152
                      i32.add
                      local.get 14
                      i32.load
                      i32.const 8
                      i32.add
                      call $fn_862
                      local.tee 0
                      local.get 2
                      i32.const 192
                      i32.add
                      call $fn_2048
                      local.tee 15
                      i32.store offset=164
                      local.get 0
                      i32.load8_s offset=11
                      i32.const 0
                      i32.lt_s
                      if  ;; label = @10
                        local.get 0
                        i32.load offset=8
                        drop
                        local.get 0
                        i32.load
                        call $free
                        local.get 2
                        i32.load offset=164
                        local.set 15
                      end
                      block  ;; label = @10
                        local.get 15
                        i32.eqz
                        if  ;; label = @11
                          local.get 6
                          i32.const 0
                          i32.store
                          local.get 2
                          i32.const 168
                          i32.add
                          local.tee 0
                          local.get 13
                          call $fn_2540
                          local.get 2
                          local.get 2
                          i32.load offset=168
                          local.get 0
                          local.get 2
                          i32.load8_s offset=179
                          i32.const 0
                          i32.lt_s
                          select
                          i32.store offset=32
                          local.get 6
                          i32.const 4
                          i32.add
                          i32.const 38122
                          local.get 2
                          i32.const 32
                          i32.add
                          call $fn_373
                          local.get 2
                          i32.load8_s offset=179
                          i32.const 0
                          i32.ge_s
                          br_if 1 (;@10;)
                          local.get 2
                          i32.load offset=176
                          drop
                          local.get 2
                          i32.load offset=168
                          call $free
                          br 1 (;@10;)
                        end
                        local.get 2
                        i32.const 168
                        i32.add
                        local.get 15
                        local.get 2
                        i32.const 316
                        i32.add
                        local.get 2
                        i32.const 304
                        i32.add
                        i32.const 8
                        local.get 2
                        i32.const 300
                        i32.add
                        call $fn_5294
                        local.get 2
                        i32.const 172
                        i32.add
                        local.set 0
                        local.get 2
                        i32.load8_u offset=168
                        i32.eqz
                        if  ;; label = @11
                          local.get 6
                          i32.const 0
                          i32.store
                          local.get 6
                          i32.const 4
                          i32.add
                          local.get 0
                          call $fn_234
                          drop
                          local.get 0
                          call $fn_209
                          drop
                          br 1 (;@10;)
                        end
                        local.get 0
                        call $fn_209
                        drop
                        local.get 2
                        i32.load offset=164
                        call $fn_3402
                        if  ;; label = @11
                          local.get 6
                          i32.const 0
                          i32.store
                          local.get 6
                          i32.const 4
                          i32.add
                          i32.const 33958
                          i32.const 0
                          call $fn_373
                          br 1 (;@10;)
                        end
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 2
                              i32.load offset=164
                              local.tee 7
                              i32.load offset=28
                              local.tee 0
                              local.get 7
                              i32.load offset=32
                              local.tee 11
                              i32.eq
                              local.get 7
                              i32.load offset=44
                              local.tee 10
                              local.get 7
                              i32.load offset=40
                              local.tee 15
                              i32.eq
                              i32.and
                              br_if 0 (;@13;)
                              loop  ;; label = @14
                                block  ;; label = @15
                                  local.get 0
                                  local.get 15
                                  local.get 10
                                  local.get 15
                                  i32.eq
                                  local.tee 17
                                  select
                                  i32.load
                                  local.tee 3
                                  i32.load offset=8
                                  i32.const 1
                                  i32.ne
                                  br_if 0 (;@15;)
                                  local.get 3
                                  i32.load offset=12
                                  local.tee 3
                                  i32.load8_u offset=54
                                  i32.const 1
                                  i32.ne
                                  br_if 0 (;@15;)
                                  i32.const 0
                                  local.set 15
                                  local.get 3
                                  i32.load offset=36
                                  br_table 2 (;@13;) 4 (;@11;) 3 (;@12;)
                                end
                                local.get 15
                                i32.const 0
                                i32.const 4
                                local.get 17
                                select
                                i32.add
                                local.set 15
                                local.get 0
                                i32.const 4
                                i32.const 0
                                local.get 17
                                select
                                i32.add
                                local.tee 0
                                local.get 11
                                i32.ne
                                br_if 0 (;@14;)
                                local.get 10
                                local.get 15
                                i32.ne
                                br_if 0 (;@14;)
                              end
                            end
                            unreachable
                          end
                          i32.const 1
                          i32.const 2
                          local.get 3
                          i32.load offset=32
                          i32.load offset=4
                          i32.load offset=20
                          local.tee 0
                          local.get 7
                          i32.load offset=8
                          i32.load
                          i32.load offset=28
                          local.get 0
                          i32.load
                          i32.load offset=28
                          call_indirect (type 3)
                          select
                          local.set 15
                        end
                        local.get 5
                        i32.load offset=60
                        local.set 0
                        local.get 15
                        i32.eqz
                        if  ;; label = @11
                          local.get 5
                          i32.const 0
                          i32.store offset=60
                          local.get 0
                          i32.eqz
                          br_if 4 (;@7;)
                          local.get 0
                          i32.const -1
                          i32.atomic.rmw.add
                          i32.const 1
                          i32.ne
                          br_if 4 (;@7;)
                          local.get 0
                          call $free
                          br 4 (;@7;)
                        end
                        local.get 0
                        i32.eqz
                        if  ;; label = @11
                          local.get 6
                          i32.const 0
                          i32.store
                          local.get 6
                          i32.const 4
                          i32.add
                          i32.const 107367
                          call $fn_236
                          drop
                          br 1 (;@10;)
                        end
                        br 3 (;@7;)
                      end
                      local.get 2
                      i32.const 164
                      i32.add
                      call $fn_5293
                    end
                    local.get 21
                    call $fn_1221
                    call $free
                    br 2 (;@6;)
                  end
                  call $fn_225
                  unreachable
                end
                local.get 2
                i32.load offset=164
                local.set 0
                global.get 0
                i32.const 32
                i32.sub
                local.tee 3
                global.set 0
                local.get 0
                i32.const 8
                i32.add
                v128.const i32x4 0x000e4b30 0x00000000 0x00000000 0x00000000
                v128.load32_lane 1
                local.set 25
                local.get 3
                i32.const 0
                i32.store offset=24
                local.get 3
                i32.const 0
                i32.store8 offset=20
                local.get 3
                local.get 25
                v128.store
                local.get 3
                i32.const -1
                i32.store offset=16
                local.get 3
                local.get 0
                call $fn_5421
                local.get 2
                local.get 3
                i32.load offset=24
                i32.const -1
                i32.xor
                i32.store offset=168
                local.get 3
                i32.load offset=16
                local.set 10
                local.get 3
                i32.const 32
                i32.add
                global.set 0
                i32.const 88
                call $allocate_or_abort_207
                local.set 9
                local.get 2
                local.get 5
                i64.load offset=8 align=4
                i64.store offset=144
                local.get 2
                local.get 5
                i64.load align=4
                i64.store offset=136
                local.get 2
                i32.load offset=316
                local.set 0
                local.get 2
                i32.const 0
                i32.store offset=316
                local.get 2
                local.get 0
                i32.store offset=124
                local.get 2
                i64.load offset=320 align=4
                local.set 24
                local.get 2
                i64.const 0
                i64.store offset=320 align=4
                local.get 2
                local.get 24
                i64.store offset=128 align=4
                local.get 2
                i32.load offset=304
                local.set 0
                local.get 2
                i32.const 0
                i32.store offset=304
                local.get 2
                local.get 0
                i32.store offset=112
                local.get 2
                i64.load offset=308 align=4
                local.set 24
                local.get 2
                i64.const 0
                i64.store offset=308 align=4
                local.get 2
                local.get 24
                i64.store offset=116 align=4
                local.get 2
                i32.load offset=168
                local.set 17
                local.get 2
                i32.load offset=164
                local.set 11
                local.get 2
                i32.const 0
                i32.store offset=164
                local.get 5
                i32.load offset=60
                local.set 0
                local.get 5
                i32.const 0
                i32.store offset=60
                local.get 2
                local.get 0
                i32.store offset=108
                local.get 2
                local.get 2
                i64.load offset=144
                i64.store offset=56
                local.get 2
                local.get 2
                i64.load offset=136
                i64.store offset=48
                local.get 6
                block (result i32)  ;; label = @7
                  global.get 0
                  i32.const 32
                  i32.sub
                  local.tee 20
                  global.set 0
                  local.get 20
                  local.get 12
                  i32.store offset=28
                  local.get 9
                  i32.const 1
                  i32.store
                  local.get 2
                  i32.load offset=56
                  local.set 18
                  local.get 2
                  i32.load offset=60
                  local.set 0
                  local.get 9
                  i32.const 0
                  i32.store offset=12
                  local.get 9
                  i64.const 0
                  i64.store offset=4 align=4
                  block  ;; label = @8
                    local.get 0
                    if  ;; label = @9
                      local.get 0
                      i32.const 357913942
                      i32.ge_u
                      br_if 1 (;@8;)
                      local.get 18
                      local.get 0
                      i32.const 12
                      i32.mul
                      local.tee 7
                      i32.add
                      local.set 3
                      local.get 9
                      local.get 7
                      call $allocate_or_abort_207
                      local.tee 0
                      i32.store offset=8
                      local.get 9
                      local.get 0
                      i32.store offset=4
                      local.get 9
                      local.get 0
                      local.get 7
                      i32.add
                      i32.store offset=12
                      loop  ;; label = @10
                        local.get 0
                        local.get 18
                        i64.load align=4
                        i64.store align=4
                        block  ;; label = @11
                          local.get 18
                          i32.load offset=8
                          local.tee 7
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 7
                          i32.const 1853300
                          i32.eq
                          br_if 0 (;@11;)
                          local.get 7
                          i32.const 1
                          i32.atomic.rmw.add offset=4
                          drop
                        end
                        local.get 0
                        local.get 7
                        i32.store offset=8
                        local.get 0
                        i32.const 12
                        i32.add
                        local.set 0
                        local.get 18
                        i32.const 12
                        i32.add
                        local.tee 18
                        local.get 3
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      local.get 9
                      local.get 0
                      i32.store offset=8
                    end
                    local.get 2
                    i32.load offset=48
                    local.set 18
                    local.get 2
                    i32.load offset=52
                    local.set 0
                    local.get 9
                    i32.const 0
                    i32.store offset=24
                    local.get 9
                    i64.const 0
                    i64.store offset=16 align=4
                    local.get 0
                    if  ;; label = @9
                      local.get 18
                      local.get 0
                      i32.const 3
                      i32.shl
                      local.tee 7
                      i32.add
                      local.set 3
                      local.get 9
                      local.get 7
                      call $allocate_or_abort_207
                      local.tee 0
                      i32.store offset=20
                      local.get 9
                      local.get 0
                      i32.store offset=16
                      local.get 9
                      local.get 0
                      local.get 7
                      i32.add
                      i32.store offset=24
                      loop  ;; label = @10
                        local.get 0
                        local.get 18
                        i32.load
                        i32.store
                        block  ;; label = @11
                          local.get 18
                          i32.load offset=4
                          local.tee 7
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 7
                          i32.const 1853300
                          i32.eq
                          br_if 0 (;@11;)
                          local.get 7
                          i32.const 1
                          i32.atomic.rmw.add offset=4
                          drop
                        end
                        local.get 0
                        local.get 7
                        i32.store offset=4
                        local.get 0
                        i32.const 8
                        i32.add
                        local.set 0
                        local.get 18
                        i32.const 8
                        i32.add
                        local.tee 18
                        local.get 3
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      local.get 9
                      local.get 0
                      i32.store offset=20
                    end
                    local.get 9
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    v128.store offset=28 align=4
                    local.get 9
                    local.get 2
                    i32.load offset=124
                    i32.store offset=28
                    local.get 9
                    local.get 2
                    i32.load offset=128
                    i32.store offset=32
                    local.get 9
                    local.get 2
                    i32.load offset=132
                    i32.store offset=36
                    local.get 2
                    i32.const 0
                    i32.store offset=132
                    local.get 2
                    i64.const 0
                    i64.store offset=124 align=4
                    local.get 9
                    i64.const 0
                    i64.store offset=44 align=4
                    local.get 9
                    local.get 2
                    i32.load offset=112
                    i32.store offset=40
                    local.get 9
                    local.get 2
                    i32.load offset=116
                    i32.store offset=44
                    local.get 9
                    local.get 2
                    i32.load offset=120
                    i32.store offset=48
                    local.get 2
                    i32.const 0
                    i32.store offset=120
                    local.get 2
                    i64.const 0
                    i64.store offset=112 align=4
                    local.get 9
                    local.get 15
                    i32.store offset=76
                    local.get 9
                    local.get 17
                    i32.store offset=72
                    local.get 9
                    local.get 10
                    i32.store offset=68
                    local.get 9
                    local.get 12
                    i32.store offset=60
                    local.get 9
                    local.get 11
                    i32.store offset=56
                    local.get 9
                    local.get 21
                    i32.store offset=52
                    local.get 2
                    i32.load offset=108
                    local.set 0
                    local.get 2
                    i32.const 0
                    i32.store offset=108
                    local.get 9
                    i32.const 2
                    i32.store offset=84
                    local.get 9
                    local.get 0
                    i32.store offset=80
                    local.get 9
                    local.get 21
                    i32.load
                    local.tee 3
                    i32.load
                    local.get 3
                    local.get 3
                    i32.load8_s offset=11
                    local.tee 12
                    i32.const 0
                    i32.lt_s
                    local.tee 0
                    select
                    local.get 3
                    i32.load offset=4
                    local.get 12
                    local.get 0
                    select
                    i32.const 0
                    call $fn_250
                    local.tee 3
                    i32.store offset=64
                    local.get 9
                    local.get 9
                    i32.load offset=56
                    i32.load
                    local.tee 11
                    i32.load
                    local.get 11
                    local.get 11
                    i32.load8_s offset=11
                    local.tee 12
                    i32.const 0
                    i32.lt_s
                    local.tee 0
                    select
                    local.get 11
                    i32.load offset=4
                    local.get 12
                    local.get 0
                    select
                    local.get 3
                    call $fn_250
                    local.tee 18
                    i32.store offset=64
                    local.get 9
                    i32.load offset=4
                    local.tee 0
                    local.get 9
                    i32.load offset=8
                    local.tee 3
                    i32.ne
                    if  ;; label = @9
                      loop  ;; label = @10
                        local.get 9
                        local.get 0
                        i32.const 4
                        i32.add
                        i32.const 4
                        local.get 18
                        call $fn_250
                        local.tee 12
                        i32.store offset=64
                        local.get 9
                        local.get 0
                        i32.const 4
                        local.get 12
                        call $fn_250
                        local.tee 18
                        i32.store offset=64
                        local.get 0
                        i32.const 12
                        i32.add
                        local.tee 0
                        local.get 3
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 9
                    local.get 20
                    i32.const 28
                    i32.add
                    i32.const 4
                    local.get 18
                    call $fn_250
                    local.tee 0
                    i32.store offset=64
                    local.get 20
                    local.get 9
                    i32.load offset=80
                    local.tee 12
                    if (result i64)  ;; label = @9
                      local.get 12
                      i64.load32_u offset=8
                      local.get 12
                      i64.load32_u offset=4
                      i64.const 32
                      i64.shl
                      i64.or
                    else
                      i64.const 0
                    end
                    i64.store offset=16
                    local.get 9
                    local.get 20
                    i32.const 16
                    i32.add
                    i32.const 8
                    local.get 0
                    call $fn_250
                    local.tee 0
                    i32.store offset=64
                    local.get 20
                    local.get 9
                    i32.load offset=84
                    i32.store offset=12
                    local.get 9
                    local.get 20
                    i32.const 12
                    i32.add
                    i32.const 4
                    local.get 0
                    call $fn_250
                    i32.store offset=64
                    local.get 20
                    i32.const 32
                    i32.add
                    global.set 0
                    local.get 9
                    br 1 (;@7;)
                  end
                  call $fn_225
                  unreachable
                end
                i32.store
                local.get 6
                i32.const 1853300
                i32.store offset=4
                block  ;; label = @7
                  local.get 2
                  i32.load offset=108
                  local.tee 0
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.const -1
                  i32.atomic.rmw.add
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 0
                  call $free
                end
                local.get 2
                i32.load offset=112
                local.tee 0
                if  ;; label = @7
                  local.get 2
                  i32.load offset=120
                  drop
                  local.get 0
                  call $free
                end
                local.get 2
                i32.load offset=124
                local.tee 0
                if  ;; label = @7
                  local.get 2
                  i32.load offset=132
                  drop
                  local.get 0
                  call $free
                end
                local.get 2
                i32.const 164
                i32.add
                call $fn_5293
              end
              local.get 13
              call $fn_1754
              local.get 2
              i32.load offset=304
              local.tee 0
              if  ;; label = @6
                local.get 2
                i32.load offset=312
                drop
                local.get 0
                call $free
              end
              local.get 2
              i32.load offset=316
              local.tee 0
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.load offset=324
              drop
              local.get 0
              call $free
            end
            local.get 2
            i32.const 336
            i32.add
            global.set 0
            block  ;; label = @5
              local.get 5
              i32.load offset=60
              local.tee 0
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.const -1
              i32.atomic.rmw.add
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 0
              call $free
            end
            local.get 14
            call $fn_209
            drop
            local.get 8
            call $fn_209
            drop
            local.get 22
            call $fn_209
            drop
          end
          local.get 5
          i32.load offset=148
          local.tee 0
          if  ;; label = @4
            local.get 5
            i32.load offset=144
            local.tee 13
            local.get 0
            i32.const 3
            i32.shl
            i32.add
            local.set 0
            loop  ;; label = @5
              local.get 13
              i32.const 4
              i32.add
              call $fn_209
              drop
              local.get 13
              i32.const 8
              i32.add
              local.tee 13
              local.get 0
              i32.lt_u
              br_if 0 (;@5;)
            end
          end
          local.get 5
          i32.load8_u offset=152
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.load offset=144
          call $free_if_nonzero_208
        end
        local.get 23
        call $fn_209
        drop
        local.get 5
        i32.const 160
        i32.add
        global.set 0
        br 1 (;@1;)
      end
      unreachable
    end
    block  ;; label = @1
      local.get 19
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
    local.get 19
    i32.const 48
    i32.add
    global.set 0
    local.get 4
    i32.load offset=32
    local.get 4
    i32.const 0
    i32.store offset=32
    local.get 4
    i32.const 36
    i32.add
    call $fn_209
    drop
    block  ;; label = @1
      local.get 4
      i32.load offset=32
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
      call $via_picture_recorder_finish_1749
      call $free
    end
    local.get 1
    call $fn_209
    drop
    local.get 16
    call $fn_209
    drop
    local.get 4
    i32.load offset=56
    local.tee 0
    if  ;; label = @1
      local.get 0
      local.tee 16
      local.get 4
      i32.load offset=60
      local.tee 3
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          local.get 3
          i32.const 4
          i32.sub
          call $fn_209
          drop
          local.get 0
          local.get 3
          i32.const 8
          i32.sub
          local.tee 3
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 4
        i32.load offset=56
        local.set 16
      end
      local.get 4
      local.get 0
      i32.store offset=60
      local.get 4
      i32.load offset=64
      drop
      local.get 16
      call $free
    end
    local.get 4
    i32.load offset=68
    local.tee 0
    if  ;; label = @1
      local.get 0
      local.tee 16
      local.get 4
      i32.load offset=72
      local.tee 3
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          local.get 3
          i32.const 4
          i32.sub
          call $fn_209
          drop
          local.get 0
          local.get 3
          i32.const 12
          i32.sub
          local.tee 3
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 4
        i32.load offset=68
        local.set 16
      end
      local.get 4
      local.get 0
      i32.store offset=72
      local.get 4
      i32.load offset=76
      drop
      local.get 16
      call $free
    end
    local.get 4
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 2778
  ;; Public source: CircleOp::Circle& skia_private::TArray<CircleOp::Circle, true>::emplace_back<CircleOp::Circle>(CircleOp::Circle&&) | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  (func $fn_2778 (type 2) (param i32 i32)
    (local i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 3
      local.get 0
      i32.load offset=8
      i32.const 1
      i32.shr_u
      i32.lt_s
      if  ;; label = @2
        local.get 0
        i32.load
        local.get 3
        i32.const 96
        i32.mul
        i32.add
        local.get 1
        i32.const 96
        memory.copy
        br 1 (;@1;)
      end
      local.get 3
      i32.const 44739242
      i32.ge_u
      if  ;; label = @2
        call $fn_230
        local.get 0
        i32.load offset=4
        local.set 3
      end
      local.get 2
      i64.const 44739242
      i64.store offset=24
      local.get 2
      i32.const 96
      i32.store offset=16
      local.get 2
      i32.const 8
      i32.add
      local.get 2
      i32.const 16
      i32.add
      local.get 3
      i32.const 1
      i32.add
      f64.const 0x1.8p+0 (;=1.5;)
      call $fn_220
      local.get 2
      i32.load offset=8
      local.get 0
      i32.load offset=4
      i32.const 96
      i32.mul
      i32.add
      local.get 1
      i32.const 96
      memory.copy
      local.get 2
      i64.load offset=8
      local.set 4
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        i32.const 96
        i32.mul
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.wrap_i64
        local.get 0
        i32.load
        local.get 1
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
      i64.store32
      local.get 0
      local.get 4
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      i32.const 96
      i32.div_u
      i32.const 1
      i32.shl
      i32.const 1
      i32.or
      i32.store offset=8
    end
    local.get 0
    local.get 0
    i32.load offset=4
    i32.const 1
    i32.add
    i32.store offset=4
    local.get 2
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 2779
  ;; Public source: (anonymous namespace)::DefaultPathOp::programInfo() | src/gpu/ganesh/ops/DefaultPathRenderer.cpp | match: exact
  ;; Initial table slot: 7463, 7510, 7665, 8512
  (func $fn_2779 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=152)
  ;; Function 2780
  ;; Public source: skgpu::ganesh::SurfaceFillContext::fillRectWithFP(SkIRect const&, SkMatrix const&, std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>) | src/gpu/ganesh/SurfaceFillContext.cpp | match: exact
  (func $fn_2780 (type 6) (param i32 i32 i32 i32)
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    call $fn_675
    call $fn_1267)
  ;; Function 2781
  (func $fn_2781 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 2
    i32.load
    local.set 6
    local.get 2
    i32.const 0
    i32.store
    local.get 5
    local.get 6
    i32.store offset=4
    local.get 5
    local.get 2
    i32.load16_u offset=8
    i32.store16 offset=12
    local.get 5
    local.get 2
    i32.load offset=4
    i32.store offset=8
    local.get 0
    local.get 1
    local.get 5
    i32.const 4
    i32.add
    local.get 4
    call $fn_6153
    local.set 0
    block  ;; label = @1
      local.get 5
      i32.load offset=4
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
      local.get 2
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.const 1842092
    i32.store
    local.get 3
    i32.load
    local.set 2
    local.get 3
    i32.const 0
    i32.store
    local.get 0
    local.get 2
    i32.store offset=36
    local.get 0
    local.get 3
    i32.load offset=4
    i32.store offset=40
    local.get 0
    local.get 3
    i32.load16_u offset=8
    i32.store16 offset=44
    local.get 0
    i32.const 0
    i32.store offset=48
    i32.const 0
    local.set 2
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      i32.load offset=140
      local.tee 4
      local.get 1
      i32.load offset=36
      local.tee 3
      i32.load offset=100
      i32.eq
      if  ;; label = @2
        local.get 3
        i32.load offset=104
        local.set 1
        br 1 (;@1;)
      end
      local.get 3
      local.get 4
      i32.store offset=100
      block  ;; label = @2
        local.get 3
        i32.load offset=92
        local.tee 6
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        i32.const 1
        local.get 4
        i32.const 16
        i32.shr_u
        local.get 4
        i32.xor
        i32.const -2048144789
        i32.mul
        local.tee 1
        i32.const 16
        i32.shr_u
        local.get 1
        i32.xor
        local.tee 1
        local.get 1
        i32.const 1
        i32.le_u
        select
        local.tee 8
        local.get 6
        i32.const 1
        i32.sub
        i32.and
        local.set 1
        local.get 3
        i32.load offset=96
        local.set 9
        loop  ;; label = @3
          local.get 9
          local.get 1
          i32.const 12
          i32.mul
          i32.add
          local.tee 2
          i32.load
          local.tee 10
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 2
            br 2 (;@2;)
          end
          block  ;; label = @4
            local.get 8
            local.get 10
            i32.eq
            if  ;; label = @5
              local.get 4
              local.get 2
              i32.load offset=4
              i32.eq
              br_if 1 (;@4;)
            end
            i32.const 0
            local.set 2
            local.get 1
            local.get 6
            i32.const 0
            local.get 1
            i32.const 0
            i32.le_s
            select
            i32.add
            i32.const 1
            i32.sub
            local.set 1
            local.get 7
            i32.const 1
            i32.add
            local.tee 7
            local.get 6
            i32.ne
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
        end
        local.get 2
        i32.const 4
        i32.add
        local.set 2
      end
      local.get 3
      local.get 2
      i32.const 4
      i32.add
      i32.const 0
      local.get 2
      select
      local.tee 1
      i32.store offset=104
    end
    i32.const 0
    local.set 2
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=24
      call_indirect (type 1)
      local.set 2
    end
    local.get 2
    if  ;; label = @1
      local.get 2
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 0
    i32.load offset=48
    local.set 1
    local.get 0
    local.get 2
    i32.store offset=48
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
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 2782
  ;; Public source: skgpu::ganesh::(anonymous namespace)::AAConvexPathOp::fixedFunctionFlags() const | src/gpu/ganesh/ops/AAConvexPathRenderer.cpp | match: exact
  ;; Initial table slot: 7401, 7696, 8357, 8486
  (func $fn_2782 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 36
    i32.add
    call $fn_2188)
  ;; Function 2783
  ;; Public source: skgpu::ganesh::FillRectOp::MakeNonAARect(GrRecordingContext*, GrPaint&&, SkMatrix const&, SkRect const&, GrUserStencilSettings const*) | src/gpu/ganesh/ops/FillRectOp.cpp | match: exact
  (func $fn_2783 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 f32 f32)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 4
    i32.add
    local.tee 5
    local.get 2
    local.get 1
    call $fn_446
    local.get 4
    local.get 2
    f32.load
    local.tee 6
    f32.store offset=60
    local.get 4
    local.get 6
    f32.store offset=56
    local.get 4
    local.get 2
    f32.load offset=8
    local.tee 6
    f32.store offset=68
    local.get 4
    local.get 6
    f32.store offset=64
    local.get 4
    local.get 2
    f32.load offset=4
    local.tee 7
    f32.store offset=72
    local.get 2
    f32.load offset=12
    local.set 6
    local.get 4
    i64.const 0
    i64.store offset=104 align=4
    local.get 4
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    v128.store offset=88 align=4
    local.get 4
    local.get 6
    f32.store offset=84
    local.get 4
    local.get 7
    f32.store offset=80
    local.get 4
    local.get 6
    f32.store offset=76
    local.get 0
    i32.const 0
    local.get 5
    local.get 3
    call $fn_2187
    local.get 4
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 2784
  ;; Public source: GrSimpleMeshDrawOpHelper::CreateProgramInfo(GrCaps const*, SkArenaAlloc*, GrPipeline const*, GrSurfaceProxyView const&, bool, GrGeometryProcessor*, GrPrimitiveType, GrXferBarrierFlags, GrLoadOp, GrUserStencilSettings const*) | src/gpu/ganesh/ops/GrSimpleMeshDrawOpHelper.cpp | match: likely
  (func $fn_2784 (type 37) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 1
    i32.const 157
    i32.const 8
    call $fn_261
    local.set 10
    local.get 1
    i32.load offset=4
    local.set 11
    local.get 1
    local.get 10
    i32.const 152
    i32.add
    i32.store offset=4
    local.get 1
    i32.const 7393
    local.get 10
    local.get 11
    i32.sub
    call $fn_262
    local.get 10
    local.get 0
    local.get 3
    local.get 4
    local.get 2
    local.get 9
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    call $fn_741)
  ;; Function 2785
  ;; Public source: GrMeshDrawOp::onPrePrepareDraws(GrRecordingContext*, GrSurfaceProxyView const&, GrAppliedClip*, GrDstProxyView const&, GrXferBarrierFlags, GrLoadOp) | src/gpu/ganesh/ops/GrMeshDrawOp.cpp | match: exact
  ;; Initial table slot: 7391
  (func $fn_2785 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 7
    global.set 0
    local.get 7
    i32.const 8
    i32.add
    local.get 1
    i32.const 20
    i32.add
    call $fn_1263
    local.get 7
    i32.load offset=8
    local.set 9
    local.get 2
    i32.load
    local.tee 8
    if (result i32)  ;; label = @1
      local.get 8
      local.get 8
      i32.load
      i32.load offset=20
      call_indirect (type 1)
    else
      i32.const 0
    end
    i32.load8_s offset=4
    local.set 10
    block  ;; label = @1
      local.get 3
      if  ;; label = @2
        local.get 7
        local.get 3
        i64.load offset=16 align=4
        i64.store offset=24
        local.get 7
        local.get 3
        v128.load align=4
        v128.store offset=8 align=8
        local.get 7
        local.get 3
        i32.load8_u offset=24
        i32.store8 offset=32
        local.get 7
        local.get 3
        i32.load offset=28
        local.tee 8
        i32.store offset=36
        block  ;; label = @3
          local.get 8
          i32.const 1
          i32.le_s
          if  ;; label = @4
            local.get 7
            local.get 3
            v128.load offset=32 align=4
            v128.store offset=40 align=4
            br 1 (;@3;)
          end
          local.get 3
          i32.load offset=32
          local.tee 8
          local.get 8
          i32.load
          i32.const 1
          i32.add
          i32.store
          local.get 7
          local.get 8
          i32.store offset=40
        end
        local.get 7
        local.get 3
        i32.load offset=48
        i32.store offset=56
        local.get 3
        i32.load offset=52
        local.set 8
        local.get 3
        i32.const 0
        i32.store offset=52
        local.get 7
        local.get 8
        i32.store offset=60
        br 1 (;@1;)
      end
      local.get 7
      i64.const 0
      i64.store offset=56
      local.get 7
      i32.const 0
      i32.store offset=36
      local.get 7
      i32.const 0
      i32.store8 offset=32
      local.get 7
      v128.const i32x4 0x00000000 0x00000000 0x20000000 0x20000000
      v128.store offset=16 align=8
      local.get 7
      i64.const 2305843009750564864
      i64.store offset=8
    end
    local.get 0
    local.get 1
    i32.load offset=8
    i32.load offset=120
    local.get 9
    local.get 2
    local.get 10
    i32.const 1
    i32.gt_s
    local.get 7
    i32.const 8
    i32.add
    local.get 4
    local.get 5
    local.get 6
    local.get 0
    i32.load
    i32.load offset=60
    call_indirect (type 21)
    local.get 1
    local.get 0
    local.get 0
    i32.load
    i32.load offset=56
    call_indirect (type 1)
    local.get 1
    i32.load
    i32.load offset=36
    call_indirect (type 2)
    local.get 7
    i32.load offset=60
    local.set 0
    local.get 7
    i32.const 0
    i32.store offset=60
    local.get 0
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 7
      i32.load offset=36
      i32.const 2
      i32.lt_s
      br_if 0 (;@1;)
      local.get 7
      i32.load offset=40
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.const 1
      i32.sub
      local.tee 1
      i32.store
      local.get 1
      br_if 0 (;@1;)
      local.get 0
      call $free
    end
    local.get 7
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 2786
  ;; Public source: crop_rect_edge(SkRect const&, int, int, int, int, float*, float*, float*, float*, float*) | src/gpu/ganesh/geometry/GrQuadUtils.cpp | match: exact
  (func $fn_2786 (type 37) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local f32 f32 f32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 5
        local.get 1
        i32.const 2
        i32.shl
        local.tee 13
        i32.add
        local.tee 15
        f32.load
        local.tee 11
        local.get 5
        local.get 2
        i32.const 2
        i32.shl
        local.tee 14
        i32.add
        local.tee 16
        f32.load
        f32.sub
        f32.abs
        f32.const 0x1p-12 (;=0.000244141;)
        f32.le
        if  ;; label = @3
          block  ;; label = @4
            local.get 11
            local.get 0
            f32.load
            local.tee 10
            f32.lt
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            local.get 3
            i32.const 2
            i32.shl
            local.tee 6
            i32.add
            f32.load
            local.tee 12
            local.get 10
            f32.ge
            i32.eqz
            br_if 0 (;@4;)
            local.get 15
            local.get 7
            if (result f32)  ;; label = @5
              local.get 7
              local.get 13
              local.tee 1
              i32.add
              local.tee 5
              local.get 12
              local.get 10
              f32.sub
              local.get 12
              local.get 11
              f32.sub
              f32.div
              local.tee 10
              local.get 5
              f32.load
              f32.mul
              f32.const 0x1p+0 (;=1;)
              local.get 10
              f32.sub
              local.tee 11
              local.get 7
              local.get 6
              local.tee 3
              i32.add
              f32.load
              f32.mul
              f32.add
              f32.store
              local.get 1
              local.get 8
              i32.add
              local.tee 5
              local.get 10
              local.get 5
              f32.load
              f32.mul
              local.get 11
              local.get 3
              local.get 8
              i32.add
              f32.load
              f32.mul
              f32.add
              f32.store
              local.get 1
              local.get 9
              i32.add
              local.tee 1
              local.get 10
              local.get 1
              f32.load
              f32.mul
              local.get 11
              local.get 3
              local.get 9
              i32.add
              f32.load
              f32.mul
              f32.add
              f32.store
              local.get 7
              local.get 14
              local.tee 1
              i32.add
              local.tee 2
              local.get 10
              local.get 2
              f32.load
              f32.mul
              local.get 11
              local.get 7
              local.get 4
              i32.const 2
              i32.shl
              local.tee 2
              i32.add
              f32.load
              f32.mul
              f32.add
              f32.store
              local.get 1
              local.get 8
              i32.add
              local.tee 3
              local.get 10
              local.get 3
              f32.load
              f32.mul
              local.get 11
              local.get 2
              local.get 8
              i32.add
              f32.load
              f32.mul
              f32.add
              f32.store
              local.get 1
              local.get 9
              i32.add
              local.tee 1
              local.get 10
              local.get 1
              f32.load
              f32.mul
              local.get 11
              local.get 2
              local.get 9
              i32.add
              f32.load
              f32.mul
              f32.add
              f32.store
              local.get 0
              f32.load
            else
              local.get 10
            end
            f32.store
            local.get 16
            local.get 0
            f32.load
            f32.store
            br 2 (;@2;)
          end
          i32.const 0
          local.set 13
          local.get 11
          local.get 0
          f32.load offset=8
          local.tee 10
          f32.gt
          i32.eqz
          br_if 2 (;@1;)
          local.get 5
          local.get 3
          i32.const 2
          i32.shl
          local.tee 3
          i32.add
          f32.load
          local.tee 12
          local.get 10
          f32.le
          i32.eqz
          br_if 2 (;@1;)
          local.get 15
          local.get 7
          if (result f32)  ;; label = @4
            local.get 7
            local.get 1
            i32.const 2
            i32.shl
            local.tee 1
            i32.add
            local.tee 5
            local.get 10
            local.get 12
            f32.sub
            local.get 11
            local.get 12
            f32.sub
            f32.div
            local.tee 10
            local.get 5
            f32.load
            f32.mul
            f32.const 0x1p+0 (;=1;)
            local.get 10
            f32.sub
            local.tee 11
            local.get 3
            local.get 7
            i32.add
            f32.load
            f32.mul
            f32.add
            f32.store
            local.get 1
            local.get 8
            i32.add
            local.tee 5
            local.get 10
            local.get 5
            f32.load
            f32.mul
            local.get 11
            local.get 3
            local.get 8
            i32.add
            f32.load
            f32.mul
            f32.add
            f32.store
            local.get 1
            local.get 9
            i32.add
            local.tee 1
            local.get 10
            local.get 1
            f32.load
            f32.mul
            local.get 11
            local.get 3
            local.get 9
            i32.add
            f32.load
            f32.mul
            f32.add
            f32.store
            local.get 7
            local.get 2
            i32.const 2
            i32.shl
            local.tee 1
            i32.add
            local.tee 2
            local.get 10
            local.get 2
            f32.load
            f32.mul
            local.get 11
            local.get 7
            local.get 4
            i32.const 2
            i32.shl
            local.tee 2
            i32.add
            f32.load
            f32.mul
            f32.add
            f32.store
            local.get 1
            local.get 8
            i32.add
            local.tee 3
            local.get 10
            local.get 3
            f32.load
            f32.mul
            local.get 11
            local.get 2
            local.get 8
            i32.add
            f32.load
            f32.mul
            f32.add
            f32.store
            local.get 1
            local.get 9
            i32.add
            local.tee 1
            local.get 10
            local.get 1
            f32.load
            f32.mul
            local.get 11
            local.get 2
            local.get 9
            i32.add
            f32.load
            f32.mul
            f32.add
            f32.store
            local.get 0
            f32.load offset=8
          else
            local.get 10
          end
          f32.store
          local.get 16
          local.get 0
          f32.load offset=8
          f32.store
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 6
          local.get 13
          i32.add
          local.tee 5
          f32.load
          local.tee 11
          local.get 0
          f32.load offset=4
          local.tee 10
          f32.lt
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          local.get 3
          i32.const 2
          i32.shl
          local.tee 14
          i32.add
          f32.load
          local.tee 12
          local.get 10
          f32.ge
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          local.get 7
          if (result f32)  ;; label = @4
            local.get 7
            local.get 1
            i32.const 2
            i32.shl
            local.tee 1
            i32.add
            local.tee 13
            local.get 12
            local.get 10
            f32.sub
            local.get 12
            local.get 11
            f32.sub
            f32.div
            local.tee 10
            local.get 13
            f32.load
            f32.mul
            f32.const 0x1p+0 (;=1;)
            local.get 10
            f32.sub
            local.tee 11
            local.get 7
            local.get 14
            local.tee 3
            i32.add
            f32.load
            f32.mul
            f32.add
            f32.store
            local.get 1
            local.get 8
            i32.add
            local.tee 13
            local.get 10
            local.get 13
            f32.load
            f32.mul
            local.get 11
            local.get 3
            local.get 8
            i32.add
            f32.load
            f32.mul
            f32.add
            f32.store
            local.get 1
            local.get 9
            i32.add
            local.tee 1
            local.get 10
            local.get 1
            f32.load
            f32.mul
            local.get 11
            local.get 3
            local.get 9
            i32.add
            f32.load
            f32.mul
            f32.add
            f32.store
            local.get 7
            local.get 2
            i32.const 2
            i32.shl
            local.tee 1
            i32.add
            local.tee 3
            local.get 10
            local.get 3
            f32.load
            f32.mul
            local.get 11
            local.get 7
            local.get 4
            i32.const 2
            i32.shl
            local.tee 3
            i32.add
            f32.load
            f32.mul
            f32.add
            f32.store
            local.get 1
            local.get 8
            i32.add
            local.tee 4
            local.get 10
            local.get 4
            f32.load
            f32.mul
            local.get 11
            local.get 3
            local.get 8
            i32.add
            f32.load
            f32.mul
            f32.add
            f32.store
            local.get 1
            local.get 9
            i32.add
            local.tee 1
            local.get 10
            local.get 1
            f32.load
            f32.mul
            local.get 11
            local.get 3
            local.get 9
            i32.add
            f32.load
            f32.mul
            f32.add
            f32.store
            local.get 0
            f32.load offset=4
          else
            local.get 10
          end
          f32.store
          local.get 6
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          local.get 0
          f32.load offset=4
          f32.store
          br 1 (;@2;)
        end
        i32.const 0
        local.set 13
        local.get 11
        local.get 0
        f32.load offset=12
        local.tee 10
        f32.gt
        i32.eqz
        br_if 1 (;@1;)
        local.get 6
        local.get 3
        i32.const 2
        i32.shl
        local.tee 3
        i32.add
        f32.load
        local.tee 12
        local.get 10
        f32.le
        i32.eqz
        br_if 1 (;@1;)
        local.get 5
        local.get 7
        if (result f32)  ;; label = @3
          local.get 7
          local.get 1
          i32.const 2
          i32.shl
          local.tee 1
          i32.add
          local.tee 13
          local.get 10
          local.get 12
          f32.sub
          local.get 11
          local.get 12
          f32.sub
          f32.div
          local.tee 10
          local.get 13
          f32.load
          f32.mul
          f32.const 0x1p+0 (;=1;)
          local.get 10
          f32.sub
          local.tee 11
          local.get 3
          local.get 7
          i32.add
          f32.load
          f32.mul
          f32.add
          f32.store
          local.get 1
          local.get 8
          i32.add
          local.tee 13
          local.get 10
          local.get 13
          f32.load
          f32.mul
          local.get 11
          local.get 3
          local.get 8
          i32.add
          f32.load
          f32.mul
          f32.add
          f32.store
          local.get 1
          local.get 9
          i32.add
          local.tee 1
          local.get 10
          local.get 1
          f32.load
          f32.mul
          local.get 11
          local.get 3
          local.get 9
          i32.add
          f32.load
          f32.mul
          f32.add
          f32.store
          local.get 7
          local.get 2
          i32.const 2
          i32.shl
          local.tee 1
          i32.add
          local.tee 3
          local.get 10
          local.get 3
          f32.load
          f32.mul
          local.get 11
          local.get 7
          local.get 4
          i32.const 2
          i32.shl
          local.tee 3
          i32.add
          f32.load
          f32.mul
          f32.add
          f32.store
          local.get 1
          local.get 8
          i32.add
          local.tee 4
          local.get 10
          local.get 4
          f32.load
          f32.mul
          local.get 11
          local.get 3
          local.get 8
          i32.add
          f32.load
          f32.mul
          f32.add
          f32.store
          local.get 1
          local.get 9
          i32.add
          local.tee 1
          local.get 10
          local.get 1
          f32.load
          f32.mul
          local.get 11
          local.get 3
          local.get 9
          i32.add
          f32.load
          f32.mul
          f32.add
          f32.store
          local.get 0
          f32.load offset=12
        else
          local.get 10
        end
        f32.store
        local.get 6
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        local.get 0
        f32.load offset=12
        f32.store
      end
      i32.const 1
      local.set 13
    end
    local.get 13)
  ;; Function 2787
  ;; Public source: GrQuadUtils::CropToRect(SkRect const&, GrAA, DrawQuad*, bool) | src/gpu/ganesh/geometry/GrQuadUtils.cpp | match: exact
  (func $fn_2787 (type 8) (param i32 i32 i32 i32) (result i32)
    (local f32 f32 f32 f32 f32 f32 f32 f32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 12
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.load offset=48
        local.tee 14
        i32.eqz
        if  ;; label = @3
          local.get 2
          f32.load
          local.tee 9
          local.tee 4
          f32.const 0x1p-12 (;=0.000244141;)
          f32.add
          local.set 5
          local.get 2
          f32.load offset=8
          local.tee 10
          local.set 6
          block  ;; label = @4
            local.get 3
            if  ;; label = @5
              block  ;; label = @6
                local.get 5
                local.get 6
                f32.lt
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                f32.load offset=20
                local.get 2
                f32.load offset=16
                f32.const 0x1p-12 (;=0.000244141;)
                f32.add
                f32.gt
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                i32.load offset=100
                br_if 0 (;@6;)
                local.get 2
                f32.load offset=60
                local.get 2
                f32.load offset=52
                f32.const 0x1p-12 (;=0.000244141;)
                f32.add
                f32.gt
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                f32.load offset=72
                local.get 2
                f32.load offset=68
                f32.const 0x1p-12 (;=0.000244141;)
                f32.add
                f32.gt
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                i32.const 68
                i32.add
                local.set 3
                i32.const 0
                local.set 14
                f32.const 0x0p+0 (;=0;)
                local.set 4
                f32.const 0x0p+0 (;=0;)
                local.set 5
                local.get 2
                i32.const 52
                i32.add
                local.tee 13
                if  ;; label = @7
                  local.get 13
                  f32.load offset=8
                  local.get 13
                  f32.load
                  f32.sub
                  local.get 10
                  local.get 9
                  f32.sub
                  f32.div
                  local.set 4
                end
                local.get 3
                if  ;; label = @7
                  local.get 3
                  f32.load offset=4
                  local.get 3
                  f32.load
                  f32.sub
                  local.get 2
                  f32.load offset=20
                  local.get 2
                  f32.load offset=16
                  f32.sub
                  f32.div
                  local.set 5
                end
                local.get 0
                f32.load
                local.tee 6
                local.get 2
                f32.load
                local.tee 7
                f32.gt
                if  ;; label = @7
                  local.get 2
                  local.get 13
                  if (result f32)  ;; label = @8
                    local.get 13
                    local.get 4
                    local.get 6
                    local.get 7
                    f32.sub
                    f32.mul
                    local.get 13
                    f32.load
                    f32.add
                    local.tee 6
                    f32.store offset=4
                    local.get 13
                    local.get 6
                    f32.store
                    local.get 0
                    f32.load
                  else
                    local.get 6
                  end
                  f32.store
                  local.get 2
                  local.get 0
                  f32.load
                  f32.store offset=4
                  i32.const 1
                  local.set 14
                end
                local.get 0
                f32.load offset=4
                local.tee 6
                local.get 2
                f32.load offset=16
                local.tee 7
                f32.gt
                if  ;; label = @7
                  local.get 2
                  local.get 3
                  if (result f32)  ;; label = @8
                    local.get 3
                    local.get 5
                    local.get 6
                    local.get 7
                    f32.sub
                    f32.mul
                    local.get 3
                    f32.load
                    f32.add
                    local.tee 6
                    f32.store offset=8
                    local.get 3
                    local.get 6
                    f32.store
                    local.get 0
                    f32.load offset=4
                  else
                    local.get 6
                  end
                  f32.store offset=16
                  local.get 2
                  local.get 0
                  f32.load offset=4
                  f32.store offset=24
                  local.get 14
                  i32.const 2
                  i32.or
                  local.set 14
                end
                local.get 0
                f32.load offset=8
                local.tee 6
                local.get 2
                f32.load offset=8
                local.tee 7
                f32.lt
                if  ;; label = @7
                  local.get 2
                  local.get 13
                  if (result f32)  ;; label = @8
                    local.get 13
                    local.get 13
                    f32.load offset=8
                    local.get 4
                    local.get 7
                    local.get 6
                    f32.sub
                    f32.mul
                    f32.sub
                    local.tee 4
                    f32.store offset=12
                    local.get 13
                    local.get 4
                    f32.store offset=8
                    local.get 0
                    f32.load offset=8
                  else
                    local.get 6
                  end
                  f32.store offset=8
                  local.get 2
                  local.get 0
                  f32.load offset=8
                  f32.store offset=12
                  local.get 14
                  i32.const 4
                  i32.or
                  local.set 14
                end
                local.get 0
                f32.load offset=12
                local.tee 4
                local.get 2
                f32.load offset=20
                local.tee 6
                f32.lt
                if (result i32)  ;; label = @7
                  local.get 2
                  local.get 3
                  if (result f32)  ;; label = @8
                    local.get 3
                    local.get 3
                    f32.load offset=4
                    local.get 5
                    local.get 6
                    local.get 4
                    f32.sub
                    f32.mul
                    f32.sub
                    local.tee 4
                    f32.store offset=12
                    local.get 3
                    local.get 4
                    f32.store offset=4
                    local.get 0
                    f32.load offset=12
                  else
                    local.get 4
                  end
                  f32.store offset=20
                  local.get 2
                  local.get 0
                  f32.load offset=12
                  f32.store offset=28
                  local.get 14
                  i32.const 8
                  i32.or
                else
                  local.get 14
                end
                local.set 13
                br 2 (;@4;)
              end
              local.get 0
              i32.const 0
              i32.const 1
              i32.const 2
              i32.const 3
              local.get 2
              local.get 2
              i32.const 16
              i32.add
              local.tee 3
              local.get 2
              i32.const 52
              i32.add
              local.tee 13
              local.get 2
              i32.const 68
              i32.add
              local.tee 14
              local.get 2
              i32.const 84
              i32.add
              local.tee 16
              call $fn_2786
              local.tee 15
              i32.const 2
              i32.or
              local.get 15
              local.get 0
              i32.const 0
              i32.const 2
              i32.const 1
              i32.const 3
              local.get 2
              local.get 3
              local.get 13
              local.get 14
              local.get 16
              call $fn_2786
              select
              local.tee 15
              i32.const 4
              i32.or
              local.get 15
              local.get 0
              i32.const 2
              i32.const 3
              i32.const 0
              i32.const 1
              local.get 2
              local.get 3
              local.get 13
              local.get 14
              local.get 16
              call $fn_2786
              select
              local.tee 15
              i32.const 8
              i32.or
              local.get 15
              local.get 0
              i32.const 1
              i32.const 3
              i32.const 0
              i32.const 2
              local.get 2
              local.get 3
              local.get 13
              local.get 14
              local.get 16
              call $fn_2786
              select
              local.set 13
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 5
              local.get 6
              f32.lt
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              f32.load offset=20
              local.tee 5
              local.get 2
              f32.load offset=16
              local.tee 7
              f32.const 0x1p-12 (;=0.000244141;)
              f32.add
              f32.gt
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              local.get 0
              f32.load
              local.tee 8
              f32.lt
              if  ;; label = @6
                local.get 2
                local.get 8
                f32.store
                local.get 2
                local.get 0
                f32.load
                f32.store offset=4
                i32.const 1
                local.set 13
              end
              local.get 7
              local.get 0
              f32.load offset=4
              local.tee 4
              f32.lt
              if  ;; label = @6
                local.get 2
                local.get 4
                f32.store offset=16
                local.get 2
                local.get 0
                f32.load offset=4
                f32.store offset=24
                local.get 13
                i32.const 2
                i32.or
                local.set 13
              end
              local.get 6
              local.get 0
              f32.load offset=8
              local.tee 4
              f32.gt
              if  ;; label = @6
                local.get 2
                local.get 4
                f32.store offset=8
                local.get 2
                local.get 0
                f32.load offset=8
                f32.store offset=12
                local.get 13
                i32.const 4
                i32.or
                local.set 13
              end
              local.get 0
              f32.load offset=12
              local.tee 4
              local.get 5
              f32.lt
              i32.eqz
              br_if 1 (;@4;)
              local.get 2
              local.get 4
              f32.store offset=20
              local.get 2
              local.get 0
              f32.load offset=12
              f32.store offset=28
              local.get 13
              i32.const 8
              i32.or
              local.set 13
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 4
              local.get 2
              f32.load offset=4
              local.tee 7
              f32.sub
              f32.abs
              f32.const 0x1p-12 (;=0.000244141;)
              f32.le
              if  ;; label = @6
                block  ;; label = @7
                  local.get 4
                  local.get 0
                  f32.load
                  local.tee 5
                  f32.lt
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 5
                  local.get 6
                  f32.le
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  local.get 5
                  f32.store
                  local.get 2
                  local.get 0
                  f32.load
                  local.tee 7
                  f32.store offset=4
                  i32.const 1
                  local.set 13
                  local.get 5
                  local.set 4
                  br 2 (;@5;)
                end
                local.get 4
                local.get 0
                f32.load offset=8
                local.tee 5
                f32.gt
                i32.eqz
                br_if 1 (;@5;)
                local.get 5
                local.get 6
                f32.ge
                i32.eqz
                br_if 1 (;@5;)
                local.get 2
                local.get 5
                f32.store
                local.get 2
                local.get 0
                f32.load offset=8
                local.tee 7
                f32.store offset=4
                i32.const 1
                local.set 13
                local.get 5
                local.set 4
                br 1 (;@5;)
              end
              block  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  f32.load offset=16
                  local.tee 8
                  local.get 0
                  f32.load offset=4
                  local.tee 5
                  f32.lt
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  f32.load offset=24
                  local.get 5
                  f32.ge
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  local.get 5
                  f32.store offset=16
                  local.get 2
                  local.get 0
                  f32.load offset=4
                  f32.store offset=20
                  br 1 (;@6;)
                end
                local.get 8
                local.get 0
                f32.load offset=12
                local.tee 5
                f32.gt
                i32.eqz
                br_if 1 (;@5;)
                local.get 2
                f32.load offset=24
                local.get 5
                f32.le
                i32.eqz
                br_if 1 (;@5;)
                local.get 2
                local.get 5
                f32.store offset=16
                local.get 2
                local.get 0
                f32.load offset=12
                f32.store offset=20
              end
              i32.const 1
              local.set 13
            end
            block  ;; label = @5
              block  ;; label = @6
                local.get 4
                local.get 6
                f32.sub
                f32.abs
                f32.const 0x1p-12 (;=0.000244141;)
                f32.le
                if  ;; label = @7
                  block  ;; label = @8
                    local.get 4
                    local.get 0
                    f32.load
                    local.tee 5
                    f32.lt
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 5
                    local.get 7
                    f32.le
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 2
                    local.get 5
                    f32.store
                    local.get 2
                    local.get 0
                    f32.load
                    local.tee 6
                    f32.store offset=8
                    br 2 (;@6;)
                  end
                  local.get 4
                  local.get 0
                  f32.load offset=8
                  local.tee 5
                  f32.gt
                  i32.eqz
                  if  ;; label = @8
                    local.get 4
                    local.set 5
                    br 3 (;@5;)
                  end
                  local.get 5
                  local.get 7
                  f32.ge
                  i32.eqz
                  if  ;; label = @8
                    local.get 4
                    local.set 5
                    br 3 (;@5;)
                  end
                  local.get 2
                  local.get 5
                  f32.store
                  local.get 2
                  local.get 0
                  f32.load offset=8
                  local.tee 6
                  f32.store offset=8
                  br 1 (;@6;)
                end
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    f32.load offset=16
                    local.tee 8
                    local.get 0
                    f32.load offset=4
                    local.tee 5
                    f32.lt
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 2
                    f32.load offset=20
                    local.get 5
                    f32.ge
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 2
                    local.get 5
                    f32.store offset=16
                    local.get 2
                    local.get 0
                    f32.load offset=4
                    f32.store offset=24
                    br 1 (;@7;)
                  end
                  local.get 8
                  local.get 0
                  f32.load offset=12
                  local.tee 5
                  f32.gt
                  i32.eqz
                  if  ;; label = @8
                    local.get 4
                    local.set 5
                    br 3 (;@5;)
                  end
                  local.get 2
                  f32.load offset=20
                  local.get 5
                  f32.le
                  i32.eqz
                  if  ;; label = @8
                    local.get 4
                    local.set 5
                    br 3 (;@5;)
                  end
                  local.get 2
                  local.get 5
                  f32.store offset=16
                  local.get 2
                  local.get 0
                  f32.load offset=12
                  f32.store offset=24
                end
                local.get 4
                local.set 5
              end
              local.get 13
              i32.const 2
              i32.or
              local.set 13
            end
            block  ;; label = @5
              block  ;; label = @6
                local.get 6
                local.get 2
                f32.load offset=12
                local.tee 4
                f32.sub
                f32.abs
                f32.const 0x1p-12 (;=0.000244141;)
                f32.le
                if  ;; label = @7
                  block  ;; label = @8
                    local.get 6
                    local.get 0
                    f32.load
                    local.tee 8
                    f32.lt
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 5
                    local.get 8
                    f32.ge
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 2
                    local.get 8
                    f32.store offset=8
                    local.get 2
                    local.get 0
                    f32.load
                    local.tee 4
                    f32.store offset=12
                    br 2 (;@6;)
                  end
                  local.get 6
                  local.get 0
                  f32.load offset=8
                  local.tee 8
                  f32.gt
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 5
                  local.get 8
                  f32.le
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 2
                  local.get 8
                  f32.store offset=8
                  local.get 2
                  local.get 0
                  f32.load offset=8
                  local.tee 4
                  f32.store offset=12
                  br 1 (;@6;)
                end
                block  ;; label = @7
                  local.get 2
                  f32.load offset=24
                  local.tee 8
                  local.get 0
                  f32.load offset=4
                  local.tee 6
                  f32.lt
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  f32.load offset=16
                  local.get 6
                  f32.ge
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  local.get 6
                  f32.store offset=24
                  local.get 2
                  local.get 0
                  f32.load offset=4
                  f32.store offset=28
                  br 1 (;@6;)
                end
                local.get 8
                local.get 0
                f32.load offset=12
                local.tee 6
                f32.gt
                i32.eqz
                br_if 1 (;@5;)
                local.get 2
                f32.load offset=16
                local.get 6
                f32.le
                i32.eqz
                br_if 1 (;@5;)
                local.get 2
                local.get 6
                f32.store offset=24
                local.get 2
                local.get 0
                f32.load offset=12
                f32.store offset=28
              end
              local.get 13
              i32.const 4
              i32.or
              local.set 13
            end
            block  ;; label = @5
              local.get 7
              local.get 4
              f32.sub
              f32.abs
              f32.const 0x1p-12 (;=0.000244141;)
              f32.le
              if  ;; label = @6
                block  ;; label = @7
                  local.get 7
                  local.get 0
                  f32.load
                  local.tee 4
                  f32.lt
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 4
                  local.get 5
                  f32.le
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  local.get 4
                  f32.store offset=4
                  local.get 2
                  local.get 0
                  f32.load
                  f32.store offset=12
                  br 2 (;@5;)
                end
                local.get 7
                local.get 0
                f32.load offset=8
                local.tee 4
                f32.gt
                i32.eqz
                br_if 2 (;@4;)
                local.get 4
                local.get 5
                f32.ge
                i32.eqz
                br_if 2 (;@4;)
                local.get 2
                local.get 4
                f32.store offset=4
                local.get 2
                local.get 0
                f32.load offset=8
                f32.store offset=12
                br 1 (;@5;)
              end
              block  ;; label = @6
                local.get 2
                f32.load offset=20
                local.tee 5
                local.get 0
                f32.load offset=4
                local.tee 4
                f32.lt
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                f32.load offset=16
                local.get 4
                f32.ge
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                local.get 4
                f32.store offset=20
                local.get 2
                local.get 0
                f32.load offset=4
                f32.store offset=28
                br 1 (;@5;)
              end
              local.get 5
              local.get 0
              f32.load offset=12
              local.tee 4
              f32.gt
              i32.eqz
              br_if 1 (;@4;)
              local.get 2
              f32.load offset=16
              local.get 4
              f32.le
              i32.eqz
              br_if 1 (;@4;)
              local.get 2
              local.get 4
              f32.store offset=20
              local.get 2
              local.get 0
              f32.load offset=12
              f32.store offset=28
            end
            local.get 13
            i32.const 8
            i32.or
            local.set 13
          end
          local.get 1
          if  ;; label = @4
            local.get 2
            local.get 2
            i32.load offset=104
            local.get 13
            i32.or
            i32.store offset=104
            br 2 (;@2;)
          end
          local.get 2
          local.get 2
          i32.load offset=104
          local.get 13
          i32.const -1
          i32.xor
          i32.and
          i32.store offset=104
          br 1 (;@2;)
        end
        local.get 3
        br_if 1 (;@1;)
        local.get 14
        i32.const 3
        i32.eq
        br_if 1 (;@1;)
        local.get 2
        f32.load offset=28
        local.set 8
        local.get 2
        f32.load offset=12
        local.set 11
        local.get 2
        f32.load offset=24
        local.set 4
        local.get 2
        f32.load offset=20
        local.set 5
        local.get 2
        f32.load offset=16
        local.set 9
        local.get 2
        f32.load offset=8
        local.set 6
        local.get 2
        f32.load offset=4
        local.set 7
        local.get 2
        f32.load
        local.get 0
        i32.load
        local.set 3
        local.get 12
        local.get 0
        i32.load offset=8
        local.tee 13
        i32.store offset=124
        local.get 12
        local.get 13
        i32.store offset=120
        local.get 12
        local.get 3
        i32.store offset=116
        local.get 12
        local.get 3
        i32.store offset=112
        local.get 0
        i32.load offset=4
        local.set 3
        local.get 12
        local.get 0
        i32.load offset=12
        local.tee 0
        i32.store offset=108
        local.get 12
        local.get 3
        i32.store offset=104
        local.get 12
        local.get 0
        i32.store offset=100
        local.get 12
        local.get 3
        i32.store offset=96
        local.get 12
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=80
        local.get 12
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=64
        local.get 12
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=48
        local.get 12
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=32
        local.get 12
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=16
        local.get 12
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store
        i32.const 0
        local.set 13
        local.get 9
        local.get 7
        local.get 5
        local.get 6
        local.get 4
        local.get 12
        i32.const 112
        i32.add
        local.tee 0
        local.get 12
        i32.const 96
        i32.add
        local.tee 3
        local.get 12
        i32.const 80
        i32.add
        local.get 12
        i32.const -64
        i32.sub
        local.get 12
        i32.const 48
        i32.add
        call $fn_6397
        i32.eqz
        br_if 1 (;@1;)
        local.get 7
        local.get 5
        local.get 11
        local.get 8
        local.get 6
        local.get 4
        local.get 0
        local.get 3
        local.get 12
        i32.const 32
        i32.add
        local.get 12
        i32.const 16
        i32.add
        local.get 12
        call $fn_6397
        i32.eqz
        br_if 1 (;@1;)
        local.get 12
        f32.load offset=80
        local.tee 4
        f32.const 0x1p+0 (;=1;)
        f32.le
        local.get 4
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.and
        local.get 12
        f32.load offset=64
        local.tee 4
        f32.const 0x1p+0 (;=1;)
        f32.le
        local.get 4
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.and
        i32.and
        local.get 12
        f32.load offset=48
        local.tee 4
        f32.const 0x1p+0 (;=1;)
        f32.le
        local.get 4
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.and
        i32.and
        local.get 12
        f32.load offset=32
        local.tee 4
        f32.const 0x1p+0 (;=1;)
        f32.le
        local.get 4
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.and
        local.get 12
        f32.load offset=16
        local.tee 4
        f32.const 0x1p+0 (;=1;)
        f32.le
        local.get 4
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.and
        i32.and
        local.get 12
        f32.load
        local.tee 4
        f32.const 0x1p+0 (;=1;)
        f32.le
        local.get 4
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.and
        i32.and
        i32.or
        i32.eqz
        br_if 1 (;@1;)
        local.get 12
        f32.load offset=84
        local.tee 4
        f32.const 0x1p+0 (;=1;)
        f32.le
        local.get 4
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.and
        local.get 12
        f32.load offset=68
        local.tee 4
        f32.const 0x1p+0 (;=1;)
        f32.le
        local.get 4
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.and
        i32.and
        local.get 12
        f32.load offset=52
        local.tee 4
        f32.const 0x1p+0 (;=1;)
        f32.le
        local.get 4
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.and
        i32.and
        local.get 12
        f32.load offset=36
        local.tee 4
        f32.const 0x1p+0 (;=1;)
        f32.le
        local.get 4
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.and
        local.get 12
        f32.load offset=20
        local.tee 4
        f32.const 0x1p+0 (;=1;)
        f32.le
        local.get 4
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.and
        i32.and
        local.get 12
        f32.load offset=4
        local.tee 4
        f32.const 0x1p+0 (;=1;)
        f32.le
        local.get 4
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.and
        i32.and
        i32.or
        i32.eqz
        br_if 1 (;@1;)
        local.get 12
        f32.load offset=40
        local.tee 4
        f32.const 0x1p+0 (;=1;)
        f32.le
        local.get 4
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.and
        local.get 12
        f32.load offset=24
        local.tee 4
        f32.const 0x1p+0 (;=1;)
        f32.le
        local.get 4
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.and
        i32.and
        local.get 12
        f32.load offset=8
        local.tee 4
        f32.const 0x1p+0 (;=1;)
        f32.le
        local.get 4
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.and
        i32.and
        local.get 12
        f32.load offset=88
        local.tee 4
        f32.const 0x1p+0 (;=1;)
        f32.le
        local.get 4
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.and
        local.get 12
        f32.load offset=72
        local.tee 4
        f32.const 0x1p+0 (;=1;)
        f32.le
        local.get 4
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.and
        i32.and
        local.get 12
        f32.load offset=56
        local.tee 4
        f32.const 0x1p+0 (;=1;)
        f32.le
        local.get 4
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.and
        i32.and
        i32.or
        i32.eqz
        br_if 1 (;@1;)
        local.get 12
        f32.load offset=44
        local.tee 4
        f32.const 0x1p+0 (;=1;)
        f32.le
        local.get 4
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.and
        local.get 12
        f32.load offset=28
        local.tee 4
        f32.const 0x1p+0 (;=1;)
        f32.le
        local.get 4
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.and
        i32.and
        local.get 12
        f32.load offset=12
        local.tee 4
        f32.const 0x1p+0 (;=1;)
        f32.le
        local.get 4
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.and
        i32.and
        local.get 12
        f32.load offset=92
        local.tee 4
        f32.const 0x1p+0 (;=1;)
        f32.le
        local.get 4
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.and
        local.get 12
        f32.load offset=76
        local.tee 4
        f32.const 0x1p+0 (;=1;)
        f32.le
        local.get 4
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.and
        i32.and
        local.get 12
        f32.load offset=60
        local.tee 4
        f32.const 0x1p+0 (;=1;)
        f32.le
        local.get 4
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.and
        i32.and
        i32.or
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        local.get 12
        v128.load offset=112
        v128.store align=1
        local.get 2
        local.get 12
        v128.load offset=96
        v128.store offset=16 align=1
        local.get 2
        i32.const 15
        i32.const 0
        local.get 1
        select
        i32.store offset=104
        local.get 2
        i32.const 0
        i32.store offset=48
      end
      i32.const 1
      local.set 13
    end
    local.get 12
    i32.const 128
    i32.add
    global.set 0
    local.get 13)
  ;; Function 2788
  ;; Public source: GrQuadUtils::ResolveAAType(GrAAType, GrQuadAAFlags, GrQuad const&, GrAAType*, GrQuadAAFlags*) | src/gpu/ganesh/geometry/GrQuadUtils.cpp | match: exact
  (func $fn_2788 (type 9) (param i32 i32 i32 i32 i32)
    (local f32 f32 f32)
    local.get 3
    local.get 0
    i32.store
    local.get 4
    local.get 1
    i32.store
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            br_table 1 (;@3;) 0 (;@4;) 2 (;@2;) 3 (;@1;)
          end
          local.get 1
          i32.eqz
          if  ;; label = @4
            local.get 3
            i32.const 0
            i32.store
            return
          end
          local.get 2
          i32.load offset=48
          br_if 2 (;@1;)
          i32.const 1
          local.set 0
          local.get 2
          f32.load offset=28
          local.set 6
          local.get 2
          f32.load offset=16
          local.set 7
          block  ;; label = @4
            local.get 1
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 2
              f32.load
              local.tee 5
              local.get 5
              f32.floor
              f32.ne
              br_if 1 (;@4;)
            end
            local.get 1
            i32.const 4
            i32.and
            if  ;; label = @5
              local.get 2
              f32.load offset=12
              local.tee 5
              local.get 5
              f32.floor
              f32.ne
              br_if 1 (;@4;)
            end
            local.get 1
            i32.const 2
            i32.and
            i32.const 0
            local.get 7
            local.get 7
            f32.floor
            f32.ne
            select
            br_if 0 (;@4;)
            i32.const 0
            local.set 0
            local.get 1
            i32.const 8
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 6
            local.get 6
            f32.floor
            f32.ne
            local.set 0
          end
          local.get 0
          br_if 2 (;@1;)
          local.get 3
          i32.const 0
          i32.store
          local.get 4
          i32.const 0
          i32.store
          return
        end
        local.get 4
        i32.const 0
        i32.store
        return
      end
      local.get 4
      i32.const 15
      i32.store
    end)
  ;; Function 2789
  ;; Public source: GrPaint::setPorterDuffXPFactory(SkBlendMode) | src/gpu/ganesh/GrPaint.cpp | match: exact
  (func $fn_2789 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    call $fn_2216
    local.tee 1
    i32.store
    local.get 0
    local.get 0
    i32.load8_u offset=12
    local.get 1
    i32.eqz
    i32.and
    i32.store8 offset=12)
  ;; Function 2790
  ;; Public source: GrPaint::GrPaint(GrPaint const&) | src/gpu/ganesh/GrPaint.cpp | match: exact
  (func $fn_2790 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 1
    i32.load
    local.set 2
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    local.get 2
    i32.store
    local.get 0
    local.get 1
    i32.load8_u offset=12
    i32.store8 offset=12
    local.get 0
    local.get 1
    v128.load offset=16 align=4
    v128.store offset=16 align=4
    block  ;; label = @1
      local.get 1
      i32.load offset=4
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 2
      i32.load
      i32.load offset=12
      call_indirect (type 1)
      local.set 3
      local.get 0
      i32.load offset=4
      local.set 2
      local.get 0
      local.get 3
      i32.store offset=4
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 2
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 1
      i32.load offset=8
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 1)
      local.set 2
      local.get 0
      i32.load offset=8
      local.set 1
      local.get 0
      local.get 2
      i32.store offset=8
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0)
  ;; Function 2791
  ;; Public source: skgpu::ganesh::OpsTask::setColorLoadOp(GrLoadOp, std::__2::array<float, 4ul>) | src/gpu/ganesh/ops/OpsTask.cpp | match: exact
  (func $fn_2791 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    local.get 1
    i32.store offset=112
    local.get 0
    local.get 2
    v128.load align=4
    v128.store offset=116 align=4
    block  ;; label = @1
      local.get 1
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.load offset=28
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 3
        i32.const 8
        i32.add
        local.get 0
        i32.load offset=24
        i32.load
        call $fn_486
        local.get 3
        i32.load offset=8
        local.set 1
        local.get 0
        local.get 3
        i32.load offset=12
        f32.convert_i32_s
        f32.store offset=2008
        local.get 0
        local.get 1
        f32.convert_i32_s
        f32.store offset=2004
        local.get 0
        i64.const 0
        i64.store offset=1996 align=4
      end
      local.get 3
      i32.const 16
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 2792
  ;; Initial table slot: 7316
  (func $fn_2792 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 1839128
    i32.store
    local.get 0
    call $fn_2793
    local.get 0
    i32.load8_u offset=1992
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=1984
      call $free_if_nonzero_208
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=1980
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
      i32.const 20
      i32.add
      call $fn_438
      drop
      local.get 2
      i32.const 4
      i32.add
      call $fn_280
      drop
      local.get 2
      call $free
    end
    local.get 0
    i32.load offset=1972
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=1968
      local.tee 2
      local.get 1
      i32.const 72
      i32.mul
      i32.add
      local.set 3
      loop  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load offset=12
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          local.get 1
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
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
        i32.const 72
        i32.add
        local.tee 2
        local.get 3
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=1976
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=1968
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 1838180
    i32.store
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
    i32.load8_u offset=72
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=64
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load8_u offset=44
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=36
      call $free_if_nonzero_208
    end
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
        block  ;; label = @3
          local.get 2
          i32.load
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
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
    local.get 0)
  ;; Function 2793
  ;; Public source: skgpu::ganesh::OpsTask::deleteOps() | src/gpu/ganesh/ops/OpsTask.cpp | match: close
  (func $fn_2793 (type 0) (param i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=1972
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=1968
      local.tee 1
      local.get 2
      i32.const 72
      i32.mul
      i32.add
      local.set 4
      loop  ;; label = @2
        local.get 1
        i32.load
        local.tee 2
        if  ;; label = @3
          loop  ;; label = @4
            local.get 2
            i32.load offset=4
            local.tee 3
            if (result i32)  ;; label = @5
              local.get 3
              i32.const 0
              i32.store offset=8
              local.get 2
              i32.load offset=4
              local.get 2
              i32.const 0
              i32.store offset=4
            else
              i32.const 0
            end
            local.set 2
            local.get 1
            i32.load
            local.set 3
            local.get 1
            local.get 2
            i32.store
            local.get 2
            i32.eqz
            if  ;; label = @5
              local.get 1
              i32.const 0
              i32.store offset=4
            end
            local.get 3
            if  ;; label = @5
              local.get 3
              local.get 3
              i32.load
              i32.load offset=4
              call_indirect (type 0)
              local.get 1
              i32.load
              local.set 2
            end
            local.get 2
            br_if 0 (;@4;)
          end
        end
        local.get 1
        i32.const 72
        i32.add
        local.tee 1
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 0
      i32.load offset=1972
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=1968
      local.tee 2
      local.get 1
      i32.const 72
      i32.mul
      i32.add
      local.set 3
      loop  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load offset=12
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          local.get 1
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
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
        i32.const 72
        i32.add
        local.tee 2
        local.get 3
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.const 0
    i32.store offset=1972)
  ;; Function 2794
  (func $fn_2794 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    local.get 1
    i32.ne
    if  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 3
      if  ;; label = @2
        local.get 0
        i32.load
        local.tee 2
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.set 5
        loop  ;; label = @3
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
          i32.const 4
          i32.add
          local.tee 2
          local.get 5
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.const 0
      i32.store offset=4
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=8
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 0
          i32.load8_u offset=8
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 0
            i32.load
            call $free_if_nonzero_208
          end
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
          local.get 0
          i32.load offset=8
          i32.const 1
          i32.and
          local.get 1
          i32.load offset=8
          i32.const -2
          i32.and
          i32.or
          i32.store offset=8
          local.get 1
          local.get 1
          i32.load offset=8
          i32.const 1
          i32.and
          i32.store offset=8
          local.get 0
          local.get 0
          i32.load offset=8
          i32.const 1
          i32.or
          i32.store offset=8
          local.get 0
          local.get 1
          i32.load offset=4
          i32.store offset=4
          br 1 (;@2;)
        end
        local.get 0
        local.get 1
        i32.load offset=4
        local.tee 2
        local.get 0
        i32.load offset=8
        i32.const 1
        i32.shr_u
        i32.gt_s
        if (result i32)  ;; label = @3
          i32.const 0
          local.set 3
          local.get 2
          i32.const 1073741824
          i32.ge_u
          if  ;; label = @4
            call $fn_230
            local.get 0
            i32.load offset=4
            local.set 3
          end
          local.get 4
          i64.const 1073741823
          i64.store offset=24
          local.get 4
          i32.const 4
          i32.store offset=16
          local.get 4
          i32.const 8
          i32.add
          local.get 4
          i32.const 16
          i32.add
          local.get 2
          local.get 3
          i32.add
          f64.const 0x1p+0 (;=1;)
          call $fn_220
          local.get 4
          i32.load offset=12
          local.set 5
          local.get 4
          i32.load offset=8
          local.set 2
          block  ;; label = @4
            local.get 0
            i32.load offset=4
            i32.const 2
            i32.shl
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            local.get 0
            i32.load
            local.get 3
            memory.copy
          end
          local.get 0
          i32.load8_u offset=8
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 0
            i32.load
            call $free_if_nonzero_208
          end
          local.get 0
          local.get 2
          i32.store
          local.get 0
          local.get 5
          i32.const 1
          i32.shr_u
          i32.const 1
          i32.or
          i32.store offset=8
          local.get 1
          i32.load offset=4
        else
          local.get 2
        end
        i32.store offset=4
        local.get 1
        i32.load offset=4
        i32.const 2
        i32.shl
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.get 1
        i32.load
        local.get 2
        memory.copy
      end
      local.get 1
      i32.const 0
      i32.store offset=4
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 2795
  ;; Public source: GrAtlasManager::freeAll() | src/gpu/ganesh/text/GrAtlasManager.cpp | match: exact
  ;; Direct callers in the API: pencil_gr_context_free_gpu_resources
  (func $fn_2795 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=20
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=20
    local.get 1
    if  ;; label = @1
      local.get 1
      call $fn_882
      call $free
    end
    local.get 0
    i32.load offset=24
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=24
    local.get 1
    if  ;; label = @1
      local.get 1
      call $fn_882
      call $free
    end
    local.get 0
    i32.load offset=28
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=28
    local.get 1
    if  ;; label = @1
      local.get 1
      call $fn_882
      call $free
    end)
  ;; Function 2796
  ;; Public source: sktext::gpu::TextBlob::Key::operator==(sktext::gpu::TextBlob::Key const&) const | src/text/gpu/TextBlob.cpp | match: exact
  (func $fn_2796 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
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
      i32.load8_u offset=74
      local.tee 2
      local.get 1
      i32.load8_u offset=74
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      if  ;; label = @2
        local.get 0
        f32.load offset=8
        local.get 1
        f32.load offset=8
        f32.ne
        br_if 1 (;@1;)
        local.get 0
        f32.load offset=12
        local.get 1
        f32.load offset=12
        f32.ne
        br_if 1 (;@1;)
        local.get 0
        i32.load8_u offset=75
        local.get 1
        i32.load8_u offset=75
        i32.ne
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=16
      local.get 1
      i32.load offset=16
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=73
      local.tee 2
      local.get 1
      i32.load8_u offset=73
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      if  ;; label = @2
        local.get 0
        i32.load offset=24
        local.get 1
        i32.load offset=24
        i32.ne
        br_if 1 (;@1;)
        local.get 0
        f32.load offset=20
        local.get 1
        f32.load offset=20
        f32.ne
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=28
      local.get 1
      i32.load offset=28
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const 32
      i32.add
      local.set 2
      local.get 0
      i32.load offset=68
      local.tee 4
      i32.const 192
      i32.and
      i32.const 128
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.const 15
        i32.const 15
        i32.const 15
        i32.const 192
        local.get 2
        f32.load offset=32
        f32.const 0x1p+0 (;=1;)
        f32.ne
        select
        local.get 2
        f32.load offset=28
        f32.const 0x0p+0 (;=0;)
        f32.ne
        select
        local.get 2
        f32.load offset=24
        f32.const 0x0p+0 (;=0;)
        f32.ne
        select
        local.tee 4
        i32.store offset=68
      end
      local.get 0
      i32.load8_u offset=72
      local.tee 0
      local.get 4
      i32.const 8
      i32.and
      i32.const 3
      i32.shr_u
      i32.and
      local.get 0
      local.get 1
      i32.load8_u offset=72
      i32.ne
      i32.or
      local.tee 5
      i32.eqz
      local.set 4
      local.get 5
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 32
      i32.add
      local.tee 1
      f32.load offset=20
      local.set 6
      local.get 1
      f32.load offset=8
      local.set 7
      local.get 1
      i32.load offset=36
      local.tee 0
      i32.const 192
      i32.and
      i32.const 128
      i32.eq
      if  ;; label = @2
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
        local.tee 0
        i32.store offset=36
      end
      local.get 0
      i32.const 8
      i32.and
      if  ;; label = @2
        local.get 6
        f32.const 0x1p+0 (;=1;)
        local.get 1
        f32.load offset=32
        local.tee 6
        f32.div
        local.get 6
        local.get 6
        f32.const 0x0p+0 (;=0;)
        f32.ne
        select
        local.tee 8
        f32.mul
        local.set 6
        local.get 7
        local.get 8
        f32.mul
        local.set 7
      end
      local.get 2
      f32.load offset=20
      local.set 8
      local.get 2
      f32.load offset=8
      local.set 9
      local.get 2
      i32.load offset=36
      local.tee 0
      i32.const 192
      i32.and
      i32.const 128
      i32.eq
      if  ;; label = @2
        local.get 2
        i32.const 15
        i32.const 15
        i32.const 15
        i32.const 192
        local.get 2
        f32.load offset=32
        f32.const 0x1p+0 (;=1;)
        f32.ne
        select
        local.get 2
        f32.load offset=28
        f32.const 0x0p+0 (;=0;)
        f32.ne
        select
        local.get 2
        f32.load offset=24
        f32.const 0x0p+0 (;=0;)
        f32.ne
        select
        local.tee 0
        i32.store offset=36
      end
      local.get 0
      i32.const 8
      i32.and
      if  ;; label = @2
        local.get 8
        f32.const 0x1p+0 (;=1;)
        local.get 2
        f32.load offset=32
        local.tee 8
        f32.div
        local.get 8
        local.get 8
        f32.const 0x0p+0 (;=0;)
        f32.ne
        select
        local.tee 10
        f32.mul
        local.set 8
        local.get 9
        local.get 10
        f32.mul
        local.set 9
      end
      local.get 6
      local.get 8
      f32.sub
      local.set 6
      local.get 7
      local.get 9
      f32.sub
      local.set 7
      i32.const 0
      local.set 0
      block  ;; label = @2
        local.get 2
        f32.load
        local.get 1
        f32.load
        f32.ne
        br_if 0 (;@2;)
        local.get 2
        f32.load offset=16
        local.get 1
        f32.load offset=16
        f32.ne
        br_if 0 (;@2;)
        local.get 2
        f32.load offset=4
        local.get 1
        f32.load offset=4
        f32.ne
        br_if 0 (;@2;)
        local.get 2
        f32.load offset=12
        local.get 1
        f32.load offset=12
        f32.ne
        br_if 0 (;@2;)
        local.get 7
        local.get 7
        f32.floor
        f32.ne
        br_if 0 (;@2;)
        local.get 6
        local.get 6
        f32.floor
        f32.eq
        local.set 0
      end
      local.get 3
      local.get 6
      f32.store offset=12
      local.get 3
      local.get 7
      f32.store offset=8
      local.get 3
      local.get 0
      i32.store8 offset=4
      local.get 3
      i32.load8_u offset=4
      local.set 4
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 4
    i32.const 1
    i32.and)
  ;; Function 2797
  ;; Public source: generate_distance_field_from_image(unsigned char*, DFScratch const&, int, int) | src/core/SkDistanceFieldGen.cpp | match: exact
  (func $fn_2797 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 v128 v128 v128 v128 v128)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 16
    global.set 0
    local.get 2
    i32.const 10
    i32.add
    local.set 11
    local.get 1
    i32.load offset=8
    local.set 15
    local.get 1
    i32.load offset=4
    local.set 13
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.const -1
        i32.ge_s
        if  ;; label = @3
          local.get 2
          i32.const -1
          i32.lt_s
          br_if 1 (;@2;)
          local.get 2
          i32.const 2
          i32.add
          local.set 12
          local.get 1
          i32.load offset=12
          local.set 1
          local.get 2
          i32.const 3
          i32.add
          local.set 17
          local.get 2
          i32.const -1
          i32.xor
          local.set 18
          i32.const -3
          local.get 2
          i32.sub
          local.set 19
          i32.const -2
          local.get 2
          i32.sub
          local.set 20
          local.get 3
          i32.const 1
          i32.add
          local.set 21
          local.get 2
          i32.const 1
          i32.add
          local.set 14
          local.get 15
          local.get 11
          i32.const 2
          i32.shl
          i32.add
          i32.const 4
          i32.add
          local.set 4
          local.get 13
          local.get 11
          i32.const 6
          i32.shl
          i32.add
          i32.const -64
          i32.sub
          local.set 7
          loop  ;; label = @4
            i32.const 0
            local.set 5
            loop  ;; label = @5
              local.get 4
              local.set 6
              local.get 7
              local.tee 10
              f32.const 0x1p+0 (;=1;)
              local.get 1
              i32.load8_u
              local.tee 4
              f32.convert_i32_u
              f32.const 0x1.0101p-8 (;=0.00392157;)
              f32.mul
              local.get 4
              i32.const 255
              i32.eq
              select
              f32.store
              i32.const 255
              i32.const 218
              local.get 5
              select
              local.tee 4
              i32.const 109
              i32.and
              local.get 4
              local.get 5
              local.get 14
              i32.eq
              select
              local.tee 4
              local.get 4
              i32.const 227
              i32.and
              local.get 9
              select
              local.tee 4
              i32.const 31
              i32.and
              local.get 4
              local.get 9
              local.get 21
              i32.eq
              select
              local.tee 8
              i32.const 1
              i32.and
              local.set 22
              block  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  i32.load8_u
                  local.tee 7
                  if  ;; label = @8
                    i32.const 0
                    local.set 4
                    local.get 22
                    if  ;; label = @9
                      local.get 1
                      i32.const 1
                      i32.sub
                      i32.load8_u
                      local.set 4
                    end
                    local.get 4
                    local.get 7
                    i32.xor
                    i32.extend8_s
                    i32.const 0
                    i32.lt_s
                    br_if 1 (;@7;)
                    local.get 4
                    i32.const 255
                    i32.and
                    i32.const 0
                    local.get 4
                    local.get 7
                    i32.or
                    i32.extend8_s
                    i32.const 0
                    i32.ge_s
                    select
                    br_if 1 (;@7;)
                    i32.const 0
                    local.set 4
                    local.get 8
                    i32.const 2
                    i32.and
                    if  ;; label = @9
                      local.get 1
                      i32.load8_u offset=1
                      local.set 4
                    end
                    local.get 4
                    local.get 7
                    i32.xor
                    i32.extend8_s
                    i32.const 0
                    i32.lt_s
                    br_if 1 (;@7;)
                    local.get 4
                    i32.const 255
                    i32.and
                    i32.const 0
                    local.get 4
                    local.get 7
                    i32.or
                    i32.extend8_s
                    i32.const 0
                    i32.ge_s
                    select
                    br_if 1 (;@7;)
                    i32.const 0
                    local.set 4
                    local.get 8
                    i32.const 4
                    i32.and
                    if  ;; label = @9
                      local.get 1
                      local.get 19
                      i32.add
                      i32.load8_u
                      local.set 4
                    end
                    local.get 4
                    local.get 7
                    i32.xor
                    i32.extend8_s
                    i32.const 0
                    i32.lt_s
                    br_if 1 (;@7;)
                    local.get 4
                    i32.const 255
                    i32.and
                    i32.const 0
                    local.get 4
                    local.get 7
                    i32.or
                    i32.extend8_s
                    i32.const 0
                    i32.ge_s
                    select
                    br_if 1 (;@7;)
                    i32.const 0
                    local.set 4
                    local.get 8
                    i32.const 8
                    i32.and
                    if  ;; label = @9
                      local.get 1
                      local.get 20
                      i32.add
                      i32.load8_u
                      local.set 4
                    end
                    local.get 4
                    local.get 7
                    i32.xor
                    i32.extend8_s
                    i32.const 0
                    i32.lt_s
                    br_if 1 (;@7;)
                    local.get 4
                    i32.const 255
                    i32.and
                    i32.const 0
                    local.get 4
                    local.get 7
                    i32.or
                    i32.extend8_s
                    i32.const 0
                    i32.ge_s
                    select
                    br_if 1 (;@7;)
                    i32.const 0
                    local.set 4
                    local.get 8
                    i32.const 16
                    i32.and
                    if  ;; label = @9
                      local.get 1
                      local.get 18
                      i32.add
                      i32.load8_u
                      local.set 4
                    end
                    local.get 4
                    local.get 7
                    i32.xor
                    i32.extend8_s
                    i32.const 0
                    i32.lt_s
                    br_if 1 (;@7;)
                    local.get 4
                    i32.const 255
                    i32.and
                    i32.const 0
                    local.get 4
                    local.get 7
                    i32.or
                    i32.extend8_s
                    i32.const 0
                    i32.ge_s
                    select
                    br_if 1 (;@7;)
                    i32.const 0
                    local.set 4
                    local.get 8
                    i32.const 32
                    i32.and
                    if  ;; label = @9
                      local.get 1
                      local.get 14
                      i32.add
                      i32.load8_u
                      local.set 4
                    end
                    local.get 4
                    local.get 7
                    i32.xor
                    i32.extend8_s
                    i32.const 0
                    i32.lt_s
                    br_if 1 (;@7;)
                    local.get 4
                    i32.const 255
                    i32.and
                    i32.const 0
                    local.get 4
                    local.get 7
                    i32.or
                    i32.extend8_s
                    i32.const 0
                    i32.ge_s
                    select
                    br_if 1 (;@7;)
                    i32.const 0
                    local.set 4
                    local.get 8
                    i32.const 64
                    i32.and
                    if  ;; label = @9
                      local.get 1
                      local.get 12
                      i32.add
                      i32.load8_u
                      local.set 4
                    end
                    local.get 4
                    local.get 7
                    i32.xor
                    i32.extend8_s
                    i32.const 0
                    i32.lt_s
                    br_if 1 (;@7;)
                    local.get 4
                    i32.const 255
                    i32.and
                    i32.const 0
                    local.get 4
                    local.get 7
                    i32.or
                    i32.extend8_s
                    i32.const 0
                    i32.ge_s
                    select
                    br_if 1 (;@7;)
                    i32.const 0
                    local.set 4
                    local.get 8
                    i32.const 128
                    i32.ge_u
                    if  ;; label = @9
                      local.get 1
                      local.get 17
                      i32.add
                      i32.load8_u
                      local.set 4
                    end
                    local.get 4
                    local.get 7
                    i32.xor
                    i32.extend8_s
                    i32.const 0
                    i32.lt_s
                    br_if 1 (;@7;)
                    local.get 4
                    i32.const 255
                    i32.and
                    i32.eqz
                    br_if 2 (;@6;)
                    local.get 4
                    local.get 7
                    i32.or
                    i32.extend8_s
                    i32.const 0
                    i32.ge_s
                    br_if 1 (;@7;)
                    br 2 (;@6;)
                  end
                  local.get 22
                  if  ;; label = @8
                    local.get 1
                    i32.const 1
                    i32.sub
                    i32.load8_s
                    i32.const 0
                    i32.lt_s
                    br_if 1 (;@7;)
                  end
                  local.get 8
                  i32.const 2
                  i32.and
                  if  ;; label = @8
                    local.get 1
                    i32.load8_s offset=1
                    i32.const 0
                    i32.lt_s
                    br_if 1 (;@7;)
                  end
                  local.get 8
                  i32.const 4
                  i32.and
                  if  ;; label = @8
                    local.get 1
                    local.get 19
                    i32.add
                    i32.load8_s
                    i32.const 0
                    i32.lt_s
                    br_if 1 (;@7;)
                  end
                  local.get 8
                  i32.const 8
                  i32.and
                  if  ;; label = @8
                    local.get 1
                    local.get 20
                    i32.add
                    i32.load8_s
                    i32.const 0
                    i32.lt_s
                    br_if 1 (;@7;)
                  end
                  local.get 8
                  i32.const 16
                  i32.and
                  if  ;; label = @8
                    local.get 1
                    local.get 18
                    i32.add
                    i32.load8_s
                    i32.const 0
                    i32.lt_s
                    br_if 1 (;@7;)
                  end
                  local.get 8
                  i32.const 32
                  i32.and
                  if  ;; label = @8
                    local.get 1
                    local.get 14
                    i32.add
                    i32.load8_s
                    i32.const 0
                    i32.lt_s
                    br_if 1 (;@7;)
                  end
                  local.get 8
                  i32.const 64
                  i32.and
                  if  ;; label = @8
                    local.get 1
                    local.get 12
                    i32.add
                    i32.load8_s
                    i32.const 0
                    i32.lt_s
                    br_if 1 (;@7;)
                  end
                  local.get 8
                  i32.const 128
                  i32.lt_u
                  br_if 1 (;@6;)
                  local.get 1
                  local.get 17
                  i32.add
                  i32.load8_s
                  i32.const 0
                  i32.ge_s
                  br_if 1 (;@6;)
                end
                local.get 6
                i32.const 255
                i32.store8
              end
              local.get 6
              i32.const 1
              i32.add
              local.set 4
              local.get 1
              i32.const 1
              i32.add
              local.set 1
              local.get 10
              i32.const 16
              i32.add
              local.set 7
              local.get 5
              i32.const 1
              i32.add
              local.tee 5
              local.get 12
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 6
            i32.const 9
            i32.add
            local.set 4
            local.get 10
            i32.const 144
            i32.add
            local.set 7
            local.get 9
            local.get 21
            i32.ne
            local.get 9
            i32.const 1
            i32.add
            local.set 9
            br_if 0 (;@4;)
          end
        end
        local.get 3
        i32.const -9
        i32.lt_s
        br_if 1 (;@1;)
      end
      local.get 2
      i32.const -9
      i32.ge_s
      if  ;; label = @2
        local.get 3
        i32.const 9
        i32.add
        local.set 8
        local.get 13
        local.get 11
        i32.const 4
        i32.shl
        i32.add
        local.set 5
        local.get 13
        i32.const -10
        local.get 2
        i32.sub
        i32.const 4
        i32.shl
        i32.add
        local.set 6
        i32.const 0
        local.set 9
        local.get 15
        local.set 10
        local.get 13
        local.set 1
        loop  ;; label = @3
          local.get 10
          local.set 4
          i32.const 0
          local.set 7
          loop  ;; label = @4
            block  ;; label = @5
              local.get 4
              i32.load8_u
              if  ;; label = @6
                local.get 16
                local.get 5
                f32.load offset=16
                local.tee 23
                local.get 6
                f32.load offset=16
                local.tee 24
                local.get 6
                i32.const 16
                i32.sub
                f32.load
                local.tee 25
                f32.sub
                local.get 1
                f32.load offset=16
                f32.const 0x1.6a09e6p+0 (;=1.41421;)
                f32.mul
                f32.add
                local.get 1
                i32.const 16
                i32.sub
                f32.load
                f32.const 0x1.6a09e6p+0 (;=1.41421;)
                f32.mul
                f32.sub
                f32.add
                local.get 5
                i32.const 16
                i32.sub
                f32.load
                local.tee 26
                f32.sub
                f32.store offset=8
                local.get 16
                local.get 23
                local.get 26
                local.get 25
                f32.sub
                local.get 5
                f32.load
                f32.const 0x1.6a09e6p+0 (;=1.41421;)
                f32.mul
                f32.add
                local.get 6
                f32.load
                f32.const 0x1.6a09e6p+0 (;=1.41421;)
                f32.mul
                f32.sub
                f32.add
                local.get 24
                f32.sub
                f32.store offset=12
                local.get 16
                i32.const 8
                i32.add
                f32.const 0x1p+0 (;=1;)
                call $fn_636
                drop
                local.get 1
                f32.load
                local.set 24
                local.get 16
                f32.load offset=8
                local.tee 23
                local.set 28
                local.get 1
                block (result f32)  ;; label = @7
                  block  ;; label = @8
                    local.get 23
                    f32.abs
                    local.tee 25
                    f32.const 0x1p-12 (;=0.000244141;)
                    f32.le
                    i32.eqz
                    if  ;; label = @9
                      local.get 16
                      f32.load offset=12
                      f32.abs
                      local.tee 26
                      f32.const 0x1p-12 (;=0.000244141;)
                      f32.le
                      i32.eqz
                      br_if 1 (;@8;)
                    end
                    f32.const 0x1p-1 (;=0.5;)
                    local.get 24
                    f32.sub
                    br 1 (;@7;)
                  end
                  local.get 24
                  local.get 26
                  local.get 25
                  local.get 25
                  local.get 26
                  f32.lt
                  local.tee 12
                  select
                  local.tee 23
                  f32.mul
                  local.tee 29
                  local.get 25
                  local.get 26
                  local.get 12
                  select
                  local.tee 27
                  f32.const 0x1p-1 (;=0.5;)
                  f32.mul
                  local.tee 30
                  f32.lt
                  i32.eqz
                  if  ;; label = @8
                    f32.const 0x1p+0 (;=1;)
                    local.get 24
                    f32.sub
                    local.get 27
                    local.get 23
                    local.get 23
                    f32.add
                    f32.mul
                    f32.mul
                    f32.sqrt
                    local.get 25
                    local.get 26
                    f32.add
                    f32.const -0x1p-1 (;=-0.5;)
                    f32.mul
                    f32.add
                    local.get 29
                    local.get 23
                    local.get 30
                    f32.sub
                    f32.lt
                    i32.eqz
                    br_if 1 (;@7;)
                    drop
                    f32.const 0x1p-1 (;=0.5;)
                    local.get 24
                    f32.sub
                    local.get 23
                    f32.mul
                    br 1 (;@7;)
                  end
                  local.get 25
                  local.get 26
                  f32.add
                  f32.const 0x1p-1 (;=0.5;)
                  f32.mul
                  local.get 24
                  local.get 27
                  local.get 23
                  local.get 23
                  f32.add
                  f32.mul
                  f32.mul
                  f32.sqrt
                  f32.sub
                end
                local.tee 23
                local.get 16
                f32.load offset=12
                f32.mul
                f32.store offset=12
                local.get 1
                local.get 23
                local.get 28
                f32.mul
                f32.store offset=8
                local.get 1
                local.get 23
                local.get 23
                f32.mul
                f32.store offset=4
                br 1 (;@5;)
              end
              local.get 1
              i32.const 1148846080
              i32.store offset=12
              local.get 1
              i64.const 4934256342978536448
              i64.store offset=4 align=4
            end
            local.get 4
            i32.const 1
            i32.add
            local.set 4
            local.get 5
            i32.const 16
            i32.add
            local.set 5
            local.get 6
            i32.const 16
            i32.add
            local.set 6
            local.get 1
            i32.const 16
            i32.add
            local.set 1
            local.get 7
            i32.const 1
            i32.add
            local.tee 7
            local.get 11
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 10
          local.get 11
          i32.add
          local.set 10
          local.get 8
          local.get 9
          i32.ne
          local.get 9
          i32.const 1
          i32.add
          local.set 9
          br_if 0 (;@3;)
        end
      end
      local.get 3
      i32.const -7
      i32.lt_s
      br_if 0 (;@1;)
      i32.const 1
      i32.const 2
      local.get 2
      i32.const 9
      i32.add
      local.tee 1
      local.get 1
      i32.const 2
      i32.le_s
      select
      local.tee 7
      i32.sub
      local.set 17
      i32.const 2
      local.get 3
      i32.const 9
      i32.add
      local.tee 8
      local.get 8
      i32.const 2
      i32.le_s
      select
      local.set 18
      local.get 2
      i32.const 11
      i32.add
      local.set 14
      local.get 11
      local.get 15
      i32.add
      i32.const 1
      i32.add
      local.set 9
      local.get 2
      i32.const -8
      i32.gt_s
      local.set 19
      i32.const -10
      local.get 2
      i32.sub
      i32.const 4
      i32.shl
      local.set 20
      i32.const 1
      local.set 12
      local.get 13
      local.get 11
      i32.const 4
      i32.shl
      i32.add
      i32.const 16
      i32.add
      local.tee 10
      local.set 1
      loop  ;; label = @2
        i32.const 1
        local.set 4
        local.get 9
        local.set 6
        local.get 19
        if (result i32)  ;; label = @3
          loop  ;; label = @4
            block  ;; label = @5
              local.get 6
              i32.load8_u
              br_if 0 (;@5;)
              local.get 1
              local.get 20
              i32.add
              local.tee 5
              i32.const 12
              i32.sub
              f32.load
              local.get 5
              i32.const 8
              i32.sub
              f32.load
              local.tee 25
              local.get 5
              i32.const 4
              i32.sub
              f32.load
              local.tee 26
              f32.add
              f32.const -0x1p+0 (;=-1;)
              f32.add
              local.tee 23
              local.get 23
              f32.add
              f32.sub
              local.tee 24
              local.get 1
              f32.load offset=4
              local.tee 23
              f32.lt
              if  ;; label = @6
                local.get 1
                local.get 24
                f32.store offset=4
                local.get 1
                local.get 26
                f32.const -0x1p+0 (;=-1;)
                f32.add
                f32.store offset=12
                local.get 1
                local.get 25
                f32.const -0x1p+0 (;=-1;)
                f32.add
                f32.store offset=8
                local.get 24
                local.set 23
              end
              local.get 23
              local.get 5
              f32.load offset=4
              local.get 5
              f32.load offset=12
              local.tee 25
              local.get 25
              f32.add
              f32.sub
              f32.const 0x1p+0 (;=1;)
              f32.add
              local.tee 24
              f32.gt
              if  ;; label = @6
                local.get 5
                f32.load offset=8
                local.set 23
                local.get 1
                local.get 25
                f32.const -0x1p+0 (;=-1;)
                f32.add
                f32.store offset=12
                local.get 1
                local.get 23
                f32.store offset=8
                local.get 1
                local.get 24
                f32.store offset=4
                local.get 24
                local.set 23
              end
              local.get 23
              local.get 5
              f32.load offset=20
              local.get 5
              f32.load offset=24
              local.tee 25
              local.get 5
              f32.load offset=28
              local.tee 26
              f32.sub
              f32.const 0x1p+0 (;=1;)
              f32.add
              local.tee 24
              local.get 24
              f32.add
              f32.add
              local.tee 24
              f32.gt
              if (result f32)  ;; label = @6
                local.get 1
                local.get 24
                f32.store offset=4
                local.get 1
                local.get 26
                f32.const -0x1p+0 (;=-1;)
                f32.add
                f32.store offset=12
                local.get 1
                local.get 25
                f32.const 0x1p+0 (;=1;)
                f32.add
                f32.store offset=8
                local.get 24
              else
                local.get 23
              end
              local.get 1
              i32.const 12
              i32.sub
              f32.load
              local.get 1
              i32.const 8
              i32.sub
              f32.load
              local.tee 23
              local.get 23
              f32.add
              f32.sub
              f32.const 0x1p+0 (;=1;)
              f32.add
              local.tee 24
              f32.gt
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              local.get 24
              f32.store offset=4
              local.get 1
              local.get 23
              f32.const -0x1p+0 (;=-1;)
              f32.add
              f32.store offset=8
              local.get 1
              local.get 1
              i32.const 4
              i32.sub
              f32.load
              f32.store offset=12
            end
            local.get 6
            i32.const 1
            i32.add
            local.set 6
            local.get 1
            i32.const 16
            i32.add
            local.set 1
            local.get 4
            i32.const 1
            i32.add
            local.tee 4
            local.get 7
            i32.ne
            br_if 0 (;@4;)
          end
          i32.const 1
          local.set 5
          local.get 7
          local.get 9
          i32.add
          i32.const 1
          i32.sub
          local.tee 4
          local.set 6
          loop  ;; label = @4
            block  ;; label = @5
              local.get 6
              i32.const 1
              i32.sub
              local.tee 6
              i32.load8_u
              br_if 0 (;@5;)
              local.get 1
              f32.load offset=4
              local.get 1
              f32.load offset=8
              local.tee 23
              local.get 23
              f32.add
              f32.add
              f32.const 0x1p+0 (;=1;)
              f32.add
              local.tee 24
              local.get 1
              i32.const 12
              i32.sub
              local.tee 9
              f32.load
              f32.lt
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              f32.load offset=12
              local.set 25
              local.get 9
              local.get 24
              f32.store
              local.get 1
              i32.const 4
              i32.sub
              local.get 25
              f32.store
              local.get 1
              i32.const 8
              i32.sub
              local.get 23
              f32.const 0x1p+0 (;=1;)
              f32.add
              f32.store
            end
            local.get 1
            i32.const 16
            i32.sub
            local.set 1
            local.get 5
            i32.const 1
            i32.add
            local.tee 5
            local.get 7
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 4
          local.get 17
          i32.add
        else
          local.get 9
        end
        local.get 14
        i32.add
        i32.const 1
        i32.sub
        local.set 9
        local.get 1
        local.get 14
        i32.const 4
        i32.shl
        i32.add
        i32.const 16
        i32.sub
        local.set 1
        local.get 12
        i32.const 1
        i32.add
        local.tee 12
        local.get 18
        i32.ne
        br_if 0 (;@2;)
      end
      i32.const 1
      i32.const 2
      local.get 2
      i32.const 9
      i32.add
      local.tee 1
      local.get 1
      i32.const 2
      i32.le_s
      select
      local.tee 9
      i32.sub
      local.set 17
      i32.const 2
      local.get 8
      local.get 8
      i32.const 2
      i32.le_s
      select
      local.set 18
      i32.const -9
      local.get 2
      i32.sub
      local.set 14
      local.get 15
      local.get 3
      i32.const 8
      i32.add
      local.get 11
      i32.mul
      local.tee 1
      i32.add
      i32.const 1
      i32.sub
      local.set 4
      local.get 13
      local.get 1
      i32.const 4
      i32.shl
      i32.add
      i32.const 16
      i32.sub
      local.set 1
      local.get 2
      i32.const -8
      i32.gt_s
      local.set 13
      i32.const 1
      local.set 12
      loop  ;; label = @2
        i32.const 1
        local.set 6
        local.get 4
        local.set 5
        local.get 13
        if (result i32)  ;; label = @3
          loop  ;; label = @4
            block  ;; label = @5
              local.get 5
              i32.load8_u
              br_if 0 (;@5;)
              local.get 1
              i32.const 12
              i32.sub
              f32.load
              local.get 1
              i32.const 8
              i32.sub
              f32.load
              local.tee 23
              local.get 23
              f32.add
              f32.sub
              f32.const 0x1p+0 (;=1;)
              f32.add
              local.tee 24
              local.get 1
              f32.load offset=4
              f32.lt
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              local.get 24
              f32.store offset=4
              local.get 1
              local.get 23
              f32.const -0x1p+0 (;=-1;)
              f32.add
              f32.store offset=8
              local.get 1
              local.get 1
              i32.const 4
              i32.sub
              f32.load
              f32.store offset=12
            end
            local.get 5
            i32.const 1
            i32.add
            local.set 5
            local.get 1
            i32.const 16
            i32.add
            local.set 1
            local.get 6
            i32.const 1
            i32.add
            local.tee 6
            local.get 9
            i32.ne
            br_if 0 (;@4;)
          end
          i32.const 1
          local.set 7
          local.get 4
          local.get 9
          i32.add
          i32.const 1
          i32.sub
          local.tee 15
          local.set 4
          loop  ;; label = @4
            local.get 1
            local.tee 3
            i32.const 16
            i32.sub
            local.set 1
            block  ;; label = @5
              local.get 4
              i32.const 1
              i32.sub
              local.tee 4
              i32.load8_u
              br_if 0 (;@5;)
              local.get 3
              f32.load offset=4
              local.get 3
              f32.load offset=8
              local.tee 25
              local.get 25
              f32.add
              f32.add
              f32.const 0x1p+0 (;=1;)
              f32.add
              local.tee 24
              local.get 3
              i32.const 12
              i32.sub
              local.tee 5
              f32.load
              local.tee 23
              f32.lt
              if  ;; label = @6
                local.get 3
                f32.load offset=12
                local.set 23
                local.get 5
                local.get 24
                f32.store
                local.get 3
                i32.const 4
                i32.sub
                local.get 23
                f32.store
                local.get 3
                i32.const 8
                i32.sub
                local.get 25
                f32.const 0x1p+0 (;=1;)
                f32.add
                f32.store
                local.get 24
                local.set 23
              end
              local.get 23
              local.get 1
              local.get 11
              i32.const 4
              i32.shl
              i32.add
              local.tee 6
              i32.const 12
              i32.sub
              f32.load
              local.get 6
              i32.const 8
              i32.sub
              f32.load
              local.tee 25
              local.get 6
              i32.const 4
              i32.sub
              f32.load
              local.tee 26
              f32.sub
              f32.const -0x1p+0 (;=-1;)
              f32.add
              local.tee 24
              local.get 24
              f32.add
              f32.sub
              local.tee 24
              f32.gt
              if  ;; label = @6
                local.get 5
                local.get 24
                f32.store
                local.get 3
                i32.const 4
                i32.sub
                local.get 26
                f32.const 0x1p+0 (;=1;)
                f32.add
                f32.store
                local.get 3
                i32.const 8
                i32.sub
                local.get 25
                f32.const -0x1p+0 (;=-1;)
                f32.add
                f32.store
                local.get 24
                local.set 23
              end
              local.get 23
              local.get 6
              f32.load offset=4
              local.get 6
              f32.load offset=12
              local.tee 24
              local.get 24
              f32.add
              f32.add
              f32.const 0x1p+0 (;=1;)
              f32.add
              local.tee 25
              f32.gt
              if (result f32)  ;; label = @6
                local.get 6
                f32.load offset=8
                local.set 23
                local.get 5
                local.get 25
                f32.store
                local.get 3
                i32.const 4
                i32.sub
                local.get 24
                f32.const 0x1p+0 (;=1;)
                f32.add
                f32.store
                local.get 3
                i32.const 8
                i32.sub
                local.get 23
                f32.store
                local.get 25
              else
                local.get 23
              end
              local.get 6
              f32.load offset=20
              local.get 6
              f32.load offset=24
              local.tee 23
              local.get 6
              f32.load offset=28
              local.tee 24
              f32.add
              f32.const 0x1p+0 (;=1;)
              f32.add
              local.tee 25
              local.get 25
              f32.add
              f32.add
              local.tee 25
              f32.gt
              i32.eqz
              br_if 0 (;@5;)
              local.get 5
              local.get 25
              f32.store
              local.get 3
              i32.const 4
              i32.sub
              local.get 24
              f32.const 0x1p+0 (;=1;)
              f32.add
              f32.store
              local.get 3
              i32.const 8
              i32.sub
              local.get 23
              f32.const 0x1p+0 (;=1;)
              f32.add
              f32.store
            end
            local.get 7
            i32.const 1
            i32.add
            local.tee 7
            local.get 9
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 15
          local.get 17
          i32.add
        else
          local.get 4
        end
        local.get 14
        i32.add
        i32.const 1
        i32.sub
        local.set 4
        local.get 1
        local.get 14
        i32.const 4
        i32.shl
        i32.add
        i32.const 16
        i32.sub
        local.set 1
        local.get 12
        i32.const 1
        i32.add
        local.tee 12
        local.get 18
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 2
      i32.const -7
      i32.lt_s
      br_if 0 (;@1;)
      i32.const 1
      local.get 2
      i32.const 8
      i32.add
      local.tee 1
      local.get 1
      i32.const 1
      i32.le_s
      select
      local.tee 3
      local.get 3
      i32.const 3
      i32.and
      local.tee 2
      i32.const 4
      local.get 2
      select
      i32.sub
      local.tee 4
      i32.const 4
      i32.shl
      local.set 7
      local.get 4
      i32.const 1
      i32.add
      local.set 13
      local.get 3
      i32.const 4
      i32.shl
      local.set 15
      i32.const 2
      local.get 8
      local.get 8
      i32.const 2
      i32.le_s
      select
      local.set 8
      local.get 1
      i32.const 5
      i32.lt_s
      local.set 11
      i32.const 1
      local.set 9
      loop  ;; label = @2
        block (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 11
            br_if 0 (;@4;)
            local.get 10
            local.get 0
            local.get 3
            i32.add
            i32.lt_u
            local.get 10
            local.get 15
            i32.add
            i32.const 8
            i32.sub
            local.get 0
            i32.gt_u
            i32.and
            br_if 0 (;@4;)
            local.get 7
            local.get 10
            i32.add
            local.set 6
            local.get 0
            local.get 4
            i32.add
            i32.const 0
            local.set 1
            loop  ;; label = @5
              local.get 0
              local.get 1
              i32.add
              v128.const i32x4 0xceffffff 0xceffffff 0xceffffff 0xceffffff
              v128.const i32x4 0x4effffff 0x4effffff 0x4effffff 0x4effffff
              v128.const i32x4 0xc0800000 0xc0800000 0xc0800000 0xc0800000
              local.get 10
              local.get 1
              i32.const 4
              i32.shl
              i32.add
              local.tee 5
              v128.load align=4
              local.tee 31
              local.get 5
              v128.load offset=16 align=4
              local.tee 32
              i8x16.shuffle 4 5 6 7 20 21 22 23 0 1 2 3 0 1 2 3
              local.get 5
              v128.load offset=32 align=4
              local.tee 33
              local.get 5
              v128.load offset=48 align=4
              local.tee 34
              i8x16.shuffle 0 1 2 3 0 1 2 3 4 5 6 7 20 21 22 23
              i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
              f32x4.sqrt
              local.tee 35
              local.get 35
              f32x4.neg
              local.get 31
              local.get 32
              i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 0 1 2 3
              local.get 33
              local.get 34
              i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 16 17 18 19
              i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
              v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
              f32x4.gt
              v128.bitselect
              v128.const i32x4 0x407e0000 0x407e0000 0x407e0000 0x407e0000
              f32x4.pmin
              f32x4.pmax
              v128.const i32x4 0x40800000 0x40800000 0x40800000 0x40800000
              f32x4.add
              v128.const i32x4 0x3e000000 0x3e000000 0x3e000000 0x3e000000
              f32x4.mul
              v128.const i32x4 0x43800000 0x43800000 0x43800000 0x43800000
              f32x4.mul
              local.tee 31
              f64x2.promote_low_f32x4
              v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
              f64x2.add
              f64x2.floor
              local.tee 32
              f64x2.extract_lane 0
              f32.demote_f64
              f32x4.splat
              local.get 32
              f64x2.extract_lane 1
              f32.demote_f64
              f32x4.replace_lane 1
              local.get 31
              local.get 31
              i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
              f64x2.promote_low_f32x4
              v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
              f64x2.add
              f64x2.floor
              local.tee 31
              f64x2.extract_lane 0
              f32.demote_f64
              f32x4.replace_lane 2
              local.get 31
              f64x2.extract_lane 1
              f32.demote_f64
              f32x4.replace_lane 3
              f32x4.pmin
              f32x4.pmax
              i32x4.trunc_sat_f32x4_s
              local.get 31
              i8x16.shuffle 0 4 8 12 0 0 0 0 0 0 0 0 0 0 0 0
              v128.store32_lane align=1 0
              local.get 1
              i32.const 4
              i32.add
              local.tee 1
              local.get 4
              i32.ne
              br_if 0 (;@5;)
            end
            local.set 0
            local.get 13
            br 1 (;@3;)
          end
          local.get 10
          local.set 6
          i32.const 1
        end
        local.set 1
        loop  ;; label = @3
          local.get 0
          f32.const 0x1.fcp+1 (;=3.96875;)
          local.get 6
          local.tee 2
          f32.load offset=4
          f32.sqrt
          local.tee 23
          local.get 23
          f32.neg
          local.get 2
          f32.load
          f32.const 0x1p-1 (;=0.5;)
          f32.gt
          select
          local.tee 23
          local.get 23
          f32.const 0x1.fcp+1 (;=3.96875;)
          f32.gt
          select
          local.tee 23
          f32.const -0x1p+2 (;=-4;)
          local.get 23
          f32.const -0x1p+2 (;=-4;)
          f32.gt
          select
          f32.const 0x1p+2 (;=4;)
          f32.add
          f32.const 0x1p-3 (;=0.125;)
          f32.mul
          f32.const 0x1p+8 (;=256;)
          f32.mul
          f64.promote_f32
          f64.const 0x1p-1 (;=0.5;)
          f64.add
          f64.floor
          f32.demote_f64
          local.tee 23
          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
          local.get 23
          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
          f32.lt
          select
          local.tee 23
          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
          local.get 23
          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
          f32.gt
          select
          i32.trunc_sat_f32_s
          i32.store8
          local.get 2
          i32.const 16
          i32.add
          local.set 6
          local.get 0
          i32.const 1
          i32.add
          local.set 0
          local.get 1
          local.get 3
          i32.ne
          local.get 1
          i32.const 1
          i32.add
          local.set 1
          br_if 0 (;@3;)
        end
        local.get 2
        i32.const 48
        i32.add
        local.set 10
        local.get 9
        i32.const 1
        i32.add
        local.tee 9
        local.get 8
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 16
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2798
  ;; Public source: sktext::gpu::VertexFiller::deviceRectAndCheckTransform(SkMatrix const&) const | src/text/gpu/VertexFiller.cpp | match: close
  (func $fn_2798 (type 4) (param i32 i32 i32)
    (local i32 i32 i64)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 3
        i32.const -64
        i32.sub
        local.get 1
        i32.const 8
        i32.add
        local.get 2
        call $fn_2799
        local.get 3
        i32.load8_u offset=64
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i64.load offset=68 align=4
        local.set 5
        local.get 0
        i32.const 1
        i32.store8
        local.get 0
        local.get 1
        v128.load offset=48 align=4
        local.get 5
        i32.wrap_i64
        i32x4.splat
        local.get 5
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32x4.replace_lane 1
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        i8x16.shuffle 0 1 2 3 4 5 6 7 0 1 2 3 4 5 6 7
        f32x4.add
        v128.store offset=4 align=4
        br 1 (;@1;)
      end
      local.get 3
      i32.const -64
      i32.sub
      local.tee 4
      local.get 1
      i32.const 8
      i32.add
      call $fn_303
      local.get 3
      i32.load8_u offset=104
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 3
        local.get 3
        i64.load offset=96 align=4
        i64.store offset=56
        local.get 3
        local.get 3
        v128.load offset=80 align=4
        v128.store offset=40 align=8
        local.get 3
        local.get 3
        v128.load offset=64 align=4
        v128.store offset=24 align=8
        local.get 3
        i64.const 69784829952
        i64.store offset=96
        local.get 3
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=80
        local.get 3
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=64
        local.get 4
        local.get 2
        local.get 3
        i32.const 24
        i32.add
        call $fn_406
        local.get 3
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=8 align=8
        local.get 4
        local.get 3
        i32.const 8
        i32.add
        local.get 1
        i32.const 48
        i32.add
        call $fn_259
        drop
        local.get 0
        i32.const 0
        i32.store8
        local.get 0
        local.get 3
        v128.load offset=8 align=8
        v128.store offset=4 align=4
        br 1 (;@1;)
      end
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=4 align=4
      local.get 0
      i32.const 0
      i32.store8
    end
    local.get 3
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 2799
  ;; Public source: sktext::gpu::VertexFiller::CanUseDirect(SkMatrix const&, SkMatrix const&) | src/text/gpu/VertexFiller.cpp | match: exact
  (func $fn_2799 (type 4) (param i32 i32 i32)
    (local f32 f32 f32 f32 i32 f64)
    block  ;; label = @1
      local.get 1
      f32.load
      local.tee 3
      local.get 3
      f32.sub
      local.get 1
      f32.load offset=4
      f32.mul
      local.get 1
      f32.load offset=8
      f32.mul
      local.get 1
      f32.load offset=12
      f32.mul
      local.get 1
      f32.load offset=16
      f32.mul
      local.get 1
      f32.load offset=20
      f32.mul
      local.get 1
      f32.load offset=24
      local.tee 4
      f32.mul
      local.get 1
      f32.load offset=28
      local.tee 5
      f32.mul
      local.get 1
      f32.load offset=32
      local.tee 6
      f32.mul
      local.tee 3
      local.get 3
      f32.ne
      br_if 0 (;@1;)
      local.get 2
      f32.load
      local.tee 3
      local.get 3
      f32.sub
      local.get 2
      f32.load offset=4
      f32.mul
      local.get 2
      f32.load offset=8
      f32.mul
      local.get 2
      f32.load offset=12
      f32.mul
      local.get 2
      f32.load offset=16
      f32.mul
      local.get 2
      f32.load offset=20
      f32.mul
      local.get 2
      f32.load offset=24
      f32.mul
      local.get 2
      f32.load offset=28
      f32.mul
      local.get 2
      f32.load offset=32
      f32.mul
      local.tee 3
      local.get 3
      f32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=36
      local.tee 7
      i32.const 192
      i32.and
      i32.const 128
      i32.eq
      if  ;; label = @2
        local.get 1
        i32.const 15
        i32.const 15
        i32.const 15
        i32.const 192
        local.get 6
        f32.const 0x1p+0 (;=1;)
        f32.ne
        select
        local.get 5
        f32.const 0x0p+0 (;=0;)
        f32.ne
        select
        local.get 4
        f32.const 0x0p+0 (;=0;)
        f32.ne
        select
        local.tee 7
        i32.store offset=36
      end
      local.get 7
      i32.const 8
      i32.and
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=36
      local.tee 7
      i32.const 192
      i32.and
      i32.const 128
      i32.eq
      if  ;; label = @2
        local.get 2
        i32.const 15
        i32.const 15
        i32.const 15
        i32.const 192
        local.get 2
        f32.load offset=32
        f32.const 0x1p+0 (;=1;)
        f32.ne
        select
        local.get 2
        f32.load offset=28
        f32.const 0x0p+0 (;=0;)
        f32.ne
        select
        local.get 2
        f32.load offset=24
        f32.const 0x0p+0 (;=0;)
        f32.ne
        select
        local.tee 7
        i32.store offset=36
      end
      local.get 7
      i32.const 8
      i32.and
      br_if 0 (;@1;)
      local.get 1
      f32.load
      local.get 2
      f32.load
      f32.ne
      br_if 0 (;@1;)
      local.get 1
      f32.load offset=16
      local.get 2
      f32.load offset=16
      f32.ne
      br_if 0 (;@1;)
      local.get 1
      f32.load offset=4
      local.get 2
      f32.load offset=4
      f32.ne
      br_if 0 (;@1;)
      local.get 1
      f32.load offset=12
      local.get 2
      f32.load offset=12
      f32.ne
      br_if 0 (;@1;)
      local.get 2
      f32.load offset=8
      f64.promote_f32
      local.get 1
      f32.load offset=8
      f64.promote_f32
      f64.sub
      local.tee 8
      local.get 8
      f32.demote_f64
      local.tee 3
      f64.promote_f32
      f64.ne
      br_if 0 (;@1;)
      local.get 2
      f32.load offset=20
      f64.promote_f32
      local.get 1
      f32.load offset=20
      f64.promote_f32
      f64.sub
      local.tee 8
      local.get 8
      f32.demote_f64
      local.tee 4
      f64.promote_f32
      f64.ne
      br_if 0 (;@1;)
      local.get 3
      f32.floor
      local.get 3
      f32.ne
      br_if 0 (;@1;)
      local.get 4
      f32.abs
      f32.const 0x1p+21 (;=2.09715e+06;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      f32.abs
      f32.const 0x1p+21 (;=2.09715e+06;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.get 3
      f32.sub
      local.get 4
      f32.mul
      local.tee 5
      local.get 5
      f32.ne
      br_if 0 (;@1;)
      local.get 4
      local.get 4
      f32.floor
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 4
      f32.store offset=8
      local.get 0
      local.get 3
      f32.store offset=4
      local.get 0
      i32.const 1
      i32.store8
      return
    end
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    i32.const 0
    i32.store8)

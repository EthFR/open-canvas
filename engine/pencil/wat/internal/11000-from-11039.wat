  ;; Function 11039
  ;; Public source: __cxxabiv1::__class_type_info::search_above_dst(__cxxabiv1::__dynamic_cast_info*, void const*, void const*, int, bool) const | match: exact
  ;; Initial table slot: 9349
  (func $fn_11039 (type 11) (param i32 i32 i32 i32 i32 i32)
    local.get 0
    local.get 1
    i32.load offset=8
    local.get 5
    call $fn_1249
    if  ;; label = @1
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      call $fn_3628
    end)
  ;; Function 11040
  ;; Initial table slot: 9345
  (func $fn_11040 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 0
    local.get 1
    i32.load offset=8
    local.get 5
    call $fn_1249
    if  ;; label = @1
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      call $fn_3628
      return
    end
    local.get 1
    i32.load8_u offset=53
    local.get 0
    i32.load offset=12
    local.set 6
    local.get 1
    i32.const 0
    i32.store8 offset=53
    local.get 1
    i32.load8_u offset=52
    local.get 1
    i32.const 0
    i32.store8 offset=52
    local.get 0
    i32.load offset=16
    local.get 0
    i32.load offset=20
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    call $fn_3625
    local.get 1
    i32.load8_u offset=52
    local.tee 9
    i32.or
    local.set 8
    local.get 1
    i32.load8_u offset=53
    local.tee 10
    i32.or
    local.set 7
    block  ;; label = @1
      local.get 6
      i32.const 2
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.const 16
      i32.add
      local.get 6
      i32.const 3
      i32.shl
      i32.add
      local.set 11
      local.get 0
      i32.const 24
      i32.add
      local.set 6
      loop  ;; label = @2
        local.get 1
        i32.load8_u offset=54
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 9
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 1
            i32.load offset=24
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            local.get 0
            i32.load8_u offset=8
            i32.const 2
            i32.and
            br_if 1 (;@3;)
            br 3 (;@1;)
          end
          local.get 10
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load8_u offset=8
          i32.const 1
          i32.and
          i32.eqz
          br_if 2 (;@1;)
        end
        local.get 1
        i32.const 0
        i32.store16 offset=52
        local.get 6
        i32.load
        local.get 6
        i32.load offset=4
        local.get 1
        local.get 2
        local.get 3
        local.get 4
        local.get 5
        call $fn_3625
        local.get 1
        i32.load8_u offset=53
        local.tee 10
        local.get 7
        i32.or
        i32.const 1
        i32.and
        local.set 7
        local.get 1
        i32.load8_u offset=52
        local.tee 9
        local.get 8
        i32.or
        i32.const 1
        i32.and
        local.set 8
        local.get 6
        i32.const 8
        i32.add
        local.tee 6
        local.get 11
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 1
    local.get 7
    i32.const 1
    i32.and
    i32.store8 offset=53
    local.get 1
    local.get 8
    i32.const 1
    i32.and
    i32.store8 offset=52)
  ;; Function 11041
  ;; Public source: __cxxabiv1::__class_type_info::search_below_dst(__cxxabiv1::__dynamic_cast_info*, void const*, int, bool) const | match: exact
  ;; Initial table slot: 9350
  (func $fn_11041 (type 9) (param i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.load offset=8
      local.get 4
      call $fn_1249
      if  ;; label = @2
        local.get 2
        local.get 1
        i32.load offset=4
        i32.ne
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=28
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        local.get 1
        local.get 3
        i32.store offset=28
        return
      end
      local.get 0
      local.get 1
      i32.load
      local.get 4
      call $fn_1249
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        i32.load offset=16
        local.get 2
        i32.ne
        if  ;; label = @3
          local.get 2
          local.get 1
          i32.load offset=20
          i32.ne
          br_if 1 (;@2;)
        end
        local.get 3
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
        local.get 1
        i32.const 1
        i32.store offset=32
        return
      end
      local.get 1
      local.get 2
      i32.store offset=20
      local.get 1
      local.get 3
      i32.store offset=32
      local.get 1
      local.get 1
      i32.load offset=40
      i32.const 1
      i32.add
      i32.store offset=40
      block  ;; label = @2
        local.get 1
        i32.load offset=36
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=24
        i32.const 2
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        i32.const 1
        i32.store8 offset=54
      end
      local.get 1
      i32.const 4
      i32.store offset=44
    end)
  ;; Function 11042
  ;; Initial table slot: 9346
  (func $fn_11042 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.load offset=8
      local.get 4
      call $fn_1249
      if  ;; label = @2
        local.get 2
        local.get 1
        i32.load offset=4
        i32.ne
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=28
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        local.get 1
        local.get 3
        i32.store offset=28
        return
      end
      local.get 0
      local.get 1
      i32.load
      local.get 4
      call $fn_1249
      if  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load offset=16
          local.get 2
          i32.ne
          if  ;; label = @4
            local.get 2
            local.get 1
            i32.load offset=20
            i32.ne
            br_if 1 (;@3;)
          end
          local.get 3
          i32.const 1
          i32.ne
          br_if 2 (;@1;)
          local.get 1
          i32.const 1
          i32.store offset=32
          return
        end
        local.get 1
        local.get 3
        i32.store offset=32
        block  ;; label = @3
          local.get 1
          i32.load offset=44
          i32.const 4
          i32.eq
          br_if 0 (;@3;)
          local.get 0
          i32.const 16
          i32.add
          local.tee 5
          local.get 0
          i32.load offset=12
          i32.const 3
          i32.shl
          i32.add
          local.set 7
          i32.const 0
          local.set 3
          block  ;; label = @4
            loop  ;; label = @5
              block  ;; label = @6
                local.get 5
                local.get 7
                i32.ge_u
                br_if 0 (;@6;)
                local.get 1
                i32.const 0
                i32.store16 offset=52
                local.get 5
                i32.load
                local.get 5
                i32.load offset=4
                local.get 1
                local.get 2
                local.get 2
                i32.const 1
                local.get 4
                call $fn_3625
                local.get 1
                i32.load8_u offset=54
                br_if 0 (;@6;)
                block  ;; label = @7
                  local.get 1
                  i32.load8_u offset=53
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 1
                  i32.load8_u offset=52
                  i32.const 1
                  i32.eq
                  if  ;; label = @8
                    local.get 1
                    i32.load offset=24
                    i32.const 1
                    i32.ne
                    if  ;; label = @9
                      i32.const 1
                      local.set 3
                      i32.const 1
                      local.set 6
                      local.get 0
                      i32.load8_u offset=8
                      i32.const 2
                      i32.and
                      br_if 2 (;@7;)
                    end
                    local.get 1
                    i32.const 3
                    i32.store offset=44
                    return
                  end
                  i32.const 1
                  local.set 3
                  local.get 0
                  i32.load8_u offset=8
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 3 (;@4;)
                end
                local.get 5
                i32.const 8
                i32.add
                local.set 5
                br 1 (;@5;)
              end
            end
            local.get 1
            i32.const 3
            i32.const 4
            local.get 3
            select
            i32.store offset=44
            local.get 6
            i32.eqz
            br_if 1 (;@3;)
            br 3 (;@1;)
          end
          local.get 1
          i32.const 3
          i32.store offset=44
          local.get 6
          br_if 2 (;@1;)
        end
        local.get 1
        local.get 2
        i32.store offset=20
        local.get 1
        local.get 1
        i32.load offset=40
        i32.const 1
        i32.add
        i32.store offset=40
        local.get 1
        i32.load offset=36
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=24
        i32.const 2
        i32.ne
        br_if 1 (;@1;)
        local.get 1
        i32.const 1
        i32.store8 offset=54
        return
      end
      local.get 0
      i32.load offset=12
      local.set 5
      local.get 0
      i32.load offset=16
      local.get 0
      i32.load offset=20
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      call $fn_2685
      local.get 5
      i32.const 2
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.const 16
      i32.add
      local.get 5
      i32.const 3
      i32.shl
      i32.add
      local.set 6
      local.get 0
      i32.const 24
      i32.add
      local.set 5
      block  ;; label = @2
        local.get 0
        i32.load offset=8
        local.tee 0
        i32.const 2
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.load offset=36
          i32.const 1
          i32.ne
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 1
          i32.load8_u offset=54
          br_if 2 (;@1;)
          local.get 5
          i32.load
          local.get 5
          i32.load offset=4
          local.get 1
          local.get 2
          local.get 3
          local.get 4
          call $fn_2685
          local.get 5
          i32.const 8
          i32.add
          local.tee 5
          local.get 6
          i32.lt_u
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 0
      i32.const 1
      i32.and
      i32.eqz
      if  ;; label = @2
        loop  ;; label = @3
          local.get 1
          i32.load8_u offset=54
          br_if 2 (;@1;)
          local.get 1
          i32.load offset=36
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          local.get 5
          i32.load
          local.get 5
          i32.load offset=4
          local.get 1
          local.get 2
          local.get 3
          local.get 4
          call $fn_2685
          local.get 5
          i32.const 8
          i32.add
          local.tee 5
          local.get 6
          i32.lt_u
          br_if 0 (;@3;)
          br 2 (;@1;)
        end
        unreachable
      end
      loop  ;; label = @2
        local.get 1
        i32.load8_u offset=54
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=36
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 1
          i32.load offset=24
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
        end
        local.get 5
        i32.load
        local.get 5
        i32.load offset=4
        local.get 1
        local.get 2
        local.get 3
        local.get 4
        call $fn_2685
        local.get 5
        i32.const 8
        i32.add
        local.tee 5
        local.get 6
        i32.lt_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 11043
  ;; Initial table slot: 9347
  (func $fn_11043 (type 6) (param i32 i32 i32 i32)
    (local i32)
    local.get 0
    i32.load offset=4
    local.get 1
    i32.load offset=8
    i32.load offset=4
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 2
      local.get 3
      call $fn_3627
      return
    end
    local.get 0
    i32.load offset=12
    local.set 4
    local.get 0
    i32.load offset=16
    local.get 0
    i32.load offset=20
    local.get 1
    local.get 2
    local.get 3
    call $fn_5901
    block  ;; label = @1
      local.get 4
      i32.const 2
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.const 16
      i32.add
      local.get 4
      i32.const 3
      i32.shl
      i32.add
      local.set 4
      local.get 0
      i32.const 24
      i32.add
      local.set 0
      loop  ;; label = @2
        local.get 0
        i32.load
        local.get 0
        i32.load offset=4
        local.get 1
        local.get 2
        local.get 3
        call $fn_5901
        local.get 1
        i32.load8_u offset=54
        br_if 1 (;@1;)
        local.get 0
        i32.const 8
        i32.add
        local.tee 0
        local.get 4
        i32.lt_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 11044
  ;; Public source: __cxxabiv1::__class_type_info::has_unambiguous_public_base(__cxxabiv1::__dynamic_cast_info*, void*, int) const | match: exact
  ;; Initial table slot: 9351
  (func $fn_11044 (type 6) (param i32 i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.get 1
    i32.load offset=8
    i32.load offset=4
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 2
      local.get 3
      call $fn_3627
    end)
  ;; Function 11045
  ;; Public source: __cxxabiv1::__si_class_type_info::has_unambiguous_public_base(__cxxabiv1::__dynamic_cast_info*, void*, int) const | match: exact
  ;; Initial table slot: 9355
  (func $fn_11045 (type 6) (param i32 i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.get 1
    i32.load offset=8
    i32.load offset=4
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 2
      local.get 3
      call $fn_3627
      return
    end
    local.get 0
    i32.load offset=8
    local.tee 0
    local.get 1
    local.get 2
    local.get 3
    local.get 0
    i32.load
    i32.load offset=28
    call_indirect (type 6))
  ;; Function 11046
  ;; Public source: __cxxabiv1::__si_class_type_info::search_below_dst(__cxxabiv1::__dynamic_cast_info*, void const*, int, bool) const | match: exact
  ;; Initial table slot: 9354
  (func $fn_11046 (type 9) (param i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.load offset=8
      local.get 4
      call $fn_1249
      if  ;; label = @2
        local.get 2
        local.get 1
        i32.load offset=4
        i32.ne
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=28
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        local.get 1
        local.get 3
        i32.store offset=28
        return
      end
      local.get 0
      local.get 1
      i32.load
      local.get 4
      call $fn_1249
      if  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load offset=16
          local.get 2
          i32.ne
          if  ;; label = @4
            local.get 2
            local.get 1
            i32.load offset=20
            i32.ne
            br_if 1 (;@3;)
          end
          local.get 3
          i32.const 1
          i32.ne
          br_if 2 (;@1;)
          local.get 1
          i32.const 1
          i32.store offset=32
          return
        end
        local.get 1
        local.get 3
        i32.store offset=32
        block  ;; label = @3
          local.get 1
          i32.load offset=44
          i32.const 4
          i32.eq
          br_if 0 (;@3;)
          local.get 1
          i32.const 0
          i32.store16 offset=52
          local.get 0
          i32.load offset=8
          local.tee 0
          local.get 1
          local.get 2
          local.get 2
          i32.const 1
          local.get 4
          local.get 0
          i32.load
          i32.load offset=20
          call_indirect (type 11)
          local.get 1
          i32.load8_u offset=53
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 1
            i32.const 3
            i32.store offset=44
            local.get 1
            i32.load8_u offset=52
            i32.eqz
            br_if 1 (;@3;)
            br 3 (;@1;)
          end
          local.get 1
          i32.const 4
          i32.store offset=44
        end
        local.get 1
        local.get 2
        i32.store offset=20
        local.get 1
        local.get 1
        i32.load offset=40
        i32.const 1
        i32.add
        i32.store offset=40
        local.get 1
        i32.load offset=36
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=24
        i32.const 2
        i32.ne
        br_if 1 (;@1;)
        local.get 1
        i32.const 1
        i32.store8 offset=54
        return
      end
      local.get 0
      i32.load offset=8
      local.tee 0
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      local.get 0
      i32.load
      i32.load offset=24
      call_indirect (type 9)
    end)
  ;; Function 11047
  ;; Public source: __cxxabiv1::__si_class_type_info::search_above_dst(__cxxabiv1::__dynamic_cast_info*, void const*, void const*, int, bool) const | match: exact
  ;; Initial table slot: 9353
  (func $fn_11047 (type 11) (param i32 i32 i32 i32 i32 i32)
    local.get 0
    local.get 1
    i32.load offset=8
    local.get 5
    call $fn_1249
    if  ;; label = @1
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      call $fn_3628
      return
    end
    local.get 0
    i32.load offset=8
    local.tee 0
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 0
    i32.load
    i32.load offset=20
    call_indirect (type 11))
  ;; Function 11048
  ;; Initial table slot: 9344
  (func $fn_11048 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 3
    global.set 0
    block  ;; label = @1
      block (result i32)  ;; label = @2
        i32.const 1
        local.get 0
        i32.load offset=4
        local.get 1
        i32.load offset=4
        i32.eq
        br_if 0 (;@2;)
        drop
        i32.const 0
        local.get 1
        i32.const 908172
        i32.const 908220
        call $fn_5902
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        drop
        local.get 2
        i32.load
        local.tee 4
        i32.eqz
        br_if 1 (;@1;)
        local.get 3
        i32.const 8
        i32.add
        i32.const 0
        i32.const 56
        memory.fill
        local.get 3
        i32.const 1
        i32.store8 offset=59
        local.get 3
        i32.const -1
        i32.store offset=16
        local.get 3
        local.get 0
        i32.store offset=12
        local.get 3
        local.get 1
        i32.store offset=4
        local.get 3
        i32.const 1
        i32.store offset=52
        local.get 1
        local.get 3
        i32.const 4
        i32.add
        local.get 4
        i32.const 1
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 6)
        local.get 3
        i32.load offset=28
        local.tee 0
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 2
          local.get 3
          i32.load offset=20
          i32.store
        end
        local.get 0
        i32.const 1
        i32.eq
      end
      local.get 3
      i32.const -64
      i32.sub
      global.set 0
      return
    end
    call $fn_237
    unreachable)
  ;; Function 11049
  ;; Public source: std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>::__throw_length_error[abi:nn190106]() const | match: likely
  ;; Initial table slot: 4
  (func $fn_11049 (type 25)
    call $fn_237
    unreachable)
  ;; Function 11050
  ;; Initial table slot: 9100
  (func $fn_11050 (type 0) (param i32)
    local.get 0
    call $fn_5907
    call $free)
  ;; Function 11051
  ;; Public source: std::__2::ctype<char>::do_narrow(char const*, char const*, char, char*) const | match: exact
  ;; Initial table slot: 9111
  (func $fn_11051 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    loop  ;; label = @1
      local.get 1
      local.get 2
      i32.eq
      i32.eqz
      if  ;; label = @2
        local.get 4
        local.get 3
        local.get 1
        i32.load8_s
        local.tee 0
        local.get 0
        i32.const 0
        i32.lt_s
        select
        i32.store8
        local.get 4
        i32.const 1
        i32.add
        local.set 4
        local.get 1
        i32.const 1
        i32.add
        local.set 1
        br 1 (;@1;)
      end
    end
    local.get 1)
  ;; Function 11052
  ;; Public source: std::__2::ctype<char>::do_narrow(char, char) const | match: exact
  ;; Initial table slot: 9110
  (func $fn_11052 (type 5) (param i32 i32 i32) (result i32)
    local.get 2
    local.get 1
    local.get 1
    i32.const 0
    i32.lt_s
    select)
  ;; Function 11053
  ;; Public source: std::__2::ctype<char>::do_widen(char const*, char const*, char*) const | match: exact
  ;; Initial table slot: 9109
  (func $fn_11053 (type 8) (param i32 i32 i32 i32) (result i32)
    loop  ;; label = @1
      local.get 1
      local.get 2
      i32.eq
      i32.eqz
      if  ;; label = @2
        local.get 3
        local.get 1
        i32.load8_u
        i32.store8
        local.get 3
        i32.const 1
        i32.add
        local.set 3
        local.get 1
        i32.const 1
        i32.add
        local.set 1
        br 1 (;@1;)
      end
    end
    local.get 1)
  ;; Function 11054
  ;; Public source: std::__2::ctype<char>::do_tolower(char*, char const*) const | match: exact
  ;; Initial table slot: 9107
  (func $fn_11054 (type 5) (param i32 i32 i32) (result i32)
    loop  ;; label = @1
      local.get 1
      local.get 2
      i32.eq
      i32.eqz
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load8_u
        local.tee 0
        local.get 0
        i32.const 32
        i32.or
        local.get 0
        i32.const 91
        i32.sub
        i32.const 255
        i32.and
        i32.const 230
        i32.lt_u
        select
        i32.store8
        local.get 1
        i32.const 1
        i32.add
        local.set 1
        br 1 (;@1;)
      end
    end
    local.get 1)
  ;; Function 11055
  ;; Public source: std::__2::ctype<char>::do_tolower(char) const | match: exact
  ;; Initial table slot: 9106
  (func $fn_11055 (type 3) (param i32 i32) (result i32)
    local.get 1
    local.get 1
    i32.const 32
    i32.or
    local.get 1
    i32.const 91
    i32.sub
    i32.const 255
    i32.and
    i32.const 230
    i32.lt_u
    select)
  ;; Function 11056
  ;; Public source: std::__2::ctype<char>::do_toupper(char*, char const*) const | match: exact
  ;; Initial table slot: 9105
  (func $fn_11056 (type 5) (param i32 i32 i32) (result i32)
    loop  ;; label = @1
      local.get 1
      local.get 2
      i32.eq
      i32.eqz
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load8_u
        local.tee 0
        local.get 0
        i32.const 95
        i32.and
        local.get 0
        i32.const 123
        i32.sub
        i32.const 255
        i32.and
        i32.const 230
        i32.lt_u
        select
        i32.store8
        local.get 1
        i32.const 1
        i32.add
        local.set 1
        br 1 (;@1;)
      end
    end
    local.get 1)
  ;; Function 11057
  ;; Public source: std::__2::ctype<char>::do_toupper(char) const | match: exact
  ;; Initial table slot: 9104
  (func $fn_11057 (type 3) (param i32 i32) (result i32)
    local.get 1
    local.get 1
    i32.const 95
    i32.and
    local.get 1
    i32.const 123
    i32.sub
    i32.const 255
    i32.and
    i32.const 230
    i32.lt_u
    select)
  ;; Function 11058
  ;; Public source: std::__2::ctype<char>::~ctype() | match: likely
  ;; Initial table slot: 9103
  (func $fn_11058 (type 0) (param i32)
    local.get 0
    call $fn_5908
    call $free)
  ;; Function 11059
  ;; Public source: std::__2::ctype<wchar_t>::do_narrow(wchar_t const*, wchar_t const*, char, char*) const | match: exact
  ;; Initial table slot: 9149
  (func $fn_11059 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    loop  ;; label = @1
      local.get 1
      local.get 2
      i32.eq
      i32.eqz
      if  ;; label = @2
        local.get 4
        local.get 1
        i32.load
        local.tee 0
        local.get 3
        local.get 0
        i32.const 128
        i32.lt_u
        select
        i32.store8
        local.get 4
        i32.const 1
        i32.add
        local.set 4
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        br 1 (;@1;)
      end
    end
    local.get 1)
  ;; Function 11060
  ;; Initial table slot: 9148
  (func $fn_11060 (type 5) (param i32 i32 i32) (result i32)
    local.get 1
    local.get 2
    local.get 1
    i32.const 128
    i32.lt_u
    select
    i32.extend8_s)
  ;; Function 11061
  ;; Public source: std::__2::ctype<wchar_t>::do_widen(char const*, char const*, wchar_t*) const | match: exact
  ;; Initial table slot: 9147
  (func $fn_11061 (type 8) (param i32 i32 i32 i32) (result i32)
    loop  ;; label = @1
      local.get 1
      local.get 2
      i32.eq
      i32.eqz
      if  ;; label = @2
        local.get 3
        local.get 1
        i32.load8_s
        i32.store
        local.get 3
        i32.const 4
        i32.add
        local.set 3
        local.get 1
        i32.const 1
        i32.add
        local.set 1
        br 1 (;@1;)
      end
    end
    local.get 1)
  ;; Function 11062
  ;; Public source: std::__2::ctype<wchar_t>::do_tolower(wchar_t*, wchar_t const*) const | match: exact
  ;; Initial table slot: 9145
  (func $fn_11062 (type 5) (param i32 i32 i32) (result i32)
    loop  ;; label = @1
      local.get 1
      local.get 2
      i32.eq
      i32.eqz
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        local.tee 0
        local.get 0
        i32.const 32
        i32.or
        local.get 0
        i32.const 91
        i32.sub
        i32.const -26
        i32.lt_u
        select
        i32.store
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        br 1 (;@1;)
      end
    end
    local.get 1)
  ;; Function 11063
  ;; Public source: std::__2::ctype<wchar_t>::do_tolower(wchar_t) const | match: exact
  ;; Initial table slot: 9144
  (func $fn_11063 (type 3) (param i32 i32) (result i32)
    local.get 1
    local.get 1
    i32.const 32
    i32.or
    local.get 1
    i32.const 91
    i32.sub
    i32.const -26
    i32.lt_u
    select)
  ;; Function 11064
  ;; Public source: std::__2::ctype<wchar_t>::do_toupper(wchar_t*, wchar_t const*) const | match: exact
  ;; Initial table slot: 9143
  (func $fn_11064 (type 5) (param i32 i32 i32) (result i32)
    loop  ;; label = @1
      local.get 1
      local.get 2
      i32.eq
      i32.eqz
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        local.tee 0
        local.get 0
        i32.const 95
        i32.and
        local.get 0
        i32.const 123
        i32.sub
        i32.const -26
        i32.lt_u
        select
        i32.store
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        br 1 (;@1;)
      end
    end
    local.get 1)
  ;; Function 11065
  ;; Public source: std::__2::ctype<wchar_t>::do_toupper(wchar_t) const | match: exact
  ;; Initial table slot: 9142
  (func $fn_11065 (type 3) (param i32 i32) (result i32)
    local.get 1
    local.get 1
    i32.const 95
    i32.and
    local.get 1
    i32.const 123
    i32.sub
    i32.const -26
    i32.lt_u
    select)
  ;; Function 11066
  ;; Initial table slot: 9141
  (func $fn_11066 (type 8) (param i32 i32 i32 i32) (result i32)
    loop  ;; label = @1
      block  ;; label = @2
        local.get 2
        local.get 3
        i32.eq
        br_if 0 (;@2;)
        local.get 2
        i32.load
        local.tee 0
        i32.const 127
        i32.gt_u
        br_if 0 (;@2;)
        local.get 0
        i32.const 2
        i32.shl
        i32.load offset=899856
        local.get 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const 4
        i32.add
        local.set 2
        br 1 (;@1;)
      end
    end
    local.get 2)
  ;; Function 11067
  ;; Initial table slot: 9140
  (func $fn_11067 (type 8) (param i32 i32 i32 i32) (result i32)
    loop  ;; label = @1
      block  ;; label = @2
        local.get 2
        local.get 3
        i32.eq
        br_if 0 (;@2;)
        local.get 2
        i32.load
        local.tee 0
        i32.const 127
        i32.le_u
        if  ;; label = @3
          local.get 0
          i32.const 2
          i32.shl
          i32.load offset=899856
          local.get 1
          i32.and
          br_if 1 (;@2;)
        end
        local.get 2
        i32.const 4
        i32.add
        local.set 2
        br 1 (;@1;)
      end
    end
    local.get 2)
  ;; Function 11068
  ;; Initial table slot: 9139
  (func $fn_11068 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32)
    loop  ;; label = @1
      local.get 1
      local.get 2
      i32.eq
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 0
        local.get 3
        local.get 1
        i32.load
        local.tee 4
        i32.const 127
        i32.le_u
        if (result i32)  ;; label = @3
          local.get 4
          i32.const 2
          i32.shl
          i32.load offset=899856
        else
          i32.const 0
        end
        i32.store
        local.get 3
        i32.const 4
        i32.add
        local.set 3
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        br 1 (;@1;)
      end
    end
    local.get 1)
  ;; Function 11069
  ;; Initial table slot: 9138
  (func $fn_11069 (type 5) (param i32 i32 i32) (result i32)
    i32.const 0
    local.set 0
    local.get 2
    i32.const 127
    i32.le_u
    if (result i32)  ;; label = @1
      local.get 2
      i32.const 2
      i32.shl
      i32.load offset=899856
      local.get 1
      i32.and
      i32.const 0
      i32.ne
    else
      i32.const 0
    end)
  ;; Function 11070
  ;; Initial table slot: 9156
  (func $fn_11070 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    local.get 3
    local.get 2
    i32.sub
    local.tee 0
    local.get 4
    local.get 0
    local.get 4
    i32.lt_u
    select)
  ;; Function 11071
  ;; Public source: std::__2::codecvt<wchar_t, char, __mbstate_t>::do_max_length() const | match: exact
  ;; Initial table slot: 9120
  (func $fn_11071 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=8
    local.tee 0
    i32.eqz
    if  ;; label = @1
      i32.const 1
      return
    end
    local.get 0
    call $fn_5910)
  ;; Function 11072
  ;; Public source: std::__2::codecvt<wchar_t, char, __mbstate_t>::do_length(__mbstate_t&, char const*, char const*, unsigned long) const | match: likely
  ;; Initial table slot: 9119
  (func $fn_11072 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    loop  ;; label = @1
      block  ;; label = @2
        local.get 4
        local.get 7
        i32.le_u
        br_if 0 (;@2;)
        local.get 2
        local.get 3
        i32.eq
        br_if 0 (;@2;)
        i32.const 1853172
        i32.load
        local.set 5
        local.get 0
        i32.load offset=8
        local.tee 6
        if  ;; label = @3
          i32.const 1853172
          i32.const 1871736
          local.get 6
          local.get 6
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
        local.set 5
        i32.const 0
        local.get 2
        local.get 3
        local.get 2
        i32.sub
        local.get 1
        call $via_make_webgl_gr_context_2706
        local.set 6
        local.get 5
        if  ;; label = @3
          i32.const 1853172
          i32.load
          drop
          local.get 5
          if  ;; label = @4
            i32.const 1853172
            i32.const 1871736
            local.get 5
            local.get 5
            i32.const -1
            i32.eq
            select
            i32.store
          end
        end
        i32.const 1
        local.set 5
        block  ;; label = @3
          block  ;; label = @4
            local.get 6
            i32.const 2
            i32.add
            br_table 2 (;@2;) 2 (;@2;) 1 (;@3;) 0 (;@4;)
          end
          local.get 6
          local.set 5
        end
        local.get 7
        i32.const 1
        i32.add
        local.set 7
        local.get 5
        local.get 8
        i32.add
        local.set 8
        local.get 2
        local.get 5
        i32.add
        local.set 2
        br 1 (;@1;)
      end
    end
    local.get 8)
  ;; Function 11073
  ;; Public source: std::__2::codecvt<wchar_t, char, __mbstate_t>::do_encoding() const | match: likely
  ;; Initial table slot: 9117
  (func $fn_11073 (type 1) (param i32) (result i32)
    (local i32 i32)
    i32.const 1853172
    i32.load
    local.set 1
    local.get 0
    i32.load offset=8
    local.tee 2
    if  ;; label = @1
      i32.const 1853172
      i32.const 1871736
      local.get 2
      local.get 2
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
    local.tee 1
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
    local.get 0
    i32.load offset=8
    local.tee 0
    i32.eqz
    if  ;; label = @1
      i32.const 1
      return
    end
    local.get 0
    call $fn_5910
    i32.const 1
    i32.eq)
  ;; Function 11074
  ;; Public source: std::__2::codecvt<wchar_t, char, __mbstate_t>::do_unshift(__mbstate_t&, char*, char*, char*&) const | match: likely
  ;; Initial table slot: 9116
  (func $fn_11074 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 4
    local.get 2
    i32.store
    i32.const 1
    local.set 1
    block  ;; label = @1
      local.get 5
      i32.const 12
      i32.add
      i32.const 0
      local.get 0
      i32.load offset=8
      call $fn_3630
      local.tee 0
      i32.const 0
      i32.le_s
      if  ;; label = @2
        i32.const 2
        local.set 1
        br 1 (;@1;)
      end
      local.get 0
      i32.const 1
      i32.sub
      local.tee 2
      local.get 3
      local.get 4
      i32.load
      i32.sub
      i32.gt_u
      br_if 0 (;@1;)
      local.get 5
      i32.const 12
      i32.add
      local.set 1
      loop (result i32)  ;; label = @2
        local.get 2
        if (result i32)  ;; label = @3
          local.get 1
          i32.load8_u
          local.set 0
          local.get 4
          local.get 4
          i32.load
          local.tee 3
          i32.const 1
          i32.add
          i32.store
          local.get 3
          local.get 0
          i32.store8
          local.get 2
          i32.const 1
          i32.sub
          local.set 2
          local.get 1
          i32.const 1
          i32.add
          local.set 1
          br 1 (;@2;)
        else
          i32.const 0
        end
      end
      local.set 1
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 11075
  ;; Public source: std::__2::codecvt<wchar_t, char, __mbstate_t>::do_in(__mbstate_t&, char const*, char const*, char const*&, wchar_t*, wchar_t*, wchar_t*&) const | match: likely
  ;; Initial table slot: 9115
  (func $fn_11075 (type 15) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 17
    global.set 0
    local.get 2
    local.set 9
    loop  ;; label = @1
      block  ;; label = @2
        local.get 3
        local.get 9
        i32.eq
        if  ;; label = @3
          local.get 3
          local.set 9
          br 1 (;@2;)
        end
        local.get 9
        i32.load8_u
        i32.eqz
        br_if 0 (;@2;)
        local.get 9
        i32.const 1
        i32.add
        local.set 9
        br 1 (;@1;)
      end
    end
    local.get 7
    local.get 5
    i32.store
    local.get 4
    local.get 2
    i32.store
    loop  ;; label = @1
      block  ;; label = @2
        block (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 2
            local.get 3
            i32.eq
            br_if 0 (;@4;)
            local.get 5
            local.get 6
            i32.eq
            br_if 0 (;@4;)
            local.get 17
            local.get 1
            i64.load align=4
            i64.store offset=8
            i32.const 1853172
            i32.load
            local.set 8
            local.get 0
            i32.load offset=8
            local.tee 10
            if  ;; label = @5
              i32.const 1853172
              i32.const 1871736
              local.get 10
              local.get 10
              i32.const -1
              i32.eq
              select
              i32.store
            end
            i32.const -1
            local.get 8
            local.get 8
            i32.const 1871736
            i32.eq
            select
            local.set 16
            local.get 9
            local.get 2
            i32.sub
            local.set 14
            i32.const 0
            local.set 10
            global.get 0
            i32.const 1040
            i32.sub
            local.tee 13
            global.set 0
            local.get 13
            local.get 4
            i32.load
            local.tee 8
            i32.store offset=12
            local.get 6
            local.get 5
            i32.sub
            i32.const 2
            i32.shr_s
            i32.const 256
            local.get 5
            select
            local.set 12
            local.get 5
            local.get 13
            i32.const 16
            i32.add
            local.get 5
            select
            local.set 15
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 8
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 12
                    i32.eqz
                    br_if 0 (;@8;)
                    loop  ;; label = @9
                      local.get 14
                      i32.const 2
                      i32.shr_u
                      local.set 11
                      block  ;; label = @10
                        local.get 14
                        i32.const 131
                        i32.gt_u
                        br_if 0 (;@10;)
                        local.get 11
                        local.get 12
                        i32.ge_u
                        br_if 0 (;@10;)
                        local.get 8
                        local.set 11
                        br 4 (;@6;)
                      end
                      local.get 15
                      local.get 13
                      i32.const 12
                      i32.add
                      local.get 11
                      local.get 12
                      local.get 11
                      local.get 12
                      i32.lt_u
                      select
                      local.get 1
                      call $fn_5940
                      local.set 18
                      local.get 13
                      i32.load offset=12
                      local.set 11
                      local.get 18
                      i32.const -1
                      i32.eq
                      if  ;; label = @10
                        i32.const 0
                        local.set 12
                        i32.const -1
                        local.set 10
                        br 3 (;@7;)
                      end
                      local.get 12
                      local.get 18
                      i32.const 0
                      local.get 15
                      local.get 13
                      i32.const 16
                      i32.add
                      i32.ne
                      select
                      local.tee 19
                      i32.sub
                      local.set 12
                      local.get 15
                      local.get 19
                      i32.const 2
                      i32.shl
                      i32.add
                      local.set 15
                      local.get 8
                      local.get 14
                      i32.add
                      local.get 11
                      i32.sub
                      i32.const 0
                      local.get 11
                      select
                      local.set 14
                      local.get 10
                      local.get 18
                      i32.add
                      local.set 10
                      local.get 11
                      i32.eqz
                      br_if 2 (;@7;)
                      local.get 11
                      local.set 8
                      local.get 12
                      br_if 0 (;@9;)
                    end
                    br 1 (;@7;)
                  end
                  local.get 8
                  local.set 11
                end
                local.get 11
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 12
              i32.eqz
              br_if 0 (;@5;)
              local.get 14
              i32.eqz
              br_if 0 (;@5;)
              local.get 10
              local.set 8
              loop  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 15
                    local.get 11
                    local.get 14
                    local.get 1
                    call $via_make_webgl_gr_context_2706
                    local.tee 10
                    i32.const 2
                    i32.add
                    i32.const 2
                    i32.le_u
                    if  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 10
                          i32.const 1
                          i32.add
                          br_table 6 (;@5;) 0 (;@11;) 1 (;@10;)
                        end
                        local.get 13
                        i32.const 0
                        i32.store offset=12
                        br 2 (;@8;)
                      end
                      local.get 1
                      i32.const 0
                      i32.store
                      br 1 (;@8;)
                    end
                    local.get 13
                    local.get 13
                    i32.load offset=12
                    local.get 10
                    i32.add
                    local.tee 11
                    i32.store offset=12
                    local.get 8
                    i32.const 1
                    i32.add
                    local.set 8
                    local.get 12
                    i32.const 1
                    i32.sub
                    local.tee 12
                    br_if 1 (;@7;)
                  end
                  local.get 8
                  local.set 10
                  br 2 (;@5;)
                end
                local.get 15
                i32.const 4
                i32.add
                local.set 15
                local.get 14
                local.get 10
                i32.sub
                local.set 14
                local.get 8
                local.set 10
                local.get 14
                br_if 0 (;@6;)
              end
            end
            local.get 5
            if  ;; label = @5
              local.get 4
              local.get 13
              i32.load offset=12
              i32.store
            end
            local.get 13
            i32.const 1040
            i32.add
            global.set 0
            local.get 10
            local.set 8
            local.get 16
            if  ;; label = @5
              i32.const 1853172
              i32.load
              drop
              local.get 16
              if  ;; label = @6
                i32.const 1853172
                i32.const 1871736
                local.get 16
                local.get 16
                i32.const -1
                i32.eq
                select
                i32.store
              end
            end
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 8
                    i32.const -1
                    i32.eq
                    if  ;; label = @9
                      loop  ;; label = @10
                        block  ;; label = @11
                          local.get 7
                          local.get 5
                          i32.store
                          local.get 2
                          local.get 4
                          i32.load
                          i32.eq
                          br_if 0 (;@11;)
                          i32.const 1
                          local.set 6
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 5
                                local.get 2
                                local.get 9
                                local.get 2
                                i32.sub
                                local.get 17
                                i32.const 8
                                i32.add
                                local.get 0
                                i32.load offset=8
                                call $fn_5912
                                local.tee 1
                                i32.const 2
                                i32.add
                                br_table 8 (;@6;) 0 (;@14;) 2 (;@12;) 1 (;@13;)
                              end
                              local.get 4
                              local.get 2
                              i32.store
                              br 5 (;@8;)
                            end
                            local.get 1
                            local.set 6
                          end
                          local.get 2
                          local.get 6
                          i32.add
                          local.set 2
                          local.get 7
                          i32.load
                          i32.const 4
                          i32.add
                          local.set 5
                          br 1 (;@10;)
                        end
                      end
                      local.get 4
                      local.get 2
                      i32.store
                      br 5 (;@4;)
                    end
                    local.get 7
                    local.get 7
                    i32.load
                    local.get 8
                    i32.const 2
                    i32.shl
                    i32.add
                    local.tee 5
                    i32.store
                    local.get 5
                    local.get 6
                    i32.eq
                    br_if 3 (;@5;)
                    local.get 4
                    i32.load
                    local.set 2
                    local.get 3
                    local.get 9
                    i32.eq
                    br_if 6 (;@2;)
                    local.get 5
                    local.get 2
                    i32.const 1
                    local.get 1
                    local.get 0
                    i32.load offset=8
                    call $fn_5912
                    i32.eqz
                    br_if 1 (;@7;)
                  end
                  i32.const 2
                  br 4 (;@3;)
                end
                local.get 7
                local.get 7
                i32.load
                i32.const 4
                i32.add
                local.tee 5
                i32.store
                local.get 4
                local.get 4
                i32.load
                i32.const 1
                i32.add
                local.tee 2
                i32.store
                local.get 2
                local.set 9
                loop  ;; label = @7
                  local.get 3
                  local.get 9
                  i32.eq
                  br_if 5 (;@2;)
                  local.get 9
                  i32.load8_u
                  i32.eqz
                  br_if 6 (;@1;)
                  local.get 9
                  i32.const 1
                  i32.add
                  local.set 9
                  br 0 (;@7;)
                end
                unreachable
              end
              local.get 4
              local.get 2
              i32.store
              i32.const 1
              br 2 (;@3;)
            end
            local.get 4
            i32.load
            local.set 2
          end
          local.get 2
          local.get 3
          i32.ne
        end
        local.get 17
        i32.const 16
        i32.add
        global.set 0
        return
      end
      local.get 3
      local.set 9
      br 0 (;@1;)
    end
    unreachable)
  ;; Function 11076
  ;; Public source: std::__2::codecvt<wchar_t, char, __mbstate_t>::do_out(__mbstate_t&, wchar_t const*, wchar_t const*, wchar_t const*&, char*, char*, char*&) const | match: likely
  ;; Initial table slot: 9114
  (func $fn_11076 (type 15) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 14
    global.set 0
    local.get 2
    local.set 1
    loop  ;; label = @1
      block  ;; label = @2
        local.get 1
        local.get 3
        i32.eq
        if  ;; label = @3
          local.get 3
          local.set 1
          br 1 (;@2;)
        end
        local.get 1
        i32.load
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        br 1 (;@1;)
      end
    end
    local.get 7
    local.get 5
    i32.store
    local.get 4
    local.get 2
    i32.store
    loop  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            local.get 3
            i32.eq
            br_if 0 (;@4;)
            local.get 5
            local.get 6
            i32.eq
            br_if 0 (;@4;)
            i32.const 1853172
            i32.load
            local.set 8
            local.get 0
            i32.load offset=8
            local.tee 9
            if  ;; label = @5
              i32.const 1853172
              i32.const 1871736
              local.get 9
              local.get 9
              i32.const -1
              i32.eq
              select
              i32.store
            end
            i32.const -1
            local.get 8
            local.get 8
            i32.const 1871736
            i32.eq
            select
            local.set 12
            local.get 1
            local.get 2
            i32.sub
            i32.const 2
            i32.shr_s
            local.set 15
            local.get 6
            local.get 5
            local.tee 8
            i32.sub
            local.set 10
            i32.const 0
            local.set 13
            global.get 0
            i32.const 16
            i32.sub
            local.tee 16
            global.set 0
            block  ;; label = @5
              local.get 4
              i32.load
              local.tee 9
              i32.eqz
              br_if 0 (;@5;)
              local.get 15
              i32.eqz
              br_if 0 (;@5;)
              local.get 10
              i32.const 0
              local.get 8
              select
              local.set 10
              loop  ;; label = @6
                local.get 16
                i32.const 12
                i32.add
                local.get 8
                local.get 10
                i32.const 4
                i32.lt_u
                select
                local.get 9
                i32.load
                call $fn_2704
                local.tee 11
                i32.const -1
                i32.eq
                if  ;; label = @7
                  i32.const -1
                  local.set 13
                  br 2 (;@5;)
                end
                local.get 8
                if (result i32)  ;; label = @7
                  local.get 10
                  i32.const 3
                  i32.le_u
                  if  ;; label = @8
                    local.get 10
                    local.get 11
                    i32.lt_u
                    br_if 3 (;@5;)
                    local.get 8
                    local.get 16
                    i32.const 12
                    i32.add
                    local.get 11
                    call $fn_1063
                  end
                  local.get 10
                  local.get 11
                  i32.sub
                  local.set 10
                  local.get 8
                  local.get 11
                  i32.add
                else
                  i32.const 0
                end
                local.set 8
                local.get 9
                i32.load
                i32.eqz
                if  ;; label = @7
                  i32.const 0
                  local.set 9
                  br 2 (;@5;)
                end
                local.get 11
                local.get 13
                i32.add
                local.set 13
                local.get 9
                i32.const 4
                i32.add
                local.set 9
                local.get 15
                i32.const 1
                i32.sub
                local.tee 15
                br_if 0 (;@6;)
              end
            end
            local.get 8
            if  ;; label = @5
              local.get 4
              local.get 9
              i32.store
            end
            local.get 16
            i32.const 16
            i32.add
            global.set 0
            local.get 13
            local.set 9
            local.get 12
            if  ;; label = @5
              i32.const 1853172
              i32.load
              drop
              local.get 12
              if  ;; label = @6
                i32.const 1853172
                i32.const 1871736
                local.get 12
                local.get 12
                i32.const -1
                i32.eq
                select
                i32.store
              end
            end
            i32.const 1
            local.set 8
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 9
                      i32.const 1
                      i32.add
                      br_table 0 (;@9;) 6 (;@3;) 1 (;@8;)
                    end
                    local.get 7
                    local.get 5
                    i32.store
                    loop  ;; label = @9
                      block  ;; label = @10
                        local.get 2
                        local.get 4
                        i32.load
                        i32.eq
                        br_if 0 (;@10;)
                        local.get 5
                        local.get 2
                        i32.load
                        local.get 0
                        i32.load offset=8
                        call $fn_3630
                        local.tee 1
                        i32.const -1
                        i32.eq
                        br_if 0 (;@10;)
                        local.get 7
                        local.get 7
                        i32.load
                        local.get 1
                        i32.add
                        local.tee 5
                        i32.store
                        local.get 2
                        i32.const 4
                        i32.add
                        local.set 2
                        br 1 (;@9;)
                      end
                    end
                    local.get 4
                    local.get 2
                    i32.store
                    br 1 (;@7;)
                  end
                  local.get 7
                  local.get 7
                  i32.load
                  local.get 9
                  i32.add
                  local.tee 5
                  i32.store
                  local.get 5
                  local.get 6
                  i32.eq
                  br_if 2 (;@5;)
                  local.get 1
                  local.get 3
                  i32.eq
                  if  ;; label = @8
                    local.get 4
                    i32.load
                    local.set 2
                    local.get 3
                    local.set 1
                    br 7 (;@1;)
                  end
                  local.get 14
                  i32.const 12
                  i32.add
                  i32.const 0
                  local.get 0
                  i32.load offset=8
                  call $fn_3630
                  local.tee 1
                  i32.const -1
                  i32.ne
                  br_if 1 (;@6;)
                end
                i32.const 2
                local.set 8
                br 3 (;@3;)
              end
              local.get 14
              i32.const 12
              i32.add
              local.set 2
              local.get 6
              local.get 7
              i32.load
              i32.sub
              local.get 1
              i32.lt_u
              br_if 2 (;@3;)
              loop  ;; label = @6
                local.get 1
                if  ;; label = @7
                  local.get 2
                  i32.load8_u
                  local.set 5
                  local.get 7
                  local.get 7
                  i32.load
                  local.tee 8
                  i32.const 1
                  i32.add
                  i32.store
                  local.get 8
                  local.get 5
                  i32.store8
                  local.get 1
                  i32.const 1
                  i32.sub
                  local.set 1
                  local.get 2
                  i32.const 1
                  i32.add
                  local.set 2
                  br 1 (;@6;)
                end
              end
              local.get 4
              local.get 4
              i32.load
              i32.const 4
              i32.add
              local.tee 2
              i32.store
              local.get 2
              local.set 1
              loop  ;; label = @6
                local.get 1
                local.get 3
                i32.eq
                if  ;; label = @7
                  local.get 3
                  local.set 1
                  br 5 (;@2;)
                end
                local.get 1
                i32.load
                i32.eqz
                br_if 4 (;@2;)
                local.get 1
                i32.const 4
                i32.add
                local.set 1
                br 0 (;@6;)
              end
              unreachable
            end
            local.get 4
            i32.load
            local.set 2
          end
          local.get 2
          local.get 3
          i32.ne
          local.set 8
        end
        local.get 14
        i32.const 16
        i32.add
        global.set 0
        local.get 8
        return
      end
      local.get 7
      i32.load
      local.set 5
      br 0 (;@1;)
    end
    unreachable)
  ;; Function 11077
  ;; Public source: std::__2::codecvt<wchar_t, char, __mbstate_t>::~codecvt() | match: likely
  ;; Initial table slot: 9113
  (func $fn_11077 (type 0) (param i32)
    local.get 0
    call $fn_5913
    call $free)
  ;; Function 11078
  ;; Public source: std::__2::numpunct<char>::do_falsename() const | match: likely
  ;; Initial table slot: 9127
  (func $fn_11078 (type 2) (param i32 i32)
    local.get 0
    i32.const 59127
    call $fn_2142)
  ;; Function 11079
  ;; Public source: std::__2::numpunct<char>::do_truename() const | match: likely
  ;; Initial table slot: 9126
  (func $fn_11079 (type 2) (param i32 i32)
    local.get 0
    i32.const 58527
    call $fn_2142)
  ;; Function 11080
  ;; Public source: std::__2::numpunct<char>::do_grouping() const | match: exact
  ;; Initial table slot: 9125
  (func $fn_11080 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    i32.const 12
    i32.add
    call $fn_2687)
  ;; Function 11081
  ;; Public source: std::__2::numpunct<char>::do_thousands_sep() const | match: exact
  ;; Initial table slot: 9124
  (func $fn_11081 (type 1) (param i32) (result i32)
    local.get 0
    i32.load8_s offset=9)
  ;; Function 11082
  ;; Public source: std::__2::numpunct<char>::do_decimal_point() const | match: exact
  ;; Initial table slot: 9123
  (func $fn_11082 (type 1) (param i32) (result i32)
    local.get 0
    i32.load8_s offset=8)
  ;; Function 11083
  ;; Public source: std::__2::numpunct<char>::~numpunct() | match: exact
  ;; Initial table slot: 9122
  (func $fn_11083 (type 0) (param i32)
    local.get 0
    call $fn_5920
    call $free)
  ;; Function 11084
  ;; Public source: std::__2::__function::__func<SkRasterPipeline::compile() const::$_1, std::__2::allocator<SkRasterPipeline::compile() const::$_1>, void (unsigned long, unsigned long, unsigned long, unsigned long)>::operator()(unsigned long&&, unsigned long&&, unsigned long&&, unsigned long&&) | src/core/SkRasterPipeline.cpp | match: likely
  ;; Initial table slot: 855
  (func $fn_11084 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 3
    i32.load
    local.set 3
    local.get 1
    i32.load
    local.set 1
    local.get 4
    i32.load
    local.set 4
    local.get 2
    i32.load
    local.set 2
    local.get 0
    i32.load offset=8
    local.set 6
    local.get 0
    i32.load offset=4
    local.set 7
    local.get 5
    local.get 0
    i64.load offset=12 align=4
    local.tee 8
    i64.store offset=8 align=4
    local.get 0
    i32.load offset=20
    local.set 0
    local.get 5
    local.get 8
    i64.store
    local.get 1
    local.get 2
    local.get 1
    local.get 3
    i32.add
    local.get 2
    local.get 4
    i32.add
    local.get 6
    local.get 5
    local.get 0
    local.get 7
    call_indirect (type 13)
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 11085
  ;; Public source: std::__2::numpunct<wchar_t>::do_falsename() const | match: exact
  ;; Initial table slot: 9134
  (func $fn_11085 (type 2) (param i32 i32)
    local.get 0
    i32.const 901028
    call $fn_1813)
  ;; Function 11086
  ;; Public source: std::__2::numpunct<wchar_t>::do_truename() const | match: exact
  ;; Initial table slot: 9133
  (func $fn_11086 (type 2) (param i32 i32)
    local.get 0
    i32.const 901008
    call $fn_1813)
  ;; Function 11087
  ;; Public source: std::__2::numpunct<wchar_t>::do_grouping() const | match: exact
  ;; Initial table slot: 9132
  (func $fn_11087 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    i32.const 16
    i32.add
    call $fn_2687)
  ;; Function 11088
  ;; Public source: std::__2::numpunct<wchar_t>::~numpunct() | match: exact
  ;; Initial table slot: 9129
  (func $fn_11088 (type 0) (param i32)
    local.get 0
    call $fn_5921
    call $free)
  ;; Function 11089
  ;; Public source: std::__2::__time_get_c_storage<char>::__X() const | match: exact
  ;; Initial table slot: 9257
  (func $fn_11089 (type 1) (param i32) (result i32)
    i32.const 1872245
    i32.load8_u
    i32.eqz
    if  ;; label = @1
      i32.const 1872245
      i32.const 1
      i32.store8
    end
    i32.const 1853160)
  ;; Function 11090
  ;; Public source: std::__2::__time_get_c_storage<char>::__x() const | match: exact
  ;; Initial table slot: 9256
  (func $fn_11090 (type 1) (param i32) (result i32)
    i32.const 1872229
    i32.load8_u
    i32.eqz
    if  ;; label = @1
      i32.const 1872229
      i32.const 1
      i32.store8
    end
    i32.const 1853148)
  ;; Function 11091
  ;; Initial table slot: 9255
  (func $fn_11091 (type 1) (param i32) (result i32)
    i32.const 1872308
    i32.load8_u
    i32.eqz
    if  ;; label = @1
      i32.const 1872296
      i32.const 46230
      call $fn_2142
      i32.const 1872308
      i32.const 1
      i32.store8
    end
    i32.const 1872296)
  ;; Function 11092
  ;; Public source: std::__2::__time_get_c_storage<char>::__c() const | match: likely
  ;; Initial table slot: 9254
  (func $fn_11092 (type 1) (param i32) (result i32)
    i32.const 1872276
    i32.load8_u
    i32.eqz
    if  ;; label = @1
      i32.const 1872264
      i32.const 70653
      call $fn_2142
      i32.const 1872276
      i32.const 1
      i32.store8
    end
    i32.const 1872264)
  ;; Function 11093
  ;; Public source: std::__2::__function::__func<SkRasterPipeline::compile() const::$_1, std::__2::allocator<SkRasterPipeline::compile() const::$_1>, void (unsigned long, unsigned long, unsigned long, unsigned long)>::__clone(std::__2::__function::__base<void (unsigned long, unsigned long, unsigned long, unsigned long)>*) const | src/core/SkRasterPipeline.cpp | match: likely
  ;; Initial table slot: 852
  (func $fn_11093 (type 2) (param i32 i32)
    local.get 1
    i32.const 912476
    i32.store
    local.get 1
    local.get 0
    v128.load offset=4 align=4
    v128.store offset=4 align=4
    local.get 1
    local.get 0
    i32.load offset=20
    i32.store offset=20)
  ;; Function 11094
  ;; Public source: std::__2::__time_get_c_storage<char>::__am_pm() const | match: exact
  ;; Initial table slot: 9253
  (func $fn_11094 (type 1) (param i32) (result i32)
    i32.const 1872220
    i32.load8_u
    if  ;; label = @1
      i32.const 1872216
      i32.load
      return
    end
    i32.const 1873320
    i32.load8_u
    i32.eqz
    if  ;; label = @1
      i32.const 1873320
      i32.const 1
      i32.store8
    end
    i32.const 1873296
    i32.const 76099
    call $fn_424
    i32.const 1873308
    i32.const 75994
    call $fn_424
    i32.const 1872220
    i32.const 1
    i32.store8
    i32.const 1872216
    i32.const 1873296
    i32.store
    i32.const 1873296)
  ;; Function 11095
  ;; Public source: std::__2::__time_get_c_storage<char>::__months() const | match: exact
  ;; Initial table slot: 9252
  (func $fn_11095 (type 1) (param i32) (result i32)
    i32.const 1872204
    i32.load8_u
    if  ;; label = @1
      i32.const 1872200
      i32.load
      return
    end
    i32.const 1872976
    i32.load8_u
    i32.eqz
    if  ;; label = @1
      i32.const 1872976
      i32.const 1
      i32.store8
    end
    i32.const 1872688
    i32.const 25002
    call $fn_424
    i32.const 1872700
    i32.const 24993
    call $fn_424
    i32.const 1872712
    i32.const 55743
    call $fn_424
    i32.const 1872724
    i32.const 51834
    call $fn_424
    i32.const 1872736
    i32.const 25531
    call $fn_424
    i32.const 1872748
    i32.const 60301
    call $fn_424
    i32.const 1872760
    i32.const 25071
    call $fn_424
    i32.const 1872772
    i32.const 28807
    call $fn_424
    i32.const 1872784
    i32.const 42456
    call $fn_424
    i32.const 1872796
    i32.const 42334
    call $fn_424
    i32.const 1872808
    i32.const 42447
    call $fn_424
    i32.const 1872820
    i32.const 42466
    call $fn_424
    i32.const 1872832
    i32.const 49766
    call $fn_424
    i32.const 1872844
    i32.const 69298
    call $fn_424
    i32.const 1872856
    i32.const 42704
    call $fn_424
    i32.const 1872868
    i32.const 38450
    call $fn_424
    i32.const 1872880
    i32.const 25531
    call $fn_424
    i32.const 1872892
    i32.const 46925
    call $fn_424
    i32.const 1872904
    i32.const 50579
    call $fn_424
    i32.const 1872916
    i32.const 57058
    call $fn_424
    i32.const 1872928
    i32.const 45558
    call $fn_424
    i32.const 1872940
    i32.const 31933
    call $fn_424
    i32.const 1872952
    i32.const 27338
    call $fn_424
    i32.const 1872964
    i32.const 68983
    call $fn_424
    i32.const 1872204
    i32.const 1
    i32.store8
    i32.const 1872200
    i32.const 1872688
    i32.store
    i32.const 1872688)
  ;; Function 11096
  ;; Public source: std::__2::__time_get_c_storage<char>::__weeks() const | match: exact
  ;; Initial table slot: 9251
  (func $fn_11096 (type 1) (param i32) (result i32)
    i32.const 1872188
    i32.load8_u
    if  ;; label = @1
      i32.const 1872184
      i32.load
      return
    end
    i32.const 1872504
    i32.load8_u
    i32.eqz
    if  ;; label = @1
      i32.const 1872504
      i32.const 1
      i32.store8
    end
    i32.const 1872336
    i32.const 25506
    call $fn_424
    i32.const 1872348
    i32.const 25513
    call $fn_424
    i32.const 1872360
    i32.const 25479
    call $fn_424
    i32.const 1872372
    i32.const 25487
    call $fn_424
    i32.const 1872384
    i32.const 25470
    call $fn_424
    i32.const 1872396
    i32.const 25520
    call $fn_424
    i32.const 1872408
    i32.const 25497
    call $fn_424
    i32.const 1872420
    i32.const 46921
    call $fn_424
    i32.const 1872432
    i32.const 49162
    call $fn_424
    i32.const 1872444
    i32.const 58653
    call $fn_424
    i32.const 1872456
    i32.const 66476
    call $fn_424
    i32.const 1872468
    i32.const 27529
    call $fn_424
    i32.const 1872480
    i32.const 53970
    call $fn_424
    i32.const 1872492
    i32.const 32210
    call $fn_424
    i32.const 1872188
    i32.const 1
    i32.store8
    i32.const 1872184
    i32.const 1872336
    i32.store
    i32.const 1872336)
  ;; Function 11097
  ;; Initial table slot: 9273
  (func $fn_11097 (type 1) (param i32) (result i32)
    i32.const 1872260
    i32.load8_u
    i32.eqz
    if  ;; label = @1
      i32.const 1872248
      i32.const 901088
      call $fn_1813
      i32.const 1872260
      i32.const 1
      i32.store8
    end
    i32.const 1872248)
  ;; Function 11098
  ;; Initial table slot: 9272
  (func $fn_11098 (type 1) (param i32) (result i32)
    i32.const 1872244
    i32.load8_u
    i32.eqz
    if  ;; label = @1
      i32.const 1872232
      i32.const 901052
      call $fn_1813
      i32.const 1872244
      i32.const 1
      i32.store8
    end
    i32.const 1872232)
  ;; Function 11099
  ;; Initial table slot: 9271
  (func $fn_11099 (type 1) (param i32) (result i32)
    i32.const 1872324
    i32.load8_u
    i32.eqz
    if  ;; label = @1
      i32.const 1872312
      i32.const 901208
      call $fn_1813
      i32.const 1872324
      i32.const 1
      i32.store8
    end
    i32.const 1872312)

  ;; Function 2900
  ;; Public source: _solve(Triple, Triple, hb_vector_t<hb_pair_t<double, Triple>, false>&, bool) | third_party/externals/harfbuzz/src/hb-subset-instancer-solver.cc | match: exact
  (func $fn_2900 (type 6) (param i32 i32 i32 i32)
    (local f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 i32 i32 i32)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 14
    global.set 0
    local.get 2
    i32.load
    local.tee 15
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 2
      local.get 15
      i32.const -1
      i32.xor
      i32.store
    end
    local.get 2
    i32.const 0
    call $fn_805
    if  ;; label = @1
      local.get 2
      i32.const 0
      i32.store offset=4
    end
    local.get 0
    f64.load offset=16
    local.set 8
    local.get 0
    f64.load
    local.set 6
    local.get 1
    f64.load offset=16
    local.set 7
    local.get 1
    f64.load
    local.set 9
    block  ;; label = @1
      local.get 1
      f64.load offset=8
      local.tee 5
      local.get 0
      f64.load offset=8
      local.tee 4
      f64.gt
      if  ;; label = @2
        local.get 14
        local.get 4
        f64.neg
        f64.store offset=128
        local.get 14
        local.get 6
        f64.neg
        f64.store offset=136
        local.get 14
        local.get 5
        f64.neg
        f64.store offset=104
        local.get 14
        local.get 9
        f64.neg
        f64.store offset=112
        local.get 14
        local.get 14
        i64.load offset=128
        i64.store offset=32
        local.get 14
        local.get 14
        i64.load offset=136
        i64.store offset=40
        local.get 14
        local.get 14
        i64.load offset=104
        i64.store offset=8
        local.get 14
        local.get 14
        i64.load offset=112
        i64.store offset=16
        local.get 14
        local.get 8
        f64.neg
        f64.store offset=120
        local.get 14
        local.get 7
        f64.neg
        f64.store offset=96
        local.get 14
        local.get 14
        i64.load offset=120
        i64.store offset=24
        local.get 14
        local.get 14
        i64.load offset=96
        i64.store
        local.get 14
        i32.const 24
        i32.add
        local.get 14
        local.get 2
        local.get 3
        i32.const 1
        i32.xor
        call $fn_2900
        local.get 2
        i32.load offset=4
        local.tee 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=8
        local.tee 0
        local.set 2
        local.get 1
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 0
          f64.load offset=24
          local.set 4
          local.get 0
          local.get 0
          f64.load offset=8
          f64.neg
          f64.store offset=24
          local.get 0
          local.get 0
          f64.load offset=16
          f64.neg
          f64.store offset=16
          local.get 0
          local.get 4
          f64.neg
          f64.store offset=8
          local.get 0
          i32.const 32
          i32.add
          local.set 2
        end
        local.get 1
        i32.const 134217727
        i32.and
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        local.get 0
        local.get 1
        i32.const 5
        i32.shl
        i32.add
        local.set 0
        loop  ;; label = @3
          local.get 2
          f64.load offset=24
          local.set 4
          local.get 2
          local.get 2
          f64.load offset=8
          f64.neg
          f64.store offset=24
          local.get 2
          local.get 2
          f64.load offset=16
          f64.neg
          f64.store offset=16
          local.get 2
          local.get 4
          f64.neg
          f64.store offset=8
          local.get 2
          f64.load offset=56
          local.set 4
          local.get 2
          local.get 2
          f64.load offset=40
          f64.neg
          f64.store offset=56
          local.get 2
          local.get 2
          f64.load offset=48
          f64.neg
          f64.store offset=48
          local.get 2
          local.get 4
          f64.neg
          f64.store offset=40
          local.get 2
          i32.const -64
          i32.sub
          local.tee 2
          local.get 0
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 6
      local.get 7
      f64.ge
      local.tee 15
      local.get 4
      local.get 7
      f64.gt
      local.tee 16
      i32.and
      br_if 0 (;@1;)
      local.get 4
      local.get 6
      f64.lt
      local.get 4
      local.get 8
      f64.gt
      i32.or
      local.set 3
      local.get 16
      if  ;; label = @2
        f64.const 0x1p+0 (;=1;)
        local.set 5
        block  ;; label = @3
          local.get 3
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 4
            f64.const 0x0p+0 (;=0;)
            f64.eq
            local.tee 3
            br_if 0 (;@4;)
            local.get 6
            f64.const 0x0p+0 (;=0;)
            f64.lt
            i32.eqz
            br_if 0 (;@4;)
            local.get 8
            f64.const 0x0p+0 (;=0;)
            f64.gt
            br_if 1 (;@3;)
          end
          local.get 3
          br_if 0 (;@3;)
          local.get 4
          local.get 7
          f64.eq
          br_if 0 (;@3;)
          f64.const 0x0p+0 (;=0;)
          local.set 5
          local.get 15
          br_if 0 (;@3;)
          local.get 7
          local.get 8
          f64.ge
          br_if 0 (;@3;)
          local.get 7
          local.get 6
          f64.sub
          local.get 4
          local.get 6
          f64.sub
          f64.div
          local.set 5
        end
        local.get 0
        i32.const 16
        i32.add
        local.get 7
        f64.store
        local.get 0
        local.get 7
        f64.store offset=8
        local.get 14
        local.get 0
        i64.load offset=16
        i64.store offset=88
        local.get 14
        local.get 0
        v128.load align=8
        v128.store offset=72 align=8
        local.get 14
        local.get 1
        v128.load offset=8 align=8
        v128.store offset=56 align=8
        local.get 14
        local.get 1
        i64.load
        i64.store offset=48
        i32.const 0
        local.set 0
        local.get 14
        i32.const 72
        i32.add
        local.get 14
        i32.const 48
        i32.add
        local.get 2
        i32.const 0
        call $fn_2900
        local.get 2
        i32.load offset=4
        local.tee 3
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=8
        local.tee 1
        local.set 2
        local.get 3
        i32.const 7
        i32.and
        local.tee 15
        if  ;; label = @3
          loop  ;; label = @4
            local.get 2
            local.get 5
            local.get 2
            f64.load
            f64.mul
            f64.store
            local.get 2
            i32.const 32
            i32.add
            local.set 2
            local.get 0
            i32.const 1
            i32.add
            local.tee 0
            local.get 15
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 3
        i32.const 1
        i32.sub
        i32.const 134217727
        i32.and
        i32.const 7
        i32.lt_u
        br_if 1 (;@1;)
        local.get 1
        local.get 3
        i32.const 5
        i32.shl
        i32.add
        local.set 0
        loop  ;; label = @3
          local.get 2
          local.get 5
          local.get 2
          f64.load
          f64.mul
          f64.store
          local.get 2
          local.get 5
          local.get 2
          f64.load offset=32
          f64.mul
          f64.store offset=32
          local.get 2
          local.get 5
          local.get 2
          f64.load offset=64
          f64.mul
          f64.store offset=64
          local.get 2
          local.get 5
          local.get 2
          f64.load offset=96
          f64.mul
          f64.store offset=96
          local.get 2
          local.get 5
          local.get 2
          f64.load offset=128
          f64.mul
          f64.store offset=128
          local.get 2
          local.get 5
          local.get 2
          f64.load offset=160
          f64.mul
          f64.store offset=160
          local.get 2
          local.get 5
          local.get 2
          f64.load offset=192
          f64.mul
          f64.store offset=192
          local.get 2
          local.get 5
          local.get 2
          f64.load offset=224
          f64.mul
          f64.store offset=224
          local.get 2
          i32.const 256
          i32.add
          local.tee 2
          local.get 0
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      f64.const 0x1p+0 (;=1;)
      local.set 10
      block  ;; label = @2
        local.get 3
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 4
          f64.const 0x0p+0 (;=0;)
          f64.eq
          local.tee 0
          br_if 0 (;@3;)
          local.get 6
          f64.const 0x0p+0 (;=0;)
          f64.lt
          i32.eqz
          br_if 0 (;@3;)
          local.get 8
          f64.const 0x0p+0 (;=0;)
          f64.gt
          br_if 1 (;@2;)
        end
        local.get 0
        br_if 0 (;@2;)
        local.get 4
        local.get 5
        f64.eq
        br_if 0 (;@2;)
        f64.const 0x0p+0 (;=0;)
        local.set 10
        local.get 5
        local.get 6
        f64.le
        br_if 0 (;@2;)
        local.get 5
        local.get 8
        f64.ge
        br_if 0 (;@2;)
        local.get 4
        local.get 5
        f64.gt
        if  ;; label = @3
          local.get 5
          local.get 6
          f64.sub
          local.get 4
          local.get 6
          f64.sub
          f64.div
          local.set 10
          br 1 (;@2;)
        end
        local.get 8
        local.get 5
        f64.sub
        local.get 8
        local.get 4
        f64.sub
        f64.div
        local.set 10
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load offset=4
          local.tee 0
          local.get 2
          i32.load
          i32.ge_s
          if  ;; label = @4
            local.get 2
            local.get 0
            i32.const 1
            i32.add
            call $fn_805
            i32.eqz
            br_if 1 (;@3;)
            local.get 2
            i32.load offset=4
            local.set 0
          end
          local.get 2
          local.get 0
          i32.const 1
          i32.add
          i32.store offset=4
          local.get 2
          i32.load offset=8
          local.get 0
          i32.const 5
          i32.shl
          i32.add
          local.tee 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=8 align=8
          local.get 0
          local.get 10
          f64.store
          local.get 0
          i64.const 0
          i64.store offset=24
          br 1 (;@2;)
        end
        i32.const 1858944
        i32.const 810032
        v128.load
        v128.store
        i32.const 1858960
        i32.const 810048
        v128.load
        v128.store
      end
      f64.const 0x1p+0 (;=1;)
      local.set 11
      block  ;; label = @2
        local.get 3
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 4
          f64.const 0x0p+0 (;=0;)
          f64.eq
          local.tee 0
          br_if 0 (;@3;)
          local.get 6
          f64.const 0x0p+0 (;=0;)
          f64.lt
          i32.eqz
          br_if 0 (;@3;)
          local.get 8
          f64.const 0x0p+0 (;=0;)
          f64.gt
          br_if 1 (;@2;)
        end
        local.get 0
        br_if 0 (;@2;)
        local.get 4
        local.get 7
        f64.eq
        br_if 0 (;@2;)
        f64.const 0x0p+0 (;=0;)
        local.set 11
        local.get 15
        br_if 0 (;@2;)
        local.get 7
        local.get 8
        f64.ge
        br_if 0 (;@2;)
        local.get 8
        local.get 7
        f64.sub
        local.get 8
        local.get 4
        f64.sub
        f64.div
        local.set 11
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 10
                local.get 11
                f64.ge
                if  ;; label = @7
                  local.get 4
                  local.get 8
                  local.get 4
                  f64.sub
                  f64.const 0x1p+0 (;=1;)
                  local.get 10
                  f64.sub
                  local.tee 12
                  f64.mul
                  f64.add
                  local.set 13
                  local.get 2
                  i32.load offset=4
                  local.tee 0
                  local.get 2
                  i32.load
                  i32.ge_s
                  if  ;; label = @8
                    local.get 2
                    local.get 0
                    i32.const 1
                    i32.add
                    call $fn_805
                    i32.eqz
                    br_if 2 (;@6;)
                    local.get 2
                    i32.load offset=4
                    local.set 0
                  end
                  local.get 2
                  local.get 0
                  i32.const 1
                  i32.add
                  i32.store offset=4
                  local.get 2
                  i32.load offset=8
                  local.get 0
                  i32.const 5
                  i32.shl
                  i32.add
                  local.tee 0
                  local.get 13
                  f64.store offset=24
                  local.get 0
                  local.get 4
                  f64.store offset=16
                  local.get 0
                  local.get 6
                  local.get 5
                  local.get 5
                  local.get 6
                  f64.le
                  select
                  f64.store offset=8
                  local.get 0
                  local.get 12
                  f64.store
                  br 4 (;@3;)
                end
                local.get 2
                i32.load offset=4
                local.tee 0
                local.get 2
                i32.load
                i32.ge_s
                if  ;; label = @7
                  local.get 2
                  local.get 0
                  i32.const 1
                  i32.add
                  call $fn_805
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 2
                  i32.load offset=4
                  local.set 0
                end
                local.get 2
                local.get 0
                i32.const 1
                i32.add
                i32.store offset=4
                local.get 2
                i32.load offset=8
                local.get 0
                i32.const 5
                i32.shl
                i32.add
                local.tee 0
                local.get 7
                f64.store offset=24
                local.get 0
                local.get 4
                f64.store offset=16
                local.get 0
                local.get 5
                local.get 6
                local.get 5
                local.get 6
                f64.ge
                select
                f64.store offset=8
                local.get 0
                f64.const 0x1p+0 (;=1;)
                local.get 10
                f64.sub
                f64.store
                br 2 (;@4;)
              end
              i32.const 1858944
              i32.const 810032
              v128.load
              v128.store
              i32.const 1858960
              i32.const 810048
              v128.load
              v128.store
              br 2 (;@3;)
            end
            i32.const 1858944
            i32.const 810032
            v128.load
            v128.store
            i32.const 1858960
            i32.const 810048
            v128.load
            v128.store
          end
          local.get 4
          local.get 7
          f64.lt
          i32.eqz
          br_if 1 (;@2;)
          block  ;; label = @4
            local.get 2
            i32.load offset=4
            local.tee 0
            local.get 2
            i32.load
            i32.ge_s
            if  ;; label = @5
              local.get 2
              local.get 0
              i32.const 1
              i32.add
              call $fn_805
              i32.eqz
              br_if 1 (;@4;)
              local.get 2
              i32.load offset=4
              local.set 0
            end
            local.get 2
            local.get 0
            i32.const 1
            i32.add
            i32.store offset=4
            local.get 2
            i32.load offset=8
            local.get 0
            i32.const 5
            i32.shl
            i32.add
            local.tee 0
            local.get 7
            f64.store offset=24
            local.get 0
            local.get 7
            f64.store offset=16
            local.get 0
            local.get 4
            f64.store offset=8
            local.get 0
            local.get 11
            local.get 10
            f64.sub
            f64.store
            br 2 (;@2;)
          end
          i32.const 1858944
          i32.const 810032
          v128.load
          v128.store
          i32.const 1858960
          i32.const 810048
          v128.load
          v128.store
          br 1 (;@2;)
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 7
              local.get 8
              f64.le
              if  ;; label = @6
                local.get 2
                i32.load offset=4
                local.tee 0
                local.get 2
                i32.load
                i32.ge_s
                if  ;; label = @7
                  local.get 2
                  local.get 0
                  i32.const 1
                  i32.add
                  call $fn_805
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 2
                  i32.load offset=4
                  local.set 0
                end
                local.get 2
                local.get 0
                i32.const 1
                i32.add
                i32.store offset=4
                local.get 2
                i32.load offset=8
                local.get 0
                i32.const 5
                i32.shl
                i32.add
                local.tee 0
                local.get 7
                f64.store offset=24
                local.get 0
                local.get 7
                f64.store offset=16
                local.get 0
                local.get 13
                f64.store offset=8
                local.get 0
                local.get 11
                local.get 10
                f64.sub
                f64.store
                br 4 (;@2;)
              end
              local.get 8
              f64.const 0x1p-14 (;=6.10352e-05;)
              f64.add
              local.get 8
              local.get 5
              local.get 8
              f64.eq
              select
              local.set 11
              f64.const 0x0p+0 (;=0;)
              local.get 10
              f64.sub
              local.set 12
              local.get 2
              i32.load offset=4
              local.tee 0
              local.get 2
              i32.load
              i32.ge_s
              if  ;; label = @6
                local.get 2
                local.get 0
                i32.const 1
                i32.add
                call $fn_805
                i32.eqz
                br_if 2 (;@4;)
                local.get 2
                i32.load offset=4
                local.set 0
              end
              local.get 2
              local.get 0
              i32.const 1
              i32.add
              i32.store offset=4
              local.get 2
              i32.load offset=8
              local.get 0
              i32.const 5
              i32.shl
              i32.add
              local.tee 0
              local.get 7
              f64.store offset=24
              local.get 0
              local.get 11
              f64.store offset=16
              local.get 0
              local.get 13
              f64.store offset=8
              local.get 0
              local.get 12
              f64.store
              br 2 (;@3;)
            end
            i32.const 1858944
            i32.const 810032
            v128.load
            v128.store
            i32.const 1858960
            i32.const 810048
            v128.load
            v128.store
            br 2 (;@2;)
          end
          i32.const 1858944
          i32.const 810032
          v128.load
          v128.store
          i32.const 1858960
          i32.const 810048
          v128.load
          v128.store
        end
        block  ;; label = @3
          local.get 2
          i32.load offset=4
          local.tee 0
          local.get 2
          i32.load
          i32.ge_s
          if  ;; label = @4
            local.get 2
            local.get 0
            i32.const 1
            i32.add
            call $fn_805
            i32.eqz
            br_if 1 (;@3;)
            local.get 2
            i32.load offset=4
            local.set 0
          end
          local.get 2
          local.get 0
          i32.const 1
          i32.add
          i32.store offset=4
          local.get 2
          i32.load offset=8
          local.get 0
          i32.const 5
          i32.shl
          i32.add
          local.tee 0
          local.get 7
          f64.store offset=24
          local.get 0
          local.get 7
          f64.store offset=16
          local.get 0
          local.get 11
          f64.store offset=8
          local.get 0
          local.get 12
          f64.store
          br 1 (;@2;)
        end
        i32.const 1858944
        i32.const 810032
        v128.load
        v128.store
        i32.const 1858960
        i32.const 810048
        v128.load
        v128.store
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 6
            local.get 9
            f64.le
            if  ;; label = @5
              f64.const 0x1p+0 (;=1;)
              local.set 7
              block  ;; label = @6
                local.get 3
                br_if 0 (;@6;)
                block  ;; label = @7
                  local.get 4
                  f64.const 0x0p+0 (;=0;)
                  f64.eq
                  local.tee 0
                  br_if 0 (;@7;)
                  local.get 6
                  f64.const 0x0p+0 (;=0;)
                  f64.lt
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 8
                  f64.const 0x0p+0 (;=0;)
                  f64.gt
                  br_if 1 (;@6;)
                end
                local.get 0
                br_if 0 (;@6;)
                local.get 4
                local.get 9
                f64.eq
                br_if 0 (;@6;)
                f64.const 0x0p+0 (;=0;)
                local.set 7
                local.get 6
                local.get 9
                f64.ge
                br_if 0 (;@6;)
                local.get 8
                local.get 9
                f64.le
                br_if 0 (;@6;)
                local.get 4
                local.get 9
                f64.gt
                if  ;; label = @7
                  local.get 9
                  local.get 6
                  f64.sub
                  local.get 4
                  local.get 6
                  f64.sub
                  f64.div
                  local.set 7
                  br 1 (;@6;)
                end
                local.get 8
                local.get 9
                f64.sub
                local.get 8
                local.get 4
                f64.sub
                f64.div
                local.set 7
              end
              local.get 2
              i32.load offset=4
              local.tee 0
              local.get 2
              i32.load
              i32.ge_s
              if  ;; label = @6
                local.get 2
                local.get 0
                i32.const 1
                i32.add
                call $fn_805
                i32.eqz
                br_if 2 (;@4;)
                local.get 2
                i32.load offset=4
                local.set 0
              end
              local.get 2
              local.get 0
              i32.const 1
              i32.add
              i32.store offset=4
              local.get 2
              i32.load offset=8
              local.get 0
              i32.const 5
              i32.shl
              i32.add
              local.tee 0
              local.get 5
              f64.store offset=24
              local.get 0
              local.get 9
              f64.store offset=16
              local.get 0
              local.get 9
              f64.store offset=8
              local.get 0
              local.get 7
              local.get 10
              f64.sub
              f64.store
              br 4 (;@1;)
            end
            local.get 6
            f64.const -0x1p-14 (;=-6.10352e-05;)
            f64.add
            local.get 6
            local.get 5
            local.get 6
            f64.eq
            select
            local.set 4
            f64.const 0x0p+0 (;=0;)
            local.get 10
            f64.sub
            local.set 6
            local.get 2
            i32.load offset=4
            local.tee 0
            local.get 2
            i32.load
            i32.ge_s
            if  ;; label = @5
              local.get 2
              local.get 0
              i32.const 1
              i32.add
              call $fn_805
              i32.eqz
              br_if 2 (;@3;)
              local.get 2
              i32.load offset=4
              local.set 0
            end
            local.get 2
            local.get 0
            i32.const 1
            i32.add
            i32.store offset=4
            local.get 2
            i32.load offset=8
            local.get 0
            i32.const 5
            i32.shl
            i32.add
            local.tee 0
            local.get 5
            f64.store offset=24
            local.get 0
            local.get 4
            f64.store offset=16
            local.get 0
            local.get 9
            f64.store offset=8
            local.get 0
            local.get 6
            f64.store
            br 2 (;@2;)
          end
          i32.const 1858944
          i32.const 810032
          v128.load
          v128.store
          i32.const 1858960
          i32.const 810048
          v128.load
          v128.store
          br 2 (;@1;)
        end
        i32.const 1858944
        i32.const 810032
        v128.load
        v128.store
        i32.const 1858960
        i32.const 810048
        v128.load
        v128.store
      end
      block  ;; label = @2
        local.get 2
        i32.load offset=4
        local.tee 0
        local.get 2
        i32.load
        i32.ge_s
        if  ;; label = @3
          local.get 2
          local.get 0
          i32.const 1
          i32.add
          call $fn_805
          i32.eqz
          br_if 1 (;@2;)
          local.get 2
          i32.load offset=4
          local.set 0
        end
        local.get 2
        local.get 0
        i32.const 1
        i32.add
        i32.store offset=4
        local.get 2
        i32.load offset=8
        local.get 0
        i32.const 5
        i32.shl
        i32.add
        local.tee 0
        local.get 4
        f64.store offset=24
        local.get 0
        local.get 9
        f64.store offset=16
        local.get 0
        local.get 9
        f64.store offset=8
        local.get 0
        local.get 6
        f64.store
        br 1 (;@1;)
      end
      i32.const 1858944
      i32.const 810032
      v128.load
      v128.store
      i32.const 1858960
      i32.const 810048
      v128.load
      v128.store
    end
    local.get 14
    i32.const 144
    i32.add
    global.set 0)
  ;; Function 2901
  ;; Public source: hb_lazy_loader_t<OT::cff1_subset_accelerator_t, hb_face_lazy_loader_t<OT::cff1_subset_accelerator_t, 1u>, hb_face_t, 1u, OT::cff1_subset_accelerator_t>::do_destroy(OT::cff1_subset_accelerator_t*) | third_party/externals/harfbuzz/src/hb-subset-plan.cc (shared by several files) | match: exact
  (func $fn_2901 (type 0) (param i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 810032
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=224
      local.tee 1
      if  ;; label = @2
        local.get 1
        call $fn_1439
        call $free
      end
      local.get 0
      call $via_font_collection_clear_caches_1697
      call $free
    end)
  ;; Function 2902
  ;; Public source: OT::cff1_subset_accelerator_t* hb_data_wrapper_t<hb_face_t, 1u>::call_create<OT::cff1_subset_accelerator_t, hb_face_lazy_loader_t<OT::cff1_subset_accelerator_t, 1u>>() const | third_party/externals/harfbuzz/src/hb-subset-plan.cc (shared by several files) | match: exact
  (func $fn_2902 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 4
    i32.sub
    i32.load
    local.set 1
    i32.const 1
    i32.const 228
    call $fn_289
    local.tee 0
    if  ;; label = @1
      local.get 0
      local.get 1
      call $fn_4141
      i32.const 0
      i32.store offset=224
    end
    local.get 0)
  ;; Function 2903
  (func $fn_2903 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    local.get 1
    local.get 2
    i32.mul
    i32.add
    local.set 17
    local.get 1
    i32.const 10
    i32.ge_u
    if  ;; label = @1
      i32.const 0
      local.get 2
      i32.sub
      local.set 19
      loop  ;; label = @2
        local.get 0
        local.get 2
        i32.add
        local.tee 9
        local.get 0
        local.get 1
        i32.const 1
        i32.shr_u
        local.get 2
        i32.mul
        i32.add
        local.tee 7
        local.get 9
        local.get 7
        local.get 3
        call_indirect (type 3)
        i32.const 0
        i32.gt_s
        local.tee 5
        select
        local.tee 4
        local.get 0
        local.get 1
        i32.const 1
        i32.sub
        local.get 2
        i32.mul
        local.tee 16
        i32.add
        local.tee 12
        local.get 19
        i32.add
        local.tee 6
        local.get 3
        call_indirect (type 3)
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 7
          local.get 9
          local.get 5
          select
          local.tee 1
          local.get 6
          local.get 1
          local.get 6
          local.get 3
          call_indirect (type 3)
          i32.const 0
          i32.gt_s
          select
          local.set 4
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 4
            local.get 12
            i32.eq
            br_if 0 (;@4;)
            local.get 2
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 13
              br 2 (;@3;)
            end
            block  ;; label = @5
              local.get 2
              local.get 4
              i32.add
              local.tee 9
              local.get 4
              i32.const 1
              i32.add
              local.tee 1
              local.get 1
              local.get 9
              i32.lt_u
              select
              local.get 4
              i32.sub
              local.tee 7
              i32.const 16
              i32.lt_u
              if  ;; label = @6
                local.get 4
                local.set 1
                local.get 12
                local.set 5
                br 1 (;@5;)
              end
              local.get 12
              local.get 7
              i32.const -16
              i32.and
              local.tee 10
              i32.add
              local.set 5
              local.get 4
              local.get 10
              i32.add
              local.set 1
              i32.const 0
              local.set 8
              loop  ;; label = @6
                local.get 4
                local.get 8
                i32.add
                local.tee 6
                v128.load align=1
                local.set 22
                local.get 6
                local.get 8
                local.get 12
                i32.add
                local.tee 6
                v128.load align=1
                v128.store align=1
                local.get 6
                local.get 22
                v128.store align=1
                local.get 8
                i32.const 16
                i32.add
                local.tee 8
                local.get 10
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 7
              local.get 10
              i32.eq
              br_if 1 (;@4;)
            end
            loop  ;; label = @5
              local.get 1
              i32.load8_u
              local.set 4
              local.get 1
              local.get 5
              i32.load8_u
              i32.store8
              local.get 5
              local.get 4
              i32.store8
              local.get 5
              i32.const 1
              i32.add
              local.set 5
              local.get 1
              i32.const 1
              i32.add
              local.tee 1
              local.get 9
              i32.lt_u
              br_if 0 (;@5;)
            end
          end
          local.get 12
          local.tee 11
          local.set 4
          local.get 0
          local.tee 9
          local.set 6
          local.get 16
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 13
            br 1 (;@3;)
          end
          loop  ;; label = @4
            block  ;; label = @5
              local.get 4
              local.set 7
              block  ;; label = @6
                local.get 2
                i32.eqz
                if  ;; label = @7
                  loop  ;; label = @8
                    local.get 6
                    local.get 12
                    local.get 3
                    call_indirect (type 3)
                    i32.const 0
                    i32.gt_s
                    br_if 2 (;@6;)
                    local.get 6
                    local.get 7
                    i32.lt_u
                    br_if 0 (;@8;)
                  end
                  local.get 7
                  local.set 4
                  br 2 (;@5;)
                end
                loop  ;; label = @7
                  local.get 6
                  local.get 12
                  local.get 3
                  call_indirect (type 3)
                  local.tee 1
                  i32.const 0
                  i32.gt_s
                  br_if 1 (;@6;)
                  local.get 1
                  i32.eqz
                  if  ;; label = @8
                    block  ;; label = @9
                      local.get 6
                      local.get 9
                      i32.le_u
                      br_if 0 (;@9;)
                      local.get 6
                      local.set 5
                      local.get 9
                      local.tee 1
                      local.get 2
                      i32.add
                      local.tee 13
                      local.get 1
                      i32.const 1
                      i32.add
                      local.tee 4
                      local.get 4
                      local.get 13
                      i32.lt_u
                      select
                      local.get 1
                      i32.sub
                      local.tee 10
                      i32.const 16
                      i32.ge_u
                      if  ;; label = @10
                        local.get 6
                        local.get 10
                        i32.const -16
                        i32.and
                        local.tee 14
                        i32.add
                        local.set 5
                        local.get 1
                        local.get 14
                        i32.add
                        local.set 1
                        i32.const 0
                        local.set 8
                        loop  ;; label = @11
                          local.get 8
                          local.get 9
                          i32.add
                          local.tee 4
                          v128.load align=1
                          local.set 22
                          local.get 4
                          local.get 6
                          local.get 8
                          i32.add
                          local.tee 4
                          v128.load align=1
                          v128.store align=1
                          local.get 4
                          local.get 22
                          v128.store align=1
                          local.get 8
                          i32.const 16
                          i32.add
                          local.tee 8
                          local.get 14
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        local.get 10
                        local.get 14
                        i32.eq
                        br_if 1 (;@9;)
                      end
                      loop  ;; label = @10
                        local.get 1
                        i32.load8_u
                        local.set 4
                        local.get 1
                        local.get 5
                        i32.load8_u
                        i32.store8
                        local.get 5
                        local.get 4
                        i32.store8
                        local.get 5
                        i32.const 1
                        i32.add
                        local.set 5
                        local.get 1
                        i32.const 1
                        i32.add
                        local.tee 1
                        local.get 13
                        i32.lt_u
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 2
                    local.get 9
                    i32.add
                    local.set 9
                  end
                  local.get 2
                  local.get 6
                  i32.add
                  local.tee 6
                  local.get 7
                  i32.lt_u
                  br_if 0 (;@7;)
                end
                local.get 7
                local.set 4
                br 1 (;@5;)
              end
              block  ;; label = @6
                local.get 6
                local.get 7
                i32.ge_u
                if  ;; label = @7
                  local.get 7
                  local.set 4
                  br 1 (;@6;)
                end
                local.get 7
                i32.const 1
                i32.add
                local.set 20
                local.get 2
                local.get 7
                i32.sub
                local.set 21
                i32.const 0
                local.set 18
                local.get 7
                local.set 4
                loop  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 4
                      local.tee 13
                      local.get 19
                      i32.add
                      local.tee 4
                      local.get 12
                      local.get 3
                      call_indirect (type 3)
                      local.tee 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 11
                        local.get 19
                        i32.add
                        local.set 10
                        local.get 11
                        local.get 13
                        i32.le_u
                        br_if 1 (;@9;)
                        local.get 2
                        i32.eqz
                        br_if 1 (;@9;)
                        local.get 4
                        local.set 1
                        local.get 10
                        local.set 5
                        local.get 7
                        local.get 2
                        local.get 18
                        i32.mul
                        local.tee 15
                        i32.sub
                        local.tee 14
                        local.get 20
                        local.get 2
                        local.get 15
                        i32.add
                        i32.sub
                        local.tee 11
                        local.get 11
                        local.get 14
                        i32.lt_u
                        select
                        local.get 15
                        local.get 21
                        i32.add
                        i32.add
                        local.tee 14
                        i32.const 16
                        i32.ge_u
                        if  ;; label = @11
                          local.get 5
                          local.get 14
                          i32.const -16
                          i32.and
                          local.tee 15
                          i32.add
                          local.set 5
                          local.get 1
                          local.get 15
                          i32.add
                          local.set 1
                          i32.const 0
                          local.set 8
                          loop  ;; label = @12
                            local.get 4
                            local.get 8
                            i32.add
                            local.tee 11
                            v128.load align=1
                            local.set 22
                            local.get 11
                            local.get 8
                            local.get 10
                            i32.add
                            local.tee 11
                            v128.load align=1
                            v128.store align=1
                            local.get 11
                            local.get 22
                            v128.store align=1
                            local.get 8
                            i32.const 16
                            i32.add
                            local.tee 8
                            local.get 15
                            i32.ne
                            br_if 0 (;@12;)
                          end
                          local.get 14
                          local.get 15
                          i32.eq
                          br_if 2 (;@9;)
                        end
                        loop  ;; label = @11
                          local.get 1
                          i32.load8_u
                          local.set 11
                          local.get 1
                          local.get 5
                          i32.load8_u
                          i32.store8
                          local.get 5
                          local.get 11
                          i32.store8
                          local.get 5
                          i32.const 1
                          i32.add
                          local.set 5
                          local.get 1
                          i32.const 1
                          i32.add
                          local.tee 1
                          local.get 13
                          i32.lt_u
                          br_if 0 (;@11;)
                        end
                        br 1 (;@9;)
                      end
                      local.get 1
                      i32.const 0
                      i32.ge_s
                      br_if 1 (;@8;)
                      block  ;; label = @10
                        local.get 4
                        local.get 6
                        i32.le_u
                        br_if 0 (;@10;)
                        local.get 2
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 4
                        local.set 5
                        local.get 6
                        local.tee 1
                        local.get 2
                        i32.add
                        local.tee 13
                        local.get 1
                        i32.const 1
                        i32.add
                        local.tee 7
                        local.get 7
                        local.get 13
                        i32.lt_u
                        select
                        local.get 1
                        i32.sub
                        local.tee 10
                        i32.const 16
                        i32.ge_u
                        if  ;; label = @11
                          local.get 4
                          local.get 10
                          i32.const -16
                          i32.and
                          local.tee 14
                          i32.add
                          local.set 5
                          local.get 1
                          local.get 14
                          i32.add
                          local.set 1
                          i32.const 0
                          local.set 8
                          loop  ;; label = @12
                            local.get 6
                            local.get 8
                            i32.add
                            local.tee 7
                            v128.load align=1
                            local.set 22
                            local.get 7
                            local.get 4
                            local.get 8
                            i32.add
                            local.tee 7
                            v128.load align=1
                            v128.store align=1
                            local.get 7
                            local.get 22
                            v128.store align=1
                            local.get 8
                            i32.const 16
                            i32.add
                            local.tee 8
                            local.get 14
                            i32.ne
                            br_if 0 (;@12;)
                          end
                          local.get 10
                          local.get 14
                          i32.eq
                          br_if 1 (;@10;)
                        end
                        loop  ;; label = @11
                          local.get 1
                          i32.load8_u
                          local.set 7
                          local.get 1
                          local.get 5
                          i32.load8_u
                          i32.store8
                          local.get 5
                          local.get 7
                          i32.store8
                          local.get 5
                          i32.const 1
                          i32.add
                          local.set 5
                          local.get 1
                          i32.const 1
                          i32.add
                          local.tee 1
                          local.get 13
                          i32.lt_u
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 2
                      local.get 6
                      i32.add
                      local.set 6
                      br 3 (;@6;)
                    end
                    local.get 10
                    local.set 11
                  end
                  local.get 18
                  i32.const 1
                  i32.add
                  local.set 18
                  local.get 4
                  local.get 6
                  i32.gt_u
                  br_if 0 (;@7;)
                end
              end
              local.get 4
              local.get 6
              i32.gt_u
              br_if 1 (;@4;)
            end
          end
          local.get 4
          local.get 9
          i32.sub
          local.set 16
          block  ;; label = @4
            local.get 0
            local.get 9
            i32.eq
            br_if 0 (;@4;)
            local.get 4
            local.get 9
            i32.eq
            br_if 0 (;@4;)
            local.get 16
            local.get 9
            local.get 0
            i32.sub
            local.tee 1
            i32.lt_u
            if  ;; label = @5
              local.get 0
              local.get 1
              i32.add
              local.set 6
              block  ;; label = @6
                local.get 0
                local.get 4
                i32.add
                local.get 9
                i32.sub
                local.tee 5
                local.get 0
                i32.const 1
                i32.add
                local.tee 1
                local.get 1
                local.get 5
                i32.lt_u
                select
                local.get 0
                i32.sub
                local.tee 9
                i32.const 16
                i32.lt_u
                if  ;; label = @7
                  local.get 0
                  local.set 1
                  local.get 6
                  local.set 5
                  br 1 (;@6;)
                end
                local.get 6
                local.get 9
                i32.const -16
                i32.and
                local.tee 10
                i32.add
                local.set 5
                local.get 0
                local.get 10
                i32.add
                local.set 1
                i32.const 0
                local.set 8
                loop  ;; label = @7
                  local.get 0
                  local.get 8
                  i32.add
                  local.tee 7
                  v128.load align=1
                  local.set 22
                  local.get 7
                  local.get 6
                  local.get 8
                  i32.add
                  local.tee 7
                  v128.load align=1
                  v128.store align=1
                  local.get 7
                  local.get 22
                  v128.store align=1
                  local.get 8
                  i32.const 16
                  i32.add
                  local.tee 8
                  local.get 10
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 9
                local.get 10
                i32.eq
                br_if 2 (;@4;)
              end
              local.get 0
              local.get 16
              i32.add
              local.set 7
              loop  ;; label = @6
                local.get 1
                i32.load8_u
                local.set 6
                local.get 1
                local.get 5
                i32.load8_u
                i32.store8
                local.get 5
                local.get 6
                i32.store8
                local.get 5
                i32.const 1
                i32.add
                local.set 5
                local.get 1
                i32.const 1
                i32.add
                local.tee 1
                local.get 7
                i32.lt_u
                br_if 0 (;@6;)
              end
              br 1 (;@4;)
            end
            local.get 0
            local.get 16
            i32.add
            local.set 6
            block  ;; label = @5
              local.get 9
              local.get 0
              i32.const 1
              i32.add
              local.tee 1
              local.get 1
              local.get 9
              i32.lt_u
              select
              local.get 0
              i32.sub
              local.tee 10
              i32.const 16
              i32.lt_u
              if  ;; label = @6
                local.get 0
                local.set 1
                local.get 6
                local.set 5
                br 1 (;@5;)
              end
              local.get 6
              local.get 10
              i32.const -16
              i32.and
              local.tee 12
              i32.add
              local.set 5
              local.get 0
              local.get 12
              i32.add
              local.set 1
              i32.const 0
              local.set 8
              loop  ;; label = @6
                local.get 0
                local.get 8
                i32.add
                local.tee 7
                v128.load align=1
                local.set 22
                local.get 7
                local.get 6
                local.get 8
                i32.add
                local.tee 7
                v128.load align=1
                v128.store align=1
                local.get 7
                local.get 22
                v128.store align=1
                local.get 8
                i32.const 16
                i32.add
                local.tee 8
                local.get 12
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 10
              local.get 12
              i32.eq
              br_if 1 (;@4;)
            end
            loop  ;; label = @5
              local.get 1
              i32.load8_u
              local.set 6
              local.get 1
              local.get 5
              i32.load8_u
              i32.store8
              local.get 5
              local.get 6
              i32.store8
              local.get 5
              i32.const 1
              i32.add
              local.set 5
              local.get 1
              i32.const 1
              i32.add
              local.tee 1
              local.get 9
              i32.lt_u
              br_if 0 (;@5;)
            end
          end
          local.get 11
          local.get 4
          i32.sub
          local.set 13
          local.get 4
          local.get 11
          i32.eq
          br_if 0 (;@3;)
          local.get 11
          local.get 17
          i32.eq
          br_if 0 (;@3;)
          local.get 17
          local.get 11
          i32.sub
          local.tee 10
          local.get 13
          i32.lt_u
          if  ;; label = @4
            local.get 4
            local.get 13
            i32.add
            local.set 6
            block  ;; label = @5
              local.get 4
              local.get 17
              i32.add
              local.get 11
              i32.sub
              local.tee 5
              local.get 4
              i32.const 1
              i32.add
              local.tee 1
              local.get 1
              local.get 5
              i32.lt_u
              select
              local.get 4
              i32.sub
              local.tee 9
              i32.const 16
              i32.lt_u
              if  ;; label = @6
                local.get 4
                local.set 1
                local.get 6
                local.set 5
                br 1 (;@5;)
              end
              local.get 6
              local.get 9
              i32.const -16
              i32.and
              local.tee 12
              i32.add
              local.set 5
              local.get 4
              local.get 12
              i32.add
              local.set 1
              i32.const 0
              local.set 8
              loop  ;; label = @6
                local.get 4
                local.get 8
                i32.add
                local.tee 7
                v128.load align=1
                local.set 22
                local.get 7
                local.get 6
                local.get 8
                i32.add
                local.tee 7
                v128.load align=1
                v128.store align=1
                local.get 7
                local.get 22
                v128.store align=1
                local.get 8
                i32.const 16
                i32.add
                local.tee 8
                local.get 12
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 9
              local.get 12
              i32.eq
              br_if 2 (;@3;)
            end
            local.get 4
            local.get 10
            i32.add
            local.set 6
            loop  ;; label = @5
              local.get 1
              i32.load8_u
              local.set 4
              local.get 1
              local.get 5
              i32.load8_u
              i32.store8
              local.get 5
              local.get 4
              i32.store8
              local.get 5
              i32.const 1
              i32.add
              local.set 5
              local.get 1
              i32.const 1
              i32.add
              local.tee 1
              local.get 6
              i32.lt_u
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          local.get 4
          local.get 10
          i32.add
          local.set 6
          block  ;; label = @4
            local.get 11
            local.get 4
            i32.const 1
            i32.add
            local.tee 1
            local.get 1
            local.get 11
            i32.lt_u
            select
            local.get 4
            i32.sub
            local.tee 9
            i32.const 16
            i32.lt_u
            if  ;; label = @5
              local.get 4
              local.set 1
              local.get 6
              local.set 5
              br 1 (;@4;)
            end
            local.get 6
            local.get 9
            i32.const -16
            i32.and
            local.tee 10
            i32.add
            local.set 5
            local.get 4
            local.get 10
            i32.add
            local.set 1
            i32.const 0
            local.set 8
            loop  ;; label = @5
              local.get 4
              local.get 8
              i32.add
              local.tee 7
              v128.load align=1
              local.set 22
              local.get 7
              local.get 6
              local.get 8
              i32.add
              local.tee 7
              v128.load align=1
              v128.store align=1
              local.get 7
              local.get 22
              v128.store align=1
              local.get 8
              i32.const 16
              i32.add
              local.tee 8
              local.get 10
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 9
            local.get 10
            i32.eq
            br_if 1 (;@3;)
          end
          loop  ;; label = @4
            local.get 1
            i32.load8_u
            local.set 4
            local.get 1
            local.get 5
            i32.load8_u
            i32.store8
            local.get 5
            local.get 4
            i32.store8
            local.get 5
            i32.const 1
            i32.add
            local.set 5
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            local.get 11
            i32.lt_u
            br_if 0 (;@4;)
          end
        end
        local.get 0
        local.get 16
        local.get 2
        i32.div_u
        local.get 2
        local.get 3
        call $fn_2903
        local.get 17
        local.get 13
        i32.sub
        local.tee 0
        local.get 13
        local.get 2
        i32.div_u
        local.tee 1
        local.get 2
        i32.mul
        i32.add
        local.set 17
        local.get 1
        i32.const 10
        i32.ge_u
        br_if 0 (;@2;)
      end
    end
    local.get 17
    local.get 0
    local.get 2
    i32.add
    local.tee 1
    local.tee 7
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 1
      i32.add
      local.set 20
      local.get 1
      local.set 21
      i32.const 0
      local.set 18
      i32.const 0
      local.get 2
      i32.sub
      local.set 14
      loop  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.get 7
          i32.ge_u
          br_if 0 (;@3;)
          local.get 2
          local.get 18
          i32.mul
          local.tee 1
          local.get 0
          i32.add
          local.set 13
          local.get 1
          local.get 20
          i32.add
          local.set 11
          local.get 1
          local.get 21
          i32.add
          local.set 12
          i32.const 0
          local.set 16
          local.get 7
          local.set 6
          loop  ;; label = @4
            local.get 6
            local.get 14
            i32.add
            local.tee 4
            local.get 6
            local.get 3
            call_indirect (type 3)
            i32.const 0
            i32.le_s
            br_if 1 (;@3;)
            local.get 4
            local.set 1
            local.get 6
            local.set 5
            block  ;; label = @5
              local.get 12
              local.get 2
              local.get 16
              i32.mul
              local.tee 15
              i32.sub
              local.tee 10
              local.get 11
              local.get 15
              i32.sub
              local.tee 9
              local.get 9
              local.get 10
              i32.lt_u
              select
              local.get 15
              local.get 13
              i32.sub
              i32.add
              local.tee 10
              i32.const 16
              i32.ge_u
              if  ;; label = @6
                local.get 6
                local.get 10
                i32.const -16
                i32.and
                local.tee 15
                i32.add
                local.set 5
                local.get 1
                local.get 15
                i32.add
                local.set 1
                i32.const 0
                local.set 8
                loop  ;; label = @7
                  local.get 4
                  local.get 8
                  i32.add
                  local.tee 9
                  v128.load align=1
                  local.set 22
                  local.get 9
                  local.get 6
                  local.get 8
                  i32.add
                  local.tee 9
                  v128.load align=1
                  v128.store align=1
                  local.get 9
                  local.get 22
                  v128.store align=1
                  local.get 8
                  i32.const 16
                  i32.add
                  local.tee 8
                  local.get 15
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 10
                local.get 15
                i32.eq
                br_if 1 (;@5;)
              end
              loop  ;; label = @6
                local.get 1
                i32.load8_u
                local.set 9
                local.get 1
                local.get 5
                i32.load8_u
                i32.store8
                local.get 5
                local.get 9
                i32.store8
                local.get 5
                i32.const 1
                i32.add
                local.set 5
                local.get 1
                i32.const 1
                i32.add
                local.tee 1
                local.get 6
                i32.lt_u
                br_if 0 (;@6;)
              end
            end
            local.get 16
            i32.const 1
            i32.add
            local.set 16
            local.get 4
            local.tee 6
            local.get 0
            i32.gt_u
            br_if 0 (;@4;)
          end
        end
        local.get 18
        i32.const 1
        i32.add
        local.set 18
        local.get 2
        local.get 7
        i32.add
        local.tee 7
        local.get 17
        i32.lt_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 2904
  ;; Public source: hb_hashmap_t<unsigned int, Triple, false>::operator=(hb_hashmap_t<unsigned int, Triple, false> const&) | third_party/externals/harfbuzz/src/hb-subset-plan.cc (shared by several files) | match: exact
  (func $fn_2904 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.const 1
    i32.store8 offset=12
    block  ;; label = @1
      local.get 0
      i32.load offset=24
      local.tee 2
      i32.const 1
      i32.add
      i32.const 2
      i32.lt_u
      br_if 0 (;@1;)
      local.get 2
      i32.const 5
      i32.shl
      i32.const 32
      i32.add
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=32
      i32.const 0
      local.get 2
      memory.fill
    end
    local.get 0
    i64.const 0
    i64.store offset=16 align=4
    block  ;; label = @1
      local.get 0
      i32.load offset=32
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.load offset=24
        local.tee 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        local.get 2
        i32.const 5
        i32.shl
        i32.const 32
        i32.add
        call $malloc
        local.tee 2
        i32.store offset=32
        local.get 2
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store8 offset=12
          br 2 (;@1;)
        end
        local.get 1
        i32.load offset=24
        local.get 0
        local.get 1
        v128.load offset=16 align=4
        v128.store offset=16 align=4
        local.get 0
        local.get 1
        i32.load16_u offset=14
        i32.store16 offset=14
        i32.const 5
        i32.shl
        i32.const 32
        i32.add
        local.tee 0
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        local.get 1
        i32.load offset=32
        local.get 0
        memory.copy
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      i32.load offset=16
      call $fn_2860
      drop
      local.get 1
      i32.load offset=24
      i32.const 1
      i32.add
      local.tee 2
      i32.const 2
      i32.lt_u
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=32
      local.set 1
      loop  ;; label = @2
        local.get 1
        i32.load8_u offset=4
        i32.const 1
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.const 32
          i32.add
          local.set 1
          local.get 2
          i32.const 1
          i32.sub
          local.tee 2
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      local.get 4
      i32.const 8
      i32.add
      local.set 3
      loop  ;; label = @2
        local.get 1
        i32.load
        local.set 5
        local.get 3
        local.get 1
        v128.load offset=8 align=8
        v128.store align=8
        local.get 3
        local.get 1
        i64.load offset=24
        i64.store offset=16
        local.get 4
        local.get 5
        i32.store
        local.get 0
        local.get 4
        local.get 5
        i32.const -1640531535
        i32.mul
        local.get 3
        call $fn_1438
        loop  ;; label = @3
          local.get 2
          i32.const 1
          i32.sub
          local.tee 2
          i32.eqz
          br_if 2 (;@1;)
          local.get 1
          i32.load8_u offset=36
          local.get 1
          i32.const 32
          i32.add
          local.set 1
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
        end
        br 0 (;@2;)
      end
      unreachable
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 2905
  (func $fn_2905 (type 1) (param i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=220
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=224
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 0
      i32.atomic.load offset=236
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 810032
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=224
      local.tee 2
      if  ;; label = @2
        local.get 2
        call $fn_1439
        call $free
      end
      local.get 1
      call $via_font_collection_clear_caches_1697
      call $free
    end
    local.get 0
    i32.const 0
    i32.atomic.store offset=236
    block  ;; label = @1
      local.get 0
      i32.atomic.load offset=240
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 810032
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=136
      local.tee 2
      if  ;; label = @2
        local.get 2
        call $fn_1439
        call $free
      end
      local.get 1
      call $via_font_collection_clear_caches_1696
      call $free
    end
    local.get 0
    i32.const 0
    i32.atomic.store offset=240
    local.get 0
    i32.load offset=232
    call $via_font_collection_clear_caches_897
    local.get 0
    i32.const 168
    i32.add
    call $fn_267
    local.get 0
    i32.load offset=204
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=208
      local.get 0
      i32.load offset=212
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=212
    local.get 0
    i64.const 0
    i64.store offset=204 align=4
    local.get 0
    i32.load offset=192
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=196
      local.get 0
      i32.load offset=200
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=200
    local.get 0
    i64.const 0
    i64.store offset=192 align=4
    local.get 0
    i32.const 132
    i32.add
    call $fn_2266
    local.get 0
    i32.const -57005
    i32.atomic.store offset=96
    local.get 0
    i32.atomic.load offset=104
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 24
      i32.add
      local.get 1
      call $via_font_collection_clear_caches_258
      local.get 1
      call $free
      local.get 0
      i32.const 0
      i32.atomic.store offset=104
    end
    local.get 0
    i32.load offset=128
    local.tee 1
    if  ;; label = @1
      local.get 1
      call $free
      local.get 0
      i32.const 0
      i32.store offset=128
    end
    local.get 0
    i64.const 0
    i64.store offset=112 align=4
    local.get 0
    i32.const -57005
    i32.atomic.store offset=60
    local.get 0
    i32.atomic.load offset=68
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 24
      i32.add
      local.get 1
      call $via_font_collection_clear_caches_258
      local.get 1
      call $free
      local.get 0
      i32.const 0
      i32.atomic.store offset=68
    end
    local.get 0
    i32.load offset=92
    local.tee 1
    if  ;; label = @1
      local.get 1
      call $free
      local.get 0
      i32.const 0
      i32.store offset=92
    end
    local.get 0
    i64.const 0
    i64.store offset=76 align=4
    local.get 0
    i32.const 24
    i32.add
    call $fn_4142
    local.get 0)
  ;; Function 2906
  (func $fn_2906 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        loop  ;; label = @3
          block  ;; label = @4
            i32.const 0
            local.set 3
            local.get 2
            i32.const 9
            i32.ne
            if  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 2
                            i32.const 1
                            i32.sub
                            br_table 8 (;@4;) 0 (;@12;) 1 (;@11;) 2 (;@10;) 3 (;@9;) 4 (;@8;) 5 (;@7;) 6 (;@6;) 10 (;@2;)
                          end
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 0
                              i32.load16_u align=1
                              local.tee 2
                              i32.const 8
                              i32.shl
                              local.get 2
                              i32.const 8
                              i32.shr_u
                              i32.or
                              i32.const 65535
                              i32.and
                              i32.const 1
                              i32.sub
                              br_table 0 (;@13;) 1 (;@12;) 11 (;@2;)
                            end
                            local.get 1
                            i32.load offset=4
                            local.set 9
                            global.get 0
                            i32.const 32
                            i32.sub
                            local.tee 7
                            global.set 0
                            local.get 0
                            local.tee 10
                            i32.load16_u offset=2 align=1
                            local.tee 0
                            if (result i32)  ;; label = @13
                              local.get 10
                              local.get 0
                              i32.const 8
                              i32.shl
                              local.get 0
                              i32.const 8
                              i32.shr_u
                              i32.or
                              i32.const 65535
                              i32.and
                              i32.add
                            else
                              i32.const 810032
                            end
                            local.set 8
                            local.get 10
                            i32.load16_u offset=8 align=1
                            local.set 0
                            block  ;; label = @13
                              local.get 9
                              i32.const 12
                              i32.add
                              local.tee 2
                              call $fn_300
                              i32.const 32
                              local.get 10
                              i32.load16_u offset=8 align=1
                              local.tee 1
                              i32.const 8
                              i32.shl
                              local.get 1
                              i32.const 8
                              i32.shr_u
                              i32.or
                              i32.const 65535
                              i32.and
                              i32.clz
                              i32.sub
                              i32.const 0
                              local.get 1
                              select
                              i32.mul
                              local.get 0
                              i32.const 8
                              i32.shl
                              local.get 0
                              i32.const 8
                              i32.shr_u
                              i32.or
                              i32.const 65535
                              i32.and
                              i32.lt_u
                              if  ;; label = @14
                                local.get 7
                                local.get 7
                                i32.const 12
                                i32.add
                                local.get 2
                                call $fn_271
                                local.tee 0
                                i32.load offset=8
                                i32.store offset=8
                                local.get 7
                                local.get 0
                                i64.load align=4
                                i64.store
                                local.get 7
                                i32.load offset=4
                                local.tee 4
                                i32.const -1
                                i32.eq
                                br_if 1 (;@13;)
                                local.get 7
                                i32.const 4
                                i32.or
                                local.set 2
                                local.get 10
                                i32.const 4
                                i32.add
                                local.set 5
                                local.get 10
                                i32.const 10
                                i32.add
                                local.set 6
                                loop  ;; label = @15
                                  local.get 8
                                  local.get 4
                                  call $fn_301
                                  local.tee 0
                                  local.get 10
                                  i32.load16_u offset=8 align=1
                                  local.tee 1
                                  i32.const 8
                                  i32.shl
                                  local.get 1
                                  i32.const 8
                                  i32.shr_u
                                  i32.or
                                  i32.const 65535
                                  i32.and
                                  i32.ge_u
                                  if (result i32)  ;; label = @16
                                    i32.const 810032
                                  else
                                    local.get 6
                                    local.get 0
                                    i32.const 1
                                    i32.shl
                                    i32.add
                                  end
                                  i32.load16_u align=1
                                  local.tee 0
                                  if (result i32)  ;; label = @16
                                    local.get 10
                                    local.get 0
                                    i32.const 8
                                    i32.shl
                                    local.get 0
                                    i32.const 8
                                    i32.shr_u
                                    i32.or
                                    i32.const 65535
                                    i32.and
                                    i32.add
                                  else
                                    i32.const 810032
                                  end
                                  local.get 9
                                  local.get 5
                                  call $fn_4144
                                  local.tee 3
                                  br_if 2 (;@13;)
                                  block  ;; label = @16
                                    local.get 7
                                    i32.load
                                    local.tee 1
                                    i32.load8_u offset=36
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 1
                                      local.get 2
                                      call $fn_221
                                      drop
                                      br 1 (;@16;)
                                    end
                                    local.get 7
                                    local.get 7
                                    i32.load offset=4
                                    local.tee 0
                                    i32.store offset=28
                                    local.get 0
                                    i32.const -2
                                    i32.eq
                                    if  ;; label = @17
                                      local.get 7
                                      i32.const -1
                                      i32.store offset=4
                                      br 1 (;@16;)
                                    end
                                    local.get 7
                                    local.get 0
                                    i32.store offset=24
                                    local.get 1
                                    local.get 7
                                    i32.const 24
                                    i32.add
                                    local.tee 4
                                    call $fn_221
                                    drop
                                    local.get 7
                                    local.get 0
                                    i32.const 1
                                    i32.add
                                    local.tee 11
                                    local.get 7
                                    i32.load offset=24
                                    i32.ge_u
                                    if (result i32)  ;; label = @17
                                      local.get 7
                                      local.get 0
                                      i32.store offset=24
                                      local.get 1
                                      local.get 7
                                      i32.const 28
                                      i32.add
                                      local.get 4
                                      call $fn_256
                                      local.get 7
                                      i32.load offset=24
                                      i32.const 1
                                      i32.add
                                    else
                                      local.get 11
                                    end
                                    i32.store offset=4
                                  end
                                  local.get 7
                                  i32.load offset=8
                                  local.tee 0
                                  if  ;; label = @16
                                    local.get 7
                                    local.get 0
                                    i32.const 1
                                    i32.sub
                                    i32.store offset=8
                                  end
                                  local.get 7
                                  i32.load offset=4
                                  local.tee 4
                                  i32.const -1
                                  i32.ne
                                  br_if 0 (;@15;)
                                end
                                br 1 (;@13;)
                              end
                              i32.const 0
                              local.set 2
                              block  ;; label = @14
                                block  ;; label = @15
                                  local.get 8
                                  i32.load16_u align=1
                                  local.tee 12
                                  i32.const 8
                                  i32.shl
                                  local.get 12
                                  i32.const 8
                                  i32.shr_u
                                  i32.or
                                  local.tee 15
                                  i32.const 65535
                                  i32.and
                                  i32.const 1
                                  i32.sub
                                  br_table 1 (;@14;) 0 (;@15;) 2 (;@13;)
                                end
                                block  ;; label = @15
                                  block  ;; label = @16
                                    local.get 8
                                    i32.load16_u offset=2 align=1
                                    local.tee 1
                                    if  ;; label = @17
                                      local.get 8
                                      i32.load16_u offset=4 align=1
                                      local.tee 0
                                      i32.const 8
                                      i32.shl
                                      local.get 0
                                      i32.const 8
                                      i32.shr_u
                                      i32.or
                                      i32.const 65535
                                      i32.and
                                      local.set 3
                                      local.get 1
                                      br_if 1 (;@16;)
                                    end
                                    i32.const 810682
                                    local.tee 4
                                    i32.load16_u align=1
                                    local.tee 0
                                    i32.const 8
                                    i32.shl
                                    local.get 0
                                    i32.const 8
                                    i32.shr_u
                                    i32.or
                                    local.set 6
                                    br 1 (;@15;)
                                  end
                                  local.get 8
                                  i32.load16_u offset=4 align=1
                                  local.tee 0
                                  i32.const 8
                                  i32.shl
                                  local.get 0
                                  i32.const 8
                                  i32.shr_u
                                  i32.or
                                  local.set 6
                                  local.get 8
                                  i32.load16_u offset=2 align=1
                                  i32.eqz
                                  if  ;; label = @16
                                    i32.const 810682
                                    local.set 4
                                    br 1 (;@15;)
                                  end
                                  local.get 8
                                  i32.const 4
                                  i32.add
                                  local.set 4
                                end
                                local.get 6
                                i32.const 65535
                                i32.and
                                local.get 4
                                i32.load16_u offset=2 align=1
                                local.tee 0
                                i32.const 8
                                i32.shl
                                local.get 0
                                i32.const 8
                                i32.shr_u
                                i32.or
                                i32.const 65535
                                i32.and
                                i32.le_u
                                br_if 0 (;@14;)
                                local.get 8
                                i32.load16_u offset=2 align=1
                                local.tee 0
                                i32.const 8
                                i32.shl
                                local.get 0
                                i32.const 8
                                i32.shr_u
                                i32.or
                                i32.const 65535
                                i32.and
                                local.set 2
                                i32.const 0
                                local.set 3
                              end
                              local.get 10
                              i32.load16_u offset=8 align=1
                              local.tee 0
                              i32.const 8
                              i32.shl
                              local.get 0
                              i32.const 8
                              i32.shr_u
                              i32.or
                              i32.const 65535
                              i32.and
                              local.set 11
                              local.get 10
                              i32.const 10
                              i32.add
                              local.set 16
                              block  ;; label = @14
                                block  ;; label = @15
                                  local.get 2
                                  local.get 8
                                  i32.load16_u offset=2 align=1
                                  local.tee 1
                                  i32.const 8
                                  i32.shl
                                  local.get 1
                                  i32.const 8
                                  i32.shr_u
                                  i32.or
                                  i32.const 65535
                                  i32.and
                                  local.tee 4
                                  i32.ge_u
                                  br_if 0 (;@15;)
                                  local.get 0
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 8
                                  i32.const 8
                                  i32.add
                                  local.set 18
                                  local.get 8
                                  i32.const 4
                                  i32.add
                                  local.set 13
                                  i32.const 0
                                  local.set 1
                                  local.get 12
                                  i32.const 256
                                  i32.ne
                                  local.set 19
                                  local.get 3
                                  local.set 0
                                  loop  ;; label = @16
                                    local.get 0
                                    local.set 5
                                    local.get 19
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 13
                                      local.get 2
                                      i32.const 1
                                      i32.shl
                                      i32.add
                                      i32.load16_u align=1
                                      local.tee 3
                                      i32.const 8
                                      i32.shl
                                      local.get 3
                                      i32.const 8
                                      i32.shr_u
                                      i32.or
                                      i32.const 65535
                                      i32.and
                                      local.set 5
                                    end
                                    local.get 5
                                    i32.const 9
                                    i32.shr_u
                                    local.set 3
                                    local.get 9
                                    i32.load offset=32
                                    local.set 17
                                    block (result i32)  ;; label = @17
                                      i32.const 0
                                      block (result i32)  ;; label = @18
                                        block  ;; label = @19
                                          local.get 9
                                          i32.load offset=28
                                          local.tee 4
                                          local.get 9
                                          i32.atomic.load offset=20
                                          local.tee 6
                                          i32.le_u
                                          br_if 0 (;@19;)
                                          local.get 17
                                          local.get 6
                                          i32.const 3
                                          i32.shl
                                          i32.add
                                          local.tee 6
                                          i32.load
                                          local.get 3
                                          i32.ne
                                          br_if 0 (;@19;)
                                          local.get 9
                                          i32.load offset=44
                                          local.get 6
                                          i32.load offset=4
                                          i32.const 72
                                          i32.mul
                                          i32.add
                                          br 1 (;@18;)
                                        end
                                        i32.const 0
                                        local.get 4
                                        i32.const 0
                                        i32.le_s
                                        br_if 1 (;@17;)
                                        drop
                                        local.get 4
                                        i32.const 1
                                        i32.sub
                                        local.set 4
                                        i32.const 0
                                        local.set 6
                                        block  ;; label = @19
                                          loop  ;; label = @20
                                            block  ;; label = @21
                                              local.get 17
                                              local.get 4
                                              local.get 6
                                              i32.add
                                              i32.const 1
                                              i32.shr_u
                                              local.tee 14
                                              i32.const 3
                                              i32.shl
                                              i32.add
                                              local.tee 20
                                              i32.load
                                              local.tee 21
                                              local.get 3
                                              i32.gt_s
                                              if  ;; label = @22
                                                local.get 14
                                                i32.const 1
                                                i32.sub
                                                local.set 4
                                                br 1 (;@21;)
                                              end
                                              local.get 3
                                              local.get 21
                                              i32.eq
                                              br_if 2 (;@19;)
                                              local.get 14
                                              i32.const 1
                                              i32.add
                                              local.set 6
                                            end
                                            local.get 4
                                            local.get 6
                                            i32.ge_s
                                            br_if 0 (;@20;)
                                          end
                                          i32.const 0
                                          br 2 (;@17;)
                                        end
                                        local.get 9
                                        local.get 14
                                        i32.atomic.store offset=20
                                        local.get 9
                                        i32.load offset=44
                                        local.get 20
                                        i32.load offset=4
                                        i32.const 72
                                        i32.mul
                                        i32.add
                                      end
                                      local.tee 3
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      drop
                                      local.get 3
                                      local.get 5
                                      i32.const 3
                                      i32.shr_u
                                      i32.const 56
                                      i32.and
                                      i32.add
                                      i64.load offset=8
                                      local.get 5
                                      i32.const 63
                                      i32.and
                                      i64.extend_i32_u
                                      i64.shr_u
                                      i32.wrap_i64
                                      i32.const 1
                                      i32.and
                                    end
                                    local.get 9
                                    i32.load8_u offset=48
                                    i32.ne
                                    if  ;; label = @17
                                      local.get 8
                                      i32.load16_u offset=2 align=1
                                      local.tee 3
                                      i32.const 8
                                      i32.shl
                                      local.get 3
                                      i32.const 8
                                      i32.shr_u
                                      i32.or
                                      i32.const 65535
                                      i32.and
                                      local.set 4
                                      br 3 (;@14;)
                                    end
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          local.get 15
                                          i32.const 65535
                                          i32.and
                                          i32.const 1
                                          i32.sub
                                          br_table 0 (;@19;) 1 (;@18;) 2 (;@17;)
                                        end
                                        local.get 2
                                        i32.const 1
                                        i32.add
                                        local.set 2
                                        br 1 (;@17;)
                                      end
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          i32.const 810682
                                          local.get 13
                                          local.get 2
                                          i32.const 6
                                          i32.mul
                                          i32.add
                                          local.get 8
                                          i32.load16_u offset=2 align=1
                                          local.tee 5
                                          local.tee 3
                                          i32.const 8
                                          i32.shl
                                          local.get 3
                                          i32.const 8
                                          i32.shr_u
                                          i32.or
                                          i32.const 65535
                                          i32.and
                                          local.get 2
                                          i32.le_u
                                          select
                                          i32.load16_u offset=2 align=1
                                          local.tee 3
                                          i32.const 8
                                          i32.shl
                                          local.get 3
                                          i32.const 8
                                          i32.shr_u
                                          i32.or
                                          i32.const 65535
                                          i32.and
                                          local.get 0
                                          i32.le_u
                                          if  ;; label = @20
                                            i32.const 0
                                            local.set 0
                                            local.get 2
                                            i32.const 1
                                            i32.add
                                            local.tee 2
                                            local.get 5
                                            local.tee 3
                                            i32.const 8
                                            i32.shl
                                            local.get 3
                                            i32.const 8
                                            i32.shr_u
                                            i32.or
                                            i32.const 65535
                                            i32.and
                                            local.tee 3
                                            i32.ge_u
                                            br_if 3 (;@17;)
                                            local.get 18
                                            local.get 2
                                            i32.const 6
                                            i32.mul
                                            local.tee 4
                                            i32.add
                                            i32.load16_u align=1
                                            local.tee 5
                                            i32.const 8
                                            i32.shl
                                            local.get 5
                                            i32.const 8
                                            i32.shr_u
                                            i32.or
                                            i32.const 65535
                                            i32.and
                                            local.tee 5
                                            local.get 1
                                            i32.const 1
                                            i32.add
                                            i32.ne
                                            br_if 1 (;@19;)
                                            local.get 4
                                            local.get 13
                                            i32.add
                                            i32.load16_u align=1
                                            local.tee 0
                                            i32.const 8
                                            i32.shl
                                            local.get 0
                                            i32.const 8
                                            i32.shr_u
                                            i32.or
                                            i32.const 65535
                                            i32.and
                                            local.set 0
                                            br 2 (;@18;)
                                          end
                                          local.get 0
                                          i32.const 1
                                          i32.add
                                          local.set 0
                                          local.get 1
                                          i32.const 1
                                          i32.add
                                          local.set 1
                                          br 2 (;@17;)
                                        end
                                        local.get 3
                                        local.set 2
                                      end
                                      local.get 5
                                      local.set 1
                                    end
                                    local.get 16
                                    i32.const 2
                                    i32.add
                                    local.set 16
                                    local.get 11
                                    i32.const 1
                                    i32.sub
                                    local.set 11
                                    local.get 2
                                    local.get 8
                                    i32.load16_u offset=2 align=1
                                    local.tee 3
                                    i32.const 8
                                    i32.shl
                                    local.get 3
                                    i32.const 8
                                    i32.shr_u
                                    i32.or
                                    i32.const 65535
                                    i32.and
                                    local.tee 4
                                    i32.ge_u
                                    br_if 2 (;@14;)
                                    local.get 11
                                    br_if 0 (;@16;)
                                  end
                                  br 1 (;@14;)
                                end
                                i32.const 0
                                local.set 1
                                local.get 3
                                local.set 0
                              end
                              local.get 2
                              local.get 4
                              i32.ge_u
                              if  ;; label = @14
                                i32.const 0
                                local.set 3
                                br 1 (;@13;)
                              end
                              i32.const 0
                              local.set 3
                              local.get 11
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 8
                              i32.const 8
                              i32.add
                              local.set 18
                              local.get 8
                              i32.const 4
                              i32.add
                              local.set 13
                              local.get 10
                              i32.const 4
                              i32.add
                              local.set 19
                              local.get 12
                              i32.const 256
                              i32.ne
                              local.set 17
                              local.get 15
                              i32.const 65535
                              i32.and
                              i32.const 1
                              i32.sub
                              local.set 20
                              loop  ;; label = @14
                                block  ;; label = @15
                                  local.get 17
                                  br_if 0 (;@15;)
                                end
                                local.get 16
                                i32.load16_u align=1
                                local.tee 3
                                if (result i32)  ;; label = @15
                                  local.get 10
                                  local.get 3
                                  i32.const 8
                                  i32.shl
                                  local.get 3
                                  i32.const 8
                                  i32.shr_u
                                  i32.or
                                  i32.const 65535
                                  i32.and
                                  i32.add
                                else
                                  i32.const 810032
                                end
                                local.get 9
                                local.get 19
                                call $fn_4144
                                local.tee 3
                                br_if 1 (;@13;)
                                block  ;; label = @15
                                  loop  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          local.get 20
                                          br_table 0 (;@19;) 1 (;@18;) 2 (;@17;)
                                        end
                                        local.get 2
                                        i32.const 1
                                        i32.add
                                        local.set 2
                                        br 1 (;@17;)
                                      end
                                      block  ;; label = @18
                                        i32.const 810682
                                        local.get 13
                                        local.get 2
                                        i32.const 6
                                        i32.mul
                                        i32.add
                                        local.get 8
                                        i32.load16_u offset=2 align=1
                                        local.tee 4
                                        local.tee 5
                                        i32.const 8
                                        i32.shl
                                        local.get 5
                                        i32.const 8
                                        i32.shr_u
                                        i32.or
                                        i32.const 65535
                                        i32.and
                                        local.get 2
                                        i32.le_u
                                        select
                                        i32.load16_u offset=2 align=1
                                        local.tee 5
                                        i32.const 8
                                        i32.shl
                                        local.get 5
                                        i32.const 8
                                        i32.shr_u
                                        i32.or
                                        i32.const 65535
                                        i32.and
                                        local.get 0
                                        i32.le_u
                                        if  ;; label = @19
                                          i32.const 0
                                          local.set 0
                                          local.get 2
                                          i32.const 1
                                          i32.add
                                          local.tee 2
                                          local.get 4
                                          local.tee 5
                                          i32.const 8
                                          i32.shl
                                          local.get 5
                                          i32.const 8
                                          i32.shr_u
                                          i32.or
                                          i32.const 65535
                                          i32.and
                                          local.tee 4
                                          i32.ge_u
                                          br_if 2 (;@17;)
                                          local.get 18
                                          local.get 2
                                          i32.const 6
                                          i32.mul
                                          local.tee 6
                                          i32.add
                                          i32.load16_u align=1
                                          local.tee 5
                                          i32.const 8
                                          i32.shl
                                          local.get 5
                                          i32.const 8
                                          i32.shr_u
                                          i32.or
                                          i32.const 65535
                                          i32.and
                                          local.tee 5
                                          local.get 1
                                          i32.const 1
                                          i32.add
                                          i32.ne
                                          br_if 1 (;@18;)
                                          local.get 6
                                          local.get 13
                                          i32.add
                                          i32.load16_u align=1
                                          local.tee 0
                                          i32.const 8
                                          i32.shl
                                          local.get 0
                                          i32.const 8
                                          i32.shr_u
                                          i32.or
                                          i32.const 65535
                                          i32.and
                                          local.set 0
                                          local.get 5
                                          local.set 1
                                          br 2 (;@17;)
                                        end
                                        local.get 0
                                        i32.const 1
                                        i32.add
                                        local.set 0
                                        local.get 1
                                        i32.const 1
                                        i32.add
                                        local.set 1
                                        br 1 (;@17;)
                                      end
                                      local.get 5
                                      local.set 1
                                      local.get 4
                                      local.set 2
                                    end
                                    local.get 8
                                    i32.load16_u offset=2 align=1
                                    local.tee 5
                                    i32.const 8
                                    i32.shl
                                    local.get 5
                                    i32.const 8
                                    i32.shr_u
                                    i32.or
                                    i32.const 65535
                                    i32.and
                                    local.set 4
                                    local.get 16
                                    i32.const 2
                                    i32.add
                                    local.set 16
                                    local.get 11
                                    i32.const 1
                                    i32.sub
                                    local.tee 11
                                    i32.const 0
                                    i32.ne
                                    local.set 6
                                    local.get 11
                                    i32.eqz
                                    br_if 1 (;@15;)
                                    local.get 2
                                    local.get 4
                                    i32.ge_u
                                    br_if 1 (;@15;)
                                    local.get 0
                                    local.set 5
                                    local.get 17
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 13
                                      local.get 2
                                      i32.const 1
                                      i32.shl
                                      i32.add
                                      i32.load16_u align=1
                                      local.tee 5
                                      i32.const 8
                                      i32.shl
                                      local.get 5
                                      i32.const 8
                                      i32.shr_u
                                      i32.or
                                      i32.const 65535
                                      i32.and
                                      local.set 5
                                    end
                                    local.get 5
                                    i32.const 9
                                    i32.shr_u
                                    local.set 12
                                    local.get 9
                                    i32.load offset=32
                                    local.set 15
                                    block (result i32)  ;; label = @17
                                      i32.const 0
                                      block (result i32)  ;; label = @18
                                        block  ;; label = @19
                                          local.get 9
                                          i32.load offset=28
                                          local.tee 4
                                          local.get 9
                                          i32.atomic.load offset=20
                                          local.tee 6
                                          i32.le_u
                                          br_if 0 (;@19;)
                                          local.get 15
                                          local.get 6
                                          i32.const 3
                                          i32.shl
                                          i32.add
                                          local.tee 6
                                          i32.load
                                          local.get 12
                                          i32.ne
                                          br_if 0 (;@19;)
                                          local.get 9
                                          i32.load offset=44
                                          local.get 6
                                          i32.load offset=4
                                          i32.const 72
                                          i32.mul
                                          i32.add
                                          br 1 (;@18;)
                                        end
                                        i32.const 0
                                        local.get 4
                                        i32.const 0
                                        i32.le_s
                                        br_if 1 (;@17;)
                                        drop
                                        local.get 4
                                        i32.const 1
                                        i32.sub
                                        local.set 4
                                        i32.const 0
                                        local.set 6
                                        block  ;; label = @19
                                          loop  ;; label = @20
                                            block  ;; label = @21
                                              local.get 15
                                              local.get 4
                                              local.get 6
                                              i32.add
                                              i32.const 1
                                              i32.shr_u
                                              local.tee 14
                                              i32.const 3
                                              i32.shl
                                              i32.add
                                              local.tee 21
                                              i32.load
                                              local.tee 22
                                              local.get 12
                                              i32.gt_s
                                              if  ;; label = @22
                                                local.get 14
                                                i32.const 1
                                                i32.sub
                                                local.set 4
                                                br 1 (;@21;)
                                              end
                                              local.get 12
                                              local.get 22
                                              i32.eq
                                              br_if 2 (;@19;)
                                              local.get 14
                                              i32.const 1
                                              i32.add
                                              local.set 6
                                            end
                                            local.get 4
                                            local.get 6
                                            i32.ge_s
                                            br_if 0 (;@20;)
                                          end
                                          i32.const 0
                                          br 2 (;@17;)
                                        end
                                        local.get 9
                                        local.get 14
                                        i32.atomic.store offset=20
                                        local.get 9
                                        i32.load offset=44
                                        local.get 21
                                        i32.load offset=4
                                        i32.const 72
                                        i32.mul
                                        i32.add
                                      end
                                      local.tee 4
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      drop
                                      local.get 4
                                      local.get 5
                                      i32.const 3
                                      i32.shr_u
                                      i32.const 56
                                      i32.and
                                      i32.add
                                      i64.load offset=8
                                      local.get 5
                                      i32.const 63
                                      i32.and
                                      i64.extend_i32_u
                                      i64.shr_u
                                      i32.wrap_i64
                                      i32.const 1
                                      i32.and
                                    end
                                    local.get 9
                                    i32.load8_u offset=48
                                    i32.eq
                                    br_if 0 (;@16;)
                                  end
                                  local.get 8
                                  i32.load16_u offset=2 align=1
                                  local.tee 5
                                  i32.const 8
                                  i32.shl
                                  local.get 5
                                  i32.const 8
                                  i32.shr_u
                                  i32.or
                                  i32.const 65535
                                  i32.and
                                  local.set 4
                                  i32.const 1
                                  local.set 6
                                end
                                local.get 6
                                i32.eqz
                                br_if 1 (;@13;)
                                local.get 2
                                local.get 4
                                i32.lt_u
                                br_if 0 (;@14;)
                              end
                            end
                            local.get 7
                            i32.const 32
                            i32.add
                            global.set 0
                            local.get 3
                            return
                          end
                          local.get 0
                          local.get 1
                          i32.load offset=4
                          call $fn_4160
                          return
                        end
                        local.get 0
                        i32.load16_u align=1
                        i32.const 256
                        i32.ne
                        br_if 8 (;@2;)
                        local.get 1
                        i32.load offset=4
                        local.set 1
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 0
                            i32.load16_u offset=2 align=1
                            local.tee 2
                            if (result i32)  ;; label = @13
                              local.get 0
                              local.get 2
                              i32.const 8
                              i32.shl
                              local.get 2
                              i32.const 8
                              i32.shr_u
                              i32.or
                              i32.const 65535
                              i32.and
                              i32.add
                            else
                              i32.const 810032
                            end
                            local.tee 0
                            i32.load16_u align=1
                            local.tee 2
                            i32.const 8
                            i32.shl
                            local.get 2
                            i32.const 8
                            i32.shr_u
                            i32.or
                            i32.const 65535
                            i32.and
                            i32.const 1
                            i32.sub
                            br_table 0 (;@12;) 1 (;@11;) 10 (;@2;)
                          end
                          local.get 0
                          local.get 1
                          call $fn_505
                          return
                        end
                        local.get 0
                        local.get 1
                        call $fn_506
                        return
                      end
                      local.get 0
                      i32.load16_u align=1
                      i32.const 256
                      i32.ne
                      br_if 7 (;@2;)
                      br 8 (;@1;)
                    end
                    local.get 0
                    i32.load16_u align=1
                    i32.const 256
                    i32.ne
                    br_if 6 (;@2;)
                    br 7 (;@1;)
                  end
                  local.get 0
                  i32.load16_u align=1
                  i32.const 256
                  i32.ne
                  br_if 5 (;@2;)
                  br 6 (;@1;)
                end
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 0
                      i32.load16_u align=1
                      local.tee 2
                      i32.const 8
                      i32.shl
                      local.get 2
                      i32.const 8
                      i32.shr_u
                      i32.or
                      i32.const 65535
                      i32.and
                      i32.const 1
                      i32.sub
                      br_table 0 (;@9;) 1 (;@8;) 2 (;@7;) 7 (;@2;)
                    end
                    local.get 0
                    local.get 1
                    i32.load offset=4
                    call $fn_4152
                    return
                  end
                  local.get 0
                  local.get 1
                  i32.load offset=4
                  call $fn_4151
                  return
                end
                local.get 0
                local.get 1
                i32.load offset=4
                call $fn_2909
                return
              end
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 0
                    i32.load16_u align=1
                    local.tee 2
                    i32.const 8
                    i32.shl
                    local.get 2
                    i32.const 8
                    i32.shr_u
                    i32.or
                    i32.const 65535
                    i32.and
                    i32.const 1
                    i32.sub
                    br_table 0 (;@8;) 1 (;@7;) 2 (;@6;) 6 (;@2;)
                  end
                  local.get 0
                  local.get 1
                  i32.load offset=4
                  call $fn_4150
                  return
                end
                local.get 0
                local.get 1
                i32.load offset=4
                call $fn_4149
                return
              end
              local.get 0
              local.get 1
              i32.load offset=4
              call $fn_2908
              return
            end
            local.get 0
            i32.load16_u align=1
            i32.const 256
            i32.ne
            br_if 2 (;@2;)
            local.get 0
            i32.load16_u offset=2 align=1
            local.tee 2
            i32.const 8
            i32.shl
            local.get 2
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            local.set 2
            local.get 0
            i32.load offset=4 align=1
            local.tee 3
            if (result i32)  ;; label = @5
              local.get 0
              local.get 3
              i32.const 24
              i32.shl
              local.get 3
              i32.const 65280
              i32.and
              i32.const 8
              i32.shl
              i32.or
              local.get 3
              i32.const 8
              i32.shr_u
              i32.const 65280
              i32.and
              local.get 3
              i32.const 24
              i32.shr_u
              i32.or
              i32.or
              i32.add
            else
              i32.const 810032
            end
            local.set 0
            br 1 (;@3;)
          end
        end
        local.get 0
        local.get 1
        call $fn_4153
        local.set 3
      end
      local.get 3
      return
    end
    block (result i32)  ;; label = @1
      local.get 1
      i32.load offset=4
      local.set 1
      i32.const 0
      local.set 2
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load16_u offset=2 align=1
              local.tee 3
              if (result i32)  ;; label = @6
                local.get 0
                local.get 3
                i32.const 8
                i32.shl
                local.get 3
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                i32.add
              else
                i32.const 810032
              end
              local.tee 3
              i32.load16_u align=1
              local.tee 5
              i32.const 8
              i32.shl
              local.get 5
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              i32.const 1
              i32.sub
              br_table 1 (;@4;) 0 (;@5;) 3 (;@2;)
            end
            local.get 3
            local.get 1
            call $fn_506
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          local.get 3
          local.get 1
          call $fn_505
          i32.eqz
          br_if 1 (;@2;)
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load16_u offset=4 align=1
            local.tee 3
            if (result i32)  ;; label = @5
              local.get 0
              local.get 3
              i32.const 8
              i32.shl
              local.get 3
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              i32.add
            else
              i32.const 810032
            end
            local.tee 0
            i32.load16_u align=1
            local.tee 3
            i32.const 8
            i32.shl
            local.get 3
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            i32.const 1
            i32.sub
            br_table 0 (;@4;) 1 (;@3;) 2 (;@2;)
          end
          local.get 0
          local.get 1
          call $fn_505
          br 2 (;@1;)
        end
        local.get 0
        local.get 1
        call $fn_506
        local.set 2
      end
      local.get 2
    end)
  ;; Function 2907
  (func $fn_2907 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load16_u offset=2 align=1
        local.tee 2
        i32.const 65535
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.load16_u offset=4 align=1
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 1
        i32.load offset=8
        local.tee 3
        i32.load offset=32
        local.tee 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        local.get 2
        i32.const 8
        i32.shl
        local.get 2
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        local.tee 4
        i32.const 506952113
        i32.mul
        i32.const 1073741823
        i32.and
        local.get 3
        i32.load offset=28
        i32.rem_u
        local.tee 2
        i32.const 12
        i32.mul
        i32.add
        local.tee 6
        i32.load offset=4
        local.tee 7
        i32.const 2
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 6
        i32.load
        i32.ne
        if  ;; label = @3
          local.get 3
          i32.load offset=24
          local.set 6
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 5
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            local.get 2
            i32.add
            local.get 6
            i32.and
            local.tee 2
            i32.const 12
            i32.mul
            i32.add
            local.tee 8
            i32.load offset=4
            local.tee 7
            i32.const 2
            i32.and
            i32.eqz
            br_if 2 (;@2;)
            local.get 8
            i32.load
            local.get 4
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 7
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=12
        local.tee 3
        i32.const 12
        i32.add
        local.set 2
        local.get 3
        i32.load8_u offset=48
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 2
          local.get 4
          call $fn_265
          br 1 (;@2;)
        end
        local.get 2
        i32.load8_u
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 3
        i32.const -1
        i32.store offset=16
        local.get 2
        local.get 4
        call $fn_243
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.get 4
        i32.const 3
        i32.shr_u
        i32.const 56
        i32.and
        i32.add
        local.tee 3
        local.get 3
        i64.load offset=8
        i64.const 1
        local.get 4
        i32.const 63
        i32.and
        i64.extend_i32_u
        i64.shl
        i64.or
        i64.store offset=8
        local.get 2
        i32.const -1
        i32.store
      end
      local.get 0
      i32.load16_u offset=4 align=1
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=8
      local.tee 6
      i32.load offset=32
      local.tee 8
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 8
      i32.shl
      local.get 2
      i32.const 8
      i32.shr_u
      i32.or
      i32.const 65535
      i32.and
      local.set 4
      local.get 0
      i32.const 6
      i32.add
      local.set 3
      local.get 6
      i32.load offset=28
      local.set 10
      loop  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 8
            local.get 3
            i32.load16_u align=1
            local.tee 5
            i32.const 8
            i32.shl
            local.get 5
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            local.tee 9
            i32.const 506952113
            i32.mul
            i32.const 1073741823
            i32.and
            local.get 10
            i32.rem_u
            local.tee 0
            i32.const 12
            i32.mul
            i32.add
            local.tee 2
            i32.load offset=4
            local.tee 7
            i32.const 2
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 9
            local.get 2
            i32.load
            i32.ne
            if  ;; label = @5
              local.get 6
              i32.load offset=24
              local.set 11
              i32.const 0
              local.set 2
              loop  ;; label = @6
                local.get 8
                local.get 2
                i32.const 1
                i32.add
                local.tee 2
                local.get 0
                i32.add
                local.get 11
                i32.and
                local.tee 0
                i32.const 12
                i32.mul
                i32.add
                local.tee 12
                i32.load offset=4
                local.tee 7
                i32.const 2
                i32.and
                i32.eqz
                br_if 2 (;@4;)
                local.get 12
                i32.load
                local.get 9
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 7
            i32.const 1
            i32.and
            br_if 1 (;@3;)
          end
          local.get 3
          i32.const 2
          i32.add
          local.set 3
          local.get 4
          i32.const 1
          i32.sub
          local.tee 4
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=12
      local.tee 8
      i32.const 12
      i32.add
      local.set 6
      loop  ;; label = @2
        local.get 5
        i32.const 8
        i32.shl
        local.get 5
        i32.const 65280
        i32.and
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        local.set 0
        block  ;; label = @3
          local.get 8
          i32.load8_u offset=48
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 6
            local.get 0
            call $fn_265
            br 1 (;@3;)
          end
          local.get 6
          i32.load8_u
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 8
          i32.const -1
          i32.store offset=16
          local.get 6
          local.get 0
          call $fn_243
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 0
          i32.const 3
          i32.shr_u
          i32.const 56
          i32.and
          i32.add
          local.tee 5
          local.get 5
          i64.load offset=8
          i64.const 1
          local.get 0
          i32.const 63
          i32.and
          i64.extend_i32_u
          i64.shl
          i64.or
          i64.store offset=8
          local.get 2
          i32.const -1
          i32.store
        end
        local.get 4
        i32.const 1
        i32.sub
        local.tee 4
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=8
        local.tee 9
        i32.load offset=32
        local.tee 10
        i32.eqz
        br_if 1 (;@1;)
        local.get 9
        i32.load offset=28
        local.set 12
        loop  ;; label = @3
          local.get 3
          i32.load16_u offset=2 align=1
          local.set 5
          local.get 3
          i32.const 2
          i32.add
          local.set 3
          block  ;; label = @4
            local.get 10
            local.get 5
            i32.const 8
            i32.shl
            local.get 5
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            local.tee 11
            i32.const 506952113
            i32.mul
            i32.const 1073741823
            i32.and
            local.get 12
            i32.rem_u
            local.tee 0
            i32.const 12
            i32.mul
            i32.add
            local.tee 2
            i32.load offset=4
            local.tee 7
            i32.const 2
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 11
            local.get 2
            i32.load
            i32.ne
            if  ;; label = @5
              local.get 9
              i32.load offset=24
              local.set 13
              i32.const 0
              local.set 2
              loop  ;; label = @6
                local.get 10
                local.get 2
                i32.const 1
                i32.add
                local.tee 2
                local.get 0
                i32.add
                local.get 13
                i32.and
                local.tee 0
                i32.const 12
                i32.mul
                i32.add
                local.tee 14
                i32.load offset=4
                local.tee 7
                i32.const 2
                i32.and
                i32.eqz
                br_if 2 (;@4;)
                local.get 14
                i32.load
                local.get 11
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 7
            i32.const 1
            i32.and
            br_if 2 (;@2;)
          end
          local.get 4
          i32.const 1
          i32.sub
          local.tee 4
          br_if 0 (;@3;)
        end
      end
    end)
  ;; Function 2908
  ;; Public source: OT::ChainContextFormat3::intersects(hb_set_t const*) const | third_party/externals/harfbuzz/src/hb-subset-plan-layout.cc (shared by several files) | match: exact
  (func $fn_2908 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.const 2
            i32.add
            local.get 0
            i32.load16_u offset=2 align=1
            local.tee 2
            i32.const 8
            i32.shl
            local.get 2
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            i32.const 1
            i32.shl
            i32.add
            local.tee 3
            i32.load16_u offset=2 align=1
            if (result i32)  ;; label = @5
              local.get 3
              i32.const 4
              i32.add
            else
              i32.const 810032
            end
            i32.load16_u align=1
            local.tee 2
            if (result i32)  ;; label = @5
              local.get 0
              local.get 2
              i32.const 8
              i32.shl
              local.get 2
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              i32.add
            else
              i32.const 810032
            end
            local.tee 2
            i32.load16_u align=1
            local.tee 5
            i32.const 8
            i32.shl
            local.get 5
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            i32.const 1
            i32.sub
            br_table 1 (;@3;) 0 (;@4;) 3 (;@1;)
          end
          local.get 2
          local.get 1
          call $fn_506
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 2
        local.get 1
        call $fn_505
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 3
      i32.const 2
      i32.add
      local.get 3
      i32.load16_u offset=2 align=1
      local.tee 2
      i32.const 8
      i32.shl
      local.get 2
      i32.const 8
      i32.shr_u
      i32.or
      i32.const 65535
      i32.and
      local.tee 5
      i32.const 1
      i32.shl
      i32.add
      local.tee 7
      i32.load16_u offset=2 align=1
      local.set 6
      local.get 0
      i32.load16_u offset=2 align=1
      local.tee 4
      if  ;; label = @2
        local.get 0
        i32.const 4
        i32.add
        local.tee 2
        local.get 4
        i32.const 8
        i32.shl
        local.get 4
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        i32.const 1
        i32.shl
        i32.add
        local.set 8
        loop  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                local.get 2
                i32.load16_u align=1
                local.tee 4
                i32.const 8
                i32.shl
                local.get 4
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                i32.add
                i32.const 810032
                local.get 4
                select
                local.tee 4
                i32.load16_u align=1
                local.tee 9
                i32.const 8
                i32.shl
                local.get 9
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                i32.const 1
                i32.sub
                br_table 1 (;@5;) 0 (;@6;) 5 (;@1;)
              end
              local.get 4
              local.get 1
              call $fn_506
              i32.eqz
              br_if 4 (;@1;)
              br 1 (;@4;)
            end
            local.get 4
            local.get 1
            call $fn_505
            i32.eqz
            br_if 3 (;@1;)
          end
          local.get 2
          i32.const 2
          i32.add
          local.tee 2
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 5
      i32.const 2
      i32.ge_u
      if  ;; label = @2
        local.get 3
        i32.const 6
        i32.add
        local.tee 2
        local.get 5
        i32.const 1
        i32.sub
        local.tee 3
        i32.const 0
        local.get 3
        local.get 5
        i32.le_u
        select
        i32.const 1
        i32.shl
        i32.add
        local.set 5
        loop  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                local.get 2
                i32.load16_u align=1
                local.tee 3
                i32.const 8
                i32.shl
                local.get 3
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                i32.add
                i32.const 810032
                local.get 3
                select
                local.tee 3
                i32.load16_u align=1
                local.tee 4
                i32.const 8
                i32.shl
                local.get 4
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                i32.const 1
                i32.sub
                br_table 1 (;@5;) 0 (;@6;) 5 (;@1;)
              end
              local.get 3
              local.get 1
              call $fn_506
              i32.eqz
              br_if 4 (;@1;)
              br 1 (;@4;)
            end
            local.get 3
            local.get 1
            call $fn_505
            i32.eqz
            br_if 3 (;@1;)
          end
          local.get 2
          i32.const 2
          i32.add
          local.tee 2
          local.get 5
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 6
      i32.eqz
      if  ;; label = @2
        i32.const 1
        return
      end
      local.get 7
      i32.const 4
      i32.add
      local.tee 2
      local.get 6
      i32.const 8
      i32.shl
      local.get 6
      i32.const 8
      i32.shr_u
      i32.or
      i32.const 65535
      i32.and
      i32.const 1
      i32.shl
      i32.add
      local.set 5
      loop  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              local.get 2
              i32.load16_u align=1
              local.tee 3
              i32.const 8
              i32.shl
              local.get 3
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              i32.add
              i32.const 810032
              local.get 3
              select
              local.tee 3
              i32.load16_u align=1
              local.tee 6
              i32.const 8
              i32.shl
              local.get 6
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              i32.const 1
              i32.sub
              br_table 1 (;@4;) 0 (;@5;) 4 (;@1;)
            end
            local.get 3
            local.get 1
            call $fn_506
            i32.eqz
            br_if 3 (;@1;)
            br 1 (;@3;)
          end
          local.get 3
          local.get 1
          call $fn_505
          i32.eqz
          br_if 2 (;@1;)
        end
        local.get 2
        i32.const 2
        i32.add
        local.tee 2
        local.get 5
        i32.ne
        br_if 0 (;@2;)
      end
      i32.const 1
      return
    end
    i32.const 0)
  ;; Function 2909
  ;; Public source: OT::ContextFormat3::intersects(hb_set_t const*) const | third_party/externals/harfbuzz/src/hb-subset-plan-layout.cc (shared by several files) | match: exact
  (func $fn_2909 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load16_u offset=6 align=1
            local.tee 2
            if (result i32)  ;; label = @5
              local.get 0
              local.get 2
              i32.const 8
              i32.shl
              local.get 2
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              i32.add
            else
              i32.const 810032
            end
            local.tee 2
            i32.load16_u align=1
            local.tee 3
            i32.const 8
            i32.shl
            local.get 3
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            i32.const 1
            i32.sub
            br_table 1 (;@3;) 0 (;@4;) 3 (;@1;)
          end
          local.get 2
          local.get 1
          call $fn_506
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 2
        local.get 1
        call $fn_505
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load16_u offset=2 align=1
      local.tee 2
      i32.const 8
      i32.shl
      local.get 2
      i32.const 8
      i32.shr_u
      i32.or
      i32.const 65535
      i32.and
      local.tee 3
      i32.const 2
      i32.lt_u
      if  ;; label = @2
        i32.const 1
        return
      end
      local.get 0
      i32.const 8
      i32.add
      local.tee 2
      local.get 3
      i32.const 1
      i32.sub
      local.tee 4
      i32.const 0
      local.get 3
      local.get 4
      i32.ge_u
      select
      i32.const 1
      i32.shl
      i32.add
      local.set 4
      loop  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              local.get 2
              i32.load16_u align=1
              local.tee 3
              i32.const 8
              i32.shl
              local.get 3
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              i32.add
              i32.const 810032
              local.get 3
              select
              local.tee 3
              i32.load16_u align=1
              local.tee 5
              i32.const 8
              i32.shl
              local.get 5
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              i32.const 1
              i32.sub
              br_table 1 (;@4;) 0 (;@5;) 4 (;@1;)
            end
            local.get 3
            local.get 1
            call $fn_506
            i32.eqz
            br_if 3 (;@1;)
            br 1 (;@3;)
          end
          local.get 3
          local.get 1
          call $fn_505
          i32.eqz
          br_if 2 (;@1;)
        end
        local.get 2
        i32.const 2
        i32.add
        local.tee 2
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
      i32.const 1
      return
    end
    i32.const 0)
  ;; Function 2910
  (func $fn_2910 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      loop  ;; label = @2
        block  ;; label = @3
          i32.const 0
          local.set 4
          local.get 2
          i32.const 7
          i32.ne
          if  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 2
                        i32.const 1
                        i32.sub
                        br_table 0 (;@10;) 1 (;@9;) 2 (;@8;) 3 (;@7;) 4 (;@6;) 5 (;@5;) 9 (;@1;) 7 (;@3;) 9 (;@1;)
                      end
                      local.get 0
                      local.get 1
                      call $fn_4153
                      return
                    end
                    local.get 0
                    i32.load16_u align=1
                    i32.const 256
                    i32.ne
                    br_if 7 (;@1;)
                    local.get 1
                    i32.load offset=4
                    local.set 2
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 0
                        i32.load16_u offset=2 align=1
                        local.tee 1
                        if (result i32)  ;; label = @11
                          local.get 0
                          local.get 1
                          i32.const 8
                          i32.shl
                          local.get 1
                          i32.const 8
                          i32.shr_u
                          i32.or
                          i32.const 65535
                          i32.and
                          i32.add
                        else
                          i32.const 810032
                        end
                        local.tee 1
                        i32.load16_u align=1
                        local.tee 0
                        i32.const 8
                        i32.shl
                        local.get 0
                        i32.const 8
                        i32.shr_u
                        i32.or
                        i32.const 65535
                        i32.and
                        i32.const 1
                        i32.sub
                        br_table 0 (;@10;) 1 (;@9;) 9 (;@1;)
                      end
                      local.get 1
                      local.get 2
                      call $fn_505
                      return
                    end
                    local.get 1
                    local.get 2
                    call $fn_506
                    return
                  end
                  local.get 0
                  i32.load16_u align=1
                  i32.const 256
                  i32.ne
                  br_if 6 (;@1;)
                  local.get 1
                  i32.load offset=4
                  local.set 2
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 0
                      i32.load16_u offset=2 align=1
                      local.tee 1
                      if (result i32)  ;; label = @10
                        local.get 0
                        local.get 1
                        i32.const 8
                        i32.shl
                        local.get 1
                        i32.const 8
                        i32.shr_u
                        i32.or
                        i32.const 65535
                        i32.and
                        i32.add
                      else
                        i32.const 810032
                      end
                      local.tee 1
                      i32.load16_u align=1
                      local.tee 0
                      i32.const 8
                      i32.shl
                      local.get 0
                      i32.const 8
                      i32.shr_u
                      i32.or
                      i32.const 65535
                      i32.and
                      i32.const 1
                      i32.sub
                      br_table 0 (;@9;) 1 (;@8;) 8 (;@1;)
                    end
                    local.get 1
                    local.get 2
                    call $fn_505
                    return
                  end
                  local.get 1
                  local.get 2
                  call $fn_506
                  return
                end
                local.get 0
                i32.load16_u align=1
                i32.const 256
                i32.ne
                br_if 5 (;@1;)
                local.get 1
                i32.load offset=4
                local.set 6
                i32.const 0
                local.set 2
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 0
                      local.tee 20
                      i32.load16_u offset=2 align=1
                      local.tee 0
                      if (result i32)  ;; label = @10
                        local.get 20
                        local.get 0
                        i32.const 8
                        i32.shl
                        local.get 0
                        i32.const 8
                        i32.shr_u
                        i32.or
                        i32.const 65535
                        i32.and
                        i32.add
                      else
                        i32.const 810032
                      end
                      local.tee 8
                      i32.load16_u align=1
                      local.tee 14
                      i32.const 8
                      i32.shl
                      local.get 14
                      i32.const 8
                      i32.shr_u
                      i32.or
                      local.tee 21
                      i32.const 65535
                      i32.and
                      i32.const 1
                      i32.sub
                      br_table 1 (;@8;) 0 (;@9;) 2 (;@7;)
                    end
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 8
                        i32.load16_u offset=2 align=1
                        local.tee 1
                        if  ;; label = @11
                          local.get 8
                          i32.load16_u offset=4 align=1
                          local.tee 0
                          i32.const 8
                          i32.shl
                          local.get 0
                          i32.const 8
                          i32.shr_u
                          i32.or
                          i32.const 65535
                          i32.and
                          local.set 2
                          local.get 1
                          br_if 1 (;@10;)
                        end
                        i32.const 810682
                        local.tee 3
                        i32.load16_u align=1
                        local.tee 0
                        i32.const 8
                        i32.shl
                        local.get 0
                        i32.const 8
                        i32.shr_u
                        i32.or
                        local.set 7
                        br 1 (;@9;)
                      end
                      local.get 8
                      i32.load16_u offset=4 align=1
                      local.tee 0
                      i32.const 8
                      i32.shl
                      local.get 0
                      i32.const 8
                      i32.shr_u
                      i32.or
                      local.set 7
                      local.get 8
                      i32.load16_u offset=2 align=1
                      i32.eqz
                      if  ;; label = @10
                        i32.const 810682
                        local.set 3
                        br 1 (;@9;)
                      end
                      local.get 8
                      i32.const 4
                      i32.add
                      local.set 3
                    end
                    local.get 7
                    i32.const 65535
                    i32.and
                    local.get 3
                    i32.load16_u offset=2 align=1
                    local.tee 0
                    i32.const 8
                    i32.shl
                    local.get 0
                    i32.const 8
                    i32.shr_u
                    i32.or
                    i32.const 65535
                    i32.and
                    i32.le_u
                    br_if 0 (;@8;)
                    local.get 8
                    i32.load16_u offset=2 align=1
                    local.tee 0
                    i32.const 8
                    i32.shl
                    local.get 0
                    i32.const 8
                    i32.shr_u
                    i32.or
                    i32.const 65535
                    i32.and
                    local.set 4
                    i32.const 0
                    local.set 2
                  end
                  local.get 20
                  i32.load16_u offset=4 align=1
                  local.tee 1
                  i32.const 8
                  i32.shl
                  local.get 1
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.const 65535
                  i32.and
                  local.set 13
                  local.get 20
                  i32.const 6
                  i32.add
                  local.set 17
                  block  ;; label = @8
                    local.get 8
                    i32.load16_u offset=2 align=1
                    local.tee 0
                    i32.const 8
                    i32.shl
                    local.get 0
                    i32.const 8
                    i32.shr_u
                    i32.or
                    i32.const 65535
                    i32.and
                    local.tee 3
                    local.get 4
                    i32.le_u
                    if  ;; label = @9
                      i32.const 0
                      local.set 0
                      br 1 (;@8;)
                    end
                    local.get 1
                    i32.eqz
                    if  ;; label = @9
                      i32.const 0
                      local.set 0
                      br 1 (;@8;)
                    end
                    local.get 8
                    i32.const 8
                    i32.add
                    local.set 11
                    local.get 8
                    i32.const 4
                    i32.add
                    local.set 15
                    i32.const 0
                    local.set 0
                    local.get 14
                    i32.const 256
                    i32.ne
                    local.set 12
                    loop  ;; label = @9
                      local.get 2
                      local.set 1
                      local.get 12
                      i32.eqz
                      if  ;; label = @10
                        local.get 15
                        local.get 4
                        i32.const 1
                        i32.shl
                        i32.add
                        i32.load16_u align=1
                        local.tee 1
                        i32.const 8
                        i32.shl
                        local.get 1
                        i32.const 8
                        i32.shr_u
                        i32.or
                        i32.const 65535
                        i32.and
                        local.set 1
                      end
                      local.get 1
                      i32.const 9
                      i32.shr_u
                      local.set 16
                      local.get 6
                      i32.load offset=32
                      local.set 10
                      block (result i32)  ;; label = @10
                        i32.const 0
                        block (result i32)  ;; label = @11
                          block  ;; label = @12
                            local.get 6
                            i32.load offset=28
                            local.tee 9
                            local.get 6
                            i32.atomic.load offset=20
                            local.tee 5
                            i32.le_u
                            br_if 0 (;@12;)
                            local.get 10
                            local.get 5
                            i32.const 3
                            i32.shl
                            i32.add
                            local.tee 5
                            i32.load
                            local.get 16
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 6
                            i32.load offset=44
                            local.get 5
                            i32.load offset=4
                            i32.const 72
                            i32.mul
                            i32.add
                            br 1 (;@11;)
                          end
                          i32.const 0
                          local.get 9
                          i32.const 0
                          i32.le_s
                          br_if 1 (;@10;)
                          drop
                          local.get 9
                          i32.const 1
                          i32.sub
                          local.set 3
                          i32.const 0
                          local.set 7
                          block  ;; label = @12
                            loop  ;; label = @13
                              block  ;; label = @14
                                local.get 10
                                local.get 3
                                local.get 7
                                i32.add
                                i32.const 1
                                i32.shr_u
                                local.tee 18
                                i32.const 3
                                i32.shl
                                i32.add
                                local.tee 9
                                i32.load
                                local.tee 5
                                local.get 16
                                i32.gt_s
                                if  ;; label = @15
                                  local.get 18
                                  i32.const 1
                                  i32.sub
                                  local.set 3
                                  br 1 (;@14;)
                                end
                                local.get 5
                                local.get 16
                                i32.eq
                                br_if 2 (;@12;)
                                local.get 18
                                i32.const 1
                                i32.add
                                local.set 7
                              end
                              local.get 3
                              local.get 7
                              i32.ge_s
                              br_if 0 (;@13;)
                            end
                            i32.const 0
                            br 2 (;@10;)
                          end
                          local.get 6
                          local.get 18
                          i32.atomic.store offset=20
                          local.get 6
                          i32.load offset=44
                          local.get 9
                          i32.load offset=4
                          i32.const 72
                          i32.mul
                          i32.add
                        end
                        local.tee 5
                        i32.eqz
                        br_if 0 (;@10;)
                        drop
                        local.get 5
                        local.get 1
                        i32.const 3
                        i32.shr_u
                        i32.const 56
                        i32.and
                        i32.add
                        i64.load offset=8
                        local.get 1
                        i32.const 63
                        i32.and
                        i64.extend_i32_u
                        i64.shr_u
                        i32.wrap_i64
                        i32.const 1
                        i32.and
                      end
                      local.get 6
                      i32.load8_u offset=48
                      i32.ne
                      if  ;; label = @10
                        local.get 8
                        i32.load16_u offset=2 align=1
                        local.tee 1
                        i32.const 8
                        i32.shl
                        local.get 1
                        i32.const 8
                        i32.shr_u
                        i32.or
                        i32.const 65535
                        i32.and
                        local.set 3
                        br 2 (;@8;)
                      end
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 21
                            i32.const 65535
                            i32.and
                            i32.const 1
                            i32.sub
                            br_table 0 (;@12;) 1 (;@11;) 2 (;@10;)
                          end
                          local.get 4
                          i32.const 1
                          i32.add
                          local.set 4
                          br 1 (;@10;)
                        end
                        block  ;; label = @11
                          block  ;; label = @12
                            i32.const 810682
                            local.get 15
                            local.get 4
                            i32.const 6
                            i32.mul
                            i32.add
                            local.get 8
                            i32.load16_u offset=2 align=1
                            local.tee 5
                            local.tee 1
                            i32.const 8
                            i32.shl
                            local.get 1
                            i32.const 8
                            i32.shr_u
                            i32.or
                            i32.const 65535
                            i32.and
                            local.get 4
                            i32.le_u
                            select
                            i32.load16_u offset=2 align=1
                            local.tee 1
                            i32.const 8
                            i32.shl
                            local.get 1
                            i32.const 8
                            i32.shr_u
                            i32.or
                            i32.const 65535
                            i32.and
                            local.get 2
                            i32.le_u
                            if  ;; label = @13
                              i32.const 0
                              local.set 2
                              local.get 4
                              i32.const 1
                              i32.add
                              local.tee 4
                              local.get 5
                              local.tee 1
                              i32.const 8
                              i32.shl
                              local.get 1
                              i32.const 8
                              i32.shr_u
                              i32.or
                              i32.const 65535
                              i32.and
                              local.tee 5
                              i32.ge_u
                              br_if 3 (;@10;)
                              local.get 11
                              local.get 4
                              i32.const 6
                              i32.mul
                              local.tee 9
                              i32.add
                              i32.load16_u align=1
                              local.tee 1
                              i32.const 8
                              i32.shl
                              local.get 1
                              i32.const 8
                              i32.shr_u
                              i32.or
                              i32.const 65535
                              i32.and
                              local.tee 1
                              local.get 0
                              i32.const 1
                              i32.add
                              i32.ne
                              br_if 1 (;@12;)
                              local.get 9
                              local.get 15
                              i32.add
                              i32.load16_u align=1
                              local.tee 0
                              i32.const 8
                              i32.shl
                              local.get 0
                              i32.const 8
                              i32.shr_u
                              i32.or
                              i32.const 65535
                              i32.and
                              local.set 2
                              br 2 (;@11;)
                            end
                            local.get 2
                            i32.const 1
                            i32.add
                            local.set 2
                            local.get 0
                            i32.const 1
                            i32.add
                            local.set 0
                            br 2 (;@10;)
                          end
                          local.get 5
                          local.set 4
                        end
                        local.get 1
                        local.set 0
                      end
                      local.get 17
                      i32.const 2
                      i32.add
                      local.set 17
                      local.get 13
                      i32.const 1
                      i32.sub
                      local.set 13
                      local.get 4
                      local.get 8
                      i32.load16_u offset=2 align=1
                      local.tee 1
                      i32.const 8
                      i32.shl
                      local.get 1
                      i32.const 8
                      i32.shr_u
                      i32.or
                      i32.const 65535
                      i32.and
                      local.tee 3
                      i32.ge_u
                      br_if 1 (;@8;)
                      local.get 13
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 3
                  local.get 4
                  i32.le_u
                  br_if 0 (;@7;)
                  local.get 13
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 8
                  i32.const 8
                  i32.add
                  local.set 18
                  local.get 8
                  i32.const 4
                  i32.add
                  local.set 23
                  local.get 14
                  i32.const 256
                  i32.ne
                  local.set 14
                  local.get 21
                  i32.const 65535
                  i32.and
                  i32.const 1
                  i32.sub
                  local.set 21
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 14
                      br_if 0 (;@9;)
                    end
                    local.get 17
                    i32.load16_u align=1
                    local.tee 1
                    if (result i32)  ;; label = @9
                      local.get 20
                      local.get 1
                      i32.const 8
                      i32.shl
                      local.get 1
                      i32.const 8
                      i32.shr_u
                      i32.or
                      i32.const 65535
                      i32.and
                      i32.add
                    else
                      i32.const 810032
                    end
                    local.tee 9
                    i32.load16_u align=1
                    local.tee 1
                    if  ;; label = @9
                      local.get 1
                      i32.const 8
                      i32.shl
                      local.get 1
                      i32.const 8
                      i32.shr_u
                      i32.or
                      i32.const 65535
                      i32.and
                      local.set 15
                      local.get 9
                      local.set 12
                      loop  ;; label = @10
                        i32.const 1
                        local.set 19
                        local.get 12
                        i32.load16_u offset=2 align=1
                        local.tee 1
                        if (result i32)  ;; label = @11
                          local.get 9
                          local.get 1
                          i32.const 8
                          i32.shl
                          local.get 1
                          i32.const 8
                          i32.shr_u
                          i32.or
                          i32.const 65535
                          i32.and
                          i32.add
                        else
                          i32.const 810032
                        end
                        local.tee 1
                        i32.load16_u offset=2 align=1
                        local.tee 5
                        i32.eqz
                        br_if 3 (;@7;)
                        local.get 5
                        i32.const 8
                        i32.shl
                        local.get 5
                        i32.const 8
                        i32.shr_u
                        i32.or
                        i32.const 65535
                        i32.and
                        i32.const 1
                        i32.sub
                        local.tee 22
                        i32.eqz
                        br_if 3 (;@7;)
                        local.get 1
                        i32.const 2
                        i32.add
                        local.set 1
                        local.get 6
                        i32.load offset=32
                        local.set 24
                        block  ;; label = @11
                          local.get 6
                          i32.load offset=28
                          local.tee 25
                          i32.const 0
                          i32.gt_s
                          if  ;; label = @12
                            local.get 25
                            i32.const 1
                            i32.sub
                            local.set 5
                            loop  ;; label = @13
                              local.get 1
                              i32.load16_u offset=2 align=1
                              local.tee 3
                              i32.const 8
                              i32.shl
                              local.get 3
                              i32.const 8
                              i32.shr_u
                              i32.or
                              i32.const 65535
                              i32.and
                              local.tee 16
                              i32.const 9
                              i32.shr_u
                              local.set 26
                              block (result i32)  ;; label = @14
                                i32.const 0
                                block (result i32)  ;; label = @15
                                  block  ;; label = @16
                                    local.get 25
                                    local.get 6
                                    i32.atomic.load offset=20
                                    local.tee 3
                                    i32.gt_u
                                    if  ;; label = @17
                                      local.get 24
                                      local.get 3
                                      i32.const 3
                                      i32.shl
                                      i32.add
                                      local.tee 3
                                      i32.load
                                      local.get 26
                                      i32.eq
                                      br_if 1 (;@16;)
                                    end
                                    i32.const 0
                                    local.set 7
                                    local.get 5
                                    local.set 3
                                    loop  ;; label = @17
                                      block  ;; label = @18
                                        local.get 24
                                        local.get 3
                                        local.get 7
                                        i32.add
                                        i32.const 1
                                        i32.shr_u
                                        local.tee 27
                                        i32.const 3
                                        i32.shl
                                        i32.add
                                        local.tee 10
                                        i32.load
                                        local.tee 11
                                        local.get 26
                                        i32.le_s
                                        if  ;; label = @19
                                          local.get 11
                                          local.get 26
                                          i32.ne
                                          if  ;; label = @20
                                            local.get 27
                                            i32.const 1
                                            i32.add
                                            local.set 7
                                            br 2 (;@18;)
                                          end
                                          local.get 6
                                          local.get 27
                                          i32.atomic.store offset=20
                                          local.get 6
                                          i32.load offset=44
                                          local.get 10
                                          i32.load offset=4
                                          i32.const 72
                                          i32.mul
                                          i32.add
                                          br 4 (;@15;)
                                        end
                                        local.get 27
                                        i32.const 1
                                        i32.sub
                                        local.set 3
                                      end
                                      local.get 3
                                      local.get 7
                                      i32.ge_s
                                      br_if 0 (;@17;)
                                    end
                                    i32.const 0
                                    br 2 (;@14;)
                                  end
                                  local.get 6
                                  i32.load offset=44
                                  local.get 3
                                  i32.load offset=4
                                  i32.const 72
                                  i32.mul
                                  i32.add
                                end
                                local.tee 3
                                i32.eqz
                                br_if 0 (;@14;)
                                drop
                                local.get 3
                                local.get 16
                                i32.const 3
                                i32.shr_u
                                i32.const 56
                                i32.and
                                i32.add
                                i64.load offset=8
                                local.get 16
                                i32.const 63
                                i32.and
                                i64.extend_i32_u
                                i64.shr_u
                                i32.wrap_i64
                                i32.const 1
                                i32.and
                              end
                              local.get 6
                              i32.load8_u offset=48
                              i32.eq
                              br_if 2 (;@11;)
                              local.get 1
                              i32.const 2
                              i32.add
                              local.set 1
                              local.get 22
                              i32.const 1
                              i32.sub
                              local.tee 22
                              br_if 0 (;@13;)
                            end
                            br 5 (;@7;)
                          end
                          local.get 6
                          i32.load8_u offset=48
                          local.set 11
                          loop  ;; label = @12
                            local.get 1
                            i32.load16_u offset=2 align=1
                            local.set 10
                            i32.const 0
                            local.set 7
                            block  ;; label = @13
                              local.get 6
                              i32.atomic.load offset=20
                              local.tee 5
                              local.get 25
                              i32.ge_u
                              br_if 0 (;@13;)
                              local.get 24
                              local.get 5
                              i32.const 3
                              i32.shl
                              i32.add
                              local.tee 3
                              i32.load
                              local.get 10
                              i32.const 8
                              i32.shl
                              local.get 10
                              i32.const 8
                              i32.shr_u
                              i32.or
                              i32.const 65535
                              i32.and
                              local.tee 10
                              i32.const 9
                              i32.shr_u
                              i32.ne
                              br_if 0 (;@13;)
                              local.get 6
                              i32.load offset=44
                              local.tee 5
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 5
                              local.get 3
                              i32.load offset=4
                              i32.const 72
                              i32.mul
                              i32.add
                              local.get 10
                              i32.const 3
                              i32.shr_u
                              i32.const 56
                              i32.and
                              i32.add
                              i64.load offset=8
                              local.get 10
                              i32.const 63
                              i32.and
                              i64.extend_i32_u
                              i64.shr_u
                              i32.wrap_i64
                              i32.const 1
                              i32.and
                              local.set 7
                            end
                            local.get 7
                            local.get 11
                            i32.eq
                            br_if 1 (;@11;)
                            local.get 1
                            i32.const 2
                            i32.add
                            local.set 1
                            local.get 22
                            i32.const 1
                            i32.sub
                            local.tee 22
                            br_if 0 (;@12;)
                          end
                          br 4 (;@7;)
                        end
                        local.get 12
                        i32.const 2
                        i32.add
                        local.set 12
                        local.get 15
                        i32.const 1
                        i32.sub
                        local.tee 15
                        br_if 0 (;@10;)
                      end
                    end
                    block  ;; label = @9
                      loop  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 21
                              br_table 0 (;@13;) 1 (;@12;) 2 (;@11;)
                            end
                            local.get 4
                            i32.const 1
                            i32.add
                            local.set 4
                            br 1 (;@11;)
                          end
                          block  ;; label = @12
                            i32.const 810682
                            local.get 23
                            local.get 4
                            i32.const 6
                            i32.mul
                            i32.add
                            local.get 8
                            i32.load16_u offset=2 align=1
                            local.tee 5
                            local.tee 1
                            i32.const 8
                            i32.shl
                            local.get 1
                            i32.const 8
                            i32.shr_u
                            i32.or
                            i32.const 65535
                            i32.and
                            local.get 4
                            i32.le_u
                            select
                            i32.load16_u offset=2 align=1
                            local.tee 1
                            i32.const 8
                            i32.shl
                            local.get 1
                            i32.const 8
                            i32.shr_u
                            i32.or
                            i32.const 65535
                            i32.and
                            local.get 2
                            i32.le_u
                            if  ;; label = @13
                              i32.const 0
                              local.set 2
                              local.get 4
                              i32.const 1
                              i32.add
                              local.tee 4
                              local.get 5
                              local.tee 1
                              i32.const 8
                              i32.shl
                              local.get 1
                              i32.const 8
                              i32.shr_u
                              i32.or
                              i32.const 65535
                              i32.and
                              local.tee 5
                              i32.ge_u
                              br_if 2 (;@11;)
                              local.get 18
                              local.get 4
                              i32.const 6
                              i32.mul
                              local.tee 9
                              i32.add
                              i32.load16_u align=1
                              local.tee 1
                              i32.const 8
                              i32.shl
                              local.get 1
                              i32.const 8
                              i32.shr_u
                              i32.or
                              i32.const 65535
                              i32.and
                              local.tee 1
                              local.get 0
                              i32.const 1
                              i32.add
                              i32.ne
                              br_if 1 (;@12;)
                              local.get 9
                              local.get 23
                              i32.add
                              i32.load16_u align=1
                              local.tee 0
                              i32.const 8
                              i32.shl
                              local.get 0
                              i32.const 8
                              i32.shr_u
                              i32.or
                              i32.const 65535
                              i32.and
                              local.set 2
                              local.get 1
                              local.set 0
                              br 2 (;@11;)
                            end
                            local.get 2
                            i32.const 1
                            i32.add
                            local.set 2
                            local.get 0
                            i32.const 1
                            i32.add
                            local.set 0
                            br 1 (;@11;)
                          end
                          local.get 1
                          local.set 0
                          local.get 5
                          local.set 4
                        end
                        local.get 8
                        i32.load16_u offset=2 align=1
                        local.tee 1
                        i32.const 8
                        i32.shl
                        local.get 1
                        i32.const 8
                        i32.shr_u
                        i32.or
                        i32.const 65535
                        i32.and
                        local.set 3
                        local.get 17
                        i32.const 2
                        i32.add
                        local.set 17
                        local.get 13
                        i32.const 1
                        i32.sub
                        local.tee 13
                        i32.const 0
                        i32.ne
                        local.set 7
                        local.get 13
                        i32.eqz
                        br_if 1 (;@9;)
                        local.get 3
                        local.get 4
                        i32.le_u
                        br_if 1 (;@9;)
                        local.get 2
                        local.set 1
                        local.get 14
                        i32.eqz
                        if  ;; label = @11
                          local.get 23
                          local.get 4
                          i32.const 1
                          i32.shl
                          i32.add
                          i32.load16_u align=1
                          local.tee 1
                          i32.const 8
                          i32.shl
                          local.get 1
                          i32.const 8
                          i32.shr_u
                          i32.or
                          i32.const 65535
                          i32.and
                          local.set 1
                        end
                        local.get 1
                        i32.const 9
                        i32.shr_u
                        local.set 10
                        local.get 6
                        i32.load offset=32
                        local.set 12
                        block (result i32)  ;; label = @11
                          i32.const 0
                          block (result i32)  ;; label = @12
                            block  ;; label = @13
                              local.get 6
                              i32.load offset=28
                              local.tee 9
                              local.get 6
                              i32.atomic.load offset=20
                              local.tee 5
                              i32.le_u
                              br_if 0 (;@13;)
                              local.get 12
                              local.get 5
                              i32.const 3
                              i32.shl
                              i32.add
                              local.tee 5
                              i32.load
                              local.get 10
                              i32.ne
                              br_if 0 (;@13;)
                              local.get 6
                              i32.load offset=44
                              local.get 5
                              i32.load offset=4
                              i32.const 72
                              i32.mul
                              i32.add
                              br 1 (;@12;)
                            end
                            i32.const 0
                            local.get 9
                            i32.const 0
                            i32.le_s
                            br_if 1 (;@11;)
                            drop
                            local.get 9
                            i32.const 1
                            i32.sub
                            local.set 3
                            i32.const 0
                            local.set 7
                            block  ;; label = @13
                              loop  ;; label = @14
                                block  ;; label = @15
                                  local.get 12
                                  local.get 3
                                  local.get 7
                                  i32.add
                                  i32.const 1
                                  i32.shr_u
                                  local.tee 11
                                  i32.const 3
                                  i32.shl
                                  i32.add
                                  local.tee 9
                                  i32.load
                                  local.tee 5
                                  local.get 10
                                  i32.gt_s
                                  if  ;; label = @16
                                    local.get 11
                                    i32.const 1
                                    i32.sub
                                    local.set 3
                                    br 1 (;@15;)
                                  end
                                  local.get 5
                                  local.get 10
                                  i32.eq
                                  br_if 2 (;@13;)
                                  local.get 11
                                  i32.const 1
                                  i32.add
                                  local.set 7
                                end
                                local.get 3
                                local.get 7
                                i32.ge_s
                                br_if 0 (;@14;)
                              end
                              i32.const 0
                              br 2 (;@11;)
                            end
                            local.get 6
                            local.get 11
                            i32.atomic.store offset=20
                            local.get 6
                            i32.load offset=44
                            local.get 9
                            i32.load offset=4
                            i32.const 72
                            i32.mul
                            i32.add
                          end
                          local.tee 5
                          i32.eqz
                          br_if 0 (;@11;)
                          drop
                          local.get 5
                          local.get 1
                          i32.const 3
                          i32.shr_u
                          i32.const 56
                          i32.and
                          i32.add
                          i64.load offset=8
                          local.get 1
                          i32.const 63
                          i32.and
                          i64.extend_i32_u
                          i64.shr_u
                          i32.wrap_i64
                          i32.const 1
                          i32.and
                        end
                        local.get 6
                        i32.load8_u offset=48
                        i32.eq
                        br_if 0 (;@10;)
                      end
                      local.get 8
                      i32.load16_u offset=2 align=1
                      local.tee 1
                      i32.const 8
                      i32.shl
                      local.get 1
                      i32.const 8
                      i32.shr_u
                      i32.or
                      i32.const 65535
                      i32.and
                      local.set 3
                      i32.const 1
                      local.set 7
                    end
                    i32.const 0
                    local.set 19
                    local.get 7
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 3
                    local.get 4
                    i32.gt_u
                    br_if 0 (;@8;)
                  end
                end
                local.get 19
                return
              end
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 0
                    i32.load16_u align=1
                    local.tee 2
                    i32.const 8
                    i32.shl
                    local.get 2
                    i32.const 8
                    i32.shr_u
                    i32.or
                    i32.const 65535
                    i32.and
                    i32.const 1
                    i32.sub
                    br_table 0 (;@8;) 1 (;@7;) 2 (;@6;) 7 (;@1;)
                  end
                  local.get 0
                  local.get 1
                  i32.load offset=4
                  call $fn_4152
                  return
                end
                local.get 0
                local.get 1
                i32.load offset=4
                call $fn_4151
                return
              end
              local.get 0
              local.get 1
              i32.load offset=4
              call $fn_2909
              return
            end
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.load16_u align=1
                  local.tee 2
                  i32.const 8
                  i32.shl
                  local.get 2
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.const 65535
                  i32.and
                  i32.const 1
                  i32.sub
                  br_table 0 (;@7;) 1 (;@6;) 2 (;@5;) 6 (;@1;)
                end
                local.get 0
                local.get 1
                i32.load offset=4
                call $fn_4150
                return
              end
              local.get 0
              local.get 1
              i32.load offset=4
              call $fn_4149
              return
            end
            local.get 0
            local.get 1
            i32.load offset=4
            call $fn_2908
            return
          end
          local.get 0
          i32.load16_u align=1
          i32.const 256
          i32.ne
          br_if 2 (;@1;)
          local.get 0
          i32.load16_u offset=2 align=1
          local.tee 2
          i32.const 8
          i32.shl
          local.get 2
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          local.set 2
          local.get 0
          i32.load offset=4 align=1
          local.tee 4
          if (result i32)  ;; label = @4
            local.get 0
            local.get 4
            i32.const 24
            i32.shl
            local.get 4
            i32.const 65280
            i32.and
            i32.const 8
            i32.shl
            i32.or
            local.get 4
            i32.const 8
            i32.shr_u
            i32.const 65280
            i32.and
            local.get 4
            i32.const 24
            i32.shr_u
            i32.or
            i32.or
            i32.add
          else
            i32.const 810032
          end
          local.set 0
          br 1 (;@2;)
        end
      end
      local.get 0
      i32.load16_u align=1
      i32.const 256
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.load offset=4
      call $fn_4679
      local.set 4
    end
    local.get 4)
  ;; Function 2911
  (func $fn_2911 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    loop  ;; label = @1
      block  ;; label = @2
        local.get 0
        call $fn_638
        local.get 0
        local.get 0
        i32.load offset=20
        local.get 0
        i32.load offset=28
        i32.add
        local.tee 1
        i32.store offset=20
        local.get 0
        i32.load
        local.tee 3
        i32.const 1
        i32.sub
        i32.const 1
        i32.gt_u
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=8
        local.tee 2
        local.get 0
        i32.load offset=4
        local.tee 4
        i32.load16_u offset=2 align=1
        local.tee 5
        i32.const 8
        i32.shl
        local.get 5
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        i32.ge_u
        br_if 0 (;@2;)
        local.get 1
        local.get 0
        i32.load offset=24
        i32.eq
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=32
        block (result i32)  ;; label = @3
          local.get 3
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 4
            local.get 2
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u offset=4 align=1
            local.tee 3
            i32.const 8
            i32.shl
            local.get 3
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=16
        end
        local.tee 6
        i32.const 9
        i32.shr_u
        local.set 3
        i32.load
        local.tee 1
        i32.atomic.load offset=20
        local.set 2
        local.get 1
        i32.load offset=32
        local.set 7
        block (result i32)  ;; label = @3
          i32.const 0
          block (result i32)  ;; label = @4
            block  ;; label = @5
              local.get 2
              local.get 1
              i32.load offset=28
              local.tee 4
              i32.ge_u
              br_if 0 (;@5;)
              local.get 7
              local.get 2
              i32.const 3
              i32.shl
              i32.add
              local.tee 2
              i32.load
              local.get 3
              i32.ne
              br_if 0 (;@5;)
              local.get 1
              i32.load offset=44
              local.get 2
              i32.load offset=4
              i32.const 72
              i32.mul
              i32.add
              br 1 (;@4;)
            end
            i32.const 0
            local.get 4
            i32.const 0
            i32.le_s
            br_if 1 (;@3;)
            drop
            local.get 4
            i32.const 1
            i32.sub
            local.set 2
            i32.const 0
            local.set 4
            block  ;; label = @5
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 7
                  local.get 2
                  local.get 4
                  i32.add
                  i32.const 1
                  i32.shr_u
                  local.tee 5
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 8
                  i32.load
                  local.tee 9
                  local.get 3
                  i32.gt_s
                  if  ;; label = @8
                    local.get 5
                    i32.const 1
                    i32.sub
                    local.set 2
                    br 1 (;@7;)
                  end
                  local.get 3
                  local.get 9
                  i32.eq
                  br_if 2 (;@5;)
                  local.get 5
                  i32.const 1
                  i32.add
                  local.set 4
                end
                local.get 2
                local.get 4
                i32.ge_s
                br_if 0 (;@6;)
              end
              i32.const 0
              br 2 (;@3;)
            end
            local.get 1
            local.get 5
            i32.atomic.store offset=20
            local.get 1
            i32.load offset=44
            local.get 8
            i32.load offset=4
            i32.const 72
            i32.mul
            i32.add
          end
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          drop
          local.get 3
          local.get 6
          i32.const 3
          i32.shr_u
          i32.const 56
          i32.and
          i32.add
          i64.load offset=8
          local.get 6
          i32.const 63
          i32.and
          i64.extend_i32_u
          i64.shr_u
          i32.wrap_i64
          i32.const 1
          i32.and
        end
        local.get 1
        i32.load8_u offset=48
        i32.eq
        br_if 1 (;@1;)
      end
    end)
  ;; Function 2912
  (func $fn_2912 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 1
    global.set 0
    block  ;; label = @1
      block (result i32)  ;; label = @2
        local.get 0
        i32.load offset=2120
        local.tee 2
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 2
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.const 24
            i32.add
            local.get 0
            i32.const 1596
            i32.add
            local.get 2
            select
            local.tee 5
            i32.load8_u offset=12
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 5
            i32.load offset=32
            local.tee 6
            i32.eqz
            br_if 0 (;@4;)
            local.get 6
            i32.const 18359458
            local.get 5
            i32.load offset=28
            i32.rem_u
            local.tee 2
            i32.const 12
            i32.mul
            i32.add
            local.tee 3
            i32.load offset=4
            local.tee 4
            i32.const 2
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.load
            i32.const 1196643650
            i32.ne
            if  ;; label = @5
              local.get 5
              i32.load offset=24
              local.set 7
              i32.const 0
              local.set 4
              local.get 2
              local.set 3
              loop  ;; label = @6
                local.get 6
                local.get 4
                i32.const 1
                i32.add
                local.tee 4
                local.get 3
                i32.add
                local.get 7
                i32.and
                local.tee 3
                i32.const 12
                i32.mul
                i32.add
                local.tee 8
                i32.load offset=4
                local.tee 9
                i32.const 2
                i32.and
                i32.eqz
                br_if 2 (;@4;)
                local.get 8
                i32.load
                i32.const 1196643650
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 9
              i32.const 1
              i32.and
              i32.eqz
              br_if 1 (;@4;)
              i32.const 0
              local.set 0
              loop  ;; label = @6
                local.get 6
                local.get 0
                i32.const 1
                i32.add
                local.tee 0
                local.get 2
                i32.add
                local.get 7
                i32.and
                local.tee 2
                i32.const 12
                i32.mul
                i32.add
                local.tee 3
                i32.load offset=4
                local.tee 4
                i32.const 2
                i32.and
                if  ;; label = @7
                  local.get 3
                  i32.load
                  i32.const 1196643650
                  i32.ne
                  br_if 1 (;@6;)
                  br 4 (;@3;)
                end
              end
              i32.const 810032
              br 3 (;@2;)
            end
            local.get 4
            i32.const 1
            i32.and
            br_if 1 (;@3;)
          end
          local.get 1
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=8 align=8
          local.get 1
          i64.const 0
          i64.store offset=21 align=1
          local.get 1
          i64.const 0
          i64.store
          local.get 1
          i32.const 0
          i32.store offset=32
          local.get 1
          i32.const 0
          i32.store8 offset=41
          local.get 0
          i32.load offset=36
          local.tee 0
          call $fn_324
          local.set 2
          local.get 1
          i32.const 1
          i32.store8 offset=40
          local.get 1
          local.get 2
          i32.store offset=36
          local.get 1
          local.get 1
          local.get 0
          i32.const 1196643650
          call $fn_288
          call $fn_4678
          local.tee 0
          i32.store offset=44
          local.get 1
          i32.load offset=32
          local.tee 2
          if  ;; label = @4
            local.get 2
            call $via_font_collection_clear_caches_210
          end
          block  ;; label = @4
            local.get 0
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.atomic.load
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.const 1
            i32.atomic.rmw.add
            drop
          end
          local.get 1
          i32.const 1196643650
          i32.store
          local.get 5
          local.get 1
          i32.const -1055382366
          local.get 1
          i32.const 44
          i32.add
          call $fn_516
          local.get 1
          i32.load offset=44
          call $via_font_collection_clear_caches_210
          br 2 (;@1;)
        end
        local.get 6
        local.get 2
        i32.const 12
        i32.mul
        i32.add
        i32.const 8
        i32.add
        i32.const 810032
        local.get 4
        i32.const 1
        i32.and
        select
      end
      i32.load
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.atomic.load
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 1
    i32.const 48
    i32.add
    global.set 0
    local.get 0)
  ;; Function 2913
  (func $fn_2913 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 1
    global.set 0
    block  ;; label = @1
      block (result i32)  ;; label = @2
        local.get 0
        i32.load offset=2120
        local.tee 2
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 2
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.const 24
            i32.add
            local.get 0
            i32.const 1596
            i32.add
            local.get 2
            select
            local.tee 5
            i32.load8_u offset=12
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 5
            i32.load offset=32
            local.tee 6
            i32.eqz
            br_if 0 (;@4;)
            local.get 6
            i32.const 553384806
            local.get 5
            i32.load offset=28
            i32.rem_u
            local.tee 2
            i32.const 12
            i32.mul
            i32.add
            local.tee 3
            i32.load offset=4
            local.tee 4
            i32.const 2
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.load
            i32.const 1195656518
            i32.ne
            if  ;; label = @5
              local.get 5
              i32.load offset=24
              local.set 7
              i32.const 0
              local.set 4
              local.get 2
              local.set 3
              loop  ;; label = @6
                local.get 6
                local.get 4
                i32.const 1
                i32.add
                local.tee 4
                local.get 3
                i32.add
                local.get 7
                i32.and
                local.tee 3
                i32.const 12
                i32.mul
                i32.add
                local.tee 8
                i32.load offset=4
                local.tee 9
                i32.const 2
                i32.and
                i32.eqz
                br_if 2 (;@4;)
                local.get 8
                i32.load
                i32.const 1195656518
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 9
              i32.const 1
              i32.and
              i32.eqz
              br_if 1 (;@4;)
              i32.const 0
              local.set 0
              loop  ;; label = @6
                local.get 6
                local.get 0
                i32.const 1
                i32.add
                local.tee 0
                local.get 2
                i32.add
                local.get 7
                i32.and
                local.tee 2
                i32.const 12
                i32.mul
                i32.add
                local.tee 3
                i32.load offset=4
                local.tee 4
                i32.const 2
                i32.and
                if  ;; label = @7
                  local.get 3
                  i32.load
                  i32.const 1195656518
                  i32.ne
                  br_if 1 (;@6;)
                  br 4 (;@3;)
                end
              end
              i32.const 810032
              br 3 (;@2;)
            end
            local.get 4
            i32.const 1
            i32.and
            br_if 1 (;@3;)
          end
          local.get 1
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=8 align=8
          local.get 1
          i64.const 0
          i64.store offset=21 align=1
          local.get 1
          i64.const 0
          i64.store
          local.get 1
          i32.const 0
          i32.store offset=32
          local.get 1
          i32.const 0
          i32.store8 offset=41
          local.get 0
          i32.load offset=36
          local.tee 0
          call $fn_324
          local.set 2
          local.get 1
          i32.const 1
          i32.store8 offset=40
          local.get 1
          local.get 2
          i32.store offset=36
          local.get 1
          local.get 1
          local.get 0
          i32.const 1195656518
          call $fn_288
          call $fn_4690
          local.tee 0
          i32.store offset=44
          local.get 1
          i32.load offset=32
          local.tee 2
          if  ;; label = @4
            local.get 2
            call $via_font_collection_clear_caches_210
          end
          block  ;; label = @4
            local.get 0
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.atomic.load
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.const 1
            i32.atomic.rmw.add
            drop
          end
          local.get 1
          i32.const 1195656518
          i32.store
          local.get 5
          local.get 1
          i32.const -1594098842
          local.get 1
          i32.const 44
          i32.add
          call $fn_516
          local.get 1
          i32.load offset=44
          call $via_font_collection_clear_caches_210
          br 2 (;@1;)
        end
        local.get 6
        local.get 2
        i32.const 12
        i32.mul
        i32.add
        i32.const 8
        i32.add
        i32.const 810032
        local.get 4
        i32.const 1
        i32.and
        select
      end
      i32.load
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.atomic.load
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 1
    i32.const 48
    i32.add
    global.set 0
    local.get 0)
  ;; Function 2914
  (func $fn_2914 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32)
    local.get 2
    i32.const 0
    local.get 2
    i32.const 0
    i32.gt_s
    select
    local.set 13
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 13
          local.get 11
          local.get 11
          i32.const 1
          i32.shr_u
          i32.add
          i32.const 8
          i32.add
          local.tee 11
          i32.gt_u
          br_if 0 (;@3;)
        end
        local.get 11
        i32.const 1073741823
        i32.gt_u
        if  ;; label = @3
          i32.const 0
          return
        end
        i32.const 0
        local.get 11
        i32.const 2
        i32.shl
        call $fn_229
        local.tee 12
        i32.eqz
        br_if 1 (;@1;)
        local.get 13
        i32.const 2
        i32.shl
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 12
        i32.const 0
        local.get 3
        memory.fill
      end
      local.get 0
      i32.const 8
      i32.add
      local.set 5
      local.get 2
      local.get 0
      i32.load16_u offset=6 align=1
      local.tee 3
      i32.const 8
      i32.shl
      local.get 3
      i32.const 8
      i32.shr_u
      i32.or
      i32.const 65535
      i32.and
      local.tee 3
      local.get 2
      local.get 3
      i32.lt_u
      select
      local.tee 4
      if  ;; label = @2
        i32.const 810032
        i32.load
        local.set 9
        i32.const 0
        local.set 3
        loop  ;; label = @3
          local.get 5
          local.get 1
          local.get 3
          i32.const 2
          i32.shl
          local.tee 7
          i32.add
          local.tee 8
          f32.load
          i32.const 0
          i32.const 1
          call $fn_1956
          f32.const 0x1p+14 (;=16384;)
          f32.mul
          f32.const 0x1p-1 (;=0.5;)
          f32.add
          f32.floor
          i32.trunc_sat_f32_s
          local.set 6
          block  ;; label = @4
            local.get 2
            local.get 3
            i32.le_s
            if  ;; label = @5
              i32.const 1858944
              local.tee 7
              local.get 9
              i32.store
              br 1 (;@4;)
            end
            local.get 7
            local.get 12
            i32.add
            local.set 7
          end
          local.get 7
          local.get 6
          i32.store
          local.get 8
          local.get 6
          f32.convert_i32_s
          f32.const 0x1p-14 (;=6.10352e-05;)
          f32.mul
          f32.store
          local.get 5
          local.get 5
          i32.load16_u align=1
          local.tee 6
          i32.const 8
          i32.shl
          local.get 6
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          i32.const 2
          i32.shl
          i32.add
          i32.const 2
          i32.add
          local.set 5
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      block  ;; label = @2
        local.get 0
        i32.load16_u align=1
        local.tee 3
        i32.const 8
        i32.shl
        local.get 3
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        i32.const 2
        i32.lt_u
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 4
          local.get 0
          i32.load16_u offset=6 align=1
          local.tee 3
          i32.const 8
          i32.shl
          local.get 3
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          local.tee 6
          i32.ge_u
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 6
            local.get 4
            i32.sub
            i32.const 3
            i32.and
            local.tee 9
            i32.eqz
            if  ;; label = @5
              local.get 4
              local.set 3
              br 1 (;@4;)
            end
            i32.const 0
            local.set 7
            local.get 4
            local.set 3
            loop  ;; label = @5
              local.get 5
              local.get 5
              i32.load16_u align=1
              local.tee 8
              i32.const 8
              i32.shl
              local.get 8
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              i32.const 2
              i32.shl
              i32.add
              i32.const 2
              i32.add
              local.set 5
              local.get 3
              i32.const 1
              i32.add
              local.set 3
              local.get 7
              i32.const 1
              i32.add
              local.tee 7
              local.get 9
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 4
          local.get 6
          i32.sub
          i32.const -4
          i32.gt_u
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 5
            local.get 5
            i32.load16_u align=1
            local.tee 4
            i32.const 8
            i32.shl
            local.get 4
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            i32.const 2
            i32.shl
            i32.add
            local.tee 4
            i32.const 2
            i32.add
            local.get 4
            i32.load16_u offset=2 align=1
            local.tee 4
            i32.const 8
            i32.shl
            local.get 4
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            i32.const 2
            i32.shl
            i32.add
            local.tee 4
            i32.const 2
            i32.add
            local.get 4
            i32.load16_u offset=2 align=1
            local.tee 4
            i32.const 8
            i32.shl
            local.get 4
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            i32.const 2
            i32.shl
            i32.add
            local.tee 4
            local.get 4
            i32.load16_u offset=2 align=1
            local.tee 4
            i32.const 8
            i32.shl
            local.get 4
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            i32.const 2
            i32.shl
            i32.add
            i32.const 4
            i32.add
            local.set 5
            local.get 3
            i32.const 4
            i32.add
            local.tee 3
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 5
        i32.load align=1
        local.tee 3
        if (result i32)  ;; label = @3
          local.get 0
          local.get 3
          i32.const 24
          i32.shl
          local.get 3
          i32.const 65280
          i32.and
          i32.const 8
          i32.shl
          i32.or
          local.get 3
          i32.const 8
          i32.shr_u
          i32.const 65280
          i32.and
          local.get 3
          i32.const 24
          i32.shr_u
          i32.or
          i32.or
          i32.add
        else
          i32.const 810032
        end
        local.set 15
        block  ;; label = @3
          local.get 5
          i32.load offset=4 align=1
          local.tee 3
          if (result i32)  ;; label = @4
            local.get 0
            local.get 3
            i32.const 24
            i32.shl
            local.get 3
            i32.const 65280
            i32.and
            i32.const 8
            i32.shl
            i32.or
            local.get 3
            i32.const 8
            i32.shr_u
            i32.const 65280
            i32.and
            local.get 3
            i32.const 24
            i32.shr_u
            i32.or
            i32.or
            i32.add
          else
            i32.const 810032
          end
          local.tee 9
          i32.load offset=2 align=1
          local.tee 0
          if (result i32)  ;; label = @4
            local.get 9
            local.get 0
            i32.const 24
            i32.shl
            local.get 0
            i32.const 65280
            i32.and
            i32.const 8
            i32.shl
            i32.or
            local.get 0
            i32.const 8
            i32.shr_u
            i32.const 65280
            i32.and
            local.get 0
            i32.const 24
            i32.shr_u
            i32.or
            i32.or
            i32.add
          else
            i32.const 810032
          end
          i32.load16_u offset=2 align=1
          local.tee 0
          i32.eqz
          if  ;; label = @4
            i32.const 810032
            local.set 7
            br 1 (;@3;)
          end
          local.get 0
          i32.const 8
          i32.shl
          local.get 0
          i32.const 8
          i32.shr_u
          i32.or
          local.tee 0
          i32.const 65535
          i32.and
          local.tee 8
          i32.const 2
          i32.shl
          i32.const 4
          i32.add
          call $malloc
          local.tee 7
          i32.eqz
          if  ;; label = @4
            i32.const 810032
            local.set 7
            br 1 (;@3;)
          end
          local.get 7
          local.get 8
          i32.store
          local.get 7
          i32.const 4
          i32.add
          local.set 6
          i32.const 0
          local.set 3
          block  ;; label = @4
            local.get 0
            i32.const 65535
            i32.and
            i32.const 4
            i32.lt_u
            br_if 0 (;@4;)
            local.get 8
            i32.const 4
            i32.sub
            local.tee 4
            i32.const 2
            i32.shr_u
            i32.const 1
            i32.add
            local.tee 10
            i32.const 3
            i32.and
            local.set 5
            i32.const 0
            local.set 0
            local.get 4
            i32.const 12
            i32.ge_u
            if  ;; label = @5
              local.get 10
              i32.const 2147483644
              i32.and
              local.set 14
              i32.const 0
              local.set 10
              loop  ;; label = @6
                local.get 6
                local.get 3
                i32.const 2
                i32.shl
                i32.add
                local.tee 4
                i32.const -2147483648
                i32.atomic.store
                local.get 4
                i32.const -2147483648
                i32.atomic.store offset=4
                local.get 4
                i32.const -2147483648
                i32.atomic.store offset=8
                local.get 4
                i32.const -2147483648
                i32.atomic.store offset=12
                local.get 4
                i32.const -2147483648
                i32.atomic.store offset=16
                local.get 4
                i32.const -2147483648
                i32.atomic.store offset=20
                local.get 4
                i32.const -2147483648
                i32.atomic.store offset=24
                local.get 4
                i32.const -2147483648
                i32.atomic.store offset=28
                local.get 4
                i32.const -2147483648
                i32.atomic.store offset=32
                local.get 4
                i32.const -2147483648
                i32.atomic.store offset=36
                local.get 4
                i32.const -2147483648
                i32.atomic.store offset=40
                local.get 4
                i32.const -2147483648
                i32.atomic.store offset=44
                local.get 4
                i32.const -2147483648
                i32.atomic.store offset=48
                local.get 4
                i32.const -2147483648
                i32.atomic.store offset=52
                local.get 4
                i32.const -2147483648
                i32.atomic.store offset=56
                local.get 4
                i32.const -2147483648
                i32.atomic.store offset=60
                local.get 3
                i32.const 16
                i32.add
                local.set 3
                local.get 10
                i32.const 4
                i32.add
                local.tee 10
                local.get 14
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 5
            i32.eqz
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 6
              local.get 3
              i32.const 2
              i32.shl
              i32.add
              local.tee 4
              i32.const -2147483648
              i32.atomic.store
              local.get 4
              i32.const -2147483648
              i32.atomic.store offset=4
              local.get 4
              i32.const -2147483648
              i32.atomic.store offset=8
              local.get 4
              i32.const -2147483648
              i32.atomic.store offset=12
              local.get 3
              i32.const 4
              i32.add
              local.set 3
              local.get 0
              i32.const 1
              i32.add
              local.tee 0
              local.get 5
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 3
          local.get 8
          i32.ge_u
          br_if 0 (;@3;)
          local.get 3
          local.set 0
          local.get 8
          local.get 3
          i32.sub
          i32.const 7
          i32.and
          local.tee 4
          if  ;; label = @4
            i32.const 0
            local.set 5
            loop  ;; label = @5
              local.get 6
              local.get 0
              i32.const 2
              i32.shl
              i32.add
              i32.const -2147483648
              i32.atomic.store
              local.get 0
              i32.const 1
              i32.add
              local.set 0
              local.get 5
              i32.const 1
              i32.add
              local.tee 5
              local.get 4
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 3
          local.get 8
          i32.sub
          i32.const -8
          i32.gt_u
          br_if 0 (;@3;)
          local.get 6
          i32.const 28
          i32.add
          local.set 4
          local.get 6
          i32.const 24
          i32.add
          local.set 5
          local.get 6
          i32.const 20
          i32.add
          local.set 10
          local.get 6
          i32.const 16
          i32.add
          local.set 14
          local.get 6
          i32.const 12
          i32.add
          local.set 16
          local.get 6
          i32.const 8
          i32.add
          local.set 17
          local.get 6
          i32.const 4
          i32.add
          local.set 18
          loop  ;; label = @4
            local.get 6
            local.get 0
            i32.const 2
            i32.shl
            local.tee 3
            i32.add
            i32.const -2147483648
            i32.atomic.store
            local.get 3
            local.get 18
            i32.add
            i32.const -2147483648
            i32.atomic.store
            local.get 3
            local.get 17
            i32.add
            i32.const -2147483648
            i32.atomic.store
            local.get 3
            local.get 16
            i32.add
            i32.const -2147483648
            i32.atomic.store
            local.get 3
            local.get 14
            i32.add
            i32.const -2147483648
            i32.atomic.store
            local.get 3
            local.get 10
            i32.add
            i32.const -2147483648
            i32.atomic.store
            local.get 3
            local.get 5
            i32.add
            i32.const -2147483648
            i32.atomic.store
            local.get 3
            local.get 4
            i32.add
            i32.const -2147483648
            i32.atomic.store
            local.get 0
            i32.const 8
            i32.add
            local.tee 0
            local.get 8
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 2
        if  ;; label = @3
          local.get 9
          i32.const 8
          i32.add
          local.set 6
          i32.const 810032
          i32.load
          local.set 3
          i32.const 0
          local.set 5
          loop  ;; label = @4
            block (result i32)  ;; label = @5
              local.get 5
              local.get 13
              i32.ge_u
              if  ;; label = @6
                i32.const 1858944
                local.get 3
                i32.store
                local.get 3
                br 1 (;@5;)
              end
              local.get 12
              local.get 5
              i32.const 2
              i32.shl
              i32.add
              i32.load
            end
            local.set 8
            f32.const 0x1p-1 (;=0.5;)
            local.set 19
            block  ;; label = @5
              local.get 15
              local.get 5
              call $fn_270
              local.tee 10
              i32.const 16
              i32.shr_u
              local.tee 0
              local.get 9
              i32.load16_u offset=6 align=1
              local.tee 4
              i32.const 8
              i32.shl
              local.get 4
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              i32.ge_u
              br_if 0 (;@5;)
              local.get 6
              local.get 0
              i32.const 2
              i32.shl
              i32.add
              i32.load align=1
              local.tee 0
              if (result i32)  ;; label = @6
                local.get 9
                local.get 0
                i32.const 24
                i32.shl
                local.get 0
                i32.const 65280
                i32.and
                i32.const 8
                i32.shl
                i32.or
                local.get 0
                i32.const 8
                i32.shr_u
                i32.const 65280
                i32.and
                local.get 0
                i32.const 24
                i32.shr_u
                i32.or
                i32.or
                i32.add
              else
                i32.const 810032
              end
              local.set 4
              local.get 9
              i32.load offset=2 align=1
              local.tee 0
              if (result i32)  ;; label = @6
                local.get 9
                local.get 0
                i32.const 24
                i32.shl
                local.get 0
                i32.const 65280
                i32.and
                i32.const 8
                i32.shl
                i32.or
                local.get 0
                i32.const 8
                i32.shr_u
                i32.const 65280
                i32.and
                local.get 0
                i32.const 24
                i32.shr_u
                i32.or
                i32.or
                i32.add
              else
                i32.const 810032
              end
              local.set 0
              local.get 4
              i32.load16_u offset=4 align=1
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              local.get 10
              i32.const 65535
              i32.and
              local.get 12
              local.get 13
              local.get 0
              local.get 7
              call $fn_274
              f32.const 0x1p-1 (;=0.5;)
              f32.add
              local.set 19
            end
            local.get 1
            local.get 5
            i32.const 2
            i32.shl
            i32.add
            i32.const 65536
            i32.const -65536
            local.get 19
            f32.floor
            local.get 8
            f32.convert_i32_s
            f32.add
            i32.trunc_sat_f32_s
            local.tee 0
            local.get 0
            i32.const -65536
            i32.le_s
            select
            local.tee 0
            local.get 0
            i32.const 65536
            i32.ge_s
            select
            f32.convert_i32_s
            f32.const 0x1p-14 (;=6.10352e-05;)
            f32.mul
            f32.store
            local.get 5
            i32.const 1
            i32.add
            local.tee 5
            local.get 2
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 7
        i32.const 810032
        i32.eq
        br_if 0 (;@2;)
        local.get 7
        call $free
      end
      i32.const 1
      local.set 5
      local.get 11
      i32.const 1
      i32.sub
      i32.const -3
      i32.gt_u
      br_if 0 (;@1;)
      local.get 12
      call $free
    end
    local.get 5)
  ;; Function 2915
  (func $fn_2915 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 8
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.const 810032
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.load16_u offset=6 align=1
      local.set 15
      block  ;; label = @2
        local.get 0
        i32.load offset=2 align=1
        local.tee 6
        if (result i32)  ;; label = @3
          local.get 0
          local.get 6
          i32.const 24
          i32.shl
          local.get 6
          i32.const 65280
          i32.and
          i32.const 8
          i32.shl
          i32.or
          local.get 6
          i32.const 8
          i32.shr_u
          i32.const 65280
          i32.and
          local.get 6
          i32.const 24
          i32.shr_u
          i32.or
          i32.or
          i32.add
        else
          i32.const 810032
        end
        i32.load16_u offset=2 align=1
        local.tee 6
        i32.eqz
        if  ;; label = @3
          i32.const 810032
          local.set 14
          br 1 (;@2;)
        end
        local.get 6
        i32.const 8
        i32.shl
        local.get 6
        i32.const 8
        i32.shr_u
        i32.or
        local.tee 6
        i32.const 65535
        i32.and
        local.tee 12
        i32.const 2
        i32.shl
        i32.const 4
        i32.add
        call $malloc
        local.tee 14
        i32.eqz
        if  ;; label = @3
          i32.const 810032
          local.set 14
          br 1 (;@2;)
        end
        local.get 14
        local.get 12
        i32.store
        local.get 14
        i32.const 4
        i32.add
        local.set 10
        block  ;; label = @3
          local.get 6
          i32.const 65535
          i32.and
          i32.const 4
          i32.lt_u
          br_if 0 (;@3;)
          local.get 12
          i32.const 4
          i32.sub
          local.tee 7
          i32.const 2
          i32.shr_u
          i32.const 1
          i32.add
          local.tee 13
          i32.const 3
          i32.and
          local.set 11
          i32.const 0
          local.set 6
          local.get 7
          i32.const 12
          i32.ge_u
          if  ;; label = @4
            local.get 13
            i32.const 2147483644
            i32.and
            local.set 16
            i32.const 0
            local.set 13
            loop  ;; label = @5
              local.get 10
              local.get 9
              i32.const 2
              i32.shl
              i32.add
              local.tee 7
              i32.const -2147483648
              i32.atomic.store
              local.get 7
              i32.const -2147483648
              i32.atomic.store offset=4
              local.get 7
              i32.const -2147483648
              i32.atomic.store offset=8
              local.get 7
              i32.const -2147483648
              i32.atomic.store offset=12
              local.get 7
              i32.const -2147483648
              i32.atomic.store offset=16
              local.get 7
              i32.const -2147483648
              i32.atomic.store offset=20
              local.get 7
              i32.const -2147483648
              i32.atomic.store offset=24
              local.get 7
              i32.const -2147483648
              i32.atomic.store offset=28
              local.get 7
              i32.const -2147483648
              i32.atomic.store offset=32
              local.get 7
              i32.const -2147483648
              i32.atomic.store offset=36
              local.get 7
              i32.const -2147483648
              i32.atomic.store offset=40
              local.get 7
              i32.const -2147483648
              i32.atomic.store offset=44
              local.get 7
              i32.const -2147483648
              i32.atomic.store offset=48
              local.get 7
              i32.const -2147483648
              i32.atomic.store offset=52
              local.get 7
              i32.const -2147483648
              i32.atomic.store offset=56
              local.get 7
              i32.const -2147483648
              i32.atomic.store offset=60
              local.get 9
              i32.const 16
              i32.add
              local.set 9
              local.get 13
              i32.const 4
              i32.add
              local.tee 13
              local.get 16
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 11
          i32.eqz
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 10
            local.get 9
            i32.const 2
            i32.shl
            i32.add
            local.tee 7
            i32.const -2147483648
            i32.atomic.store
            local.get 7
            i32.const -2147483648
            i32.atomic.store offset=4
            local.get 7
            i32.const -2147483648
            i32.atomic.store offset=8
            local.get 7
            i32.const -2147483648
            i32.atomic.store offset=12
            local.get 9
            i32.const 4
            i32.add
            local.set 9
            local.get 6
            i32.const 1
            i32.add
            local.tee 6
            local.get 11
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 9
        local.get 12
        i32.ge_u
        br_if 0 (;@2;)
        local.get 12
        local.get 9
        local.tee 6
        i32.sub
        i32.const 7
        i32.and
        local.tee 11
        if  ;; label = @3
          i32.const 0
          local.set 7
          loop  ;; label = @4
            local.get 10
            local.get 6
            i32.const 2
            i32.shl
            i32.add
            i32.const -2147483648
            i32.atomic.store
            local.get 6
            i32.const 1
            i32.add
            local.set 6
            local.get 7
            i32.const 1
            i32.add
            local.tee 7
            local.get 11
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 9
        local.get 12
        i32.sub
        i32.const -8
        i32.gt_u
        br_if 0 (;@2;)
        local.get 10
        i32.const 28
        i32.add
        local.set 7
        local.get 10
        i32.const 24
        i32.add
        local.set 11
        local.get 10
        i32.const 20
        i32.add
        local.set 13
        local.get 10
        i32.const 16
        i32.add
        local.set 16
        local.get 10
        i32.const 12
        i32.add
        local.set 17
        local.get 10
        i32.const 8
        i32.add
        local.set 18
        local.get 10
        i32.const 4
        i32.add
        local.set 19
        loop  ;; label = @3
          local.get 10
          local.get 6
          i32.const 2
          i32.shl
          local.tee 9
          i32.add
          i32.const -2147483648
          i32.atomic.store
          local.get 9
          local.get 19
          i32.add
          i32.const -2147483648
          i32.atomic.store
          local.get 9
          local.get 18
          i32.add
          i32.const -2147483648
          i32.atomic.store
          local.get 9
          local.get 17
          i32.add
          i32.const -2147483648
          i32.atomic.store
          local.get 9
          local.get 16
          i32.add
          i32.const -2147483648
          i32.atomic.store
          local.get 9
          local.get 13
          i32.add
          i32.const -2147483648
          i32.atomic.store
          local.get 9
          local.get 11
          i32.add
          i32.const -2147483648
          i32.atomic.store
          local.get 7
          local.get 9
          i32.add
          i32.const -2147483648
          i32.atomic.store
          local.get 6
          i32.const 8
          i32.add
          local.tee 6
          local.get 12
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 8
      i32.const -1
      i32.store offset=28
      local.get 1
      i32.const 12
      i32.add
      local.set 6
      block (result i32)  ;; label = @2
        local.get 1
        i32.load8_u offset=48
        i32.eqz
        if  ;; label = @3
          local.get 6
          local.get 8
          i32.const 28
          i32.add
          call $fn_221
          drop
          local.get 8
          i32.load offset=28
          br 1 (;@2;)
        end
        local.get 8
        i32.const -1
        i32.store offset=16
        local.get 8
        i32.const -1
        i32.store offset=4
        local.get 6
        local.get 8
        i32.const 4
        i32.add
        local.tee 1
        call $fn_221
        drop
        i32.const 0
        local.get 8
        i32.load offset=4
        br_if 0 (;@2;)
        drop
        local.get 8
        i32.const -1
        i32.store offset=4
        local.get 6
        local.get 8
        i32.const 16
        i32.add
        local.get 1
        call $fn_256
        local.get 8
        i32.load offset=4
        i32.const 1
        i32.add
      end
      local.set 1
      local.get 8
      i32.const 4
      i32.add
      local.get 6
      call $fn_271
      local.set 7
      local.get 8
      i32.const 16
      i32.add
      local.get 6
      call $fn_271
      drop
      block  ;; label = @2
        local.get 7
        i32.load offset=4
        local.tee 9
        i32.const -1
        i32.eq
        br_if 0 (;@2;)
        local.get 15
        i32.const 8
        i32.shl
        local.get 15
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        local.set 13
        local.get 7
        i32.const 4
        i32.add
        local.set 10
        local.get 0
        i32.const 8
        i32.add
        local.set 16
        local.get 1
        i32.const 16
        i32.shr_u
        local.set 1
        i32.const 0
        local.set 12
        i32.const 0
        local.set 15
        loop  ;; label = @3
          local.get 8
          local.get 9
          i32.store offset=28
          i32.const 0
          local.set 6
          local.get 3
          if  ;; label = @4
            f32.const 0x1p-1 (;=0.5;)
            local.set 20
            block  ;; label = @5
              local.get 9
              i32.const 16
              i32.shr_u
              local.tee 6
              local.get 0
              i32.load16_u offset=6 align=1
              local.tee 11
              i32.const 8
              i32.shl
              local.get 11
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              i32.ge_u
              br_if 0 (;@5;)
              local.get 2
              i32.load offset=4
              local.set 17
              local.get 2
              i32.load offset=8
              local.set 18
              local.get 16
              local.get 6
              i32.const 2
              i32.shl
              i32.add
              i32.load align=1
              local.tee 6
              if (result i32)  ;; label = @6
                local.get 0
                local.get 6
                i32.const 24
                i32.shl
                local.get 6
                i32.const 65280
                i32.and
                i32.const 8
                i32.shl
                i32.or
                local.get 6
                i32.const 8
                i32.shr_u
                i32.const 65280
                i32.and
                local.get 6
                i32.const 24
                i32.shr_u
                i32.or
                i32.or
                i32.add
              else
                i32.const 810032
              end
              local.set 11
              local.get 0
              i32.load offset=2 align=1
              local.tee 6
              if (result i32)  ;; label = @6
                local.get 0
                local.get 6
                i32.const 24
                i32.shl
                local.get 6
                i32.const 65280
                i32.and
                i32.const 8
                i32.shl
                i32.or
                local.get 6
                i32.const 8
                i32.shr_u
                i32.const 65280
                i32.and
                local.get 6
                i32.const 24
                i32.shr_u
                i32.or
                i32.or
                i32.add
              else
                i32.const 810032
              end
              local.set 6
              local.get 11
              i32.load16_u offset=4 align=1
              i32.eqz
              br_if 0 (;@5;)
              local.get 11
              local.get 9
              i32.const 65535
              i32.and
              local.get 18
              local.get 17
              local.get 6
              local.get 14
              call $fn_274
              f32.const 0x1p-1 (;=0.5;)
              f32.add
              local.set 20
            end
            local.get 20
            f32.floor
            i32.trunc_sat_f32_s
            local.set 6
          end
          block  ;; label = @4
            local.get 4
            if  ;; label = @5
              local.get 8
              local.get 6
              i32.store offset=20
              local.get 8
              i32.const -1
              i32.store offset=16
              local.get 5
              local.get 8
              i32.const 28
              i32.add
              local.get 8
              i32.load offset=28
              i32.const -1640531535
              i32.mul
              local.get 8
              i32.const 16
              i32.add
              call $fn_2282
              br 1 (;@4;)
            end
            local.get 8
            i32.load offset=28
            local.tee 11
            i32.const 16
            i32.shr_u
            local.tee 9
            local.get 13
            i32.ge_u
            br_if 2 (;@2;)
            local.get 8
            local.get 6
            i32.store offset=20
            local.get 8
            local.get 12
            local.get 1
            local.get 9
            i32.ne
            local.tee 1
            i32.add
            local.tee 12
            i32.const 16
            i32.shl
            i32.const 0
            local.get 15
            local.get 1
            select
            local.tee 1
            i32.add
            i32.store offset=16
            local.get 5
            local.get 8
            i32.const 28
            i32.add
            local.get 11
            i32.const -1640531535
            i32.mul
            local.get 8
            i32.const 16
            i32.add
            call $fn_2282
            local.get 1
            i32.const 1
            i32.add
            local.set 15
            local.get 9
            local.set 1
          end
          block  ;; label = @4
            local.get 7
            i32.load
            local.tee 9
            i32.load8_u offset=36
            i32.eqz
            if  ;; label = @5
              local.get 9
              local.get 10
              call $fn_221
              drop
              br 1 (;@4;)
            end
            local.get 8
            local.get 10
            i32.load
            local.tee 6
            i32.store offset=16
            local.get 6
            i32.const -2
            i32.eq
            if  ;; label = @5
              local.get 10
              i32.const -1
              i32.store
              br 1 (;@4;)
            end
            local.get 8
            local.get 6
            i32.store offset=28
            local.get 9
            local.get 8
            i32.const 28
            i32.add
            local.tee 11
            call $fn_221
            drop
            local.get 10
            local.get 6
            i32.const 1
            i32.add
            local.tee 17
            local.get 8
            i32.load offset=28
            i32.ge_u
            if (result i32)  ;; label = @5
              local.get 8
              local.get 6
              i32.store offset=28
              local.get 9
              local.get 8
              i32.const 16
              i32.add
              local.get 11
              call $fn_256
              local.get 8
              i32.load offset=28
              i32.const 1
              i32.add
            else
              local.get 17
            end
            i32.store
          end
          local.get 7
          i32.load offset=8
          local.tee 6
          if  ;; label = @4
            local.get 7
            local.get 6
            i32.const 1
            i32.sub
            i32.store offset=8
          end
          local.get 10
          i32.load
          local.tee 9
          i32.const -1
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 14
      i32.const 810032
      i32.eq
      br_if 0 (;@1;)
      local.get 14
      call $free
    end
    local.get 8
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 2916
  (func $fn_2916 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const -1
    i32.store offset=28
    local.get 0
    i32.const 12
    i32.add
    local.set 5
    block (result i32)  ;; label = @1
      local.get 0
      i32.load8_u offset=48
      i32.eqz
      if  ;; label = @2
        local.get 5
        local.get 3
        i32.const 28
        i32.add
        call $fn_221
        drop
        local.get 3
        i32.load offset=28
        br 1 (;@1;)
      end
      local.get 3
      i32.const -1
      i32.store offset=16
      local.get 3
      i32.const -1
      i32.store offset=4
      local.get 5
      local.get 3
      i32.const 4
      i32.add
      local.tee 0
      call $fn_221
      drop
      i32.const 0
      local.get 3
      i32.load offset=4
      br_if 0 (;@1;)
      drop
      local.get 3
      i32.const -1
      i32.store offset=4
      local.get 5
      local.get 3
      i32.const 16
      i32.add
      local.get 0
      call $fn_256
      local.get 3
      i32.load offset=4
      i32.const 1
      i32.add
    end
    local.set 0
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const -1
      i32.eq
      br_if 0 (;@1;)
      local.get 2
      i32.load
      local.tee 0
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      i32.const 0
      local.get 1
      i32.const 0
      i32.gt_s
      select
      local.set 6
      block  ;; label = @2
        local.get 0
        local.get 1
        i32.ge_s
        br_if 0 (;@2;)
        local.get 0
        local.set 4
        loop  ;; label = @3
          local.get 6
          local.get 4
          local.get 4
          i32.const 1
          i32.shr_u
          i32.add
          i32.const 8
          i32.add
          local.tee 4
          i32.gt_u
          br_if 0 (;@3;)
        end
        block  ;; label = @3
          local.get 4
          i32.const 89478485
          i32.le_u
          if  ;; label = @4
            local.get 2
            local.get 4
            call $fn_4176
            local.tee 0
            br_if 1 (;@3;)
            local.get 4
            local.get 2
            i32.load
            local.tee 0
            i32.le_u
            br_if 2 (;@2;)
          end
          local.get 2
          local.get 0
          i32.const -1
          i32.xor
          i32.store
          br 2 (;@1;)
        end
        local.get 2
        local.get 4
        i32.store
        local.get 2
        local.get 0
        i32.store offset=8
      end
      block  ;; label = @2
        local.get 2
        i32.load offset=4
        local.tee 0
        local.get 6
        i32.lt_u
        if  ;; label = @3
          loop  ;; label = @4
            local.get 2
            i32.load offset=8
            local.get 0
            i32.const 48
            i32.mul
            i32.add
            local.tee 0
            i64.const 0
            i64.store offset=4 align=4
            local.get 0
            i32.const 0
            i32.store offset=12
            local.get 0
            i32.const 1
            i32.atomic.store
            local.get 0
            i32.const 1
            i32.atomic.store8 offset=4
            local.get 0
            i32.const 0
            i32.atomic.store offset=8
            local.get 0
            i32.const 1
            i32.store8 offset=12
            local.get 0
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=14 align=2
            local.get 0
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=30 align=2
            local.get 0
            i32.const 0
            i32.store16 offset=46
            local.get 2
            local.get 2
            i32.load offset=4
            i32.const 1
            i32.add
            local.tee 0
            i32.store offset=4
            local.get 0
            local.get 6
            i32.lt_u
            br_if 0 (;@4;)
            br 2 (;@2;)
          end
          unreachable
        end
        local.get 0
        local.get 6
        i32.le_u
        br_if 0 (;@2;)
        local.get 2
        local.get 6
        call $fn_1437
      end
      local.get 2
      local.get 6
      i32.store offset=4
      local.get 3
      i32.const 4
      i32.add
      local.get 5
      call $fn_271
      local.set 0
      local.get 3
      i32.const 16
      i32.add
      local.get 5
      call $fn_271
      drop
      local.get 0
      i32.load offset=4
      local.tee 4
      i32.const -1
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.const 4
      i32.add
      local.set 6
      loop  ;; label = @2
        local.get 1
        local.get 4
        i32.const 16
        i32.shr_u
        local.tee 5
        i32.gt_u
        if  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.load offset=4
            local.get 5
            i32.le_u
            if  ;; label = @5
              i32.const 1858944
              local.tee 5
              i32.const 810032
              v128.load
              v128.store
              i32.const 1858976
              i32.const 810064
              v128.load
              v128.store
              i32.const 1858960
              i32.const 810048
              v128.load
              v128.store
              br 1 (;@4;)
            end
            local.get 2
            i32.load offset=8
            local.get 5
            i32.const 48
            i32.mul
            i32.add
            local.set 5
          end
          local.get 5
          local.get 4
          i32.const 65535
          i32.and
          call $fn_842
        end
        block  ;; label = @3
          local.get 0
          i32.load
          local.tee 5
          i32.load8_u offset=36
          i32.eqz
          if  ;; label = @4
            local.get 5
            local.get 6
            call $fn_221
            drop
            br 1 (;@3;)
          end
          local.get 3
          local.get 6
          i32.load
          local.tee 4
          i32.store offset=16
          local.get 4
          i32.const -2
          i32.eq
          if  ;; label = @4
            local.get 6
            i32.const -1
            i32.store
            br 1 (;@3;)
          end
          local.get 3
          local.get 4
          i32.store offset=28
          local.get 5
          local.get 3
          i32.const 28
          i32.add
          local.tee 7
          call $fn_221
          drop
          local.get 6
          local.get 4
          i32.const 1
          i32.add
          local.tee 8
          local.get 3
          i32.load offset=28
          i32.ge_u
          if (result i32)  ;; label = @4
            local.get 3
            local.get 4
            i32.store offset=28
            local.get 5
            local.get 3
            i32.const 16
            i32.add
            local.get 7
            call $fn_256
            local.get 3
            i32.load offset=28
            i32.const 1
            i32.add
          else
            local.get 8
          end
          i32.store
        end
        local.get 0
        i32.load offset=8
        local.tee 4
        if  ;; label = @3
          local.get 0
          local.get 4
          i32.const 1
          i32.sub
          i32.store offset=8
        end
        local.get 6
        i32.load
        local.tee 4
        i32.const -1
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 2917
  ;; Public source: hb_hashmap_t<unsigned int, unsigned int, true>::is_equal(hb_hashmap_t<unsigned int, unsigned int, true> const&) const | third_party/externals/harfbuzz/src/hb-map.cc (shared by several files) | match: exact
  (func $fn_2917 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=16
    local.get 1
    i32.load offset=16
    i32.ne
    if  ;; label = @1
      i32.const 0
      return
    end
    i32.const 1
    local.set 4
    block  ;; label = @1
      local.get 0
      i32.load offset=24
      i32.const 1
      i32.add
      local.tee 2
      i32.const 2
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=32
      local.set 3
      block  ;; label = @2
        loop  ;; label = @3
          local.get 3
          i32.load8_u offset=4
          i32.const 1
          i32.and
          br_if 1 (;@2;)
          local.get 3
          i32.const 12
          i32.add
          local.set 3
          local.get 2
          i32.const 1
          i32.sub
          local.tee 2
          br_if 0 (;@3;)
        end
        i32.const 1
        return
      end
      local.get 3
      local.get 2
      i32.const 12
      i32.mul
      i32.add
      local.set 8
      local.get 1
      i32.load offset=32
      local.tee 5
      if  ;; label = @2
        local.get 1
        i32.load offset=24
        local.set 10
        local.get 1
        i32.load offset=28
        local.set 11
        loop  ;; label = @3
          local.get 3
          local.set 0
          local.get 2
          i32.eqz
          if  ;; label = @4
            i32.const 1858944
            local.tee 0
            i32.const 810032
            i64.load
            i64.store
            i32.const 1858952
            i32.const 810040
            i32.load
            i32.store
          end
          local.get 0
          i32.load offset=8
          local.tee 6
          block (result i32)  ;; label = @4
            i32.const 810708
            local.get 5
            local.get 0
            i32.load
            local.tee 4
            i32.const 506952113
            i32.mul
            i32.const 1073741823
            i32.and
            local.get 11
            i32.rem_u
            local.tee 0
            i32.const 12
            i32.mul
            i32.add
            local.tee 7
            i32.load offset=4
            local.tee 9
            i32.const 2
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            drop
            i32.const 0
            local.set 1
            block  ;; label = @5
              local.get 4
              local.get 7
              i32.load
              i32.ne
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 5
                  local.get 1
                  i32.const 1
                  i32.add
                  local.tee 1
                  local.get 0
                  i32.add
                  local.get 10
                  i32.and
                  local.tee 0
                  i32.const 12
                  i32.mul
                  i32.add
                  local.tee 7
                  i32.load offset=4
                  local.tee 9
                  i32.const 2
                  i32.and
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 7
                  i32.load
                  local.get 4
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 5
              local.get 0
              i32.const 12
              i32.mul
              i32.add
              i32.const 8
              i32.add
              i32.const 810708
              local.get 9
              i32.const 1
              i32.and
              select
              br 1 (;@4;)
            end
            i32.const 810708
          end
          i32.load
          local.tee 0
          i32.eq
          local.set 4
          local.get 0
          local.get 6
          i32.ne
          br_if 2 (;@1;)
          local.get 3
          local.get 2
          i32.const 12
          i32.mul
          i32.add
          local.set 1
          local.get 3
          local.set 0
          block  ;; label = @4
            loop  ;; label = @5
              block  ;; label = @6
                local.get 2
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                i32.const 1
                i32.sub
                local.tee 2
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                i32.load8_u offset=16
                local.get 0
                i32.const 12
                i32.add
                local.tee 3
                local.set 0
                i32.const 1
                i32.and
                i32.eqz
                br_if 1 (;@5;)
                br 2 (;@4;)
              end
            end
            local.get 1
            local.set 3
            i32.const 0
            local.set 2
          end
          local.get 3
          local.get 8
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      i32.const 810708
      i32.load
      local.set 5
      loop  ;; label = @2
        local.get 3
        local.set 0
        local.get 2
        i32.eqz
        if  ;; label = @3
          i32.const 1858944
          local.tee 0
          i32.const 810032
          i64.load
          i64.store
          i32.const 1858952
          i32.const 810040
          i32.load
          i32.store
        end
        local.get 5
        local.get 0
        i32.load offset=8
        local.tee 0
        i32.eq
        local.set 4
        local.get 0
        local.get 5
        i32.ne
        br_if 1 (;@1;)
        local.get 3
        local.get 2
        i32.const 12
        i32.mul
        i32.add
        local.set 1
        local.get 3
        local.set 0
        block  ;; label = @3
          loop  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.const 1
              i32.sub
              local.tee 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.load8_u offset=16
              local.get 0
              i32.const 12
              i32.add
              local.tee 3
              local.set 0
              i32.const 1
              i32.and
              i32.eqz
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
          end
          local.get 1
          local.set 3
          i32.const 0
          local.set 2
        end
        local.get 3
        local.get 8
        i32.ne
        br_if 0 (;@2;)
        local.get 2
        br_if 0 (;@2;)
      end
    end
    local.get 4)
  ;; Function 2918
  ;; Public source: SkClipStackDevice::devClipBounds() const | src/core/SkClipStackDevice.cpp | match: exact
  ;; Initial table slot: 6477
  (func $fn_2918 (type 2) (param i32 i32)
    (local i32 f32 f32 f32 f32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i64.const 0
    i64.store align=4
    local.get 2
    local.get 1
    i32.load offset=20
    i32.store offset=8
    local.get 2
    local.get 1
    i32.load offset=24
    i32.store offset=12
    local.get 2
    i32.const 16
    i32.add
    local.get 1
    i32.const 2072
    i32.add
    local.get 2
    call $fn_1291
    local.get 2
    f32.load offset=16
    local.set 3
    local.get 2
    f32.load offset=20
    local.set 4
    local.get 2
    f32.load offset=24
    local.set 5
    local.get 0
    local.get 2
    f32.load offset=28
    f32.ceil
    local.tee 6
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    local.get 6
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    f32.lt
    select
    local.tee 6
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    local.get 6
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    f32.gt
    select
    i32.trunc_sat_f32_s
    i32.store offset=12
    local.get 0
    local.get 5
    f32.ceil
    local.tee 5
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    local.get 5
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    f32.lt
    select
    local.tee 5
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    local.get 5
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    f32.gt
    select
    i32.trunc_sat_f32_s
    i32.store offset=8
    local.get 0
    local.get 4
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
    i32.store offset=4
    local.get 0
    local.get 3
    f32.floor
    local.tee 3
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    local.get 3
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    f32.lt
    select
    local.tee 3
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    local.get 3
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    f32.gt
    select
    i32.trunc_sat_f32_s
    i32.store
    local.get 2
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 2919
  ;; Public source: SkClipStack::getTopmostGenID() const | src/core/SkClipStack.cpp | match: exact
  (func $fn_2919 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 2
    local.set 1
    block  ;; label = @1
      local.get 0
      i32.load offset=24
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        local.tee 0
        i32.load offset=84
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        f32.load offset=88
        local.get 0
        f32.load offset=96
        f32.lt
        if  ;; label = @3
          local.get 0
          f32.load offset=92
          local.get 0
          f32.load offset=100
          f32.lt
          br_if 1 (;@2;)
        end
        local.get 0
        i32.load offset=76
        i32.const 4
        i32.ne
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=108
      local.set 1
    end
    local.get 1)
  ;; Function 2920
  ;; Public source: SkClipStack::~SkClipStack() | src/core/SkClipStack.cpp | match: likely
  (func $fn_2920 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.load offset=24
    if  ;; label = @1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=4
          local.tee 2
          i32.load offset=64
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
        local.get 2
        i32.load8_u offset=8
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 2
          call $fn_217
          drop
        end
        local.get 0
        call $fn_2639
        local.get 0
        i32.load offset=24
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.const 0
    i32.store offset=32
    local.get 0
    call $fn_5761)
  ;; Function 2921
  ;; Public source: SkClipStack::Element::updateBoundAndGenID(SkClipStack::Element const*) | src/core/SkClipStack.cpp | match: close
  (func $fn_2921 (type 2) (param i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    loop  ;; label = @1
      i32.const 1833640
      i32.const 1
      i32.atomic.rmw.add
      local.tee 2
      i32.const 3
      i32.lt_u
      br_if 0 (;@1;)
    end
    local.get 0
    i32.const 0
    i32.store8 offset=104
    local.get 0
    local.get 2
    i32.store offset=108
    block (result i32)  ;; label = @1
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 0
                    i32.load offset=76
                    i32.const 1
                    i32.sub
                    br_table 0 (;@8;) 3 (;@5;) 1 (;@7;) 2 (;@6;) 4 (;@4;)
                  end
                  local.get 0
                  i32.const 0
                  i32.store offset=84
                  local.get 0
                  local.get 0
                  v128.load offset=12 align=4
                  v128.store offset=88 align=4
                  block  ;; label = @8
                    local.get 0
                    i32.load8_u offset=81
                    br_if 0 (;@8;)
                    local.get 1
                    i32.eqz
                    local.get 0
                    i32.load offset=72
                    local.tee 2
                    i32.const 1
                    i32.eq
                    i32.and
                    br_if 0 (;@8;)
                    local.get 2
                    i32.const 1
                    i32.ne
                    br_if 4 (;@4;)
                    local.get 1
                    i32.load8_u offset=104
                    i32.const 1
                    i32.ne
                    br_if 5 (;@3;)
                    local.get 1
                    local.get 0
                    i32.const 12
                    i32.add
                    local.get 0
                    i32.load8_u offset=80
                    call $fn_4187
                    i32.eqz
                    br_if 5 (;@3;)
                  end
                  local.get 0
                  i32.const 1
                  i32.store8 offset=104
                  br 3 (;@4;)
                end
                local.get 0
                local.get 0
                i32.load
                i32.const 60
                i32.add
                v128.load align=4
                v128.store offset=88 align=4
                local.get 0
                i32.load8_u offset=4
                i32.const 2
                i32.and
                if  ;; label = @7
                  local.get 0
                  i32.const 1
                  i32.store offset=84
                  br 3 (;@4;)
                end
                local.get 0
                i32.const 0
                i32.store offset=84
                br 2 (;@4;)
              end
              local.get 0
              i32.const 0
              i32.store offset=84
              local.get 0
              v128.const i32x4 0xce000000 0xce000000 0x4e000000 0x4e000000
              v128.store offset=88 align=4
              br 1 (;@4;)
            end
            local.get 0
            i32.const 0
            i32.store offset=84
            local.get 0
            local.get 0
            v128.load offset=12 align=4
            v128.store offset=88 align=4
          end
          local.get 1
          if  ;; label = @4
            local.get 0
            i32.load offset=84
            i32.const 1
            i32.eq
            br 2 (;@2;)
          end
          local.get 3
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=8
          local.get 0
          i32.load offset=84
          i32.const 1
          i32.eq
          i32.const 2
          i32.or
          br 2 (;@1;)
        end
        i32.const 0
      end
      local.set 2
      local.get 3
      local.get 1
      v128.load offset=88 align=4
      v128.store align=8
      local.get 2
      i32.const 2
      i32.or
      local.get 2
      local.get 1
      i32.load offset=84
      i32.const 1
      i32.eq
      select
    end
    local.set 2
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=81
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=72
            br_table 0 (;@4;) 1 (;@3;) 2 (;@2;)
          end
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  i32.const 1
                  i32.sub
                  br_table 2 (;@5;) 1 (;@6;) 0 (;@7;) 3 (;@4;)
                end
                local.get 0
                i32.const 0
                i32.store offset=84
                br 5 (;@1;)
              end
              local.get 0
              i32.const 88
              i32.add
              local.get 3
              call $fn_338
              local.get 0
              i32.const 1
              i32.store offset=84
              br 4 (;@1;)
            end
            local.get 0
            i32.const 88
            i32.add
            local.get 3
            call $fn_329
            i32.eqz
            if  ;; label = @5
              local.get 0
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=88 align=4
              local.get 0
              i32.const 1
              i32.store offset=108
            end
            local.get 0
            i32.const 0
            i32.store offset=84
            br 3 (;@1;)
          end
          local.get 0
          local.get 3
          v128.load align=8
          v128.store offset=88 align=4
          br 2 (;@1;)
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 2
                br_table 2 (;@4;) 1 (;@5;) 5 (;@1;) 0 (;@6;) 5 (;@1;)
              end
              local.get 0
              i32.const 88
              i32.add
              local.get 3
              call $fn_338
              i32.const 1
              local.set 2
              i32.const 84
              local.set 1
              br 2 (;@3;)
            end
            local.get 0
            local.get 3
            v128.load align=8
            v128.store offset=88 align=4
            i32.const 0
            local.set 2
            i32.const 84
            local.set 1
            br 1 (;@3;)
          end
          local.get 0
          i32.const 88
          i32.add
          local.get 3
          call $fn_329
          br_if 2 (;@1;)
          local.get 0
          i32.const 0
          i32.store offset=76
          local.get 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=12 align=4
          local.get 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=28 align=4
          local.get 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=44 align=4
          local.get 0
          i32.const 0
          i32.store offset=60
          local.get 0
          i64.const 0
          i64.store offset=97 align=1
          local.get 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=84 align=4
          i32.const 1
          local.set 2
          local.get 0
          i32.load8_u offset=8
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 0
            call $fn_217
            drop
            local.get 0
            i32.const 0
            i32.store8 offset=8
          end
          local.get 0
          i32.load offset=64
          local.set 4
          local.get 0
          i32.const 0
          i32.store offset=64
          i32.const 108
          local.set 1
          local.get 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          local.get 4
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 0
        local.get 1
        i32.add
        local.get 2
        i32.store
        br 1 (;@1;)
      end
      i32.const 116988
      i32.const 0
      call $fn_423
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2922
  ;; Public source: SkClipStack::Element::asDeviceSpacePath() const | src/core/SkClipStack.cpp | match: close
  (func $fn_2922 (type 2) (param i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 432
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 24
    i32.add
    call $fn_399
    local.set 2
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.load offset=76
                i32.const 1
                i32.sub
                br_table 0 (;@6;) 1 (;@5;) 2 (;@4;) 3 (;@3;) 4 (;@2;)
              end
              local.get 2
              local.get 1
              i32.const 12
              i32.add
              i32.const 0
              i32.const 0
              call $fn_1045
              drop
              br 3 (;@2;)
            end
            local.get 2
            local.get 1
            i32.const 12
            i32.add
            i32.const 0
            i32.const 6
            call $fn_1376
            drop
            br 2 (;@2;)
          end
          local.get 1
          i32.load
          local.tee 4
          if  ;; label = @4
            local.get 4
            i32.const 1
            i32.atomic.rmw.add
            drop
          end
          local.get 0
          local.get 4
          i32.store
          local.get 0
          local.get 1
          i32.load16_u offset=4
          i32.store16 offset=4
          br 2 (;@1;)
        end
        local.get 3
        v128.const i32x4 0xce000000 0xce000000 0x4e000000 0x4e000000
        v128.store
        local.get 2
        local.get 3
        i32.const 0
        i32.const 0
        call $fn_1045
        drop
      end
      local.get 0
      local.get 2
      i32.const 0
      call $fn_391
    end
    local.get 2
    call $fn_345
    drop
    local.get 3
    i32.const 432
    i32.add
    global.set 0)
  ;; Function 2923
  (func $fn_2923 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    local.get 0
    i32.load offset=32
    local.tee 8
    local.get 0
    i32.load offset=28
    local.tee 3
    i32.sub
    i32.const 44
    i32.div_s
    i32.store offset=40
    block  ;; label = @1
      local.get 3
      local.get 8
      i32.eq
      br_if 0 (;@1;)
      local.get 3
      local.get 1
      call $fn_2923
      local.get 0
      local.get 0
      i32.load offset=40
      local.get 3
      i32.load offset=40
      i32.add
      i32.store offset=40
      local.get 4
      i32.const 16
      i32.add
      i32.const 0
      call $fn_327
      local.tee 5
      i32.const 60724
      local.get 4
      i32.const 12
      i32.add
      local.set 2
      block  ;; label = @2
        local.get 3
        i32.load
        local.tee 8
        i32.eqz
        br_if 0 (;@2;)
        local.get 8
        i32.const 1853300
        i32.eq
        br_if 0 (;@2;)
        local.get 8
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 2
      local.get 8
      i32.store
      local.get 2
      call $fn_843
      local.get 2
      call $fn_209
      local.set 8
      i32.const 16
      call $allocate_or_abort_207
      local.tee 2
      v128.const i32x4 0x001bfa3c 0x00000000 0x00000000 0x00000000
      v128.store align=4
      local.get 2
      i32.const 0
      call $fn_348
      local.get 2
      local.get 1
      i32.load offset=2924
      local.get 3
      i32.load offset=12
      i32.const 2
      i32.shl
      i32.add
      i32.load
      call $fn_808
      local.get 2
      i32.const 70315
      call $fn_1004
      local.get 2
      local.get 3
      f32.load offset=4
      call $fn_319
      local.get 2
      local.get 3
      f32.load offset=8
      call $fn_319
      local.get 2
      i32.const 0
      call $fn_354
      local.get 4
      local.get 2
      i32.store offset=8
      local.get 5
      i32.const 29082
      local.get 4
      i32.const 8
      i32.add
      call $fn_326
      local.get 4
      i32.load offset=8
      local.set 2
      local.get 4
      i32.const 0
      i32.store offset=8
      local.get 2
      if  ;; label = @2
        local.get 2
        local.get 2
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 5
      i32.const 29758
      local.get 0
      i32.load offset=24
      call $fn_358
      local.get 3
      i32.load offset=20
      local.tee 2
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 5
        i32.const 78309
        local.get 2
        call $fn_358
      end
      local.get 0
      i32.load offset=32
      local.get 0
      i32.load offset=28
      local.tee 2
      i32.sub
      i32.const 44
      i32.ne
      if  ;; label = @2
        local.get 5
        i32.const 28461
        local.get 2
        i32.load offset=68
        call $fn_358
      end
      local.get 3
      i32.load offset=28
      local.tee 2
      local.get 3
      i32.load offset=32
      i32.ne
      if  ;; label = @2
        local.get 5
        i32.const 28831
        local.get 2
        i32.load offset=24
        call $fn_358
        local.get 5
        i32.const 29115
        local.get 3
        i32.load offset=32
        i32.const 20
        i32.sub
        i32.load
        call $fn_358
        local.get 5
        i32.const 29577
        local.get 3
        i32.load offset=40
        call $fn_340
      end
      local.get 1
      local.get 5
      local.get 3
      i32.load offset=24
      call $fn_515
      drop
      local.get 5
      call $fn_418
      local.set 5
      i32.const 1
      local.set 9
      local.get 0
      i32.load offset=32
      local.get 0
      i32.load offset=28
      local.tee 2
      i32.sub
      i32.const 44
      i32.div_s
      i32.const 1
      i32.le_u
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 2
        local.get 9
        i32.const 44
        i32.mul
        local.tee 3
        i32.add
        local.tee 6
        local.get 1
        call $fn_2923
        local.get 0
        local.get 0
        i32.load offset=40
        local.get 6
        i32.load offset=40
        i32.add
        i32.store offset=40
        local.get 5
        i32.const 0
        call $fn_327
        local.tee 7
        i32.const 60724
        block  ;; label = @3
          local.get 6
          i32.load
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const 1853300
          i32.eq
          br_if 0 (;@3;)
          local.get 2
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 8
        local.get 2
        i32.store
        local.get 8
        call $fn_843
        local.get 8
        call $fn_209
        drop
        i32.const 16
        call $allocate_or_abort_207
        local.tee 2
        v128.const i32x4 0x001bfa3c 0x00000000 0x00000000 0x00000000
        v128.store align=4
        local.get 2
        i32.const 0
        call $fn_348
        local.get 2
        local.get 1
        i32.load offset=2924
        local.get 6
        i32.load offset=12
        i32.const 2
        i32.shl
        i32.add
        i32.load
        call $fn_808
        local.get 2
        i32.const 70315
        call $fn_1004
        local.get 2
        local.get 6
        f32.load offset=4
        call $fn_319
        local.get 2
        local.get 6
        f32.load offset=8
        call $fn_319
        local.get 2
        i32.const 0
        call $fn_354
        local.get 4
        local.get 2
        i32.store offset=8
        local.get 7
        i32.const 29082
        local.get 4
        i32.const 8
        i32.add
        call $fn_326
        local.get 4
        i32.load offset=8
        local.set 2
        local.get 4
        i32.const 0
        i32.store offset=8
        local.get 2
        if  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 7
        i32.const 29758
        local.get 0
        i32.load offset=24
        call $fn_358
        local.get 6
        i32.load offset=20
        local.tee 2
        i32.const 0
        i32.ge_s
        if  ;; label = @3
          local.get 7
          i32.const 78309
          local.get 2
          call $fn_358
        end
        local.get 7
        i32.const 27415
        local.get 0
        i32.load offset=28
        local.get 3
        i32.add
        i32.const 20
        i32.sub
        i32.load
        call $fn_358
        local.get 0
        i32.load offset=32
        local.get 0
        i32.load offset=28
        local.tee 2
        i32.sub
        i32.const 44
        i32.div_s
        i32.const 1
        i32.sub
        local.get 9
        i32.gt_u
        if  ;; label = @3
          local.get 7
          i32.const 28461
          local.get 2
          local.get 3
          i32.add
          i32.load offset=68
          call $fn_358
        end
        local.get 6
        i32.load offset=28
        local.tee 2
        local.get 6
        i32.load offset=32
        i32.ne
        if  ;; label = @3
          local.get 7
          i32.const 28831
          local.get 2
          i32.load offset=24
          call $fn_358
          local.get 7
          i32.const 29115
          local.get 6
          i32.load offset=32
          i32.const 20
          i32.sub
          i32.load
          call $fn_358
          local.get 7
          i32.const 29577
          local.get 6
          i32.load offset=40
          call $fn_340
        end
        local.get 1
        local.get 7
        local.get 6
        i32.load offset=24
        call $fn_515
        drop
        local.get 7
        call $fn_418
        drop
        local.get 9
        i32.const 1
        i32.add
        local.tee 9
        local.get 0
        i32.load offset=32
        local.get 0
        i32.load offset=28
        local.tee 2
        i32.sub
        i32.const 44
        i32.div_s
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 2924
  ;; Public source: SkPDFStructElem::setUsed(skia_private::THashMap<int, SkPDFStructElem*, SkGoodHash> const&) | src/pdf/SkPDFTag.cpp | match: exact
  (func $fn_2924 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    loop  ;; label = @1
      local.get 0
      i32.load8_u offset=29
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 1
        i32.store8 offset=29
        block  ;; label = @3
          local.get 0
          i32.load offset=56
          local.tee 3
          local.get 0
          i32.load offset=60
          local.tee 8
          i32.eq
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=4
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          loop  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.load offset=4
              local.tee 4
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              i32.const 1
              local.get 3
              i32.load
              local.tee 5
              i32.const 16
              i32.shr_u
              local.get 5
              i32.xor
              i32.const -2048144789
              i32.mul
              local.tee 2
              i32.const 13
              i32.shr_u
              local.get 2
              i32.xor
              i32.const -1028477387
              i32.mul
              local.tee 2
              i32.const 16
              i32.shr_u
              local.get 2
              i32.xor
              local.tee 2
              local.get 2
              i32.const 1
              i32.le_u
              select
              local.tee 9
              local.get 4
              i32.const 1
              i32.sub
              i32.and
              local.set 2
              local.get 1
              i32.load offset=8
              local.set 10
              i32.const 0
              local.set 6
              loop  ;; label = @6
                local.get 10
                local.get 2
                i32.const 12
                i32.mul
                i32.add
                local.tee 7
                i32.load
                local.tee 11
                i32.eqz
                br_if 1 (;@5;)
                block  ;; label = @7
                  local.get 9
                  local.get 11
                  i32.eq
                  if  ;; label = @8
                    local.get 5
                    local.get 7
                    i32.load offset=4
                    i32.eq
                    br_if 1 (;@7;)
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
                  local.get 6
                  i32.const 1
                  i32.add
                  local.tee 6
                  local.get 4
                  i32.ne
                  br_if 1 (;@6;)
                  br 2 (;@5;)
                end
              end
              local.get 7
              i32.load offset=8
              local.tee 2
              local.get 1
              call $fn_2924
              local.get 2
              i32.const 1
              i32.store8 offset=30
            end
            local.get 3
            i32.const 4
            i32.add
            local.tee 3
            local.get 8
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.load
        local.tee 0
        br_if 1 (;@1;)
      end
    end)
  ;; Function 2925
  ;; Public source: SkPDFDict::insertUnion(char const*, SkPDFUnion&&) | src/pdf/SkPDFTypes.cpp | match: exact
  (func $fn_2925 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 6
    i32.store8 offset=12
    local.get 2
    i32.const 63526
    i32.store offset=8
    local.get 0
    block (result i32)  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 3
      local.get 0
      i32.load offset=12
      i32.lt_u
      if  ;; label = @2
        local.get 3
        local.get 2
        i32.const 8
        i32.add
        local.get 1
        call $fn_773
        i32.const 16
        i32.add
        br 1 (;@1;)
      end
      local.get 0
      i32.const 4
      i32.add
      local.get 2
      i32.const 8
      i32.add
      local.get 1
      call $fn_807
    end
    i32.store offset=8
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load8_u offset=12
          i32.const 9
          i32.sub
          br_table 0 (;@3;) 0 (;@3;) 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        local.get 2
        i32.const 8
        i32.add
        call $fn_209
        drop
        br 1 (;@1;)
      end
      local.get 2
      i32.load offset=8
      local.set 0
      local.get 2
      i32.const 0
      i32.store offset=8
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2926
  ;; Public source: SkPDFDict::insertByteString(char const*, SkString) | src/pdf/SkPDFTypes.cpp | match: exact
  (func $fn_2926 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 6
    i32.store8 offset=24
    local.get 3
    local.get 1
    i32.store offset=20
    local.get 3
    i32.const 12
    i32.add
    local.get 3
    i32.const 28
    i32.add
    local.get 3
    i32.const 8
    i32.add
    local.get 2
    call $fn_234
    local.tee 4
    call $fn_234
    local.tee 2
    call $fn_234
    local.tee 1
    i32.const 10
    i32.store8 offset=4
    local.get 2
    call $fn_209
    drop
    local.get 0
    block (result i32)  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 2
      local.get 0
      i32.load offset=12
      i32.lt_u
      if  ;; label = @2
        local.get 2
        local.get 3
        i32.const 20
        i32.add
        local.get 1
        call $fn_773
        i32.const 16
        i32.add
        br 1 (;@1;)
      end
      local.get 0
      i32.const 4
      i32.add
      local.get 3
      i32.const 20
      i32.add
      local.get 1
      call $fn_807
    end
    i32.store offset=8
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load8_u offset=4
          i32.const 9
          i32.sub
          br_table 0 (;@3;) 0 (;@3;) 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        local.get 1
        call $fn_209
        drop
        br 1 (;@1;)
      end
      local.get 1
      i32.load
      local.set 0
      local.get 1
      i32.const 0
      i32.store
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 4
    call $fn_209
    drop
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.load8_u offset=24
          i32.const 9
          i32.sub
          br_table 0 (;@3;) 0 (;@3;) 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        local.get 3
        i32.const 20
        i32.add
        call $fn_209
        drop
        br 1 (;@1;)
      end
      local.get 3
      i32.load offset=20
      local.set 0
      local.get 3
      i32.const 0
      i32.store offset=20
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 2927
  ;; Public source: SkPDFDict::insertTextString(char const*, char const*) | src/pdf/SkPDFTypes.cpp | match: exact
  (func $fn_2927 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 6
    i32.store8 offset=12
    local.get 3
    local.get 1
    i32.store offset=8
    local.get 3
    i32.const 8
    i32.store8 offset=4
    local.get 3
    local.get 2
    i32.store
    local.get 0
    block (result i32)  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 1
      local.get 0
      i32.load offset=12
      i32.lt_u
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.const 8
        i32.add
        local.get 3
        call $fn_773
        i32.const 16
        i32.add
        br 1 (;@1;)
      end
      local.get 0
      i32.const 4
      i32.add
      local.get 3
      i32.const 8
      i32.add
      local.get 3
      call $fn_807
    end
    i32.store offset=8
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.load8_u offset=4
          i32.const 9
          i32.sub
          br_table 0 (;@3;) 0 (;@3;) 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        local.get 3
        call $fn_209
        drop
        br 1 (;@1;)
      end
      local.get 3
      i32.load
      local.set 0
      local.get 3
      i32.const 0
      i32.store
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.load8_u offset=12
          i32.const 9
          i32.sub
          br_table 0 (;@3;) 0 (;@3;) 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        local.get 3
        i32.const 8
        i32.add
        call $fn_209
        drop
        br 1 (;@1;)
      end
      local.get 3
      i32.load offset=8
      local.set 0
      local.get 3
      i32.const 0
      i32.store offset=8
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2928
  ;; Public source: SkPDFDict::insertColorComponentF(char const*, float) | src/pdf/SkPDFTypes.cpp | match: exact
  (func $fn_2928 (type 34) (param i32 i32 f32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 6
    i32.store8 offset=12
    local.get 3
    local.get 1
    i32.store offset=8
    local.get 3
    i32.const 3
    i32.store8 offset=4
    local.get 3
    local.get 2
    f32.store
    local.get 0
    block (result i32)  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 1
      local.get 0
      i32.load offset=12
      i32.lt_u
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.const 8
        i32.add
        local.get 3
        call $fn_773
        i32.const 16
        i32.add
        br 1 (;@1;)
      end
      local.get 0
      i32.const 4
      i32.add
      local.get 3
      i32.const 8
      i32.add
      local.get 3
      call $fn_807
    end
    i32.store offset=8
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.load8_u offset=4
          i32.const 9
          i32.sub
          br_table 0 (;@3;) 0 (;@3;) 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        local.get 3
        call $fn_209
        drop
        br 1 (;@1;)
      end
      local.get 3
      i32.load
      local.set 0
      local.get 3
      i32.const 0
      i32.store
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.load8_u offset=12
          i32.const 9
          i32.sub
          br_table 0 (;@3;) 0 (;@3;) 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        local.get 3
        i32.const 8
        i32.add
        call $fn_209
        drop
        br 1 (;@1;)
      end
      local.get 3
      i32.load offset=8
      local.set 0
      local.get 3
      i32.const 0
      i32.store offset=8
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2929
  ;; Public source: write_text_string(SkWStream*, char const*, unsigned long) | src/pdf/SkPDFTypes.cpp | match: close
  (func $fn_2929 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 1
    i32.store offset=28
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        if  ;; label = @3
          local.get 1
          local.get 2
          i32.add
          local.set 5
          loop  ;; label = @4
            local.get 3
            i32.const 28
            i32.add
            local.get 5
            call $fn_573
            local.tee 4
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 3
              local.get 2
              i32.store
              local.get 3
              local.get 1
              i32.store offset=4
              i32.const 116687
              local.get 3
              call $fn_423
              local.get 0
              i32.const 80286
              i32.const 2
              local.get 0
              i32.load
              i32.load offset=8
              call_indirect (type 5)
              drop
              br 4 (;@1;)
            end
            local.get 4
            i32.const 126
            i32.gt_u
            br_if 2 (;@2;)
            local.get 4
            i32.const 22
            i32.sub
            i32.const 10
            i32.lt_u
            br_if 2 (;@2;)
            i32.const 3
            local.set 7
            local.get 4
            i32.const 32
            i32.ge_u
            if (result i32)  ;; label = @5
              local.get 4
              i32.const 92
              i32.eq
              local.get 4
              i32.const 126
              i32.and
              i32.const 40
              i32.eq
              i32.or
            else
              i32.const 3
            end
            local.get 6
            i32.add
            local.set 6
            local.get 3
            i32.load offset=28
            local.get 5
            i32.lt_u
            br_if 0 (;@4;)
          end
        end
        local.get 0
        local.get 1
        local.get 2
        local.get 6
        call $fn_1894
        br 1 (;@1;)
      end
      local.get 0
      i32.const 78002
      i32.const 5
      local.get 0
      i32.load
      i32.load offset=8
      call_indirect (type 5)
      drop
      local.get 3
      local.get 1
      i32.store offset=20
      loop  ;; label = @2
        local.get 3
        i32.const 20
        i32.add
        local.get 5
        call $fn_573
        local.get 3
        i32.const 0
        i32.store offset=24
        local.get 3
        i32.const 24
        i32.add
        call $fn_1071
        local.get 3
        local.get 3
        i32.load16_u offset=24
        local.tee 1
        i32.const 15
        i32.and
        i32.const 1040
        i32.add
        i32.load8_u
        i32.store8 offset=31
        local.get 3
        local.get 1
        i32.const 12
        i32.shr_u
        i32.const 1040
        i32.add
        i32.load8_u
        i32.store8 offset=28
        local.get 3
        local.get 1
        i32.const 4
        i32.shr_u
        i32.const 15
        i32.and
        i32.const 1040
        i32.add
        i32.load8_u
        i32.store8 offset=30
        local.get 3
        local.get 1
        i32.const 8
        i32.shr_u
        i32.const 15
        i32.and
        i32.const 1040
        i32.add
        i32.load8_u
        i32.store8 offset=29
        local.get 0
        local.get 3
        i32.const 28
        i32.add
        local.tee 7
        i32.const 4
        local.get 0
        i32.load
        i32.load offset=8
        call_indirect (type 5)
        drop
        i32.const 2
        i32.eq
        if  ;; label = @3
          local.get 3
          local.get 3
          i32.load16_u offset=26
          local.tee 1
          i32.const 15
          i32.and
          i32.const 1040
          i32.add
          i32.load8_u
          i32.store8 offset=31
          local.get 3
          local.get 1
          i32.const 12
          i32.shr_u
          i32.const 1040
          i32.add
          i32.load8_u
          i32.store8 offset=28
          local.get 3
          local.get 1
          i32.const 4
          i32.shr_u
          i32.const 15
          i32.and
          i32.const 1040
          i32.add
          i32.load8_u
          i32.store8 offset=30
          local.get 3
          local.get 1
          i32.const 8
          i32.shr_u
          i32.const 15
          i32.and
          i32.const 1040
          i32.add
          i32.load8_u
          i32.store8 offset=29
          local.get 0
          local.get 7
          i32.const 4
          local.get 0
          i32.load
          i32.load offset=8
          call_indirect (type 5)
          drop
        end
        local.get 3
        i32.load offset=20
        local.get 5
        i32.lt_u
        br_if 0 (;@2;)
      end
      local.get 0
      i32.const 80391
      i32.const 1
      local.get 0
      i32.load
      i32.load offset=8
      call_indirect (type 5)
      drop
    end
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 2930
  ;; Public source: SkDeflateWStream::finalize() | src/pdf/SkDeflate.cpp | match: likely
  (func $fn_2930 (type 0) (param i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 4224
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.load offset=4
    local.tee 1
    i32.load
    local.tee 3
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load offset=4100
      i32.store offset=4108
      local.get 1
      local.get 1
      i32.const 4
      i32.add
      i32.store offset=4104
      local.get 1
      i32.const 4104
      i32.add
      local.set 4
      loop  ;; label = @2
        local.get 1
        i32.const 4224
        i32.store offset=4120
        local.get 1
        local.get 2
        i32.store offset=4116
        local.get 4
        i32.const 4
        call $fn_2072
        drop
        local.get 3
        local.get 2
        i32.const 4224
        local.get 1
        i32.load offset=4120
        i32.sub
        local.get 3
        i32.load
        i32.load offset=8
        call_indirect (type 5)
        drop
        local.get 1
        i32.load offset=4108
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=4120
        i32.eqz
        br_if 0 (;@2;)
      end
      local.get 0
      i32.load offset=4
      i32.const 4104
      i32.add
      call $via_image_encode_to_bytes_2073
      drop
      local.get 0
      i32.load offset=4
      i32.const 0
      i32.store
    end
    local.get 2
    i32.const 4224
    i32.add
    global.set 0)
  ;; Function 2931
  ;; Public source: SkDeflateWStream::SkDeflateWStream(SkWStream*, int, bool) | src/pdf/SkDeflate.cpp | match: likely
  (func $fn_2931 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1833504
    i32.store
    i32.const 4160
    call $allocate_or_abort_207
    local.tee 3
    i32.const 4
    i32.add
    i32.const 0
    i32.const 4156
    memory.fill
    local.get 0
    local.get 3
    i32.store offset=4
    local.get 3
    local.get 1
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 3
      i32.const 6448
      i32.store offset=4140
      local.get 3
      i32.const 6449
      i32.store offset=4136
      local.get 3
      i32.const 4104
      i32.add
      local.get 2
      i32.const 8
      i32.const 15
      i32.const 8
      i32.const 0
      call $fn_5604
      drop
    end
    local.get 0)
  ;; Function 2932
  ;; Public source: SkPDFUtils::InverseTransformBBox(SkMatrix const&, SkRect*) | src/pdf/SkPDFUtils.cpp | match: exact
  (func $fn_2932 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 4
    i32.add
    local.tee 3
    local.get 0
    call $fn_303
    local.get 2
    i32.load8_u offset=44
    local.tee 0
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 3
      local.get 1
      local.get 1
      call $fn_259
      drop
    end
    local.get 2
    i32.const 48
    i32.add
    global.set 0
    local.get 0)
  ;; Function 2933
  ;; Public source: SkPDFUtils::ApplyPattern(int, SkWStream*) | src/pdf/SkPDFUtils.cpp | match: exact
  (func $fn_2933 (type 2) (param i32 i32)
    local.get 1
    i32.const 37269
    i32.const 22
    local.get 1
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 1
    i32.const 1
    local.get 0
    call $fn_1897
    local.get 1
    i32.const 75860
    i32.const 4
    local.get 1
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 1
    i32.const 1
    local.get 0
    call $fn_1897
    local.get 1
    i32.const 117417
    i32.const 5
    local.get 1
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    drop)
  ;; Function 2934
  (func $fn_2934 (type 139) (param f32 f32 i32)
    (local i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 3
    global.set 0
    local.get 2
    local.get 3
    local.get 0
    local.get 3
    call $fn_323
    local.get 2
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 2
    i32.const 115968
    i32.const 1
    local.get 2
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 2
    local.get 3
    local.get 1
    local.get 3
    call $fn_323
    local.get 2
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 2
    i32.const 117453
    i32.const 3
    local.get 2
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 3
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 2935
  ;; Public source: OpAsWinding::nextEdge(Contour&, OpAsWinding::Edge) | src/pathops/SkPathOpsAsWinding.cpp | match: exact
  ;; Direct call path from pencil_path_make_as_winding
  ;; Direct callers in the API: pencil_path_make_as_winding
  (func $via_path_make_as_winding_2935 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 v128 v128 f64)
    global.get 0
    i32.const 208
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 8
    i32.add
    local.get 3
    i32.const 28
    i32.add
    local.get 0
    i32.load
    i32.const 1
    call $fn_651
    local.tee 11
    call $fn_392
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.load8_u offset=24
        i32.const 1
        i32.eq
        if  ;; label = @3
          i32.const -1
          local.set 8
          local.get 2
          i32.const 1
          i32.eq
          if  ;; label = @4
            loop  ;; label = @5
              block  ;; label = @6
                local.get 8
                i32.const 1
                i32.add
                local.tee 8
                local.get 1
                i32.load offset=36
                i32.lt_s
                br_if 0 (;@6;)
                local.get 8
                local.get 1
                i32.load offset=40
                i32.ge_s
                br_if 0 (;@6;)
                local.get 3
                i32.load8_u offset=8
                local.tee 4
                i32.const 5
                i32.sub
                i32.const 255
                i32.and
                i32.const 252
                i32.lt_u
                br_if 0 (;@6;)
                local.get 4
                i32.const 846972
                i32.add
                i32.load8_u
                local.tee 7
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                i32.load offset=16
                local.tee 5
                i32.eqz
                br_if 5 (;@1;)
                local.get 3
                i32.load offset=12
                local.set 2
                i32.const 1
                local.set 0
                local.get 7
                i32.const 1
                i32.add
                local.set 6
                loop  ;; label = @7
                  local.get 0
                  local.get 5
                  i32.eq
                  br_if 6 (;@1;)
                  local.get 2
                  f32.load offset=4
                  local.get 2
                  local.get 0
                  i32.const 3
                  i32.shl
                  i32.add
                  f32.load offset=4
                  f32.eq
                  if  ;; label = @8
                    local.get 0
                    local.get 7
                    i32.eq
                    local.get 0
                    i32.const 1
                    i32.add
                    local.set 0
                    br_if 2 (;@6;)
                    br 1 (;@7;)
                  end
                end
                local.get 3
                f32.load offset=20
                local.set 13
                local.get 3
                local.get 6
                i32.store offset=180
                local.get 3
                local.get 2
                i32.store offset=176
                local.get 3
                local.get 3
                i64.load offset=176 align=4
                i64.store
                local.get 3
                i32.const 112
                i32.add
                local.tee 5
                local.get 3
                call $fn_458
                i32.const 0
                local.set 6
                block  ;; label = @7
                  local.get 1
                  f32.load offset=32
                  local.tee 12
                  local.get 3
                  f32.load offset=116
                  f32.const 0x0p+0 (;=0;)
                  local.get 3
                  i32.load8_u offset=128
                  local.tee 0
                  select
                  f32.lt
                  br_if 0 (;@7;)
                  local.get 3
                  f32.load offset=124
                  f32.const 0x0p+0 (;=0;)
                  local.get 0
                  select
                  local.get 12
                  f32.le
                  br_if 0 (;@7;)
                  local.get 1
                  f32.load offset=28
                  local.get 3
                  f32.load offset=112
                  f32.const 0x0p+0 (;=0;)
                  local.get 0
                  select
                  f32.le
                  br_if 0 (;@7;)
                  local.get 2
                  local.get 13
                  f32.const 0x1p+0 (;=1;)
                  local.get 4
                  i32.const 3
                  i32.eq
                  select
                  local.tee 13
                  local.get 12
                  local.get 5
                  local.get 4
                  i32.const 3
                  i32.shl
                  i32.const 1833260
                  i32.add
                  i32.load
                  call_indirect (type 42)
                  local.tee 5
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  local.get 4
                  i32.const 2
                  i32.shl
                  local.tee 6
                  i32.const 1833300
                  i32.add
                  i32.load
                  local.set 9
                  local.get 2
                  local.get 7
                  i32.const 3
                  i32.shl
                  i32.add
                  local.set 7
                  i32.const 0
                  local.set 0
                  loop  ;; label = @8
                    local.get 3
                    i32.const 176
                    i32.add
                    local.get 2
                    local.get 13
                    local.get 3
                    i32.const 112
                    i32.add
                    local.get 0
                    i32.const 3
                    i32.shl
                    i32.add
                    local.tee 4
                    f64.load
                    local.get 9
                    call_indirect (type 27)
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 3
                        f32.load offset=176
                        local.tee 14
                        local.get 1
                        f32.load offset=28
                        local.tee 12
                        f32.lt
                        br_if 0 (;@10;)
                        local.get 12
                        local.get 14
                        f32.lt
                        i32.eqz
                        if  ;; label = @11
                          local.get 12
                          local.get 2
                          f32.load
                          f32.gt
                          if  ;; label = @12
                            local.get 7
                            f32.load
                            local.get 12
                            f32.lt
                            br_if 2 (;@10;)
                          end
                          local.get 4
                          local.get 3
                          i32.const 112
                          i32.add
                          local.get 5
                          i32.const 1
                          i32.sub
                          local.tee 5
                          i32.const 3
                          i32.shl
                          i32.add
                          f64.load
                          f64.store
                          br 2 (;@9;)
                        end
                        local.get 4
                        local.get 3
                        i32.const 112
                        i32.add
                        local.get 5
                        i32.const 1
                        i32.sub
                        local.tee 5
                        i32.const 3
                        i32.shl
                        i32.add
                        f64.load
                        f64.store
                        br 1 (;@9;)
                      end
                      local.get 0
                      i32.const 1
                      i32.add
                      local.set 0
                    end
                    local.get 0
                    local.get 5
                    i32.lt_s
                    br_if 0 (;@8;)
                  end
                  local.get 5
                  i32.const 0
                  i32.le_s
                  if  ;; label = @8
                    i32.const 0
                    local.set 6
                    br 1 (;@7;)
                  end
                  local.get 6
                  i32.const 1833320
                  i32.add
                  i32.load
                  local.set 4
                  i32.const 0
                  local.set 0
                  loop  ;; label = @8
                    local.get 3
                    i32.const 96
                    i32.add
                    local.get 2
                    local.get 13
                    local.get 3
                    i32.const 112
                    i32.add
                    local.get 0
                    i32.const 3
                    i32.shl
                    i32.add
                    f64.load
                    local.get 4
                    call_indirect (type 27)
                    local.get 3
                    i32.const 176
                    i32.add
                    local.get 0
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.const -1
                    local.get 3
                    f32.load offset=100
                    local.tee 12
                    f32.const 0x0p+0 (;=0;)
                    f32.lt
                    local.get 12
                    f32.const 0x0p+0 (;=0;)
                    f32.gt
                    select
                    i32.store
                    local.get 0
                    i32.const 1
                    i32.add
                    local.tee 0
                    local.get 5
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  i32.const 0
                  local.set 0
                  i32.const 0
                  local.set 6
                  local.get 5
                  i32.const 1
                  i32.ne
                  if  ;; label = @8
                    local.get 5
                    i32.const 2147483646
                    i32.and
                    local.set 0
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    local.set 15
                    i32.const 0
                    local.set 2
                    loop  ;; label = @9
                      local.get 15
                      local.get 3
                      i32.const 176
                      i32.add
                      local.get 2
                      i32.const 2
                      i32.shl
                      i32.add
                      v128.load64_zero align=4
                      local.tee 16
                      v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
                      i32x4.eq
                      local.get 16
                      local.get 3
                      i32.const 112
                      i32.add
                      local.get 2
                      i32.const 3
                      i32.shl
                      i32.add
                      v128.load
                      local.tee 16
                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                      f64x2.eq
                      local.get 16
                      v128.const i32x4 0x00000000 0x3ff00000 0x00000000 0x3ff00000
                      f64x2.eq
                      v128.or
                      local.get 15
                      i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
                      v128.bitselect
                      i32x4.add
                      local.set 15
                      local.get 2
                      i32.const 2
                      i32.add
                      local.tee 2
                      local.get 0
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 15
                    local.get 15
                    local.get 15
                    i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                    i32x4.add
                    i32x4.extract_lane 0
                    local.set 6
                    local.get 0
                    local.get 5
                    i32.eq
                    br_if 1 (;@7;)
                  end
                  loop  ;; label = @8
                    local.get 3
                    i32.const 176
                    i32.add
                    local.get 0
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    local.set 2
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 3
                          i32.const 112
                          i32.add
                          local.get 0
                          i32.const 3
                          i32.shl
                          i32.add
                          f64.load
                          local.tee 17
                          f64.const 0x0p+0 (;=0;)
                          f64.eq
                          br_if 0 (;@11;)
                          local.get 17
                          f64.const 0x1p+0 (;=1;)
                          f64.eq
                          br_if 0 (;@11;)
                          local.get 2
                          local.set 4
                          br 1 (;@10;)
                        end
                        i32.const -1
                        local.set 4
                        local.get 2
                        i32.const -1
                        i32.ne
                        br_if 1 (;@9;)
                      end
                      local.get 4
                      local.get 6
                      i32.add
                      local.set 6
                    end
                    local.get 0
                    i32.const 1
                    i32.add
                    local.tee 0
                    local.get 5
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 6
                local.get 10
                i32.add
                local.set 10
              end
              local.get 3
              i32.const 8
              i32.add
              local.get 11
              call $fn_392
              local.get 3
              i32.load8_u offset=24
              br_if 0 (;@5;)
            end
            br 2 (;@2;)
          end
          loop  ;; label = @4
            block  ;; label = @5
              local.get 8
              i32.const 1
              i32.add
              local.tee 8
              local.get 1
              i32.load offset=36
              i32.lt_s
              br_if 0 (;@5;)
              local.get 8
              local.get 1
              i32.load offset=40
              i32.ge_s
              br_if 0 (;@5;)
              local.get 3
              i32.load8_u offset=8
              local.tee 4
              i32.const 5
              i32.sub
              i32.const 255
              i32.and
              i32.const 252
              i32.lt_u
              br_if 0 (;@5;)
              local.get 4
              i32.const 846972
              i32.add
              i32.load8_u
              local.tee 5
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.load offset=16
              local.tee 6
              i32.eqz
              br_if 4 (;@1;)
              local.get 3
              i32.load offset=12
              local.set 2
              i32.const 1
              local.set 0
              loop  ;; label = @6
                local.get 0
                local.get 6
                i32.eq
                br_if 5 (;@1;)
                local.get 2
                f32.load offset=4
                local.get 2
                local.get 0
                i32.const 3
                i32.shl
                i32.add
                f32.load offset=4
                f32.eq
                if  ;; label = @7
                  local.get 0
                  local.get 5
                  i32.eq
                  local.get 0
                  i32.const 1
                  i32.add
                  local.set 0
                  br_if 2 (;@5;)
                  br 1 (;@6;)
                end
              end
              local.get 3
              f32.load offset=20
              local.set 12
              local.get 3
              i64.const 0
              i64.store offset=200
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 4
                        i32.const 1
                        i32.sub
                        br_table 0 (;@10;) 1 (;@9;) 2 (;@8;) 3 (;@7;)
                      end
                      local.get 2
                      local.get 2
                      i32.const 8
                      i32.add
                      local.get 2
                      f32.load
                      local.tee 12
                      local.get 2
                      f32.load offset=8
                      local.tee 14
                      f32.lt
                      local.tee 0
                      select
                      f32.load offset=4
                      local.set 13
                      local.get 12
                      local.get 14
                      local.get 0
                      select
                      local.set 12
                      br 3 (;@6;)
                    end
                    local.get 3
                    local.get 2
                    v128.load64_zero align=4
                    f64x2.promote_low_f32x4
                    v128.store offset=112
                    local.get 3
                    local.get 2
                    i32.const 8
                    i32.add
                    v128.load64_zero align=4
                    f64x2.promote_low_f32x4
                    v128.store offset=128
                    local.get 3
                    local.get 2
                    i32.const 16
                    i32.add
                    local.tee 4
                    v128.load64_zero align=4
                    f64x2.promote_low_f32x4
                    v128.store offset=144
                    block  ;; label = @9
                      local.get 3
                      i32.const 112
                      i32.add
                      local.tee 0
                      f64.load
                      local.get 0
                      f64.load offset=16
                      local.tee 17
                      f64.sub
                      local.get 0
                      f64.load offset=32
                      local.get 17
                      f64.sub
                      f64.mul
                      f64.const 0x0p+0 (;=0;)
                      f64.le
                      br_if 0 (;@9;)
                      local.get 0
                      local.get 3
                      i32.const 200
                      i32.add
                      call $fn_2961
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 3
                      i32.const 176
                      i32.add
                      local.get 0
                      local.get 3
                      f64.load offset=200
                      call $fn_844
                      local.get 3
                      f64.load offset=184
                      f32.demote_f64
                      local.set 13
                      local.get 3
                      f64.load offset=176
                      f32.demote_f64
                      local.set 12
                      br 3 (;@6;)
                    end
                    local.get 2
                    f32.load
                    local.tee 12
                    local.get 2
                    f32.load offset=16
                    local.tee 13
                    local.get 12
                    local.get 13
                    f32.lt
                    local.tee 0
                    select
                    local.set 12
                    local.get 2
                    local.get 4
                    local.get 0
                    select
                    f32.load offset=4
                    local.set 13
                    br 2 (;@6;)
                  end
                  local.get 3
                  local.get 2
                  v128.load64_zero align=4
                  f64x2.promote_low_f32x4
                  v128.store offset=112
                  local.get 3
                  local.get 2
                  i32.const 8
                  i32.add
                  v128.load64_zero align=4
                  f64x2.promote_low_f32x4
                  v128.store offset=128
                  local.get 2
                  i32.const 16
                  i32.add
                  local.tee 4
                  v128.load64_zero align=4
                  local.set 15
                  local.get 3
                  local.get 12
                  f32.store offset=160
                  local.get 3
                  local.get 15
                  f64x2.promote_low_f32x4
                  v128.store offset=144
                  block  ;; label = @8
                    local.get 3
                    i32.const 112
                    i32.add
                    local.tee 0
                    f64.load
                    local.get 0
                    f64.load offset=16
                    local.tee 17
                    f64.sub
                    local.get 0
                    f64.load offset=32
                    local.get 17
                    f64.sub
                    f64.mul
                    f64.const 0x0p+0 (;=0;)
                    f64.le
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 12
                    local.get 3
                    i32.const 200
                    i32.add
                    call $fn_2981
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 3
                    i32.const 176
                    i32.add
                    local.get 0
                    local.get 3
                    f64.load offset=200
                    call $fn_845
                    local.get 3
                    f64.load offset=184
                    f32.demote_f64
                    local.set 13
                    local.get 3
                    f64.load offset=176
                    f32.demote_f64
                    local.set 12
                    br 2 (;@6;)
                  end
                  local.get 2
                  f32.load
                  local.tee 12
                  local.get 2
                  f32.load offset=16
                  local.tee 13
                  local.get 12
                  local.get 13
                  f32.lt
                  local.tee 0
                  select
                  local.set 12
                  local.get 2
                  local.get 4
                  local.get 0
                  select
                  f32.load offset=4
                  local.set 13
                  br 1 (;@6;)
                end
                local.get 3
                local.get 2
                v128.load64_zero align=4
                f64x2.promote_low_f32x4
                v128.store offset=112
                local.get 3
                local.get 2
                i32.const 8
                i32.add
                v128.load64_zero align=4
                f64x2.promote_low_f32x4
                v128.store offset=128
                local.get 3
                local.get 2
                i32.const 16
                i32.add
                v128.load64_zero align=4
                f64x2.promote_low_f32x4
                v128.store offset=144
                local.get 3
                local.get 2
                i32.const 24
                i32.add
                local.tee 5
                v128.load64_zero align=4
                f64x2.promote_low_f32x4
                v128.store offset=160
                block  ;; label = @7
                  local.get 3
                  i32.const 112
                  i32.add
                  local.tee 0
                  call $fn_4305
                  i32.eqz
                  if  ;; label = @8
                    local.get 0
                    local.get 3
                    i32.const 176
                    i32.add
                    call $fn_1653
                    local.tee 4
                    i32.const 0
                    i32.gt_s
                    if  ;; label = @9
                      local.get 3
                      i32.const 96
                      i32.add
                      local.get 0
                      local.get 3
                      f64.load offset=176
                      call $fn_659
                      i32.const 1
                      local.set 0
                      local.get 4
                      i32.const 1
                      i32.eq
                      br_if 2 (;@7;)
                      loop  ;; label = @10
                        local.get 3
                        i32.const 96
                        i32.add
                        local.get 3
                        i32.const 112
                        i32.add
                        local.get 3
                        i32.const 176
                        i32.add
                        local.get 0
                        i32.const 3
                        i32.shl
                        i32.add
                        f64.load
                        call $fn_659
                        local.get 0
                        i32.const 1
                        i32.add
                        local.tee 0
                        local.get 4
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      br 2 (;@7;)
                    end
                    local.get 4
                    br_if 1 (;@7;)
                  end
                  local.get 2
                  f32.load
                  local.tee 12
                  local.get 2
                  f32.load offset=24
                  local.tee 13
                  local.get 12
                  local.get 13
                  f32.lt
                  local.tee 0
                  select
                  local.set 12
                  local.get 2
                  local.get 5
                  local.get 0
                  select
                  f32.load offset=4
                  local.set 13
                  br 1 (;@6;)
                end
                local.get 3
                i32.const 176
                i32.add
                local.get 3
                i32.const 112
                i32.add
                local.get 3
                f64.load offset=200
                call $fn_659
                local.get 3
                f64.load offset=184
                f32.demote_f64
                local.set 13
                local.get 3
                f64.load offset=176
                f32.demote_f64
                local.set 12
              end
              local.get 12
              local.get 1
              f32.load offset=28
              local.tee 14
              f32.gt
              br_if 0 (;@5;)
              local.get 12
              local.get 14
              f32.eq
              if  ;; label = @6
                local.get 13
                local.get 1
                f32.load offset=32
                f32.ne
                br_if 1 (;@5;)
              end
              local.get 1
              local.get 13
              f32.store offset=32
              local.get 1
              local.get 12
              f32.store offset=28
            end
            local.get 3
            i32.const 8
            i32.add
            local.get 11
            call $fn_392
            local.get 3
            i32.load8_u offset=24
            br_if 0 (;@4;)
          end
        end
      end
      local.get 3
      i32.const 208
      i32.add
      global.set 0
      local.get 10
      return
    end
    unreachable)
  ;; Function 2936
  ;; Public source: SkTSect::computePerpendiculars(SkTSect*, SkTSpan*, SkTSpan*) | src/pathops/SkPathOpsTSect.cpp | match: exact
  (func $fn_2936 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 f64)
    block  ;; label = @1
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load
      local.set 5
      loop  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load8_u offset=145
          br_if 0 (;@3;)
          local.get 2
          i32.load8_u offset=144
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 4
            if  ;; label = @5
              local.get 2
              local.get 4
              v128.load offset=40 align=8
              v128.store offset=8 align=8
              local.get 2
              local.get 4
              i32.const -64
              i32.sub
              i32.load8_u
              i32.store8 offset=32
              local.get 2
              local.get 4
              i64.load offset=56
              i64.store offset=24
              br 1 (;@4;)
            end
            local.get 2
            i32.const 8
            i32.add
            local.get 0
            i32.load
            local.get 2
            f64.load offset=120
            local.get 2
            i32.load
            local.tee 4
            i32.const 0
            local.get 4
            i32.load
            i32.load offset=12
            call_indirect (type 3)
            local.get 5
            call $fn_710
          end
          block  ;; label = @4
            local.get 2
            i32.load8_u offset=32
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            f64.load offset=24
            local.set 6
            block  ;; label = @5
              local.get 1
              i32.load offset=1048
              local.tee 4
              i32.eqz
              br_if 0 (;@5;)
              loop  ;; label = @6
                local.get 4
                f64.load offset=120
                local.get 6
                f64.sub
                local.get 4
                f64.load offset=128
                local.get 6
                f64.sub
                f64.mul
                f64.const 0x0p+0 (;=0;)
                f64.le
                i32.eqz
                if  ;; label = @7
                  local.get 4
                  i32.load offset=80
                  local.tee 4
                  br_if 1 (;@6;)
                  br 2 (;@5;)
                end
              end
              local.get 2
              i32.const 0
              i32.store8 offset=32
              local.get 2
              i64.const -4616189618054758400
              i64.store offset=24
              local.get 2
              v128.const i32x4 0x00000000 0x7ff80000 0x00000000 0x7ff80000
              v128.store offset=8 align=8
              br 1 (;@4;)
            end
            local.get 1
            local.get 2
            local.get 6
            call $fn_4238
          end
          local.get 2
          i32.const 40
          i32.add
          local.get 0
          i32.load
          local.get 2
          f64.load offset=128
          local.get 2
          i32.load
          local.tee 4
          local.get 4
          local.get 4
          i32.load
          i32.load offset=72
          call_indirect (type 1)
          local.get 4
          i32.load
          i32.load offset=12
          call_indirect (type 3)
          local.get 5
          call $fn_710
          block  ;; label = @4
            local.get 2
            i32.load8_u offset=64
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            f64.load offset=56
            local.set 6
            block  ;; label = @5
              local.get 1
              i32.load offset=1048
              local.tee 4
              i32.eqz
              br_if 0 (;@5;)
              loop  ;; label = @6
                local.get 4
                f64.load offset=120
                local.get 6
                f64.sub
                local.get 4
                f64.load offset=128
                local.get 6
                f64.sub
                f64.mul
                f64.const 0x0p+0 (;=0;)
                f64.le
                i32.eqz
                if  ;; label = @7
                  local.get 4
                  i32.load offset=80
                  local.tee 4
                  br_if 1 (;@6;)
                  br 2 (;@5;)
                end
              end
              local.get 2
              i32.const 0
              i32.store8 offset=64
              local.get 2
              i64.const -4616189618054758400
              i64.store offset=56
              local.get 2
              v128.const i32x4 0x00000000 0x7ff80000 0x00000000 0x7ff80000
              v128.store offset=40 align=8
              br 1 (;@4;)
            end
            local.get 1
            local.get 2
            local.get 6
            call $fn_4238
          end
          local.get 2
          i32.const 1
          i32.store8 offset=145
        end
        local.get 2
        local.get 3
        i32.eq
        br_if 1 (;@1;)
        local.get 2
        local.tee 4
        i32.load offset=80
        local.set 2
        br 0 (;@2;)
      end
      unreachable
    end)
  ;; Function 2937
  ;; Public source: SkTSpan::splitAt(SkTSpan*, double, SkArenaAlloc*) | src/pathops/SkPathOpsTSect.cpp | match: exact
  (func $fn_2937 (type 113) (param i32 i32 f64 i32) (result i32)
    (local i32 i32 i32 i32 f64)
    local.get 0
    local.get 2
    f64.store offset=120
    local.get 0
    local.get 1
    f64.load offset=128
    local.tee 8
    f64.store offset=128
    block  ;; label = @1
      local.get 2
      local.get 8
      f64.ne
      if (result i32)  ;; label = @2
        local.get 1
        local.get 2
        f64.store offset=128
        local.get 1
        f64.load offset=120
        local.get 2
        f64.ne
        br_if 1 (;@1;)
        local.get 1
      else
        local.get 0
      end
      i32.const 1
      i32.store8 offset=144
      i32.const 0
      return
    end
    local.get 0
    local.get 1
    i32.store offset=76
    local.get 0
    local.get 1
    i32.load offset=80
    i32.store offset=80
    local.get 0
    local.get 1
    i32.load8_u offset=146
    i32.store8 offset=146
    local.get 0
    local.get 1
    i32.load8_u offset=147
    i32.store8 offset=147
    local.get 1
    local.get 0
    i32.store offset=80
    local.get 0
    i32.load offset=80
    local.tee 5
    if  ;; label = @1
      local.get 5
      local.get 0
      i32.store offset=76
    end
    local.get 1
    i32.load offset=72
    local.set 6
    local.get 0
    i32.const 0
    i32.store offset=72
    local.get 6
    if  ;; label = @1
      local.get 3
      i32.load offset=4
      local.set 4
      i32.const 0
      local.set 5
      loop  ;; label = @2
        local.get 6
        i32.load
        local.set 7
        local.get 3
        local.get 3
        i32.load offset=8
        local.get 4
        i32.sub
        i32.const 0
        local.get 4
        i32.sub
        i32.const 3
        i32.and
        local.tee 1
        i32.const 8
        i32.or
        i32.lt_u
        if (result i32)  ;; label = @3
          local.get 3
          i32.const 8
          i32.const 4
          call $fn_232
          local.get 0
          i32.load offset=72
          local.set 5
          i32.const 0
          local.get 3
          i32.load offset=4
          local.tee 4
          i32.sub
          i32.const 3
          i32.and
        else
          local.get 1
        end
        local.get 4
        i32.add
        local.tee 1
        i32.const 8
        i32.add
        local.tee 4
        i32.store offset=4
        local.get 1
        local.get 5
        i32.store offset=4
        local.get 1
        local.get 7
        i32.store
        local.get 0
        local.get 1
        i32.store offset=72
        local.get 1
        local.set 5
        local.get 6
        i32.load offset=4
        local.tee 6
        br_if 0 (;@2;)
      end
      local.get 3
      i32.load offset=4
      local.set 4
      loop  ;; label = @2
        local.get 1
        i32.load
        local.set 7
        local.get 3
        i32.load offset=8
        local.get 4
        i32.sub
        i32.const 0
        local.get 4
        i32.sub
        i32.const 3
        i32.and
        local.tee 6
        i32.const 8
        i32.or
        i32.lt_u
        if  ;; label = @3
          local.get 3
          i32.const 8
          i32.const 4
          call $fn_232
          i32.const 0
          local.get 3
          i32.load offset=4
          local.tee 4
          i32.sub
          i32.const 3
          i32.and
          local.set 6
        end
        local.get 3
        local.get 4
        local.get 6
        i32.add
        local.tee 5
        i32.const 8
        i32.add
        local.tee 4
        i32.store offset=4
        local.get 5
        local.get 0
        i32.store
        local.get 5
        local.get 7
        i32.load offset=72
        i32.store offset=4
        local.get 7
        local.get 5
        i32.store offset=72
        local.get 1
        i32.load offset=4
        local.tee 1
        br_if 0 (;@2;)
      end
    end
    i32.const 1)
  ;; Function 2938
  ;; Public source: SkOpEdgeBuilder::closeContour(SkPoint const&, SkPoint const&) | src/pathops/SkOpEdgeBuilder.cpp | match: exact
  (func $fn_2938 (type 4) (param i32 i32 i32)
    (local i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        local.get 2
        call $fn_571
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 40
          i32.add
          call $fn_238
          local.get 0
          i32.load offset=44
          local.get 0
          i32.load offset=52
          i32.add
          i32.const 1
          i32.sub
          i32.const 1
          i32.store8
          local.get 0
          i32.const 8
          i32.add
          call $fn_238
          local.get 0
          i32.load offset=12
          local.get 0
          i32.load offset=20
          i32.const 3
          i32.shl
          i32.add
          i32.const 8
          i32.sub
          local.get 2
          i64.load align=4
          i64.store align=4
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=52
        local.tee 3
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=20
        local.set 1
        block  ;; label = @3
          local.get 3
          i32.const 1
          i32.sub
          local.tee 3
          local.get 0
          i32.load offset=44
          i32.add
          i32.load8_u
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 1
            i32.const 1
            i32.le_s
            br_if 3 (;@1;)
            local.get 0
            i32.load offset=12
            local.get 1
            i32.const 3
            i32.shl
            i32.add
            local.tee 4
            i32.const 16
            i32.sub
            f32.load
            local.get 2
            f32.load
            f32.ne
            br_if 1 (;@3;)
            local.get 4
            i32.const 12
            i32.sub
            f32.load
            local.get 2
            f32.load offset=4
            f32.ne
            br_if 1 (;@3;)
            local.get 0
            local.get 3
            i32.store offset=52
            local.get 0
            local.get 1
            i32.const 1
            i32.sub
            i32.store offset=20
            br 2 (;@2;)
          end
          local.get 1
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
        end
        local.get 0
        i32.load offset=12
        local.get 1
        i32.const 3
        i32.shl
        i32.add
        i32.const 8
        i32.sub
        local.get 2
        i64.load align=4
        i64.store align=4
      end
      local.get 0
      i32.const 40
      i32.add
      call $fn_238
      local.get 0
      i32.load offset=44
      local.get 0
      i32.load offset=52
      i32.add
      i32.const 1
      i32.sub
      i32.const 5
      i32.store8
      return
    end
    unreachable)
  ;; Function 2939
  ;; Public source: SkOpSegment::markAllDone() | src/pathops/SkOpSegment.cpp | match: exact
  (func $fn_2939 (type 0) (param i32)
    (local i32)
    local.get 0
    local.set 1
    loop  ;; label = @1
      local.get 1
      i32.load8_u offset=88
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 1
        i32.store8 offset=88
        local.get 0
        local.get 0
        i32.load offset=192
        i32.const 1
        i32.add
        i32.store offset=192
      end
      local.get 1
      i32.load offset=64
      local.tee 1
      f64.load
      f64.const 0x1p+0 (;=1;)
      f64.ne
      br_if 0 (;@1;)
    end)
  ;; Function 2940
  ;; Public source: SkOpSegment::markAndChaseWinding(SkOpSpanBase*, SkOpSpanBase*, int, SkOpSpanBase**) | src/pathops/SkOpSegment.cpp | match: exact
  (func $fn_2940 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    local.get 1
    i32.store offset=12
    local.get 0
    local.get 1
    local.get 2
    local.get 1
    f64.load
    local.get 2
    f64.load
    f64.lt
    local.tee 2
    select
    local.tee 1
    i32.store offset=8
    local.get 0
    i32.const 1
    i32.const -1
    local.get 2
    select
    i32.store offset=4
    local.get 1
    i32.load8_u offset=88
    local.tee 5
    i32.eqz
    if  ;; label = @1
      local.get 1
      local.get 3
      call $fn_1901
    end
    local.get 0
    i32.const 0
    i32.store
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.const 12
        i32.add
        local.get 0
        i32.const 4
        i32.add
        local.get 0
        i32.const 8
        i32.add
        local.get 0
        call $fn_1081
        i32.eqz
        br_if 0 (;@2;)
        i32.const 1000
        local.set 2
        loop  ;; label = @3
          local.get 2
          i32.const 1
          i32.sub
          local.tee 2
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 1
            br 3 (;@1;)
          end
          local.get 0
          i32.load offset=8
          local.tee 1
          i32.load offset=68
          i32.const -2147483647
          i32.ne
          br_if 1 (;@2;)
          local.get 1
          i32.load8_u offset=88
          i32.eqz
          if  ;; label = @4
            local.get 1
            local.get 3
            call $fn_1901
          end
          local.get 0
          i32.const 12
          i32.add
          local.get 0
          i32.const 4
          i32.add
          local.get 0
          i32.const 8
          i32.add
          local.get 0
          call $fn_1081
          br_if 0 (;@3;)
        end
      end
      local.get 5
      i32.const 1
      i32.xor
      local.set 1
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      local.get 0
      i32.load
      i32.store
    end
    local.get 0
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 2941
  ;; Public source: SkOpSegment::activeWinding(SkOpSpanBase*, SkOpSpanBase*) | src/pathops/SkOpSegment.cpp | match: exact
  (func $fn_2941 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 f64 f64)
    i32.const -2147483647
    local.set 2
    block  ;; label = @1
      local.get 1
      local.get 0
      local.get 1
      f64.load
      local.tee 5
      local.get 0
      f64.load
      local.tee 6
      f64.lt
      select
      local.tee 4
      i32.load offset=68
      local.tee 3
      i32.const -2147483647
      i32.eq
      if  ;; label = @2
        local.get 4
        call $fn_1296
        local.set 3
        local.get 1
        f64.load
        local.set 5
        local.get 0
        f64.load
        local.set 6
        local.get 3
        i32.const -2147483647
        i32.eq
        br_if 1 (;@1;)
      end
      block (result i32)  ;; label = @2
        local.get 5
        local.get 6
        f64.lt
        if  ;; label = @3
          i32.const 0
          local.get 1
          i32.load offset=76
          i32.sub
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=76
      end
      local.set 2
      local.get 3
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 2
        br 1 (;@1;)
      end
      local.get 3
      local.get 2
      i32.sub
      local.tee 2
      local.get 3
      local.get 2
      i32.const 0
      i32.lt_s
      local.get 2
      local.get 2
      i32.const 31
      i32.shr_s
      local.tee 4
      i32.xor
      local.get 4
      i32.sub
      local.tee 2
      local.get 3
      local.get 3
      i32.const 31
      i32.shr_s
      local.tee 4
      i32.xor
      local.get 4
      i32.sub
      local.tee 4
      i32.lt_u
      local.get 2
      local.get 4
      i32.eq
      select
      select
      local.get 3
      local.get 3
      i32.const 2147483647
      i32.ne
      select
      local.set 2
    end
    local.get 2
    i32.const 0
    i32.ne
    i32.const 1
    i32.shl
    i32.const 846832
    i32.add
    local.get 2
    i32.const -2147483647
    i32.eq
    block (result i32)  ;; label = @1
      local.get 5
      local.get 6
      f64.gt
      if  ;; label = @2
        i32.const 0
        local.get 0
        i32.load offset=76
        i32.sub
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=76
    end
    local.get 2
    i32.ne
    i32.or
    i32.add
    i32.load8_u)
  ;; Function 2942
  ;; Public source: SkOpAngle::orderable(SkOpAngle*) | src/pathops/SkOpAngle.cpp | match: exact
  (func $fn_2942 (type 3) (param i32 i32) (result i32)
    (local f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 i64 i64 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 20
    global.set 0
    local.get 1
    i32.load8_u offset=160
    local.set 14
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load8_u offset=160
          i32.eqz
          if  ;; label = @4
            local.get 14
            i32.const 1
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 0
              f64.load offset=184
              local.tee 2
              local.get 1
              f64.load offset=176
              local.tee 4
              f64.neg
              f64.mul
              local.tee 6
              local.get 1
              f64.load offset=184
              local.tee 3
              local.get 0
              f64.load offset=176
              local.tee 5
              f64.neg
              f64.mul
              local.tee 10
              f64.ne
              if  ;; label = @6
                local.get 6
                local.get 10
                f64.lt
                local.set 14
                br 5 (;@1;)
              end
              i32.const 1
              local.set 14
              local.get 2
              local.get 3
              f64.mul
              f64.const 0x0p+0 (;=0;)
              f64.lt
              br_if 4 (;@1;)
              local.get 5
              local.get 4
              f64.mul
              f64.const 0x0p+0 (;=0;)
              f64.lt
              br_if 4 (;@1;)
              br 3 (;@2;)
            end
            local.get 20
            local.get 0
            i32.const -64
            i32.sub
            v128.load align=8
            v128.store offset=16
            local.get 20
            local.get 0
            v128.load offset=80 align=8
            local.get 20
            v128.load offset=16
            f64x2.sub
            v128.store
            local.get 20
            i32.const 16
            i32.add
            local.get 20
            local.get 1
            i32.const 0
            call $fn_2306
            local.tee 14
            i32.const -2
            i32.eq
            br_if 2 (;@2;)
            local.get 14
            i32.const 0
            i32.ge_s
            br_if 3 (;@1;)
            local.get 0
            i32.load8_u offset=226
            i32.const 1
            i32.and
            br_if 2 (;@2;)
            local.get 1
            f64.load offset=168
            f64.abs
            f64.const 0x1p-23 (;=1.19209e-07;)
            f64.lt
            br_if 2 (;@2;)
            br 1 (;@3;)
          end
          local.get 14
          i32.const 1
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 20
            local.get 1
            v128.load offset=64 align=8
            v128.store offset=16
            local.get 20
            local.get 1
            v128.load offset=80 align=8
            local.get 20
            v128.load offset=16
            f64x2.sub
            v128.store
            local.get 20
            i32.const 16
            i32.add
            local.get 20
            local.get 0
            i32.const 0
            call $fn_2306
            local.tee 14
            i32.const -2
            i32.eq
            br_if 2 (;@2;)
            local.get 14
            i32.const 0
            i32.ge_s
            if  ;; label = @5
              local.get 14
              i32.eqz
              local.set 14
              br 4 (;@1;)
            end
            local.get 1
            i32.load8_u offset=226
            i32.const 1
            i32.and
            br_if 2 (;@2;)
            local.get 0
            f64.load offset=168
            f64.abs
            f64.const 0x1p-23 (;=1.19209e-07;)
            f64.lt
            br_if 2 (;@2;)
            br 1 (;@3;)
          end
          global.get 0
          i32.const 16
          i32.sub
          local.tee 17
          global.set 0
          local.get 0
          f64.load offset=128
          local.get 0
          f64.load offset=152
          f64.mul
          local.tee 6
          f32.demote_f64
          local.get 0
          f64.load offset=136
          local.get 0
          f64.load offset=144
          f64.mul
          local.tee 3
          f32.demote_f64
          call $fn_517
          f64.const 0x0p+0 (;=0;)
          local.get 0
          f64.load offset=128
          local.get 1
          f64.load offset=136
          f64.mul
          local.tee 2
          local.get 0
          f64.load offset=136
          local.get 1
          f64.load offset=128
          f64.mul
          local.tee 4
          f64.sub
          local.get 2
          f32.demote_f64
          local.get 4
          f32.demote_f64
          call $fn_517
          select
          local.set 2
          f64.const 0x0p+0 (;=0;)
          local.get 0
          f64.load offset=144
          local.get 1
          f64.load offset=136
          f64.mul
          local.tee 4
          local.get 0
          f64.load offset=152
          local.get 1
          f64.load offset=128
          f64.mul
          local.tee 5
          f64.sub
          local.get 4
          f32.demote_f64
          local.get 5
          f32.demote_f64
          call $fn_517
          select
          local.set 4
          local.get 3
          local.get 6
          f64.lt
          i32.eqz
          i32.or
          local.tee 15
          if (result i32)  ;; label = @4
            local.get 2
            f64.const 0x0p+0 (;=0;)
            f64.lt
            local.get 4
            f64.const 0x0p+0 (;=0;)
            f64.gt
            i32.and
          else
            local.get 4
            f64.const 0x0p+0 (;=0;)
            f64.lt
            local.get 2
            f64.const 0x0p+0 (;=0;)
            f64.gt
            i32.and
          end
          local.set 18
          f64.const 0x0p+0 (;=0;)
          local.get 0
          f64.load offset=128
          local.get 1
          f64.load offset=152
          f64.mul
          local.tee 6
          local.get 0
          f64.load offset=136
          local.get 1
          f64.load offset=144
          f64.mul
          local.tee 3
          f64.sub
          local.get 6
          f32.demote_f64
          local.get 3
          f32.demote_f64
          call $fn_517
          select
          local.set 6
          f64.const 0x0p+0 (;=0;)
          local.get 0
          f64.load offset=144
          local.get 1
          f64.load offset=152
          f64.mul
          local.tee 3
          local.get 0
          f64.load offset=152
          local.get 1
          f64.load offset=144
          f64.mul
          local.tee 5
          f64.sub
          local.get 3
          f32.demote_f64
          local.get 5
          f32.demote_f64
          call $fn_517
          select
          local.set 3
          i32.const -1
          local.set 14
          local.get 1
          f64.load offset=128
          local.get 1
          f64.load offset=152
          f64.mul
          local.tee 5
          f32.demote_f64
          local.get 1
          f64.load offset=136
          local.get 1
          f64.load offset=144
          f64.mul
          local.tee 10
          f32.demote_f64
          call $fn_517
          local.set 21
          block  ;; label = @4
            local.get 15
            if (result i32)  ;; label = @5
              local.get 6
              f64.const 0x0p+0 (;=0;)
              f64.lt
              local.get 3
              f64.const 0x0p+0 (;=0;)
              f64.gt
              i32.and
            else
              local.get 3
              f64.const 0x0p+0 (;=0;)
              f64.lt
              local.get 6
              f64.const 0x0p+0 (;=0;)
              f64.gt
              i32.and
            end
            local.get 18
            i32.or
            br_if 0 (;@4;)
            local.get 2
            f64.const 0x0p+0 (;=0;)
            f64.eq
            local.get 3
            f64.const 0x0p+0 (;=0;)
            f64.eq
            i32.and
            br_if 0 (;@4;)
            local.get 4
            f64.const 0x0p+0 (;=0;)
            f64.eq
            local.get 6
            f64.const 0x0p+0 (;=0;)
            f64.eq
            i32.and
            br_if 0 (;@4;)
            block (result i32)  ;; label = @5
              local.get 21
              local.get 5
              local.get 10
              f64.gt
              i32.eqz
              i32.or
              i32.eqz
              if  ;; label = @6
                local.get 4
                f64.const 0x0p+0 (;=0;)
                f64.lt
                local.get 3
                f64.const 0x0p+0 (;=0;)
                f64.gt
                i32.and
                local.set 15
                local.get 2
                f64.const 0x0p+0 (;=0;)
                f64.lt
                local.get 6
                f64.const 0x0p+0 (;=0;)
                f64.gt
                i32.and
                br 1 (;@5;)
              end
              local.get 3
              f64.const 0x0p+0 (;=0;)
              f64.lt
              local.get 4
              f64.const 0x0p+0 (;=0;)
              f64.gt
              i32.and
              local.set 15
              local.get 6
              f64.const 0x0p+0 (;=0;)
              f64.lt
              local.get 2
              f64.const 0x0p+0 (;=0;)
              f64.gt
              i32.and
            end
            br_if 0 (;@4;)
            local.get 15
            br_if 0 (;@4;)
            i32.const 0
            local.set 14
            block  ;; label = @5
              local.get 4
              f64.const 0x0p+0 (;=0;)
              f64.ge
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              f64.const 0x0p+0 (;=0;)
              f64.ge
              i32.eqz
              br_if 0 (;@5;)
              local.get 6
              f64.const 0x0p+0 (;=0;)
              f64.ge
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              f64.const 0x0p+0 (;=0;)
              f64.ge
              br_if 1 (;@4;)
            end
            block  ;; label = @5
              local.get 4
              f64.const 0x0p+0 (;=0;)
              f64.le
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              f64.const 0x0p+0 (;=0;)
              f64.le
              i32.eqz
              br_if 0 (;@5;)
              local.get 6
              f64.const 0x0p+0 (;=0;)
              f64.le
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              f64.const 0x0p+0 (;=0;)
              f64.le
              i32.eqz
              br_if 0 (;@5;)
              i32.const 1
              local.set 14
              br 1 (;@4;)
            end
            local.get 17
            local.get 0
            i32.load offset=208
            local.tee 18
            i32.load offset=32
            local.tee 15
            i32.load offset=164
            local.get 15
            f32.load offset=184
            local.get 18
            f64.load
            local.get 0
            i32.load offset=212
            f64.load
            f64.add
            f64.const 0x1p-1 (;=0.5;)
            f64.mul
            local.get 15
            i32.load offset=196
            i32.const 2
            i32.shl
            i32.const 1833100
            i32.add
            i32.load
            call_indirect (type 27)
            local.get 0
            f64.load offset=64
            local.set 4
            local.get 0
            f64.load offset=72
            local.set 6
            local.get 17
            f64.load
            local.set 3
            local.get 17
            f64.load offset=8
            local.set 5
            local.get 17
            local.get 1
            i32.load offset=208
            local.tee 18
            i32.load offset=32
            local.tee 15
            i32.load offset=164
            local.get 15
            f32.load offset=184
            local.get 18
            f64.load
            local.get 1
            i32.load offset=212
            f64.load
            f64.add
            f64.const 0x1p-1 (;=0.5;)
            f64.mul
            local.get 15
            i32.load offset=196
            i32.const 2
            i32.shl
            i32.const 1833100
            i32.add
            i32.load
            call_indirect (type 27)
            local.get 2
            f64.const 0x0p+0 (;=0;)
            f64.gt
            f64.const 0x0p+0 (;=0;)
            local.get 3
            local.get 4
            f64.sub
            local.get 17
            f64.load offset=8
            local.get 1
            f64.load offset=72
            f64.sub
            f64.mul
            local.tee 4
            local.get 5
            local.get 6
            f64.sub
            local.get 17
            f64.load
            local.get 1
            f64.load offset=64
            f64.sub
            f64.mul
            local.tee 6
            f64.sub
            local.get 4
            f32.demote_f64
            local.get 6
            f32.demote_f64
            call $fn_517
            select
            local.tee 4
            f64.const 0x0p+0 (;=0;)
            f64.gt
            i32.and
            br_if 0 (;@4;)
            local.get 2
            f64.const 0x0p+0 (;=0;)
            f64.lt
            if  ;; label = @5
              i32.const 1
              local.set 14
              local.get 4
              f64.const 0x0p+0 (;=0;)
              f64.lt
              br_if 1 (;@4;)
            end
            local.get 2
            f64.const 0x0p+0 (;=0;)
            f64.lt
            local.get 4
            f64.const 0x0p+0 (;=0;)
            f64.lt
            local.get 0
            local.get 1
            local.get 2
            call $fn_4268
            select
            local.set 14
          end
          local.get 17
          i32.const 16
          i32.add
          global.set 0
          local.get 14
          i32.const 0
          i32.ge_s
          br_if 2 (;@1;)
        end
        i32.const 0
        local.set 21
        f64.const 0x0p+0 (;=0;)
        local.set 10
        global.get 0
        i32.const 544
        i32.sub
        local.tee 16
        global.set 0
        local.get 0
        local.tee 17
        i32.load offset=208
        i32.load offset=32
        i32.load offset=196
        local.set 0
        local.get 1
        local.tee 14
        i32.load offset=208
        i32.load offset=32
        i32.load offset=196
        local.set 1
        local.get 16
        local.get 17
        i64.load offset=72
        local.tee 41
        i64.store offset=24
        local.get 16
        local.get 17
        i64.load offset=64
        local.tee 42
        i64.store offset=16
        local.get 16
        local.get 14
        i32.const -64
        i32.sub
        local.tee 25
        local.get 1
        local.get 1
        i32.const 1
        i32.add
        i32.const 2
        i32.shr_s
        i32.sub
        local.tee 26
        i32.const 4
        i32.shl
        i32.add
        local.tee 15
        i64.load
        local.tee 43
        i64.store offset=32
        local.get 16
        local.get 15
        i64.load offset=8
        local.tee 44
        i64.store offset=40
        local.get 16
        local.get 17
        v128.load offset=64 align=8
        v128.store offset=48 align=8
        local.get 16
        i32.const -64
        i32.sub
        local.tee 15
        local.get 17
        i32.const -64
        i32.sub
        local.tee 27
        local.get 0
        local.get 0
        i32.const 1
        i32.add
        i32.const 2
        i32.shr_s
        i32.sub
        local.tee 28
        i32.const 4
        i32.shl
        i32.add
        v128.load align=8
        v128.store align=8
        local.get 16
        local.get 43
        i64.store offset=496
        local.get 16
        local.get 41
        i64.store offset=488
        local.get 16
        local.get 44
        i64.store offset=504
        local.get 16
        local.get 42
        i64.store offset=480
        local.get 16
        local.get 15
        v128.load align=8
        v128.store offset=528 align=8
        local.get 16
        local.get 16
        v128.load offset=48 align=8
        v128.store offset=512 align=8
        block (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 17
            i32.load offset=212
            local.get 14
            i32.load offset=212
            call $fn_615
            br_if 0 (;@4;)
            local.get 16
            i32.const 256
            i32.add
            local.set 15
            f64.const -0x1p+0 (;=-1;)
            local.set 4
            f64.const -0x1p+0 (;=-1;)
            local.set 6
            block  ;; label = @5
              local.get 0
              i32.const 1
              i32.eq
              br_if 0 (;@5;)
              local.get 17
              i32.load offset=208
              i32.load offset=32
              local.set 18
              local.get 16
              i32.const 0
              i32.store16 offset=468
              local.get 16
              i32.const 0
              i32.store8 offset=473
              local.get 16
              i32.const 16
              i32.add
              local.tee 23
              i32.const 0
              i32.const 448
              memory.fill
              local.get 16
              i32.const 0
              i32.store8 offset=470
              local.get 16
              i32.const 256
              i32.store16 offset=471 align=1
              local.get 16
              i32.const 0
              i32.store offset=464
              local.get 18
              i32.load offset=164
              local.get 18
              f32.load offset=184
              local.get 16
              i32.const 480
              i32.add
              local.get 23
              local.get 0
              i32.const 2
              i32.shl
              i32.const 1833060
              i32.add
              i32.load
              call_indirect (type 48)
              local.get 16
              i32.load8_u offset=470
              local.tee 0
              i32.eqz
              br_if 0 (;@5;)
              f64.const 0x0p+0 (;=0;)
              f64.const 0x1p+0 (;=1;)
              local.get 17
              i32.load offset=208
              f64.load
              local.tee 7
              local.get 17
              i32.load offset=216
              f64.load
              local.tee 5
              f64.lt
              local.tee 18
              select
              local.set 2
              local.get 5
              local.get 7
              f64.ge
              i32.eqz
              if  ;; label = @6
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 15
                    local.get 19
                    i32.const 3
                    i32.shl
                    i32.add
                    f64.load
                    local.tee 3
                    local.get 7
                    f64.sub
                    f64.const 0x1p-19 (;=1.90735e-06;)
                    f64.lt
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 5
                    local.get 3
                    f64.sub
                    f64.const 0x1p-19 (;=1.90735e-06;)
                    f64.lt
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 7
                    local.get 3
                    f64.sub
                    f64.abs
                    f64.const 0x1p-19 (;=1.90735e-06;)
                    f64.lt
                    br_if 0 (;@8;)
                    local.get 3
                    local.get 2
                    local.get 2
                    local.get 3
                    f64.lt
                    select
                    local.get 3
                    local.get 2
                    local.get 2
                    local.get 3
                    f64.gt
                    select
                    local.get 18
                    select
                    local.tee 6
                    local.get 5
                    f64.sub
                    f64.abs
                    f64.const 0x1p-19 (;=1.90735e-06;)
                    f64.lt
                    local.set 29
                    local.get 6
                    local.set 2
                  end
                  local.get 19
                  i32.const 1
                  i32.add
                  local.tee 19
                  local.get 0
                  i32.ne
                  br_if 0 (;@7;)
                end
                br 1 (;@5;)
              end
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 7
                  local.get 15
                  local.get 19
                  i32.const 3
                  i32.shl
                  i32.add
                  f64.load
                  local.tee 3
                  f64.sub
                  local.tee 11
                  f64.const 0x1p-19 (;=1.90735e-06;)
                  f64.lt
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 3
                  local.get 5
                  f64.sub
                  f64.const 0x1p-19 (;=1.90735e-06;)
                  f64.lt
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 11
                  f64.abs
                  f64.const 0x1p-19 (;=1.90735e-06;)
                  f64.lt
                  br_if 0 (;@7;)
                  local.get 3
                  local.get 2
                  local.get 2
                  local.get 3
                  f64.lt
                  select
                  local.get 3
                  local.get 2
                  local.get 2
                  local.get 3
                  f64.gt
                  select
                  local.get 18
                  select
                  local.tee 6
                  local.get 5
                  f64.sub
                  f64.abs
                  f64.const 0x1p-19 (;=1.90735e-06;)
                  f64.lt
                  local.set 29
                  local.get 6
                  local.set 2
                end
                local.get 19
                i32.const 1
                i32.add
                local.tee 19
                local.get 0
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 16
            i32.const 512
            i32.add
            local.set 23
            block  ;; label = @5
              local.get 1
              i32.const 1
              i32.eq
              br_if 0 (;@5;)
              local.get 14
              i32.load offset=208
              i32.load offset=32
              local.set 0
              local.get 16
              i32.const 0
              i32.store16 offset=468
              local.get 16
              i32.const 0
              i32.store8 offset=473
              local.get 16
              i32.const 16
              i32.add
              local.tee 18
              i32.const 0
              i32.const 448
              memory.fill
              local.get 16
              i32.const 0
              i32.store8 offset=470
              local.get 16
              i32.const 256
              i32.store16 offset=471 align=1
              local.get 16
              i32.const 0
              i32.store offset=464
              local.get 0
              i32.load offset=164
              local.get 0
              f32.load offset=184
              local.get 23
              local.get 18
              local.get 1
              i32.const 2
              i32.shl
              i32.const 1833060
              i32.add
              i32.load
              call_indirect (type 48)
              local.get 16
              i32.load8_u offset=470
              local.tee 0
              i32.eqz
              br_if 0 (;@5;)
              f64.const 0x0p+0 (;=0;)
              f64.const 0x1p+0 (;=1;)
              local.get 14
              i32.load offset=208
              f64.load
              local.tee 7
              local.get 14
              i32.load offset=216
              f64.load
              local.tee 5
              f64.lt
              local.tee 1
              select
              local.set 2
              local.get 5
              local.get 7
              f64.ge
              i32.eqz
              if  ;; label = @6
                i32.const 0
                local.set 19
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 15
                    local.get 19
                    i32.const 3
                    i32.shl
                    i32.add
                    f64.load
                    local.tee 3
                    local.get 7
                    f64.sub
                    f64.const 0x1p-19 (;=1.90735e-06;)
                    f64.lt
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 5
                    local.get 3
                    f64.sub
                    f64.const 0x1p-19 (;=1.90735e-06;)
                    f64.lt
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 7
                    local.get 3
                    f64.sub
                    f64.abs
                    f64.const 0x1p-19 (;=1.90735e-06;)
                    f64.lt
                    br_if 0 (;@8;)
                    local.get 3
                    local.get 2
                    local.get 2
                    local.get 3
                    f64.lt
                    select
                    local.get 3
                    local.get 2
                    local.get 2
                    local.get 3
                    f64.gt
                    select
                    local.get 1
                    select
                    local.tee 4
                    local.get 5
                    f64.sub
                    f64.abs
                    f64.const 0x1p-19 (;=1.90735e-06;)
                    f64.lt
                    local.set 30
                    local.get 4
                    local.set 2
                  end
                  local.get 19
                  i32.const 1
                  i32.add
                  local.tee 19
                  local.get 0
                  i32.ne
                  br_if 0 (;@7;)
                end
                br 1 (;@5;)
              end
              i32.const 0
              local.set 19
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 7
                  local.get 15
                  local.get 19
                  i32.const 3
                  i32.shl
                  i32.add
                  f64.load
                  local.tee 3
                  f64.sub
                  local.tee 11
                  f64.const 0x1p-19 (;=1.90735e-06;)
                  f64.lt
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 3
                  local.get 5
                  f64.sub
                  f64.const 0x1p-19 (;=1.90735e-06;)
                  f64.lt
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 11
                  f64.abs
                  f64.const 0x1p-19 (;=1.90735e-06;)
                  f64.lt
                  br_if 0 (;@7;)
                  local.get 3
                  local.get 2
                  local.get 2
                  local.get 3
                  f64.lt
                  select
                  local.get 3
                  local.get 2
                  local.get 2
                  local.get 3
                  f64.gt
                  select
                  local.get 1
                  select
                  local.tee 4
                  local.get 5
                  f64.sub
                  f64.abs
                  f64.const 0x1p-19 (;=1.90735e-06;)
                  f64.lt
                  local.set 30
                  local.get 4
                  local.set 2
                end
                local.get 19
                i32.const 1
                i32.add
                local.tee 19
                local.get 0
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 14
            i32.const 208
            i32.add
            local.set 31
            local.get 17
            i32.const 208
            i32.add
            local.set 32
            local.get 16
            i32.const 480
            i32.add
            local.set 15
            f64.const -0x1p+0 (;=-1;)
            local.set 7
            i32.const -1
            local.set 0
            i32.const 1
            local.set 18
            local.get 6
            local.set 2
            i32.const 0
            local.set 1
            f64.const 0x0p+0 (;=0;)
            local.set 11
            block  ;; label = @5
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  f64.const 0x0p+0 (;=0;)
                  f64.lt
                  br_if 0 (;@7;)
                  local.get 16
                  i32.const 16
                  i32.add
                  local.get 32
                  local.get 31
                  local.get 18
                  select
                  i32.load
                  i32.load offset=32
                  local.tee 22
                  i32.load offset=164
                  local.get 22
                  f32.load offset=184
                  local.get 6
                  local.get 4
                  local.get 18
                  select
                  local.get 22
                  i32.load offset=196
                  i32.const 2
                  i32.shl
                  i32.const 1833100
                  i32.add
                  i32.load
                  call_indirect (type 27)
                  local.get 16
                  f64.load offset=24
                  local.get 15
                  f64.load offset=8
                  local.tee 9
                  f64.sub
                  local.set 3
                  local.get 16
                  f64.load offset=16
                  local.get 15
                  f64.load
                  local.tee 8
                  f64.sub
                  local.set 5
                  local.get 15
                  f64.load offset=16
                  local.set 12
                  block  ;; label = @8
                    local.get 26
                    local.get 28
                    local.get 18
                    select
                    i32.const 1
                    i32.ne
                    if  ;; label = @9
                      local.get 12
                      local.get 8
                      f64.sub
                      local.set 8
                      local.get 15
                      f64.load offset=24
                      local.get 9
                      f64.sub
                      local.set 9
                      br 1 (;@8;)
                    end
                    local.get 5
                    local.get 5
                    f64.mul
                    local.get 3
                    local.get 3
                    f64.mul
                    f64.add
                    local.tee 13
                    local.get 13
                    f64.add
                    local.get 12
                    local.get 8
                    f64.sub
                    local.tee 8
                    local.get 8
                    f64.mul
                    local.get 15
                    f64.load offset=24
                    local.get 9
                    f64.sub
                    local.tee 9
                    local.get 9
                    f64.mul
                    f64.add
                    f64.lt
                    br_if 1 (;@7;)
                  end
                  local.get 5
                  local.get 8
                  f64.mul
                  f64.const 0x0p+0 (;=0;)
                  f64.lt
                  br_if 0 (;@7;)
                  local.get 3
                  local.get 9
                  f64.mul
                  f64.const 0x0p+0 (;=0;)
                  f64.lt
                  br_if 0 (;@7;)
                  local.get 5
                  f64x2.splat
                  local.get 8
                  f64x2.replace_lane 1
                  local.tee 37
                  local.get 37
                  f64x2.mul
                  local.get 3
                  f64x2.splat
                  local.get 9
                  f64x2.replace_lane 1
                  local.tee 37
                  local.get 37
                  f64x2.mul
                  f64x2.add
                  f64x2.sqrt
                  local.tee 37
                  f64x2.extract_lane 0
                  local.tee 8
                  local.get 37
                  f64x2.extract_lane 1
                  local.tee 9
                  f64.gt
                  local.tee 22
                  local.get 30
                  i32.and
                  local.get 29
                  i32.and
                  if  ;; label = @8
                    i32.const 1
                    local.set 33
                    local.get 2
                    local.set 7
                    local.get 1
                    local.set 0
                    local.get 5
                    local.set 11
                    local.get 3
                    local.set 10
                    br 3 (;@5;)
                  end
                  block  ;; label = @8
                    local.get 8
                    local.get 9
                    f64.sub
                    f64.abs
                    local.get 28
                    local.get 26
                    local.get 18
                    select
                    local.tee 24
                    i32.const 0
                    i32.lt_s
                    if (result v128)  ;; label = @9
                      v128.const i32x4 0x00000000 0xfff00000 0x00000000 0xfff00000
                    else
                      local.get 27
                      local.get 25
                      local.get 18
                      select
                      local.set 34
                      block  ;; label = @10
                        local.get 24
                        i32.eqz
                        if  ;; label = @11
                          v128.const i32x4 0x00000000 0x7ff00000 0x00000000 0x7ff00000
                          local.set 37
                          v128.const i32x4 0x00000000 0xfff00000 0x00000000 0xfff00000
                          local.set 38
                          i32.const 0
                          local.set 15
                          br 1 (;@10;)
                        end
                        local.get 24
                        i32.const 1
                        i32.add
                        i32.const -2
                        i32.and
                        local.set 35
                        v128.const i32x4 0x00000000 0x7ff00000 0x00000000 0x7ff00000
                        local.set 37
                        v128.const i32x4 0x00000000 0xfff00000 0x00000000 0xfff00000
                        local.set 38
                        i32.const 0
                        local.set 15
                        i32.const 0
                        local.set 19
                        loop  ;; label = @11
                          local.get 38
                          local.get 34
                          local.get 15
                          i32.const 4
                          i32.shl
                          i32.add
                          local.tee 36
                          v128.load align=8
                          local.tee 39
                          f64x2.pmax
                          local.get 36
                          v128.load offset=16 align=8
                          local.tee 40
                          f64x2.pmax
                          local.set 38
                          local.get 37
                          local.get 39
                          f64x2.pmin
                          local.get 40
                          f64x2.pmin
                          local.set 37
                          local.get 15
                          i32.const 2
                          i32.add
                          local.set 15
                          local.get 19
                          i32.const 2
                          i32.add
                          local.tee 19
                          local.get 35
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 24
                      i32.const 1
                      i32.and
                      i32.eqz
                      if  ;; label = @10
                        local.get 38
                        local.get 34
                        local.get 15
                        i32.const 4
                        i32.shl
                        i32.add
                        v128.load align=8
                        local.tee 39
                        f64x2.pmax
                        local.set 38
                        local.get 37
                        local.get 39
                        f64x2.pmin
                        local.set 37
                      end
                      local.get 38
                      local.get 37
                      f64x2.sub
                    end
                    local.tee 37
                    f64x2.extract_lane 1
                    local.tee 8
                    local.get 37
                    f64x2.extract_lane 0
                    local.tee 9
                    local.get 8
                    local.get 9
                    f64.gt
                    select
                    f64.div
                    local.tee 8
                    f64.const 0x1.0624dd2f1a9fcp-8 (;=0.004;)
                    f64.lt
                    i32.const -1
                    i32.xor
                    local.get 8
                    f64.const 0x1.0624dd2f1a9fcp-10 (;=0.001;)
                    f64.gt
                    local.tee 15
                    i32.const -1
                    i32.xor
                    i32.or
                    local.get 21
                    i32.or
                    i32.const 1
                    i32.and
                    br_if 0 (;@8;)
                    local.get 17
                    i32.load8_u offset=160
                    i32.const 1
                    i32.and
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 14
                    i32.load8_u offset=160
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 17
                    f64.load
                    local.get 17
                    f64.load offset=64
                    f64.eq
                    if  ;; label = @9
                      local.get 17
                      f64.load offset=8
                      local.get 17
                      f64.load offset=72
                      f64.eq
                      br_if 1 (;@8;)
                    end
                    local.get 16
                    local.get 14
                    local.get 14
                    i32.load offset=208
                    i32.load offset=32
                    i32.load offset=196
                    local.tee 19
                    local.get 19
                    i32.const 1
                    i32.add
                    i32.const 2
                    i32.shr_u
                    i32.sub
                    i32.const 4
                    i32.shl
                    i32.add
                    v128.load align=8
                    local.get 14
                    v128.load align=8
                    f64x2.sub
                    v128.store
                    local.get 14
                    local.get 16
                    local.get 17
                    i32.const 1
                    call $fn_2306
                    local.tee 19
                    i32.const 0
                    i32.lt_s
                    br_if 0 (;@8;)
                    local.get 14
                    local.get 16
                    local.get 17
                    i32.const 0
                    call $fn_2306
                    local.get 19
                    i32.ne
                    br_if 1 (;@7;)
                  end
                  local.get 15
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 21
                  i32.const 0
                  local.set 21
                  br_if 0 (;@7;)
                  i32.const 1
                  local.set 21
                  local.get 3
                  local.set 10
                  local.get 5
                  local.set 11
                  local.get 1
                  local.set 0
                  local.get 2
                  local.set 7
                  local.get 22
                  local.set 33
                end
                i32.const 1
                local.set 1
                local.get 18
                i32.const 0
                local.set 18
                local.get 4
                local.set 2
                local.get 23
                local.set 15
                br_if 0 (;@6;)
              end
              local.get 21
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 31
            local.get 32
            local.get 0
            select
            i32.load
            local.tee 15
            i32.load offset=32
            local.tee 1
            i32.load offset=196
            local.set 18
            local.get 16
            i32.const 16
            i32.add
            local.get 1
            i32.load offset=164
            local.get 1
            f32.load offset=184
            local.get 15
            f64.load
            local.tee 2
            local.get 7
            local.get 2
            f64.sub
            f64.const 0x1p-1 (;=0.5;)
            f64.mul
            f64.add
            local.get 18
            i32.const 2
            i32.shl
            i32.const 1833100
            i32.add
            i32.load
            call_indirect (type 27)
            f64.const 0x0p+0 (;=0;)
            local.get 10
            local.get 16
            f64.load offset=16
            local.get 25
            local.get 27
            local.get 0
            select
            local.tee 1
            f64.load
            f64.sub
            f64.mul
            local.tee 2
            local.get 11
            local.get 16
            f64.load offset=24
            local.get 1
            f64.load offset=8
            f64.sub
            f64.mul
            local.tee 4
            f64.sub
            local.get 2
            f32.demote_f64
            local.get 4
            f32.demote_f64
            call $fn_517
            select
            local.tee 2
            f64.const 0x0p+0 (;=0;)
            f64.eq
            br_if 0 (;@4;)
            local.get 0
            i32.eqz
            local.get 33
            local.get 2
            f64.const 0x0p+0 (;=0;)
            f64.lt
            i32.xor
            i32.xor
            br 1 (;@3;)
          end
          global.get 0
          i32.const -64
          i32.add
          local.tee 0
          global.set 0
          local.get 17
          i32.load8_u offset=161
          i32.const 1
          i32.eq
          if (result i32)  ;; label = @4
            local.get 17
            i32.const 128
            i32.add
          else
            local.get 0
            local.get 17
            v128.load offset=80 align=8
            local.get 17
            v128.load offset=64 align=8
            f64x2.sub
            v128.store offset=32
            local.get 0
            i32.const 32
            i32.add
          end
          local.set 1
          block (result i32)  ;; label = @4
            local.get 14
            i32.load8_u offset=161
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 14
              f64.load offset=128
              local.set 2
              local.get 14
              i32.const 128
              i32.add
              br 1 (;@4;)
            end
            local.get 0
            local.get 14
            v128.load offset=80 align=8
            local.get 14
            v128.load offset=64 align=8
            f64x2.sub
            local.tee 37
            v128.store offset=48
            local.get 37
            f64x2.extract_lane 0
            local.set 2
            local.get 0
            i32.const 48
            i32.add
          end
          local.set 15
          block (result i32)  ;; label = @4
            local.get 17
            local.get 14
            f64.const 0x0p+0 (;=0;)
            local.get 1
            f64.load
            local.get 15
            f64.load offset=8
            f64.mul
            local.tee 4
            local.get 1
            f64.load offset=8
            local.get 2
            f64.mul
            local.tee 2
            f64.sub
            local.get 4
            f32.demote_f64
            local.get 2
            f32.demote_f64
            call $fn_517
            select
            local.tee 2
            call $fn_4268
            if  ;; label = @5
              local.get 2
              f64.const 0x0p+0 (;=0;)
              f64.lt
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 17
              i32.load offset=212
              local.get 14
              i32.load offset=212
              call $fn_615
              br_if 0 (;@5;)
              local.get 17
              local.get 14
              local.get 0
              i32.const 31
              i32.add
              call $fn_4267
              if  ;; label = @6
                local.get 0
                i32.load8_u offset=31
                br 2 (;@4;)
              end
              local.get 14
              local.get 17
              local.get 0
              i32.const 31
              i32.add
              call $fn_4267
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.load8_u offset=31
              i32.const 1
              i32.xor
              br 1 (;@4;)
            end
            local.get 17
            local.get 14
            local.get 0
            i32.const 31
            i32.add
            call $fn_4266
            if  ;; label = @5
              local.get 0
              i32.load8_u offset=31
              br 1 (;@4;)
            end
            local.get 14
            local.get 17
            local.get 0
            i32.const 31
            i32.add
            call $fn_4266
            if  ;; label = @5
              local.get 0
              i32.load8_u offset=31
              i32.const 1
              i32.xor
              br 1 (;@4;)
            end
            local.get 0
            i32.const 8
            i32.add
            local.tee 15
            local.get 17
            i32.load offset=208
            local.tee 18
            i32.load offset=32
            local.tee 1
            i32.load offset=164
            local.get 1
            f32.load offset=184
            local.get 18
            f64.load
            local.get 17
            i32.load offset=212
            f64.load
            f64.add
            f64.const 0x1p-1 (;=0.5;)
            f64.mul
            local.get 1
            i32.load offset=196
            i32.const 2
            i32.shl
            i32.const 1833100
            i32.add
            i32.load
            call_indirect (type 27)
            local.get 17
            f64.load offset=64
            local.set 2
            local.get 17
            f64.load offset=72
            local.set 4
            local.get 0
            f64.load offset=8
            local.set 6
            local.get 0
            f64.load offset=16
            local.set 3
            local.get 15
            local.get 14
            i32.load offset=208
            local.tee 15
            i32.load offset=32
            local.tee 1
            i32.load offset=164
            local.get 1
            f32.load offset=184
            local.get 15
            f64.load
            local.get 14
            i32.load offset=212
            f64.load
            f64.add
            f64.const 0x1p-1 (;=0.5;)
            f64.mul
            local.get 1
            i32.load offset=196
            i32.const 2
            i32.shl
            i32.const 1833100
            i32.add
            i32.load
            call_indirect (type 27)
            f64.const 0x0p+0 (;=0;)
            local.get 6
            local.get 2
            f64.sub
            local.get 0
            f64.load offset=16
            local.get 14
            f64.load offset=72
            f64.sub
            f64.mul
            local.tee 2
            local.get 3
            local.get 4
            f64.sub
            local.get 0
            f64.load offset=8
            local.get 14
            f64.load offset=64
            f64.sub
            f64.mul
            local.tee 4
            f64.sub
            local.get 2
            f32.demote_f64
            local.get 4
            f32.demote_f64
            call $fn_517
            select
            local.tee 2
            f64.const 0x0p+0 (;=0;)
            f64.eq
            if  ;; label = @5
              local.get 17
              i32.const 1
              i32.store8 offset=226
              local.get 14
              i32.const 1
              i32.store8 offset=226
              i32.const 1
              br 1 (;@4;)
            end
            local.get 2
            f64.const 0x0p+0 (;=0;)
            f64.lt
          end
          local.get 0
          i32.const -64
          i32.sub
          global.set 0
          i32.const 1
          i32.and
        end
        local.get 16
        i32.const 544
        i32.add
        global.set 0
        i32.const 1
        i32.and
        local.set 14
        br 1 (;@1;)
      end
      local.get 0
      i32.const 1
      i32.store8 offset=226
      local.get 1
      i32.const 1
      i32.store8 offset=226
      i32.const -1
      local.set 14
    end
    local.get 20
    i32.const 32
    i32.add
    global.set 0
    local.get 14)
  ;; Function 2943
  ;; Public source: SkOpAngle::computeSector() | src/pathops/SkOpAngle.cpp | match: exact
  (func $fn_2943 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 f64 f64)
    block (result i32)  ;; label = @1
      local.get 0
      i32.load8_u offset=228
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.load8_u offset=226
        i32.const 1
        i32.xor
        br 1 (;@1;)
      end
      local.get 0
      i32.const 1
      i32.store8 offset=228
      local.get 0
      i32.load offset=208
      local.tee 5
      f64.load
      local.tee 8
      local.get 0
      i32.load offset=212
      local.tee 3
      f64.load
      local.tee 7
      f64.lt
      local.set 4
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 4
              local.get 7
              f64.const 0x1p+0 (;=1;)
              f64.eq
              i32.and
              i32.eqz
              if  ;; label = @6
                local.get 5
                i32.load offset=32
                local.set 6
                local.get 4
                i32.eqz
                br_if 1 (;@5;)
                local.get 3
                local.set 2
                loop  ;; label = @7
                  local.get 2
                  i32.load offset=32
                  local.set 1
                  loop  ;; label = @8
                    local.get 1
                    f64.load
                    local.set 7
                    block  ;; label = @9
                      local.get 1
                      local.get 2
                      i32.eq
                      br_if 0 (;@9;)
                      local.get 1
                      i32.load offset=32
                      local.get 6
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 7
                      local.get 2
                      f64.load
                      f64.sub
                      f64.abs
                      f64.const 0x1p-23 (;=1.19209e-07;)
                      f64.lt
                      br_if 6 (;@3;)
                    end
                    local.get 7
                    f64.const 0x1p+0 (;=1;)
                    f64.ne
                    if  ;; label = @9
                      local.get 1
                      i32.load offset=64
                      local.tee 1
                      br_if 1 (;@8;)
                    end
                  end
                  local.get 2
                  f64.load
                  f64.const 0x1p+0 (;=1;)
                  f64.eq
                  if  ;; label = @8
                    i32.const 0
                    local.set 2
                    br 5 (;@3;)
                  end
                  local.get 2
                  i32.load offset=64
                  local.tee 2
                  br_if 0 (;@7;)
                end
                br 2 (;@4;)
              end
              local.get 0
              i32.const 1
              i32.store8 offset=226
              i32.const 0
              br 4 (;@1;)
            end
            local.get 3
            local.set 2
            loop  ;; label = @5
              local.get 2
              i32.load offset=32
              local.set 1
              loop  ;; label = @6
                local.get 1
                f64.load
                local.set 7
                block  ;; label = @7
                  local.get 1
                  local.get 2
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 1
                  i32.load offset=32
                  local.get 6
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 7
                  local.get 2
                  f64.load
                  f64.sub
                  f64.abs
                  f64.const 0x1p-23 (;=1.19209e-07;)
                  f64.lt
                  br_if 4 (;@3;)
                end
                local.get 7
                f64.const 0x1p+0 (;=1;)
                f64.ne
                if  ;; label = @7
                  local.get 1
                  i32.load offset=64
                  local.tee 1
                  br_if 1 (;@6;)
                end
              end
              local.get 2
              i32.load offset=44
              local.tee 2
              br_if 0 (;@5;)
            end
          end
          i32.const 0
          local.set 2
          i32.const 1
          br 1 (;@2;)
        end
        local.get 2
        i32.eqz
      end
      local.set 1
      block  ;; label = @2
        block  ;; label = @3
          local.get 5
          block (result i32)  ;; label = @4
            local.get 4
            if  ;; label = @5
              local.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                i32.load offset=44
                br 2 (;@4;)
              end
              local.get 3
              i32.load offset=32
              br 1 (;@4;)
            end
            local.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              i32.load offset=64
              br 1 (;@4;)
            end
            local.get 3
            i32.load offset=32
            i32.const 96
            i32.add
          end
          local.tee 1
          i32.eq
          br_if 0 (;@3;)
          local.get 2
          local.get 3
          i32.eq
          br_if 0 (;@3;)
          local.get 1
          local.get 3
          i32.ne
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 1
        i32.store8 offset=226
        i32.const 0
        br 1 (;@1;)
      end
      local.get 4
      local.get 8
      local.get 1
      f64.load
      f64.lt
      i32.eqz
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.const 1
        i32.store8 offset=226
        i32.const 0
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      i32.store offset=216
      local.get 0
      local.get 1
      i32.store offset=212
      local.get 0
      call $fn_4270
      local.get 0
      call $fn_4269
      local.get 0
      local.get 3
      i32.store offset=212
      local.get 0
      i32.load8_u offset=226
      i32.const 1
      i32.xor
    end
    i32.const 1
    i32.and)
  ;; Function 2944
  ;; Public source: SkPathWriter::update(SkOpPtT const*) | src/pathops/SkPathWriter.cpp | match: close
  (func $fn_2944 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=844
      local.tee 4
      i32.eqz
      if  ;; label = @2
        local.get 3
        local.get 1
        i32.load offset=848
        i64.load offset=8
        local.tee 6
        i64.store
        local.get 3
        local.get 6
        i64.store offset=24
        local.get 1
        i32.const 408
        i32.add
        local.get 3
        call $fn_463
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=840
      local.tee 5
      local.get 4
      i32.eq
      br_if 0 (;@1;)
      local.get 5
      if  ;; label = @2
        local.get 5
        local.get 4
        call $fn_615
        br_if 1 (;@1;)
      end
      local.get 1
      i32.const 408
      i32.add
      local.set 4
      local.get 1
      i32.load offset=712
      i32.eqz
      if  ;; label = @2
        local.get 3
        local.get 1
        i32.load offset=848
        i64.load offset=8
        local.tee 6
        i64.store offset=16
        local.get 3
        local.get 6
        i64.store offset=24
        local.get 4
        local.get 3
        i32.const 16
        i32.add
        call $fn_463
      end
      local.get 3
      local.get 1
      i32.load offset=844
      i64.load offset=8
      local.tee 6
      i64.store offset=8
      local.get 3
      local.get 6
      i64.store offset=24
      local.get 4
      local.get 3
      i32.const 8
      i32.add
      call $fn_325
      drop
    end
    local.get 0
    local.get 2
    i64.load offset=8
    local.tee 6
    i64.store align=4
    block  ;; label = @1
      local.get 1
      i32.load offset=848
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      f32.load offset=8
      local.get 6
      i32.wrap_i64
      f32.reinterpret_i32
      f32.eq
      if  ;; label = @2
        local.get 4
        f32.load offset=12
        local.get 6
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        f32.reinterpret_i32
        f32.eq
        br_if 1 (;@1;)
      end
      local.get 4
      local.get 2
      call $fn_615
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.load offset=848
      i64.load offset=8
      i64.store align=4
    end
    local.get 1
    local.get 2
    i32.store offset=840
    local.get 1
    local.get 2
    i32.store offset=844
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 2945
  ;; Public source: SkOpSpan::setOppSum(int) | src/pathops/SkOpSpan.cpp | match: exact
  (func $fn_2945 (type 2) (param i32 i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=72
      local.tee 2
      i32.const -2147483647
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=32
      i32.load offset=152
      i32.load
      i32.const 1
      i32.store8 offset=17
      return
    end
    local.get 0
    local.get 1
    i32.store offset=72)
  ;; Function 2946
  ;; Public source: SkOpPtT::contains(SkOpSegment const*) const | src/pathops/SkOpSpan.cpp | match: exact
  (func $fn_2946 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    local.get 0
    i32.load offset=20
    local.tee 2
    i32.ne
    if  ;; label = @1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load offset=16
          i32.load offset=32
          local.get 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          i32.load8_u offset=24
          i32.const 1
          i32.eq
          br_if 0 (;@3;)
          local.get 2
          return
        end
        local.get 2
        i32.load offset=20
        local.tee 2
        local.get 0
        i32.ne
        br_if 0 (;@2;)
      end
    end
    i32.const 0)
  ;; Function 2947
  ;; Public source: fcubic_xy_at_t(SkPoint const*, float, double) | src/pathops/SkOpSegment.cpp (shared by several files) | match: exact
  ;; Initial table slot: 6385, 6425, 6441
  (func $fn_2947 (type 27) (param i32 i32 f32 f64)
    (local i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get 1
    v128.load64_zero align=4
    f64x2.promote_low_f32x4
    v128.store offset=16
    local.get 4
    local.get 1
    i32.const 8
    i32.add
    v128.load64_zero align=4
    f64x2.promote_low_f32x4
    v128.store offset=32
    local.get 4
    local.get 1
    i32.const 16
    i32.add
    v128.load64_zero align=4
    f64x2.promote_low_f32x4
    v128.store offset=48
    local.get 4
    local.get 1
    i32.const 24
    i32.add
    v128.load64_zero align=4
    f64x2.promote_low_f32x4
    v128.store offset=64
    local.get 4
    local.get 4
    i32.const 16
    i32.add
    local.get 3
    call $fn_659
    local.get 0
    local.get 4
    f64.load
    f32.demote_f64
    f32.store
    local.get 0
    local.get 4
    f64.load offset=8
    f32.demote_f64
    f32.store offset=4
    local.get 4
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 2948
  ;; Public source: fconic_xy_at_t(SkPoint const*, float, double) | src/pathops/SkOpSegment.cpp (shared by several files) | match: exact
  ;; Initial table slot: 6384, 6424, 6440
  (func $fn_2948 (type 27) (param i32 i32 f32 f64)
    (local i32 v128)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get 1
    v128.load64_zero align=4
    f64x2.promote_low_f32x4
    v128.store offset=16
    local.get 4
    local.get 1
    i32.const 8
    i32.add
    v128.load64_zero align=4
    f64x2.promote_low_f32x4
    v128.store offset=32
    local.get 1
    i32.const 16
    i32.add
    v128.load64_zero align=4
    local.set 5
    local.get 4
    local.get 2
    f32.store offset=64
    local.get 4
    local.get 5
    f64x2.promote_low_f32x4
    v128.store offset=48
    local.get 4
    local.get 4
    i32.const 16
    i32.add
    local.get 3
    call $fn_845
    local.get 0
    local.get 4
    f64.load
    f32.demote_f64
    f32.store
    local.get 0
    local.get 4
    f64.load offset=8
    f32.demote_f64
    f32.store offset=4
    local.get 4
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 2949
  ;; Public source: fquad_xy_at_t(SkPoint const*, float, double) | src/pathops/SkOpSegment.cpp (shared by several files) | match: exact
  ;; Initial table slot: 6383, 6423, 6439
  (func $fn_2949 (type 27) (param i32 i32 f32 f64)
    (local i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 4
    global.set 0
    local.get 4
    local.get 1
    v128.load64_zero align=4
    f64x2.promote_low_f32x4
    v128.store offset=16
    local.get 4
    local.get 1
    i32.const 8
    i32.add
    v128.load64_zero align=4
    f64x2.promote_low_f32x4
    v128.store offset=32
    local.get 4
    local.get 1
    i32.const 16
    i32.add
    v128.load64_zero align=4
    f64x2.promote_low_f32x4
    v128.store offset=48
    local.get 4
    local.get 4
    i32.const 16
    i32.add
    local.get 3
    call $fn_844
    local.get 0
    local.get 4
    f64.load
    f32.demote_f64
    f32.store
    local.get 0
    local.get 4
    f64.load offset=8
    f32.demote_f64
    f32.store offset=4
    local.get 4
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 2950
  ;; Public source: fline_xy_at_t(SkPoint const*, float, double) | src/pathops/SkOpSegment.cpp (shared by several files) | match: exact
  ;; Initial table slot: 6382, 6422, 6438
  (func $fn_2950 (type 27) (param i32 i32 f32 f64)
    (local i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get 1
    v128.load64_zero align=4
    f64x2.promote_low_f32x4
    v128.store offset=16
    local.get 4
    local.get 1
    i32.const 8
    i32.add
    v128.load64_zero align=4
    f64x2.promote_low_f32x4
    v128.store offset=32
    local.get 4
    local.get 4
    i32.const 16
    i32.add
    local.get 3
    call $fn_1083
    local.get 0
    local.get 4
    f64.load
    f32.demote_f64
    f32.store
    local.get 0
    local.get 4
    f64.load offset=8
    f32.demote_f64
    f32.store offset=4
    local.get 4
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 2951
  ;; Public source: cubic_intersect_ray(SkPoint const*, float, SkDLine const&, SkIntersections*) | src/pathops/SkOpAngle.cpp (shared by several files) | match: exact
  ;; Initial table slot: 6365, 6393, 6409
  (func $fn_2951 (type 48) (param i32 f32 i32 i32)
    (local i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 4
    global.set 0
    local.get 4
    local.get 0
    v128.load64_zero align=4
    f64x2.promote_low_f32x4
    v128.store
    local.get 4
    local.get 0
    i32.const 8
    i32.add
    v128.load64_zero align=4
    f64x2.promote_low_f32x4
    v128.store offset=16
    local.get 4
    local.get 0
    i32.const 16
    i32.add
    v128.load64_zero align=4
    f64x2.promote_low_f32x4
    v128.store offset=32
    local.get 4
    local.get 0
    i32.const 24
    i32.add
    v128.load64_zero align=4
    f64x2.promote_low_f32x4
    v128.store offset=48
    local.get 3
    local.get 4
    local.get 2
    call $fn_2970
    drop
    local.get 4
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 2952
  ;; Public source: conic_intersect_ray(SkPoint const*, float, SkDLine const&, SkIntersections*) | src/pathops/SkOpAngle.cpp (shared by several files) | match: exact
  ;; Initial table slot: 6364, 6392, 6408
  (func $fn_2952 (type 48) (param i32 f32 i32 i32)
    (local i32 v128)
    global.get 0
    i32.const -64
    i32.add
    local.tee 4
    global.set 0
    local.get 4
    local.get 0
    v128.load64_zero align=4
    f64x2.promote_low_f32x4
    v128.store
    local.get 4
    local.get 0
    i32.const 8
    i32.add
    v128.load64_zero align=4
    f64x2.promote_low_f32x4
    v128.store offset=16
    local.get 0
    i32.const 16
    i32.add
    v128.load64_zero align=4
    local.set 5
    local.get 4
    local.get 1
    f32.store offset=48
    local.get 4
    local.get 5
    f64x2.promote_low_f32x4
    v128.store offset=32
    local.get 3
    local.get 4
    local.get 2
    call $fn_2983
    drop
    local.get 4
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 2953
  ;; Public source: quad_intersect_ray(SkPoint const*, float, SkDLine const&, SkIntersections*) | src/pathops/SkOpAngle.cpp (shared by several files) | match: exact
  ;; Initial table slot: 6363, 6391, 6407
  (func $fn_2953 (type 48) (param i32 f32 i32 i32)
    (local i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get 0
    v128.load64_zero align=4
    f64x2.promote_low_f32x4
    v128.store
    local.get 4
    local.get 0
    i32.const 8
    i32.add
    v128.load64_zero align=4
    f64x2.promote_low_f32x4
    v128.store offset=16
    local.get 4
    local.get 0
    i32.const 16
    i32.add
    v128.load64_zero align=4
    f64x2.promote_low_f32x4
    v128.store offset=32
    local.get 3
    local.get 4
    local.get 2
    call $fn_2974
    drop
    local.get 4
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 2954
  ;; Public source: line_intersect_ray(SkPoint const*, float, SkDLine const&, SkIntersections*) | src/pathops/SkOpAngle.cpp (shared by several files) | match: exact
  ;; Initial table slot: 6362, 6390, 6406
  (func $fn_2954 (type 48) (param i32 f32 i32 i32)
    (local i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get 0
    v128.load64_zero align=4
    f64x2.promote_low_f32x4
    v128.store
    local.get 4
    local.get 0
    i32.const 8
    i32.add
    v128.load64_zero align=4
    f64x2.promote_low_f32x4
    v128.store offset=16
    local.get 3
    local.get 4
    local.get 2
    call $fn_2977
    local.get 4
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 2955
  ;; Public source: SkOpCoincidence::markCollapsed(SkOpPtT*) | src/pathops/SkOpCoincidence.cpp | match: exact
  (func $fn_2955 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    call $fn_4293
    local.get 0
    i32.const 4
    i32.add
    local.get 1
    call $fn_4293)
  ;; Function 2956
  ;; Public source: SkOpCoincidence::findOverlaps(SkOpCoincidence*) const | src/pathops/SkOpCoincidence.cpp | match: exact
  (func $fn_2956 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f64 f64 f64 f64 f64)
    local.get 1
    i64.const 0
    i64.store align=4
    i32.const 1
    local.set 14
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 8
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 8
        i32.load offset=4
        i32.load offset=16
        i32.load offset=32
        local.set 11
        local.get 8
        i32.load offset=12
        i32.load offset=16
        i32.load offset=32
        local.set 12
        local.get 8
        i32.load
        local.tee 0
        i32.eqz
        br_if 1 (;@1;)
        block  ;; label = @3
          loop  ;; label = @4
            block  ;; label = @5
              local.get 11
              local.get 0
              i32.load offset=4
              local.tee 10
              i32.load offset=16
              i32.load offset=32
              local.tee 6
              i32.eq
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=12
              i32.load offset=16
              i32.load offset=32
              local.set 13
              block  ;; label = @6
                block  ;; label = @7
                  local.get 6
                  local.get 12
                  i32.ne
                  br_if 0 (;@7;)
                  block (result i32)  ;; label = @8
                    local.get 8
                    i32.load offset=12
                    local.tee 9
                    f64.load
                    local.tee 16
                    local.get 10
                    f64.load
                    local.tee 18
                    local.get 0
                    i32.load offset=8
                    local.tee 4
                    f64.load
                    local.tee 19
                    local.get 18
                    local.get 19
                    f64.lt
                    local.tee 2
                    select
                    local.tee 15
                    f64.sub
                    local.get 8
                    i32.load offset=16
                    local.tee 5
                    f64.load
                    local.tee 17
                    local.get 15
                    f64.sub
                    f64.mul
                    f64.const 0x0p+0 (;=0;)
                    f64.le
                    if  ;; label = @9
                      local.get 10
                      local.get 4
                      local.get 2
                      select
                      br 1 (;@8;)
                    end
                    local.get 9
                    local.get 5
                    local.get 16
                    local.get 17
                    f64.lt
                    local.tee 3
                    select
                    i32.const 0
                    local.get 18
                    local.get 16
                    local.get 17
                    local.get 3
                    select
                    local.tee 15
                    f64.sub
                    local.get 19
                    local.get 15
                    f64.sub
                    f64.mul
                    f64.const 0x0p+0 (;=0;)
                    f64.le
                    select
                  end
                  local.set 7
                  local.get 16
                  local.get 4
                  local.get 10
                  local.get 2
                  select
                  local.tee 2
                  f64.load
                  local.tee 15
                  f64.sub
                  local.get 17
                  local.get 15
                  f64.sub
                  f64.mul
                  f64.const 0x0p+0 (;=0;)
                  f64.le
                  i32.eqz
                  if  ;; label = @8
                    local.get 5
                    local.get 9
                    local.get 16
                    local.get 17
                    f64.lt
                    select
                    local.tee 3
                    i32.const 0
                    local.get 18
                    local.get 3
                    f64.load
                    local.tee 15
                    f64.sub
                    local.get 19
                    local.get 15
                    f64.sub
                    f64.mul
                    f64.const 0x0p+0 (;=0;)
                    f64.le
                    select
                    local.set 2
                  end
                  local.get 2
                  local.get 7
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 7
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  br_if 1 (;@6;)
                end
                block  ;; label = @7
                  local.get 11
                  local.get 13
                  i32.ne
                  br_if 0 (;@7;)
                  block (result i32)  ;; label = @8
                    local.get 8
                    i32.load offset=4
                    local.tee 10
                    f64.load
                    local.tee 16
                    local.get 0
                    i32.load offset=12
                    local.tee 9
                    f64.load
                    local.tee 18
                    local.get 0
                    i32.load offset=16
                    local.tee 4
                    f64.load
                    local.tee 19
                    local.get 18
                    local.get 19
                    f64.lt
                    local.tee 2
                    select
                    local.tee 15
                    f64.sub
                    local.get 8
                    i32.load offset=8
                    local.tee 5
                    f64.load
                    local.tee 17
                    local.get 15
                    f64.sub
                    f64.mul
                    f64.const 0x0p+0 (;=0;)
                    f64.le
                    if  ;; label = @9
                      local.get 9
                      local.get 4
                      local.get 2
                      select
                      br 1 (;@8;)
                    end
                    local.get 10
                    local.get 5
                    local.get 16
                    local.get 17
                    f64.lt
                    local.tee 3
                    select
                    i32.const 0
                    local.get 18
                    local.get 16
                    local.get 17
                    local.get 3
                    select
                    local.tee 15
                    f64.sub
                    local.get 19
                    local.get 15
                    f64.sub
                    f64.mul
                    f64.const 0x0p+0 (;=0;)
                    f64.le
                    select
                  end
                  local.set 7
                  local.get 16
                  local.get 4
                  local.get 9
                  local.get 2
                  select
                  local.tee 2
                  f64.load
                  local.tee 15
                  f64.sub
                  local.get 17
                  local.get 15
                  f64.sub
                  f64.mul
                  f64.const 0x0p+0 (;=0;)
                  f64.le
                  i32.eqz
                  if  ;; label = @8
                    local.get 5
                    local.get 10
                    local.get 16
                    local.get 17
                    f64.lt
                    select
                    local.tee 3
                    i32.const 0
                    local.get 18
                    local.get 3
                    f64.load
                    local.tee 15
                    f64.sub
                    local.get 19
                    local.get 15
                    f64.sub
                    f64.mul
                    f64.const 0x0p+0 (;=0;)
                    f64.le
                    select
                    local.set 2
                  end
                  local.get 2
                  local.get 7
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 7
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  br_if 1 (;@6;)
                end
                local.get 12
                local.get 13
                i32.ne
                br_if 1 (;@5;)
                block (result i32)  ;; label = @7
                  local.get 8
                  i32.load offset=12
                  local.tee 10
                  f64.load
                  local.tee 16
                  local.get 0
                  i32.load offset=12
                  local.tee 9
                  f64.load
                  local.tee 18
                  local.get 0
                  i32.load offset=16
                  local.tee 4
                  f64.load
                  local.tee 19
                  local.get 18
                  local.get 19
                  f64.lt
                  local.tee 2
                  select
                  local.tee 15
                  f64.sub
                  local.get 8
                  i32.load offset=16
                  local.tee 5
                  f64.load
                  local.tee 17
                  local.get 15
                  f64.sub
                  f64.mul
                  f64.const 0x0p+0 (;=0;)
                  f64.le
                  if  ;; label = @8
                    local.get 9
                    local.get 4
                    local.get 2
                    select
                    br 1 (;@7;)
                  end
                  local.get 10
                  local.get 5
                  local.get 16
                  local.get 17
                  f64.lt
                  local.tee 3
                  select
                  i32.const 0
                  local.get 18
                  local.get 16
                  local.get 17
                  local.get 3
                  select
                  local.tee 15
                  f64.sub
                  local.get 19
                  local.get 15
                  f64.sub
                  f64.mul
                  f64.const 0x0p+0 (;=0;)
                  f64.le
                  select
                end
                local.set 7
                local.get 16
                local.get 4
                local.get 9
                local.get 2
                select
                local.tee 2
                f64.load
                local.tee 15
                f64.sub
                local.get 17
                local.get 15
                f64.sub
                f64.mul
                f64.const 0x0p+0 (;=0;)
                f64.le
                i32.eqz
                if  ;; label = @7
                  local.get 5
                  local.get 10
                  local.get 16
                  local.get 17
                  f64.lt
                  select
                  local.tee 3
                  i32.const 0
                  local.get 18
                  local.get 3
                  f64.load
                  local.tee 15
                  f64.sub
                  local.get 19
                  local.get 15
                  f64.sub
                  f64.mul
                  f64.const 0x0p+0 (;=0;)
                  f64.le
                  select
                  local.set 2
                end
                local.get 2
                local.get 7
                i32.eq
                br_if 1 (;@5;)
                local.get 7
                i32.eqz
                br_if 1 (;@5;)
                local.get 2
                i32.eqz
                br_if 1 (;@5;)
              end
              block (result i32)  ;; label = @6
                i32.const 0
                local.set 9
                local.get 7
                local.get 11
                call $fn_1297
                local.set 4
                local.get 2
                local.get 11
                call $fn_1297
                local.set 3
                block  ;; label = @7
                  local.get 4
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 3
                  i32.eqz
                  br_if 0 (;@7;)
                  block  ;; label = @8
                    local.get 4
                    local.get 3
                    local.get 4
                    f64.load
                    local.get 3
                    f64.load
                    f64.lt
                    select
                    i32.load offset=16
                    i32.load offset=76
                    br_if 0 (;@8;)
                    local.get 7
                    local.get 12
                    call $fn_1297
                    local.set 4
                    local.get 2
                    local.get 12
                    call $fn_1297
                    local.set 3
                    local.get 4
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 3
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 4
                    local.get 3
                    local.get 4
                    f64.load
                    local.get 3
                    f64.load
                    f64.lt
                    select
                    i32.load offset=16
                    i32.load offset=76
                    br_if 0 (;@8;)
                    i32.const 1
                    br 2 (;@6;)
                  end
                  local.get 7
                  local.get 6
                  call $fn_1297
                  local.set 5
                  local.get 2
                  local.get 6
                  call $fn_1297
                  local.set 6
                  local.get 5
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 6
                  i32.eqz
                  br_if 0 (;@7;)
                  block  ;; label = @8
                    local.get 5
                    local.get 6
                    local.get 5
                    f64.load
                    local.get 6
                    f64.load
                    f64.lt
                    select
                    i32.load offset=16
                    i32.load offset=76
                    br_if 0 (;@8;)
                    local.get 7
                    local.get 13
                    call $fn_1297
                    local.set 5
                    local.get 2
                    local.get 13
                    call $fn_1297
                    local.set 6
                    local.get 5
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 6
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 5
                    local.get 6
                    local.get 5
                    f64.load
                    local.get 6
                    f64.load
                    f64.lt
                    select
                    i32.load offset=16
                    i32.load offset=76
                    br_if 0 (;@8;)
                    i32.const 1
                    br 2 (;@6;)
                  end
                  i32.const 1
                  local.set 9
                  local.get 4
                  i32.load offset=16
                  i32.load offset=32
                  local.get 5
                  i32.load offset=16
                  i32.load offset=32
                  i32.eq
                  br_if 0 (;@7;)
                  block  ;; label = @8
                    local.get 4
                    f64.load
                    local.get 3
                    f64.load
                    f64.gt
                    i32.eqz
                    if  ;; label = @9
                      local.get 4
                      local.set 2
                      local.get 3
                      local.set 4
                      local.get 5
                      local.set 3
                      local.get 6
                      local.set 5
                      br 1 (;@8;)
                    end
                    local.get 3
                    local.set 2
                    local.get 6
                    local.set 3
                  end
                  local.get 1
                  local.get 2
                  local.get 4
                  local.get 3
                  local.get 5
                  call $fn_2318
                end
                local.get 9
              end
              i32.eqz
              br_if 2 (;@3;)
            end
            local.get 0
            i32.load
            local.tee 0
            br_if 0 (;@4;)
          end
          local.get 8
          i32.load
          local.tee 8
          i32.eqz
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
      end
      i32.const 0
      local.set 14
    end
    local.get 14)
  ;; Function 2957
  ;; Public source: SkOpCoincidence::expand() | src/pathops/SkOpCoincidence.cpp | match: exact
  (func $fn_2957 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load
    local.tee 3
    if  ;; label = @1
      loop  ;; label = @2
        block  ;; label = @3
          block (result i32)  ;; label = @4
            i32.const 0
            local.set 6
            local.get 3
            i32.load offset=4
            i32.load offset=16
            local.tee 2
            i32.load offset=32
            local.set 7
            local.get 3
            i32.load offset=12
            i32.load offset=16
            i32.load offset=32
            local.set 4
            block  ;; label = @5
              local.get 2
              i32.load offset=44
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              local.get 4
              call $fn_1006
              local.tee 5
              i32.eqz
              br_if 0 (;@5;)
              local.get 7
              local.get 1
              f64.load
              local.get 2
              f64.load
              f64.add
              f64.const 0x1p-1 (;=0.5;)
              f64.mul
              local.get 4
              call $fn_2300
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              local.get 1
              i32.store offset=4
              local.get 1
              i32.const 1
              i32.store8 offset=26
              local.get 3
              local.get 5
              i32.store offset=12
              local.get 5
              i32.const 1
              i32.store8 offset=26
              local.get 1
              i32.load offset=16
              local.tee 1
              i32.load offset=44
              local.tee 2
              i32.eqz
              if  ;; label = @6
                i32.const 1
                local.set 6
                br 1 (;@5;)
              end
              loop  ;; label = @6
                local.get 2
                local.get 4
                call $fn_1006
                local.tee 5
                i32.eqz
                if  ;; label = @7
                  i32.const 1
                  local.set 6
                  br 2 (;@5;)
                end
                local.get 7
                local.get 2
                f64.load
                local.get 1
                f64.load
                f64.add
                f64.const 0x1p-1 (;=0.5;)
                f64.mul
                local.get 4
                call $fn_2300
                i32.eqz
                if  ;; label = @7
                  i32.const 1
                  local.set 6
                  br 2 (;@5;)
                end
                local.get 3
                local.get 2
                i32.store offset=4
                i32.const 1
                local.set 6
                local.get 2
                i32.const 1
                i32.store8 offset=26
                local.get 3
                local.get 5
                i32.store offset=12
                local.get 5
                i32.const 1
                i32.store8 offset=26
                local.get 2
                i32.load offset=16
                local.tee 1
                i32.load offset=44
                local.tee 2
                br_if 0 (;@6;)
              end
            end
            block  ;; label = @5
              local.get 3
              i32.load offset=8
              i32.load offset=16
              local.tee 2
              f64.load
              f64.const 0x1p+0 (;=1;)
              f64.eq
              br_if 0 (;@5;)
              local.get 2
              i32.load offset=64
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.load8_u offset=24
              br_if 0 (;@5;)
              local.get 1
              local.get 4
              call $fn_1006
              local.tee 5
              i32.eqz
              br_if 0 (;@5;)
              local.get 7
              local.get 2
              f64.load
              local.get 1
              f64.load
              f64.add
              f64.const 0x1p-1 (;=0.5;)
              f64.mul
              local.get 4
              call $fn_2300
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              local.get 1
              i32.store offset=8
              local.get 1
              i32.const 1
              i32.store8 offset=26
              local.get 3
              local.get 5
              i32.store offset=16
              local.get 5
              i32.const 1
              i32.store8 offset=26
              i32.const 1
              local.get 1
              i32.load offset=16
              local.tee 1
              f64.load
              f64.const 0x1p+0 (;=1;)
              f64.eq
              br_if 1 (;@4;)
              drop
              loop  ;; label = @6
                i32.const 1
                local.get 1
                i32.load offset=64
                local.tee 2
                i32.eqz
                br_if 2 (;@4;)
                drop
                i32.const 1
                local.get 2
                i32.load8_u offset=24
                br_if 2 (;@4;)
                drop
                i32.const 1
                local.get 2
                local.get 4
                call $fn_1006
                local.tee 5
                i32.eqz
                br_if 2 (;@4;)
                drop
                i32.const 1
                local.get 7
                local.get 1
                f64.load
                local.get 2
                f64.load
                f64.add
                f64.const 0x1p-1 (;=0.5;)
                f64.mul
                local.get 4
                call $fn_2300
                i32.eqz
                br_if 2 (;@4;)
                drop
                local.get 3
                local.get 2
                i32.store offset=8
                i32.const 1
                local.set 6
                local.get 2
                i32.const 1
                i32.store8 offset=26
                local.get 3
                local.get 5
                i32.store offset=16
                local.get 5
                i32.const 1
                i32.store8 offset=26
                local.get 2
                i32.load offset=16
                local.tee 1
                f64.load
                f64.const 0x1p+0 (;=1;)
                f64.ne
                br_if 0 (;@6;)
              end
            end
            local.get 6
          end
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load
          local.set 1
          loop  ;; label = @4
            block  ;; label = @5
              local.get 1
              local.get 3
              i32.eq
              br_if 0 (;@5;)
              local.get 3
              i32.load offset=4
              local.get 1
              i32.load offset=4
              i32.ne
              br_if 0 (;@5;)
              local.get 3
              i32.load offset=12
              local.get 1
              i32.load offset=12
              i32.ne
              br_if 0 (;@5;)
              local.get 0
              local.set 4
              loop  ;; label = @6
                i32.const 1
                local.set 8
                local.get 4
                local.tee 6
                i32.load
                local.tee 4
                i32.eqz
                br_if 3 (;@3;)
                local.get 1
                local.get 4
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 6
              local.get 4
              i32.load
              i32.store
              br 2 (;@3;)
            end
            local.get 1
            i32.load
            local.tee 1
            br_if 0 (;@4;)
          end
          i32.const 1
          local.set 8
        end
        local.get 3
        i32.load
        local.tee 3
        br_if 0 (;@2;)
      end
    end
    local.get 8)
  ;; Function 2958
  ;; Public source: SkOpCoincidence::releaseDeleted() | src/pathops/SkOpCoincidence.cpp | match: exact
  (func $fn_2958 (type 0) (param i32)
    (local i32 i32 i32)
    local.get 0
    i32.load
    local.tee 1
    if  ;; label = @1
      local.get 0
      local.set 2
      loop  ;; label = @2
        local.get 1
        i32.load
        local.set 3
        local.get 1
        i32.load offset=4
        i32.load8_u offset=24
        i32.const 1
        i32.eq
        if (result i32)  ;; label = @3
          local.get 2
          local.get 3
          i32.store
          local.get 2
        else
          local.get 1
        end
        local.set 2
        local.get 3
        local.tee 1
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load offset=4
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.const 4
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 1
        i32.load
        local.set 0
        local.get 1
        i32.load offset=4
        i32.load8_u offset=24
        i32.const 1
        i32.eq
        if (result i32)  ;; label = @3
          local.get 2
          local.get 0
          i32.store
          local.get 2
        else
          local.get 1
        end
        local.set 2
        local.get 0
        local.tee 1
        br_if 0 (;@2;)
      end
    end)
  ;; Function 2959
  ;; Public source: SkOpCoincidence::apply() | src/pathops/SkOpCoincidence.cpp | match: exact
  (func $fn_2959 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f64)
    block  ;; label = @1
      block (result i32)  ;; label = @2
        local.get 0
        i32.load
        local.tee 7
        if  ;; label = @3
          loop  ;; label = @4
            local.get 7
            i32.load offset=4
            i32.load offset=16
            local.tee 0
            f64.load
            local.tee 19
            f64.const 0x1p+0 (;=1;)
            f64.eq
            br_if 3 (;@1;)
            block  ;; label = @5
              local.get 0
              i32.load8_u offset=24
              br_if 0 (;@5;)
              block  ;; label = @6
                local.get 7
                i32.load offset=8
                i32.load offset=16
                local.tee 14
                local.get 0
                i32.eq
                br_if 0 (;@6;)
                local.get 19
                local.get 14
                f64.load
                f64.lt
                br_if 0 (;@6;)
                br 5 (;@1;)
              end
              local.get 7
              i32.load offset=16
              local.tee 3
              local.get 7
              i32.load offset=12
              local.tee 4
              local.get 4
              f64.load
              local.get 3
              f64.load
              f64.gt
              local.tee 5
              select
              i32.load offset=16
              local.tee 1
              f64.load
              f64.const 0x1p+0 (;=1;)
              f64.eq
              br_if 4 (;@1;)
              local.get 1
              i32.load8_u offset=24
              br_if 0 (;@5;)
              local.get 4
              local.get 3
              local.get 5
              select
              i32.load offset=16
              local.set 6
              local.get 0
              i32.load offset=32
              local.tee 4
              i32.load offset=152
              i32.load8_u offset=253
              local.get 1
              i32.load offset=32
              local.tee 13
              i32.load offset=152
              i32.load8_u offset=253
              block  ;; label = @6
                local.get 5
                i32.eqz
                if  ;; label = @7
                  i32.const 64
                  local.set 15
                  br 1 (;@6;)
                end
                local.get 6
                i32.load8_u offset=24
                br_if 1 (;@5;)
                loop  ;; label = @7
                  local.get 6
                  local.get 1
                  i32.load offset=64
                  local.tee 3
                  i32.eq
                  if  ;; label = @8
                    i32.const 44
                    local.set 15
                    br 2 (;@6;)
                  end
                  local.get 3
                  local.tee 1
                  f64.load
                  f64.const 0x1p+0 (;=1;)
                  f64.ne
                  br_if 0 (;@7;)
                end
                br 5 (;@1;)
              end
              i32.xor
              local.set 6
              loop  ;; label = @6
                local.get 1
                local.tee 3
                local.get 15
                i32.add
                local.set 17
                loop  ;; label = @7
                  i32.const 0
                  local.get 0
                  i32.load offset=80
                  local.tee 9
                  local.get 0
                  i32.load offset=76
                  local.tee 1
                  local.get 6
                  select
                  local.tee 10
                  i32.sub
                  local.set 11
                  i32.const 0
                  local.get 3
                  i32.load offset=80
                  local.tee 16
                  local.get 3
                  i32.load offset=76
                  local.tee 2
                  local.get 6
                  select
                  local.tee 8
                  i32.sub
                  local.set 12
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 1
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 8
                            local.get 12
                            local.get 5
                            select
                            local.tee 18
                            local.get 1
                            i32.ge_s
                            if  ;; label = @13
                              local.get 1
                              local.get 18
                              i32.ne
                              br_if 1 (;@12;)
                              local.get 2
                              local.get 10
                              local.get 11
                              local.get 5
                              select
                              i32.gt_s
                              br_if 1 (;@12;)
                            end
                            local.get 0
                            i32.load8_u offset=88
                            i32.eqz
                            br_if 1 (;@11;)
                            br 2 (;@10;)
                          end
                          local.get 3
                          i32.load8_u offset=88
                          i32.const 1
                          i32.ne
                          br_if 1 (;@10;)
                        end
                        local.get 4
                        i32.load offset=152
                        local.tee 10
                        i32.load8_u offset=256
                        local.set 11
                        local.get 12
                        local.get 8
                        local.get 5
                        select
                        local.get 1
                        i32.add
                        local.tee 1
                        i32.const 1
                        i32.and
                        local.get 1
                        local.get 10
                        i32.load8_u offset=255
                        select
                        local.tee 1
                        i32.const 0
                        i32.lt_s
                        br_if 9 (;@1;)
                        local.get 0
                        local.get 1
                        i32.store offset=76
                        local.get 0
                        i32.const 0
                        local.get 2
                        local.get 16
                        local.get 6
                        select
                        local.tee 2
                        i32.sub
                        local.get 2
                        local.get 5
                        select
                        local.get 9
                        i32.add
                        local.tee 2
                        i32.const 1
                        i32.and
                        local.get 2
                        local.get 11
                        select
                        local.tee 2
                        i32.store offset=80
                        local.get 3
                        i64.const 0
                        i64.store offset=76 align=4
                        local.get 1
                        local.get 2
                        i32.or
                        br_if 1 (;@9;)
                        local.get 0
                        i32.load8_u offset=88
                        i32.eqz
                        if  ;; label = @11
                          local.get 0
                          i32.const 1
                          i32.store8 offset=88
                          local.get 4
                          local.get 4
                          i32.load offset=192
                          i32.const 1
                          i32.add
                          i32.store offset=192
                        end
                        br 1 (;@9;)
                      end
                      local.get 13
                      i32.load offset=152
                      local.tee 8
                      i32.load8_u offset=255
                      local.set 12
                      local.get 8
                      i32.load8_u offset=256
                      local.set 8
                      local.get 0
                      i64.const 0
                      i64.store offset=76 align=4
                      i32.const 0
                      local.get 11
                      local.get 10
                      local.get 5
                      select
                      local.get 2
                      i32.add
                      local.tee 2
                      i32.const 1
                      i32.and
                      local.get 2
                      local.get 12
                      select
                      local.tee 2
                      i32.const 0
                      i32.lt_s
                      br_if 7 (;@2;)
                      drop
                      local.get 3
                      local.get 2
                      i32.store offset=76
                      local.get 3
                      local.get 16
                      i32.const 0
                      local.get 1
                      local.get 9
                      local.get 6
                      select
                      local.tee 1
                      i32.sub
                      local.get 1
                      local.get 5
                      select
                      i32.add
                      local.tee 1
                      i32.const 1
                      i32.and
                      local.get 1
                      local.get 8
                      select
                      local.tee 1
                      i32.store offset=80
                      local.get 0
                      i32.load8_u offset=88
                      i32.eqz
                      if  ;; label = @10
                        local.get 0
                        i32.const 1
                        i32.store8 offset=88
                        local.get 4
                        local.get 4
                        i32.load offset=192
                        i32.const 1
                        i32.add
                        i32.store offset=192
                      end
                      local.get 1
                      local.get 2
                      i32.or
                      br_if 1 (;@8;)
                    end
                    local.get 3
                    i32.load8_u offset=88
                    i32.eqz
                    if  ;; label = @9
                      local.get 3
                      i32.const 1
                      i32.store8 offset=88
                      local.get 13
                      local.get 13
                      i32.load offset=192
                      i32.const 1
                      i32.add
                      i32.store offset=192
                    end
                  end
                  local.get 0
                  i32.load offset=64
                  local.tee 0
                  local.get 14
                  i32.eq
                  br_if 2 (;@5;)
                  local.get 0
                  f64.load
                  f64.const 0x1p+0 (;=1;)
                  f64.eq
                  br_if 6 (;@1;)
                  local.get 17
                  i32.load
                  local.tee 1
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 1
                  f64.load
                  f64.const 0x1p+0 (;=1;)
                  f64.eq
                  br_if 0 (;@7;)
                end
                br 0 (;@6;)
              end
              unreachable
            end
            local.get 7
            i32.load
            local.tee 7
            br_if 0 (;@4;)
          end
        end
        i32.const 1
      end
      return
    end
    i32.const 0)
  ;; Function 2960
  ;; Public source: SkReduceOrder::Cubic(SkPoint const*, SkPoint*) | src/pathops/SkReduceOrder.cpp | match: exact
  (func $fn_2960 (type 3) (param i32 i32) (result i32)
    (local f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 v128 v128 v128 v128 v128 i32 i32)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 19
    global.set 0
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.get 0
        i32.const 8
        i32.add
        local.tee 20
        call $fn_571
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.const 16
        i32.add
        call $fn_571
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.const 24
        i32.add
        call $fn_571
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 0
        i64.load align=4
        i64.store align=4
        i32.const 0
        br 1 (;@1;)
      end
      local.get 19
      local.get 0
      v128.load64_zero align=4
      f64x2.promote_low_f32x4
      v128.store offset=64
      local.get 19
      local.get 20
      v128.load64_zero align=4
      f64x2.promote_low_f32x4
      v128.store offset=80
      local.get 19
      local.get 0
      i32.const 16
      i32.add
      v128.load64_zero align=4
      f64x2.promote_low_f32x4
      v128.store offset=96
      local.get 19
      local.get 0
      i32.const 24
      i32.add
      v128.load64_zero align=4
      f64x2.promote_low_f32x4
      v128.store offset=112
      block  ;; label = @2
        block (result i32)  ;; label = @3
          local.get 19
          i32.const -64
          i32.sub
          local.tee 0
          v128.load align=8
          local.tee 14
          f64x2.extract_lane 1
          f64.abs
          local.set 7
          local.get 14
          f64x2.extract_lane 0
          f64.abs
          local.set 11
          block  ;; label = @4
            block (result v128)  ;; label = @5
              block (result v128)  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.const 3
                  i32.const 2
                  local.get 14
                  local.get 0
                  v128.load offset=16 align=8
                  local.tee 15
                  f64x2.gt
                  local.tee 16
                  i32x4.extract_lane 0
                  i32.const 1
                  i32.and
                  local.tee 20
                  local.get 0
                  v128.load offset=32 align=8
                  local.tee 17
                  f64x2.extract_lane 0
                  local.tee 12
                  local.get 0
                  local.get 20
                  i32.const 4
                  i32.shl
                  i32.add
                  f64.load
                  f64.lt
                  select
                  local.tee 20
                  local.get 0
                  v128.load offset=48 align=8
                  local.tee 18
                  f64x2.extract_lane 0
                  local.tee 8
                  local.get 0
                  local.get 20
                  i32.const 4
                  i32.shl
                  i32.add
                  f64.load
                  f64.lt
                  select
                  i32.const 4
                  i32.shl
                  i32.add
                  f64.load
                  local.tee 4
                  f64.abs
                  local.tee 2
                  local.get 0
                  i32.const 3
                  i32.const 2
                  local.get 16
                  i32x4.extract_lane 2
                  i32.const 1
                  i32.and
                  local.tee 20
                  local.get 17
                  f64x2.extract_lane 1
                  local.tee 10
                  local.get 0
                  local.get 20
                  i32.const 4
                  i32.shl
                  i32.add
                  f64.load offset=8
                  f64.lt
                  select
                  local.tee 20
                  local.get 18
                  f64x2.extract_lane 1
                  local.tee 6
                  local.get 0
                  local.get 20
                  i32.const 4
                  i32.shl
                  i32.add
                  f64.load offset=8
                  f64.lt
                  select
                  i32.const 4
                  i32.shl
                  i32.add
                  f64.load offset=8
                  local.tee 5
                  f64.abs
                  local.tee 3
                  f64.lt
                  i32.eqz
                  if  ;; label = @8
                    local.get 2
                    local.get 7
                    local.get 2
                    local.get 7
                    f64.gt
                    select
                    local.tee 3
                    local.get 11
                    local.get 3
                    local.get 11
                    f64.gt
                    select
                    local.tee 3
                    f64.const 0x0p+0 (;=0;)
                    f64.ne
                    br_if 1 (;@7;)
                    v128.const i32x4 0x00000001 0x00000001 0x00000001 0x00000001
                    br 2 (;@6;)
                  end
                  local.get 3
                  local.get 7
                  local.get 3
                  local.get 7
                  f64.gt
                  select
                  local.tee 2
                  local.get 11
                  local.get 2
                  local.get 11
                  f64.gt
                  select
                  local.tee 2
                  f64.const 0x0p+0 (;=0;)
                  f64.eq
                  if (result v128)  ;; label = @8
                    v128.const i32x4 0x00000001 0x00000001 0x00000001 0x00000001
                  else
                    local.get 14
                    f64.const 0x1p+0 (;=1;)
                    local.get 2
                    f64.div
                    f64x2.splat
                    local.tee 16
                    f64x2.mul
                    local.get 4
                    f64x2.splat
                    local.get 5
                    f64x2.replace_lane 1
                    local.get 16
                    f64x2.mul
                    f64x2.sub
                    f64x2.abs
                    v128.const i32x4 0x00000000 0x3e700000 0x00000000 0x3e700000
                    f64x2.lt
                    local.get 14
                    i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
                    v128.const i32x4 0x00000001 0x00000001 0x00000001 0x00000001
                    v128.and
                  end
                  local.set 14
                  local.get 3
                  local.get 15
                  f64x2.extract_lane 1
                  f64.abs
                  local.tee 2
                  local.get 2
                  local.get 3
                  f64.lt
                  select
                  local.tee 2
                  local.get 15
                  f64x2.extract_lane 0
                  f64.abs
                  local.tee 7
                  local.get 2
                  local.get 7
                  f64.gt
                  select
                  local.tee 2
                  f64.const 0x0p+0 (;=0;)
                  f64.eq
                  if (result v128)  ;; label = @8
                    v128.const i32x4 0x00000002 0x00000002 0x00000002 0x00000002
                  else
                    v128.const i32x4 0x00000002 0x00000002 0x00000002 0x00000002
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    local.get 15
                    f64.const 0x1p+0 (;=1;)
                    local.get 2
                    f64.div
                    f64x2.splat
                    local.tee 15
                    f64x2.mul
                    local.get 4
                    f64x2.splat
                    local.get 5
                    f64x2.replace_lane 1
                    local.get 15
                    f64x2.mul
                    f64x2.sub
                    f64x2.abs
                    v128.const i32x4 0x00000000 0x3e700000 0x00000000 0x3e700000
                    f64x2.lt
                    local.get 14
                    i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
                    v128.bitselect
                  end
                  local.get 14
                  v128.or
                  local.set 14
                  v128.const i32x4 0x00000008 0x00000008 0x00000008 0x00000008
                  local.get 3
                  local.get 10
                  f64.abs
                  local.tee 2
                  local.get 2
                  local.get 3
                  f64.lt
                  select
                  local.tee 2
                  local.get 12
                  f64.abs
                  local.tee 7
                  local.get 2
                  local.get 7
                  f64.gt
                  select
                  local.tee 2
                  f64.const 0x0p+0 (;=0;)
                  f64.eq
                  if (result v128)  ;; label = @8
                    v128.const i32x4 0x00000004 0x00000004 0x00000004 0x00000004
                  else
                    v128.const i32x4 0x00000004 0x00000004 0x00000004 0x00000004
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    local.get 17
                    f64.const 0x1p+0 (;=1;)
                    local.get 2
                    f64.div
                    f64x2.splat
                    local.tee 15
                    f64x2.mul
                    local.get 4
                    f64x2.splat
                    local.get 5
                    f64x2.replace_lane 1
                    local.get 15
                    f64x2.mul
                    f64x2.sub
                    f64x2.abs
                    v128.const i32x4 0x00000000 0x3e700000 0x00000000 0x3e700000
                    f64x2.lt
                    local.get 14
                    i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
                    v128.bitselect
                  end
                  local.get 14
                  v128.or
                  local.tee 14
                  v128.or
                  local.get 3
                  local.get 6
                  f64.abs
                  local.tee 2
                  local.get 2
                  local.get 3
                  f64.lt
                  select
                  local.tee 2
                  local.get 8
                  f64.abs
                  local.tee 3
                  local.get 2
                  local.get 3
                  f64.gt
                  select
                  local.tee 2
                  f64.const 0x0p+0 (;=0;)
                  f64.eq
                  br_if 2 (;@5;)
                  drop
                  v128.const i32x4 0x00000008 0x00000008 0x00000008 0x00000008
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  local.get 18
                  f64.const 0x1p+0 (;=1;)
                  local.get 2
                  f64.div
                  f64x2.splat
                  local.tee 15
                  f64x2.mul
                  local.get 4
                  f64x2.splat
                  local.get 5
                  f64x2.replace_lane 1
                  local.get 15
                  f64x2.mul
                  f64x2.sub
                  f64x2.abs
                  v128.const i32x4 0x00000000 0x3e700000 0x00000000 0x3e700000
                  f64x2.lt
                  local.get 14
                  i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
                  v128.bitselect
                  local.get 14
                  v128.or
                  br 2 (;@5;)
                end
                local.get 14
                f64.const 0x1p+0 (;=1;)
                local.get 3
                f64.div
                f64x2.splat
                local.tee 16
                f64x2.mul
                local.get 4
                f64x2.splat
                local.get 5
                f64x2.replace_lane 1
                local.get 16
                f64x2.mul
                f64x2.sub
                f64x2.abs
                v128.const i32x4 0x00000000 0x3e700000 0x00000000 0x3e700000
                f64x2.lt
                local.get 14
                i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
                v128.const i32x4 0x00000001 0x00000001 0x00000001 0x00000001
                v128.and
              end
              local.set 14
              local.get 2
              local.get 15
              f64x2.extract_lane 1
              f64.abs
              local.tee 3
              local.get 2
              local.get 3
              f64.gt
              select
              local.tee 3
              local.get 15
              f64x2.extract_lane 0
              f64.abs
              local.tee 7
              local.get 3
              local.get 7
              f64.gt
              select
              local.tee 3
              f64.const 0x0p+0 (;=0;)
              f64.eq
              if (result v128)  ;; label = @6
                v128.const i32x4 0x00000002 0x00000002 0x00000002 0x00000002
              else
                v128.const i32x4 0x00000002 0x00000002 0x00000002 0x00000002
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                local.get 15
                f64.const 0x1p+0 (;=1;)
                local.get 3
                f64.div
                f64x2.splat
                local.tee 15
                f64x2.mul
                local.get 4
                f64x2.splat
                local.get 5
                f64x2.replace_lane 1
                local.get 15
                f64x2.mul
                f64x2.sub
                f64x2.abs
                v128.const i32x4 0x00000000 0x3e700000 0x00000000 0x3e700000
                f64x2.lt
                local.get 14
                i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
                v128.bitselect
              end
              local.get 14
              v128.or
              local.set 14
              local.get 2
              local.get 10
              f64.abs
              local.tee 3
              local.get 2
              local.get 3
              f64.gt
              select
              local.tee 3
              local.get 12
              f64.abs
              local.tee 7
              local.get 3
              local.get 7
              f64.gt
              select
              local.tee 3
              f64.const 0x0p+0 (;=0;)
              f64.eq
              if (result v128)  ;; label = @6
                v128.const i32x4 0x00000004 0x00000004 0x00000004 0x00000004
              else
                v128.const i32x4 0x00000004 0x00000004 0x00000004 0x00000004
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                local.get 17
                f64.const 0x1p+0 (;=1;)
                local.get 3
                f64.div
                f64x2.splat
                local.tee 15
                f64x2.mul
                local.get 4
                f64x2.splat
                local.get 5
                f64x2.replace_lane 1
                local.get 15
                f64x2.mul
                f64x2.sub
                f64x2.abs
                v128.const i32x4 0x00000000 0x3e700000 0x00000000 0x3e700000
                f64x2.lt
                local.get 14
                i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
                v128.bitselect
              end
              local.get 14
              v128.or
              local.set 14
              local.get 2
              local.get 6
              f64.abs
              local.tee 3
              local.get 2
              local.get 3
              f64.gt
              select
              local.tee 2
              local.get 8
              f64.abs
              local.tee 3
              local.get 2
              local.get 3
              f64.gt
              select
              local.tee 2
              f64.const 0x0p+0 (;=0;)
              f64.eq
              if (result v128)  ;; label = @6
                v128.const i32x4 0x00000008 0x00000008 0x00000008 0x00000008
              else
                v128.const i32x4 0x00000008 0x00000008 0x00000008 0x00000008
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                local.get 18
                f64.const 0x1p+0 (;=1;)
                local.get 2
                f64.div
                f64x2.splat
                local.tee 15
                f64x2.mul
                local.get 4
                f64x2.splat
                local.get 5
                f64x2.replace_lane 1
                local.get 15
                f64x2.mul
                f64x2.sub
                f64x2.abs
                v128.const i32x4 0x00000000 0x3e700000 0x00000000 0x3e700000
                f64x2.lt
                local.get 14
                i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
                v128.bitselect
              end
              local.get 14
              v128.or
            end
            v128.const i32x4 0x0000000f 0x0000000f 0x0000000f 0x0000000f
            i32x4.eq
            local.tee 14
            i32x4.extract_lane 0
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 14
              i64x2.extend_low_i32x4_s
              i32x4.extract_lane 2
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 19
                local.get 0
                v128.load align=8
                v128.store offset=16 align=8
                local.get 19
                local.get 0
                v128.load align=8
                v128.store align=8
                i32.const 1
                br 3 (;@3;)
              end
              br 1 (;@4;)
            end
            local.get 14
            i64x2.extend_low_i32x4_s
            i32x4.extract_lane 2
            i32.const 1
            i32.and
            br_if 0 (;@4;)
            block (result i32)  ;; label = @5
              f64.const 0x0p+0 (;=0;)
              local.set 7
              f64.const 0x0p+0 (;=0;)
              local.set 11
              f64.const 0x0p+0 (;=0;)
              local.set 12
              local.get 0
              local.get 0
              i32.const 48
              i32.add
              call $fn_4306
              if  ;; label = @6
                local.get 0
                call $fn_4302
                br 1 (;@5;)
              end
              local.get 0
              f64.load offset=8
              local.tee 5
              local.get 0
              f64.load offset=56
              local.tee 3
              f64.sub
              local.tee 4
              local.get 4
              f64.mul
              local.get 0
              f64.load offset=48
              local.tee 8
              local.get 0
              f64.load
              local.tee 10
              f64.sub
              local.tee 2
              local.get 2
              f64.mul
              f64.add
              f64.sqrt
              local.tee 6
              f64.abs
              f64.const 0x1p-23 (;=1.19209e-07;)
              f64.lt
              i32.eqz
              if  ;; label = @6
                local.get 3
                local.get 10
                f64.mul
                local.get 5
                local.get 8
                f64.mul
                f64.sub
                f64.const 0x1p+0 (;=1;)
                local.get 6
                f64.div
                local.tee 5
                f64.mul
                local.set 11
                local.get 2
                local.get 5
                f64.mul
                local.set 12
                local.get 4
                local.get 5
                f64.mul
                local.set 7
              end
              local.get 0
              f64.load offset=56
              local.tee 8
              local.get 0
              f64.load offset=48
              local.tee 10
              local.get 0
              f64.load offset=40
              local.tee 4
              local.get 0
              f64.load offset=32
              local.tee 2
              local.get 0
              f64.load offset=24
              local.tee 5
              local.get 0
              f64.load offset=16
              local.tee 3
              local.get 0
              f64.load offset=8
              local.tee 6
              local.get 0
              f64.load
              local.tee 13
              local.get 6
              local.get 13
              f64.lt
              select
              local.tee 9
              local.get 3
              local.get 9
              f64.lt
              select
              local.tee 9
              local.get 5
              local.get 9
              f64.lt
              select
              local.tee 9
              local.get 2
              local.get 9
              f64.lt
              select
              local.tee 9
              local.get 4
              local.get 9
              f64.lt
              select
              local.tee 9
              local.get 9
              local.get 10
              f64.gt
              select
              local.tee 9
              local.get 8
              local.get 9
              f64.lt
              select
              f64.neg
              local.tee 9
              local.get 8
              local.get 10
              local.get 4
              local.get 2
              local.get 5
              local.get 3
              local.get 6
              local.get 13
              local.get 6
              local.get 13
              f64.gt
              select
              local.tee 6
              local.get 3
              local.get 6
              f64.gt
              select
              local.tee 6
              local.get 5
              local.get 6
              f64.gt
              select
              local.tee 6
              local.get 2
              local.get 6
              f64.gt
              select
              local.tee 6
              local.get 4
              local.get 6
              f64.gt
              select
              local.tee 6
              local.get 6
              local.get 10
              f64.lt
              select
              local.tee 10
              local.get 8
              local.get 10
              f64.gt
              select
              local.tee 8
              local.get 8
              local.get 9
              f64.lt
              select
              f64.const 0x1p-23 (;=1.19209e-07;)
              f64.mul
              f64.abs
              local.set 8
              block (result i32)  ;; label = @6
                local.get 11
                local.get 7
                local.get 3
                f64.mul
                local.get 12
                local.get 5
                f64.mul
                f64.add
                f64.add
                local.tee 5
                f64.const 0x0p+0 (;=0;)
                f64.ne
                if  ;; label = @7
                  i32.const 0
                  local.get 5
                  f64.abs
                  local.get 8
                  f64.lt
                  i32.eqz
                  br_if 1 (;@6;)
                  drop
                end
                local.get 11
                local.get 7
                local.get 2
                f64.mul
                local.get 12
                local.get 4
                f64.mul
                f64.add
                f64.add
                local.tee 4
                f64.const 0x0p+0 (;=0;)
                f64.eq
                local.get 4
                f64.abs
                local.get 8
                f64.lt
                i32.or
              end
            end
            br_if 0 (;@4;)
            local.get 0
            f64.load offset=32
            local.get 0
            f64.load offset=48
            local.tee 2
            f64.sub
            f64.const 0x1.8p+1 (;=3;)
            f64.mul
            f64.const 0x1p-1 (;=0.5;)
            f64.mul
            local.set 4
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                f64.load
                local.tee 5
                local.get 0
                f64.load offset=16
                local.get 5
                f64.sub
                f64.const 0x1.8p+1 (;=3;)
                f64.mul
                f64.const 0x1p-1 (;=0.5;)
                f64.mul
                f64.add
                local.tee 5
                local.get 2
                f64.sub
                local.tee 2
                f64.abs
                f64.const 0x1p-23 (;=1.19209e-07;)
                f64.lt
                if  ;; label = @7
                  local.get 2
                  local.get 4
                  f64.sub
                  f64.abs
                  f64.const 0x1p-23 (;=1.19209e-07;)
                  f64.lt
                  br_if 1 (;@6;)
                  br 2 (;@5;)
                end
                local.get 2
                f32.demote_f64
                local.get 4
                f32.demote_f64
                call $fn_1658
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 0
              f64.load offset=40
              local.get 0
              f64.load offset=56
              local.tee 2
              f64.sub
              f64.const 0x1.8p+1 (;=3;)
              f64.mul
              f64.const 0x1p-1 (;=0.5;)
              f64.mul
              local.set 4
              block  ;; label = @6
                local.get 0
                f64.load offset=8
                local.tee 3
                local.get 0
                f64.load offset=24
                local.get 3
                f64.sub
                f64.const 0x1.8p+1 (;=3;)
                f64.mul
                f64.const 0x1p-1 (;=0.5;)
                f64.mul
                f64.add
                local.tee 3
                local.get 2
                f64.sub
                local.tee 2
                f64.abs
                f64.const 0x1p-23 (;=1.19209e-07;)
                f64.lt
                if  ;; label = @7
                  local.get 2
                  local.get 4
                  f64.sub
                  f64.abs
                  f64.const 0x1p-23 (;=1.19209e-07;)
                  f64.lt
                  i32.eqz
                  br_if 2 (;@5;)
                  br 1 (;@6;)
                end
                local.get 2
                f32.demote_f64
                local.get 4
                f32.demote_f64
                call $fn_1658
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 0
              v128.load align=8
              local.set 14
              local.get 19
              local.get 3
              f64.store offset=24
              local.get 19
              local.get 5
              f64.store offset=16
              local.get 19
              local.get 14
              v128.store align=8
              local.get 19
              local.get 0
              v128.load offset=48 align=8
              v128.store offset=32 align=8
              i32.const 3
              br 2 (;@3;)
            end
            local.get 19
            local.get 0
            v128.load align=8
            v128.store align=8
            local.get 19
            local.get 0
            v128.load offset=48 align=8
            v128.store offset=48 align=8
            local.get 19
            local.get 0
            v128.load offset=32 align=8
            v128.store offset=32 align=8
            local.get 19
            local.get 0
            v128.load offset=16 align=8
            v128.store offset=16 align=8
            i32.const 4
            br 1 (;@3;)
          end
          local.get 19
          local.get 0
          v128.load align=8
          v128.store align=8
          local.get 19
          local.get 0
          v128.load offset=48 align=8
          v128.store offset=16 align=8
          i32.const 1
          i32.const 2
          local.get 19
          local.get 19
          i32.const 16
          i32.add
          call $fn_503
          select
        end
        local.tee 0
        i32.const 6
        i32.and
        i32.const 2
        i32.ne
        br_if 0 (;@2;)
        local.get 19
        f64.load
        local.set 4
        local.get 1
        local.get 19
        f64.load offset=8
        f32.demote_f64
        f32.store offset=4
        local.get 1
        local.get 4
        f32.demote_f64
        f32.store
        local.get 19
        f64.load offset=16
        local.set 4
        local.get 1
        local.get 19
        f64.load offset=24
        f32.demote_f64
        f32.store offset=12
        local.get 1
        local.get 4
        f32.demote_f64
        f32.store offset=8
        local.get 0
        i32.const 2
        i32.eq
        br_if 0 (;@2;)
        local.get 19
        f64.load offset=32
        local.set 4
        local.get 1
        local.get 19
        f64.load offset=40
        f32.demote_f64
        f32.store offset=20
        local.get 1
        local.get 4
        f32.demote_f64
        f32.store offset=16
        local.get 0
        i32.const 3
        i32.eq
        br_if 0 (;@2;)
        local.get 19
        f64.load offset=48
        local.set 4
        local.get 1
        local.get 19
        f64.load offset=56
        f32.demote_f64
        f32.store offset=28
        local.get 1
        local.get 4
        f32.demote_f64
        f32.store offset=24
      end
      i32.const 1
      local.get 0
      i32.const 1
      i32.sub
      i32.shl
      i32.const 1
      i32.shr_u
    end
    local.get 19
    i32.const 128
    i32.add
    global.set 0)
  ;; Function 2961
  ;; Public source: SkDQuad::FindExtrema(double const*, double*) | src/pathops/SkPathOpsQuad.cpp | match: exact
  (func $fn_2961 (type 3) (param i32 i32) (result i32)
    (local f64 f64 i32)
    block  ;; label = @1
      local.get 0
      f64.load
      local.get 0
      f64.load offset=16
      local.tee 3
      f64.sub
      local.tee 2
      f64.const 0x0p+0 (;=0;)
      f64.eq
      br_if 0 (;@1;)
      local.get 0
      f64.load offset=32
      local.get 2
      local.get 3
      f64.sub
      f64.add
      local.tee 3
      f64.const 0x0p+0 (;=0;)
      f64.eq
      br_if 0 (;@1;)
      local.get 2
      f64.neg
      local.get 2
      local.get 2
      f64.const 0x0p+0 (;=0;)
      f64.lt
      local.tee 0
      select
      local.tee 2
      local.get 3
      f64.neg
      local.get 3
      local.get 0
      select
      local.tee 3
      f64.ge
      br_if 0 (;@1;)
      local.get 2
      local.get 3
      f64.div
      local.tee 2
      f64.const 0x0p+0 (;=0;)
      f64.eq
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      f64.store
      i32.const 1
      local.set 4
    end
    local.get 4)
  ;; Function 2962
  ;; Public source: SkDQuad::dxdyAtT(double) const | src/pathops/SkPathOpsQuad.cpp | match: exact
  (func $fn_2962 (type 29) (param i32 i32 f64)
    (local f64 f64 f64 f64 f64 f64)
    local.get 0
    local.get 2
    f64.const -0x1p+0 (;=-1;)
    f64.add
    local.tee 3
    local.get 1
    f64.load
    local.tee 5
    f64.mul
    f64.const 0x1p+0 (;=1;)
    local.get 2
    local.get 2
    f64.add
    f64.sub
    local.tee 4
    local.get 1
    f64.load offset=16
    f64.mul
    f64.add
    local.get 2
    local.get 1
    f64.load offset=32
    local.tee 6
    f64.mul
    f64.add
    local.tee 7
    f64.store
    local.get 0
    local.get 3
    local.get 1
    f64.load offset=8
    local.tee 3
    f64.mul
    local.get 4
    local.get 1
    f64.load offset=24
    f64.mul
    f64.add
    local.get 2
    local.get 1
    f64.load offset=40
    local.tee 4
    f64.mul
    f64.add
    local.tee 8
    f64.store offset=8
    block  ;; label = @1
      local.get 7
      f64.const 0x0p+0 (;=0;)
      f64.ne
      br_if 0 (;@1;)
      local.get 8
      f64.const 0x0p+0 (;=0;)
      f64.ne
      br_if 0 (;@1;)
      local.get 2
      f64.const 0x0p+0 (;=0;)
      f64.ne
      local.get 2
      f64.const 0x1p+0 (;=1;)
      f64.ne
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 4
        local.get 3
        f64.sub
        f64.store offset=8
        local.get 0
        local.get 6
        local.get 5
        f64.sub
        f64.store
        return
      end
      i32.const 42743
      i32.const 0
      call $fn_423
    end)
  ;; Function 2963
  ;; Public source: SkDQuad::RootsReal(double, double, double, double*) | src/pathops/SkPathOpsQuad.cpp | match: exact
  (func $fn_2963 (type 104) (param f64 f64 f64 i32) (result i32)
    (local f64 f64 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        f64.const 0x0p+0 (;=0;)
        f64.eq
        if  ;; label = @3
          local.get 1
          f64.abs
          f64.const 0x1p-23 (;=1.19209e-07;)
          f64.lt
          if  ;; label = @4
            br 2 (;@2;)
          end
          br 2 (;@1;)
        end
        local.get 2
        local.get 0
        f64.div
        local.set 4
        local.get 1
        local.get 0
        local.get 0
        f64.add
        f64.div
        local.set 5
        block  ;; label = @3
          local.get 0
          f64.abs
          f64.const 0x1p-23 (;=1.19209e-07;)
          f64.lt
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          f64.abs
          f64.const 0x1p+23 (;=8.38861e+06;)
          f64.gt
          local.get 4
          f64.abs
          f64.const 0x1p+23 (;=8.38861e+06;)
          f64.gt
          i32.or
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          f64.abs
          f64.const 0x1p-23 (;=1.19209e-07;)
          f64.lt
          if  ;; label = @4
            br 2 (;@2;)
          end
          br 2 (;@1;)
        end
        local.get 5
        local.get 5
        f64.mul
        local.tee 0
        local.get 4
        call $fn_946
        local.set 6
        block (result i32)  ;; label = @3
          local.get 0
          local.get 4
          f64.lt
          if  ;; label = @4
            i32.const 0
            local.get 6
            i32.eqz
            br_if 1 (;@3;)
            drop
          end
          local.get 3
          local.get 0
          local.get 4
          f64.sub
          f64.sqrt
          f64.const 0x0p+0 (;=0;)
          local.get 0
          local.get 4
          f64.gt
          select
          local.tee 0
          local.get 5
          f64.sub
          local.tee 1
          f64.store
          local.get 3
          local.get 0
          f64.neg
          local.get 5
          f64.sub
          local.tee 0
          f64.store offset=8
          i32.const 1
          i32.const 2
          local.get 1
          local.get 0
          call $fn_946
          select
        end
        return
      end
      local.get 3
      f64.const 0x0p+0 (;=0;)
      f64.store
      local.get 2
      f64.const 0x0p+0 (;=0;)
      f64.eq
      return
    end
    local.get 3
    local.get 2
    f64.neg
    local.get 1
    f64.div
    f64.store
    i32.const 1)
  ;; Function 2964
  ;; Public source: SkDCubic::subDivide(double, double) const | src/pathops/SkPathOpsCubic.cpp | match: exact
  (func $fn_2964 (type 114) (param i32 i32 f64 f64)
    (local v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 i32 i32 i32 f64 f64 f64)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 15
    global.set 0
    block  ;; label = @1
      local.get 2
      f64.const 0x0p+0 (;=0;)
      f64.ne
      local.tee 17
      local.get 3
      f64.const 0x1p+0 (;=1;)
      f64.ne
      local.tee 16
      i32.and
      i32.eqz
      if  ;; label = @2
        block  ;; label = @3
          local.get 17
          br_if 0 (;@3;)
          local.get 16
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          v128.load align=8
          v128.store align=8
          local.get 0
          local.get 1
          v128.load offset=48 align=8
          v128.store offset=48 align=8
          local.get 0
          local.get 1
          v128.load offset=32 align=8
          v128.store offset=32 align=8
          local.get 0
          local.get 1
          v128.load offset=16 align=8
          v128.store offset=16 align=8
          br 2 (;@1;)
        end
        block (result f64)  ;; label = @3
          local.get 3
          local.get 2
          local.get 2
          f64.const 0x0p+0 (;=0;)
          f64.eq
          local.tee 16
          select
          local.tee 2
          f64.const 0x1p-1 (;=0.5;)
          f64.eq
          if  ;; label = @4
            local.get 15
            local.get 1
            v128.load align=8
            v128.store align=8
            local.get 15
            local.get 1
            v128.load align=8
            local.tee 4
            local.get 1
            v128.load offset=16 align=8
            local.tee 5
            f64x2.add
            v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
            f64x2.mul
            v128.store offset=16 align=8
            local.get 15
            local.get 4
            local.get 5
            local.get 5
            f64x2.add
            f64x2.add
            local.get 1
            v128.load offset=32 align=8
            local.tee 6
            f64x2.add
            v128.const i32x4 0x00000000 0x3fd00000 0x00000000 0x3fd00000
            f64x2.mul
            v128.store offset=32 align=8
            local.get 15
            local.get 4
            local.get 5
            local.get 6
            f64x2.add
            v128.const i32x4 0x00000000 0x40080000 0x00000000 0x40080000
            f64x2.mul
            f64x2.add
            local.get 1
            v128.load offset=48 align=8
            local.tee 4
            f64x2.add
            v128.const i32x4 0x00000000 0x3fc00000 0x00000000 0x3fc00000
            f64x2.mul
            v128.store offset=48 align=8
            local.get 15
            local.get 5
            f64x2.extract_lane 0
            local.get 6
            f64x2.extract_lane 0
            local.tee 19
            local.get 19
            f64.add
            f64.add
            local.get 4
            f64x2.extract_lane 0
            local.tee 3
            f64.add
            f64.const 0x1p-2 (;=0.25;)
            f64.mul
            f64.store offset=64
            local.get 15
            local.get 1
            v128.load offset=48 align=8
            v128.store offset=96 align=8
            local.get 6
            f64x2.extract_lane 1
            local.tee 18
            local.get 4
            f64x2.extract_lane 1
            local.tee 2
            f64.add
            f64.const 0x1p-1 (;=0.5;)
            f64.mul
            local.set 20
            local.get 5
            f64x2.extract_lane 1
            local.get 18
            local.get 18
            f64.add
            f64.add
            local.get 2
            f64.add
            f64.const 0x1p-2 (;=0.25;)
            f64.mul
            local.set 18
            local.get 19
            local.get 3
            f64.add
            f64.const 0x1p-1 (;=0.5;)
            f64.mul
            br 1 (;@3;)
          end
          local.get 1
          v128.load offset=32 align=8
          local.set 9
          local.get 1
          v128.load offset=16 align=8
          local.set 6
          local.get 15
          local.get 1
          v128.load align=8
          local.tee 4
          v128.store align=8
          local.get 15
          local.get 4
          local.get 2
          f64x2.splat
          local.tee 8
          local.get 6
          local.get 4
          f64x2.sub
          f64x2.mul
          f64x2.add
          local.tee 4
          v128.store offset=16 align=8
          local.get 15
          local.get 4
          local.get 8
          local.get 6
          local.get 8
          local.get 9
          local.get 6
          f64x2.sub
          f64x2.mul
          f64x2.add
          local.tee 10
          local.get 4
          f64x2.sub
          f64x2.mul
          f64x2.add
          local.tee 5
          v128.store offset=32 align=8
          local.get 15
          local.get 1
          v128.load offset=48 align=8
          local.tee 4
          v128.store offset=96 align=8
          local.get 15
          local.get 10
          local.get 8
          local.get 9
          local.get 8
          local.get 4
          local.get 9
          f64x2.sub
          f64x2.mul
          f64x2.add
          local.tee 6
          local.get 10
          f64x2.sub
          f64x2.mul
          f64x2.add
          local.tee 4
          f64x2.extract_lane 0
          f64.store offset=64
          local.get 15
          local.get 5
          local.get 8
          local.get 4
          local.get 5
          f64x2.sub
          f64x2.mul
          f64x2.add
          v128.store offset=48 align=8
          local.get 4
          f64x2.extract_lane 1
          local.set 18
          local.get 6
          f64x2.extract_lane 1
          local.set 20
          local.get 6
          f64x2.extract_lane 0
        end
        local.set 2
        local.get 15
        local.get 20
        f64.store offset=88
        local.get 15
        local.get 2
        f64.store offset=80
        local.get 15
        local.get 18
        f64.store offset=72
        local.get 0
        local.get 15
        i32.const 0
        i32.const 48
        local.get 16
        select
        i32.add
        local.tee 1
        v128.load align=8
        v128.store align=8
        local.get 0
        local.get 1
        v128.load offset=48 align=8
        v128.store offset=48 align=8
        local.get 0
        local.get 1
        v128.load offset=32 align=8
        v128.store offset=32 align=8
        local.get 0
        local.get 1
        v128.load offset=16 align=8
        v128.store offset=16 align=8
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      v128.load align=8
      local.tee 7
      local.get 2
      f64x2.splat
      local.tee 5
      local.get 1
      v128.load offset=16 align=8
      local.tee 11
      local.get 7
      f64x2.sub
      local.tee 14
      f64x2.mul
      f64x2.add
      local.tee 4
      local.get 5
      local.get 11
      local.get 5
      local.get 1
      v128.load offset=32 align=8
      local.tee 12
      local.get 11
      f64x2.sub
      local.tee 8
      f64x2.mul
      f64x2.add
      local.tee 6
      local.get 4
      f64x2.sub
      f64x2.mul
      f64x2.add
      local.tee 4
      local.get 5
      local.get 6
      local.get 5
      local.get 12
      local.get 5
      local.get 1
      v128.load offset=48 align=8
      local.get 12
      f64x2.sub
      local.tee 13
      f64x2.mul
      f64x2.add
      local.get 6
      f64x2.sub
      f64x2.mul
      f64x2.add
      local.get 4
      f64x2.sub
      f64x2.mul
      f64x2.add
      local.tee 9
      v128.store align=8
      local.get 0
      local.get 7
      local.get 3
      f64x2.splat
      local.tee 5
      local.get 14
      f64x2.mul
      f64x2.add
      local.tee 4
      local.get 5
      local.get 11
      local.get 5
      local.get 8
      f64x2.mul
      f64x2.add
      local.tee 6
      local.get 4
      f64x2.sub
      f64x2.mul
      f64x2.add
      local.tee 4
      local.get 5
      local.get 6
      local.get 5
      local.get 12
      local.get 3
      local.get 13
      f64x2.extract_lane 0
      f64.mul
      f64x2.splat
      local.get 3
      local.get 13
      f64x2.extract_lane 1
      f64.mul
      f64x2.replace_lane 1
      f64x2.add
      local.get 6
      f64x2.sub
      f64x2.mul
      f64x2.add
      local.get 4
      f64x2.sub
      f64x2.mul
      f64x2.add
      local.tee 10
      v128.store offset=48 align=8
      local.get 0
      local.get 7
      local.get 2
      local.get 3
      local.get 3
      f64.add
      f64.add
      f64.const 0x1.8p+1 (;=3;)
      f64.div
      f64x2.splat
      local.tee 5
      local.get 14
      f64x2.mul
      f64x2.add
      local.tee 4
      local.get 5
      local.get 11
      local.get 5
      local.get 8
      f64x2.mul
      f64x2.add
      local.tee 6
      local.get 4
      f64x2.sub
      f64x2.mul
      f64x2.add
      local.tee 4
      local.get 5
      local.get 6
      local.get 5
      local.get 12
      local.get 5
      local.get 13
      f64x2.mul
      f64x2.add
      local.get 6
      f64x2.sub
      f64x2.mul
      f64x2.add
      local.get 4
      f64x2.sub
      f64x2.mul
      f64x2.add
      v128.const i32x4 0x00000000 0x403b0000 0x00000000 0x403b0000
      f64x2.mul
      local.get 9
      f64x2.sub
      local.get 10
      v128.const i32x4 0x00000000 0x40200000 0x00000000 0x40200000
      f64x2.mul
      f64x2.sub
      local.tee 5
      local.get 5
      f64x2.add
      local.get 7
      local.get 2
      local.get 2
      f64.add
      local.get 3
      f64.add
      f64.const 0x1.8p+1 (;=3;)
      f64.div
      f64x2.splat
      local.tee 7
      local.get 14
      f64x2.mul
      f64x2.add
      local.tee 4
      local.get 7
      local.get 11
      local.get 7
      local.get 8
      f64x2.mul
      f64x2.add
      local.tee 6
      local.get 4
      f64x2.sub
      f64x2.mul
      f64x2.add
      local.tee 4
      local.get 7
      local.get 6
      local.get 7
      local.get 12
      local.get 7
      local.get 13
      f64x2.mul
      f64x2.add
      local.get 6
      f64x2.sub
      f64x2.mul
      f64x2.add
      local.get 4
      f64x2.sub
      f64x2.mul
      f64x2.add
      v128.const i32x4 0x00000000 0x403b0000 0x00000000 0x403b0000
      f64x2.mul
      local.get 9
      v128.const i32x4 0x00000000 0x40200000 0x00000000 0x40200000
      f64x2.mul
      f64x2.sub
      local.get 10
      f64x2.sub
      local.tee 4
      f64x2.sub
      v128.const i32x4 0x00000000 0x40320000 0x00000000 0x40320000
      f64x2.div
      v128.store offset=32 align=8
      local.get 0
      local.get 4
      local.get 4
      f64x2.add
      local.get 5
      f64x2.sub
      v128.const i32x4 0x00000000 0x40320000 0x00000000 0x40320000
      f64x2.div
      v128.store offset=16 align=8
    end
    local.get 15
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 2965
  ;; Public source: void SkTIntroSort<double, void SkTQSort<double>(double*, double*)::'lambda'(double const&, double const&)>(int, double*, int, void SkTQSort<double>(double*, double*)::'lambda'(double const&, double const&) const&) | src/pathops/SkOpAngle.cpp (shared by several files) | match: exact
  (func $fn_2965 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 f64 f64)
    local.get 2
    i32.const 32
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        local.get 0
        i32.eqz
        if  ;; label = @3
          local.get 1
          local.tee 3
          i32.const 8
          i32.sub
          local.set 6
          local.get 2
          local.tee 4
          i32.const 2
          i32.ge_u
          if  ;; label = @4
            local.get 4
            i32.const 1
            i32.shr_u
            local.set 5
            loop  ;; label = @5
              local.get 6
              local.get 5
              i32.const 3
              i32.shl
              i32.add
              f64.load
              local.set 7
              block  ;; label = @6
                local.get 5
                local.tee 2
                local.tee 0
                i32.const 1
                i32.shl
                local.tee 1
                local.get 4
                i32.gt_u
                br_if 0 (;@6;)
                loop  ;; label = @7
                  local.get 7
                  local.get 6
                  local.get 1
                  local.get 4
                  i32.ge_u
                  if (result i32)  ;; label = @8
                    local.get 1
                  else
                    local.get 1
                    local.get 3
                    local.get 1
                    i32.const 3
                    i32.shl
                    i32.add
                    local.tee 0
                    i32.const 8
                    i32.sub
                    f64.load
                    local.get 0
                    f64.load
                    f64.lt
                    i32.or
                  end
                  local.tee 0
                  i32.const 3
                  i32.shl
                  i32.add
                  f64.load
                  local.tee 8
                  f64.lt
                  i32.eqz
                  if  ;; label = @8
                    local.get 2
                    local.set 0
                    br 2 (;@6;)
                  end
                  local.get 6
                  local.get 2
                  i32.const 3
                  i32.shl
                  i32.add
                  local.get 8
                  f64.store
                  local.get 0
                  local.tee 2
                  i32.const 1
                  i32.shl
                  local.tee 1
                  local.get 4
                  i32.le_u
                  br_if 0 (;@7;)
                end
              end
              local.get 6
              local.get 0
              i32.const 3
              i32.shl
              i32.add
              local.get 7
              f64.store
              local.get 5
              i32.const 1
              i32.sub
              local.tee 5
              br_if 0 (;@5;)
            end
          end
          local.get 4
          i32.const 1
          i32.sub
          local.tee 4
          if  ;; label = @4
            loop  ;; label = @5
              block  ;; label = @6
                local.get 3
                f64.load
                local.set 8
                local.get 3
                local.get 3
                local.get 4
                i32.const 3
                i32.shl
                i32.add
                local.tee 0
                f64.load
                local.tee 7
                f64.store
                local.get 0
                local.get 8
                f64.store
                i32.const 2
                local.set 1
                i32.const 1
                local.set 2
                local.get 4
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 3
                  local.get 7
                  f64.store
                  br 1 (;@6;)
                end
                loop  ;; label = @7
                  local.get 6
                  local.get 2
                  i32.const 3
                  i32.shl
                  i32.add
                  local.get 6
                  local.get 1
                  local.get 4
                  i32.ge_u
                  if (result i32)  ;; label = @8
                    local.get 1
                  else
                    local.get 1
                    local.get 3
                    local.get 1
                    i32.const 3
                    i32.shl
                    i32.add
                    local.tee 0
                    i32.const 8
                    i32.sub
                    f64.load
                    local.get 0
                    f64.load
                    f64.lt
                    i32.or
                  end
                  local.tee 0
                  i32.const 3
                  i32.shl
                  i32.add
                  f64.load
                  f64.store
                  local.get 0
                  local.tee 2
                  i32.const 1
                  i32.shl
                  local.tee 1
                  local.get 4
                  i32.le_u
                  br_if 0 (;@7;)
                end
                block  ;; label = @7
                  local.get 2
                  local.tee 1
                  i32.const 2
                  i32.lt_u
                  br_if 0 (;@7;)
                  loop  ;; label = @8
                    local.get 6
                    local.get 0
                    i32.const 1
                    i32.shr_u
                    local.tee 1
                    i32.const 3
                    i32.shl
                    i32.add
                    f64.load
                    local.tee 8
                    local.get 7
                    f64.lt
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      local.set 1
                      br 2 (;@7;)
                    end
                    local.get 6
                    local.get 0
                    i32.const 3
                    i32.shl
                    i32.add
                    local.get 8
                    f64.store
                    local.get 0
                    i32.const 3
                    i32.gt_u
                    local.get 1
                    local.set 0
                    br_if 0 (;@8;)
                  end
                end
                local.get 6
                local.get 1
                i32.const 3
                i32.shl
                i32.add
                local.get 7
                f64.store
                local.get 4
                i32.const 1
                i32.sub
                local.tee 4
                br_if 1 (;@5;)
              end
            end
          end
          return
        end
        local.get 1
        local.get 2
        i32.const 2
        i32.shl
        i32.const 4
        i32.sub
        i32.const -8
        i32.and
        i32.add
        local.tee 4
        f64.load
        local.set 7
        local.get 4
        local.get 1
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        i32.const 8
        i32.sub
        local.tee 6
        f64.load
        f64.store
        local.get 6
        local.get 7
        f64.store
        local.get 1
        local.tee 4
        local.set 5
        loop  ;; label = @3
          local.get 7
          local.get 5
          f64.load
          local.tee 8
          f64.gt
          if  ;; label = @4
            local.get 5
            local.get 4
            f64.load
            f64.store
            local.get 4
            local.get 8
            f64.store
            local.get 4
            i32.const 8
            i32.add
            local.set 4
          end
          local.get 5
          i32.const 8
          i32.add
          local.tee 5
          local.get 6
          i32.lt_u
          br_if 0 (;@3;)
        end
        local.get 4
        f64.load
        local.set 7
        local.get 4
        local.get 6
        f64.load
        f64.store
        local.get 6
        local.get 7
        f64.store
        local.get 0
        i32.const 1
        i32.sub
        local.tee 0
        local.get 1
        local.get 4
        local.get 1
        i32.sub
        i32.const 3
        i32.shr_s
        local.tee 4
        local.get 3
        call $fn_2965
        local.get 1
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        i32.const 3
        i32.shl
        i32.add
        local.set 1
        local.get 2
        local.get 4
        i32.sub
        local.tee 2
        i32.const 33
        i32.ge_s
        br_if 0 (;@2;)
      end
    end
    local.get 2
    i32.const 2
    i32.ge_s
    if  ;; label = @1
      local.get 1
      local.get 2
      i32.const 3
      i32.shl
      i32.add
      i32.const 8
      i32.sub
      local.set 3
      local.get 1
      i32.const 8
      i32.add
      local.set 5
      local.get 1
      local.set 4
      loop  ;; label = @2
        local.get 5
        local.get 4
        f64.load offset=8
        local.tee 7
        local.get 4
        f64.load
        f64.lt
        if  ;; label = @3
          loop  ;; label = @4
            block  ;; label = @5
              local.get 5
              local.get 5
              i32.const 8
              i32.sub
              local.tee 2
              f64.load
              f64.store
              local.get 1
              local.get 2
              i32.ge_u
              br_if 0 (;@5;)
              local.get 5
              i32.const 16
              i32.sub
              local.set 4
              local.get 2
              local.set 5
              local.get 7
              local.get 4
              f64.load
              f64.lt
              br_if 1 (;@4;)
            end
          end
          local.get 2
          local.get 7
          f64.store
        end
        local.tee 4
        i32.const 8
        i32.add
        local.tee 5
        local.get 3
        i32.le_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 2966
  ;; Public source: SkDCubic::searchRoots(double*, int, double, SkDCubic::SearchAxis, double*) const | src/pathops/SkPathOpsCubic.cpp | match: exact
  (func $fn_2966 (type 200) (param i32 i32 i32 f64 i32 i32) (result i32)
    (local f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 29
    global.set 0
    local.get 1
    local.get 0
    v128.load align=8
    local.tee 36
    local.get 0
    v128.load offset=32 align=8
    local.tee 37
    local.get 0
    v128.load offset=16 align=8
    local.tee 35
    local.get 35
    f64x2.add
    f64x2.sub
    f64x2.add
    local.get 35
    i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 4 5 6 7
    local.tee 38
    local.get 0
    v128.load offset=48 align=8
    local.get 35
    local.get 37
    f64x2.sub
    v128.const i32x4 0x00000000 0x40080000 0x00000000 0x40080000
    f64x2.mul
    f64x2.add
    local.get 36
    f64x2.sub
    local.tee 37
    f64x2.mul
    local.tee 39
    f64x2.extract_lane 1
    local.get 39
    f64x2.extract_lane 0
    f64.sub
    local.get 35
    local.get 36
    f64x2.sub
    local.tee 35
    local.get 37
    local.get 35
    i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 4 5 6 7
    f64x2.mul
    local.tee 36
    f64x2.extract_lane 0
    local.get 36
    f64x2.extract_lane 1
    f64.sub
    local.get 35
    local.get 38
    f64x2.mul
    local.tee 35
    f64x2.extract_lane 0
    local.get 35
    f64x2.extract_lane 1
    f64.sub
    local.get 1
    local.get 2
    i32.const 3
    i32.shl
    i32.add
    call $fn_746
    local.get 2
    i32.add
    local.tee 30
    i32.const 3
    i32.shl
    local.tee 2
    i32.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x3ff00000
    v128.store align=8
    local.get 2
    i32.const 16
    i32.add
    i32.const 3
    i32.shr_s
    local.tee 2
    i32.const 2
    i32.ge_s
    if  ;; label = @1
      i32.const 64
      local.get 2
      i32.const 2
      i32.sub
      i32.clz
      i32.const 1
      i32.shl
      i32.sub
      local.get 1
      local.get 2
      local.get 29
      i32.const 15
      i32.add
      call $fn_2965
    end
    block  ;; label = @1
      local.get 30
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      i32.const 0
      local.set 2
      loop  ;; label = @2
        block  ;; label = @3
          local.get 1
          local.get 2
          local.tee 31
          i32.const 3
          i32.shl
          i32.add
          f64.load
          local.tee 15
          local.get 1
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          i32.const 3
          i32.shl
          i32.add
          f64.load
          local.tee 6
          f64.eq
          br_if 0 (;@3;)
          global.get 0
          i32.const 48
          i32.sub
          local.set 26
          block  ;; label = @4
            local.get 15
            local.get 6
            local.tee 25
            f64.add
            f64.const 0x1p-1 (;=0.5;)
            f64.mul
            local.tee 8
            f64.const 0x0p+0 (;=0;)
            f64.eq
            if  ;; label = @5
              local.get 26
              local.get 0
              v128.load align=8
              v128.store offset=32 align=8
              br 1 (;@4;)
            end
            local.get 8
            f64.const 0x1p+0 (;=1;)
            f64.eq
            if  ;; label = @5
              local.get 26
              local.get 0
              v128.load offset=48 align=8
              v128.store offset=32 align=8
              br 1 (;@4;)
            end
            local.get 26
            f64.const 0x1p+0 (;=1;)
            local.get 8
            f64.sub
            local.tee 6
            local.get 6
            local.get 6
            f64.mul
            local.tee 9
            f64.mul
            local.tee 12
            local.get 0
            f64.load
            f64.mul
            local.get 8
            local.get 9
            f64.const 0x1.8p+1 (;=3;)
            f64.mul
            f64.mul
            local.tee 9
            local.get 0
            f64.load offset=16
            f64.mul
            f64.add
            local.get 8
            local.get 8
            f64.mul
            local.tee 11
            local.get 6
            f64.const 0x1.8p+1 (;=3;)
            f64.mul
            f64.mul
            local.tee 6
            local.get 0
            f64.load offset=32
            f64.mul
            f64.add
            local.get 8
            local.get 11
            f64.mul
            local.tee 11
            local.get 0
            f64.load offset=48
            f64.mul
            f64.add
            f64.store offset=32
            local.get 26
            local.get 12
            local.get 0
            f64.load offset=8
            f64.mul
            local.get 9
            local.get 0
            f64.load offset=24
            f64.mul
            f64.add
            local.get 6
            local.get 0
            f64.load offset=40
            f64.mul
            f64.add
            local.get 11
            local.get 0
            f64.load offset=56
            f64.mul
            f64.add
            f64.store offset=40
          end
          local.get 8
          local.get 15
          f64.sub
          local.set 19
          local.get 4
          i32.const 3
          i32.shl
          local.tee 28
          local.get 26
          i32.const 32
          i32.add
          i32.add
          local.tee 32
          f64.load
          local.tee 16
          local.get 3
          f64.sub
          local.set 9
          local.get 26
          local.get 28
          i32.add
          local.set 33
          local.get 26
          i32.const 16
          i32.add
          local.get 28
          i32.add
          local.set 28
          local.get 0
          f64.load offset=56
          local.set 11
          local.get 0
          f64.load offset=40
          local.set 20
          local.get 0
          f64.load offset=24
          local.set 21
          local.get 0
          f64.load offset=8
          local.set 12
          local.get 0
          f64.load offset=48
          local.set 17
          local.get 0
          f64.load offset=32
          local.set 22
          local.get 0
          f64.load offset=16
          local.set 23
          local.get 0
          f64.load
          local.set 18
          loop  ;; label = @4
            block  ;; label = @5
              local.get 8
              local.get 19
              f64.const 0x1p-1 (;=0.5;)
              f64.mul
              local.tee 19
              f64.sub
              local.tee 6
              local.get 15
              local.get 6
              local.get 15
              f64.gt
              select
              local.tee 6
              f64.const 0x0p+0 (;=0;)
              f64.eq
              if  ;; label = @6
                local.get 26
                local.get 0
                v128.load align=8
                v128.store offset=16 align=8
                br 1 (;@5;)
              end
              local.get 6
              f64.const 0x1p+0 (;=1;)
              f64.eq
              if  ;; label = @6
                local.get 26
                local.get 0
                v128.load offset=48 align=8
                v128.store offset=16 align=8
                br 1 (;@5;)
              end
              local.get 26
              f64.const 0x1p+0 (;=1;)
              local.get 6
              f64.sub
              local.tee 7
              local.get 7
              local.get 7
              f64.mul
              local.tee 10
              f64.mul
              local.tee 13
              local.get 12
              f64.mul
              local.get 6
              local.get 10
              f64.const 0x1.8p+1 (;=3;)
              f64.mul
              f64.mul
              local.tee 10
              local.get 21
              f64.mul
              f64.add
              local.get 6
              local.get 6
              f64.mul
              local.tee 14
              local.get 7
              f64.const 0x1.8p+1 (;=3;)
              f64.mul
              f64.mul
              local.tee 7
              local.get 20
              f64.mul
              f64.add
              local.get 6
              local.get 14
              f64.mul
              local.tee 14
              local.get 11
              f64.mul
              f64.add
              f64.store offset=24
              local.get 26
              local.get 13
              local.get 18
              f64.mul
              local.get 10
              local.get 23
              f64.mul
              f64.add
              local.get 7
              local.get 22
              f64.mul
              f64.add
              local.get 14
              local.get 17
              f64.mul
              f64.add
              f64.store offset=16
            end
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 26
                    f64.load offset=16
                    local.get 26
                    f64.load offset=32
                    local.tee 10
                    f64.sub
                    f64.abs
                    f64.const 0x1p-24 (;=5.96046e-08;)
                    f64.lt
                    if  ;; label = @9
                      local.get 26
                      f64.load offset=24
                      local.get 26
                      f64.load offset=40
                      f64.sub
                      f64.abs
                      f64.const 0x1p-24 (;=5.96046e-08;)
                      f64.lt
                      br_if 1 (;@8;)
                    end
                    local.get 28
                    f64.load
                    local.get 3
                    f64.sub
                    local.set 7
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 9
                        f64.const 0x0p+0 (;=0;)
                        f64.gt
                        local.tee 34
                        if  ;; label = @11
                          local.get 7
                          local.get 9
                          f64.lt
                          i32.eqz
                          br_if 1 (;@10;)
                          br 2 (;@9;)
                        end
                        local.get 7
                        local.get 9
                        f64.gt
                        br_if 1 (;@9;)
                      end
                      local.get 8
                      local.get 19
                      f64.add
                      local.tee 6
                      local.get 25
                      f64.gt
                      br_if 1 (;@8;)
                      block  ;; label = @10
                        local.get 6
                        f64.const 0x0p+0 (;=0;)
                        f64.eq
                        if  ;; label = @11
                          local.get 26
                          local.get 0
                          v128.load align=8
                          v128.store align=8
                          br 1 (;@10;)
                        end
                        local.get 6
                        f64.const 0x1p+0 (;=1;)
                        f64.eq
                        if  ;; label = @11
                          local.get 26
                          local.get 0
                          v128.load offset=48 align=8
                          v128.store align=8
                          br 1 (;@10;)
                        end
                        local.get 26
                        f64.const 0x1p+0 (;=1;)
                        local.get 6
                        f64.sub
                        local.tee 7
                        local.get 7
                        local.get 7
                        f64.mul
                        local.tee 13
                        f64.mul
                        local.tee 14
                        local.get 12
                        f64.mul
                        local.get 6
                        local.get 13
                        f64.const 0x1.8p+1 (;=3;)
                        f64.mul
                        f64.mul
                        local.tee 13
                        local.get 21
                        f64.mul
                        f64.add
                        local.get 6
                        local.get 6
                        f64.mul
                        local.tee 24
                        local.get 7
                        f64.const 0x1.8p+1 (;=3;)
                        f64.mul
                        f64.mul
                        local.tee 7
                        local.get 20
                        f64.mul
                        f64.add
                        local.get 6
                        local.get 24
                        f64.mul
                        local.tee 24
                        local.get 11
                        f64.mul
                        f64.add
                        f64.store offset=8
                        local.get 26
                        local.get 14
                        local.get 18
                        f64.mul
                        local.get 13
                        local.get 23
                        f64.mul
                        f64.add
                        local.get 7
                        local.get 22
                        f64.mul
                        f64.add
                        local.get 24
                        local.get 17
                        f64.mul
                        f64.add
                        f64.store
                      end
                      local.get 26
                      f64.load
                      local.get 10
                      f64.sub
                      f64.abs
                      f64.const 0x1p-24 (;=5.96046e-08;)
                      f64.lt
                      if  ;; label = @10
                        local.get 26
                        f64.load offset=8
                        local.get 26
                        f64.load offset=40
                        f64.sub
                        f64.abs
                        f64.const 0x1p-24 (;=5.96046e-08;)
                        f64.lt
                        br_if 2 (;@8;)
                      end
                      local.get 33
                      f64.load
                      local.get 3
                      f64.sub
                      local.set 7
                      local.get 34
                      if  ;; label = @10
                        local.get 7
                        local.get 9
                        f64.ge
                        i32.eqz
                        br_if 1 (;@9;)
                        br 3 (;@7;)
                      end
                      local.get 7
                      local.get 9
                      f64.le
                      br_if 2 (;@7;)
                    end
                    local.get 12
                    local.set 9
                    block (result f64)  ;; label = @9
                      local.get 18
                      local.get 6
                      f64.const 0x0p+0 (;=0;)
                      f64.eq
                      br_if 0 (;@9;)
                      drop
                      local.get 11
                      local.set 9
                      local.get 17
                      local.get 6
                      f64.const 0x1p+0 (;=1;)
                      f64.eq
                      br_if 0 (;@9;)
                      drop
                      f64.const 0x1p+0 (;=1;)
                      local.get 6
                      f64.sub
                      local.tee 8
                      local.get 8
                      local.get 8
                      f64.mul
                      local.tee 7
                      f64.mul
                      local.tee 16
                      local.get 12
                      f64.mul
                      local.get 6
                      local.get 7
                      f64.const 0x1.8p+1 (;=3;)
                      f64.mul
                      f64.mul
                      local.tee 7
                      local.get 21
                      f64.mul
                      f64.add
                      local.get 6
                      local.get 6
                      f64.mul
                      local.tee 10
                      local.get 8
                      f64.const 0x1.8p+1 (;=3;)
                      f64.mul
                      f64.mul
                      local.tee 8
                      local.get 20
                      f64.mul
                      f64.add
                      local.get 6
                      local.get 10
                      f64.mul
                      local.tee 10
                      local.get 9
                      f64.mul
                      f64.add
                      local.set 9
                      local.get 16
                      local.get 18
                      f64.mul
                      local.get 7
                      local.get 23
                      f64.mul
                      f64.add
                      local.get 8
                      local.get 22
                      f64.mul
                      f64.add
                      local.get 10
                      local.get 17
                      f64.mul
                      f64.add
                    end
                    local.set 8
                    local.get 26
                    local.get 9
                    f64.store offset=40
                    local.get 26
                    local.get 8
                    f64.store offset=32
                    local.get 32
                    f64.load
                    local.tee 16
                    local.get 3
                    f64.sub
                    local.tee 7
                    local.set 9
                    local.get 6
                    local.set 8
                    br 2 (;@6;)
                  end
                  f64.const -0x1p+0 (;=-1;)
                  local.set 6
                  br 2 (;@5;)
                end
                local.get 16
                local.get 3
                f64.sub
                local.set 7
                local.get 8
                local.set 6
              end
              local.get 7
              f64.abs
              f64.const 0x1p-23 (;=1.19209e-07;)
              f64.lt
              i32.eqz
              br_if 1 (;@4;)
            end
          end
          local.get 6
          f64.const 0x0p+0 (;=0;)
          f64.ge
          i32.eqz
          br_if 0 (;@3;)
          local.get 27
          i32.const 2
          i32.gt_s
          if  ;; label = @4
            i32.const 0
            local.set 27
            br 3 (;@1;)
          end
          local.get 5
          local.get 27
          i32.const 3
          i32.shl
          i32.add
          local.get 6
          f64.store
          local.get 27
          i32.const 1
          i32.add
          local.set 27
        end
        local.get 30
        local.get 31
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 29
    i32.const 16
    i32.add
    global.set 0
    local.get 27)
  ;; Function 2967
  ;; Public source: SkDCubic::hullIntersects(SkDPoint const*, int, bool*) const | src/pathops/SkPathOpsCubic.cpp | match: exact
  (func $fn_2967 (type 8) (param i32 i32 i32 i32) (result i32)
    (local f64 f64 f64 f64 f64 f64 f64 f64 f64 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 19
    global.set 0
    global.get 0
    i32.const -64
    i32.add
    local.tee 18
    global.set 0
    block  ;; label = @1
      local.get 0
      local.tee 13
      f64.load offset=8
      local.tee 4
      local.get 13
      f64.load offset=24
      local.tee 5
      f64.gt
      i32.eqz
      if  ;; label = @2
        local.get 4
        local.get 5
        f64.ne
        br_if 1 (;@1;)
        local.get 13
        f64.load
        local.get 13
        f64.load offset=16
        f64.gt
        i32.eqz
        br_if 1 (;@1;)
      end
      i32.const 1
      local.set 15
      local.get 5
      local.set 4
    end
    block  ;; label = @1
      local.get 4
      local.get 13
      f64.load offset=40
      local.tee 5
      f64.gt
      i32.eqz
      if  ;; label = @2
        local.get 4
        local.get 5
        f64.ne
        br_if 1 (;@1;)
        local.get 13
        local.get 15
        i32.const 4
        i32.shl
        i32.add
        f64.load
        local.get 13
        f64.load offset=32
        f64.gt
        i32.eqz
        br_if 1 (;@1;)
      end
      i32.const 2
      local.set 15
      local.get 5
      local.set 4
    end
    block  ;; label = @1
      local.get 4
      local.get 13
      f64.load offset=56
      local.tee 5
      f64.gt
      i32.eqz
      if  ;; label = @2
        local.get 4
        local.get 5
        f64.ne
        br_if 1 (;@1;)
        local.get 13
        local.get 15
        i32.const 4
        i32.shl
        i32.add
        f64.load
        local.get 13
        f64.load offset=48
        f64.gt
        i32.eqz
        br_if 1 (;@1;)
      end
      i32.const 3
      local.set 15
    end
    local.get 19
    local.get 15
    i32.store8 offset=12
    local.get 15
    i32.const 3
    i32.xor
    local.set 21
    local.get 18
    local.get 15
    i32.const 4
    i32.shl
    i32.add
    local.set 22
    i32.const -1
    local.set 0
    i32.const -1
    local.set 17
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 14
                  local.get 15
                  i32.eq
                  br_if 0 (;@7;)
                  i32.const 1
                  i32.const 3
                  local.get 14
                  local.get 15
                  i32.xor
                  i32.sub
                  i32.shr_u
                  local.tee 16
                  local.get 21
                  i32.xor
                  local.set 20
                  local.get 14
                  local.get 16
                  i32.xor
                  i32.const 3
                  i32.xor
                  local.set 16
                  local.get 13
                  local.get 15
                  local.get 14
                  local.get 18
                  call $fn_2986
                  i32.eqz
                  br_if 4 (;@3;)
                  local.get 18
                  local.get 16
                  i32.const 4
                  i32.shl
                  i32.add
                  f64.load offset=8
                  local.get 22
                  f64.load offset=8
                  local.tee 4
                  f64.sub
                  local.tee 5
                  f64.const 0x0p+0 (;=0;)
                  f64.gt
                  local.get 5
                  f64.const 0x0p+0 (;=0;)
                  f64.ge
                  i32.add
                  local.tee 16
                  local.get 18
                  local.get 20
                  i32.const 4
                  i32.shl
                  i32.add
                  f64.load offset=8
                  local.get 4
                  f64.sub
                  local.tee 4
                  f64.const 0x0p+0 (;=0;)
                  f64.gt
                  local.get 4
                  f64.const 0x0p+0 (;=0;)
                  f64.ge
                  i32.add
                  local.tee 20
                  i32.xor
                  i32.const 2
                  i32.eq
                  if  ;; label = @8
                    local.get 0
                    i32.const 0
                    i32.lt_s
                    if  ;; label = @9
                      local.get 14
                      local.set 0
                      br 2 (;@7;)
                    end
                    local.get 19
                    i32.const 768
                    i32.store16 offset=12 align=1
                    i32.const 2
                    local.set 16
                    local.get 13
                    f64.load offset=16
                    local.tee 4
                    local.get 13
                    f64.load
                    local.tee 7
                    f64.eq
                    local.get 13
                    f64.load offset=8
                    local.tee 8
                    local.get 13
                    f64.load offset=24
                    local.tee 9
                    f64.eq
                    i32.and
                    br_if 6 (;@2;)
                    local.get 13
                    f64.load offset=48
                    local.tee 6
                    local.get 4
                    f64.eq
                    local.get 13
                    f64.load offset=56
                    local.tee 11
                    local.get 9
                    f64.eq
                    i32.and
                    br_if 6 (;@2;)
                    i32.const 1
                    local.set 16
                    local.get 7
                    local.get 13
                    f64.load offset=32
                    local.tee 5
                    f64.eq
                    local.get 13
                    f64.load offset=40
                    local.tee 12
                    local.get 8
                    f64.eq
                    i32.and
                    br_if 6 (;@2;)
                    local.get 5
                    local.get 6
                    f64.eq
                    local.get 11
                    local.get 12
                    f64.eq
                    i32.and
                    br_if 6 (;@2;)
                    local.get 14
                    local.set 0
                    local.get 5
                    local.get 6
                    f64.sub
                    local.tee 10
                    local.get 10
                    f64.mul
                    local.get 12
                    local.get 11
                    f64.sub
                    local.tee 10
                    local.get 10
                    f64.mul
                    f64.add
                    local.tee 10
                    local.get 5
                    local.get 7
                    f64.sub
                    local.tee 5
                    local.get 5
                    f64.mul
                    local.get 12
                    local.get 8
                    f64.sub
                    local.tee 5
                    local.get 5
                    f64.mul
                    f64.add
                    local.tee 5
                    local.get 5
                    local.get 10
                    f64.gt
                    select
                    local.tee 5
                    local.get 4
                    local.get 6
                    f64.sub
                    local.tee 6
                    local.get 6
                    f64.mul
                    local.get 9
                    local.get 11
                    f64.sub
                    local.tee 6
                    local.get 6
                    f64.mul
                    f64.add
                    local.tee 6
                    local.get 4
                    local.get 7
                    f64.sub
                    local.tee 4
                    local.get 4
                    f64.mul
                    local.get 9
                    local.get 8
                    f64.sub
                    local.tee 4
                    local.get 4
                    f64.mul
                    f64.add
                    local.tee 4
                    local.get 4
                    local.get 6
                    f64.gt
                    select
                    local.tee 4
                    local.get 4
                    local.get 5
                    f64.gt
                    select
                    f64.abs
                    f64.const 0x1p-23 (;=1.19209e-07;)
                    f64.lt
                    i32.eqz
                    br_if 1 (;@7;)
                    br 3 (;@5;)
                  end
                  local.get 14
                  local.get 17
                  local.get 16
                  local.get 20
                  i32.eq
                  select
                  local.set 17
                end
                local.get 14
                i32.const 1
                i32.add
                local.tee 14
                i32.const 4
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 0
              i32.const 0
              i32.ge_s
              br_if 1 (;@4;)
              local.get 17
              i32.const 0
              i32.lt_s
              br_if 1 (;@4;)
              local.get 17
              i32.const 3
              i32.xor
              local.set 21
              local.get 18
              local.get 17
              i32.const 4
              i32.shl
              i32.add
              local.set 22
              i32.const -1
              local.set 15
              i32.const 0
              local.set 14
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 14
                  local.get 17
                  i32.eq
                  br_if 0 (;@7;)
                  i32.const 1
                  i32.const 3
                  local.get 14
                  local.get 17
                  i32.xor
                  i32.sub
                  i32.shr_u
                  local.tee 16
                  local.get 21
                  i32.xor
                  local.set 20
                  local.get 14
                  local.get 16
                  i32.xor
                  i32.const 3
                  i32.xor
                  local.set 16
                  local.get 13
                  local.get 17
                  local.get 14
                  local.get 18
                  call $fn_2986
                  i32.eqz
                  br_if 4 (;@3;)
                  local.get 18
                  local.get 16
                  i32.const 4
                  i32.shl
                  i32.add
                  f64.load offset=8
                  local.get 22
                  f64.load offset=8
                  local.tee 4
                  f64.sub
                  local.tee 5
                  f64.const 0x0p+0 (;=0;)
                  f64.gt
                  local.get 5
                  f64.const 0x0p+0 (;=0;)
                  f64.ge
                  i32.add
                  local.tee 16
                  local.get 18
                  local.get 20
                  i32.const 4
                  i32.shl
                  i32.add
                  f64.load offset=8
                  local.get 4
                  f64.sub
                  local.tee 4
                  f64.const 0x0p+0 (;=0;)
                  f64.gt
                  local.get 4
                  f64.const 0x0p+0 (;=0;)
                  f64.ge
                  i32.add
                  local.tee 20
                  i32.xor
                  i32.const 2
                  i32.ne
                  if  ;; label = @8
                    local.get 14
                    local.get 15
                    local.get 16
                    local.get 20
                    i32.eq
                    select
                    local.set 15
                    br 1 (;@7;)
                  end
                  local.get 0
                  i32.const 0
                  i32.lt_s
                  if  ;; label = @8
                    local.get 14
                    local.set 0
                    br 1 (;@7;)
                  end
                  local.get 19
                  i32.const 768
                  i32.store16 offset=12 align=1
                  i32.const 2
                  local.set 16
                  local.get 13
                  f64.load offset=16
                  local.tee 4
                  local.get 13
                  f64.load
                  local.tee 7
                  f64.eq
                  local.get 13
                  f64.load offset=8
                  local.tee 8
                  local.get 13
                  f64.load offset=24
                  local.tee 9
                  f64.eq
                  i32.and
                  br_if 5 (;@2;)
                  local.get 13
                  f64.load offset=48
                  local.tee 6
                  local.get 4
                  f64.eq
                  local.get 13
                  f64.load offset=56
                  local.tee 11
                  local.get 9
                  f64.eq
                  i32.and
                  br_if 5 (;@2;)
                  i32.const 1
                  local.set 16
                  local.get 7
                  local.get 13
                  f64.load offset=32
                  local.tee 5
                  f64.eq
                  local.get 13
                  f64.load offset=40
                  local.tee 12
                  local.get 8
                  f64.eq
                  i32.and
                  br_if 5 (;@2;)
                  local.get 5
                  local.get 6
                  f64.eq
                  local.get 11
                  local.get 12
                  f64.eq
                  i32.and
                  br_if 5 (;@2;)
                  local.get 14
                  local.set 0
                  local.get 5
                  local.get 6
                  f64.sub
                  local.tee 10
                  local.get 10
                  f64.mul
                  local.get 12
                  local.get 11
                  f64.sub
                  local.tee 10
                  local.get 10
                  f64.mul
                  f64.add
                  local.tee 10
                  local.get 5
                  local.get 7
                  f64.sub
                  local.tee 5
                  local.get 5
                  f64.mul
                  local.get 12
                  local.get 8
                  f64.sub
                  local.tee 5
                  local.get 5
                  f64.mul
                  f64.add
                  local.tee 5
                  local.get 5
                  local.get 10
                  f64.gt
                  select
                  local.tee 5
                  local.get 4
                  local.get 6
                  f64.sub
                  local.tee 6
                  local.get 6
                  f64.mul
                  local.get 9
                  local.get 11
                  f64.sub
                  local.tee 6
                  local.get 6
                  f64.mul
                  f64.add
                  local.tee 6
                  local.get 4
                  local.get 7
                  f64.sub
                  local.tee 4
                  local.get 4
                  f64.mul
                  local.get 9
                  local.get 8
                  f64.sub
                  local.tee 4
                  local.get 4
                  f64.mul
                  f64.add
                  local.tee 4
                  local.get 4
                  local.get 6
                  f64.gt
                  select
                  local.tee 4
                  local.get 4
                  local.get 5
                  f64.gt
                  select
                  f64.abs
                  f64.const 0x1p-23 (;=1.19209e-07;)
                  f64.lt
                  br_if 2 (;@5;)
                end
                local.get 14
                i32.const 1
                i32.add
                local.tee 14
                i32.const 4
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 17
              local.get 17
              local.get 15
              local.get 15
              i32.const 0
              i32.lt_s
              select
              local.get 0
              i32.const 0
              i32.ge_s
              select
              local.set 15
              br 1 (;@4;)
            end
            i32.const 2
            i32.const 1
            local.get 4
            local.get 5
            f64.lt
            select
            local.set 16
            br 2 (;@2;)
          end
          local.get 19
          local.get 15
          i32.store8 offset=12
          i32.const 3
          local.set 14
          local.get 19
          i32.const 1
          i32.const 3
          local.get 15
          i32.const 3
          i32.xor
          local.get 0
          local.get 0
          i32.const 0
          i32.lt_s
          select
          local.tee 0
          local.get 15
          i32.xor
          i32.sub
          i32.shr_u
          i32.const 3
          i32.xor
          local.tee 16
          local.get 15
          i32.xor
          local.tee 17
          i32.store8 offset=13
          local.get 13
          local.get 17
          local.get 0
          local.get 16
          i32.xor
          local.tee 16
          local.get 18
          call $fn_2986
          i32.eqz
          if  ;; label = @4
            local.get 19
            local.get 0
            i32.store8 offset=14
            br 3 (;@1;)
          end
          local.get 18
          local.get 0
          i32.const 4
          i32.shl
          i32.add
          f64.load offset=8
          local.get 18
          local.get 17
          i32.const 4
          i32.shl
          i32.add
          f64.load offset=8
          local.tee 4
          f64.sub
          local.tee 5
          f64.const 0x0p+0 (;=0;)
          f64.gt
          local.get 5
          f64.const 0x0p+0 (;=0;)
          f64.ge
          i32.add
          local.get 18
          local.get 15
          i32.const 4
          i32.shl
          i32.add
          f64.load offset=8
          local.get 4
          f64.sub
          local.tee 4
          f64.const 0x0p+0 (;=0;)
          f64.gt
          local.get 4
          f64.const 0x0p+0 (;=0;)
          f64.ge
          i32.add
          i32.xor
          i32.const 2
          i32.ne
          if  ;; label = @4
            local.get 19
            local.get 16
            i32.store8 offset=14
            br 3 (;@1;)
          end
          local.get 19
          local.get 16
          i32.store8 offset=15
          local.get 19
          local.get 0
          i32.store8 offset=14
          i32.const 4
          local.set 14
          br 2 (;@1;)
        end
        local.get 19
        local.get 20
        i32.store8 offset=13
      end
      local.get 19
      local.get 16
      i32.store8 offset=14
      i32.const 3
      local.set 14
    end
    local.get 18
    i32.const -64
    i32.sub
    global.set 0
    local.get 14
    local.set 16
    local.get 13
    local.get 19
    i32.load8_s offset=12
    local.tee 14
    i32.const 4
    i32.shl
    i32.add
    local.set 0
    i32.const 1
    local.set 17
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          loop  ;; label = @4
            block  ;; label = @5
              local.get 13
              local.get 23
              i32.const 1
              i32.add
              local.get 16
              i32.rem_s
              local.tee 23
              local.get 19
              i32.const 12
              i32.add
              i32.add
              i32.load8_s
              local.tee 15
              i32.const 4
              i32.shl
              i32.add
              local.tee 18
              f64.load
              local.get 0
              f64.load
              local.tee 7
              f64.sub
              local.tee 9
              local.get 13
              i32.const 1
              i32.const 3
              local.get 14
              local.get 15
              i32.xor
              i32.sub
              i32.shr_u
              i32.const 3
              i32.xor
              local.tee 20
              local.get 14
              i32.xor
              i32.const 4
              i32.shl
              i32.add
              local.tee 21
              f64.load offset=8
              local.get 0
              f64.load offset=8
              local.tee 8
              f64.sub
              f64.mul
              local.get 18
              f64.load offset=8
              local.get 8
              f64.sub
              local.tee 6
              local.get 21
              f64.load
              local.get 7
              f64.sub
              f64.mul
              f64.sub
              local.tee 4
              local.get 9
              local.get 13
              local.get 15
              local.get 20
              i32.xor
              i32.const 4
              i32.shl
              i32.add
              local.tee 20
              f64.load offset=8
              local.get 8
              f64.sub
              f64.mul
              local.get 6
              local.get 20
              f64.load
              local.get 7
              f64.sub
              f64.mul
              f64.sub
              local.tee 5
              f64.mul
              f64.const 0x0p+0 (;=0;)
              f64.lt
              br_if 0 (;@5;)
              local.get 4
              f64.abs
              f64.const 0x1p-23 (;=1.19209e-07;)
              f64.lt
              if  ;; label = @6
                local.get 5
                local.tee 4
                f64.abs
                f64.const 0x1p-23 (;=1.19209e-07;)
                f64.lt
                br_if 1 (;@5;)
              end
              i32.const 0
              local.set 17
              i32.const 0
              local.set 0
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 4
                  local.get 9
                  local.get 1
                  local.get 0
                  i32.const 4
                  i32.shl
                  i32.add
                  local.tee 14
                  f64.load offset=8
                  local.get 8
                  f64.sub
                  f64.mul
                  local.get 6
                  local.get 14
                  f64.load
                  local.get 7
                  f64.sub
                  f64.mul
                  f64.sub
                  local.tee 5
                  f64.mul
                  f64.const 0x0p+0 (;=0;)
                  f64.gt
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 5
                  f64.abs
                  f64.const 0x1p-50 (;=8.88178e-16;)
                  f64.lt
                  br_if 0 (;@7;)
                  local.get 18
                  local.set 0
                  local.get 15
                  local.set 14
                  br 2 (;@5;)
                end
                local.get 0
                i32.const 1
                i32.add
                local.tee 0
                local.get 2
                i32.ne
                br_if 0 (;@6;)
              end
              i32.const 0
              local.set 1
              br 4 (;@1;)
            end
            local.get 23
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        local.get 14
        i32.const 3
        i32.xor
        local.set 2
        local.get 0
        f64.load offset=8
        local.set 4
        local.get 0
        f64.load
        local.set 5
        i32.const 0
        local.set 0
        loop  ;; label = @3
          local.get 13
          local.get 0
          i32.const 1
          i32.add
          local.get 16
          i32.rem_s
          local.tee 0
          local.get 19
          i32.const 12
          i32.add
          i32.add
          i32.load8_s
          local.tee 1
          i32.const 4
          i32.shl
          i32.add
          local.tee 15
          f64.load
          local.get 5
          f64.sub
          local.tee 7
          local.get 13
          i32.const 1
          i32.const 3
          local.get 1
          local.get 14
          i32.xor
          i32.sub
          i32.shr_u
          local.tee 18
          local.get 2
          i32.xor
          i32.const 4
          i32.shl
          i32.add
          local.tee 17
          f64.load offset=8
          local.get 4
          f64.sub
          f64.mul
          local.get 15
          f64.load offset=8
          local.get 4
          f64.sub
          local.tee 8
          local.get 17
          f64.load
          local.get 5
          f64.sub
          f64.mul
          f64.sub
          local.tee 9
          local.get 7
          local.get 13
          local.get 1
          local.get 18
          i32.xor
          i32.const 3
          i32.xor
          i32.const 4
          i32.shl
          i32.add
          local.tee 1
          f64.load offset=8
          local.get 4
          f64.sub
          f64.mul
          local.get 8
          local.get 1
          f64.load
          local.get 5
          f64.sub
          f64.mul
          f64.sub
          local.tee 7
          f64.mul
          f64.const 0x0p+0 (;=0;)
          f64.lt
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 1
            local.get 9
            f64.abs
            f64.const 0x1p-23 (;=1.19209e-07;)
            f64.lt
            i32.eqz
            br_if 3 (;@1;)
            local.get 7
            f64.abs
            f64.const 0x1p-23 (;=1.19209e-07;)
            f64.lt
            i32.eqz
            br_if 3 (;@1;)
          end
          local.get 0
          br_if 0 (;@3;)
        end
        i32.const 1
        local.set 17
      end
      i32.const 1
      local.set 1
      local.get 3
      local.get 17
      i32.store8
    end
    local.get 19
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 2968
  ;; Public source: SkDCubic::Coefficients(double const*, double*, double*, double*, double*) | src/pathops/SkPathOpsCubic.cpp | match: exact
  (func $fn_2968 (type 9) (param i32 i32 i32 i32 i32)
    (local f64)
    local.get 1
    local.get 0
    f64.load offset=48
    f64.store
    local.get 2
    local.get 0
    f64.load offset=32
    f64.const 0x1.8p+1 (;=3;)
    f64.mul
    f64.store
    local.get 3
    local.get 0
    f64.load offset=16
    f64.const 0x1.8p+1 (;=3;)
    f64.mul
    f64.store
    local.get 4
    local.get 0
    f64.load
    local.tee 5
    f64.store
    local.get 1
    local.get 1
    f64.load
    local.get 5
    local.get 3
    f64.load
    f64.sub
    local.get 2
    f64.load
    f64.add
    f64.sub
    f64.store
    local.get 2
    local.get 2
    f64.load
    local.get 4
    f64.load
    f64.const 0x1.8p+1 (;=3;)
    f64.mul
    local.get 3
    f64.load
    local.tee 5
    local.get 5
    f64.add
    f64.sub
    f64.add
    f64.store
    local.get 3
    local.get 3
    f64.load
    local.get 4
    f64.load
    f64.const 0x1.8p+1 (;=3;)
    f64.mul
    f64.sub
    f64.store)
  ;; Function 2969
  ;; Public source: LineCubicIntersections::addLineNearEndPoints() | src/pathops/SkDCubicLineIntersection.cpp | match: exact
  (func $fn_2969 (type 0) (param i32)
    (local i32 i32 f64)
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 1
      i32.load8_u offset=454
      local.tee 2
      if  ;; label = @2
        local.get 1
        f64.load offset=344
        f64.const 0x0p+0 (;=0;)
        f64.eq
        br_if 1 (;@1;)
        local.get 2
        i32.const 3
        i32.shl
        local.get 1
        i32.add
        f64.load offset=336
        f64.const 0x0p+0 (;=0;)
        f64.eq
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load
      i32.const 4
      local.get 0
      i32.load offset=4
      local.tee 1
      local.get 1
      i32.const 16
      i32.add
      call $fn_1654
      local.set 3
      local.get 0
      i32.load offset=8
      local.set 1
      local.get 3
      f64.const 0x0p+0 (;=0;)
      f64.lt
      br_if 0 (;@1;)
      local.get 1
      local.get 3
      f64.const 0x0p+0 (;=0;)
      local.get 0
      i32.load offset=4
      call $fn_285
      drop
      local.get 0
      i32.load offset=8
      local.set 1
    end
    block  ;; label = @1
      local.get 1
      i32.load8_u offset=454
      local.tee 2
      if  ;; label = @2
        local.get 1
        f64.load offset=344
        f64.const 0x1p+0 (;=1;)
        f64.eq
        br_if 1 (;@1;)
        local.get 2
        i32.const 3
        i32.shl
        local.get 1
        i32.add
        f64.load offset=336
        f64.const 0x1p+0 (;=1;)
        f64.eq
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load
      i32.const 4
      local.get 0
      i32.load offset=4
      local.tee 1
      i32.const 16
      i32.add
      local.get 1
      call $fn_1654
      local.tee 3
      f64.const 0x0p+0 (;=0;)
      f64.lt
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      local.get 3
      f64.const 0x1p+0 (;=1;)
      local.get 0
      i32.load offset=4
      i32.const 16
      i32.add
      call $fn_285
      drop
    end)
  ;; Function 2970
  ;; Public source: SkIntersections::intersectRay(SkDCubic const&, SkDLine const&) | src/pathops/SkDCubicLineIntersection.cpp | match: exact
  (func $fn_2970 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 1
    i32.store8 offset=28
    local.get 3
    local.get 0
    i32.store offset=24
    local.get 3
    local.get 2
    i32.store offset=20
    local.get 3
    local.get 1
    i32.store offset=16
    local.get 0
    i32.const 4
    i32.store8 offset=455
    local.get 0
    local.get 3
    i32.const 16
    i32.add
    local.get 0
    i32.const 240
    i32.add
    local.tee 5
    call $fn_4307
    local.tee 4
    i32.store8 offset=454
    i32.const 0
    local.set 2
    block  ;; label = @1
      local.get 4
      i32.const 255
      i32.and
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 4
        br 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 3
        local.get 1
        local.get 5
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        f64.load
        call $fn_659
        local.get 0
        local.get 2
        i32.const 4
        i32.shl
        i32.add
        local.get 3
        v128.load align=8
        v128.store align=8
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 0
        i32.load8_u offset=454
        local.tee 4
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 3
    i32.const 32
    i32.add
    global.set 0
    local.get 4)
  ;; Function 2971
  ;; Public source: LineCubicIntersections::checkCoincident() | src/pathops/SkDCubicLineIntersection.cpp | match: exact
  (func $fn_2971 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 0
    i32.load offset=8
    i32.load8_u offset=454
    local.tee 2
    i32.const 2
    i32.ge_u
    if  ;; label = @1
      local.get 2
      i32.const 1
      i32.sub
      local.set 5
      loop  ;; label = @2
        local.get 6
        local.get 0
        i32.load
        local.get 0
        i32.load offset=8
        i32.const 240
        i32.add
        local.tee 3
        local.get 1
        i32.const 3
        i32.shl
        i32.add
        f64.load
        local.get 3
        local.get 1
        i32.const 1
        i32.add
        local.tee 2
        i32.const 3
        i32.shl
        i32.add
        f64.load
        f64.add
        f64.const 0x1p-1 (;=0.5;)
        f64.mul
        call $fn_659
        block  ;; label = @3
          local.get 0
          i32.load offset=4
          local.get 6
          i32.const 0
          call $fn_747
          f64.const 0x0p+0 (;=0;)
          f64.lt
          if  ;; label = @4
            local.get 2
            local.set 1
            br 1 (;@3;)
          end
          block  ;; label = @4
            local.get 0
            i32.load offset=8
            local.tee 4
            i32.load16_u offset=448
            local.tee 3
            local.get 1
            i32.shr_u
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 4
              local.get 1
              call $fn_1082
              local.get 5
              i32.const 1
              i32.sub
              local.set 5
              br 1 (;@4;)
            end
            local.get 3
            local.get 2
            i32.shr_u
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 4
              local.get 2
              call $fn_1082
              local.get 5
              i32.const 1
              i32.sub
              local.set 5
              br 1 (;@4;)
            end
            local.get 4
            i32.const 1
            local.get 1
            i32.shl
            local.tee 1
            local.get 4
            i32.load16_u offset=448
            i32.or
            i32.store16 offset=448
            local.get 4
            local.get 4
            i32.load16_u offset=450
            local.get 1
            i32.or
            i32.store16 offset=450
            local.get 2
            local.set 1
          end
          local.get 0
          i32.load offset=8
          local.tee 3
          i32.const 1
          local.get 1
          i32.shl
          local.tee 2
          local.get 3
          i32.load16_u offset=448
          i32.or
          i32.store16 offset=448
          local.get 3
          local.get 3
          i32.load16_u offset=450
          local.get 2
          i32.or
          i32.store16 offset=450
        end
        local.get 1
        local.get 5
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2972
  ;; Public source: LineCubicIntersections::pinTs(double*, double*, SkDPoint*, LineCubicIntersections::PinTPoint) | src/pathops/SkDCubicLineIntersection.cpp | match: exact
  (func $fn_2972 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local f64 f64 f64 f64 f64 f64 f64 f64 f64 i32 i32 f32 f32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 14
    global.set 0
    block  ;; label = @1
      local.get 2
      f64.load
      local.tee 5
      f64.const 0x1.000002p+0 (;=1;)
      f64.lt
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      f64.const -0x1p-23 (;=-1.19209e-07;)
      f64.gt
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      f64.const 0x0p+0 (;=0;)
      f64.const 0x1p+0 (;=1;)
      local.get 1
      f64.load
      local.tee 5
      local.get 5
      f64.const 0x1.ffffffffffff8p-1 (;=1;)
      f64.gt
      select
      local.get 5
      f64.const 0x1p-50 (;=8.88178e-16;)
      f64.lt
      select
      local.tee 10
      f64.store
      local.get 2
      f64.const 0x0p+0 (;=0;)
      f64.const 0x1p+0 (;=1;)
      local.get 2
      f64.load
      local.tee 5
      local.get 5
      f64.const 0x1.ffffffffffff8p-1 (;=1;)
      f64.gt
      select
      local.get 5
      f64.const 0x1p-50 (;=8.88178e-16;)
      f64.lt
      select
      local.tee 11
      f64.store
      local.get 14
      i32.const 16
      i32.add
      local.get 0
      i32.load offset=4
      local.get 11
      call $fn_1083
      local.get 14
      local.get 0
      i32.load
      local.get 10
      call $fn_659
      local.get 14
      f64.load offset=16
      local.tee 6
      local.get 14
      f64.load
      local.tee 8
      f64.sub
      local.tee 12
      f64.abs
      f64.const 0x1p-17 (;=7.62939e-06;)
      f64.lt
      local.get 14
      f64.load offset=24
      local.tee 5
      local.get 14
      f64.load offset=8
      local.tee 9
      f64.sub
      local.tee 13
      f64.abs
      f64.const 0x1p-17 (;=7.62939e-06;)
      f64.lt
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 9
        local.get 5
        local.get 8
        local.get 6
        local.get 6
        local.get 8
        f64.gt
        select
        local.tee 7
        local.get 5
        local.get 7
        f64.lt
        select
        local.tee 7
        local.get 7
        local.get 9
        f64.gt
        select
        f64.neg
        local.tee 7
        local.get 9
        local.get 5
        local.get 8
        local.get 6
        local.get 6
        local.get 8
        f64.lt
        select
        local.tee 6
        local.get 5
        local.get 6
        f64.gt
        select
        local.tee 5
        local.get 5
        local.get 9
        f64.lt
        select
        local.tee 5
        local.get 5
        local.get 7
        f64.lt
        select
        local.tee 5
        f32.demote_f64
        local.get 12
        local.get 12
        f64.mul
        local.get 13
        local.get 13
        f64.mul
        f64.add
        f64.sqrt
        local.get 5
        f64.add
        f32.demote_f64
        call $fn_433
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 14
      i32.const 16
      i32.add
      local.set 15
      block  ;; label = @2
        block  ;; label = @3
          local.get 11
          f64.const 0x0p+0 (;=0;)
          f64.eq
          br_if 0 (;@3;)
          local.get 11
          f64.const 0x1p+0 (;=1;)
          f64.eq
          br_if 0 (;@3;)
          local.get 4
          br_if 1 (;@2;)
          local.get 14
          local.get 15
          local.get 14
          local.get 10
          f64.const 0x1p+0 (;=1;)
          f64.ne
          select
          local.get 14
          local.get 10
          f64.const 0x0p+0 (;=0;)
          f64.ne
          select
          local.get 4
          select
          local.set 15
        end
        local.get 3
        local.get 15
        v128.load align=8
        v128.store align=8
      end
      local.get 3
      f64.load offset=8
      f32.demote_f64
      local.set 16
      block  ;; label = @2
        local.get 2
        block (result f64)  ;; label = @3
          block  ;; label = @4
            local.get 3
            f64.load
            f32.demote_f64
            local.tee 17
            local.get 0
            i32.load offset=4
            local.tee 3
            f64.load
            f32.demote_f64
            f32.ne
            br_if 0 (;@4;)
            local.get 16
            local.get 3
            f64.load offset=8
            f32.demote_f64
            f32.ne
            br_if 0 (;@4;)
            f64.const 0x0p+0 (;=0;)
            br 1 (;@3;)
          end
          local.get 17
          local.get 3
          f64.load offset=16
          f32.demote_f64
          f32.ne
          br_if 1 (;@2;)
          local.get 16
          local.get 3
          f64.load offset=24
          f32.demote_f64
          f32.ne
          br_if 1 (;@2;)
          f64.const 0x1p+0 (;=1;)
        end
        f64.store
      end
      local.get 1
      block (result f64)  ;; label = @2
        block  ;; label = @3
          local.get 17
          local.get 0
          i32.load
          local.tee 0
          f64.load
          f32.demote_f64
          f32.ne
          br_if 0 (;@3;)
          local.get 16
          local.get 0
          f64.load offset=8
          f32.demote_f64
          f32.ne
          br_if 0 (;@3;)
          local.get 1
          f64.load
          f64.abs
          f64.const 0x1p-23 (;=1.19209e-07;)
          f64.lt
          i32.eqz
          br_if 0 (;@3;)
          f64.const 0x0p+0 (;=0;)
          br 1 (;@2;)
        end
        i32.const 1
        local.set 15
        local.get 17
        local.get 0
        f64.load offset=48
        f32.demote_f64
        f32.ne
        br_if 1 (;@1;)
        local.get 16
        local.get 0
        f64.load offset=56
        f32.demote_f64
        f32.ne
        br_if 1 (;@1;)
        local.get 1
        f64.load
        f64.const -0x1p+0 (;=-1;)
        f64.add
        f64.abs
        f64.const 0x1p-23 (;=1.19209e-07;)
        f64.lt
        i32.eqz
        br_if 1 (;@1;)
        f64.const 0x1p+0 (;=1;)
      end
      f64.store
      i32.const 1
      local.set 15
    end
    local.get 14
    i32.const 32
    i32.add
    global.set 0
    local.get 15)
  ;; Function 2973
  ;; Public source: LineQuadraticIntersections::addLineNearEndPoints() | src/pathops/SkDQuadLineIntersection.cpp | match: exact
  (func $fn_2973 (type 0) (param i32)
    (local i32 i32 f64)
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 1
      i32.load8_u offset=454
      local.tee 2
      if  ;; label = @2
        local.get 1
        f64.load offset=344
        f64.const 0x0p+0 (;=0;)
        f64.eq
        br_if 1 (;@1;)
        local.get 2
        i32.const 3
        i32.shl
        local.get 1
        i32.add
        f64.load offset=336
        f64.const 0x0p+0 (;=0;)
        f64.eq
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load
      i32.const 2
      local.get 0
      i32.load offset=4
      local.tee 1
      local.get 1
      i32.const 16
      i32.add
      call $fn_1654
      local.set 3
      local.get 0
      i32.load offset=8
      local.set 1
      local.get 3
      f64.const 0x0p+0 (;=0;)
      f64.lt
      br_if 0 (;@1;)
      local.get 1
      local.get 3
      f64.const 0x0p+0 (;=0;)
      local.get 0
      i32.load offset=4
      call $fn_285
      drop
      local.get 0
      i32.load offset=8
      local.set 1
    end
    block  ;; label = @1
      local.get 1
      i32.load8_u offset=454
      local.tee 2
      if  ;; label = @2
        local.get 1
        f64.load offset=344
        f64.const 0x1p+0 (;=1;)
        f64.eq
        br_if 1 (;@1;)
        local.get 2
        i32.const 3
        i32.shl
        local.get 1
        i32.add
        f64.load offset=336
        f64.const 0x1p+0 (;=1;)
        f64.eq
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load
      i32.const 2
      local.get 0
      i32.load offset=4
      local.tee 1
      i32.const 16
      i32.add
      local.get 1
      call $fn_1654
      local.tee 3
      f64.const 0x0p+0 (;=0;)
      f64.lt
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      local.get 3
      f64.const 0x1p+0 (;=1;)
      local.get 0
      i32.load offset=4
      i32.const 16
      i32.add
      call $fn_285
      drop
    end)
  ;; Function 2974
  ;; Public source: SkIntersections::intersectRay(SkDQuad const&, SkDLine const&) | src/pathops/SkDQuadLineIntersection.cpp | match: exact
  (func $fn_2974 (type 5) (param i32 i32 i32) (result i32)
    (local f64 f64 f64 f64 f64 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 9
    global.set 0
    local.get 0
    i32.const 5
    i32.store8 offset=455
    local.get 0
    local.get 2
    f64.load offset=16
    local.get 2
    f64.load
    local.tee 3
    f64.sub
    local.tee 5
    local.get 1
    f64.load offset=40
    local.get 2
    f64.load offset=8
    local.tee 4
    f64.sub
    f64.mul
    local.get 2
    f64.load offset=24
    local.get 4
    f64.sub
    local.tee 6
    local.get 1
    f64.load offset=32
    local.get 3
    f64.sub
    f64.mul
    f64.sub
    local.get 5
    local.get 1
    f64.load offset=8
    local.get 4
    f64.sub
    f64.mul
    local.get 6
    local.get 1
    f64.load
    local.get 3
    f64.sub
    f64.mul
    f64.sub
    local.tee 7
    local.get 5
    local.get 1
    f64.load offset=24
    local.get 4
    f64.sub
    f64.mul
    local.get 6
    local.get 1
    f64.load offset=16
    local.get 3
    f64.sub
    f64.mul
    f64.sub
    local.tee 3
    local.get 3
    f64.add
    f64.sub
    f64.add
    local.get 3
    local.get 7
    f64.sub
    local.tee 3
    local.get 3
    f64.add
    local.get 7
    local.get 0
    i32.const 240
    i32.add
    local.tee 10
    call $fn_746
    local.tee 8
    i32.store8 offset=454
    i32.const 0
    local.set 2
    block  ;; label = @1
      local.get 8
      i32.const 255
      i32.and
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 8
        br 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 9
        local.get 1
        local.get 10
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        f64.load
        call $fn_844
        local.get 0
        local.get 2
        i32.const 4
        i32.shl
        i32.add
        local.get 9
        v128.load align=8
        v128.store align=8
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 0
        i32.load8_u offset=454
        local.tee 8
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 9
    i32.const 16
    i32.add
    global.set 0
    local.get 8)
  ;; Function 2975
  ;; Public source: LineQuadraticIntersections::checkCoincident() | src/pathops/SkDQuadLineIntersection.cpp | match: exact
  (func $fn_2975 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 0
    i32.load offset=8
    i32.load8_u offset=454
    local.tee 2
    i32.const 2
    i32.ge_u
    if  ;; label = @1
      local.get 2
      i32.const 1
      i32.sub
      local.set 5
      loop  ;; label = @2
        local.get 6
        local.get 0
        i32.load
        local.get 0
        i32.load offset=8
        i32.const 240
        i32.add
        local.tee 3
        local.get 1
        i32.const 3
        i32.shl
        i32.add
        f64.load
        local.get 3
        local.get 1
        i32.const 1
        i32.add
        local.tee 2
        i32.const 3
        i32.shl
        i32.add
        f64.load
        f64.add
        f64.const 0x1p-1 (;=0.5;)
        f64.mul
        call $fn_844
        block  ;; label = @3
          local.get 0
          i32.load offset=4
          local.get 6
          i32.const 0
          call $fn_747
          f64.const 0x0p+0 (;=0;)
          f64.lt
          if  ;; label = @4
            local.get 2
            local.set 1
            br 1 (;@3;)
          end
          block  ;; label = @4
            local.get 0
            i32.load offset=8
            local.tee 4
            i32.load16_u offset=448
            local.tee 3
            local.get 1
            i32.shr_u
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 4
              local.get 1
              call $fn_1082
              local.get 5
              i32.const 1
              i32.sub
              local.set 5
              br 1 (;@4;)
            end
            local.get 3
            local.get 2
            i32.shr_u
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 4
              local.get 2
              call $fn_1082
              local.get 5
              i32.const 1
              i32.sub
              local.set 5
              br 1 (;@4;)
            end
            local.get 4
            i32.const 1
            local.get 1
            i32.shl
            local.tee 1
            local.get 4
            i32.load16_u offset=448
            i32.or
            i32.store16 offset=448
            local.get 4
            local.get 4
            i32.load16_u offset=450
            local.get 1
            i32.or
            i32.store16 offset=450
            local.get 2
            local.set 1
          end
          local.get 0
          i32.load offset=8
          local.tee 3
          i32.const 1
          local.get 1
          i32.shl
          local.tee 2
          local.get 3
          i32.load16_u offset=448
          i32.or
          i32.store16 offset=448
          local.get 3
          local.get 3
          i32.load16_u offset=450
          local.get 2
          i32.or
          i32.store16 offset=450
        end
        local.get 1
        local.get 5
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2976
  ;; Public source: LineQuadraticIntersections::pinTs(double*, double*, SkDPoint*, LineQuadraticIntersections::PinTPoint) | src/pathops/SkDQuadLineIntersection.cpp | match: exact
  (func $fn_2976 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 f64 f64 f32 f32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 2
      f64.load
      local.tee 7
      f64.const 0x1.000004p+0 (;=1;)
      f64.lt
      i32.eqz
      br_if 0 (;@1;)
      local.get 7
      f64.const -0x1p-22 (;=-2.38419e-07;)
      f64.gt
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      f64.const 0x0p+0 (;=0;)
      f64.const 0x1p+0 (;=1;)
      local.get 1
      f64.load
      local.tee 7
      local.get 7
      f64.const 0x1.ffffffffffff8p-1 (;=1;)
      f64.gt
      select
      local.get 7
      f64.const 0x1p-50 (;=8.88178e-16;)
      f64.lt
      select
      local.tee 7
      f64.store
      local.get 2
      f64.const 0x0p+0 (;=0;)
      f64.const 0x1p+0 (;=1;)
      local.get 2
      f64.load
      local.tee 8
      local.get 8
      f64.const 0x1.ffffffffffff8p-1 (;=1;)
      f64.gt
      select
      local.get 8
      f64.const 0x1p-50 (;=8.88178e-16;)
      f64.lt
      select
      local.tee 8
      f64.store
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 8
            f64.const 0x0p+0 (;=0;)
            f64.eq
            br_if 0 (;@4;)
            local.get 8
            f64.const 0x1p+0 (;=1;)
            f64.eq
            br_if 0 (;@4;)
            local.get 4
            br_if 1 (;@3;)
            local.get 7
            f64.const 0x0p+0 (;=0;)
            f64.eq
            br_if 1 (;@3;)
            local.get 7
            f64.const 0x1p+0 (;=1;)
            f64.eq
            br_if 1 (;@3;)
          end
          local.get 5
          i32.const 16
          i32.add
          local.get 0
          i32.load offset=4
          local.get 8
          call $fn_1083
          local.get 3
          local.get 5
          v128.load offset=16 align=8
          v128.store align=8
          br 1 (;@2;)
        end
        local.get 4
        br_if 0 (;@2;)
        local.get 5
        i32.const 16
        i32.add
        local.get 0
        i32.load
        local.get 7
        call $fn_844
        local.get 3
        local.get 5
        v128.load offset=16 align=8
        v128.store align=8
      end
      local.get 5
      local.get 3
      f64.load
      f32.demote_f64
      f32.store offset=16
      local.get 5
      local.get 3
      f64.load offset=8
      f32.demote_f64
      f32.store offset=20
      local.get 5
      local.get 0
      i32.load offset=4
      local.tee 4
      f64.load
      f32.demote_f64
      f32.store offset=8
      local.get 5
      local.get 4
      f64.load offset=8
      f32.demote_f64
      f32.store offset=12
      block  ;; label = @2
        local.get 3
        block (result i32)  ;; label = @3
          local.get 5
          i32.const 16
          i32.add
          local.get 5
          i32.const 8
          i32.add
          call $fn_571
          if  ;; label = @4
            f64.const 0x0p+0 (;=0;)
            local.set 7
            local.get 0
            i32.load offset=4
            br 1 (;@3;)
          end
          local.get 5
          local.get 0
          i32.load offset=4
          local.tee 4
          f64.load offset=16
          f32.demote_f64
          f32.store offset=8
          local.get 5
          local.get 4
          f64.load offset=24
          f32.demote_f64
          f32.store offset=12
          local.get 5
          i32.const 16
          i32.add
          local.get 5
          i32.const 8
          i32.add
          call $fn_571
          i32.eqz
          br_if 1 (;@2;)
          f64.const 0x1p+0 (;=1;)
          local.set 7
          local.get 0
          i32.load offset=4
          i32.const 16
          i32.add
        end
        v128.load align=8
        v128.store align=8
        local.get 2
        local.get 7
        f64.store
      end
      local.get 0
      i32.load offset=8
      local.tee 4
      i32.load8_u offset=454
      if  ;; label = @2
        local.get 4
        f64.load offset=344
        local.get 2
        f64.load
        f64.sub
        f64.abs
        f64.const 0x1p-23 (;=1.19209e-07;)
        f64.lt
        br_if 1 (;@1;)
      end
      local.get 5
      f32.load offset=20
      local.set 9
      block (result f64)  ;; label = @2
        block  ;; label = @3
          local.get 5
          f32.load offset=16
          local.tee 10
          local.get 0
          i32.load
          local.tee 2
          f64.load
          f32.demote_f64
          f32.ne
          br_if 0 (;@3;)
          local.get 9
          local.get 2
          f64.load offset=8
          f32.demote_f64
          f32.ne
          br_if 0 (;@3;)
          f64.const 0x0p+0 (;=0;)
          br 1 (;@2;)
        end
        i32.const 1
        local.set 6
        local.get 10
        local.get 2
        f64.load offset=32
        f32.demote_f64
        f32.ne
        br_if 1 (;@1;)
        local.get 9
        local.get 2
        f64.load offset=40
        f32.demote_f64
        f32.ne
        br_if 1 (;@1;)
        local.get 2
        i32.const 32
        i32.add
        local.set 2
        f64.const 0x1p+0 (;=1;)
      end
      local.set 7
      local.get 3
      local.get 2
      v128.load align=8
      v128.store align=8
      local.get 1
      local.get 7
      f64.store
      i32.const 1
      local.set 6
    end
    local.get 5
    i32.const 32
    i32.add
    global.set 0
    local.get 6)
  ;; Function 2977
  ;; Public source: SkIntersections::intersectRay(SkDLine const&, SkDLine const&) | src/pathops/SkDLineIntersection.cpp | match: exact
  (func $fn_2977 (type 4) (param i32 i32 i32)
    (local i32 f64 f64 f64 f64 f64 f64 f64 f64 f64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.const 2
    i32.store8 offset=455
    block  ;; label = @1
      local.get 1
      f64.load offset=16
      local.get 1
      f64.load
      local.tee 6
      f64.sub
      local.tee 4
      local.get 2
      f64.load offset=24
      local.get 2
      f64.load offset=8
      local.tee 7
      f64.sub
      local.tee 11
      f64.mul
      local.get 1
      f64.load offset=24
      local.get 1
      f64.load offset=8
      local.tee 8
      f64.sub
      local.tee 5
      local.get 2
      f64.load offset=16
      local.get 2
      f64.load
      local.tee 9
      f64.sub
      local.tee 12
      f64.mul
      f64.sub
      local.tee 10
      f64.abs
      f64.const 0x1p-23 (;=1.19209e-07;)
      f64.lt
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 4
        local.get 8
        local.get 7
        f64.sub
        local.tee 4
        f64.mul
        local.get 5
        local.get 6
        local.get 9
        f64.sub
        local.tee 5
        f64.mul
        f64.sub
        local.get 10
        f64.div
        f64.store offset=344
        local.get 0
        local.get 12
        local.get 4
        f64.mul
        local.get 5
        local.get 11
        f64.mul
        f64.sub
        local.get 10
        f64.div
        local.tee 4
        f64.store offset=240
        local.get 3
        local.get 1
        local.get 4
        call $fn_1083
        local.get 0
        local.get 3
        v128.load align=8
        v128.store align=8
        local.get 0
        i32.const 1
        i32.store8 offset=454
        br 1 (;@1;)
      end
      local.get 4
      local.get 8
      f64.mul
      local.get 6
      local.get 5
      f64.mul
      f64.sub
      f32.demote_f64
      local.get 4
      local.get 7
      f64.mul
      local.get 5
      local.get 9
      f64.mul
      f64.sub
      f32.demote_f64
      call $fn_517
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store8 offset=454
        br 1 (;@1;)
      end
      local.get 0
      v128.const i32x4 0x00000000 0x3ff00000 0x00000000 0x3ff00000
      v128.store offset=344 align=8
      local.get 0
      i64.const 0
      i64.store offset=240
      local.get 3
      local.get 1
      f64.const 0x0p+0 (;=0;)
      call $fn_1083
      local.get 0
      local.get 3
      v128.load align=8
      v128.store align=8
      local.get 0
      i32.const 2
      i32.store8 offset=454
      local.get 3
      local.get 1
      local.get 0
      f64.load offset=248
      call $fn_1083
      local.get 0
      local.get 3
      v128.load align=8
      v128.store offset=16 align=8
      local.get 0
      i32.load8_u offset=454
      drop
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2978
  ;; Public source: SkIntersections::cleanUpParallelLines(bool) | src/pathops/SkDLineIntersection.cpp | match: close
  (func $fn_2978 (type 2) (param i32 i32)
    (local i32 i32 f64 f64 f64)
    local.get 0
    i32.load8_u offset=454
    local.tee 2
    i32.const 3
    i32.ge_u
    if  ;; label = @1
      loop  ;; label = @2
        local.get 0
        i32.const 1
        call $fn_1082
        local.get 0
        i32.load8_u offset=454
        local.tee 2
        i32.const 2
        i32.gt_u
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 1
      br_if 0 (;@1;)
      local.get 2
      i32.const 2
      i32.ne
      br_if 0 (;@1;)
      i32.const 1
      local.set 2
      i32.const 1
      local.set 1
      local.get 0
      f64.load offset=240
      local.tee 5
      f64.const 0x0p+0 (;=0;)
      f64.ne
      if  ;; label = @2
        local.get 0
        f64.load offset=344
        local.tee 4
        f64.const 0x0p+0 (;=0;)
        f64.eq
        local.get 4
        f64.const 0x1p+0 (;=1;)
        f64.eq
        i32.or
        local.set 1
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            f64.load offset=248
            local.tee 4
            f64.const 0x1p+0 (;=1;)
            f64.ne
            if  ;; label = @5
              local.get 1
              local.get 0
              f64.load offset=352
              local.tee 6
              f64.const 0x0p+0 (;=0;)
              f64.eq
              local.get 6
              f64.const 0x1p+0 (;=1;)
              f64.eq
              i32.or
              local.tee 2
              i32.or
              i32.const 1
              i32.ne
              br_if 1 (;@4;)
            end
            local.get 5
            local.get 4
            f64.sub
            f64.abs
            f64.const 0x1p-23 (;=1.19209e-07;)
            f64.lt
            i32.eqz
            br_if 2 (;@2;)
            local.get 1
            local.get 2
            i32.and
            i32.const 1
            i32.ne
            if  ;; label = @5
              local.get 2
              local.set 3
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 5
              f64.const 0x0p+0 (;=0;)
              f64.eq
              if  ;; label = @6
                local.get 4
                f64.const 0x1p+0 (;=1;)
                f64.ne
                if  ;; label = @7
                  local.get 2
                  local.set 3
                  br 3 (;@4;)
                end
                local.get 0
                f64.load offset=344
                local.tee 4
                f64.const 0x0p+0 (;=0;)
                f64.eq
                if  ;; label = @7
                  local.get 2
                  local.set 3
                  br 3 (;@4;)
                end
                local.get 4
                f64.const 0x1p+0 (;=1;)
                f64.ne
                br_if 1 (;@5;)
                local.get 2
                local.set 3
                br 2 (;@4;)
              end
              local.get 4
              f64.const 0x1p+0 (;=1;)
              f64.eq
              br_if 0 (;@5;)
              local.get 2
              local.set 3
              br 1 (;@4;)
            end
            i32.const 0
            local.set 1
            local.get 0
            f64.load offset=352
            local.tee 4
            f64.const 0x0p+0 (;=0;)
            f64.eq
            br_if 1 (;@3;)
            local.get 2
            local.set 3
            local.get 4
            f64.const 0x1p+0 (;=1;)
            f64.eq
            br_if 1 (;@3;)
          end
          local.get 3
          local.set 1
        end
        local.get 0
        local.get 1
        call $fn_1082
      end
      local.get 0
      i32.load8_u offset=454
      local.set 2
    end
    local.get 2
    i32.const 2
    i32.eq
    if  ;; label = @1
      local.get 0
      i32.const 196611
      i32.store offset=448
    end)
  ;; Function 2979
  ;; Public source: SkTConic::hullIntersects(SkDConic const&, bool*) const | src/pathops/SkPathOpsConic.cpp | match: exact
  ;; Initial table slot: 6301, 6348, 6349
  (func $fn_2979 (type 5) (param i32 i32 i32) (result i32)
    local.get 1
    local.get 0
    i32.const 8
    i32.add
    local.get 2
    call $fn_4303)
  ;; Function 2980
  ;; Public source: SkDConic::dxdyAtT(double) const | src/pathops/SkPathOpsConic.cpp | match: exact
  (func $fn_2980 (type 29) (param i32 i32 f64)
    (local v128 v128 v128 v128)
    local.get 0
    local.get 1
    v128.load offset=16 align=8
    local.get 1
    v128.load align=8
    local.tee 4
    f64x2.sub
    local.get 1
    f32.load offset=48
    f64.promote_f32
    f64x2.splat
    local.tee 5
    f64x2.mul
    local.tee 3
    local.get 2
    f64x2.splat
    local.tee 6
    local.get 6
    local.get 1
    v128.load offset=32 align=8
    local.get 4
    f64x2.sub
    local.tee 4
    local.get 5
    f64x2.mul
    local.get 4
    f64x2.sub
    f64x2.mul
    local.get 4
    local.get 3
    local.get 3
    f64x2.add
    f64x2.sub
    f64x2.add
    f64x2.mul
    f64x2.add
    local.tee 3
    v128.store align=8
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f64x2.eq
    local.tee 3
    i64x2.extract_lane 0
    local.get 3
    i64x2.extract_lane 1
    i64.and
    i32.wrap_i64
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 2
      f64.const 0x0p+0 (;=0;)
      f64.ne
      local.get 2
      f64.const 0x1p+0 (;=1;)
      f64.ne
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 4
        v128.store align=8
        return
      end
      i32.const 53864
      i32.const 0
      call $fn_423
    end)
  ;; Function 2981
  ;; Public source: SkDConic::FindExtrema(double const*, float, double*) | src/pathops/SkPathOpsConic.cpp | match: exact
  (func $fn_2981 (type 67) (param i32 f32 i32) (result i32)
    (local f64 f64 f64 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 0
    f64.load offset=32
    local.get 0
    f64.load
    local.tee 4
    f64.sub
    local.tee 3
    local.get 1
    f64.promote_f32
    local.tee 5
    f64.mul
    local.get 3
    f64.sub
    local.get 3
    local.get 0
    f64.load offset=16
    local.get 4
    f64.sub
    local.get 5
    f64.mul
    local.tee 3
    local.get 3
    f64.add
    f64.sub
    local.get 3
    local.get 6
    call $fn_746
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 2
      local.get 6
      f64.load
      f64.store
      i32.const 1
      local.set 7
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0
    local.get 7)
  ;; Function 2982
  ;; Public source: LineConicIntersections::addLineNearEndPoints() | src/pathops/SkDConicLineIntersection.cpp | match: exact
  (func $fn_2982 (type 0) (param i32)
    (local i32 i32 f64)
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 1
      i32.load8_u offset=454
      local.tee 2
      if  ;; label = @2
        local.get 1
        f64.load offset=344
        f64.const 0x0p+0 (;=0;)
        f64.eq
        br_if 1 (;@1;)
        local.get 2
        i32.const 3
        i32.shl
        local.get 1
        i32.add
        f64.load offset=336
        f64.const 0x0p+0 (;=0;)
        f64.eq
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load
      i32.const 3
      local.get 0
      i32.load offset=4
      local.tee 1
      local.get 1
      i32.const 16
      i32.add
      call $fn_1654
      local.set 3
      local.get 0
      i32.load offset=8
      local.set 1
      local.get 3
      f64.const 0x0p+0 (;=0;)
      f64.lt
      br_if 0 (;@1;)
      local.get 1
      local.get 3
      f64.const 0x0p+0 (;=0;)
      local.get 0
      i32.load offset=4
      call $fn_285
      drop
      local.get 0
      i32.load offset=8
      local.set 1
    end
    block  ;; label = @1
      local.get 1
      i32.load8_u offset=454
      local.tee 2
      if  ;; label = @2
        local.get 1
        f64.load offset=344
        f64.const 0x1p+0 (;=1;)
        f64.eq
        br_if 1 (;@1;)
        local.get 2
        i32.const 3
        i32.shl
        local.get 1
        i32.add
        f64.load offset=336
        f64.const 0x1p+0 (;=1;)
        f64.eq
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load
      i32.const 3
      local.get 0
      i32.load offset=4
      local.tee 1
      i32.const 16
      i32.add
      local.get 1
      call $fn_1654
      local.tee 3
      f64.const 0x0p+0 (;=0;)
      f64.lt
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      local.get 3
      f64.const 0x1p+0 (;=1;)
      local.get 0
      i32.load offset=4
      i32.const 16
      i32.add
      call $fn_285
      drop
    end)
  ;; Function 2983
  ;; Public source: SkIntersections::intersectRay(SkDConic const&, SkDLine const&) | src/pathops/SkDConicLineIntersection.cpp | match: exact
  (func $fn_2983 (type 5) (param i32 i32 i32) (result i32)
    (local f64 f64 f64 f64 f64 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 9
    global.set 0
    local.get 0
    i32.const 4
    i32.store8 offset=455
    local.get 0
    local.get 2
    f64.load offset=16
    local.get 2
    f64.load
    local.tee 3
    f64.sub
    local.tee 5
    local.get 1
    f64.load offset=40
    local.get 2
    f64.load offset=8
    local.tee 4
    f64.sub
    f64.mul
    local.get 2
    f64.load offset=24
    local.get 4
    f64.sub
    local.tee 6
    local.get 1
    f64.load offset=32
    local.get 3
    f64.sub
    f64.mul
    f64.sub
    local.get 5
    local.get 1
    f64.load offset=8
    local.get 4
    f64.sub
    f64.mul
    local.get 6
    local.get 1
    f64.load
    local.get 3
    f64.sub
    f64.mul
    f64.sub
    local.tee 7
    local.get 5
    local.get 1
    f64.load offset=24
    local.get 4
    f64.sub
    f64.mul
    local.get 6
    local.get 1
    f64.load offset=16
    local.get 3
    f64.sub
    f64.mul
    f64.sub
    local.get 1
    f32.load offset=48
    f64.promote_f32
    local.tee 3
    f64.mul
    local.get 3
    f64.const 0x0p+0 (;=0;)
    f64.mul
    f64.sub
    f64.const 0x0p+0 (;=0;)
    f64.add
    local.tee 3
    local.get 3
    f64.add
    f64.sub
    f64.add
    local.get 3
    local.get 7
    f64.sub
    local.tee 3
    local.get 3
    f64.add
    local.get 7
    local.get 0
    i32.const 240
    i32.add
    local.tee 10
    call $fn_746
    local.tee 8
    i32.store8 offset=454
    i32.const 0
    local.set 2
    block  ;; label = @1
      local.get 8
      i32.const 255
      i32.and
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 8
        br 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 9
        local.get 1
        local.get 10
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        f64.load
        call $fn_845
        local.get 0
        local.get 2
        i32.const 4
        i32.shl
        i32.add
        local.get 9
        v128.load align=8
        v128.store align=8
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 0
        i32.load8_u offset=454
        local.tee 8
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 9
    i32.const 16
    i32.add
    global.set 0
    local.get 8)
  ;; Function 2984
  ;; Public source: LineConicIntersections::checkCoincident() | src/pathops/SkDConicLineIntersection.cpp | match: exact
  (func $fn_2984 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 0
    i32.load offset=8
    i32.load8_u offset=454
    local.tee 2
    i32.const 2
    i32.ge_u
    if  ;; label = @1
      local.get 2
      i32.const 1
      i32.sub
      local.set 5
      loop  ;; label = @2
        local.get 6
        local.get 0
        i32.load
        local.get 0
        i32.load offset=8
        i32.const 240
        i32.add
        local.tee 3
        local.get 1
        i32.const 3
        i32.shl
        i32.add
        f64.load
        local.get 3
        local.get 1
        i32.const 1
        i32.add
        local.tee 2
        i32.const 3
        i32.shl
        i32.add
        f64.load
        f64.add
        f64.const 0x1p-1 (;=0.5;)
        f64.mul
        call $fn_845
        block  ;; label = @3
          local.get 0
          i32.load offset=4
          local.get 6
          i32.const 0
          call $fn_747
          f64.const 0x0p+0 (;=0;)
          f64.lt
          if  ;; label = @4
            local.get 2
            local.set 1
            br 1 (;@3;)
          end
          block  ;; label = @4
            local.get 0
            i32.load offset=8
            local.tee 4
            i32.load16_u offset=448
            local.tee 3
            local.get 1
            i32.shr_u
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 4
              local.get 1
              call $fn_1082
              local.get 5
              i32.const 1
              i32.sub
              local.set 5
              br 1 (;@4;)
            end
            local.get 3
            local.get 2
            i32.shr_u
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 4
              local.get 2
              call $fn_1082
              local.get 5
              i32.const 1
              i32.sub
              local.set 5
              br 1 (;@4;)
            end
            local.get 4
            i32.const 1
            local.get 1
            i32.shl
            local.tee 1
            local.get 4
            i32.load16_u offset=448
            i32.or
            i32.store16 offset=448
            local.get 4
            local.get 4
            i32.load16_u offset=450
            local.get 1
            i32.or
            i32.store16 offset=450
            local.get 2
            local.set 1
          end
          local.get 0
          i32.load offset=8
          local.tee 3
          i32.const 1
          local.get 1
          i32.shl
          local.tee 2
          local.get 3
          i32.load16_u offset=448
          i32.or
          i32.store16 offset=448
          local.get 3
          local.get 3
          i32.load16_u offset=450
          local.get 2
          i32.or
          i32.store16 offset=450
        end
        local.get 1
        local.get 5
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2985
  ;; Public source: LineConicIntersections::pinTs(double*, double*, SkDPoint*, LineConicIntersections::PinTPoint) | src/pathops/SkDConicLineIntersection.cpp | match: exact
  (func $fn_2985 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 f64 f64 f32 f32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 2
      f64.load
      local.tee 7
      f64.const 0x1.000004p+0 (;=1;)
      f64.lt
      i32.eqz
      br_if 0 (;@1;)
      local.get 7
      f64.const -0x1p-22 (;=-2.38419e-07;)
      f64.gt
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      f64.const 0x0p+0 (;=0;)
      f64.const 0x1p+0 (;=1;)
      local.get 1
      f64.load
      local.tee 7
      local.get 7
      f64.const 0x1.ffffffffffff8p-1 (;=1;)
      f64.gt
      select
      local.get 7
      f64.const 0x1p-50 (;=8.88178e-16;)
      f64.lt
      select
      local.tee 7
      f64.store
      local.get 2
      f64.const 0x0p+0 (;=0;)
      f64.const 0x1p+0 (;=1;)
      local.get 2
      f64.load
      local.tee 8
      local.get 8
      f64.const 0x1.ffffffffffff8p-1 (;=1;)
      f64.gt
      select
      local.get 8
      f64.const 0x1p-50 (;=8.88178e-16;)
      f64.lt
      select
      local.tee 8
      f64.store
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 8
            f64.const 0x0p+0 (;=0;)
            f64.eq
            br_if 0 (;@4;)
            local.get 8
            f64.const 0x1p+0 (;=1;)
            f64.eq
            br_if 0 (;@4;)
            local.get 4
            br_if 1 (;@3;)
            local.get 7
            f64.const 0x0p+0 (;=0;)
            f64.eq
            br_if 1 (;@3;)
            local.get 7
            f64.const 0x1p+0 (;=1;)
            f64.eq
            br_if 1 (;@3;)
          end
          local.get 5
          i32.const 16
          i32.add
          local.get 0
          i32.load offset=4
          local.get 8
          call $fn_1083
          local.get 3
          local.get 5
          v128.load offset=16 align=8
          v128.store align=8
          br 1 (;@2;)
        end
        local.get 4
        br_if 0 (;@2;)
        local.get 5
        i32.const 16
        i32.add
        local.get 0
        i32.load
        local.get 7
        call $fn_845
        local.get 3
        local.get 5
        v128.load offset=16 align=8
        v128.store align=8
      end
      local.get 5
      local.get 3
      f64.load
      f32.demote_f64
      f32.store offset=16
      local.get 5
      local.get 3
      f64.load offset=8
      f32.demote_f64
      f32.store offset=20
      local.get 5
      local.get 0
      i32.load offset=4
      local.tee 4
      f64.load
      f32.demote_f64
      f32.store offset=8
      local.get 5
      local.get 4
      f64.load offset=8
      f32.demote_f64
      f32.store offset=12
      block  ;; label = @2
        local.get 3
        block (result i32)  ;; label = @3
          local.get 5
          i32.const 16
          i32.add
          local.get 5
          i32.const 8
          i32.add
          call $fn_571
          if  ;; label = @4
            f64.const 0x0p+0 (;=0;)
            local.set 7
            local.get 0
            i32.load offset=4
            br 1 (;@3;)
          end
          local.get 5
          local.get 0
          i32.load offset=4
          local.tee 4
          f64.load offset=16
          f32.demote_f64
          f32.store offset=8
          local.get 5
          local.get 4
          f64.load offset=24
          f32.demote_f64
          f32.store offset=12
          local.get 5
          i32.const 16
          i32.add
          local.get 5
          i32.const 8
          i32.add
          call $fn_571
          i32.eqz
          br_if 1 (;@2;)
          f64.const 0x1p+0 (;=1;)
          local.set 7
          local.get 0
          i32.load offset=4
          i32.const 16
          i32.add
        end
        v128.load align=8
        v128.store align=8
        local.get 2
        local.get 7
        f64.store
      end
      local.get 0
      i32.load offset=8
      local.tee 4
      i32.load8_u offset=454
      if  ;; label = @2
        local.get 4
        f64.load offset=344
        local.get 2
        f64.load
        f64.sub
        f64.abs
        f64.const 0x1p-23 (;=1.19209e-07;)
        f64.lt
        br_if 1 (;@1;)
      end
      local.get 5
      f32.load offset=20
      local.set 9
      block (result f64)  ;; label = @2
        block  ;; label = @3
          local.get 5
          f32.load offset=16
          local.tee 10
          local.get 0
          i32.load
          local.tee 2
          f64.load
          f32.demote_f64
          f32.ne
          br_if 0 (;@3;)
          local.get 9
          local.get 2
          f64.load offset=8
          f32.demote_f64
          f32.ne
          br_if 0 (;@3;)
          f64.const 0x0p+0 (;=0;)
          br 1 (;@2;)
        end
        i32.const 1
        local.set 6
        local.get 10
        local.get 2
        f64.load offset=32
        f32.demote_f64
        f32.ne
        br_if 1 (;@1;)
        local.get 9
        local.get 2
        f64.load offset=40
        f32.demote_f64
        f32.ne
        br_if 1 (;@1;)
        local.get 2
        i32.const 32
        i32.add
        local.set 2
        f64.const 0x1p+0 (;=1;)
      end
      local.set 7
      local.get 3
      local.get 2
      v128.load align=8
      v128.store align=8
      local.get 1
      local.get 7
      f64.store
      i32.const 1
      local.set 6
    end
    local.get 5
    i32.const 32
    i32.add
    global.set 0
    local.get 6)
  ;; Function 2986
  ;; Public source: rotate(SkDCubic const&, int, int, SkDCubic&) | src/pathops/SkOpCubicHull.cpp | match: exact
  (func $fn_2986 (type 8) (param i32 i32 i32 i32) (result i32)
    (local f64 f64 f64 i32 i32)
    local.get 0
    local.get 2
    i32.const 4
    i32.shl
    i32.add
    local.tee 7
    f64.load
    local.get 0
    local.get 1
    i32.const 4
    i32.shl
    i32.add
    local.tee 8
    f64.load
    f64.sub
    local.set 4
    local.get 7
    f64.load offset=8
    local.get 8
    f64.load offset=8
    f64.sub
    local.tee 5
    f64.abs
    f64.const 0x1p-23 (;=1.19209e-07;)
    f64.lt
    i32.eqz
    if  ;; label = @1
      local.get 3
      local.get 4
      local.get 0
      f64.load
      f64.mul
      local.get 5
      local.get 0
      f64.load offset=8
      local.tee 6
      f64.mul
      f64.add
      f64.store
      local.get 3
      local.get 4
      local.get 6
      f64.mul
      local.get 5
      local.get 0
      f64.load
      f64.mul
      f64.sub
      f64.store offset=8
      local.get 3
      local.get 4
      local.get 0
      f64.load offset=16
      f64.mul
      local.get 5
      local.get 0
      f64.load offset=24
      local.tee 6
      f64.mul
      f64.add
      f64.store offset=16
      local.get 3
      local.get 4
      local.get 6
      f64.mul
      local.get 5
      local.get 0
      f64.load offset=16
      f64.mul
      f64.sub
      f64.store offset=24
      local.get 3
      local.get 4
      local.get 0
      f64.load offset=32
      f64.mul
      local.get 5
      local.get 0
      f64.load offset=40
      local.tee 6
      f64.mul
      f64.add
      f64.store offset=32
      local.get 3
      local.get 4
      local.get 6
      f64.mul
      local.get 5
      local.get 0
      f64.load offset=32
      f64.mul
      f64.sub
      f64.store offset=40
      local.get 3
      local.get 4
      local.get 0
      f64.load offset=48
      f64.mul
      local.get 5
      local.get 0
      f64.load offset=56
      local.tee 6
      f64.mul
      f64.add
      f64.store offset=48
      local.get 3
      local.get 4
      local.get 6
      f64.mul
      local.get 5
      local.get 0
      f64.load offset=48
      f64.mul
      f64.sub
      f64.store offset=56
      i32.const 1
      return
    end
    local.get 4
    f64.abs
    f64.const 0x1p-23 (;=1.19209e-07;)
    f64.lt
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 3
    local.get 0
    v128.load align=8
    v128.store align=8
    local.get 3
    local.get 0
    v128.load offset=48 align=8
    v128.store offset=48 align=8
    local.get 3
    local.get 0
    v128.load offset=32 align=8
    v128.store offset=32 align=8
    local.get 3
    local.get 0
    v128.load offset=16 align=8
    v128.store offset=16 align=8
    local.get 5
    f64.const 0x0p+0 (;=0;)
    f64.eq
    if  ;; label = @1
      i32.const 1
      return
    end
    local.get 3
    local.get 2
    i32.const 4
    i32.shl
    i32.add
    local.get 8
    f64.load offset=8
    local.tee 4
    f64.store offset=8
    i32.const 1
    i32.const 3
    local.get 1
    local.get 2
    i32.xor
    i32.sub
    i32.shr_u
    i32.const 3
    i32.xor
    local.tee 7
    local.get 1
    i32.xor
    local.set 1
    local.get 0
    local.get 2
    local.get 7
    i32.xor
    i32.const 4
    i32.shl
    local.tee 2
    i32.add
    f64.load offset=8
    local.get 4
    f64.sub
    f64.abs
    f64.const 0x1p-23 (;=1.19209e-07;)
    f64.lt
    if  ;; label = @1
      local.get 2
      local.get 3
      i32.add
      local.get 4
      f64.store offset=8
      local.get 8
      f64.load offset=8
      local.set 4
    end
    local.get 0
    local.get 1
    i32.const 4
    i32.shl
    local.tee 1
    i32.add
    f64.load offset=8
    local.get 4
    f64.sub
    f64.abs
    f64.const 0x1p-23 (;=1.19209e-07;)
    f64.lt
    if  ;; label = @1
      local.get 1
      local.get 3
      i32.add
      local.get 4
      f64.store offset=8
    end
    i32.const 1)
  ;; Function 2987
  ;; Direct call path from pencil_path_to_svg
  ;; Direct callers in the API: pencil_path_to_svg
  (func $via_path_to_svg_2987 (type 6) (param i32 i32 i32 i32)
    (local f32 f32 f32 f32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 9
    global.set 0
    local.get 9
    local.get 0
    i32.load
    i32.load8_u
    i32.const 5
    i32.shl
    local.get 1
    i32.or
    i32.store8 offset=15
    i32.const 1
    local.set 1
    local.get 0
    i32.load offset=4
    local.get 9
    i32.const 15
    i32.add
    i32.const 1
    call $fn_396
    drop
    local.get 2
    f32.load offset=4
    local.set 4
    local.get 0
    i32.load offset=8
    local.tee 8
    f32.load offset=4
    local.set 5
    local.get 0
    i32.load offset=4
    local.get 2
    f32.load
    local.get 8
    f32.load
    f32.sub
    call $via_path_to_svg_1362
    local.get 0
    i32.load offset=4
    i32.const 115968
    i32.const 1
    call $fn_396
    drop
    local.get 0
    i32.load offset=4
    local.get 4
    local.get 5
    f32.sub
    call $via_path_to_svg_1362
    local.get 3
    i32.const 1
    i32.ne
    if  ;; label = @1
      loop  ;; label = @2
        local.get 2
        local.get 1
        i32.const 3
        i32.shl
        i32.add
        local.tee 8
        f32.load offset=4
        local.set 4
        local.get 8
        f32.load
        local.set 5
        local.get 0
        i32.load offset=8
        local.tee 8
        f32.load offset=4
        local.set 6
        local.get 8
        f32.load
        local.set 7
        local.get 0
        i32.load offset=4
        i32.const 115968
        i32.const 1
        call $fn_396
        drop
        local.get 0
        i32.load offset=4
        local.get 5
        local.get 7
        f32.sub
        call $via_path_to_svg_1362
        local.get 0
        i32.load offset=4
        i32.const 115968
        i32.const 1
        call $fn_396
        drop
        local.get 0
        i32.load offset=4
        local.get 4
        local.get 6
        f32.sub
        call $via_path_to_svg_1362
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 2
    local.get 3
    i32.const 3
    i32.shl
    i32.add
    local.tee 1
    i32.const 8
    i32.sub
    f32.load
    local.set 4
    local.get 0
    i32.load offset=8
    local.tee 2
    local.get 1
    i32.const 4
    i32.sub
    f32.load
    local.get 0
    i32.load
    i32.load8_u
    f32.convert_i32_u
    local.tee 5
    f32.mul
    f32.store offset=4
    local.get 2
    local.get 4
    local.get 5
    f32.mul
    f32.store
    local.get 9
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2988
  ;; Public source: SkParse::FindScalar(char const*, float*) | src/utils/SkParse.cpp | match: exact
  ;; Direct call path from pencil_path_make_from_svg
  ;; Direct callers in the API: pencil_path_make_from_svg
  (func $via_path_make_from_svg_2988 (type 3) (param i32 i32) (result i32)
    (local i32 i32 f64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    loop  ;; label = @1
      local.get 0
      local.tee 3
      i32.const 1
      i32.add
      local.set 0
      local.get 3
      i32.load8_s
      i32.const 1
      i32.sub
      i32.const 32
      i32.lt_u
      br_if 0 (;@1;)
    end
    local.get 3
    local.get 2
    i32.const 12
    i32.add
    call $via_path_make_from_svg_2153
    local.set 4
    block  ;; label = @1
      local.get 2
      i32.load offset=12
      local.tee 0
      local.get 3
      i32.eq
      if  ;; label = @2
        i32.const 0
        local.set 0
        br 1 (;@1;)
      end
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 4
      f32.demote_f64
      f32.store
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 2989
  ;; Public source: skia::textlayout::ParagraphImpl::findAllBlocks(skia::textlayout::SkRange<unsigned long>) | modules/skparagraph/src/ParagraphImpl.cpp | match: exact
  (func $fn_2989 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.load offset=468
    local.tee 5
    local.get 1
    i32.load offset=472
    local.tee 3
    i32.const 284
    i32.mul
    i32.add
    local.set 4
    local.get 5
    local.set 1
    local.get 3
    if  ;; label = @1
      local.get 2
      i32.load
      local.set 7
      loop  ;; label = @2
        local.get 1
        local.get 1
        local.get 3
        i32.const 1
        i32.shr_u
        local.tee 6
        i32.const 284
        i32.mul
        i32.add
        local.tee 1
        i32.const 284
        i32.add
        local.get 1
        i32.load offset=4
        local.get 7
        i32.gt_u
        local.tee 8
        select
        local.set 1
        local.get 6
        local.get 3
        local.get 6
        i32.const -1
        i32.xor
        i32.add
        local.get 8
        select
        local.tee 3
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 1
      local.get 4
      i32.eq
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=4
      local.set 2
      local.get 1
      local.set 3
      loop  ;; label = @2
        local.get 2
        local.get 3
        i32.load
        i32.le_u
        if  ;; label = @3
          local.get 3
          local.set 4
          br 2 (;@1;)
        end
        local.get 3
        i32.const 284
        i32.add
        local.tee 3
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 1
    local.get 4
    i32.eq
    if  ;; label = @1
      local.get 0
      i32.const 1868344
      i64.load
      i64.store align=4
      return
    end
    local.get 0
    local.get 4
    local.get 5
    i32.sub
    i32.const 284
    i32.div_s
    i32.store offset=4
    local.get 0
    local.get 1
    local.get 5
    i32.sub
    i32.const 284
    i32.div_s
    i32.store)
  ;; Function 2990
  ;; Public source: skia::textlayout::ParagraphImpl::buildClusterTable()::$_0::operator()(unsigned long, unsigned long, unsigned long, unsigned long, float) const | modules/skparagraph/src/ParagraphImpl.cpp | match: exact
  (func $fn_2990 (type 140) (param i32 i32 i32 i32 i32 f32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 i64 i64 f32)
    global.get 0
    i32.const 160
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    local.get 2
    i32.store offset=128
    local.get 6
    local.get 1
    i32.store offset=132
    local.get 6
    local.get 5
    f32.store offset=124
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        local.get 4
        i32.ge_u
        br_if 0 (;@2;)
        local.get 6
        local.get 0
        i32.load offset=4
        local.tee 9
        i32.load offset=492
        i32.const 8
        i32.add
        local.tee 7
        local.get 3
        i32.add
        i32.store offset=120
        local.get 4
        local.get 7
        i32.add
        local.set 7
        loop  ;; label = @3
          local.get 6
          i32.const 120
          i32.add
          local.get 7
          call $fn_573
          local.tee 11
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            local.get 8
            local.get 9
            i32.load offset=720
            local.tee 8
            local.get 11
            local.get 8
            i32.load
            i32.load offset=40
            call_indirect (type 3)
            local.tee 11
            i32.or
            local.set 8
            local.get 11
            i32.const 1
            i32.xor
            local.get 10
            i32.or
            local.set 10
            local.get 6
            i32.load offset=120
            local.get 7
            i32.lt_u
            br_if 1 (;@3;)
          end
        end
        local.get 8
        i32.const 1
        i32.and
        local.get 10
        i32.const 1
        i32.and
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 9
          i32.load offset=540
          local.set 1
          local.get 3
          i32.const 0
          i32.lt_s
          local.set 2
          local.get 3
          local.set 7
          loop  ;; label = @4
            local.get 2
            br_if 3 (;@1;)
            local.get 1
            local.get 7
            i32.le_s
            br_if 3 (;@1;)
            local.get 9
            i32.load offset=536
            local.get 7
            i32.const 2
            i32.shl
            i32.add
            local.get 9
            i32.load offset=516
            i32.store
            local.get 7
            i32.const 1
            i32.add
            local.tee 7
            local.get 4
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 9
          i32.load offset=492
          local.set 1
          local.get 6
          local.get 4
          local.get 3
          i32.sub
          i32.store offset=16
          local.get 6
          local.get 1
          local.get 3
          i32.add
          i32.const 8
          i32.add
          i32.store offset=12
          local.get 6
          local.get 9
          i32.store offset=144
          local.get 9
          i32.const 512
          i32.add
          local.get 6
          i32.const 144
          i32.add
          local.get 0
          local.get 6
          i32.const 132
          i32.add
          local.get 6
          i32.const 128
          i32.add
          local.get 6
          i32.const 12
          i32.add
          local.get 6
          i32.const 124
          i32.add
          call $fn_2991
          i32.const 0
          local.set 7
          local.get 8
          i32.const -1
          i32.xor
          local.get 10
          i32.or
          i32.const 1
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 6
            f32.load offset=124
            f32.abs
            f32.const 0x1p-12 (;=0.000244141;)
            f32.le
            local.set 7
          end
          local.get 9
          i32.load offset=516
          local.tee 0
          i32.eqz
          br_if 2 (;@1;)
          local.get 9
          i32.load offset=512
          local.get 0
          i32.const 36
          i32.mul
          i32.add
          i32.const 3
          i32.sub
          local.get 7
          i32.store8
          local.get 3
          local.get 9
          i32.load offset=528
          i32.ge_s
          br_if 2 (;@1;)
          local.get 9
          i32.load offset=524
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          local.tee 0
          local.get 0
          i32.load
          i32.const 128
          i32.or
          i32.store
          br 1 (;@2;)
        end
        local.get 6
        i64.const 68719476736
        i64.store offset=112 align=4
        local.get 6
        local.get 6
        i32.const 12
        i32.add
        i32.store offset=108
        loop  ;; label = @3
          local.get 4
          local.get 3
          local.tee 10
          i32.const 1
          i32.add
          local.tee 8
          local.get 4
          local.get 8
          i32.gt_u
          select
          local.tee 7
          i32.const 1
          i32.sub
          local.set 11
          loop  ;; label = @4
            block  ;; label = @5
              local.get 3
              local.get 11
              i32.eq
              if  ;; label = @6
                local.get 7
                local.set 3
                br 1 (;@5;)
              end
              local.get 8
              i32.const 0
              i32.lt_s
              br_if 4 (;@1;)
              local.get 3
              i32.const 1
              i32.add
              local.tee 3
              local.get 9
              i32.load offset=528
              i32.ge_s
              br_if 4 (;@1;)
              local.get 9
              i32.load offset=524
              local.get 3
              i32.const 2
              i32.shl
              i32.add
              i32.load8_u
              i32.const 2
              i32.and
              i32.eqz
              br_if 1 (;@4;)
            end
          end
          local.get 6
          local.get 9
          i32.load offset=492
          i32.const 8
          i32.add
          local.tee 7
          local.get 10
          i32.add
          i32.store offset=8
          local.get 3
          local.get 7
          i32.add
          local.set 7
          loop  ;; label = @4
            block  ;; label = @5
              local.get 6
              i32.load offset=8
              local.get 7
              i32.ge_u
              local.tee 11
              br_if 0 (;@5;)
              local.get 6
              i32.const 8
              i32.add
              local.get 7
              call $fn_573
              local.tee 8
              i32.const 0
              i32.lt_s
              br_if 0 (;@5;)
              local.get 9
              i32.load offset=720
              local.tee 12
              local.get 8
              local.get 12
              i32.load
              i32.load offset=40
              call_indirect (type 3)
              br_if 1 (;@4;)
            end
          end
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 6
                    i32.load offset=112
                    local.tee 8
                    if  ;; label = @9
                      local.get 11
                      local.get 6
                      i32.load offset=108
                      local.tee 7
                      local.get 8
                      i32.const 12
                      i32.mul
                      i32.add
                      local.tee 12
                      i32.const 4
                      i32.sub
                      i32.load8_u
                      i32.eq
                      if  ;; label = @10
                        local.get 12
                        i32.const 8
                        i32.sub
                        local.get 3
                        i32.store
                        br 6 (;@4;)
                      end
                      local.get 6
                      i32.load offset=116
                      i32.const 1
                      i32.shr_u
                      local.get 8
                      i32.gt_s
                      br_if 1 (;@8;)
                      local.get 8
                      i32.const 357913941
                      i32.lt_u
                      br_if 3 (;@6;)
                      call $fn_230
                      local.get 6
                      i32.load offset=112
                      local.set 8
                      br 3 (;@6;)
                    end
                    local.get 6
                    i32.load offset=116
                    i32.const 2
                    i32.lt_u
                    br_if 1 (;@7;)
                    local.get 6
                    i32.load offset=108
                    local.set 7
                  end
                  local.get 7
                  local.get 8
                  i32.const 12
                  i32.mul
                  i32.add
                  local.tee 7
                  local.get 11
                  i32.store8 offset=8
                  local.get 7
                  local.get 3
                  i32.store offset=4
                  local.get 7
                  local.get 10
                  i32.store
                  local.get 7
                  local.get 6
                  i32.load16_u offset=4 align=1
                  i32.store16 offset=9 align=1
                  local.get 7
                  local.get 6
                  i32.load8_u offset=6
                  i32.store8 offset=11
                  br 2 (;@5;)
                end
                i32.const 0
                local.set 8
              end
              local.get 6
              i64.const 357913941
              i64.store offset=152
              local.get 6
              i32.const 12
              i32.store offset=144
              local.get 6
              i32.const 136
              i32.add
              local.get 6
              i32.const 144
              i32.add
              local.get 8
              i32.const 1
              i32.add
              f64.const 0x1.8p+0 (;=1.5;)
              call $fn_220
              local.get 6
              i32.load offset=136
              local.get 6
              i32.load offset=112
              i32.const 12
              i32.mul
              i32.add
              local.tee 7
              local.get 11
              i32.store8 offset=8
              local.get 7
              local.get 3
              i32.store offset=4
              local.get 7
              local.get 10
              i32.store
              local.get 7
              local.get 6
              i32.load8_u offset=6
              i32.store8 offset=11
              local.get 7
              local.get 6
              i32.load16_u offset=4 align=1
              i32.store16 offset=9 align=1
              local.get 6
              i64.load offset=136
              local.tee 19
              i64.const 32
              i64.shr_u
              local.set 20
              local.get 19
              i32.wrap_i64
              local.set 7
              block  ;; label = @6
                local.get 6
                i32.load offset=112
                i32.const 12
                i32.mul
                local.tee 8
                i32.eqz
                br_if 0 (;@6;)
                local.get 8
                i32.eqz
                br_if 0 (;@6;)
                local.get 7
                local.get 6
                i32.load offset=108
                local.get 8
                memory.copy
              end
              local.get 6
              i32.load8_u offset=116
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 6
                i32.load offset=108
                call $free_if_nonzero_208
              end
              local.get 6
              local.get 7
              i32.store offset=108
              local.get 6
              local.get 20
              i32.wrap_i64
              i32.const 12
              i32.div_u
              i32.const 1
              i32.shl
              i32.const 1
              i32.or
              i32.store offset=116
            end
            local.get 6
            local.get 6
            i32.load offset=112
            i32.const 1
            i32.add
            local.tee 8
            i32.store offset=112
          end
          local.get 3
          local.get 4
          i32.lt_u
          br_if 0 (;@3;)
        end
        local.get 6
        i32.load offset=108
        local.tee 7
        local.get 8
        i32.const 12
        i32.mul
        local.tee 3
        i32.add
        local.set 11
        i32.const 0
        local.set 10
        block  ;; label = @3
          local.get 8
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.const 12
          i32.sub
          local.tee 4
          i32.const 12
          i32.div_u
          local.set 12
          local.get 7
          local.set 3
          local.get 4
          i32.const 36
          i32.ge_u
          if  ;; label = @4
            local.get 3
            i32.const 44
            i32.add
            local.set 13
            local.get 3
            i32.const 32
            i32.add
            local.set 14
            local.get 3
            i32.const 20
            i32.add
            local.set 15
            local.get 3
            i32.const 8
            i32.add
            local.set 16
            local.get 3
            local.get 12
            i32.const 1
            i32.add
            local.tee 17
            i32.const 1073741820
            i32.and
            local.tee 12
            i32.const 12
            i32.mul
            i32.add
            local.set 3
            i32.const 0
            local.set 4
            loop  ;; label = @5
              local.get 18
              local.get 13
              local.get 4
              i32.const 12
              i32.mul
              local.tee 10
              i32.add
              local.get 10
              local.get 14
              i32.add
              local.get 10
              local.get 15
              i32.add
              local.get 10
              local.get 16
              i32.add
              v128.load8_splat
              v128.load8_lane 1
              v128.load8_lane 2
              v128.load8_lane 3
              v128.const i32x4 0x01010101 0x01010101 0x01010101 0x01010101
              v128.xor
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              i32x4.add
              local.set 18
              local.get 4
              i32.const 4
              i32.add
              local.tee 4
              local.get 12
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 18
            local.get 18
            local.get 18
            i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
            i32x4.add
            local.tee 18
            local.get 18
            local.get 18
            i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
            i32x4.add
            i32x4.extract_lane 0
            local.set 10
            local.get 12
            local.get 17
            i32.eq
            br_if 1 (;@3;)
          end
          loop  ;; label = @4
            local.get 10
            local.get 3
            i32.load8_u offset=8
            i32.const 1
            i32.xor
            i32.add
            local.set 10
            local.get 3
            i32.const 12
            i32.add
            local.tee 3
            local.get 11
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.load
        local.tee 3
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 3
        local.get 9
        i32.load offset=504
        i32.ge_s
        br_if 1 (;@1;)
        local.get 8
        if  ;; label = @3
          local.get 5
          local.get 10
          f32.convert_i32_u
          f32.div
          local.get 5
          local.get 10
          i32.const 1
          i32.gt_u
          select
          local.set 21
          local.get 9
          i32.const 512
          i32.add
          local.set 12
          local.get 9
          i32.load offset=500
          local.get 3
          i32.const 192
          i32.mul
          i32.add
          i32.load8_u offset=181
          i32.const 1
          i32.and
          i32.eqz
          local.set 13
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 6
            local.get 1
            i32.store offset=136
            local.get 6
            local.get 2
            i32.store offset=8
            i32.const 1
            local.set 4
            local.get 21
            local.set 5
            local.get 7
            i32.load8_u offset=8
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 6
              local.get 1
              local.get 2
              local.get 3
              local.get 13
              i32.xor
              i32.const 1
              i32.and
              select
              local.tee 4
              i32.store offset=8
              local.get 6
              local.get 4
              i32.store offset=136
              f32.const 0x0p+0 (;=0;)
              local.set 5
              local.get 3
              local.set 4
            end
            local.get 6
            local.get 5
            f32.store offset=4
            local.get 7
            i32.load
            local.tee 8
            local.get 7
            i32.load offset=4
            local.tee 10
            i32.lt_u
            if  ;; label = @5
              local.get 9
              i32.load offset=540
              local.set 14
              local.get 8
              local.set 3
              loop  ;; label = @6
                local.get 8
                i32.const 0
                i32.lt_s
                br_if 5 (;@1;)
                local.get 3
                local.get 14
                i32.ge_s
                br_if 5 (;@1;)
                local.get 9
                i32.load offset=536
                local.get 3
                i32.const 2
                i32.shl
                i32.add
                local.get 9
                i32.load offset=516
                i32.store
                local.get 3
                i32.const 1
                i32.add
                local.tee 3
                local.get 7
                i32.load offset=4
                local.tee 10
                i32.lt_u
                br_if 0 (;@6;)
              end
              local.get 7
              i32.load
              local.set 8
            end
            local.get 9
            i32.load offset=492
            local.set 3
            local.get 6
            local.get 10
            local.get 8
            i32.sub
            i32.store offset=148
            local.get 6
            local.get 3
            local.get 8
            i32.add
            i32.const 8
            i32.add
            i32.store offset=144
            local.get 6
            local.get 9
            i32.store
            local.get 12
            local.get 6
            local.get 0
            local.get 6
            i32.const 136
            i32.add
            local.get 6
            i32.const 8
            i32.add
            local.get 6
            i32.const 144
            i32.add
            local.get 6
            i32.const 4
            i32.add
            call $fn_2991
            local.get 9
            i32.load offset=516
            local.tee 3
            i32.eqz
            br_if 3 (;@1;)
            local.get 9
            i32.load offset=512
            local.get 3
            i32.const 36
            i32.mul
            i32.add
            i32.const 3
            i32.sub
            local.get 7
            i32.load8_u offset=8
            i32.store8
            local.get 7
            i32.load
            local.tee 3
            i32.const 0
            i32.lt_s
            br_if 3 (;@1;)
            local.get 3
            local.get 9
            i32.load offset=528
            i32.ge_s
            br_if 3 (;@1;)
            local.get 9
            i32.load offset=524
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            local.tee 3
            local.get 3
            i32.load
            i32.const 128
            i32.or
            i32.store
            local.get 4
            local.set 3
            local.get 7
            i32.const 12
            i32.add
            local.tee 7
            local.get 11
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 6
        i32.load8_u offset=116
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 6
        i32.load offset=108
        call $free_if_nonzero_208
      end
      local.get 6
      i32.const 160
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 2991
  ;; Public source: skia::textlayout::Cluster& skia_private::TArray<skia::textlayout::Cluster, true>::emplace_back<skia::textlayout::ParagraphImpl*, unsigned long&, unsigned long, unsigned long, SkSpan<char const, 4294967295ul>, float>(skia::textlayout::ParagraphImpl*&&, unsigned long&, unsigned long&&, unsigned long&&, SkSpan<char const, 4294967295ul>&&, float&&) | modules/skparagraph/src/ParagraphImpl.cpp | match: exact
  (func $fn_2991 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i64 f32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 7
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 8
      local.get 0
      i32.load offset=8
      i32.const 1
      i32.shr_u
      i32.lt_s
      if  ;; label = @2
        local.get 4
        i32.load
        local.set 4
        local.get 3
        i32.load
        local.set 3
        local.get 2
        i32.load
        local.set 2
        local.get 1
        i32.load
        local.set 1
        local.get 0
        i32.load
        local.get 7
        local.get 5
        i64.load align=4
        local.tee 10
        i64.store offset=16
        local.get 6
        f32.load
        local.set 11
        local.get 7
        local.get 10
        i64.store
        local.get 8
        i32.const 36
        i32.mul
        i32.add
        local.get 1
        local.get 2
        local.get 3
        local.get 4
        local.get 7
        local.get 11
        call $fn_2325
        br 1 (;@1;)
      end
      local.get 8
      i32.const 119304647
      i32.ge_u
      if  ;; label = @2
        call $fn_230
        local.get 0
        i32.load offset=4
        local.set 8
      end
      local.get 7
      i64.const 119304647
      i64.store offset=40
      local.get 7
      i32.const 36
      i32.store offset=32
      local.get 7
      i32.const 24
      i32.add
      local.get 7
      i32.const 32
      i32.add
      local.get 8
      i32.const 1
      i32.add
      f64.const 0x1.8p+0 (;=1.5;)
      call $fn_220
      local.get 4
      i32.load
      local.set 4
      local.get 3
      i32.load
      local.set 3
      local.get 2
      i32.load
      local.set 2
      local.get 1
      i32.load
      local.set 1
      local.get 0
      i32.load offset=4
      local.set 8
      local.get 7
      local.get 5
      i64.load align=4
      local.tee 10
      i64.store offset=32
      local.get 6
      f32.load
      local.set 11
      local.get 7
      local.get 10
      i64.store offset=8
      local.get 7
      i32.load offset=24
      local.get 8
      i32.const 36
      i32.mul
      i32.add
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      local.get 7
      i32.const 8
      i32.add
      local.get 11
      call $fn_2325
      local.get 7
      i64.load offset=24
      local.set 10
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        i32.const 36
        i32.mul
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 10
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
      local.get 10
      i64.store32
      local.get 0
      local.get 10
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      i32.const 36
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
    local.get 7
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 2992
  ;; Public source: skia::textlayout::ParagraphImpl::buildClusterTable() | modules/skparagraph/src/ParagraphImpl.cpp | match: exact
  (func $fn_2992 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 f32 f32 f32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.load offset=500
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        block (result i32)  ;; label = @3
          local.get 0
          i32.load offset=504
          local.tee 10
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.const 516
            i32.add
            local.set 12
            local.get 0
            i32.const 512
            i32.add
            local.set 8
            i32.const 1
            local.set 5
            local.get 0
            i32.load offset=516
            i32.const 1
            i32.add
            br 1 (;@3;)
          end
          local.get 3
          local.get 10
          i32.const 192
          i32.mul
          i32.add
          local.set 11
          local.get 0
          i32.load offset=524
          local.set 8
          local.get 0
          i32.load offset=528
          local.set 6
          i32.const 1
          local.set 5
          local.get 3
          local.set 1
          loop  ;; label = @4
            i32.const 1
            local.set 2
            local.get 1
            i32.load offset=40
            i32.const -1
            i32.eq
            if  ;; label = @5
              i32.const 1
              local.get 1
              i32.load offset=76
              i32.load offset=4
              local.tee 2
              local.get 2
              i32.const 1
              i32.le_u
              select
              local.set 2
            end
            local.get 1
            i32.load offset=4
            local.tee 7
            i32.const 0
            i32.lt_s
            br_if 3 (;@1;)
            local.get 6
            local.get 7
            i32.le_s
            br_if 3 (;@1;)
            local.get 8
            local.get 7
            i32.const 2
            i32.shl
            i32.add
            local.tee 7
            local.get 7
            i32.load
            i32.const 130
            i32.or
            i32.store
            local.get 2
            local.get 5
            i32.add
            local.set 5
            local.get 1
            i32.const 192
            i32.add
            local.tee 1
            local.get 11
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 11
          i32.const 188
          i32.sub
          local.tee 6
          i64.load align=4
          local.tee 15
          i64.const 0
          i64.lt_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=528
          local.tee 7
          local.get 15
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          local.tee 2
          i32.le_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=524
          local.tee 1
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          local.tee 2
          local.get 2
          i32.load
          i32.const 2
          i32.or
          i32.store
          local.get 6
          i64.load align=4
          local.tee 15
          i64.const 0
          i64.lt_s
          br_if 2 (;@1;)
          local.get 7
          local.get 15
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          local.tee 2
          i32.le_s
          br_if 2 (;@1;)
          local.get 1
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          local.tee 2
          local.get 2
          i32.load
          i32.const 128
          i32.or
          i32.store
          local.get 0
          i32.const 516
          i32.add
          local.set 12
          local.get 0
          i32.const 512
          i32.add
          local.set 8
          local.get 5
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=516
          local.get 5
          i32.add
        end
        local.tee 1
        local.get 0
        i32.load offset=520
        i32.const 1
        i32.shr_u
        i32.le_s
        br_if 0 (;@2;)
        local.get 1
        i32.const 119304648
        i32.ge_u
        if  ;; label = @3
          call $fn_230
          local.get 12
          i32.load
          local.get 5
          i32.add
          local.set 1
        end
        local.get 4
        i64.const 119304647
        i64.store offset=40
        local.get 4
        i32.const 36
        i32.store offset=32
        local.get 4
        i32.const 24
        i32.add
        local.get 4
        i32.const 32
        i32.add
        local.get 1
        f64.const 0x1p+0 (;=1;)
        call $fn_220
        local.get 4
        i32.load offset=28
        local.set 2
        local.get 4
        i32.load offset=24
        local.set 3
        block  ;; label = @3
          local.get 12
          i32.load
          i32.const 36
          i32.mul
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          local.get 8
          i32.load
          local.get 1
          memory.copy
        end
        local.get 0
        i32.load8_u offset=520
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 8
          i32.load
          call $free_if_nonzero_208
        end
        local.get 0
        local.get 3
        i32.store offset=512
        local.get 0
        local.get 2
        i32.const 36
        i32.div_u
        i32.const 1
        i32.shl
        i32.const 1
        i32.or
        i32.store offset=520
        local.get 0
        i32.load offset=504
        local.set 10
        local.get 0
        i32.load offset=500
        local.set 3
      end
      local.get 10
      if  ;; label = @2
        local.get 3
        local.get 10
        i32.const 192
        i32.mul
        i32.add
        local.set 11
        loop  ;; label = @3
          local.get 4
          local.get 3
          i32.load offset=44
          local.tee 2
          i32.store offset=20
          local.get 12
          i32.load
          local.set 13
          block  ;; label = @4
            local.get 3
            i32.load offset=40
            i32.const -1
            i32.ne
            if  ;; label = @5
              local.get 3
              i64.load offset=4 align=4
              local.tee 15
              i32.wrap_i64
              local.tee 2
              local.get 15
              i64.const 32
              i64.shr_u
              i32.wrap_i64
              local.tee 5
              i32.lt_u
              if  ;; label = @6
                local.get 0
                i32.load offset=536
                local.set 6
                local.get 0
                i32.load offset=540
                local.set 7
                local.get 2
                local.set 1
                loop  ;; label = @7
                  local.get 2
                  i32.const 0
                  i32.lt_s
                  br_if 6 (;@1;)
                  local.get 1
                  local.get 7
                  i32.ge_s
                  br_if 6 (;@1;)
                  local.get 6
                  local.get 1
                  i32.const 2
                  i32.shl
                  i32.add
                  local.get 13
                  i32.store
                  local.get 1
                  i32.const 1
                  i32.add
                  local.tee 1
                  local.get 3
                  i64.load offset=4 align=4
                  local.tee 15
                  i64.const 32
                  i64.shr_u
                  i32.wrap_i64
                  local.tee 5
                  i32.lt_u
                  br_if 0 (;@7;)
                end
                local.get 15
                i32.wrap_i64
                local.set 2
              end
              local.get 4
              local.get 0
              i32.store offset=16
              local.get 4
              i32.const 0
              i32.store offset=12
              local.get 4
              i32.const 1
              i32.store offset=8
              local.get 0
              i32.load offset=492
              local.set 1
              local.get 4
              local.get 5
              local.get 2
              i32.sub
              i32.store offset=36
              local.get 4
              local.get 1
              local.get 2
              i32.add
              i32.const 8
              i32.add
              i32.store offset=32
              local.get 3
              f32.load offset=112
              local.set 17
              local.get 3
              f32.load offset=100
              local.set 18
              local.get 3
              f32.load offset=104
              local.set 16
              local.get 4
              local.get 3
              f32.load offset=48
              f32.store offset=24
              local.get 4
              local.get 17
              local.get 16
              local.get 18
              f32.sub
              f32.add
              f32.store offset=28
              local.get 8
              local.get 4
              i32.const 16
              i32.add
              local.get 4
              i32.const 20
              i32.add
              local.get 4
              i32.const 12
              i32.add
              local.get 4
              i32.const 8
              i32.add
              local.get 4
              i32.const 32
              i32.add
              local.get 4
              i32.const 24
              i32.add
              call $fn_2991
              local.get 3
              i32.load offset=4
              local.tee 1
              i32.const 0
              i32.lt_s
              br_if 4 (;@1;)
              local.get 0
              i32.load offset=528
              local.tee 2
              local.get 1
              i32.le_s
              br_if 4 (;@1;)
              local.get 0
              i32.load offset=524
              local.tee 7
              local.get 1
              i32.const 2
              i32.shl
              i32.add
              local.tee 1
              local.get 1
              i32.load
              i32.const 4
              i32.or
              i32.store
              local.get 3
              i64.load offset=4 align=4
              local.tee 15
              i64.const 0
              i64.lt_s
              br_if 4 (;@1;)
              local.get 2
              local.get 15
              i64.const 32
              i64.shr_u
              i32.wrap_i64
              local.tee 1
              i32.le_s
              br_if 4 (;@1;)
              local.get 7
              local.get 1
              i32.const 2
              i32.shl
              i32.add
              local.tee 1
              local.get 1
              i32.load
              i32.const 4
              i32.or
              i32.store
              br 1 (;@4;)
            end
            local.get 4
            local.get 0
            i32.store offset=36
            local.get 4
            local.get 2
            i32.store offset=32
            block  ;; label = @5
              local.get 3
              i32.load offset=76
              local.tee 5
              i32.load offset=4
              local.tee 2
              i32.eqz
              if  ;; label = @6
                local.get 4
                i32.const 32
                i32.add
                i32.const 0
                i32.const 0
                local.get 3
                i32.load offset=4
                local.get 3
                i32.load offset=8
                f32.const 0x0p+0 (;=0;)
                call $fn_2990
                br 1 (;@5;)
              end
              local.get 3
              i32.load8_u offset=181
              i32.const 1
              i32.and
              i32.eqz
              if  ;; label = @6
                local.get 3
                i32.load offset=68
                local.set 7
                i32.const 1
                local.set 1
                i32.const 0
                local.set 6
                loop  ;; label = @7
                  local.get 7
                  local.get 5
                  i32.const 12
                  i32.add
                  local.tee 14
                  local.get 2
                  i32.const 3
                  i32.shl
                  i32.add
                  local.get 1
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load offset=8
                  local.tee 2
                  i32.lt_u
                  if  ;; label = @8
                    local.get 3
                    i32.load offset=64
                    local.set 9
                    f32.const 0x0p+0 (;=0;)
                    local.set 16
                    block  ;; label = @9
                      local.get 1
                      local.get 6
                      i32.le_u
                      br_if 0 (;@9;)
                      local.get 3
                      i32.load offset=84
                      local.tee 5
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 1
                      i32.const 1
                      i32.sub
                      local.tee 10
                      i32.const 0
                      i32.lt_s
                      br_if 8 (;@1;)
                      local.get 5
                      local.get 10
                      i32.le_s
                      br_if 8 (;@1;)
                      local.get 6
                      i32.const 0
                      i32.lt_s
                      br_if 8 (;@1;)
                      local.get 5
                      local.get 6
                      i32.le_s
                      br_if 8 (;@1;)
                      local.get 3
                      i32.load offset=80
                      local.tee 5
                      local.get 10
                      i32.const 3
                      i32.shl
                      i32.add
                      f32.load
                      local.get 5
                      local.get 6
                      i32.const 3
                      i32.shl
                      i32.add
                      f32.load offset=4
                      f32.sub
                      local.set 16
                    end
                    local.get 4
                    i32.const 32
                    i32.add
                    local.get 6
                    local.get 1
                    local.get 7
                    local.get 9
                    i32.add
                    local.get 2
                    local.get 9
                    i32.add
                    local.get 16
                    local.get 14
                    local.get 1
                    i32.const 3
                    i32.shl
                    i32.add
                    f32.load
                    local.get 14
                    local.get 6
                    i32.const 3
                    i32.shl
                    i32.add
                    f32.load
                    f32.sub
                    f32.add
                    call $fn_2990
                    local.get 3
                    i32.load offset=76
                    local.set 5
                    local.get 1
                    local.set 6
                    local.get 2
                    local.set 7
                  end
                  local.get 1
                  i32.const 1
                  i32.add
                  local.tee 1
                  local.get 5
                  i32.load offset=4
                  local.tee 2
                  i32.le_u
                  br_if 0 (;@7;)
                end
                br 1 (;@5;)
              end
              local.get 2
              i32.const 1
              i32.sub
              local.tee 6
              i32.const 0
              i32.lt_s
              br_if 0 (;@5;)
              local.get 3
              i32.load offset=68
              local.set 7
              local.get 2
              local.set 5
              loop  ;; label = @6
                block (result i32)  ;; label = @7
                  local.get 6
                  local.tee 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 3
                    i32.load offset=72
                    local.get 3
                    i32.load offset=68
                    i32.add
                    br 1 (;@7;)
                  end
                  local.get 3
                  i32.load offset=76
                  local.tee 6
                  local.get 6
                  i32.load offset=4
                  i32.const 3
                  i32.shl
                  i32.add
                  local.get 2
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load offset=12
                end
                local.tee 2
                local.get 7
                i32.gt_u
                if  ;; label = @7
                  local.get 3
                  i32.load offset=64
                  local.set 9
                  f32.const 0x0p+0 (;=0;)
                  local.set 16
                  block  ;; label = @8
                    local.get 1
                    local.get 5
                    i32.ge_u
                    br_if 0 (;@8;)
                    local.get 3
                    i32.load offset=84
                    local.tee 6
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 5
                    i32.const 1
                    i32.sub
                    local.tee 10
                    i32.const 0
                    i32.lt_s
                    br_if 7 (;@1;)
                    local.get 6
                    local.get 10
                    i32.le_s
                    br_if 7 (;@1;)
                    local.get 1
                    local.get 6
                    i32.ge_s
                    br_if 7 (;@1;)
                    local.get 3
                    i32.load offset=80
                    local.tee 6
                    local.get 10
                    i32.const 3
                    i32.shl
                    i32.add
                    f32.load
                    local.get 6
                    local.get 1
                    i32.const 3
                    i32.shl
                    i32.add
                    f32.load offset=4
                    f32.sub
                    local.set 16
                  end
                  local.get 4
                  i32.const 32
                  i32.add
                  local.get 1
                  local.get 5
                  local.get 7
                  local.get 9
                  i32.add
                  local.get 2
                  local.get 9
                  i32.add
                  local.get 16
                  local.get 3
                  i32.load offset=76
                  i32.const 12
                  i32.add
                  local.tee 7
                  local.get 5
                  i32.const 3
                  i32.shl
                  i32.add
                  f32.load
                  local.get 7
                  local.get 1
                  i32.const 3
                  i32.shl
                  i32.add
                  f32.load
                  f32.sub
                  f32.add
                  call $fn_2990
                  local.get 1
                  local.set 5
                  local.get 2
                  local.set 7
                end
                local.get 1
                i32.const 1
                i32.sub
                local.set 6
                local.get 1
                local.tee 2
                i32.const 0
                i32.gt_s
                br_if 0 (;@6;)
              end
            end
            local.get 0
            i32.load offset=528
            local.set 2
          end
          local.get 3
          i32.load offset=4
          local.tee 1
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 1
          local.get 2
          i32.ge_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=524
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          local.tee 2
          local.get 2
          i32.load
          i32.const 128
          i32.or
          i32.store
          local.get 3
          local.get 13
          i64.extend_i32_u
          local.get 0
          i64.load32_u offset=516
          i64.const 32
          i64.shl
          i64.or
          i64.store offset=12 align=4
          local.get 0
          local.get 3
          f32.load offset=48
          local.get 0
          f32.load offset=380
          f32.add
          f32.store offset=380
          local.get 3
          i32.const 192
          i32.add
          local.tee 3
          local.get 11
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load offset=492
      local.tee 2
      i32.load
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=540
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=536
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      local.get 0
      i32.load offset=516
      i32.store
      local.get 4
      local.get 0
      i32.store offset=24
      i32.const 0
      local.set 1
      local.get 4
      i32.const 0
      i32.store offset=20
      local.get 4
      i32.const 0
      i32.store offset=16
      local.get 4
      i32.const 0
      i32.store offset=36
      local.get 4
      local.get 2
      local.get 3
      i32.add
      i32.const 8
      i32.add
      i32.store offset=32
      local.get 4
      i32.const 0
      i32.store offset=12
      global.get 0
      i32.const 48
      i32.sub
      local.tee 9
      global.set 0
      block  ;; label = @2
        local.get 8
        i32.load offset=4
        local.tee 10
        local.get 8
        i32.load offset=8
        i32.const 1
        i32.shr_u
        i32.lt_s
        if  ;; label = @3
          local.get 4
          i32.load offset=16
          local.set 11
          local.get 4
          i32.load offset=20
          local.set 5
          i32.const 846640
          i32.load
          local.set 6
          local.get 4
          i32.load offset=24
          local.set 7
          local.get 8
          i32.load
          local.get 9
          local.get 4
          i64.load offset=32 align=4
          local.tee 15
          i64.store offset=16
          local.get 4
          i32.load offset=12
          local.set 2
          local.get 9
          local.get 15
          i64.store
          local.get 10
          i32.const 36
          i32.mul
          i32.add
          local.get 7
          local.get 6
          local.get 5
          local.get 11
          local.get 9
          local.get 2
          f32.convert_i32_s
          call $fn_2325
          br 1 (;@2;)
        end
        local.get 10
        i32.const 119304647
        i32.ge_u
        if  ;; label = @3
          call $fn_230
          local.get 8
          i32.load offset=4
          local.set 10
        end
        local.get 9
        i64.const 119304647
        i64.store offset=40
        local.get 9
        i32.const 36
        i32.store offset=32
        local.get 9
        i32.const 24
        i32.add
        local.get 9
        i32.const 32
        i32.add
        local.get 10
        i32.const 1
        i32.add
        f64.const 0x1.8p+0 (;=1.5;)
        call $fn_220
        local.get 4
        i32.load offset=16
        local.set 11
        local.get 4
        i32.load offset=20
        local.set 5
        i32.const 846640
        i32.load
        local.set 6
        local.get 4
        i32.load offset=24
        local.set 7
        local.get 8
        i32.load offset=4
        local.set 3
        local.get 9
        local.get 4
        i64.load offset=32 align=4
        local.tee 15
        i64.store offset=32
        local.get 4
        i32.load offset=12
        local.set 2
        local.get 9
        local.get 15
        i64.store offset=8
        local.get 9
        i32.load offset=24
        local.get 3
        i32.const 36
        i32.mul
        i32.add
        local.get 7
        local.get 6
        local.get 5
        local.get 11
        local.get 9
        i32.const 8
        i32.add
        local.get 2
        f32.convert_i32_s
        call $fn_2325
        local.get 9
        i64.load offset=24
        local.set 15
        block  ;; label = @3
          local.get 8
          i32.load offset=4
          i32.const 36
          i32.mul
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 15
          i32.wrap_i64
          local.get 8
          i32.load
          local.get 2
          memory.copy
        end
        local.get 8
        i32.load8_u offset=8
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 8
          i32.load
          call $free_if_nonzero_208
        end
        local.get 8
        local.get 15
        i64.store32
        local.get 8
        local.get 15
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32.const 36
        i32.div_u
        i32.const 1
        i32.shl
        i32.const 1
        i32.or
        i32.store offset=8
      end
      local.get 8
      local.get 8
      i32.load offset=4
      i32.const 1
      i32.add
      i32.store offset=4
      local.get 9
      i32.const 48
      i32.add
      global.set 0
      local.get 0
      i32.load offset=540
      local.tee 2
      i32.const 0
      local.get 2
      i32.const 0
      i32.gt_s
      select
      local.set 5
      local.get 0
      i32.load offset=536
      local.set 6
      local.get 0
      i32.load offset=492
      i32.load
      local.set 7
      i32.const 0
      local.set 2
      loop  ;; label = @2
        local.get 1
        local.get 5
        i32.eq
        br_if 1 (;@1;)
        local.get 6
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.tee 0
        i32.load
        local.tee 3
        i32.const -1
        i32.eq
        if  ;; label = @3
          local.get 0
          local.get 2
          i32.store
          local.get 2
          local.set 3
        end
        local.get 1
        local.get 7
        i32.eq
        local.get 1
        i32.const 1
        i32.add
        local.set 1
        local.get 3
        local.set 2
        i32.eqz
        br_if 0 (;@2;)
      end
      local.get 4
      i32.const 48
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 2993
  (func $fn_2993 (type 49) (param i32 i32 i32) (result f32)
    (local i32 i32 f32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        local.get 2
        i32.ge_u
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=84
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const 1
        i32.sub
        local.tee 4
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 3
        local.get 4
        i32.le_s
        br_if 1 (;@1;)
        local.get 1
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 1
        local.get 3
        i32.ge_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=80
        local.tee 3
        local.get 4
        i32.const 3
        i32.shl
        i32.add
        f32.load
        local.get 3
        local.get 1
        i32.const 3
        i32.shl
        i32.add
        f32.load offset=4
        f32.sub
        local.set 5
      end
      local.get 5
      local.get 0
      i32.load offset=76
      i32.const 12
      i32.add
      local.tee 0
      local.get 2
      i32.const 3
      i32.shl
      i32.add
      f32.load
      local.get 0
      local.get 1
      i32.const 3
      i32.shl
      i32.add
      f32.load
      f32.sub
      f32.add
      return
    end
    unreachable)
  ;; Function 2994
  ;; Initial table slot: 6144
  (func $fn_2994 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.const 1831740
    i32.store
    local.get 0
    i32.load offset=88
    local.tee 3
    if  ;; label = @1
      local.get 3
      local.tee 1
      local.get 0
      i32.load offset=92
      local.tee 4
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          block  ;; label = @4
            local.get 4
            i32.const 20
            i32.sub
            i32.load
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const -1
            i32.atomic.rmw.add offset=4
            br_if 0 (;@4;)
            local.get 2
            local.get 2
            i32.load
            i32.load offset=8
            call_indirect (type 0)
            block  ;; label = @5
              local.get 2
              i32.load offset=8
              local.tee 1
              if  ;; label = @6
                local.get 2
                local.get 1
                i32.const 1
                i32.sub
                i32.store offset=8
                local.get 1
                br_if 1 (;@5;)
              end
              local.get 2
              local.get 2
              i32.load
              i32.load offset=16
              call_indirect (type 0)
            end
          end
          local.get 3
          local.get 4
          i32.const 24
          i32.sub
          local.tee 4
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 0
        i32.load offset=88
        local.set 1
      end
      local.get 0
      local.get 3
      i32.store offset=92
      local.get 0
      i32.load offset=96
      drop
      local.get 1
      call $free
    end
    block  ;; label = @1
      local.get 0
      i32.const -64
      i32.sub
      local.tee 5
      i32.load offset=8
      local.tee 8
      local.get 5
      i32.load offset=4
      local.tee 1
      i32.eq
      if  ;; label = @2
        local.get 5
        i32.const 20
        i32.add
        local.set 4
        br 1 (;@1;)
      end
      local.get 5
      i32.const 20
      i32.add
      local.set 4
      local.get 1
      local.get 5
      i32.load offset=16
      local.tee 2
      i32.const 170
      i32.div_u
      local.tee 3
      i32.const 2
      i32.shl
      i32.add
      local.tee 7
      i32.load
      local.get 2
      local.get 3
      i32.const 170
      i32.mul
      i32.sub
      i32.const 24
      i32.mul
      i32.add
      local.tee 6
      local.get 1
      local.get 5
      i32.load offset=20
      local.get 2
      i32.add
      local.tee 2
      i32.const 170
      i32.div_u
      local.tee 3
      i32.const 2
      i32.shl
      i32.add
      i32.load
      local.get 2
      local.get 3
      i32.const 170
      i32.mul
      i32.sub
      i32.const 24
      i32.mul
      i32.add
      local.tee 3
      i32.eq
      br_if 0 (;@1;)
      loop  ;; label = @2
        block  ;; label = @3
          local.get 6
          i32.load offset=4
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const -1
          i32.atomic.rmw.add offset=4
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i32.load
          i32.load offset=8
          call_indirect (type 0)
          block  ;; label = @4
            local.get 2
            i32.load offset=8
            local.tee 1
            if  ;; label = @5
              local.get 2
              local.get 1
              i32.const 1
              i32.sub
              i32.store offset=8
              local.get 1
              br_if 1 (;@4;)
            end
            local.get 2
            local.get 2
            i32.load
            i32.load offset=16
            call_indirect (type 0)
          end
        end
        local.get 6
        i32.const 24
        i32.add
        local.tee 6
        local.get 7
        i32.load
        i32.sub
        i32.const 4080
        i32.eq
        if  ;; label = @3
          local.get 7
          i32.load offset=4
          local.set 6
          local.get 7
          i32.const 4
          i32.add
          local.set 7
        end
        local.get 3
        local.get 6
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 5
      i32.load offset=4
      local.set 1
      local.get 5
      i32.load offset=8
      local.set 8
    end
    local.get 4
    i32.const 0
    i32.store
    local.get 8
    local.get 1
    i32.sub
    i32.const 2
    i32.shr_s
    local.tee 6
    i32.const 2
    i32.gt_u
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        i32.load
        call $free
        local.get 5
        local.get 5
        i32.load offset=4
        i32.const 4
        i32.add
        local.tee 1
        i32.store offset=4
        local.get 5
        i32.load offset=8
        local.get 1
        i32.sub
        i32.const 2
        i32.shr_s
        local.tee 6
        i32.const 2
        i32.gt_u
        br_if 0 (;@2;)
      end
    end
    i32.const 85
    local.set 1
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 6
          i32.const 1
          i32.sub
          br_table 1 (;@2;) 0 (;@3;) 2 (;@1;)
        end
        i32.const 170
        local.set 1
      end
      local.get 5
      local.get 1
      i32.store offset=16
    end
    local.get 0
    i32.load offset=68
    local.tee 4
    local.get 0
    i32.load offset=72
    local.tee 1
    i32.ne
    if  ;; label = @1
      loop  ;; label = @2
        local.get 4
        i32.load
        call $free
        local.get 4
        i32.const 4
        i32.add
        local.tee 4
        local.get 1
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 0
      i32.load offset=68
      local.set 4
      local.get 0
      i32.load offset=72
      local.set 1
    end
    local.get 1
    local.get 4
    i32.ne
    if  ;; label = @1
      local.get 0
      local.get 1
      local.get 4
      local.get 1
      i32.sub
      i32.const 3
      i32.add
      i32.const -4
      i32.and
      i32.add
      i32.store offset=72
    end
    local.get 5
    i32.load
    local.tee 3
    if  ;; label = @1
      local.get 0
      i32.load offset=76
      drop
      local.get 3
      call $free
    end
    local.get 0
    i32.load8_u offset=60
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=52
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
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
      block  ;; label = @2
        local.get 1
        i32.load offset=8
        local.tee 3
        if  ;; label = @3
          local.get 1
          local.get 3
          i32.const 1
          i32.sub
          i32.store offset=8
          local.get 3
          br_if 1 (;@2;)
        end
        local.get 1
        local.get 1
        i32.load
        i32.load offset=16
        call_indirect (type 0)
      end
    end
    local.get 0)
  ;; Function 2995
  (func $fn_2995 (type 49) (param i32 i32 i32) (result f32)
    (local i32 i32 i32 i32 i32 i32 f32 i64)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load8_u offset=32
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=492
      i32.load
      local.get 2
      i32.load offset=8
      i32.le_u
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 2
        i32.load
        local.tee 4
        i32.const 0
        i32.ge_s
        if  ;; label = @3
          local.get 4
          local.get 0
          i32.load offset=504
          i32.lt_s
          br_if 1 (;@2;)
        end
        unreachable
      end
      local.get 0
      i32.load offset=500
      local.get 4
      i32.const 192
      i32.mul
      i32.add
      local.get 1
      i32.load
      local.tee 6
      i32.load
      local.set 4
      local.get 3
      i32.const 0
      i32.store offset=76
      local.get 3
      i32.const 0
      i32.store offset=52
      i32.const 20
      i32.add
      local.set 8
      block (result i32)  ;; label = @2
        local.get 4
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 5
          i32.const 0
          br 1 (;@2;)
        end
        i32.const 0
        call $free_if_nonzero_208
        block (result i32)  ;; label = @3
          local.get 4
          i32.const 11
          i32.ge_s
          if  ;; label = @4
            local.get 4
            i32.const 2
            call $fn_277
            br 1 (;@3;)
          end
          local.get 3
          i32.const 56
          i32.add
          i32.const 0
          local.get 4
          i32.const 0
          i32.gt_s
          select
        end
        local.set 5
        local.get 3
        local.get 4
        i32.store offset=76
        local.get 3
        local.get 5
        i32.store offset=52
        local.get 1
        i32.load
        local.tee 6
        i32.load
      end
      local.set 7
      local.get 3
      local.get 4
      i32.store offset=48
      local.get 3
      local.get 5
      i32.store offset=44
      local.get 3
      local.get 3
      i64.load offset=44 align=4
      i64.store offset=16
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 8
              local.get 6
              i32.const 8
              i32.add
              local.get 7
              i32.const 0
              local.get 3
              i32.const 16
              i32.add
              call $fn_1128
              local.tee 5
              i32.eqz
              br_if 0 (;@5;)
              i32.const 0
              local.set 4
              local.get 3
              i32.load offset=76
              local.tee 6
              i32.const 0
              local.get 6
              i32.const 0
              i32.gt_s
              select
              local.set 6
              local.get 3
              i32.load offset=52
              local.set 7
              loop  ;; label = @6
                local.get 4
                local.get 6
                i32.eq
                br_if 2 (;@4;)
                local.get 7
                local.get 4
                i32.const 1
                i32.shl
                i32.add
                i32.load16_u
                i32.eqz
                br_if 1 (;@5;)
                local.get 5
                local.get 4
                i32.const 1
                i32.add
                local.tee 4
                i32.ne
                br_if 0 (;@6;)
              end
              br 2 (;@3;)
            end
            local.get 3
            local.get 2
            i64.load offset=4 align=4
            local.tee 10
            i64.store offset=8
            local.get 3
            local.get 10
            i64.store offset=24
            local.get 3
            i32.const 36
            i32.add
            local.get 0
            local.get 3
            i32.const 8
            i32.add
            call $fn_2989
            local.get 3
            local.get 3
            i64.load offset=36 align=4
            i64.store
            local.get 0
            local.get 3
            local.get 1
            local.get 2
            call $fn_3003
            local.tee 0
            i32.eqz
            br_if 2 (;@2;)
            local.get 0
            f32.load offset=48
            local.set 9
            local.get 0
            i32.const 188
            i32.add
            call $fn_209
            drop
            local.get 0
            i32.load8_u offset=88
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 0
              i32.load offset=80
              call $free_if_nonzero_208
            end
            block  ;; label = @5
              local.get 0
              i32.load offset=76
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
              call $free_if_nonzero_208
            end
            block  ;; label = @5
              local.get 0
              i32.load offset=20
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
            local.get 0
            call $free
            br 2 (;@2;)
          end
          unreachable
        end
        local.get 8
        local.get 1
        i32.load
        local.tee 0
        i32.const 8
        i32.add
        local.get 0
        i32.load
        i32.const 0
        i32.const 0
        call $fn_2572
        local.set 9
      end
      local.get 3
      i32.load offset=76
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=52
      local.tee 0
      local.get 3
      i32.const 56
      i32.add
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      call $free_if_nonzero_208
    end
    local.get 3
    i32.const 80
    i32.add
    global.set 0
    local.get 9)
  ;; Function 2996
  (func $fn_2996 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 0
    local.get 1
    local.get 2
    call $fn_1181
    block  ;; label = @1
      local.get 3
      i32.load offset=8
      local.get 2
      i32.load offset=8
      i32.ge_u
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=4
      local.set 7
      local.get 2
      i32.load
      local.set 8
      local.get 2
      i64.const 0
      i64.store align=4
      local.get 6
      local.get 2
      v128.load offset=8 align=4
      v128.store align=8
      local.get 3
      i64.load align=4
      local.set 9
      local.get 3
      i64.const 0
      i64.store align=4
      local.get 2
      i32.load offset=4
      local.set 4
      local.get 2
      local.get 9
      i64.store align=4
      block  ;; label = @2
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.const -1
        i32.atomic.rmw.add offset=4
        br_if 0 (;@2;)
        local.get 4
        local.get 4
        i32.load
        i32.load offset=8
        call_indirect (type 0)
        block  ;; label = @3
          local.get 4
          i32.load offset=8
          local.tee 5
          if  ;; label = @4
            local.get 4
            local.get 5
            i32.const 1
            i32.sub
            i32.store offset=8
            local.get 5
            br_if 1 (;@3;)
          end
          local.get 4
          local.get 4
          i32.load
          i32.load offset=16
          call_indirect (type 0)
        end
      end
      local.get 2
      local.get 3
      v128.load offset=8 align=4
      v128.store offset=8 align=4
      local.get 3
      local.get 8
      i32.store
      local.get 3
      i32.load offset=4
      local.set 4
      local.get 3
      local.get 7
      i32.store offset=4
      block  ;; label = @2
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.const -1
        i32.atomic.rmw.add offset=4
        br_if 0 (;@2;)
        local.get 4
        local.get 4
        i32.load
        i32.load offset=8
        call_indirect (type 0)
        block  ;; label = @3
          local.get 4
          i32.load offset=8
          local.tee 5
          if  ;; label = @4
            local.get 4
            local.get 5
            i32.const 1
            i32.sub
            i32.store offset=8
            local.get 5
            br_if 1 (;@3;)
          end
          local.get 4
          local.get 4
          i32.load
          i32.load offset=16
          call_indirect (type 0)
        end
      end
      local.get 3
      local.get 6
      v128.load align=8
      v128.store offset=8 align=4
      local.get 2
      i32.load offset=8
      local.get 1
      i32.load offset=8
      i32.ge_u
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=4
      local.set 5
      local.get 1
      i32.load
      local.set 7
      local.get 1
      i64.const 0
      i64.store align=4
      local.get 6
      local.get 1
      v128.load offset=8 align=4
      v128.store align=8
      local.get 2
      i64.load align=4
      local.set 9
      local.get 2
      i64.const 0
      i64.store align=4
      local.get 1
      i32.load offset=4
      local.set 3
      local.get 1
      local.get 9
      i64.store align=4
      block  ;; label = @2
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.const -1
        i32.atomic.rmw.add offset=4
        br_if 0 (;@2;)
        local.get 3
        local.get 3
        i32.load
        i32.load offset=8
        call_indirect (type 0)
        block  ;; label = @3
          local.get 3
          i32.load offset=8
          local.tee 4
          if  ;; label = @4
            local.get 3
            local.get 4
            i32.const 1
            i32.sub
            i32.store offset=8
            local.get 4
            br_if 1 (;@3;)
          end
          local.get 3
          local.get 3
          i32.load
          i32.load offset=16
          call_indirect (type 0)
        end
      end
      local.get 1
      local.get 2
      v128.load offset=8 align=4
      v128.store offset=8 align=4
      local.get 2
      local.get 7
      i32.store
      local.get 2
      i32.load offset=4
      local.set 3
      local.get 2
      local.get 5
      i32.store offset=4
      block  ;; label = @2
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.const -1
        i32.atomic.rmw.add offset=4
        br_if 0 (;@2;)
        local.get 3
        local.get 3
        i32.load
        i32.load offset=8
        call_indirect (type 0)
        block  ;; label = @3
          local.get 3
          i32.load offset=8
          local.tee 4
          if  ;; label = @4
            local.get 3
            local.get 4
            i32.const 1
            i32.sub
            i32.store offset=8
            local.get 4
            br_if 1 (;@3;)
          end
          local.get 3
          local.get 3
          i32.load
          i32.load offset=16
          call_indirect (type 0)
        end
      end
      local.get 2
      local.get 6
      v128.load align=8
      v128.store offset=8 align=4
      local.get 1
      i32.load offset=8
      local.get 0
      i32.load offset=8
      i32.ge_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.set 4
      local.get 0
      i32.load
      local.set 5
      local.get 0
      i64.const 0
      i64.store align=4
      local.get 6
      local.get 0
      v128.load offset=8 align=4
      v128.store align=8
      local.get 1
      i64.load align=4
      local.set 9
      local.get 1
      i64.const 0
      i64.store align=4
      local.get 0
      i32.load offset=4
      local.set 2
      local.get 0
      local.get 9
      i64.store align=4
      block  ;; label = @2
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const -1
        i32.atomic.rmw.add offset=4
        br_if 0 (;@2;)
        local.get 2
        local.get 2
        i32.load
        i32.load offset=8
        call_indirect (type 0)
        block  ;; label = @3
          local.get 2
          i32.load offset=8
          local.tee 3
          if  ;; label = @4
            local.get 2
            local.get 3
            i32.const 1
            i32.sub
            i32.store offset=8
            local.get 3
            br_if 1 (;@3;)
          end
          local.get 2
          local.get 2
          i32.load
          i32.load offset=16
          call_indirect (type 0)
        end
      end
      local.get 0
      local.get 1
      v128.load offset=8 align=4
      v128.store offset=8 align=4
      local.get 1
      local.get 5
      i32.store
      local.get 1
      i32.load offset=4
      local.set 0
      local.get 1
      local.get 4
      i32.store offset=4
      block  ;; label = @2
        local.get 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const -1
        i32.atomic.rmw.add offset=4
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=8
        call_indirect (type 0)
        block  ;; label = @3
          local.get 0
          i32.load offset=8
          local.tee 2
          if  ;; label = @4
            local.get 0
            local.get 2
            i32.const 1
            i32.sub
            i32.store offset=8
            local.get 2
            br_if 1 (;@3;)
          end
          local.get 0
          local.get 0
          i32.load
          i32.load offset=16
          call_indirect (type 0)
        end
      end
      local.get 1
      local.get 6
      v128.load align=8
      v128.store offset=8 align=4
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2997
  ;; Public source: skia_private::TArray<GrGeometryProcessor::Attribute, true>::push_back(GrGeometryProcessor::Attribute&&) | src/gpu/ganesh/ops/FillRRectOp.cpp | match: exact
  (func $fn_2997 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 2
      local.get 0
      i32.load offset=8
      i32.const 1
      i32.shr_u
      i32.lt_s
      if  ;; label = @2
        local.get 0
        i32.load
        local.get 2
        i32.const 4
        i32.shl
        i32.add
        local.tee 2
        local.get 1
        v128.load align=4
        v128.store align=4
        br 1 (;@1;)
      end
      local.get 2
      i32.const 268435455
      i32.ge_u
      if  ;; label = @2
        call $fn_230
        local.get 0
        i32.load offset=4
        local.set 2
      end
      local.get 3
      i64.const 268435455
      i64.store offset=24
      local.get 3
      i32.const 16
      i32.store offset=16
      local.get 3
      i32.const 8
      i32.add
      local.get 3
      i32.const 16
      i32.add
      local.get 2
      i32.const 1
      i32.add
      f64.const 0x1.8p+0 (;=1.5;)
      call $fn_220
      local.get 3
      i32.load offset=8
      local.get 0
      i32.load offset=4
      i32.const 4
      i32.shl
      i32.add
      local.tee 2
      local.get 1
      v128.load align=4
      v128.store align=4
      local.get 3
      i64.load offset=8
      local.set 4
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        i32.const 4
        i32.shl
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
      i64.const 35
      i64.shr_u
      i32.wrap_i64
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
    local.get 3
    i32.const 32
    i32.add
    global.set 0
    local.get 2)
  ;; Function 2998
  ;; Public source: skia::textlayout::TextLine::getGlyphPositionAtCoordinate(float) | modules/skparagraph/src/TextLine.cpp | match: exact
  (func $fn_2998 (type 34) (param i32 i32 f32)
    (local i32 i32 i32 f32 f32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            f32.load offset=72
            local.tee 7
            local.get 1
            i32.load offset=96
            local.tee 3
            if (result f32)  ;; label = @5
              local.get 3
              f32.load offset=48
            else
              f32.const 0x0p+0 (;=0;)
            end
            f32.add
            local.get 1
            i32.load offset=100
            local.tee 5
            if (result f32)  ;; label = @5
              local.get 5
              f32.load offset=48
            else
              f32.const 0x0p+0 (;=0;)
            end
            f32.add
            f32.abs
            f32.const 0x1p-12 (;=0.000244141;)
            f32.le
            if  ;; label = @5
              local.get 1
              f32.load offset=92
              local.get 7
              local.get 3
              if (result f32)  ;; label = @6
                local.get 3
                f32.load offset=48
              else
                f32.const 0x0p+0 (;=0;)
              end
              f32.add
              local.get 5
              if (result f32)  ;; label = @6
                local.get 5
                f32.load offset=48
              else
                f32.const 0x0p+0 (;=0;)
              end
              f32.add
              f32.sub
              f32.abs
              f32.const 0x1p-12 (;=0.000244141;)
              f32.le
              br_if 1 (;@4;)
            end
            local.get 3
            i32.eqz
            br_if 1 (;@3;)
            local.get 1
            i32.load offset=40
            local.get 1
            i32.load offset=36
            i32.ne
            br_if 1 (;@3;)
          end
          local.get 1
          i32.load offset=16
          local.tee 3
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 3
          local.get 1
          i32.load
          local.tee 1
          i32.load offset=588
          i32.ge_s
          br_if 2 (;@1;)
          local.get 1
          i32.load offset=584
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.set 1
          local.get 0
          i32.const 1
          i32.store offset=4
          local.get 0
          local.get 1
          i32.store
          br 1 (;@2;)
        end
        local.get 0
        i64.const 4294967296
        i64.store align=4
        local.get 4
        local.get 0
        i32.store offset=20
        local.get 4
        local.get 2
        f32.store offset=16
        local.get 4
        local.get 1
        i32.store offset=12
        local.get 4
        i32.const 1831632
        i32.store offset=8
        local.get 4
        local.get 4
        i32.const 8
        i32.add
        local.tee 3
        i32.store offset=24
        local.get 1
        i32.const 1
        local.get 3
        call $fn_1084
        local.get 3
        local.get 4
        i32.load offset=24
        local.tee 0
        i32.eq
        if (result i32)  ;; label = @3
          i32.const 16
        else
          local.get 0
          i32.eqz
          br_if 1 (;@2;)
          i32.const 20
        end
        local.set 1
        local.get 0
        local.get 0
        i32.load
        local.get 1
        i32.add
        i32.load
        call_indirect (type 0)
      end
      local.get 4
      i32.const 32
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 2999
  ;; Public source: skia::textlayout::TextLine::getRectsForRange(skia::textlayout::SkRange<unsigned long>, skia::textlayout::RectHeightStyle, skia::textlayout::RectWidthStyle, std::__2::vector<skia::textlayout::TextBox, std::__2::allocator<skia::textlayout::TextBox>>&) const | modules/skparagraph/src/TextLine.cpp | match: exact
  (func $fn_2999 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 v128 v128 v128 v128 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    i32.const 0
    i32.store offset=28
    local.get 4
    i32.load
    local.set 7
    local.get 4
    i32.load offset=4
    local.set 8
    local.get 1
    i64.load align=4
    local.set 13
    i32.const 36
    call $allocate_or_abort_207
    local.tee 5
    local.get 0
    i32.store offset=32
    local.get 5
    local.get 8
    local.get 7
    i32.sub
    i32.const 20
    i32.div_s
    local.tee 1
    i32.store offset=28
    local.get 5
    local.get 4
    i32.store offset=20
    local.get 5
    local.get 3
    i32.store offset=16
    local.get 5
    local.get 2
    i32.store offset=12
    local.get 5
    local.get 13
    i64.store offset=4 align=4
    local.get 5
    i32.const 1831560
    i32.store
    local.get 5
    local.get 6
    i32.const 28
    i32.add
    i32.store offset=24
    local.get 6
    local.get 5
    i32.store offset=16
    local.get 0
    i32.const 1
    local.get 6
    call $fn_1084
    local.get 5
    local.get 5
    i32.load
    i32.load offset=20
    call_indirect (type 0)
    block  ;; label = @1
      local.get 0
      i32.load
      i32.load8_u offset=355
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 4
      i32.load offset=4
      local.get 4
      i32.load
      local.tee 5
      i32.sub
      i32.const 20
      i32.div_s
      local.tee 4
      local.get 1
      i32.le_u
      br_if 0 (;@1;)
      local.get 4
      local.get 1
      i32.sub
      local.tee 0
      i32.const 3
      i32.ge_u
      if  ;; label = @2
        local.get 0
        i32.const -2
        i32.or
        local.tee 3
        local.get 4
        i32.add
        local.get 0
        local.get 3
        i32.add
        local.set 7
        i32.const 0
        local.set 0
        loop  ;; label = @3
          local.get 5
          local.get 0
          local.get 1
          i32.add
          i32.const 20
          i32.mul
          i32.add
          local.tee 3
          local.get 3
          v128.load align=4
          local.tee 9
          local.get 3
          v128.load offset=16 align=4
          local.tee 10
          i8x16.shuffle 0 1 2 3 20 21 22 23 0 1 2 3 0 1 2 3
          f64x2.promote_low_f32x4
          v128.const i32x4 0x00000000 0x40590000 0x00000000 0x40590000
          f64x2.mul
          v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
          f64x2.add
          f64x2.floor
          local.tee 11
          f64x2.extract_lane 0
          f32.demote_f64
          f32x4.splat
          local.get 11
          f64x2.extract_lane 1
          f32.demote_f64
          f32x4.replace_lane 1
          v128.const i32x4 0x42c80000 0x42c80000 0x42c80000 0x42c80000
          f32x4.div
          local.tee 11
          local.get 9
          local.get 10
          i8x16.shuffle 4 5 6 7 24 25 26 27 0 1 2 3 0 1 2 3
          f64x2.promote_low_f32x4
          v128.const i32x4 0x00000000 0x40590000 0x00000000 0x40590000
          f64x2.mul
          v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
          f64x2.add
          f64x2.floor
          local.tee 12
          f64x2.extract_lane 0
          f32.demote_f64
          f32x4.splat
          local.get 12
          f64x2.extract_lane 1
          f32.demote_f64
          f32x4.replace_lane 1
          v128.const i32x4 0x42c80000 0x42c80000 0x42c80000 0x42c80000
          f32x4.div
          local.tee 12
          i8x16.shuffle 0 1 2 3 4 5 6 7 0 1 2 3 20 21 22 23
          local.get 9
          local.get 10
          i8x16.shuffle 8 9 10 11 28 29 30 31 0 1 2 3 0 1 2 3
          f64x2.promote_low_f32x4
          v128.const i32x4 0x00000000 0x40590000 0x00000000 0x40590000
          f64x2.mul
          v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
          f64x2.add
          f64x2.floor
          local.tee 10
          f64x2.extract_lane 0
          f32.demote_f64
          f32x4.splat
          local.get 10
          f64x2.extract_lane 1
          f32.demote_f64
          f32x4.replace_lane 1
          v128.const i32x4 0x42c80000 0x42c80000 0x42c80000 0x42c80000
          f32x4.div
          local.tee 10
          local.get 9
          local.get 3
          v128.load64_zero offset=32 align=4
          i8x16.shuffle 12 13 14 15 16 17 18 19 0 1 2 3 0 1 2 3
          f64x2.promote_low_f32x4
          v128.const i32x4 0x00000000 0x40590000 0x00000000 0x40590000
          f64x2.mul
          v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
          f64x2.add
          f64x2.floor
          local.tee 9
          f64x2.extract_lane 0
          f32.demote_f64
          f32x4.splat
          local.get 9
          f64x2.extract_lane 1
          f32.demote_f64
          f32x4.replace_lane 1
          v128.const i32x4 0x42c80000 0x42c80000 0x42c80000 0x42c80000
          f32x4.div
          local.tee 9
          i8x16.shuffle 0 1 2 3 4 5 6 7 0 1 2 3 20 21 22 23
          i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
          v128.store offset=20 align=4
          local.get 3
          local.get 11
          local.get 12
          i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 0 1 2 3
          local.get 10
          i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 0 1 2 3
          local.get 9
          i8x16.shuffle 0 1 2 3 4 5 6 7 8 9 10 11 16 17 18 19
          v128.store align=4
          local.get 0
          i32.const 2
          i32.add
          local.tee 0
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
        local.set 1
      end
      loop  ;; label = @2
        local.get 5
        local.get 1
        i32.const 20
        i32.mul
        i32.add
        local.tee 0
        local.get 0
        v128.load64_zero align=4
        f64x2.promote_low_f32x4
        v128.const i32x4 0x00000000 0x40590000 0x00000000 0x40590000
        f64x2.mul
        v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
        f64x2.add
        f64x2.floor
        local.tee 9
        f64x2.extract_lane 0
        f32.demote_f64
        f32x4.splat
        local.get 9
        f64x2.extract_lane 1
        f32.demote_f64
        f32x4.replace_lane 1
        local.get 0
        i32.const 8
        i32.add
        v128.load64_zero align=4
        f64x2.promote_low_f32x4
        v128.const i32x4 0x00000000 0x40590000 0x00000000 0x40590000
        f64x2.mul
        v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
        f64x2.add
        f64x2.floor
        local.tee 9
        f64x2.extract_lane 0
        f32.demote_f64
        f32x4.replace_lane 2
        local.get 9
        f64x2.extract_lane 1
        f32.demote_f64
        f32x4.replace_lane 3
        v128.const i32x4 0x42c80000 0x42c80000 0x42c80000 0x42c80000
        f32x4.div
        v128.store align=4
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 6
    i32.const 32
    i32.add
    global.set 0)
